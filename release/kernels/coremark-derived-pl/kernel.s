# coremark-derived-pl: test/coremark-derived -DCCV_SEED_PER_LANE, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base
# (0x1000: function pointers are absolute); the kernel's entry is 0x3124.
        ST_LOCAL         R14, 36   # 0x0000
        ST_LOCAL         R4, 32   # 0x0004
        C_MOV            R7, R3   # 0x0008
        C_MOV            R14, R2   # 0x000a
        MOVI48           R0, 3435973837   # 0x000c
        MUL_HI_U         R9, R1, R0, R0   # 0x0012
        C_SHRI           R9, 4   # 0x0016
        ADDI             R3, R9, -2   # 0x0018
        SHLI             R0, R3, 4   # 0x001c
        ADD              R4, R7, R0, R0   # 0x0020
        SHLI             R5, R14, 16   # 0x0024
        ADD              R15, R5, R4, R0   # 0x0028
        OR               R0, R5, R4, R0   # 0x002c
        C_ANDN           R0, R15   # 0x0030
        AND              R2, R5, R4, R0   # 0x0032
        C_OR             R0, R2   # 0x0036
        ST_GLOBAL_IDX    R15, R14, R7, 0, 8   # 0x0038
        SHRI             R2, R0, 31   # 0x003c
        C_MOV            R0, R3   # 0x0040
        SHRI             R6, R14, 16   # 0x0042
        ST_LOCAL         R2, 12   # 0x0046
        ADD              R8, R6, R2, R0   # 0x004a
        ST_GLOBAL_IDX    R8, R14, R7, 0, 12   # 0x004e
        MOVI             R13, 0   # 0x0052
        ST_GLOBAL_IDX    R13, R14, R7, 0, 4   # 0x0056
        ST_GLOBAL_IDX    R13, R14, R7, 0, 0   # 0x005a
        MOVI             R2, 32896   # 0x005e
        SZ_GLOBAL_ST_16  R2, R14, R4, 0, 0   # 0x0062
        SZ_GLOBAL_ST_16  R13, R14, R4, 0, 2   # 0x0066
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x006a
        ST_LOCAL         R4, 16   # 0x006e
        BRA_PRED         0, L00e4   # 0x0072
        ADDI             R3, R7, 16   # 0x0076
        ADD              R2, R5, R3, R0   # 0x007a
        C_MOV            R10, R4   # 0x007e
        OR               R4, R5, R3, R0   # 0x0080
        C_ANDN           R4, R2   # 0x0084
        AND              R11, R5, R3, R0   # 0x0086
        C_OR             R4, R11   # 0x008a
        MOVI             R11, 0   # 0x008c
        ST_GLOBAL_IDX    R11, R14, R7, 0, 20   # 0x0090
        ST_GLOBAL_IDX    R11, R14, R7, 0, 16   # 0x0094
        ST_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x0098
        SHRI             R2, R4, 31   # 0x009c
        C_ADD            R2, R6   # 0x00a0
        ST_GLOBAL_IDX    R2, R14, R7, 0, 4   # 0x00a2
        ADDI             R2, R10, 4   # 0x00a6
        ADD              R4, R5, R2, R0   # 0x00aa
        ST_GLOBAL_IDX    R4, R14, R7, 0, 24   # 0x00ae
        OR               R11, R5, R2, R0   # 0x00b2
        ANDN             R4, R11, R4, R0   # 0x00b6
        C_AND            R2, R5   # 0x00ba
        C_OR             R2, R4   # 0x00bc
        SHRI             R2, R2, 31   # 0x00be
        C_ADD            R2, R6   # 0x00c2
        ST_GLOBAL_IDX    R2, R14, R7, 0, 28   # 0x00c4
        MOVI             R2, 32767   # 0x00c8
        SZ_GLOBAL_ST_16  R2, R14, R10, 0, 6   # 0x00cc
        MOVI             R2, 65535   # 0x00d0
        SZ_GLOBAL_ST_16  R2, R14, R10, 0, 4   # 0x00d4
        ADDI             R12, R7, 32   # 0x00d8
        ADDI             R4, R10, 8   # 0x00dc
        C_MOV            R13, R14   # 0x00e0
        C_BRA            L00ee   # 0x00e2
L00e4:  ADDI             R12, R7, 16   # 0x00e4
        C_ADDI           R4, 4   # 0x00e8
        MOVI             R3, 0   # 0x00ea
L00ee:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x00ee
        ST_LOCAL         R0, 40   # 0x00f2
        BRA_PRED         0, L049a   # 0x00f6
        MOVI             R2, 0   # 0x00fa
        ANDI             R10, R9, 1   # 0x00fe
        ADDI             R1, R1, -60   # 0x0102
        SETP_LT_U_NPI    P0, R0, R1, 20   # 0x0106
        SHLI             R1, R0, 2   # 0x010a
        ST_LOCAL         R1, 20   # 0x010e
        BRA_PRED         4, L012a   # 0x0112
        MOVI             R9, 0   # 0x0116
        MOVI             R1, 0   # 0x011a
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x011e
        BRA_PRED         4, L038a   # 0x0122
        BRA              L049e   # 0x0126
L012a:  ST_LOCAL         R10, 44   # 0x012a
        MOVI             R1, 0   # 0x012e
        ANDI             R0, R0, -2   # 0x0132
        ST_LOCAL         R0, 24   # 0x0136
        ST_LOCAL         R8, 28   # 0x013a
L013e:  ADDI             R9, R12, 16   # 0x013e
        AND              R11, R5, R9, R0   # 0x0142
        ADD              R2, R5, R9, R0   # 0x0146
        OR               R10, R5, R9, R0   # 0x014a
        C_ANDN           R10, R2   # 0x014e
        C_OR             R10, R11   # 0x0150
        SHRI             R10, R10, 31   # 0x0152
        LD_LOCAL         R0, 12   # 0x0156
        SETP_EQ_NP       P0, R0, R10, R0   # 0x015a
        C_ADD            R10, R6   # 0x015e
        SETP_LT_U_NP     P1, R0, R2, R15   # 0x0160
        SETP_LT_U_NP     P2, R0, R10, R8   # 0x0164
        BRA_PRED         2, L0172   # 0x0168
        PAND             P0, 0, 1   # 0x016c
        BRA_PRED         4, L01c2   # 0x016e
L0172:  LD_LOCAL         R0, 16   # 0x0172
        LD_LOCAL         R2, 20   # 0x0176
        C_ADD            R2, R0   # 0x017a
        ADD              R10, R5, R2, R0   # 0x017c
        OR               R11, R5, R2, R0   # 0x0180
        C_ANDN           R11, R10   # 0x0184
        C_AND            R2, R5   # 0x0186
        C_OR             R2, R11   # 0x0188
        ADDI             R11, R4, 4   # 0x018a
        ADD              R0, R5, R11, R0   # 0x018e
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x0192
        OR               R10, R5, R11, R0   # 0x0196
        ANDN             R0, R10, R0, R0   # 0x019a
        AND              R10, R5, R11, R0   # 0x019e
        C_OR             R0, R10   # 0x01a2
        SHRI             R0, R0, 31   # 0x01a4
        SHRI             R2, R2, 31   # 0x01a8
        SETP_EQ_NP       P1, R0, R0, R2   # 0x01ac
        C_ADD            R0, R6   # 0x01b0
        C_ADD            R2, R6   # 0x01b2
        SETP_LT_U_NP     P2, R0, R0, R2   # 0x01b4
        BRA_PRED         2, L01c8   # 0x01b8
        PAND             P0, 1, 0   # 0x01bc
        BRA_PRED         0, L01c8   # 0x01be
L01c2:  C_MOV            R11, R4   # 0x01c2
        C_MOV            R9, R12   # 0x01c4
        C_BRA            L0252   # 0x01c6
L01c8:  LD_LOCAL         R0, 32   # 0x01c8
        C_XOR            R0, R1   # 0x01cc
        C_SHLI           R0, 3   # 0x01ce
        ANDI             R0, R0, 120   # 0x01d0
        ANDI             R2, R1, 6   # 0x01d4
        C_OR             R0, R2   # 0x01d8
        MULI             R0, R0, 257   # 0x01da
        SHLI             R2, R13, 16   # 0x01de
        AND              R10, R2, R3, R0   # 0x01e2
        ADD              R8, R2, R3, R0   # 0x01e6
        C_OR             R2, R3   # 0x01ea
        C_ANDN           R2, R8   # 0x01ec
        C_OR             R2, R10   # 0x01ee
        SHRI             R2, R2, 31   # 0x01f0
        SHRI             R3, R13, 16   # 0x01f4
        C_ADD            R2, R3   # 0x01f8
        ST_GLOBAL_IDX    R8, R14, R12, 0, 0   # 0x01fa
        ST_GLOBAL_IDX    R2, R14, R12, 0, 4   # 0x01fe
        ADD              R2, R5, R12, R0   # 0x0202
        OR               R3, R5, R12, R0   # 0x0206
        C_ANDN           R3, R2   # 0x020a
        AND              R8, R5, R12, R0   # 0x020c
        C_OR             R3, R8   # 0x0210
        SHRI             R3, R3, 31   # 0x0212
        C_ADD            R3, R6   # 0x0216
        ST_GLOBAL_IDX    R3, R14, R7, 0, 4   # 0x0218
        ST_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x021c
        ADD              R2, R5, R4, R0   # 0x0220
        OR               R3, R5, R4, R0   # 0x0224
        C_ANDN           R3, R2   # 0x0228
        AND              R8, R5, R4, R0   # 0x022a
        C_OR             R3, R8   # 0x022e
        LD_LOCAL         R8, 28   # 0x0230
        SHRI             R3, R3, 31   # 0x0234
        C_ADD            R3, R6   # 0x0238
        ST_GLOBAL_IDX    R3, R14, R12, 0, 12   # 0x023a
        ST_GLOBAL_IDX    R2, R14, R12, 0, 8   # 0x023e
        MOVI             R2, 32767   # 0x0242
        SZ_GLOBAL_ST_16  R2, R14, R4, 0, 2   # 0x0246
        SZ_GLOBAL_ST_16  R0, R14, R4, 0, 0   # 0x024a
        C_MOV            R13, R14   # 0x024e
        C_MOV            R3, R12   # 0x0250
L0252:  ADDI             R12, R9, 16   # 0x0252
        AND              R0, R5, R12, R0   # 0x0256
        ADD              R2, R5, R12, R0   # 0x025a
        OR               R4, R5, R12, R0   # 0x025e
        C_ANDN           R4, R2   # 0x0262
        C_OR             R0, R4   # 0x0264
        SHRI             R0, R0, 31   # 0x0266
        LD_LOCAL         R4, 12   # 0x026a
        SETP_EQ_NP       P0, R0, R0, R4   # 0x026e
        C_ADD            R0, R6   # 0x0272
        SETP_LT_U_NP     P1, R0, R2, R15   # 0x0274
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x0278
        BRA_PRED         2, L028c   # 0x027c
        PAND             P0, 0, 1   # 0x0280
        BRA_PRED         0, L028c   # 0x0282
        C_MOV            R4, R11   # 0x0286
        C_MOV            R12, R9   # 0x0288
        C_BRA            L036c   # 0x028a
L028c:  LD_LOCAL         R0, 16   # 0x028c
        LD_LOCAL         R2, 20   # 0x0290
        C_ADD            R0, R2   # 0x0294
        ADD              R2, R5, R0, R0   # 0x0296
        OR               R4, R5, R0, R0   # 0x029a
        C_ANDN           R4, R2   # 0x029e
        C_AND            R0, R5   # 0x02a0
        C_OR             R0, R4   # 0x02a2
        ADDI             R4, R11, 4   # 0x02a4
        ADD              R8, R5, R4, R0   # 0x02a8
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x02ac
        OR               R2, R5, R4, R0   # 0x02b0
        C_ANDN           R2, R8   # 0x02b4
        AND              R8, R5, R4, R0   # 0x02b6
        C_OR             R2, R8   # 0x02ba
        SHRI             R2, R2, 31   # 0x02bc
        SHRI             R0, R0, 31   # 0x02c0
        SETP_EQ_NP       P1, R0, R2, R0   # 0x02c4
        C_ADD            R2, R6   # 0x02c8
        C_ADD            R0, R6   # 0x02ca
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x02cc
        BRA_PRED         2, L02e0   # 0x02d0
        PAND             P0, 1, 0   # 0x02d4
        BRA_PRED         0, L02e0   # 0x02d6
        C_MOV            R4, R11   # 0x02da
        C_MOV            R12, R9   # 0x02dc
        C_BRA            L0368   # 0x02de
L02e0:  ORI              R0, R1, 1   # 0x02e0
        LD_LOCAL         R2, 32   # 0x02e4
        C_XOR            R2, R0   # 0x02e8
        C_SHLI           R2, 3   # 0x02ea
        ANDI             R2, R2, 120   # 0x02ec
        C_ANDI           R0, 7   # 0x02f0
        C_OR             R0, R2   # 0x02f2
        MULI             R0, R0, 257   # 0x02f4
        SHLI             R2, R13, 16   # 0x02f8
        AND              R8, R2, R3, R0   # 0x02fc
        ADD              R10, R2, R3, R0   # 0x0300
        C_OR             R2, R3   # 0x0304
        C_ANDN           R2, R10   # 0x0306
        C_OR             R2, R8   # 0x0308
        SHRI             R2, R2, 31   # 0x030a
        SHRI             R3, R13, 16   # 0x030e
        C_ADD            R2, R3   # 0x0312
        ST_GLOBAL_IDX    R10, R14, R9, 0, 0   # 0x0314
        ST_GLOBAL_IDX    R2, R14, R9, 0, 4   # 0x0318
        ADD              R2, R5, R9, R0   # 0x031c
        OR               R3, R5, R9, R0   # 0x0320
        C_ANDN           R3, R2   # 0x0324
        AND              R8, R5, R9, R0   # 0x0326
        C_OR             R3, R8   # 0x032a
        SHRI             R3, R3, 31   # 0x032c
        C_ADD            R3, R6   # 0x0330
        ST_GLOBAL_IDX    R3, R14, R7, 0, 4   # 0x0332
        ST_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x0336
        ADD              R2, R5, R11, R0   # 0x033a
        OR               R3, R5, R11, R0   # 0x033e
        C_ANDN           R3, R2   # 0x0342
        AND              R8, R5, R11, R0   # 0x0344
        C_OR             R3, R8   # 0x0348
        SHRI             R3, R3, 31   # 0x034a
        C_ADD            R3, R6   # 0x034e
        ST_GLOBAL_IDX    R3, R14, R9, 0, 12   # 0x0350
        ST_GLOBAL_IDX    R2, R14, R9, 0, 8   # 0x0354
        MOVI             R2, 32767   # 0x0358
        SZ_GLOBAL_ST_16  R2, R14, R11, 0, 2   # 0x035c
        SZ_GLOBAL_ST_16  R0, R14, R11, 0, 0   # 0x0360
        C_MOV            R13, R14   # 0x0364
        C_MOV            R3, R9   # 0x0366
L0368:  LD_LOCAL         R8, 28   # 0x0368
L036c:  C_ADDI           R1, 2   # 0x036c
        LD_LOCAL         R0, 24   # 0x036e
        SETP_EQ_NP       P0, R0, R0, R1   # 0x0372
        BRA_PRED         4, L013e   # 0x0376
        C_MOV            R2, R13   # 0x037a
        C_MOV            R9, R3   # 0x037c
        LD_LOCAL         R10, 44   # 0x037e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0382
        BRA_PRED         0, L049e   # 0x0386
L038a:  LD_LOCAL         R0, 16   # 0x038a
        LD_LOCAL         R2, 20   # 0x038e
        C_ADD            R2, R0   # 0x0392
        ADD              R9, R5, R2, R0   # 0x0394
        OR               R10, R5, R2, R0   # 0x0398
        C_ANDN           R10, R9   # 0x039c
        C_AND            R2, R5   # 0x039e
        C_OR             R2, R10   # 0x03a0
        ADDI             R10, R4, 4   # 0x03a2
        ADD              R11, R5, R10, R0   # 0x03a6
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x03aa
        ST_PRED_LOCAL    1, 48   # 0x03ae
        OR               R9, R5, R10, R0   # 0x03b2
        C_ANDN           R9, R11   # 0x03b6
        C_AND            R10, R5   # 0x03b8
        C_OR             R9, R10   # 0x03ba
        SHRI             R9, R9, 31   # 0x03bc
        SHRI             R2, R2, 31   # 0x03c0
        SETP_EQ_NP       P0, R0, R9, R2   # 0x03c4
        ST_PRED_LOCAL    1, 52   # 0x03c8
        C_ADD            R9, R6   # 0x03cc
        C_ADD            R2, R6   # 0x03ce
        SETP_LT_U_NP     P2, R0, R9, R2   # 0x03d0
        ADDI             R2, R12, 16   # 0x03d4
        ADD              R9, R5, R2, R0   # 0x03d8
        SETP_LE_U_NP     P0, R0, R15, R9   # 0x03dc
        OR               R15, R5, R2, R0   # 0x03e0
        C_ANDN           R15, R9   # 0x03e4
        C_AND            R2, R5   # 0x03e6
        C_OR             R2, R15   # 0x03e8
        SHRI             R2, R2, 31   # 0x03ea
        LD_LOCAL         R0, 12   # 0x03ee
        SETP_NE_NP       P1, R0, R2, R0   # 0x03f2
        POR              P0, 1, 0   # 0x03f6
        C_ADD            R2, R6   # 0x03f8
        SETP_LE_U_NP     P1, R0, R8, R2   # 0x03fa
        PAND             P0, 1, 0   # 0x03fe
        BRA_PRED         0, L049a   # 0x0400
        LD_PRED_LOCAL    1, 48   # 0x0404
        LD_PRED_LOCAL    2, 48   # 0x0408
        PAND             P0, 1, 0   # 0x040c
        POR              P0, 2, 0   # 0x040e
        BRA_PRED         4, L049a   # 0x0410
        SHLI             R0, R13, 16   # 0x0414
        AND              R2, R0, R3, R0   # 0x0418
        ADD              R15, R0, R3, R0   # 0x041c
        C_OR             R0, R3   # 0x0420
        C_ANDN           R0, R15   # 0x0422
        C_OR             R0, R2   # 0x0424
        SHRI             R0, R0, 31   # 0x0426
        SHRI             R2, R13, 16   # 0x042a
        C_ADD            R0, R2   # 0x042e
        ST_GLOBAL_IDX    R15, R14, R12, 0, 0   # 0x0430
        ST_GLOBAL_IDX    R0, R14, R12, 0, 4   # 0x0434
        ADD              R0, R5, R12, R0   # 0x0438
        OR               R2, R5, R12, R0   # 0x043c
        C_ANDN           R2, R0   # 0x0440
        AND              R3, R5, R12, R0   # 0x0442
        C_OR             R2, R3   # 0x0446
        SHRI             R2, R2, 31   # 0x0448
        C_ADD            R2, R6   # 0x044c
        ST_GLOBAL_IDX    R2, R14, R7, 0, 4   # 0x044e
        ST_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x0452
        ADD              R0, R5, R4, R0   # 0x0456
        OR               R2, R5, R4, R0   # 0x045a
        C_ANDN           R2, R0   # 0x045e
        AND              R3, R5, R4, R0   # 0x0460
        C_OR             R2, R3   # 0x0464
        SHRI             R2, R2, 31   # 0x0466
        C_ADD            R2, R6   # 0x046a
        ST_GLOBAL_IDX    R2, R14, R12, 0, 12   # 0x046c
        ST_GLOBAL_IDX    R0, R14, R12, 0, 8   # 0x0470
        MOVI             R0, 32767   # 0x0474
        SZ_GLOBAL_ST_16  R0, R14, R4, 0, 2   # 0x0478
        LD_LOCAL         R0, 32   # 0x047c
        C_XOR            R0, R1   # 0x0480
        C_SHLI           R0, 3   # 0x0482
        ANDI             R0, R0, 120   # 0x0484
        C_ANDI           R1, 7   # 0x0488
        C_OR             R0, R1   # 0x048a
        MULI             R0, R0, 257   # 0x048c
        SZ_GLOBAL_ST_16  R0, R14, R4, 0, 0   # 0x0490
        C_MOV            R2, R14   # 0x0494
        C_MOV            R9, R12   # 0x0496
        C_BRA            L049e   # 0x0498
L049a:  C_MOV            R2, R13   # 0x049a
        C_MOV            R9, R3   # 0x049c
L049e:  LD_GLOBAL_IDX    R1, R2, R9, 0, 4   # 0x049e
        LD_GLOBAL_IDX    R0, R2, R9, 0, 0   # 0x04a2
        MOVI             R5, 65535   # 0x04a6
        AND              R3, R1, R5, R0   # 0x04aa
        C_OR             R3, R0   # 0x04ae
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x04b0
        LD_LOCAL         R11, 32   # 0x04b4
        BRA_PRED         0, L0542   # 0x04b8
        SHRI             R3, R0, 16   # 0x04bc
        SHLI             R1, R1, 16   # 0x04c0
        OR               R8, R1, R3, R0   # 0x04c4
        AND              R10, R0, R5, R0   # 0x04c8
        MOVI48           R0, 3435973837   # 0x04cc
        LD_LOCAL         R1, 40   # 0x04d2
        MUL_HI_U         R0, R1, R0, R0   # 0x04d6
        MOVI             R4, 1   # 0x04da
        C_SHRI           R0, 2   # 0x04de
        MOVI             R1, 16383   # 0x04e0
L04e4:  C_MOV            R3, R10   # 0x04e4
        C_MOV            R6, R8   # 0x04e6
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x04e8
        ADDI             R15, R4, 1   # 0x04ec
        BRA_PRED         0, L0502   # 0x04f0
        C_XOR            R4, R11   # 0x04f4
        C_AND            R4, R1   # 0x04f6
        SHLI             R8, R15, 8   # 0x04f8
        ANDI             R8, R8, 1792   # 0x04fc
        C_OR             R4, R8   # 0x0500
L0502:  LD_GLOBAL_IDX    R8, R2, R9, 0, 8   # 0x0502
        LD_GLOBAL_IDX    R2, R2, R9, 0, 12   # 0x0506
        SHLI             R2, R2, 16   # 0x050a
        SHRI             R9, R8, 16   # 0x050e
        C_OR             R2, R9   # 0x0512
        C_AND            R8, R5   # 0x0514
        SZ_GLOBAL_ST_16  R4, R2, R8, 0, 2   # 0x0516
        LD_GLOBAL_IDX    R2, R6, R3, 0, 4   # 0x051a
        LD_GLOBAL_IDX    R4, R6, R3, 0, 0   # 0x051e
        SHRI             R8, R4, 16   # 0x0522
        SHLI             R9, R2, 16   # 0x0526
        C_OR             R8, R9   # 0x052a
        C_AND            R2, R5   # 0x052c
        C_OR             R2, R4   # 0x052e
        AND              R10, R4, R5, R0   # 0x0530
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0534
        C_MOV            R2, R6   # 0x0538
        C_MOV            R9, R3   # 0x053a
        C_MOV            R4, R15   # 0x053c
        BRA_PRED         0, L04e4   # 0x053e
L0542:  MOVI             R10, 1   # 0x0542
        MOVI             R6, 0   # 0x0546
L054a:  MOVI             R2, 0   # 0x054a
        MOVI             R4, 0   # 0x054e
        MOVI             R1, 0   # 0x0552
        MOVI             R0, 0   # 0x0556
        ST_LOCAL         R0, 12   # 0x055a
        ST_LOCAL         R0, 16   # 0x055e
        ST_LOCAL         R10, 28   # 0x0562
L0566:  ST_LOCAL         R2, 20   # 0x0566
        SETP_LT_NPI      P0, R0, R10, 1   # 0x056a
        BRA_PRED         0, L05ac   # 0x056e
        MOVI             R0, 0   # 0x0572
        C_MOV            R3, R14   # 0x0576
        C_MOV            R15, R7   # 0x0578
L057a:  LD_GLOBAL_IDX    R8, R3, R15, 0, 4   # 0x057a
        LD_GLOBAL_IDX    R2, R3, R15, 0, 0   # 0x057e
        AND              R3, R8, R5, R0   # 0x0582
        C_OR             R3, R2   # 0x0586
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0588
        BRA_PRED         4, L05b6   # 0x058c
        SHRI             R3, R2, 16   # 0x0590
        SHLI             R15, R8, 16   # 0x0594
        C_OR             R3, R15   # 0x0598
        AND              R15, R2, R5, R0   # 0x059a
        C_ADDI           R0, 1   # 0x059e
        SETP_EQ_NP       P0, R0, R10, R0   # 0x05a0
        BRA_PRED         4, L057a   # 0x05a4
        C_MOV            R9, R10   # 0x05a8
        C_BRA            L05c2   # 0x05aa
L05ac:  MOVI             R9, 0   # 0x05ac
        C_MOV            R3, R14   # 0x05b0
        C_MOV            R15, R7   # 0x05b2
        C_BRA            L05c2   # 0x05b4
L05b6:  MOVI             R3, 0   # 0x05b6
        ADDI             R9, R0, 1   # 0x05ba
        MOVI             R15, 0   # 0x05be
L05c2:  LD_LOCAL         R0, 20   # 0x05c2
        C_ADDI           R0, 1   # 0x05c6
        ST_LOCAL         R0, 24   # 0x05c8
        C_MOV            R2, R14   # 0x05cc
        C_MOV            R0, R7   # 0x05ce
        C_MOV            R14, R3   # 0x05d0
        C_MOV            R7, R15   # 0x05d2
L05d4:  SETP_LT_NP       P0, R0, R6, R9   # 0x05d4
        BRA_PRED         0, L060a   # 0x05d8
        SHLI             R3, R14, 16   # 0x05dc
        AND              R15, R3, R7, R0   # 0x05e0
        ADD              R8, R3, R7, R0   # 0x05e4
        C_OR             R3, R7   # 0x05e8
        C_ANDN           R3, R8   # 0x05ea
        C_OR             R3, R15   # 0x05ec
        SHRI             R3, R3, 31   # 0x05ee
        SHRI             R15, R14, 16   # 0x05f2
        C_ADD            R3, R15   # 0x05f6
        C_OR             R3, R8   # 0x05f8
        SETP_LT_NPI      P0, R0, R10, 1   # 0x05fa
        BRA_PRED         0, L0762   # 0x05fe
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0602
        BRA_PRED         0, L0762   # 0x0606
L060a:  SETP_NE_NPI      P0, R0, R9, 0   # 0x060a
        BRA_PRED         4, L06d6   # 0x060e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0612
        BRA_PRED         0, L06b0   # 0x0616
        SHLI             R3, R14, 16   # 0x061a
        AND              R15, R3, R7, R0   # 0x061e
        ADD              R8, R3, R7, R0   # 0x0622
        C_OR             R3, R7   # 0x0626
        C_ANDN           R3, R8   # 0x0628
        C_OR             R3, R15   # 0x062a
        SHRI             R3, R3, 31   # 0x062c
        SHRI             R15, R14, 16   # 0x0630
        C_ADD            R3, R15   # 0x0634
        C_OR             R3, R8   # 0x0636
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0638
        BRA_PRED         4, L06b0   # 0x063c
        LD_GLOBAL_IDX    R3, R2, R0, 0, 8   # 0x0640
        LD_GLOBAL_IDX    R15, R2, R0, 0, 12   # 0x0644
        SHLI             R15, R15, 16   # 0x0648
        SHRI             R8, R3, 16   # 0x064c
        C_OR             R15, R8   # 0x0650
        LD_GLOBAL_IDX    R8, R14, R7, 0, 8   # 0x0652
        LD_GLOBAL_IDX    R11, R14, R7, 0, 12   # 0x0656
        C_AND            R3, R5   # 0x065a
        SZ_GLOBAL_LD_U8  R12, R15, R3, 0, 1   # 0x065c
        SZ_GLOBAL_ST_8   R12, R15, R3, 0, 0   # 0x0660
        SHLI             R11, R11, 16   # 0x0664
        SHRI             R12, R8, 16   # 0x0668
        C_OR             R11, R12   # 0x066c
        C_AND            R8, R5   # 0x066e
        SZ_GLOBAL_LD_U8  R12, R11, R8, 0, 1   # 0x0670
        SZ_GLOBAL_ST_8   R12, R11, R8, 0, 0   # 0x0674
        SZ_GLOBAL_LD_U16 R3, R15, R3, 0, 2   # 0x0678
        SZ_GLOBAL_LD_U16 R15, R11, R8, 0, 2   # 0x067c
        SHLI             R15, R15, 16   # 0x0680
        SRAI             R15, R15, 16   # 0x0684
        SHLI             R3, R3, 16   # 0x0688
        SRAI             R3, R3, 16   # 0x068c
        SETP_LT_NP       P0, R0, R15, R3   # 0x0690
        BRA_PRED         4, L06b0   # 0x0694
        LD_GLOBAL_IDX    R3, R14, R7, 0, 0   # 0x0698
        LD_GLOBAL_IDX    R15, R14, R7, 0, 4   # 0x069c
        SHLI             R15, R15, 16   # 0x06a0
        SHRI             R8, R3, 16   # 0x06a4
        OR               R13, R15, R8, R0   # 0x06a8
        C_AND            R3, R5   # 0x06ac
        C_BRA            L06f0   # 0x06ae
L06b0:  LD_GLOBAL_IDX    R3, R2, R0, 0, 0   # 0x06b0
        LD_GLOBAL_IDX    R15, R2, R0, 0, 4   # 0x06b4
        SHLI             R15, R15, 16   # 0x06b8
        SHRI             R8, R3, 16   # 0x06bc
        OR               R12, R15, R8, R0   # 0x06c0
        AND              R11, R3, R5, R0   # 0x06c4
        ADDI             R9, R9, -1   # 0x06c8
        C_MOV            R13, R14   # 0x06cc
        C_MOV            R3, R7   # 0x06ce
        C_MOV            R15, R2   # 0x06d0
        C_MOV            R8, R0   # 0x06d2
        C_BRA            L06fc   # 0x06d4
L06d6:  LD_GLOBAL_IDX    R3, R14, R7, 0, 0   # 0x06d6
        LD_GLOBAL_IDX    R15, R14, R7, 0, 4   # 0x06da
        SHLI             R15, R15, 16   # 0x06de
        SHRI             R8, R3, 16   # 0x06e2
        OR               R13, R15, R8, R0   # 0x06e6
        C_AND            R3, R5   # 0x06ea
        MOVI             R9, 0   # 0x06ec
L06f0:  ADDI             R10, R10, -1   # 0x06f0
        C_MOV            R12, R2   # 0x06f4
        C_MOV            R11, R0   # 0x06f6
        C_MOV            R15, R14   # 0x06f8
        C_MOV            R8, R7   # 0x06fa
L06fc:  SHLI             R0, R4, 16   # 0x06fc
        AND              R2, R0, R1, R0   # 0x0700
        ADD              R7, R0, R1, R0   # 0x0704
        C_OR             R0, R1   # 0x0708
        C_ANDN           R0, R7   # 0x070a
        C_OR             R0, R2   # 0x070c
        SHRI             R0, R0, 31   # 0x070e
        SHRI             R2, R4, 16   # 0x0712
        C_ADD            R0, R2   # 0x0716
        C_OR             R0, R7   # 0x0718
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x071a
        BRA_PRED         4, L072c   # 0x071e
        ST_LOCAL         R15, 12   # 0x0722
        ST_LOCAL         R8, 16   # 0x0726
        C_BRA            L0752   # 0x072a
L072c:  SHLI             R0, R15, 16   # 0x072c
        ADD              R2, R0, R8, R0   # 0x0730
        ST_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x0734
        OR               R7, R0, R8, R0   # 0x0738
        ANDN             R2, R7, R2, R0   # 0x073c
        C_AND            R0, R8   # 0x0740
        C_OR             R0, R2   # 0x0742
        SHRI             R0, R0, 31   # 0x0744
        SHRI             R2, R15, 16   # 0x0748
        C_ADD            R0, R2   # 0x074c
        ST_GLOBAL_IDX    R0, R4, R1, 0, 4   # 0x074e
L0752:  C_MOV            R2, R12   # 0x0752
        C_MOV            R0, R11   # 0x0754
        C_MOV            R14, R13   # 0x0756
        C_MOV            R7, R3   # 0x0758
        C_MOV            R4, R15   # 0x075a
        C_MOV            R1, R8   # 0x075c
        BRA              L05d4   # 0x075e
L0762:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0762
        LD_LOCAL         R10, 28   # 0x0766
        LD_LOCAL         R2, 24   # 0x076a
        BRA_PRED         4, L0566   # 0x076e
        ST_GLOBAL_IDX    R6, R4, R1, 0, 4   # 0x0772
        ST_GLOBAL_IDX    R6, R4, R1, 0, 0   # 0x0776
        C_SHLI           R10, 1   # 0x077a
        LD_LOCAL         R0, 20   # 0x077c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0780
        LD_LOCAL         R1, 12   # 0x0784
        C_MOV            R14, R1   # 0x0788
        LD_LOCAL         R2, 16   # 0x078a
        C_MOV            R7, R2   # 0x078e
        BRA_PRED         0, L054a   # 0x0790
        LD_LOCAL         R14, 36   # 0x0794
        C_RET            224   # 0x0798
        ST_LOCAL         R14, 44   # 0x079a
        ST_LOCAL         R6, 48   # 0x079e
        ST_LOCAL         R5, 52   # 0x07a2
        ST_LOCAL         R3, 20   # 0x07a6
        C_MOV            R0, R1   # 0x07aa
        MOVI             R7, 1   # 0x07ac
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x07b0
        MOV_P            R7, 0, R4, R0, R0   # 0x07b4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x07b8
        BRA_PRED         0, L07de   # 0x07bc
        MOVI48           R15, 4294967295   # 0x07c0
        MOVI             R3, 8   # 0x07c6
L07ca:  ADDI             R4, R15, 2   # 0x07ca
        C_MUL_LO         R4, R3   # 0x07ce
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x07d0
        C_ADDI           R3, 8   # 0x07d4
        C_ADDI           R15, 1   # 0x07d6
        BRA_PRED         0, L07ca   # 0x07d8
        C_BRA            L07e4   # 0x07dc
L07de:  MOVI48           R15, 4294967295   # 0x07de
L07e4:  SHLI             R1, R2, 16   # 0x07e4
        LD_LOCAL         R0, 20   # 0x07e8
        C_ADD            R0, R1   # 0x07ec
        ST_LOCAL         R1, 56   # 0x07ee
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x07f2
        SHRI             R3, R2, 16   # 0x07f6
        ST_LOCAL         R3, 60   # 0x07fa
        ADDI_P           R3, 0, R3, 1   # 0x07fe
        C_NEG            R4, R0   # 0x0802
        ANDI             R1, R4, 3   # 0x0804
        ST_LOCAL         R1, 28   # 0x0808
        ADD              R4, R0, R1, R0   # 0x080c
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0810
        ADDI_P           R3, 0, R3, 1   # 0x0814
        MUL_LO           R1, R15, R15, R0   # 0x0818
        SHRI             R0, R1, 31   # 0x081c
        C_ADD            R0, R3   # 0x0820
        C_SHLI           R1, 1   # 0x0822
        ST_LOCAL         R1, 24   # 0x0824
        ADD              R3, R4, R1, R0   # 0x0828
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x082c
        ADDI_P           R0, 0, R0, 1   # 0x0830
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x0834
        BRA_PRED         0, L098c   # 0x0838
        LD_LOCAL         R1, 20   # 0x083c
        C_NEG            R0, R1   # 0x0840
        C_ANDI           R0, 3   # 0x0842
        ADD              R9, R1, R0, R0   # 0x0844
        MOVI             R10, 1   # 0x0848
        MOVI             R6, 0   # 0x084c
        SHLI             R8, R15, 1   # 0x0850
        ANDI             R13, R15, -2   # 0x0854
        ANDI             R11, R15, 1   # 0x0858
        LD_LOCAL         R0, 24   # 0x085c
        ADD              R14, R9, R0, R0   # 0x0860
        MOVI48           R0, 4294901760   # 0x0864
        MOVI             R12, 0   # 0x086a
        ST_LOCAL         R15, 32   # 0x086e
        ST_LOCAL         R8, 36   # 0x0872
        ST_LOCAL         R11, 40   # 0x0876
L087a:  SETP_EQ_NPI      P0, R0, R15, 1   # 0x087a
        BRA_PRED         4, L0890   # 0x087e
        MOVI             R5, 0   # 0x0882
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x0886
        BRA_PRED         0, L097c   # 0x088a
        C_BRA            L0938   # 0x088e
L0890:  ST_LOCAL         R12, 16   # 0x0890
        ST_LOCAL         R6, 12   # 0x0894
        MOVI             R8, 0   # 0x0898
        SHLI             R3, R10, 1   # 0x089c
        MOVI             R5, 0   # 0x08a0
L08a4:  ADD              R15, R10, R5, R0   # 0x08a4
        MUL_LO           R4, R7, R15, R0   # 0x08a8
        SRAI             R12, R4, 31   # 0x08ac
        SHRI             R12, R12, 16   # 0x08b0
        MADLO            R7, R7, R15, R12   # 0x08b4
        C_AND            R7, R0   # 0x08b8
        C_SUB            R4, R7   # 0x08ba
        ADD              R12, R14, R8, R0   # 0x08bc
        ADD              R7, R15, R4, R0   # 0x08c0
        SZ_GLOBAL_ST_16  R7, R2, R12, 0, 0   # 0x08c4
        ADD              R11, R9, R8, R0   # 0x08c8
        ADD              R6, R3, R8, R0   # 0x08cc
        ADD              R7, R6, R4, R0   # 0x08d0
        ANDI             R7, R7, 255   # 0x08d4
        SZ_GLOBAL_ST_16  R7, R2, R11, 0, 0   # 0x08d8
        C_ADDI           R15, 1   # 0x08dc
        MUL_LO           R7, R4, R15, R0   # 0x08de
        SRAI             R1, R7, 31   # 0x08e2
        SHRI             R1, R1, 16   # 0x08e6
        MAD_ACC          R1, R4, R15   # 0x08ea
        C_AND            R1, R0   # 0x08ec
        C_SUB            R7, R1   # 0x08ee
        ADDI             R1, R12, 2   # 0x08f0
        ADD              R4, R15, R7, R0   # 0x08f4
        SZ_GLOBAL_ST_16  R4, R2, R1, 0, 0   # 0x08f8
        ADDI             R1, R11, 2   # 0x08fc
        ADD              R4, R6, R7, R0   # 0x0900
        C_ADDI           R4, 2   # 0x0904
        ANDI             R4, R4, 255   # 0x0906
        SZ_GLOBAL_ST_16  R4, R2, R1, 0, 0   # 0x090a
        C_ADDI           R8, 4   # 0x090e
        C_ADDI           R5, 2   # 0x0910
        SETP_NE_NP       P0, R0, R13, R5   # 0x0912
        BRA_PRED         0, L08a4   # 0x0916
        C_ADD            R10, R5   # 0x091a
        LD_LOCAL         R15, 32   # 0x091c
        LD_LOCAL         R6, 12   # 0x0920
        LD_LOCAL         R8, 36   # 0x0924
        LD_LOCAL         R11, 40   # 0x0928
        LD_LOCAL         R12, 16   # 0x092c
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x0930
        BRA_PRED         0, L097c   # 0x0934
L0938:  MUL_LO           R1, R12, R15, R0   # 0x0938
        MUL_LO           R3, R7, R10, R0   # 0x093c
        SRAI             R4, R3, 31   # 0x0940
        SHRI             R4, R4, 16   # 0x0944
        MAD_ACC          R4, R7, R10   # 0x0948
        C_AND            R4, R0   # 0x094a
        SUB              R7, R3, R4, R0   # 0x094c
        LD_LOCAL         R3, 20   # 0x0950
        LD_LOCAL         R4, 28   # 0x0954
        C_ADD            R3, R4   # 0x0958
        C_ADD            R1, R5   # 0x095a
        C_SHLI           R1, 1   # 0x095c
        C_ADD            R1, R3   # 0x095e
        LD_LOCAL         R3, 24   # 0x0960
        C_ADD            R3, R1   # 0x0964
        ADD              R4, R7, R10, R0   # 0x0966
        SZ_GLOBAL_ST_16  R4, R2, R3, 0, 0   # 0x096a
        ADD              R3, R4, R10, R0   # 0x096e
        ANDI             R3, R3, 255   # 0x0972
        SZ_GLOBAL_ST_16  R3, R2, R1, 0, 0   # 0x0976
        C_ADDI           R10, 1   # 0x097a
L097c:  C_ADD            R14, R8   # 0x097c
        C_ADD            R9, R8   # 0x097e
        C_ADD            R6, R15   # 0x0980
        C_ADDI           R12, 1   # 0x0982
        SETP_NE_NP       P0, R0, R12, R15   # 0x0984
        BRA_PRED         0, L087a   # 0x0988
L098c:  LD_LOCAL         R0, 20   # 0x098c
        LD_LOCAL         R1, 28   # 0x0990
        C_ADD            R0, R1   # 0x0994
        LD_LOCAL         R7, 56   # 0x0996
        ADD              R1, R7, R0, R0   # 0x099a
        OR               R2, R7, R0, R0   # 0x099e
        C_ANDN           R2, R1   # 0x09a2
        AND              R3, R7, R0, R0   # 0x09a4
        C_OR             R2, R3   # 0x09a8
        LD_LOCAL         R3, 24   # 0x09aa
        C_ADD            R0, R3   # 0x09ae
        C_ADD            R3, R0   # 0x09b0
        ADD              R4, R7, R3, R0   # 0x09b2
        C_NEG            R4, R4   # 0x09b6
        C_ANDI           R4, 3   # 0x09b8
        C_ADD            R3, R4   # 0x09ba
        ADD              R4, R7, R0, R0   # 0x09bc
        OR               R5, R7, R0, R0   # 0x09c0
        C_ANDN           R5, R4   # 0x09c4
        C_AND            R0, R7   # 0x09c6
        C_OR             R0, R5   # 0x09c8
        LD_LOCAL         R5, 48   # 0x09ca
        LD_LOCAL         R6, 52   # 0x09ce
        ST_GLOBAL_IDX    R1, R6, R5, 0, 8   # 0x09d2
        ST_GLOBAL_IDX    R4, R6, R5, 0, 16   # 0x09d6
        SHRI             R1, R2, 31   # 0x09da
        LD_LOCAL         R2, 60   # 0x09de
        C_ADD            R1, R2   # 0x09e2
        ST_GLOBAL_IDX    R1, R6, R5, 0, 12   # 0x09e4
        SHRI             R0, R0, 31   # 0x09e8
        C_ADD            R0, R2   # 0x09ec
        ST_GLOBAL_IDX    R0, R6, R5, 0, 20   # 0x09ee
        ADD              R0, R7, R3, R0   # 0x09f2
        ST_GLOBAL_IDX    R0, R6, R5, 0, 24   # 0x09f6
        OR               R1, R7, R3, R0   # 0x09fa
        ANDN             R0, R1, R0, R0   # 0x09fe
        AND              R1, R7, R3, R0   # 0x0a02
        C_OR             R0, R1   # 0x0a06
        SHRI             R0, R0, 31   # 0x0a08
        C_ADD            R0, R2   # 0x0a0c
        ST_GLOBAL_IDX    R0, R6, R5, 0, 28   # 0x0a0e
        ST_GLOBAL_IDX    R15, R6, R5, 0, 0   # 0x0a12
        LD_LOCAL         R14, 44   # 0x0a16
        C_MOV            R1, R15   # 0x0a1a
        C_RET            224   # 0x0a1c
        ST_LOCAL         R14, 12   # 0x0a1e
        MOVI             R0, 0   # 0x0a22
        ST_LOCAL         R1, 16   # 0x0a26
        ADDI             R5, R1, -1   # 0x0a2a
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0a2e
        BRA_PRED         0, L0b36   # 0x0a32
        MOVI             R9, 0   # 0x0a36
        MOVI             R6, 65535   # 0x0a3a
        MOVI             R7, 2   # 0x0a3e
        MOVI             R10, 0   # 0x0a42
        MOVI             R8, 0   # 0x0a46
L0a4a:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0a4a
        BRA_PRED         0, L0abc   # 0x0a4e
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0a52
        BRA_PRED         0, L0aac   # 0x0a56
        ADD              R11, R4, R0, R0   # 0x0a5a
        MOVI             R12, 0   # 0x0a5e
L0a62:  ADD              R13, R11, R12, R0   # 0x0a62
        ADD              R15, R12, R10, R0   # 0x0a66
        SZ_GLOBAL_LD_U8  R14, R9, R15, 0, 0   # 0x0a6a
        SZ_GLOBAL_ST_8   R14, R3, R13, 0, 0   # 0x0a6e
        ADDI             R14, R15, 1   # 0x0a72
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0a76
        ADDI             R1, R13, 1   # 0x0a7a
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0a7e
        ADDI             R1, R15, 2   # 0x0a82
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0a86
        ADDI             R14, R13, 2   # 0x0a8a
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0a8e
        ADDI             R1, R15, 3   # 0x0a92
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0a96
        ADDI             R14, R13, 3   # 0x0a9a
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0a9e
        C_ADDI           R12, 4   # 0x0aa2
        SETP_NE_NP       P0, R0, R8, R12   # 0x0aa4
        BRA_PRED         0, L0a62   # 0x0aa8
L0aac:  C_ADD            R0, R8   # 0x0aac
        ADD              R1, R0, R4, R0   # 0x0aae
        MOVI             R14, 44   # 0x0ab2
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0ab6
        C_ADDI           R0, 1   # 0x0aba
L0abc:  C_ADDI           R2, 1   # 0x0abc
        ANDI             R10, R2, 7   # 0x0abe
        MOVI             R8, 4   # 0x0ac2
        SETP_LT_NP       P0, R0, R8, R10   # 0x0ac6
        BRA_PRED         0, L0ae4   # 0x0aca
        MOVI             R9, 0   # 0x0ace
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0ad2
        BRA_PRED         0, L0b02   # 0x0ad6
        MOVI             R8, 8   # 0x0ada
        MOVI             R9, 32   # 0x0ade
        C_BRA            L0b02   # 0x0ae2
L0ae4:  ADDI             R1, R10, -5   # 0x0ae4
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0ae8
        BRA_PRED         0, L0afa   # 0x0aec
        MOVI             R8, 8   # 0x0af0
        MOVI             R9, 96   # 0x0af4
        C_BRA            L0b02   # 0x0af8
L0afa:  MOVI             R8, 8   # 0x0afa
        MOVI             R9, 64   # 0x0afe
L0b02:  AND              R1, R2, R6, R0   # 0x0b02
        ANDI             R1, R1, 24   # 0x0b06
        C_ADD            R1, R9   # 0x0b0a
        LD_GLOBAL        R14, R7, 28   # 0x0b0c
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0b10
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0b14
        SHLI             R1, R1, 16   # 0x0b18
        SHRI             R14, R15, 16   # 0x0b1c
        OR               R9, R1, R14, R0   # 0x0b20
        AND              R10, R15, R6, R0   # 0x0b24
        ADD              R1, R0, R8, R0   # 0x0b28
        C_ADDI           R1, 1   # 0x0b2c
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0b2e
        BRA_PRED         0, L0a4a   # 0x0b32
L0b36:  LD_LOCAL         R1, 16   # 0x0b36
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0b3a
        BRA_PRED         0, L0bd8   # 0x0b3e
        SUB              R2, R1, R0, R0   # 0x0b42
        ANDI             R5, R2, 7   # 0x0b46
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0b4a
        C_MOV            R2, R0   # 0x0b4e
        BRA_PRED         0, L0b70   # 0x0b50
        MOVI             R6, 0   # 0x0b54
        C_MOV            R2, R0   # 0x0b58
L0b5a:  ADD              R7, R4, R2, R0   # 0x0b5a
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0b5e
        C_ADDI           R2, 1   # 0x0b62
        ADDI             R5, R5, -1   # 0x0b64
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0b68
        BRA_PRED         0, L0b5a   # 0x0b6c
L0b70:  C_SUB            R0, R1   # 0x0b70
        MOVI48           R5, 4294967288   # 0x0b72
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0b78
        BRA_PRED         0, L0bd8   # 0x0b7c
        ADDI             R0, R2, 7   # 0x0b80
        C_NEG            R1, R1   # 0x0b84
        MOVI             R2, 0   # 0x0b86
L0b8a:  ADD              R5, R4, R0, R0   # 0x0b8a
        ADDI             R6, R5, -7   # 0x0b8e
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0b92
        ADDI             R6, R5, -6   # 0x0b96
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0b9a
        ADDI             R6, R5, -5   # 0x0b9e
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0ba2
        ADDI             R6, R5, -4   # 0x0ba6
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0baa
        ADDI             R6, R5, -3   # 0x0bae
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bb2
        ADDI             R6, R5, -2   # 0x0bb6
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bba
        ADDI             R6, R5, -1   # 0x0bbe
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bc2
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0bc6
        C_ADDI           R0, 8   # 0x0bca
        ADD              R5, R1, R0, R0   # 0x0bcc
        SETP_NE_NPI      P0, R0, R5, 7   # 0x0bd0
        BRA_PRED         0, L0b8a   # 0x0bd4
L0bd8:  LD_LOCAL         R14, 12   # 0x0bd8
        C_RET            224   # 0x0bdc
        XOR              R0, R1, R2, R0   # 0x0bde
        C_ANDI           R0, 1   # 0x0be2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0be4
        C_SHRI           R2, 1   # 0x0be8
        MOVI48           R0, 4294942721   # 0x0bea
        XOR              R3, R2, R0, R0   # 0x0bf0
        MOV_P            R2, 0, R3, R0, R0   # 0x0bf4
        SHRI             R3, R1, 1   # 0x0bf8
        C_XOR            R3, R2   # 0x0bfc
        C_ANDI           R3, 1   # 0x0bfe
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0c00
        C_SHRI           R2, 1   # 0x0c04
        MOVI             R3, 32767   # 0x0c06
        C_AND            R2, R3   # 0x0c0a
        XOR              R4, R2, R0, R0   # 0x0c0c
        MOV_P            R2, 0, R4, R0, R0   # 0x0c10
        SHRI             R4, R1, 2   # 0x0c14
        C_XOR            R4, R2   # 0x0c18
        C_ANDI           R4, 1   # 0x0c1a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c1c
        C_SHRI           R2, 1   # 0x0c20
        C_AND            R2, R3   # 0x0c22
        XOR              R4, R2, R0, R0   # 0x0c24
        MOV_P            R2, 0, R4, R0, R0   # 0x0c28
        SHRI             R4, R1, 3   # 0x0c2c
        C_XOR            R4, R2   # 0x0c30
        C_ANDI           R4, 1   # 0x0c32
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c34
        C_SHRI           R2, 1   # 0x0c38
        C_AND            R2, R3   # 0x0c3a
        XOR              R4, R2, R0, R0   # 0x0c3c
        MOV_P            R2, 0, R4, R0, R0   # 0x0c40
        SHRI             R4, R1, 4   # 0x0c44
        C_XOR            R4, R2   # 0x0c48
        C_ANDI           R4, 1   # 0x0c4a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c4c
        C_SHRI           R2, 1   # 0x0c50
        C_AND            R2, R3   # 0x0c52
        XOR              R4, R2, R0, R0   # 0x0c54
        MOV_P            R2, 0, R4, R0, R0   # 0x0c58
        SHRI             R4, R1, 5   # 0x0c5c
        C_XOR            R4, R2   # 0x0c60
        C_ANDI           R4, 1   # 0x0c62
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c64
        C_SHRI           R2, 1   # 0x0c68
        C_AND            R2, R3   # 0x0c6a
        XOR              R4, R2, R0, R0   # 0x0c6c
        MOV_P            R2, 0, R4, R0, R0   # 0x0c70
        SHRI             R4, R1, 6   # 0x0c74
        C_XOR            R4, R2   # 0x0c78
        C_ANDI           R4, 1   # 0x0c7a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c7c
        C_SHRI           R2, 1   # 0x0c80
        C_AND            R2, R3   # 0x0c82
        XOR              R4, R2, R0, R0   # 0x0c84
        MOV_P            R2, 0, R4, R0, R0   # 0x0c88
        ANDI             R4, R1, 128   # 0x0c8c
        C_SHRI           R4, 7   # 0x0c90
        ANDI             R5, R2, 1   # 0x0c92
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0c96
        C_SHRI           R2, 1   # 0x0c9a
        C_AND            R2, R3   # 0x0c9c
        XOR              R4, R2, R0, R0   # 0x0c9e
        MOV_P            R4, 0, R2, R0, R0   # 0x0ca2
        SHRI             R2, R1, 8   # 0x0ca6
        C_XOR            R2, R4   # 0x0caa
        C_ANDI           R2, 1   # 0x0cac
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0cae
        C_SHRI           R4, 1   # 0x0cb2
        AND              R2, R4, R3, R0   # 0x0cb4
        XOR              R4, R2, R0, R0   # 0x0cb8
        MOV_P            R2, 0, R4, R0, R0   # 0x0cbc
        SHRI             R4, R1, 9   # 0x0cc0
        C_XOR            R4, R2   # 0x0cc4
        C_ANDI           R4, 1   # 0x0cc6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0cc8
        C_SHRI           R2, 1   # 0x0ccc
        C_AND            R2, R3   # 0x0cce
        XOR              R4, R2, R0, R0   # 0x0cd0
        MOV_P            R2, 0, R4, R0, R0   # 0x0cd4
        SHRI             R4, R1, 10   # 0x0cd8
        C_XOR            R4, R2   # 0x0cdc
        C_ANDI           R4, 1   # 0x0cde
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ce0
        C_SHRI           R2, 1   # 0x0ce4
        C_AND            R2, R3   # 0x0ce6
        XOR              R4, R2, R0, R0   # 0x0ce8
        MOV_P            R2, 0, R4, R0, R0   # 0x0cec
        SHRI             R4, R1, 11   # 0x0cf0
        C_XOR            R4, R2   # 0x0cf4
        C_ANDI           R4, 1   # 0x0cf6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0cf8
        C_SHRI           R2, 1   # 0x0cfc
        C_AND            R2, R3   # 0x0cfe
        XOR              R4, R2, R0, R0   # 0x0d00
        MOV_P            R2, 0, R4, R0, R0   # 0x0d04
        SHRI             R4, R1, 12   # 0x0d08
        C_XOR            R4, R2   # 0x0d0c
        C_ANDI           R4, 1   # 0x0d0e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d10
        C_SHRI           R2, 1   # 0x0d14
        C_AND            R2, R3   # 0x0d16
        XOR              R4, R2, R0, R0   # 0x0d18
        MOV_P            R2, 0, R4, R0, R0   # 0x0d1c
        SHRI             R4, R1, 13   # 0x0d20
        C_XOR            R4, R2   # 0x0d24
        C_ANDI           R4, 1   # 0x0d26
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d28
        C_SHRI           R2, 1   # 0x0d2c
        C_AND            R2, R3   # 0x0d2e
        XOR              R4, R2, R0, R0   # 0x0d30
        MOV_P            R2, 0, R4, R0, R0   # 0x0d34
        SHRI             R4, R1, 14   # 0x0d38
        C_XOR            R4, R2   # 0x0d3c
        C_ANDI           R4, 1   # 0x0d3e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d40
        C_SHRI           R2, 1   # 0x0d44
        C_AND            R2, R3   # 0x0d46
        XOR              R4, R2, R0, R0   # 0x0d48
        MOV_P            R2, 0, R4, R0, R0   # 0x0d4c
        MOVI             R4, 32768   # 0x0d50
        C_AND            R4, R1   # 0x0d54
        C_SHRI           R4, 15   # 0x0d56
        ANDI             R5, R2, 1   # 0x0d58
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0d5c
        C_SHRI           R2, 1   # 0x0d60
        C_AND            R2, R3   # 0x0d62
        XOR              R4, R2, R0, R0   # 0x0d64
        MOV_P            R4, 0, R2, R0, R0   # 0x0d68
        SHRI             R2, R1, 16   # 0x0d6c
        C_XOR            R2, R4   # 0x0d70
        C_ANDI           R2, 1   # 0x0d72
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d74
        C_SHRI           R4, 1   # 0x0d78
        AND              R2, R4, R3, R0   # 0x0d7a
        XOR              R4, R2, R0, R0   # 0x0d7e
        MOV_P            R2, 0, R4, R0, R0   # 0x0d82
        SHRI             R4, R1, 17   # 0x0d86
        C_XOR            R4, R2   # 0x0d8a
        C_ANDI           R4, 1   # 0x0d8c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d8e
        C_SHRI           R2, 1   # 0x0d92
        C_AND            R2, R3   # 0x0d94
        XOR              R4, R2, R0, R0   # 0x0d96
        MOV_P            R2, 0, R4, R0, R0   # 0x0d9a
        SHRI             R4, R1, 18   # 0x0d9e
        C_XOR            R4, R2   # 0x0da2
        C_ANDI           R4, 1   # 0x0da4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0da6
        C_SHRI           R2, 1   # 0x0daa
        C_AND            R2, R3   # 0x0dac
        XOR              R4, R2, R0, R0   # 0x0dae
        MOV_P            R2, 0, R4, R0, R0   # 0x0db2
        SHRI             R4, R1, 19   # 0x0db6
        C_XOR            R4, R2   # 0x0dba
        C_ANDI           R4, 1   # 0x0dbc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dbe
        C_SHRI           R2, 1   # 0x0dc2
        C_AND            R2, R3   # 0x0dc4
        XOR              R4, R2, R0, R0   # 0x0dc6
        MOV_P            R2, 0, R4, R0, R0   # 0x0dca
        SHRI             R4, R1, 20   # 0x0dce
        C_XOR            R4, R2   # 0x0dd2
        C_ANDI           R4, 1   # 0x0dd4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dd6
        C_SHRI           R2, 1   # 0x0dda
        C_AND            R2, R3   # 0x0ddc
        XOR              R4, R2, R0, R0   # 0x0dde
        MOV_P            R2, 0, R4, R0, R0   # 0x0de2
        SHRI             R4, R1, 21   # 0x0de6
        C_XOR            R4, R2   # 0x0dea
        C_ANDI           R4, 1   # 0x0dec
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dee
        C_SHRI           R2, 1   # 0x0df2
        C_AND            R2, R3   # 0x0df4
        XOR              R4, R2, R0, R0   # 0x0df6
        MOV_P            R2, 0, R4, R0, R0   # 0x0dfa
        SHRI             R4, R1, 22   # 0x0dfe
        C_XOR            R4, R2   # 0x0e02
        C_ANDI           R4, 1   # 0x0e04
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e06
        C_SHRI           R2, 1   # 0x0e0a
        C_AND            R2, R3   # 0x0e0c
        XOR              R4, R2, R0, R0   # 0x0e0e
        MOV_P            R2, 0, R4, R0, R0   # 0x0e12
        SHRI             R4, R1, 23   # 0x0e16
        C_ANDI           R4, 1   # 0x0e1a
        ANDI             R5, R2, 1   # 0x0e1c
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0e20
        C_SHRI           R2, 1   # 0x0e24
        C_AND            R2, R3   # 0x0e26
        XOR              R4, R2, R0, R0   # 0x0e28
        MOV_P            R4, 0, R2, R0, R0   # 0x0e2c
        SHRI             R2, R1, 24   # 0x0e30
        C_XOR            R2, R4   # 0x0e34
        C_ANDI           R2, 1   # 0x0e36
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0e38
        C_SHRI           R4, 1   # 0x0e3c
        AND              R2, R4, R3, R0   # 0x0e3e
        XOR              R4, R2, R0, R0   # 0x0e42
        MOV_P            R2, 0, R4, R0, R0   # 0x0e46
        SHRI             R4, R1, 25   # 0x0e4a
        C_XOR            R4, R2   # 0x0e4e
        C_ANDI           R4, 1   # 0x0e50
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e52
        C_SHRI           R2, 1   # 0x0e56
        C_AND            R2, R3   # 0x0e58
        XOR              R4, R2, R0, R0   # 0x0e5a
        MOV_P            R2, 0, R4, R0, R0   # 0x0e5e
        SHRI             R4, R1, 26   # 0x0e62
        C_XOR            R4, R2   # 0x0e66
        C_ANDI           R4, 1   # 0x0e68
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e6a
        C_SHRI           R2, 1   # 0x0e6e
        C_AND            R2, R3   # 0x0e70
        XOR              R4, R2, R0, R0   # 0x0e72
        MOV_P            R2, 0, R4, R0, R0   # 0x0e76
        SHRI             R4, R1, 27   # 0x0e7a
        C_XOR            R4, R2   # 0x0e7e
        C_ANDI           R4, 1   # 0x0e80
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e82
        C_SHRI           R2, 1   # 0x0e86
        C_AND            R2, R3   # 0x0e88
        XOR              R4, R2, R0, R0   # 0x0e8a
        MOV_P            R2, 0, R4, R0, R0   # 0x0e8e
        SHRI             R4, R1, 28   # 0x0e92
        C_XOR            R4, R2   # 0x0e96
        C_ANDI           R4, 1   # 0x0e98
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e9a
        C_SHRI           R2, 1   # 0x0e9e
        C_AND            R2, R3   # 0x0ea0
        XOR              R4, R2, R0, R0   # 0x0ea2
        MOV_P            R2, 0, R4, R0, R0   # 0x0ea6
        SHRI             R4, R1, 29   # 0x0eaa
        C_XOR            R4, R2   # 0x0eae
        C_ANDI           R4, 1   # 0x0eb0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0eb2
        C_SHRI           R2, 1   # 0x0eb6
        C_AND            R2, R3   # 0x0eb8
        XOR              R4, R2, R0, R0   # 0x0eba
        MOV_P            R2, 0, R4, R0, R0   # 0x0ebe
        SHRI             R4, R1, 30   # 0x0ec2
        C_XOR            R4, R2   # 0x0ec6
        C_SHRI           R2, 1   # 0x0ec8
        C_AND            R2, R3   # 0x0eca
        C_XOR            R0, R2   # 0x0ecc
        C_ANDI           R4, 1   # 0x0ece
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ed0
        MOV_P            R2, 0, R0, R0, R0   # 0x0ed4
        SHRI             R0, R1, 31   # 0x0ed8
        ANDI             R1, R2, 1   # 0x0edc
        SETP_EQ_NP       P0, R0, R0, R1   # 0x0ee0
        C_SHRI           R2, 1   # 0x0ee4
        AND              R0, R2, R3, R0   # 0x0ee6
        MOVI             R1, 40961   # 0x0eea
        C_XOR            R1, R0   # 0x0eee
        MOV_P            R1, 0, R0, R0, R0   # 0x0ef0
        C_RET            224   # 0x0ef4
        MOVI             R15, 2   # 0x0ef6
        LD_GLOBAL        R15, R15, 24   # 0x0efa
        SRD              R0, 3   # 0x0efe
        C_ADD            R15, R0   # 0x0f00
        ST_LOCAL         R8, 52   # 0x0f02
        ST_LOCAL         R9, 56   # 0x0f06
        ST_LOCAL         R10, 60   # 0x0f0a
        ST_LOCAL         R11, 64   # 0x0f0e
        ST_LOCAL         R12, 68   # 0x0f12
        ST_LOCAL         R13, 72   # 0x0f16
        ST_LOCAL         R14, 44   # 0x0f1a
        ST_LOCAL         R6, 40   # 0x0f1e
        ST_LOCAL         R1, 36   # 0x0f22
        MOVI             R7, 0   # 0x0f26
        ST_GLOBAL        R7, R15, 28   # 0x0f2a
        ST_GLOBAL        R7, R15, 24   # 0x0f2e
        ST_GLOBAL        R7, R15, 20   # 0x0f32
        ST_GLOBAL        R7, R15, 16   # 0x0f36
        ST_GLOBAL        R7, R15, 12   # 0x0f3a
        ST_GLOBAL        R7, R15, 8   # 0x0f3e
        ST_GLOBAL        R7, R15, 4   # 0x0f42
        C_ST_GLOBAL      R7, R15   # 0x0f46
        SZ_GLOBAL_LD_U8  R11, R2, R3, 0, 0   # 0x0f48
        LD_GLOBAL        R0, R15, 32   # 0x0f4c
        ST_LOCAL         R0, 48   # 0x0f50
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x0f54
        MOVI             R0, 0   # 0x0f58
        ST_LOCAL         R0, 20   # 0x0f5c
        ST_LOCAL         R0, 24   # 0x0f60
        ST_LOCAL         R0, 16   # 0x0f64
        ST_LOCAL         R0, 12   # 0x0f68
        ST_LOCAL         R0, 32   # 0x0f6c
        ST_LOCAL         R0, 28   # 0x0f70
        BRA_PRED         0, L11a4   # 0x0f74
        MOVI             R0, 3   # 0x0f78
        MOVI             R1, 0   # 0x0f7c
        ST_LOCAL         R1, 20   # 0x0f80
        ST_LOCAL         R1, 24   # 0x0f84
        ST_LOCAL         R1, 16   # 0x0f88
        ST_LOCAL         R1, 12   # 0x0f8c
        ST_LOCAL         R1, 32   # 0x0f90
        ST_LOCAL         R1, 28   # 0x0f94
        MOVI             R13, 0   # 0x0f98
        MOVI             R8, 0   # 0x0f9c
        C_MOV            R14, R11   # 0x0fa0
        MOVI             R9, 0   # 0x0fa2
        C_MOV            R6, R3   # 0x0fa6
L0fa8:  ANDI             R12, R14, 255   # 0x0fa8
        SETP_NE_NPI      P0, R0, R12, 44   # 0x0fac
        ADDI             R1, R6, 1   # 0x0fb0
        BRA_PRED         4, L1182   # 0x0fb4
        SETP_LT_NP       P0, R0, R0, R9   # 0x0fb8
        BRA_PRED         4, L0ff0   # 0x0fbc
        MOVI             R10, 5   # 0x0fc0
        SETP_LT_NP       P0, R0, R10, R9   # 0x0fc4
        BRA_PRED         0, L1020   # 0x0fc8
        SETP_EQ_NPI      P0, R0, R9, 4   # 0x0fcc
        BRA_PRED         0, L1094   # 0x0fd0
        SETP_EQ_NPI      P0, R0, R9, 5   # 0x0fd4
        BRA_PRED         4, L116e   # 0x0fd8
        ANDI             R9, R14, 223   # 0x0fdc
        SETP_NE_NPI      P0, R0, R9, 69   # 0x0fe0
        BRA_PRED         0, L1110   # 0x0fe4
        MOVI             R9, 3   # 0x0fe8
        BRA              L112c   # 0x0fec
L0ff0:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x0ff0
        BRA_PRED         0, L105a   # 0x0ff4
        SETP_EQ_NPI      P0, R0, R9, 2   # 0x0ff8
        BRA_PRED         0, L10c2   # 0x0ffc
        SETP_EQ_NPI      P0, R0, R9, 3   # 0x1000
        BRA_PRED         4, L116e   # 0x1004
        SETP_EQ_NPI      P0, R0, R12, 45   # 0x1008
        BRA_PRED         0, L1018   # 0x100c
        SETP_NE_NPI      P0, R0, R12, 43   # 0x1010
        BRA_PRED         0, L1148   # 0x1014
L1018:  MOVI             R9, 6   # 0x1018
        BRA              L114c   # 0x101c
L1020:  SETP_EQ_NPI      P0, R0, R9, 6   # 0x1020
        BRA_PRED         0, L10a2   # 0x1024
        SETP_EQ_NPI      P0, R0, R9, 7   # 0x1028
        BRA_PRED         4, L116e   # 0x102c
        ADDI             R14, R14, -58   # 0x1030
        ANDI             R14, R14, 255   # 0x1034
        MOVI             R9, 245   # 0x1038
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x103c
        MOVI             R9, 7   # 0x1040
        BRA_PRED         0, L116e   # 0x1044
        MOVI             R9, 1   # 0x1048
        LD_LOCAL         R14, 32   # 0x104c
        C_ADDI           R14, 1   # 0x1050
        ST_LOCAL         R14, 32   # 0x1052
        BRA              L116e   # 0x1056
L105a:  ADDI             R14, R14, -58   # 0x105a
        ANDI             R14, R14, 255   # 0x105e
        MOVI             R9, 245   # 0x1062
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x1066
        MOVI             R9, 4   # 0x106a
        BRA_PRED         0, L1166   # 0x106e
        MOVI             R9, 2   # 0x1072
        SETP_EQ_NPI      P0, R0, R12, 43   # 0x1076
        BRA_PRED         0, L1166   # 0x107a
        SETP_EQ_NPI      P0, R0, R12, 45   # 0x107e
        BRA_PRED         0, L1166   # 0x1082
        SETP_NE_NPI      P0, R0, R12, 46   # 0x1086
        BRA_PRED         0, L1158   # 0x108a
        MOVI             R9, 5   # 0x108e
        C_BRA            L1166   # 0x1092
L1094:  SETP_NE_NPI      P0, R0, R12, 46   # 0x1094
        BRA_PRED         0, L10e8   # 0x1098
        MOVI             R9, 5   # 0x109c
        C_BRA            L1104   # 0x10a0
L10a2:  ADDI             R14, R14, -58   # 0x10a2
        ANDI             R14, R14, 255   # 0x10a6
        MOVI             R9, 246   # 0x10aa
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x10ae
        MOVI             R14, 1   # 0x10b2
        MOVI             R9, 7   # 0x10b6
        SEL              R9, 0, R14, R9, R0   # 0x10ba
        C_ADDI           R7, 1   # 0x10be
        C_BRA            L116e   # 0x10c0
L10c2:  ADDI             R14, R14, -58   # 0x10c2
        ANDI             R14, R14, 255   # 0x10c6
        MOVI             R9, 246   # 0x10ca
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x10ce
        BRA_PRED         4, L1138   # 0x10d2
        SETP_EQ_NPI      P0, R0, R12, 46   # 0x10d6
        MOVI             R14, 5   # 0x10da
        MOVI             R9, 1   # 0x10de
        SEL              R9, 0, R14, R9, R0   # 0x10e2
        C_BRA            L113c   # 0x10e6
L10e8:  ADDI             R14, R14, -58   # 0x10e8
        ANDI             R14, R14, 255   # 0x10ec
        MOVI             R9, 245   # 0x10f0
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x10f4
        MOVI             R9, 4   # 0x10f8
        BRA_PRED         0, L116e   # 0x10fc
        MOVI             R9, 1   # 0x1100
L1104:  LD_LOCAL         R14, 24   # 0x1104
        C_ADDI           R14, 1   # 0x1108
        ST_LOCAL         R14, 24   # 0x110a
        C_BRA            L116e   # 0x110e
L1110:  ADDI             R14, R14, -58   # 0x1110
        ANDI             R14, R14, 255   # 0x1114
        MOVI             R9, 245   # 0x1118
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x111c
        MOVI             R9, 5   # 0x1120
        BRA_PRED         0, L116e   # 0x1124
        MOVI             R9, 1   # 0x1128
L112c:  LD_LOCAL         R14, 20   # 0x112c
        C_ADDI           R14, 1   # 0x1130
        ST_LOCAL         R14, 20   # 0x1132
        C_BRA            L116e   # 0x1136
L1138:  MOVI             R9, 4   # 0x1138
L113c:  LD_LOCAL         R14, 12   # 0x113c
        C_ADDI           R14, 1   # 0x1140
        ST_LOCAL         R14, 12   # 0x1142
        C_BRA            L116e   # 0x1146
L1148:  MOVI             R9, 1   # 0x1148
L114c:  LD_LOCAL         R14, 16   # 0x114c
        C_ADDI           R14, 1   # 0x1150
        ST_LOCAL         R14, 16   # 0x1152
        C_BRA            L116e   # 0x1156
L1158:  MOVI             R9, 1   # 0x1158
        LD_LOCAL         R14, 32   # 0x115c
        C_ADDI           R14, 1   # 0x1160
        ST_LOCAL         R14, 32   # 0x1162
L1166:  C_ADDI           R8, 1   # 0x1166
        C_MOV            R13, R8   # 0x1168
        ST_LOCAL         R8, 28   # 0x116a
L116e:  SZ_GLOBAL_LD_U8  R14, R2, R6, 0, 1   # 0x116e
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1172
        BRA_PRED         0, L1182   # 0x1176
        SETP_EQ_NPI      P0, R0, R9, 1   # 0x117a
        BRA_PRED         4, L119e   # 0x117e
L1182:  LD_GLOBAL_IDX    R6, R15, R9, 1, 0   # 0x1182
        C_ADDI           R6, 1   # 0x1186
        ST_GLOBAL_IDX    R6, R15, R9, 1, 0   # 0x1188
        SZ_GLOBAL_LD_U8  R14, R2, R1, 0, 0   # 0x118c
        MOVI             R9, 0   # 0x1190
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1194
        C_MOV            R8, R13   # 0x1198
        BRA_PRED         0, L11a4   # 0x119a
L119e:  C_MOV            R6, R1   # 0x119e
        BRA              L0fa8   # 0x11a0
L11a4:  LD_LOCAL         R1, 36   # 0x11a4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x11a8
        SHLI             R0, R2, 16   # 0x11ac
        LD_LOCAL         R6, 40   # 0x11b0
        SHLI             R6, R6, 16   # 0x11b4
        ST_LOCAL         R6, 40   # 0x11b8
        ADD              R6, R3, R1, R0   # 0x11bc
        SHRI             R12, R2, 16   # 0x11c0
        BRA_PRED         0, L123e   # 0x11c4
        ADD              R8, R3, R0, R0   # 0x11c8
        LD_LOCAL         R1, 40   # 0x11cc
        SRAI             R1, R1, 16   # 0x11d0
        ADD              R14, R1, R0, R0   # 0x11d4
        C_ADD            R8, R1   # 0x11d8
        C_NOT            R8, R8   # 0x11da
        C_MOV            R11, R3   # 0x11dc
L11de:  SZ_GLOBAL_LD_U8  R9, R2, R11, 0, 0   # 0x11de
        SETP_EQ_NPI      P0, R0, R9, 44   # 0x11e2
        BRA_PRED         0, L11f0   # 0x11e6
        C_XOR            R9, R4   # 0x11ea
        SZ_GLOBAL_ST_8   R9, R2, R11, 0, 0   # 0x11ec
L11f0:  ADD              R9, R1, R11, R0   # 0x11f0
        OR               R10, R0, R9, R0   # 0x11f4
        C_AND            R10, R8   # 0x11f8
        AND              R13, R0, R9, R0   # 0x11fa
        C_OR             R10, R13   # 0x11fe
        C_ADD            R11, R14   # 0x1200
        ADD              R13, R0, R6, R0   # 0x1202
        SETP_LT_U_NP     P0, R0, R11, R13   # 0x1206
        OR               R11, R0, R6, R0   # 0x120a
        C_ANDN           R11, R13   # 0x120e
        AND              R13, R0, R6, R0   # 0x1210
        C_OR             R11, R13   # 0x1214
        SHRI             R11, R11, 31   # 0x1216
        SHRI             R10, R10, 31   # 0x121a
        SETP_EQ_NP       P1, R0, R10, R11   # 0x121e
        C_ADD            R11, R12   # 0x1222
        C_ADD            R10, R12   # 0x1224
        SETP_LT_U_NP     P2, R0, R10, R11   # 0x1226
        C_SUB            R8, R1   # 0x122a
        C_MOV            R11, R9   # 0x122c
        BRA_PRED         2, L11de   # 0x122e
        PAND             P0, 1, 0   # 0x1232
        C_MOV            R11, R9   # 0x1234
        BRA_PRED         0, L11de   # 0x1236
        SZ_GLOBAL_LD_U8  R11, R2, R3, 0, 0   # 0x123a
L123e:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x123e
        BRA_PRED         0, L1448   # 0x1242
        MOVI             R9, 0   # 0x1246
        MOVI             R4, 3   # 0x124a
        MOVI             R1, 5   # 0x124e
        C_MOV            R13, R3   # 0x1252
L1254:  ANDI             R14, R11, 255   # 0x1254
        SETP_NE_NPI      P0, R0, R14, 44   # 0x1258
        ADDI             R8, R13, 1   # 0x125c
        BRA_PRED         4, L1428   # 0x1260
        SETP_LT_NP       P0, R0, R4, R9   # 0x1264
        BRA_PRED         4, L1298   # 0x1268
        SETP_LT_NP       P0, R0, R1, R9   # 0x126c
        BRA_PRED         0, L12c8   # 0x1270
        SETP_EQ_NPI      P0, R0, R9, 4   # 0x1274
        BRA_PRED         0, L133c   # 0x1278
        SETP_EQ_NPI      P0, R0, R9, 5   # 0x127c
        BRA_PRED         4, L1414   # 0x1280
        ANDI             R14, R11, 223   # 0x1284
        SETP_NE_NPI      P0, R0, R14, 69   # 0x1288
        BRA_PRED         0, L13b4   # 0x128c
        MOVI             R9, 3   # 0x1290
        BRA              L13d0   # 0x1294
L1298:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x1298
        BRA_PRED         0, L1302   # 0x129c
        SETP_EQ_NPI      P0, R0, R9, 2   # 0x12a0
        BRA_PRED         0, L136a   # 0x12a4
        SETP_EQ_NPI      P0, R0, R9, 3   # 0x12a8
        BRA_PRED         4, L1414   # 0x12ac
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x12b0
        BRA_PRED         0, L12c0   # 0x12b4
        SETP_NE_NPI      P0, R0, R14, 43   # 0x12b8
        BRA_PRED         0, L13ec   # 0x12bc
L12c0:  MOVI             R9, 6   # 0x12c0
        BRA              L13f0   # 0x12c4
L12c8:  SETP_EQ_NPI      P0, R0, R9, 6   # 0x12c8
        BRA_PRED         0, L134a   # 0x12cc
        SETP_EQ_NPI      P0, R0, R9, 7   # 0x12d0
        BRA_PRED         4, L1414   # 0x12d4
        ADDI             R14, R11, -58   # 0x12d8
        ANDI             R14, R14, 255   # 0x12dc
        MOVI             R9, 245   # 0x12e0
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x12e4
        MOVI             R9, 7   # 0x12e8
        BRA_PRED         0, L1414   # 0x12ec
        MOVI             R9, 1   # 0x12f0
        LD_LOCAL         R14, 32   # 0x12f4
        C_ADDI           R14, 1   # 0x12f8
        ST_LOCAL         R14, 32   # 0x12fa
        BRA              L1414   # 0x12fe
L1302:  ADDI             R9, R11, -58   # 0x1302
        ANDI             R9, R9, 255   # 0x1306
        MOVI             R10, 245   # 0x130a
        SETP_LT_U_NP     P0, R0, R10, R9   # 0x130e
        MOVI             R9, 4   # 0x1312
        BRA_PRED         0, L140a   # 0x1316
        MOVI             R9, 2   # 0x131a
        SETP_EQ_NPI      P0, R0, R14, 43   # 0x131e
        BRA_PRED         0, L140a   # 0x1322
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x1326
        BRA_PRED         0, L140a   # 0x132a
        SETP_NE_NPI      P0, R0, R14, 46   # 0x132e
        BRA_PRED         0, L13fc   # 0x1332
        MOVI             R9, 5   # 0x1336
        C_BRA            L140a   # 0x133a
L133c:  SETP_NE_NPI      P0, R0, R14, 46   # 0x133c
        BRA_PRED         0, L138c   # 0x1340
        MOVI             R9, 5   # 0x1344
        C_BRA            L13a8   # 0x1348
L134a:  ADDI             R14, R11, -58   # 0x134a
        ANDI             R14, R14, 255   # 0x134e
        MOVI             R9, 246   # 0x1352
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x1356
        MOVI             R14, 1   # 0x135a
        MOVI             R9, 7   # 0x135e
        SEL              R9, 0, R14, R9, R0   # 0x1362
        C_ADDI           R7, 1   # 0x1366
        C_BRA            L1414   # 0x1368
L136a:  ADDI             R9, R11, -58   # 0x136a
        ANDI             R9, R9, 255   # 0x136e
        MOVI             R10, 246   # 0x1372
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x1376
        BRA_PRED         4, L13dc   # 0x137a
        SETP_EQ_NPI      P0, R0, R14, 46   # 0x137e
        MOVI             R14, 1   # 0x1382
        SEL              R9, 0, R1, R14, R0   # 0x1386
        C_BRA            L13e0   # 0x138a
L138c:  ADDI             R14, R11, -58   # 0x138c
        ANDI             R14, R14, 255   # 0x1390
        MOVI             R9, 245   # 0x1394
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x1398
        MOVI             R9, 4   # 0x139c
        BRA_PRED         0, L1414   # 0x13a0
        MOVI             R9, 1   # 0x13a4
L13a8:  LD_LOCAL         R14, 24   # 0x13a8
        C_ADDI           R14, 1   # 0x13ac
        ST_LOCAL         R14, 24   # 0x13ae
        C_BRA            L1414   # 0x13b2
L13b4:  ADDI             R14, R11, -58   # 0x13b4
        ANDI             R14, R14, 255   # 0x13b8
        MOVI             R9, 245   # 0x13bc
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x13c0
        MOVI             R9, 5   # 0x13c4
        BRA_PRED         0, L1414   # 0x13c8
        MOVI             R9, 1   # 0x13cc
L13d0:  LD_LOCAL         R14, 20   # 0x13d0
        C_ADDI           R14, 1   # 0x13d4
        ST_LOCAL         R14, 20   # 0x13d6
        C_BRA            L1414   # 0x13da
L13dc:  MOVI             R9, 4   # 0x13dc
L13e0:  LD_LOCAL         R14, 12   # 0x13e0
        C_ADDI           R14, 1   # 0x13e4
        ST_LOCAL         R14, 12   # 0x13e6
        C_BRA            L1414   # 0x13ea
L13ec:  MOVI             R9, 1   # 0x13ec
L13f0:  LD_LOCAL         R14, 16   # 0x13f0
        C_ADDI           R14, 1   # 0x13f4
        ST_LOCAL         R14, 16   # 0x13f6
        C_BRA            L1414   # 0x13fa
L13fc:  MOVI             R9, 1   # 0x13fc
        LD_LOCAL         R14, 32   # 0x1400
        C_ADDI           R14, 1   # 0x1404
        ST_LOCAL         R14, 32   # 0x1406
L140a:  LD_LOCAL         R14, 28   # 0x140a
        C_ADDI           R14, 1   # 0x140e
        ST_LOCAL         R14, 28   # 0x1410
L1414:  SZ_GLOBAL_LD_U8  R11, R2, R13, 0, 1   # 0x1414
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x1418
        BRA_PRED         0, L1428   # 0x141c
        SETP_EQ_NPI      P0, R0, R9, 1   # 0x1420
        BRA_PRED         4, L1442   # 0x1424
L1428:  LD_GLOBAL_IDX    R14, R15, R9, 1, 0   # 0x1428
        C_ADDI           R14, 1   # 0x142c
        ST_GLOBAL_IDX    R14, R15, R9, 1, 0   # 0x142e
        SZ_GLOBAL_LD_U8  R11, R2, R8, 0, 0   # 0x1432
        MOVI             R9, 0   # 0x1436
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x143a
        BRA_PRED         0, L1448   # 0x143e
L1442:  C_MOV            R13, R8   # 0x1442
        BRA              L1254   # 0x1444
L1448:  LD_LOCAL         R1, 36   # 0x1448
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x144c
        BRA_PRED         0, L14c4   # 0x1450
        ADD              R14, R3, R0, R0   # 0x1454
        LD_LOCAL         R1, 40   # 0x1458
        SRAI             R1, R1, 16   # 0x145c
        ADD              R4, R1, R0, R0   # 0x1460
        C_ADD            R14, R1   # 0x1464
        C_NOT            R14, R14   # 0x1466
L1468:  SZ_GLOBAL_LD_U8  R8, R2, R3, 0, 0   # 0x1468
        SETP_EQ_NPI      P0, R0, R8, 44   # 0x146c
        BRA_PRED         0, L147a   # 0x1470
        C_XOR            R8, R5   # 0x1474
        SZ_GLOBAL_ST_8   R8, R2, R3, 0, 0   # 0x1476
L147a:  ADD              R8, R1, R3, R0   # 0x147a
        OR               R9, R0, R8, R0   # 0x147e
        C_AND            R9, R14   # 0x1482
        AND              R10, R0, R8, R0   # 0x1484
        C_OR             R9, R10   # 0x1488
        C_ADD            R3, R4   # 0x148a
        ADD              R10, R0, R6, R0   # 0x148c
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x1490
        OR               R3, R0, R6, R0   # 0x1494
        C_ANDN           R3, R10   # 0x1498
        AND              R10, R0, R6, R0   # 0x149a
        C_OR             R3, R10   # 0x149e
        SHRI             R3, R3, 31   # 0x14a0
        SHRI             R9, R9, 31   # 0x14a4
        SETP_EQ_NP       P1, R0, R9, R3   # 0x14a8
        C_ADD            R3, R12   # 0x14ac
        C_ADD            R9, R12   # 0x14ae
        SETP_LT_U_NP     P2, R0, R9, R3   # 0x14b0
        C_SUB            R14, R1   # 0x14b4
        C_MOV            R3, R8   # 0x14b6
        BRA_PRED         2, L1468   # 0x14b8
        PAND             P0, 1, 0   # 0x14bc
        C_MOV            R3, R8   # 0x14be
        BRA_PRED         0, L1468   # 0x14c0
L14c4:  MOVI             R0, 65535   # 0x14c4
        LD_LOCAL         R1, 48   # 0x14c8
        AND              R2, R1, R0, R0   # 0x14cc
        C_LD_GLOBAL      R1, R15   # 0x14d0
        CALL             R14, 129924   # 0x14d2
        MOVI             R15, 2   # 0x14d6
        LD_GLOBAL        R15, R15, 24   # 0x14da
        SRD              R3, 3   # 0x14de
        C_ADD            R15, R3   # 0x14e0
        C_MOV            R2, R1   # 0x14e2
        LD_LOCAL         R1, 28   # 0x14e4
        CALL             R14, 129913   # 0x14e8
        MOVI             R15, 2   # 0x14ec
        LD_GLOBAL        R15, R15, 24   # 0x14f0
        SRD              R3, 3   # 0x14f4
        C_ADD            R15, R3   # 0x14f6
        C_MOV            R2, R1   # 0x14f8
        LD_GLOBAL        R1, R15, 4   # 0x14fa
        CALL             R14, 129902   # 0x14fe
        MOVI             R15, 2   # 0x1502
        LD_GLOBAL        R15, R15, 24   # 0x1506
        SRD              R3, 3   # 0x150a
        C_ADD            R15, R3   # 0x150c
        C_MOV            R2, R1   # 0x150e
        LD_LOCAL         R1, 32   # 0x1510
        CALL             R14, 129891   # 0x1514
        MOVI             R15, 2   # 0x1518
        LD_GLOBAL        R15, R15, 24   # 0x151c
        SRD              R3, 3   # 0x1520
        C_ADD            R15, R3   # 0x1522
        C_MOV            R2, R1   # 0x1524
        LD_GLOBAL        R1, R15, 8   # 0x1526
        CALL             R14, 129880   # 0x152a
        MOVI             R15, 2   # 0x152e
        LD_GLOBAL        R15, R15, 24   # 0x1532
        SRD              R3, 3   # 0x1536
        C_ADD            R15, R3   # 0x1538
        C_MOV            R2, R1   # 0x153a
        LD_LOCAL         R1, 12   # 0x153c
        CALL             R14, 129869   # 0x1540
        MOVI             R15, 2   # 0x1544
        LD_GLOBAL        R15, R15, 24   # 0x1548
        SRD              R3, 3   # 0x154c
        C_ADD            R15, R3   # 0x154e
        C_MOV            R2, R1   # 0x1550
        LD_GLOBAL        R1, R15, 12   # 0x1552
        CALL             R14, 129858   # 0x1556
        MOVI             R15, 2   # 0x155a
        LD_GLOBAL        R15, R15, 24   # 0x155e
        SRD              R3, 3   # 0x1562
        C_ADD            R15, R3   # 0x1564
        C_MOV            R2, R1   # 0x1566
        LD_LOCAL         R1, 16   # 0x1568
        CALL             R14, 129847   # 0x156c
        MOVI             R15, 2   # 0x1570
        LD_GLOBAL        R15, R15, 24   # 0x1574
        SRD              R3, 3   # 0x1578
        C_ADD            R15, R3   # 0x157a
        C_MOV            R2, R1   # 0x157c
        LD_GLOBAL        R1, R15, 16   # 0x157e
        CALL             R14, 129836   # 0x1582
        MOVI             R15, 2   # 0x1586
        LD_GLOBAL        R15, R15, 24   # 0x158a
        SRD              R3, 3   # 0x158e
        C_ADD            R15, R3   # 0x1590
        C_MOV            R2, R1   # 0x1592
        LD_LOCAL         R1, 24   # 0x1594
        CALL             R14, 129825   # 0x1598
        MOVI             R15, 2   # 0x159c
        LD_GLOBAL        R15, R15, 24   # 0x15a0
        SRD              R3, 3   # 0x15a4
        C_ADD            R15, R3   # 0x15a6
        C_MOV            R2, R1   # 0x15a8
        LD_GLOBAL        R1, R15, 20   # 0x15aa
        CALL             R14, 129814   # 0x15ae
        MOVI             R15, 2   # 0x15b2
        LD_GLOBAL        R15, R15, 24   # 0x15b6
        SRD              R3, 3   # 0x15ba
        C_ADD            R15, R3   # 0x15bc
        C_MOV            R2, R1   # 0x15be
        LD_LOCAL         R1, 20   # 0x15c0
        CALL             R14, 129803   # 0x15c4
        MOVI             R15, 2   # 0x15c8
        LD_GLOBAL        R15, R15, 24   # 0x15cc
        SRD              R3, 3   # 0x15d0
        C_ADD            R15, R3   # 0x15d2
        C_MOV            R2, R1   # 0x15d4
        LD_GLOBAL        R1, R15, 24   # 0x15d6
        CALL             R14, 129792   # 0x15da
        MOVI             R15, 2   # 0x15de
        LD_GLOBAL        R15, R15, 24   # 0x15e2
        SRD              R3, 3   # 0x15e6
        C_ADD            R15, R3   # 0x15e8
        C_MOV            R2, R1   # 0x15ea
        C_MOV            R1, R7   # 0x15ec
        CALL             R14, 129782   # 0x15ee
        MOVI             R15, 2   # 0x15f2
        LD_GLOBAL        R15, R15, 24   # 0x15f6
        SRD              R3, 3   # 0x15fa
        C_ADD            R15, R3   # 0x15fc
        C_MOV            R2, R1   # 0x15fe
        LD_GLOBAL        R1, R15, 28   # 0x1600
        CALL             R14, 129771   # 0x1604
        MOVI             R15, 2   # 0x1608
        LD_GLOBAL        R15, R15, 24   # 0x160c
        SRD              R3, 3   # 0x1610
        C_ADD            R15, R3   # 0x1612
        C_MOV            R2, R1   # 0x1614
        MOVI             R1, 0   # 0x1616
        CALL             R14, 129760   # 0x161a
        MOVI             R15, 2   # 0x161e
        LD_GLOBAL        R15, R15, 24   # 0x1622
        SRD              R3, 3   # 0x1626
        C_ADD            R15, R3   # 0x1628
        LD_LOCAL         R14, 44   # 0x162a
        LD_LOCAL         R13, 72   # 0x162e
        LD_LOCAL         R12, 68   # 0x1632
        LD_LOCAL         R11, 64   # 0x1636
        LD_LOCAL         R10, 60   # 0x163a
        LD_LOCAL         R9, 56   # 0x163e
        LD_LOCAL         R8, 52   # 0x1642
        C_RET            224   # 0x1646
        XOR              R0, R2, R1, R0   # 0x1648
        C_ANDI           R0, 1   # 0x164c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x164e
        C_SHRI           R2, 1   # 0x1652
        MOVI48           R3, 4294942721   # 0x1654
        XOR              R0, R2, R3, R0   # 0x165a
        MOV_P            R2, 0, R0, R0, R0   # 0x165e
        SHRI             R0, R1, 1   # 0x1662
        C_XOR            R0, R2   # 0x1666
        C_ANDI           R0, 1   # 0x1668
        SETP_NE_NPI      P0, R0, R0, 0   # 0x166a
        C_SHRI           R2, 1   # 0x166e
        MOVI             R0, 32767   # 0x1670
        C_AND            R2, R0   # 0x1674
        XOR              R4, R2, R3, R0   # 0x1676
        MOV_P            R2, 0, R4, R0, R0   # 0x167a
        SHRI             R4, R1, 2   # 0x167e
        C_XOR            R4, R2   # 0x1682
        C_ANDI           R4, 1   # 0x1684
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1686
        C_SHRI           R2, 1   # 0x168a
        C_AND            R2, R0   # 0x168c
        XOR              R4, R2, R3, R0   # 0x168e
        MOV_P            R2, 0, R4, R0, R0   # 0x1692
        SHRI             R4, R1, 3   # 0x1696
        C_XOR            R4, R2   # 0x169a
        C_ANDI           R4, 1   # 0x169c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x169e
        C_SHRI           R2, 1   # 0x16a2
        C_AND            R2, R0   # 0x16a4
        XOR              R4, R2, R3, R0   # 0x16a6
        MOV_P            R2, 0, R4, R0, R0   # 0x16aa
        SHRI             R4, R1, 4   # 0x16ae
        C_XOR            R4, R2   # 0x16b2
        C_ANDI           R4, 1   # 0x16b4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16b6
        C_SHRI           R2, 1   # 0x16ba
        C_AND            R2, R0   # 0x16bc
        XOR              R4, R2, R3, R0   # 0x16be
        MOV_P            R2, 0, R4, R0, R0   # 0x16c2
        SHRI             R4, R1, 5   # 0x16c6
        C_XOR            R4, R2   # 0x16ca
        C_ANDI           R4, 1   # 0x16cc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16ce
        C_SHRI           R2, 1   # 0x16d2
        C_AND            R2, R0   # 0x16d4
        XOR              R4, R2, R3, R0   # 0x16d6
        MOV_P            R2, 0, R4, R0, R0   # 0x16da
        SHRI             R4, R1, 6   # 0x16de
        C_XOR            R4, R2   # 0x16e2
        C_ANDI           R4, 1   # 0x16e4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16e6
        C_SHRI           R2, 1   # 0x16ea
        C_AND            R2, R0   # 0x16ec
        XOR              R4, R2, R3, R0   # 0x16ee
        MOV_P            R2, 0, R4, R0, R0   # 0x16f2
        ANDI             R4, R1, 128   # 0x16f6
        C_SHRI           R4, 7   # 0x16fa
        ANDI             R5, R2, 1   # 0x16fc
        SETP_EQ_NP       P0, R0, R4, R5   # 0x1700
        C_SHRI           R2, 1   # 0x1704
        C_AND            R2, R0   # 0x1706
        XOR              R4, R2, R3, R0   # 0x1708
        MOV_P            R4, 0, R2, R0, R0   # 0x170c
        SHRI             R2, R1, 8   # 0x1710
        C_XOR            R2, R4   # 0x1714
        C_ANDI           R2, 1   # 0x1716
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1718
        C_SHRI           R4, 1   # 0x171c
        AND              R2, R4, R0, R0   # 0x171e
        XOR              R4, R2, R3, R0   # 0x1722
        MOV_P            R2, 0, R4, R0, R0   # 0x1726
        SHRI             R4, R1, 9   # 0x172a
        C_XOR            R4, R2   # 0x172e
        C_ANDI           R4, 1   # 0x1730
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1732
        C_SHRI           R2, 1   # 0x1736
        C_AND            R2, R0   # 0x1738
        XOR              R4, R2, R3, R0   # 0x173a
        MOV_P            R2, 0, R4, R0, R0   # 0x173e
        SHRI             R4, R1, 10   # 0x1742
        C_XOR            R4, R2   # 0x1746
        C_ANDI           R4, 1   # 0x1748
        SETP_NE_NPI      P0, R0, R4, 0   # 0x174a
        C_SHRI           R2, 1   # 0x174e
        C_AND            R2, R0   # 0x1750
        XOR              R4, R2, R3, R0   # 0x1752
        MOV_P            R2, 0, R4, R0, R0   # 0x1756
        SHRI             R4, R1, 11   # 0x175a
        C_XOR            R4, R2   # 0x175e
        C_ANDI           R4, 1   # 0x1760
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1762
        C_SHRI           R2, 1   # 0x1766
        C_AND            R2, R0   # 0x1768
        XOR              R4, R2, R3, R0   # 0x176a
        MOV_P            R2, 0, R4, R0, R0   # 0x176e
        SHRI             R4, R1, 12   # 0x1772
        C_XOR            R4, R2   # 0x1776
        C_ANDI           R4, 1   # 0x1778
        SETP_NE_NPI      P0, R0, R4, 0   # 0x177a
        C_SHRI           R2, 1   # 0x177e
        C_AND            R2, R0   # 0x1780
        XOR              R4, R2, R3, R0   # 0x1782
        MOV_P            R2, 0, R4, R0, R0   # 0x1786
        SHRI             R4, R1, 13   # 0x178a
        C_XOR            R4, R2   # 0x178e
        C_ANDI           R4, 1   # 0x1790
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1792
        C_SHRI           R2, 1   # 0x1796
        C_AND            R2, R0   # 0x1798
        XOR              R4, R2, R3, R0   # 0x179a
        MOV_P            R2, 0, R4, R0, R0   # 0x179e
        SHRI             R4, R1, 14   # 0x17a2
        C_XOR            R4, R2   # 0x17a6
        C_SHRI           R2, 1   # 0x17a8
        C_AND            R2, R0   # 0x17aa
        C_XOR            R3, R2   # 0x17ac
        C_ANDI           R4, 1   # 0x17ae
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17b0
        MOV_P            R2, 0, R3, R0, R0   # 0x17b4
        MOVI             R3, 32768   # 0x17b8
        C_AND            R1, R3   # 0x17bc
        C_SHRI           R1, 15   # 0x17be
        ANDI             R3, R2, 1   # 0x17c0
        SETP_EQ_NP       P0, R0, R1, R3   # 0x17c4
        C_SHRI           R2, 1   # 0x17c8
        C_AND            R0, R2   # 0x17ca
        MOVI             R1, 40961   # 0x17cc
        C_XOR            R1, R0   # 0x17d0
        MOV_P            R1, 0, R0, R0, R0   # 0x17d2
        C_RET            224   # 0x17d6
        ST_LOCAL         R8, 72   # 0x17d8
        ST_LOCAL         R9, 76   # 0x17dc
        ST_LOCAL         R10, 80   # 0x17e0
        ST_LOCAL         R11, 84   # 0x17e4
        ST_LOCAL         R12, 88   # 0x17e8
        ST_LOCAL         R13, 92   # 0x17ec
        ST_LOCAL         R14, 56   # 0x17f0
        ST_LOCAL         R4, 60   # 0x17f4
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x17f8
        SHLI             R0, R0, 16   # 0x17fc
        ST_LOCAL         R0, 40   # 0x1800
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1804
        ST_LOCAL         R0, 44   # 0x1808
        SHRI             R0, R0, 16   # 0x180c
        ST_LOCAL         R0, 68   # 0x1810
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1814
        SHLI             R0, R0, 16   # 0x1818
        LD_GLOBAL_IDX    R7, R1, R2, 0, 8   # 0x181c
        SHRI             R4, R7, 16   # 0x1820
        C_OR             R0, R4   # 0x1824
        LD_GLOBAL_IDX    R4, R1, R2, 0, 28   # 0x1826
        SHLI             R4, R4, 16   # 0x182a
        LD_GLOBAL_IDX    R5, R1, R2, 0, 24   # 0x182e
        SHRI             R6, R5, 16   # 0x1832
        OR               R8, R4, R6, R0   # 0x1836
        MOVI             R6, 65535   # 0x183a
        AND              R4, R7, R6, R0   # 0x183e
        C_AND            R5, R6   # 0x1842
        ST_LOCAL         R5, 16   # 0x1844
        LD_GLOBAL_IDX    R1, R1, R2, 0, 0   # 0x1848
        ST_LOCAL         R3, 48   # 0x184c
        ORI              R2, R3, -4096   # 0x1850
        ST_LOCAL         R2, 28   # 0x1854
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1858
        ANDI             R10, R1, -2   # 0x185c
        ANDI             R2, R1, 1   # 0x1860
        ST_LOCAL         R2, 24   # 0x1864
        ADDI             R2, R1, -1   # 0x1868
        ST_LOCAL         R2, 20   # 0x186c
        ANDI             R2, R1, -4   # 0x1870
        ST_LOCAL         R2, 52   # 0x1874
        MOVI             R9, 0   # 0x1878
        BRA_PRED         0, L1ae2   # 0x187c
        ANDI             R2, R1, 3   # 0x1880
        MOVI             R5, 0   # 0x1884
        MOVI             R6, 0   # 0x1888
        LD_LOCAL         R7, 48   # 0x188c
        LD_LOCAL         R14, 52   # 0x1890
L1894:  LD_LOCAL         R3, 20   # 0x1894
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1898
        MOVI             R3, 0   # 0x189c
        BRA_PRED         0, L18e8   # 0x18a0
L18a4:  ADD              R15, R5, R3, R0   # 0x18a4
        C_SHLI           R15, 1   # 0x18a8
        C_ADD            R15, R4   # 0x18aa
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x18ac
        C_ADD            R9, R7   # 0x18b0
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x18b2
        ADDI             R9, R15, 2   # 0x18b6
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18ba
        C_ADD            R11, R7   # 0x18be
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x18c0
        ADDI             R9, R15, 4   # 0x18c4
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18c8
        C_ADD            R11, R7   # 0x18cc
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x18ce
        C_ADDI           R15, 6   # 0x18d2
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x18d4
        C_ADD            R9, R7   # 0x18d8
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x18da
        C_ADDI           R3, 4   # 0x18de
        SETP_NE_NP       P0, R0, R14, R3   # 0x18e0
        BRA_PRED         0, L18a4   # 0x18e4
L18e8:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x18e8
        BRA_PRED         0, L1912   # 0x18ec
        C_ADD            R3, R5   # 0x18f0
        C_MOV            R15, R2   # 0x18f2
L18f4:  SHLI             R9, R3, 1   # 0x18f4
        C_ADD            R9, R4   # 0x18f8
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18fa
        C_ADD            R11, R7   # 0x18fe
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x1900
        C_ADDI           R3, 1   # 0x1904
        ADDI             R15, R15, -1   # 0x1906
        SETP_NE_NPI      P0, R0, R15, 0   # 0x190a
        BRA_PRED         0, L18f4   # 0x190e
L1912:  C_ADD            R5, R1   # 0x1912
        C_ADDI           R6, 1   # 0x1914
        SETP_NE_NP       P0, R0, R6, R1   # 0x1916
        BRA_PRED         0, L1894   # 0x191a
        MOVI             R5, 0   # 0x191e
        SHLI             R3, R7, 16   # 0x1922
        SRAI             R15, R3, 16   # 0x1926
        MOVI             R11, 0   # 0x192a
        LD_LOCAL         R7, 16   # 0x192e
L1932:  LD_LOCAL         R3, 20   # 0x1932
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1936
        MOVI             R6, 0   # 0x193a
        BRA_PRED         0, L19ac   # 0x193e
L1942:  ADD              R3, R5, R6, R0   # 0x1942
        SHLI             R9, R3, 2   # 0x1946
        C_ADD            R9, R7   # 0x194a
        SHLI             R12, R3, 1   # 0x194c
        C_ADD            R12, R4   # 0x1950
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x1952
        C_MUL_LO         R12, R15   # 0x1956
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x1958
        ADDI             R9, R3, 1   # 0x195c
        SHLI             R12, R9, 2   # 0x1960
        C_ADD            R12, R7   # 0x1964
        C_SHLI           R9, 1   # 0x1966
        C_ADD            R9, R4   # 0x1968
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x196a
        C_MUL_LO         R9, R15   # 0x196e
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x1970
        ADDI             R9, R3, 2   # 0x1974
        SHLI             R12, R9, 2   # 0x1978
        C_ADD            R12, R7   # 0x197c
        C_SHLI           R9, 1   # 0x197e
        C_ADD            R9, R4   # 0x1980
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1982
        C_MUL_LO         R9, R15   # 0x1986
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x1988
        C_ADDI           R3, 3   # 0x198c
        SHLI             R9, R3, 2   # 0x198e
        C_ADD            R9, R7   # 0x1992
        C_SHLI           R3, 1   # 0x1994
        C_ADD            R3, R4   # 0x1996
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1998
        C_MUL_LO         R3, R15   # 0x199c
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x199e
        C_ADDI           R6, 4   # 0x19a2
        SETP_NE_NP       P0, R0, R14, R6   # 0x19a4
        BRA_PRED         0, L1942   # 0x19a8
L19ac:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x19ac
        BRA_PRED         0, L19de   # 0x19b0
        ADD              R3, R6, R5, R0   # 0x19b4
        C_MOV            R6, R2   # 0x19b8
L19ba:  SHLI             R9, R3, 2   # 0x19ba
        C_ADD            R9, R7   # 0x19be
        SHLI             R12, R3, 1   # 0x19c0
        C_ADD            R12, R4   # 0x19c4
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x19c6
        C_MUL_LO         R12, R15   # 0x19ca
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x19cc
        C_ADDI           R3, 1   # 0x19d0
        ADDI             R6, R6, -1   # 0x19d2
        SETP_NE_NPI      P0, R0, R6, 0   # 0x19d6
        BRA_PRED         0, L19ba   # 0x19da
L19de:  C_ADD            R5, R1   # 0x19de
        C_ADDI           R11, 1   # 0x19e0
        SETP_NE_NP       P0, R0, R11, R1   # 0x19e2
        BRA_PRED         0, L1932   # 0x19e6
        MOVI             R12, 10   # 0x19ea
        MOVI             R2, 0   # 0x19ee
        MOVI             R14, 0   # 0x19f2
        MOVI             R9, 0   # 0x19f6
        MOVI             R11, 0   # 0x19fa
        MOVI             R13, 0   # 0x19fe
        MOVI             R15, 0   # 0x1a02
L1a06:  ST_LOCAL         R14, 36   # 0x1a06
        ST_LOCAL         R2, 32   # 0x1a0a
        LD_LOCAL         R3, 20   # 0x1a0e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1a12
        BRA_PRED         0, L1a8a   # 0x1a16
        MOVI             R6, 0   # 0x1a1a
        C_MOV            R3, R11   # 0x1a1e
        LD_LOCAL         R2, 28   # 0x1a20
        LD_LOCAL         R14, 32   # 0x1a24
L1a28:  C_MOV            R5, R9   # 0x1a28
        ADD              R9, R14, R6, R0   # 0x1a2a
        C_SHLI           R9, 2   # 0x1a2e
        C_ADD            R9, R7   # 0x1a30
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x1a32
        C_ADDI           R9, 4   # 0x1a36
        LD_GLOBAL_IDX    R11, R8, R9, 0, 0   # 0x1a38
        SETP_LT_NP       P0, R0, R7, R11   # 0x1a3c
        MOVI             R9, 0   # 0x1a40
        ADDI_P           R9, 0, R9, 1   # 0x1a44
        C_ADD            R13, R7   # 0x1a48
        SETP_LT_NP       P0, R0, R2, R13   # 0x1a4a
        MOV_P            R13, 0, R15, R0, R0   # 0x1a4e
        C_ADD            R13, R11   # 0x1a52
        SETP_LT_NP       P1, R0, R2, R13   # 0x1a54
        MOVI             R12, 10   # 0x1a58
        MOV_P            R13, 1, R15, R0, R0   # 0x1a5c
        MOV_P            R9, 1, R12, R0, R0   # 0x1a60
        SETP_LT_NP       P1, R0, R3, R7   # 0x1a64
        LD_LOCAL         R7, 16   # 0x1a68
        MOVI             R3, 0   # 0x1a6c
        ADDI_P           R3, 1, R3, 1   # 0x1a70
        MOV_P            R3, 0, R12, R0, R0   # 0x1a74
        C_ADD            R3, R5   # 0x1a78
        C_ADD            R9, R3   # 0x1a7a
        C_ADDI           R6, 2   # 0x1a7c
        SETP_NE_NP       P0, R0, R10, R6   # 0x1a7e
        C_MOV            R3, R11   # 0x1a82
        BRA_PRED         0, L1a28   # 0x1a84
        C_BRA            L1a8e   # 0x1a88
L1a8a:  MOVI             R6, 0   # 0x1a8a
L1a8e:  LD_LOCAL         R2, 24   # 0x1a8e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1a92
        MOVI             R5, 0   # 0x1a96
        LD_LOCAL         R14, 36   # 0x1a9a
        BRA_PRED         0, L1ad2   # 0x1a9e
        MUL_LO           R3, R14, R1, R0   # 0x1aa2
        C_ADD            R3, R6   # 0x1aa6
        C_SHLI           R3, 2   # 0x1aa8
        C_ADD            R3, R7   # 0x1aaa
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1aac
        C_ADD            R13, R3   # 0x1ab0
        LD_LOCAL         R2, 28   # 0x1ab2
        SETP_LT_NP       P0, R0, R2, R13   # 0x1ab6
        MOV_P            R13, 0, R5, R0, R0   # 0x1aba
        SETP_LT_NP       P1, R0, R11, R3   # 0x1abe
        MOVI             R6, 0   # 0x1ac2
        ADDI_P           R6, 1, R6, 1   # 0x1ac6
        MOV_P            R6, 0, R12, R0, R0   # 0x1aca
        C_ADD            R9, R6   # 0x1ace
        C_MOV            R11, R3   # 0x1ad0
L1ad2:  LD_LOCAL         R2, 32   # 0x1ad2
        C_ADD            R2, R1   # 0x1ad6
        C_ADDI           R14, 1   # 0x1ad8
        SETP_NE_NP       P0, R0, R14, R1   # 0x1ada
        BRA_PRED         0, L1a06   # 0x1ade
L1ae2:  ST_LOCAL         R9, 64   # 0x1ae2
        LD_LOCAL         R2, 40   # 0x1ae6
        LD_LOCAL         R3, 68   # 0x1aea
        OR               R13, R2, R3, R0   # 0x1aee
        LD_LOCAL         R2, 44   # 0x1af2
        MOVI             R3, 65535   # 0x1af6
        AND              R6, R2, R3, R0   # 0x1afa
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1afe
        MOVI             R14, 0   # 0x1b02
        ST_LOCAL         R8, 12   # 0x1b06
        BRA_PRED         0, L1cb2   # 0x1b0a
        MOVI             R2, 0   # 0x1b0e
        MOVI             R5, 0   # 0x1b12
L1b16:  LD_LOCAL         R3, 20   # 0x1b16
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1b1a
        MOVI             R3, 0   # 0x1b1e
        MOVI             R7, 0   # 0x1b22
        BRA_PRED         0, L1b5a   # 0x1b26
L1b2a:  ADD              R15, R2, R3, R0   # 0x1b2a
        C_SHLI           R15, 1   # 0x1b2e
        C_ADD            R15, R4   # 0x1b30
        SHLI             R9, R3, 1   # 0x1b32
        C_ADD            R9, R6   # 0x1b36
        SZ_GLOBAL_LD_S16 R11, R13, R9, 0, 0   # 0x1b38
        SZ_GLOBAL_LD_S16 R12, R0, R15, 0, 0   # 0x1b3c
        MAD_ACC          R7, R11, R12   # 0x1b40
        C_ADDI           R9, 2   # 0x1b42
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1b44
        C_ADDI           R15, 2   # 0x1b48
        SZ_GLOBAL_LD_S16 R15, R0, R15, 0, 0   # 0x1b4a
        MAD_ACC          R7, R9, R15   # 0x1b4e
        C_ADDI           R3, 2   # 0x1b50
        SETP_NE_NP       P0, R0, R10, R3   # 0x1b52
        BRA_PRED         0, L1b2a   # 0x1b56
L1b5a:  LD_LOCAL         R14, 24   # 0x1b5a
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1b5e
        BRA_PRED         0, L1b80   # 0x1b62
        MUL_LO           R15, R5, R1, R0   # 0x1b66
        SHLI             R9, R3, 1   # 0x1b6a
        C_ADD            R9, R6   # 0x1b6e
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1b70
        C_ADD            R3, R15   # 0x1b74
        C_SHLI           R3, 1   # 0x1b76
        C_ADD            R3, R4   # 0x1b78
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1b7a
        MAD_ACC          R7, R9, R3   # 0x1b7e
L1b80:  SHLI             R3, R5, 2   # 0x1b80
        LD_LOCAL         R14, 16   # 0x1b84
        C_ADD            R3, R14   # 0x1b88
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1b8a
        C_ADD            R2, R1   # 0x1b8e
        C_ADDI           R5, 1   # 0x1b90
        SETP_NE_NP       P0, R0, R5, R1   # 0x1b92
        BRA_PRED         0, L1b16   # 0x1b96
        MOVI             R9, 0   # 0x1b9a
        MOVI             R2, 0   # 0x1b9e
        ST_LOCAL         R2, 36   # 0x1ba2
        MOVI             R14, 0   # 0x1ba6
        MOVI             R12, 0   # 0x1baa
        MOVI             R11, 0   # 0x1bae
L1bb2:  LD_LOCAL         R2, 20   # 0x1bb2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1bb6
        BRA_PRED         0, L1c48   # 0x1bba
        MOVI             R15, 0   # 0x1bbe
        C_MOV            R3, R12   # 0x1bc2
        LD_LOCAL         R2, 16   # 0x1bc4
        LD_LOCAL         R2, 28   # 0x1bc8
        C_MOV            R8, R14   # 0x1bcc
L1bce:  ST_LOCAL         R8, 32   # 0x1bce
        C_MOV            R14, R9   # 0x1bd2
        ADD              R9, R14, R15, R0   # 0x1bd4
        C_SHLI           R9, 2   # 0x1bd8
        LD_LOCAL         R2, 16   # 0x1bda
        C_ADD            R9, R2   # 0x1bde
        LD_LOCAL         R5, 12   # 0x1be0
        LD_GLOBAL_IDX    R2, R5, R9, 0, 0   # 0x1be4
        C_ADDI           R9, 4   # 0x1be8
        LD_GLOBAL_IDX    R12, R5, R9, 0, 0   # 0x1bea
        SETP_LT_NP       P0, R0, R2, R12   # 0x1bee
        MOVI             R9, 0   # 0x1bf2
        ADDI_P           R9, 0, R9, 1   # 0x1bf6
        C_ADD            R11, R2   # 0x1bfa
        LD_LOCAL         R8, 28   # 0x1bfc
        SETP_LT_NP       P0, R0, R8, R11   # 0x1c00
        MOVI             R7, 0   # 0x1c04
        MOV_P            R11, 0, R7, R0, R0   # 0x1c08
        C_ADD            R11, R12   # 0x1c0c
        SETP_LT_NP       P1, R0, R8, R11   # 0x1c0e
        MOV_P            R11, 1, R7, R0, R0   # 0x1c12
        MOVI             R5, 10   # 0x1c16
        MOV_P            R9, 1, R5, R0, R0   # 0x1c1a
        SETP_LT_NP       P1, R0, R3, R2   # 0x1c1e
        MOVI             R2, 0   # 0x1c22
        ADDI_P           R2, 1, R2, 1   # 0x1c26
        MOV_P            R2, 0, R5, R0, R0   # 0x1c2a
        LD_LOCAL         R3, 32   # 0x1c2e
        C_ADD            R2, R3   # 0x1c32
        ADD              R8, R9, R2, R0   # 0x1c34
        C_MOV            R9, R14   # 0x1c38
        C_ADDI           R15, 2   # 0x1c3a
        SETP_NE_NP       P0, R0, R10, R15   # 0x1c3c
        C_MOV            R3, R12   # 0x1c40
        BRA_PRED         0, L1bce   # 0x1c42
        C_BRA            L1c4e   # 0x1c46
L1c48:  MOVI             R15, 0   # 0x1c48
        C_MOV            R8, R14   # 0x1c4c
L1c4e:  LD_LOCAL         R2, 24   # 0x1c4e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1c52
        MOVI             R5, 0   # 0x1c56
        MOVI             R7, 10   # 0x1c5a
        C_MOV            R14, R8   # 0x1c5e
        LD_LOCAL         R8, 12   # 0x1c60
        BRA_PRED         0, L1c9e   # 0x1c64
        LD_LOCAL         R2, 36   # 0x1c68
        C_MUL_LO         R2, R1   # 0x1c6c
        C_ADD            R2, R15   # 0x1c6e
        C_SHLI           R2, 2   # 0x1c70
        LD_LOCAL         R3, 16   # 0x1c72
        C_ADD            R2, R3   # 0x1c76
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x1c78
        C_ADD            R11, R2   # 0x1c7c
        LD_LOCAL         R3, 28   # 0x1c7e
        SETP_LT_NP       P0, R0, R3, R11   # 0x1c82
        MOV_P            R11, 0, R5, R0, R0   # 0x1c86
        SETP_LT_NP       P1, R0, R12, R2   # 0x1c8a
        MOVI             R3, 0   # 0x1c8e
        ADDI_P           R3, 1, R3, 1   # 0x1c92
        MOV_P            R3, 0, R7, R0, R0   # 0x1c96
        C_ADD            R14, R3   # 0x1c9a
        C_MOV            R12, R2   # 0x1c9c
L1c9e:  C_ADD            R9, R1   # 0x1c9e
        LD_LOCAL         R2, 36   # 0x1ca0
        C_ADDI           R2, 1   # 0x1ca4
        ST_LOCAL         R2, 36   # 0x1ca6
        SETP_NE_NP       P0, R0, R2, R1   # 0x1caa
        BRA_PRED         0, L1bb2   # 0x1cae
L1cb2:  ST_LOCAL         R14, 32   # 0x1cb2
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1cb6
        SHLI             R2, R1, 1   # 0x1cba
        MOVI             R14, 0   # 0x1cbe
        BRA_PRED         0, L1eac   # 0x1cc2
        MOVI             R5, 0   # 0x1cc6
        MOVI             R7, 0   # 0x1cca
L1cce:  ST_LOCAL         R7, 36   # 0x1cce
        MUL_LO           R15, R7, R1, R0   # 0x1cd2
        MOVI             R12, 0   # 0x1cd6
L1cda:  LD_LOCAL         R3, 20   # 0x1cda
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1cde
        BRA_PRED         0, L1d2c   # 0x1ce2
        MOVI             R9, 0   # 0x1ce6
        C_MOV            R3, R12   # 0x1cea
        MOVI             R7, 0   # 0x1cec
L1cf0:  ADD              R11, R5, R9, R0   # 0x1cf0
        C_SHLI           R11, 1   # 0x1cf4
        C_ADD            R11, R4   # 0x1cf6
        SHLI             R8, R3, 1   # 0x1cf8
        C_ADD            R8, R6   # 0x1cfc
        SZ_GLOBAL_LD_S16 R8, R13, R8, 0, 0   # 0x1cfe
        SZ_GLOBAL_LD_S16 R14, R0, R11, 0, 0   # 0x1d02
        MAD_ACC          R7, R8, R14   # 0x1d06
        ADD              R14, R1, R3, R0   # 0x1d08
        C_SHLI           R14, 1   # 0x1d0c
        C_ADD            R14, R6   # 0x1d0e
        SZ_GLOBAL_LD_S16 R14, R13, R14, 0, 0   # 0x1d10
        ADDI             R8, R11, 2   # 0x1d14
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1d18
        MAD_ACC          R7, R14, R8   # 0x1d1c
        C_ADD            R3, R2   # 0x1d1e
        C_ADDI           R9, 2   # 0x1d20
        SETP_NE_NP       P0, R0, R10, R9   # 0x1d22
        BRA_PRED         0, L1cf0   # 0x1d26
        C_BRA            L1d34   # 0x1d2a
L1d2c:  MOVI             R9, 0   # 0x1d2c
        MOVI             R7, 0   # 0x1d30
L1d34:  LD_LOCAL         R3, 24   # 0x1d34
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1d38
        BRA_PRED         0, L1d5a   # 0x1d3c
        MADLO            R3, R9, R1, R12   # 0x1d40
        C_SHLI           R3, 1   # 0x1d44
        C_ADD            R3, R6   # 0x1d46
        SZ_GLOBAL_LD_S16 R3, R13, R3, 0, 0   # 0x1d48
        ADD              R14, R9, R15, R0   # 0x1d4c
        C_SHLI           R14, 1   # 0x1d50
        C_ADD            R14, R4   # 0x1d52
        SZ_GLOBAL_LD_S16 R14, R0, R14, 0, 0   # 0x1d54
        MAD_ACC          R7, R3, R14   # 0x1d58
L1d5a:  ADD              R3, R12, R15, R0   # 0x1d5a
        C_SHLI           R3, 2   # 0x1d5e
        LD_LOCAL         R14, 16   # 0x1d60
        C_ADD            R3, R14   # 0x1d64
        LD_LOCAL         R8, 12   # 0x1d66
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1d6a
        C_ADDI           R12, 1   # 0x1d6e
        SETP_NE_NP       P0, R0, R12, R1   # 0x1d70
        BRA_PRED         0, L1cda   # 0x1d74
        C_ADD            R5, R1   # 0x1d78
        LD_LOCAL         R7, 36   # 0x1d7a
        C_ADDI           R7, 1   # 0x1d7e
        SETP_NE_NP       P0, R0, R7, R1   # 0x1d80
        BRA_PRED         0, L1cce   # 0x1d84
        MOVI             R9, 0   # 0x1d88
        MOVI             R3, 0   # 0x1d8c
        ST_LOCAL         R3, 44   # 0x1d90
        MOVI             R14, 0   # 0x1d94
        MOVI             R12, 0   # 0x1d98
        MOVI             R5, 0   # 0x1d9c
        LD_LOCAL         R7, 16   # 0x1da0
L1da4:  ST_LOCAL         R9, 40   # 0x1da4
        LD_LOCAL         R3, 20   # 0x1da8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1dac
        BRA_PRED         0, L1e46   # 0x1db0
        MOVI             R9, 0   # 0x1db4
        C_MOV            R3, R12   # 0x1db8
        LD_LOCAL         R15, 28   # 0x1dba
        LD_LOCAL         R15, 40   # 0x1dbe
L1dc2:  ST_LOCAL         R14, 36   # 0x1dc2
        LD_LOCAL         R14, 40   # 0x1dc6
        C_ADD            R14, R9   # 0x1dca
        C_SHLI           R14, 2   # 0x1dcc
        C_ADD            R14, R7   # 0x1dce
        LD_LOCAL         R7, 12   # 0x1dd0
        LD_GLOBAL_IDX    R8, R7, R14, 0, 0   # 0x1dd4
        C_ADDI           R14, 4   # 0x1dd8
        LD_LOCAL         R7, 12   # 0x1dda
        LD_GLOBAL_IDX    R12, R7, R14, 0, 0   # 0x1dde
        LD_LOCAL         R15, 16   # 0x1de2
        SETP_LT_NP       P0, R0, R8, R12   # 0x1de6
        MOVI             R14, 0   # 0x1dea
        ADDI_P           R14, 0, R14, 1   # 0x1dee
        C_ADD            R5, R8   # 0x1df2
        LD_LOCAL         R7, 28   # 0x1df4
        SETP_LT_NP       P0, R0, R7, R5   # 0x1df8
        MOVI             R11, 0   # 0x1dfc
        MOV_P            R5, 0, R11, R0, R0   # 0x1e00
        C_ADD            R5, R12   # 0x1e04
        SETP_LT_NP       P1, R0, R7, R5   # 0x1e06
        C_MOV            R7, R15   # 0x1e0a
        MOVI             R15, 0   # 0x1e0c
        MOV_P            R5, 1, R15, R0, R0   # 0x1e10
        MOVI             R15, 10   # 0x1e14
        MOV_P            R14, 1, R15, R0, R0   # 0x1e18
        SETP_LT_NP       P1, R0, R3, R8   # 0x1e1c
        LD_LOCAL         R8, 12   # 0x1e20
        MOVI             R3, 0   # 0x1e24
        ADDI_P           R3, 1, R3, 1   # 0x1e28
        MOV_P            R3, 0, R15, R0, R0   # 0x1e2c
        LD_LOCAL         R15, 36   # 0x1e30
        C_ADD            R3, R15   # 0x1e34
        C_ADD            R14, R3   # 0x1e36
        C_ADDI           R9, 2   # 0x1e38
        SETP_NE_NP       P0, R0, R10, R9   # 0x1e3a
        C_MOV            R3, R12   # 0x1e3e
        BRA_PRED         0, L1dc2   # 0x1e40
        C_BRA            L1e4a   # 0x1e44
L1e46:  MOVI             R9, 0   # 0x1e46
L1e4a:  LD_LOCAL         R3, 24   # 0x1e4a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e4e
        MOVI             R11, 0   # 0x1e52
        MOVI             R15, 10   # 0x1e56
        BRA_PRED         0, L1e94   # 0x1e5a
        LD_LOCAL         R3, 44   # 0x1e5e
        C_MUL_LO         R3, R1   # 0x1e62
        C_ADD            R3, R9   # 0x1e64
        C_SHLI           R3, 2   # 0x1e66
        C_ADD            R3, R7   # 0x1e68
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1e6a
        C_ADD            R5, R3   # 0x1e6e
        C_MOV            R9, R14   # 0x1e70
        LD_LOCAL         R14, 28   # 0x1e72
        SETP_LT_NP       P0, R0, R14, R5   # 0x1e76
        MOV_P            R5, 0, R11, R0, R0   # 0x1e7a
        SETP_LT_NP       P1, R0, R12, R3   # 0x1e7e
        MOVI             R14, 0   # 0x1e82
        ADDI_P           R14, 1, R14, 1   # 0x1e86
        MOV_P            R14, 0, R15, R0, R0   # 0x1e8a
        C_ADD            R9, R14   # 0x1e8e
        C_MOV            R14, R9   # 0x1e90
        C_MOV            R12, R3   # 0x1e92
L1e94:  LD_LOCAL         R9, 40   # 0x1e94
        C_ADD            R9, R1   # 0x1e98
        LD_LOCAL         R3, 44   # 0x1e9a
        C_ADDI           R3, 1   # 0x1e9e
        ST_LOCAL         R3, 44   # 0x1ea0
        SETP_NE_NP       P0, R0, R3, R1   # 0x1ea4
        BRA_PRED         0, L1da4   # 0x1ea8
L1eac:  ST_LOCAL         R14, 36   # 0x1eac
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1eb0
        MOVI             R14, 0   # 0x1eb4
        BRA_PRED         0, L20a8   # 0x1eb8
        MOVI             R5, 0   # 0x1ebc
        MOVI             R7, 0   # 0x1ec0
L1ec4:  ST_LOCAL         R7, 40   # 0x1ec4
        MUL_LO           R11, R7, R1, R0   # 0x1ec8
        MOVI             R3, 0   # 0x1ecc
L1ed0:  LD_LOCAL         R7, 20   # 0x1ed0
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1ed4
        BRA_PRED         0, L1f40   # 0x1ed8
        MOVI             R9, 0   # 0x1edc
        C_MOV            R12, R3   # 0x1ee0
        MOVI             R15, 0   # 0x1ee2
L1ee6:  ADD              R14, R5, R9, R0   # 0x1ee6
        C_SHLI           R14, 1   # 0x1eea
        C_ADD            R14, R4   # 0x1eec
        SHLI             R8, R12, 1   # 0x1eee
        C_ADD            R8, R6   # 0x1ef2
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x1ef4
        SZ_GLOBAL_LD_U16 R7, R0, R14, 0, 0   # 0x1ef8
        C_MUL_LO         R7, R8   # 0x1efc
        SHRI             R8, R7, 5   # 0x1efe
        ANDI             R8, R8, 127   # 0x1f02
        C_SHRI           R7, 2   # 0x1f06
        C_ANDI           R7, 15   # 0x1f08
        MADLO            R7, R7, R8, R15   # 0x1f0a
        ADD              R15, R1, R12, R0   # 0x1f0e
        C_SHLI           R15, 1   # 0x1f12
        C_ADD            R15, R6   # 0x1f14
        SZ_GLOBAL_LD_U16 R15, R13, R15, 0, 0   # 0x1f16
        C_ADDI           R14, 2   # 0x1f1a
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x1f1c
        C_MUL_LO         R14, R15   # 0x1f20
        SHRI             R15, R14, 5   # 0x1f22
        ANDI             R15, R15, 127   # 0x1f26
        C_SHRI           R14, 2   # 0x1f2a
        C_ANDI           R14, 15   # 0x1f2c
        MADLO            R15, R14, R15, R7   # 0x1f2e
        C_ADD            R12, R2   # 0x1f32
        C_ADDI           R9, 2   # 0x1f34
        SETP_NE_NP       P0, R0, R10, R9   # 0x1f36
        BRA_PRED         0, L1ee6   # 0x1f3a
        C_BRA            L1f48   # 0x1f3e
L1f40:  MOVI             R9, 0   # 0x1f40
        MOVI             R15, 0   # 0x1f44
L1f48:  LD_LOCAL         R7, 24   # 0x1f48
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1f4c
        BRA_PRED         0, L1f7c   # 0x1f50
        MADLO            R7, R9, R1, R3   # 0x1f54
        C_SHLI           R7, 1   # 0x1f58
        C_ADD            R7, R6   # 0x1f5a
        SZ_GLOBAL_LD_U16 R7, R13, R7, 0, 0   # 0x1f5c
        ADD              R14, R9, R11, R0   # 0x1f60
        C_SHLI           R14, 1   # 0x1f64
        C_ADD            R14, R4   # 0x1f66
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x1f68
        C_MUL_LO         R7, R14   # 0x1f6c
        SHRI             R14, R7, 5   # 0x1f6e
        ANDI             R14, R14, 127   # 0x1f72
        C_SHRI           R7, 2   # 0x1f76
        C_ANDI           R7, 15   # 0x1f78
        MAD_ACC          R15, R7, R14   # 0x1f7a
L1f7c:  ADD              R7, R3, R11, R0   # 0x1f7c
        C_SHLI           R7, 2   # 0x1f80
        LD_LOCAL         R14, 16   # 0x1f82
        C_ADD            R7, R14   # 0x1f86
        LD_LOCAL         R8, 12   # 0x1f88
        ST_GLOBAL_IDX    R15, R8, R7, 0, 0   # 0x1f8c
        C_ADDI           R3, 1   # 0x1f90
        SETP_NE_NP       P0, R0, R3, R1   # 0x1f92
        BRA_PRED         0, L1ed0   # 0x1f96
        C_ADD            R5, R1   # 0x1f9a
        LD_LOCAL         R7, 40   # 0x1f9c
        C_ADDI           R7, 1   # 0x1fa0
        SETP_NE_NP       P0, R0, R7, R1   # 0x1fa2
        BRA_PRED         0, L1ec4   # 0x1fa6
        MOVI             R11, 0   # 0x1faa
        MOVI             R6, 0   # 0x1fae
        MOVI             R15, 0   # 0x1fb2
        MOVI             R14, 0   # 0x1fb6
        MOVI             R13, 0   # 0x1fba
        MOVI             R12, 0   # 0x1fbe
L1fc2:  ST_LOCAL         R15, 40   # 0x1fc2
        LD_LOCAL         R3, 20   # 0x1fc6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fca
        BRA_PRED         0, L2050   # 0x1fce
        MOVI             R9, 0   # 0x1fd2
        C_MOV            R3, R13   # 0x1fd6
        LD_LOCAL         R2, 16   # 0x1fd8
        LD_LOCAL         R2, 28   # 0x1fdc
L1fe0:  ADD              R7, R6, R9, R0   # 0x1fe0
        C_SHLI           R7, 2   # 0x1fe4
        LD_LOCAL         R5, 16   # 0x1fe6
        C_ADD            R7, R5   # 0x1fea
        C_MOV            R5, R14   # 0x1fec
        LD_GLOBAL_IDX    R14, R8, R7, 0, 0   # 0x1fee
        C_ADDI           R7, 4   # 0x1ff2
        LD_GLOBAL_IDX    R13, R8, R7, 0, 0   # 0x1ff4
        SETP_LT_NP       P0, R0, R14, R13   # 0x1ff8
        MOVI             R7, 0   # 0x1ffc
        ADDI_P           R7, 0, R7, 1   # 0x2000
        ADD              R8, R14, R12, R0   # 0x2004
        SETP_LT_NP       P0, R0, R2, R8   # 0x2008
        MOVI             R11, 0   # 0x200c
        MOV_P            R8, 0, R11, R0, R0   # 0x2010
        ADD              R12, R13, R8, R0   # 0x2014
        SETP_LT_NP       P1, R0, R2, R12   # 0x2018
        LD_LOCAL         R8, 12   # 0x201c
        MOV_P            R12, 1, R11, R0, R0   # 0x2020
        MOVI             R15, 10   # 0x2024
        MOV_P            R7, 1, R15, R0, R0   # 0x2028
        SETP_LT_NP       P1, R0, R3, R14   # 0x202c
        MOVI             R3, 0   # 0x2030
        ADDI_P           R3, 1, R3, 1   # 0x2034
        MOV_P            R3, 0, R15, R0, R0   # 0x2038
        C_ADD            R3, R5   # 0x203c
        ADD              R14, R7, R3, R0   # 0x203e
        C_ADDI           R9, 2   # 0x2042
        SETP_NE_NP       P0, R0, R10, R9   # 0x2044
        C_MOV            R3, R13   # 0x2048
        BRA_PRED         0, L1fe0   # 0x204a
        C_BRA            L2058   # 0x204e
L2050:  MOVI             R9, 0   # 0x2050
        LD_LOCAL         R2, 28   # 0x2054
L2058:  LD_LOCAL         R3, 24   # 0x2058
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x205c
        MOVI             R5, 10   # 0x2060
        LD_LOCAL         R15, 40   # 0x2064
        BRA_PRED         0, L209c   # 0x2068
        MUL_LO           R3, R15, R1, R0   # 0x206c
        C_ADD            R3, R9   # 0x2070
        C_SHLI           R3, 2   # 0x2072
        LD_LOCAL         R7, 16   # 0x2074
        C_ADD            R3, R7   # 0x2078
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x207a
        C_ADD            R12, R3   # 0x207e
        SETP_LT_NP       P0, R0, R2, R12   # 0x2080
        MOV_P            R12, 0, R11, R0, R0   # 0x2084
        SETP_LT_NP       P1, R0, R13, R3   # 0x2088
        MOVI             R7, 0   # 0x208c
        ADDI_P           R7, 1, R7, 1   # 0x2090
        MOV_P            R7, 0, R5, R0, R0   # 0x2094
        C_ADD            R14, R7   # 0x2098
        C_MOV            R13, R3   # 0x209a
L209c:  C_ADD            R6, R1   # 0x209c
        C_ADDI           R15, 1   # 0x209e
        SETP_NE_NP       P0, R0, R15, R1   # 0x20a0
        BRA_PRED         0, L1fc2   # 0x20a4
L20a8:  C_MOV            R10, R14   # 0x20a8
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x20aa
        LD_LOCAL         R8, 48   # 0x20ae
        LD_LOCAL         R9, 52   # 0x20b2
        BRA_PRED         0, L2150   # 0x20b6
        MOVI             R2, 0   # 0x20ba
        ANDI             R3, R1, 3   # 0x20be
        MOVI             R5, 0   # 0x20c2
L20c6:  LD_LOCAL         R6, 20   # 0x20c6
        SETP_LT_U_NPI    P0, R0, R6, 3   # 0x20ca
        MOVI             R6, 0   # 0x20ce
        BRA_PRED         0, L211a   # 0x20d2
L20d6:  ADD              R7, R2, R6, R0   # 0x20d6
        C_SHLI           R7, 1   # 0x20da
        C_ADD            R7, R4   # 0x20dc
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x20de
        C_SUB            R14, R8   # 0x20e2
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x20e4
        ADDI             R14, R7, 2   # 0x20e8
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x20ec
        C_SUB            R15, R8   # 0x20f0
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x20f2
        ADDI             R14, R7, 4   # 0x20f6
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x20fa
        C_SUB            R15, R8   # 0x20fe
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2100
        C_ADDI           R7, 6   # 0x2104
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x2106
        C_SUB            R14, R8   # 0x210a
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x210c
        C_ADDI           R6, 4   # 0x2110
        SETP_NE_NP       P0, R0, R9, R6   # 0x2112
        BRA_PRED         0, L20d6   # 0x2116
L211a:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x211a
        BRA_PRED         0, L2144   # 0x211e
        C_ADD            R6, R2   # 0x2122
        C_MOV            R14, R3   # 0x2124
L2126:  SHLI             R7, R6, 1   # 0x2126
        C_ADD            R7, R4   # 0x212a
        SZ_GLOBAL_LD_U16 R15, R0, R7, 0, 0   # 0x212c
        C_SUB            R15, R8   # 0x2130
        SZ_GLOBAL_ST_16  R15, R0, R7, 0, 0   # 0x2132
        C_ADDI           R6, 1   # 0x2136
        ADDI             R14, R14, -1   # 0x2138
        SETP_NE_NPI      P0, R0, R14, 0   # 0x213c
        BRA_PRED         0, L2126   # 0x2140
L2144:  C_ADD            R2, R1   # 0x2144
        C_ADDI           R5, 1   # 0x2146
        SETP_NE_NP       P0, R0, R5, R1   # 0x2148
        BRA_PRED         0, L20c6   # 0x214c
L2150:  LD_LOCAL         R0, 64   # 0x2150
        SHLI             R0, R0, 16   # 0x2154
        SRAI             R1, R0, 16   # 0x2158
        MOVI             R2, 0   # 0x215c
        CALL             R14, 129650   # 0x2160
        C_MOV            R2, R1   # 0x2164
        LD_LOCAL         R0, 32   # 0x2166
        SHLI             R0, R0, 16   # 0x216a
        SRAI             R1, R0, 16   # 0x216e
        CALL             R14, 129641   # 0x2172
        C_MOV            R2, R1   # 0x2176
        LD_LOCAL         R0, 36   # 0x2178
        SHLI             R0, R0, 16   # 0x217c
        SRAI             R1, R0, 16   # 0x2180
        CALL             R14, 129632   # 0x2184
        C_MOV            R2, R1   # 0x2188
        SHLI             R0, R10, 16   # 0x218a
        SRAI             R1, R0, 16   # 0x218e
        CALL             R14, 129625   # 0x2192
        MOVI             R0, 65535   # 0x2196
        LD_LOCAL         R2, 60   # 0x219a
        C_AND            R2, R0   # 0x219e
        SHLI             R0, R1, 16   # 0x21a0
        SRAI             R1, R0, 16   # 0x21a4
        CALL             R14, 129614   # 0x21a8
        LD_LOCAL         R14, 56   # 0x21ac
        LD_LOCAL         R13, 92   # 0x21b0
        LD_LOCAL         R12, 88   # 0x21b4
        LD_LOCAL         R11, 84   # 0x21b8
        LD_LOCAL         R10, 80   # 0x21bc
        LD_LOCAL         R9, 76   # 0x21c0
        LD_LOCAL         R8, 72   # 0x21c4
        C_RET            224   # 0x21c8
        XOR              R0, R2, R1, R0   # 0x21ca
        C_ANDI           R0, 1   # 0x21ce
        SETP_NE_NPI      P0, R0, R0, 0   # 0x21d0
        C_SHRI           R2, 1   # 0x21d4
        MOVI48           R3, 4294942721   # 0x21d6
        XOR              R0, R2, R3, R0   # 0x21dc
        MOV_P            R2, 0, R0, R0, R0   # 0x21e0
        SHRI             R0, R1, 1   # 0x21e4
        C_XOR            R0, R2   # 0x21e8
        C_ANDI           R0, 1   # 0x21ea
        SETP_NE_NPI      P0, R0, R0, 0   # 0x21ec
        C_SHRI           R2, 1   # 0x21f0
        MOVI             R0, 32767   # 0x21f2
        C_AND            R2, R0   # 0x21f6
        XOR              R4, R2, R3, R0   # 0x21f8
        MOV_P            R2, 0, R4, R0, R0   # 0x21fc
        SHRI             R4, R1, 2   # 0x2200
        C_XOR            R4, R2   # 0x2204
        C_ANDI           R4, 1   # 0x2206
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2208
        C_SHRI           R2, 1   # 0x220c
        C_AND            R2, R0   # 0x220e
        XOR              R4, R2, R3, R0   # 0x2210
        MOV_P            R2, 0, R4, R0, R0   # 0x2214
        SHRI             R4, R1, 3   # 0x2218
        C_XOR            R4, R2   # 0x221c
        C_ANDI           R4, 1   # 0x221e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2220
        C_SHRI           R2, 1   # 0x2224
        C_AND            R2, R0   # 0x2226
        XOR              R4, R2, R3, R0   # 0x2228
        MOV_P            R2, 0, R4, R0, R0   # 0x222c
        SHRI             R4, R1, 4   # 0x2230
        C_XOR            R4, R2   # 0x2234
        C_ANDI           R4, 1   # 0x2236
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2238
        C_SHRI           R2, 1   # 0x223c
        C_AND            R2, R0   # 0x223e
        XOR              R4, R2, R3, R0   # 0x2240
        MOV_P            R2, 0, R4, R0, R0   # 0x2244
        SHRI             R4, R1, 5   # 0x2248
        C_XOR            R4, R2   # 0x224c
        C_ANDI           R4, 1   # 0x224e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2250
        C_SHRI           R2, 1   # 0x2254
        C_AND            R2, R0   # 0x2256
        XOR              R4, R2, R3, R0   # 0x2258
        MOV_P            R2, 0, R4, R0, R0   # 0x225c
        SHRI             R4, R1, 6   # 0x2260
        C_XOR            R4, R2   # 0x2264
        C_ANDI           R4, 1   # 0x2266
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2268
        C_SHRI           R2, 1   # 0x226c
        C_AND            R2, R0   # 0x226e
        XOR              R4, R2, R3, R0   # 0x2270
        MOV_P            R2, 0, R4, R0, R0   # 0x2274
        ANDI             R4, R1, 128   # 0x2278
        C_SHRI           R4, 7   # 0x227c
        ANDI             R5, R2, 1   # 0x227e
        SETP_EQ_NP       P0, R0, R4, R5   # 0x2282
        C_SHRI           R2, 1   # 0x2286
        C_AND            R2, R0   # 0x2288
        XOR              R4, R2, R3, R0   # 0x228a
        MOV_P            R4, 0, R2, R0, R0   # 0x228e
        SHRI             R2, R1, 8   # 0x2292
        C_XOR            R2, R4   # 0x2296
        C_ANDI           R2, 1   # 0x2298
        SETP_NE_NPI      P0, R0, R2, 0   # 0x229a
        C_SHRI           R4, 1   # 0x229e
        AND              R2, R4, R0, R0   # 0x22a0
        XOR              R4, R2, R3, R0   # 0x22a4
        MOV_P            R2, 0, R4, R0, R0   # 0x22a8
        SHRI             R4, R1, 9   # 0x22ac
        C_XOR            R4, R2   # 0x22b0
        C_ANDI           R4, 1   # 0x22b2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22b4
        C_SHRI           R2, 1   # 0x22b8
        C_AND            R2, R0   # 0x22ba
        XOR              R4, R2, R3, R0   # 0x22bc
        MOV_P            R2, 0, R4, R0, R0   # 0x22c0
        SHRI             R4, R1, 10   # 0x22c4
        C_XOR            R4, R2   # 0x22c8
        C_ANDI           R4, 1   # 0x22ca
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22cc
        C_SHRI           R2, 1   # 0x22d0
        C_AND            R2, R0   # 0x22d2
        XOR              R4, R2, R3, R0   # 0x22d4
        MOV_P            R2, 0, R4, R0, R0   # 0x22d8
        SHRI             R4, R1, 11   # 0x22dc
        C_XOR            R4, R2   # 0x22e0
        C_ANDI           R4, 1   # 0x22e2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22e4
        C_SHRI           R2, 1   # 0x22e8
        C_AND            R2, R0   # 0x22ea
        XOR              R4, R2, R3, R0   # 0x22ec
        MOV_P            R2, 0, R4, R0, R0   # 0x22f0
        SHRI             R4, R1, 12   # 0x22f4
        C_XOR            R4, R2   # 0x22f8
        C_ANDI           R4, 1   # 0x22fa
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22fc
        C_SHRI           R2, 1   # 0x2300
        C_AND            R2, R0   # 0x2302
        XOR              R4, R2, R3, R0   # 0x2304
        MOV_P            R2, 0, R4, R0, R0   # 0x2308
        SHRI             R4, R1, 13   # 0x230c
        C_XOR            R4, R2   # 0x2310
        C_ANDI           R4, 1   # 0x2312
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2314
        C_SHRI           R2, 1   # 0x2318
        C_AND            R2, R0   # 0x231a
        XOR              R4, R2, R3, R0   # 0x231c
        MOV_P            R2, 0, R4, R0, R0   # 0x2320
        SHRI             R4, R1, 14   # 0x2324
        C_XOR            R4, R2   # 0x2328
        C_SHRI           R2, 1   # 0x232a
        C_AND            R2, R0   # 0x232c
        C_XOR            R3, R2   # 0x232e
        C_ANDI           R4, 1   # 0x2330
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2332
        MOV_P            R2, 0, R3, R0, R0   # 0x2336
        C_SHRI           R1, 15   # 0x233a
        ANDI             R3, R2, 1   # 0x233c
        SETP_EQ_NP       P0, R0, R1, R3   # 0x2340
        C_SHRI           R2, 1   # 0x2344
        C_AND            R0, R2   # 0x2346
        MOVI             R1, 40961   # 0x2348
        C_XOR            R1, R0   # 0x234c
        MOV_P            R1, 0, R0, R0, R0   # 0x234e
        C_RET            224   # 0x2352
        MOVI             R15, 2   # 0x2354
        LD_GLOBAL        R15, R15, 24   # 0x2358
        SRD              R0, 3   # 0x235c
        C_ADD            R15, R0   # 0x235e
        ST_LOCAL         R8, 176   # 0x2360
        ST_LOCAL         R9, 180   # 0x2364
        ST_LOCAL         R10, 184   # 0x2368
        ST_LOCAL         R11, 188   # 0x236c
        ST_LOCAL         R12, 192   # 0x2370
        ST_LOCAL         R13, 196   # 0x2374
        ST_LOCAL         R14, 168   # 0x2378
        C_MOV            R14, R3   # 0x237c
        ST_LOCAL         R2, 116   # 0x237e
        ST_LOCAL         R1, 120   # 0x2382
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x2386
        SHLI             R0, R0, 16   # 0x238a
        LD_GLOBAL_IDX    R4, R1, R2, 0, 56   # 0x238e
        SHRI             R3, R4, 16   # 0x2392
        OR               R12, R0, R3, R0   # 0x2396
        MOVI             R0, 65535   # 0x239a
        AND              R6, R4, R0, R0   # 0x239e
        SZ_GLOBAL_LD_S16 R1, R1, R2, 0, 4   # 0x23a2
        SETP_LT_NPI      P0, R0, R1, 1   # 0x23a6
        BRA_PRED         0, L2668   # 0x23aa
        MOVI             R4, 0   # 0x23ae
        ADDI             R2, R1, 255   # 0x23b2
        ST_LOCAL         R2, 104   # 0x23b6
        MOVI             R5, 0   # 0x23ba
        MOVI             R7, 0   # 0x23be
        MOVI             R2, 0   # 0x23c2
        ST_LOCAL         R2, 96   # 0x23c6
        ST_LOCAL         R14, 100   # 0x23ca
        C_MOV            R3, R14   # 0x23ce
L23d0:  SHLI             R2, R12, 16   # 0x23d0
        AND              R9, R2, R6, R0   # 0x23d4
        ADD              R10, R2, R6, R0   # 0x23d8
        C_OR             R2, R6   # 0x23dc
        C_ANDN           R2, R10   # 0x23de
        C_OR             R2, R9   # 0x23e0
        SHRI             R2, R2, 31   # 0x23e2
        SHRI             R9, R12, 16   # 0x23e6
        C_ADD            R2, R9   # 0x23ea
        OR               R11, R10, R2, R0   # 0x23ec
        SHLI             R2, R3, 16   # 0x23f0
        SRAI             R2, R2, 16   # 0x23f4
        MOVI48           R14, 4294967295   # 0x23f8
        SETP_LT_NP       P0, R0, R14, R2   # 0x23fe
        BRA_PRED         4, L2462   # 0x2402
        MOVI             R9, 0   # 0x2406
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x240a
        BRA_PRED         0, L24d2   # 0x240e
        C_MOV            R14, R12   # 0x2412
        C_MOV            R8, R6   # 0x2414
        C_MOV            R10, R6   # 0x2416
L2418:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2418
        LD_GLOBAL_IDX    R13, R12, R10, 0, 12   # 0x241c
        SHLI             R13, R13, 16   # 0x2420
        SHRI             R6, R2, 16   # 0x2424
        C_OR             R6, R13   # 0x2428
        C_MOV            R13, R3   # 0x242a
        C_AND            R2, R0   # 0x242c
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 2   # 0x242e
        AND              R6, R13, R0, R0   # 0x2432
        SETP_EQ_NP       P0, R0, R2, R6   # 0x2436
        BRA_PRED         0, L24c2   # 0x243a
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x243e
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x2442
        SHRI             R10, R6, 16   # 0x2446
        SHLI             R12, R2, 16   # 0x244a
        C_OR             R12, R10   # 0x244e
        C_AND            R2, R0   # 0x2450
        C_OR             R2, R6   # 0x2452
        AND              R10, R6, R0, R0   # 0x2454
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2458
        BRA_PRED         4, L2418   # 0x245c
        C_BRA            L24bc   # 0x2460
L2462:  MOVI             R9, 0   # 0x2462
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2466
        C_MOV            R14, R12   # 0x246a
        C_MOV            R8, R6   # 0x246c
        C_MOV            R10, R6   # 0x246e
        BRA_PRED         0, L24bc   # 0x2470
L2474:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2474
        LD_GLOBAL_IDX    R6, R12, R10, 0, 12   # 0x2478
        SHLI             R6, R6, 16   # 0x247c
        SHRI             R13, R2, 16   # 0x2480
        C_OR             R6, R13   # 0x2484
        C_AND            R2, R0   # 0x2486
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 0   # 0x2488
        C_XOR            R2, R4   # 0x248c
        ANDI             R2, R2, 255   # 0x248e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2492
        BRA_PRED         0, L24c2   # 0x2496
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x249a
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x249e
        SHRI             R10, R6, 16   # 0x24a2
        SHLI             R12, R2, 16   # 0x24a6
        C_OR             R12, R10   # 0x24aa
        C_AND            R2, R0   # 0x24ac
        C_OR             R2, R6   # 0x24ae
        AND              R10, R6, R0, R0   # 0x24b0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x24b4
        BRA_PRED         0, L2474   # 0x24b8
L24bc:  MOVI             R10, 0   # 0x24bc
        C_BRA            L24c4   # 0x24c0
L24c2:  C_MOV            R9, R12   # 0x24c2
L24c4:  C_MOV            R12, R14   # 0x24c4
        C_MOV            R6, R8   # 0x24c6
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x24c8
        BRA_PRED         0, L2536   # 0x24cc
        C_BRA            L24de   # 0x24d0
L24d2:  MOVI             R10, 0   # 0x24d2
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x24d6
        BRA_PRED         0, L2536   # 0x24da
L24de:  MOVI             R14, 0   # 0x24de
        MOVI             R2, 0   # 0x24e2
L24e6:  C_MOV            R13, R6   # 0x24e6
        C_MOV            R11, R12   # 0x24e8
        SHLI             R6, R14, 16   # 0x24ea
        AND              R12, R6, R2, R0   # 0x24ee
        ADD              R8, R6, R2, R0   # 0x24f2
        C_OR             R2, R6   # 0x24f6
        C_ANDN           R2, R8   # 0x24f8
        C_OR             R2, R12   # 0x24fa
        SHRI             R2, R2, 31   # 0x24fc
        SHRI             R6, R14, 16   # 0x2500
        C_ADD            R2, R6   # 0x2504
        LD_GLOBAL_IDX    R6, R11, R13, 0, 0   # 0x2506
        ST_GLOBAL_IDX    R8, R11, R13, 0, 0   # 0x250a
        LD_GLOBAL_IDX    R14, R11, R13, 0, 4   # 0x250e
        ST_GLOBAL_IDX    R2, R11, R13, 0, 4   # 0x2512
        SHRI             R2, R6, 16   # 0x2516
        SHLI             R12, R14, 16   # 0x251a
        C_OR             R12, R2   # 0x251e
        AND              R2, R14, R0, R0   # 0x2520
        C_OR             R2, R6   # 0x2524
        C_AND            R6, R0   # 0x2526
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2528
        C_MOV            R14, R11   # 0x252c
        C_MOV            R2, R13   # 0x252e
        BRA_PRED         0, L24e6   # 0x2530
        C_BRA            L253e   # 0x2534
L2536:  MOVI             R11, 0   # 0x2536
        MOVI             R13, 0   # 0x253a
L253e:  C_MOV            R8, R13   # 0x253e
        C_MOV            R14, R11   # 0x2540
        SHLI             R2, R9, 16   # 0x2542
        AND              R6, R2, R10, R0   # 0x2546
        ADD              R11, R2, R10, R0   # 0x254a
        C_OR             R2, R10   # 0x254e
        C_ANDN           R2, R11   # 0x2550
        C_OR             R2, R6   # 0x2552
        SHRI             R2, R2, 31   # 0x2554
        SHRI             R6, R9, 16   # 0x2558
        C_ADD            R2, R6   # 0x255c
        C_OR             R2, R11   # 0x255e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2560
        BRA_PRED         0, L25ac   # 0x2564
        C_MOV            R12, R14   # 0x2568
        C_MOV            R6, R8   # 0x256a
        LD_GLOBAL_IDX    R2, R12, R6, 0, 0   # 0x256c
        LD_GLOBAL_IDX    R6, R12, R6, 0, 4   # 0x2570
        SHLI             R6, R6, 16   # 0x2574
        SHRI             R9, R2, 16   # 0x2578
        C_OR             R6, R9   # 0x257c
        C_AND            R2, R0   # 0x257e
        LD_GLOBAL_IDX    R9, R6, R2, 0, 8   # 0x2580
        LD_GLOBAL_IDX    R2, R6, R2, 0, 12   # 0x2584
        SHLI             R2, R2, 16   # 0x2588
        SHRI             R6, R9, 16   # 0x258c
        C_OR             R2, R6   # 0x2590
        AND              R6, R9, R0, R0   # 0x2592
        SZ_GLOBAL_LD_U16 R2, R2, R6, 0, 0   # 0x2596
        LD_LOCAL         R6, 96   # 0x259a
        C_ADDI           R6, 1   # 0x259e
        ST_LOCAL         R6, 96   # 0x25a0
        C_SHRI           R2, 8   # 0x25a4
        ANDI             R11, R2, 1   # 0x25a6
        C_BRA            L262e   # 0x25aa
L25ac:  LD_GLOBAL_IDX    R2, R9, R10, 0, 12   # 0x25ac
        SHLI             R2, R2, 16   # 0x25b0
        LD_GLOBAL_IDX    R6, R9, R10, 0, 8   # 0x25b4
        SHRI             R11, R6, 16   # 0x25b8
        C_OR             R2, R11   # 0x25bc
        C_AND            R6, R0   # 0x25be
        SZ_GLOBAL_LD_U16 R6, R2, R6, 0, 0   # 0x25c0
        LD_GLOBAL_IDX    R12, R9, R10, 0, 4   # 0x25c4
        LD_GLOBAL_IDX    R2, R9, R10, 0, 0   # 0x25c8
        SHRI             R11, R6, 9   # 0x25cc
        C_AND            R6, R11   # 0x25d0
        AND              R11, R12, R0, R0   # 0x25d2
        OR               R13, R2, R11, R0   # 0x25d6
        C_ADDI           R7, 1   # 0x25da
        ANDI             R11, R6, 1   # 0x25dc
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x25e0
        BRA_PRED         0, L262c   # 0x25e4
        SHRI             R6, R2, 16   # 0x25e8
        SHLI             R12, R12, 16   # 0x25ec
        C_OR             R6, R12   # 0x25f0
        C_AND            R2, R0   # 0x25f2
        LD_GLOBAL_IDX    R12, R6, R2, 0, 0   # 0x25f4
        SZ_GLOBAL_LD_U16 R13, R6, R2, 0, 4   # 0x25f8
        ST_GLOBAL_IDX    R13, R9, R10, 0, 4   # 0x25fc
        ST_GLOBAL_IDX    R12, R9, R10, 0, 0   # 0x2600
        C_MOV            R12, R14   # 0x2604
        C_MOV            R14, R8   # 0x2606
        LD_GLOBAL_IDX    R9, R12, R14, 0, 0   # 0x2608
        SZ_GLOBAL_LD_U16 R10, R12, R14, 0, 4   # 0x260c
        ST_GLOBAL_IDX    R10, R6, R2, 0, 4   # 0x2610
        ST_GLOBAL_IDX    R9, R6, R2, 0, 0   # 0x2614
        SHRI             R9, R6, 16   # 0x2618
        ST_GLOBAL_IDX    R9, R12, R14, 0, 4   # 0x261c
        SHLI             R6, R6, 16   # 0x2620
        C_OR             R2, R6   # 0x2624
        ST_GLOBAL_IDX    R2, R12, R14, 0, 0   # 0x2626
        C_BRA            L262e   # 0x262a
L262c:  C_MOV            R12, R14   # 0x262c
L262e:  AND              R2, R1, R0, R0   # 0x262e
        C_ADDI           R4, 1   # 0x2632
        AND              R6, R4, R0, R0   # 0x2634
        SETP_NE_NP       P0, R0, R6, R2   # 0x2638
        C_ADD            R5, R11   # 0x263c
        MOVI             R2, 32768   # 0x263e
        C_ANDN           R2, R3   # 0x2642
        C_SHRI           R2, 15   # 0x2644
        C_ADD            R3, R2   # 0x2646
        C_MOV            R6, R8   # 0x2648
        BRA_PRED         0, L23d0   # 0x264a
        C_SHLI           R7, 2   # 0x264e
        LD_LOCAL         R0, 96   # 0x2650
        SUB              R0, R7, R0, R0   # 0x2654
        C_ADD            R0, R5   # 0x2658
        LD_LOCAL         R1, 104   # 0x265a
        ANDI             R1, R1, 255   # 0x265e
        LD_LOCAL         R14, 100   # 0x2662
        C_BRA            L2672   # 0x2666
L2668:  MOVI             R1, 0   # 0x2668
        C_MOV            R3, R14   # 0x266c
        MOVI             R0, 0   # 0x266e
L2672:  ST_LOCAL         R1, 172   # 0x2672
        ST_LOCAL         R3, 164   # 0x2676
        ST_LOCAL         R0, 160   # 0x267a
        SHLI             R0, R14, 16   # 0x267e
        SRAI             R0, R0, 16   # 0x2682
        SETP_LT_NPI      P0, R0, R0, 1   # 0x2686
        BRA_PRED         0, L2ba4   # 0x268a
        MOVI             R4, 1   # 0x268e
        MOVI             R7, 65535   # 0x2692
        MOVI             R8, 0   # 0x2696
L269a:  MOVI             R5, 0   # 0x269a
        MOVI             R11, 0   # 0x269e
        MOVI             R10, 0   # 0x26a2
        MOVI             R0, 0   # 0x26a6
        ST_LOCAL         R0, 140   # 0x26aa
        ST_LOCAL         R0, 144   # 0x26ae
        LD_LOCAL         R0, 120   # 0x26b2
        ST_LOCAL         R4, 148   # 0x26b6
L26ba:  SETP_LT_NPI      P0, R0, R4, 1   # 0x26ba
        BRA_PRED         0, L26f8   # 0x26be
        MOVI             R2, 0   # 0x26c2
        C_MOV            R0, R12   # 0x26c6
        C_MOV            R1, R6   # 0x26c8
L26ca:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x26ca
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x26ce
        AND              R0, R3, R7, R0   # 0x26d2
        C_OR             R0, R1   # 0x26d6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x26d8
        BRA_PRED         4, L2702   # 0x26dc
        SHRI             R0, R1, 16   # 0x26e0
        SHLI             R3, R3, 16   # 0x26e4
        C_OR             R0, R3   # 0x26e8
        C_AND            R1, R7   # 0x26ea
        C_ADDI           R2, 1   # 0x26ec
        SETP_EQ_NP       P0, R0, R4, R2   # 0x26ee
        BRA_PRED         4, L26ca   # 0x26f2
        C_BRA            L270e   # 0x26f6
L26f8:  MOVI             R4, 0   # 0x26f8
        C_MOV            R0, R12   # 0x26fc
        C_MOV            R1, R6   # 0x26fe
        C_BRA            L270e   # 0x2700
L2702:  MOVI             R0, 0   # 0x2702
        ADDI             R4, R2, 1   # 0x2706
        MOVI             R1, 0   # 0x270a
L270e:  ST_LOCAL         R5, 156   # 0x270e
        ADDI             R2, R5, 1   # 0x2712
        ST_LOCAL         R2, 152   # 0x2716
        C_MOV            R9, R12   # 0x271a
        C_MOV            R14, R6   # 0x271c
        C_MOV            R12, R0   # 0x271e
        C_MOV            R6, R1   # 0x2720
        LD_LOCAL         R0, 148   # 0x2722
        ST_LOCAL         R0, 100   # 0x2726
L272a:  SETP_LT_NP       P0, R0, R8, R4   # 0x272a
        BRA_PRED         0, L2764   # 0x272e
        SHLI             R0, R12, 16   # 0x2732
        AND              R1, R0, R6, R0   # 0x2736
        ADD              R2, R0, R6, R0   # 0x273a
        C_OR             R0, R6   # 0x273e
        C_ANDN           R0, R2   # 0x2740
        C_OR             R0, R1   # 0x2742
        SHRI             R0, R0, 31   # 0x2744
        SHRI             R1, R12, 16   # 0x2748
        C_ADD            R0, R1   # 0x274c
        C_OR             R0, R2   # 0x274e
        LD_LOCAL         R1, 100   # 0x2750
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2754
        BRA_PRED         0, L2b6e   # 0x2758
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x275c
        BRA_PRED         0, L2b6e   # 0x2760
L2764:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2764
        BRA_PRED         4, L2874   # 0x2768
        LD_LOCAL         R0, 100   # 0x276c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2770
        BRA_PRED         0, L28aa   # 0x2774
        SHLI             R0, R12, 16   # 0x2778
        AND              R1, R0, R6, R0   # 0x277c
        ADD              R2, R0, R6, R0   # 0x2780
        C_OR             R0, R6   # 0x2784
        C_ANDN           R0, R2   # 0x2786
        C_OR             R0, R1   # 0x2788
        SHRI             R0, R0, 31   # 0x278a
        SHRI             R1, R12, 16   # 0x278e
        C_ADD            R0, R1   # 0x2792
        C_OR             R0, R2   # 0x2794
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2796
        BRA_PRED         4, L28aa   # 0x279a
        LD_GLOBAL_IDX    R3, R12, R6, 0, 8   # 0x279e
        ST_LOCAL         R12, 104   # 0x27a2
        LD_GLOBAL_IDX    R5, R12, R6, 0, 12   # 0x27a6
        LD_GLOBAL_IDX    R0, R9, R14, 0, 8   # 0x27aa
        LD_GLOBAL_IDX    R1, R9, R14, 0, 12   # 0x27ae
        SHLI             R1, R1, 16   # 0x27b2
        SHRI             R2, R0, 16   # 0x27b6
        OR               R13, R1, R2, R0   # 0x27ba
        AND              R1, R0, R7, R0   # 0x27be
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x27c2
        ANDI             R0, R12, 128   # 0x27c6
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x27ca
        ST_LOCAL         R4, 96   # 0x27ce
        ST_LOCAL         R6, 108   # 0x27d2
        ST_LOCAL         R14, 112   # 0x27d6
        BRA_PRED         4, L28d4   # 0x27da
        ST_LOCAL         R1, 132   # 0x27de
        ST_LOCAL         R13, 136   # 0x27e2
        ST_LOCAL         R5, 128   # 0x27e6
        ST_LOCAL         R3, 124   # 0x27ea
        SHRI             R0, R12, 3   # 0x27ee
        C_ANDI           R0, 15   # 0x27f2
        MULI             R3, R0, 17   # 0x27f4
        ANDI             R0, R12, 7   # 0x27f8
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x27fc
        LD_LOCAL         R8, 120   # 0x2800
        BRA_PRED         0, L28de   # 0x2804
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2808
        C_MOV            R6, R12   # 0x280c
        BRA_PRED         0, L2912   # 0x280e
        MOVI             R1, 34   # 0x2812
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2816
        SEL              R6, 0, R3, R1, R0   # 0x281a
        C_MOV            R13, R8   # 0x281e
        LD_LOCAL         R8, 116   # 0x2820
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2824
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x2828
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x282c
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x2830
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2834
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x2838
        ST_GLOBAL        R3, R15, 32   # 0x283c
        SHLI             R2, R2, 16   # 0x2840
        SHRI             R3, R0, 16   # 0x2844
        C_OR             R2, R3   # 0x2848
        AND              R3, R0, R7, R0   # 0x284a
        CALL             R14, 127826   # 0x284e
        MOVI             R15, 2   # 0x2852
        LD_GLOBAL        R15, R15, 24   # 0x2856
        SRD              R3, 3   # 0x285a
        C_ADD            R15, R3   # 0x285c
        C_MOV            R6, R1   # 0x285e
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2860
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2864
        BRA_PRED         0, L2870   # 0x2868
        SZ_GLOBAL_ST_16  R6, R13, R8, 0, 102   # 0x286c
L2870:  C_MOV            R8, R13   # 0x2870
        C_BRA            L290e   # 0x2872
L2874:  LD_GLOBAL_IDX    R1, R12, R6, 0, 0   # 0x2874
        LD_GLOBAL_IDX    R0, R12, R6, 0, 4   # 0x2878
        SHLI             R0, R0, 16   # 0x287c
        SHRI             R2, R1, 16   # 0x2880
        C_OR             R0, R2   # 0x2884
        AND              R2, R1, R7, R0   # 0x2886
        MOVI             R1, 0   # 0x288a
        ST_LOCAL         R1, 96   # 0x288e
        LD_LOCAL         R1, 100   # 0x2892
        ADDI             R1, R1, -1   # 0x2896
        ST_LOCAL         R1, 100   # 0x289a
        C_MOV            R1, R9   # 0x289e
        C_MOV            R3, R14   # 0x28a0
        C_MOV            R4, R12   # 0x28a2
        C_MOV            R5, R6   # 0x28a4
        BRA              L2b00   # 0x28a6
L28aa:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x28aa
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x28ae
        SHLI             R1, R1, 16   # 0x28b2
        SHRI             R2, R0, 16   # 0x28b6
        C_OR             R1, R2   # 0x28ba
        AND              R3, R0, R7, R0   # 0x28bc
        ADDI             R4, R4, -1   # 0x28c0
        ST_LOCAL         R4, 96   # 0x28c4
        C_MOV            R0, R12   # 0x28c8
        C_MOV            R2, R6   # 0x28ca
        C_MOV            R4, R9   # 0x28cc
        C_MOV            R5, R14   # 0x28ce
        BRA              L2b00   # 0x28d0
L28d4:  ANDI             R2, R12, 127   # 0x28d4
        LD_LOCAL         R8, 120   # 0x28d8
        C_BRA            L2962   # 0x28dc
L28de:  LD_LOCAL         R13, 116   # 0x28de
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 96   # 0x28e2
        ADDI             R2, R13, 64   # 0x28e6
        C_MOV            R1, R8   # 0x28ea
        CALL             R14, 128884   # 0x28ec
        MOVI             R15, 2   # 0x28f0
        LD_GLOBAL        R15, R15, 24   # 0x28f4
        SRD              R3, 3   # 0x28f8
        C_ADD            R15, R3   # 0x28fa
        C_MOV            R6, R1   # 0x28fc
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 100   # 0x28fe
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2902
        BRA_PRED         0, L290e   # 0x2906
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 100   # 0x290a
L290e:  MOVI             R7, 65535   # 0x290e
L2912:  AND              R1, R6, R7, R0   # 0x2912
        LD_LOCAL         R7, 116   # 0x2916
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x291a
        CALL             R14, 130132   # 0x291e
        MOVI             R15, 2   # 0x2922
        LD_GLOBAL        R15, R15, 24   # 0x2926
        SRD              R3, 3   # 0x292a
        C_ADD            R15, R3   # 0x292c
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x292e
        MOVI             R7, 65535   # 0x2932
        MOVI             R0, 65280   # 0x2936
        C_AND            R0, R12   # 0x293a
        ANDI             R2, R6, 127   # 0x293c
        C_OR             R0, R2   # 0x2940
        ORI              R0, R0, 128   # 0x2942
        LD_LOCAL         R1, 132   # 0x2946
        LD_LOCAL         R3, 136   # 0x294a
        SZ_GLOBAL_ST_16  R0, R3, R1, 0, 0   # 0x294e
        LD_LOCAL         R6, 108   # 0x2952
        LD_LOCAL         R14, 112   # 0x2956
        LD_LOCAL         R3, 124   # 0x295a
        LD_LOCAL         R5, 128   # 0x295e
L2962:  SHLI             R0, R5, 16   # 0x2962
        SHRI             R1, R3, 16   # 0x2966
        OR               R13, R0, R1, R0   # 0x296a
        AND              R1, R3, R7, R0   # 0x296e
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x2972
        ANDI             R0, R12, 128   # 0x2976
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x297a
        BRA_PRED         4, L2a0c   # 0x297e
        ST_LOCAL         R1, 132   # 0x2982
        ST_LOCAL         R2, 124   # 0x2986
        SHRI             R0, R12, 3   # 0x298a
        C_ANDI           R0, 15   # 0x298e
        MULI             R3, R0, 17   # 0x2990
        ANDI             R0, R12, 7   # 0x2994
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2998
        ST_LOCAL         R13, 128   # 0x299c
        BRA_PRED         0, L2a16   # 0x29a0
        SETP_NE_NPI      P0, R0, R0, 0   # 0x29a4
        C_MOV            R6, R12   # 0x29a8
        BRA_PRED         0, L2a4e   # 0x29aa
        MOVI             R1, 34   # 0x29ae
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x29b2
        SEL              R6, 0, R3, R1, R0   # 0x29b6
        LD_LOCAL         R13, 116   # 0x29ba
        SZ_GLOBAL_LD_U16 R5, R8, R13, 0, 2   # 0x29be
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 0   # 0x29c2
        LD_GLOBAL_IDX    R1, R8, R13, 0, 40   # 0x29c6
        LD_GLOBAL_IDX    R0, R8, R13, 0, 32   # 0x29ca
        LD_GLOBAL_IDX    R2, R8, R13, 0, 36   # 0x29ce
        SZ_GLOBAL_LD_U16 R3, R8, R13, 0, 96   # 0x29d2
        ST_GLOBAL        R3, R15, 32   # 0x29d6
        SHLI             R2, R2, 16   # 0x29da
        SHRI             R3, R0, 16   # 0x29de
        C_OR             R2, R3   # 0x29e2
        AND              R3, R0, R7, R0   # 0x29e4
        CALL             R14, 127621   # 0x29e8
        MOVI             R15, 2   # 0x29ec
        LD_GLOBAL        R15, R15, 24   # 0x29f0
        SRD              R3, 3   # 0x29f4
        C_ADD            R15, R3   # 0x29f6
        C_MOV            R6, R1   # 0x29f8
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 102   # 0x29fa
        SETP_NE_NPI      P0, R0, R0, 0   # 0x29fe
        BRA_PRED         0, L2a4a   # 0x2a02
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 102   # 0x2a06
        C_BRA            L2a4a   # 0x2a0a
L2a0c:  MOVI             R13, 65535   # 0x2a0c
        ANDI             R0, R12, 127   # 0x2a10
        C_BRA            L2a9c   # 0x2a14
L2a16:  LD_LOCAL         R0, 116   # 0x2a16
        SZ_GLOBAL_LD_U16 R4, R8, R0, 0, 96   # 0x2a1a
        ADDI             R2, R0, 64   # 0x2a1e
        C_MOV            R1, R8   # 0x2a22
        CALL             R14, 128728   # 0x2a24
        MOVI             R15, 2   # 0x2a28
        LD_GLOBAL        R15, R15, 24   # 0x2a2c
        SRD              R3, 3   # 0x2a30
        C_ADD            R15, R3   # 0x2a32
        C_MOV            R6, R1   # 0x2a34
        LD_LOCAL         R1, 116   # 0x2a36
        SZ_GLOBAL_LD_U16 R0, R8, R1, 0, 100   # 0x2a3a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a3e
        BRA_PRED         0, L2a4a   # 0x2a42
        SZ_GLOBAL_ST_16  R6, R8, R1, 0, 100   # 0x2a46
L2a4a:  MOVI             R7, 65535   # 0x2a4a
L2a4e:  MOVI             R13, 65535   # 0x2a4e
        AND              R1, R6, R7, R0   # 0x2a52
        LD_LOCAL         R7, 116   # 0x2a56
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x2a5a
        CALL             R14, 129972   # 0x2a5e
        MOVI             R15, 2   # 0x2a62
        LD_GLOBAL        R15, R15, 24   # 0x2a66
        SRD              R3, 3   # 0x2a6a
        C_ADD            R15, R3   # 0x2a6c
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x2a6e
        MOVI             R0, 65280   # 0x2a72
        AND              R1, R12, R0, R0   # 0x2a76
        ANDI             R0, R6, 127   # 0x2a7a
        C_OR             R1, R0   # 0x2a7e
        ORI              R1, R1, 128   # 0x2a80
        LD_LOCAL         R2, 128   # 0x2a84
        LD_LOCAL         R3, 132   # 0x2a88
        SZ_GLOBAL_ST_16  R1, R2, R3, 0, 0   # 0x2a8c
        LD_LOCAL         R6, 108   # 0x2a90
        LD_LOCAL         R14, 112   # 0x2a94
        LD_LOCAL         R2, 124   # 0x2a98
L2a9c:  SETP_LT_U_NP     P0, R0, R0, R2   # 0x2a9c
        LD_LOCAL         R4, 104   # 0x2aa0
        BRA_PRED         4, L2ad2   # 0x2aa4
        LD_GLOBAL_IDX    R1, R4, R6, 0, 0   # 0x2aa8
        LD_GLOBAL_IDX    R0, R4, R6, 0, 4   # 0x2aac
        SHLI             R0, R0, 16   # 0x2ab0
        SHRI             R2, R1, 16   # 0x2ab4
        C_OR             R0, R2   # 0x2ab8
        AND              R2, R1, R13, R0   # 0x2aba
        LD_LOCAL         R1, 100   # 0x2abe
        ADDI             R1, R1, -1   # 0x2ac2
        ST_LOCAL         R1, 100   # 0x2ac6
        C_MOV            R1, R9   # 0x2aca
        C_MOV            R3, R14   # 0x2acc
        C_MOV            R5, R6   # 0x2ace
        C_BRA            L2afc   # 0x2ad0
L2ad2:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x2ad2
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x2ad6
        SHLI             R1, R1, 16   # 0x2ada
        SHRI             R2, R0, 16   # 0x2ade
        C_OR             R1, R2   # 0x2ae2
        AND              R3, R0, R13, R0   # 0x2ae4
        LD_LOCAL         R0, 96   # 0x2ae8
        ADDI             R0, R0, -1   # 0x2aec
        ST_LOCAL         R0, 96   # 0x2af0
        C_MOV            R0, R4   # 0x2af4
        C_MOV            R2, R6   # 0x2af6
        C_MOV            R4, R9   # 0x2af8
        C_MOV            R5, R14   # 0x2afa
L2afc:  MOVI             R8, 0   # 0x2afc
L2b00:  SHLI             R6, R11, 16   # 0x2b00
        AND              R7, R6, R10, R0   # 0x2b04
        ADD              R14, R6, R10, R0   # 0x2b08
        C_OR             R6, R10   # 0x2b0c
        C_ANDN           R6, R14   # 0x2b0e
        C_OR             R6, R7   # 0x2b10
        SHRI             R6, R6, 31   # 0x2b12
        SHRI             R7, R11, 16   # 0x2b16
        C_ADD            R6, R7   # 0x2b1a
        C_OR             R6, R14   # 0x2b1c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2b1e
        BRA_PRED         4, L2b30   # 0x2b22
        ST_LOCAL         R4, 140   # 0x2b26
        ST_LOCAL         R5, 144   # 0x2b2a
        C_BRA            L2b56   # 0x2b2e
L2b30:  SHLI             R6, R4, 16   # 0x2b30
        ADD              R7, R6, R5, R0   # 0x2b34
        ST_GLOBAL_IDX    R7, R11, R10, 0, 0   # 0x2b38
        OR               R14, R6, R5, R0   # 0x2b3c
        ANDN             R7, R14, R7, R0   # 0x2b40
        C_AND            R6, R5   # 0x2b44
        C_OR             R6, R7   # 0x2b46
        SHRI             R6, R6, 31   # 0x2b48
        SHRI             R7, R4, 16   # 0x2b4c
        C_ADD            R6, R7   # 0x2b50
        ST_GLOBAL_IDX    R6, R11, R10, 0, 4   # 0x2b52
L2b56:  C_MOV            R9, R1   # 0x2b56
        C_MOV            R14, R3   # 0x2b58
        C_MOV            R12, R0   # 0x2b5a
        C_MOV            R6, R2   # 0x2b5c
        C_MOV            R11, R4   # 0x2b5e
        C_MOV            R10, R5   # 0x2b60
        MOVI             R7, 65535   # 0x2b62
        LD_LOCAL         R4, 96   # 0x2b66
        BRA              L272a   # 0x2b6a
L2b6e:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2b6e
        LD_LOCAL         R4, 148   # 0x2b72
        LD_LOCAL         R5, 152   # 0x2b76
        BRA_PRED         4, L26ba   # 0x2b7a
        ST_GLOBAL_IDX    R8, R11, R10, 0, 4   # 0x2b7e
        ST_GLOBAL_IDX    R8, R11, R10, 0, 0   # 0x2b82
        C_SHLI           R4, 1   # 0x2b86
        LD_LOCAL         R0, 156   # 0x2b88
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b8c
        LD_LOCAL         R9, 140   # 0x2b90
        C_MOV            R12, R9   # 0x2b94
        LD_LOCAL         R13, 144   # 0x2b96
        C_MOV            R6, R13   # 0x2b9a
        BRA_PRED         4, L2ba8   # 0x2b9c
        BRA              L269a   # 0x2ba0
L2ba4:  C_MOV            R9, R12   # 0x2ba4
        C_MOV            R13, R6   # 0x2ba6
L2ba8:  LD_GLOBAL_IDX    R1, R9, R13, 0, 0   # 0x2ba8
        LD_GLOBAL_IDX    R0, R9, R13, 0, 4   # 0x2bac
        SHLI             R0, R0, 16   # 0x2bb0
        SHRI             R2, R1, 16   # 0x2bb4
        OR               R3, R0, R2, R0   # 0x2bb8
        MOVI             R0, 65535   # 0x2bbc
        AND              R4, R1, R0, R0   # 0x2bc0
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x2bc4
        SHLI             R1, R1, 16   # 0x2bc8
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x2bcc
        SHRI             R5, R2, 16   # 0x2bd0
        OR               R7, R1, R5, R0   # 0x2bd4
        AND              R8, R2, R0, R0   # 0x2bd8
        LD_GLOBAL_IDX    R5, R7, R8, 0, 8   # 0x2bdc
        SZ_GLOBAL_LD_U16 R1, R7, R8, 0, 12   # 0x2be0
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x2be4
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x2be8
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x2bec
        ST_GLOBAL_IDX    R5, R3, R4, 0, 8   # 0x2bf0
        AND              R5, R2, R0, R0   # 0x2bf4
        ST_GLOBAL_IDX    R5, R7, R8, 0, 12   # 0x2bf8
        ST_GLOBAL_IDX    R1, R7, R8, 0, 8   # 0x2bfc
        LD_GLOBAL_IDX    R5, R7, R8, 0, 0   # 0x2c00
        SZ_GLOBAL_LD_U16 R6, R7, R8, 0, 4   # 0x2c04
        ST_GLOBAL_IDX    R6, R3, R4, 0, 4   # 0x2c08
        ST_GLOBAL_IDX    R5, R3, R4, 0, 0   # 0x2c0c
        LD_LOCAL         R3, 164   # 0x2c10
        SHLI             R3, R3, 16   # 0x2c14
        SRAI             R3, R3, 16   # 0x2c18
        MOVI48           R4, 4294967295   # 0x2c1c
        SETP_LT_NP       P0, R0, R4, R3   # 0x2c22
        MOVI             R3, 0   # 0x2c26
        ST_GLOBAL_IDX    R3, R7, R8, 0, 4   # 0x2c2a
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2c2e
        ST_LOCAL         R9, 140   # 0x2c32
        C_MOV            R14, R13   # 0x2c36
        C_MOV            R10, R14   # 0x2c38
        BRA_PRED         4, L2c8c   # 0x2c3a
        LD_LOCAL         R11, 164   # 0x2c3e
L2c42:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2c42
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2c46
        SHLI             R4, R4, 16   # 0x2c4a
        SHRI             R5, R3, 16   # 0x2c4e
        C_OR             R4, R5   # 0x2c52
        C_AND            R3, R0   # 0x2c54
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x2c56
        AND              R4, R11, R0, R0   # 0x2c5a
        SETP_EQ_NP       P0, R0, R3, R4   # 0x2c5e
        BRA_PRED         0, L2cdc   # 0x2c62
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2c66
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2c6a
        SHRI             R5, R4, 16   # 0x2c6e
        SHLI             R6, R3, 16   # 0x2c72
        OR               R9, R6, R5, R0   # 0x2c76
        C_AND            R3, R0   # 0x2c7a
        C_OR             R3, R4   # 0x2c7c
        AND              R10, R4, R0, R0   # 0x2c7e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2c82
        BRA_PRED         4, L2c42   # 0x2c86
        C_BRA            L2cd4   # 0x2c8a
L2c8c:  LD_LOCAL         R11, 172   # 0x2c8c
L2c90:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2c90
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2c94
        SHLI             R4, R4, 16   # 0x2c98
        SHRI             R5, R3, 16   # 0x2c9c
        C_OR             R4, R5   # 0x2ca0
        C_AND            R3, R0   # 0x2ca2
        SZ_GLOBAL_LD_U8  R3, R4, R3, 0, 0   # 0x2ca4
        SETP_EQ_NP       P0, R0, R3, R11   # 0x2ca8
        BRA_PRED         0, L2cdc   # 0x2cac
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2cb0
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2cb4
        SHRI             R5, R4, 16   # 0x2cb8
        SHLI             R6, R3, 16   # 0x2cbc
        OR               R9, R6, R5, R0   # 0x2cc0
        C_AND            R3, R0   # 0x2cc4
        C_OR             R3, R4   # 0x2cc6
        AND              R10, R4, R0, R0   # 0x2cc8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2ccc
        BRA_PRED         0, L2c90   # 0x2cd0
L2cd4:  MOVI             R9, 0   # 0x2cd4
        MOVI             R10, 0   # 0x2cd8
L2cdc:  SHLI             R2, R2, 16   # 0x2cdc
        SHRI             R3, R1, 16   # 0x2ce0
        SHLI             R4, R9, 16   # 0x2ce4
        AND              R5, R4, R10, R0   # 0x2ce8
        ADD              R6, R4, R10, R0   # 0x2cec
        C_OR             R4, R10   # 0x2cf0
        C_ANDN           R4, R6   # 0x2cf2
        C_OR             R4, R5   # 0x2cf4
        SHRI             R4, R4, 31   # 0x2cf6
        SHRI             R5, R9, 16   # 0x2cfa
        C_ADD            R4, R5   # 0x2cfe
        C_OR             R4, R6   # 0x2d00
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2d02
        BRA_PRED         0, L2d2a   # 0x2d06
        LD_LOCAL         R5, 140   # 0x2d0a
        LD_GLOBAL_IDX    R4, R5, R14, 0, 0   # 0x2d0e
        LD_GLOBAL_IDX    R5, R5, R14, 0, 4   # 0x2d12
        SHLI             R5, R5, 16   # 0x2d16
        SHRI             R6, R4, 16   # 0x2d1a
        OR               R9, R5, R6, R0   # 0x2d1e
        MOVI             R5, 65535   # 0x2d22
        AND              R10, R4, R5, R0   # 0x2d26
L2d2a:  OR               R11, R2, R3, R0   # 0x2d2a
        C_AND            R0, R1   # 0x2d2e
        ST_LOCAL         R0, 96   # 0x2d30
        SHLI             R0, R9, 16   # 0x2d34
        AND              R1, R0, R10, R0   # 0x2d38
        ADD              R2, R0, R10, R0   # 0x2d3c
        C_OR             R0, R10   # 0x2d40
        C_ANDN           R0, R2   # 0x2d42
        C_OR             R0, R1   # 0x2d44
        SHRI             R0, R0, 31   # 0x2d46
        SHRI             R1, R9, 16   # 0x2d4a
        C_ADD            R0, R1   # 0x2d4e
        C_OR             R0, R2   # 0x2d50
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d52
        BRA_PRED         0, L2dbc   # 0x2d56
        LD_LOCAL         R1, 140   # 0x2d5a
        LD_GLOBAL_IDX    R0, R1, R14, 0, 8   # 0x2d5e
        C_MOV            R12, R14   # 0x2d62
        LD_GLOBAL_IDX    R1, R1, R14, 0, 12   # 0x2d64
        SHLI             R1, R1, 16   # 0x2d68
        SHRI             R2, R0, 16   # 0x2d6c
        C_OR             R1, R2   # 0x2d70
        MOVI             R13, 65535   # 0x2d72
        C_AND            R0, R13   # 0x2d76
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x2d78
        LD_LOCAL         R1, 160   # 0x2d7c
L2d80:  AND              R2, R1, R13, R0   # 0x2d80
        C_MOV            R1, R6   # 0x2d84
        CALL             R14, 128095   # 0x2d86
        MOVI             R15, 2   # 0x2d8a
        LD_GLOBAL        R15, R15, 24   # 0x2d8e
        SRD              R3, 3   # 0x2d92
        C_ADD            R15, R3   # 0x2d94
        LD_GLOBAL_IDX    R0, R9, R10, 0, 4   # 0x2d96
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2d9a
        SHRI             R2, R4, 16   # 0x2d9e
        SHLI             R3, R0, 16   # 0x2da2
        OR               R9, R3, R2, R0   # 0x2da6
        C_AND            R0, R13   # 0x2daa
        C_OR             R0, R4   # 0x2dac
        AND              R10, R4, R13, R0   # 0x2dae
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2db2
        BRA_PRED         0, L2d80   # 0x2db6
        C_BRA            L2dc2   # 0x2dba
L2dbc:  C_MOV            R12, R14   # 0x2dbc
        LD_LOCAL         R1, 160   # 0x2dbe
L2dc2:  ST_LOCAL         R1, 160   # 0x2dc2
        LD_LOCAL         R5, 140   # 0x2dc6
        C_MOV            R13, R12   # 0x2dca
        LD_GLOBAL_IDX    R1, R5, R13, 0, 0   # 0x2dcc
        LD_GLOBAL_IDX    R0, R5, R13, 0, 4   # 0x2dd0
        SHLI             R0, R0, 16   # 0x2dd4
        SHRI             R2, R1, 16   # 0x2dd8
        C_OR             R2, R0   # 0x2ddc
        MOVI             R0, 65535   # 0x2dde
        C_AND            R1, R0   # 0x2de2
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2de4
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x2de8
        ST_GLOBAL_IDX    R4, R7, R8, 0, 12   # 0x2dec
        ST_GLOBAL_IDX    R3, R7, R8, 0, 8   # 0x2df0
        SHRI             R3, R11, 16   # 0x2df4
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x2df8
        SHLI             R3, R11, 16   # 0x2dfc
        LD_LOCAL         R4, 96   # 0x2e00
        C_OR             R3, R4   # 0x2e04
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2e06
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2e0a
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x2e0e
        ST_GLOBAL_IDX    R4, R7, R8, 0, 4   # 0x2e12
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2e16
        SHRI             R3, R7, 16   # 0x2e1a
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x2e1e
        SHLI             R3, R7, 16   # 0x2e22
        C_OR             R3, R8   # 0x2e26
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2e28
        C_MOV            R1, R5   # 0x2e2c
        MOVI             R9, 1   # 0x2e2e
        MOVI             R3, 0   # 0x2e32
L2e36:  MOVI             R6, 0   # 0x2e36
        MOVI             R2, 0   # 0x2e3a
        MOVI             R4, 0   # 0x2e3e
        MOVI             R5, 0   # 0x2e42
        ST_LOCAL         R5, 96   # 0x2e46
        ST_LOCAL         R5, 100   # 0x2e4a
        ST_LOCAL         R9, 112   # 0x2e4e
L2e52:  ST_LOCAL         R6, 104   # 0x2e52
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2e56
        BRA_PRED         0, L2e96   # 0x2e5a
        MOVI             R5, 0   # 0x2e5e
        C_MOV            R6, R1   # 0x2e62
        C_MOV            R7, R13   # 0x2e64
L2e66:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x2e66
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x2e6a
        AND              R6, R14, R0, R0   # 0x2e6e
        C_OR             R6, R7   # 0x2e72
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2e74
        BRA_PRED         4, L2ea0   # 0x2e78
        SHRI             R6, R7, 16   # 0x2e7c
        SHLI             R14, R14, 16   # 0x2e80
        C_OR             R6, R14   # 0x2e84
        C_AND            R7, R0   # 0x2e86
        C_ADDI           R5, 1   # 0x2e88
        SETP_EQ_NP       P0, R0, R9, R5   # 0x2e8a
        BRA_PRED         4, L2e66   # 0x2e8e
        C_MOV            R8, R9   # 0x2e92
        C_BRA            L2eac   # 0x2e94
L2e96:  MOVI             R8, 0   # 0x2e96
        C_MOV            R6, R1   # 0x2e9a
        C_MOV            R7, R13   # 0x2e9c
        C_BRA            L2eac   # 0x2e9e
L2ea0:  MOVI             R6, 0   # 0x2ea0
        ADDI             R8, R5, 1   # 0x2ea4
        MOVI             R7, 0   # 0x2ea8
L2eac:  LD_LOCAL         R5, 104   # 0x2eac
        C_ADDI           R5, 1   # 0x2eb0
        ST_LOCAL         R5, 108   # 0x2eb2
        C_MOV            R5, R1   # 0x2eb6
        C_MOV            R14, R13   # 0x2eb8
        C_MOV            R1, R6   # 0x2eba
        C_MOV            R13, R7   # 0x2ebc
L2ebe:  SETP_LT_NP       P0, R0, R3, R8   # 0x2ebe
        BRA_PRED         0, L2ef4   # 0x2ec2
        SHLI             R6, R1, 16   # 0x2ec6
        AND              R7, R6, R13, R0   # 0x2eca
        ADD              R10, R6, R13, R0   # 0x2ece
        C_OR             R6, R13   # 0x2ed2
        C_ANDN           R6, R10   # 0x2ed4
        C_OR             R6, R7   # 0x2ed6
        SHRI             R6, R6, 31   # 0x2ed8
        SHRI             R7, R1, 16   # 0x2edc
        C_ADD            R6, R7   # 0x2ee0
        C_OR             R6, R10   # 0x2ee2
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2ee4
        BRA_PRED         0, L304e   # 0x2ee8
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2eec
        BRA_PRED         0, L304e   # 0x2ef0
L2ef4:  SETP_NE_NPI      P0, R0, R8, 0   # 0x2ef4
        BRA_PRED         4, L2fc2   # 0x2ef8
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2efc
        BRA_PRED         0, L2f9e   # 0x2f00
        SHLI             R6, R1, 16   # 0x2f04
        AND              R7, R6, R13, R0   # 0x2f08
        ADD              R10, R6, R13, R0   # 0x2f0c
        C_OR             R6, R13   # 0x2f10
        C_ANDN           R6, R10   # 0x2f12
        C_OR             R6, R7   # 0x2f14
        SHRI             R6, R6, 31   # 0x2f16
        SHRI             R7, R1, 16   # 0x2f1a
        C_ADD            R6, R7   # 0x2f1e
        C_OR             R6, R10   # 0x2f20
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2f22
        BRA_PRED         4, L2f9e   # 0x2f26
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x2f2a
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x2f2e
        SHLI             R7, R7, 16   # 0x2f32
        SHRI             R10, R6, 16   # 0x2f36
        C_OR             R7, R10   # 0x2f3a
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x2f3c
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x2f40
        C_AND            R6, R0   # 0x2f44
        SZ_GLOBAL_LD_U8  R12, R7, R6, 0, 1   # 0x2f46
        SZ_GLOBAL_ST_8   R12, R7, R6, 0, 0   # 0x2f4a
        SHLI             R11, R11, 16   # 0x2f4e
        SHRI             R12, R10, 16   # 0x2f52
        C_OR             R11, R12   # 0x2f56
        C_AND            R10, R0   # 0x2f58
        SZ_GLOBAL_LD_U8  R12, R11, R10, 0, 1   # 0x2f5a
        SZ_GLOBAL_ST_8   R12, R11, R10, 0, 0   # 0x2f5e
        SZ_GLOBAL_LD_U16 R6, R7, R6, 0, 2   # 0x2f62
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x2f66
        SHLI             R7, R7, 16   # 0x2f6a
        SRAI             R7, R7, 16   # 0x2f6e
        SHLI             R6, R6, 16   # 0x2f72
        SRAI             R6, R6, 16   # 0x2f76
        SETP_LT_NP       P0, R0, R7, R6   # 0x2f7a
        BRA_PRED         4, L2f9e   # 0x2f7e
        LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x2f82
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x2f86
        SHLI             R7, R7, 16   # 0x2f8a
        SHRI             R10, R6, 16   # 0x2f8e
        OR               R12, R7, R10, R0   # 0x2f92
        C_MOV            R7, R13   # 0x2f96
        AND              R13, R6, R0, R0   # 0x2f98
        C_BRA            L2fe0   # 0x2f9c
L2f9e:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x2f9e
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x2fa2
        SHLI             R7, R7, 16   # 0x2fa6
        SHRI             R10, R6, 16   # 0x2faa
        OR               R11, R7, R10, R0   # 0x2fae
        AND              R10, R6, R0, R0   # 0x2fb2
        ADDI             R8, R8, -1   # 0x2fb6
        C_MOV            R12, R1   # 0x2fba
        C_MOV            R6, R5   # 0x2fbc
        C_MOV            R7, R14   # 0x2fbe
        C_BRA            L2fea   # 0x2fc0
L2fc2:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x2fc2
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x2fc6
        SHLI             R7, R7, 16   # 0x2fca
        SHRI             R8, R6, 16   # 0x2fce
        OR               R12, R7, R8, R0   # 0x2fd2
        C_MOV            R7, R13   # 0x2fd6
        AND              R13, R6, R0, R0   # 0x2fd8
        MOVI             R8, 0   # 0x2fdc
L2fe0:  ADDI             R9, R9, -1   # 0x2fe0
        C_MOV            R11, R5   # 0x2fe4
        C_MOV            R10, R14   # 0x2fe6
        C_MOV            R6, R1   # 0x2fe8
L2fea:  SHLI             R5, R2, 16   # 0x2fea
        AND              R14, R5, R4, R0   # 0x2fee
        ADD              R1, R5, R4, R0   # 0x2ff2
        C_OR             R5, R4   # 0x2ff6
        C_ANDN           R5, R1   # 0x2ff8
        C_OR             R5, R14   # 0x2ffa
        SHRI             R5, R5, 31   # 0x2ffc
        SHRI             R14, R2, 16   # 0x3000
        C_ADD            R5, R14   # 0x3004
        C_OR             R1, R5   # 0x3006
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x3008
        BRA_PRED         4, L301a   # 0x300c
        ST_LOCAL         R6, 96   # 0x3010
        ST_LOCAL         R7, 100   # 0x3014
        C_BRA            L3040   # 0x3018
L301a:  SHLI             R1, R6, 16   # 0x301a
        ADD              R5, R1, R7, R0   # 0x301e
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x3022
        OR               R14, R1, R7, R0   # 0x3026
        ANDN             R5, R14, R5, R0   # 0x302a
        C_AND            R1, R7   # 0x302e
        C_OR             R1, R5   # 0x3030
        SHRI             R1, R1, 31   # 0x3032
        SHRI             R5, R6, 16   # 0x3036
        C_ADD            R1, R5   # 0x303a
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x303c
L3040:  C_MOV            R5, R11   # 0x3040
        C_MOV            R14, R10   # 0x3042
        C_MOV            R1, R12   # 0x3044
        C_MOV            R2, R6   # 0x3046
        C_MOV            R4, R7   # 0x3048
        BRA              L2ebe   # 0x304a
L304e:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x304e
        LD_LOCAL         R9, 112   # 0x3052
        LD_LOCAL         R6, 108   # 0x3056
        BRA_PRED         4, L2e52   # 0x305a
        ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x305e
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x3062
        C_SHLI           R9, 1   # 0x3066
        LD_LOCAL         R1, 104   # 0x3068
        SETP_NE_NPI      P0, R0, R1, 0   # 0x306c
        LD_LOCAL         R4, 96   # 0x3070
        C_MOV            R1, R4   # 0x3074
        LD_LOCAL         R5, 100   # 0x3076
        C_MOV            R13, R5   # 0x307a
        BRA_PRED         0, L2e36   # 0x307c
        LD_GLOBAL_IDX    R1, R4, R5, 0, 4   # 0x3080
        LD_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x3084
        MOVI             R7, 65535   # 0x3088
        AND              R2, R1, R7, R0   # 0x308c
        C_OR             R2, R0   # 0x3090
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3092
        BRA_PRED         0, L3102   # 0x3096
        SHRI             R2, R0, 16   # 0x309a
        SHLI             R1, R1, 16   # 0x309e
        OR               R8, R1, R2, R0   # 0x30a2
        AND              R9, R0, R7, R0   # 0x30a6
        LD_GLOBAL_IDX    R0, R4, R5, 0, 8   # 0x30aa
        LD_GLOBAL_IDX    R1, R4, R5, 0, 12   # 0x30ae
        SHLI             R1, R1, 16   # 0x30b2
        SHRI             R2, R0, 16   # 0x30b6
        C_OR             R1, R2   # 0x30ba
        C_AND            R0, R7   # 0x30bc
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x30be
        LD_LOCAL         R1, 160   # 0x30c2
L30c6:  AND              R2, R1, R7, R0   # 0x30c6
        C_MOV            R1, R6   # 0x30ca
        CALL             R14, 127676   # 0x30cc
        MOVI             R15, 2   # 0x30d0
        LD_GLOBAL        R15, R15, 24   # 0x30d4
        SRD              R3, 3   # 0x30d8
        C_ADD            R15, R3   # 0x30da
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x30dc
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x30e0
        SHRI             R2, R4, 16   # 0x30e4
        SHLI             R3, R0, 16   # 0x30e8
        OR               R8, R3, R2, R0   # 0x30ec
        C_AND            R0, R7   # 0x30f0
        C_OR             R0, R4   # 0x30f2
        AND              R9, R4, R7, R0   # 0x30f4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x30f8
        BRA_PRED         0, L30c6   # 0x30fc
        C_BRA            L3106   # 0x3100
L3102:  LD_LOCAL         R1, 160   # 0x3102
L3106:  LD_LOCAL         R14, 168   # 0x3106
        LD_LOCAL         R13, 196   # 0x310a
        LD_LOCAL         R12, 192   # 0x310e
        LD_LOCAL         R11, 188   # 0x3112
        LD_LOCAL         R10, 184   # 0x3116
        LD_LOCAL         R9, 180   # 0x311a
        LD_LOCAL         R8, 176   # 0x311e
        C_RET            224   # 0x3122
        MOVI             R15, 2   # 0x3124
        LD_GLOBAL        R15, R15, 24   # 0x3128
        SRD              R14, 3   # 0x312c
        C_ADD            R15, R14   # 0x312e
        MOVI             R0, 2   # 0x3130
        LD_GLOBAL        R1, R0, 44   # 0x3134
        ST_LOCAL         R1, 208   # 0x3138
        LD_GLOBAL        R1, R0, 40   # 0x313c
        ST_LOCAL         R1, 204   # 0x3140
        LD_GLOBAL        R1, R0, 48   # 0x3144
        LD_GLOBAL        R9, R0, 32   # 0x3148
        LD_GLOBAL        R0, R0, 36   # 0x314c
        MOVI             R2, 36   # 0x3150
        C_ADDI           R2, 4   # 0x3154
        MOVI             R8, 36   # 0x3156
        MOVI             R3, 102   # 0x315a
        SZ_GLOBAL_ST_16  R3, R15, R2, 0, 0   # 0x315e
        MOVI             R2, 2000   # 0x3162
        SRD              R11, 0   # 0x3166
        MADLO            R3, R11, R2, R0   # 0x3168
        ADDI             R2, R3, 1332   # 0x316c
        SHLI             R0, R9, 16   # 0x3170
        ADD              R4, R0, R2, R0   # 0x3174
        OR               R5, R0, R2, R0   # 0x3178
        C_ANDN           R5, R4   # 0x317c
        C_AND            R2, R0   # 0x317e
        OR               R10, R2, R5, R0   # 0x3180
        ADD              R5, R0, R3, R0   # 0x3184
        OR               R6, R0, R3, R0   # 0x3188
        C_ANDN           R6, R5   # 0x318c
        AND              R7, R0, R3, R0   # 0x318e
        C_OR             R6, R7   # 0x3192
        ADDI             R7, R8, 2   # 0x3194
        MOVI             R12, 36   # 0x3198
        MOVI             R8, 0   # 0x319c
        SZ_GLOBAL_ST_16  R8, R15, R7, 0, 0   # 0x31a0
        MOVI             R7, 7   # 0x31a4
        ST_GLOBAL        R7, R15, 84   # 0x31a8
        ST_GLOBAL        R1, R15, 80   # 0x31ac
        ST_GLOBAL        R5, R15, 52   # 0x31b0
        ST_GLOBAL        R5, R15, 44   # 0x31b4
        ST_GLOBAL        R4, R15, 68   # 0x31b8
        ADDI             R2, R3, 666   # 0x31bc
        ADD              R1, R0, R2, R0   # 0x31c0
        OR               R4, R0, R2, R0   # 0x31c4
        C_MOV            R7, R2   # 0x31c8
        ST_LOCAL         R7, 212   # 0x31ca
        C_ANDN           R4, R1   # 0x31ce
        ST_GLOBAL        R1, R15, 60   # 0x31d0
        SHRI             R1, R6, 31   # 0x31d4
        C_MOV            R2, R9   # 0x31d8
        ST_LOCAL         R2, 216   # 0x31da
        SHRI             R5, R2, 16   # 0x31de
        C_ADD            R1, R5   # 0x31e2
        ST_GLOBAL        R1, R15, 56   # 0x31e4
        ST_GLOBAL        R1, R15, 48   # 0x31e8
        SHRI             R1, R10, 31   # 0x31ec
        C_ADD            R1, R5   # 0x31f0
        ST_GLOBAL        R1, R15, 72   # 0x31f2
        C_AND            R0, R7   # 0x31f6
        C_OR             R0, R4   # 0x31f8
        SHRI             R0, R0, 31   # 0x31fa
        C_ADD            R0, R5   # 0x31fe
        ST_GLOBAL        R0, R15, 64   # 0x3200
        C_MOV            R4, R11   # 0x3204
        ST_LOCAL         R4, 200   # 0x3206
        SZ_GLOBAL_ST_16  R4, R15, R12, 0, 0   # 0x320a
        MOVI             R0, 666   # 0x320e
        ST_GLOBAL        R0, R15, 76   # 0x3212
        MOVI             R1, 666   # 0x3216
        CALL             R14, 124657   # 0x321a
        MOVI             R15, 2   # 0x321e
        LD_GLOBAL        R15, R15, 24   # 0x3222
        SRD              R3, 3   # 0x3226
        C_ADD            R15, R3   # 0x3228
        SHLI             R0, R1, 16   # 0x322a
        ADD              R3, R0, R2, R0   # 0x322e
        OR               R4, R0, R2, R0   # 0x3232
        C_ANDN           R4, R3   # 0x3236
        ST_GLOBAL        R3, R15, 92   # 0x3238
        C_AND            R0, R2   # 0x323c
        C_OR             R0, R4   # 0x323e
        SHRI             R0, R0, 31   # 0x3240
        SHRI             R1, R1, 16   # 0x3244
        C_ADD            R0, R1   # 0x3248
        ST_GLOBAL        R0, R15, 96   # 0x324a
        LD_LOCAL         R0, 200   # 0x324e
        SHLI             R0, R0, 16   # 0x3252
        SRAI             R4, R0, 16   # 0x3256
        MOVI             R0, 36   # 0x325a
        ADDI             R6, R0, 64   # 0x325e
        MOVI             R1, 666   # 0x3262
        LD_LOCAL         R2, 216   # 0x3266
        LD_LOCAL         R3, 212   # 0x326a
        C_MOV            R5, R15   # 0x326e
        CALL             R14, 125587   # 0x3270
        MOVI             R15, 2   # 0x3274
        LD_GLOBAL        R15, R15, 24   # 0x3278
        SRD              R3, 3   # 0x327c
        C_ADD            R15, R3   # 0x327e
        MOVI             R0, 36   # 0x3280
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3284
        MOVI             R1, 65535   # 0x3288
        LD_GLOBAL        R0, R15, 68   # 0x328c
        AND              R4, R0, R1, R0   # 0x3290
        SHRI             R0, R0, 16   # 0x3294
        LD_GLOBAL        R1, R15, 72   # 0x3298
        SHLI             R1, R1, 16   # 0x329c
        OR               R3, R1, R0, R0   # 0x32a0
        LD_GLOBAL        R1, R15, 76   # 0x32a4
        CALL             R14, 125881   # 0x32a8
        MOVI             R15, 2   # 0x32ac
        LD_GLOBAL        R15, R15, 24   # 0x32b0
        SRD              R3, 3   # 0x32b4
        C_ADD            R15, R3   # 0x32b6
        MOVI             R5, 0   # 0x32b8
        ST_GLOBAL        R5, R15, 136   # 0x32bc
        ST_GLOBAL        R5, R15, 132   # 0x32c0
        LD_GLOBAL        R0, R15, 80   # 0x32c4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x32c8
        MOVI             R2, 0   # 0x32cc
        MOVI             R0, 0   # 0x32d0
        MOVI             R1, 0   # 0x32d4
        BRA_PRED         0, L340e   # 0x32d8
        MOVI             R8, 1   # 0x32dc
        C_MOV            R1, R15   # 0x32e0
        MOVI             R2, 36   # 0x32e2
        MOVI             R3, 1   # 0x32e6
        CALL             R14, 129075   # 0x32ea
        MOVI             R15, 2   # 0x32ee
        LD_GLOBAL        R15, R15, 24   # 0x32f2
        SRD              R3, 3   # 0x32f6
        C_ADD            R15, R3   # 0x32f8
        MOVI             R11, 65535   # 0x32fa
        C_AND            R1, R11   # 0x32fe
        MOVI             R10, 36   # 0x3300
        ADDI             R9, R10, 96   # 0x3304
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3308
        CALL             R14, 128861   # 0x330c
        MOVI             R15, 2   # 0x3310
        LD_GLOBAL        R15, R15, 24   # 0x3314
        SRD              R3, 3   # 0x3318
        C_ADD            R15, R3   # 0x331a
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x331c
        C_MOV            R1, R15   # 0x3320
        MOVI             R2, 36   # 0x3322
        MOVI             R3, 65535   # 0x3326
        CALL             R14, 129043   # 0x332a
        MOVI             R15, 2   # 0x332e
        LD_GLOBAL        R15, R15, 24   # 0x3332
        SRD              R3, 3   # 0x3336
        C_ADD            R15, R3   # 0x3338
        C_AND            R1, R11   # 0x333a
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x333c
        CALL             R14, 128835   # 0x3340
        MOVI             R15, 2   # 0x3344
        LD_GLOBAL        R15, R15, 24   # 0x3348
        SRD              R3, 3   # 0x334c
        C_ADD            R15, R3   # 0x334e
        C_MOV            R0, R1   # 0x3350
        ADDI             R1, R10, 98   # 0x3352
        SZ_GLOBAL_ST_16  R0, R15, R1, 0, 0   # 0x3356
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x335a
        LD_GLOBAL        R1, R15, 80   # 0x335e
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x3362
        C_MOV            R1, R0   # 0x3366
        BRA_PRED         0, L33fa   # 0x3368
        MOVI             R0, 36   # 0x336c
        MOVI             R9, 65535   # 0x3370
        ADDI             R10, R0, 96   # 0x3374
L3378:  C_MOV            R1, R15   # 0x3378
        MOVI             R2, 36   # 0x337a
        MOVI             R3, 1   # 0x337e
        CALL             R14, 128999   # 0x3382
        MOVI             R15, 2   # 0x3386
        LD_GLOBAL        R15, R15, 24   # 0x338a
        SRD              R3, 3   # 0x338e
        C_ADD            R15, R3   # 0x3390
        C_AND            R1, R9   # 0x3392
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x3394
        CALL             R14, 128791   # 0x3398
        MOVI             R15, 2   # 0x339c
        LD_GLOBAL        R15, R15, 24   # 0x33a0
        SRD              R3, 3   # 0x33a4
        C_ADD            R15, R3   # 0x33a6
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x33a8
        C_MOV            R1, R15   # 0x33ac
        MOVI             R2, 36   # 0x33ae
        MOVI             R3, 65535   # 0x33b2
        CALL             R14, 128973   # 0x33b6
        MOVI             R15, 2   # 0x33ba
        LD_GLOBAL        R15, R15, 24   # 0x33be
        SRD              R3, 3   # 0x33c2
        C_ADD            R15, R3   # 0x33c4
        C_AND            R1, R9   # 0x33c6
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x33c8
        CALL             R14, 128765   # 0x33cc
        MOVI             R15, 2   # 0x33d0
        LD_GLOBAL        R15, R15, 24   # 0x33d4
        SRD              R3, 3   # 0x33d8
        C_ADD            R15, R3   # 0x33da
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x33dc
        C_ADDI           R8, 1   # 0x33e0
        LD_GLOBAL        R0, R15, 80   # 0x33e2
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x33e6
        BRA_PRED         0, L3378   # 0x33ea
        MOVI             R0, 36   # 0x33ee
        ADDI             R0, R0, 98   # 0x33f2
        SZ_GLOBAL_LD_U16 R0, R15, R0, 0, 0   # 0x33f6
L33fa:  MOVI             R2, 36   # 0x33fa
        ADDI             R3, R2, 102   # 0x33fe
        SZ_GLOBAL_LD_U16 R5, R15, R3, 0, 0   # 0x3402
        ADDI             R2, R2, 100   # 0x3406
        SZ_GLOBAL_LD_U16 R2, R15, R2, 0, 0   # 0x340a
L340e:  LD_LOCAL         R4, 200   # 0x340e
        C_SHLI           R4, 3   # 0x3412
        LD_LOCAL         R3, 208   # 0x3414
        C_ADD            R3, R4   # 0x3418
        LD_LOCAL         R4, 204   # 0x341a
        SZ_GLOBAL_ST_16  R1, R4, R3, 0, 0   # 0x341e
        ADDI             R1, R3, 2   # 0x3422
        SZ_GLOBAL_ST_16  R0, R4, R1, 0, 0   # 0x3426
        ADDI             R0, R3, 4   # 0x342a
        SZ_GLOBAL_ST_16  R2, R4, R0, 0, 0   # 0x342e
        ADDI             R0, R3, 6   # 0x3432
        SZ_GLOBAL_ST_16  R5, R4, R0, 0, 0   # 0x3436
        C_EXIT           0   # 0x343a

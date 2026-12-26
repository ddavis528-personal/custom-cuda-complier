# coremark-derived-pl: test/coremark-derived -DCCV_SEED_PER_LANE, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base
# (0x1000: function pointers are absolute); the kernel's entry is 0x3128.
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
        BRA_PRED         0, L1240   # 0x11c4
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
        BRA_PRED         2, L123a   # 0x122e
        PAND             P0, 1, 0   # 0x1232
        C_MOV            R11, R9   # 0x1234
        BRA_PRED         4, L123c   # 0x1236
L123a:  C_BRA            L11de   # 0x123a
L123c:  SZ_GLOBAL_LD_U8  R11, R2, R3, 0, 0   # 0x123c
L1240:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x1240
        BRA_PRED         0, L144a   # 0x1244
        MOVI             R9, 0   # 0x1248
        MOVI             R4, 3   # 0x124c
        MOVI             R1, 5   # 0x1250
        C_MOV            R13, R3   # 0x1254
L1256:  ANDI             R14, R11, 255   # 0x1256
        SETP_NE_NPI      P0, R0, R14, 44   # 0x125a
        ADDI             R8, R13, 1   # 0x125e
        BRA_PRED         4, L142a   # 0x1262
        SETP_LT_NP       P0, R0, R4, R9   # 0x1266
        BRA_PRED         4, L129a   # 0x126a
        SETP_LT_NP       P0, R0, R1, R9   # 0x126e
        BRA_PRED         0, L12ca   # 0x1272
        SETP_EQ_NPI      P0, R0, R9, 4   # 0x1276
        BRA_PRED         0, L133e   # 0x127a
        SETP_EQ_NPI      P0, R0, R9, 5   # 0x127e
        BRA_PRED         4, L1416   # 0x1282
        ANDI             R14, R11, 223   # 0x1286
        SETP_NE_NPI      P0, R0, R14, 69   # 0x128a
        BRA_PRED         0, L13b6   # 0x128e
        MOVI             R9, 3   # 0x1292
        BRA              L13d2   # 0x1296
L129a:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x129a
        BRA_PRED         0, L1304   # 0x129e
        SETP_EQ_NPI      P0, R0, R9, 2   # 0x12a2
        BRA_PRED         0, L136c   # 0x12a6
        SETP_EQ_NPI      P0, R0, R9, 3   # 0x12aa
        BRA_PRED         4, L1416   # 0x12ae
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x12b2
        BRA_PRED         0, L12c2   # 0x12b6
        SETP_NE_NPI      P0, R0, R14, 43   # 0x12ba
        BRA_PRED         0, L13ee   # 0x12be
L12c2:  MOVI             R9, 6   # 0x12c2
        BRA              L13f2   # 0x12c6
L12ca:  SETP_EQ_NPI      P0, R0, R9, 6   # 0x12ca
        BRA_PRED         0, L134c   # 0x12ce
        SETP_EQ_NPI      P0, R0, R9, 7   # 0x12d2
        BRA_PRED         4, L1416   # 0x12d6
        ADDI             R14, R11, -58   # 0x12da
        ANDI             R14, R14, 255   # 0x12de
        MOVI             R9, 245   # 0x12e2
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x12e6
        MOVI             R9, 7   # 0x12ea
        BRA_PRED         0, L1416   # 0x12ee
        MOVI             R9, 1   # 0x12f2
        LD_LOCAL         R14, 32   # 0x12f6
        C_ADDI           R14, 1   # 0x12fa
        ST_LOCAL         R14, 32   # 0x12fc
        BRA              L1416   # 0x1300
L1304:  ADDI             R9, R11, -58   # 0x1304
        ANDI             R9, R9, 255   # 0x1308
        MOVI             R10, 245   # 0x130c
        SETP_LT_U_NP     P0, R0, R10, R9   # 0x1310
        MOVI             R9, 4   # 0x1314
        BRA_PRED         0, L140c   # 0x1318
        MOVI             R9, 2   # 0x131c
        SETP_EQ_NPI      P0, R0, R14, 43   # 0x1320
        BRA_PRED         0, L140c   # 0x1324
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x1328
        BRA_PRED         0, L140c   # 0x132c
        SETP_NE_NPI      P0, R0, R14, 46   # 0x1330
        BRA_PRED         0, L13fe   # 0x1334
        MOVI             R9, 5   # 0x1338
        C_BRA            L140c   # 0x133c
L133e:  SETP_NE_NPI      P0, R0, R14, 46   # 0x133e
        BRA_PRED         0, L138e   # 0x1342
        MOVI             R9, 5   # 0x1346
        C_BRA            L13aa   # 0x134a
L134c:  ADDI             R14, R11, -58   # 0x134c
        ANDI             R14, R14, 255   # 0x1350
        MOVI             R9, 246   # 0x1354
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x1358
        MOVI             R14, 1   # 0x135c
        MOVI             R9, 7   # 0x1360
        SEL              R9, 0, R14, R9, R0   # 0x1364
        C_ADDI           R7, 1   # 0x1368
        C_BRA            L1416   # 0x136a
L136c:  ADDI             R9, R11, -58   # 0x136c
        ANDI             R9, R9, 255   # 0x1370
        MOVI             R10, 246   # 0x1374
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x1378
        BRA_PRED         4, L13de   # 0x137c
        SETP_EQ_NPI      P0, R0, R14, 46   # 0x1380
        MOVI             R14, 1   # 0x1384
        SEL              R9, 0, R1, R14, R0   # 0x1388
        C_BRA            L13e2   # 0x138c
L138e:  ADDI             R14, R11, -58   # 0x138e
        ANDI             R14, R14, 255   # 0x1392
        MOVI             R9, 245   # 0x1396
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x139a
        MOVI             R9, 4   # 0x139e
        BRA_PRED         0, L1416   # 0x13a2
        MOVI             R9, 1   # 0x13a6
L13aa:  LD_LOCAL         R14, 24   # 0x13aa
        C_ADDI           R14, 1   # 0x13ae
        ST_LOCAL         R14, 24   # 0x13b0
        C_BRA            L1416   # 0x13b4
L13b6:  ADDI             R14, R11, -58   # 0x13b6
        ANDI             R14, R14, 255   # 0x13ba
        MOVI             R9, 245   # 0x13be
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x13c2
        MOVI             R9, 5   # 0x13c6
        BRA_PRED         0, L1416   # 0x13ca
        MOVI             R9, 1   # 0x13ce
L13d2:  LD_LOCAL         R14, 20   # 0x13d2
        C_ADDI           R14, 1   # 0x13d6
        ST_LOCAL         R14, 20   # 0x13d8
        C_BRA            L1416   # 0x13dc
L13de:  MOVI             R9, 4   # 0x13de
L13e2:  LD_LOCAL         R14, 12   # 0x13e2
        C_ADDI           R14, 1   # 0x13e6
        ST_LOCAL         R14, 12   # 0x13e8
        C_BRA            L1416   # 0x13ec
L13ee:  MOVI             R9, 1   # 0x13ee
L13f2:  LD_LOCAL         R14, 16   # 0x13f2
        C_ADDI           R14, 1   # 0x13f6
        ST_LOCAL         R14, 16   # 0x13f8
        C_BRA            L1416   # 0x13fc
L13fe:  MOVI             R9, 1   # 0x13fe
        LD_LOCAL         R14, 32   # 0x1402
        C_ADDI           R14, 1   # 0x1406
        ST_LOCAL         R14, 32   # 0x1408
L140c:  LD_LOCAL         R14, 28   # 0x140c
        C_ADDI           R14, 1   # 0x1410
        ST_LOCAL         R14, 28   # 0x1412
L1416:  SZ_GLOBAL_LD_U8  R11, R2, R13, 0, 1   # 0x1416
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x141a
        BRA_PRED         0, L142a   # 0x141e
        SETP_EQ_NPI      P0, R0, R9, 1   # 0x1422
        BRA_PRED         4, L1444   # 0x1426
L142a:  LD_GLOBAL_IDX    R14, R15, R9, 1, 0   # 0x142a
        C_ADDI           R14, 1   # 0x142e
        ST_GLOBAL_IDX    R14, R15, R9, 1, 0   # 0x1430
        SZ_GLOBAL_LD_U8  R11, R2, R8, 0, 0   # 0x1434
        MOVI             R9, 0   # 0x1438
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x143c
        BRA_PRED         0, L144a   # 0x1440
L1444:  C_MOV            R13, R8   # 0x1444
        BRA              L1256   # 0x1446
L144a:  LD_LOCAL         R1, 36   # 0x144a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x144e
        BRA_PRED         0, L14c8   # 0x1452
        ADD              R14, R3, R0, R0   # 0x1456
        LD_LOCAL         R1, 40   # 0x145a
        SRAI             R1, R1, 16   # 0x145e
        ADD              R4, R1, R0, R0   # 0x1462
        C_ADD            R14, R1   # 0x1466
        C_NOT            R14, R14   # 0x1468
L146a:  SZ_GLOBAL_LD_U8  R8, R2, R3, 0, 0   # 0x146a
        SETP_EQ_NPI      P0, R0, R8, 44   # 0x146e
        BRA_PRED         0, L147c   # 0x1472
        C_XOR            R8, R5   # 0x1476
        SZ_GLOBAL_ST_8   R8, R2, R3, 0, 0   # 0x1478
L147c:  ADD              R8, R1, R3, R0   # 0x147c
        OR               R9, R0, R8, R0   # 0x1480
        C_AND            R9, R14   # 0x1484
        AND              R10, R0, R8, R0   # 0x1486
        C_OR             R9, R10   # 0x148a
        C_ADD            R3, R4   # 0x148c
        ADD              R10, R0, R6, R0   # 0x148e
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x1492
        OR               R3, R0, R6, R0   # 0x1496
        C_ANDN           R3, R10   # 0x149a
        AND              R10, R0, R6, R0   # 0x149c
        C_OR             R3, R10   # 0x14a0
        SHRI             R3, R3, 31   # 0x14a2
        SHRI             R9, R9, 31   # 0x14a6
        SETP_EQ_NP       P1, R0, R9, R3   # 0x14aa
        C_ADD            R3, R12   # 0x14ae
        C_ADD            R9, R12   # 0x14b0
        SETP_LT_U_NP     P2, R0, R9, R3   # 0x14b2
        C_SUB            R14, R1   # 0x14b6
        C_MOV            R3, R8   # 0x14b8
        BRA_PRED         2, L14c6   # 0x14ba
        PAND             P0, 1, 0   # 0x14be
        C_MOV            R3, R8   # 0x14c0
        BRA_PRED         4, L14c8   # 0x14c2
L14c6:  C_BRA            L146a   # 0x14c6
L14c8:  MOVI             R0, 65535   # 0x14c8
        LD_LOCAL         R1, 48   # 0x14cc
        AND              R2, R1, R0, R0   # 0x14d0
        C_LD_GLOBAL      R1, R15   # 0x14d4
        CALL             R14, 129922   # 0x14d6
        MOVI             R15, 2   # 0x14da
        LD_GLOBAL        R15, R15, 24   # 0x14de
        SRD              R3, 3   # 0x14e2
        C_ADD            R15, R3   # 0x14e4
        C_MOV            R2, R1   # 0x14e6
        LD_LOCAL         R1, 28   # 0x14e8
        CALL             R14, 129911   # 0x14ec
        MOVI             R15, 2   # 0x14f0
        LD_GLOBAL        R15, R15, 24   # 0x14f4
        SRD              R3, 3   # 0x14f8
        C_ADD            R15, R3   # 0x14fa
        C_MOV            R2, R1   # 0x14fc
        LD_GLOBAL        R1, R15, 4   # 0x14fe
        CALL             R14, 129900   # 0x1502
        MOVI             R15, 2   # 0x1506
        LD_GLOBAL        R15, R15, 24   # 0x150a
        SRD              R3, 3   # 0x150e
        C_ADD            R15, R3   # 0x1510
        C_MOV            R2, R1   # 0x1512
        LD_LOCAL         R1, 32   # 0x1514
        CALL             R14, 129889   # 0x1518
        MOVI             R15, 2   # 0x151c
        LD_GLOBAL        R15, R15, 24   # 0x1520
        SRD              R3, 3   # 0x1524
        C_ADD            R15, R3   # 0x1526
        C_MOV            R2, R1   # 0x1528
        LD_GLOBAL        R1, R15, 8   # 0x152a
        CALL             R14, 129878   # 0x152e
        MOVI             R15, 2   # 0x1532
        LD_GLOBAL        R15, R15, 24   # 0x1536
        SRD              R3, 3   # 0x153a
        C_ADD            R15, R3   # 0x153c
        C_MOV            R2, R1   # 0x153e
        LD_LOCAL         R1, 12   # 0x1540
        CALL             R14, 129867   # 0x1544
        MOVI             R15, 2   # 0x1548
        LD_GLOBAL        R15, R15, 24   # 0x154c
        SRD              R3, 3   # 0x1550
        C_ADD            R15, R3   # 0x1552
        C_MOV            R2, R1   # 0x1554
        LD_GLOBAL        R1, R15, 12   # 0x1556
        CALL             R14, 129856   # 0x155a
        MOVI             R15, 2   # 0x155e
        LD_GLOBAL        R15, R15, 24   # 0x1562
        SRD              R3, 3   # 0x1566
        C_ADD            R15, R3   # 0x1568
        C_MOV            R2, R1   # 0x156a
        LD_LOCAL         R1, 16   # 0x156c
        CALL             R14, 129845   # 0x1570
        MOVI             R15, 2   # 0x1574
        LD_GLOBAL        R15, R15, 24   # 0x1578
        SRD              R3, 3   # 0x157c
        C_ADD            R15, R3   # 0x157e
        C_MOV            R2, R1   # 0x1580
        LD_GLOBAL        R1, R15, 16   # 0x1582
        CALL             R14, 129834   # 0x1586
        MOVI             R15, 2   # 0x158a
        LD_GLOBAL        R15, R15, 24   # 0x158e
        SRD              R3, 3   # 0x1592
        C_ADD            R15, R3   # 0x1594
        C_MOV            R2, R1   # 0x1596
        LD_LOCAL         R1, 24   # 0x1598
        CALL             R14, 129823   # 0x159c
        MOVI             R15, 2   # 0x15a0
        LD_GLOBAL        R15, R15, 24   # 0x15a4
        SRD              R3, 3   # 0x15a8
        C_ADD            R15, R3   # 0x15aa
        C_MOV            R2, R1   # 0x15ac
        LD_GLOBAL        R1, R15, 20   # 0x15ae
        CALL             R14, 129812   # 0x15b2
        MOVI             R15, 2   # 0x15b6
        LD_GLOBAL        R15, R15, 24   # 0x15ba
        SRD              R3, 3   # 0x15be
        C_ADD            R15, R3   # 0x15c0
        C_MOV            R2, R1   # 0x15c2
        LD_LOCAL         R1, 20   # 0x15c4
        CALL             R14, 129801   # 0x15c8
        MOVI             R15, 2   # 0x15cc
        LD_GLOBAL        R15, R15, 24   # 0x15d0
        SRD              R3, 3   # 0x15d4
        C_ADD            R15, R3   # 0x15d6
        C_MOV            R2, R1   # 0x15d8
        LD_GLOBAL        R1, R15, 24   # 0x15da
        CALL             R14, 129790   # 0x15de
        MOVI             R15, 2   # 0x15e2
        LD_GLOBAL        R15, R15, 24   # 0x15e6
        SRD              R3, 3   # 0x15ea
        C_ADD            R15, R3   # 0x15ec
        C_MOV            R2, R1   # 0x15ee
        C_MOV            R1, R7   # 0x15f0
        CALL             R14, 129780   # 0x15f2
        MOVI             R15, 2   # 0x15f6
        LD_GLOBAL        R15, R15, 24   # 0x15fa
        SRD              R3, 3   # 0x15fe
        C_ADD            R15, R3   # 0x1600
        C_MOV            R2, R1   # 0x1602
        LD_GLOBAL        R1, R15, 28   # 0x1604
        CALL             R14, 129769   # 0x1608
        MOVI             R15, 2   # 0x160c
        LD_GLOBAL        R15, R15, 24   # 0x1610
        SRD              R3, 3   # 0x1614
        C_ADD            R15, R3   # 0x1616
        C_MOV            R2, R1   # 0x1618
        MOVI             R1, 0   # 0x161a
        CALL             R14, 129758   # 0x161e
        MOVI             R15, 2   # 0x1622
        LD_GLOBAL        R15, R15, 24   # 0x1626
        SRD              R3, 3   # 0x162a
        C_ADD            R15, R3   # 0x162c
        LD_LOCAL         R14, 44   # 0x162e
        LD_LOCAL         R13, 72   # 0x1632
        LD_LOCAL         R12, 68   # 0x1636
        LD_LOCAL         R11, 64   # 0x163a
        LD_LOCAL         R10, 60   # 0x163e
        LD_LOCAL         R9, 56   # 0x1642
        LD_LOCAL         R8, 52   # 0x1646
        C_RET            224   # 0x164a
        XOR              R0, R2, R1, R0   # 0x164c
        C_ANDI           R0, 1   # 0x1650
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1652
        C_SHRI           R2, 1   # 0x1656
        MOVI48           R3, 4294942721   # 0x1658
        XOR              R0, R2, R3, R0   # 0x165e
        MOV_P            R2, 0, R0, R0, R0   # 0x1662
        SHRI             R0, R1, 1   # 0x1666
        C_XOR            R0, R2   # 0x166a
        C_ANDI           R0, 1   # 0x166c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x166e
        C_SHRI           R2, 1   # 0x1672
        MOVI             R0, 32767   # 0x1674
        C_AND            R2, R0   # 0x1678
        XOR              R4, R2, R3, R0   # 0x167a
        MOV_P            R2, 0, R4, R0, R0   # 0x167e
        SHRI             R4, R1, 2   # 0x1682
        C_XOR            R4, R2   # 0x1686
        C_ANDI           R4, 1   # 0x1688
        SETP_NE_NPI      P0, R0, R4, 0   # 0x168a
        C_SHRI           R2, 1   # 0x168e
        C_AND            R2, R0   # 0x1690
        XOR              R4, R2, R3, R0   # 0x1692
        MOV_P            R2, 0, R4, R0, R0   # 0x1696
        SHRI             R4, R1, 3   # 0x169a
        C_XOR            R4, R2   # 0x169e
        C_ANDI           R4, 1   # 0x16a0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16a2
        C_SHRI           R2, 1   # 0x16a6
        C_AND            R2, R0   # 0x16a8
        XOR              R4, R2, R3, R0   # 0x16aa
        MOV_P            R2, 0, R4, R0, R0   # 0x16ae
        SHRI             R4, R1, 4   # 0x16b2
        C_XOR            R4, R2   # 0x16b6
        C_ANDI           R4, 1   # 0x16b8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16ba
        C_SHRI           R2, 1   # 0x16be
        C_AND            R2, R0   # 0x16c0
        XOR              R4, R2, R3, R0   # 0x16c2
        MOV_P            R2, 0, R4, R0, R0   # 0x16c6
        SHRI             R4, R1, 5   # 0x16ca
        C_XOR            R4, R2   # 0x16ce
        C_ANDI           R4, 1   # 0x16d0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16d2
        C_SHRI           R2, 1   # 0x16d6
        C_AND            R2, R0   # 0x16d8
        XOR              R4, R2, R3, R0   # 0x16da
        MOV_P            R2, 0, R4, R0, R0   # 0x16de
        SHRI             R4, R1, 6   # 0x16e2
        C_XOR            R4, R2   # 0x16e6
        C_ANDI           R4, 1   # 0x16e8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16ea
        C_SHRI           R2, 1   # 0x16ee
        C_AND            R2, R0   # 0x16f0
        XOR              R4, R2, R3, R0   # 0x16f2
        MOV_P            R2, 0, R4, R0, R0   # 0x16f6
        ANDI             R4, R1, 128   # 0x16fa
        C_SHRI           R4, 7   # 0x16fe
        ANDI             R5, R2, 1   # 0x1700
        SETP_EQ_NP       P0, R0, R4, R5   # 0x1704
        C_SHRI           R2, 1   # 0x1708
        C_AND            R2, R0   # 0x170a
        XOR              R4, R2, R3, R0   # 0x170c
        MOV_P            R4, 0, R2, R0, R0   # 0x1710
        SHRI             R2, R1, 8   # 0x1714
        C_XOR            R2, R4   # 0x1718
        C_ANDI           R2, 1   # 0x171a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x171c
        C_SHRI           R4, 1   # 0x1720
        AND              R2, R4, R0, R0   # 0x1722
        XOR              R4, R2, R3, R0   # 0x1726
        MOV_P            R2, 0, R4, R0, R0   # 0x172a
        SHRI             R4, R1, 9   # 0x172e
        C_XOR            R4, R2   # 0x1732
        C_ANDI           R4, 1   # 0x1734
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1736
        C_SHRI           R2, 1   # 0x173a
        C_AND            R2, R0   # 0x173c
        XOR              R4, R2, R3, R0   # 0x173e
        MOV_P            R2, 0, R4, R0, R0   # 0x1742
        SHRI             R4, R1, 10   # 0x1746
        C_XOR            R4, R2   # 0x174a
        C_ANDI           R4, 1   # 0x174c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x174e
        C_SHRI           R2, 1   # 0x1752
        C_AND            R2, R0   # 0x1754
        XOR              R4, R2, R3, R0   # 0x1756
        MOV_P            R2, 0, R4, R0, R0   # 0x175a
        SHRI             R4, R1, 11   # 0x175e
        C_XOR            R4, R2   # 0x1762
        C_ANDI           R4, 1   # 0x1764
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1766
        C_SHRI           R2, 1   # 0x176a
        C_AND            R2, R0   # 0x176c
        XOR              R4, R2, R3, R0   # 0x176e
        MOV_P            R2, 0, R4, R0, R0   # 0x1772
        SHRI             R4, R1, 12   # 0x1776
        C_XOR            R4, R2   # 0x177a
        C_ANDI           R4, 1   # 0x177c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x177e
        C_SHRI           R2, 1   # 0x1782
        C_AND            R2, R0   # 0x1784
        XOR              R4, R2, R3, R0   # 0x1786
        MOV_P            R2, 0, R4, R0, R0   # 0x178a
        SHRI             R4, R1, 13   # 0x178e
        C_XOR            R4, R2   # 0x1792
        C_ANDI           R4, 1   # 0x1794
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1796
        C_SHRI           R2, 1   # 0x179a
        C_AND            R2, R0   # 0x179c
        XOR              R4, R2, R3, R0   # 0x179e
        MOV_P            R2, 0, R4, R0, R0   # 0x17a2
        SHRI             R4, R1, 14   # 0x17a6
        C_XOR            R4, R2   # 0x17aa
        C_SHRI           R2, 1   # 0x17ac
        C_AND            R2, R0   # 0x17ae
        C_XOR            R3, R2   # 0x17b0
        C_ANDI           R4, 1   # 0x17b2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17b4
        MOV_P            R2, 0, R3, R0, R0   # 0x17b8
        MOVI             R3, 32768   # 0x17bc
        C_AND            R1, R3   # 0x17c0
        C_SHRI           R1, 15   # 0x17c2
        ANDI             R3, R2, 1   # 0x17c4
        SETP_EQ_NP       P0, R0, R1, R3   # 0x17c8
        C_SHRI           R2, 1   # 0x17cc
        C_AND            R0, R2   # 0x17ce
        MOVI             R1, 40961   # 0x17d0
        C_XOR            R1, R0   # 0x17d4
        MOV_P            R1, 0, R0, R0, R0   # 0x17d6
        C_RET            224   # 0x17da
        ST_LOCAL         R8, 72   # 0x17dc
        ST_LOCAL         R9, 76   # 0x17e0
        ST_LOCAL         R10, 80   # 0x17e4
        ST_LOCAL         R11, 84   # 0x17e8
        ST_LOCAL         R12, 88   # 0x17ec
        ST_LOCAL         R13, 92   # 0x17f0
        ST_LOCAL         R14, 56   # 0x17f4
        ST_LOCAL         R4, 60   # 0x17f8
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x17fc
        SHLI             R0, R0, 16   # 0x1800
        ST_LOCAL         R0, 40   # 0x1804
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1808
        ST_LOCAL         R0, 44   # 0x180c
        SHRI             R0, R0, 16   # 0x1810
        ST_LOCAL         R0, 68   # 0x1814
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1818
        SHLI             R0, R0, 16   # 0x181c
        LD_GLOBAL_IDX    R7, R1, R2, 0, 8   # 0x1820
        SHRI             R4, R7, 16   # 0x1824
        C_OR             R0, R4   # 0x1828
        LD_GLOBAL_IDX    R4, R1, R2, 0, 28   # 0x182a
        SHLI             R4, R4, 16   # 0x182e
        LD_GLOBAL_IDX    R5, R1, R2, 0, 24   # 0x1832
        SHRI             R6, R5, 16   # 0x1836
        OR               R8, R4, R6, R0   # 0x183a
        MOVI             R6, 65535   # 0x183e
        AND              R4, R7, R6, R0   # 0x1842
        C_AND            R5, R6   # 0x1846
        ST_LOCAL         R5, 16   # 0x1848
        LD_GLOBAL_IDX    R1, R1, R2, 0, 0   # 0x184c
        ST_LOCAL         R3, 48   # 0x1850
        ORI              R2, R3, -4096   # 0x1854
        ST_LOCAL         R2, 28   # 0x1858
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x185c
        ANDI             R10, R1, -2   # 0x1860
        ANDI             R2, R1, 1   # 0x1864
        ST_LOCAL         R2, 24   # 0x1868
        ADDI             R2, R1, -1   # 0x186c
        ST_LOCAL         R2, 20   # 0x1870
        ANDI             R2, R1, -4   # 0x1874
        ST_LOCAL         R2, 52   # 0x1878
        MOVI             R9, 0   # 0x187c
        BRA_PRED         0, L1ae6   # 0x1880
        ANDI             R2, R1, 3   # 0x1884
        MOVI             R5, 0   # 0x1888
        MOVI             R6, 0   # 0x188c
        LD_LOCAL         R7, 48   # 0x1890
        LD_LOCAL         R14, 52   # 0x1894
L1898:  LD_LOCAL         R3, 20   # 0x1898
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x189c
        MOVI             R3, 0   # 0x18a0
        BRA_PRED         0, L18ec   # 0x18a4
L18a8:  ADD              R15, R5, R3, R0   # 0x18a8
        C_SHLI           R15, 1   # 0x18ac
        C_ADD            R15, R4   # 0x18ae
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x18b0
        C_ADD            R9, R7   # 0x18b4
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x18b6
        ADDI             R9, R15, 2   # 0x18ba
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18be
        C_ADD            R11, R7   # 0x18c2
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x18c4
        ADDI             R9, R15, 4   # 0x18c8
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18cc
        C_ADD            R11, R7   # 0x18d0
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x18d2
        C_ADDI           R15, 6   # 0x18d6
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x18d8
        C_ADD            R9, R7   # 0x18dc
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x18de
        C_ADDI           R3, 4   # 0x18e2
        SETP_NE_NP       P0, R0, R14, R3   # 0x18e4
        BRA_PRED         0, L18a8   # 0x18e8
L18ec:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x18ec
        BRA_PRED         0, L1916   # 0x18f0
        C_ADD            R3, R5   # 0x18f4
        C_MOV            R15, R2   # 0x18f6
L18f8:  SHLI             R9, R3, 1   # 0x18f8
        C_ADD            R9, R4   # 0x18fc
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18fe
        C_ADD            R11, R7   # 0x1902
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x1904
        C_ADDI           R3, 1   # 0x1908
        ADDI             R15, R15, -1   # 0x190a
        SETP_NE_NPI      P0, R0, R15, 0   # 0x190e
        BRA_PRED         0, L18f8   # 0x1912
L1916:  C_ADD            R5, R1   # 0x1916
        C_ADDI           R6, 1   # 0x1918
        SETP_NE_NP       P0, R0, R6, R1   # 0x191a
        BRA_PRED         0, L1898   # 0x191e
        MOVI             R5, 0   # 0x1922
        SHLI             R3, R7, 16   # 0x1926
        SRAI             R15, R3, 16   # 0x192a
        MOVI             R11, 0   # 0x192e
        LD_LOCAL         R7, 16   # 0x1932
L1936:  LD_LOCAL         R3, 20   # 0x1936
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x193a
        MOVI             R6, 0   # 0x193e
        BRA_PRED         0, L19b0   # 0x1942
L1946:  ADD              R3, R5, R6, R0   # 0x1946
        SHLI             R9, R3, 2   # 0x194a
        C_ADD            R9, R7   # 0x194e
        SHLI             R12, R3, 1   # 0x1950
        C_ADD            R12, R4   # 0x1954
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x1956
        C_MUL_LO         R12, R15   # 0x195a
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x195c
        ADDI             R9, R3, 1   # 0x1960
        SHLI             R12, R9, 2   # 0x1964
        C_ADD            R12, R7   # 0x1968
        C_SHLI           R9, 1   # 0x196a
        C_ADD            R9, R4   # 0x196c
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x196e
        C_MUL_LO         R9, R15   # 0x1972
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x1974
        ADDI             R9, R3, 2   # 0x1978
        SHLI             R12, R9, 2   # 0x197c
        C_ADD            R12, R7   # 0x1980
        C_SHLI           R9, 1   # 0x1982
        C_ADD            R9, R4   # 0x1984
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1986
        C_MUL_LO         R9, R15   # 0x198a
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x198c
        C_ADDI           R3, 3   # 0x1990
        SHLI             R9, R3, 2   # 0x1992
        C_ADD            R9, R7   # 0x1996
        C_SHLI           R3, 1   # 0x1998
        C_ADD            R3, R4   # 0x199a
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x199c
        C_MUL_LO         R3, R15   # 0x19a0
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x19a2
        C_ADDI           R6, 4   # 0x19a6
        SETP_NE_NP       P0, R0, R14, R6   # 0x19a8
        BRA_PRED         0, L1946   # 0x19ac
L19b0:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x19b0
        BRA_PRED         0, L19e2   # 0x19b4
        ADD              R3, R6, R5, R0   # 0x19b8
        C_MOV            R6, R2   # 0x19bc
L19be:  SHLI             R9, R3, 2   # 0x19be
        C_ADD            R9, R7   # 0x19c2
        SHLI             R12, R3, 1   # 0x19c4
        C_ADD            R12, R4   # 0x19c8
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x19ca
        C_MUL_LO         R12, R15   # 0x19ce
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x19d0
        C_ADDI           R3, 1   # 0x19d4
        ADDI             R6, R6, -1   # 0x19d6
        SETP_NE_NPI      P0, R0, R6, 0   # 0x19da
        BRA_PRED         0, L19be   # 0x19de
L19e2:  C_ADD            R5, R1   # 0x19e2
        C_ADDI           R11, 1   # 0x19e4
        SETP_NE_NP       P0, R0, R11, R1   # 0x19e6
        BRA_PRED         0, L1936   # 0x19ea
        MOVI             R12, 10   # 0x19ee
        MOVI             R2, 0   # 0x19f2
        MOVI             R14, 0   # 0x19f6
        MOVI             R9, 0   # 0x19fa
        MOVI             R11, 0   # 0x19fe
        MOVI             R13, 0   # 0x1a02
        MOVI             R15, 0   # 0x1a06
L1a0a:  ST_LOCAL         R14, 36   # 0x1a0a
        ST_LOCAL         R2, 32   # 0x1a0e
        LD_LOCAL         R3, 20   # 0x1a12
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1a16
        BRA_PRED         0, L1a8e   # 0x1a1a
        MOVI             R6, 0   # 0x1a1e
        C_MOV            R3, R11   # 0x1a22
        LD_LOCAL         R2, 28   # 0x1a24
        LD_LOCAL         R14, 32   # 0x1a28
L1a2c:  C_MOV            R5, R9   # 0x1a2c
        ADD              R9, R14, R6, R0   # 0x1a2e
        C_SHLI           R9, 2   # 0x1a32
        C_ADD            R9, R7   # 0x1a34
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x1a36
        C_ADDI           R9, 4   # 0x1a3a
        LD_GLOBAL_IDX    R11, R8, R9, 0, 0   # 0x1a3c
        SETP_LT_NP       P0, R0, R7, R11   # 0x1a40
        MOVI             R9, 0   # 0x1a44
        ADDI_P           R9, 0, R9, 1   # 0x1a48
        C_ADD            R13, R7   # 0x1a4c
        SETP_LT_NP       P0, R0, R2, R13   # 0x1a4e
        MOV_P            R13, 0, R15, R0, R0   # 0x1a52
        C_ADD            R13, R11   # 0x1a56
        SETP_LT_NP       P1, R0, R2, R13   # 0x1a58
        MOVI             R12, 10   # 0x1a5c
        MOV_P            R13, 1, R15, R0, R0   # 0x1a60
        MOV_P            R9, 1, R12, R0, R0   # 0x1a64
        SETP_LT_NP       P1, R0, R3, R7   # 0x1a68
        LD_LOCAL         R7, 16   # 0x1a6c
        MOVI             R3, 0   # 0x1a70
        ADDI_P           R3, 1, R3, 1   # 0x1a74
        MOV_P            R3, 0, R12, R0, R0   # 0x1a78
        C_ADD            R3, R5   # 0x1a7c
        C_ADD            R9, R3   # 0x1a7e
        C_ADDI           R6, 2   # 0x1a80
        SETP_NE_NP       P0, R0, R10, R6   # 0x1a82
        C_MOV            R3, R11   # 0x1a86
        BRA_PRED         0, L1a2c   # 0x1a88
        C_BRA            L1a92   # 0x1a8c
L1a8e:  MOVI             R6, 0   # 0x1a8e
L1a92:  LD_LOCAL         R2, 24   # 0x1a92
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1a96
        MOVI             R5, 0   # 0x1a9a
        LD_LOCAL         R14, 36   # 0x1a9e
        BRA_PRED         0, L1ad6   # 0x1aa2
        MUL_LO           R3, R14, R1, R0   # 0x1aa6
        C_ADD            R3, R6   # 0x1aaa
        C_SHLI           R3, 2   # 0x1aac
        C_ADD            R3, R7   # 0x1aae
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1ab0
        C_ADD            R13, R3   # 0x1ab4
        LD_LOCAL         R2, 28   # 0x1ab6
        SETP_LT_NP       P0, R0, R2, R13   # 0x1aba
        MOV_P            R13, 0, R5, R0, R0   # 0x1abe
        SETP_LT_NP       P1, R0, R11, R3   # 0x1ac2
        MOVI             R6, 0   # 0x1ac6
        ADDI_P           R6, 1, R6, 1   # 0x1aca
        MOV_P            R6, 0, R12, R0, R0   # 0x1ace
        C_ADD            R9, R6   # 0x1ad2
        C_MOV            R11, R3   # 0x1ad4
L1ad6:  LD_LOCAL         R2, 32   # 0x1ad6
        C_ADD            R2, R1   # 0x1ada
        C_ADDI           R14, 1   # 0x1adc
        SETP_NE_NP       P0, R0, R14, R1   # 0x1ade
        BRA_PRED         0, L1a0a   # 0x1ae2
L1ae6:  ST_LOCAL         R9, 64   # 0x1ae6
        LD_LOCAL         R2, 40   # 0x1aea
        LD_LOCAL         R3, 68   # 0x1aee
        OR               R13, R2, R3, R0   # 0x1af2
        LD_LOCAL         R2, 44   # 0x1af6
        MOVI             R3, 65535   # 0x1afa
        AND              R6, R2, R3, R0   # 0x1afe
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1b02
        MOVI             R14, 0   # 0x1b06
        ST_LOCAL         R8, 12   # 0x1b0a
        BRA_PRED         0, L1cb6   # 0x1b0e
        MOVI             R2, 0   # 0x1b12
        MOVI             R5, 0   # 0x1b16
L1b1a:  LD_LOCAL         R3, 20   # 0x1b1a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1b1e
        MOVI             R3, 0   # 0x1b22
        MOVI             R7, 0   # 0x1b26
        BRA_PRED         0, L1b5e   # 0x1b2a
L1b2e:  ADD              R15, R2, R3, R0   # 0x1b2e
        C_SHLI           R15, 1   # 0x1b32
        C_ADD            R15, R4   # 0x1b34
        SHLI             R9, R3, 1   # 0x1b36
        C_ADD            R9, R6   # 0x1b3a
        SZ_GLOBAL_LD_S16 R11, R13, R9, 0, 0   # 0x1b3c
        SZ_GLOBAL_LD_S16 R12, R0, R15, 0, 0   # 0x1b40
        MAD_ACC          R7, R11, R12   # 0x1b44
        C_ADDI           R9, 2   # 0x1b46
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1b48
        C_ADDI           R15, 2   # 0x1b4c
        SZ_GLOBAL_LD_S16 R15, R0, R15, 0, 0   # 0x1b4e
        MAD_ACC          R7, R9, R15   # 0x1b52
        C_ADDI           R3, 2   # 0x1b54
        SETP_NE_NP       P0, R0, R10, R3   # 0x1b56
        BRA_PRED         0, L1b2e   # 0x1b5a
L1b5e:  LD_LOCAL         R14, 24   # 0x1b5e
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1b62
        BRA_PRED         0, L1b84   # 0x1b66
        MUL_LO           R15, R5, R1, R0   # 0x1b6a
        SHLI             R9, R3, 1   # 0x1b6e
        C_ADD            R9, R6   # 0x1b72
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1b74
        C_ADD            R3, R15   # 0x1b78
        C_SHLI           R3, 1   # 0x1b7a
        C_ADD            R3, R4   # 0x1b7c
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1b7e
        MAD_ACC          R7, R9, R3   # 0x1b82
L1b84:  SHLI             R3, R5, 2   # 0x1b84
        LD_LOCAL         R14, 16   # 0x1b88
        C_ADD            R3, R14   # 0x1b8c
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1b8e
        C_ADD            R2, R1   # 0x1b92
        C_ADDI           R5, 1   # 0x1b94
        SETP_NE_NP       P0, R0, R5, R1   # 0x1b96
        BRA_PRED         0, L1b1a   # 0x1b9a
        MOVI             R9, 0   # 0x1b9e
        MOVI             R2, 0   # 0x1ba2
        ST_LOCAL         R2, 36   # 0x1ba6
        MOVI             R14, 0   # 0x1baa
        MOVI             R12, 0   # 0x1bae
        MOVI             R11, 0   # 0x1bb2
L1bb6:  LD_LOCAL         R2, 20   # 0x1bb6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1bba
        BRA_PRED         0, L1c4c   # 0x1bbe
        MOVI             R15, 0   # 0x1bc2
        C_MOV            R3, R12   # 0x1bc6
        LD_LOCAL         R2, 16   # 0x1bc8
        LD_LOCAL         R2, 28   # 0x1bcc
        C_MOV            R8, R14   # 0x1bd0
L1bd2:  ST_LOCAL         R8, 32   # 0x1bd2
        C_MOV            R14, R9   # 0x1bd6
        ADD              R9, R14, R15, R0   # 0x1bd8
        C_SHLI           R9, 2   # 0x1bdc
        LD_LOCAL         R2, 16   # 0x1bde
        C_ADD            R9, R2   # 0x1be2
        LD_LOCAL         R5, 12   # 0x1be4
        LD_GLOBAL_IDX    R2, R5, R9, 0, 0   # 0x1be8
        C_ADDI           R9, 4   # 0x1bec
        LD_GLOBAL_IDX    R12, R5, R9, 0, 0   # 0x1bee
        SETP_LT_NP       P0, R0, R2, R12   # 0x1bf2
        MOVI             R9, 0   # 0x1bf6
        ADDI_P           R9, 0, R9, 1   # 0x1bfa
        C_ADD            R11, R2   # 0x1bfe
        LD_LOCAL         R8, 28   # 0x1c00
        SETP_LT_NP       P0, R0, R8, R11   # 0x1c04
        MOVI             R7, 0   # 0x1c08
        MOV_P            R11, 0, R7, R0, R0   # 0x1c0c
        C_ADD            R11, R12   # 0x1c10
        SETP_LT_NP       P1, R0, R8, R11   # 0x1c12
        MOV_P            R11, 1, R7, R0, R0   # 0x1c16
        MOVI             R5, 10   # 0x1c1a
        MOV_P            R9, 1, R5, R0, R0   # 0x1c1e
        SETP_LT_NP       P1, R0, R3, R2   # 0x1c22
        MOVI             R2, 0   # 0x1c26
        ADDI_P           R2, 1, R2, 1   # 0x1c2a
        MOV_P            R2, 0, R5, R0, R0   # 0x1c2e
        LD_LOCAL         R3, 32   # 0x1c32
        C_ADD            R2, R3   # 0x1c36
        ADD              R8, R9, R2, R0   # 0x1c38
        C_MOV            R9, R14   # 0x1c3c
        C_ADDI           R15, 2   # 0x1c3e
        SETP_NE_NP       P0, R0, R10, R15   # 0x1c40
        C_MOV            R3, R12   # 0x1c44
        BRA_PRED         0, L1bd2   # 0x1c46
        C_BRA            L1c52   # 0x1c4a
L1c4c:  MOVI             R15, 0   # 0x1c4c
        C_MOV            R8, R14   # 0x1c50
L1c52:  LD_LOCAL         R2, 24   # 0x1c52
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1c56
        MOVI             R5, 0   # 0x1c5a
        MOVI             R7, 10   # 0x1c5e
        C_MOV            R14, R8   # 0x1c62
        LD_LOCAL         R8, 12   # 0x1c64
        BRA_PRED         0, L1ca2   # 0x1c68
        LD_LOCAL         R2, 36   # 0x1c6c
        C_MUL_LO         R2, R1   # 0x1c70
        C_ADD            R2, R15   # 0x1c72
        C_SHLI           R2, 2   # 0x1c74
        LD_LOCAL         R3, 16   # 0x1c76
        C_ADD            R2, R3   # 0x1c7a
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x1c7c
        C_ADD            R11, R2   # 0x1c80
        LD_LOCAL         R3, 28   # 0x1c82
        SETP_LT_NP       P0, R0, R3, R11   # 0x1c86
        MOV_P            R11, 0, R5, R0, R0   # 0x1c8a
        SETP_LT_NP       P1, R0, R12, R2   # 0x1c8e
        MOVI             R3, 0   # 0x1c92
        ADDI_P           R3, 1, R3, 1   # 0x1c96
        MOV_P            R3, 0, R7, R0, R0   # 0x1c9a
        C_ADD            R14, R3   # 0x1c9e
        C_MOV            R12, R2   # 0x1ca0
L1ca2:  C_ADD            R9, R1   # 0x1ca2
        LD_LOCAL         R2, 36   # 0x1ca4
        C_ADDI           R2, 1   # 0x1ca8
        ST_LOCAL         R2, 36   # 0x1caa
        SETP_NE_NP       P0, R0, R2, R1   # 0x1cae
        BRA_PRED         0, L1bb6   # 0x1cb2
L1cb6:  ST_LOCAL         R14, 32   # 0x1cb6
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1cba
        SHLI             R2, R1, 1   # 0x1cbe
        MOVI             R14, 0   # 0x1cc2
        BRA_PRED         0, L1eb0   # 0x1cc6
        MOVI             R5, 0   # 0x1cca
        MOVI             R7, 0   # 0x1cce
L1cd2:  ST_LOCAL         R7, 36   # 0x1cd2
        MUL_LO           R15, R7, R1, R0   # 0x1cd6
        MOVI             R12, 0   # 0x1cda
L1cde:  LD_LOCAL         R3, 20   # 0x1cde
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1ce2
        BRA_PRED         0, L1d30   # 0x1ce6
        MOVI             R9, 0   # 0x1cea
        C_MOV            R3, R12   # 0x1cee
        MOVI             R7, 0   # 0x1cf0
L1cf4:  ADD              R11, R5, R9, R0   # 0x1cf4
        C_SHLI           R11, 1   # 0x1cf8
        C_ADD            R11, R4   # 0x1cfa
        SHLI             R8, R3, 1   # 0x1cfc
        C_ADD            R8, R6   # 0x1d00
        SZ_GLOBAL_LD_S16 R8, R13, R8, 0, 0   # 0x1d02
        SZ_GLOBAL_LD_S16 R14, R0, R11, 0, 0   # 0x1d06
        MAD_ACC          R7, R8, R14   # 0x1d0a
        ADD              R14, R1, R3, R0   # 0x1d0c
        C_SHLI           R14, 1   # 0x1d10
        C_ADD            R14, R6   # 0x1d12
        SZ_GLOBAL_LD_S16 R14, R13, R14, 0, 0   # 0x1d14
        ADDI             R8, R11, 2   # 0x1d18
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1d1c
        MAD_ACC          R7, R14, R8   # 0x1d20
        C_ADD            R3, R2   # 0x1d22
        C_ADDI           R9, 2   # 0x1d24
        SETP_NE_NP       P0, R0, R10, R9   # 0x1d26
        BRA_PRED         0, L1cf4   # 0x1d2a
        C_BRA            L1d38   # 0x1d2e
L1d30:  MOVI             R9, 0   # 0x1d30
        MOVI             R7, 0   # 0x1d34
L1d38:  LD_LOCAL         R3, 24   # 0x1d38
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1d3c
        BRA_PRED         0, L1d5e   # 0x1d40
        MADLO            R3, R9, R1, R12   # 0x1d44
        C_SHLI           R3, 1   # 0x1d48
        C_ADD            R3, R6   # 0x1d4a
        SZ_GLOBAL_LD_S16 R3, R13, R3, 0, 0   # 0x1d4c
        ADD              R14, R9, R15, R0   # 0x1d50
        C_SHLI           R14, 1   # 0x1d54
        C_ADD            R14, R4   # 0x1d56
        SZ_GLOBAL_LD_S16 R14, R0, R14, 0, 0   # 0x1d58
        MAD_ACC          R7, R3, R14   # 0x1d5c
L1d5e:  ADD              R3, R12, R15, R0   # 0x1d5e
        C_SHLI           R3, 2   # 0x1d62
        LD_LOCAL         R14, 16   # 0x1d64
        C_ADD            R3, R14   # 0x1d68
        LD_LOCAL         R8, 12   # 0x1d6a
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1d6e
        C_ADDI           R12, 1   # 0x1d72
        SETP_NE_NP       P0, R0, R12, R1   # 0x1d74
        BRA_PRED         0, L1cde   # 0x1d78
        C_ADD            R5, R1   # 0x1d7c
        LD_LOCAL         R7, 36   # 0x1d7e
        C_ADDI           R7, 1   # 0x1d82
        SETP_NE_NP       P0, R0, R7, R1   # 0x1d84
        BRA_PRED         0, L1cd2   # 0x1d88
        MOVI             R9, 0   # 0x1d8c
        MOVI             R3, 0   # 0x1d90
        ST_LOCAL         R3, 44   # 0x1d94
        MOVI             R14, 0   # 0x1d98
        MOVI             R12, 0   # 0x1d9c
        MOVI             R5, 0   # 0x1da0
        LD_LOCAL         R7, 16   # 0x1da4
L1da8:  ST_LOCAL         R9, 40   # 0x1da8
        LD_LOCAL         R3, 20   # 0x1dac
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1db0
        BRA_PRED         0, L1e4a   # 0x1db4
        MOVI             R9, 0   # 0x1db8
        C_MOV            R3, R12   # 0x1dbc
        LD_LOCAL         R15, 28   # 0x1dbe
        LD_LOCAL         R15, 40   # 0x1dc2
L1dc6:  ST_LOCAL         R14, 36   # 0x1dc6
        LD_LOCAL         R14, 40   # 0x1dca
        C_ADD            R14, R9   # 0x1dce
        C_SHLI           R14, 2   # 0x1dd0
        C_ADD            R14, R7   # 0x1dd2
        LD_LOCAL         R7, 12   # 0x1dd4
        LD_GLOBAL_IDX    R8, R7, R14, 0, 0   # 0x1dd8
        C_ADDI           R14, 4   # 0x1ddc
        LD_LOCAL         R7, 12   # 0x1dde
        LD_GLOBAL_IDX    R12, R7, R14, 0, 0   # 0x1de2
        LD_LOCAL         R15, 16   # 0x1de6
        SETP_LT_NP       P0, R0, R8, R12   # 0x1dea
        MOVI             R14, 0   # 0x1dee
        ADDI_P           R14, 0, R14, 1   # 0x1df2
        C_ADD            R5, R8   # 0x1df6
        LD_LOCAL         R7, 28   # 0x1df8
        SETP_LT_NP       P0, R0, R7, R5   # 0x1dfc
        MOVI             R11, 0   # 0x1e00
        MOV_P            R5, 0, R11, R0, R0   # 0x1e04
        C_ADD            R5, R12   # 0x1e08
        SETP_LT_NP       P1, R0, R7, R5   # 0x1e0a
        C_MOV            R7, R15   # 0x1e0e
        MOVI             R15, 0   # 0x1e10
        MOV_P            R5, 1, R15, R0, R0   # 0x1e14
        MOVI             R15, 10   # 0x1e18
        MOV_P            R14, 1, R15, R0, R0   # 0x1e1c
        SETP_LT_NP       P1, R0, R3, R8   # 0x1e20
        LD_LOCAL         R8, 12   # 0x1e24
        MOVI             R3, 0   # 0x1e28
        ADDI_P           R3, 1, R3, 1   # 0x1e2c
        MOV_P            R3, 0, R15, R0, R0   # 0x1e30
        LD_LOCAL         R15, 36   # 0x1e34
        C_ADD            R3, R15   # 0x1e38
        C_ADD            R14, R3   # 0x1e3a
        C_ADDI           R9, 2   # 0x1e3c
        SETP_NE_NP       P0, R0, R10, R9   # 0x1e3e
        C_MOV            R3, R12   # 0x1e42
        BRA_PRED         0, L1dc6   # 0x1e44
        C_BRA            L1e4e   # 0x1e48
L1e4a:  MOVI             R9, 0   # 0x1e4a
L1e4e:  LD_LOCAL         R3, 24   # 0x1e4e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e52
        MOVI             R11, 0   # 0x1e56
        MOVI             R15, 10   # 0x1e5a
        BRA_PRED         0, L1e98   # 0x1e5e
        LD_LOCAL         R3, 44   # 0x1e62
        C_MUL_LO         R3, R1   # 0x1e66
        C_ADD            R3, R9   # 0x1e68
        C_SHLI           R3, 2   # 0x1e6a
        C_ADD            R3, R7   # 0x1e6c
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1e6e
        C_ADD            R5, R3   # 0x1e72
        C_MOV            R9, R14   # 0x1e74
        LD_LOCAL         R14, 28   # 0x1e76
        SETP_LT_NP       P0, R0, R14, R5   # 0x1e7a
        MOV_P            R5, 0, R11, R0, R0   # 0x1e7e
        SETP_LT_NP       P1, R0, R12, R3   # 0x1e82
        MOVI             R14, 0   # 0x1e86
        ADDI_P           R14, 1, R14, 1   # 0x1e8a
        MOV_P            R14, 0, R15, R0, R0   # 0x1e8e
        C_ADD            R9, R14   # 0x1e92
        C_MOV            R14, R9   # 0x1e94
        C_MOV            R12, R3   # 0x1e96
L1e98:  LD_LOCAL         R9, 40   # 0x1e98
        C_ADD            R9, R1   # 0x1e9c
        LD_LOCAL         R3, 44   # 0x1e9e
        C_ADDI           R3, 1   # 0x1ea2
        ST_LOCAL         R3, 44   # 0x1ea4
        SETP_NE_NP       P0, R0, R3, R1   # 0x1ea8
        BRA_PRED         0, L1da8   # 0x1eac
L1eb0:  ST_LOCAL         R14, 36   # 0x1eb0
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1eb4
        MOVI             R14, 0   # 0x1eb8
        BRA_PRED         0, L20ac   # 0x1ebc
        MOVI             R5, 0   # 0x1ec0
        MOVI             R7, 0   # 0x1ec4
L1ec8:  ST_LOCAL         R7, 40   # 0x1ec8
        MUL_LO           R11, R7, R1, R0   # 0x1ecc
        MOVI             R3, 0   # 0x1ed0
L1ed4:  LD_LOCAL         R7, 20   # 0x1ed4
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1ed8
        BRA_PRED         0, L1f44   # 0x1edc
        MOVI             R9, 0   # 0x1ee0
        C_MOV            R12, R3   # 0x1ee4
        MOVI             R15, 0   # 0x1ee6
L1eea:  ADD              R14, R5, R9, R0   # 0x1eea
        C_SHLI           R14, 1   # 0x1eee
        C_ADD            R14, R4   # 0x1ef0
        SHLI             R8, R12, 1   # 0x1ef2
        C_ADD            R8, R6   # 0x1ef6
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x1ef8
        SZ_GLOBAL_LD_U16 R7, R0, R14, 0, 0   # 0x1efc
        C_MUL_LO         R7, R8   # 0x1f00
        SHRI             R8, R7, 5   # 0x1f02
        ANDI             R8, R8, 127   # 0x1f06
        C_SHRI           R7, 2   # 0x1f0a
        C_ANDI           R7, 15   # 0x1f0c
        MADLO            R7, R7, R8, R15   # 0x1f0e
        ADD              R15, R1, R12, R0   # 0x1f12
        C_SHLI           R15, 1   # 0x1f16
        C_ADD            R15, R6   # 0x1f18
        SZ_GLOBAL_LD_U16 R15, R13, R15, 0, 0   # 0x1f1a
        C_ADDI           R14, 2   # 0x1f1e
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x1f20
        C_MUL_LO         R14, R15   # 0x1f24
        SHRI             R15, R14, 5   # 0x1f26
        ANDI             R15, R15, 127   # 0x1f2a
        C_SHRI           R14, 2   # 0x1f2e
        C_ANDI           R14, 15   # 0x1f30
        MADLO            R15, R14, R15, R7   # 0x1f32
        C_ADD            R12, R2   # 0x1f36
        C_ADDI           R9, 2   # 0x1f38
        SETP_NE_NP       P0, R0, R10, R9   # 0x1f3a
        BRA_PRED         0, L1eea   # 0x1f3e
        C_BRA            L1f4c   # 0x1f42
L1f44:  MOVI             R9, 0   # 0x1f44
        MOVI             R15, 0   # 0x1f48
L1f4c:  LD_LOCAL         R7, 24   # 0x1f4c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1f50
        BRA_PRED         0, L1f80   # 0x1f54
        MADLO            R7, R9, R1, R3   # 0x1f58
        C_SHLI           R7, 1   # 0x1f5c
        C_ADD            R7, R6   # 0x1f5e
        SZ_GLOBAL_LD_U16 R7, R13, R7, 0, 0   # 0x1f60
        ADD              R14, R9, R11, R0   # 0x1f64
        C_SHLI           R14, 1   # 0x1f68
        C_ADD            R14, R4   # 0x1f6a
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x1f6c
        C_MUL_LO         R7, R14   # 0x1f70
        SHRI             R14, R7, 5   # 0x1f72
        ANDI             R14, R14, 127   # 0x1f76
        C_SHRI           R7, 2   # 0x1f7a
        C_ANDI           R7, 15   # 0x1f7c
        MAD_ACC          R15, R7, R14   # 0x1f7e
L1f80:  ADD              R7, R3, R11, R0   # 0x1f80
        C_SHLI           R7, 2   # 0x1f84
        LD_LOCAL         R14, 16   # 0x1f86
        C_ADD            R7, R14   # 0x1f8a
        LD_LOCAL         R8, 12   # 0x1f8c
        ST_GLOBAL_IDX    R15, R8, R7, 0, 0   # 0x1f90
        C_ADDI           R3, 1   # 0x1f94
        SETP_NE_NP       P0, R0, R3, R1   # 0x1f96
        BRA_PRED         0, L1ed4   # 0x1f9a
        C_ADD            R5, R1   # 0x1f9e
        LD_LOCAL         R7, 40   # 0x1fa0
        C_ADDI           R7, 1   # 0x1fa4
        SETP_NE_NP       P0, R0, R7, R1   # 0x1fa6
        BRA_PRED         0, L1ec8   # 0x1faa
        MOVI             R11, 0   # 0x1fae
        MOVI             R6, 0   # 0x1fb2
        MOVI             R15, 0   # 0x1fb6
        MOVI             R14, 0   # 0x1fba
        MOVI             R13, 0   # 0x1fbe
        MOVI             R12, 0   # 0x1fc2
L1fc6:  ST_LOCAL         R15, 40   # 0x1fc6
        LD_LOCAL         R3, 20   # 0x1fca
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fce
        BRA_PRED         0, L2054   # 0x1fd2
        MOVI             R9, 0   # 0x1fd6
        C_MOV            R3, R13   # 0x1fda
        LD_LOCAL         R2, 16   # 0x1fdc
        LD_LOCAL         R2, 28   # 0x1fe0
L1fe4:  ADD              R7, R6, R9, R0   # 0x1fe4
        C_SHLI           R7, 2   # 0x1fe8
        LD_LOCAL         R5, 16   # 0x1fea
        C_ADD            R7, R5   # 0x1fee
        C_MOV            R5, R14   # 0x1ff0
        LD_GLOBAL_IDX    R14, R8, R7, 0, 0   # 0x1ff2
        C_ADDI           R7, 4   # 0x1ff6
        LD_GLOBAL_IDX    R13, R8, R7, 0, 0   # 0x1ff8
        SETP_LT_NP       P0, R0, R14, R13   # 0x1ffc
        MOVI             R7, 0   # 0x2000
        ADDI_P           R7, 0, R7, 1   # 0x2004
        ADD              R8, R14, R12, R0   # 0x2008
        SETP_LT_NP       P0, R0, R2, R8   # 0x200c
        MOVI             R11, 0   # 0x2010
        MOV_P            R8, 0, R11, R0, R0   # 0x2014
        ADD              R12, R13, R8, R0   # 0x2018
        SETP_LT_NP       P1, R0, R2, R12   # 0x201c
        LD_LOCAL         R8, 12   # 0x2020
        MOV_P            R12, 1, R11, R0, R0   # 0x2024
        MOVI             R15, 10   # 0x2028
        MOV_P            R7, 1, R15, R0, R0   # 0x202c
        SETP_LT_NP       P1, R0, R3, R14   # 0x2030
        MOVI             R3, 0   # 0x2034
        ADDI_P           R3, 1, R3, 1   # 0x2038
        MOV_P            R3, 0, R15, R0, R0   # 0x203c
        C_ADD            R3, R5   # 0x2040
        ADD              R14, R7, R3, R0   # 0x2042
        C_ADDI           R9, 2   # 0x2046
        SETP_NE_NP       P0, R0, R10, R9   # 0x2048
        C_MOV            R3, R13   # 0x204c
        BRA_PRED         0, L1fe4   # 0x204e
        C_BRA            L205c   # 0x2052
L2054:  MOVI             R9, 0   # 0x2054
        LD_LOCAL         R2, 28   # 0x2058
L205c:  LD_LOCAL         R3, 24   # 0x205c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2060
        MOVI             R5, 10   # 0x2064
        LD_LOCAL         R15, 40   # 0x2068
        BRA_PRED         0, L20a0   # 0x206c
        MUL_LO           R3, R15, R1, R0   # 0x2070
        C_ADD            R3, R9   # 0x2074
        C_SHLI           R3, 2   # 0x2076
        LD_LOCAL         R7, 16   # 0x2078
        C_ADD            R3, R7   # 0x207c
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x207e
        C_ADD            R12, R3   # 0x2082
        SETP_LT_NP       P0, R0, R2, R12   # 0x2084
        MOV_P            R12, 0, R11, R0, R0   # 0x2088
        SETP_LT_NP       P1, R0, R13, R3   # 0x208c
        MOVI             R7, 0   # 0x2090
        ADDI_P           R7, 1, R7, 1   # 0x2094
        MOV_P            R7, 0, R5, R0, R0   # 0x2098
        C_ADD            R14, R7   # 0x209c
        C_MOV            R13, R3   # 0x209e
L20a0:  C_ADD            R6, R1   # 0x20a0
        C_ADDI           R15, 1   # 0x20a2
        SETP_NE_NP       P0, R0, R15, R1   # 0x20a4
        BRA_PRED         0, L1fc6   # 0x20a8
L20ac:  C_MOV            R10, R14   # 0x20ac
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x20ae
        LD_LOCAL         R8, 48   # 0x20b2
        LD_LOCAL         R9, 52   # 0x20b6
        BRA_PRED         0, L2154   # 0x20ba
        MOVI             R2, 0   # 0x20be
        ANDI             R3, R1, 3   # 0x20c2
        MOVI             R5, 0   # 0x20c6
L20ca:  LD_LOCAL         R6, 20   # 0x20ca
        SETP_LT_U_NPI    P0, R0, R6, 3   # 0x20ce
        MOVI             R6, 0   # 0x20d2
        BRA_PRED         0, L211e   # 0x20d6
L20da:  ADD              R7, R2, R6, R0   # 0x20da
        C_SHLI           R7, 1   # 0x20de
        C_ADD            R7, R4   # 0x20e0
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x20e2
        C_SUB            R14, R8   # 0x20e6
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x20e8
        ADDI             R14, R7, 2   # 0x20ec
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x20f0
        C_SUB            R15, R8   # 0x20f4
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x20f6
        ADDI             R14, R7, 4   # 0x20fa
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x20fe
        C_SUB            R15, R8   # 0x2102
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2104
        C_ADDI           R7, 6   # 0x2108
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x210a
        C_SUB            R14, R8   # 0x210e
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x2110
        C_ADDI           R6, 4   # 0x2114
        SETP_NE_NP       P0, R0, R9, R6   # 0x2116
        BRA_PRED         0, L20da   # 0x211a
L211e:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x211e
        BRA_PRED         0, L2148   # 0x2122
        C_ADD            R6, R2   # 0x2126
        C_MOV            R14, R3   # 0x2128
L212a:  SHLI             R7, R6, 1   # 0x212a
        C_ADD            R7, R4   # 0x212e
        SZ_GLOBAL_LD_U16 R15, R0, R7, 0, 0   # 0x2130
        C_SUB            R15, R8   # 0x2134
        SZ_GLOBAL_ST_16  R15, R0, R7, 0, 0   # 0x2136
        C_ADDI           R6, 1   # 0x213a
        ADDI             R14, R14, -1   # 0x213c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x2140
        BRA_PRED         0, L212a   # 0x2144
L2148:  C_ADD            R2, R1   # 0x2148
        C_ADDI           R5, 1   # 0x214a
        SETP_NE_NP       P0, R0, R5, R1   # 0x214c
        BRA_PRED         0, L20ca   # 0x2150
L2154:  LD_LOCAL         R0, 64   # 0x2154
        SHLI             R0, R0, 16   # 0x2158
        SRAI             R1, R0, 16   # 0x215c
        MOVI             R2, 0   # 0x2160
        CALL             R14, 129650   # 0x2164
        C_MOV            R2, R1   # 0x2168
        LD_LOCAL         R0, 32   # 0x216a
        SHLI             R0, R0, 16   # 0x216e
        SRAI             R1, R0, 16   # 0x2172
        CALL             R14, 129641   # 0x2176
        C_MOV            R2, R1   # 0x217a
        LD_LOCAL         R0, 36   # 0x217c
        SHLI             R0, R0, 16   # 0x2180
        SRAI             R1, R0, 16   # 0x2184
        CALL             R14, 129632   # 0x2188
        C_MOV            R2, R1   # 0x218c
        SHLI             R0, R10, 16   # 0x218e
        SRAI             R1, R0, 16   # 0x2192
        CALL             R14, 129625   # 0x2196
        MOVI             R0, 65535   # 0x219a
        LD_LOCAL         R2, 60   # 0x219e
        C_AND            R2, R0   # 0x21a2
        SHLI             R0, R1, 16   # 0x21a4
        SRAI             R1, R0, 16   # 0x21a8
        CALL             R14, 129614   # 0x21ac
        LD_LOCAL         R14, 56   # 0x21b0
        LD_LOCAL         R13, 92   # 0x21b4
        LD_LOCAL         R12, 88   # 0x21b8
        LD_LOCAL         R11, 84   # 0x21bc
        LD_LOCAL         R10, 80   # 0x21c0
        LD_LOCAL         R9, 76   # 0x21c4
        LD_LOCAL         R8, 72   # 0x21c8
        C_RET            224   # 0x21cc
        XOR              R0, R2, R1, R0   # 0x21ce
        C_ANDI           R0, 1   # 0x21d2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x21d4
        C_SHRI           R2, 1   # 0x21d8
        MOVI48           R3, 4294942721   # 0x21da
        XOR              R0, R2, R3, R0   # 0x21e0
        MOV_P            R2, 0, R0, R0, R0   # 0x21e4
        SHRI             R0, R1, 1   # 0x21e8
        C_XOR            R0, R2   # 0x21ec
        C_ANDI           R0, 1   # 0x21ee
        SETP_NE_NPI      P0, R0, R0, 0   # 0x21f0
        C_SHRI           R2, 1   # 0x21f4
        MOVI             R0, 32767   # 0x21f6
        C_AND            R2, R0   # 0x21fa
        XOR              R4, R2, R3, R0   # 0x21fc
        MOV_P            R2, 0, R4, R0, R0   # 0x2200
        SHRI             R4, R1, 2   # 0x2204
        C_XOR            R4, R2   # 0x2208
        C_ANDI           R4, 1   # 0x220a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x220c
        C_SHRI           R2, 1   # 0x2210
        C_AND            R2, R0   # 0x2212
        XOR              R4, R2, R3, R0   # 0x2214
        MOV_P            R2, 0, R4, R0, R0   # 0x2218
        SHRI             R4, R1, 3   # 0x221c
        C_XOR            R4, R2   # 0x2220
        C_ANDI           R4, 1   # 0x2222
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2224
        C_SHRI           R2, 1   # 0x2228
        C_AND            R2, R0   # 0x222a
        XOR              R4, R2, R3, R0   # 0x222c
        MOV_P            R2, 0, R4, R0, R0   # 0x2230
        SHRI             R4, R1, 4   # 0x2234
        C_XOR            R4, R2   # 0x2238
        C_ANDI           R4, 1   # 0x223a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x223c
        C_SHRI           R2, 1   # 0x2240
        C_AND            R2, R0   # 0x2242
        XOR              R4, R2, R3, R0   # 0x2244
        MOV_P            R2, 0, R4, R0, R0   # 0x2248
        SHRI             R4, R1, 5   # 0x224c
        C_XOR            R4, R2   # 0x2250
        C_ANDI           R4, 1   # 0x2252
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2254
        C_SHRI           R2, 1   # 0x2258
        C_AND            R2, R0   # 0x225a
        XOR              R4, R2, R3, R0   # 0x225c
        MOV_P            R2, 0, R4, R0, R0   # 0x2260
        SHRI             R4, R1, 6   # 0x2264
        C_XOR            R4, R2   # 0x2268
        C_ANDI           R4, 1   # 0x226a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x226c
        C_SHRI           R2, 1   # 0x2270
        C_AND            R2, R0   # 0x2272
        XOR              R4, R2, R3, R0   # 0x2274
        MOV_P            R2, 0, R4, R0, R0   # 0x2278
        ANDI             R4, R1, 128   # 0x227c
        C_SHRI           R4, 7   # 0x2280
        ANDI             R5, R2, 1   # 0x2282
        SETP_EQ_NP       P0, R0, R4, R5   # 0x2286
        C_SHRI           R2, 1   # 0x228a
        C_AND            R2, R0   # 0x228c
        XOR              R4, R2, R3, R0   # 0x228e
        MOV_P            R4, 0, R2, R0, R0   # 0x2292
        SHRI             R2, R1, 8   # 0x2296
        C_XOR            R2, R4   # 0x229a
        C_ANDI           R2, 1   # 0x229c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x229e
        C_SHRI           R4, 1   # 0x22a2
        AND              R2, R4, R0, R0   # 0x22a4
        XOR              R4, R2, R3, R0   # 0x22a8
        MOV_P            R2, 0, R4, R0, R0   # 0x22ac
        SHRI             R4, R1, 9   # 0x22b0
        C_XOR            R4, R2   # 0x22b4
        C_ANDI           R4, 1   # 0x22b6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22b8
        C_SHRI           R2, 1   # 0x22bc
        C_AND            R2, R0   # 0x22be
        XOR              R4, R2, R3, R0   # 0x22c0
        MOV_P            R2, 0, R4, R0, R0   # 0x22c4
        SHRI             R4, R1, 10   # 0x22c8
        C_XOR            R4, R2   # 0x22cc
        C_ANDI           R4, 1   # 0x22ce
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22d0
        C_SHRI           R2, 1   # 0x22d4
        C_AND            R2, R0   # 0x22d6
        XOR              R4, R2, R3, R0   # 0x22d8
        MOV_P            R2, 0, R4, R0, R0   # 0x22dc
        SHRI             R4, R1, 11   # 0x22e0
        C_XOR            R4, R2   # 0x22e4
        C_ANDI           R4, 1   # 0x22e6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22e8
        C_SHRI           R2, 1   # 0x22ec
        C_AND            R2, R0   # 0x22ee
        XOR              R4, R2, R3, R0   # 0x22f0
        MOV_P            R2, 0, R4, R0, R0   # 0x22f4
        SHRI             R4, R1, 12   # 0x22f8
        C_XOR            R4, R2   # 0x22fc
        C_ANDI           R4, 1   # 0x22fe
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2300
        C_SHRI           R2, 1   # 0x2304
        C_AND            R2, R0   # 0x2306
        XOR              R4, R2, R3, R0   # 0x2308
        MOV_P            R2, 0, R4, R0, R0   # 0x230c
        SHRI             R4, R1, 13   # 0x2310
        C_XOR            R4, R2   # 0x2314
        C_ANDI           R4, 1   # 0x2316
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2318
        C_SHRI           R2, 1   # 0x231c
        C_AND            R2, R0   # 0x231e
        XOR              R4, R2, R3, R0   # 0x2320
        MOV_P            R2, 0, R4, R0, R0   # 0x2324
        SHRI             R4, R1, 14   # 0x2328
        C_XOR            R4, R2   # 0x232c
        C_SHRI           R2, 1   # 0x232e
        C_AND            R2, R0   # 0x2330
        C_XOR            R3, R2   # 0x2332
        C_ANDI           R4, 1   # 0x2334
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2336
        MOV_P            R2, 0, R3, R0, R0   # 0x233a
        C_SHRI           R1, 15   # 0x233e
        ANDI             R3, R2, 1   # 0x2340
        SETP_EQ_NP       P0, R0, R1, R3   # 0x2344
        C_SHRI           R2, 1   # 0x2348
        C_AND            R0, R2   # 0x234a
        MOVI             R1, 40961   # 0x234c
        C_XOR            R1, R0   # 0x2350
        MOV_P            R1, 0, R0, R0, R0   # 0x2352
        C_RET            224   # 0x2356
        MOVI             R15, 2   # 0x2358
        LD_GLOBAL        R15, R15, 24   # 0x235c
        SRD              R0, 3   # 0x2360
        C_ADD            R15, R0   # 0x2362
        ST_LOCAL         R8, 176   # 0x2364
        ST_LOCAL         R9, 180   # 0x2368
        ST_LOCAL         R10, 184   # 0x236c
        ST_LOCAL         R11, 188   # 0x2370
        ST_LOCAL         R12, 192   # 0x2374
        ST_LOCAL         R13, 196   # 0x2378
        ST_LOCAL         R14, 168   # 0x237c
        C_MOV            R14, R3   # 0x2380
        ST_LOCAL         R2, 116   # 0x2382
        ST_LOCAL         R1, 120   # 0x2386
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x238a
        SHLI             R0, R0, 16   # 0x238e
        LD_GLOBAL_IDX    R4, R1, R2, 0, 56   # 0x2392
        SHRI             R3, R4, 16   # 0x2396
        OR               R12, R0, R3, R0   # 0x239a
        MOVI             R0, 65535   # 0x239e
        AND              R6, R4, R0, R0   # 0x23a2
        SZ_GLOBAL_LD_S16 R1, R1, R2, 0, 4   # 0x23a6
        SETP_LT_NPI      P0, R0, R1, 1   # 0x23aa
        BRA_PRED         0, L266c   # 0x23ae
        MOVI             R4, 0   # 0x23b2
        ADDI             R2, R1, 255   # 0x23b6
        ST_LOCAL         R2, 104   # 0x23ba
        MOVI             R5, 0   # 0x23be
        MOVI             R7, 0   # 0x23c2
        MOVI             R2, 0   # 0x23c6
        ST_LOCAL         R2, 96   # 0x23ca
        ST_LOCAL         R14, 100   # 0x23ce
        C_MOV            R3, R14   # 0x23d2
L23d4:  SHLI             R2, R12, 16   # 0x23d4
        AND              R9, R2, R6, R0   # 0x23d8
        ADD              R10, R2, R6, R0   # 0x23dc
        C_OR             R2, R6   # 0x23e0
        C_ANDN           R2, R10   # 0x23e2
        C_OR             R2, R9   # 0x23e4
        SHRI             R2, R2, 31   # 0x23e6
        SHRI             R9, R12, 16   # 0x23ea
        C_ADD            R2, R9   # 0x23ee
        OR               R11, R10, R2, R0   # 0x23f0
        SHLI             R2, R3, 16   # 0x23f4
        SRAI             R2, R2, 16   # 0x23f8
        MOVI48           R14, 4294967295   # 0x23fc
        SETP_LT_NP       P0, R0, R14, R2   # 0x2402
        BRA_PRED         4, L2466   # 0x2406
        MOVI             R9, 0   # 0x240a
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x240e
        BRA_PRED         0, L24d6   # 0x2412
        C_MOV            R14, R12   # 0x2416
        C_MOV            R8, R6   # 0x2418
        C_MOV            R10, R6   # 0x241a
L241c:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x241c
        LD_GLOBAL_IDX    R13, R12, R10, 0, 12   # 0x2420
        SHLI             R13, R13, 16   # 0x2424
        SHRI             R6, R2, 16   # 0x2428
        C_OR             R6, R13   # 0x242c
        C_MOV            R13, R3   # 0x242e
        C_AND            R2, R0   # 0x2430
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 2   # 0x2432
        AND              R6, R13, R0, R0   # 0x2436
        SETP_EQ_NP       P0, R0, R2, R6   # 0x243a
        BRA_PRED         0, L24c6   # 0x243e
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x2442
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x2446
        SHRI             R10, R6, 16   # 0x244a
        SHLI             R12, R2, 16   # 0x244e
        C_OR             R12, R10   # 0x2452
        C_AND            R2, R0   # 0x2454
        C_OR             R2, R6   # 0x2456
        AND              R10, R6, R0, R0   # 0x2458
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x245c
        BRA_PRED         4, L241c   # 0x2460
        C_BRA            L24c0   # 0x2464
L2466:  MOVI             R9, 0   # 0x2466
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x246a
        C_MOV            R14, R12   # 0x246e
        C_MOV            R8, R6   # 0x2470
        C_MOV            R10, R6   # 0x2472
        BRA_PRED         0, L24c0   # 0x2474
L2478:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2478
        LD_GLOBAL_IDX    R6, R12, R10, 0, 12   # 0x247c
        SHLI             R6, R6, 16   # 0x2480
        SHRI             R13, R2, 16   # 0x2484
        C_OR             R6, R13   # 0x2488
        C_AND            R2, R0   # 0x248a
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 0   # 0x248c
        C_XOR            R2, R4   # 0x2490
        ANDI             R2, R2, 255   # 0x2492
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2496
        BRA_PRED         0, L24c6   # 0x249a
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x249e
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x24a2
        SHRI             R10, R6, 16   # 0x24a6
        SHLI             R12, R2, 16   # 0x24aa
        C_OR             R12, R10   # 0x24ae
        C_AND            R2, R0   # 0x24b0
        C_OR             R2, R6   # 0x24b2
        AND              R10, R6, R0, R0   # 0x24b4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x24b8
        BRA_PRED         0, L2478   # 0x24bc
L24c0:  MOVI             R10, 0   # 0x24c0
        C_BRA            L24c8   # 0x24c4
L24c6:  C_MOV            R9, R12   # 0x24c6
L24c8:  C_MOV            R12, R14   # 0x24c8
        C_MOV            R6, R8   # 0x24ca
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x24cc
        BRA_PRED         0, L253a   # 0x24d0
        C_BRA            L24e2   # 0x24d4
L24d6:  MOVI             R10, 0   # 0x24d6
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x24da
        BRA_PRED         0, L253a   # 0x24de
L24e2:  MOVI             R14, 0   # 0x24e2
        MOVI             R2, 0   # 0x24e6
L24ea:  C_MOV            R13, R6   # 0x24ea
        C_MOV            R11, R12   # 0x24ec
        SHLI             R6, R14, 16   # 0x24ee
        AND              R12, R6, R2, R0   # 0x24f2
        ADD              R8, R6, R2, R0   # 0x24f6
        C_OR             R2, R6   # 0x24fa
        C_ANDN           R2, R8   # 0x24fc
        C_OR             R2, R12   # 0x24fe
        SHRI             R2, R2, 31   # 0x2500
        SHRI             R6, R14, 16   # 0x2504
        C_ADD            R2, R6   # 0x2508
        LD_GLOBAL_IDX    R6, R11, R13, 0, 0   # 0x250a
        ST_GLOBAL_IDX    R8, R11, R13, 0, 0   # 0x250e
        LD_GLOBAL_IDX    R14, R11, R13, 0, 4   # 0x2512
        ST_GLOBAL_IDX    R2, R11, R13, 0, 4   # 0x2516
        SHRI             R2, R6, 16   # 0x251a
        SHLI             R12, R14, 16   # 0x251e
        C_OR             R12, R2   # 0x2522
        AND              R2, R14, R0, R0   # 0x2524
        C_OR             R2, R6   # 0x2528
        C_AND            R6, R0   # 0x252a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x252c
        C_MOV            R14, R11   # 0x2530
        C_MOV            R2, R13   # 0x2532
        BRA_PRED         0, L24ea   # 0x2534
        C_BRA            L2542   # 0x2538
L253a:  MOVI             R11, 0   # 0x253a
        MOVI             R13, 0   # 0x253e
L2542:  C_MOV            R8, R13   # 0x2542
        C_MOV            R14, R11   # 0x2544
        SHLI             R2, R9, 16   # 0x2546
        AND              R6, R2, R10, R0   # 0x254a
        ADD              R11, R2, R10, R0   # 0x254e
        C_OR             R2, R10   # 0x2552
        C_ANDN           R2, R11   # 0x2554
        C_OR             R2, R6   # 0x2556
        SHRI             R2, R2, 31   # 0x2558
        SHRI             R6, R9, 16   # 0x255c
        C_ADD            R2, R6   # 0x2560
        C_OR             R2, R11   # 0x2562
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2564
        BRA_PRED         0, L25b0   # 0x2568
        C_MOV            R12, R14   # 0x256c
        C_MOV            R6, R8   # 0x256e
        LD_GLOBAL_IDX    R2, R12, R6, 0, 0   # 0x2570
        LD_GLOBAL_IDX    R6, R12, R6, 0, 4   # 0x2574
        SHLI             R6, R6, 16   # 0x2578
        SHRI             R9, R2, 16   # 0x257c
        C_OR             R6, R9   # 0x2580
        C_AND            R2, R0   # 0x2582
        LD_GLOBAL_IDX    R9, R6, R2, 0, 8   # 0x2584
        LD_GLOBAL_IDX    R2, R6, R2, 0, 12   # 0x2588
        SHLI             R2, R2, 16   # 0x258c
        SHRI             R6, R9, 16   # 0x2590
        C_OR             R2, R6   # 0x2594
        AND              R6, R9, R0, R0   # 0x2596
        SZ_GLOBAL_LD_U16 R2, R2, R6, 0, 0   # 0x259a
        LD_LOCAL         R6, 96   # 0x259e
        C_ADDI           R6, 1   # 0x25a2
        ST_LOCAL         R6, 96   # 0x25a4
        C_SHRI           R2, 8   # 0x25a8
        ANDI             R11, R2, 1   # 0x25aa
        C_BRA            L2632   # 0x25ae
L25b0:  LD_GLOBAL_IDX    R2, R9, R10, 0, 12   # 0x25b0
        SHLI             R2, R2, 16   # 0x25b4
        LD_GLOBAL_IDX    R6, R9, R10, 0, 8   # 0x25b8
        SHRI             R11, R6, 16   # 0x25bc
        C_OR             R2, R11   # 0x25c0
        C_AND            R6, R0   # 0x25c2
        SZ_GLOBAL_LD_U16 R6, R2, R6, 0, 0   # 0x25c4
        LD_GLOBAL_IDX    R12, R9, R10, 0, 4   # 0x25c8
        LD_GLOBAL_IDX    R2, R9, R10, 0, 0   # 0x25cc
        SHRI             R11, R6, 9   # 0x25d0
        C_AND            R6, R11   # 0x25d4
        AND              R11, R12, R0, R0   # 0x25d6
        OR               R13, R2, R11, R0   # 0x25da
        C_ADDI           R7, 1   # 0x25de
        ANDI             R11, R6, 1   # 0x25e0
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x25e4
        BRA_PRED         0, L2630   # 0x25e8
        SHRI             R6, R2, 16   # 0x25ec
        SHLI             R12, R12, 16   # 0x25f0
        C_OR             R6, R12   # 0x25f4
        C_AND            R2, R0   # 0x25f6
        LD_GLOBAL_IDX    R12, R6, R2, 0, 0   # 0x25f8
        SZ_GLOBAL_LD_U16 R13, R6, R2, 0, 4   # 0x25fc
        ST_GLOBAL_IDX    R13, R9, R10, 0, 4   # 0x2600
        ST_GLOBAL_IDX    R12, R9, R10, 0, 0   # 0x2604
        C_MOV            R12, R14   # 0x2608
        C_MOV            R14, R8   # 0x260a
        LD_GLOBAL_IDX    R9, R12, R14, 0, 0   # 0x260c
        SZ_GLOBAL_LD_U16 R10, R12, R14, 0, 4   # 0x2610
        ST_GLOBAL_IDX    R10, R6, R2, 0, 4   # 0x2614
        ST_GLOBAL_IDX    R9, R6, R2, 0, 0   # 0x2618
        SHRI             R9, R6, 16   # 0x261c
        ST_GLOBAL_IDX    R9, R12, R14, 0, 4   # 0x2620
        SHLI             R6, R6, 16   # 0x2624
        C_OR             R2, R6   # 0x2628
        ST_GLOBAL_IDX    R2, R12, R14, 0, 0   # 0x262a
        C_BRA            L2632   # 0x262e
L2630:  C_MOV            R12, R14   # 0x2630
L2632:  AND              R2, R1, R0, R0   # 0x2632
        C_ADDI           R4, 1   # 0x2636
        AND              R6, R4, R0, R0   # 0x2638
        SETP_NE_NP       P0, R0, R6, R2   # 0x263c
        C_ADD            R5, R11   # 0x2640
        MOVI             R2, 32768   # 0x2642
        C_ANDN           R2, R3   # 0x2646
        C_SHRI           R2, 15   # 0x2648
        C_ADD            R3, R2   # 0x264a
        C_MOV            R6, R8   # 0x264c
        BRA_PRED         0, L23d4   # 0x264e
        C_SHLI           R7, 2   # 0x2652
        LD_LOCAL         R0, 96   # 0x2654
        SUB              R0, R7, R0, R0   # 0x2658
        C_ADD            R0, R5   # 0x265c
        LD_LOCAL         R1, 104   # 0x265e
        ANDI             R1, R1, 255   # 0x2662
        LD_LOCAL         R14, 100   # 0x2666
        C_BRA            L2676   # 0x266a
L266c:  MOVI             R1, 0   # 0x266c
        C_MOV            R3, R14   # 0x2670
        MOVI             R0, 0   # 0x2672
L2676:  ST_LOCAL         R1, 172   # 0x2676
        ST_LOCAL         R3, 164   # 0x267a
        ST_LOCAL         R0, 160   # 0x267e
        SHLI             R0, R14, 16   # 0x2682
        SRAI             R0, R0, 16   # 0x2686
        SETP_LT_NPI      P0, R0, R0, 1   # 0x268a
        BRA_PRED         0, L2ba8   # 0x268e
        MOVI             R4, 1   # 0x2692
        MOVI             R7, 65535   # 0x2696
        MOVI             R8, 0   # 0x269a
L269e:  MOVI             R5, 0   # 0x269e
        MOVI             R11, 0   # 0x26a2
        MOVI             R10, 0   # 0x26a6
        MOVI             R0, 0   # 0x26aa
        ST_LOCAL         R0, 140   # 0x26ae
        ST_LOCAL         R0, 144   # 0x26b2
        LD_LOCAL         R0, 120   # 0x26b6
        ST_LOCAL         R4, 148   # 0x26ba
L26be:  SETP_LT_NPI      P0, R0, R4, 1   # 0x26be
        BRA_PRED         0, L26fc   # 0x26c2
        MOVI             R2, 0   # 0x26c6
        C_MOV            R0, R12   # 0x26ca
        C_MOV            R1, R6   # 0x26cc
L26ce:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x26ce
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x26d2
        AND              R0, R3, R7, R0   # 0x26d6
        C_OR             R0, R1   # 0x26da
        SETP_NE_NPI      P0, R0, R0, 0   # 0x26dc
        BRA_PRED         4, L2706   # 0x26e0
        SHRI             R0, R1, 16   # 0x26e4
        SHLI             R3, R3, 16   # 0x26e8
        C_OR             R0, R3   # 0x26ec
        C_AND            R1, R7   # 0x26ee
        C_ADDI           R2, 1   # 0x26f0
        SETP_EQ_NP       P0, R0, R4, R2   # 0x26f2
        BRA_PRED         4, L26ce   # 0x26f6
        C_BRA            L2712   # 0x26fa
L26fc:  MOVI             R4, 0   # 0x26fc
        C_MOV            R0, R12   # 0x2700
        C_MOV            R1, R6   # 0x2702
        C_BRA            L2712   # 0x2704
L2706:  MOVI             R0, 0   # 0x2706
        ADDI             R4, R2, 1   # 0x270a
        MOVI             R1, 0   # 0x270e
L2712:  ST_LOCAL         R5, 156   # 0x2712
        ADDI             R2, R5, 1   # 0x2716
        ST_LOCAL         R2, 152   # 0x271a
        C_MOV            R9, R12   # 0x271e
        C_MOV            R14, R6   # 0x2720
        C_MOV            R12, R0   # 0x2722
        C_MOV            R6, R1   # 0x2724
        LD_LOCAL         R0, 148   # 0x2726
        ST_LOCAL         R0, 100   # 0x272a
L272e:  SETP_LT_NP       P0, R0, R8, R4   # 0x272e
        BRA_PRED         0, L2768   # 0x2732
        SHLI             R0, R12, 16   # 0x2736
        AND              R1, R0, R6, R0   # 0x273a
        ADD              R2, R0, R6, R0   # 0x273e
        C_OR             R0, R6   # 0x2742
        C_ANDN           R0, R2   # 0x2744
        C_OR             R0, R1   # 0x2746
        SHRI             R0, R0, 31   # 0x2748
        SHRI             R1, R12, 16   # 0x274c
        C_ADD            R0, R1   # 0x2750
        C_OR             R0, R2   # 0x2752
        LD_LOCAL         R1, 100   # 0x2754
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2758
        BRA_PRED         0, L2b72   # 0x275c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2760
        BRA_PRED         0, L2b72   # 0x2764
L2768:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2768
        BRA_PRED         4, L2878   # 0x276c
        LD_LOCAL         R0, 100   # 0x2770
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2774
        BRA_PRED         0, L28ae   # 0x2778
        SHLI             R0, R12, 16   # 0x277c
        AND              R1, R0, R6, R0   # 0x2780
        ADD              R2, R0, R6, R0   # 0x2784
        C_OR             R0, R6   # 0x2788
        C_ANDN           R0, R2   # 0x278a
        C_OR             R0, R1   # 0x278c
        SHRI             R0, R0, 31   # 0x278e
        SHRI             R1, R12, 16   # 0x2792
        C_ADD            R0, R1   # 0x2796
        C_OR             R0, R2   # 0x2798
        SETP_NE_NPI      P0, R0, R0, 0   # 0x279a
        BRA_PRED         4, L28ae   # 0x279e
        LD_GLOBAL_IDX    R3, R12, R6, 0, 8   # 0x27a2
        ST_LOCAL         R12, 104   # 0x27a6
        LD_GLOBAL_IDX    R5, R12, R6, 0, 12   # 0x27aa
        LD_GLOBAL_IDX    R0, R9, R14, 0, 8   # 0x27ae
        LD_GLOBAL_IDX    R1, R9, R14, 0, 12   # 0x27b2
        SHLI             R1, R1, 16   # 0x27b6
        SHRI             R2, R0, 16   # 0x27ba
        OR               R13, R1, R2, R0   # 0x27be
        AND              R1, R0, R7, R0   # 0x27c2
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x27c6
        ANDI             R0, R12, 128   # 0x27ca
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x27ce
        ST_LOCAL         R4, 96   # 0x27d2
        ST_LOCAL         R6, 108   # 0x27d6
        ST_LOCAL         R14, 112   # 0x27da
        BRA_PRED         4, L28d8   # 0x27de
        ST_LOCAL         R1, 132   # 0x27e2
        ST_LOCAL         R13, 136   # 0x27e6
        ST_LOCAL         R5, 128   # 0x27ea
        ST_LOCAL         R3, 124   # 0x27ee
        SHRI             R0, R12, 3   # 0x27f2
        C_ANDI           R0, 15   # 0x27f6
        MULI             R3, R0, 17   # 0x27f8
        ANDI             R0, R12, 7   # 0x27fc
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2800
        LD_LOCAL         R8, 120   # 0x2804
        BRA_PRED         0, L28e2   # 0x2808
        SETP_NE_NPI      P0, R0, R0, 0   # 0x280c
        C_MOV            R6, R12   # 0x2810
        BRA_PRED         0, L2916   # 0x2812
        MOVI             R1, 34   # 0x2816
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x281a
        SEL              R6, 0, R3, R1, R0   # 0x281e
        C_MOV            R13, R8   # 0x2822
        LD_LOCAL         R8, 116   # 0x2824
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2828
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x282c
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x2830
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x2834
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2838
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x283c
        ST_GLOBAL        R3, R15, 32   # 0x2840
        SHLI             R2, R2, 16   # 0x2844
        SHRI             R3, R0, 16   # 0x2848
        C_OR             R2, R3   # 0x284c
        AND              R3, R0, R7, R0   # 0x284e
        CALL             R14, 127824   # 0x2852
        MOVI             R15, 2   # 0x2856
        LD_GLOBAL        R15, R15, 24   # 0x285a
        SRD              R3, 3   # 0x285e
        C_ADD            R15, R3   # 0x2860
        C_MOV            R6, R1   # 0x2862
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2864
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2868
        BRA_PRED         0, L2874   # 0x286c
        SZ_GLOBAL_ST_16  R6, R13, R8, 0, 102   # 0x2870
L2874:  C_MOV            R8, R13   # 0x2874
        C_BRA            L2912   # 0x2876
L2878:  LD_GLOBAL_IDX    R1, R12, R6, 0, 0   # 0x2878
        LD_GLOBAL_IDX    R0, R12, R6, 0, 4   # 0x287c
        SHLI             R0, R0, 16   # 0x2880
        SHRI             R2, R1, 16   # 0x2884
        C_OR             R0, R2   # 0x2888
        AND              R2, R1, R7, R0   # 0x288a
        MOVI             R1, 0   # 0x288e
        ST_LOCAL         R1, 96   # 0x2892
        LD_LOCAL         R1, 100   # 0x2896
        ADDI             R1, R1, -1   # 0x289a
        ST_LOCAL         R1, 100   # 0x289e
        C_MOV            R1, R9   # 0x28a2
        C_MOV            R3, R14   # 0x28a4
        C_MOV            R4, R12   # 0x28a6
        C_MOV            R5, R6   # 0x28a8
        BRA              L2b04   # 0x28aa
L28ae:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x28ae
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x28b2
        SHLI             R1, R1, 16   # 0x28b6
        SHRI             R2, R0, 16   # 0x28ba
        C_OR             R1, R2   # 0x28be
        AND              R3, R0, R7, R0   # 0x28c0
        ADDI             R4, R4, -1   # 0x28c4
        ST_LOCAL         R4, 96   # 0x28c8
        C_MOV            R0, R12   # 0x28cc
        C_MOV            R2, R6   # 0x28ce
        C_MOV            R4, R9   # 0x28d0
        C_MOV            R5, R14   # 0x28d2
        BRA              L2b04   # 0x28d4
L28d8:  ANDI             R2, R12, 127   # 0x28d8
        LD_LOCAL         R8, 120   # 0x28dc
        C_BRA            L2966   # 0x28e0
L28e2:  LD_LOCAL         R13, 116   # 0x28e2
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 96   # 0x28e6
        ADDI             R2, R13, 64   # 0x28ea
        C_MOV            R1, R8   # 0x28ee
        CALL             R14, 128884   # 0x28f0
        MOVI             R15, 2   # 0x28f4
        LD_GLOBAL        R15, R15, 24   # 0x28f8
        SRD              R3, 3   # 0x28fc
        C_ADD            R15, R3   # 0x28fe
        C_MOV            R6, R1   # 0x2900
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 100   # 0x2902
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2906
        BRA_PRED         0, L2912   # 0x290a
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 100   # 0x290e
L2912:  MOVI             R7, 65535   # 0x2912
L2916:  AND              R1, R6, R7, R0   # 0x2916
        LD_LOCAL         R7, 116   # 0x291a
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x291e
        CALL             R14, 130132   # 0x2922
        MOVI             R15, 2   # 0x2926
        LD_GLOBAL        R15, R15, 24   # 0x292a
        SRD              R3, 3   # 0x292e
        C_ADD            R15, R3   # 0x2930
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x2932
        MOVI             R7, 65535   # 0x2936
        MOVI             R0, 65280   # 0x293a
        C_AND            R0, R12   # 0x293e
        ANDI             R2, R6, 127   # 0x2940
        C_OR             R0, R2   # 0x2944
        ORI              R0, R0, 128   # 0x2946
        LD_LOCAL         R1, 132   # 0x294a
        LD_LOCAL         R3, 136   # 0x294e
        SZ_GLOBAL_ST_16  R0, R3, R1, 0, 0   # 0x2952
        LD_LOCAL         R6, 108   # 0x2956
        LD_LOCAL         R14, 112   # 0x295a
        LD_LOCAL         R3, 124   # 0x295e
        LD_LOCAL         R5, 128   # 0x2962
L2966:  SHLI             R0, R5, 16   # 0x2966
        SHRI             R1, R3, 16   # 0x296a
        OR               R13, R0, R1, R0   # 0x296e
        AND              R1, R3, R7, R0   # 0x2972
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x2976
        ANDI             R0, R12, 128   # 0x297a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x297e
        BRA_PRED         4, L2a10   # 0x2982
        ST_LOCAL         R1, 132   # 0x2986
        ST_LOCAL         R2, 124   # 0x298a
        SHRI             R0, R12, 3   # 0x298e
        C_ANDI           R0, 15   # 0x2992
        MULI             R3, R0, 17   # 0x2994
        ANDI             R0, R12, 7   # 0x2998
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x299c
        ST_LOCAL         R13, 128   # 0x29a0
        BRA_PRED         0, L2a1a   # 0x29a4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x29a8
        C_MOV            R6, R12   # 0x29ac
        BRA_PRED         0, L2a52   # 0x29ae
        MOVI             R1, 34   # 0x29b2
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x29b6
        SEL              R6, 0, R3, R1, R0   # 0x29ba
        LD_LOCAL         R13, 116   # 0x29be
        SZ_GLOBAL_LD_U16 R5, R8, R13, 0, 2   # 0x29c2
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 0   # 0x29c6
        LD_GLOBAL_IDX    R1, R8, R13, 0, 40   # 0x29ca
        LD_GLOBAL_IDX    R0, R8, R13, 0, 32   # 0x29ce
        LD_GLOBAL_IDX    R2, R8, R13, 0, 36   # 0x29d2
        SZ_GLOBAL_LD_U16 R3, R8, R13, 0, 96   # 0x29d6
        ST_GLOBAL        R3, R15, 32   # 0x29da
        SHLI             R2, R2, 16   # 0x29de
        SHRI             R3, R0, 16   # 0x29e2
        C_OR             R2, R3   # 0x29e6
        AND              R3, R0, R7, R0   # 0x29e8
        CALL             R14, 127619   # 0x29ec
        MOVI             R15, 2   # 0x29f0
        LD_GLOBAL        R15, R15, 24   # 0x29f4
        SRD              R3, 3   # 0x29f8
        C_ADD            R15, R3   # 0x29fa
        C_MOV            R6, R1   # 0x29fc
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 102   # 0x29fe
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a02
        BRA_PRED         0, L2a4e   # 0x2a06
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 102   # 0x2a0a
        C_BRA            L2a4e   # 0x2a0e
L2a10:  MOVI             R13, 65535   # 0x2a10
        ANDI             R0, R12, 127   # 0x2a14
        C_BRA            L2aa0   # 0x2a18
L2a1a:  LD_LOCAL         R0, 116   # 0x2a1a
        SZ_GLOBAL_LD_U16 R4, R8, R0, 0, 96   # 0x2a1e
        ADDI             R2, R0, 64   # 0x2a22
        C_MOV            R1, R8   # 0x2a26
        CALL             R14, 128728   # 0x2a28
        MOVI             R15, 2   # 0x2a2c
        LD_GLOBAL        R15, R15, 24   # 0x2a30
        SRD              R3, 3   # 0x2a34
        C_ADD            R15, R3   # 0x2a36
        C_MOV            R6, R1   # 0x2a38
        LD_LOCAL         R1, 116   # 0x2a3a
        SZ_GLOBAL_LD_U16 R0, R8, R1, 0, 100   # 0x2a3e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a42
        BRA_PRED         0, L2a4e   # 0x2a46
        SZ_GLOBAL_ST_16  R6, R8, R1, 0, 100   # 0x2a4a
L2a4e:  MOVI             R7, 65535   # 0x2a4e
L2a52:  MOVI             R13, 65535   # 0x2a52
        AND              R1, R6, R7, R0   # 0x2a56
        LD_LOCAL         R7, 116   # 0x2a5a
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x2a5e
        CALL             R14, 129972   # 0x2a62
        MOVI             R15, 2   # 0x2a66
        LD_GLOBAL        R15, R15, 24   # 0x2a6a
        SRD              R3, 3   # 0x2a6e
        C_ADD            R15, R3   # 0x2a70
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x2a72
        MOVI             R0, 65280   # 0x2a76
        AND              R1, R12, R0, R0   # 0x2a7a
        ANDI             R0, R6, 127   # 0x2a7e
        C_OR             R1, R0   # 0x2a82
        ORI              R1, R1, 128   # 0x2a84
        LD_LOCAL         R2, 128   # 0x2a88
        LD_LOCAL         R3, 132   # 0x2a8c
        SZ_GLOBAL_ST_16  R1, R2, R3, 0, 0   # 0x2a90
        LD_LOCAL         R6, 108   # 0x2a94
        LD_LOCAL         R14, 112   # 0x2a98
        LD_LOCAL         R2, 124   # 0x2a9c
L2aa0:  SETP_LT_U_NP     P0, R0, R0, R2   # 0x2aa0
        LD_LOCAL         R4, 104   # 0x2aa4
        BRA_PRED         4, L2ad6   # 0x2aa8
        LD_GLOBAL_IDX    R1, R4, R6, 0, 0   # 0x2aac
        LD_GLOBAL_IDX    R0, R4, R6, 0, 4   # 0x2ab0
        SHLI             R0, R0, 16   # 0x2ab4
        SHRI             R2, R1, 16   # 0x2ab8
        C_OR             R0, R2   # 0x2abc
        AND              R2, R1, R13, R0   # 0x2abe
        LD_LOCAL         R1, 100   # 0x2ac2
        ADDI             R1, R1, -1   # 0x2ac6
        ST_LOCAL         R1, 100   # 0x2aca
        C_MOV            R1, R9   # 0x2ace
        C_MOV            R3, R14   # 0x2ad0
        C_MOV            R5, R6   # 0x2ad2
        C_BRA            L2b00   # 0x2ad4
L2ad6:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x2ad6
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x2ada
        SHLI             R1, R1, 16   # 0x2ade
        SHRI             R2, R0, 16   # 0x2ae2
        C_OR             R1, R2   # 0x2ae6
        AND              R3, R0, R13, R0   # 0x2ae8
        LD_LOCAL         R0, 96   # 0x2aec
        ADDI             R0, R0, -1   # 0x2af0
        ST_LOCAL         R0, 96   # 0x2af4
        C_MOV            R0, R4   # 0x2af8
        C_MOV            R2, R6   # 0x2afa
        C_MOV            R4, R9   # 0x2afc
        C_MOV            R5, R14   # 0x2afe
L2b00:  MOVI             R8, 0   # 0x2b00
L2b04:  SHLI             R6, R11, 16   # 0x2b04
        AND              R7, R6, R10, R0   # 0x2b08
        ADD              R14, R6, R10, R0   # 0x2b0c
        C_OR             R6, R10   # 0x2b10
        C_ANDN           R6, R14   # 0x2b12
        C_OR             R6, R7   # 0x2b14
        SHRI             R6, R6, 31   # 0x2b16
        SHRI             R7, R11, 16   # 0x2b1a
        C_ADD            R6, R7   # 0x2b1e
        C_OR             R6, R14   # 0x2b20
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2b22
        BRA_PRED         4, L2b34   # 0x2b26
        ST_LOCAL         R4, 140   # 0x2b2a
        ST_LOCAL         R5, 144   # 0x2b2e
        C_BRA            L2b5a   # 0x2b32
L2b34:  SHLI             R6, R4, 16   # 0x2b34
        ADD              R7, R6, R5, R0   # 0x2b38
        ST_GLOBAL_IDX    R7, R11, R10, 0, 0   # 0x2b3c
        OR               R14, R6, R5, R0   # 0x2b40
        ANDN             R7, R14, R7, R0   # 0x2b44
        C_AND            R6, R5   # 0x2b48
        C_OR             R6, R7   # 0x2b4a
        SHRI             R6, R6, 31   # 0x2b4c
        SHRI             R7, R4, 16   # 0x2b50
        C_ADD            R6, R7   # 0x2b54
        ST_GLOBAL_IDX    R6, R11, R10, 0, 4   # 0x2b56
L2b5a:  C_MOV            R9, R1   # 0x2b5a
        C_MOV            R14, R3   # 0x2b5c
        C_MOV            R12, R0   # 0x2b5e
        C_MOV            R6, R2   # 0x2b60
        C_MOV            R11, R4   # 0x2b62
        C_MOV            R10, R5   # 0x2b64
        MOVI             R7, 65535   # 0x2b66
        LD_LOCAL         R4, 96   # 0x2b6a
        BRA              L272e   # 0x2b6e
L2b72:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2b72
        LD_LOCAL         R4, 148   # 0x2b76
        LD_LOCAL         R5, 152   # 0x2b7a
        BRA_PRED         4, L26be   # 0x2b7e
        ST_GLOBAL_IDX    R8, R11, R10, 0, 4   # 0x2b82
        ST_GLOBAL_IDX    R8, R11, R10, 0, 0   # 0x2b86
        C_SHLI           R4, 1   # 0x2b8a
        LD_LOCAL         R0, 156   # 0x2b8c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b90
        LD_LOCAL         R9, 140   # 0x2b94
        C_MOV            R12, R9   # 0x2b98
        LD_LOCAL         R13, 144   # 0x2b9a
        C_MOV            R6, R13   # 0x2b9e
        BRA_PRED         4, L2bac   # 0x2ba0
        BRA              L269e   # 0x2ba4
L2ba8:  C_MOV            R9, R12   # 0x2ba8
        C_MOV            R13, R6   # 0x2baa
L2bac:  LD_GLOBAL_IDX    R1, R9, R13, 0, 0   # 0x2bac
        LD_GLOBAL_IDX    R0, R9, R13, 0, 4   # 0x2bb0
        SHLI             R0, R0, 16   # 0x2bb4
        SHRI             R2, R1, 16   # 0x2bb8
        OR               R3, R0, R2, R0   # 0x2bbc
        MOVI             R0, 65535   # 0x2bc0
        AND              R4, R1, R0, R0   # 0x2bc4
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x2bc8
        SHLI             R1, R1, 16   # 0x2bcc
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x2bd0
        SHRI             R5, R2, 16   # 0x2bd4
        OR               R7, R1, R5, R0   # 0x2bd8
        AND              R8, R2, R0, R0   # 0x2bdc
        LD_GLOBAL_IDX    R5, R7, R8, 0, 8   # 0x2be0
        SZ_GLOBAL_LD_U16 R1, R7, R8, 0, 12   # 0x2be4
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x2be8
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x2bec
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x2bf0
        ST_GLOBAL_IDX    R5, R3, R4, 0, 8   # 0x2bf4
        AND              R5, R2, R0, R0   # 0x2bf8
        ST_GLOBAL_IDX    R5, R7, R8, 0, 12   # 0x2bfc
        ST_GLOBAL_IDX    R1, R7, R8, 0, 8   # 0x2c00
        LD_GLOBAL_IDX    R5, R7, R8, 0, 0   # 0x2c04
        SZ_GLOBAL_LD_U16 R6, R7, R8, 0, 4   # 0x2c08
        ST_GLOBAL_IDX    R6, R3, R4, 0, 4   # 0x2c0c
        ST_GLOBAL_IDX    R5, R3, R4, 0, 0   # 0x2c10
        LD_LOCAL         R3, 164   # 0x2c14
        SHLI             R3, R3, 16   # 0x2c18
        SRAI             R3, R3, 16   # 0x2c1c
        MOVI48           R4, 4294967295   # 0x2c20
        SETP_LT_NP       P0, R0, R4, R3   # 0x2c26
        MOVI             R3, 0   # 0x2c2a
        ST_GLOBAL_IDX    R3, R7, R8, 0, 4   # 0x2c2e
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2c32
        ST_LOCAL         R9, 140   # 0x2c36
        C_MOV            R14, R13   # 0x2c3a
        C_MOV            R10, R14   # 0x2c3c
        BRA_PRED         4, L2c90   # 0x2c3e
        LD_LOCAL         R11, 164   # 0x2c42
L2c46:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2c46
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2c4a
        SHLI             R4, R4, 16   # 0x2c4e
        SHRI             R5, R3, 16   # 0x2c52
        C_OR             R4, R5   # 0x2c56
        C_AND            R3, R0   # 0x2c58
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x2c5a
        AND              R4, R11, R0, R0   # 0x2c5e
        SETP_EQ_NP       P0, R0, R3, R4   # 0x2c62
        BRA_PRED         0, L2ce0   # 0x2c66
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2c6a
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2c6e
        SHRI             R5, R4, 16   # 0x2c72
        SHLI             R6, R3, 16   # 0x2c76
        OR               R9, R6, R5, R0   # 0x2c7a
        C_AND            R3, R0   # 0x2c7e
        C_OR             R3, R4   # 0x2c80
        AND              R10, R4, R0, R0   # 0x2c82
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2c86
        BRA_PRED         4, L2c46   # 0x2c8a
        C_BRA            L2cd8   # 0x2c8e
L2c90:  LD_LOCAL         R11, 172   # 0x2c90
L2c94:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2c94
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2c98
        SHLI             R4, R4, 16   # 0x2c9c
        SHRI             R5, R3, 16   # 0x2ca0
        C_OR             R4, R5   # 0x2ca4
        C_AND            R3, R0   # 0x2ca6
        SZ_GLOBAL_LD_U8  R3, R4, R3, 0, 0   # 0x2ca8
        SETP_EQ_NP       P0, R0, R3, R11   # 0x2cac
        BRA_PRED         0, L2ce0   # 0x2cb0
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2cb4
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2cb8
        SHRI             R5, R4, 16   # 0x2cbc
        SHLI             R6, R3, 16   # 0x2cc0
        OR               R9, R6, R5, R0   # 0x2cc4
        C_AND            R3, R0   # 0x2cc8
        C_OR             R3, R4   # 0x2cca
        AND              R10, R4, R0, R0   # 0x2ccc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2cd0
        BRA_PRED         0, L2c94   # 0x2cd4
L2cd8:  MOVI             R9, 0   # 0x2cd8
        MOVI             R10, 0   # 0x2cdc
L2ce0:  SHLI             R2, R2, 16   # 0x2ce0
        SHRI             R3, R1, 16   # 0x2ce4
        SHLI             R4, R9, 16   # 0x2ce8
        AND              R5, R4, R10, R0   # 0x2cec
        ADD              R6, R4, R10, R0   # 0x2cf0
        C_OR             R4, R10   # 0x2cf4
        C_ANDN           R4, R6   # 0x2cf6
        C_OR             R4, R5   # 0x2cf8
        SHRI             R4, R4, 31   # 0x2cfa
        SHRI             R5, R9, 16   # 0x2cfe
        C_ADD            R4, R5   # 0x2d02
        C_OR             R4, R6   # 0x2d04
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2d06
        BRA_PRED         0, L2d2e   # 0x2d0a
        LD_LOCAL         R5, 140   # 0x2d0e
        LD_GLOBAL_IDX    R4, R5, R14, 0, 0   # 0x2d12
        LD_GLOBAL_IDX    R5, R5, R14, 0, 4   # 0x2d16
        SHLI             R5, R5, 16   # 0x2d1a
        SHRI             R6, R4, 16   # 0x2d1e
        OR               R9, R5, R6, R0   # 0x2d22
        MOVI             R5, 65535   # 0x2d26
        AND              R10, R4, R5, R0   # 0x2d2a
L2d2e:  OR               R11, R2, R3, R0   # 0x2d2e
        C_AND            R0, R1   # 0x2d32
        ST_LOCAL         R0, 96   # 0x2d34
        SHLI             R0, R9, 16   # 0x2d38
        AND              R1, R0, R10, R0   # 0x2d3c
        ADD              R2, R0, R10, R0   # 0x2d40
        C_OR             R0, R10   # 0x2d44
        C_ANDN           R0, R2   # 0x2d46
        C_OR             R0, R1   # 0x2d48
        SHRI             R0, R0, 31   # 0x2d4a
        SHRI             R1, R9, 16   # 0x2d4e
        C_ADD            R0, R1   # 0x2d52
        C_OR             R0, R2   # 0x2d54
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d56
        BRA_PRED         0, L2dc0   # 0x2d5a
        LD_LOCAL         R1, 140   # 0x2d5e
        LD_GLOBAL_IDX    R0, R1, R14, 0, 8   # 0x2d62
        C_MOV            R12, R14   # 0x2d66
        LD_GLOBAL_IDX    R1, R1, R14, 0, 12   # 0x2d68
        SHLI             R1, R1, 16   # 0x2d6c
        SHRI             R2, R0, 16   # 0x2d70
        C_OR             R1, R2   # 0x2d74
        MOVI             R13, 65535   # 0x2d76
        C_AND            R0, R13   # 0x2d7a
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x2d7c
        LD_LOCAL         R1, 160   # 0x2d80
L2d84:  AND              R2, R1, R13, R0   # 0x2d84
        C_MOV            R1, R6   # 0x2d88
        CALL             R14, 128095   # 0x2d8a
        MOVI             R15, 2   # 0x2d8e
        LD_GLOBAL        R15, R15, 24   # 0x2d92
        SRD              R3, 3   # 0x2d96
        C_ADD            R15, R3   # 0x2d98
        LD_GLOBAL_IDX    R0, R9, R10, 0, 4   # 0x2d9a
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2d9e
        SHRI             R2, R4, 16   # 0x2da2
        SHLI             R3, R0, 16   # 0x2da6
        OR               R9, R3, R2, R0   # 0x2daa
        C_AND            R0, R13   # 0x2dae
        C_OR             R0, R4   # 0x2db0
        AND              R10, R4, R13, R0   # 0x2db2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2db6
        BRA_PRED         0, L2d84   # 0x2dba
        C_BRA            L2dc6   # 0x2dbe
L2dc0:  C_MOV            R12, R14   # 0x2dc0
        LD_LOCAL         R1, 160   # 0x2dc2
L2dc6:  ST_LOCAL         R1, 160   # 0x2dc6
        LD_LOCAL         R5, 140   # 0x2dca
        C_MOV            R13, R12   # 0x2dce
        LD_GLOBAL_IDX    R1, R5, R13, 0, 0   # 0x2dd0
        LD_GLOBAL_IDX    R0, R5, R13, 0, 4   # 0x2dd4
        SHLI             R0, R0, 16   # 0x2dd8
        SHRI             R2, R1, 16   # 0x2ddc
        C_OR             R2, R0   # 0x2de0
        MOVI             R0, 65535   # 0x2de2
        C_AND            R1, R0   # 0x2de6
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2de8
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x2dec
        ST_GLOBAL_IDX    R4, R7, R8, 0, 12   # 0x2df0
        ST_GLOBAL_IDX    R3, R7, R8, 0, 8   # 0x2df4
        SHRI             R3, R11, 16   # 0x2df8
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x2dfc
        SHLI             R3, R11, 16   # 0x2e00
        LD_LOCAL         R4, 96   # 0x2e04
        C_OR             R3, R4   # 0x2e08
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2e0a
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2e0e
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x2e12
        ST_GLOBAL_IDX    R4, R7, R8, 0, 4   # 0x2e16
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2e1a
        SHRI             R3, R7, 16   # 0x2e1e
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x2e22
        SHLI             R3, R7, 16   # 0x2e26
        C_OR             R3, R8   # 0x2e2a
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2e2c
        C_MOV            R1, R5   # 0x2e30
        MOVI             R9, 1   # 0x2e32
        MOVI             R3, 0   # 0x2e36
L2e3a:  MOVI             R6, 0   # 0x2e3a
        MOVI             R2, 0   # 0x2e3e
        MOVI             R4, 0   # 0x2e42
        MOVI             R5, 0   # 0x2e46
        ST_LOCAL         R5, 96   # 0x2e4a
        ST_LOCAL         R5, 100   # 0x2e4e
        ST_LOCAL         R9, 112   # 0x2e52
L2e56:  ST_LOCAL         R6, 104   # 0x2e56
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2e5a
        BRA_PRED         0, L2e9a   # 0x2e5e
        MOVI             R5, 0   # 0x2e62
        C_MOV            R6, R1   # 0x2e66
        C_MOV            R7, R13   # 0x2e68
L2e6a:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x2e6a
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x2e6e
        AND              R6, R14, R0, R0   # 0x2e72
        C_OR             R6, R7   # 0x2e76
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2e78
        BRA_PRED         4, L2ea4   # 0x2e7c
        SHRI             R6, R7, 16   # 0x2e80
        SHLI             R14, R14, 16   # 0x2e84
        C_OR             R6, R14   # 0x2e88
        C_AND            R7, R0   # 0x2e8a
        C_ADDI           R5, 1   # 0x2e8c
        SETP_EQ_NP       P0, R0, R9, R5   # 0x2e8e
        BRA_PRED         4, L2e6a   # 0x2e92
        C_MOV            R8, R9   # 0x2e96
        C_BRA            L2eb0   # 0x2e98
L2e9a:  MOVI             R8, 0   # 0x2e9a
        C_MOV            R6, R1   # 0x2e9e
        C_MOV            R7, R13   # 0x2ea0
        C_BRA            L2eb0   # 0x2ea2
L2ea4:  MOVI             R6, 0   # 0x2ea4
        ADDI             R8, R5, 1   # 0x2ea8
        MOVI             R7, 0   # 0x2eac
L2eb0:  LD_LOCAL         R5, 104   # 0x2eb0
        C_ADDI           R5, 1   # 0x2eb4
        ST_LOCAL         R5, 108   # 0x2eb6
        C_MOV            R5, R1   # 0x2eba
        C_MOV            R14, R13   # 0x2ebc
        C_MOV            R1, R6   # 0x2ebe
        C_MOV            R13, R7   # 0x2ec0
L2ec2:  SETP_LT_NP       P0, R0, R3, R8   # 0x2ec2
        BRA_PRED         0, L2ef8   # 0x2ec6
        SHLI             R6, R1, 16   # 0x2eca
        AND              R7, R6, R13, R0   # 0x2ece
        ADD              R10, R6, R13, R0   # 0x2ed2
        C_OR             R6, R13   # 0x2ed6
        C_ANDN           R6, R10   # 0x2ed8
        C_OR             R6, R7   # 0x2eda
        SHRI             R6, R6, 31   # 0x2edc
        SHRI             R7, R1, 16   # 0x2ee0
        C_ADD            R6, R7   # 0x2ee4
        C_OR             R6, R10   # 0x2ee6
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2ee8
        BRA_PRED         0, L3052   # 0x2eec
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2ef0
        BRA_PRED         0, L3052   # 0x2ef4
L2ef8:  SETP_NE_NPI      P0, R0, R8, 0   # 0x2ef8
        BRA_PRED         4, L2fc6   # 0x2efc
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2f00
        BRA_PRED         0, L2fa2   # 0x2f04
        SHLI             R6, R1, 16   # 0x2f08
        AND              R7, R6, R13, R0   # 0x2f0c
        ADD              R10, R6, R13, R0   # 0x2f10
        C_OR             R6, R13   # 0x2f14
        C_ANDN           R6, R10   # 0x2f16
        C_OR             R6, R7   # 0x2f18
        SHRI             R6, R6, 31   # 0x2f1a
        SHRI             R7, R1, 16   # 0x2f1e
        C_ADD            R6, R7   # 0x2f22
        C_OR             R6, R10   # 0x2f24
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2f26
        BRA_PRED         4, L2fa2   # 0x2f2a
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x2f2e
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x2f32
        SHLI             R7, R7, 16   # 0x2f36
        SHRI             R10, R6, 16   # 0x2f3a
        C_OR             R7, R10   # 0x2f3e
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x2f40
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x2f44
        C_AND            R6, R0   # 0x2f48
        SZ_GLOBAL_LD_U8  R12, R7, R6, 0, 1   # 0x2f4a
        SZ_GLOBAL_ST_8   R12, R7, R6, 0, 0   # 0x2f4e
        SHLI             R11, R11, 16   # 0x2f52
        SHRI             R12, R10, 16   # 0x2f56
        C_OR             R11, R12   # 0x2f5a
        C_AND            R10, R0   # 0x2f5c
        SZ_GLOBAL_LD_U8  R12, R11, R10, 0, 1   # 0x2f5e
        SZ_GLOBAL_ST_8   R12, R11, R10, 0, 0   # 0x2f62
        SZ_GLOBAL_LD_U16 R6, R7, R6, 0, 2   # 0x2f66
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x2f6a
        SHLI             R7, R7, 16   # 0x2f6e
        SRAI             R7, R7, 16   # 0x2f72
        SHLI             R6, R6, 16   # 0x2f76
        SRAI             R6, R6, 16   # 0x2f7a
        SETP_LT_NP       P0, R0, R7, R6   # 0x2f7e
        BRA_PRED         4, L2fa2   # 0x2f82
        LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x2f86
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x2f8a
        SHLI             R7, R7, 16   # 0x2f8e
        SHRI             R10, R6, 16   # 0x2f92
        OR               R12, R7, R10, R0   # 0x2f96
        C_MOV            R7, R13   # 0x2f9a
        AND              R13, R6, R0, R0   # 0x2f9c
        C_BRA            L2fe4   # 0x2fa0
L2fa2:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x2fa2
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x2fa6
        SHLI             R7, R7, 16   # 0x2faa
        SHRI             R10, R6, 16   # 0x2fae
        OR               R11, R7, R10, R0   # 0x2fb2
        AND              R10, R6, R0, R0   # 0x2fb6
        ADDI             R8, R8, -1   # 0x2fba
        C_MOV            R12, R1   # 0x2fbe
        C_MOV            R6, R5   # 0x2fc0
        C_MOV            R7, R14   # 0x2fc2
        C_BRA            L2fee   # 0x2fc4
L2fc6:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x2fc6
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x2fca
        SHLI             R7, R7, 16   # 0x2fce
        SHRI             R8, R6, 16   # 0x2fd2
        OR               R12, R7, R8, R0   # 0x2fd6
        C_MOV            R7, R13   # 0x2fda
        AND              R13, R6, R0, R0   # 0x2fdc
        MOVI             R8, 0   # 0x2fe0
L2fe4:  ADDI             R9, R9, -1   # 0x2fe4
        C_MOV            R11, R5   # 0x2fe8
        C_MOV            R10, R14   # 0x2fea
        C_MOV            R6, R1   # 0x2fec
L2fee:  SHLI             R5, R2, 16   # 0x2fee
        AND              R14, R5, R4, R0   # 0x2ff2
        ADD              R1, R5, R4, R0   # 0x2ff6
        C_OR             R5, R4   # 0x2ffa
        C_ANDN           R5, R1   # 0x2ffc
        C_OR             R5, R14   # 0x2ffe
        SHRI             R5, R5, 31   # 0x3000
        SHRI             R14, R2, 16   # 0x3004
        C_ADD            R5, R14   # 0x3008
        C_OR             R1, R5   # 0x300a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x300c
        BRA_PRED         4, L301e   # 0x3010
        ST_LOCAL         R6, 96   # 0x3014
        ST_LOCAL         R7, 100   # 0x3018
        C_BRA            L3044   # 0x301c
L301e:  SHLI             R1, R6, 16   # 0x301e
        ADD              R5, R1, R7, R0   # 0x3022
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x3026
        OR               R14, R1, R7, R0   # 0x302a
        ANDN             R5, R14, R5, R0   # 0x302e
        C_AND            R1, R7   # 0x3032
        C_OR             R1, R5   # 0x3034
        SHRI             R1, R1, 31   # 0x3036
        SHRI             R5, R6, 16   # 0x303a
        C_ADD            R1, R5   # 0x303e
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x3040
L3044:  C_MOV            R5, R11   # 0x3044
        C_MOV            R14, R10   # 0x3046
        C_MOV            R1, R12   # 0x3048
        C_MOV            R2, R6   # 0x304a
        C_MOV            R4, R7   # 0x304c
        BRA              L2ec2   # 0x304e
L3052:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x3052
        LD_LOCAL         R9, 112   # 0x3056
        LD_LOCAL         R6, 108   # 0x305a
        BRA_PRED         4, L2e56   # 0x305e
        ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x3062
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x3066
        C_SHLI           R9, 1   # 0x306a
        LD_LOCAL         R1, 104   # 0x306c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3070
        LD_LOCAL         R4, 96   # 0x3074
        C_MOV            R1, R4   # 0x3078
        LD_LOCAL         R5, 100   # 0x307a
        C_MOV            R13, R5   # 0x307e
        BRA_PRED         0, L2e3a   # 0x3080
        LD_GLOBAL_IDX    R1, R4, R5, 0, 4   # 0x3084
        LD_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x3088
        MOVI             R7, 65535   # 0x308c
        AND              R2, R1, R7, R0   # 0x3090
        C_OR             R2, R0   # 0x3094
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3096
        BRA_PRED         0, L3106   # 0x309a
        SHRI             R2, R0, 16   # 0x309e
        SHLI             R1, R1, 16   # 0x30a2
        OR               R8, R1, R2, R0   # 0x30a6
        AND              R9, R0, R7, R0   # 0x30aa
        LD_GLOBAL_IDX    R0, R4, R5, 0, 8   # 0x30ae
        LD_GLOBAL_IDX    R1, R4, R5, 0, 12   # 0x30b2
        SHLI             R1, R1, 16   # 0x30b6
        SHRI             R2, R0, 16   # 0x30ba
        C_OR             R1, R2   # 0x30be
        C_AND            R0, R7   # 0x30c0
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x30c2
        LD_LOCAL         R1, 160   # 0x30c6
L30ca:  AND              R2, R1, R7, R0   # 0x30ca
        C_MOV            R1, R6   # 0x30ce
        CALL             R14, 127676   # 0x30d0
        MOVI             R15, 2   # 0x30d4
        LD_GLOBAL        R15, R15, 24   # 0x30d8
        SRD              R3, 3   # 0x30dc
        C_ADD            R15, R3   # 0x30de
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x30e0
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x30e4
        SHRI             R2, R4, 16   # 0x30e8
        SHLI             R3, R0, 16   # 0x30ec
        OR               R8, R3, R2, R0   # 0x30f0
        C_AND            R0, R7   # 0x30f4
        C_OR             R0, R4   # 0x30f6
        AND              R9, R4, R7, R0   # 0x30f8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x30fc
        BRA_PRED         0, L30ca   # 0x3100
        C_BRA            L310a   # 0x3104
L3106:  LD_LOCAL         R1, 160   # 0x3106
L310a:  LD_LOCAL         R14, 168   # 0x310a
        LD_LOCAL         R13, 196   # 0x310e
        LD_LOCAL         R12, 192   # 0x3112
        LD_LOCAL         R11, 188   # 0x3116
        LD_LOCAL         R10, 184   # 0x311a
        LD_LOCAL         R9, 180   # 0x311e
        LD_LOCAL         R8, 176   # 0x3122
        C_RET            224   # 0x3126
        MOVI             R15, 2   # 0x3128
        LD_GLOBAL        R15, R15, 24   # 0x312c
        SRD              R14, 3   # 0x3130
        C_ADD            R15, R14   # 0x3132
        MOVI             R0, 2   # 0x3134
        LD_GLOBAL        R1, R0, 44   # 0x3138
        ST_LOCAL         R1, 208   # 0x313c
        LD_GLOBAL        R1, R0, 40   # 0x3140
        ST_LOCAL         R1, 204   # 0x3144
        LD_GLOBAL        R1, R0, 48   # 0x3148
        LD_GLOBAL        R9, R0, 32   # 0x314c
        LD_GLOBAL        R0, R0, 36   # 0x3150
        MOVI             R2, 36   # 0x3154
        C_ADDI           R2, 4   # 0x3158
        MOVI             R8, 36   # 0x315a
        MOVI             R3, 102   # 0x315e
        SZ_GLOBAL_ST_16  R3, R15, R2, 0, 0   # 0x3162
        MOVI             R2, 2000   # 0x3166
        SRD              R11, 0   # 0x316a
        MADLO            R3, R11, R2, R0   # 0x316c
        ADDI             R2, R3, 1332   # 0x3170
        SHLI             R0, R9, 16   # 0x3174
        ADD              R4, R0, R2, R0   # 0x3178
        OR               R5, R0, R2, R0   # 0x317c
        C_ANDN           R5, R4   # 0x3180
        C_AND            R2, R0   # 0x3182
        OR               R10, R2, R5, R0   # 0x3184
        ADD              R5, R0, R3, R0   # 0x3188
        OR               R6, R0, R3, R0   # 0x318c
        C_ANDN           R6, R5   # 0x3190
        AND              R7, R0, R3, R0   # 0x3192
        C_OR             R6, R7   # 0x3196
        ADDI             R7, R8, 2   # 0x3198
        MOVI             R12, 36   # 0x319c
        MOVI             R8, 0   # 0x31a0
        SZ_GLOBAL_ST_16  R8, R15, R7, 0, 0   # 0x31a4
        MOVI             R7, 7   # 0x31a8
        ST_GLOBAL        R7, R15, 84   # 0x31ac
        ST_GLOBAL        R1, R15, 80   # 0x31b0
        ST_GLOBAL        R5, R15, 52   # 0x31b4
        ST_GLOBAL        R5, R15, 44   # 0x31b8
        ST_GLOBAL        R4, R15, 68   # 0x31bc
        ADDI             R2, R3, 666   # 0x31c0
        ADD              R1, R0, R2, R0   # 0x31c4
        OR               R4, R0, R2, R0   # 0x31c8
        C_MOV            R7, R2   # 0x31cc
        ST_LOCAL         R7, 212   # 0x31ce
        C_ANDN           R4, R1   # 0x31d2
        ST_GLOBAL        R1, R15, 60   # 0x31d4
        SHRI             R1, R6, 31   # 0x31d8
        C_MOV            R2, R9   # 0x31dc
        ST_LOCAL         R2, 216   # 0x31de
        SHRI             R5, R2, 16   # 0x31e2
        C_ADD            R1, R5   # 0x31e6
        ST_GLOBAL        R1, R15, 56   # 0x31e8
        ST_GLOBAL        R1, R15, 48   # 0x31ec
        SHRI             R1, R10, 31   # 0x31f0
        C_ADD            R1, R5   # 0x31f4
        ST_GLOBAL        R1, R15, 72   # 0x31f6
        C_AND            R0, R7   # 0x31fa
        C_OR             R0, R4   # 0x31fc
        SHRI             R0, R0, 31   # 0x31fe
        C_ADD            R0, R5   # 0x3202
        ST_GLOBAL        R0, R15, 64   # 0x3204
        C_MOV            R4, R11   # 0x3208
        ST_LOCAL         R4, 200   # 0x320a
        SZ_GLOBAL_ST_16  R4, R15, R12, 0, 0   # 0x320e
        MOVI             R0, 666   # 0x3212
        ST_GLOBAL        R0, R15, 76   # 0x3216
        MOVI             R1, 666   # 0x321a
        CALL             R14, 124655   # 0x321e
        MOVI             R15, 2   # 0x3222
        LD_GLOBAL        R15, R15, 24   # 0x3226
        SRD              R3, 3   # 0x322a
        C_ADD            R15, R3   # 0x322c
        SHLI             R0, R1, 16   # 0x322e
        ADD              R3, R0, R2, R0   # 0x3232
        OR               R4, R0, R2, R0   # 0x3236
        C_ANDN           R4, R3   # 0x323a
        ST_GLOBAL        R3, R15, 92   # 0x323c
        C_AND            R0, R2   # 0x3240
        C_OR             R0, R4   # 0x3242
        SHRI             R0, R0, 31   # 0x3244
        SHRI             R1, R1, 16   # 0x3248
        C_ADD            R0, R1   # 0x324c
        ST_GLOBAL        R0, R15, 96   # 0x324e
        LD_LOCAL         R0, 200   # 0x3252
        SHLI             R0, R0, 16   # 0x3256
        SRAI             R4, R0, 16   # 0x325a
        MOVI             R0, 36   # 0x325e
        ADDI             R6, R0, 64   # 0x3262
        MOVI             R1, 666   # 0x3266
        LD_LOCAL         R2, 216   # 0x326a
        LD_LOCAL         R3, 212   # 0x326e
        C_MOV            R5, R15   # 0x3272
        CALL             R14, 125585   # 0x3274
        MOVI             R15, 2   # 0x3278
        LD_GLOBAL        R15, R15, 24   # 0x327c
        SRD              R3, 3   # 0x3280
        C_ADD            R15, R3   # 0x3282
        MOVI             R0, 36   # 0x3284
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3288
        MOVI             R1, 65535   # 0x328c
        LD_GLOBAL        R0, R15, 68   # 0x3290
        AND              R4, R0, R1, R0   # 0x3294
        SHRI             R0, R0, 16   # 0x3298
        LD_GLOBAL        R1, R15, 72   # 0x329c
        SHLI             R1, R1, 16   # 0x32a0
        OR               R3, R1, R0, R0   # 0x32a4
        LD_GLOBAL        R1, R15, 76   # 0x32a8
        CALL             R14, 125879   # 0x32ac
        MOVI             R15, 2   # 0x32b0
        LD_GLOBAL        R15, R15, 24   # 0x32b4
        SRD              R3, 3   # 0x32b8
        C_ADD            R15, R3   # 0x32ba
        MOVI             R5, 0   # 0x32bc
        ST_GLOBAL        R5, R15, 136   # 0x32c0
        ST_GLOBAL        R5, R15, 132   # 0x32c4
        LD_GLOBAL        R0, R15, 80   # 0x32c8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x32cc
        MOVI             R2, 0   # 0x32d0
        MOVI             R0, 0   # 0x32d4
        MOVI             R1, 0   # 0x32d8
        BRA_PRED         0, L3412   # 0x32dc
        MOVI             R8, 1   # 0x32e0
        C_MOV            R1, R15   # 0x32e4
        MOVI             R2, 36   # 0x32e6
        MOVI             R3, 1   # 0x32ea
        CALL             R14, 129075   # 0x32ee
        MOVI             R15, 2   # 0x32f2
        LD_GLOBAL        R15, R15, 24   # 0x32f6
        SRD              R3, 3   # 0x32fa
        C_ADD            R15, R3   # 0x32fc
        MOVI             R11, 65535   # 0x32fe
        C_AND            R1, R11   # 0x3302
        MOVI             R10, 36   # 0x3304
        ADDI             R9, R10, 96   # 0x3308
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x330c
        CALL             R14, 128861   # 0x3310
        MOVI             R15, 2   # 0x3314
        LD_GLOBAL        R15, R15, 24   # 0x3318
        SRD              R3, 3   # 0x331c
        C_ADD            R15, R3   # 0x331e
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3320
        C_MOV            R1, R15   # 0x3324
        MOVI             R2, 36   # 0x3326
        MOVI             R3, 65535   # 0x332a
        CALL             R14, 129043   # 0x332e
        MOVI             R15, 2   # 0x3332
        LD_GLOBAL        R15, R15, 24   # 0x3336
        SRD              R3, 3   # 0x333a
        C_ADD            R15, R3   # 0x333c
        C_AND            R1, R11   # 0x333e
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3340
        CALL             R14, 128835   # 0x3344
        MOVI             R15, 2   # 0x3348
        LD_GLOBAL        R15, R15, 24   # 0x334c
        SRD              R3, 3   # 0x3350
        C_ADD            R15, R3   # 0x3352
        C_MOV            R0, R1   # 0x3354
        ADDI             R1, R10, 98   # 0x3356
        SZ_GLOBAL_ST_16  R0, R15, R1, 0, 0   # 0x335a
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x335e
        LD_GLOBAL        R1, R15, 80   # 0x3362
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x3366
        C_MOV            R1, R0   # 0x336a
        BRA_PRED         0, L33fe   # 0x336c
        MOVI             R0, 36   # 0x3370
        MOVI             R9, 65535   # 0x3374
        ADDI             R10, R0, 96   # 0x3378
L337c:  C_MOV            R1, R15   # 0x337c
        MOVI             R2, 36   # 0x337e
        MOVI             R3, 1   # 0x3382
        CALL             R14, 128999   # 0x3386
        MOVI             R15, 2   # 0x338a
        LD_GLOBAL        R15, R15, 24   # 0x338e
        SRD              R3, 3   # 0x3392
        C_ADD            R15, R3   # 0x3394
        C_AND            R1, R9   # 0x3396
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x3398
        CALL             R14, 128791   # 0x339c
        MOVI             R15, 2   # 0x33a0
        LD_GLOBAL        R15, R15, 24   # 0x33a4
        SRD              R3, 3   # 0x33a8
        C_ADD            R15, R3   # 0x33aa
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x33ac
        C_MOV            R1, R15   # 0x33b0
        MOVI             R2, 36   # 0x33b2
        MOVI             R3, 65535   # 0x33b6
        CALL             R14, 128973   # 0x33ba
        MOVI             R15, 2   # 0x33be
        LD_GLOBAL        R15, R15, 24   # 0x33c2
        SRD              R3, 3   # 0x33c6
        C_ADD            R15, R3   # 0x33c8
        C_AND            R1, R9   # 0x33ca
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x33cc
        CALL             R14, 128765   # 0x33d0
        MOVI             R15, 2   # 0x33d4
        LD_GLOBAL        R15, R15, 24   # 0x33d8
        SRD              R3, 3   # 0x33dc
        C_ADD            R15, R3   # 0x33de
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x33e0
        C_ADDI           R8, 1   # 0x33e4
        LD_GLOBAL        R0, R15, 80   # 0x33e6
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x33ea
        BRA_PRED         0, L337c   # 0x33ee
        MOVI             R0, 36   # 0x33f2
        ADDI             R0, R0, 98   # 0x33f6
        SZ_GLOBAL_LD_U16 R0, R15, R0, 0, 0   # 0x33fa
L33fe:  MOVI             R2, 36   # 0x33fe
        ADDI             R3, R2, 102   # 0x3402
        SZ_GLOBAL_LD_U16 R5, R15, R3, 0, 0   # 0x3406
        ADDI             R2, R2, 100   # 0x340a
        SZ_GLOBAL_LD_U16 R2, R15, R2, 0, 0   # 0x340e
L3412:  LD_LOCAL         R4, 200   # 0x3412
        C_SHLI           R4, 3   # 0x3416
        LD_LOCAL         R3, 208   # 0x3418
        C_ADD            R3, R4   # 0x341c
        LD_LOCAL         R4, 204   # 0x341e
        SZ_GLOBAL_ST_16  R1, R4, R3, 0, 0   # 0x3422
        ADDI             R1, R3, 2   # 0x3426
        SZ_GLOBAL_ST_16  R0, R4, R1, 0, 0   # 0x342a
        ADDI             R0, R3, 4   # 0x342e
        SZ_GLOBAL_ST_16  R2, R4, R0, 0, 0   # 0x3432
        ADDI             R0, R3, 6   # 0x3436
        SZ_GLOBAL_ST_16  R5, R4, R0, 0, 0   # 0x343a
        C_EXIT           0   # 0x343e

# coremark-derived-pl: test/coremark-derived -DCCV_SEED_PER_LANE, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base
# (0x1000: function pointers are absolute); the kernel's entry is 0x317c.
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
        BRA_PRED         0, L049e   # 0x00f6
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
        BRA_PRED         4, L038e   # 0x0122
        BRA              L04a2   # 0x0126
L012a:  ST_LOCAL         R10, 44   # 0x012a
        MOVI             R1, 0   # 0x012e
        ANDI             R0, R0, -2   # 0x0132
        ST_LOCAL         R0, 24   # 0x0136
        ST_LOCAL         R8, 28   # 0x013a
        C_BRA            L0152   # 0x013e
L0140:  C_MOV            R4, R11   # 0x0140
        C_MOV            R12, R9   # 0x0142
L0144:  C_ADDI           R1, 2   # 0x0144
        LD_LOCAL         R0, 24   # 0x0146
        SETP_EQ_NP       P0, R0, R0, R1   # 0x014a
        BRA_PRED         0, L037e   # 0x014e
L0152:  ADDI             R9, R12, 16   # 0x0152
        AND              R11, R5, R9, R0   # 0x0156
        ADD              R2, R5, R9, R0   # 0x015a
        OR               R10, R5, R9, R0   # 0x015e
        C_ANDN           R10, R2   # 0x0162
        C_OR             R10, R11   # 0x0164
        SHRI             R10, R10, 31   # 0x0166
        LD_LOCAL         R0, 12   # 0x016a
        SETP_EQ_NP       P0, R0, R10, R0   # 0x016e
        C_ADD            R10, R6   # 0x0172
        SETP_LT_U_NP     P1, R0, R2, R15   # 0x0174
        SETP_LT_U_NP     P2, R0, R10, R8   # 0x0178
        BRA_PRED         2, L0186   # 0x017c
        PAND             P0, 0, 1   # 0x0180
        BRA_PRED         4, L01d6   # 0x0182
L0186:  LD_LOCAL         R0, 16   # 0x0186
        LD_LOCAL         R2, 20   # 0x018a
        C_ADD            R2, R0   # 0x018e
        ADD              R10, R5, R2, R0   # 0x0190
        OR               R11, R5, R2, R0   # 0x0194
        C_ANDN           R11, R10   # 0x0198
        C_AND            R2, R5   # 0x019a
        C_OR             R2, R11   # 0x019c
        ADDI             R11, R4, 4   # 0x019e
        ADD              R0, R5, R11, R0   # 0x01a2
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x01a6
        OR               R10, R5, R11, R0   # 0x01aa
        ANDN             R0, R10, R0, R0   # 0x01ae
        AND              R10, R5, R11, R0   # 0x01b2
        C_OR             R0, R10   # 0x01b6
        SHRI             R0, R0, 31   # 0x01b8
        SHRI             R2, R2, 31   # 0x01bc
        SETP_EQ_NP       P1, R0, R0, R2   # 0x01c0
        C_ADD            R0, R6   # 0x01c4
        C_ADD            R2, R6   # 0x01c6
        SETP_LT_U_NP     P2, R0, R0, R2   # 0x01c8
        BRA_PRED         2, L01dc   # 0x01cc
        PAND             P0, 1, 0   # 0x01d0
        BRA_PRED         0, L01dc   # 0x01d2
L01d6:  C_MOV            R11, R4   # 0x01d6
        C_MOV            R9, R12   # 0x01d8
        C_BRA            L0266   # 0x01da
L01dc:  LD_LOCAL         R0, 32   # 0x01dc
        C_XOR            R0, R1   # 0x01e0
        C_SHLI           R0, 3   # 0x01e2
        ANDI             R0, R0, 120   # 0x01e4
        ANDI             R2, R1, 6   # 0x01e8
        C_OR             R0, R2   # 0x01ec
        MULI             R0, R0, 257   # 0x01ee
        SHLI             R2, R13, 16   # 0x01f2
        AND              R10, R2, R3, R0   # 0x01f6
        ADD              R8, R2, R3, R0   # 0x01fa
        C_OR             R2, R3   # 0x01fe
        C_ANDN           R2, R8   # 0x0200
        C_OR             R2, R10   # 0x0202
        SHRI             R2, R2, 31   # 0x0204
        SHRI             R3, R13, 16   # 0x0208
        C_ADD            R2, R3   # 0x020c
        ST_GLOBAL_IDX    R8, R14, R12, 0, 0   # 0x020e
        ST_GLOBAL_IDX    R2, R14, R12, 0, 4   # 0x0212
        ADD              R2, R5, R12, R0   # 0x0216
        OR               R3, R5, R12, R0   # 0x021a
        C_ANDN           R3, R2   # 0x021e
        AND              R8, R5, R12, R0   # 0x0220
        C_OR             R3, R8   # 0x0224
        SHRI             R3, R3, 31   # 0x0226
        C_ADD            R3, R6   # 0x022a
        ST_GLOBAL_IDX    R3, R14, R7, 0, 4   # 0x022c
        ST_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x0230
        ADD              R2, R5, R4, R0   # 0x0234
        OR               R3, R5, R4, R0   # 0x0238
        C_ANDN           R3, R2   # 0x023c
        AND              R8, R5, R4, R0   # 0x023e
        C_OR             R3, R8   # 0x0242
        LD_LOCAL         R8, 28   # 0x0244
        SHRI             R3, R3, 31   # 0x0248
        C_ADD            R3, R6   # 0x024c
        ST_GLOBAL_IDX    R3, R14, R12, 0, 12   # 0x024e
        ST_GLOBAL_IDX    R2, R14, R12, 0, 8   # 0x0252
        MOVI             R2, 32767   # 0x0256
        SZ_GLOBAL_ST_16  R2, R14, R4, 0, 2   # 0x025a
        SZ_GLOBAL_ST_16  R0, R14, R4, 0, 0   # 0x025e
        C_MOV            R13, R14   # 0x0262
        C_MOV            R3, R12   # 0x0264
L0266:  ADDI             R12, R9, 16   # 0x0266
        AND              R0, R5, R12, R0   # 0x026a
        ADD              R2, R5, R12, R0   # 0x026e
        OR               R4, R5, R12, R0   # 0x0272
        C_ANDN           R4, R2   # 0x0276
        C_OR             R0, R4   # 0x0278
        SHRI             R0, R0, 31   # 0x027a
        LD_LOCAL         R4, 12   # 0x027e
        SETP_EQ_NP       P0, R0, R0, R4   # 0x0282
        C_ADD            R0, R6   # 0x0286
        SETP_LT_U_NP     P1, R0, R2, R15   # 0x0288
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x028c
        BRA_PRED         2, L029a   # 0x0290
        PAND             P0, 0, 1   # 0x0294
        BRA_PRED         4, L0140   # 0x0296
L029a:  LD_LOCAL         R0, 16   # 0x029a
        LD_LOCAL         R2, 20   # 0x029e
        C_ADD            R0, R2   # 0x02a2
        ADD              R2, R5, R0, R0   # 0x02a4
        OR               R4, R5, R0, R0   # 0x02a8
        C_ANDN           R4, R2   # 0x02ac
        C_AND            R0, R5   # 0x02ae
        C_OR             R0, R4   # 0x02b0
        ADDI             R4, R11, 4   # 0x02b2
        ADD              R8, R5, R4, R0   # 0x02b6
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x02ba
        OR               R2, R5, R4, R0   # 0x02be
        C_ANDN           R2, R8   # 0x02c2
        AND              R8, R5, R4, R0   # 0x02c4
        C_OR             R2, R8   # 0x02c8
        SHRI             R2, R2, 31   # 0x02ca
        SHRI             R0, R0, 31   # 0x02ce
        SETP_EQ_NP       P1, R0, R2, R0   # 0x02d2
        C_ADD            R2, R6   # 0x02d6
        C_ADD            R0, R6   # 0x02d8
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x02da
        BRA_PRED         2, L02ee   # 0x02de
        PAND             P0, 1, 0   # 0x02e2
        BRA_PRED         0, L02ee   # 0x02e4
        C_MOV            R4, R11   # 0x02e8
        C_MOV            R12, R9   # 0x02ea
        C_BRA            L0376   # 0x02ec
L02ee:  ORI              R0, R1, 1   # 0x02ee
        LD_LOCAL         R2, 32   # 0x02f2
        C_XOR            R2, R0   # 0x02f6
        C_SHLI           R2, 3   # 0x02f8
        ANDI             R2, R2, 120   # 0x02fa
        C_ANDI           R0, 7   # 0x02fe
        C_OR             R0, R2   # 0x0300
        MULI             R0, R0, 257   # 0x0302
        SHLI             R2, R13, 16   # 0x0306
        AND              R8, R2, R3, R0   # 0x030a
        ADD              R10, R2, R3, R0   # 0x030e
        C_OR             R2, R3   # 0x0312
        C_ANDN           R2, R10   # 0x0314
        C_OR             R2, R8   # 0x0316
        SHRI             R2, R2, 31   # 0x0318
        SHRI             R3, R13, 16   # 0x031c
        C_ADD            R2, R3   # 0x0320
        ST_GLOBAL_IDX    R10, R14, R9, 0, 0   # 0x0322
        ST_GLOBAL_IDX    R2, R14, R9, 0, 4   # 0x0326
        ADD              R2, R5, R9, R0   # 0x032a
        OR               R3, R5, R9, R0   # 0x032e
        C_ANDN           R3, R2   # 0x0332
        AND              R8, R5, R9, R0   # 0x0334
        C_OR             R3, R8   # 0x0338
        SHRI             R3, R3, 31   # 0x033a
        C_ADD            R3, R6   # 0x033e
        ST_GLOBAL_IDX    R3, R14, R7, 0, 4   # 0x0340
        ST_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x0344
        ADD              R2, R5, R11, R0   # 0x0348
        OR               R3, R5, R11, R0   # 0x034c
        C_ANDN           R3, R2   # 0x0350
        AND              R8, R5, R11, R0   # 0x0352
        C_OR             R3, R8   # 0x0356
        SHRI             R3, R3, 31   # 0x0358
        C_ADD            R3, R6   # 0x035c
        ST_GLOBAL_IDX    R3, R14, R9, 0, 12   # 0x035e
        ST_GLOBAL_IDX    R2, R14, R9, 0, 8   # 0x0362
        MOVI             R2, 32767   # 0x0366
        SZ_GLOBAL_ST_16  R2, R14, R11, 0, 2   # 0x036a
        SZ_GLOBAL_ST_16  R0, R14, R11, 0, 0   # 0x036e
        C_MOV            R13, R14   # 0x0372
        C_MOV            R3, R9   # 0x0374
L0376:  LD_LOCAL         R8, 28   # 0x0376
        BRA              L0144   # 0x037a
L037e:  C_MOV            R2, R13   # 0x037e
        C_MOV            R9, R3   # 0x0380
        LD_LOCAL         R10, 44   # 0x0382
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0386
        BRA_PRED         0, L04a2   # 0x038a
L038e:  LD_LOCAL         R0, 16   # 0x038e
        LD_LOCAL         R2, 20   # 0x0392
        C_ADD            R2, R0   # 0x0396
        ADD              R9, R5, R2, R0   # 0x0398
        OR               R10, R5, R2, R0   # 0x039c
        C_ANDN           R10, R9   # 0x03a0
        C_AND            R2, R5   # 0x03a2
        C_OR             R2, R10   # 0x03a4
        ADDI             R10, R4, 4   # 0x03a6
        ADD              R11, R5, R10, R0   # 0x03aa
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x03ae
        ST_PRED_LOCAL    1, 48   # 0x03b2
        OR               R9, R5, R10, R0   # 0x03b6
        C_ANDN           R9, R11   # 0x03ba
        C_AND            R10, R5   # 0x03bc
        C_OR             R9, R10   # 0x03be
        SHRI             R9, R9, 31   # 0x03c0
        SHRI             R2, R2, 31   # 0x03c4
        SETP_EQ_NP       P0, R0, R9, R2   # 0x03c8
        ST_PRED_LOCAL    1, 52   # 0x03cc
        C_ADD            R9, R6   # 0x03d0
        C_ADD            R2, R6   # 0x03d2
        SETP_LT_U_NP     P2, R0, R9, R2   # 0x03d4
        ADDI             R2, R12, 16   # 0x03d8
        ADD              R9, R5, R2, R0   # 0x03dc
        SETP_LE_U_NP     P0, R0, R15, R9   # 0x03e0
        OR               R15, R5, R2, R0   # 0x03e4
        C_ANDN           R15, R9   # 0x03e8
        C_AND            R2, R5   # 0x03ea
        C_OR             R2, R15   # 0x03ec
        SHRI             R2, R2, 31   # 0x03ee
        LD_LOCAL         R0, 12   # 0x03f2
        SETP_NE_NP       P1, R0, R2, R0   # 0x03f6
        POR              P0, 1, 0   # 0x03fa
        C_ADD            R2, R6   # 0x03fc
        SETP_LE_U_NP     P1, R0, R8, R2   # 0x03fe
        PAND             P0, 1, 0   # 0x0402
        BRA_PRED         0, L049e   # 0x0404
        LD_PRED_LOCAL    1, 48   # 0x0408
        LD_PRED_LOCAL    2, 48   # 0x040c
        PAND             P0, 1, 0   # 0x0410
        POR              P0, 2, 0   # 0x0412
        BRA_PRED         4, L049e   # 0x0414
        SHLI             R0, R13, 16   # 0x0418
        AND              R2, R0, R3, R0   # 0x041c
        ADD              R15, R0, R3, R0   # 0x0420
        C_OR             R0, R3   # 0x0424
        C_ANDN           R0, R15   # 0x0426
        C_OR             R0, R2   # 0x0428
        SHRI             R0, R0, 31   # 0x042a
        SHRI             R2, R13, 16   # 0x042e
        C_ADD            R0, R2   # 0x0432
        ST_GLOBAL_IDX    R15, R14, R12, 0, 0   # 0x0434
        ST_GLOBAL_IDX    R0, R14, R12, 0, 4   # 0x0438
        ADD              R0, R5, R12, R0   # 0x043c
        OR               R2, R5, R12, R0   # 0x0440
        C_ANDN           R2, R0   # 0x0444
        AND              R3, R5, R12, R0   # 0x0446
        C_OR             R2, R3   # 0x044a
        SHRI             R2, R2, 31   # 0x044c
        C_ADD            R2, R6   # 0x0450
        ST_GLOBAL_IDX    R2, R14, R7, 0, 4   # 0x0452
        ST_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x0456
        ADD              R0, R5, R4, R0   # 0x045a
        OR               R2, R5, R4, R0   # 0x045e
        C_ANDN           R2, R0   # 0x0462
        AND              R3, R5, R4, R0   # 0x0464
        C_OR             R2, R3   # 0x0468
        SHRI             R2, R2, 31   # 0x046a
        C_ADD            R2, R6   # 0x046e
        ST_GLOBAL_IDX    R2, R14, R12, 0, 12   # 0x0470
        ST_GLOBAL_IDX    R0, R14, R12, 0, 8   # 0x0474
        MOVI             R0, 32767   # 0x0478
        SZ_GLOBAL_ST_16  R0, R14, R4, 0, 2   # 0x047c
        LD_LOCAL         R0, 32   # 0x0480
        C_XOR            R0, R1   # 0x0484
        C_SHLI           R0, 3   # 0x0486
        ANDI             R0, R0, 120   # 0x0488
        C_ANDI           R1, 7   # 0x048c
        C_OR             R0, R1   # 0x048e
        MULI             R0, R0, 257   # 0x0490
        SZ_GLOBAL_ST_16  R0, R14, R4, 0, 0   # 0x0494
        C_MOV            R2, R14   # 0x0498
        C_MOV            R9, R12   # 0x049a
        C_BRA            L04a2   # 0x049c
L049e:  C_MOV            R2, R13   # 0x049e
        C_MOV            R9, R3   # 0x04a0
L04a2:  LD_GLOBAL_IDX    R1, R2, R9, 0, 4   # 0x04a2
        LD_GLOBAL_IDX    R0, R2, R9, 0, 0   # 0x04a6
        MOVI             R5, 65535   # 0x04aa
        AND              R3, R1, R5, R0   # 0x04ae
        C_OR             R3, R0   # 0x04b2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x04b4
        LD_LOCAL         R11, 32   # 0x04b8
        BRA_PRED         0, L054a   # 0x04bc
        SHRI             R3, R0, 16   # 0x04c0
        SHLI             R1, R1, 16   # 0x04c4
        OR               R8, R1, R3, R0   # 0x04c8
        AND              R10, R0, R5, R0   # 0x04cc
        MOVI48           R0, 3435973837   # 0x04d0
        LD_LOCAL         R1, 40   # 0x04d6
        MUL_HI_U         R0, R1, R0, R0   # 0x04da
        MOVI             R4, 1   # 0x04de
        C_SHRI           R0, 2   # 0x04e2
        MOVI             R1, 16383   # 0x04e4
        C_BRA            L052a   # 0x04e8
L04ea:  LD_GLOBAL_IDX    R8, R2, R9, 0, 8   # 0x04ea
        LD_GLOBAL_IDX    R2, R2, R9, 0, 12   # 0x04ee
        SHLI             R2, R2, 16   # 0x04f2
        SHRI             R9, R8, 16   # 0x04f6
        C_OR             R2, R9   # 0x04fa
        C_AND            R8, R5   # 0x04fc
        SZ_GLOBAL_ST_16  R4, R2, R8, 0, 2   # 0x04fe
        LD_GLOBAL_IDX    R2, R6, R3, 0, 4   # 0x0502
        LD_GLOBAL_IDX    R4, R6, R3, 0, 0   # 0x0506
        SHRI             R8, R4, 16   # 0x050a
        SHLI             R9, R2, 16   # 0x050e
        C_OR             R8, R9   # 0x0512
        C_AND            R2, R5   # 0x0514
        C_OR             R2, R4   # 0x0516
        AND              R10, R4, R5, R0   # 0x0518
        SETP_NE_NPI      P0, R0, R2, 0   # 0x051c
        C_MOV            R2, R6   # 0x0520
        C_MOV            R9, R3   # 0x0522
        C_MOV            R4, R15   # 0x0524
        BRA_PRED         4, L054a   # 0x0526
L052a:  C_MOV            R3, R10   # 0x052a
        C_MOV            R6, R8   # 0x052c
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x052e
        ADDI             R15, R4, 1   # 0x0532
        BRA_PRED         0, L04ea   # 0x0536
        C_XOR            R4, R11   # 0x053a
        C_AND            R4, R1   # 0x053c
        SHLI             R8, R15, 8   # 0x053e
        ANDI             R8, R8, 1792   # 0x0542
        C_OR             R4, R8   # 0x0546
        C_BRA            L04ea   # 0x0548
L054a:  MOVI             R10, 1   # 0x054a
        MOVI             R6, 0   # 0x054e
        C_BRA            L0576   # 0x0552
L0554:  ST_GLOBAL_IDX    R6, R4, R1, 0, 4   # 0x0554
        ST_GLOBAL_IDX    R6, R4, R1, 0, 0   # 0x0558
        C_SHLI           R10, 1   # 0x055c
        LD_LOCAL         R0, 20   # 0x055e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0562
        LD_LOCAL         R1, 12   # 0x0566
        C_MOV            R14, R1   # 0x056a
        LD_LOCAL         R2, 16   # 0x056c
        C_MOV            R7, R2   # 0x0570
        BRA_PRED         4, L07a0   # 0x0572
L0576:  MOVI             R2, 0   # 0x0576
        MOVI             R4, 0   # 0x057a
        MOVI             R1, 0   # 0x057e
        MOVI             R0, 0   # 0x0582
        ST_LOCAL         R0, 12   # 0x0586
        ST_LOCAL         R0, 16   # 0x058a
        ST_LOCAL         R10, 28   # 0x058e
        C_BRA            L05a4   # 0x0592
L0594:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0594
        LD_LOCAL         R10, 28   # 0x0598
        LD_LOCAL         R2, 24   # 0x059c
        BRA_PRED         0, L0554   # 0x05a0
L05a4:  ST_LOCAL         R2, 20   # 0x05a4
        SETP_LT_NPI      P0, R0, R10, 1   # 0x05a8
        BRA_PRED         0, L05ea   # 0x05ac
        MOVI             R0, 0   # 0x05b0
        C_MOV            R3, R14   # 0x05b4
        C_MOV            R15, R7   # 0x05b6
L05b8:  LD_GLOBAL_IDX    R8, R3, R15, 0, 4   # 0x05b8
        LD_GLOBAL_IDX    R2, R3, R15, 0, 0   # 0x05bc
        AND              R3, R8, R5, R0   # 0x05c0
        C_OR             R3, R2   # 0x05c4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x05c6
        BRA_PRED         4, L05f4   # 0x05ca
        SHRI             R3, R2, 16   # 0x05ce
        SHLI             R15, R8, 16   # 0x05d2
        C_OR             R3, R15   # 0x05d6
        AND              R15, R2, R5, R0   # 0x05d8
        C_ADDI           R0, 1   # 0x05dc
        SETP_EQ_NP       P0, R0, R10, R0   # 0x05de
        BRA_PRED         4, L05b8   # 0x05e2
        C_MOV            R9, R10   # 0x05e6
        C_BRA            L0600   # 0x05e8
L05ea:  MOVI             R9, 0   # 0x05ea
        C_MOV            R3, R14   # 0x05ee
        C_MOV            R15, R7   # 0x05f0
        C_BRA            L0600   # 0x05f2
L05f4:  MOVI             R3, 0   # 0x05f4
        ADDI             R9, R0, 1   # 0x05f8
        MOVI             R15, 0   # 0x05fc
L0600:  LD_LOCAL         R0, 20   # 0x0600
        C_ADDI           R0, 1   # 0x0604
        ST_LOCAL         R0, 24   # 0x0606
        C_MOV            R2, R14   # 0x060a
        C_MOV            R0, R7   # 0x060c
        C_MOV            R14, R3   # 0x060e
        C_MOV            R7, R15   # 0x0610
        C_BRA            L0628   # 0x0612
L0614:  ST_LOCAL         R15, 12   # 0x0614
        ST_LOCAL         R8, 16   # 0x0618
L061c:  C_MOV            R2, R12   # 0x061c
        C_MOV            R0, R11   # 0x061e
        C_MOV            R14, R13   # 0x0620
        C_MOV            R7, R3   # 0x0622
        C_MOV            R4, R15   # 0x0624
        C_MOV            R1, R8   # 0x0626
L0628:  SETP_LT_NP       P0, R0, R6, R9   # 0x0628
        BRA_PRED         0, L065e   # 0x062c
        SHLI             R3, R14, 16   # 0x0630
        AND              R15, R3, R7, R0   # 0x0634
        ADD              R8, R3, R7, R0   # 0x0638
        C_OR             R3, R7   # 0x063c
        C_ANDN           R3, R8   # 0x063e
        C_OR             R3, R15   # 0x0640
        SHRI             R3, R3, 31   # 0x0642
        SHRI             R15, R14, 16   # 0x0646
        C_ADD            R3, R15   # 0x064a
        C_OR             R3, R8   # 0x064c
        SETP_LT_NPI      P0, R0, R10, 1   # 0x064e
        BRA_PRED         0, L0594   # 0x0652
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0656
        BRA_PRED         0, L0594   # 0x065a
L065e:  SETP_NE_NPI      P0, R0, R9, 0   # 0x065e
        BRA_PRED         4, L072a   # 0x0662
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0666
        BRA_PRED         0, L0704   # 0x066a
        SHLI             R3, R14, 16   # 0x066e
        AND              R15, R3, R7, R0   # 0x0672
        ADD              R8, R3, R7, R0   # 0x0676
        C_OR             R3, R7   # 0x067a
        C_ANDN           R3, R8   # 0x067c
        C_OR             R3, R15   # 0x067e
        SHRI             R3, R3, 31   # 0x0680
        SHRI             R15, R14, 16   # 0x0684
        C_ADD            R3, R15   # 0x0688
        C_OR             R3, R8   # 0x068a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x068c
        BRA_PRED         4, L0704   # 0x0690
        LD_GLOBAL_IDX    R3, R2, R0, 0, 8   # 0x0694
        LD_GLOBAL_IDX    R15, R2, R0, 0, 12   # 0x0698
        SHLI             R15, R15, 16   # 0x069c
        SHRI             R8, R3, 16   # 0x06a0
        C_OR             R15, R8   # 0x06a4
        LD_GLOBAL_IDX    R8, R14, R7, 0, 8   # 0x06a6
        LD_GLOBAL_IDX    R11, R14, R7, 0, 12   # 0x06aa
        C_AND            R3, R5   # 0x06ae
        SZ_GLOBAL_LD_U8  R12, R15, R3, 0, 1   # 0x06b0
        SZ_GLOBAL_ST_8   R12, R15, R3, 0, 0   # 0x06b4
        SHLI             R11, R11, 16   # 0x06b8
        SHRI             R12, R8, 16   # 0x06bc
        C_OR             R11, R12   # 0x06c0
        C_AND            R8, R5   # 0x06c2
        SZ_GLOBAL_LD_U8  R12, R11, R8, 0, 1   # 0x06c4
        SZ_GLOBAL_ST_8   R12, R11, R8, 0, 0   # 0x06c8
        SZ_GLOBAL_LD_U16 R3, R15, R3, 0, 2   # 0x06cc
        SZ_GLOBAL_LD_U16 R15, R11, R8, 0, 2   # 0x06d0
        SHLI             R15, R15, 16   # 0x06d4
        SRAI             R15, R15, 16   # 0x06d8
        SHLI             R3, R3, 16   # 0x06dc
        SRAI             R3, R3, 16   # 0x06e0
        SETP_LT_NP       P0, R0, R15, R3   # 0x06e4
        BRA_PRED         4, L0704   # 0x06e8
        LD_GLOBAL_IDX    R3, R14, R7, 0, 0   # 0x06ec
        LD_GLOBAL_IDX    R15, R14, R7, 0, 4   # 0x06f0
        SHLI             R15, R15, 16   # 0x06f4
        SHRI             R8, R3, 16   # 0x06f8
        OR               R13, R15, R8, R0   # 0x06fc
        C_AND            R3, R5   # 0x0700
        C_BRA            L0744   # 0x0702
L0704:  LD_GLOBAL_IDX    R3, R2, R0, 0, 0   # 0x0704
        LD_GLOBAL_IDX    R15, R2, R0, 0, 4   # 0x0708
        SHLI             R15, R15, 16   # 0x070c
        SHRI             R8, R3, 16   # 0x0710
        OR               R12, R15, R8, R0   # 0x0714
        AND              R11, R3, R5, R0   # 0x0718
        ADDI             R9, R9, -1   # 0x071c
        C_MOV            R13, R14   # 0x0720
        C_MOV            R3, R7   # 0x0722
        C_MOV            R15, R2   # 0x0724
        C_MOV            R8, R0   # 0x0726
        C_BRA            L0750   # 0x0728
L072a:  LD_GLOBAL_IDX    R3, R14, R7, 0, 0   # 0x072a
        LD_GLOBAL_IDX    R15, R14, R7, 0, 4   # 0x072e
        SHLI             R15, R15, 16   # 0x0732
        SHRI             R8, R3, 16   # 0x0736
        OR               R13, R15, R8, R0   # 0x073a
        C_AND            R3, R5   # 0x073e
        MOVI             R9, 0   # 0x0740
L0744:  ADDI             R10, R10, -1   # 0x0744
        C_MOV            R12, R2   # 0x0748
        C_MOV            R11, R0   # 0x074a
        C_MOV            R15, R14   # 0x074c
        C_MOV            R8, R7   # 0x074e
L0750:  SHLI             R0, R4, 16   # 0x0750
        AND              R2, R0, R1, R0   # 0x0754
        ADD              R7, R0, R1, R0   # 0x0758
        C_OR             R0, R1   # 0x075c
        C_ANDN           R0, R7   # 0x075e
        C_OR             R0, R2   # 0x0760
        SHRI             R0, R0, 31   # 0x0762
        SHRI             R2, R4, 16   # 0x0766
        C_ADD            R0, R2   # 0x076a
        C_OR             R0, R7   # 0x076c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x076e
        BRA_PRED         0, L0614   # 0x0772
        SHLI             R0, R15, 16   # 0x0776
        ADD              R2, R0, R8, R0   # 0x077a
        ST_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x077e
        OR               R7, R0, R8, R0   # 0x0782
        ANDN             R2, R7, R2, R0   # 0x0786
        C_AND            R0, R8   # 0x078a
        C_OR             R0, R2   # 0x078c
        SHRI             R0, R0, 31   # 0x078e
        SHRI             R2, R15, 16   # 0x0792
        C_ADD            R0, R2   # 0x0796
        ST_GLOBAL_IDX    R0, R4, R1, 0, 4   # 0x0798
        BRA              L061c   # 0x079c
L07a0:  LD_LOCAL         R14, 36   # 0x07a0
        C_RET            224   # 0x07a4
        ST_LOCAL         R14, 44   # 0x07a6
        ST_LOCAL         R6, 48   # 0x07aa
        ST_LOCAL         R5, 52   # 0x07ae
        ST_LOCAL         R3, 20   # 0x07b2
        C_MOV            R0, R1   # 0x07b6
        MOVI             R7, 1   # 0x07b8
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x07bc
        MOV_P            R7, 0, R4, R0, R0   # 0x07c0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x07c4
        BRA_PRED         0, L07ea   # 0x07c8
        MOVI48           R15, 4294967295   # 0x07cc
        MOVI             R3, 8   # 0x07d2
L07d6:  ADDI             R4, R15, 2   # 0x07d6
        C_MUL_LO         R4, R3   # 0x07da
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x07dc
        C_ADDI           R3, 8   # 0x07e0
        C_ADDI           R15, 1   # 0x07e2
        BRA_PRED         0, L07d6   # 0x07e4
        C_BRA            L07f0   # 0x07e8
L07ea:  MOVI48           R15, 4294967295   # 0x07ea
L07f0:  SHLI             R1, R2, 16   # 0x07f0
        LD_LOCAL         R0, 20   # 0x07f4
        C_ADD            R0, R1   # 0x07f8
        ST_LOCAL         R1, 56   # 0x07fa
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x07fe
        SHRI             R3, R2, 16   # 0x0802
        ST_LOCAL         R3, 60   # 0x0806
        ADDI_P           R3, 0, R3, 1   # 0x080a
        C_NEG            R4, R0   # 0x080e
        ANDI             R1, R4, 3   # 0x0810
        ST_LOCAL         R1, 28   # 0x0814
        ADD              R4, R0, R1, R0   # 0x0818
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x081c
        ADDI_P           R3, 0, R3, 1   # 0x0820
        MUL_LO           R1, R15, R15, R0   # 0x0824
        SHRI             R0, R1, 31   # 0x0828
        C_ADD            R0, R3   # 0x082c
        C_SHLI           R1, 1   # 0x082e
        ST_LOCAL         R1, 24   # 0x0830
        ADD              R3, R4, R1, R0   # 0x0834
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0838
        ADDI_P           R0, 0, R0, 1   # 0x083c
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x0840
        BRA_PRED         0, L099e   # 0x0844
        LD_LOCAL         R1, 20   # 0x0848
        C_NEG            R0, R1   # 0x084c
        C_ANDI           R0, 3   # 0x084e
        ADD              R9, R1, R0, R0   # 0x0850
        MOVI             R10, 1   # 0x0854
        MOVI             R6, 0   # 0x0858
        SHLI             R8, R15, 1   # 0x085c
        ANDI             R13, R15, -2   # 0x0860
        ANDI             R11, R15, 1   # 0x0864
        LD_LOCAL         R0, 24   # 0x0868
        ADD              R14, R9, R0, R0   # 0x086c
        MOVI48           R0, 4294901760   # 0x0870
        MOVI             R12, 0   # 0x0876
        ST_LOCAL         R15, 32   # 0x087a
        ST_LOCAL         R8, 36   # 0x087e
        ST_LOCAL         R11, 40   # 0x0882
        C_BRA            L0898   # 0x0886
L0888:  C_ADD            R14, R8   # 0x0888
        C_ADD            R9, R8   # 0x088a
        C_ADD            R6, R15   # 0x088c
        C_ADDI           R12, 1   # 0x088e
        SETP_NE_NP       P0, R0, R12, R15   # 0x0890
        BRA_PRED         4, L099e   # 0x0894
L0898:  SETP_EQ_NPI      P0, R0, R15, 1   # 0x0898
        BRA_PRED         4, L08ae   # 0x089c
        MOVI             R5, 0   # 0x08a0
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x08a4
        BRA_PRED         0, L0888   # 0x08a8
        C_BRA            L0956   # 0x08ac
L08ae:  ST_LOCAL         R12, 16   # 0x08ae
        ST_LOCAL         R6, 12   # 0x08b2
        MOVI             R8, 0   # 0x08b6
        SHLI             R3, R10, 1   # 0x08ba
        MOVI             R5, 0   # 0x08be
L08c2:  ADD              R15, R10, R5, R0   # 0x08c2
        MUL_LO           R4, R7, R15, R0   # 0x08c6
        SRAI             R12, R4, 31   # 0x08ca
        SHRI             R12, R12, 16   # 0x08ce
        MADLO            R7, R7, R15, R12   # 0x08d2
        C_AND            R7, R0   # 0x08d6
        C_SUB            R4, R7   # 0x08d8
        ADD              R12, R14, R8, R0   # 0x08da
        ADD              R7, R15, R4, R0   # 0x08de
        SZ_GLOBAL_ST_16  R7, R2, R12, 0, 0   # 0x08e2
        ADD              R11, R9, R8, R0   # 0x08e6
        ADD              R6, R3, R8, R0   # 0x08ea
        ADD              R7, R6, R4, R0   # 0x08ee
        ANDI             R7, R7, 255   # 0x08f2
        SZ_GLOBAL_ST_16  R7, R2, R11, 0, 0   # 0x08f6
        C_ADDI           R15, 1   # 0x08fa
        MUL_LO           R7, R4, R15, R0   # 0x08fc
        SRAI             R1, R7, 31   # 0x0900
        SHRI             R1, R1, 16   # 0x0904
        MAD_ACC          R1, R4, R15   # 0x0908
        C_AND            R1, R0   # 0x090a
        C_SUB            R7, R1   # 0x090c
        ADDI             R1, R12, 2   # 0x090e
        ADD              R4, R15, R7, R0   # 0x0912
        SZ_GLOBAL_ST_16  R4, R2, R1, 0, 0   # 0x0916
        ADDI             R1, R11, 2   # 0x091a
        ADD              R4, R6, R7, R0   # 0x091e
        C_ADDI           R4, 2   # 0x0922
        ANDI             R4, R4, 255   # 0x0924
        SZ_GLOBAL_ST_16  R4, R2, R1, 0, 0   # 0x0928
        C_ADDI           R8, 4   # 0x092c
        C_ADDI           R5, 2   # 0x092e
        SETP_NE_NP       P0, R0, R13, R5   # 0x0930
        BRA_PRED         0, L08c2   # 0x0934
        C_ADD            R10, R5   # 0x0938
        LD_LOCAL         R15, 32   # 0x093a
        LD_LOCAL         R6, 12   # 0x093e
        LD_LOCAL         R8, 36   # 0x0942
        LD_LOCAL         R11, 40   # 0x0946
        LD_LOCAL         R12, 16   # 0x094a
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x094e
        BRA_PRED         0, L0888   # 0x0952
L0956:  MUL_LO           R1, R12, R15, R0   # 0x0956
        MUL_LO           R3, R7, R10, R0   # 0x095a
        SRAI             R4, R3, 31   # 0x095e
        SHRI             R4, R4, 16   # 0x0962
        MAD_ACC          R4, R7, R10   # 0x0966
        C_AND            R4, R0   # 0x0968
        SUB              R7, R3, R4, R0   # 0x096a
        LD_LOCAL         R3, 20   # 0x096e
        LD_LOCAL         R4, 28   # 0x0972
        C_ADD            R3, R4   # 0x0976
        C_ADD            R1, R5   # 0x0978
        C_SHLI           R1, 1   # 0x097a
        C_ADD            R1, R3   # 0x097c
        LD_LOCAL         R3, 24   # 0x097e
        C_ADD            R3, R1   # 0x0982
        ADD              R4, R7, R10, R0   # 0x0984
        SZ_GLOBAL_ST_16  R4, R2, R3, 0, 0   # 0x0988
        ADD              R3, R4, R10, R0   # 0x098c
        ANDI             R3, R3, 255   # 0x0990
        SZ_GLOBAL_ST_16  R3, R2, R1, 0, 0   # 0x0994
        C_ADDI           R10, 1   # 0x0998
        BRA              L0888   # 0x099a
L099e:  LD_LOCAL         R0, 20   # 0x099e
        LD_LOCAL         R1, 28   # 0x09a2
        C_ADD            R0, R1   # 0x09a6
        LD_LOCAL         R7, 56   # 0x09a8
        ADD              R1, R7, R0, R0   # 0x09ac
        OR               R2, R7, R0, R0   # 0x09b0
        C_ANDN           R2, R1   # 0x09b4
        AND              R3, R7, R0, R0   # 0x09b6
        C_OR             R2, R3   # 0x09ba
        LD_LOCAL         R3, 24   # 0x09bc
        C_ADD            R0, R3   # 0x09c0
        C_ADD            R3, R0   # 0x09c2
        ADD              R4, R7, R3, R0   # 0x09c4
        C_NEG            R4, R4   # 0x09c8
        C_ANDI           R4, 3   # 0x09ca
        C_ADD            R3, R4   # 0x09cc
        ADD              R4, R7, R0, R0   # 0x09ce
        OR               R5, R7, R0, R0   # 0x09d2
        C_ANDN           R5, R4   # 0x09d6
        C_AND            R0, R7   # 0x09d8
        C_OR             R0, R5   # 0x09da
        LD_LOCAL         R5, 48   # 0x09dc
        LD_LOCAL         R6, 52   # 0x09e0
        ST_GLOBAL_IDX    R1, R6, R5, 0, 8   # 0x09e4
        ST_GLOBAL_IDX    R4, R6, R5, 0, 16   # 0x09e8
        SHRI             R1, R2, 31   # 0x09ec
        LD_LOCAL         R2, 60   # 0x09f0
        C_ADD            R1, R2   # 0x09f4
        ST_GLOBAL_IDX    R1, R6, R5, 0, 12   # 0x09f6
        SHRI             R0, R0, 31   # 0x09fa
        C_ADD            R0, R2   # 0x09fe
        ST_GLOBAL_IDX    R0, R6, R5, 0, 20   # 0x0a00
        ADD              R0, R7, R3, R0   # 0x0a04
        ST_GLOBAL_IDX    R0, R6, R5, 0, 24   # 0x0a08
        OR               R1, R7, R3, R0   # 0x0a0c
        ANDN             R0, R1, R0, R0   # 0x0a10
        AND              R1, R7, R3, R0   # 0x0a14
        C_OR             R0, R1   # 0x0a18
        SHRI             R0, R0, 31   # 0x0a1a
        C_ADD            R0, R2   # 0x0a1e
        ST_GLOBAL_IDX    R0, R6, R5, 0, 28   # 0x0a20
        ST_GLOBAL_IDX    R15, R6, R5, 0, 0   # 0x0a24
        LD_LOCAL         R14, 44   # 0x0a28
        C_MOV            R1, R15   # 0x0a2c
        C_RET            224   # 0x0a2e
        ST_LOCAL         R14, 12   # 0x0a30
        MOVI             R0, 0   # 0x0a34
        ST_LOCAL         R1, 16   # 0x0a38
        ADDI             R5, R1, -1   # 0x0a3c
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0a40
        BRA_PRED         0, L0b4a   # 0x0a44
        MOVI             R9, 0   # 0x0a48
        MOVI             R6, 65535   # 0x0a4c
        MOVI             R7, 2   # 0x0a50
        MOVI             R10, 0   # 0x0a54
        MOVI             R8, 0   # 0x0a58
        C_BRA            L0a9a   # 0x0a5c
L0a5e:  MOVI             R8, 8   # 0x0a5e
        MOVI             R9, 96   # 0x0a62
L0a66:  AND              R1, R2, R6, R0   # 0x0a66
        ANDI             R1, R1, 24   # 0x0a6a
        C_ADD            R1, R9   # 0x0a6e
        LD_GLOBAL        R14, R7, 28   # 0x0a70
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0a74
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0a78
        SHLI             R1, R1, 16   # 0x0a7c
        SHRI             R14, R15, 16   # 0x0a80
        OR               R9, R1, R14, R0   # 0x0a84
        AND              R10, R15, R6, R0   # 0x0a88
        ADD              R1, R0, R8, R0   # 0x0a8c
        C_ADDI           R1, 1   # 0x0a90
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0a92
        BRA_PRED         4, L0b4a   # 0x0a96
L0a9a:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0a9a
        BRA_PRED         0, L0b0c   # 0x0a9e
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0aa2
        BRA_PRED         0, L0afc   # 0x0aa6
        ADD              R11, R4, R0, R0   # 0x0aaa
        MOVI             R12, 0   # 0x0aae
L0ab2:  ADD              R13, R11, R12, R0   # 0x0ab2
        ADD              R15, R12, R10, R0   # 0x0ab6
        SZ_GLOBAL_LD_U8  R14, R9, R15, 0, 0   # 0x0aba
        SZ_GLOBAL_ST_8   R14, R3, R13, 0, 0   # 0x0abe
        ADDI             R14, R15, 1   # 0x0ac2
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0ac6
        ADDI             R1, R13, 1   # 0x0aca
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0ace
        ADDI             R1, R15, 2   # 0x0ad2
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0ad6
        ADDI             R14, R13, 2   # 0x0ada
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0ade
        ADDI             R1, R15, 3   # 0x0ae2
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0ae6
        ADDI             R14, R13, 3   # 0x0aea
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0aee
        C_ADDI           R12, 4   # 0x0af2
        SETP_NE_NP       P0, R0, R8, R12   # 0x0af4
        BRA_PRED         0, L0ab2   # 0x0af8
L0afc:  C_ADD            R0, R8   # 0x0afc
        ADD              R1, R0, R4, R0   # 0x0afe
        MOVI             R14, 44   # 0x0b02
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0b06
        C_ADDI           R0, 1   # 0x0b0a
L0b0c:  C_ADDI           R2, 1   # 0x0b0c
        ANDI             R10, R2, 7   # 0x0b0e
        MOVI             R8, 4   # 0x0b12
        SETP_LT_NP       P0, R0, R8, R10   # 0x0b16
        BRA_PRED         0, L0b34   # 0x0b1a
        MOVI             R9, 0   # 0x0b1e
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0b22
        BRA_PRED         0, L0a66   # 0x0b26
        MOVI             R8, 8   # 0x0b2a
        MOVI             R9, 32   # 0x0b2e
        C_BRA            L0a66   # 0x0b32
L0b34:  ADDI             R1, R10, -5   # 0x0b34
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0b38
        BRA_PRED         4, L0a5e   # 0x0b3c
        MOVI             R8, 8   # 0x0b40
        MOVI             R9, 64   # 0x0b44
        C_BRA            L0a66   # 0x0b48
L0b4a:  LD_LOCAL         R1, 16   # 0x0b4a
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0b4e
        BRA_PRED         0, L0bec   # 0x0b52
        SUB              R2, R1, R0, R0   # 0x0b56
        ANDI             R5, R2, 7   # 0x0b5a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0b5e
        C_MOV            R2, R0   # 0x0b62
        BRA_PRED         0, L0b84   # 0x0b64
        MOVI             R6, 0   # 0x0b68
        C_MOV            R2, R0   # 0x0b6c
L0b6e:  ADD              R7, R4, R2, R0   # 0x0b6e
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0b72
        C_ADDI           R2, 1   # 0x0b76
        ADDI             R5, R5, -1   # 0x0b78
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0b7c
        BRA_PRED         0, L0b6e   # 0x0b80
L0b84:  C_SUB            R0, R1   # 0x0b84
        MOVI48           R5, 4294967288   # 0x0b86
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0b8c
        BRA_PRED         0, L0bec   # 0x0b90
        ADDI             R0, R2, 7   # 0x0b94
        C_NEG            R1, R1   # 0x0b98
        MOVI             R2, 0   # 0x0b9a
L0b9e:  ADD              R5, R4, R0, R0   # 0x0b9e
        ADDI             R6, R5, -7   # 0x0ba2
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0ba6
        ADDI             R6, R5, -6   # 0x0baa
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bae
        ADDI             R6, R5, -5   # 0x0bb2
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bb6
        ADDI             R6, R5, -4   # 0x0bba
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bbe
        ADDI             R6, R5, -3   # 0x0bc2
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bc6
        ADDI             R6, R5, -2   # 0x0bca
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bce
        ADDI             R6, R5, -1   # 0x0bd2
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bd6
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0bda
        C_ADDI           R0, 8   # 0x0bde
        ADD              R5, R1, R0, R0   # 0x0be0
        SETP_NE_NPI      P0, R0, R5, 7   # 0x0be4
        BRA_PRED         0, L0b9e   # 0x0be8
L0bec:  LD_LOCAL         R14, 12   # 0x0bec
        C_RET            224   # 0x0bf0
        XOR              R0, R1, R2, R0   # 0x0bf2
        C_ANDI           R0, 1   # 0x0bf6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0bf8
        C_SHRI           R2, 1   # 0x0bfc
        MOVI48           R0, 4294942721   # 0x0bfe
        XOR              R3, R2, R0, R0   # 0x0c04
        MOV_P            R2, 0, R3, R0, R0   # 0x0c08
        SHRI             R3, R1, 1   # 0x0c0c
        C_XOR            R3, R2   # 0x0c10
        C_ANDI           R3, 1   # 0x0c12
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0c14
        C_SHRI           R2, 1   # 0x0c18
        MOVI             R3, 32767   # 0x0c1a
        C_AND            R2, R3   # 0x0c1e
        XOR              R4, R2, R0, R0   # 0x0c20
        MOV_P            R2, 0, R4, R0, R0   # 0x0c24
        SHRI             R4, R1, 2   # 0x0c28
        C_XOR            R4, R2   # 0x0c2c
        C_ANDI           R4, 1   # 0x0c2e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c30
        C_SHRI           R2, 1   # 0x0c34
        C_AND            R2, R3   # 0x0c36
        XOR              R4, R2, R0, R0   # 0x0c38
        MOV_P            R2, 0, R4, R0, R0   # 0x0c3c
        SHRI             R4, R1, 3   # 0x0c40
        C_XOR            R4, R2   # 0x0c44
        C_ANDI           R4, 1   # 0x0c46
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c48
        C_SHRI           R2, 1   # 0x0c4c
        C_AND            R2, R3   # 0x0c4e
        XOR              R4, R2, R0, R0   # 0x0c50
        MOV_P            R2, 0, R4, R0, R0   # 0x0c54
        SHRI             R4, R1, 4   # 0x0c58
        C_XOR            R4, R2   # 0x0c5c
        C_ANDI           R4, 1   # 0x0c5e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c60
        C_SHRI           R2, 1   # 0x0c64
        C_AND            R2, R3   # 0x0c66
        XOR              R4, R2, R0, R0   # 0x0c68
        MOV_P            R2, 0, R4, R0, R0   # 0x0c6c
        SHRI             R4, R1, 5   # 0x0c70
        C_XOR            R4, R2   # 0x0c74
        C_ANDI           R4, 1   # 0x0c76
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c78
        C_SHRI           R2, 1   # 0x0c7c
        C_AND            R2, R3   # 0x0c7e
        XOR              R4, R2, R0, R0   # 0x0c80
        MOV_P            R2, 0, R4, R0, R0   # 0x0c84
        SHRI             R4, R1, 6   # 0x0c88
        C_XOR            R4, R2   # 0x0c8c
        C_ANDI           R4, 1   # 0x0c8e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c90
        C_SHRI           R2, 1   # 0x0c94
        C_AND            R2, R3   # 0x0c96
        XOR              R4, R2, R0, R0   # 0x0c98
        MOV_P            R2, 0, R4, R0, R0   # 0x0c9c
        ANDI             R4, R1, 128   # 0x0ca0
        C_SHRI           R4, 7   # 0x0ca4
        ANDI             R5, R2, 1   # 0x0ca6
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0caa
        C_SHRI           R2, 1   # 0x0cae
        C_AND            R2, R3   # 0x0cb0
        XOR              R4, R2, R0, R0   # 0x0cb2
        MOV_P            R4, 0, R2, R0, R0   # 0x0cb6
        SHRI             R2, R1, 8   # 0x0cba
        C_XOR            R2, R4   # 0x0cbe
        C_ANDI           R2, 1   # 0x0cc0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0cc2
        C_SHRI           R4, 1   # 0x0cc6
        AND              R2, R4, R3, R0   # 0x0cc8
        XOR              R4, R2, R0, R0   # 0x0ccc
        MOV_P            R2, 0, R4, R0, R0   # 0x0cd0
        SHRI             R4, R1, 9   # 0x0cd4
        C_XOR            R4, R2   # 0x0cd8
        C_ANDI           R4, 1   # 0x0cda
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0cdc
        C_SHRI           R2, 1   # 0x0ce0
        C_AND            R2, R3   # 0x0ce2
        XOR              R4, R2, R0, R0   # 0x0ce4
        MOV_P            R2, 0, R4, R0, R0   # 0x0ce8
        SHRI             R4, R1, 10   # 0x0cec
        C_XOR            R4, R2   # 0x0cf0
        C_ANDI           R4, 1   # 0x0cf2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0cf4
        C_SHRI           R2, 1   # 0x0cf8
        C_AND            R2, R3   # 0x0cfa
        XOR              R4, R2, R0, R0   # 0x0cfc
        MOV_P            R2, 0, R4, R0, R0   # 0x0d00
        SHRI             R4, R1, 11   # 0x0d04
        C_XOR            R4, R2   # 0x0d08
        C_ANDI           R4, 1   # 0x0d0a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d0c
        C_SHRI           R2, 1   # 0x0d10
        C_AND            R2, R3   # 0x0d12
        XOR              R4, R2, R0, R0   # 0x0d14
        MOV_P            R2, 0, R4, R0, R0   # 0x0d18
        SHRI             R4, R1, 12   # 0x0d1c
        C_XOR            R4, R2   # 0x0d20
        C_ANDI           R4, 1   # 0x0d22
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d24
        C_SHRI           R2, 1   # 0x0d28
        C_AND            R2, R3   # 0x0d2a
        XOR              R4, R2, R0, R0   # 0x0d2c
        MOV_P            R2, 0, R4, R0, R0   # 0x0d30
        SHRI             R4, R1, 13   # 0x0d34
        C_XOR            R4, R2   # 0x0d38
        C_ANDI           R4, 1   # 0x0d3a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d3c
        C_SHRI           R2, 1   # 0x0d40
        C_AND            R2, R3   # 0x0d42
        XOR              R4, R2, R0, R0   # 0x0d44
        MOV_P            R2, 0, R4, R0, R0   # 0x0d48
        SHRI             R4, R1, 14   # 0x0d4c
        C_XOR            R4, R2   # 0x0d50
        C_ANDI           R4, 1   # 0x0d52
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d54
        C_SHRI           R2, 1   # 0x0d58
        C_AND            R2, R3   # 0x0d5a
        XOR              R4, R2, R0, R0   # 0x0d5c
        MOV_P            R2, 0, R4, R0, R0   # 0x0d60
        MOVI             R4, 32768   # 0x0d64
        C_AND            R4, R1   # 0x0d68
        C_SHRI           R4, 15   # 0x0d6a
        ANDI             R5, R2, 1   # 0x0d6c
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0d70
        C_SHRI           R2, 1   # 0x0d74
        C_AND            R2, R3   # 0x0d76
        XOR              R4, R2, R0, R0   # 0x0d78
        MOV_P            R4, 0, R2, R0, R0   # 0x0d7c
        SHRI             R2, R1, 16   # 0x0d80
        C_XOR            R2, R4   # 0x0d84
        C_ANDI           R2, 1   # 0x0d86
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d88
        C_SHRI           R4, 1   # 0x0d8c
        AND              R2, R4, R3, R0   # 0x0d8e
        XOR              R4, R2, R0, R0   # 0x0d92
        MOV_P            R2, 0, R4, R0, R0   # 0x0d96
        SHRI             R4, R1, 17   # 0x0d9a
        C_XOR            R4, R2   # 0x0d9e
        C_ANDI           R4, 1   # 0x0da0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0da2
        C_SHRI           R2, 1   # 0x0da6
        C_AND            R2, R3   # 0x0da8
        XOR              R4, R2, R0, R0   # 0x0daa
        MOV_P            R2, 0, R4, R0, R0   # 0x0dae
        SHRI             R4, R1, 18   # 0x0db2
        C_XOR            R4, R2   # 0x0db6
        C_ANDI           R4, 1   # 0x0db8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dba
        C_SHRI           R2, 1   # 0x0dbe
        C_AND            R2, R3   # 0x0dc0
        XOR              R4, R2, R0, R0   # 0x0dc2
        MOV_P            R2, 0, R4, R0, R0   # 0x0dc6
        SHRI             R4, R1, 19   # 0x0dca
        C_XOR            R4, R2   # 0x0dce
        C_ANDI           R4, 1   # 0x0dd0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dd2
        C_SHRI           R2, 1   # 0x0dd6
        C_AND            R2, R3   # 0x0dd8
        XOR              R4, R2, R0, R0   # 0x0dda
        MOV_P            R2, 0, R4, R0, R0   # 0x0dde
        SHRI             R4, R1, 20   # 0x0de2
        C_XOR            R4, R2   # 0x0de6
        C_ANDI           R4, 1   # 0x0de8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dea
        C_SHRI           R2, 1   # 0x0dee
        C_AND            R2, R3   # 0x0df0
        XOR              R4, R2, R0, R0   # 0x0df2
        MOV_P            R2, 0, R4, R0, R0   # 0x0df6
        SHRI             R4, R1, 21   # 0x0dfa
        C_XOR            R4, R2   # 0x0dfe
        C_ANDI           R4, 1   # 0x0e00
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e02
        C_SHRI           R2, 1   # 0x0e06
        C_AND            R2, R3   # 0x0e08
        XOR              R4, R2, R0, R0   # 0x0e0a
        MOV_P            R2, 0, R4, R0, R0   # 0x0e0e
        SHRI             R4, R1, 22   # 0x0e12
        C_XOR            R4, R2   # 0x0e16
        C_ANDI           R4, 1   # 0x0e18
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e1a
        C_SHRI           R2, 1   # 0x0e1e
        C_AND            R2, R3   # 0x0e20
        XOR              R4, R2, R0, R0   # 0x0e22
        MOV_P            R2, 0, R4, R0, R0   # 0x0e26
        SHRI             R4, R1, 23   # 0x0e2a
        C_ANDI           R4, 1   # 0x0e2e
        ANDI             R5, R2, 1   # 0x0e30
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0e34
        C_SHRI           R2, 1   # 0x0e38
        C_AND            R2, R3   # 0x0e3a
        XOR              R4, R2, R0, R0   # 0x0e3c
        MOV_P            R4, 0, R2, R0, R0   # 0x0e40
        SHRI             R2, R1, 24   # 0x0e44
        C_XOR            R2, R4   # 0x0e48
        C_ANDI           R2, 1   # 0x0e4a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0e4c
        C_SHRI           R4, 1   # 0x0e50
        AND              R2, R4, R3, R0   # 0x0e52
        XOR              R4, R2, R0, R0   # 0x0e56
        MOV_P            R2, 0, R4, R0, R0   # 0x0e5a
        SHRI             R4, R1, 25   # 0x0e5e
        C_XOR            R4, R2   # 0x0e62
        C_ANDI           R4, 1   # 0x0e64
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e66
        C_SHRI           R2, 1   # 0x0e6a
        C_AND            R2, R3   # 0x0e6c
        XOR              R4, R2, R0, R0   # 0x0e6e
        MOV_P            R2, 0, R4, R0, R0   # 0x0e72
        SHRI             R4, R1, 26   # 0x0e76
        C_XOR            R4, R2   # 0x0e7a
        C_ANDI           R4, 1   # 0x0e7c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e7e
        C_SHRI           R2, 1   # 0x0e82
        C_AND            R2, R3   # 0x0e84
        XOR              R4, R2, R0, R0   # 0x0e86
        MOV_P            R2, 0, R4, R0, R0   # 0x0e8a
        SHRI             R4, R1, 27   # 0x0e8e
        C_XOR            R4, R2   # 0x0e92
        C_ANDI           R4, 1   # 0x0e94
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e96
        C_SHRI           R2, 1   # 0x0e9a
        C_AND            R2, R3   # 0x0e9c
        XOR              R4, R2, R0, R0   # 0x0e9e
        MOV_P            R2, 0, R4, R0, R0   # 0x0ea2
        SHRI             R4, R1, 28   # 0x0ea6
        C_XOR            R4, R2   # 0x0eaa
        C_ANDI           R4, 1   # 0x0eac
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0eae
        C_SHRI           R2, 1   # 0x0eb2
        C_AND            R2, R3   # 0x0eb4
        XOR              R4, R2, R0, R0   # 0x0eb6
        MOV_P            R2, 0, R4, R0, R0   # 0x0eba
        SHRI             R4, R1, 29   # 0x0ebe
        C_XOR            R4, R2   # 0x0ec2
        C_ANDI           R4, 1   # 0x0ec4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ec6
        C_SHRI           R2, 1   # 0x0eca
        C_AND            R2, R3   # 0x0ecc
        XOR              R4, R2, R0, R0   # 0x0ece
        MOV_P            R2, 0, R4, R0, R0   # 0x0ed2
        SHRI             R4, R1, 30   # 0x0ed6
        C_XOR            R4, R2   # 0x0eda
        C_SHRI           R2, 1   # 0x0edc
        C_AND            R2, R3   # 0x0ede
        C_XOR            R0, R2   # 0x0ee0
        C_ANDI           R4, 1   # 0x0ee2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ee4
        MOV_P            R2, 0, R0, R0, R0   # 0x0ee8
        SHRI             R0, R1, 31   # 0x0eec
        ANDI             R1, R2, 1   # 0x0ef0
        SETP_EQ_NP       P0, R0, R0, R1   # 0x0ef4
        C_SHRI           R2, 1   # 0x0ef8
        AND              R0, R2, R3, R0   # 0x0efa
        MOVI             R1, 40961   # 0x0efe
        C_XOR            R1, R0   # 0x0f02
        MOV_P            R1, 0, R0, R0, R0   # 0x0f04
        C_RET            224   # 0x0f08
        MOVI             R15, 2   # 0x0f0a
        LD_GLOBAL        R15, R15, 24   # 0x0f0e
        SRD              R0, 3   # 0x0f12
        C_ADD            R15, R0   # 0x0f14
        ST_LOCAL         R8, 52   # 0x0f16
        ST_LOCAL         R9, 56   # 0x0f1a
        ST_LOCAL         R10, 60   # 0x0f1e
        ST_LOCAL         R11, 64   # 0x0f22
        ST_LOCAL         R12, 68   # 0x0f26
        ST_LOCAL         R13, 72   # 0x0f2a
        ST_LOCAL         R14, 44   # 0x0f2e
        ST_LOCAL         R6, 40   # 0x0f32
        ST_LOCAL         R1, 36   # 0x0f36
        MOVI             R7, 0   # 0x0f3a
        ST_GLOBAL        R7, R15, 28   # 0x0f3e
        ST_GLOBAL        R7, R15, 24   # 0x0f42
        ST_GLOBAL        R7, R15, 20   # 0x0f46
        ST_GLOBAL        R7, R15, 16   # 0x0f4a
        ST_GLOBAL        R7, R15, 12   # 0x0f4e
        ST_GLOBAL        R7, R15, 8   # 0x0f52
        ST_GLOBAL        R7, R15, 4   # 0x0f56
        C_ST_GLOBAL      R7, R15   # 0x0f5a
        SZ_GLOBAL_LD_U8  R11, R2, R3, 0, 0   # 0x0f5c
        LD_GLOBAL        R0, R15, 32   # 0x0f60
        ST_LOCAL         R0, 48   # 0x0f64
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x0f68
        MOVI             R0, 0   # 0x0f6c
        ST_LOCAL         R0, 20   # 0x0f70
        ST_LOCAL         R0, 24   # 0x0f74
        ST_LOCAL         R0, 16   # 0x0f78
        ST_LOCAL         R0, 12   # 0x0f7c
        ST_LOCAL         R0, 32   # 0x0f80
        ST_LOCAL         R0, 28   # 0x0f84
        BRA_PRED         0, L11ba   # 0x0f88
        MOVI             R0, 3   # 0x0f8c
        MOVI             R1, 0   # 0x0f90
        ST_LOCAL         R1, 20   # 0x0f94
        ST_LOCAL         R1, 24   # 0x0f98
        ST_LOCAL         R1, 16   # 0x0f9c
        ST_LOCAL         R1, 12   # 0x0fa0
        ST_LOCAL         R1, 32   # 0x0fa4
        ST_LOCAL         R1, 28   # 0x0fa8
        MOVI             R13, 0   # 0x0fac
        MOVI             R8, 0   # 0x0fb0
        C_MOV            R14, R11   # 0x0fb4
        MOVI             R9, 0   # 0x0fb6
        C_MOV            R6, R3   # 0x0fba
        C_BRA            L0fdc   # 0x0fbc
L0fbe:  LD_GLOBAL_IDX    R6, R15, R9, 1, 0   # 0x0fbe
        C_ADDI           R6, 1   # 0x0fc2
        ST_GLOBAL_IDX    R6, R15, R9, 1, 0   # 0x0fc4
        SZ_GLOBAL_LD_U8  R14, R2, R1, 0, 0   # 0x0fc8
        MOVI             R9, 0   # 0x0fcc
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x0fd0
        C_MOV            R8, R13   # 0x0fd4
        BRA_PRED         0, L11ba   # 0x0fd6
L0fda:  C_MOV            R6, R1   # 0x0fda
L0fdc:  ANDI             R12, R14, 255   # 0x0fdc
        SETP_NE_NPI      P0, R0, R12, 44   # 0x0fe0
        ADDI             R1, R6, 1   # 0x0fe4
        BRA_PRED         4, L0fbe   # 0x0fe8
        SETP_LT_NP       P0, R0, R0, R9   # 0x0fec
        BRA_PRED         4, L1024   # 0x0ff0
        MOVI             R10, 5   # 0x0ff4
        SETP_LT_NP       P0, R0, R10, R9   # 0x0ff8
        BRA_PRED         0, L1054   # 0x0ffc
        SETP_EQ_NPI      P0, R0, R9, 4   # 0x1000
        BRA_PRED         0, L10c8   # 0x1004
        SETP_EQ_NPI      P0, R0, R9, 5   # 0x1008
        BRA_PRED         4, L11a2   # 0x100c
        ANDI             R9, R14, 223   # 0x1010
        SETP_NE_NPI      P0, R0, R9, 69   # 0x1014
        BRA_PRED         0, L1144   # 0x1018
        MOVI             R9, 3   # 0x101c
        BRA              L1160   # 0x1020
L1024:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x1024
        BRA_PRED         0, L108e   # 0x1028
        SETP_EQ_NPI      P0, R0, R9, 2   # 0x102c
        BRA_PRED         0, L10f6   # 0x1030
        SETP_EQ_NPI      P0, R0, R9, 3   # 0x1034
        BRA_PRED         4, L11a2   # 0x1038
        SETP_EQ_NPI      P0, R0, R12, 45   # 0x103c
        BRA_PRED         0, L104c   # 0x1040
        SETP_NE_NPI      P0, R0, R12, 43   # 0x1044
        BRA_PRED         0, L117c   # 0x1048
L104c:  MOVI             R9, 6   # 0x104c
        BRA              L1180   # 0x1050
L1054:  SETP_EQ_NPI      P0, R0, R9, 6   # 0x1054
        BRA_PRED         0, L10d6   # 0x1058
        SETP_EQ_NPI      P0, R0, R9, 7   # 0x105c
        BRA_PRED         4, L11a2   # 0x1060
        ADDI             R14, R14, -58   # 0x1064
        ANDI             R14, R14, 255   # 0x1068
        MOVI             R9, 245   # 0x106c
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x1070
        MOVI             R9, 7   # 0x1074
        BRA_PRED         0, L11a2   # 0x1078
        MOVI             R9, 1   # 0x107c
        LD_LOCAL         R14, 32   # 0x1080
        C_ADDI           R14, 1   # 0x1084
        ST_LOCAL         R14, 32   # 0x1086
        BRA              L11a2   # 0x108a
L108e:  ADDI             R14, R14, -58   # 0x108e
        ANDI             R14, R14, 255   # 0x1092
        MOVI             R9, 245   # 0x1096
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x109a
        MOVI             R9, 4   # 0x109e
        BRA_PRED         0, L119a   # 0x10a2
        MOVI             R9, 2   # 0x10a6
        SETP_EQ_NPI      P0, R0, R12, 43   # 0x10aa
        BRA_PRED         0, L119a   # 0x10ae
        SETP_EQ_NPI      P0, R0, R12, 45   # 0x10b2
        BRA_PRED         0, L119a   # 0x10b6
        SETP_NE_NPI      P0, R0, R12, 46   # 0x10ba
        BRA_PRED         0, L118c   # 0x10be
        MOVI             R9, 5   # 0x10c2
        C_BRA            L119a   # 0x10c6
L10c8:  SETP_NE_NPI      P0, R0, R12, 46   # 0x10c8
        BRA_PRED         0, L111c   # 0x10cc
        MOVI             R9, 5   # 0x10d0
        C_BRA            L1138   # 0x10d4
L10d6:  ADDI             R14, R14, -58   # 0x10d6
        ANDI             R14, R14, 255   # 0x10da
        MOVI             R9, 246   # 0x10de
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x10e2
        MOVI             R9, 7   # 0x10e6
        MOVI             R14, 1   # 0x10ea
        MOV_P            R9, 0, R14, R0, R0   # 0x10ee
        C_ADDI           R7, 1   # 0x10f2
        C_BRA            L11a2   # 0x10f4
L10f6:  ADDI             R14, R14, -58   # 0x10f6
        ANDI             R14, R14, 255   # 0x10fa
        MOVI             R9, 246   # 0x10fe
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x1102
        BRA_PRED         4, L116c   # 0x1106
        SETP_EQ_NPI      P0, R0, R12, 46   # 0x110a
        MOVI             R9, 1   # 0x110e
        MOVI             R14, 5   # 0x1112
        MOV_P            R9, 0, R14, R0, R0   # 0x1116
        C_BRA            L1170   # 0x111a
L111c:  ADDI             R14, R14, -58   # 0x111c
        ANDI             R14, R14, 255   # 0x1120
        MOVI             R9, 245   # 0x1124
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x1128
        MOVI             R9, 4   # 0x112c
        BRA_PRED         0, L11a2   # 0x1130
        MOVI             R9, 1   # 0x1134
L1138:  LD_LOCAL         R14, 24   # 0x1138
        C_ADDI           R14, 1   # 0x113c
        ST_LOCAL         R14, 24   # 0x113e
        C_BRA            L11a2   # 0x1142
L1144:  ADDI             R14, R14, -58   # 0x1144
        ANDI             R14, R14, 255   # 0x1148
        MOVI             R9, 245   # 0x114c
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x1150
        MOVI             R9, 5   # 0x1154
        BRA_PRED         0, L11a2   # 0x1158
        MOVI             R9, 1   # 0x115c
L1160:  LD_LOCAL         R14, 20   # 0x1160
        C_ADDI           R14, 1   # 0x1164
        ST_LOCAL         R14, 20   # 0x1166
        C_BRA            L11a2   # 0x116a
L116c:  MOVI             R9, 4   # 0x116c
L1170:  LD_LOCAL         R14, 12   # 0x1170
        C_ADDI           R14, 1   # 0x1174
        ST_LOCAL         R14, 12   # 0x1176
        C_BRA            L11a2   # 0x117a
L117c:  MOVI             R9, 1   # 0x117c
L1180:  LD_LOCAL         R14, 16   # 0x1180
        C_ADDI           R14, 1   # 0x1184
        ST_LOCAL         R14, 16   # 0x1186
        C_BRA            L11a2   # 0x118a
L118c:  MOVI             R9, 1   # 0x118c
        LD_LOCAL         R14, 32   # 0x1190
        C_ADDI           R14, 1   # 0x1194
        ST_LOCAL         R14, 32   # 0x1196
L119a:  C_ADDI           R8, 1   # 0x119a
        C_MOV            R13, R8   # 0x119c
        ST_LOCAL         R8, 28   # 0x119e
L11a2:  SZ_GLOBAL_LD_U8  R14, R2, R6, 0, 1   # 0x11a2
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x11a6
        BRA_PRED         0, L0fbe   # 0x11aa
        SETP_EQ_NPI      P0, R0, R9, 1   # 0x11ae
        BRA_PRED         4, L0fda   # 0x11b2
        BRA              L0fbe   # 0x11b6
L11ba:  LD_LOCAL         R1, 36   # 0x11ba
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x11be
        SHLI             R0, R2, 16   # 0x11c2
        LD_LOCAL         R6, 40   # 0x11c6
        SHLI             R6, R6, 16   # 0x11ca
        ST_LOCAL         R6, 40   # 0x11ce
        ADD              R6, R3, R1, R0   # 0x11d2
        SHRI             R12, R2, 16   # 0x11d6
        BRA_PRED         0, L1254   # 0x11da
        ADD              R8, R3, R0, R0   # 0x11de
        LD_LOCAL         R1, 40   # 0x11e2
        SRAI             R1, R1, 16   # 0x11e6
        ADD              R14, R1, R0, R0   # 0x11ea
        C_ADD            R8, R1   # 0x11ee
        C_NOT            R8, R8   # 0x11f0
        C_MOV            R11, R3   # 0x11f2
L11f4:  SZ_GLOBAL_LD_U8  R9, R2, R11, 0, 0   # 0x11f4
        SETP_EQ_NPI      P0, R0, R9, 44   # 0x11f8
        BRA_PRED         0, L1206   # 0x11fc
        C_XOR            R9, R4   # 0x1200
        SZ_GLOBAL_ST_8   R9, R2, R11, 0, 0   # 0x1202
L1206:  ADD              R9, R1, R11, R0   # 0x1206
        OR               R10, R0, R9, R0   # 0x120a
        C_AND            R10, R8   # 0x120e
        AND              R13, R0, R9, R0   # 0x1210
        C_OR             R10, R13   # 0x1214
        C_ADD            R11, R14   # 0x1216
        ADD              R13, R0, R6, R0   # 0x1218
        SETP_LT_U_NP     P0, R0, R11, R13   # 0x121c
        OR               R11, R0, R6, R0   # 0x1220
        C_ANDN           R11, R13   # 0x1224
        AND              R13, R0, R6, R0   # 0x1226
        C_OR             R11, R13   # 0x122a
        SHRI             R11, R11, 31   # 0x122c
        SHRI             R10, R10, 31   # 0x1230
        SETP_EQ_NP       P1, R0, R10, R11   # 0x1234
        C_ADD            R11, R12   # 0x1238
        C_ADD            R10, R12   # 0x123a
        SETP_LT_U_NP     P2, R0, R10, R11   # 0x123c
        C_SUB            R8, R1   # 0x1240
        C_MOV            R11, R9   # 0x1242
        BRA_PRED         2, L11f4   # 0x1244
        PAND             P0, 1, 0   # 0x1248
        C_MOV            R11, R9   # 0x124a
        BRA_PRED         0, L11f4   # 0x124c
        SZ_GLOBAL_LD_U8  R11, R2, R3, 0, 0   # 0x1250
L1254:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x1254
        BRA_PRED         0, L1460   # 0x1258
        MOVI             R9, 0   # 0x125c
        MOVI             R4, 3   # 0x1260
        MOVI             R1, 5   # 0x1264
        C_MOV            R13, R3   # 0x1268
        C_BRA            L1288   # 0x126a
L126c:  LD_GLOBAL_IDX    R14, R15, R9, 1, 0   # 0x126c
        C_ADDI           R14, 1   # 0x1270
        ST_GLOBAL_IDX    R14, R15, R9, 1, 0   # 0x1272
        SZ_GLOBAL_LD_U8  R11, R2, R8, 0, 0   # 0x1276
        MOVI             R9, 0   # 0x127a
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x127e
        BRA_PRED         0, L1460   # 0x1282
L1286:  C_MOV            R13, R8   # 0x1286
L1288:  ANDI             R14, R11, 255   # 0x1288
        SETP_NE_NPI      P0, R0, R14, 44   # 0x128c
        ADDI             R8, R13, 1   # 0x1290
        BRA_PRED         4, L126c   # 0x1294
        SETP_LT_NP       P0, R0, R4, R9   # 0x1298
        BRA_PRED         4, L12cc   # 0x129c
        SETP_LT_NP       P0, R0, R1, R9   # 0x12a0
        BRA_PRED         0, L12fc   # 0x12a4
        SETP_EQ_NPI      P0, R0, R9, 4   # 0x12a8
        BRA_PRED         0, L1370   # 0x12ac
        SETP_EQ_NPI      P0, R0, R9, 5   # 0x12b0
        BRA_PRED         4, L1448   # 0x12b4
        ANDI             R14, R11, 223   # 0x12b8
        SETP_NE_NPI      P0, R0, R14, 69   # 0x12bc
        BRA_PRED         0, L13e8   # 0x12c0
        MOVI             R9, 3   # 0x12c4
        BRA              L1404   # 0x12c8
L12cc:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x12cc
        BRA_PRED         0, L1336   # 0x12d0
        SETP_EQ_NPI      P0, R0, R9, 2   # 0x12d4
        BRA_PRED         0, L139e   # 0x12d8
        SETP_EQ_NPI      P0, R0, R9, 3   # 0x12dc
        BRA_PRED         4, L1448   # 0x12e0
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x12e4
        BRA_PRED         0, L12f4   # 0x12e8
        SETP_NE_NPI      P0, R0, R14, 43   # 0x12ec
        BRA_PRED         0, L1420   # 0x12f0
L12f4:  MOVI             R9, 6   # 0x12f4
        BRA              L1424   # 0x12f8
L12fc:  SETP_EQ_NPI      P0, R0, R9, 6   # 0x12fc
        BRA_PRED         0, L137e   # 0x1300
        SETP_EQ_NPI      P0, R0, R9, 7   # 0x1304
        BRA_PRED         4, L1448   # 0x1308
        ADDI             R14, R11, -58   # 0x130c
        ANDI             R14, R14, 255   # 0x1310
        MOVI             R9, 245   # 0x1314
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x1318
        MOVI             R9, 7   # 0x131c
        BRA_PRED         0, L1448   # 0x1320
        MOVI             R9, 1   # 0x1324
        LD_LOCAL         R14, 32   # 0x1328
        C_ADDI           R14, 1   # 0x132c
        ST_LOCAL         R14, 32   # 0x132e
        BRA              L1448   # 0x1332
L1336:  ADDI             R9, R11, -58   # 0x1336
        ANDI             R9, R9, 255   # 0x133a
        MOVI             R10, 245   # 0x133e
        SETP_LT_U_NP     P0, R0, R10, R9   # 0x1342
        MOVI             R9, 4   # 0x1346
        BRA_PRED         0, L143e   # 0x134a
        MOVI             R9, 2   # 0x134e
        SETP_EQ_NPI      P0, R0, R14, 43   # 0x1352
        BRA_PRED         0, L143e   # 0x1356
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x135a
        BRA_PRED         0, L143e   # 0x135e
        SETP_NE_NPI      P0, R0, R14, 46   # 0x1362
        BRA_PRED         0, L1430   # 0x1366
        MOVI             R9, 5   # 0x136a
        C_BRA            L143e   # 0x136e
L1370:  SETP_NE_NPI      P0, R0, R14, 46   # 0x1370
        BRA_PRED         0, L13c0   # 0x1374
        MOVI             R9, 5   # 0x1378
        C_BRA            L13dc   # 0x137c
L137e:  ADDI             R14, R11, -58   # 0x137e
        ANDI             R14, R14, 255   # 0x1382
        MOVI             R9, 246   # 0x1386
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x138a
        MOVI             R9, 7   # 0x138e
        MOVI             R14, 1   # 0x1392
        MOV_P            R9, 0, R14, R0, R0   # 0x1396
        C_ADDI           R7, 1   # 0x139a
        C_BRA            L1448   # 0x139c
L139e:  ADDI             R9, R11, -58   # 0x139e
        ANDI             R9, R9, 255   # 0x13a2
        MOVI             R10, 246   # 0x13a6
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x13aa
        BRA_PRED         4, L1410   # 0x13ae
        SETP_EQ_NPI      P0, R0, R14, 46   # 0x13b2
        MOVI             R9, 1   # 0x13b6
        MOV_P            R9, 0, R1, R0, R0   # 0x13ba
        C_BRA            L1414   # 0x13be
L13c0:  ADDI             R14, R11, -58   # 0x13c0
        ANDI             R14, R14, 255   # 0x13c4
        MOVI             R9, 245   # 0x13c8
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x13cc
        MOVI             R9, 4   # 0x13d0
        BRA_PRED         0, L1448   # 0x13d4
        MOVI             R9, 1   # 0x13d8
L13dc:  LD_LOCAL         R14, 24   # 0x13dc
        C_ADDI           R14, 1   # 0x13e0
        ST_LOCAL         R14, 24   # 0x13e2
        C_BRA            L1448   # 0x13e6
L13e8:  ADDI             R14, R11, -58   # 0x13e8
        ANDI             R14, R14, 255   # 0x13ec
        MOVI             R9, 245   # 0x13f0
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x13f4
        MOVI             R9, 5   # 0x13f8
        BRA_PRED         0, L1448   # 0x13fc
        MOVI             R9, 1   # 0x1400
L1404:  LD_LOCAL         R14, 20   # 0x1404
        C_ADDI           R14, 1   # 0x1408
        ST_LOCAL         R14, 20   # 0x140a
        C_BRA            L1448   # 0x140e
L1410:  MOVI             R9, 4   # 0x1410
L1414:  LD_LOCAL         R14, 12   # 0x1414
        C_ADDI           R14, 1   # 0x1418
        ST_LOCAL         R14, 12   # 0x141a
        C_BRA            L1448   # 0x141e
L1420:  MOVI             R9, 1   # 0x1420
L1424:  LD_LOCAL         R14, 16   # 0x1424
        C_ADDI           R14, 1   # 0x1428
        ST_LOCAL         R14, 16   # 0x142a
        C_BRA            L1448   # 0x142e
L1430:  MOVI             R9, 1   # 0x1430
        LD_LOCAL         R14, 32   # 0x1434
        C_ADDI           R14, 1   # 0x1438
        ST_LOCAL         R14, 32   # 0x143a
L143e:  LD_LOCAL         R14, 28   # 0x143e
        C_ADDI           R14, 1   # 0x1442
        ST_LOCAL         R14, 28   # 0x1444
L1448:  SZ_GLOBAL_LD_U8  R11, R2, R13, 0, 1   # 0x1448
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x144c
        BRA_PRED         0, L126c   # 0x1450
        SETP_EQ_NPI      P0, R0, R9, 1   # 0x1454
        BRA_PRED         4, L1286   # 0x1458
        BRA              L126c   # 0x145c
L1460:  LD_LOCAL         R1, 36   # 0x1460
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1464
        BRA_PRED         0, L14dc   # 0x1468
        ADD              R14, R3, R0, R0   # 0x146c
        LD_LOCAL         R1, 40   # 0x1470
        SRAI             R1, R1, 16   # 0x1474
        ADD              R4, R1, R0, R0   # 0x1478
        C_ADD            R14, R1   # 0x147c
        C_NOT            R14, R14   # 0x147e
L1480:  SZ_GLOBAL_LD_U8  R8, R2, R3, 0, 0   # 0x1480
        SETP_EQ_NPI      P0, R0, R8, 44   # 0x1484
        BRA_PRED         0, L1492   # 0x1488
        C_XOR            R8, R5   # 0x148c
        SZ_GLOBAL_ST_8   R8, R2, R3, 0, 0   # 0x148e
L1492:  ADD              R8, R1, R3, R0   # 0x1492
        OR               R9, R0, R8, R0   # 0x1496
        C_AND            R9, R14   # 0x149a
        AND              R10, R0, R8, R0   # 0x149c
        C_OR             R9, R10   # 0x14a0
        C_ADD            R3, R4   # 0x14a2
        ADD              R10, R0, R6, R0   # 0x14a4
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x14a8
        OR               R3, R0, R6, R0   # 0x14ac
        C_ANDN           R3, R10   # 0x14b0
        AND              R10, R0, R6, R0   # 0x14b2
        C_OR             R3, R10   # 0x14b6
        SHRI             R3, R3, 31   # 0x14b8
        SHRI             R9, R9, 31   # 0x14bc
        SETP_EQ_NP       P1, R0, R9, R3   # 0x14c0
        C_ADD            R3, R12   # 0x14c4
        C_ADD            R9, R12   # 0x14c6
        SETP_LT_U_NP     P2, R0, R9, R3   # 0x14c8
        C_SUB            R14, R1   # 0x14cc
        C_MOV            R3, R8   # 0x14ce
        BRA_PRED         2, L1480   # 0x14d0
        PAND             P0, 1, 0   # 0x14d4
        C_MOV            R3, R8   # 0x14d6
        BRA_PRED         0, L1480   # 0x14d8
L14dc:  MOVI             R0, 65535   # 0x14dc
        LD_LOCAL         R1, 48   # 0x14e0
        AND              R2, R1, R0, R0   # 0x14e4
        C_LD_GLOBAL      R1, R15   # 0x14e8
        CALL             R14, 129922   # 0x14ea
        MOVI             R15, 2   # 0x14ee
        LD_GLOBAL        R15, R15, 24   # 0x14f2
        SRD              R3, 3   # 0x14f6
        C_ADD            R15, R3   # 0x14f8
        C_MOV            R2, R1   # 0x14fa
        LD_LOCAL         R1, 28   # 0x14fc
        CALL             R14, 129911   # 0x1500
        MOVI             R15, 2   # 0x1504
        LD_GLOBAL        R15, R15, 24   # 0x1508
        SRD              R3, 3   # 0x150c
        C_ADD            R15, R3   # 0x150e
        C_MOV            R2, R1   # 0x1510
        LD_GLOBAL        R1, R15, 4   # 0x1512
        CALL             R14, 129900   # 0x1516
        MOVI             R15, 2   # 0x151a
        LD_GLOBAL        R15, R15, 24   # 0x151e
        SRD              R3, 3   # 0x1522
        C_ADD            R15, R3   # 0x1524
        C_MOV            R2, R1   # 0x1526
        LD_LOCAL         R1, 32   # 0x1528
        CALL             R14, 129889   # 0x152c
        MOVI             R15, 2   # 0x1530
        LD_GLOBAL        R15, R15, 24   # 0x1534
        SRD              R3, 3   # 0x1538
        C_ADD            R15, R3   # 0x153a
        C_MOV            R2, R1   # 0x153c
        LD_GLOBAL        R1, R15, 8   # 0x153e
        CALL             R14, 129878   # 0x1542
        MOVI             R15, 2   # 0x1546
        LD_GLOBAL        R15, R15, 24   # 0x154a
        SRD              R3, 3   # 0x154e
        C_ADD            R15, R3   # 0x1550
        C_MOV            R2, R1   # 0x1552
        LD_LOCAL         R1, 12   # 0x1554
        CALL             R14, 129867   # 0x1558
        MOVI             R15, 2   # 0x155c
        LD_GLOBAL        R15, R15, 24   # 0x1560
        SRD              R3, 3   # 0x1564
        C_ADD            R15, R3   # 0x1566
        C_MOV            R2, R1   # 0x1568
        LD_GLOBAL        R1, R15, 12   # 0x156a
        CALL             R14, 129856   # 0x156e
        MOVI             R15, 2   # 0x1572
        LD_GLOBAL        R15, R15, 24   # 0x1576
        SRD              R3, 3   # 0x157a
        C_ADD            R15, R3   # 0x157c
        C_MOV            R2, R1   # 0x157e
        LD_LOCAL         R1, 16   # 0x1580
        CALL             R14, 129845   # 0x1584
        MOVI             R15, 2   # 0x1588
        LD_GLOBAL        R15, R15, 24   # 0x158c
        SRD              R3, 3   # 0x1590
        C_ADD            R15, R3   # 0x1592
        C_MOV            R2, R1   # 0x1594
        LD_GLOBAL        R1, R15, 16   # 0x1596
        CALL             R14, 129834   # 0x159a
        MOVI             R15, 2   # 0x159e
        LD_GLOBAL        R15, R15, 24   # 0x15a2
        SRD              R3, 3   # 0x15a6
        C_ADD            R15, R3   # 0x15a8
        C_MOV            R2, R1   # 0x15aa
        LD_LOCAL         R1, 24   # 0x15ac
        CALL             R14, 129823   # 0x15b0
        MOVI             R15, 2   # 0x15b4
        LD_GLOBAL        R15, R15, 24   # 0x15b8
        SRD              R3, 3   # 0x15bc
        C_ADD            R15, R3   # 0x15be
        C_MOV            R2, R1   # 0x15c0
        LD_GLOBAL        R1, R15, 20   # 0x15c2
        CALL             R14, 129812   # 0x15c6
        MOVI             R15, 2   # 0x15ca
        LD_GLOBAL        R15, R15, 24   # 0x15ce
        SRD              R3, 3   # 0x15d2
        C_ADD            R15, R3   # 0x15d4
        C_MOV            R2, R1   # 0x15d6
        LD_LOCAL         R1, 20   # 0x15d8
        CALL             R14, 129801   # 0x15dc
        MOVI             R15, 2   # 0x15e0
        LD_GLOBAL        R15, R15, 24   # 0x15e4
        SRD              R3, 3   # 0x15e8
        C_ADD            R15, R3   # 0x15ea
        C_MOV            R2, R1   # 0x15ec
        LD_GLOBAL        R1, R15, 24   # 0x15ee
        CALL             R14, 129790   # 0x15f2
        MOVI             R15, 2   # 0x15f6
        LD_GLOBAL        R15, R15, 24   # 0x15fa
        SRD              R3, 3   # 0x15fe
        C_ADD            R15, R3   # 0x1600
        C_MOV            R2, R1   # 0x1602
        C_MOV            R1, R7   # 0x1604
        CALL             R14, 129780   # 0x1606
        MOVI             R15, 2   # 0x160a
        LD_GLOBAL        R15, R15, 24   # 0x160e
        SRD              R3, 3   # 0x1612
        C_ADD            R15, R3   # 0x1614
        C_MOV            R2, R1   # 0x1616
        LD_GLOBAL        R1, R15, 28   # 0x1618
        CALL             R14, 129769   # 0x161c
        MOVI             R15, 2   # 0x1620
        LD_GLOBAL        R15, R15, 24   # 0x1624
        SRD              R3, 3   # 0x1628
        C_ADD            R15, R3   # 0x162a
        C_MOV            R2, R1   # 0x162c
        MOVI             R1, 0   # 0x162e
        CALL             R14, 129758   # 0x1632
        MOVI             R15, 2   # 0x1636
        LD_GLOBAL        R15, R15, 24   # 0x163a
        SRD              R3, 3   # 0x163e
        C_ADD            R15, R3   # 0x1640
        LD_LOCAL         R14, 44   # 0x1642
        LD_LOCAL         R13, 72   # 0x1646
        LD_LOCAL         R12, 68   # 0x164a
        LD_LOCAL         R11, 64   # 0x164e
        LD_LOCAL         R10, 60   # 0x1652
        LD_LOCAL         R9, 56   # 0x1656
        LD_LOCAL         R8, 52   # 0x165a
        C_RET            224   # 0x165e
        XOR              R0, R2, R1, R0   # 0x1660
        C_ANDI           R0, 1   # 0x1664
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1666
        C_SHRI           R2, 1   # 0x166a
        MOVI48           R3, 4294942721   # 0x166c
        XOR              R0, R2, R3, R0   # 0x1672
        MOV_P            R2, 0, R0, R0, R0   # 0x1676
        SHRI             R0, R1, 1   # 0x167a
        C_XOR            R0, R2   # 0x167e
        C_ANDI           R0, 1   # 0x1680
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1682
        C_SHRI           R2, 1   # 0x1686
        MOVI             R0, 32767   # 0x1688
        C_AND            R2, R0   # 0x168c
        XOR              R4, R2, R3, R0   # 0x168e
        MOV_P            R2, 0, R4, R0, R0   # 0x1692
        SHRI             R4, R1, 2   # 0x1696
        C_XOR            R4, R2   # 0x169a
        C_ANDI           R4, 1   # 0x169c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x169e
        C_SHRI           R2, 1   # 0x16a2
        C_AND            R2, R0   # 0x16a4
        XOR              R4, R2, R3, R0   # 0x16a6
        MOV_P            R2, 0, R4, R0, R0   # 0x16aa
        SHRI             R4, R1, 3   # 0x16ae
        C_XOR            R4, R2   # 0x16b2
        C_ANDI           R4, 1   # 0x16b4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16b6
        C_SHRI           R2, 1   # 0x16ba
        C_AND            R2, R0   # 0x16bc
        XOR              R4, R2, R3, R0   # 0x16be
        MOV_P            R2, 0, R4, R0, R0   # 0x16c2
        SHRI             R4, R1, 4   # 0x16c6
        C_XOR            R4, R2   # 0x16ca
        C_ANDI           R4, 1   # 0x16cc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16ce
        C_SHRI           R2, 1   # 0x16d2
        C_AND            R2, R0   # 0x16d4
        XOR              R4, R2, R3, R0   # 0x16d6
        MOV_P            R2, 0, R4, R0, R0   # 0x16da
        SHRI             R4, R1, 5   # 0x16de
        C_XOR            R4, R2   # 0x16e2
        C_ANDI           R4, 1   # 0x16e4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16e6
        C_SHRI           R2, 1   # 0x16ea
        C_AND            R2, R0   # 0x16ec
        XOR              R4, R2, R3, R0   # 0x16ee
        MOV_P            R2, 0, R4, R0, R0   # 0x16f2
        SHRI             R4, R1, 6   # 0x16f6
        C_XOR            R4, R2   # 0x16fa
        C_ANDI           R4, 1   # 0x16fc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x16fe
        C_SHRI           R2, 1   # 0x1702
        C_AND            R2, R0   # 0x1704
        XOR              R4, R2, R3, R0   # 0x1706
        MOV_P            R2, 0, R4, R0, R0   # 0x170a
        ANDI             R4, R1, 128   # 0x170e
        C_SHRI           R4, 7   # 0x1712
        ANDI             R5, R2, 1   # 0x1714
        SETP_EQ_NP       P0, R0, R4, R5   # 0x1718
        C_SHRI           R2, 1   # 0x171c
        C_AND            R2, R0   # 0x171e
        XOR              R4, R2, R3, R0   # 0x1720
        MOV_P            R4, 0, R2, R0, R0   # 0x1724
        SHRI             R2, R1, 8   # 0x1728
        C_XOR            R2, R4   # 0x172c
        C_ANDI           R2, 1   # 0x172e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1730
        C_SHRI           R4, 1   # 0x1734
        AND              R2, R4, R0, R0   # 0x1736
        XOR              R4, R2, R3, R0   # 0x173a
        MOV_P            R2, 0, R4, R0, R0   # 0x173e
        SHRI             R4, R1, 9   # 0x1742
        C_XOR            R4, R2   # 0x1746
        C_ANDI           R4, 1   # 0x1748
        SETP_NE_NPI      P0, R0, R4, 0   # 0x174a
        C_SHRI           R2, 1   # 0x174e
        C_AND            R2, R0   # 0x1750
        XOR              R4, R2, R3, R0   # 0x1752
        MOV_P            R2, 0, R4, R0, R0   # 0x1756
        SHRI             R4, R1, 10   # 0x175a
        C_XOR            R4, R2   # 0x175e
        C_ANDI           R4, 1   # 0x1760
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1762
        C_SHRI           R2, 1   # 0x1766
        C_AND            R2, R0   # 0x1768
        XOR              R4, R2, R3, R0   # 0x176a
        MOV_P            R2, 0, R4, R0, R0   # 0x176e
        SHRI             R4, R1, 11   # 0x1772
        C_XOR            R4, R2   # 0x1776
        C_ANDI           R4, 1   # 0x1778
        SETP_NE_NPI      P0, R0, R4, 0   # 0x177a
        C_SHRI           R2, 1   # 0x177e
        C_AND            R2, R0   # 0x1780
        XOR              R4, R2, R3, R0   # 0x1782
        MOV_P            R2, 0, R4, R0, R0   # 0x1786
        SHRI             R4, R1, 12   # 0x178a
        C_XOR            R4, R2   # 0x178e
        C_ANDI           R4, 1   # 0x1790
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1792
        C_SHRI           R2, 1   # 0x1796
        C_AND            R2, R0   # 0x1798
        XOR              R4, R2, R3, R0   # 0x179a
        MOV_P            R2, 0, R4, R0, R0   # 0x179e
        SHRI             R4, R1, 13   # 0x17a2
        C_XOR            R4, R2   # 0x17a6
        C_ANDI           R4, 1   # 0x17a8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17aa
        C_SHRI           R2, 1   # 0x17ae
        C_AND            R2, R0   # 0x17b0
        XOR              R4, R2, R3, R0   # 0x17b2
        MOV_P            R2, 0, R4, R0, R0   # 0x17b6
        SHRI             R4, R1, 14   # 0x17ba
        C_XOR            R4, R2   # 0x17be
        C_SHRI           R2, 1   # 0x17c0
        C_AND            R2, R0   # 0x17c2
        C_XOR            R3, R2   # 0x17c4
        C_ANDI           R4, 1   # 0x17c6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17c8
        MOV_P            R2, 0, R3, R0, R0   # 0x17cc
        MOVI             R3, 32768   # 0x17d0
        C_AND            R1, R3   # 0x17d4
        C_SHRI           R1, 15   # 0x17d6
        ANDI             R3, R2, 1   # 0x17d8
        SETP_EQ_NP       P0, R0, R1, R3   # 0x17dc
        C_SHRI           R2, 1   # 0x17e0
        C_AND            R0, R2   # 0x17e2
        MOVI             R1, 40961   # 0x17e4
        C_XOR            R1, R0   # 0x17e8
        MOV_P            R1, 0, R0, R0, R0   # 0x17ea
        C_RET            224   # 0x17ee
        ST_LOCAL         R8, 72   # 0x17f0
        ST_LOCAL         R9, 76   # 0x17f4
        ST_LOCAL         R10, 80   # 0x17f8
        ST_LOCAL         R11, 84   # 0x17fc
        ST_LOCAL         R12, 88   # 0x1800
        ST_LOCAL         R13, 92   # 0x1804
        ST_LOCAL         R14, 56   # 0x1808
        ST_LOCAL         R4, 60   # 0x180c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x1810
        SHLI             R0, R0, 16   # 0x1814
        ST_LOCAL         R0, 40   # 0x1818
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x181c
        ST_LOCAL         R0, 44   # 0x1820
        SHRI             R0, R0, 16   # 0x1824
        ST_LOCAL         R0, 68   # 0x1828
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x182c
        SHLI             R0, R0, 16   # 0x1830
        LD_GLOBAL_IDX    R7, R1, R2, 0, 8   # 0x1834
        SHRI             R4, R7, 16   # 0x1838
        C_OR             R0, R4   # 0x183c
        LD_GLOBAL_IDX    R4, R1, R2, 0, 28   # 0x183e
        SHLI             R4, R4, 16   # 0x1842
        LD_GLOBAL_IDX    R5, R1, R2, 0, 24   # 0x1846
        SHRI             R6, R5, 16   # 0x184a
        OR               R8, R4, R6, R0   # 0x184e
        MOVI             R6, 65535   # 0x1852
        AND              R4, R7, R6, R0   # 0x1856
        C_AND            R5, R6   # 0x185a
        ST_LOCAL         R5, 16   # 0x185c
        LD_GLOBAL_IDX    R1, R1, R2, 0, 0   # 0x1860
        ST_LOCAL         R3, 48   # 0x1864
        ORI              R2, R3, -4096   # 0x1868
        ST_LOCAL         R2, 28   # 0x186c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1870
        ANDI             R10, R1, -2   # 0x1874
        ANDI             R2, R1, 1   # 0x1878
        ST_LOCAL         R2, 24   # 0x187c
        ADDI             R2, R1, -1   # 0x1880
        ST_LOCAL         R2, 20   # 0x1884
        ANDI             R2, R1, -4   # 0x1888
        ST_LOCAL         R2, 52   # 0x188c
        MOVI             R9, 0   # 0x1890
        BRA_PRED         0, L1b06   # 0x1894
        ANDI             R2, R1, 3   # 0x1898
        MOVI             R5, 0   # 0x189c
        MOVI             R6, 0   # 0x18a0
        LD_LOCAL         R7, 48   # 0x18a4
        LD_LOCAL         R14, 52   # 0x18a8
        C_BRA            L18ba   # 0x18ac
L18ae:  C_ADD            R5, R1   # 0x18ae
        C_ADDI           R6, 1   # 0x18b0
        SETP_NE_NP       P0, R0, R6, R1   # 0x18b2
        BRA_PRED         4, L193a   # 0x18b6
L18ba:  LD_LOCAL         R3, 20   # 0x18ba
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x18be
        MOVI             R3, 0   # 0x18c2
        BRA_PRED         0, L190e   # 0x18c6
L18ca:  ADD              R15, R5, R3, R0   # 0x18ca
        C_SHLI           R15, 1   # 0x18ce
        C_ADD            R15, R4   # 0x18d0
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x18d2
        C_ADD            R9, R7   # 0x18d6
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x18d8
        ADDI             R9, R15, 2   # 0x18dc
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18e0
        C_ADD            R11, R7   # 0x18e4
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x18e6
        ADDI             R9, R15, 4   # 0x18ea
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x18ee
        C_ADD            R11, R7   # 0x18f2
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x18f4
        C_ADDI           R15, 6   # 0x18f8
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x18fa
        C_ADD            R9, R7   # 0x18fe
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x1900
        C_ADDI           R3, 4   # 0x1904
        SETP_NE_NP       P0, R0, R14, R3   # 0x1906
        BRA_PRED         0, L18ca   # 0x190a
L190e:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x190e
        BRA_PRED         0, L18ae   # 0x1912
        C_ADD            R3, R5   # 0x1916
        C_MOV            R15, R2   # 0x1918
L191a:  SHLI             R9, R3, 1   # 0x191a
        C_ADD            R9, R4   # 0x191e
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x1920
        C_ADD            R11, R7   # 0x1924
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x1926
        C_ADDI           R3, 1   # 0x192a
        ADDI             R15, R15, -1   # 0x192c
        SETP_NE_NPI      P0, R0, R15, 0   # 0x1930
        BRA_PRED         0, L191a   # 0x1934
        C_BRA            L18ae   # 0x1938
L193a:  MOVI             R5, 0   # 0x193a
        SHLI             R3, R7, 16   # 0x193e
        SRAI             R15, R3, 16   # 0x1942
        MOVI             R11, 0   # 0x1946
        LD_LOCAL         R7, 16   # 0x194a
        C_BRA            L195c   # 0x194e
L1950:  C_ADD            R5, R1   # 0x1950
        C_ADDI           R11, 1   # 0x1952
        SETP_NE_NP       P0, R0, R11, R1   # 0x1954
        BRA_PRED         4, L1a0a   # 0x1958
L195c:  LD_LOCAL         R3, 20   # 0x195c
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1960
        MOVI             R6, 0   # 0x1964
        BRA_PRED         0, L19d6   # 0x1968
L196c:  ADD              R3, R5, R6, R0   # 0x196c
        SHLI             R9, R3, 2   # 0x1970
        C_ADD            R9, R7   # 0x1974
        SHLI             R12, R3, 1   # 0x1976
        C_ADD            R12, R4   # 0x197a
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x197c
        C_MUL_LO         R12, R15   # 0x1980
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x1982
        ADDI             R9, R3, 1   # 0x1986
        SHLI             R12, R9, 2   # 0x198a
        C_ADD            R12, R7   # 0x198e
        C_SHLI           R9, 1   # 0x1990
        C_ADD            R9, R4   # 0x1992
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1994
        C_MUL_LO         R9, R15   # 0x1998
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x199a
        ADDI             R9, R3, 2   # 0x199e
        SHLI             R12, R9, 2   # 0x19a2
        C_ADD            R12, R7   # 0x19a6
        C_SHLI           R9, 1   # 0x19a8
        C_ADD            R9, R4   # 0x19aa
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x19ac
        C_MUL_LO         R9, R15   # 0x19b0
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x19b2
        C_ADDI           R3, 3   # 0x19b6
        SHLI             R9, R3, 2   # 0x19b8
        C_ADD            R9, R7   # 0x19bc
        C_SHLI           R3, 1   # 0x19be
        C_ADD            R3, R4   # 0x19c0
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x19c2
        C_MUL_LO         R3, R15   # 0x19c6
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x19c8
        C_ADDI           R6, 4   # 0x19cc
        SETP_NE_NP       P0, R0, R14, R6   # 0x19ce
        BRA_PRED         0, L196c   # 0x19d2
L19d6:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x19d6
        BRA_PRED         0, L1950   # 0x19da
        ADD              R3, R6, R5, R0   # 0x19de
        C_MOV            R6, R2   # 0x19e2
L19e4:  SHLI             R9, R3, 2   # 0x19e4
        C_ADD            R9, R7   # 0x19e8
        SHLI             R12, R3, 1   # 0x19ea
        C_ADD            R12, R4   # 0x19ee
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x19f0
        C_MUL_LO         R12, R15   # 0x19f4
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x19f6
        C_ADDI           R3, 1   # 0x19fa
        ADDI             R6, R6, -1   # 0x19fc
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1a00
        BRA_PRED         0, L19e4   # 0x1a04
        C_BRA            L1950   # 0x1a08
L1a0a:  MOVI             R12, 10   # 0x1a0a
        MOVI             R2, 0   # 0x1a0e
        MOVI             R14, 0   # 0x1a12
        MOVI             R9, 0   # 0x1a16
        MOVI             R11, 0   # 0x1a1a
        MOVI             R13, 0   # 0x1a1e
        MOVI             R15, 0   # 0x1a22
        C_BRA            L1a38   # 0x1a26
L1a28:  LD_LOCAL         R2, 32   # 0x1a28
        C_ADD            R2, R1   # 0x1a2c
        C_ADDI           R14, 1   # 0x1a2e
        SETP_NE_NP       P0, R0, R14, R1   # 0x1a30
        BRA_PRED         4, L1b06   # 0x1a34
L1a38:  ST_LOCAL         R14, 36   # 0x1a38
        ST_LOCAL         R2, 32   # 0x1a3c
        LD_LOCAL         R3, 20   # 0x1a40
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1a44
        BRA_PRED         0, L1abc   # 0x1a48
        MOVI             R6, 0   # 0x1a4c
        C_MOV            R3, R11   # 0x1a50
        LD_LOCAL         R2, 28   # 0x1a52
        LD_LOCAL         R14, 32   # 0x1a56
L1a5a:  C_MOV            R5, R9   # 0x1a5a
        ADD              R9, R14, R6, R0   # 0x1a5c
        C_SHLI           R9, 2   # 0x1a60
        C_ADD            R9, R7   # 0x1a62
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x1a64
        C_ADDI           R9, 4   # 0x1a68
        LD_GLOBAL_IDX    R11, R8, R9, 0, 0   # 0x1a6a
        SETP_LT_NP       P0, R0, R7, R11   # 0x1a6e
        MOVI             R9, 0   # 0x1a72
        ADDI_P           R9, 0, R9, 1   # 0x1a76
        C_ADD            R13, R7   # 0x1a7a
        SETP_LT_NP       P0, R0, R2, R13   # 0x1a7c
        MOV_P            R13, 0, R15, R0, R0   # 0x1a80
        C_ADD            R13, R11   # 0x1a84
        SETP_LT_NP       P1, R0, R2, R13   # 0x1a86
        MOVI             R12, 10   # 0x1a8a
        MOV_P            R13, 1, R15, R0, R0   # 0x1a8e
        MOV_P            R9, 1, R12, R0, R0   # 0x1a92
        SETP_LT_NP       P1, R0, R3, R7   # 0x1a96
        LD_LOCAL         R7, 16   # 0x1a9a
        MOVI             R3, 0   # 0x1a9e
        ADDI_P           R3, 1, R3, 1   # 0x1aa2
        MOV_P            R3, 0, R12, R0, R0   # 0x1aa6
        C_ADD            R3, R5   # 0x1aaa
        C_ADD            R9, R3   # 0x1aac
        C_ADDI           R6, 2   # 0x1aae
        SETP_NE_NP       P0, R0, R10, R6   # 0x1ab0
        C_MOV            R3, R11   # 0x1ab4
        BRA_PRED         0, L1a5a   # 0x1ab6
        C_BRA            L1ac0   # 0x1aba
L1abc:  MOVI             R6, 0   # 0x1abc
L1ac0:  LD_LOCAL         R2, 24   # 0x1ac0
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1ac4
        MOVI             R5, 0   # 0x1ac8
        LD_LOCAL         R14, 36   # 0x1acc
        BRA_PRED         0, L1a28   # 0x1ad0
        MUL_LO           R3, R14, R1, R0   # 0x1ad4
        C_ADD            R3, R6   # 0x1ad8
        C_SHLI           R3, 2   # 0x1ada
        C_ADD            R3, R7   # 0x1adc
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1ade
        C_ADD            R13, R3   # 0x1ae2
        LD_LOCAL         R2, 28   # 0x1ae4
        SETP_LT_NP       P0, R0, R2, R13   # 0x1ae8
        MOV_P            R13, 0, R5, R0, R0   # 0x1aec
        SETP_LT_NP       P1, R0, R11, R3   # 0x1af0
        MOVI             R6, 0   # 0x1af4
        ADDI_P           R6, 1, R6, 1   # 0x1af8
        MOV_P            R6, 0, R12, R0, R0   # 0x1afc
        C_ADD            R9, R6   # 0x1b00
        C_MOV            R11, R3   # 0x1b02
        C_BRA            L1a28   # 0x1b04
L1b06:  ST_LOCAL         R9, 64   # 0x1b06
        LD_LOCAL         R2, 40   # 0x1b0a
        LD_LOCAL         R3, 68   # 0x1b0e
        OR               R13, R2, R3, R0   # 0x1b12
        LD_LOCAL         R2, 44   # 0x1b16
        MOVI             R3, 65535   # 0x1b1a
        AND              R6, R2, R3, R0   # 0x1b1e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1b22
        MOVI             R14, 0   # 0x1b26
        ST_LOCAL         R8, 12   # 0x1b2a
        BRA_PRED         0, L1ce0   # 0x1b2e
        MOVI             R2, 0   # 0x1b32
        MOVI             R5, 0   # 0x1b36
        C_BRA            L1b56   # 0x1b3a
L1b3c:  SHLI             R3, R5, 2   # 0x1b3c
        LD_LOCAL         R14, 16   # 0x1b40
        C_ADD            R3, R14   # 0x1b44
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1b46
        C_ADD            R2, R1   # 0x1b4a
        C_ADDI           R5, 1   # 0x1b4c
        SETP_NE_NP       P0, R0, R5, R1   # 0x1b4e
        BRA_PRED         4, L1bc2   # 0x1b52
L1b56:  LD_LOCAL         R3, 20   # 0x1b56
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1b5a
        MOVI             R3, 0   # 0x1b5e
        MOVI             R7, 0   # 0x1b62
        BRA_PRED         0, L1b9a   # 0x1b66
L1b6a:  ADD              R15, R2, R3, R0   # 0x1b6a
        C_SHLI           R15, 1   # 0x1b6e
        C_ADD            R15, R4   # 0x1b70
        SHLI             R9, R3, 1   # 0x1b72
        C_ADD            R9, R6   # 0x1b76
        SZ_GLOBAL_LD_S16 R11, R13, R9, 0, 0   # 0x1b78
        SZ_GLOBAL_LD_S16 R12, R0, R15, 0, 0   # 0x1b7c
        MAD_ACC          R7, R11, R12   # 0x1b80
        C_ADDI           R9, 2   # 0x1b82
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1b84
        C_ADDI           R15, 2   # 0x1b88
        SZ_GLOBAL_LD_S16 R15, R0, R15, 0, 0   # 0x1b8a
        MAD_ACC          R7, R9, R15   # 0x1b8e
        C_ADDI           R3, 2   # 0x1b90
        SETP_NE_NP       P0, R0, R10, R3   # 0x1b92
        BRA_PRED         0, L1b6a   # 0x1b96
L1b9a:  LD_LOCAL         R14, 24   # 0x1b9a
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1b9e
        BRA_PRED         0, L1b3c   # 0x1ba2
        MUL_LO           R15, R5, R1, R0   # 0x1ba6
        SHLI             R9, R3, 1   # 0x1baa
        C_ADD            R9, R6   # 0x1bae
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1bb0
        C_ADD            R3, R15   # 0x1bb4
        C_SHLI           R3, 1   # 0x1bb6
        C_ADD            R3, R4   # 0x1bb8
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1bba
        MAD_ACC          R7, R9, R3   # 0x1bbe
        C_BRA            L1b3c   # 0x1bc0
L1bc2:  MOVI             R9, 0   # 0x1bc2
        MOVI             R2, 0   # 0x1bc6
        ST_LOCAL         R2, 36   # 0x1bca
        MOVI             R14, 0   # 0x1bce
        MOVI             R12, 0   # 0x1bd2
        MOVI             R11, 0   # 0x1bd6
        C_BRA            L1bf0   # 0x1bda
L1bdc:  C_ADD            R9, R1   # 0x1bdc
        LD_LOCAL         R2, 36   # 0x1bde
        C_ADDI           R2, 1   # 0x1be2
        ST_LOCAL         R2, 36   # 0x1be4
        SETP_NE_NP       P0, R0, R2, R1   # 0x1be8
        BRA_PRED         4, L1ce0   # 0x1bec
L1bf0:  LD_LOCAL         R2, 20   # 0x1bf0
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1bf4
        BRA_PRED         0, L1c86   # 0x1bf8
        MOVI             R15, 0   # 0x1bfc
        C_MOV            R3, R12   # 0x1c00
        LD_LOCAL         R2, 16   # 0x1c02
        LD_LOCAL         R2, 28   # 0x1c06
        C_MOV            R8, R14   # 0x1c0a
L1c0c:  ST_LOCAL         R8, 32   # 0x1c0c
        C_MOV            R14, R9   # 0x1c10
        ADD              R9, R14, R15, R0   # 0x1c12
        C_SHLI           R9, 2   # 0x1c16
        LD_LOCAL         R2, 16   # 0x1c18
        C_ADD            R9, R2   # 0x1c1c
        LD_LOCAL         R5, 12   # 0x1c1e
        LD_GLOBAL_IDX    R2, R5, R9, 0, 0   # 0x1c22
        C_ADDI           R9, 4   # 0x1c26
        LD_GLOBAL_IDX    R12, R5, R9, 0, 0   # 0x1c28
        SETP_LT_NP       P0, R0, R2, R12   # 0x1c2c
        MOVI             R9, 0   # 0x1c30
        ADDI_P           R9, 0, R9, 1   # 0x1c34
        C_ADD            R11, R2   # 0x1c38
        LD_LOCAL         R8, 28   # 0x1c3a
        SETP_LT_NP       P0, R0, R8, R11   # 0x1c3e
        MOVI             R7, 0   # 0x1c42
        MOV_P            R11, 0, R7, R0, R0   # 0x1c46
        C_ADD            R11, R12   # 0x1c4a
        SETP_LT_NP       P1, R0, R8, R11   # 0x1c4c
        MOV_P            R11, 1, R7, R0, R0   # 0x1c50
        MOVI             R5, 10   # 0x1c54
        MOV_P            R9, 1, R5, R0, R0   # 0x1c58
        SETP_LT_NP       P1, R0, R3, R2   # 0x1c5c
        MOVI             R2, 0   # 0x1c60
        ADDI_P           R2, 1, R2, 1   # 0x1c64
        MOV_P            R2, 0, R5, R0, R0   # 0x1c68
        LD_LOCAL         R3, 32   # 0x1c6c
        C_ADD            R2, R3   # 0x1c70
        ADD              R8, R9, R2, R0   # 0x1c72
        C_MOV            R9, R14   # 0x1c76
        C_ADDI           R15, 2   # 0x1c78
        SETP_NE_NP       P0, R0, R10, R15   # 0x1c7a
        C_MOV            R3, R12   # 0x1c7e
        BRA_PRED         0, L1c0c   # 0x1c80
        C_BRA            L1c8c   # 0x1c84
L1c86:  MOVI             R15, 0   # 0x1c86
        C_MOV            R8, R14   # 0x1c8a
L1c8c:  LD_LOCAL         R2, 24   # 0x1c8c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1c90
        MOVI             R5, 0   # 0x1c94
        MOVI             R7, 10   # 0x1c98
        C_MOV            R14, R8   # 0x1c9c
        LD_LOCAL         R8, 12   # 0x1c9e
        BRA_PRED         0, L1bdc   # 0x1ca2
        LD_LOCAL         R2, 36   # 0x1ca6
        C_MUL_LO         R2, R1   # 0x1caa
        C_ADD            R2, R15   # 0x1cac
        C_SHLI           R2, 2   # 0x1cae
        LD_LOCAL         R3, 16   # 0x1cb0
        C_ADD            R2, R3   # 0x1cb4
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x1cb6
        C_ADD            R11, R2   # 0x1cba
        LD_LOCAL         R3, 28   # 0x1cbc
        SETP_LT_NP       P0, R0, R3, R11   # 0x1cc0
        MOV_P            R11, 0, R5, R0, R0   # 0x1cc4
        SETP_LT_NP       P1, R0, R12, R2   # 0x1cc8
        MOVI             R3, 0   # 0x1ccc
        ADDI_P           R3, 1, R3, 1   # 0x1cd0
        MOV_P            R3, 0, R7, R0, R0   # 0x1cd4
        C_ADD            R14, R3   # 0x1cd8
        C_MOV            R12, R2   # 0x1cda
        BRA              L1bdc   # 0x1cdc
L1ce0:  ST_LOCAL         R14, 32   # 0x1ce0
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1ce4
        SHLI             R2, R1, 1   # 0x1ce8
        MOVI             R14, 0   # 0x1cec
        BRA_PRED         0, L1ee6   # 0x1cf0
        MOVI             R5, 0   # 0x1cf4
        MOVI             R7, 0   # 0x1cf8
        C_BRA            L1d0e   # 0x1cfc
L1cfe:  C_ADD            R5, R1   # 0x1cfe
        LD_LOCAL         R7, 36   # 0x1d00
        C_ADDI           R7, 1   # 0x1d04
        SETP_NE_NP       P0, R0, R7, R1   # 0x1d06
        BRA_PRED         4, L1dbc   # 0x1d0a
L1d0e:  ST_LOCAL         R7, 36   # 0x1d0e
        MUL_LO           R15, R7, R1, R0   # 0x1d12
        MOVI             R12, 0   # 0x1d16
        C_BRA            L1d3a   # 0x1d1a
L1d1c:  ADD              R3, R12, R15, R0   # 0x1d1c
        C_SHLI           R3, 2   # 0x1d20
        LD_LOCAL         R14, 16   # 0x1d22
        C_ADD            R3, R14   # 0x1d26
        LD_LOCAL         R8, 12   # 0x1d28
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1d2c
        C_ADDI           R12, 1   # 0x1d30
        SETP_NE_NP       P0, R0, R12, R1   # 0x1d32
        BRA_PRED         4, L1cfe   # 0x1d36
L1d3a:  LD_LOCAL         R3, 20   # 0x1d3a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1d3e
        BRA_PRED         0, L1d8c   # 0x1d42
        MOVI             R9, 0   # 0x1d46
        C_MOV            R3, R12   # 0x1d4a
        MOVI             R7, 0   # 0x1d4c
L1d50:  ADD              R11, R5, R9, R0   # 0x1d50
        C_SHLI           R11, 1   # 0x1d54
        C_ADD            R11, R4   # 0x1d56
        SHLI             R8, R3, 1   # 0x1d58
        C_ADD            R8, R6   # 0x1d5c
        SZ_GLOBAL_LD_S16 R8, R13, R8, 0, 0   # 0x1d5e
        SZ_GLOBAL_LD_S16 R14, R0, R11, 0, 0   # 0x1d62
        MAD_ACC          R7, R8, R14   # 0x1d66
        ADD              R14, R1, R3, R0   # 0x1d68
        C_SHLI           R14, 1   # 0x1d6c
        C_ADD            R14, R6   # 0x1d6e
        SZ_GLOBAL_LD_S16 R14, R13, R14, 0, 0   # 0x1d70
        ADDI             R8, R11, 2   # 0x1d74
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1d78
        MAD_ACC          R7, R14, R8   # 0x1d7c
        C_ADD            R3, R2   # 0x1d7e
        C_ADDI           R9, 2   # 0x1d80
        SETP_NE_NP       P0, R0, R10, R9   # 0x1d82
        BRA_PRED         0, L1d50   # 0x1d86
        C_BRA            L1d94   # 0x1d8a
L1d8c:  MOVI             R9, 0   # 0x1d8c
        MOVI             R7, 0   # 0x1d90
L1d94:  LD_LOCAL         R3, 24   # 0x1d94
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1d98
        BRA_PRED         0, L1d1c   # 0x1d9c
        MADLO            R3, R9, R1, R12   # 0x1da0
        C_SHLI           R3, 1   # 0x1da4
        C_ADD            R3, R6   # 0x1da6
        SZ_GLOBAL_LD_S16 R3, R13, R3, 0, 0   # 0x1da8
        ADD              R14, R9, R15, R0   # 0x1dac
        C_SHLI           R14, 1   # 0x1db0
        C_ADD            R14, R4   # 0x1db2
        SZ_GLOBAL_LD_S16 R14, R0, R14, 0, 0   # 0x1db4
        MAD_ACC          R7, R3, R14   # 0x1db8
        C_BRA            L1d1c   # 0x1dba
L1dbc:  MOVI             R9, 0   # 0x1dbc
        MOVI             R3, 0   # 0x1dc0
        ST_LOCAL         R3, 44   # 0x1dc4
        MOVI             R14, 0   # 0x1dc8
        MOVI             R12, 0   # 0x1dcc
        MOVI             R5, 0   # 0x1dd0
        LD_LOCAL         R7, 16   # 0x1dd4
        C_BRA            L1df2   # 0x1dd8
L1dda:  LD_LOCAL         R9, 40   # 0x1dda
        C_ADD            R9, R1   # 0x1dde
        LD_LOCAL         R3, 44   # 0x1de0
        C_ADDI           R3, 1   # 0x1de4
        ST_LOCAL         R3, 44   # 0x1de6
        SETP_NE_NP       P0, R0, R3, R1   # 0x1dea
        BRA_PRED         4, L1ee6   # 0x1dee
L1df2:  ST_LOCAL         R9, 40   # 0x1df2
        LD_LOCAL         R3, 20   # 0x1df6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1dfa
        BRA_PRED         0, L1e94   # 0x1dfe
        MOVI             R9, 0   # 0x1e02
        C_MOV            R3, R12   # 0x1e06
        LD_LOCAL         R15, 28   # 0x1e08
        LD_LOCAL         R15, 40   # 0x1e0c
L1e10:  ST_LOCAL         R14, 36   # 0x1e10
        LD_LOCAL         R14, 40   # 0x1e14
        C_ADD            R14, R9   # 0x1e18
        C_SHLI           R14, 2   # 0x1e1a
        C_ADD            R14, R7   # 0x1e1c
        LD_LOCAL         R7, 12   # 0x1e1e
        LD_GLOBAL_IDX    R8, R7, R14, 0, 0   # 0x1e22
        C_ADDI           R14, 4   # 0x1e26
        LD_LOCAL         R7, 12   # 0x1e28
        LD_GLOBAL_IDX    R12, R7, R14, 0, 0   # 0x1e2c
        LD_LOCAL         R15, 16   # 0x1e30
        SETP_LT_NP       P0, R0, R8, R12   # 0x1e34
        MOVI             R14, 0   # 0x1e38
        ADDI_P           R14, 0, R14, 1   # 0x1e3c
        C_ADD            R5, R8   # 0x1e40
        LD_LOCAL         R7, 28   # 0x1e42
        SETP_LT_NP       P0, R0, R7, R5   # 0x1e46
        MOVI             R11, 0   # 0x1e4a
        MOV_P            R5, 0, R11, R0, R0   # 0x1e4e
        C_ADD            R5, R12   # 0x1e52
        SETP_LT_NP       P1, R0, R7, R5   # 0x1e54
        C_MOV            R7, R15   # 0x1e58
        MOVI             R15, 0   # 0x1e5a
        MOV_P            R5, 1, R15, R0, R0   # 0x1e5e
        MOVI             R15, 10   # 0x1e62
        MOV_P            R14, 1, R15, R0, R0   # 0x1e66
        SETP_LT_NP       P1, R0, R3, R8   # 0x1e6a
        LD_LOCAL         R8, 12   # 0x1e6e
        MOVI             R3, 0   # 0x1e72
        ADDI_P           R3, 1, R3, 1   # 0x1e76
        MOV_P            R3, 0, R15, R0, R0   # 0x1e7a
        LD_LOCAL         R15, 36   # 0x1e7e
        C_ADD            R3, R15   # 0x1e82
        C_ADD            R14, R3   # 0x1e84
        C_ADDI           R9, 2   # 0x1e86
        SETP_NE_NP       P0, R0, R10, R9   # 0x1e88
        C_MOV            R3, R12   # 0x1e8c
        BRA_PRED         0, L1e10   # 0x1e8e
        C_BRA            L1e98   # 0x1e92
L1e94:  MOVI             R9, 0   # 0x1e94
L1e98:  LD_LOCAL         R3, 24   # 0x1e98
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e9c
        MOVI             R11, 0   # 0x1ea0
        MOVI             R15, 10   # 0x1ea4
        BRA_PRED         0, L1dda   # 0x1ea8
        LD_LOCAL         R3, 44   # 0x1eac
        C_MUL_LO         R3, R1   # 0x1eb0
        C_ADD            R3, R9   # 0x1eb2
        C_SHLI           R3, 2   # 0x1eb4
        C_ADD            R3, R7   # 0x1eb6
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1eb8
        C_ADD            R5, R3   # 0x1ebc
        C_MOV            R9, R14   # 0x1ebe
        LD_LOCAL         R14, 28   # 0x1ec0
        SETP_LT_NP       P0, R0, R14, R5   # 0x1ec4
        MOV_P            R5, 0, R11, R0, R0   # 0x1ec8
        SETP_LT_NP       P1, R0, R12, R3   # 0x1ecc
        MOVI             R14, 0   # 0x1ed0
        ADDI_P           R14, 1, R14, 1   # 0x1ed4
        MOV_P            R14, 0, R15, R0, R0   # 0x1ed8
        C_ADD            R9, R14   # 0x1edc
        C_MOV            R14, R9   # 0x1ede
        C_MOV            R12, R3   # 0x1ee0
        BRA              L1dda   # 0x1ee2
L1ee6:  ST_LOCAL         R14, 36   # 0x1ee6
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1eea
        MOVI             R14, 0   # 0x1eee
        BRA_PRED         0, L20ec   # 0x1ef2
        MOVI             R5, 0   # 0x1ef6
        MOVI             R7, 0   # 0x1efa
        C_BRA            L1f10   # 0x1efe
L1f00:  C_ADD            R5, R1   # 0x1f00
        LD_LOCAL         R7, 40   # 0x1f02
        C_ADDI           R7, 1   # 0x1f06
        SETP_NE_NP       P0, R0, R7, R1   # 0x1f08
        BRA_PRED         4, L1fea   # 0x1f0c
L1f10:  ST_LOCAL         R7, 40   # 0x1f10
        MUL_LO           R11, R7, R1, R0   # 0x1f14
        MOVI             R3, 0   # 0x1f18
        C_BRA            L1f3c   # 0x1f1c
L1f1e:  ADD              R7, R3, R11, R0   # 0x1f1e
        C_SHLI           R7, 2   # 0x1f22
        LD_LOCAL         R14, 16   # 0x1f24
        C_ADD            R7, R14   # 0x1f28
        LD_LOCAL         R8, 12   # 0x1f2a
        ST_GLOBAL_IDX    R15, R8, R7, 0, 0   # 0x1f2e
        C_ADDI           R3, 1   # 0x1f32
        SETP_NE_NP       P0, R0, R3, R1   # 0x1f34
        BRA_PRED         4, L1f00   # 0x1f38
L1f3c:  LD_LOCAL         R7, 20   # 0x1f3c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1f40
        BRA_PRED         0, L1fac   # 0x1f44
        MOVI             R9, 0   # 0x1f48
        C_MOV            R12, R3   # 0x1f4c
        MOVI             R15, 0   # 0x1f4e
L1f52:  ADD              R14, R5, R9, R0   # 0x1f52
        C_SHLI           R14, 1   # 0x1f56
        C_ADD            R14, R4   # 0x1f58
        SHLI             R8, R12, 1   # 0x1f5a
        C_ADD            R8, R6   # 0x1f5e
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x1f60
        SZ_GLOBAL_LD_U16 R7, R0, R14, 0, 0   # 0x1f64
        C_MUL_LO         R7, R8   # 0x1f68
        SHRI             R8, R7, 5   # 0x1f6a
        ANDI             R8, R8, 127   # 0x1f6e
        C_SHRI           R7, 2   # 0x1f72
        C_ANDI           R7, 15   # 0x1f74
        MADLO            R7, R7, R8, R15   # 0x1f76
        ADD              R15, R1, R12, R0   # 0x1f7a
        C_SHLI           R15, 1   # 0x1f7e
        C_ADD            R15, R6   # 0x1f80
        SZ_GLOBAL_LD_U16 R15, R13, R15, 0, 0   # 0x1f82
        C_ADDI           R14, 2   # 0x1f86
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x1f88
        C_MUL_LO         R14, R15   # 0x1f8c
        SHRI             R15, R14, 5   # 0x1f8e
        ANDI             R15, R15, 127   # 0x1f92
        C_SHRI           R14, 2   # 0x1f96
        C_ANDI           R14, 15   # 0x1f98
        MADLO            R15, R14, R15, R7   # 0x1f9a
        C_ADD            R12, R2   # 0x1f9e
        C_ADDI           R9, 2   # 0x1fa0
        SETP_NE_NP       P0, R0, R10, R9   # 0x1fa2
        BRA_PRED         0, L1f52   # 0x1fa6
        C_BRA            L1fb4   # 0x1faa
L1fac:  MOVI             R9, 0   # 0x1fac
        MOVI             R15, 0   # 0x1fb0
L1fb4:  LD_LOCAL         R7, 24   # 0x1fb4
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1fb8
        BRA_PRED         0, L1f1e   # 0x1fbc
        MADLO            R7, R9, R1, R3   # 0x1fc0
        C_SHLI           R7, 1   # 0x1fc4
        C_ADD            R7, R6   # 0x1fc6
        SZ_GLOBAL_LD_U16 R7, R13, R7, 0, 0   # 0x1fc8
        ADD              R14, R9, R11, R0   # 0x1fcc
        C_SHLI           R14, 1   # 0x1fd0
        C_ADD            R14, R4   # 0x1fd2
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x1fd4
        C_MUL_LO         R7, R14   # 0x1fd8
        SHRI             R14, R7, 5   # 0x1fda
        ANDI             R14, R14, 127   # 0x1fde
        C_SHRI           R7, 2   # 0x1fe2
        C_ANDI           R7, 15   # 0x1fe4
        MAD_ACC          R15, R7, R14   # 0x1fe6
        C_BRA            L1f1e   # 0x1fe8
L1fea:  MOVI             R11, 0   # 0x1fea
        MOVI             R6, 0   # 0x1fee
        MOVI             R15, 0   # 0x1ff2
        MOVI             R14, 0   # 0x1ff6
        MOVI             R13, 0   # 0x1ffa
        MOVI             R12, 0   # 0x1ffe
        C_BRA            L2010   # 0x2002
L2004:  C_ADD            R6, R1   # 0x2004
        C_ADDI           R15, 1   # 0x2006
        SETP_NE_NP       P0, R0, R15, R1   # 0x2008
        BRA_PRED         4, L20ec   # 0x200c
L2010:  ST_LOCAL         R15, 40   # 0x2010
        LD_LOCAL         R3, 20   # 0x2014
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2018
        BRA_PRED         0, L209e   # 0x201c
        MOVI             R9, 0   # 0x2020
        C_MOV            R3, R13   # 0x2024
        LD_LOCAL         R2, 16   # 0x2026
        LD_LOCAL         R2, 28   # 0x202a
L202e:  ADD              R7, R6, R9, R0   # 0x202e
        C_SHLI           R7, 2   # 0x2032
        LD_LOCAL         R5, 16   # 0x2034
        C_ADD            R7, R5   # 0x2038
        C_MOV            R5, R14   # 0x203a
        LD_GLOBAL_IDX    R14, R8, R7, 0, 0   # 0x203c
        C_ADDI           R7, 4   # 0x2040
        LD_GLOBAL_IDX    R13, R8, R7, 0, 0   # 0x2042
        SETP_LT_NP       P0, R0, R14, R13   # 0x2046
        MOVI             R7, 0   # 0x204a
        ADDI_P           R7, 0, R7, 1   # 0x204e
        ADD              R8, R14, R12, R0   # 0x2052
        SETP_LT_NP       P0, R0, R2, R8   # 0x2056
        MOVI             R11, 0   # 0x205a
        MOV_P            R8, 0, R11, R0, R0   # 0x205e
        ADD              R12, R13, R8, R0   # 0x2062
        SETP_LT_NP       P1, R0, R2, R12   # 0x2066
        LD_LOCAL         R8, 12   # 0x206a
        MOV_P            R12, 1, R11, R0, R0   # 0x206e
        MOVI             R15, 10   # 0x2072
        MOV_P            R7, 1, R15, R0, R0   # 0x2076
        SETP_LT_NP       P1, R0, R3, R14   # 0x207a
        MOVI             R3, 0   # 0x207e
        ADDI_P           R3, 1, R3, 1   # 0x2082
        MOV_P            R3, 0, R15, R0, R0   # 0x2086
        C_ADD            R3, R5   # 0x208a
        ADD              R14, R7, R3, R0   # 0x208c
        C_ADDI           R9, 2   # 0x2090
        SETP_NE_NP       P0, R0, R10, R9   # 0x2092
        C_MOV            R3, R13   # 0x2096
        BRA_PRED         0, L202e   # 0x2098
        C_BRA            L20a6   # 0x209c
L209e:  MOVI             R9, 0   # 0x209e
        LD_LOCAL         R2, 28   # 0x20a2
L20a6:  LD_LOCAL         R3, 24   # 0x20a6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20aa
        MOVI             R5, 10   # 0x20ae
        LD_LOCAL         R15, 40   # 0x20b2
        BRA_PRED         0, L2004   # 0x20b6
        MUL_LO           R3, R15, R1, R0   # 0x20ba
        C_ADD            R3, R9   # 0x20be
        C_SHLI           R3, 2   # 0x20c0
        LD_LOCAL         R7, 16   # 0x20c2
        C_ADD            R3, R7   # 0x20c6
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x20c8
        C_ADD            R12, R3   # 0x20cc
        SETP_LT_NP       P0, R0, R2, R12   # 0x20ce
        MOV_P            R12, 0, R11, R0, R0   # 0x20d2
        SETP_LT_NP       P1, R0, R13, R3   # 0x20d6
        MOVI             R7, 0   # 0x20da
        ADDI_P           R7, 1, R7, 1   # 0x20de
        MOV_P            R7, 0, R5, R0, R0   # 0x20e2
        C_ADD            R14, R7   # 0x20e6
        C_MOV            R13, R3   # 0x20e8
        C_BRA            L2004   # 0x20ea
L20ec:  C_MOV            R10, R14   # 0x20ec
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x20ee
        LD_LOCAL         R8, 48   # 0x20f2
        LD_LOCAL         R9, 52   # 0x20f6
        BRA_PRED         0, L2198   # 0x20fa
        MOVI             R2, 0   # 0x20fe
        ANDI             R3, R1, 3   # 0x2102
        MOVI             R5, 0   # 0x2106
        C_BRA            L2118   # 0x210a
L210c:  C_ADD            R2, R1   # 0x210c
        C_ADDI           R5, 1   # 0x210e
        SETP_NE_NP       P0, R0, R5, R1   # 0x2110
        BRA_PRED         4, L2198   # 0x2114
L2118:  LD_LOCAL         R6, 20   # 0x2118
        SETP_LT_U_NPI    P0, R0, R6, 3   # 0x211c
        MOVI             R6, 0   # 0x2120
        BRA_PRED         0, L216c   # 0x2124
L2128:  ADD              R7, R2, R6, R0   # 0x2128
        C_SHLI           R7, 1   # 0x212c
        C_ADD            R7, R4   # 0x212e
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x2130
        C_SUB            R14, R8   # 0x2134
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x2136
        ADDI             R14, R7, 2   # 0x213a
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x213e
        C_SUB            R15, R8   # 0x2142
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2144
        ADDI             R14, R7, 4   # 0x2148
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x214c
        C_SUB            R15, R8   # 0x2150
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2152
        C_ADDI           R7, 6   # 0x2156
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x2158
        C_SUB            R14, R8   # 0x215c
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x215e
        C_ADDI           R6, 4   # 0x2162
        SETP_NE_NP       P0, R0, R9, R6   # 0x2164
        BRA_PRED         0, L2128   # 0x2168
L216c:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x216c
        BRA_PRED         0, L210c   # 0x2170
        C_ADD            R6, R2   # 0x2174
        C_MOV            R14, R3   # 0x2176
L2178:  SHLI             R7, R6, 1   # 0x2178
        C_ADD            R7, R4   # 0x217c
        SZ_GLOBAL_LD_U16 R15, R0, R7, 0, 0   # 0x217e
        C_SUB            R15, R8   # 0x2182
        SZ_GLOBAL_ST_16  R15, R0, R7, 0, 0   # 0x2184
        C_ADDI           R6, 1   # 0x2188
        ADDI             R14, R14, -1   # 0x218a
        SETP_NE_NPI      P0, R0, R14, 0   # 0x218e
        BRA_PRED         0, L2178   # 0x2192
        C_BRA            L210c   # 0x2196
L2198:  LD_LOCAL         R0, 64   # 0x2198
        SHLI             R0, R0, 16   # 0x219c
        SRAI             R1, R0, 16   # 0x21a0
        MOVI             R2, 0   # 0x21a4
        CALL             R14, 129626   # 0x21a8
        C_MOV            R2, R1   # 0x21ac
        LD_LOCAL         R0, 32   # 0x21ae
        SHLI             R0, R0, 16   # 0x21b2
        SRAI             R1, R0, 16   # 0x21b6
        CALL             R14, 129617   # 0x21ba
        C_MOV            R2, R1   # 0x21be
        LD_LOCAL         R0, 36   # 0x21c0
        SHLI             R0, R0, 16   # 0x21c4
        SRAI             R1, R0, 16   # 0x21c8
        CALL             R14, 129608   # 0x21cc
        C_MOV            R2, R1   # 0x21d0
        SHLI             R0, R10, 16   # 0x21d2
        SRAI             R1, R0, 16   # 0x21d6
        CALL             R14, 129601   # 0x21da
        MOVI             R0, 65535   # 0x21de
        LD_LOCAL         R2, 60   # 0x21e2
        C_AND            R2, R0   # 0x21e6
        SHLI             R0, R1, 16   # 0x21e8
        SRAI             R1, R0, 16   # 0x21ec
        CALL             R14, 129590   # 0x21f0
        LD_LOCAL         R14, 56   # 0x21f4
        LD_LOCAL         R13, 92   # 0x21f8
        LD_LOCAL         R12, 88   # 0x21fc
        LD_LOCAL         R11, 84   # 0x2200
        LD_LOCAL         R10, 80   # 0x2204
        LD_LOCAL         R9, 76   # 0x2208
        LD_LOCAL         R8, 72   # 0x220c
        C_RET            224   # 0x2210
        XOR              R0, R2, R1, R0   # 0x2212
        C_ANDI           R0, 1   # 0x2216
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2218
        C_SHRI           R2, 1   # 0x221c
        MOVI48           R3, 4294942721   # 0x221e
        XOR              R0, R2, R3, R0   # 0x2224
        MOV_P            R2, 0, R0, R0, R0   # 0x2228
        SHRI             R0, R1, 1   # 0x222c
        C_XOR            R0, R2   # 0x2230
        C_ANDI           R0, 1   # 0x2232
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2234
        C_SHRI           R2, 1   # 0x2238
        MOVI             R0, 32767   # 0x223a
        C_AND            R2, R0   # 0x223e
        XOR              R4, R2, R3, R0   # 0x2240
        MOV_P            R2, 0, R4, R0, R0   # 0x2244
        SHRI             R4, R1, 2   # 0x2248
        C_XOR            R4, R2   # 0x224c
        C_ANDI           R4, 1   # 0x224e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2250
        C_SHRI           R2, 1   # 0x2254
        C_AND            R2, R0   # 0x2256
        XOR              R4, R2, R3, R0   # 0x2258
        MOV_P            R2, 0, R4, R0, R0   # 0x225c
        SHRI             R4, R1, 3   # 0x2260
        C_XOR            R4, R2   # 0x2264
        C_ANDI           R4, 1   # 0x2266
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2268
        C_SHRI           R2, 1   # 0x226c
        C_AND            R2, R0   # 0x226e
        XOR              R4, R2, R3, R0   # 0x2270
        MOV_P            R2, 0, R4, R0, R0   # 0x2274
        SHRI             R4, R1, 4   # 0x2278
        C_XOR            R4, R2   # 0x227c
        C_ANDI           R4, 1   # 0x227e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2280
        C_SHRI           R2, 1   # 0x2284
        C_AND            R2, R0   # 0x2286
        XOR              R4, R2, R3, R0   # 0x2288
        MOV_P            R2, 0, R4, R0, R0   # 0x228c
        SHRI             R4, R1, 5   # 0x2290
        C_XOR            R4, R2   # 0x2294
        C_ANDI           R4, 1   # 0x2296
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2298
        C_SHRI           R2, 1   # 0x229c
        C_AND            R2, R0   # 0x229e
        XOR              R4, R2, R3, R0   # 0x22a0
        MOV_P            R2, 0, R4, R0, R0   # 0x22a4
        SHRI             R4, R1, 6   # 0x22a8
        C_XOR            R4, R2   # 0x22ac
        C_ANDI           R4, 1   # 0x22ae
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22b0
        C_SHRI           R2, 1   # 0x22b4
        C_AND            R2, R0   # 0x22b6
        XOR              R4, R2, R3, R0   # 0x22b8
        MOV_P            R2, 0, R4, R0, R0   # 0x22bc
        ANDI             R4, R1, 128   # 0x22c0
        C_SHRI           R4, 7   # 0x22c4
        ANDI             R5, R2, 1   # 0x22c6
        SETP_EQ_NP       P0, R0, R4, R5   # 0x22ca
        C_SHRI           R2, 1   # 0x22ce
        C_AND            R2, R0   # 0x22d0
        XOR              R4, R2, R3, R0   # 0x22d2
        MOV_P            R4, 0, R2, R0, R0   # 0x22d6
        SHRI             R2, R1, 8   # 0x22da
        C_XOR            R2, R4   # 0x22de
        C_ANDI           R2, 1   # 0x22e0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x22e2
        C_SHRI           R4, 1   # 0x22e6
        AND              R2, R4, R0, R0   # 0x22e8
        XOR              R4, R2, R3, R0   # 0x22ec
        MOV_P            R2, 0, R4, R0, R0   # 0x22f0
        SHRI             R4, R1, 9   # 0x22f4
        C_XOR            R4, R2   # 0x22f8
        C_ANDI           R4, 1   # 0x22fa
        SETP_NE_NPI      P0, R0, R4, 0   # 0x22fc
        C_SHRI           R2, 1   # 0x2300
        C_AND            R2, R0   # 0x2302
        XOR              R4, R2, R3, R0   # 0x2304
        MOV_P            R2, 0, R4, R0, R0   # 0x2308
        SHRI             R4, R1, 10   # 0x230c
        C_XOR            R4, R2   # 0x2310
        C_ANDI           R4, 1   # 0x2312
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2314
        C_SHRI           R2, 1   # 0x2318
        C_AND            R2, R0   # 0x231a
        XOR              R4, R2, R3, R0   # 0x231c
        MOV_P            R2, 0, R4, R0, R0   # 0x2320
        SHRI             R4, R1, 11   # 0x2324
        C_XOR            R4, R2   # 0x2328
        C_ANDI           R4, 1   # 0x232a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x232c
        C_SHRI           R2, 1   # 0x2330
        C_AND            R2, R0   # 0x2332
        XOR              R4, R2, R3, R0   # 0x2334
        MOV_P            R2, 0, R4, R0, R0   # 0x2338
        SHRI             R4, R1, 12   # 0x233c
        C_XOR            R4, R2   # 0x2340
        C_ANDI           R4, 1   # 0x2342
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2344
        C_SHRI           R2, 1   # 0x2348
        C_AND            R2, R0   # 0x234a
        XOR              R4, R2, R3, R0   # 0x234c
        MOV_P            R2, 0, R4, R0, R0   # 0x2350
        SHRI             R4, R1, 13   # 0x2354
        C_XOR            R4, R2   # 0x2358
        C_ANDI           R4, 1   # 0x235a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x235c
        C_SHRI           R2, 1   # 0x2360
        C_AND            R2, R0   # 0x2362
        XOR              R4, R2, R3, R0   # 0x2364
        MOV_P            R2, 0, R4, R0, R0   # 0x2368
        SHRI             R4, R1, 14   # 0x236c
        C_XOR            R4, R2   # 0x2370
        C_SHRI           R2, 1   # 0x2372
        C_AND            R2, R0   # 0x2374
        C_XOR            R3, R2   # 0x2376
        C_ANDI           R4, 1   # 0x2378
        SETP_NE_NPI      P0, R0, R4, 0   # 0x237a
        MOV_P            R2, 0, R3, R0, R0   # 0x237e
        C_SHRI           R1, 15   # 0x2382
        ANDI             R3, R2, 1   # 0x2384
        SETP_EQ_NP       P0, R0, R1, R3   # 0x2388
        C_SHRI           R2, 1   # 0x238c
        C_AND            R0, R2   # 0x238e
        MOVI             R1, 40961   # 0x2390
        C_XOR            R1, R0   # 0x2394
        MOV_P            R1, 0, R0, R0, R0   # 0x2396
        C_RET            224   # 0x239a
        MOVI             R15, 2   # 0x239c
        LD_GLOBAL        R15, R15, 24   # 0x23a0
        SRD              R0, 3   # 0x23a4
        C_ADD            R15, R0   # 0x23a6
        ST_LOCAL         R8, 176   # 0x23a8
        ST_LOCAL         R9, 180   # 0x23ac
        ST_LOCAL         R10, 184   # 0x23b0
        ST_LOCAL         R11, 188   # 0x23b4
        ST_LOCAL         R12, 192   # 0x23b8
        ST_LOCAL         R13, 196   # 0x23bc
        ST_LOCAL         R14, 168   # 0x23c0
        C_MOV            R14, R3   # 0x23c4
        ST_LOCAL         R2, 116   # 0x23c6
        ST_LOCAL         R1, 120   # 0x23ca
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x23ce
        SHLI             R0, R0, 16   # 0x23d2
        LD_GLOBAL_IDX    R4, R1, R2, 0, 56   # 0x23d6
        SHRI             R3, R4, 16   # 0x23da
        OR               R12, R0, R3, R0   # 0x23de
        MOVI             R0, 65535   # 0x23e2
        AND              R6, R4, R0, R0   # 0x23e6
        SZ_GLOBAL_LD_S16 R1, R1, R2, 0, 4   # 0x23ea
        SETP_LT_NPI      P0, R0, R1, 1   # 0x23ee
        BRA_PRED         0, L26b4   # 0x23f2
        MOVI             R4, 0   # 0x23f6
        ADDI             R2, R1, 255   # 0x23fa
        ST_LOCAL         R2, 104   # 0x23fe
        MOVI             R5, 0   # 0x2402
        MOVI             R7, 0   # 0x2406
        MOVI             R2, 0   # 0x240a
        ST_LOCAL         R2, 96   # 0x240e
        ST_LOCAL         R14, 100   # 0x2412
        C_MOV            R3, R14   # 0x2416
        C_BRA            L247c   # 0x2418
L241a:  C_MOV            R12, R14   # 0x241a
        C_MOV            R6, R8   # 0x241c
        LD_GLOBAL_IDX    R2, R12, R6, 0, 0   # 0x241e
        LD_GLOBAL_IDX    R6, R12, R6, 0, 4   # 0x2422
        SHLI             R6, R6, 16   # 0x2426
        SHRI             R9, R2, 16   # 0x242a
        C_OR             R6, R9   # 0x242e
        C_AND            R2, R0   # 0x2430
        LD_GLOBAL_IDX    R9, R6, R2, 0, 8   # 0x2432
        LD_GLOBAL_IDX    R2, R6, R2, 0, 12   # 0x2436
        SHLI             R2, R2, 16   # 0x243a
        SHRI             R6, R9, 16   # 0x243e
        C_OR             R2, R6   # 0x2442
        AND              R6, R9, R0, R0   # 0x2444
        SZ_GLOBAL_LD_U16 R2, R2, R6, 0, 0   # 0x2448
        LD_LOCAL         R6, 96   # 0x244c
        C_ADDI           R6, 1   # 0x2450
        ST_LOCAL         R6, 96   # 0x2452
        C_SHRI           R2, 8   # 0x2456
        ANDI             R11, R2, 1   # 0x2458
L245c:  AND              R2, R1, R0, R0   # 0x245c
        C_ADDI           R4, 1   # 0x2460
        AND              R6, R4, R0, R0   # 0x2462
        SETP_NE_NP       P0, R0, R6, R2   # 0x2466
        C_ADD            R5, R11   # 0x246a
        MOVI             R2, 32768   # 0x246c
        C_ANDN           R2, R3   # 0x2470
        C_SHRI           R2, 15   # 0x2472
        C_ADD            R3, R2   # 0x2474
        C_MOV            R6, R8   # 0x2476
        BRA_PRED         4, L269a   # 0x2478
L247c:  SHLI             R2, R12, 16   # 0x247c
        AND              R9, R2, R6, R0   # 0x2480
        ADD              R10, R2, R6, R0   # 0x2484
        C_OR             R2, R6   # 0x2488
        C_ANDN           R2, R10   # 0x248a
        C_OR             R2, R9   # 0x248c
        SHRI             R2, R2, 31   # 0x248e
        SHRI             R9, R12, 16   # 0x2492
        C_ADD            R2, R9   # 0x2496
        OR               R11, R10, R2, R0   # 0x2498
        SHLI             R2, R3, 16   # 0x249c
        SRAI             R2, R2, 16   # 0x24a0
        MOVI48           R14, 4294967295   # 0x24a4
        SETP_LT_NP       P0, R0, R14, R2   # 0x24aa
        BRA_PRED         4, L250e   # 0x24ae
        MOVI             R9, 0   # 0x24b2
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x24b6
        BRA_PRED         0, L25d4   # 0x24ba
        C_MOV            R14, R12   # 0x24be
        C_MOV            R8, R6   # 0x24c0
        C_MOV            R10, R6   # 0x24c2
L24c4:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x24c4
        LD_GLOBAL_IDX    R13, R12, R10, 0, 12   # 0x24c8
        SHLI             R13, R13, 16   # 0x24cc
        SHRI             R6, R2, 16   # 0x24d0
        C_OR             R6, R13   # 0x24d4
        C_MOV            R13, R3   # 0x24d6
        C_AND            R2, R0   # 0x24d8
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 2   # 0x24da
        AND              R6, R13, R0, R0   # 0x24de
        SETP_EQ_NP       P0, R0, R2, R6   # 0x24e2
        BRA_PRED         0, L256e   # 0x24e6
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x24ea
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x24ee
        SHRI             R10, R6, 16   # 0x24f2
        SHLI             R12, R2, 16   # 0x24f6
        C_OR             R12, R10   # 0x24fa
        C_AND            R2, R0   # 0x24fc
        C_OR             R2, R6   # 0x24fe
        AND              R10, R6, R0, R0   # 0x2500
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2504
        BRA_PRED         4, L24c4   # 0x2508
        C_BRA            L2568   # 0x250c
L250e:  MOVI             R9, 0   # 0x250e
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2512
        C_MOV            R14, R12   # 0x2516
        C_MOV            R8, R6   # 0x2518
        C_MOV            R10, R6   # 0x251a
        BRA_PRED         0, L2568   # 0x251c
L2520:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2520
        LD_GLOBAL_IDX    R6, R12, R10, 0, 12   # 0x2524
        SHLI             R6, R6, 16   # 0x2528
        SHRI             R13, R2, 16   # 0x252c
        C_OR             R6, R13   # 0x2530
        C_AND            R2, R0   # 0x2532
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 0   # 0x2534
        C_XOR            R2, R4   # 0x2538
        ANDI             R2, R2, 255   # 0x253a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x253e
        BRA_PRED         0, L256e   # 0x2542
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x2546
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x254a
        SHRI             R10, R6, 16   # 0x254e
        SHLI             R12, R2, 16   # 0x2552
        C_OR             R12, R10   # 0x2556
        C_AND            R2, R0   # 0x2558
        C_OR             R2, R6   # 0x255a
        AND              R10, R6, R0, R0   # 0x255c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2560
        BRA_PRED         0, L2520   # 0x2564
L2568:  MOVI             R10, 0   # 0x2568
        C_BRA            L2570   # 0x256c
L256e:  C_MOV            R9, R12   # 0x256e
L2570:  C_MOV            R12, R14   # 0x2570
        C_MOV            R6, R8   # 0x2572
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2574
        BRA_PRED         0, L25e0   # 0x2578
L257c:  MOVI             R14, 0   # 0x257c
        MOVI             R2, 0   # 0x2580
L2584:  C_MOV            R13, R6   # 0x2584
        C_MOV            R11, R12   # 0x2586
        SHLI             R6, R14, 16   # 0x2588
        AND              R12, R6, R2, R0   # 0x258c
        ADD              R8, R6, R2, R0   # 0x2590
        C_OR             R2, R6   # 0x2594
        C_ANDN           R2, R8   # 0x2596
        C_OR             R2, R12   # 0x2598
        SHRI             R2, R2, 31   # 0x259a
        SHRI             R6, R14, 16   # 0x259e
        C_ADD            R2, R6   # 0x25a2
        LD_GLOBAL_IDX    R6, R11, R13, 0, 0   # 0x25a4
        ST_GLOBAL_IDX    R8, R11, R13, 0, 0   # 0x25a8
        LD_GLOBAL_IDX    R14, R11, R13, 0, 4   # 0x25ac
        ST_GLOBAL_IDX    R2, R11, R13, 0, 4   # 0x25b0
        SHRI             R2, R6, 16   # 0x25b4
        SHLI             R12, R14, 16   # 0x25b8
        C_OR             R12, R2   # 0x25bc
        AND              R2, R14, R0, R0   # 0x25be
        C_OR             R2, R6   # 0x25c2
        C_AND            R6, R0   # 0x25c4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x25c6
        C_MOV            R14, R11   # 0x25ca
        C_MOV            R2, R13   # 0x25cc
        BRA_PRED         0, L2584   # 0x25ce
        C_BRA            L25e8   # 0x25d2
L25d4:  MOVI             R10, 0   # 0x25d4
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x25d8
        BRA_PRED         4, L257c   # 0x25dc
L25e0:  MOVI             R11, 0   # 0x25e0
        MOVI             R13, 0   # 0x25e4
L25e8:  C_MOV            R8, R13   # 0x25e8
        C_MOV            R14, R11   # 0x25ea
        SHLI             R2, R9, 16   # 0x25ec
        AND              R6, R2, R10, R0   # 0x25f0
        ADD              R11, R2, R10, R0   # 0x25f4
        C_OR             R2, R10   # 0x25f8
        C_ANDN           R2, R11   # 0x25fa
        C_OR             R2, R6   # 0x25fc
        SHRI             R2, R2, 31   # 0x25fe
        SHRI             R6, R9, 16   # 0x2602
        C_ADD            R2, R6   # 0x2606
        C_OR             R2, R11   # 0x2608
        SETP_NE_NPI      P0, R0, R2, 0   # 0x260a
        BRA_PRED         4, L241a   # 0x260e
        LD_GLOBAL_IDX    R2, R9, R10, 0, 12   # 0x2612
        SHLI             R2, R2, 16   # 0x2616
        LD_GLOBAL_IDX    R6, R9, R10, 0, 8   # 0x261a
        SHRI             R11, R6, 16   # 0x261e
        C_OR             R2, R11   # 0x2622
        C_AND            R6, R0   # 0x2624
        SZ_GLOBAL_LD_U16 R6, R2, R6, 0, 0   # 0x2626
        LD_GLOBAL_IDX    R12, R9, R10, 0, 4   # 0x262a
        LD_GLOBAL_IDX    R2, R9, R10, 0, 0   # 0x262e
        SHRI             R11, R6, 9   # 0x2632
        C_AND            R6, R11   # 0x2636
        AND              R11, R12, R0, R0   # 0x2638
        OR               R13, R2, R11, R0   # 0x263c
        C_ADDI           R7, 1   # 0x2640
        ANDI             R11, R6, 1   # 0x2642
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x2646
        BRA_PRED         0, L2694   # 0x264a
        SHRI             R6, R2, 16   # 0x264e
        SHLI             R12, R12, 16   # 0x2652
        C_OR             R6, R12   # 0x2656
        C_AND            R2, R0   # 0x2658
        LD_GLOBAL_IDX    R12, R6, R2, 0, 0   # 0x265a
        SZ_GLOBAL_LD_U16 R13, R6, R2, 0, 4   # 0x265e
        ST_GLOBAL_IDX    R13, R9, R10, 0, 4   # 0x2662
        ST_GLOBAL_IDX    R12, R9, R10, 0, 0   # 0x2666
        C_MOV            R12, R14   # 0x266a
        C_MOV            R14, R8   # 0x266c
        LD_GLOBAL_IDX    R9, R12, R14, 0, 0   # 0x266e
        SZ_GLOBAL_LD_U16 R10, R12, R14, 0, 4   # 0x2672
        ST_GLOBAL_IDX    R10, R6, R2, 0, 4   # 0x2676
        ST_GLOBAL_IDX    R9, R6, R2, 0, 0   # 0x267a
        SHRI             R9, R6, 16   # 0x267e
        ST_GLOBAL_IDX    R9, R12, R14, 0, 4   # 0x2682
        SHLI             R6, R6, 16   # 0x2686
        C_OR             R2, R6   # 0x268a
        ST_GLOBAL_IDX    R2, R12, R14, 0, 0   # 0x268c
        BRA              L245c   # 0x2690
L2694:  C_MOV            R12, R14   # 0x2694
        BRA              L245c   # 0x2696
L269a:  C_SHLI           R7, 2   # 0x269a
        LD_LOCAL         R0, 96   # 0x269c
        SUB              R0, R7, R0, R0   # 0x26a0
        C_ADD            R0, R5   # 0x26a4
        LD_LOCAL         R1, 104   # 0x26a6
        ANDI             R1, R1, 255   # 0x26aa
        LD_LOCAL         R14, 100   # 0x26ae
        C_BRA            L26be   # 0x26b2
L26b4:  MOVI             R1, 0   # 0x26b4
        C_MOV            R3, R14   # 0x26b8
        MOVI             R0, 0   # 0x26ba
L26be:  ST_LOCAL         R1, 172   # 0x26be
        ST_LOCAL         R3, 164   # 0x26c2
        ST_LOCAL         R0, 160   # 0x26c6
        SHLI             R0, R14, 16   # 0x26ca
        SRAI             R0, R0, 16   # 0x26ce
        SETP_LT_NPI      P0, R0, R0, 1   # 0x26d2
        BRA_PRED         0, L2bf8   # 0x26d6
        MOVI             R4, 1   # 0x26da
        MOVI             R7, 65535   # 0x26de
        MOVI             R8, 0   # 0x26e2
        C_BRA            L270a   # 0x26e6
L26e8:  ST_GLOBAL_IDX    R8, R11, R10, 0, 4   # 0x26e8
        ST_GLOBAL_IDX    R8, R11, R10, 0, 0   # 0x26ec
        C_SHLI           R4, 1   # 0x26f0
        LD_LOCAL         R0, 156   # 0x26f2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x26f6
        LD_LOCAL         R9, 140   # 0x26fa
        C_MOV            R12, R9   # 0x26fe
        LD_LOCAL         R13, 144   # 0x2700
        C_MOV            R6, R13   # 0x2704
        BRA_PRED         4, L2bfc   # 0x2706
L270a:  MOVI             R5, 0   # 0x270a
        MOVI             R11, 0   # 0x270e
        MOVI             R10, 0   # 0x2712
        MOVI             R0, 0   # 0x2716
        ST_LOCAL         R0, 140   # 0x271a
        ST_LOCAL         R0, 144   # 0x271e
        LD_LOCAL         R0, 120   # 0x2722
        ST_LOCAL         R4, 148   # 0x2726
        C_BRA            L273c   # 0x272a
L272c:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x272c
        LD_LOCAL         R4, 148   # 0x2730
        LD_LOCAL         R5, 152   # 0x2734
        BRA_PRED         0, L26e8   # 0x2738
L273c:  SETP_LT_NPI      P0, R0, R4, 1   # 0x273c
        BRA_PRED         0, L277a   # 0x2740
        MOVI             R2, 0   # 0x2744
        C_MOV            R0, R12   # 0x2748
        C_MOV            R1, R6   # 0x274a
L274c:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x274c
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x2750
        AND              R0, R3, R7, R0   # 0x2754
        C_OR             R0, R1   # 0x2758
        SETP_NE_NPI      P0, R0, R0, 0   # 0x275a
        BRA_PRED         4, L2784   # 0x275e
        SHRI             R0, R1, 16   # 0x2762
        SHLI             R3, R3, 16   # 0x2766
        C_OR             R0, R3   # 0x276a
        C_AND            R1, R7   # 0x276c
        C_ADDI           R2, 1   # 0x276e
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2770
        BRA_PRED         4, L274c   # 0x2774
        C_BRA            L2790   # 0x2778
L277a:  MOVI             R4, 0   # 0x277a
        C_MOV            R0, R12   # 0x277e
        C_MOV            R1, R6   # 0x2780
        C_BRA            L2790   # 0x2782
L2784:  MOVI             R0, 0   # 0x2784
        ADDI             R4, R2, 1   # 0x2788
        MOVI             R1, 0   # 0x278c
L2790:  ST_LOCAL         R5, 156   # 0x2790
        ADDI             R2, R5, 1   # 0x2794
        ST_LOCAL         R2, 152   # 0x2798
        C_MOV            R9, R12   # 0x279c
        C_MOV            R14, R6   # 0x279e
        C_MOV            R12, R0   # 0x27a0
        C_MOV            R6, R1   # 0x27a2
        LD_LOCAL         R0, 148   # 0x27a4
        ST_LOCAL         R0, 100   # 0x27a8
        C_BRA            L27ca   # 0x27ac
L27ae:  ST_LOCAL         R4, 140   # 0x27ae
        ST_LOCAL         R5, 144   # 0x27b2
L27b6:  C_MOV            R9, R1   # 0x27b6
        C_MOV            R14, R3   # 0x27b8
        C_MOV            R12, R0   # 0x27ba
        C_MOV            R6, R2   # 0x27bc
        C_MOV            R11, R4   # 0x27be
        C_MOV            R10, R5   # 0x27c0
        MOVI             R7, 65535   # 0x27c2
        LD_LOCAL         R4, 96   # 0x27c6
L27ca:  SETP_LT_NP       P0, R0, R8, R4   # 0x27ca
        BRA_PRED         0, L2804   # 0x27ce
        SHLI             R0, R12, 16   # 0x27d2
        AND              R1, R0, R6, R0   # 0x27d6
        ADD              R2, R0, R6, R0   # 0x27da
        C_OR             R0, R6   # 0x27de
        C_ANDN           R0, R2   # 0x27e0
        C_OR             R0, R1   # 0x27e2
        SHRI             R0, R0, 31   # 0x27e4
        SHRI             R1, R12, 16   # 0x27e8
        C_ADD            R0, R1   # 0x27ec
        C_OR             R0, R2   # 0x27ee
        LD_LOCAL         R1, 100   # 0x27f0
        SETP_LT_NPI      P0, R0, R1, 1   # 0x27f4
        BRA_PRED         0, L272c   # 0x27f8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x27fc
        BRA_PRED         0, L272c   # 0x2800
L2804:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2804
        BRA_PRED         4, L2918   # 0x2808
        LD_LOCAL         R0, 100   # 0x280c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2810
        BRA_PRED         0, L294e   # 0x2814
        SHLI             R0, R12, 16   # 0x2818
        AND              R1, R0, R6, R0   # 0x281c
        ADD              R2, R0, R6, R0   # 0x2820
        C_OR             R0, R6   # 0x2824
        C_ANDN           R0, R2   # 0x2826
        C_OR             R0, R1   # 0x2828
        SHRI             R0, R0, 31   # 0x282a
        SHRI             R1, R12, 16   # 0x282e
        C_ADD            R0, R1   # 0x2832
        C_OR             R0, R2   # 0x2834
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2836
        BRA_PRED         4, L294e   # 0x283a
        LD_GLOBAL_IDX    R3, R12, R6, 0, 8   # 0x283e
        ST_LOCAL         R12, 104   # 0x2842
        LD_GLOBAL_IDX    R5, R12, R6, 0, 12   # 0x2846
        LD_GLOBAL_IDX    R0, R9, R14, 0, 8   # 0x284a
        LD_GLOBAL_IDX    R1, R9, R14, 0, 12   # 0x284e
        SHLI             R1, R1, 16   # 0x2852
        SHRI             R2, R0, 16   # 0x2856
        OR               R13, R1, R2, R0   # 0x285a
        AND              R1, R0, R7, R0   # 0x285e
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x2862
        ANDI             R0, R12, 128   # 0x2866
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x286a
        ST_LOCAL         R4, 96   # 0x286e
        ST_LOCAL         R6, 108   # 0x2872
        ST_LOCAL         R14, 112   # 0x2876
        BRA_PRED         4, L2978   # 0x287a
        ST_LOCAL         R1, 132   # 0x287e
        ST_LOCAL         R13, 136   # 0x2882
        ST_LOCAL         R5, 128   # 0x2886
        ST_LOCAL         R3, 124   # 0x288a
        SHRI             R0, R12, 3   # 0x288e
        C_ANDI           R0, 15   # 0x2892
        MULI             R3, R0, 17   # 0x2894
        ANDI             R0, R12, 7   # 0x2898
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x289c
        LD_LOCAL         R8, 120   # 0x28a0
        BRA_PRED         0, L2982   # 0x28a4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x28a8
        C_MOV            R6, R12   # 0x28ac
        BRA_PRED         0, L29b6   # 0x28ae
        MOVI             R0, 34   # 0x28b2
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x28b6
        MOVI             R6, 34   # 0x28ba
        MOV_P            R6, 0, R3, R0, R0   # 0x28be
        C_MOV            R13, R8   # 0x28c2
        LD_LOCAL         R8, 116   # 0x28c4
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x28c8
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x28cc
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x28d0
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x28d4
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x28d8
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x28dc
        ST_GLOBAL        R3, R15, 32   # 0x28e0
        SHLI             R2, R2, 16   # 0x28e4
        SHRI             R3, R0, 16   # 0x28e8
        C_OR             R2, R3   # 0x28ec
        AND              R3, R0, R7, R0   # 0x28ee
        CALL             R14, 127754   # 0x28f2
        MOVI             R15, 2   # 0x28f6
        LD_GLOBAL        R15, R15, 24   # 0x28fa
        SRD              R3, 3   # 0x28fe
        C_ADD            R15, R3   # 0x2900
        C_MOV            R6, R1   # 0x2902
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2904
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2908
        BRA_PRED         0, L2914   # 0x290c
        SZ_GLOBAL_ST_16  R6, R13, R8, 0, 102   # 0x2910
L2914:  C_MOV            R8, R13   # 0x2914
        C_BRA            L29b2   # 0x2916
L2918:  LD_GLOBAL_IDX    R1, R12, R6, 0, 0   # 0x2918
        LD_GLOBAL_IDX    R0, R12, R6, 0, 4   # 0x291c
        SHLI             R0, R0, 16   # 0x2920
        SHRI             R2, R1, 16   # 0x2924
        C_OR             R0, R2   # 0x2928
        AND              R2, R1, R7, R0   # 0x292a
        MOVI             R1, 0   # 0x292e
        ST_LOCAL         R1, 96   # 0x2932
        LD_LOCAL         R1, 100   # 0x2936
        ADDI             R1, R1, -1   # 0x293a
        ST_LOCAL         R1, 100   # 0x293e
        C_MOV            R1, R9   # 0x2942
        C_MOV            R3, R14   # 0x2944
        C_MOV            R4, R12   # 0x2946
        C_MOV            R5, R6   # 0x2948
        BRA              L2ba8   # 0x294a
L294e:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x294e
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x2952
        SHLI             R1, R1, 16   # 0x2956
        SHRI             R2, R0, 16   # 0x295a
        C_OR             R1, R2   # 0x295e
        AND              R3, R0, R7, R0   # 0x2960
        ADDI             R4, R4, -1   # 0x2964
        ST_LOCAL         R4, 96   # 0x2968
        C_MOV            R0, R12   # 0x296c
        C_MOV            R2, R6   # 0x296e
        C_MOV            R4, R9   # 0x2970
        C_MOV            R5, R14   # 0x2972
        BRA              L2ba8   # 0x2974
L2978:  ANDI             R2, R12, 127   # 0x2978
        LD_LOCAL         R8, 120   # 0x297c
        C_BRA            L2a06   # 0x2980
L2982:  LD_LOCAL         R13, 116   # 0x2982
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 96   # 0x2986
        ADDI             R2, R13, 64   # 0x298a
        C_MOV            R1, R8   # 0x298e
        CALL             R14, 128814   # 0x2990
        MOVI             R15, 2   # 0x2994
        LD_GLOBAL        R15, R15, 24   # 0x2998
        SRD              R3, 3   # 0x299c
        C_ADD            R15, R3   # 0x299e
        C_MOV            R6, R1   # 0x29a0
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 100   # 0x29a2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x29a6
        BRA_PRED         0, L29b2   # 0x29aa
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 100   # 0x29ae
L29b2:  MOVI             R7, 65535   # 0x29b2
L29b6:  AND              R1, R6, R7, R0   # 0x29b6
        LD_LOCAL         R7, 116   # 0x29ba
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x29be
        CALL             R14, 130086   # 0x29c2
        MOVI             R15, 2   # 0x29c6
        LD_GLOBAL        R15, R15, 24   # 0x29ca
        SRD              R3, 3   # 0x29ce
        C_ADD            R15, R3   # 0x29d0
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x29d2
        MOVI             R7, 65535   # 0x29d6
        MOVI             R0, 65280   # 0x29da
        C_AND            R0, R12   # 0x29de
        ANDI             R2, R6, 127   # 0x29e0
        C_OR             R0, R2   # 0x29e4
        ORI              R0, R0, 128   # 0x29e6
        LD_LOCAL         R1, 132   # 0x29ea
        LD_LOCAL         R3, 136   # 0x29ee
        SZ_GLOBAL_ST_16  R0, R3, R1, 0, 0   # 0x29f2
        LD_LOCAL         R6, 108   # 0x29f6
        LD_LOCAL         R14, 112   # 0x29fa
        LD_LOCAL         R3, 124   # 0x29fe
        LD_LOCAL         R5, 128   # 0x2a02
L2a06:  SHLI             R0, R5, 16   # 0x2a06
        SHRI             R1, R3, 16   # 0x2a0a
        OR               R13, R0, R1, R0   # 0x2a0e
        AND              R1, R3, R7, R0   # 0x2a12
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x2a16
        ANDI             R0, R12, 128   # 0x2a1a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2a1e
        BRA_PRED         4, L2ab4   # 0x2a22
        ST_LOCAL         R1, 132   # 0x2a26
        ST_LOCAL         R2, 124   # 0x2a2a
        SHRI             R0, R12, 3   # 0x2a2e
        C_ANDI           R0, 15   # 0x2a32
        MULI             R3, R0, 17   # 0x2a34
        ANDI             R0, R12, 7   # 0x2a38
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2a3c
        ST_LOCAL         R13, 128   # 0x2a40
        BRA_PRED         0, L2abe   # 0x2a44
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a48
        C_MOV            R6, R12   # 0x2a4c
        BRA_PRED         0, L2af6   # 0x2a4e
        MOVI             R0, 34   # 0x2a52
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x2a56
        MOVI             R6, 34   # 0x2a5a
        MOV_P            R6, 0, R3, R0, R0   # 0x2a5e
        LD_LOCAL         R13, 116   # 0x2a62
        SZ_GLOBAL_LD_U16 R5, R8, R13, 0, 2   # 0x2a66
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 0   # 0x2a6a
        LD_GLOBAL_IDX    R1, R8, R13, 0, 40   # 0x2a6e
        LD_GLOBAL_IDX    R0, R8, R13, 0, 32   # 0x2a72
        LD_GLOBAL_IDX    R2, R8, R13, 0, 36   # 0x2a76
        SZ_GLOBAL_LD_U16 R3, R8, R13, 0, 96   # 0x2a7a
        ST_GLOBAL        R3, R15, 32   # 0x2a7e
        SHLI             R2, R2, 16   # 0x2a82
        SHRI             R3, R0, 16   # 0x2a86
        C_OR             R2, R3   # 0x2a8a
        AND              R3, R0, R7, R0   # 0x2a8c
        CALL             R14, 127547   # 0x2a90
        MOVI             R15, 2   # 0x2a94
        LD_GLOBAL        R15, R15, 24   # 0x2a98
        SRD              R3, 3   # 0x2a9c
        C_ADD            R15, R3   # 0x2a9e
        C_MOV            R6, R1   # 0x2aa0
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 102   # 0x2aa2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2aa6
        BRA_PRED         0, L2af2   # 0x2aaa
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 102   # 0x2aae
        C_BRA            L2af2   # 0x2ab2
L2ab4:  MOVI             R13, 65535   # 0x2ab4
        ANDI             R0, R12, 127   # 0x2ab8
        C_BRA            L2b44   # 0x2abc
L2abe:  LD_LOCAL         R0, 116   # 0x2abe
        SZ_GLOBAL_LD_U16 R4, R8, R0, 0, 96   # 0x2ac2
        ADDI             R2, R0, 64   # 0x2ac6
        C_MOV            R1, R8   # 0x2aca
        CALL             R14, 128656   # 0x2acc
        MOVI             R15, 2   # 0x2ad0
        LD_GLOBAL        R15, R15, 24   # 0x2ad4
        SRD              R3, 3   # 0x2ad8
        C_ADD            R15, R3   # 0x2ada
        C_MOV            R6, R1   # 0x2adc
        LD_LOCAL         R1, 116   # 0x2ade
        SZ_GLOBAL_LD_U16 R0, R8, R1, 0, 100   # 0x2ae2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ae6
        BRA_PRED         0, L2af2   # 0x2aea
        SZ_GLOBAL_ST_16  R6, R8, R1, 0, 100   # 0x2aee
L2af2:  MOVI             R7, 65535   # 0x2af2
L2af6:  MOVI             R13, 65535   # 0x2af6
        AND              R1, R6, R7, R0   # 0x2afa
        LD_LOCAL         R7, 116   # 0x2afe
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x2b02
        CALL             R14, 129924   # 0x2b06
        MOVI             R15, 2   # 0x2b0a
        LD_GLOBAL        R15, R15, 24   # 0x2b0e
        SRD              R3, 3   # 0x2b12
        C_ADD            R15, R3   # 0x2b14
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x2b16
        MOVI             R0, 65280   # 0x2b1a
        AND              R1, R12, R0, R0   # 0x2b1e
        ANDI             R0, R6, 127   # 0x2b22
        C_OR             R1, R0   # 0x2b26
        ORI              R1, R1, 128   # 0x2b28
        LD_LOCAL         R2, 128   # 0x2b2c
        LD_LOCAL         R3, 132   # 0x2b30
        SZ_GLOBAL_ST_16  R1, R2, R3, 0, 0   # 0x2b34
        LD_LOCAL         R6, 108   # 0x2b38
        LD_LOCAL         R14, 112   # 0x2b3c
        LD_LOCAL         R2, 124   # 0x2b40
L2b44:  SETP_LT_U_NP     P0, R0, R0, R2   # 0x2b44
        LD_LOCAL         R4, 104   # 0x2b48
        BRA_PRED         4, L2b7a   # 0x2b4c
        LD_GLOBAL_IDX    R1, R4, R6, 0, 0   # 0x2b50
        LD_GLOBAL_IDX    R0, R4, R6, 0, 4   # 0x2b54
        SHLI             R0, R0, 16   # 0x2b58
        SHRI             R2, R1, 16   # 0x2b5c
        C_OR             R0, R2   # 0x2b60
        AND              R2, R1, R13, R0   # 0x2b62
        LD_LOCAL         R1, 100   # 0x2b66
        ADDI             R1, R1, -1   # 0x2b6a
        ST_LOCAL         R1, 100   # 0x2b6e
        C_MOV            R1, R9   # 0x2b72
        C_MOV            R3, R14   # 0x2b74
        C_MOV            R5, R6   # 0x2b76
        C_BRA            L2ba4   # 0x2b78
L2b7a:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x2b7a
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x2b7e
        SHLI             R1, R1, 16   # 0x2b82
        SHRI             R2, R0, 16   # 0x2b86
        C_OR             R1, R2   # 0x2b8a
        AND              R3, R0, R13, R0   # 0x2b8c
        LD_LOCAL         R0, 96   # 0x2b90
        ADDI             R0, R0, -1   # 0x2b94
        ST_LOCAL         R0, 96   # 0x2b98
        C_MOV            R0, R4   # 0x2b9c
        C_MOV            R2, R6   # 0x2b9e
        C_MOV            R4, R9   # 0x2ba0
        C_MOV            R5, R14   # 0x2ba2
L2ba4:  MOVI             R8, 0   # 0x2ba4
L2ba8:  SHLI             R6, R11, 16   # 0x2ba8
        AND              R7, R6, R10, R0   # 0x2bac
        ADD              R14, R6, R10, R0   # 0x2bb0
        C_OR             R6, R10   # 0x2bb4
        C_ANDN           R6, R14   # 0x2bb6
        C_OR             R6, R7   # 0x2bb8
        SHRI             R6, R6, 31   # 0x2bba
        SHRI             R7, R11, 16   # 0x2bbe
        C_ADD            R6, R7   # 0x2bc2
        C_OR             R6, R14   # 0x2bc4
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2bc6
        BRA_PRED         0, L27ae   # 0x2bca
        SHLI             R6, R4, 16   # 0x2bce
        ADD              R7, R6, R5, R0   # 0x2bd2
        ST_GLOBAL_IDX    R7, R11, R10, 0, 0   # 0x2bd6
        OR               R14, R6, R5, R0   # 0x2bda
        ANDN             R7, R14, R7, R0   # 0x2bde
        C_AND            R6, R5   # 0x2be2
        C_OR             R6, R7   # 0x2be4
        SHRI             R6, R6, 31   # 0x2be6
        SHRI             R7, R4, 16   # 0x2bea
        C_ADD            R6, R7   # 0x2bee
        ST_GLOBAL_IDX    R6, R11, R10, 0, 4   # 0x2bf0
        BRA              L27b6   # 0x2bf4
L2bf8:  C_MOV            R9, R12   # 0x2bf8
        C_MOV            R13, R6   # 0x2bfa
L2bfc:  LD_GLOBAL_IDX    R1, R9, R13, 0, 0   # 0x2bfc
        LD_GLOBAL_IDX    R0, R9, R13, 0, 4   # 0x2c00
        SHLI             R0, R0, 16   # 0x2c04
        SHRI             R2, R1, 16   # 0x2c08
        OR               R3, R0, R2, R0   # 0x2c0c
        MOVI             R0, 65535   # 0x2c10
        AND              R4, R1, R0, R0   # 0x2c14
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x2c18
        SHLI             R1, R1, 16   # 0x2c1c
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x2c20
        SHRI             R5, R2, 16   # 0x2c24
        OR               R7, R1, R5, R0   # 0x2c28
        AND              R8, R2, R0, R0   # 0x2c2c
        LD_GLOBAL_IDX    R5, R7, R8, 0, 8   # 0x2c30
        SZ_GLOBAL_LD_U16 R1, R7, R8, 0, 12   # 0x2c34
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x2c38
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x2c3c
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x2c40
        ST_GLOBAL_IDX    R5, R3, R4, 0, 8   # 0x2c44
        AND              R5, R2, R0, R0   # 0x2c48
        ST_GLOBAL_IDX    R5, R7, R8, 0, 12   # 0x2c4c
        ST_GLOBAL_IDX    R1, R7, R8, 0, 8   # 0x2c50
        LD_GLOBAL_IDX    R5, R7, R8, 0, 0   # 0x2c54
        SZ_GLOBAL_LD_U16 R6, R7, R8, 0, 4   # 0x2c58
        ST_GLOBAL_IDX    R6, R3, R4, 0, 4   # 0x2c5c
        ST_GLOBAL_IDX    R5, R3, R4, 0, 0   # 0x2c60
        LD_LOCAL         R3, 164   # 0x2c64
        SHLI             R3, R3, 16   # 0x2c68
        SRAI             R3, R3, 16   # 0x2c6c
        MOVI48           R4, 4294967295   # 0x2c70
        SETP_LT_NP       P0, R0, R4, R3   # 0x2c76
        MOVI             R3, 0   # 0x2c7a
        ST_GLOBAL_IDX    R3, R7, R8, 0, 4   # 0x2c7e
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2c82
        ST_LOCAL         R9, 140   # 0x2c86
        C_MOV            R14, R13   # 0x2c8a
        C_MOV            R10, R14   # 0x2c8c
        BRA_PRED         4, L2ce0   # 0x2c8e
        LD_LOCAL         R11, 164   # 0x2c92
L2c96:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2c96
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2c9a
        SHLI             R4, R4, 16   # 0x2c9e
        SHRI             R5, R3, 16   # 0x2ca2
        C_OR             R4, R5   # 0x2ca6
        C_AND            R3, R0   # 0x2ca8
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x2caa
        AND              R4, R11, R0, R0   # 0x2cae
        SETP_EQ_NP       P0, R0, R3, R4   # 0x2cb2
        BRA_PRED         0, L2d30   # 0x2cb6
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2cba
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2cbe
        SHRI             R5, R4, 16   # 0x2cc2
        SHLI             R6, R3, 16   # 0x2cc6
        OR               R9, R6, R5, R0   # 0x2cca
        C_AND            R3, R0   # 0x2cce
        C_OR             R3, R4   # 0x2cd0
        AND              R10, R4, R0, R0   # 0x2cd2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2cd6
        BRA_PRED         4, L2c96   # 0x2cda
        C_BRA            L2d28   # 0x2cde
L2ce0:  LD_LOCAL         R11, 172   # 0x2ce0
L2ce4:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2ce4
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2ce8
        SHLI             R4, R4, 16   # 0x2cec
        SHRI             R5, R3, 16   # 0x2cf0
        C_OR             R4, R5   # 0x2cf4
        C_AND            R3, R0   # 0x2cf6
        SZ_GLOBAL_LD_U8  R3, R4, R3, 0, 0   # 0x2cf8
        SETP_EQ_NP       P0, R0, R3, R11   # 0x2cfc
        BRA_PRED         0, L2d30   # 0x2d00
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2d04
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2d08
        SHRI             R5, R4, 16   # 0x2d0c
        SHLI             R6, R3, 16   # 0x2d10
        OR               R9, R6, R5, R0   # 0x2d14
        C_AND            R3, R0   # 0x2d18
        C_OR             R3, R4   # 0x2d1a
        AND              R10, R4, R0, R0   # 0x2d1c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2d20
        BRA_PRED         0, L2ce4   # 0x2d24
L2d28:  MOVI             R9, 0   # 0x2d28
        MOVI             R10, 0   # 0x2d2c
L2d30:  SHLI             R2, R2, 16   # 0x2d30
        SHRI             R3, R1, 16   # 0x2d34
        SHLI             R4, R9, 16   # 0x2d38
        AND              R5, R4, R10, R0   # 0x2d3c
        ADD              R6, R4, R10, R0   # 0x2d40
        C_OR             R4, R10   # 0x2d44
        C_ANDN           R4, R6   # 0x2d46
        C_OR             R4, R5   # 0x2d48
        SHRI             R4, R4, 31   # 0x2d4a
        SHRI             R5, R9, 16   # 0x2d4e
        C_ADD            R4, R5   # 0x2d52
        C_OR             R4, R6   # 0x2d54
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2d56
        BRA_PRED         0, L2d7e   # 0x2d5a
        LD_LOCAL         R5, 140   # 0x2d5e
        LD_GLOBAL_IDX    R4, R5, R14, 0, 0   # 0x2d62
        LD_GLOBAL_IDX    R5, R5, R14, 0, 4   # 0x2d66
        SHLI             R5, R5, 16   # 0x2d6a
        SHRI             R6, R4, 16   # 0x2d6e
        OR               R9, R5, R6, R0   # 0x2d72
        MOVI             R5, 65535   # 0x2d76
        AND              R10, R4, R5, R0   # 0x2d7a
L2d7e:  OR               R11, R2, R3, R0   # 0x2d7e
        C_AND            R0, R1   # 0x2d82
        ST_LOCAL         R0, 96   # 0x2d84
        SHLI             R0, R9, 16   # 0x2d88
        AND              R1, R0, R10, R0   # 0x2d8c
        ADD              R2, R0, R10, R0   # 0x2d90
        C_OR             R0, R10   # 0x2d94
        C_ANDN           R0, R2   # 0x2d96
        C_OR             R0, R1   # 0x2d98
        SHRI             R0, R0, 31   # 0x2d9a
        SHRI             R1, R9, 16   # 0x2d9e
        C_ADD            R0, R1   # 0x2da2
        C_OR             R0, R2   # 0x2da4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2da6
        BRA_PRED         0, L2e10   # 0x2daa
        LD_LOCAL         R1, 140   # 0x2dae
        LD_GLOBAL_IDX    R0, R1, R14, 0, 8   # 0x2db2
        C_MOV            R12, R14   # 0x2db6
        LD_GLOBAL_IDX    R1, R1, R14, 0, 12   # 0x2db8
        SHLI             R1, R1, 16   # 0x2dbc
        SHRI             R2, R0, 16   # 0x2dc0
        C_OR             R1, R2   # 0x2dc4
        MOVI             R13, 65535   # 0x2dc6
        C_AND            R0, R13   # 0x2dca
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x2dcc
        LD_LOCAL         R1, 160   # 0x2dd0
L2dd4:  AND              R2, R1, R13, R0   # 0x2dd4
        C_MOV            R1, R6   # 0x2dd8
        CALL             R14, 128065   # 0x2dda
        MOVI             R15, 2   # 0x2dde
        LD_GLOBAL        R15, R15, 24   # 0x2de2
        SRD              R3, 3   # 0x2de6
        C_ADD            R15, R3   # 0x2de8
        LD_GLOBAL_IDX    R0, R9, R10, 0, 4   # 0x2dea
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2dee
        SHRI             R2, R4, 16   # 0x2df2
        SHLI             R3, R0, 16   # 0x2df6
        OR               R9, R3, R2, R0   # 0x2dfa
        C_AND            R0, R13   # 0x2dfe
        C_OR             R0, R4   # 0x2e00
        AND              R10, R4, R13, R0   # 0x2e02
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e06
        BRA_PRED         0, L2dd4   # 0x2e0a
        C_BRA            L2e16   # 0x2e0e
L2e10:  C_MOV            R12, R14   # 0x2e10
        LD_LOCAL         R1, 160   # 0x2e12
L2e16:  ST_LOCAL         R1, 160   # 0x2e16
        LD_LOCAL         R5, 140   # 0x2e1a
        C_MOV            R13, R12   # 0x2e1e
        LD_GLOBAL_IDX    R1, R5, R13, 0, 0   # 0x2e20
        LD_GLOBAL_IDX    R0, R5, R13, 0, 4   # 0x2e24
        SHLI             R0, R0, 16   # 0x2e28
        SHRI             R2, R1, 16   # 0x2e2c
        C_OR             R2, R0   # 0x2e30
        MOVI             R0, 65535   # 0x2e32
        C_AND            R1, R0   # 0x2e36
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2e38
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x2e3c
        ST_GLOBAL_IDX    R4, R7, R8, 0, 12   # 0x2e40
        ST_GLOBAL_IDX    R3, R7, R8, 0, 8   # 0x2e44
        SHRI             R3, R11, 16   # 0x2e48
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x2e4c
        SHLI             R3, R11, 16   # 0x2e50
        LD_LOCAL         R4, 96   # 0x2e54
        C_OR             R3, R4   # 0x2e58
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2e5a
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2e5e
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x2e62
        ST_GLOBAL_IDX    R4, R7, R8, 0, 4   # 0x2e66
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2e6a
        SHRI             R3, R7, 16   # 0x2e6e
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x2e72
        SHLI             R3, R7, 16   # 0x2e76
        C_OR             R3, R8   # 0x2e7a
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2e7c
        C_MOV            R1, R5   # 0x2e80
        MOVI             R9, 1   # 0x2e82
        MOVI             R3, 0   # 0x2e86
        C_BRA            L2eae   # 0x2e8a
L2e8c:  ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x2e8c
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x2e90
        C_SHLI           R9, 1   # 0x2e94
        LD_LOCAL         R1, 104   # 0x2e96
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2e9a
        LD_LOCAL         R4, 96   # 0x2e9e
        C_MOV            R1, R4   # 0x2ea2
        LD_LOCAL         R5, 100   # 0x2ea4
        C_MOV            R13, R5   # 0x2ea8
        BRA_PRED         4, L30d8   # 0x2eaa
L2eae:  MOVI             R6, 0   # 0x2eae
        MOVI             R2, 0   # 0x2eb2
        MOVI             R4, 0   # 0x2eb6
        MOVI             R5, 0   # 0x2eba
        ST_LOCAL         R5, 96   # 0x2ebe
        ST_LOCAL         R5, 100   # 0x2ec2
        ST_LOCAL         R9, 112   # 0x2ec6
        C_BRA            L2edc   # 0x2eca
L2ecc:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x2ecc
        LD_LOCAL         R9, 112   # 0x2ed0
        LD_LOCAL         R6, 108   # 0x2ed4
        BRA_PRED         0, L2e8c   # 0x2ed8
L2edc:  ST_LOCAL         R6, 104   # 0x2edc
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2ee0
        BRA_PRED         0, L2f20   # 0x2ee4
        MOVI             R5, 0   # 0x2ee8
        C_MOV            R6, R1   # 0x2eec
        C_MOV            R7, R13   # 0x2eee
L2ef0:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x2ef0
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x2ef4
        AND              R6, R14, R0, R0   # 0x2ef8
        C_OR             R6, R7   # 0x2efc
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2efe
        BRA_PRED         4, L2f2a   # 0x2f02
        SHRI             R6, R7, 16   # 0x2f06
        SHLI             R14, R14, 16   # 0x2f0a
        C_OR             R6, R14   # 0x2f0e
        C_AND            R7, R0   # 0x2f10
        C_ADDI           R5, 1   # 0x2f12
        SETP_EQ_NP       P0, R0, R9, R5   # 0x2f14
        BRA_PRED         4, L2ef0   # 0x2f18
        C_MOV            R8, R9   # 0x2f1c
        C_BRA            L2f36   # 0x2f1e
L2f20:  MOVI             R8, 0   # 0x2f20
        C_MOV            R6, R1   # 0x2f24
        C_MOV            R7, R13   # 0x2f26
        C_BRA            L2f36   # 0x2f28
L2f2a:  MOVI             R6, 0   # 0x2f2a
        ADDI             R8, R5, 1   # 0x2f2e
        MOVI             R7, 0   # 0x2f32
L2f36:  LD_LOCAL         R5, 104   # 0x2f36
        C_ADDI           R5, 1   # 0x2f3a
        ST_LOCAL         R5, 108   # 0x2f3c
        C_MOV            R5, R1   # 0x2f40
        C_MOV            R14, R13   # 0x2f42
        C_MOV            R1, R6   # 0x2f44
        C_MOV            R13, R7   # 0x2f46
        C_BRA            L2f5c   # 0x2f48
L2f4a:  ST_LOCAL         R6, 96   # 0x2f4a
        ST_LOCAL         R7, 100   # 0x2f4e
L2f52:  C_MOV            R5, R11   # 0x2f52
        C_MOV            R14, R10   # 0x2f54
        C_MOV            R1, R12   # 0x2f56
        C_MOV            R2, R6   # 0x2f58
        C_MOV            R4, R7   # 0x2f5a
L2f5c:  SETP_LT_NP       P0, R0, R3, R8   # 0x2f5c
        BRA_PRED         0, L2f92   # 0x2f60
        SHLI             R6, R1, 16   # 0x2f64
        AND              R7, R6, R13, R0   # 0x2f68
        ADD              R10, R6, R13, R0   # 0x2f6c
        C_OR             R6, R13   # 0x2f70
        C_ANDN           R6, R10   # 0x2f72
        C_OR             R6, R7   # 0x2f74
        SHRI             R6, R6, 31   # 0x2f76
        SHRI             R7, R1, 16   # 0x2f7a
        C_ADD            R6, R7   # 0x2f7e
        C_OR             R6, R10   # 0x2f80
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2f82
        BRA_PRED         0, L2ecc   # 0x2f86
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2f8a
        BRA_PRED         0, L2ecc   # 0x2f8e
L2f92:  SETP_NE_NPI      P0, R0, R8, 0   # 0x2f92
        BRA_PRED         4, L3060   # 0x2f96
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2f9a
        BRA_PRED         0, L303c   # 0x2f9e
        SHLI             R6, R1, 16   # 0x2fa2
        AND              R7, R6, R13, R0   # 0x2fa6
        ADD              R10, R6, R13, R0   # 0x2faa
        C_OR             R6, R13   # 0x2fae
        C_ANDN           R6, R10   # 0x2fb0
        C_OR             R6, R7   # 0x2fb2
        SHRI             R6, R6, 31   # 0x2fb4
        SHRI             R7, R1, 16   # 0x2fb8
        C_ADD            R6, R7   # 0x2fbc
        C_OR             R6, R10   # 0x2fbe
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2fc0
        BRA_PRED         4, L303c   # 0x2fc4
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x2fc8
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x2fcc
        SHLI             R7, R7, 16   # 0x2fd0
        SHRI             R10, R6, 16   # 0x2fd4
        C_OR             R7, R10   # 0x2fd8
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x2fda
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x2fde
        C_AND            R6, R0   # 0x2fe2
        SZ_GLOBAL_LD_U8  R12, R7, R6, 0, 1   # 0x2fe4
        SZ_GLOBAL_ST_8   R12, R7, R6, 0, 0   # 0x2fe8
        SHLI             R11, R11, 16   # 0x2fec
        SHRI             R12, R10, 16   # 0x2ff0
        C_OR             R11, R12   # 0x2ff4
        C_AND            R10, R0   # 0x2ff6
        SZ_GLOBAL_LD_U8  R12, R11, R10, 0, 1   # 0x2ff8
        SZ_GLOBAL_ST_8   R12, R11, R10, 0, 0   # 0x2ffc
        SZ_GLOBAL_LD_U16 R6, R7, R6, 0, 2   # 0x3000
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x3004
        SHLI             R7, R7, 16   # 0x3008
        SRAI             R7, R7, 16   # 0x300c
        SHLI             R6, R6, 16   # 0x3010
        SRAI             R6, R6, 16   # 0x3014
        SETP_LT_NP       P0, R0, R7, R6   # 0x3018
        BRA_PRED         4, L303c   # 0x301c
        LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x3020
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x3024
        SHLI             R7, R7, 16   # 0x3028
        SHRI             R10, R6, 16   # 0x302c
        OR               R12, R7, R10, R0   # 0x3030
        C_MOV            R7, R13   # 0x3034
        AND              R13, R6, R0, R0   # 0x3036
        C_BRA            L307e   # 0x303a
L303c:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x303c
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x3040
        SHLI             R7, R7, 16   # 0x3044
        SHRI             R10, R6, 16   # 0x3048
        OR               R11, R7, R10, R0   # 0x304c
        AND              R10, R6, R0, R0   # 0x3050
        ADDI             R8, R8, -1   # 0x3054
        C_MOV            R12, R1   # 0x3058
        C_MOV            R6, R5   # 0x305a
        C_MOV            R7, R14   # 0x305c
        C_BRA            L3088   # 0x305e
L3060:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x3060
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x3064
        SHLI             R7, R7, 16   # 0x3068
        SHRI             R8, R6, 16   # 0x306c
        OR               R12, R7, R8, R0   # 0x3070
        C_MOV            R7, R13   # 0x3074
        AND              R13, R6, R0, R0   # 0x3076
        MOVI             R8, 0   # 0x307a
L307e:  ADDI             R9, R9, -1   # 0x307e
        C_MOV            R11, R5   # 0x3082
        C_MOV            R10, R14   # 0x3084
        C_MOV            R6, R1   # 0x3086
L3088:  SHLI             R5, R2, 16   # 0x3088
        AND              R14, R5, R4, R0   # 0x308c
        ADD              R1, R5, R4, R0   # 0x3090
        C_OR             R5, R4   # 0x3094
        C_ANDN           R5, R1   # 0x3096
        C_OR             R5, R14   # 0x3098
        SHRI             R5, R5, 31   # 0x309a
        SHRI             R14, R2, 16   # 0x309e
        C_ADD            R5, R14   # 0x30a2
        C_OR             R1, R5   # 0x30a4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x30a6
        BRA_PRED         0, L2f4a   # 0x30aa
        SHLI             R1, R6, 16   # 0x30ae
        ADD              R5, R1, R7, R0   # 0x30b2
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x30b6
        OR               R14, R1, R7, R0   # 0x30ba
        ANDN             R5, R14, R5, R0   # 0x30be
        C_AND            R1, R7   # 0x30c2
        C_OR             R1, R5   # 0x30c4
        SHRI             R1, R1, 31   # 0x30c6
        SHRI             R5, R6, 16   # 0x30ca
        C_ADD            R1, R5   # 0x30ce
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x30d0
        BRA              L2f52   # 0x30d4
L30d8:  LD_GLOBAL_IDX    R1, R4, R5, 0, 4   # 0x30d8
        LD_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x30dc
        MOVI             R7, 65535   # 0x30e0
        AND              R2, R1, R7, R0   # 0x30e4
        C_OR             R2, R0   # 0x30e8
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x30ea
        BRA_PRED         0, L315a   # 0x30ee
        SHRI             R2, R0, 16   # 0x30f2
        SHLI             R1, R1, 16   # 0x30f6
        OR               R8, R1, R2, R0   # 0x30fa
        AND              R9, R0, R7, R0   # 0x30fe
        LD_GLOBAL_IDX    R0, R4, R5, 0, 8   # 0x3102
        LD_GLOBAL_IDX    R1, R4, R5, 0, 12   # 0x3106
        SHLI             R1, R1, 16   # 0x310a
        SHRI             R2, R0, 16   # 0x310e
        C_OR             R1, R2   # 0x3112
        C_AND            R0, R7   # 0x3114
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x3116
        LD_LOCAL         R1, 160   # 0x311a
L311e:  AND              R2, R1, R7, R0   # 0x311e
        C_MOV            R1, R6   # 0x3122
        CALL             R14, 127644   # 0x3124
        MOVI             R15, 2   # 0x3128
        LD_GLOBAL        R15, R15, 24   # 0x312c
        SRD              R3, 3   # 0x3130
        C_ADD            R15, R3   # 0x3132
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x3134
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3138
        SHRI             R2, R4, 16   # 0x313c
        SHLI             R3, R0, 16   # 0x3140
        OR               R8, R3, R2, R0   # 0x3144
        C_AND            R0, R7   # 0x3148
        C_OR             R0, R4   # 0x314a
        AND              R9, R4, R7, R0   # 0x314c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3150
        BRA_PRED         0, L311e   # 0x3154
        C_BRA            L315e   # 0x3158
L315a:  LD_LOCAL         R1, 160   # 0x315a
L315e:  LD_LOCAL         R14, 168   # 0x315e
        LD_LOCAL         R13, 196   # 0x3162
        LD_LOCAL         R12, 192   # 0x3166
        LD_LOCAL         R11, 188   # 0x316a
        LD_LOCAL         R10, 184   # 0x316e
        LD_LOCAL         R9, 180   # 0x3172
        LD_LOCAL         R8, 176   # 0x3176
        C_RET            224   # 0x317a
        MOVI             R15, 2   # 0x317c
        LD_GLOBAL        R15, R15, 24   # 0x3180
        SRD              R14, 3   # 0x3184
        C_ADD            R15, R14   # 0x3186
        MOVI             R0, 2   # 0x3188
        LD_GLOBAL        R1, R0, 44   # 0x318c
        ST_LOCAL         R1, 208   # 0x3190
        LD_GLOBAL        R1, R0, 40   # 0x3194
        ST_LOCAL         R1, 204   # 0x3198
        LD_GLOBAL        R1, R0, 48   # 0x319c
        LD_GLOBAL        R9, R0, 32   # 0x31a0
        LD_GLOBAL        R0, R0, 36   # 0x31a4
        MOVI             R2, 36   # 0x31a8
        C_ADDI           R2, 4   # 0x31ac
        MOVI             R8, 36   # 0x31ae
        MOVI             R3, 102   # 0x31b2
        SZ_GLOBAL_ST_16  R3, R15, R2, 0, 0   # 0x31b6
        MOVI             R2, 2000   # 0x31ba
        SRD              R11, 0   # 0x31be
        MADLO            R3, R11, R2, R0   # 0x31c0
        ADDI             R2, R3, 1332   # 0x31c4
        SHLI             R0, R9, 16   # 0x31c8
        ADD              R4, R0, R2, R0   # 0x31cc
        OR               R5, R0, R2, R0   # 0x31d0
        C_ANDN           R5, R4   # 0x31d4
        C_AND            R2, R0   # 0x31d6
        OR               R10, R2, R5, R0   # 0x31d8
        ADD              R5, R0, R3, R0   # 0x31dc
        OR               R6, R0, R3, R0   # 0x31e0
        C_ANDN           R6, R5   # 0x31e4
        AND              R7, R0, R3, R0   # 0x31e6
        C_OR             R6, R7   # 0x31ea
        ADDI             R7, R8, 2   # 0x31ec
        MOVI             R12, 36   # 0x31f0
        MOVI             R8, 0   # 0x31f4
        SZ_GLOBAL_ST_16  R8, R15, R7, 0, 0   # 0x31f8
        MOVI             R7, 7   # 0x31fc
        ST_GLOBAL        R7, R15, 84   # 0x3200
        ST_GLOBAL        R1, R15, 80   # 0x3204
        ST_GLOBAL        R5, R15, 52   # 0x3208
        ST_GLOBAL        R5, R15, 44   # 0x320c
        ST_GLOBAL        R4, R15, 68   # 0x3210
        ADDI             R2, R3, 666   # 0x3214
        ADD              R1, R0, R2, R0   # 0x3218
        OR               R4, R0, R2, R0   # 0x321c
        C_MOV            R7, R2   # 0x3220
        ST_LOCAL         R7, 212   # 0x3222
        C_ANDN           R4, R1   # 0x3226
        ST_GLOBAL        R1, R15, 60   # 0x3228
        SHRI             R1, R6, 31   # 0x322c
        C_MOV            R2, R9   # 0x3230
        ST_LOCAL         R2, 216   # 0x3232
        SHRI             R5, R2, 16   # 0x3236
        C_ADD            R1, R5   # 0x323a
        ST_GLOBAL        R1, R15, 56   # 0x323c
        ST_GLOBAL        R1, R15, 48   # 0x3240
        SHRI             R1, R10, 31   # 0x3244
        C_ADD            R1, R5   # 0x3248
        ST_GLOBAL        R1, R15, 72   # 0x324a
        C_AND            R0, R7   # 0x324e
        C_OR             R0, R4   # 0x3250
        SHRI             R0, R0, 31   # 0x3252
        C_ADD            R0, R5   # 0x3256
        ST_GLOBAL        R0, R15, 64   # 0x3258
        C_MOV            R4, R11   # 0x325c
        ST_LOCAL         R4, 200   # 0x325e
        SZ_GLOBAL_ST_16  R4, R15, R12, 0, 0   # 0x3262
        MOVI             R0, 666   # 0x3266
        ST_GLOBAL        R0, R15, 76   # 0x326a
        MOVI             R1, 666   # 0x326e
        CALL             R14, 124613   # 0x3272
        MOVI             R15, 2   # 0x3276
        LD_GLOBAL        R15, R15, 24   # 0x327a
        SRD              R3, 3   # 0x327e
        C_ADD            R15, R3   # 0x3280
        SHLI             R0, R1, 16   # 0x3282
        ADD              R3, R0, R2, R0   # 0x3286
        OR               R4, R0, R2, R0   # 0x328a
        C_ANDN           R4, R3   # 0x328e
        ST_GLOBAL        R3, R15, 92   # 0x3290
        C_AND            R0, R2   # 0x3294
        C_OR             R0, R4   # 0x3296
        SHRI             R0, R0, 31   # 0x3298
        SHRI             R1, R1, 16   # 0x329c
        C_ADD            R0, R1   # 0x32a0
        ST_GLOBAL        R0, R15, 96   # 0x32a2
        LD_LOCAL         R0, 200   # 0x32a6
        SHLI             R0, R0, 16   # 0x32aa
        SRAI             R4, R0, 16   # 0x32ae
        MOVI             R0, 36   # 0x32b2
        ADDI             R6, R0, 64   # 0x32b6
        MOVI             R1, 666   # 0x32ba
        LD_LOCAL         R2, 216   # 0x32be
        LD_LOCAL         R3, 212   # 0x32c2
        C_MOV            R5, R15   # 0x32c6
        CALL             R14, 125549   # 0x32c8
        MOVI             R15, 2   # 0x32cc
        LD_GLOBAL        R15, R15, 24   # 0x32d0
        SRD              R3, 3   # 0x32d4
        C_ADD            R15, R3   # 0x32d6
        MOVI             R0, 36   # 0x32d8
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x32dc
        MOVI             R1, 65535   # 0x32e0
        LD_GLOBAL        R0, R15, 68   # 0x32e4
        AND              R4, R0, R1, R0   # 0x32e8
        SHRI             R0, R0, 16   # 0x32ec
        LD_GLOBAL        R1, R15, 72   # 0x32f0
        SHLI             R1, R1, 16   # 0x32f4
        OR               R3, R1, R0, R0   # 0x32f8
        LD_GLOBAL        R1, R15, 76   # 0x32fc
        CALL             R14, 125846   # 0x3300
        MOVI             R15, 2   # 0x3304
        LD_GLOBAL        R15, R15, 24   # 0x3308
        SRD              R3, 3   # 0x330c
        C_ADD            R15, R3   # 0x330e
        MOVI             R5, 0   # 0x3310
        ST_GLOBAL        R5, R15, 136   # 0x3314
        ST_GLOBAL        R5, R15, 132   # 0x3318
        LD_GLOBAL        R0, R15, 80   # 0x331c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3320
        MOVI             R2, 0   # 0x3324
        MOVI             R0, 0   # 0x3328
        MOVI             R1, 0   # 0x332c
        BRA_PRED         0, L3466   # 0x3330
        MOVI             R8, 1   # 0x3334
        C_MOV            R1, R15   # 0x3338
        MOVI             R2, 36   # 0x333a
        MOVI             R3, 1   # 0x333e
        CALL             R14, 129067   # 0x3342
        MOVI             R15, 2   # 0x3346
        LD_GLOBAL        R15, R15, 24   # 0x334a
        SRD              R3, 3   # 0x334e
        C_ADD            R15, R3   # 0x3350
        MOVI             R11, 65535   # 0x3352
        C_AND            R1, R11   # 0x3356
        MOVI             R10, 36   # 0x3358
        ADDI             R9, R10, 96   # 0x335c
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3360
        CALL             R14, 128853   # 0x3364
        MOVI             R15, 2   # 0x3368
        LD_GLOBAL        R15, R15, 24   # 0x336c
        SRD              R3, 3   # 0x3370
        C_ADD            R15, R3   # 0x3372
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3374
        C_MOV            R1, R15   # 0x3378
        MOVI             R2, 36   # 0x337a
        MOVI             R3, 65535   # 0x337e
        CALL             R14, 129035   # 0x3382
        MOVI             R15, 2   # 0x3386
        LD_GLOBAL        R15, R15, 24   # 0x338a
        SRD              R3, 3   # 0x338e
        C_ADD            R15, R3   # 0x3390
        C_AND            R1, R11   # 0x3392
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3394
        CALL             R14, 128827   # 0x3398
        MOVI             R15, 2   # 0x339c
        LD_GLOBAL        R15, R15, 24   # 0x33a0
        SRD              R3, 3   # 0x33a4
        C_ADD            R15, R3   # 0x33a6
        C_MOV            R0, R1   # 0x33a8
        ADDI             R1, R10, 98   # 0x33aa
        SZ_GLOBAL_ST_16  R0, R15, R1, 0, 0   # 0x33ae
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x33b2
        LD_GLOBAL        R1, R15, 80   # 0x33b6
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x33ba
        C_MOV            R1, R0   # 0x33be
        BRA_PRED         0, L3452   # 0x33c0
        MOVI             R0, 36   # 0x33c4
        MOVI             R9, 65535   # 0x33c8
        ADDI             R10, R0, 96   # 0x33cc
L33d0:  C_MOV            R1, R15   # 0x33d0
        MOVI             R2, 36   # 0x33d2
        MOVI             R3, 1   # 0x33d6
        CALL             R14, 128991   # 0x33da
        MOVI             R15, 2   # 0x33de
        LD_GLOBAL        R15, R15, 24   # 0x33e2
        SRD              R3, 3   # 0x33e6
        C_ADD            R15, R3   # 0x33e8
        C_AND            R1, R9   # 0x33ea
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x33ec
        CALL             R14, 128783   # 0x33f0
        MOVI             R15, 2   # 0x33f4
        LD_GLOBAL        R15, R15, 24   # 0x33f8
        SRD              R3, 3   # 0x33fc
        C_ADD            R15, R3   # 0x33fe
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x3400
        C_MOV            R1, R15   # 0x3404
        MOVI             R2, 36   # 0x3406
        MOVI             R3, 65535   # 0x340a
        CALL             R14, 128965   # 0x340e
        MOVI             R15, 2   # 0x3412
        LD_GLOBAL        R15, R15, 24   # 0x3416
        SRD              R3, 3   # 0x341a
        C_ADD            R15, R3   # 0x341c
        C_AND            R1, R9   # 0x341e
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x3420
        CALL             R14, 128757   # 0x3424
        MOVI             R15, 2   # 0x3428
        LD_GLOBAL        R15, R15, 24   # 0x342c
        SRD              R3, 3   # 0x3430
        C_ADD            R15, R3   # 0x3432
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x3434
        C_ADDI           R8, 1   # 0x3438
        LD_GLOBAL        R0, R15, 80   # 0x343a
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x343e
        BRA_PRED         0, L33d0   # 0x3442
        MOVI             R0, 36   # 0x3446
        ADDI             R0, R0, 98   # 0x344a
        SZ_GLOBAL_LD_U16 R0, R15, R0, 0, 0   # 0x344e
L3452:  MOVI             R2, 36   # 0x3452
        ADDI             R3, R2, 102   # 0x3456
        SZ_GLOBAL_LD_U16 R5, R15, R3, 0, 0   # 0x345a
        ADDI             R2, R2, 100   # 0x345e
        SZ_GLOBAL_LD_U16 R2, R15, R2, 0, 0   # 0x3462
L3466:  LD_LOCAL         R4, 200   # 0x3466
        C_SHLI           R4, 3   # 0x346a
        LD_LOCAL         R3, 208   # 0x346c
        C_ADD            R3, R4   # 0x3470
        LD_LOCAL         R4, 204   # 0x3472
        SZ_GLOBAL_ST_16  R1, R4, R3, 0, 0   # 0x3476
        ADDI             R1, R3, 2   # 0x347a
        SZ_GLOBAL_ST_16  R0, R4, R1, 0, 0   # 0x347e
        ADDI             R0, R3, 4   # 0x3482
        SZ_GLOBAL_ST_16  R2, R4, R0, 0, 0   # 0x3486
        ADDI             R0, R3, 6   # 0x348a
        SZ_GLOBAL_ST_16  R5, R4, R0, 0, 0   # 0x348e
        C_EXIT           0   # 0x3492

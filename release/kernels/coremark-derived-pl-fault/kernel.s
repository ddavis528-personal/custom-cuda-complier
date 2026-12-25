# coremark-derived-pl-fault: test/coremark-derived -DCCV_SEED_PER_LANE, compiled with
# -ccv-test-i16-legal so that it FAULTS (O-81's negative kernel); ccv-as
# source, reassembled byte for byte by tools/ccv-dis.py --check. Load at
# ccv-sim's -code-base (0x1000); the kernel's entry is 0x386a.
        ST_LOCAL         R14, 68   # 0x0000
        C_MOV            R14, R3   # 0x0004
        C_MOV            R7, R2   # 0x0006
        MOVI48           R0, 3435973837   # 0x0008
        MUL_HI_U         R9, R1, R0, R0   # 0x000e
        C_SHRI           R9, 4   # 0x0012
        ADDI             R2, R9, -2   # 0x0014
        SHLI             R0, R2, 4   # 0x0018
        ADD              R10, R14, R0, R0   # 0x001c
        C_MOV            R0, R2   # 0x0020
        SHLI             R5, R7, 16   # 0x0022
        ADD              R13, R5, R10, R0   # 0x0026
        OR               R2, R5, R10, R0   # 0x002a
        C_ANDN           R2, R13   # 0x002e
        AND              R3, R5, R10, R0   # 0x0030
        C_OR             R2, R3   # 0x0034
        ST_GLOBAL_IDX    R13, R7, R14, 0, 8   # 0x0036
        SHRI             R15, R2, 31   # 0x003a
        SHRI             R6, R7, 16   # 0x003e
        ADD              R8, R6, R15, R0   # 0x0042
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x0046
        MOVI             R2, 0   # 0x004a
        ST_GLOBAL_IDX    R2, R7, R14, 0, 4   # 0x004e
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x0052
        MOVI             R3, 32896   # 0x0056
        C_CHWIDTH        R3, 1   # 0x005a
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 0   # 0x005c
        C_CHWIDTH        R3, 0   # 0x0060
        C_MOV            R3, R2   # 0x0062
        C_CHWIDTH        R3, 1   # 0x0064
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 2   # 0x0066
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x006a
        ST_LOCAL         R10, 16   # 0x006e
        BRA_PRED         0, L00f0   # 0x0072
        C_CHWIDTH        R3, 0   # 0x0076
        ADDI             R3, R14, 16   # 0x0078
        C_MOV            R2, R10   # 0x007c
        ADD              R10, R5, R3, R0   # 0x007e
        OR               R11, R5, R3, R0   # 0x0082
        C_ANDN           R11, R10   # 0x0086
        AND              R12, R5, R3, R0   # 0x0088
        C_OR             R11, R12   # 0x008c
        MOVI             R12, 0   # 0x008e
        ST_GLOBAL_IDX    R12, R7, R14, 0, 20   # 0x0092
        ST_GLOBAL_IDX    R12, R7, R14, 0, 16   # 0x0096
        ST_GLOBAL_IDX    R10, R7, R14, 0, 0   # 0x009a
        SHRI             R10, R11, 31   # 0x009e
        C_ADD            R10, R6   # 0x00a2
        ST_GLOBAL_IDX    R10, R7, R14, 0, 4   # 0x00a4
        ADDI             R10, R2, 4   # 0x00a8
        ADD              R11, R5, R10, R0   # 0x00ac
        ST_GLOBAL_IDX    R11, R7, R14, 0, 24   # 0x00b0
        OR               R12, R5, R10, R0   # 0x00b4
        ANDN             R11, R12, R11, R0   # 0x00b8
        C_AND            R10, R5   # 0x00bc
        C_OR             R10, R11   # 0x00be
        SHRI             R10, R10, 31   # 0x00c0
        C_ADD            R10, R6   # 0x00c4
        ST_GLOBAL_IDX    R10, R7, R14, 0, 28   # 0x00c6
        MOVI             R10, 32767   # 0x00ca
        C_CHWIDTH        R10, 1   # 0x00ce
        SZ_GLOBAL_ST_16  R10, R7, R2, 0, 6   # 0x00d0
        C_CHWIDTH        R10, 0   # 0x00d4
        MOVI             R10, 65535   # 0x00d6
        C_CHWIDTH        R10, 1   # 0x00da
        SZ_GLOBAL_ST_16  R10, R7, R2, 0, 4   # 0x00dc
        C_CHWIDTH        R10, 0   # 0x00e0
        ADDI             R12, R14, 32   # 0x00e2
        ADDI             R10, R2, 8   # 0x00e6
        ST_LOCAL         R7, 12   # 0x00ea
        C_BRA            L0100   # 0x00ee
L00f0:  C_CHWIDTH        R3, 0   # 0x00f0
        ST_LOCAL         R2, 12   # 0x00f2
        ADDI             R12, R14, 16   # 0x00f6
        C_ADDI           R10, 4   # 0x00fa
        MOVI             R3, 0   # 0x00fc
L0100:  C_MOV            R11, R4   # 0x0100
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0102
        ST_LOCAL         R0, 72   # 0x0106
        BRA_PRED         0, L059c   # 0x010a
        ST_LOCAL         R11, 32   # 0x010e
        ANDI             R2, R9, 1   # 0x0112
        ADDI             R1, R1, -60   # 0x0116
        SETP_LT_U_NPI    P0, R0, R1, 20   # 0x011a
        SHLI             R1, R0, 2   # 0x011e
        ST_LOCAL         R1, 20   # 0x0122
        BRA_PRED         4, L0138   # 0x0126
        MOVI             R1, 0   # 0x012a
        C_MOV            R4, R1   # 0x012e
        MOVI             R9, 0   # 0x0130
        BRA              L0450   # 0x0134
L0138:  ST_LOCAL         R2, 76   # 0x0138
        MOVI             R4, 0   # 0x013c
        ANDI             R0, R0, -2   # 0x0140
        ST_LOCAL         R0, 24   # 0x0144
        MOVI             R1, 120   # 0x0148
        C_MOV            R2, R1   # 0x014c
        ST_LOCAL         R2, 44   # 0x014e
        MOVI             R1, 6   # 0x0152
        C_MOV            R2, R1   # 0x0156
        ST_LOCAL         R2, 56   # 0x0158
        MOVI             R1, 32767   # 0x015c
        C_MOV            R2, R1   # 0x0160
        ST_LOCAL         R2, 48   # 0x0162
        MOVI             R1, 1   # 0x0166
        C_MOV            R2, R1   # 0x016a
        ST_LOCAL         R2, 60   # 0x016c
        MOVI             R1, 7   # 0x0170
        C_MOV            R2, R1   # 0x0174
        ST_LOCAL         R2, 64   # 0x0176
        ST_LOCAL         R15, 28   # 0x017a
        ST_LOCAL         R13, 36   # 0x017e
        ST_LOCAL         R8, 40   # 0x0182
        C_BRA            L019a   # 0x0186
L0188:  C_MOV            R10, R11   # 0x0188
        C_MOV            R12, R9   # 0x018a
L018c:  C_ADDI           R4, 2   # 0x018c
        LD_LOCAL         R0, 24   # 0x018e
        SETP_EQ_NP       P0, R0, R0, R4   # 0x0192
        BRA_PRED         0, L0444   # 0x0196
L019a:  ADDI             R9, R12, 16   # 0x019a
        ADD              R1, R5, R9, R0   # 0x019e
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x01a2
        OR               R11, R5, R9, R0   # 0x01a6
        ANDN             R1, R11, R1, R0   # 0x01aa
        AND              R11, R5, R9, R0   # 0x01ae
        C_OR             R1, R11   # 0x01b2
        SHRI             R1, R1, 31   # 0x01b4
        SETP_EQ_NP       P1, R0, R1, R15   # 0x01b8
        ADD              R11, R6, R1, R0   # 0x01bc
        C_MOV            R1, R4   # 0x01c0
        SETP_LT_U_NP     P2, R0, R11, R8   # 0x01c2
        BRA_PRED         2, L01d8   # 0x01c6
        PAND             P0, 1, 0   # 0x01ca
        BRA_PRED         0, L01d8   # 0x01cc
        C_MOV            R11, R10   # 0x01d0
        C_MOV            R9, R12   # 0x01d2
        BRA              L02e8   # 0x01d4
L01d8:  LD_LOCAL         R0, 16   # 0x01d8
        LD_LOCAL         R2, 20   # 0x01dc
        ADD              R11, R0, R2, R0   # 0x01e0
        ADD              R0, R5, R11, R0   # 0x01e4
        OR               R2, R5, R11, R0   # 0x01e8
        C_ANDN           R2, R0   # 0x01ec
        C_AND            R11, R5   # 0x01ee
        C_OR             R2, R11   # 0x01f0
        ADDI             R11, R10, 4   # 0x01f2
        ADD              R8, R5, R11, R0   # 0x01f6
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x01fa
        OR               R0, R5, R11, R0   # 0x01fe
        C_ANDN           R0, R8   # 0x0202
        AND              R8, R5, R11, R0   # 0x0204
        C_OR             R0, R8   # 0x0208
        SHRI             R0, R0, 31   # 0x020a
        SHRI             R2, R2, 31   # 0x020e
        SETP_EQ_NP       P1, R0, R0, R2   # 0x0212
        C_ADD            R0, R6   # 0x0216
        C_ADD            R2, R6   # 0x0218
        SETP_LT_U_NP     P2, R0, R0, R2   # 0x021a
        BRA_PRED         2, L022e   # 0x021e
        PAND             P0, 1, 0   # 0x0222
        BRA_PRED         0, L022e   # 0x0224
        C_MOV            R11, R10   # 0x0228
        C_MOV            R9, R12   # 0x022a
        C_BRA            L02de   # 0x022c
L022e:  C_CHWIDTH        R0, 1   # 0x022e
        LD_LOCAL         R2, 32   # 0x0230
        XOR              R0, R1, R2, R0   # 0x0234
        C_CHWIDTH        R0, 0   # 0x0238
        SHLI             R0, R0, 3   # 0x023a
        LD_LOCAL         R2, 44   # 0x023e
        C_CHWIDTH        R2, 1   # 0x0242
        AND              R2, R0, R2, R0   # 0x0244
        LD_LOCAL         R0, 56   # 0x0248
        C_CHWIDTH        R0, 1   # 0x024c
        AND              R0, R1, R0, R0   # 0x024e
        OR               R0, R2, R0, R0   # 0x0252
        CHWIDTH_MULTI    5, 0   # 0x0256
        MULI             R0, R0, 257   # 0x025a
        C_CHWIDTH        R0, 1   # 0x025e
        LD_LOCAL         R13, 12   # 0x0260
        SHLI             R2, R13, 16   # 0x0264
        AND              R8, R2, R3, R0   # 0x0268
        ADD              R15, R2, R3, R0   # 0x026c
        C_OR             R2, R3   # 0x0270
        C_ANDN           R2, R15   # 0x0272
        C_OR             R2, R8   # 0x0274
        SHRI             R2, R2, 31   # 0x0276
        SHRI             R3, R13, 16   # 0x027a
        C_ADD            R2, R3   # 0x027e
        ST_GLOBAL_IDX    R15, R7, R12, 0, 0   # 0x0280
        ST_GLOBAL_IDX    R2, R7, R12, 0, 4   # 0x0284
        ADD              R2, R5, R12, R0   # 0x0288
        OR               R3, R5, R12, R0   # 0x028c
        C_ANDN           R3, R2   # 0x0290
        AND              R15, R5, R12, R0   # 0x0292
        C_OR             R3, R15   # 0x0296
        SHRI             R3, R3, 31   # 0x0298
        C_ADD            R3, R6   # 0x029c
        ST_GLOBAL_IDX    R3, R7, R14, 0, 4   # 0x029e
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x02a2
        ADD              R2, R5, R10, R0   # 0x02a6
        OR               R3, R5, R10, R0   # 0x02aa
        C_ANDN           R3, R2   # 0x02ae
        AND              R15, R5, R10, R0   # 0x02b0
        C_OR             R3, R15   # 0x02b4
        LD_LOCAL         R15, 28   # 0x02b6
        SHRI             R3, R3, 31   # 0x02ba
        C_ADD            R3, R6   # 0x02be
        ST_GLOBAL_IDX    R3, R7, R12, 0, 12   # 0x02c0
        ST_GLOBAL_IDX    R2, R7, R12, 0, 8   # 0x02c4
        LD_LOCAL         R3, 48   # 0x02c8
        C_CHWIDTH        R3, 1   # 0x02cc
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 2   # 0x02ce
        C_CHWIDTH        R3, 0   # 0x02d2
        SZ_GLOBAL_ST_16  R0, R7, R10, 0, 0   # 0x02d4
        ST_LOCAL         R7, 12   # 0x02d8
        C_MOV            R3, R12   # 0x02dc
L02de:  C_CHWIDTH        R0, 0   # 0x02de
        LD_LOCAL         R8, 40   # 0x02e0
        LD_LOCAL         R13, 36   # 0x02e4
L02e8:  ADDI             R12, R9, 16   # 0x02e8
        ADD              R0, R5, R12, R0   # 0x02ec
        SETP_LT_U_NP     P0, R0, R0, R13   # 0x02f0
        OR               R2, R5, R12, R0   # 0x02f4
        ANDN             R0, R2, R0, R0   # 0x02f8
        AND              R2, R5, R12, R0   # 0x02fc
        C_OR             R0, R2   # 0x0300
        SHRI             R0, R0, 31   # 0x0302
        SETP_EQ_NP       P1, R0, R0, R15   # 0x0306
        C_ADD            R0, R6   # 0x030a
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x030c
        BRA_PRED         2, L031a   # 0x0310
        PAND             P0, 1, 0   # 0x0314
        BRA_PRED         4, L0188   # 0x0316
L031a:  LD_LOCAL         R0, 16   # 0x031a
        LD_LOCAL         R2, 20   # 0x031e
        C_ADD            R0, R2   # 0x0322
        ADD              R2, R5, R0, R0   # 0x0324
        OR               R15, R5, R0, R0   # 0x0328
        C_ANDN           R15, R2   # 0x032c
        C_AND            R0, R5   # 0x032e
        C_OR             R0, R15   # 0x0330
        ADDI             R10, R11, 4   # 0x0332
        ADD              R15, R5, R10, R0   # 0x0336
        SETP_LT_U_NP     P0, R0, R15, R2   # 0x033a
        OR               R2, R5, R10, R0   # 0x033e
        C_ANDN           R2, R15   # 0x0342
        AND              R15, R5, R10, R0   # 0x0344
        C_OR             R2, R15   # 0x0348
        SHRI             R2, R2, 31   # 0x034a
        SHRI             R0, R0, 31   # 0x034e
        SETP_EQ_NP       P1, R0, R2, R0   # 0x0352
        C_ADD            R2, R6   # 0x0356
        C_ADD            R0, R6   # 0x0358
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x035a
        BRA_PRED         2, L036e   # 0x035e
        PAND             P0, 1, 0   # 0x0362
        BRA_PRED         0, L036e   # 0x0364
        C_MOV            R10, R11   # 0x0368
        C_MOV            R12, R9   # 0x036a
        C_BRA            L043c   # 0x036c
L036e:  C_CHWIDTH        R0, 1   # 0x036e
        LD_LOCAL         R2, 60   # 0x0370
        C_CHWIDTH        R2, 1   # 0x0374
        OR               R2, R1, R2, R0   # 0x0376
        LD_LOCAL         R1, 32   # 0x037a
        XOR              R0, R2, R1, R0   # 0x037e
        C_CHWIDTH        R0, 0   # 0x0382
        LD_LOCAL         R1, 64   # 0x0384
        AND              R2, R2, R1, R0   # 0x0388
        SHLI             R0, R0, 3   # 0x038c
        LD_LOCAL         R1, 44   # 0x0390
        C_CHWIDTH        R1, 1   # 0x0394
        AND              R1, R0, R1, R0   # 0x0396
        C_CHWIDTH        R0, 1   # 0x039a
        OR               R0, R1, R2, R0   # 0x039c
        CHWIDTH_MULTI    7, 0   # 0x03a0
        MULI             R0, R0, 257   # 0x03a4
        C_MOV            R2, R0   # 0x03a8
        ST_LOCAL         R2, 52   # 0x03aa
        C_MOV            R0, R6   # 0x03ae
        C_MOV            R6, R13   # 0x03b0
        C_MOV            R13, R8   # 0x03b2
        LD_LOCAL         R8, 12   # 0x03b4
        SHLI             R1, R8, 16   # 0x03b8
        AND              R2, R1, R3, R0   # 0x03bc
        ADD              R15, R1, R3, R0   # 0x03c0
        C_OR             R1, R3   # 0x03c4
        C_ANDN           R1, R15   # 0x03c6
        C_OR             R1, R2   # 0x03c8
        SHRI             R1, R1, 31   # 0x03ca
        SHRI             R2, R8, 16   # 0x03ce
        C_MOV            R8, R13   # 0x03d2
        C_MOV            R13, R6   # 0x03d4
        C_MOV            R6, R0   # 0x03d6
        C_ADD            R1, R2   # 0x03d8
        ST_GLOBAL_IDX    R15, R7, R9, 0, 0   # 0x03da
        ST_GLOBAL_IDX    R1, R7, R9, 0, 4   # 0x03de
        ADD              R1, R5, R9, R0   # 0x03e2
        OR               R2, R5, R9, R0   # 0x03e6
        C_ANDN           R2, R1   # 0x03ea
        AND              R3, R5, R9, R0   # 0x03ec
        C_OR             R2, R3   # 0x03f0
        SHRI             R2, R2, 31   # 0x03f2
        C_ADD            R2, R6   # 0x03f6
        ST_GLOBAL_IDX    R2, R7, R14, 0, 4   # 0x03f8
        ST_GLOBAL_IDX    R1, R7, R14, 0, 0   # 0x03fc
        ADD              R1, R5, R11, R0   # 0x0400
        OR               R2, R5, R11, R0   # 0x0404
        C_ANDN           R2, R1   # 0x0408
        AND              R3, R5, R11, R0   # 0x040a
        C_OR             R2, R3   # 0x040e
        SHRI             R2, R2, 31   # 0x0410
        C_ADD            R2, R6   # 0x0414
        ST_GLOBAL_IDX    R2, R7, R9, 0, 12   # 0x0416
        ST_GLOBAL_IDX    R1, R7, R9, 0, 8   # 0x041a
        LD_LOCAL         R3, 48   # 0x041e
        C_CHWIDTH        R3, 1   # 0x0422
        SZ_GLOBAL_ST_16  R3, R7, R11, 0, 2   # 0x0424
        C_CHWIDTH        R3, 0   # 0x0428
        LD_LOCAL         R3, 52   # 0x042a
        C_CHWIDTH        R3, 1   # 0x042e
        SZ_GLOBAL_ST_16  R3, R7, R11, 0, 0   # 0x0430
        C_CHWIDTH        R3, 0   # 0x0434
        ST_LOCAL         R7, 12   # 0x0436
        C_MOV            R3, R9   # 0x043a
L043c:  LD_LOCAL         R15, 28   # 0x043c
        BRA              L018c   # 0x0440
L0444:  C_CHWIDTH        R4, 1   # 0x0444
        LD_LOCAL         R1, 12   # 0x0446
        C_MOV            R9, R3   # 0x044a
        LD_LOCAL         R2, 76   # 0x044c
L0450:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x0450
        LD_LOCAL         R11, 32   # 0x0454
        BRA_PRED         0, L05a2   # 0x0458
        LD_LOCAL         R0, 16   # 0x045c
        LD_LOCAL         R1, 20   # 0x0460
        C_ADD            R0, R1   # 0x0464
        ADD              R1, R5, R0, R0   # 0x0466
        OR               R9, R5, R0, R0   # 0x046a
        C_ANDN           R9, R1   # 0x046e
        C_AND            R0, R5   # 0x0470
        C_OR             R0, R9   # 0x0472
        ADDI             R9, R10, 4   # 0x0474
        ADD              R11, R5, R9, R0   # 0x0478
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x047c
        ST_PRED_LOCAL    1, 80   # 0x0480
        OR               R1, R5, R9, R0   # 0x0484
        C_ANDN           R1, R11   # 0x0488
        C_AND            R9, R5   # 0x048a
        C_OR             R1, R9   # 0x048c
        SHRI             R1, R1, 31   # 0x048e
        SHRI             R0, R0, 31   # 0x0492
        SETP_EQ_NP       P0, R0, R1, R0   # 0x0496
        ST_PRED_LOCAL    1, 84   # 0x049a
        C_ADD            R1, R6   # 0x049e
        C_ADD            R0, R6   # 0x04a0
        SETP_LT_U_NP     P2, R0, R1, R0   # 0x04a2
        ADDI             R0, R12, 16   # 0x04a6
        ADD              R1, R5, R0, R0   # 0x04aa
        C_MOV            R2, R15   # 0x04ae
        SETP_LE_U_NP     P0, R0, R13, R1   # 0x04b0
        OR               R15, R5, R0, R0   # 0x04b4
        ANDN             R1, R15, R1, R0   # 0x04b8
        C_AND            R0, R5   # 0x04bc
        C_OR             R0, R1   # 0x04be
        SHRI             R0, R0, 31   # 0x04c0
        SETP_NE_NP       P1, R0, R0, R2   # 0x04c4
        POR              P0, 1, 0   # 0x04c8
        C_ADD            R0, R6   # 0x04ca
        SETP_LE_U_NP     P1, R0, R8, R0   # 0x04cc
        PAND             P0, 1, 0   # 0x04d0
        BRA_PRED         0, L08cc   # 0x04d2
        C_CHWIDTH        R4, 1   # 0x04d6
        LD_PRED_LOCAL    1, 80   # 0x04d8
        LD_PRED_LOCAL    2, 80   # 0x04dc
        PAND             P0, 1, 0   # 0x04e0
        POR              P0, 2, 0   # 0x04e2
        LD_LOCAL         R11, 32   # 0x04e4
        BRA_PRED         4, L059c   # 0x04e8
        LD_LOCAL         R15, 12   # 0x04ec
        SHLI             R0, R15, 16   # 0x04f0
        AND              R1, R0, R3, R0   # 0x04f4
        ADD              R2, R0, R3, R0   # 0x04f8
        C_OR             R0, R3   # 0x04fc
        C_ANDN           R0, R2   # 0x04fe
        C_OR             R0, R1   # 0x0500
        SHRI             R0, R0, 31   # 0x0502
        SHRI             R1, R15, 16   # 0x0506
        C_ADD            R0, R1   # 0x050a
        ST_GLOBAL_IDX    R2, R7, R12, 0, 0   # 0x050c
        ST_GLOBAL_IDX    R0, R7, R12, 0, 4   # 0x0510
        ADD              R0, R5, R12, R0   # 0x0514
        OR               R1, R5, R12, R0   # 0x0518
        C_ANDN           R1, R0   # 0x051c
        AND              R2, R5, R12, R0   # 0x051e
        C_OR             R1, R2   # 0x0522
        SHRI             R1, R1, 31   # 0x0524
        C_ADD            R1, R6   # 0x0528
        ST_GLOBAL_IDX    R1, R7, R14, 0, 4   # 0x052a
        ST_GLOBAL_IDX    R0, R7, R14, 0, 0   # 0x052e
        ADD              R0, R5, R10, R0   # 0x0532
        OR               R1, R5, R10, R0   # 0x0536
        C_ANDN           R1, R0   # 0x053a
        AND              R2, R5, R10, R0   # 0x053c
        C_CHWIDTH        R5, 1   # 0x0540
        C_OR             R1, R2   # 0x0542
        SHRI             R1, R1, 31   # 0x0544
        C_ADD            R1, R6   # 0x0548
        C_CHWIDTH        R6, 1   # 0x054a
        ST_GLOBAL_IDX    R1, R7, R12, 0, 12   # 0x054c
        ST_GLOBAL_IDX    R0, R7, R12, 0, 8   # 0x0550
        MOVI             R0, 7   # 0x0554
        AND              R6, R4, R0, R0   # 0x0558
        C_CHWIDTH        R0, 1   # 0x055c
        XOR              R0, R4, R11, R0   # 0x055e
        C_CHWIDTH        R0, 0   # 0x0562
        MOVI             R1, 32767   # 0x0564
        C_CHWIDTH        R1, 1   # 0x0568
        SZ_GLOBAL_ST_16  R1, R7, R10, 0, 2   # 0x056a
        C_CHWIDTH        R1, 0   # 0x056e
        SHLI             R0, R0, 3   # 0x0570
        MOVI             R1, 120   # 0x0574
        AND              R5, R0, R1, R0   # 0x0578
        C_CHWIDTH        R0, 1   # 0x057c
        OR               R0, R5, R6, R0   # 0x057e
        CHWIDTH_MULTI    33, 0   # 0x0582
        MULI             R0, R0, 257   # 0x0586
        C_MOV            R1, R0   # 0x058a
        C_CHWIDTH        R0, 0   # 0x058c
        C_CHWIDTH        R1, 1   # 0x058e
        SZ_GLOBAL_ST_16  R1, R7, R10, 0, 0   # 0x0590
        C_CHWIDTH        R1, 0   # 0x0594
        C_MOV            R1, R7   # 0x0596
        C_MOV            R9, R12   # 0x0598
        C_BRA            L05a2   # 0x059a
L059c:  LD_LOCAL         R1, 12   # 0x059c
        C_MOV            R9, R3   # 0x05a0
L05a2:  CHWIDTH_MULTI    80, 0   # 0x05a2
        LD_GLOBAL_IDX    R2, R1, R9, 0, 4   # 0x05a6
        LD_GLOBAL_IDX    R0, R1, R9, 0, 0   # 0x05aa
        MOVI             R5, 65535   # 0x05ae
        AND              R3, R2, R5, R0   # 0x05b2
        C_OR             R3, R0   # 0x05b6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x05b8
        BRA_PRED         0, L0662   # 0x05bc
        SHRI             R3, R0, 16   # 0x05c0
        SHLI             R2, R2, 16   # 0x05c4
        OR               R8, R2, R3, R0   # 0x05c8
        AND              R10, R0, R5, R0   # 0x05cc
        MOVI48           R0, 3435973837   # 0x05d0
        LD_LOCAL         R2, 72   # 0x05d6
        MUL_HI_U         R0, R2, R0, R0   # 0x05da
        MOVI             R2, 1   # 0x05de
        C_SHRI           R0, 2   # 0x05e2
        MOVI             R3, 16383   # 0x05e4
        C_MOV            R6, R3   # 0x05e8
        MOVI             R3, 1792   # 0x05ea
        C_MOV            R4, R3   # 0x05ee
        C_BRA            L0630   # 0x05f0
L05f2:  LD_GLOBAL_IDX    R8, R1, R9, 0, 8   # 0x05f2
        LD_GLOBAL_IDX    R1, R1, R9, 0, 12   # 0x05f6
        SHLI             R1, R1, 16   # 0x05fa
        SHRI             R9, R8, 16   # 0x05fe
        C_OR             R1, R9   # 0x0602
        C_AND            R8, R5   # 0x0604
        SZ_GLOBAL_ST_16  R13, R1, R8, 0, 2   # 0x0606
        LD_GLOBAL_IDX    R1, R15, R3, 0, 4   # 0x060a
        LD_GLOBAL_IDX    R9, R15, R3, 0, 0   # 0x060e
        SHRI             R8, R9, 16   # 0x0612
        SHLI             R10, R1, 16   # 0x0616
        C_OR             R8, R10   # 0x061a
        C_AND            R1, R5   # 0x061c
        C_OR             R1, R9   # 0x061e
        AND              R10, R9, R5, R0   # 0x0620
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0624
        C_MOV            R1, R15   # 0x0628
        C_MOV            R9, R3   # 0x062a
        BRA_PRED         4, L0662   # 0x062c
L0630:  C_CHWIDTH        R12, 1   # 0x0630
        C_CHWIDTH        R13, 0   # 0x0632
        C_MOV            R3, R10   # 0x0634
        C_MOV            R15, R8   # 0x0636
        C_MOV            R13, R2   # 0x0638
        C_CHWIDTH        R13, 1   # 0x063a
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x063c
        C_ADDI           R2, 1   # 0x0640
        BRA_PRED         0, L05f2   # 0x0642
        XOR              R13, R13, R11, R0   # 0x0646
        AND              R13, R13, R6, R0   # 0x064a
        C_MOV            R8, R2   # 0x064e
        C_CHWIDTH        R8, 1   # 0x0650
        C_CHWIDTH        R8, 0   # 0x0652
        SHLI             R8, R8, 8   # 0x0654
        AND              R12, R8, R4, R0   # 0x0658
        OR               R13, R12, R13, R0   # 0x065c
        C_BRA            L05f2   # 0x0660
L0662:  MOVI             R10, 1   # 0x0662
        MOVI             R6, 0   # 0x0666
        C_BRA            L068e   # 0x066a
L066c:  ST_GLOBAL_IDX    R6, R4, R1, 0, 4   # 0x066c
        ST_GLOBAL_IDX    R6, R4, R1, 0, 0   # 0x0670
        C_SHLI           R10, 1   # 0x0674
        LD_LOCAL         R0, 20   # 0x0676
        SETP_NE_NPI      P0, R0, R0, 0   # 0x067a
        LD_LOCAL         R1, 12   # 0x067e
        C_MOV            R7, R1   # 0x0682
        LD_LOCAL         R2, 16   # 0x0684
        C_MOV            R14, R2   # 0x0688
        BRA_PRED         4, L08c2   # 0x068a
L068e:  MOVI             R2, 0   # 0x068e
        MOVI             R4, 0   # 0x0692
        MOVI             R1, 0   # 0x0696
        MOVI             R0, 0   # 0x069a
        ST_LOCAL         R0, 12   # 0x069e
        ST_LOCAL         R0, 16   # 0x06a2
        ST_LOCAL         R10, 28   # 0x06a6
        C_BRA            L06bc   # 0x06aa
L06ac:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x06ac
        LD_LOCAL         R10, 28   # 0x06b0
        LD_LOCAL         R2, 24   # 0x06b4
        BRA_PRED         0, L066c   # 0x06b8
L06bc:  ST_LOCAL         R2, 20   # 0x06bc
        SETP_LT_NPI      P0, R0, R10, 1   # 0x06c0
        BRA_PRED         0, L0702   # 0x06c4
        MOVI             R0, 0   # 0x06c8
        C_MOV            R3, R7   # 0x06cc
        C_MOV            R15, R14   # 0x06ce
L06d0:  LD_GLOBAL_IDX    R8, R3, R15, 0, 4   # 0x06d0
        LD_GLOBAL_IDX    R2, R3, R15, 0, 0   # 0x06d4
        AND              R3, R8, R5, R0   # 0x06d8
        C_OR             R3, R2   # 0x06dc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x06de
        BRA_PRED         4, L070c   # 0x06e2
        SHRI             R3, R2, 16   # 0x06e6
        SHLI             R15, R8, 16   # 0x06ea
        C_OR             R3, R15   # 0x06ee
        AND              R15, R2, R5, R0   # 0x06f0
        C_ADDI           R0, 1   # 0x06f4
        SETP_EQ_NP       P0, R0, R10, R0   # 0x06f6
        BRA_PRED         4, L06d0   # 0x06fa
        C_MOV            R9, R10   # 0x06fe
        C_BRA            L0718   # 0x0700
L0702:  MOVI             R9, 0   # 0x0702
        C_MOV            R3, R7   # 0x0706
        C_MOV            R15, R14   # 0x0708
        C_BRA            L0718   # 0x070a
L070c:  MOVI             R3, 0   # 0x070c
        ADDI             R9, R0, 1   # 0x0710
        MOVI             R15, 0   # 0x0714
L0718:  LD_LOCAL         R0, 20   # 0x0718
        C_ADDI           R0, 1   # 0x071c
        ST_LOCAL         R0, 24   # 0x071e
        C_MOV            R2, R7   # 0x0722
        C_MOV            R0, R14   # 0x0724
        C_MOV            R7, R3   # 0x0726
        C_MOV            R14, R15   # 0x0728
        C_BRA            L0740   # 0x072a
L072c:  ST_LOCAL         R15, 12   # 0x072c
        ST_LOCAL         R8, 16   # 0x0730
L0734:  C_MOV            R2, R12   # 0x0734
        C_MOV            R0, R11   # 0x0736
        C_MOV            R7, R13   # 0x0738
        C_MOV            R14, R3   # 0x073a
        C_MOV            R4, R15   # 0x073c
        C_MOV            R1, R8   # 0x073e
L0740:  SETP_LT_NP       P0, R0, R6, R9   # 0x0740
        BRA_PRED         0, L0776   # 0x0744
        SHLI             R3, R7, 16   # 0x0748
        AND              R15, R3, R14, R0   # 0x074c
        ADD              R8, R3, R14, R0   # 0x0750
        C_OR             R3, R14   # 0x0754
        C_ANDN           R3, R8   # 0x0756
        C_OR             R3, R15   # 0x0758
        SHRI             R3, R3, 31   # 0x075a
        SHRI             R15, R7, 16   # 0x075e
        C_ADD            R3, R15   # 0x0762
        C_OR             R3, R8   # 0x0764
        SETP_LT_NPI      P0, R0, R10, 1   # 0x0766
        BRA_PRED         0, L06ac   # 0x076a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x076e
        BRA_PRED         0, L06ac   # 0x0772
L0776:  SETP_NE_NPI      P0, R0, R9, 0   # 0x0776
        BRA_PRED         4, L0848   # 0x077a
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x077e
        BRA_PRED         0, L081e   # 0x0782
        C_CHWIDTH        R12, 0   # 0x0786
        SHLI             R3, R7, 16   # 0x0788
        AND              R15, R3, R14, R0   # 0x078c
        ADD              R8, R3, R14, R0   # 0x0790
        C_OR             R3, R14   # 0x0794
        C_ANDN           R3, R8   # 0x0796
        C_OR             R3, R15   # 0x0798
        SHRI             R3, R3, 31   # 0x079a
        SHRI             R15, R7, 16   # 0x079e
        C_ADD            R3, R15   # 0x07a2
        C_OR             R3, R8   # 0x07a4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x07a6
        BRA_PRED         4, L081e   # 0x07aa
        C_CHWIDTH        R13, 1   # 0x07ae
        LD_GLOBAL_IDX    R3, R2, R0, 0, 8   # 0x07b0
        LD_GLOBAL_IDX    R15, R2, R0, 0, 12   # 0x07b4
        SHLI             R15, R15, 16   # 0x07b8
        SHRI             R8, R3, 16   # 0x07bc
        C_OR             R15, R8   # 0x07c0
        LD_GLOBAL_IDX    R8, R7, R14, 0, 8   # 0x07c2
        LD_GLOBAL_IDX    R11, R7, R14, 0, 12   # 0x07c6
        C_AND            R3, R5   # 0x07ca
        SZ_GLOBAL_LD_U8  R13, R15, R3, 0, 1   # 0x07cc
        SZ_GLOBAL_ST_8   R13, R15, R3, 0, 0   # 0x07d0
        SHLI             R11, R11, 16   # 0x07d4
        SHRI             R12, R8, 16   # 0x07d8
        C_OR             R11, R12   # 0x07dc
        C_AND            R8, R5   # 0x07de
        SZ_GLOBAL_LD_U8  R13, R11, R8, 0, 1   # 0x07e0
        SZ_GLOBAL_ST_8   R13, R11, R8, 0, 0   # 0x07e4
        SZ_GLOBAL_LD_U16 R13, R15, R3, 0, 2   # 0x07e8
        C_CHWIDTH        R3, 1   # 0x07ec
        SZ_GLOBAL_LD_U16 R3, R11, R8, 0, 2   # 0x07ee
        CVT_SEXT         R15, R3, R0, R0   # 0x07f2
        C_CHWIDTH        R3, 0   # 0x07f6
        CVT_SEXT         R3, R13, R0, R0   # 0x07f8
        SETP_LT_NP       P0, R0, R15, R3   # 0x07fc
        BRA_PRED         4, L081e   # 0x0800
        C_CHWIDTH        R13, 0   # 0x0804
        LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x0806
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x080a
        SHLI             R15, R15, 16   # 0x080e
        SHRI             R8, R3, 16   # 0x0812
        OR               R13, R15, R8, R0   # 0x0816
        C_AND            R3, R5   # 0x081a
        C_BRA            L0864   # 0x081c
L081e:  CHWIDTH_MULTI    12288, 0   # 0x081e
        LD_GLOBAL_IDX    R3, R2, R0, 0, 0   # 0x0822
        LD_GLOBAL_IDX    R15, R2, R0, 0, 4   # 0x0826
        SHLI             R15, R15, 16   # 0x082a
        SHRI             R8, R3, 16   # 0x082e
        OR               R12, R15, R8, R0   # 0x0832
        AND              R11, R3, R5, R0   # 0x0836
        ADDI             R9, R9, -1   # 0x083a
        C_MOV            R13, R7   # 0x083e
        C_MOV            R3, R14   # 0x0840
        C_MOV            R15, R2   # 0x0842
        C_MOV            R8, R0   # 0x0844
        C_BRA            L0872   # 0x0846
L0848:  C_CHWIDTH        R13, 0   # 0x0848
        LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x084a
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x084e
        SHLI             R15, R15, 16   # 0x0852
        SHRI             R8, R3, 16   # 0x0856
        OR               R13, R15, R8, R0   # 0x085a
        C_AND            R3, R5   # 0x085e
        MOVI             R9, 0   # 0x0860
L0864:  C_CHWIDTH        R12, 0   # 0x0864
        ADDI             R10, R10, -1   # 0x0866
        C_MOV            R12, R2   # 0x086a
        C_MOV            R11, R0   # 0x086c
        C_MOV            R15, R7   # 0x086e
        C_MOV            R8, R14   # 0x0870
L0872:  SHLI             R0, R4, 16   # 0x0872
        AND              R2, R0, R1, R0   # 0x0876
        ADD              R7, R0, R1, R0   # 0x087a
        C_OR             R0, R1   # 0x087e
        C_ANDN           R0, R7   # 0x0880
        C_OR             R0, R2   # 0x0882
        SHRI             R0, R0, 31   # 0x0884
        SHRI             R2, R4, 16   # 0x0888
        C_ADD            R0, R2   # 0x088c
        C_OR             R0, R7   # 0x088e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0890
        BRA_PRED         0, L072c   # 0x0894
        SHLI             R0, R15, 16   # 0x0898
        ADD              R2, R0, R8, R0   # 0x089c
        ST_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x08a0
        OR               R7, R0, R8, R0   # 0x08a4
        ANDN             R2, R7, R2, R0   # 0x08a8
        C_AND            R0, R8   # 0x08ac
        C_OR             R0, R2   # 0x08ae
        SHRI             R0, R0, 31   # 0x08b0
        SHRI             R2, R15, 16   # 0x08b4
        C_ADD            R0, R2   # 0x08b8
        ST_GLOBAL_IDX    R0, R4, R1, 0, 4   # 0x08ba
        BRA              L0734   # 0x08be
L08c2:  CHWIDTH_MULTI    12288, 0   # 0x08c2
        LD_LOCAL         R14, 68   # 0x08c6
        C_RET            224   # 0x08ca
L08cc:  LD_LOCAL         R1, 12   # 0x08cc
        C_MOV            R9, R3   # 0x08d0
        LD_LOCAL         R11, 32   # 0x08d2
        BRA              L05a2   # 0x08d6
        ST_LOCAL         R14, 44   # 0x08da
        ST_LOCAL         R6, 48   # 0x08de
        ST_LOCAL         R5, 52   # 0x08e2
        ST_LOCAL         R3, 24   # 0x08e6
        C_MOV            R0, R1   # 0x08ea
        MOVI             R7, 1   # 0x08ec
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x08f0
        MOV_P            R7, 0, R4, R0, R0   # 0x08f4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x08f8
        BRA_PRED         0, L091e   # 0x08fc
        MOVI48           R15, 4294967295   # 0x0900
        MOVI             R3, 8   # 0x0906
L090a:  ADDI             R4, R15, 2   # 0x090a
        C_MUL_LO         R4, R3   # 0x090e
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0910
        C_ADDI           R3, 8   # 0x0914
        C_ADDI           R15, 1   # 0x0916
        BRA_PRED         0, L090a   # 0x0918
        C_BRA            L0924   # 0x091c
L091e:  MOVI48           R15, 4294967295   # 0x091e
L0924:  SHLI             R1, R2, 16   # 0x0924
        LD_LOCAL         R0, 24   # 0x0928
        C_ADD            R0, R1   # 0x092c
        ST_LOCAL         R1, 56   # 0x092e
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0932
        SHRI             R3, R2, 16   # 0x0936
        ST_LOCAL         R3, 60   # 0x093a
        ADDI_P           R3, 0, R3, 1   # 0x093e
        C_NEG            R4, R0   # 0x0942
        ANDI             R1, R4, 3   # 0x0944
        ST_LOCAL         R1, 32   # 0x0948
        ADD              R4, R0, R1, R0   # 0x094c
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0950
        ADDI_P           R3, 0, R3, 1   # 0x0954
        MUL_LO           R1, R15, R15, R0   # 0x0958
        SHRI             R0, R1, 31   # 0x095c
        C_ADD            R0, R3   # 0x0960
        C_SHLI           R1, 1   # 0x0962
        ST_LOCAL         R1, 28   # 0x0964
        ADD              R3, R4, R1, R0   # 0x0968
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x096c
        ADDI_P           R0, 0, R0, 1   # 0x0970
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x0974
        BRA_PRED         0, L0b04   # 0x0978
        C_CHWIDTH        R0, 1   # 0x097c
        LD_LOCAL         R1, 24   # 0x097e
        C_MOV            R14, R1   # 0x0982
        MOVI             R9, 0   # 0x0984
        C_MOV            R6, R9   # 0x0988
        SUB              R0, R6, R14, R0   # 0x098a
        C_CHWIDTH        R0, 0   # 0x098e
        C_ANDI           R0, 3   # 0x0990
        ADD              R10, R1, R0, R0   # 0x0992
        MOVI             R11, 1   # 0x0996
        SHLI             R12, R15, 1   # 0x099a
        ANDI             R13, R15, -2   # 0x099e
        ANDI             R0, R15, 1   # 0x09a2
        ST_LOCAL         R0, 12   # 0x09a6
        LD_LOCAL         R0, 28   # 0x09aa
        ADD              R14, R10, R0, R0   # 0x09ae
        MOVI48           R0, 4294901760   # 0x09b2
        MOVI             R3, 255   # 0x09b8
        C_MOV            R6, R3   # 0x09bc
        MOVI             R4, 0   # 0x09be
        ST_LOCAL         R15, 36   # 0x09c2
        ST_LOCAL         R12, 40   # 0x09c6
        C_BRA            L09de   # 0x09ca
L09cc:  C_CHWIDTH        R5, 0   # 0x09cc
        C_ADD            R14, R12   # 0x09ce
        C_ADD            R10, R12   # 0x09d0
        C_ADD            R9, R15   # 0x09d2
        C_ADDI           R4, 1   # 0x09d4
        SETP_NE_NP       P0, R0, R4, R15   # 0x09d6
        BRA_PRED         4, L0b04   # 0x09da
L09de:  SETP_EQ_NPI      P0, R0, R15, 1   # 0x09de
        BRA_PRED         4, L09ec   # 0x09e2
        MOVI             R8, 0   # 0x09e6
        C_BRA            L0aa2   # 0x09ea
L09ec:  ST_LOCAL         R4, 20   # 0x09ec
        ST_LOCAL         R9, 16   # 0x09f0
        MOVI             R3, 0   # 0x09f4
        SHLI             R15, R11, 1   # 0x09f8
        MOVI             R8, 0   # 0x09fc
L0a00:  C_CHWIDTH        R5, 0   # 0x0a00
        ADD              R4, R11, R8, R0   # 0x0a02
        MUL_LO           R12, R7, R4, R0   # 0x0a06
        SRAI             R9, R12, 31   # 0x0a0a
        SHRI             R9, R9, 16   # 0x0a0e
        MADLO            R7, R7, R4, R9   # 0x0a12
        C_AND            R7, R0   # 0x0a16
        SUB              R7, R12, R7, R0   # 0x0a18
        ADD              R9, R14, R3, R0   # 0x0a1c
        ADD              R12, R4, R7, R0   # 0x0a20
        SZ_GLOBAL_ST_16  R12, R2, R9, 0, 0   # 0x0a24
        ADD              R12, R10, R3, R0   # 0x0a28
        ADD              R5, R15, R3, R0   # 0x0a2c
        ADD              R1, R5, R7, R0   # 0x0a30
        C_CHWIDTH        R1, 1   # 0x0a34
        AND              R1, R1, R6, R0   # 0x0a36
        SZ_GLOBAL_ST_16  R1, R2, R12, 0, 0   # 0x0a3a
        C_CHWIDTH        R1, 0   # 0x0a3e
        ADDI             R1, R4, 1   # 0x0a40
        MUL_LO           R4, R7, R1, R0   # 0x0a44
        C_MOV            R0, R13   # 0x0a48
        SRAI             R13, R4, 31   # 0x0a4a
        SHRI             R13, R13, 16   # 0x0a4e
        MADLO            R7, R7, R1, R13   # 0x0a52
        C_MOV            R13, R0   # 0x0a56
        MOVI48           R0, 4294901760   # 0x0a58
        C_AND            R7, R0   # 0x0a5e
        SUB              R7, R4, R7, R0   # 0x0a60
        ADDI             R4, R9, 2   # 0x0a64
        C_ADD            R1, R7   # 0x0a68
        SZ_GLOBAL_ST_16  R1, R2, R4, 0, 0   # 0x0a6a
        ADD              R1, R5, R7, R0   # 0x0a6e
        C_CHWIDTH        R5, 1   # 0x0a72
        ADDI             R5, R1, 2   # 0x0a74
        AND              R5, R5, R6, R0   # 0x0a78
        ADDI             R1, R12, 2   # 0x0a7c
        SZ_GLOBAL_ST_16  R5, R2, R1, 0, 0   # 0x0a80
        C_ADDI           R3, 4   # 0x0a84
        C_ADDI           R8, 2   # 0x0a86
        SETP_NE_NP       P0, R0, R13, R8   # 0x0a88
        BRA_PRED         0, L0a00   # 0x0a8c
        C_ADD            R11, R8   # 0x0a90
        LD_LOCAL         R15, 36   # 0x0a92
        LD_LOCAL         R9, 16   # 0x0a96
        LD_LOCAL         R12, 40   # 0x0a9a
        LD_LOCAL         R4, 20   # 0x0a9e
L0aa2:  C_CHWIDTH        R5, 0   # 0x0aa2
        LD_LOCAL         R0, 12   # 0x0aa4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0aa8
        MOVI48           R0, 4294901760   # 0x0aac
        BRA_PRED         0, L09cc   # 0x0ab2
        MUL_LO           R1, R4, R15, R0   # 0x0ab6
        MUL_LO           R3, R7, R11, R0   # 0x0aba
        C_MOV            R5, R4   # 0x0abe
        SRAI             R4, R3, 31   # 0x0ac0
        SHRI             R4, R4, 16   # 0x0ac4
        MAD_ACC          R4, R7, R11   # 0x0ac8
        C_AND            R4, R0   # 0x0aca
        SUB              R7, R3, R4, R0   # 0x0acc
        LD_LOCAL         R3, 24   # 0x0ad0
        LD_LOCAL         R4, 32   # 0x0ad4
        C_ADD            R3, R4   # 0x0ad8
        C_ADD            R1, R8   # 0x0ada
        C_SHLI           R1, 1   # 0x0adc
        C_ADD            R1, R3   # 0x0ade
        LD_LOCAL         R3, 28   # 0x0ae0
        C_ADD            R3, R1   # 0x0ae4
        ADD              R4, R7, R11, R0   # 0x0ae6
        SZ_GLOBAL_ST_16  R4, R2, R3, 0, 0   # 0x0aea
        ADD              R3, R4, R11, R0   # 0x0aee
        C_MOV            R4, R5   # 0x0af2
        C_CHWIDTH        R5, 1   # 0x0af4
        AND              R5, R3, R6, R0   # 0x0af6
        SZ_GLOBAL_ST_16  R5, R2, R1, 0, 0   # 0x0afa
        C_ADDI           R11, 1   # 0x0afe
        BRA              L09cc   # 0x0b00
L0b04:  LD_LOCAL         R0, 24   # 0x0b04
        LD_LOCAL         R1, 32   # 0x0b08
        C_ADD            R0, R1   # 0x0b0c
        LD_LOCAL         R7, 56   # 0x0b0e
        ADD              R1, R7, R0, R0   # 0x0b12
        OR               R2, R7, R0, R0   # 0x0b16
        C_ANDN           R2, R1   # 0x0b1a
        AND              R3, R7, R0, R0   # 0x0b1c
        C_OR             R2, R3   # 0x0b20
        LD_LOCAL         R3, 28   # 0x0b22
        C_ADD            R0, R3   # 0x0b26
        C_ADD            R3, R0   # 0x0b28
        ADD              R4, R7, R3, R0   # 0x0b2a
        C_NEG            R4, R4   # 0x0b2e
        C_ANDI           R4, 3   # 0x0b30
        C_ADD            R3, R4   # 0x0b32
        ADD              R4, R7, R0, R0   # 0x0b34
        OR               R5, R7, R0, R0   # 0x0b38
        C_ANDN           R5, R4   # 0x0b3c
        C_AND            R0, R7   # 0x0b3e
        C_OR             R0, R5   # 0x0b40
        LD_LOCAL         R5, 48   # 0x0b42
        LD_LOCAL         R6, 52   # 0x0b46
        ST_GLOBAL_IDX    R1, R6, R5, 0, 8   # 0x0b4a
        ST_GLOBAL_IDX    R4, R6, R5, 0, 16   # 0x0b4e
        SHRI             R1, R2, 31   # 0x0b52
        LD_LOCAL         R2, 60   # 0x0b56
        C_ADD            R1, R2   # 0x0b5a
        ST_GLOBAL_IDX    R1, R6, R5, 0, 12   # 0x0b5c
        SHRI             R0, R0, 31   # 0x0b60
        C_ADD            R0, R2   # 0x0b64
        ST_GLOBAL_IDX    R0, R6, R5, 0, 20   # 0x0b66
        ADD              R0, R7, R3, R0   # 0x0b6a
        ST_GLOBAL_IDX    R0, R6, R5, 0, 24   # 0x0b6e
        OR               R1, R7, R3, R0   # 0x0b72
        ANDN             R0, R1, R0, R0   # 0x0b76
        AND              R1, R7, R3, R0   # 0x0b7a
        C_OR             R0, R1   # 0x0b7e
        SHRI             R0, R0, 31   # 0x0b80
        C_ADD            R0, R2   # 0x0b84
        ST_GLOBAL_IDX    R0, R6, R5, 0, 28   # 0x0b86
        ST_GLOBAL_IDX    R15, R6, R5, 0, 0   # 0x0b8a
        LD_LOCAL         R14, 44   # 0x0b8e
        C_MOV            R1, R15   # 0x0b92
        C_RET            224   # 0x0b94
        ST_LOCAL         R14, 12   # 0x0b96
        MOVI             R0, 0   # 0x0b9a
        ST_LOCAL         R1, 16   # 0x0b9e
        ADDI             R5, R1, -1   # 0x0ba2
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0ba6
        BRA_PRED         0, L0cb4   # 0x0baa
        C_CHWIDTH        R2, 1   # 0x0bae
        MOVI             R9, 0   # 0x0bb0
        MOVI             R6, 2   # 0x0bb4
        MOVI             R7, 65535   # 0x0bb8
        MOVI             R10, 0   # 0x0bbc
        MOVI             R8, 0   # 0x0bc0
        C_BRA            L0bfe   # 0x0bc4
L0bc6:  MOVI             R8, 8   # 0x0bc6
        MOVI             R9, 96   # 0x0bca
L0bce:  ANDI             R1, R2, 24   # 0x0bce
        C_ADD            R1, R9   # 0x0bd2
        LD_GLOBAL        R14, R6, 28   # 0x0bd4
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0bd8
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0bdc
        SHLI             R1, R1, 16   # 0x0be0
        SHRI             R14, R15, 16   # 0x0be4
        OR               R9, R1, R14, R0   # 0x0be8
        AND              R10, R15, R7, R0   # 0x0bec
        ADD              R1, R0, R8, R0   # 0x0bf0
        C_ADDI           R1, 1   # 0x0bf4
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0bf6
        BRA_PRED         4, L0cb4   # 0x0bfa
L0bfe:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0bfe
        BRA_PRED         0, L0c70   # 0x0c02
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0c06
        BRA_PRED         0, L0c60   # 0x0c0a
        ADD              R11, R4, R0, R0   # 0x0c0e
        MOVI             R12, 0   # 0x0c12
L0c16:  ADD              R13, R11, R12, R0   # 0x0c16
        ADD              R15, R12, R10, R0   # 0x0c1a
        SZ_GLOBAL_LD_U8  R14, R9, R15, 0, 0   # 0x0c1e
        SZ_GLOBAL_ST_8   R14, R3, R13, 0, 0   # 0x0c22
        ADDI             R14, R15, 1   # 0x0c26
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0c2a
        ADDI             R1, R13, 1   # 0x0c2e
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0c32
        ADDI             R1, R15, 2   # 0x0c36
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0c3a
        ADDI             R14, R13, 2   # 0x0c3e
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0c42
        ADDI             R1, R15, 3   # 0x0c46
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0c4a
        ADDI             R14, R13, 3   # 0x0c4e
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0c52
        C_ADDI           R12, 4   # 0x0c56
        SETP_NE_NP       P0, R0, R8, R12   # 0x0c58
        BRA_PRED         0, L0c16   # 0x0c5c
L0c60:  C_ADD            R0, R8   # 0x0c60
        ADD              R1, R0, R4, R0   # 0x0c62
        MOVI             R14, 44   # 0x0c66
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0c6a
        C_ADDI           R0, 1   # 0x0c6e
L0c70:  C_CHWIDTH        R2, 1   # 0x0c70
        ADDI             R2, R2, 1   # 0x0c72
        C_CHWIDTH        R2, 0   # 0x0c76
        ANDI             R10, R2, 7   # 0x0c78
        MOVI             R8, 4   # 0x0c7c
        SETP_LT_NP       P0, R0, R8, R10   # 0x0c80
        BRA_PRED         0, L0c9e   # 0x0c84
        MOVI             R9, 0   # 0x0c88
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0c8c
        BRA_PRED         0, L0bce   # 0x0c90
        MOVI             R8, 8   # 0x0c94
        MOVI             R9, 32   # 0x0c98
        C_BRA            L0bce   # 0x0c9c
L0c9e:  ADDI             R1, R10, -5   # 0x0c9e
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0ca2
        BRA_PRED         4, L0bc6   # 0x0ca6
        MOVI             R8, 8   # 0x0caa
        MOVI             R9, 64   # 0x0cae
        C_BRA            L0bce   # 0x0cb2
L0cb4:  LD_LOCAL         R1, 16   # 0x0cb4
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0cb8
        BRA_PRED         0, L0d56   # 0x0cbc
        SUB              R2, R1, R0, R0   # 0x0cc0
        ANDI             R5, R2, 7   # 0x0cc4
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0cc8
        C_MOV            R2, R0   # 0x0ccc
        BRA_PRED         0, L0cee   # 0x0cce
        MOVI             R6, 0   # 0x0cd2
        C_MOV            R2, R0   # 0x0cd6
L0cd8:  ADD              R7, R4, R2, R0   # 0x0cd8
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0cdc
        C_ADDI           R2, 1   # 0x0ce0
        ADDI             R5, R5, -1   # 0x0ce2
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0ce6
        BRA_PRED         0, L0cd8   # 0x0cea
L0cee:  C_SUB            R0, R1   # 0x0cee
        MOVI48           R5, 4294967288   # 0x0cf0
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0cf6
        BRA_PRED         0, L0d56   # 0x0cfa
        ADDI             R0, R2, 7   # 0x0cfe
        C_NEG            R1, R1   # 0x0d02
        MOVI             R2, 0   # 0x0d04
L0d08:  ADD              R5, R4, R0, R0   # 0x0d08
        ADDI             R6, R5, -7   # 0x0d0c
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d10
        ADDI             R6, R5, -6   # 0x0d14
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d18
        ADDI             R6, R5, -5   # 0x0d1c
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d20
        ADDI             R6, R5, -4   # 0x0d24
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d28
        ADDI             R6, R5, -3   # 0x0d2c
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d30
        ADDI             R6, R5, -2   # 0x0d34
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d38
        ADDI             R6, R5, -1   # 0x0d3c
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d40
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0d44
        C_ADDI           R0, 8   # 0x0d48
        ADD              R5, R1, R0, R0   # 0x0d4a
        SETP_NE_NPI      P0, R0, R5, 7   # 0x0d4e
        BRA_PRED         0, L0d08   # 0x0d52
L0d56:  LD_LOCAL         R14, 12   # 0x0d56
        C_RET            224   # 0x0d5a
        CHWIDTH_MULTI    12, 1   # 0x0d5c
        C_MOV            R0, R1   # 0x0d60
        C_CHWIDTH        R0, 1   # 0x0d62
        XOR              R3, R0, R2, R0   # 0x0d64
        CHWIDTH_MULTI    13, 0   # 0x0d68
        C_ANDI           R3, 1   # 0x0d6c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0d6e
        MOVI             R3, 40961   # 0x0d72
        C_MOV            R7, R3   # 0x0d76
        C_CHWIDTH        R3, 1   # 0x0d78
        SHRI             R2, R2, 1   # 0x0d7a
        XOR              R3, R2, R7, R0   # 0x0d7e
        C_CHWIDTH        R3, 0   # 0x0d82
        MOV_P            R2, 0, R3, R0, R0   # 0x0d84
        C_CHWIDTH        R2, 1   # 0x0d88
        SHRI             R3, R0, 1   # 0x0d8a
        C_CHWIDTH        R3, 1   # 0x0d8e
        XOR              R3, R3, R2, R0   # 0x0d90
        CHWIDTH_MULTI    12, 0   # 0x0d94
        C_ANDI           R3, 1   # 0x0d98
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0d9a
        C_CHWIDTH        R3, 1   # 0x0d9e
        SHRI             R2, R2, 1   # 0x0da0
        XOR              R3, R2, R7, R0   # 0x0da4
        C_CHWIDTH        R3, 0   # 0x0da8
        MOV_P            R2, 0, R3, R0, R0   # 0x0daa
        C_CHWIDTH        R2, 1   # 0x0dae
        SHRI             R3, R0, 2   # 0x0db0
        C_CHWIDTH        R3, 1   # 0x0db4
        XOR              R3, R3, R2, R0   # 0x0db6
        CHWIDTH_MULTI    12, 0   # 0x0dba
        C_ANDI           R3, 1   # 0x0dbe
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0dc0
        C_CHWIDTH        R3, 1   # 0x0dc4
        SHRI             R2, R2, 1   # 0x0dc6
        XOR              R3, R2, R7, R0   # 0x0dca
        C_CHWIDTH        R3, 0   # 0x0dce
        MOV_P            R2, 0, R3, R0, R0   # 0x0dd0
        C_CHWIDTH        R2, 1   # 0x0dd4
        SHRI             R3, R0, 3   # 0x0dd6
        C_CHWIDTH        R3, 1   # 0x0dda
        XOR              R3, R3, R2, R0   # 0x0ddc
        CHWIDTH_MULTI    12, 0   # 0x0de0
        C_ANDI           R3, 1   # 0x0de4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0de6
        C_CHWIDTH        R3, 1   # 0x0dea
        SHRI             R2, R2, 1   # 0x0dec
        XOR              R3, R2, R7, R0   # 0x0df0
        C_CHWIDTH        R3, 0   # 0x0df4
        MOV_P            R2, 0, R3, R0, R0   # 0x0df6
        C_CHWIDTH        R2, 1   # 0x0dfa
        SHRI             R3, R0, 4   # 0x0dfc
        C_CHWIDTH        R3, 1   # 0x0e00
        XOR              R3, R3, R2, R0   # 0x0e02
        CHWIDTH_MULTI    12, 0   # 0x0e06
        C_ANDI           R3, 1   # 0x0e0a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e0c
        C_CHWIDTH        R3, 1   # 0x0e10
        SHRI             R2, R2, 1   # 0x0e12
        XOR              R3, R2, R7, R0   # 0x0e16
        C_CHWIDTH        R3, 0   # 0x0e1a
        MOV_P            R2, 0, R3, R0, R0   # 0x0e1c
        C_CHWIDTH        R2, 1   # 0x0e20
        SHRI             R3, R0, 5   # 0x0e22
        C_CHWIDTH        R3, 1   # 0x0e26
        XOR              R3, R3, R2, R0   # 0x0e28
        CHWIDTH_MULTI    12, 0   # 0x0e2c
        C_ANDI           R3, 1   # 0x0e30
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e32
        C_CHWIDTH        R3, 1   # 0x0e36
        SHRI             R2, R2, 1   # 0x0e38
        XOR              R3, R2, R7, R0   # 0x0e3c
        C_CHWIDTH        R3, 0   # 0x0e40
        MOV_P            R2, 0, R3, R0, R0   # 0x0e42
        C_CHWIDTH        R2, 1   # 0x0e46
        SHRI             R3, R0, 6   # 0x0e48
        C_CHWIDTH        R3, 1   # 0x0e4c
        XOR              R3, R3, R2, R0   # 0x0e4e
        CHWIDTH_MULTI    12, 0   # 0x0e52
        C_ANDI           R3, 1   # 0x0e56
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e58
        C_CHWIDTH        R3, 1   # 0x0e5c
        SHRI             R2, R2, 1   # 0x0e5e
        XOR              R3, R2, R7, R0   # 0x0e62
        C_CHWIDTH        R3, 0   # 0x0e66
        MOV_P            R2, 0, R3, R0, R0   # 0x0e68
        MOVI             R3, 128   # 0x0e6c
        C_MOV            R6, R3   # 0x0e70
        C_CHWIDTH        R3, 1   # 0x0e72
        AND              R3, R0, R6, R0   # 0x0e74
        C_CHWIDTH        R3, 0   # 0x0e78
        SHRI             R3, R3, 7   # 0x0e7a
        ANDI             R4, R2, 1   # 0x0e7e
        C_CHWIDTH        R2, 1   # 0x0e82
        C_CHWIDTH        R2, 0   # 0x0e84
        SETP_EQ_NP       P0, R0, R3, R4   # 0x0e86
        C_CHWIDTH        R3, 1   # 0x0e8a
        SHRI             R2, R2, 1   # 0x0e8c
        XOR              R3, R2, R7, R0   # 0x0e90
        C_CHWIDTH        R3, 0   # 0x0e94
        MOV_P            R3, 0, R2, R0, R0   # 0x0e96
        C_CHWIDTH        R3, 1   # 0x0e9a
        SHRI             R2, R0, 8   # 0x0e9c
        C_CHWIDTH        R2, 1   # 0x0ea0
        XOR              R2, R3, R2, R0   # 0x0ea2
        CHWIDTH_MULTI    12, 0   # 0x0ea6
        C_ANDI           R2, 1   # 0x0eaa
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0eac
        SHRI             R2, R3, 1   # 0x0eb0
        C_CHWIDTH        R3, 1   # 0x0eb4
        XOR              R3, R2, R7, R0   # 0x0eb6
        C_CHWIDTH        R3, 0   # 0x0eba
        MOV_P            R2, 0, R3, R0, R0   # 0x0ebc
        C_CHWIDTH        R2, 1   # 0x0ec0
        SHRI             R3, R0, 9   # 0x0ec2
        C_CHWIDTH        R3, 1   # 0x0ec6
        XOR              R3, R3, R2, R0   # 0x0ec8
        CHWIDTH_MULTI    12, 0   # 0x0ecc
        C_ANDI           R3, 1   # 0x0ed0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0ed2
        C_CHWIDTH        R3, 1   # 0x0ed6
        SHRI             R2, R2, 1   # 0x0ed8
        XOR              R3, R2, R7, R0   # 0x0edc
        C_CHWIDTH        R3, 0   # 0x0ee0
        MOV_P            R2, 0, R3, R0, R0   # 0x0ee2
        C_CHWIDTH        R2, 1   # 0x0ee6
        SHRI             R3, R0, 10   # 0x0ee8
        C_CHWIDTH        R3, 1   # 0x0eec
        XOR              R3, R3, R2, R0   # 0x0eee
        CHWIDTH_MULTI    12, 0   # 0x0ef2
        C_ANDI           R3, 1   # 0x0ef6
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0ef8
        C_CHWIDTH        R3, 1   # 0x0efc
        SHRI             R2, R2, 1   # 0x0efe
        XOR              R3, R2, R7, R0   # 0x0f02
        C_CHWIDTH        R3, 0   # 0x0f06
        MOV_P            R2, 0, R3, R0, R0   # 0x0f08
        C_CHWIDTH        R2, 1   # 0x0f0c
        SHRI             R3, R0, 11   # 0x0f0e
        C_CHWIDTH        R3, 1   # 0x0f12
        XOR              R3, R3, R2, R0   # 0x0f14
        CHWIDTH_MULTI    12, 0   # 0x0f18
        C_ANDI           R3, 1   # 0x0f1c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f1e
        C_CHWIDTH        R3, 1   # 0x0f22
        SHRI             R2, R2, 1   # 0x0f24
        XOR              R3, R2, R7, R0   # 0x0f28
        C_CHWIDTH        R3, 0   # 0x0f2c
        MOV_P            R2, 0, R3, R0, R0   # 0x0f2e
        C_CHWIDTH        R2, 1   # 0x0f32
        SHRI             R3, R0, 12   # 0x0f34
        C_CHWIDTH        R3, 1   # 0x0f38
        XOR              R3, R3, R2, R0   # 0x0f3a
        CHWIDTH_MULTI    12, 0   # 0x0f3e
        C_ANDI           R3, 1   # 0x0f42
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f44
        C_CHWIDTH        R3, 1   # 0x0f48
        SHRI             R2, R2, 1   # 0x0f4a
        XOR              R3, R2, R7, R0   # 0x0f4e
        C_CHWIDTH        R3, 0   # 0x0f52
        MOV_P            R2, 0, R3, R0, R0   # 0x0f54
        C_CHWIDTH        R2, 1   # 0x0f58
        SHRI             R3, R0, 13   # 0x0f5a
        C_CHWIDTH        R3, 1   # 0x0f5e
        XOR              R3, R3, R2, R0   # 0x0f60
        CHWIDTH_MULTI    12, 0   # 0x0f64
        C_ANDI           R3, 1   # 0x0f68
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f6a
        C_CHWIDTH        R3, 1   # 0x0f6e
        SHRI             R2, R2, 1   # 0x0f70
        XOR              R3, R2, R7, R0   # 0x0f74
        C_CHWIDTH        R3, 0   # 0x0f78
        MOV_P            R2, 0, R3, R0, R0   # 0x0f7a
        C_CHWIDTH        R2, 1   # 0x0f7e
        SHRI             R3, R0, 14   # 0x0f80
        C_CHWIDTH        R3, 1   # 0x0f84
        XOR              R3, R3, R2, R0   # 0x0f86
        CHWIDTH_MULTI    12, 0   # 0x0f8a
        C_ANDI           R3, 1   # 0x0f8e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f90
        C_CHWIDTH        R3, 1   # 0x0f94
        SHRI             R2, R2, 1   # 0x0f96
        XOR              R3, R2, R7, R0   # 0x0f9a
        C_CHWIDTH        R3, 0   # 0x0f9e
        MOV_P            R2, 0, R3, R0, R0   # 0x0fa0
        SHRI             R0, R0, 15   # 0x0fa4
        ANDI             R3, R2, 1   # 0x0fa8
        C_CHWIDTH        R2, 1   # 0x0fac
        C_CHWIDTH        R2, 0   # 0x0fae
        SETP_EQ_NP       P0, R0, R0, R3   # 0x0fb0
        SHRI             R0, R2, 1   # 0x0fb4
        C_CHWIDTH        R2, 1   # 0x0fb8
        XOR              R2, R0, R7, R0   # 0x0fba
        C_CHWIDTH        R2, 0   # 0x0fbe
        MOV_P            R2, 0, R0, R0, R0   # 0x0fc0
        C_CHWIDTH        R2, 1   # 0x0fc4
        SHRI             R0, R1, 16   # 0x0fc6
        C_MOV            R5, R0   # 0x0fca
        C_CHWIDTH        R0, 1   # 0x0fcc
        XOR              R0, R2, R5, R0   # 0x0fce
        CHWIDTH_MULTI    5, 0   # 0x0fd2
        C_ANDI           R0, 1   # 0x0fd6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0fd8
        SHRI             R0, R2, 1   # 0x0fdc
        C_CHWIDTH        R2, 1   # 0x0fe0
        XOR              R2, R0, R7, R0   # 0x0fe2
        C_CHWIDTH        R2, 0   # 0x0fe6
        MOV_P            R0, 0, R2, R0, R0   # 0x0fe8
        SHRI             R2, R1, 17   # 0x0fec
        C_XOR            R2, R0   # 0x0ff0
        C_CHWIDTH        R0, 1   # 0x0ff2
        C_CHWIDTH        R0, 0   # 0x0ff4
        C_ANDI           R2, 1   # 0x0ff6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0ff8
        C_CHWIDTH        R2, 1   # 0x0ffc
        SHRI             R0, R0, 1   # 0x0ffe
        XOR              R2, R0, R7, R0   # 0x1002
        C_CHWIDTH        R2, 0   # 0x1006
        MOV_P            R0, 0, R2, R0, R0   # 0x1008
        SHRI             R2, R1, 18   # 0x100c
        C_XOR            R2, R0   # 0x1010
        C_CHWIDTH        R0, 1   # 0x1012
        C_CHWIDTH        R0, 0   # 0x1014
        C_ANDI           R2, 1   # 0x1016
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1018
        C_CHWIDTH        R2, 1   # 0x101c
        SHRI             R0, R0, 1   # 0x101e
        XOR              R2, R0, R7, R0   # 0x1022
        C_CHWIDTH        R2, 0   # 0x1026
        MOV_P            R0, 0, R2, R0, R0   # 0x1028
        SHRI             R2, R1, 19   # 0x102c
        C_XOR            R2, R0   # 0x1030
        C_CHWIDTH        R0, 1   # 0x1032
        C_CHWIDTH        R0, 0   # 0x1034
        C_ANDI           R2, 1   # 0x1036
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1038
        C_CHWIDTH        R2, 1   # 0x103c
        SHRI             R0, R0, 1   # 0x103e
        XOR              R2, R0, R7, R0   # 0x1042
        C_CHWIDTH        R2, 0   # 0x1046
        MOV_P            R0, 0, R2, R0, R0   # 0x1048
        SHRI             R2, R1, 20   # 0x104c
        C_XOR            R2, R0   # 0x1050
        C_CHWIDTH        R0, 1   # 0x1052
        C_CHWIDTH        R0, 0   # 0x1054
        C_ANDI           R2, 1   # 0x1056
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1058
        C_CHWIDTH        R2, 1   # 0x105c
        SHRI             R0, R0, 1   # 0x105e
        XOR              R2, R0, R7, R0   # 0x1062
        C_CHWIDTH        R2, 0   # 0x1066
        MOV_P            R0, 0, R2, R0, R0   # 0x1068
        SHRI             R2, R1, 21   # 0x106c
        C_XOR            R2, R0   # 0x1070
        C_CHWIDTH        R0, 1   # 0x1072
        C_CHWIDTH        R0, 0   # 0x1074
        C_ANDI           R2, 1   # 0x1076
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1078
        C_CHWIDTH        R2, 1   # 0x107c
        SHRI             R0, R0, 1   # 0x107e
        XOR              R2, R0, R7, R0   # 0x1082
        C_CHWIDTH        R2, 0   # 0x1086
        MOV_P            R0, 0, R2, R0, R0   # 0x1088
        SHRI             R2, R1, 22   # 0x108c
        C_XOR            R2, R0   # 0x1090
        C_CHWIDTH        R0, 1   # 0x1092
        C_CHWIDTH        R0, 0   # 0x1094
        C_ANDI           R2, 1   # 0x1096
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1098
        C_CHWIDTH        R2, 1   # 0x109c
        SHRI             R0, R0, 1   # 0x109e
        XOR              R2, R0, R7, R0   # 0x10a2
        C_CHWIDTH        R2, 0   # 0x10a6
        MOV_P            R0, 0, R2, R0, R0   # 0x10a8
        C_CHWIDTH        R2, 1   # 0x10ac
        AND              R2, R5, R6, R0   # 0x10ae
        C_CHWIDTH        R2, 0   # 0x10b2
        SHRI             R2, R2, 7   # 0x10b4
        ANDI             R3, R0, 1   # 0x10b8
        C_CHWIDTH        R0, 1   # 0x10bc
        C_CHWIDTH        R0, 0   # 0x10be
        SETP_EQ_NP       P0, R0, R2, R3   # 0x10c0
        C_CHWIDTH        R2, 1   # 0x10c4
        SHRI             R0, R0, 1   # 0x10c6
        XOR              R2, R0, R7, R0   # 0x10ca
        C_CHWIDTH        R2, 0   # 0x10ce
        MOV_P            R2, 0, R0, R0, R0   # 0x10d0
        SHRI             R0, R1, 24   # 0x10d4
        C_XOR            R0, R2   # 0x10d8
        C_CHWIDTH        R2, 1   # 0x10da
        C_CHWIDTH        R2, 0   # 0x10dc
        C_ANDI           R0, 1   # 0x10de
        SETP_NE_NPI      P0, R0, R0, 0   # 0x10e0
        SHRI             R0, R2, 1   # 0x10e4
        C_CHWIDTH        R2, 1   # 0x10e8
        XOR              R2, R0, R7, R0   # 0x10ea
        C_CHWIDTH        R2, 0   # 0x10ee
        MOV_P            R0, 0, R2, R0, R0   # 0x10f0
        SHRI             R2, R1, 25   # 0x10f4
        C_XOR            R2, R0   # 0x10f8
        C_CHWIDTH        R0, 1   # 0x10fa
        C_CHWIDTH        R0, 0   # 0x10fc
        C_ANDI           R2, 1   # 0x10fe
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1100
        C_CHWIDTH        R2, 1   # 0x1104
        SHRI             R0, R0, 1   # 0x1106
        XOR              R2, R0, R7, R0   # 0x110a
        C_CHWIDTH        R2, 0   # 0x110e
        MOV_P            R0, 0, R2, R0, R0   # 0x1110
        SHRI             R2, R1, 26   # 0x1114
        C_XOR            R2, R0   # 0x1118
        C_CHWIDTH        R0, 1   # 0x111a
        C_CHWIDTH        R0, 0   # 0x111c
        C_ANDI           R2, 1   # 0x111e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1120
        C_CHWIDTH        R2, 1   # 0x1124
        SHRI             R0, R0, 1   # 0x1126
        XOR              R2, R0, R7, R0   # 0x112a
        C_CHWIDTH        R2, 0   # 0x112e
        MOV_P            R0, 0, R2, R0, R0   # 0x1130
        SHRI             R2, R1, 27   # 0x1134
        C_XOR            R2, R0   # 0x1138
        C_CHWIDTH        R0, 1   # 0x113a
        C_CHWIDTH        R0, 0   # 0x113c
        C_ANDI           R2, 1   # 0x113e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1140
        C_CHWIDTH        R2, 1   # 0x1144
        SHRI             R0, R0, 1   # 0x1146
        XOR              R2, R0, R7, R0   # 0x114a
        C_CHWIDTH        R2, 0   # 0x114e
        MOV_P            R0, 0, R2, R0, R0   # 0x1150
        SHRI             R2, R1, 28   # 0x1154
        C_XOR            R2, R0   # 0x1158
        C_CHWIDTH        R0, 1   # 0x115a
        C_CHWIDTH        R0, 0   # 0x115c
        C_ANDI           R2, 1   # 0x115e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1160
        C_CHWIDTH        R2, 1   # 0x1164
        SHRI             R0, R0, 1   # 0x1166
        XOR              R2, R0, R7, R0   # 0x116a
        C_CHWIDTH        R2, 0   # 0x116e
        MOV_P            R0, 0, R2, R0, R0   # 0x1170
        SHRI             R2, R1, 29   # 0x1174
        C_XOR            R2, R0   # 0x1178
        C_CHWIDTH        R0, 1   # 0x117a
        C_CHWIDTH        R0, 0   # 0x117c
        C_ANDI           R2, 1   # 0x117e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1180
        C_CHWIDTH        R2, 1   # 0x1184
        SHRI             R0, R0, 1   # 0x1186
        XOR              R2, R0, R7, R0   # 0x118a
        C_CHWIDTH        R2, 0   # 0x118e
        MOV_P            R0, 0, R2, R0, R0   # 0x1190
        SHRI             R2, R1, 30   # 0x1194
        C_XOR            R2, R0   # 0x1198
        C_CHWIDTH        R0, 1   # 0x119a
        C_CHWIDTH        R0, 0   # 0x119c
        C_ANDI           R2, 1   # 0x119e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x11a0
        C_CHWIDTH        R2, 1   # 0x11a4
        SHRI             R0, R0, 1   # 0x11a6
        XOR              R2, R0, R7, R0   # 0x11aa
        C_CHWIDTH        R2, 0   # 0x11ae
        MOV_P            R0, 0, R2, R0, R0   # 0x11b0
        SHRI             R1, R1, 31   # 0x11b4
        ANDI             R2, R0, 1   # 0x11b8
        C_CHWIDTH        R0, 1   # 0x11bc
        C_CHWIDTH        R0, 0   # 0x11be
        SETP_EQ_NP       P0, R0, R1, R2   # 0x11c0
        C_CHWIDTH        R1, 1   # 0x11c4
        SHRI             R0, R0, 1   # 0x11c6
        XOR              R1, R0, R7, R0   # 0x11ca
        C_CHWIDTH        R1, 0   # 0x11ce
        MOV_P            R1, 0, R0, R0, R0   # 0x11d0
        MOVI             R0, 65535   # 0x11d4
        C_AND            R1, R0   # 0x11d8
        C_RET            224   # 0x11da
        MOVI             R15, 2   # 0x11dc
        LD_GLOBAL        R15, R15, 24   # 0x11e0
        SRD              R0, 3   # 0x11e4
        C_ADD            R15, R0   # 0x11e6
        ST_LOCAL         R8, 64   # 0x11e8
        ST_LOCAL         R9, 68   # 0x11ec
        ST_LOCAL         R10, 72   # 0x11f0
        ST_LOCAL         R11, 76   # 0x11f4
        ST_LOCAL         R12, 80   # 0x11f8
        ST_LOCAL         R13, 84   # 0x11fc
        ST_LOCAL         R14, 44   # 0x1200
        ST_LOCAL         R5, 52   # 0x1204
        C_MOV            R13, R3   # 0x1208
        C_MOV            R0, R2   # 0x120a
        C_CHWIDTH        R2, 1   # 0x120c
        ST_LOCAL         R1, 36   # 0x120e
        MOVI             R1, 32   # 0x1212
        SZ_GLOBAL_LD_U16 R2, R15, R1, 0, 0   # 0x1216
        C_CHWIDTH        R2, 0   # 0x121a
        ST_LOCAL         R2, 48   # 0x121c
        MOVI             R9, 0   # 0x1220
        ST_GLOBAL        R9, R15, 28   # 0x1224
        ST_GLOBAL        R9, R15, 24   # 0x1228
        ST_GLOBAL        R9, R15, 20   # 0x122c
        ST_GLOBAL        R9, R15, 16   # 0x1230
        ST_GLOBAL        R9, R15, 12   # 0x1234
        ST_GLOBAL        R9, R15, 8   # 0x1238
        ST_GLOBAL        R9, R15, 4   # 0x123c
        C_ST_GLOBAL      R9, R15   # 0x1240
        SZ_GLOBAL_LD_U8  R1, R0, R13, 0, 0   # 0x1242
        C_MOV            R8, R1   # 0x1246
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1248
        MOVI             R1, 0   # 0x124c
        ST_LOCAL         R1, 20   # 0x1250
        ST_LOCAL         R1, 24   # 0x1254
        ST_LOCAL         R1, 16   # 0x1258
        ST_LOCAL         R1, 12   # 0x125c
        ST_LOCAL         R1, 32   # 0x1260
        ST_LOCAL         R1, 28   # 0x1264
        BRA_PRED         0, L14d6   # 0x1268
        ST_LOCAL         R6, 60   # 0x126c
        ST_LOCAL         R4, 56   # 0x1270
        MOVI             R1, 255   # 0x1274
        C_MOV            R14, R1   # 0x1278
        MOVI             R7, 3   # 0x127a
        MOVI             R10, 245   # 0x127e
        MOVI             R2, 5   # 0x1282
        MOVI             R1, 223   # 0x1286
        C_MOV            R6, R1   # 0x128a
        ST_LOCAL         R6, 40   # 0x128c
        MOVI             R1, 0   # 0x1290
        ST_LOCAL         R1, 20   # 0x1294
        ST_LOCAL         R1, 24   # 0x1298
        ST_LOCAL         R1, 16   # 0x129c
        ST_LOCAL         R1, 12   # 0x12a0
        ST_LOCAL         R1, 32   # 0x12a4
        ST_LOCAL         R1, 28   # 0x12a8
        C_MOV            R6, R8   # 0x12ac
        MOVI             R11, 0   # 0x12ae
        C_MOV            R3, R13   # 0x12b2
        C_BRA            L12ba   # 0x12b4
L12b6:  C_MOV            R6, R3   # 0x12b6
        C_MOV            R3, R4   # 0x12b8
L12ba:  C_CHWIDTH        R5, 1   # 0x12ba
        AND              R5, R6, R14, R0   # 0x12bc
        C_CHWIDTH        R5, 0   # 0x12c0
        SETP_NE_NPI      P0, R0, R5, 44   # 0x12c2
        ADDI             R4, R3, 1   # 0x12c6
        BRA_PRED         0, L12ee   # 0x12ca
L12ce:  C_CHWIDTH        R6, 0   # 0x12ce
        LD_GLOBAL_IDX    R3, R15, R11, 1, 0   # 0x12d0
        C_ADDI           R3, 1   # 0x12d4
        ST_GLOBAL_IDX    R3, R15, R11, 1, 0   # 0x12d6
        SZ_GLOBAL_LD_U8  R3, R0, R4, 0, 0   # 0x12da
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x12de
        BRA_PRED         0, L14ce   # 0x12e2
        C_CHWIDTH        R6, 0   # 0x12e6
        MOVI             R11, 0   # 0x12e8
        C_BRA            L12b6   # 0x12ec
L12ee:  SETP_LT_NP       P0, R0, R7, R11   # 0x12ee
        BRA_PRED         4, L132a   # 0x12f2
        SETP_LT_NP       P0, R0, R2, R11   # 0x12f6
        BRA_PRED         0, L135a   # 0x12fa
        SETP_EQ_NPI      P0, R0, R11, 4   # 0x12fe
        BRA_PRED         0, L13d0   # 0x1302
        SETP_EQ_NPI      P0, R0, R11, 5   # 0x1306
        BRA_PRED         4, L14b4   # 0x130a
        LD_LOCAL         R5, 40   # 0x130e
        C_CHWIDTH        R5, 1   # 0x1312
        AND              R5, R6, R5, R0   # 0x1314
        C_CHWIDTH        R5, 0   # 0x1318
        SETP_NE_NPI      P0, R0, R5, 69   # 0x131a
        BRA_PRED         0, L1456   # 0x131e
        MOVI             R11, 3   # 0x1322
        BRA              L1474   # 0x1326
L132a:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x132a
        BRA_PRED         0, L1396   # 0x132e
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x1332
        BRA_PRED         0, L1406   # 0x1336
        SETP_EQ_NPI      P0, R0, R11, 3   # 0x133a
        BRA_PRED         4, L14b4   # 0x133e
        SETP_EQ_NPI      P0, R0, R5, 45   # 0x1342
        BRA_PRED         0, L1352   # 0x1346
        SETP_NE_NPI      P0, R0, R5, 43   # 0x134a
        BRA_PRED         0, L1490   # 0x134e
L1352:  MOVI             R11, 6   # 0x1352
        BRA              L1494   # 0x1356
L135a:  SETP_EQ_NPI      P0, R0, R11, 6   # 0x135a
        BRA_PRED         0, L13de   # 0x135e
        SETP_EQ_NPI      P0, R0, R11, 7   # 0x1362
        BRA_PRED         4, L14b4   # 0x1366
        CHWIDTH_MULTI    96, 1   # 0x136a
        ADDI             R6, R6, -58   # 0x136e
        AND              R5, R6, R14, R0   # 0x1372
        C_CHWIDTH        R5, 0   # 0x1376
        SETP_LT_U_NP     P0, R0, R10, R5   # 0x1378
        MOVI             R11, 7   # 0x137c
        BRA_PRED         0, L14b4   # 0x1380
        MOVI             R11, 1   # 0x1384
        LD_LOCAL         R5, 32   # 0x1388
        C_ADDI           R5, 1   # 0x138c
        ST_LOCAL         R5, 32   # 0x138e
        BRA              L14b4   # 0x1392
L1396:  C_CHWIDTH        R6, 1   # 0x1396
        ADDI             R6, R6, -58   # 0x1398
        AND              R6, R6, R14, R0   # 0x139c
        C_CHWIDTH        R6, 0   # 0x13a0
        SETP_LT_U_NP     P0, R0, R10, R6   # 0x13a2
        MOVI             R11, 4   # 0x13a6
        BRA_PRED         0, L14ae   # 0x13aa
        MOVI             R11, 2   # 0x13ae
        SETP_EQ_NPI      P0, R0, R5, 43   # 0x13b2
        BRA_PRED         0, L14ae   # 0x13b6
        SETP_EQ_NPI      P0, R0, R5, 45   # 0x13ba
        BRA_PRED         0, L14ae   # 0x13be
        SETP_NE_NPI      P0, R0, R5, 46   # 0x13c2
        BRA_PRED         0, L14a0   # 0x13c6
        MOVI             R11, 5   # 0x13ca
        C_BRA            L14ae   # 0x13ce
L13d0:  SETP_NE_NPI      P0, R0, R5, 46   # 0x13d0
        BRA_PRED         0, L142c   # 0x13d4
        MOVI             R11, 5   # 0x13d8
        C_BRA            L144a   # 0x13dc
L13de:  CHWIDTH_MULTI    96, 1   # 0x13de
        ADDI             R6, R6, -58   # 0x13e2
        AND              R5, R6, R14, R0   # 0x13e6
        CHWIDTH_MULTI    96, 0   # 0x13ea
        MOVI             R6, 246   # 0x13ee
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x13f2
        MOVI             R11, 7   # 0x13f6
        MOVI             R5, 1   # 0x13fa
        MOV_P            R11, 0, R5, R0, R0   # 0x13fe
        C_ADDI           R9, 1   # 0x1402
        C_BRA            L14b4   # 0x1404
L1406:  C_CHWIDTH        R6, 1   # 0x1406
        ADDI             R6, R6, -58   # 0x1408
        AND              R6, R6, R14, R0   # 0x140c
        C_CHWIDTH        R6, 0   # 0x1410
        MOVI             R11, 246   # 0x1412
        SETP_LT_U_NP     P0, R0, R6, R11   # 0x1416
        BRA_PRED         4, L1480   # 0x141a
        SETP_EQ_NPI      P0, R0, R5, 46   # 0x141e
        MOVI             R11, 1   # 0x1422
        MOV_P            R11, 0, R2, R0, R0   # 0x1426
        C_BRA            L1484   # 0x142a
L142c:  CHWIDTH_MULTI    96, 1   # 0x142c
        ADDI             R6, R6, -58   # 0x1430
        AND              R5, R6, R14, R0   # 0x1434
        C_CHWIDTH        R5, 0   # 0x1438
        SETP_LT_U_NP     P0, R0, R10, R5   # 0x143a
        MOVI             R11, 4   # 0x143e
        BRA_PRED         0, L14b4   # 0x1442
        MOVI             R11, 1   # 0x1446
L144a:  LD_LOCAL         R5, 24   # 0x144a
        C_ADDI           R5, 1   # 0x144e
        ST_LOCAL         R5, 24   # 0x1450
        C_BRA            L14b4   # 0x1454
L1456:  CHWIDTH_MULTI    96, 1   # 0x1456
        ADDI             R6, R6, -58   # 0x145a
        AND              R5, R6, R14, R0   # 0x145e
        C_CHWIDTH        R5, 0   # 0x1462
        SETP_LT_U_NP     P0, R0, R10, R5   # 0x1464
        MOVI             R11, 5   # 0x1468
        BRA_PRED         0, L14b4   # 0x146c
        MOVI             R11, 1   # 0x1470
L1474:  LD_LOCAL         R5, 20   # 0x1474
        C_ADDI           R5, 1   # 0x1478
        ST_LOCAL         R5, 20   # 0x147a
        C_BRA            L14b4   # 0x147e
L1480:  MOVI             R11, 4   # 0x1480
L1484:  LD_LOCAL         R5, 12   # 0x1484
        C_ADDI           R5, 1   # 0x1488
        ST_LOCAL         R5, 12   # 0x148a
        C_BRA            L14b4   # 0x148e
L1490:  MOVI             R11, 1   # 0x1490
L1494:  LD_LOCAL         R5, 16   # 0x1494
        C_ADDI           R5, 1   # 0x1498
        ST_LOCAL         R5, 16   # 0x149a
        C_BRA            L14b4   # 0x149e
L14a0:  MOVI             R11, 1   # 0x14a0
        LD_LOCAL         R5, 32   # 0x14a4
        C_ADDI           R5, 1   # 0x14a8
        ST_LOCAL         R5, 32   # 0x14aa
L14ae:  C_ADDI           R1, 1   # 0x14ae
        ST_LOCAL         R1, 28   # 0x14b0
L14b4:  SZ_GLOBAL_LD_U8  R3, R0, R3, 0, 1   # 0x14b4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x14b8
        BRA_PRED         0, L12ce   # 0x14bc
        C_CHWIDTH        R6, 0   # 0x14c0
        SETP_EQ_NPI      P0, R0, R11, 1   # 0x14c2
        BRA_PRED         4, L12b6   # 0x14c6
        BRA              L12ce   # 0x14ca
L14ce:  LD_LOCAL         R4, 56   # 0x14ce
        LD_LOCAL         R6, 60   # 0x14d2
L14d6:  C_CHWIDTH        R6, 1   # 0x14d6
        LD_LOCAL         R2, 36   # 0x14d8
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x14dc
        SHLI             R7, R0, 16   # 0x14e0
        CVT_SEXT         R14, R6, R0, R0   # 0x14e4
        ADD              R10, R13, R2, R0   # 0x14e8
        SHRI             R11, R0, 16   # 0x14ec
        BRA_PRED         0, L1570   # 0x14f0
        C_CHWIDTH        R6, 0   # 0x14f4
        C_MOV            R6, R4   # 0x14f6
        ADD              R2, R13, R7, R0   # 0x14f8
        ADD              R1, R14, R7, R0   # 0x14fc
        C_ADD            R2, R14   # 0x1500
        C_NOT            R2, R2   # 0x1502
        C_MOV            R4, R13   # 0x1504
L1506:  SZ_GLOBAL_LD_U8  R3, R0, R4, 0, 0   # 0x1506
        SETP_EQ_NPI      P0, R0, R3, 44   # 0x150a
        BRA_PRED         0, L151e   # 0x150e
        C_CHWIDTH        R3, 1   # 0x1512
        XOR              R3, R3, R6, R0   # 0x1514
        C_CHWIDTH        R3, 0   # 0x1518
        SZ_GLOBAL_ST_8   R3, R0, R4, 0, 0   # 0x151a
L151e:  ADD              R3, R14, R4, R0   # 0x151e
        OR               R5, R7, R3, R0   # 0x1522
        C_AND            R5, R2   # 0x1526
        AND              R8, R7, R3, R0   # 0x1528
        C_OR             R5, R8   # 0x152c
        C_ADD            R4, R1   # 0x152e
        ADD              R8, R7, R10, R0   # 0x1530
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x1534
        OR               R4, R7, R10, R0   # 0x1538
        C_ANDN           R4, R8   # 0x153c
        AND              R8, R7, R10, R0   # 0x153e
        C_OR             R4, R8   # 0x1542
        SHRI             R4, R4, 31   # 0x1544
        SHRI             R5, R5, 31   # 0x1548
        SETP_EQ_NP       P1, R0, R5, R4   # 0x154c
        C_ADD            R4, R11   # 0x1550
        C_ADD            R5, R11   # 0x1552
        SETP_LT_U_NP     P2, R0, R5, R4   # 0x1554
        C_SUB            R2, R14   # 0x1558
        C_MOV            R4, R3   # 0x155a
        BRA_PRED         2, L1506   # 0x155c
        PAND             P0, 1, 0   # 0x1560
        C_MOV            R4, R3   # 0x1562
        BRA_PRED         0, L1506   # 0x1564
        C_CHWIDTH        R8, 1   # 0x1568
        SZ_GLOBAL_LD_U8  R8, R0, R13, 0, 0   # 0x156a
        C_CHWIDTH        R8, 0   # 0x156e
L1570:  C_CHWIDTH        R6, 0   # 0x1570
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x1572
        BRA_PRED         0, L17ca   # 0x1576
        MOVI             R1, 0   # 0x157a
        MOVI             R2, 255   # 0x157e
        C_MOV            R4, R2   # 0x1582
        MOVI             R12, 3   # 0x1584
        MOVI             R3, 223   # 0x1588
        C_MOV            R6, R3   # 0x158c
        ST_LOCAL         R6, 40   # 0x158e
        C_MOV            R3, R13   # 0x1592
        C_BRA            L159a   # 0x1594
L1596:  C_MOV            R8, R3   # 0x1596
        C_MOV            R3, R5   # 0x1598
L159a:  C_CHWIDTH        R6, 1   # 0x159a
        AND              R6, R8, R4, R0   # 0x159c
        C_CHWIDTH        R6, 0   # 0x15a0
        SETP_NE_NPI      P0, R0, R6, 44   # 0x15a2
        ADDI             R5, R3, 1   # 0x15a6
        BRA_PRED         0, L15ca   # 0x15aa
L15ae:  LD_GLOBAL_IDX    R2, R15, R1, 1, 0   # 0x15ae
        C_ADDI           R2, 1   # 0x15b2
        ST_GLOBAL_IDX    R2, R15, R1, 1, 0   # 0x15b4
        SZ_GLOBAL_LD_U8  R3, R0, R5, 0, 0   # 0x15b8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x15bc
        BRA_PRED         0, L17ca   # 0x15c0
        MOVI             R1, 0   # 0x15c4
        C_BRA            L1596   # 0x15c8
L15ca:  SETP_LT_NP       P0, R0, R12, R1   # 0x15ca
        BRA_PRED         4, L160a   # 0x15ce
        MOVI             R2, 5   # 0x15d2
        SETP_LT_NP       P0, R0, R2, R1   # 0x15d6
        BRA_PRED         0, L163a   # 0x15da
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x15de
        BRA_PRED         0, L16bc   # 0x15e2
        SETP_EQ_NPI      P0, R0, R1, 5   # 0x15e6
        BRA_PRED         4, L17b2   # 0x15ea
        C_CHWIDTH        R1, 1   # 0x15ee
        LD_LOCAL         R6, 40   # 0x15f0
        AND              R1, R8, R6, R0   # 0x15f4
        C_CHWIDTH        R1, 0   # 0x15f8
        SETP_NE_NPI      P0, R0, R1, 69   # 0x15fa
        BRA_PRED         0, L174c   # 0x15fe
        MOVI             R1, 3   # 0x1602
        BRA              L176e   # 0x1606
L160a:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x160a
        BRA_PRED         0, L167a   # 0x160e
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x1612
        BRA_PRED         0, L16f0   # 0x1616
        SETP_EQ_NPI      P0, R0, R1, 3   # 0x161a
        BRA_PRED         4, L17b2   # 0x161e
        SETP_EQ_NPI      P0, R0, R6, 45   # 0x1622
        BRA_PRED         0, L1632   # 0x1626
        SETP_NE_NPI      P0, R0, R6, 43   # 0x162a
        BRA_PRED         0, L178a   # 0x162e
L1632:  MOVI             R1, 6   # 0x1632
        BRA              L178e   # 0x1636
L163a:  SETP_EQ_NPI      P0, R0, R1, 6   # 0x163a
        BRA_PRED         0, L16ca   # 0x163e
        SETP_EQ_NPI      P0, R0, R1, 7   # 0x1642
        BRA_PRED         4, L17b2   # 0x1646
        CHWIDTH_MULTI    66, 1   # 0x164a
        ADDI             R6, R8, -58   # 0x164e
        AND              R1, R6, R4, R0   # 0x1652
        C_CHWIDTH        R1, 0   # 0x1656
        MOVI             R2, 245   # 0x1658
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x165c
        MOVI             R1, 7   # 0x1660
        BRA_PRED         0, L17b2   # 0x1664
        MOVI             R1, 1   # 0x1668
        LD_LOCAL         R2, 32   # 0x166c
        C_ADDI           R2, 1   # 0x1670
        ST_LOCAL         R2, 32   # 0x1672
        BRA              L17b2   # 0x1676
L167a:  CHWIDTH_MULTI    6, 1   # 0x167a
        ADDI             R2, R8, -58   # 0x167e
        AND              R1, R2, R4, R0   # 0x1682
        CHWIDTH_MULTI    6, 0   # 0x1686
        MOVI             R2, 245   # 0x168a
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x168e
        MOVI             R1, 4   # 0x1692
        BRA_PRED         0, L17a8   # 0x1696
        MOVI             R1, 2   # 0x169a
        SETP_EQ_NPI      P0, R0, R6, 43   # 0x169e
        BRA_PRED         0, L17a8   # 0x16a2
        SETP_EQ_NPI      P0, R0, R6, 45   # 0x16a6
        BRA_PRED         0, L17a8   # 0x16aa
        SETP_NE_NPI      P0, R0, R6, 46   # 0x16ae
        BRA_PRED         0, L179a   # 0x16b2
        MOVI             R1, 5   # 0x16b6
        C_BRA            L17a8   # 0x16ba
L16bc:  SETP_NE_NPI      P0, R0, R6, 46   # 0x16bc
        BRA_PRED         0, L171e   # 0x16c0
        MOVI             R1, 5   # 0x16c4
        C_BRA            L1740   # 0x16c8
L16ca:  CHWIDTH_MULTI    66, 1   # 0x16ca
        ADDI             R6, R8, -58   # 0x16ce
        AND              R1, R6, R4, R0   # 0x16d2
        C_CHWIDTH        R1, 0   # 0x16d6
        MOVI             R2, 246   # 0x16d8
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x16dc
        MOVI             R1, 7   # 0x16e0
        MOVI             R2, 1   # 0x16e4
        MOV_P            R1, 0, R2, R0, R0   # 0x16e8
        C_ADDI           R9, 1   # 0x16ec
        C_BRA            L17b2   # 0x16ee
L16f0:  CHWIDTH_MULTI    6, 1   # 0x16f0
        ADDI             R2, R8, -58   # 0x16f4
        AND              R1, R2, R4, R0   # 0x16f8
        CHWIDTH_MULTI    6, 0   # 0x16fc
        MOVI             R2, 246   # 0x1700
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x1704
        BRA_PRED         4, L177a   # 0x1708
        SETP_EQ_NPI      P0, R0, R6, 46   # 0x170c
        MOVI             R1, 1   # 0x1710
        MOVI             R2, 5   # 0x1714
        MOV_P            R1, 0, R2, R0, R0   # 0x1718
        C_BRA            L177e   # 0x171c
L171e:  CHWIDTH_MULTI    66, 1   # 0x171e
        ADDI             R6, R8, -58   # 0x1722
        AND              R1, R6, R4, R0   # 0x1726
        C_CHWIDTH        R1, 0   # 0x172a
        MOVI             R2, 245   # 0x172c
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1730
        MOVI             R1, 4   # 0x1734
        BRA_PRED         0, L17b2   # 0x1738
        MOVI             R1, 1   # 0x173c
L1740:  LD_LOCAL         R2, 24   # 0x1740
        C_ADDI           R2, 1   # 0x1744
        ST_LOCAL         R2, 24   # 0x1746
        C_BRA            L17b2   # 0x174a
L174c:  CHWIDTH_MULTI    66, 1   # 0x174c
        ADDI             R6, R8, -58   # 0x1750
        AND              R1, R6, R4, R0   # 0x1754
        C_CHWIDTH        R1, 0   # 0x1758
        MOVI             R2, 245   # 0x175a
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x175e
        MOVI             R1, 5   # 0x1762
        BRA_PRED         0, L17b2   # 0x1766
        MOVI             R1, 1   # 0x176a
L176e:  LD_LOCAL         R2, 20   # 0x176e
        C_ADDI           R2, 1   # 0x1772
        ST_LOCAL         R2, 20   # 0x1774
        C_BRA            L17b2   # 0x1778
L177a:  MOVI             R1, 4   # 0x177a
L177e:  LD_LOCAL         R2, 12   # 0x177e
        C_ADDI           R2, 1   # 0x1782
        ST_LOCAL         R2, 12   # 0x1784
        C_BRA            L17b2   # 0x1788
L178a:  MOVI             R1, 1   # 0x178a
L178e:  LD_LOCAL         R2, 16   # 0x178e
        C_ADDI           R2, 1   # 0x1792
        ST_LOCAL         R2, 16   # 0x1794
        C_BRA            L17b2   # 0x1798
L179a:  MOVI             R1, 1   # 0x179a
        LD_LOCAL         R2, 32   # 0x179e
        C_ADDI           R2, 1   # 0x17a2
        ST_LOCAL         R2, 32   # 0x17a4
L17a8:  LD_LOCAL         R2, 28   # 0x17a8
        C_ADDI           R2, 1   # 0x17ac
        ST_LOCAL         R2, 28   # 0x17ae
L17b2:  SZ_GLOBAL_LD_U8  R3, R0, R3, 0, 1   # 0x17b2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x17b6
        BRA_PRED         0, L15ae   # 0x17ba
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x17be
        BRA_PRED         4, L1596   # 0x17c2
        BRA              L15ae   # 0x17c6
L17ca:  C_CHWIDTH        R6, 0   # 0x17ca
        LD_LOCAL         R1, 36   # 0x17cc
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x17d0
        BRA_PRED         0, L184e   # 0x17d4
        LD_LOCAL         R1, 52   # 0x17d8
        C_MOV            R6, R1   # 0x17dc
        ADD              R2, R13, R7, R0   # 0x17de
        ADD              R1, R14, R7, R0   # 0x17e2
        C_ADD            R2, R14   # 0x17e6
        C_NOT            R2, R2   # 0x17e8
L17ea:  SZ_GLOBAL_LD_U8  R3, R0, R13, 0, 0   # 0x17ea
        SETP_EQ_NPI      P0, R0, R3, 44   # 0x17ee
        BRA_PRED         0, L1802   # 0x17f2
        C_CHWIDTH        R3, 1   # 0x17f6
        XOR              R3, R3, R6, R0   # 0x17f8
        C_CHWIDTH        R3, 0   # 0x17fc
        SZ_GLOBAL_ST_8   R3, R0, R13, 0, 0   # 0x17fe
L1802:  ADD              R3, R14, R13, R0   # 0x1802
        OR               R4, R7, R3, R0   # 0x1806
        C_AND            R4, R2   # 0x180a
        AND              R5, R7, R3, R0   # 0x180c
        C_OR             R4, R5   # 0x1810
        ADD              R5, R1, R13, R0   # 0x1812
        ADD              R8, R7, R10, R0   # 0x1816
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x181a
        OR               R5, R7, R10, R0   # 0x181e
        C_ANDN           R5, R8   # 0x1822
        AND              R8, R7, R10, R0   # 0x1824
        C_OR             R5, R8   # 0x1828
        SHRI             R5, R5, 31   # 0x182a
        SHRI             R4, R4, 31   # 0x182e
        SETP_EQ_NP       P1, R0, R4, R5   # 0x1832
        C_ADD            R5, R11   # 0x1836
        C_ADD            R4, R11   # 0x1838
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x183a
        C_SUB            R2, R14   # 0x183e
        C_MOV            R13, R3   # 0x1840
        BRA_PRED         2, L17ea   # 0x1842
        PAND             P0, 1, 0   # 0x1846
        C_MOV            R13, R3   # 0x1848
        BRA_PRED         0, L17ea   # 0x184a
L184e:  C_LD_GLOBAL      R1, R15   # 0x184e
        LD_LOCAL         R2, 48   # 0x1850
        CALL             R14, 129666   # 0x1854
        MOVI             R15, 2   # 0x1858
        LD_GLOBAL        R15, R15, 24   # 0x185c
        SRD              R3, 3   # 0x1860
        C_ADD            R15, R3   # 0x1862
        C_MOV            R2, R1   # 0x1864
        LD_LOCAL         R1, 28   # 0x1866
        CALL             R14, 129655   # 0x186a
        MOVI             R15, 2   # 0x186e
        LD_GLOBAL        R15, R15, 24   # 0x1872
        SRD              R3, 3   # 0x1876
        C_ADD            R15, R3   # 0x1878
        C_MOV            R2, R1   # 0x187a
        LD_GLOBAL        R1, R15, 4   # 0x187c
        CALL             R14, 129644   # 0x1880
        MOVI             R15, 2   # 0x1884
        LD_GLOBAL        R15, R15, 24   # 0x1888
        SRD              R3, 3   # 0x188c
        C_ADD            R15, R3   # 0x188e
        C_MOV            R2, R1   # 0x1890
        LD_LOCAL         R1, 32   # 0x1892
        CALL             R14, 129633   # 0x1896
        MOVI             R15, 2   # 0x189a
        LD_GLOBAL        R15, R15, 24   # 0x189e
        SRD              R3, 3   # 0x18a2
        C_ADD            R15, R3   # 0x18a4
        C_MOV            R2, R1   # 0x18a6
        LD_GLOBAL        R1, R15, 8   # 0x18a8
        CALL             R14, 129622   # 0x18ac
        MOVI             R15, 2   # 0x18b0
        LD_GLOBAL        R15, R15, 24   # 0x18b4
        SRD              R3, 3   # 0x18b8
        C_ADD            R15, R3   # 0x18ba
        C_MOV            R2, R1   # 0x18bc
        LD_LOCAL         R1, 12   # 0x18be
        CALL             R14, 129611   # 0x18c2
        MOVI             R15, 2   # 0x18c6
        LD_GLOBAL        R15, R15, 24   # 0x18ca
        SRD              R3, 3   # 0x18ce
        C_ADD            R15, R3   # 0x18d0
        C_MOV            R2, R1   # 0x18d2
        LD_GLOBAL        R1, R15, 12   # 0x18d4
        CALL             R14, 129600   # 0x18d8
        MOVI             R15, 2   # 0x18dc
        LD_GLOBAL        R15, R15, 24   # 0x18e0
        SRD              R3, 3   # 0x18e4
        C_ADD            R15, R3   # 0x18e6
        C_MOV            R2, R1   # 0x18e8
        LD_LOCAL         R1, 16   # 0x18ea
        CALL             R14, 129589   # 0x18ee
        MOVI             R15, 2   # 0x18f2
        LD_GLOBAL        R15, R15, 24   # 0x18f6
        SRD              R3, 3   # 0x18fa
        C_ADD            R15, R3   # 0x18fc
        C_MOV            R2, R1   # 0x18fe
        LD_GLOBAL        R1, R15, 16   # 0x1900
        CALL             R14, 129578   # 0x1904
        MOVI             R15, 2   # 0x1908
        LD_GLOBAL        R15, R15, 24   # 0x190c
        SRD              R3, 3   # 0x1910
        C_ADD            R15, R3   # 0x1912
        C_MOV            R2, R1   # 0x1914
        LD_LOCAL         R1, 24   # 0x1916
        CALL             R14, 129567   # 0x191a
        MOVI             R15, 2   # 0x191e
        LD_GLOBAL        R15, R15, 24   # 0x1922
        SRD              R3, 3   # 0x1926
        C_ADD            R15, R3   # 0x1928
        C_MOV            R2, R1   # 0x192a
        LD_GLOBAL        R1, R15, 20   # 0x192c
        CALL             R14, 129556   # 0x1930
        MOVI             R15, 2   # 0x1934
        LD_GLOBAL        R15, R15, 24   # 0x1938
        SRD              R3, 3   # 0x193c
        C_ADD            R15, R3   # 0x193e
        C_MOV            R2, R1   # 0x1940
        LD_LOCAL         R1, 20   # 0x1942
        CALL             R14, 129545   # 0x1946
        MOVI             R15, 2   # 0x194a
        LD_GLOBAL        R15, R15, 24   # 0x194e
        SRD              R3, 3   # 0x1952
        C_ADD            R15, R3   # 0x1954
        C_MOV            R2, R1   # 0x1956
        LD_GLOBAL        R1, R15, 24   # 0x1958
        CALL             R14, 129534   # 0x195c
        MOVI             R15, 2   # 0x1960
        LD_GLOBAL        R15, R15, 24   # 0x1964
        SRD              R3, 3   # 0x1968
        C_ADD            R15, R3   # 0x196a
        C_MOV            R2, R1   # 0x196c
        C_MOV            R1, R9   # 0x196e
        CALL             R14, 129524   # 0x1970
        MOVI             R15, 2   # 0x1974
        LD_GLOBAL        R15, R15, 24   # 0x1978
        SRD              R3, 3   # 0x197c
        C_ADD            R15, R3   # 0x197e
        C_MOV            R2, R1   # 0x1980
        LD_GLOBAL        R1, R15, 28   # 0x1982
        CALL             R14, 129513   # 0x1986
        MOVI             R15, 2   # 0x198a
        LD_GLOBAL        R15, R15, 24   # 0x198e
        SRD              R3, 3   # 0x1992
        C_ADD            R15, R3   # 0x1994
        C_MOV            R2, R1   # 0x1996
        MOVI             R1, 0   # 0x1998
        CALL             R14, 129502   # 0x199c
        MOVI             R15, 2   # 0x19a0
        LD_GLOBAL        R15, R15, 24   # 0x19a4
        SRD              R3, 3   # 0x19a8
        C_ADD            R15, R3   # 0x19aa
        LD_LOCAL         R14, 44   # 0x19ac
        LD_LOCAL         R13, 84   # 0x19b0
        LD_LOCAL         R12, 80   # 0x19b4
        LD_LOCAL         R11, 76   # 0x19b8
        LD_LOCAL         R10, 72   # 0x19bc
        LD_LOCAL         R9, 68   # 0x19c0
        LD_LOCAL         R8, 64   # 0x19c4
        C_RET            224   # 0x19c8
        CHWIDTH_MULTI    7, 1   # 0x19ca
        XOR              R0, R2, R1, R0   # 0x19ce
        CHWIDTH_MULTI    7, 0   # 0x19d2
        C_ANDI           R0, 1   # 0x19d6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x19d8
        MOVI             R0, 40961   # 0x19dc
        C_MOV            R7, R0   # 0x19e0
        SHRI             R0, R2, 1   # 0x19e2
        C_CHWIDTH        R2, 1   # 0x19e6
        XOR              R2, R0, R7, R0   # 0x19e8
        C_CHWIDTH        R2, 0   # 0x19ec
        MOV_P            R0, 0, R2, R0, R0   # 0x19ee
        C_CHWIDTH        R0, 1   # 0x19f2
        SHRI             R2, R1, 1   # 0x19f4
        C_CHWIDTH        R2, 1   # 0x19f8
        XOR              R2, R2, R0, R0   # 0x19fa
        CHWIDTH_MULTI    5, 0   # 0x19fe
        C_ANDI           R2, 1   # 0x1a02
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a04
        C_CHWIDTH        R2, 1   # 0x1a08
        SHRI             R0, R0, 1   # 0x1a0a
        XOR              R2, R0, R7, R0   # 0x1a0e
        C_CHWIDTH        R2, 0   # 0x1a12
        MOV_P            R0, 0, R2, R0, R0   # 0x1a14
        C_CHWIDTH        R0, 1   # 0x1a18
        SHRI             R2, R1, 2   # 0x1a1a
        C_CHWIDTH        R2, 1   # 0x1a1e
        XOR              R2, R2, R0, R0   # 0x1a20
        CHWIDTH_MULTI    5, 0   # 0x1a24
        C_ANDI           R2, 1   # 0x1a28
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a2a
        C_CHWIDTH        R2, 1   # 0x1a2e
        SHRI             R0, R0, 1   # 0x1a30
        XOR              R2, R0, R7, R0   # 0x1a34
        C_CHWIDTH        R2, 0   # 0x1a38
        MOV_P            R0, 0, R2, R0, R0   # 0x1a3a
        C_CHWIDTH        R0, 1   # 0x1a3e
        SHRI             R2, R1, 3   # 0x1a40
        C_CHWIDTH        R2, 1   # 0x1a44
        XOR              R2, R2, R0, R0   # 0x1a46
        CHWIDTH_MULTI    5, 0   # 0x1a4a
        C_ANDI           R2, 1   # 0x1a4e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a50
        C_CHWIDTH        R2, 1   # 0x1a54
        SHRI             R0, R0, 1   # 0x1a56
        XOR              R2, R0, R7, R0   # 0x1a5a
        C_CHWIDTH        R2, 0   # 0x1a5e
        MOV_P            R0, 0, R2, R0, R0   # 0x1a60
        C_CHWIDTH        R0, 1   # 0x1a64
        SHRI             R2, R1, 4   # 0x1a66
        C_CHWIDTH        R2, 1   # 0x1a6a
        XOR              R2, R2, R0, R0   # 0x1a6c
        CHWIDTH_MULTI    5, 0   # 0x1a70
        C_ANDI           R2, 1   # 0x1a74
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a76
        C_CHWIDTH        R2, 1   # 0x1a7a
        SHRI             R0, R0, 1   # 0x1a7c
        XOR              R2, R0, R7, R0   # 0x1a80
        C_CHWIDTH        R2, 0   # 0x1a84
        MOV_P            R0, 0, R2, R0, R0   # 0x1a86
        C_CHWIDTH        R0, 1   # 0x1a8a
        SHRI             R2, R1, 5   # 0x1a8c
        C_CHWIDTH        R2, 1   # 0x1a90
        XOR              R2, R2, R0, R0   # 0x1a92
        CHWIDTH_MULTI    5, 0   # 0x1a96
        C_ANDI           R2, 1   # 0x1a9a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a9c
        C_CHWIDTH        R2, 1   # 0x1aa0
        SHRI             R0, R0, 1   # 0x1aa2
        XOR              R2, R0, R7, R0   # 0x1aa6
        C_CHWIDTH        R2, 0   # 0x1aaa
        MOV_P            R0, 0, R2, R0, R0   # 0x1aac
        C_CHWIDTH        R0, 1   # 0x1ab0
        SHRI             R2, R1, 6   # 0x1ab2
        C_CHWIDTH        R2, 1   # 0x1ab6
        XOR              R2, R2, R0, R0   # 0x1ab8
        CHWIDTH_MULTI    5, 0   # 0x1abc
        C_ANDI           R2, 1   # 0x1ac0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1ac2
        C_CHWIDTH        R2, 1   # 0x1ac6
        SHRI             R0, R0, 1   # 0x1ac8
        XOR              R2, R0, R7, R0   # 0x1acc
        C_CHWIDTH        R2, 0   # 0x1ad0
        MOV_P            R0, 0, R2, R0, R0   # 0x1ad2
        MOVI             R2, 128   # 0x1ad6
        C_CHWIDTH        R2, 1   # 0x1ada
        AND              R2, R1, R2, R0   # 0x1adc
        C_CHWIDTH        R2, 0   # 0x1ae0
        SHRI             R2, R2, 7   # 0x1ae2
        ANDI             R3, R0, 1   # 0x1ae6
        C_CHWIDTH        R0, 1   # 0x1aea
        C_CHWIDTH        R0, 0   # 0x1aec
        SETP_EQ_NP       P0, R0, R2, R3   # 0x1aee
        C_CHWIDTH        R2, 1   # 0x1af2
        SHRI             R0, R0, 1   # 0x1af4
        XOR              R2, R0, R7, R0   # 0x1af8
        C_CHWIDTH        R2, 0   # 0x1afc
        MOV_P            R2, 0, R0, R0, R0   # 0x1afe
        C_CHWIDTH        R2, 1   # 0x1b02
        SHRI             R0, R1, 8   # 0x1b04
        C_CHWIDTH        R0, 1   # 0x1b08
        XOR              R0, R2, R0, R0   # 0x1b0a
        CHWIDTH_MULTI    5, 0   # 0x1b0e
        C_ANDI           R0, 1   # 0x1b12
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1b14
        SHRI             R0, R2, 1   # 0x1b18
        C_CHWIDTH        R2, 1   # 0x1b1c
        XOR              R2, R0, R7, R0   # 0x1b1e
        C_CHWIDTH        R2, 0   # 0x1b22
        MOV_P            R0, 0, R2, R0, R0   # 0x1b24
        C_CHWIDTH        R0, 1   # 0x1b28
        SHRI             R2, R1, 9   # 0x1b2a
        C_CHWIDTH        R2, 1   # 0x1b2e
        XOR              R2, R2, R0, R0   # 0x1b30
        CHWIDTH_MULTI    5, 0   # 0x1b34
        C_ANDI           R2, 1   # 0x1b38
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b3a
        C_CHWIDTH        R2, 1   # 0x1b3e
        SHRI             R0, R0, 1   # 0x1b40
        XOR              R2, R0, R7, R0   # 0x1b44
        C_CHWIDTH        R2, 0   # 0x1b48
        MOV_P            R0, 0, R2, R0, R0   # 0x1b4a
        C_CHWIDTH        R0, 1   # 0x1b4e
        SHRI             R2, R1, 10   # 0x1b50
        C_CHWIDTH        R2, 1   # 0x1b54
        XOR              R2, R2, R0, R0   # 0x1b56
        CHWIDTH_MULTI    5, 0   # 0x1b5a
        C_ANDI           R2, 1   # 0x1b5e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b60
        C_CHWIDTH        R2, 1   # 0x1b64
        SHRI             R0, R0, 1   # 0x1b66
        XOR              R2, R0, R7, R0   # 0x1b6a
        C_CHWIDTH        R2, 0   # 0x1b6e
        MOV_P            R0, 0, R2, R0, R0   # 0x1b70
        C_CHWIDTH        R0, 1   # 0x1b74
        SHRI             R2, R1, 11   # 0x1b76
        C_CHWIDTH        R2, 1   # 0x1b7a
        XOR              R2, R2, R0, R0   # 0x1b7c
        CHWIDTH_MULTI    5, 0   # 0x1b80
        C_ANDI           R2, 1   # 0x1b84
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b86
        C_CHWIDTH        R2, 1   # 0x1b8a
        SHRI             R0, R0, 1   # 0x1b8c
        XOR              R2, R0, R7, R0   # 0x1b90
        C_CHWIDTH        R2, 0   # 0x1b94
        MOV_P            R0, 0, R2, R0, R0   # 0x1b96
        C_CHWIDTH        R0, 1   # 0x1b9a
        SHRI             R2, R1, 12   # 0x1b9c
        C_CHWIDTH        R2, 1   # 0x1ba0
        XOR              R2, R2, R0, R0   # 0x1ba2
        CHWIDTH_MULTI    5, 0   # 0x1ba6
        C_ANDI           R2, 1   # 0x1baa
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bac
        C_CHWIDTH        R2, 1   # 0x1bb0
        SHRI             R0, R0, 1   # 0x1bb2
        XOR              R2, R0, R7, R0   # 0x1bb6
        C_CHWIDTH        R2, 0   # 0x1bba
        MOV_P            R0, 0, R2, R0, R0   # 0x1bbc
        C_CHWIDTH        R0, 1   # 0x1bc0
        SHRI             R2, R1, 13   # 0x1bc2
        C_CHWIDTH        R2, 1   # 0x1bc6
        XOR              R2, R2, R0, R0   # 0x1bc8
        CHWIDTH_MULTI    5, 0   # 0x1bcc
        C_ANDI           R2, 1   # 0x1bd0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bd2
        C_CHWIDTH        R2, 1   # 0x1bd6
        SHRI             R0, R0, 1   # 0x1bd8
        XOR              R2, R0, R7, R0   # 0x1bdc
        C_CHWIDTH        R2, 0   # 0x1be0
        MOV_P            R0, 0, R2, R0, R0   # 0x1be2
        C_CHWIDTH        R0, 1   # 0x1be6
        SHRI             R2, R1, 14   # 0x1be8
        C_CHWIDTH        R2, 1   # 0x1bec
        XOR              R2, R2, R0, R0   # 0x1bee
        CHWIDTH_MULTI    5, 0   # 0x1bf2
        C_ANDI           R2, 1   # 0x1bf6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bf8
        C_CHWIDTH        R2, 1   # 0x1bfc
        SHRI             R0, R0, 1   # 0x1bfe
        XOR              R2, R0, R7, R0   # 0x1c02
        C_CHWIDTH        R2, 0   # 0x1c06
        MOV_P            R0, 0, R2, R0, R0   # 0x1c08
        SHRI             R1, R1, 15   # 0x1c0c
        ANDI             R2, R0, 1   # 0x1c10
        C_CHWIDTH        R0, 1   # 0x1c14
        C_CHWIDTH        R0, 0   # 0x1c16
        SETP_EQ_NP       P0, R0, R1, R2   # 0x1c18
        C_CHWIDTH        R1, 1   # 0x1c1c
        SHRI             R0, R0, 1   # 0x1c1e
        XOR              R1, R0, R7, R0   # 0x1c22
        C_CHWIDTH        R1, 0   # 0x1c26
        MOV_P            R1, 0, R0, R0, R0   # 0x1c28
        MOVI             R0, 65535   # 0x1c2c
        C_AND            R1, R0   # 0x1c30
        C_RET            224   # 0x1c32
        ST_LOCAL         R8, 72   # 0x1c34
        ST_LOCAL         R9, 76   # 0x1c38
        ST_LOCAL         R10, 80   # 0x1c3c
        ST_LOCAL         R11, 84   # 0x1c40
        ST_LOCAL         R12, 88   # 0x1c44
        ST_LOCAL         R13, 92   # 0x1c48
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x1c4c
        SHLI             R0, R0, 16   # 0x1c50
        ST_LOCAL         R0, 40   # 0x1c54
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1c58
        ST_LOCAL         R0, 64   # 0x1c5c
        SHRI             R0, R0, 16   # 0x1c60
        ST_LOCAL         R0, 68   # 0x1c64
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1c68
        SHLI             R0, R0, 16   # 0x1c6c
        LD_GLOBAL_IDX    R15, R1, R2, 0, 8   # 0x1c70
        SHRI             R5, R15, 16   # 0x1c74
        C_OR             R0, R5   # 0x1c78
        LD_GLOBAL_IDX    R5, R1, R2, 0, 28   # 0x1c7a
        SHLI             R5, R5, 16   # 0x1c7e
        LD_GLOBAL_IDX    R6, R1, R2, 0, 24   # 0x1c82
        SHRI             R7, R6, 16   # 0x1c86
        C_OR             R5, R7   # 0x1c8a
        ST_LOCAL         R5, 28   # 0x1c8c
        MOVI             R5, 65535   # 0x1c90
        AND              R7, R15, R5, R0   # 0x1c94
        C_AND            R5, R6   # 0x1c98
        C_CHWIDTH        R6, 1   # 0x1c9a
        ST_LOCAL         R5, 12   # 0x1c9c
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x1ca0
        MOVI             R8, 0   # 0x1ca4
        MOVI             R1, 61440   # 0x1ca8
        C_MOV            R11, R3   # 0x1cac
        OR               R6, R11, R1, R0   # 0x1cae
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1cb2
        ANDI             R12, R2, -2   # 0x1cb6
        ANDI             R1, R2, 1   # 0x1cba
        ST_LOCAL         R1, 24   # 0x1cbe
        ADDI             R1, R2, -1   # 0x1cc2
        ST_LOCAL         R1, 20   # 0x1cc6
        CVT_SEXT         R10, R6, R0, R0   # 0x1cca
        ANDI             R9, R2, -4   # 0x1cce
        ST_LOCAL         R9, 36   # 0x1cd2
        ST_LOCAL         R14, 48   # 0x1cd6
        ST_LOCAL         R11, 52   # 0x1cda
        ST_LOCAL         R4, 56   # 0x1cde
        BRA_PRED         0, L1f5a   # 0x1ce2
        C_CHWIDTH        R6, 0   # 0x1ce6
        ANDI             R1, R2, 3   # 0x1ce8
        MOVI             R6, 0   # 0x1cec
        C_BRA            L1d00   # 0x1cf0
L1cf2:  C_CHWIDTH        R15, 0   # 0x1cf2
        C_ADD            R8, R2   # 0x1cf4
        C_ADDI           R6, 1   # 0x1cf6
        SETP_NE_NP       P0, R0, R6, R2   # 0x1cf8
        BRA_PRED         4, L1d94   # 0x1cfc
L1d00:  CHWIDTH_MULTI    40960, 1   # 0x1d00
        MOVI             R3, 0   # 0x1d04
        LD_LOCAL         R5, 20   # 0x1d08
        SETP_LT_U_NPI    P0, R0, R5, 3   # 0x1d0c
        BRA_PRED         0, L1d64   # 0x1d10
L1d14:  ADD              R5, R8, R3, R0   # 0x1d14
        C_SHLI           R5, 1   # 0x1d18
        C_ADD            R5, R7   # 0x1d1a
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1d1c
        ADD              R15, R15, R11, R0   # 0x1d20
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1d24
        C_CHWIDTH        R15, 0   # 0x1d28
        ADDI             R15, R5, 2   # 0x1d2a
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d2e
        ADD              R13, R13, R11, R0   # 0x1d32
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d36
        ADDI             R15, R5, 4   # 0x1d3a
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d3e
        ADD              R13, R13, R11, R0   # 0x1d42
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d46
        C_CHWIDTH        R15, 1   # 0x1d4a
        C_ADDI           R5, 6   # 0x1d4c
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1d4e
        ADD              R15, R15, R11, R0   # 0x1d52
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1d56
        C_ADDI           R3, 4   # 0x1d5a
        SETP_NE_NP       P0, R0, R9, R3   # 0x1d5c
        BRA_PRED         0, L1d14   # 0x1d60
L1d64:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1d64
        BRA_PRED         0, L1cf2   # 0x1d68
        C_CHWIDTH        R15, 0   # 0x1d6c
        C_ADD            R3, R8   # 0x1d6e
        C_MOV            R5, R1   # 0x1d70
L1d72:  SHLI             R15, R3, 1   # 0x1d72
        C_ADD            R15, R7   # 0x1d76
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d78
        ADD              R13, R13, R11, R0   # 0x1d7c
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d80
        C_ADDI           R3, 1   # 0x1d84
        ADDI             R5, R5, -1   # 0x1d86
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1d8a
        BRA_PRED         0, L1d72   # 0x1d8e
        C_BRA            L1cf2   # 0x1d92
L1d94:  C_CHWIDTH        R13, 0   # 0x1d94
        C_CHWIDTH        R11, 1   # 0x1d96
        MOVI             R4, 0   # 0x1d98
        CVT_SEXT         R14, R11, R0, R0   # 0x1d9c
        C_CHWIDTH        R11, 0   # 0x1da0
        MOVI             R15, 0   # 0x1da2
        LD_LOCAL         R11, 28   # 0x1da6
        LD_LOCAL         R6, 12   # 0x1daa
        C_BRA            L1dbc   # 0x1dae
L1db0:  C_ADD            R4, R2   # 0x1db0
        C_ADDI           R15, 1   # 0x1db2
        SETP_NE_NP       P0, R0, R15, R2   # 0x1db4
        BRA_PRED         4, L1e6e   # 0x1db8
L1dbc:  LD_LOCAL         R3, 20   # 0x1dbc
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1dc0
        MOVI             R5, 0   # 0x1dc4
        LD_LOCAL         R13, 36   # 0x1dc8
        BRA_PRED         0, L1e3a   # 0x1dcc
L1dd0:  ADD              R3, R4, R5, R0   # 0x1dd0
        SHLI             R8, R3, 2   # 0x1dd4
        C_ADD            R8, R6   # 0x1dd8
        SHLI             R9, R3, 1   # 0x1dda
        C_ADD            R9, R7   # 0x1dde
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1de0
        C_MUL_LO         R9, R14   # 0x1de4
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1de6
        ADDI             R8, R3, 1   # 0x1dea
        SHLI             R9, R8, 2   # 0x1dee
        C_ADD            R9, R6   # 0x1df2
        C_SHLI           R8, 1   # 0x1df4
        C_ADD            R8, R7   # 0x1df6
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1df8
        C_MUL_LO         R8, R14   # 0x1dfc
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1dfe
        ADDI             R8, R3, 2   # 0x1e02
        SHLI             R9, R8, 2   # 0x1e06
        C_ADD            R9, R6   # 0x1e0a
        C_SHLI           R8, 1   # 0x1e0c
        C_ADD            R8, R7   # 0x1e0e
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1e10
        C_MUL_LO         R8, R14   # 0x1e14
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1e16
        C_ADDI           R3, 3   # 0x1e1a
        SHLI             R8, R3, 2   # 0x1e1c
        C_ADD            R8, R6   # 0x1e20
        C_SHLI           R3, 1   # 0x1e22
        C_ADD            R3, R7   # 0x1e24
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1e26
        C_MUL_LO         R3, R14   # 0x1e2a
        ST_GLOBAL_IDX    R3, R11, R8, 0, 0   # 0x1e2c
        C_ADDI           R5, 4   # 0x1e30
        SETP_NE_NP       P0, R0, R13, R5   # 0x1e32
        BRA_PRED         0, L1dd0   # 0x1e36
L1e3a:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1e3a
        BRA_PRED         0, L1db0   # 0x1e3e
        ADD              R3, R5, R4, R0   # 0x1e42
        C_MOV            R5, R1   # 0x1e46
L1e48:  SHLI             R8, R3, 2   # 0x1e48
        C_ADD            R8, R6   # 0x1e4c
        SHLI             R9, R3, 1   # 0x1e4e
        C_ADD            R9, R7   # 0x1e52
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1e54
        C_MUL_LO         R9, R14   # 0x1e58
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1e5a
        C_ADDI           R3, 1   # 0x1e5e
        ADDI             R5, R5, -1   # 0x1e60
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1e64
        BRA_PRED         0, L1e48   # 0x1e68
        C_BRA            L1db0   # 0x1e6c
L1e6e:  MOVI             R8, 0   # 0x1e6e
        C_MOV            R5, R8   # 0x1e72
        MOVI             R14, 10   # 0x1e74
        MOVI             R13, 0   # 0x1e78
        MOVI             R4, 0   # 0x1e7c
        MOVI             R1, 0   # 0x1e80
        MOVI             R15, 0   # 0x1e84
        C_BRA            L1e96   # 0x1e88
L1e8a:  C_ADD            R13, R2   # 0x1e8a
        C_ADDI           R4, 1   # 0x1e8c
        SETP_NE_NP       P0, R0, R4, R2   # 0x1e8e
        BRA_PRED         4, L1f60   # 0x1e92
L1e96:  ST_LOCAL         R4, 32   # 0x1e96
        LD_LOCAL         R3, 20   # 0x1e9a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e9e
        BRA_PRED         0, L1f14   # 0x1ea2
        MOVI             R9, 0   # 0x1ea6
L1eaa:  C_CHWIDTH        R5, 0   # 0x1eaa
        ADD              R3, R13, R9, R0   # 0x1eac
        C_SHLI           R3, 2   # 0x1eb0
        C_ADD            R3, R6   # 0x1eb2
        C_MOV            R4, R5   # 0x1eb4
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1eb6
        SETP_LT_NP       P0, R0, R1, R5   # 0x1eba
        MOVI             R6, 0   # 0x1ebe
        ADDI_P           R6, 0, R6, 1   # 0x1ec2
        C_ADD            R15, R5   # 0x1ec6
        SETP_LT_NP       P0, R0, R10, R15   # 0x1ec8
        MOV_P            R6, 0, R14, R0, R0   # 0x1ecc
        C_CHWIDTH        R6, 1   # 0x1ed0
        MOV_P            R15, 0, R8, R0, R0   # 0x1ed2
        ADDI             R1, R3, 4   # 0x1ed6
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1eda
        SETP_LT_NP       P0, R0, R5, R1   # 0x1ede
        MOVI             R3, 0   # 0x1ee2
        ADDI_P           R3, 0, R3, 1   # 0x1ee6
        C_ADD            R15, R1   # 0x1eea
        SETP_LT_NP       P0, R0, R10, R15   # 0x1eec
        C_CHWIDTH        R5, 1   # 0x1ef0
        MOV_P            R3, 0, R14, R0, R0   # 0x1ef2
        MOV_P            R15, 0, R8, R0, R0   # 0x1ef6
        ADD              R6, R6, R4, R0   # 0x1efa
        ADD              R5, R3, R6, R0   # 0x1efe
        C_CHWIDTH        R6, 0   # 0x1f02
        LD_LOCAL         R6, 12   # 0x1f04
        C_ADDI           R9, 2   # 0x1f08
        SETP_NE_NP       P0, R0, R12, R9   # 0x1f0a
        BRA_PRED         0, L1eaa   # 0x1f0e
        C_BRA            L1f18   # 0x1f12
L1f14:  MOVI             R9, 0   # 0x1f14
L1f18:  LD_LOCAL         R3, 24   # 0x1f18
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f1c
        LD_LOCAL         R4, 32   # 0x1f20
        BRA_PRED         0, L1e8a   # 0x1f24
        C_CHWIDTH        R5, 1   # 0x1f28
        MUL_LO           R3, R4, R2, R0   # 0x1f2a
        C_ADD            R3, R9   # 0x1f2e
        C_SHLI           R3, 2   # 0x1f30
        C_ADD            R3, R6   # 0x1f32
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x1f34
        SETP_LT_NP       P0, R0, R1, R3   # 0x1f38
        C_ADD            R15, R3   # 0x1f3c
        SETP_LT_NP       P1, R0, R10, R15   # 0x1f3e
        MOV_P            R15, 1, R8, R0, R0   # 0x1f42
        MOVI             R1, 0   # 0x1f46
        ADDI_P           R1, 0, R1, 1   # 0x1f4a
        MOV_P            R1, 1, R14, R0, R0   # 0x1f4e
        ADD              R5, R1, R5, R0   # 0x1f52
        C_MOV            R1, R3   # 0x1f56
        C_BRA            L1e8a   # 0x1f58
L1f5a:  C_MOV            R5, R8   # 0x1f5a
        LD_LOCAL         R11, 28   # 0x1f5c
L1f60:  C_CHWIDTH        R5, 0   # 0x1f60
        ST_LOCAL         R5, 60   # 0x1f62
        LD_LOCAL         R1, 40   # 0x1f66
        LD_LOCAL         R3, 68   # 0x1f6a
        OR               R8, R1, R3, R0   # 0x1f6e
        LD_LOCAL         R1, 64   # 0x1f72
        MOVI             R3, 65535   # 0x1f76
        AND              R9, R1, R3, R0   # 0x1f7a
        MOVI             R1, 0   # 0x1f7e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1f82
        ST_LOCAL         R10, 16   # 0x1f86
        BRA_PRED         0, L2146   # 0x1f8a
        MOVI             R4, 0   # 0x1f8e
        C_BRA            L1fae   # 0x1f92
L1f94:  SHLI             R3, R4, 2   # 0x1f94
        LD_LOCAL         R6, 12   # 0x1f98
        C_ADD            R3, R6   # 0x1f9c
        ST_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1f9e
        C_ADD            R1, R2   # 0x1fa2
        C_ADDI           R4, 1   # 0x1fa4
        SETP_NE_NP       P0, R0, R4, R2   # 0x1fa6
        BRA_PRED         4, L2026   # 0x1faa
L1fae:  C_CHWIDTH        R6, 0   # 0x1fae
        LD_LOCAL         R3, 20   # 0x1fb0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fb4
        BRA_PRED         0, L1ff6   # 0x1fb8
        MOVI             R6, 0   # 0x1fbc
        MOVI             R5, 0   # 0x1fc0
L1fc4:  ADD              R3, R1, R6, R0   # 0x1fc4
        C_SHLI           R3, 1   # 0x1fc8
        C_ADD            R3, R7   # 0x1fca
        SHLI             R14, R6, 1   # 0x1fcc
        C_ADD            R14, R9   # 0x1fd0
        SZ_GLOBAL_LD_S16 R15, R8, R14, 0, 0   # 0x1fd2
        SZ_GLOBAL_LD_S16 R13, R0, R3, 0, 0   # 0x1fd6
        MAD_ACC          R5, R15, R13   # 0x1fda
        C_ADDI           R14, 2   # 0x1fdc
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x1fde
        C_ADDI           R3, 2   # 0x1fe2
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1fe4
        MAD_ACC          R5, R14, R3   # 0x1fe8
        C_ADDI           R6, 2   # 0x1fea
        SETP_NE_NP       P0, R0, R12, R6   # 0x1fec
        BRA_PRED         0, L1fc4   # 0x1ff0
        C_BRA            L1ffe   # 0x1ff4
L1ff6:  MOVI             R6, 0   # 0x1ff6
        MOVI             R5, 0   # 0x1ffa
L1ffe:  LD_LOCAL         R3, 24   # 0x1ffe
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2002
        BRA_PRED         0, L1f94   # 0x2006
        MUL_LO           R3, R4, R2, R0   # 0x200a
        SHLI             R14, R6, 1   # 0x200e
        C_ADD            R14, R9   # 0x2012
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x2014
        C_ADD            R3, R6   # 0x2018
        C_SHLI           R3, 1   # 0x201a
        C_ADD            R3, R7   # 0x201c
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x201e
        MAD_ACC          R5, R14, R3   # 0x2022
        C_BRA            L1f94   # 0x2024
L2026:  MOVI             R1, 0   # 0x2026
        C_MOV            R5, R1   # 0x202a
        MOVI             R4, 0   # 0x202c
        ST_LOCAL         R1, 32   # 0x2030
        MOVI             R13, 0   # 0x2034
        ST_LOCAL         R2, 44   # 0x2038
        C_BRA            L2052   # 0x203c
L203e:  C_ADD            R4, R2   # 0x203e
        LD_LOCAL         R3, 32   # 0x2040
        C_ADDI           R3, 1   # 0x2044
        ST_LOCAL         R3, 32   # 0x2046
        SETP_NE_NP       P0, R0, R3, R2   # 0x204a
        BRA_PRED         4, L2148   # 0x204e
L2052:  LD_LOCAL         R3, 20   # 0x2052
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2056
        BRA_PRED         0, L20e4   # 0x205a
        MOVI             R6, 0   # 0x205e
        LD_LOCAL         R3, 12   # 0x2062
        LD_LOCAL         R3, 16   # 0x2066
L206a:  C_CHWIDTH        R5, 0   # 0x206a
        ADD              R3, R4, R6, R0   # 0x206c
        C_SHLI           R3, 2   # 0x2070
        LD_LOCAL         R15, 12   # 0x2072
        C_ADD            R3, R15   # 0x2076
        C_MOV            R15, R5   # 0x2078
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x207a
        SETP_LT_NP       P0, R0, R1, R5   # 0x207e
        C_MOV            R10, R4   # 0x2082
        MOVI             R4, 0   # 0x2084
        ADDI_P           R4, 0, R4, 1   # 0x2088
        C_ADD            R13, R5   # 0x208c
        LD_LOCAL         R2, 16   # 0x208e
        SETP_LT_NP       P0, R0, R2, R13   # 0x2092
        MOVI             R1, 10   # 0x2096
        MOV_P            R4, 0, R1, R0, R0   # 0x209a
        MOVI             R14, 0   # 0x209e
        MOV_P            R13, 0, R14, R0, R0   # 0x20a2
        ADDI             R1, R3, 4   # 0x20a6
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x20aa
        SETP_LT_NP       P0, R0, R5, R1   # 0x20ae
        MOVI             R3, 0   # 0x20b2
        ADDI_P           R3, 0, R3, 1   # 0x20b6
        C_ADD            R13, R1   # 0x20ba
        SETP_LT_NP       P0, R0, R2, R13   # 0x20bc
        C_CHWIDTH        R5, 1   # 0x20c0
        MOVI             R2, 10   # 0x20c2
        MOV_P            R3, 0, R2, R0, R0   # 0x20c6
        MOV_P            R13, 0, R14, R0, R0   # 0x20ca
        ADD              R5, R4, R15, R0   # 0x20ce
        C_MOV            R4, R10   # 0x20d2
        ADD              R5, R3, R5, R0   # 0x20d4
        C_ADDI           R6, 2   # 0x20d8
        SETP_NE_NP       P0, R0, R12, R6   # 0x20da
        BRA_PRED         0, L206a   # 0x20de
        C_BRA            L20ec   # 0x20e2
L20e4:  MOVI             R6, 0   # 0x20e4
        LD_LOCAL         R3, 16   # 0x20e8
L20ec:  LD_LOCAL         R3, 24   # 0x20ec
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20f0
        LD_LOCAL         R14, 16   # 0x20f4
        MOVI             R15, 0   # 0x20f8
        MOVI             R10, 10   # 0x20fc
        LD_LOCAL         R2, 44   # 0x2100
        BRA_PRED         0, L203e   # 0x2104
        C_CHWIDTH        R5, 1   # 0x2108
        LD_LOCAL         R3, 32   # 0x210a
        C_MUL_LO         R3, R2   # 0x210e
        C_ADD            R3, R6   # 0x2110
        C_SHLI           R3, 2   # 0x2112
        C_MOV            R6, R4   # 0x2114
        LD_LOCAL         R4, 12   # 0x2116
        C_ADD            R3, R4   # 0x211a
        C_MOV            R4, R6   # 0x211c
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x211e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2122
        C_ADD            R13, R3   # 0x2126
        SETP_LT_NP       P1, R0, R14, R13   # 0x2128
        MOV_P            R13, 1, R15, R0, R0   # 0x212c
        MOVI             R1, 0   # 0x2130
        ADDI_P           R1, 0, R1, 1   # 0x2134
        MOV_P            R1, 1, R10, R0, R0   # 0x2138
        ADD              R5, R1, R5, R0   # 0x213c
        C_MOV            R1, R3   # 0x2140
        BRA              L203e   # 0x2142
L2146:  C_MOV            R5, R1   # 0x2146
L2148:  C_CHWIDTH        R5, 0   # 0x2148
        ST_LOCAL         R5, 64   # 0x214a
        MOVI             R1, 0   # 0x214e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2152
        SHLI             R4, R2, 1   # 0x2156
        LD_LOCAL         R3, 36   # 0x215a
        BRA_PRED         0, L2346   # 0x215e
        MOVI             R5, 0   # 0x2162
        C_BRA            L2178   # 0x2166
L2168:  C_ADD            R1, R2   # 0x2168
        LD_LOCAL         R5, 32   # 0x216a
        C_ADDI           R5, 1   # 0x216e
        SETP_NE_NP       P0, R0, R5, R2   # 0x2170
        BRA_PRED         4, L221e   # 0x2174
L2178:  ST_LOCAL         R5, 32   # 0x2178
        MUL_LO           R14, R5, R2, R0   # 0x217c
        MOVI             R15, 0   # 0x2180
        C_BRA            L21a4   # 0x2184
L2186:  ADD              R3, R15, R14, R0   # 0x2186
        C_SHLI           R3, 2   # 0x218a
        LD_LOCAL         R6, 12   # 0x218c
        C_ADD            R3, R6   # 0x2190
        LD_LOCAL         R6, 28   # 0x2192
        ST_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x2196
        C_ADDI           R15, 1   # 0x219a
        SETP_NE_NP       P0, R0, R15, R2   # 0x219c
        BRA_PRED         4, L2168   # 0x21a0
L21a4:  LD_LOCAL         R3, 20   # 0x21a4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x21a8
        MOVI             R13, 0   # 0x21ac
        MOVI             R5, 0   # 0x21b0
        BRA_PRED         0, L21f4   # 0x21b4
        C_CHWIDTH        R6, 0   # 0x21b8
        C_MOV            R3, R15   # 0x21ba
L21bc:  ADD              R6, R1, R13, R0   # 0x21bc
        C_SHLI           R6, 1   # 0x21c0
        C_ADD            R6, R7   # 0x21c2
        SHLI             R11, R3, 1   # 0x21c4
        C_ADD            R11, R9   # 0x21c8
        SZ_GLOBAL_LD_S16 R11, R8, R11, 0, 0   # 0x21ca
        SZ_GLOBAL_LD_S16 R10, R0, R6, 0, 0   # 0x21ce
        MAD_ACC          R5, R11, R10   # 0x21d2
        ADD              R10, R2, R3, R0   # 0x21d4
        C_SHLI           R10, 1   # 0x21d8
        C_ADD            R10, R9   # 0x21da
        SZ_GLOBAL_LD_S16 R10, R8, R10, 0, 0   # 0x21dc
        C_ADDI           R6, 2   # 0x21e0
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x21e2
        MAD_ACC          R5, R10, R6   # 0x21e6
        C_ADD            R3, R4   # 0x21e8
        C_ADDI           R13, 2   # 0x21ea
        SETP_NE_NP       P0, R0, R12, R13   # 0x21ec
        BRA_PRED         0, L21bc   # 0x21f0
L21f4:  C_CHWIDTH        R6, 0   # 0x21f4
        LD_LOCAL         R3, 24   # 0x21f6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x21fa
        BRA_PRED         0, L2186   # 0x21fe
        MADLO            R3, R13, R2, R15   # 0x2202
        C_SHLI           R3, 1   # 0x2206
        C_ADD            R3, R9   # 0x2208
        SZ_GLOBAL_LD_S16 R3, R8, R3, 0, 0   # 0x220a
        ADD              R6, R13, R14, R0   # 0x220e
        C_SHLI           R6, 1   # 0x2212
        C_ADD            R6, R7   # 0x2214
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x2216
        MAD_ACC          R5, R3, R6   # 0x221a
        C_BRA            L2186   # 0x221c
L221e:  MOVI             R1, 0   # 0x221e
        C_MOV            R10, R1   # 0x2222
        MOVI             R5, 0   # 0x2224
        ST_LOCAL         R1, 40   # 0x2228
        MOVI             R14, 0   # 0x222c
        C_BRA            L224a   # 0x2230
L2232:  C_ADD            R5, R2   # 0x2232
        LD_LOCAL         R3, 40   # 0x2234
        C_ADDI           R3, 1   # 0x2238
        ST_LOCAL         R3, 40   # 0x223a
        SETP_NE_NP       P0, R0, R3, R2   # 0x223e
        LD_LOCAL         R3, 36   # 0x2242
        BRA_PRED         4, L2348   # 0x2246
L224a:  LD_LOCAL         R3, 20   # 0x224a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x224e
        BRA_PRED         0, L22e8   # 0x2252
        MOVI             R13, 0   # 0x2256
        LD_LOCAL         R3, 12   # 0x225a
        LD_LOCAL         R3, 16   # 0x225e
        ST_LOCAL         R5, 32   # 0x2262
L2266:  C_CHWIDTH        R10, 0   # 0x2266
        ADD              R3, R5, R13, R0   # 0x2268
        C_SHLI           R3, 2   # 0x226c
        LD_LOCAL         R5, 12   # 0x226e
        C_ADD            R3, R5   # 0x2272
        LD_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x2274
        SETP_LT_NP       P0, R0, R1, R5   # 0x2278
        C_MOV            R15, R10   # 0x227c
        MOVI             R10, 0   # 0x227e
        ADDI_P           R10, 0, R10, 1   # 0x2282
        C_ADD            R14, R5   # 0x2286
        LD_LOCAL         R11, 16   # 0x2288
        SETP_LT_NP       P0, R0, R11, R14   # 0x228c
        MOVI             R1, 10   # 0x2290
        MOV_P            R10, 0, R1, R0, R0   # 0x2294
        MOVI             R1, 0   # 0x2298
        MOV_P            R14, 0, R1, R0, R0   # 0x229c
        ADDI             R1, R3, 4   # 0x22a0
        LD_GLOBAL_IDX    R1, R6, R1, 0, 0   # 0x22a4
        SETP_LT_NP       P0, R0, R5, R1   # 0x22a8
        MOVI             R3, 0   # 0x22ac
        ADDI_P           R3, 0, R3, 1   # 0x22b0
        C_ADD            R14, R1   # 0x22b4
        SETP_LT_NP       P0, R0, R11, R14   # 0x22b6
        MOVI             R5, 10   # 0x22ba
        MOV_P            R3, 0, R5, R0, R0   # 0x22be
        MOVI             R5, 0   # 0x22c2
        MOV_P            R14, 0, R5, R0, R0   # 0x22c6
        C_CHWIDTH        R5, 1   # 0x22ca
        ADD              R5, R10, R15, R0   # 0x22cc
        C_CHWIDTH        R10, 1   # 0x22d0
        ADD              R10, R3, R5, R0   # 0x22d2
        C_CHWIDTH        R5, 0   # 0x22d6
        LD_LOCAL         R5, 32   # 0x22d8
        C_ADDI           R13, 2   # 0x22dc
        SETP_NE_NP       P0, R0, R12, R13   # 0x22de
        BRA_PRED         0, L2266   # 0x22e2
        C_BRA            L22f0   # 0x22e6
L22e8:  MOVI             R13, 0   # 0x22e8
        LD_LOCAL         R3, 16   # 0x22ec
L22f0:  LD_LOCAL         R3, 24   # 0x22f0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x22f4
        LD_LOCAL         R11, 16   # 0x22f8
        MOVI             R15, 0   # 0x22fc
        BRA_PRED         0, L2232   # 0x2300
        C_CHWIDTH        R10, 1   # 0x2304
        LD_LOCAL         R3, 40   # 0x2306
        C_MUL_LO         R3, R2   # 0x230a
        C_ADD            R3, R13   # 0x230c
        C_SHLI           R3, 2   # 0x230e
        C_MOV            R13, R5   # 0x2310
        LD_LOCAL         R5, 12   # 0x2312
        C_ADD            R3, R5   # 0x2316
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x2318
        SETP_LT_NP       P0, R0, R1, R3   # 0x231c
        C_ADD            R14, R3   # 0x2320
        SETP_LT_NP       P1, R0, R11, R14   # 0x2322
        MOV_P            R14, 1, R15, R0, R0   # 0x2326
        MOVI             R1, 0   # 0x232a
        ADDI_P           R1, 0, R1, 1   # 0x232e
        MOVI             R5, 10   # 0x2332
        MOV_P            R1, 1, R5, R0, R0   # 0x2336
        C_MOV            R5, R13   # 0x233a
        ADD              R10, R1, R10, R0   # 0x233c
        C_MOV            R1, R3   # 0x2340
        BRA              L2232   # 0x2342
L2346:  C_MOV            R10, R1   # 0x2346
L2348:  CHWIDTH_MULTI    1088, 0   # 0x2348
        MOVI             R6, 0   # 0x234c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2350
        ST_LOCAL         R10, 40   # 0x2354
        BRA_PRED         0, L254e   # 0x2358
        MOVI             R3, 0   # 0x235c
        C_BRA            L2372   # 0x2360
L2362:  C_ADD            R6, R2   # 0x2362
        LD_LOCAL         R3, 32   # 0x2364
        C_ADDI           R3, 1   # 0x2368
        SETP_NE_NP       P0, R0, R3, R2   # 0x236a
        BRA_PRED         4, L243c   # 0x236e
L2372:  ST_LOCAL         R3, 32   # 0x2372
        MUL_LO           R14, R3, R2, R0   # 0x2376
        MOVI             R3, 0   # 0x237a
        C_BRA            L239e   # 0x237e
L2380:  ADD              R5, R3, R14, R0   # 0x2380
        C_SHLI           R5, 2   # 0x2384
        LD_LOCAL         R15, 12   # 0x2386
        C_ADD            R5, R15   # 0x238a
        LD_LOCAL         R11, 28   # 0x238c
        ST_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2390
        C_ADDI           R3, 1   # 0x2394
        SETP_NE_NP       P0, R0, R3, R2   # 0x2396
        BRA_PRED         4, L2362   # 0x239a
L239e:  LD_LOCAL         R1, 20   # 0x239e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x23a2
        MOVI             R5, 0   # 0x23a6
        MOVI             R1, 0   # 0x23aa
        BRA_PRED         0, L2408   # 0x23ae
        C_MOV            R13, R3   # 0x23b2
L23b4:  ADD              R10, R6, R5, R0   # 0x23b4
        C_SHLI           R10, 1   # 0x23b8
        C_ADD            R10, R7   # 0x23ba
        SHLI             R11, R13, 1   # 0x23bc
        C_ADD            R11, R9   # 0x23c0
        SZ_GLOBAL_LD_U16 R11, R8, R11, 0, 0   # 0x23c2
        SZ_GLOBAL_LD_U16 R15, R0, R10, 0, 0   # 0x23c6
        C_MUL_LO         R15, R11   # 0x23ca
        SHRI             R11, R15, 5   # 0x23cc
        ANDI             R11, R11, 127   # 0x23d0
        C_SHRI           R15, 2   # 0x23d4
        C_ANDI           R15, 15   # 0x23d6
        MAD_ACC          R1, R15, R11   # 0x23d8
        ADD              R15, R2, R13, R0   # 0x23da
        C_SHLI           R15, 1   # 0x23de
        C_ADD            R15, R9   # 0x23e0
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x23e2
        C_ADDI           R10, 2   # 0x23e6
        SZ_GLOBAL_LD_U16 R10, R0, R10, 0, 0   # 0x23e8
        C_MUL_LO         R15, R10   # 0x23ec
        SHRI             R10, R15, 5   # 0x23ee
        ANDI             R10, R10, 127   # 0x23f2
        C_SHRI           R15, 2   # 0x23f6
        C_ANDI           R15, 15   # 0x23f8
        MAD_ACC          R1, R15, R10   # 0x23fa
        C_ADD            R13, R4   # 0x23fc
        C_ADDI           R5, 2   # 0x23fe
        SETP_NE_NP       P0, R0, R12, R5   # 0x2400
        BRA_PRED         0, L23b4   # 0x2404
L2408:  LD_LOCAL         R15, 24   # 0x2408
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x240c
        BRA_PRED         0, L2380   # 0x2410
        MADLO            R15, R5, R2, R3   # 0x2414
        C_SHLI           R15, 1   # 0x2418
        C_ADD            R15, R9   # 0x241a
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x241c
        C_ADD            R5, R14   # 0x2420
        C_SHLI           R5, 1   # 0x2422
        C_ADD            R5, R7   # 0x2424
        SZ_GLOBAL_LD_U16 R5, R0, R5, 0, 0   # 0x2426
        C_MUL_LO         R5, R15   # 0x242a
        SHRI             R15, R5, 5   # 0x242c
        ANDI             R15, R15, 127   # 0x2430
        C_SHRI           R5, 2   # 0x2434
        C_ANDI           R5, 15   # 0x2436
        MAD_ACC          R1, R5, R15   # 0x2438
        C_BRA            L2380   # 0x243a
L243c:  MOVI             R1, 0   # 0x243c
        C_MOV            R8, R1   # 0x2440
        MOVI             R15, 0   # 0x2442
        MOVI             R1, 0   # 0x2446
        ST_LOCAL         R1, 32   # 0x244a
        MOVI             R13, 0   # 0x244e
        LD_LOCAL         R10, 16   # 0x2452
        C_BRA            L2470   # 0x2456
L2458:  C_ADD            R15, R2   # 0x2458
        LD_LOCAL         R3, 32   # 0x245a
        C_ADDI           R3, 1   # 0x245e
        ST_LOCAL         R3, 32   # 0x2460
        SETP_NE_NP       P0, R0, R3, R2   # 0x2464
        LD_LOCAL         R9, 36   # 0x2468
        BRA_PRED         4, L2552   # 0x246c
L2470:  LD_LOCAL         R3, 20   # 0x2470
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2474
        BRA_PRED         0, L24fc   # 0x2478
        MOVI             R9, 0   # 0x247c
        LD_LOCAL         R3, 12   # 0x2480
L2484:  C_CHWIDTH        R8, 1   # 0x2484
        C_CHWIDTH        R5, 0   # 0x2486
        ADD              R3, R15, R9, R0   # 0x2488
        C_SHLI           R3, 2   # 0x248c
        LD_LOCAL         R4, 12   # 0x248e
        C_ADD            R3, R4   # 0x2492
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x2494
        C_MOV            R14, R15   # 0x2498
        SETP_LT_NP       P0, R0, R13, R5   # 0x249a
        MOVI             R15, 0   # 0x249e
        ADDI_P           R15, 0, R15, 1   # 0x24a2
        C_ADD            R1, R5   # 0x24a6
        LD_LOCAL         R10, 16   # 0x24a8
        SETP_LT_NP       P0, R0, R10, R1   # 0x24ac
        LD_LOCAL         R10, 16   # 0x24b0
        MOVI             R4, 10   # 0x24b4
        MOV_P            R15, 0, R4, R0, R0   # 0x24b8
        MOVI             R6, 0   # 0x24bc
        MOV_P            R1, 0, R6, R0, R0   # 0x24c0
        C_ADDI           R3, 4   # 0x24c4
        LD_GLOBAL_IDX    R13, R11, R3, 0, 0   # 0x24c6
        SETP_LT_NP       P0, R0, R5, R13   # 0x24ca
        MOVI             R3, 0   # 0x24ce
        ADDI_P           R3, 0, R3, 1   # 0x24d2
        C_ADD            R1, R13   # 0x24d6
        SETP_LT_NP       P0, R0, R10, R1   # 0x24d8
        C_CHWIDTH        R5, 1   # 0x24dc
        MOV_P            R3, 0, R4, R0, R0   # 0x24de
        MOV_P            R1, 0, R6, R0, R0   # 0x24e2
        ADD              R5, R15, R8, R0   # 0x24e6
        C_MOV            R15, R14   # 0x24ea
        ADD              R8, R3, R5, R0   # 0x24ec
        C_ADDI           R9, 2   # 0x24f0
        SETP_NE_NP       P0, R0, R12, R9   # 0x24f2
        BRA_PRED         0, L2484   # 0x24f6
        C_BRA            L2500   # 0x24fa
L24fc:  MOVI             R9, 0   # 0x24fc
L2500:  LD_LOCAL         R3, 24   # 0x2500
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2504
        MOVI             R14, 0   # 0x2508
        MOVI             R6, 10   # 0x250c
        BRA_PRED         0, L2458   # 0x2510
        C_CHWIDTH        R8, 1   # 0x2514
        LD_LOCAL         R3, 32   # 0x2516
        C_MUL_LO         R3, R2   # 0x251a
        C_ADD            R3, R9   # 0x251c
        C_SHLI           R3, 2   # 0x251e
        LD_LOCAL         R4, 12   # 0x2520
        C_ADD            R3, R4   # 0x2524
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2526
        SETP_LT_NP       P0, R0, R13, R3   # 0x252a
        C_ADD            R1, R3   # 0x252e
        SETP_LT_NP       P1, R0, R10, R1   # 0x2530
        C_CHWIDTH        R5, 0   # 0x2534
        MOV_P            R1, 1, R14, R0, R0   # 0x2536
        MOVI             R5, 0   # 0x253a
        ADDI_P           R5, 0, R5, 1   # 0x253e
        MOV_P            R5, 1, R6, R0, R0   # 0x2542
        ADD              R8, R5, R8, R0   # 0x2546
        C_MOV            R13, R3   # 0x254a
        C_BRA            L2458   # 0x254c
L254e:  C_MOV            R8, R6   # 0x254e
        C_MOV            R9, R3   # 0x2550
L2552:  C_CHWIDTH        R5, 0   # 0x2552
        LD_LOCAL         R1, 56   # 0x2554
        C_MOV            R5, R1   # 0x2558
        C_CHWIDTH        R5, 1   # 0x255a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x255c
        LD_LOCAL         R12, 52   # 0x2560
        LD_LOCAL         R10, 40   # 0x2564
        BRA_PRED         0, L261c   # 0x2568
        MOVI             R1, 0   # 0x256c
        ANDI             R4, R2, 3   # 0x2570
        MOVI             R6, 0   # 0x2574
        C_BRA            L2586   # 0x2578
L257a:  C_ADD            R1, R2   # 0x257a
        C_ADDI           R6, 1   # 0x257c
        SETP_NE_NP       P0, R0, R6, R2   # 0x257e
        BRA_PRED         4, L261c   # 0x2582
L2586:  LD_LOCAL         R3, 20   # 0x2586
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x258a
        MOVI             R3, 0   # 0x258e
        BRA_PRED         0, L25ea   # 0x2592
L2596:  CHWIDTH_MULTI    40960, 1   # 0x2596
        ADD              R14, R1, R3, R0   # 0x259a
        C_SHLI           R14, 1   # 0x259e
        C_ADD            R14, R7   # 0x25a0
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x25a2
        SUB              R15, R15, R12, R0   # 0x25a6
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x25aa
        C_CHWIDTH        R15, 0   # 0x25ae
        ADDI             R15, R14, 2   # 0x25b0
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x25b4
        SUB              R13, R13, R12, R0   # 0x25b8
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x25bc
        ADDI             R15, R14, 4   # 0x25c0
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x25c4
        SUB              R13, R13, R12, R0   # 0x25c8
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x25cc
        C_CHWIDTH        R15, 1   # 0x25d0
        C_ADDI           R14, 6   # 0x25d2
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x25d4
        SUB              R15, R15, R12, R0   # 0x25d8
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x25dc
        C_ADDI           R3, 4   # 0x25e0
        SETP_NE_NP       P0, R0, R9, R3   # 0x25e2
        BRA_PRED         0, L2596   # 0x25e6
L25ea:  SETP_EQ_NPI      P0, R0, R4, 0   # 0x25ea
        BRA_PRED         0, L257a   # 0x25ee
        C_ADD            R3, R1   # 0x25f2
        C_MOV            R14, R4   # 0x25f4
L25f6:  C_CHWIDTH        R13, 1   # 0x25f6
        C_CHWIDTH        R15, 0   # 0x25f8
        SHLI             R15, R3, 1   # 0x25fa
        C_ADD            R15, R7   # 0x25fe
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x2600
        SUB              R13, R13, R12, R0   # 0x2604
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x2608
        C_ADDI           R3, 1   # 0x260c
        ADDI             R14, R14, -1   # 0x260e
        SETP_NE_NPI      P0, R0, R14, 0   # 0x2612
        BRA_PRED         0, L25f6   # 0x2616
        C_BRA            L257a   # 0x261a
L261c:  CHWIDTH_MULTI    41248, 0   # 0x261c
        LD_LOCAL         R1, 60   # 0x2620
        MOVI             R2, 0   # 0x2624
        CALL             R14, 129487   # 0x2628
        C_MOV            R2, R1   # 0x262c
        LD_LOCAL         R1, 64   # 0x262e
        CALL             R14, 129482   # 0x2632
        C_MOV            R2, R1   # 0x2636
        C_MOV            R1, R10   # 0x2638
        CALL             R14, 129478   # 0x263a
        C_MOV            R2, R1   # 0x263e
        C_MOV            R1, R8   # 0x2640
        CALL             R14, 129474   # 0x2642
        C_MOV            R2, R5   # 0x2646
        CALL             R14, 129471   # 0x2648
        LD_LOCAL         R14, 48   # 0x264c
        LD_LOCAL         R13, 92   # 0x2650
        LD_LOCAL         R12, 88   # 0x2654
        LD_LOCAL         R11, 84   # 0x2658
        LD_LOCAL         R10, 80   # 0x265c
        LD_LOCAL         R9, 76   # 0x2660
        LD_LOCAL         R8, 72   # 0x2664
        C_RET            224   # 0x2668
        CHWIDTH_MULTI    7, 1   # 0x266a
        XOR              R0, R2, R1, R0   # 0x266e
        CHWIDTH_MULTI    7, 0   # 0x2672
        C_ANDI           R0, 1   # 0x2676
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2678
        MOVI             R0, 40961   # 0x267c
        C_MOV            R7, R0   # 0x2680
        SHRI             R0, R2, 1   # 0x2682
        C_CHWIDTH        R2, 1   # 0x2686
        XOR              R2, R0, R7, R0   # 0x2688
        C_CHWIDTH        R2, 0   # 0x268c
        MOV_P            R0, 0, R2, R0, R0   # 0x268e
        C_CHWIDTH        R0, 1   # 0x2692
        SHRI             R2, R1, 1   # 0x2694
        C_CHWIDTH        R2, 1   # 0x2698
        XOR              R2, R2, R0, R0   # 0x269a
        CHWIDTH_MULTI    5, 0   # 0x269e
        C_ANDI           R2, 1   # 0x26a2
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26a4
        C_CHWIDTH        R2, 1   # 0x26a8
        SHRI             R0, R0, 1   # 0x26aa
        XOR              R2, R0, R7, R0   # 0x26ae
        C_CHWIDTH        R2, 0   # 0x26b2
        MOV_P            R0, 0, R2, R0, R0   # 0x26b4
        C_CHWIDTH        R0, 1   # 0x26b8
        SHRI             R2, R1, 2   # 0x26ba
        C_CHWIDTH        R2, 1   # 0x26be
        XOR              R2, R2, R0, R0   # 0x26c0
        CHWIDTH_MULTI    5, 0   # 0x26c4
        C_ANDI           R2, 1   # 0x26c8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26ca
        C_CHWIDTH        R2, 1   # 0x26ce
        SHRI             R0, R0, 1   # 0x26d0
        XOR              R2, R0, R7, R0   # 0x26d4
        C_CHWIDTH        R2, 0   # 0x26d8
        MOV_P            R0, 0, R2, R0, R0   # 0x26da
        C_CHWIDTH        R0, 1   # 0x26de
        SHRI             R2, R1, 3   # 0x26e0
        C_CHWIDTH        R2, 1   # 0x26e4
        XOR              R2, R2, R0, R0   # 0x26e6
        CHWIDTH_MULTI    5, 0   # 0x26ea
        C_ANDI           R2, 1   # 0x26ee
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26f0
        C_CHWIDTH        R2, 1   # 0x26f4
        SHRI             R0, R0, 1   # 0x26f6
        XOR              R2, R0, R7, R0   # 0x26fa
        C_CHWIDTH        R2, 0   # 0x26fe
        MOV_P            R0, 0, R2, R0, R0   # 0x2700
        C_CHWIDTH        R0, 1   # 0x2704
        SHRI             R2, R1, 4   # 0x2706
        C_CHWIDTH        R2, 1   # 0x270a
        XOR              R2, R2, R0, R0   # 0x270c
        CHWIDTH_MULTI    5, 0   # 0x2710
        C_ANDI           R2, 1   # 0x2714
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2716
        C_CHWIDTH        R2, 1   # 0x271a
        SHRI             R0, R0, 1   # 0x271c
        XOR              R2, R0, R7, R0   # 0x2720
        C_CHWIDTH        R2, 0   # 0x2724
        MOV_P            R0, 0, R2, R0, R0   # 0x2726
        C_CHWIDTH        R0, 1   # 0x272a
        SHRI             R2, R1, 5   # 0x272c
        C_CHWIDTH        R2, 1   # 0x2730
        XOR              R2, R2, R0, R0   # 0x2732
        CHWIDTH_MULTI    5, 0   # 0x2736
        C_ANDI           R2, 1   # 0x273a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x273c
        C_CHWIDTH        R2, 1   # 0x2740
        SHRI             R0, R0, 1   # 0x2742
        XOR              R2, R0, R7, R0   # 0x2746
        C_CHWIDTH        R2, 0   # 0x274a
        MOV_P            R0, 0, R2, R0, R0   # 0x274c
        C_CHWIDTH        R0, 1   # 0x2750
        SHRI             R2, R1, 6   # 0x2752
        C_CHWIDTH        R2, 1   # 0x2756
        XOR              R2, R2, R0, R0   # 0x2758
        CHWIDTH_MULTI    5, 0   # 0x275c
        C_ANDI           R2, 1   # 0x2760
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2762
        C_CHWIDTH        R2, 1   # 0x2766
        SHRI             R0, R0, 1   # 0x2768
        XOR              R2, R0, R7, R0   # 0x276c
        C_CHWIDTH        R2, 0   # 0x2770
        MOV_P            R0, 0, R2, R0, R0   # 0x2772
        MOVI             R2, 128   # 0x2776
        C_CHWIDTH        R2, 1   # 0x277a
        AND              R2, R1, R2, R0   # 0x277c
        C_CHWIDTH        R2, 0   # 0x2780
        SHRI             R2, R2, 7   # 0x2782
        ANDI             R3, R0, 1   # 0x2786
        C_CHWIDTH        R0, 1   # 0x278a
        C_CHWIDTH        R0, 0   # 0x278c
        SETP_EQ_NP       P0, R0, R2, R3   # 0x278e
        C_CHWIDTH        R2, 1   # 0x2792
        SHRI             R0, R0, 1   # 0x2794
        XOR              R2, R0, R7, R0   # 0x2798
        C_CHWIDTH        R2, 0   # 0x279c
        MOV_P            R2, 0, R0, R0, R0   # 0x279e
        C_CHWIDTH        R2, 1   # 0x27a2
        SHRI             R0, R1, 8   # 0x27a4
        C_CHWIDTH        R0, 1   # 0x27a8
        XOR              R0, R2, R0, R0   # 0x27aa
        CHWIDTH_MULTI    5, 0   # 0x27ae
        C_ANDI           R0, 1   # 0x27b2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x27b4
        SHRI             R0, R2, 1   # 0x27b8
        C_CHWIDTH        R2, 1   # 0x27bc
        XOR              R2, R0, R7, R0   # 0x27be
        C_CHWIDTH        R2, 0   # 0x27c2
        MOV_P            R0, 0, R2, R0, R0   # 0x27c4
        C_CHWIDTH        R0, 1   # 0x27c8
        SHRI             R2, R1, 9   # 0x27ca
        C_CHWIDTH        R2, 1   # 0x27ce
        XOR              R2, R2, R0, R0   # 0x27d0
        CHWIDTH_MULTI    5, 0   # 0x27d4
        C_ANDI           R2, 1   # 0x27d8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27da
        C_CHWIDTH        R2, 1   # 0x27de
        SHRI             R0, R0, 1   # 0x27e0
        XOR              R2, R0, R7, R0   # 0x27e4
        C_CHWIDTH        R2, 0   # 0x27e8
        MOV_P            R0, 0, R2, R0, R0   # 0x27ea
        C_CHWIDTH        R0, 1   # 0x27ee
        SHRI             R2, R1, 10   # 0x27f0
        C_CHWIDTH        R2, 1   # 0x27f4
        XOR              R2, R2, R0, R0   # 0x27f6
        CHWIDTH_MULTI    5, 0   # 0x27fa
        C_ANDI           R2, 1   # 0x27fe
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2800
        C_CHWIDTH        R2, 1   # 0x2804
        SHRI             R0, R0, 1   # 0x2806
        XOR              R2, R0, R7, R0   # 0x280a
        C_CHWIDTH        R2, 0   # 0x280e
        MOV_P            R0, 0, R2, R0, R0   # 0x2810
        C_CHWIDTH        R0, 1   # 0x2814
        SHRI             R2, R1, 11   # 0x2816
        C_CHWIDTH        R2, 1   # 0x281a
        XOR              R2, R2, R0, R0   # 0x281c
        CHWIDTH_MULTI    5, 0   # 0x2820
        C_ANDI           R2, 1   # 0x2824
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2826
        C_CHWIDTH        R2, 1   # 0x282a
        SHRI             R0, R0, 1   # 0x282c
        XOR              R2, R0, R7, R0   # 0x2830
        C_CHWIDTH        R2, 0   # 0x2834
        MOV_P            R0, 0, R2, R0, R0   # 0x2836
        C_CHWIDTH        R0, 1   # 0x283a
        SHRI             R2, R1, 12   # 0x283c
        C_CHWIDTH        R2, 1   # 0x2840
        XOR              R2, R2, R0, R0   # 0x2842
        CHWIDTH_MULTI    5, 0   # 0x2846
        C_ANDI           R2, 1   # 0x284a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x284c
        C_CHWIDTH        R2, 1   # 0x2850
        SHRI             R0, R0, 1   # 0x2852
        XOR              R2, R0, R7, R0   # 0x2856
        C_CHWIDTH        R2, 0   # 0x285a
        MOV_P            R0, 0, R2, R0, R0   # 0x285c
        C_CHWIDTH        R0, 1   # 0x2860
        SHRI             R2, R1, 13   # 0x2862
        C_CHWIDTH        R2, 1   # 0x2866
        XOR              R2, R2, R0, R0   # 0x2868
        CHWIDTH_MULTI    5, 0   # 0x286c
        C_ANDI           R2, 1   # 0x2870
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2872
        C_CHWIDTH        R2, 1   # 0x2876
        SHRI             R0, R0, 1   # 0x2878
        XOR              R2, R0, R7, R0   # 0x287c
        C_CHWIDTH        R2, 0   # 0x2880
        MOV_P            R0, 0, R2, R0, R0   # 0x2882
        C_CHWIDTH        R0, 1   # 0x2886
        SHRI             R2, R1, 14   # 0x2888
        C_CHWIDTH        R2, 1   # 0x288c
        XOR              R2, R2, R0, R0   # 0x288e
        CHWIDTH_MULTI    5, 0   # 0x2892
        C_ANDI           R2, 1   # 0x2896
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2898
        C_CHWIDTH        R2, 1   # 0x289c
        SHRI             R0, R0, 1   # 0x289e
        XOR              R2, R0, R7, R0   # 0x28a2
        C_CHWIDTH        R2, 0   # 0x28a6
        MOV_P            R0, 0, R2, R0, R0   # 0x28a8
        SHRI             R1, R1, 15   # 0x28ac
        ANDI             R2, R0, 1   # 0x28b0
        C_CHWIDTH        R0, 1   # 0x28b4
        C_CHWIDTH        R0, 0   # 0x28b6
        SETP_EQ_NP       P0, R0, R1, R2   # 0x28b8
        C_CHWIDTH        R1, 1   # 0x28bc
        SHRI             R0, R0, 1   # 0x28be
        XOR              R1, R0, R7, R0   # 0x28c2
        C_CHWIDTH        R1, 0   # 0x28c6
        MOV_P            R1, 0, R0, R0, R0   # 0x28c8
        MOVI             R0, 65535   # 0x28cc
        C_AND            R1, R0   # 0x28d0
        C_RET            224   # 0x28d2
        MOVI             R15, 2   # 0x28d4
        LD_GLOBAL        R15, R15, 24   # 0x28d8
        SRD              R0, 3   # 0x28dc
        C_ADD            R15, R0   # 0x28de
        ST_LOCAL         R8, 196   # 0x28e0
        C_CHWIDTH        R8, 1   # 0x28e4
        ST_LOCAL         R9, 200   # 0x28e6
        ST_LOCAL         R10, 204   # 0x28ea
        ST_LOCAL         R11, 208   # 0x28ee
        ST_LOCAL         R12, 212   # 0x28f2
        ST_LOCAL         R13, 216   # 0x28f6
        ST_LOCAL         R14, 184   # 0x28fa
        ST_LOCAL         R2, 120   # 0x28fe
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x2902
        SHLI             R0, R0, 16   # 0x2906
        LD_GLOBAL_IDX    R5, R1, R2, 0, 56   # 0x290a
        SHRI             R4, R5, 16   # 0x290e
        OR               R6, R0, R4, R0   # 0x2912
        MOVI             R0, 65535   # 0x2916
        AND              R7, R5, R0, R0   # 0x291a
        ST_LOCAL         R1, 104   # 0x291e
        SZ_GLOBAL_LD_U16 R8, R1, R2, 0, 4   # 0x2922
        MOVI             R2, 0   # 0x2926
        C_MOV            R14, R3   # 0x292a
        C_CHWIDTH        R14, 1   # 0x292c
        CVT_SEXT         R3, R8, R0, R0   # 0x292e
        SETP_LT_NPI      P0, R0, R3, 1   # 0x2932
        BRA_PRED         0, L2c6a   # 0x2936
        C_CHWIDTH        R14, 0   # 0x293a
        C_MOV            R12, R7   # 0x293c
        C_CHWIDTH        R7, 1   # 0x293e
        C_MOV            R1, R6   # 0x2940
        ADDI             R7, R8, 255   # 0x2942
        CHWIDTH_MULTI    384, 0   # 0x2946
        ST_LOCAL         R7, 128   # 0x294a
        MOVI             R4, 1   # 0x294e
        C_MOV            R7, R4   # 0x2952
        ST_LOCAL         R7, 108   # 0x2954
        MOVI             R4, 255   # 0x2958
        C_MOV            R6, R2   # 0x295c
        ST_LOCAL         R2, 96   # 0x295e
        ST_LOCAL         R2, 116   # 0x2962
        ST_LOCAL         R14, 124   # 0x2966
        C_MOV            R5, R14   # 0x296a
        C_CHWIDTH        R5, 1   # 0x296c
        ST_LOCAL         R8, 100   # 0x296e
        ST_LOCAL         R4, 112   # 0x2972
        C_BRA            L29fa   # 0x2976
L2978:  C_CHWIDTH        R11, 1   # 0x2978
        C_MOV            R7, R1   # 0x297a
        C_MOV            R4, R12   # 0x297c
        LD_GLOBAL_IDX    R3, R7, R4, 0, 0   # 0x297e
        LD_GLOBAL_IDX    R7, R7, R4, 0, 4   # 0x2982
        SHLI             R7, R7, 16   # 0x2986
        SHRI             R14, R3, 16   # 0x298a
        C_OR             R7, R14   # 0x298e
        C_AND            R3, R0   # 0x2990
        LD_GLOBAL_IDX    R14, R7, R3, 0, 8   # 0x2992
        LD_GLOBAL_IDX    R3, R7, R3, 0, 12   # 0x2996
        SHLI             R3, R3, 16   # 0x299a
        SHRI             R7, R14, 16   # 0x299e
        C_OR             R3, R7   # 0x29a2
        AND              R7, R14, R0, R0   # 0x29a4
        C_CHWIDTH        R14, 1   # 0x29a8
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 0   # 0x29aa
        C_CHWIDTH        R14, 0   # 0x29ae
        SHRI             R3, R14, 8   # 0x29b0
        LD_LOCAL         R14, 108   # 0x29b4
        AND              R11, R3, R14, R0   # 0x29b8
        LD_LOCAL         R14, 116   # 0x29bc
        C_CHWIDTH        R14, 1   # 0x29c0
        ADDI             R14, R14, 1   # 0x29c2
        C_CHWIDTH        R14, 0   # 0x29c6
        ST_LOCAL         R14, 116   # 0x29c8
L29cc:  CHWIDTH_MULTI    108, 1   # 0x29cc
        ADD              R6, R11, R6, R0   # 0x29d0
        C_MOV            R14, R0   # 0x29d4
        XOR              R3, R5, R14, R0   # 0x29d6
        C_CHWIDTH        R3, 0   # 0x29da
        SHRI             R3, R3, 15   # 0x29dc
        ADD              R5, R5, R3, R0   # 0x29e0
        ADDI             R2, R2, 1   # 0x29e4
        C_CHWIDTH        R2, 0   # 0x29e8
        LD_LOCAL         R8, 100   # 0x29ea
        SETP_NE_NP       P0, R0, R2, R8   # 0x29ee
        LD_LOCAL         R4, 112   # 0x29f2
        BRA_PRED         4, L2c32   # 0x29f6
L29fa:  C_CHWIDTH        R11, 0   # 0x29fa
        C_MOV            R11, R1   # 0x29fc
        SHLI             R7, R11, 16   # 0x29fe
        C_MOV            R9, R12   # 0x2a02
        AND              R14, R7, R9, R0   # 0x2a04
        ADD              R8, R7, R9, R0   # 0x2a08
        C_OR             R7, R9   # 0x2a0c
        C_ANDN           R7, R8   # 0x2a0e
        C_OR             R7, R14   # 0x2a10
        SHRI             R7, R7, 31   # 0x2a12
        SHRI             R14, R11, 16   # 0x2a16
        C_ADD            R7, R14   # 0x2a1a
        OR               R10, R8, R7, R0   # 0x2a1c
        CVT_SEXT         R7, R5, R0, R0   # 0x2a20
        MOVI48           R3, 4294967295   # 0x2a24
        SETP_LT_NP       P0, R0, R3, R7   # 0x2a2a
        BRA_PRED         4, L2a8e   # 0x2a2e
        MOVI             R8, 0   # 0x2a32
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2a36
        BRA_PRED         0, L2aee   # 0x2a3a
        C_CHWIDTH        R5, 0   # 0x2a3e
        C_MOV            R11, R1   # 0x2a40
        C_MOV            R9, R12   # 0x2a42
L2a44:  LD_GLOBAL_IDX    R7, R11, R9, 0, 8   # 0x2a44
        LD_GLOBAL_IDX    R14, R11, R9, 0, 12   # 0x2a48
        SHLI             R14, R14, 16   # 0x2a4c
        SHRI             R3, R7, 16   # 0x2a50
        C_OR             R3, R14   # 0x2a54
        C_CHWIDTH        R14, 1   # 0x2a56
        C_AND            R7, R0   # 0x2a58
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 2   # 0x2a5a
        C_CHWIDTH        R14, 0   # 0x2a5e
        SETP_EQ_NP       P0, R0, R14, R5   # 0x2a60
        BRA_PRED         0, L2b56   # 0x2a64
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x2a68
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x2a6c
        SHRI             R14, R7, 16   # 0x2a70
        SHLI             R9, R3, 16   # 0x2a74
        OR               R11, R9, R14, R0   # 0x2a78
        C_AND            R3, R0   # 0x2a7c
        C_OR             R3, R7   # 0x2a7e
        AND              R9, R7, R0, R0   # 0x2a80
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2a84
        BRA_PRED         4, L2a44   # 0x2a88
        C_BRA            L2aee   # 0x2a8c
L2a8e:  MOVI             R8, 0   # 0x2a8e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2a92
        BRA_PRED         0, L2aee   # 0x2a96
L2a9a:  LD_GLOBAL_IDX    R3, R11, R9, 0, 8   # 0x2a9a
        LD_GLOBAL_IDX    R7, R11, R9, 0, 12   # 0x2a9e
        SHLI             R7, R7, 16   # 0x2aa2
        SHRI             R14, R3, 16   # 0x2aa6
        C_OR             R7, R14   # 0x2aaa
        C_CHWIDTH        R14, 1   # 0x2aac
        C_AND            R3, R0   # 0x2aae
        SZ_GLOBAL_LD_U16 R14, R7, R3, 0, 0   # 0x2ab0
        C_CHWIDTH        R3, 1   # 0x2ab4
        XOR              R14, R14, R2, R0   # 0x2ab6
        AND              R3, R14, R4, R0   # 0x2aba
        C_CHWIDTH        R3, 0   # 0x2abe
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2ac0
        BRA_PRED         0, L2b56   # 0x2ac4
        C_CHWIDTH        R14, 0   # 0x2ac8
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x2aca
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x2ace
        SHRI             R14, R7, 16   # 0x2ad2
        SHLI             R9, R3, 16   # 0x2ad6
        OR               R11, R9, R14, R0   # 0x2ada
        C_AND            R3, R0   # 0x2ade
        C_OR             R3, R7   # 0x2ae0
        AND              R9, R7, R0, R0   # 0x2ae2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2ae6
        BRA_PRED         0, L2a9a   # 0x2aea
L2aee:  MOVI             R9, 0   # 0x2aee
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2af2
        BRA_PRED         0, L2b62   # 0x2af6
L2afa:  MOVI             R10, 0   # 0x2afa
        MOVI             R14, 0   # 0x2afe
L2b02:  C_MOV            R4, R12   # 0x2b02
        C_MOV            R11, R1   # 0x2b04
        SHLI             R3, R10, 16   # 0x2b06
        AND              R7, R3, R14, R0   # 0x2b0a
        ADD              R1, R3, R14, R0   # 0x2b0e
        C_OR             R3, R14   # 0x2b12
        C_ANDN           R3, R1   # 0x2b14
        C_OR             R3, R7   # 0x2b16
        SHRI             R3, R3, 31   # 0x2b18
        SHRI             R7, R10, 16   # 0x2b1c
        C_ADD            R3, R7   # 0x2b20
        LD_GLOBAL_IDX    R7, R11, R4, 0, 0   # 0x2b22
        ST_GLOBAL_IDX    R1, R11, R4, 0, 0   # 0x2b26
        LD_GLOBAL_IDX    R14, R11, R4, 0, 4   # 0x2b2a
        ST_GLOBAL_IDX    R3, R11, R4, 0, 4   # 0x2b2e
        SHRI             R3, R7, 16   # 0x2b32
        SHLI             R10, R14, 16   # 0x2b36
        OR               R1, R10, R3, R0   # 0x2b3a
        AND              R3, R14, R0, R0   # 0x2b3e
        C_OR             R3, R7   # 0x2b42
        AND              R12, R7, R0, R0   # 0x2b44
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2b48
        C_MOV            R10, R11   # 0x2b4c
        C_MOV            R14, R4   # 0x2b4e
        BRA_PRED         0, L2b02   # 0x2b50
        C_BRA            L2b6a   # 0x2b54
L2b56:  C_CHWIDTH        R14, 0   # 0x2b56
        C_MOV            R8, R11   # 0x2b58
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2b5a
        BRA_PRED         4, L2afa   # 0x2b5e
L2b62:  MOVI             R11, 0   # 0x2b62
        MOVI             R4, 0   # 0x2b66
L2b6a:  C_MOV            R12, R4   # 0x2b6a
        C_MOV            R1, R11   # 0x2b6c
        SHLI             R3, R8, 16   # 0x2b6e
        AND              R7, R3, R9, R0   # 0x2b72
        ADD              R14, R3, R9, R0   # 0x2b76
        C_OR             R3, R9   # 0x2b7a
        C_ANDN           R3, R14   # 0x2b7c
        C_OR             R3, R7   # 0x2b7e
        SHRI             R3, R3, 31   # 0x2b80
        SHRI             R7, R8, 16   # 0x2b84
        C_ADD            R3, R7   # 0x2b88
        C_OR             R3, R14   # 0x2b8a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2b8c
        BRA_PRED         4, L2978   # 0x2b90
        CHWIDTH_MULTI    3072, 1   # 0x2b94
        LD_GLOBAL_IDX    R3, R8, R9, 0, 12   # 0x2b98
        SHLI             R3, R3, 16   # 0x2b9c
        LD_GLOBAL_IDX    R7, R8, R9, 0, 8   # 0x2ba0
        SHRI             R14, R7, 16   # 0x2ba4
        C_OR             R3, R14   # 0x2ba8
        C_AND            R7, R0   # 0x2baa
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 0   # 0x2bac
        C_CHWIDTH        R10, 0   # 0x2bb0
        LD_GLOBAL_IDX    R14, R8, R9, 0, 4   # 0x2bb2
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x2bb6
        SHRI             R3, R10, 9   # 0x2bba
        C_CHWIDTH        R3, 1   # 0x2bbe
        AND              R3, R10, R3, R0   # 0x2bc0
        AND              R10, R14, R0, R0   # 0x2bc4
        C_OR             R10, R7   # 0x2bc8
        LD_LOCAL         R4, 108   # 0x2bca
        AND              R11, R3, R4, R0   # 0x2bce
        C_CHWIDTH        R3, 0   # 0x2bd2
        LD_LOCAL         R3, 96   # 0x2bd4
        C_CHWIDTH        R3, 1   # 0x2bd8
        ADDI             R3, R3, 1   # 0x2bda
        C_CHWIDTH        R3, 0   # 0x2bde
        ST_LOCAL         R3, 96   # 0x2be0
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2be4
        BRA_PRED         0, L29cc   # 0x2be8
        SHRI             R3, R7, 16   # 0x2bec
        SHLI             R14, R14, 16   # 0x2bf0
        C_OR             R3, R14   # 0x2bf4
        C_AND            R7, R0   # 0x2bf6
        LD_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2bf8
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 4   # 0x2bfc
        ST_GLOBAL_IDX    R10, R8, R9, 0, 4   # 0x2c00
        ST_GLOBAL_IDX    R14, R8, R9, 0, 0   # 0x2c04
        C_MOV            R9, R1   # 0x2c08
        C_MOV            R4, R12   # 0x2c0a
        LD_GLOBAL_IDX    R14, R9, R4, 0, 0   # 0x2c0c
        SZ_GLOBAL_LD_U16 R8, R9, R4, 0, 4   # 0x2c10
        ST_GLOBAL_IDX    R8, R3, R7, 0, 4   # 0x2c14
        ST_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2c18
        SHRI             R14, R3, 16   # 0x2c1c
        ST_GLOBAL_IDX    R14, R9, R4, 0, 4   # 0x2c20
        SHLI             R3, R3, 16   # 0x2c24
        C_OR             R3, R7   # 0x2c28
        ST_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x2c2a
        BRA              L29cc   # 0x2c2e
L2c32:  C_CHWIDTH        R5, 0   # 0x2c32
        C_CHWIDTH        R2, 1   # 0x2c34
        MOVI             R0, 255   # 0x2c36
        LD_LOCAL         R14, 128   # 0x2c3a
        AND              R2, R14, R0, R0   # 0x2c3e
        C_CHWIDTH        R2, 0   # 0x2c42
        LD_LOCAL         R0, 96   # 0x2c44
        SHLI             R0, R0, 2   # 0x2c48
        LD_LOCAL         R14, 116   # 0x2c4c
        C_CHWIDTH        R14, 1   # 0x2c50
        SUB              R14, R0, R14, R0   # 0x2c52
        C_CHWIDTH        R0, 1   # 0x2c56
        ADD              R0, R14, R6, R0   # 0x2c58
        CHWIDTH_MULTI    16449, 0   # 0x2c5c
        C_MOV            R6, R1   # 0x2c60
        C_MOV            R7, R12   # 0x2c62
        LD_LOCAL         R14, 124   # 0x2c64
        C_BRA            L2c70   # 0x2c68
L2c6a:  C_CHWIDTH        R14, 0   # 0x2c6a
        C_MOV            R5, R14   # 0x2c6c
        C_MOV            R0, R2   # 0x2c6e
L2c70:  C_CHWIDTH        R14, 1   # 0x2c70
        ST_LOCAL         R5, 188   # 0x2c72
        ST_LOCAL         R0, 180   # 0x2c76
        CVT_SEXT         R0, R14, R0, R0   # 0x2c7a
        SETP_LT_NPI      P0, R0, R0, 1   # 0x2c7e
        ST_LOCAL         R2, 192   # 0x2c82
        BRA_PRED         0, L3298   # 0x2c86
        CHWIDTH_MULTI    18432, 0   # 0x2c8a
        MOVI             R0, 1   # 0x2c8e
        ST_LOCAL         R0, 168   # 0x2c92
        MOVI             R12, 65535   # 0x2c96
        MOVI             R0, 128   # 0x2c9a
        C_MOV            R14, R0   # 0x2c9e
        ST_LOCAL         R14, 108   # 0x2ca0
        MOVI             R0, 7   # 0x2ca4
        C_MOV            R14, R0   # 0x2ca8
        ST_LOCAL         R14, 128   # 0x2caa
        MOVI             R0, 15   # 0x2cae
        C_MOV            R14, R0   # 0x2cb2
        ST_LOCAL         R14, 132   # 0x2cb4
        MOVI             R0, 127   # 0x2cb8
        C_MOV            R14, R0   # 0x2cbc
        ST_LOCAL         R14, 112   # 0x2cbe
        MOVI             R0, 65280   # 0x2cc2
        C_MOV            R14, R0   # 0x2cc6
        ST_LOCAL         R14, 136   # 0x2cc8
        C_BRA            L2cfc   # 0x2ccc
L2cce:  MOVI             R0, 0   # 0x2cce
        ST_GLOBAL_IDX    R0, R10, R11, 0, 4   # 0x2cd2
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2cd6
        LD_LOCAL         R0, 168   # 0x2cda
        C_SHLI           R0, 1   # 0x2cde
        ST_LOCAL         R0, 168   # 0x2ce0
        LD_LOCAL         R0, 176   # 0x2ce4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ce8
        LD_LOCAL         R8, 164   # 0x2cec
        C_MOV            R6, R8   # 0x2cf0
        LD_LOCAL         R9, 160   # 0x2cf2
        C_MOV            R7, R9   # 0x2cf6
        BRA_PRED         4, L329e   # 0x2cf8
L2cfc:  MOVI             R5, 0   # 0x2cfc
        MOVI             R10, 0   # 0x2d00
        MOVI             R11, 0   # 0x2d04
        MOVI             R0, 0   # 0x2d08
        ST_LOCAL         R0, 164   # 0x2d0c
        ST_LOCAL         R0, 160   # 0x2d10
        C_BRA            L2d24   # 0x2d14
L2d16:  C_CHWIDTH        R8, 0   # 0x2d16
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d18
        LD_LOCAL         R5, 172   # 0x2d1c
        BRA_PRED         0, L2cce   # 0x2d20
L2d24:  LD_LOCAL         R4, 168   # 0x2d24
        SETP_LT_NPI      P0, R0, R4, 1   # 0x2d28
        BRA_PRED         0, L2d66   # 0x2d2c
        MOVI             R2, 0   # 0x2d30
        C_MOV            R0, R6   # 0x2d34
        C_MOV            R1, R7   # 0x2d36
L2d38:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x2d38
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x2d3c
        AND              R0, R3, R12, R0   # 0x2d40
        C_OR             R0, R1   # 0x2d44
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2d46
        BRA_PRED         4, L2d70   # 0x2d4a
        SHRI             R0, R1, 16   # 0x2d4e
        SHLI             R3, R3, 16   # 0x2d52
        C_OR             R0, R3   # 0x2d56
        C_AND            R1, R12   # 0x2d58
        C_ADDI           R2, 1   # 0x2d5a
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2d5c
        BRA_PRED         4, L2d38   # 0x2d60
        C_BRA            L2d7c   # 0x2d64
L2d66:  MOVI             R4, 0   # 0x2d66
        C_MOV            R0, R6   # 0x2d6a
        C_MOV            R1, R7   # 0x2d6c
        C_BRA            L2d7c   # 0x2d6e
L2d70:  MOVI             R0, 0   # 0x2d70
        ADDI             R4, R2, 1   # 0x2d74
        MOVI             R1, 0   # 0x2d78
L2d7c:  ST_LOCAL         R5, 176   # 0x2d7c
        ADDI             R2, R5, 1   # 0x2d80
        ST_LOCAL         R2, 172   # 0x2d84
        C_MOV            R9, R6   # 0x2d88
        C_MOV            R13, R7   # 0x2d8a
        C_MOV            R6, R0   # 0x2d8c
        C_MOV            R7, R1   # 0x2d8e
        LD_LOCAL         R0, 168   # 0x2d90
        ST_LOCAL         R0, 100   # 0x2d94
        C_BRA            L2db2   # 0x2d98
L2d9a:  ST_LOCAL         R4, 164   # 0x2d9a
        ST_LOCAL         R5, 160   # 0x2d9e
L2da2:  C_MOV            R9, R1   # 0x2da2
        C_MOV            R13, R3   # 0x2da4
        C_MOV            R6, R0   # 0x2da6
        C_MOV            R7, R2   # 0x2da8
        C_MOV            R10, R4   # 0x2daa
        C_MOV            R11, R5   # 0x2dac
        LD_LOCAL         R4, 96   # 0x2dae
L2db2:  MOVI             R0, 0   # 0x2db2
        SETP_LT_NP       P0, R0, R0, R4   # 0x2db6
        BRA_PRED         0, L2df0   # 0x2dba
        SHLI             R0, R6, 16   # 0x2dbe
        AND              R1, R0, R7, R0   # 0x2dc2
        ADD              R2, R0, R7, R0   # 0x2dc6
        C_OR             R0, R7   # 0x2dca
        C_ANDN           R0, R2   # 0x2dcc
        C_OR             R0, R1   # 0x2dce
        SHRI             R0, R0, 31   # 0x2dd0
        SHRI             R1, R6, 16   # 0x2dd4
        C_ADD            R0, R1   # 0x2dd8
        C_OR             R0, R2   # 0x2dda
        LD_LOCAL         R1, 100   # 0x2ddc
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2de0
        BRA_PRED         0, L2d16   # 0x2de4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2de8
        BRA_PRED         0, L2d16   # 0x2dec
L2df0:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2df0
        BRA_PRED         4, L2f34   # 0x2df4
        LD_LOCAL         R0, 100   # 0x2df8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2dfc
        BRA_PRED         0, L2f6a   # 0x2e00
        SHLI             R0, R6, 16   # 0x2e04
        AND              R1, R0, R7, R0   # 0x2e08
        ADD              R2, R0, R7, R0   # 0x2e0c
        C_OR             R0, R7   # 0x2e10
        C_ANDN           R0, R2   # 0x2e12
        C_OR             R0, R1   # 0x2e14
        SHRI             R0, R0, 31   # 0x2e16
        SHRI             R1, R6, 16   # 0x2e1a
        C_ADD            R0, R1   # 0x2e1e
        C_OR             R0, R2   # 0x2e20
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e22
        BRA_PRED         4, L2f6a   # 0x2e26
        LD_GLOBAL_IDX    R3, R6, R7, 0, 8   # 0x2e2a
        ST_LOCAL         R7, 116   # 0x2e2e
        LD_GLOBAL_IDX    R5, R6, R7, 0, 12   # 0x2e32
        LD_GLOBAL_IDX    R0, R9, R13, 0, 8   # 0x2e36
        LD_GLOBAL_IDX    R1, R9, R13, 0, 12   # 0x2e3a
        SHLI             R1, R1, 16   # 0x2e3e
        SHRI             R2, R0, 16   # 0x2e42
        C_OR             R1, R2   # 0x2e46
        AND              R2, R0, R12, R0   # 0x2e48
        CHWIDTH_MULTI    4097, 1   # 0x2e4c
        SZ_GLOBAL_LD_U16 R12, R1, R2, 0, 0   # 0x2e50
        LD_LOCAL         R7, 108   # 0x2e54
        AND              R0, R12, R7, R0   # 0x2e58
        C_CHWIDTH        R0, 0   # 0x2e5c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e5e
        ST_LOCAL         R4, 96   # 0x2e62
        BRA_PRED         4, L2f90   # 0x2e66
        C_CHWIDTH        R0, 1   # 0x2e6a
        ST_LOCAL         R2, 152   # 0x2e6c
        ST_LOCAL         R1, 148   # 0x2e70
        ST_LOCAL         R5, 144   # 0x2e74
        ST_LOCAL         R3, 140   # 0x2e78
        LD_LOCAL         R14, 128   # 0x2e7c
        AND              R0, R12, R14, R0   # 0x2e80
        CHWIDTH_MULTI    4097, 0   # 0x2e84
        SHRI             R1, R12, 3   # 0x2e88
        C_CHWIDTH        R1, 1   # 0x2e8c
        LD_LOCAL         R14, 132   # 0x2e8e
        AND              R1, R1, R14, R0   # 0x2e92
        C_CHWIDTH        R1, 0   # 0x2e96
        MULI             R1, R1, 17   # 0x2e98
        C_MOV            R3, R1   # 0x2e9c
        C_CHWIDTH        R3, 1   # 0x2e9e
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2ea0
        BRA_PRED         0, L2f9c   # 0x2ea4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ea8
        C_MOV            R4, R12   # 0x2eac
        BRA_PRED         0, L2fe4   # 0x2eae
        CHWIDTH_MULTI    264, 0   # 0x2eb2
        ST_LOCAL         R13, 156   # 0x2eb6
        ST_LOCAL         R6, 124   # 0x2eba
        MOVI             R0, 34   # 0x2ebe
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x2ec2
        MOVI             R6, 34   # 0x2ec6
        MOV_P            R6, 0, R3, R0, R0   # 0x2eca
        LD_LOCAL         R13, 104   # 0x2ece
        LD_LOCAL         R8, 120   # 0x2ed2
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2ed6
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x2eda
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x2ede
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x2ee2
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2ee6
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x2eea
        ST_GLOBAL        R3, R15, 32   # 0x2eee
        SHLI             R2, R2, 16   # 0x2ef2
        SHRI             R3, R0, 16   # 0x2ef6
        C_OR             R2, R3   # 0x2efa
        MOVI             R3, 65535   # 0x2efc
        C_AND            R3, R0   # 0x2f00
        CALL             R14, 127339   # 0x2f02
        C_CHWIDTH        R0, 1   # 0x2f06
        MOVI             R15, 2   # 0x2f08
        LD_GLOBAL        R15, R15, 24   # 0x2f0c
        SRD              R3, 3   # 0x2f10
        C_ADD            R15, R3   # 0x2f12
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2f14
        C_CHWIDTH        R0, 0   # 0x2f18
        C_MOV            R4, R1   # 0x2f1a
        C_CHWIDTH        R4, 1   # 0x2f1c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2f1e
        BRA_PRED         0, L2f2a   # 0x2f22
        SZ_GLOBAL_ST_16  R4, R13, R8, 0, 102   # 0x2f26
L2f2a:  LD_LOCAL         R6, 124   # 0x2f2a
        LD_LOCAL         R13, 156   # 0x2f2e
        C_BRA            L2fe4   # 0x2f32
L2f34:  LD_GLOBAL_IDX    R1, R6, R7, 0, 0   # 0x2f34
        LD_GLOBAL_IDX    R0, R6, R7, 0, 4   # 0x2f38
        SHLI             R0, R0, 16   # 0x2f3c
        SHRI             R2, R1, 16   # 0x2f40
        C_OR             R0, R2   # 0x2f44
        AND              R2, R1, R12, R0   # 0x2f46
        MOVI             R1, 0   # 0x2f4a
        ST_LOCAL         R1, 96   # 0x2f4e
        LD_LOCAL         R1, 100   # 0x2f52
        ADDI             R1, R1, -1   # 0x2f56
        ST_LOCAL         R1, 100   # 0x2f5a
        C_MOV            R1, R9   # 0x2f5e
        C_MOV            R3, R13   # 0x2f60
        C_MOV            R4, R6   # 0x2f62
        C_MOV            R5, R7   # 0x2f64
        BRA              L3246   # 0x2f66
L2f6a:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x2f6a
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x2f6e
        SHLI             R1, R1, 16   # 0x2f72
        SHRI             R2, R0, 16   # 0x2f76
        C_OR             R1, R2   # 0x2f7a
        AND              R3, R0, R12, R0   # 0x2f7c
        ADDI             R4, R4, -1   # 0x2f80
        ST_LOCAL         R4, 96   # 0x2f84
        C_MOV            R0, R6   # 0x2f88
        C_MOV            R2, R7   # 0x2f8a
        BRA              L3242   # 0x2f8c
L2f90:  C_CHWIDTH        R2, 1   # 0x2f90
        LD_LOCAL         R14, 112   # 0x2f92
        AND              R2, R12, R14, R0   # 0x2f96
        C_BRA            L3042   # 0x2f9a
L2f9c:  CHWIDTH_MULTI    264, 0   # 0x2f9c
        ST_LOCAL         R6, 124   # 0x2fa0
        LD_LOCAL         R1, 104   # 0x2fa4
        LD_LOCAL         R8, 120   # 0x2fa8
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x2fac
        ADDI             R2, R8, 64   # 0x2fb0
        CALL             R14, 128574   # 0x2fb4
        C_CHWIDTH        R0, 1   # 0x2fb8
        MOVI             R15, 2   # 0x2fba
        LD_GLOBAL        R15, R15, 24   # 0x2fbe
        SRD              R3, 3   # 0x2fc2
        C_ADD            R15, R3   # 0x2fc4
        LD_LOCAL         R3, 104   # 0x2fc6
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x2fca
        C_CHWIDTH        R0, 0   # 0x2fce
        C_MOV            R4, R1   # 0x2fd0
        C_CHWIDTH        R4, 1   # 0x2fd2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2fd4
        BRA_PRED         0, L2fe0   # 0x2fd8
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x2fdc
L2fe0:  LD_LOCAL         R6, 124   # 0x2fe0
L2fe4:  CHWIDTH_MULTI    280, 0   # 0x2fe4
        LD_LOCAL         R5, 120   # 0x2fe8
        LD_LOCAL         R8, 104   # 0x2fec
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x2ff0
        C_MOV            R1, R4   # 0x2ff4
        CALL             R14, 129848   # 0x2ff6
        C_CHWIDTH        R2, 1   # 0x2ffa
        MOVI             R15, 2   # 0x2ffc
        LD_GLOBAL        R15, R15, 24   # 0x3000
        SRD              R3, 3   # 0x3004
        C_ADD            R15, R3   # 0x3006
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x3008
        LD_LOCAL         R14, 112   # 0x300c
        AND              R2, R4, R14, R0   # 0x3010
        LD_LOCAL         R14, 136   # 0x3014
        C_CHWIDTH        R14, 1   # 0x3018
        AND              R14, R12, R14, R0   # 0x301a
        OR               R14, R14, R2, R0   # 0x301e
        LD_LOCAL         R7, 108   # 0x3022
        OR               R14, R14, R7, R0   # 0x3026
        LD_LOCAL         R0, 148   # 0x302a
        LD_LOCAL         R1, 152   # 0x302e
        SZ_GLOBAL_ST_16  R14, R0, R1, 0, 0   # 0x3032
        LD_LOCAL         R4, 96   # 0x3036
        LD_LOCAL         R3, 140   # 0x303a
        LD_LOCAL         R5, 144   # 0x303e
L3042:  C_CHWIDTH        R12, 1   # 0x3042
        SHLI             R0, R5, 16   # 0x3044
        SHRI             R1, R3, 16   # 0x3048
        C_OR             R1, R0   # 0x304c
        MOVI             R0, 65535   # 0x304e
        C_AND            R3, R0   # 0x3052
        C_CHWIDTH        R0, 1   # 0x3054
        SZ_GLOBAL_LD_U16 R12, R1, R3, 0, 0   # 0x3056
        AND              R0, R12, R7, R0   # 0x305a
        C_CHWIDTH        R0, 0   # 0x305e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3060
        BRA_PRED         4, L3132   # 0x3064
        C_CHWIDTH        R0, 1   # 0x3068
        CHWIDTH_MULTI    16388, 0   # 0x306a
        ST_LOCAL         R3, 148   # 0x306e
        ST_LOCAL         R1, 144   # 0x3072
        ST_LOCAL         R2, 140   # 0x3076
        LD_LOCAL         R14, 128   # 0x307a
        AND              R0, R12, R14, R0   # 0x307e
        CHWIDTH_MULTI    4097, 0   # 0x3082
        SHRI             R1, R12, 3   # 0x3086
        C_CHWIDTH        R1, 1   # 0x308a
        LD_LOCAL         R14, 132   # 0x308c
        AND              R1, R1, R14, R0   # 0x3090
        C_CHWIDTH        R1, 0   # 0x3094
        MULI             R1, R1, 17   # 0x3096
        C_MOV            R3, R1   # 0x309a
        C_CHWIDTH        R3, 1   # 0x309c
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x309e
        BRA_PRED         0, L3140   # 0x30a2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x30a6
        C_MOV            R4, R12   # 0x30aa
        BRA_PRED         0, L3188   # 0x30ac
        CHWIDTH_MULTI    264, 0   # 0x30b0
        ST_LOCAL         R9, 152   # 0x30b4
        ST_LOCAL         R6, 124   # 0x30b8
        MOVI             R0, 34   # 0x30bc
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x30c0
        MOVI             R6, 34   # 0x30c4
        MOV_P            R6, 0, R3, R0, R0   # 0x30c8
        LD_LOCAL         R9, 104   # 0x30cc
        LD_LOCAL         R8, 120   # 0x30d0
        SZ_GLOBAL_LD_U16 R5, R9, R8, 0, 2   # 0x30d4
        SZ_GLOBAL_LD_U16 R4, R9, R8, 0, 0   # 0x30d8
        LD_GLOBAL_IDX    R1, R9, R8, 0, 40   # 0x30dc
        LD_GLOBAL_IDX    R0, R9, R8, 0, 32   # 0x30e0
        LD_GLOBAL_IDX    R2, R9, R8, 0, 36   # 0x30e4
        SZ_GLOBAL_LD_U16 R3, R9, R8, 0, 96   # 0x30e8
        ST_GLOBAL        R3, R15, 32   # 0x30ec
        SHLI             R2, R2, 16   # 0x30f0
        SHRI             R3, R0, 16   # 0x30f4
        C_OR             R2, R3   # 0x30f8
        MOVI             R3, 65535   # 0x30fa
        C_AND            R3, R0   # 0x30fe
        CALL             R14, 127084   # 0x3100
        C_CHWIDTH        R0, 1   # 0x3104
        MOVI             R15, 2   # 0x3106
        LD_GLOBAL        R15, R15, 24   # 0x310a
        SRD              R3, 3   # 0x310e
        C_ADD            R15, R3   # 0x3110
        SZ_GLOBAL_LD_U16 R0, R9, R8, 0, 102   # 0x3112
        C_CHWIDTH        R0, 0   # 0x3116
        C_MOV            R4, R1   # 0x3118
        C_CHWIDTH        R4, 1   # 0x311a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x311c
        BRA_PRED         0, L3128   # 0x3120
        SZ_GLOBAL_ST_16  R4, R9, R8, 0, 102   # 0x3124
L3128:  LD_LOCAL         R6, 124   # 0x3128
        LD_LOCAL         R9, 152   # 0x312c
        C_BRA            L3188   # 0x3130
L3132:  C_CHWIDTH        R0, 1   # 0x3132
        C_CHWIDTH        R14, 0   # 0x3134
        LD_LOCAL         R14, 112   # 0x3136
        AND              R0, R12, R14, R0   # 0x313a
        C_BRA            L31e2   # 0x313e
L3140:  CHWIDTH_MULTI    264, 0   # 0x3140
        ST_LOCAL         R6, 124   # 0x3144
        LD_LOCAL         R1, 104   # 0x3148
        LD_LOCAL         R8, 120   # 0x314c
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x3150
        ADDI             R2, R8, 64   # 0x3154
        CALL             R14, 128364   # 0x3158
        C_CHWIDTH        R0, 1   # 0x315c
        MOVI             R15, 2   # 0x315e
        LD_GLOBAL        R15, R15, 24   # 0x3162
        SRD              R3, 3   # 0x3166
        C_ADD            R15, R3   # 0x3168
        LD_LOCAL         R3, 104   # 0x316a
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x316e
        C_CHWIDTH        R0, 0   # 0x3172
        C_MOV            R4, R1   # 0x3174
        C_CHWIDTH        R4, 1   # 0x3176
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3178
        BRA_PRED         0, L3184   # 0x317c
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x3180
L3184:  LD_LOCAL         R6, 124   # 0x3184
L3188:  CHWIDTH_MULTI    280, 0   # 0x3188
        LD_LOCAL         R5, 120   # 0x318c
        LD_LOCAL         R8, 104   # 0x3190
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x3194
        C_MOV            R1, R4   # 0x3198
        CALL             R14, 129638   # 0x319a
        C_CHWIDTH        R0, 1   # 0x319e
        MOVI             R15, 2   # 0x31a0
        LD_GLOBAL        R15, R15, 24   # 0x31a4
        SRD              R3, 3   # 0x31a8
        C_ADD            R15, R3   # 0x31aa
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x31ac
        LD_LOCAL         R14, 112   # 0x31b0
        AND              R0, R4, R14, R0   # 0x31b4
        LD_LOCAL         R14, 136   # 0x31b8
        C_CHWIDTH        R14, 1   # 0x31bc
        AND              R14, R12, R14, R0   # 0x31be
        OR               R14, R14, R0, R0   # 0x31c2
        LD_LOCAL         R7, 108   # 0x31c6
        OR               R14, R14, R7, R0   # 0x31ca
        LD_LOCAL         R1, 144   # 0x31ce
        LD_LOCAL         R2, 148   # 0x31d2
        SZ_GLOBAL_ST_16  R14, R1, R2, 0, 0   # 0x31d6
        LD_LOCAL         R4, 96   # 0x31da
        LD_LOCAL         R2, 140   # 0x31de
L31e2:  CHWIDTH_MULTI    4101, 0   # 0x31e2
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x31e6
        LD_LOCAL         R5, 116   # 0x31ea
        MOVI             R12, 65535   # 0x31ee
        BRA_PRED         4, L3220   # 0x31f2
        LD_GLOBAL_IDX    R1, R6, R5, 0, 0   # 0x31f6
        LD_GLOBAL_IDX    R0, R6, R5, 0, 4   # 0x31fa
        SHLI             R0, R0, 16   # 0x31fe
        SHRI             R2, R1, 16   # 0x3202
        C_OR             R0, R2   # 0x3206
        AND              R2, R1, R12, R0   # 0x3208
        LD_LOCAL         R1, 100   # 0x320c
        ADDI             R1, R1, -1   # 0x3210
        ST_LOCAL         R1, 100   # 0x3214
        C_MOV            R1, R9   # 0x3218
        C_MOV            R3, R13   # 0x321a
        C_MOV            R4, R6   # 0x321c
        C_BRA            L3246   # 0x321e
L3220:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x3220
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x3224
        SHLI             R1, R1, 16   # 0x3228
        SHRI             R2, R0, 16   # 0x322c
        C_OR             R1, R2   # 0x3230
        AND              R3, R0, R12, R0   # 0x3232
        ADDI             R4, R4, -1   # 0x3236
        ST_LOCAL         R4, 96   # 0x323a
        C_MOV            R0, R6   # 0x323e
        C_MOV            R2, R5   # 0x3240
L3242:  C_MOV            R4, R9   # 0x3242
        C_MOV            R5, R13   # 0x3244
L3246:  C_CHWIDTH        R14, 0   # 0x3246
        SHLI             R6, R10, 16   # 0x3248
        AND              R7, R6, R11, R0   # 0x324c
        ADD              R14, R6, R11, R0   # 0x3250
        C_OR             R6, R11   # 0x3254
        C_ANDN           R6, R14   # 0x3256
        C_OR             R6, R7   # 0x3258
        SHRI             R6, R6, 31   # 0x325a
        SHRI             R7, R10, 16   # 0x325e
        C_ADD            R6, R7   # 0x3262
        C_OR             R6, R14   # 0x3264
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x3266
        BRA_PRED         0, L2d9a   # 0x326a
        SHLI             R6, R4, 16   # 0x326e
        ADD              R7, R6, R5, R0   # 0x3272
        ST_GLOBAL_IDX    R7, R10, R11, 0, 0   # 0x3276
        OR               R14, R6, R5, R0   # 0x327a
        ANDN             R7, R14, R7, R0   # 0x327e
        C_AND            R6, R5   # 0x3282
        C_OR             R6, R7   # 0x3284
        SHRI             R6, R6, 31   # 0x3286
        SHRI             R7, R4, 16   # 0x328a
        C_ADD            R6, R7   # 0x328e
        ST_GLOBAL_IDX    R6, R10, R11, 0, 4   # 0x3290
        BRA              L2da2   # 0x3294
L3298:  C_CHWIDTH        R8, 0   # 0x3298
        C_MOV            R8, R6   # 0x329a
        C_MOV            R9, R7   # 0x329c
L329e:  CHWIDTH_MULTI    18432, 0   # 0x329e
        LD_GLOBAL_IDX    R1, R8, R9, 0, 0   # 0x32a2
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x32a6
        SHLI             R0, R0, 16   # 0x32aa
        SHRI             R2, R1, 16   # 0x32ae
        OR               R3, R0, R2, R0   # 0x32b2
        MOVI             R0, 65535   # 0x32b6
        AND              R4, R1, R0, R0   # 0x32ba
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x32be
        SHLI             R1, R1, 16   # 0x32c2
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x32c6
        SHRI             R5, R2, 16   # 0x32ca
        C_OR             R5, R1   # 0x32ce
        AND              R6, R2, R0, R0   # 0x32d0
        LD_GLOBAL_IDX    R7, R5, R6, 0, 8   # 0x32d4
        SZ_GLOBAL_LD_U16 R1, R5, R6, 0, 12   # 0x32d8
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x32dc
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x32e0
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x32e4
        ST_GLOBAL_IDX    R7, R3, R4, 0, 8   # 0x32e8
        AND              R7, R2, R0, R0   # 0x32ec
        ST_GLOBAL_IDX    R7, R5, R6, 0, 12   # 0x32f0
        ST_GLOBAL_IDX    R1, R5, R6, 0, 8   # 0x32f4
        LD_GLOBAL_IDX    R7, R5, R6, 0, 0   # 0x32f8
        SZ_GLOBAL_LD_U16 R14, R5, R6, 0, 4   # 0x32fc
        ST_GLOBAL_IDX    R14, R3, R4, 0, 4   # 0x3300
        ST_GLOBAL_IDX    R7, R3, R4, 0, 0   # 0x3304
        LD_LOCAL         R10, 188   # 0x3308
        C_MOV            R4, R10   # 0x330c
        C_CHWIDTH        R4, 1   # 0x330e
        C_MOV            R7, R10   # 0x3310
        C_CHWIDTH        R7, 1   # 0x3312
        C_MOV            R11, R10   # 0x3314
        C_CHWIDTH        R11, 1   # 0x3316
        CVT_SEXT         R3, R4, R0, R0   # 0x3318
        CHWIDTH_MULTI    144, 0   # 0x331c
        MOVI48           R4, 4294967295   # 0x3320
        SETP_LT_NP       P0, R0, R4, R3   # 0x3326
        MOVI             R3, 0   # 0x332a
        ST_GLOBAL_IDX    R3, R5, R6, 0, 4   # 0x332e
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x3332
        C_MOV            R13, R8   # 0x3336
        ST_LOCAL         R9, 160   # 0x3338
        BRA_PRED         4, L338a   # 0x333c
L3340:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x3340
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x3344
        SHLI             R4, R4, 16   # 0x3348
        SHRI             R7, R3, 16   # 0x334c
        C_OR             R4, R7   # 0x3350
        C_CHWIDTH        R7, 1   # 0x3352
        C_AND            R3, R0   # 0x3354
        SZ_GLOBAL_LD_U16 R7, R4, R3, 0, 2   # 0x3356
        C_CHWIDTH        R7, 0   # 0x335a
        SETP_EQ_NP       P0, R0, R7, R10   # 0x335c
        BRA_PRED         0, L33de   # 0x3360
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x3364
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3368
        SHRI             R7, R4, 16   # 0x336c
        SHLI             R14, R3, 16   # 0x3370
        OR               R8, R14, R7, R0   # 0x3374
        C_AND            R3, R0   # 0x3378
        C_OR             R3, R4   # 0x337a
        AND              R9, R4, R0, R0   # 0x337c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x3380
        BRA_PRED         4, L3340   # 0x3384
        C_BRA            L33d6   # 0x3388
L338a:  LD_LOCAL         R10, 192   # 0x338a
L338e:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x338e
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x3392
        SHLI             R4, R4, 16   # 0x3396
        SHRI             R7, R3, 16   # 0x339a
        C_OR             R4, R7   # 0x339e
        C_CHWIDTH        R7, 1   # 0x33a0
        C_AND            R3, R0   # 0x33a2
        SZ_GLOBAL_LD_U8  R7, R4, R3, 0, 0   # 0x33a4
        C_CHWIDTH        R7, 0   # 0x33a8
        SETP_EQ_NP       P0, R0, R7, R10   # 0x33aa
        BRA_PRED         0, L33de   # 0x33ae
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x33b2
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x33b6
        SHRI             R7, R4, 16   # 0x33ba
        SHLI             R14, R3, 16   # 0x33be
        OR               R8, R14, R7, R0   # 0x33c2
        C_AND            R3, R0   # 0x33c6
        C_OR             R3, R4   # 0x33c8
        AND              R9, R4, R0, R0   # 0x33ca
        SETP_NE_NPI      P0, R0, R3, 0   # 0x33ce
        BRA_PRED         0, L338e   # 0x33d2
L33d6:  MOVI             R8, 0   # 0x33d6
        MOVI             R9, 0   # 0x33da
L33de:  SHLI             R2, R2, 16   # 0x33de
        SHRI             R3, R1, 16   # 0x33e2
        SHLI             R4, R8, 16   # 0x33e6
        AND              R7, R4, R9, R0   # 0x33ea
        ADD              R14, R4, R9, R0   # 0x33ee
        C_OR             R4, R9   # 0x33f2
        C_ANDN           R4, R14   # 0x33f4
        C_OR             R4, R7   # 0x33f6
        SHRI             R4, R4, 31   # 0x33f8
        SHRI             R7, R8, 16   # 0x33fc
        C_ADD            R4, R7   # 0x3400
        C_OR             R4, R14   # 0x3402
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3404
        BRA_PRED         0, L342e   # 0x3408
        C_MOV            R7, R13   # 0x340c
        LD_LOCAL         R14, 160   # 0x340e
        LD_GLOBAL_IDX    R4, R7, R14, 0, 0   # 0x3412
        LD_GLOBAL_IDX    R7, R7, R14, 0, 4   # 0x3416
        SHLI             R7, R7, 16   # 0x341a
        SHRI             R14, R4, 16   # 0x341e
        OR               R8, R7, R14, R0   # 0x3422
        MOVI             R7, 65535   # 0x3426
        AND              R9, R4, R7, R0   # 0x342a
L342e:  C_CHWIDTH        R11, 0   # 0x342e
        OR               R10, R2, R3, R0   # 0x3430
        AND              R11, R1, R0, R0   # 0x3434
        SHLI             R0, R8, 16   # 0x3438
        AND              R1, R0, R9, R0   # 0x343c
        ADD              R2, R0, R9, R0   # 0x3440
        C_OR             R0, R9   # 0x3444
        C_ANDN           R0, R2   # 0x3446
        C_OR             R0, R1   # 0x3448
        SHRI             R0, R0, 31   # 0x344a
        SHRI             R1, R8, 16   # 0x344e
        C_ADD            R0, R1   # 0x3452
        C_OR             R0, R2   # 0x3454
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3456
        BRA_PRED         0, L34c6   # 0x345a
        C_CHWIDTH        R4, 1   # 0x345e
        C_MOV            R1, R13   # 0x3460
        LD_LOCAL         R2, 160   # 0x3462
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x3466
        LD_GLOBAL_IDX    R1, R1, R2, 0, 12   # 0x346a
        SHLI             R1, R1, 16   # 0x346e
        SHRI             R2, R0, 16   # 0x3472
        C_OR             R1, R2   # 0x3476
        MOVI             R12, 65535   # 0x3478
        C_AND            R0, R12   # 0x347c
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x347e
        LD_LOCAL         R2, 180   # 0x3482
L3486:  CHWIDTH_MULTI    20, 0   # 0x3486
        C_MOV            R1, R4   # 0x348a
        CALL             R14, 127645   # 0x348c
        MOVI             R15, 2   # 0x3490
        LD_GLOBAL        R15, R15, 24   # 0x3494
        SRD              R3, 3   # 0x3498
        C_ADD            R15, R3   # 0x349a
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x349c
        LD_GLOBAL_IDX    R2, R8, R9, 0, 0   # 0x34a0
        SHRI             R3, R2, 16   # 0x34a4
        SHLI             R7, R0, 16   # 0x34a8
        OR               R8, R7, R3, R0   # 0x34ac
        C_AND            R0, R12   # 0x34b0
        C_OR             R0, R2   # 0x34b2
        AND              R9, R2, R12, R0   # 0x34b4
        C_MOV            R2, R1   # 0x34b8
        C_CHWIDTH        R2, 1   # 0x34ba
        SETP_NE_NPI      P0, R0, R0, 0   # 0x34bc
        BRA_PRED         0, L3486   # 0x34c0
        C_BRA            L34ca   # 0x34c4
L34c6:  LD_LOCAL         R2, 180   # 0x34c6
L34ca:  C_CHWIDTH        R2, 0   # 0x34ca
        ST_LOCAL         R2, 180   # 0x34cc
        LD_LOCAL         R7, 160   # 0x34d0
        LD_GLOBAL_IDX    R1, R13, R7, 0, 0   # 0x34d4
        LD_GLOBAL_IDX    R0, R13, R7, 0, 4   # 0x34d8
        SHLI             R0, R0, 16   # 0x34dc
        SHRI             R2, R1, 16   # 0x34e0
        C_OR             R2, R0   # 0x34e4
        MOVI             R0, 65535   # 0x34e6
        C_AND            R1, R0   # 0x34ea
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x34ec
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x34f0
        ST_GLOBAL_IDX    R4, R5, R6, 0, 12   # 0x34f4
        ST_GLOBAL_IDX    R3, R5, R6, 0, 8   # 0x34f8
        SHRI             R3, R10, 16   # 0x34fc
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x3500
        SHLI             R3, R10, 16   # 0x3504
        C_OR             R3, R11   # 0x3508
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x350a
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x350e
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x3512
        ST_GLOBAL_IDX    R4, R5, R6, 0, 4   # 0x3516
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x351a
        SHRI             R3, R5, 16   # 0x351e
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x3522
        SHLI             R3, R5, 16   # 0x3526
        C_OR             R3, R6   # 0x352a
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x352c
        C_MOV            R1, R13   # 0x3530
        C_MOV            R13, R7   # 0x3532
        MOVI             R9, 1   # 0x3534
        C_BRA            L355c   # 0x3538
L353a:  ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x353a
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x353e
        C_SHLI           R9, 1   # 0x3542
        LD_LOCAL         R1, 104   # 0x3544
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3548
        LD_LOCAL         R3, 96   # 0x354c
        C_MOV            R1, R3   # 0x3550
        LD_LOCAL         R4, 100   # 0x3552
        C_MOV            R13, R4   # 0x3556
        BRA_PRED         4, L37be   # 0x3558
L355c:  MOVI             R5, 0   # 0x355c
        MOVI             R2, 0   # 0x3560
        MOVI             R4, 0   # 0x3564
        MOVI             R3, 0   # 0x3568
        ST_LOCAL         R3, 96   # 0x356c
        ST_LOCAL         R3, 100   # 0x3570
        ST_LOCAL         R9, 112   # 0x3574
        C_BRA            L358a   # 0x3578
L357a:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x357a
        LD_LOCAL         R9, 112   # 0x357e
        LD_LOCAL         R5, 108   # 0x3582
        BRA_PRED         0, L353a   # 0x3586
L358a:  ST_LOCAL         R5, 104   # 0x358a
        SETP_LT_NPI      P0, R0, R9, 1   # 0x358e
        BRA_PRED         0, L35ce   # 0x3592
        MOVI             R5, 0   # 0x3596
        C_MOV            R6, R1   # 0x359a
        C_MOV            R7, R13   # 0x359c
L359e:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x359e
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x35a2
        AND              R6, R14, R0, R0   # 0x35a6
        C_OR             R6, R7   # 0x35aa
        SETP_NE_NPI      P0, R0, R6, 0   # 0x35ac
        BRA_PRED         4, L35d8   # 0x35b0
        SHRI             R6, R7, 16   # 0x35b4
        SHLI             R14, R14, 16   # 0x35b8
        C_OR             R6, R14   # 0x35bc
        C_AND            R7, R0   # 0x35be
        C_ADDI           R5, 1   # 0x35c0
        SETP_EQ_NP       P0, R0, R9, R5   # 0x35c2
        BRA_PRED         4, L359e   # 0x35c6
        C_MOV            R8, R9   # 0x35ca
        C_BRA            L35e4   # 0x35cc
L35ce:  MOVI             R8, 0   # 0x35ce
        C_MOV            R6, R1   # 0x35d2
        C_MOV            R7, R13   # 0x35d4
        C_BRA            L35e4   # 0x35d6
L35d8:  MOVI             R6, 0   # 0x35d8
        ADDI             R8, R5, 1   # 0x35dc
        MOVI             R7, 0   # 0x35e0
L35e4:  LD_LOCAL         R5, 104   # 0x35e4
        C_ADDI           R5, 1   # 0x35e8
        ST_LOCAL         R5, 108   # 0x35ea
        C_MOV            R5, R1   # 0x35ee
        C_MOV            R14, R13   # 0x35f0
        C_MOV            R1, R6   # 0x35f2
        C_MOV            R13, R7   # 0x35f4
        C_BRA            L360a   # 0x35f6
L35f8:  ST_LOCAL         R6, 96   # 0x35f8
        ST_LOCAL         R7, 100   # 0x35fc
L3600:  C_MOV            R5, R11   # 0x3600
        C_MOV            R14, R10   # 0x3602
        C_MOV            R1, R12   # 0x3604
        C_MOV            R2, R6   # 0x3606
        C_MOV            R4, R7   # 0x3608
L360a:  SETP_LT_NP       P0, R0, R3, R8   # 0x360a
        BRA_PRED         0, L3640   # 0x360e
        SHLI             R6, R1, 16   # 0x3612
        AND              R7, R6, R13, R0   # 0x3616
        ADD              R10, R6, R13, R0   # 0x361a
        C_OR             R6, R13   # 0x361e
        C_ANDN           R6, R10   # 0x3620
        C_OR             R6, R7   # 0x3622
        SHRI             R6, R6, 31   # 0x3624
        SHRI             R7, R1, 16   # 0x3628
        C_ADD            R6, R7   # 0x362c
        C_OR             R6, R10   # 0x362e
        SETP_LT_NPI      P0, R0, R9, 1   # 0x3630
        BRA_PRED         0, L357a   # 0x3634
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x3638
        BRA_PRED         0, L357a   # 0x363c
L3640:  SETP_NE_NPI      P0, R0, R8, 0   # 0x3640
        BRA_PRED         4, L36f6   # 0x3644
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x3648
        BRA_PRED         0, L3720   # 0x364c
        SHLI             R6, R1, 16   # 0x3650
        AND              R7, R6, R13, R0   # 0x3654
        ADD              R10, R6, R13, R0   # 0x3658
        C_OR             R6, R13   # 0x365c
        C_ANDN           R6, R10   # 0x365e
        C_OR             R6, R7   # 0x3660
        SHRI             R6, R6, 31   # 0x3662
        SHRI             R7, R1, 16   # 0x3666
        C_ADD            R6, R7   # 0x366a
        C_OR             R6, R10   # 0x366c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x366e
        BRA_PRED         4, L3720   # 0x3672
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x3676
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x367a
        SHLI             R7, R7, 16   # 0x367e
        SHRI             R10, R6, 16   # 0x3682
        C_OR             R7, R10   # 0x3686
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x3688
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x368c
        C_AND            R6, R0   # 0x3690
        C_MOV            R3, R13   # 0x3692
        C_CHWIDTH        R13, 1   # 0x3694
        SZ_GLOBAL_LD_U8  R13, R7, R6, 0, 1   # 0x3696
        SZ_GLOBAL_ST_8   R13, R7, R6, 0, 0   # 0x369a
        SHLI             R11, R11, 16   # 0x369e
        SHRI             R12, R10, 16   # 0x36a2
        C_OR             R11, R12   # 0x36a6
        C_AND            R10, R0   # 0x36a8
        SZ_GLOBAL_LD_U8  R13, R11, R10, 0, 1   # 0x36aa
        SZ_GLOBAL_ST_8   R13, R11, R10, 0, 0   # 0x36ae
        SZ_GLOBAL_LD_U16 R13, R7, R6, 0, 2   # 0x36b2
        C_CHWIDTH        R7, 1   # 0x36b6
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x36b8
        CVT_SEXT         R6, R7, R0, R0   # 0x36bc
        C_CHWIDTH        R7, 0   # 0x36c0
        CVT_SEXT         R7, R13, R0, R0   # 0x36c2
        SETP_LT_NP       P0, R0, R6, R7   # 0x36c6
        BRA_PRED         4, L3744   # 0x36ca
        C_CHWIDTH        R13, 0   # 0x36ce
        LD_GLOBAL_IDX    R6, R1, R3, 0, 0   # 0x36d0
        LD_GLOBAL_IDX    R7, R1, R3, 0, 4   # 0x36d4
        SHLI             R7, R7, 16   # 0x36d8
        SHRI             R10, R6, 16   # 0x36dc
        OR               R12, R7, R10, R0   # 0x36e0
        AND              R13, R6, R0, R0   # 0x36e4
        ADDI             R9, R9, -1   # 0x36e8
        C_MOV            R11, R5   # 0x36ec
        C_MOV            R10, R14   # 0x36ee
        C_MOV            R6, R1   # 0x36f0
        C_MOV            R7, R3   # 0x36f2
        C_BRA            L376a   # 0x36f4
L36f6:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x36f6
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x36fa
        SHLI             R7, R7, 16   # 0x36fe
        SHRI             R8, R6, 16   # 0x3702
        OR               R12, R7, R8, R0   # 0x3706
        C_MOV            R7, R13   # 0x370a
        AND              R13, R6, R0, R0   # 0x370c
        MOVI             R8, 0   # 0x3710
        ADDI             R9, R9, -1   # 0x3714
        C_MOV            R11, R5   # 0x3718
        C_MOV            R10, R14   # 0x371a
        C_MOV            R6, R1   # 0x371c
        C_BRA            L376e   # 0x371e
L3720:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x3720
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x3724
        SHLI             R7, R7, 16   # 0x3728
        SHRI             R10, R6, 16   # 0x372c
        OR               R11, R7, R10, R0   # 0x3730
        AND              R10, R6, R0, R0   # 0x3734
        ADDI             R8, R8, -1   # 0x3738
        C_MOV            R12, R1   # 0x373c
        C_MOV            R6, R5   # 0x373e
        C_MOV            R7, R14   # 0x3740
        C_BRA            L376e   # 0x3742
L3744:  C_CHWIDTH        R13, 0   # 0x3744
        LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x3746
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x374a
        SHLI             R7, R7, 16   # 0x374e
        SHRI             R10, R6, 16   # 0x3752
        OR               R11, R7, R10, R0   # 0x3756
        AND              R10, R6, R0, R0   # 0x375a
        ADDI             R8, R8, -1   # 0x375e
        C_MOV            R12, R1   # 0x3762
        C_MOV            R13, R3   # 0x3764
        C_MOV            R6, R5   # 0x3766
        C_MOV            R7, R14   # 0x3768
L376a:  MOVI             R3, 0   # 0x376a
L376e:  SHLI             R5, R2, 16   # 0x376e
        AND              R14, R5, R4, R0   # 0x3772
        ADD              R1, R5, R4, R0   # 0x3776
        C_OR             R5, R4   # 0x377a
        C_ANDN           R5, R1   # 0x377c
        C_OR             R5, R14   # 0x377e
        SHRI             R5, R5, 31   # 0x3780
        SHRI             R14, R2, 16   # 0x3784
        C_ADD            R5, R14   # 0x3788
        C_OR             R1, R5   # 0x378a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x378c
        BRA_PRED         0, L35f8   # 0x3790
        SHLI             R1, R6, 16   # 0x3794
        ADD              R5, R1, R7, R0   # 0x3798
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x379c
        OR               R14, R1, R7, R0   # 0x37a0
        ANDN             R5, R14, R5, R0   # 0x37a4
        C_AND            R1, R7   # 0x37a8
        C_OR             R1, R5   # 0x37aa
        SHRI             R1, R1, 31   # 0x37ac
        SHRI             R5, R6, 16   # 0x37b0
        C_ADD            R1, R5   # 0x37b4
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x37b6
        BRA              L3600   # 0x37ba
L37be:  LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x37be
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x37c2
        MOVI             R5, 65535   # 0x37c6
        AND              R2, R1, R5, R0   # 0x37ca
        C_OR             R2, R0   # 0x37ce
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x37d0
        BRA_PRED         0, L3844   # 0x37d4
        SHRI             R2, R0, 16   # 0x37d8
        SHLI             R1, R1, 16   # 0x37dc
        OR               R6, R1, R2, R0   # 0x37e0
        AND              R8, R0, R5, R0   # 0x37e4
        LD_GLOBAL_IDX    R0, R3, R4, 0, 8   # 0x37e8
        LD_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x37ec
        C_CHWIDTH        R4, 1   # 0x37f0
        SHLI             R1, R1, 16   # 0x37f2
        SHRI             R2, R0, 16   # 0x37f6
        C_OR             R1, R2   # 0x37fa
        C_AND            R0, R5   # 0x37fc
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x37fe
        LD_LOCAL         R2, 180   # 0x3802
L3806:  CHWIDTH_MULTI    20, 0   # 0x3806
        C_MOV            R1, R4   # 0x380a
        CALL             R14, 127197   # 0x380c
        MOVI             R15, 2   # 0x3810
        LD_GLOBAL        R15, R15, 24   # 0x3814
        SRD              R3, 3   # 0x3818
        C_ADD            R15, R3   # 0x381a
        LD_GLOBAL_IDX    R0, R6, R8, 0, 4   # 0x381c
        LD_GLOBAL_IDX    R2, R6, R8, 0, 0   # 0x3820
        SHRI             R3, R2, 16   # 0x3824
        SHLI             R6, R0, 16   # 0x3828
        C_OR             R6, R3   # 0x382c
        C_AND            R0, R5   # 0x382e
        C_OR             R0, R2   # 0x3830
        AND              R8, R2, R5, R0   # 0x3832
        C_MOV            R2, R1   # 0x3836
        C_CHWIDTH        R2, 1   # 0x3838
        SETP_NE_NPI      P0, R0, R0, 0   # 0x383a
        BRA_PRED         0, L3806   # 0x383e
        C_BRA            L3848   # 0x3842
L3844:  LD_LOCAL         R2, 180   # 0x3844
L3848:  C_CHWIDTH        R2, 0   # 0x3848
        LD_LOCAL         R14, 184   # 0x384a
        C_MOV            R1, R2   # 0x384e
        LD_LOCAL         R13, 216   # 0x3850
        LD_LOCAL         R12, 212   # 0x3854
        LD_LOCAL         R11, 208   # 0x3858
        LD_LOCAL         R10, 204   # 0x385c
        LD_LOCAL         R9, 200   # 0x3860
        LD_LOCAL         R8, 196   # 0x3864
        C_RET            224   # 0x3868
        MOVI             R15, 2   # 0x386a
        LD_GLOBAL        R15, R15, 24   # 0x386e
        SRD              R14, 3   # 0x3872
        C_ADD            R15, R14   # 0x3874
        MOVI             R0, 2   # 0x3876
        LD_GLOBAL        R1, R0, 44   # 0x387a
        ST_LOCAL         R1, 228   # 0x387e
        LD_GLOBAL        R1, R0, 40   # 0x3882
        ST_LOCAL         R1, 224   # 0x3886
        LD_GLOBAL        R1, R0, 48   # 0x388a
        LD_GLOBAL        R8, R0, 32   # 0x388e
        LD_GLOBAL        R0, R0, 36   # 0x3892
        MOVI             R2, 102   # 0x3896
        C_CHWIDTH        R2, 1   # 0x389a
        MOVI             R3, 36   # 0x389c
        C_ADDI           R3, 4   # 0x38a0
        MOVI             R10, 36   # 0x38a2
        SZ_GLOBAL_ST_16  R2, R15, R3, 0, 0   # 0x38a6
        C_CHWIDTH        R2, 0   # 0x38aa
        MOVI             R2, 2000   # 0x38ac
        SRD              R11, 0   # 0x38b0
        MADLO            R3, R11, R2, R0   # 0x38b2
        ADDI             R2, R3, 1332   # 0x38b6
        SHLI             R0, R8, 16   # 0x38ba
        ADD              R4, R0, R2, R0   # 0x38be
        OR               R5, R0, R2, R0   # 0x38c2
        C_ANDN           R5, R4   # 0x38c6
        C_AND            R2, R0   # 0x38c8
        OR               R9, R2, R5, R0   # 0x38ca
        ADD              R5, R0, R3, R0   # 0x38ce
        OR               R6, R0, R3, R0   # 0x38d2
        C_ANDN           R6, R5   # 0x38d6
        AND              R7, R0, R3, R0   # 0x38d8
        C_OR             R6, R7   # 0x38dc
        ADDI             R7, R10, 2   # 0x38de
        MOVI             R2, 0   # 0x38e2
        C_MOV            R14, R2   # 0x38e6
        ST_LOCAL         R14, 232   # 0x38e8
        C_MOV            R2, R14   # 0x38ec
        C_CHWIDTH        R2, 1   # 0x38ee
        SZ_GLOBAL_ST_16  R2, R15, R7, 0, 0   # 0x38f0
        C_CHWIDTH        R2, 0   # 0x38f4
        MOVI             R7, 7   # 0x38f6
        ST_GLOBAL        R7, R15, 84   # 0x38fa
        ST_GLOBAL        R1, R15, 80   # 0x38fe
        ST_GLOBAL        R5, R15, 52   # 0x3902
        ST_GLOBAL        R5, R15, 44   # 0x3906
        ST_GLOBAL        R4, R15, 68   # 0x390a
        ADDI             R2, R3, 666   # 0x390e
        ADD              R1, R0, R2, R0   # 0x3912
        OR               R4, R0, R2, R0   # 0x3916
        C_MOV            R7, R2   # 0x391a
        ST_LOCAL         R7, 236   # 0x391c
        C_ANDN           R4, R1   # 0x3920
        ST_GLOBAL        R1, R15, 60   # 0x3922
        SHRI             R1, R6, 31   # 0x3926
        C_MOV            R2, R8   # 0x392a
        ST_LOCAL         R2, 240   # 0x392c
        SHRI             R5, R2, 16   # 0x3930
        C_ADD            R1, R5   # 0x3934
        ST_GLOBAL        R1, R15, 56   # 0x3936
        ST_GLOBAL        R1, R15, 48   # 0x393a
        SHRI             R1, R9, 31   # 0x393e
        C_ADD            R1, R5   # 0x3942
        ST_GLOBAL        R1, R15, 72   # 0x3944
        C_AND            R0, R7   # 0x3948
        C_OR             R0, R4   # 0x394a
        SHRI             R0, R0, 31   # 0x394c
        C_ADD            R0, R5   # 0x3950
        ST_GLOBAL        R0, R15, 64   # 0x3952
        C_MOV            R4, R11   # 0x3956
        ST_LOCAL         R4, 220   # 0x3958
        SZ_GLOBAL_ST_16  R4, R15, R10, 0, 0   # 0x395c
        MOVI             R0, 666   # 0x3960
        ST_GLOBAL        R0, R15, 76   # 0x3964
        MOVI             R1, 666   # 0x3968
        CALL             R14, 123720   # 0x396c
        MOVI             R15, 2   # 0x3970
        LD_GLOBAL        R15, R15, 24   # 0x3974
        SRD              R3, 3   # 0x3978
        C_ADD            R15, R3   # 0x397a
        SHLI             R0, R1, 16   # 0x397c
        ADD              R3, R0, R2, R0   # 0x3980
        OR               R4, R0, R2, R0   # 0x3984
        C_ANDN           R4, R3   # 0x3988
        ST_GLOBAL        R3, R15, 92   # 0x398a
        C_AND            R0, R2   # 0x398e
        C_OR             R0, R4   # 0x3990
        SHRI             R0, R0, 31   # 0x3992
        SHRI             R1, R1, 16   # 0x3996
        C_ADD            R0, R1   # 0x399a
        ST_GLOBAL        R0, R15, 96   # 0x399c
        LD_LOCAL         R0, 220   # 0x39a0
        SHLI             R0, R0, 16   # 0x39a4
        SRAI             R4, R0, 16   # 0x39a8
        MOVI             R0, 36   # 0x39ac
        ADDI             R6, R0, 64   # 0x39b0
        MOVI             R1, 666   # 0x39b4
        LD_LOCAL         R2, 240   # 0x39b8
        LD_LOCAL         R3, 236   # 0x39bc
        C_MOV            R5, R15   # 0x39c0
        CALL             R14, 124810   # 0x39c2
        MOVI             R15, 2   # 0x39c6
        LD_GLOBAL        R15, R15, 24   # 0x39ca
        SRD              R3, 3   # 0x39ce
        C_ADD            R15, R3   # 0x39d0
        MOVI             R0, 36   # 0x39d2
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x39d6
        MOVI             R0, 65535   # 0x39da
        LD_GLOBAL        R1, R15, 68   # 0x39de
        AND              R4, R1, R0, R0   # 0x39e2
        SHRI             R0, R1, 16   # 0x39e6
        LD_GLOBAL        R1, R15, 72   # 0x39ea
        SHLI             R1, R1, 16   # 0x39ee
        OR               R3, R1, R0, R0   # 0x39f2
        LD_GLOBAL        R1, R15, 76   # 0x39f6
        CALL             R14, 125132   # 0x39fa
        MOVI             R15, 2   # 0x39fe
        LD_GLOBAL        R15, R15, 24   # 0x3a02
        SRD              R3, 3   # 0x3a06
        C_ADD            R15, R3   # 0x3a08
        LD_LOCAL         R11, 232   # 0x3a0a
        MOVI             R0, 0   # 0x3a0e
        ST_GLOBAL        R0, R15, 136   # 0x3a12
        ST_GLOBAL        R0, R15, 132   # 0x3a16
        LD_GLOBAL        R0, R15, 80   # 0x3a1a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3a1e
        C_MOV            R12, R11   # 0x3a22
        C_CHWIDTH        R12, 1   # 0x3a24
        C_MOV            R13, R11   # 0x3a26
        C_CHWIDTH        R13, 1   # 0x3a28
        C_MOV            R14, R11   # 0x3a2a
        CHWIDTH_MULTI    18432, 1   # 0x3a2c
        BRA_PRED         0, L3b6a   # 0x3a30
        CHWIDTH_MULTI    30720, 0   # 0x3a34
        MOVI             R8, 1   # 0x3a38
        C_MOV            R1, R15   # 0x3a3c
        MOVI             R2, 36   # 0x3a3e
        MOVI             R3, 1   # 0x3a42
        CALL             R14, 128837   # 0x3a46
        MOVI             R15, 2   # 0x3a4a
        LD_GLOBAL        R15, R15, 24   # 0x3a4e
        SRD              R3, 3   # 0x3a52
        C_ADD            R15, R3   # 0x3a54
        MOVI             R10, 36   # 0x3a56
        ADDI             R9, R10, 96   # 0x3a5a
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a5e
        CALL             R14, 128514   # 0x3a62
        MOVI             R15, 2   # 0x3a66
        LD_GLOBAL        R15, R15, 24   # 0x3a6a
        SRD              R3, 3   # 0x3a6e
        C_ADD            R15, R3   # 0x3a70
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3a72
        C_MOV            R1, R15   # 0x3a76
        MOVI             R2, 36   # 0x3a78
        MOVI             R3, 65535   # 0x3a7c
        CALL             R14, 128808   # 0x3a80
        MOVI             R15, 2   # 0x3a84
        LD_GLOBAL        R15, R15, 24   # 0x3a88
        SRD              R3, 3   # 0x3a8c
        C_ADD            R15, R3   # 0x3a8e
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a90
        CALL             R14, 128489   # 0x3a94
        MOVI             R15, 2   # 0x3a98
        LD_GLOBAL        R15, R15, 24   # 0x3a9c
        SRD              R3, 3   # 0x3aa0
        C_ADD            R15, R3   # 0x3aa2
        ADDI             R0, R10, 98   # 0x3aa4
        C_MOV            R13, R1   # 0x3aa8
        C_CHWIDTH        R13, 1   # 0x3aaa
        SZ_GLOBAL_ST_16  R13, R15, R0, 0, 0   # 0x3aac
        SZ_GLOBAL_ST_16  R13, R15, R9, 0, 0   # 0x3ab0
        C_CHWIDTH        R13, 0   # 0x3ab4
        LD_GLOBAL        R0, R15, 80   # 0x3ab6
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x3aba
        C_MOV            R14, R13   # 0x3abe
        BRA_PRED         0, L3b52   # 0x3ac0
        MOVI             R0, 36   # 0x3ac4
        ADDI             R9, R0, 96   # 0x3ac8
L3acc:  C_CHWIDTH        R14, 0   # 0x3acc
        C_MOV            R1, R15   # 0x3ace
        MOVI             R2, 36   # 0x3ad0
        MOVI             R3, 1   # 0x3ad4
        CALL             R14, 128764   # 0x3ad8
        MOVI             R15, 2   # 0x3adc
        LD_GLOBAL        R15, R15, 24   # 0x3ae0
        SRD              R3, 3   # 0x3ae4
        C_ADD            R15, R3   # 0x3ae6
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3ae8
        CALL             R14, 128445   # 0x3aec
        MOVI             R15, 2   # 0x3af0
        LD_GLOBAL        R15, R15, 24   # 0x3af4
        SRD              R3, 3   # 0x3af8
        C_ADD            R15, R3   # 0x3afa
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3afc
        C_MOV            R1, R15   # 0x3b00
        MOVI             R2, 36   # 0x3b02
        MOVI             R3, 65535   # 0x3b06
        CALL             R14, 128739   # 0x3b0a
        MOVI             R15, 2   # 0x3b0e
        LD_GLOBAL        R15, R15, 24   # 0x3b12
        SRD              R3, 3   # 0x3b16
        C_ADD            R15, R3   # 0x3b18
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3b1a
        CALL             R14, 128420   # 0x3b1e
        MOVI             R15, 2   # 0x3b22
        LD_GLOBAL        R15, R15, 24   # 0x3b26
        SRD              R3, 3   # 0x3b2a
        C_ADD            R15, R3   # 0x3b2c
        C_MOV            R14, R1   # 0x3b2e
        C_CHWIDTH        R14, 1   # 0x3b30
        SZ_GLOBAL_ST_16  R14, R15, R9, 0, 0   # 0x3b32
        C_ADDI           R8, 1   # 0x3b36
        LD_GLOBAL        R0, R15, 80   # 0x3b38
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x3b3c
        BRA_PRED         0, L3acc   # 0x3b40
        C_CHWIDTH        R13, 1   # 0x3b44
        MOVI             R0, 36   # 0x3b46
        ADDI             R0, R0, 98   # 0x3b4a
        SZ_GLOBAL_LD_U16 R13, R15, R0, 0, 0   # 0x3b4e
L3b52:  CHWIDTH_MULTI    30720, 1   # 0x3b52
        MOVI             R0, 36   # 0x3b56
        ADDI             R1, R0, 102   # 0x3b5a
        SZ_GLOBAL_LD_U16 R11, R15, R1, 0, 0   # 0x3b5e
        ADDI             R0, R0, 100   # 0x3b62
        SZ_GLOBAL_LD_U16 R12, R15, R0, 0, 0   # 0x3b66
L3b6a:  LD_LOCAL         R1, 220   # 0x3b6a
        C_SHLI           R1, 3   # 0x3b6e
        LD_LOCAL         R0, 228   # 0x3b70
        C_ADD            R0, R1   # 0x3b74
        LD_LOCAL         R2, 224   # 0x3b76
        SZ_GLOBAL_ST_16  R14, R2, R0, 0, 0   # 0x3b7a
        ADDI             R1, R0, 2   # 0x3b7e
        SZ_GLOBAL_ST_16  R13, R2, R1, 0, 0   # 0x3b82
        ADDI             R1, R0, 4   # 0x3b86
        SZ_GLOBAL_ST_16  R12, R2, R1, 0, 0   # 0x3b8a
        C_ADDI           R0, 6   # 0x3b8e
        SZ_GLOBAL_ST_16  R11, R2, R0, 0, 0   # 0x3b90
        C_EXIT           0   # 0x3b94

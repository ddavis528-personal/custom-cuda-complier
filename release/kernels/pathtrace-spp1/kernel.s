# pathtrace-spp1: test/pathtrace/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x0.
        MOVI             R15, 2   # 0x0000
        LD_GLOBAL        R15, R15, 24   # 0x0004
        SRD              R14, 3   # 0x0008
        C_ADD            R15, R14   # 0x000a
        SRD              R9, 0   # 0x000c
        MOVI             R2, 2   # 0x000e
        LD_GLOBAL        R11, R2, 48   # 0x0012
        C_LD_GLOBAL      R0, R2   # 0x0016
        ST_LOCAL         R0, 172   # 0x0018
        LD_GLOBAL        R0, R2, 56   # 0x001c
        ST_LOCAL         R0, 184   # 0x0020
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0024
        BRA_PRED         0, L3c38   # 0x0028
        CVT_F32_S32      R0, R11, R0, R0   # 0x002c
        ST_LOCAL         R0, 152   # 0x0030
        LD_GLOBAL        R0, R2, 52   # 0x0034
        MUL_LO           R3, R0, R11, R0   # 0x0038
        ST_LOCAL         R3, 164   # 0x003c
        CVT_F32_S32      R0, R0, R0, R0   # 0x0040
        ST_LOCAL         R0, 156   # 0x0044
        MOVI             R5, 1   # 0x0048
        MOVI48           R6, 8388608   # 0x004c
        MOVI             R3, 0   # 0x0052
        MOVI             R0, 0   # 0x0056
        ST_LOCAL         R0, 40   # 0x005a
        ST_LOCAL         R9, 188   # 0x005e
        ST_LOCAL         R11, 176   # 0x0062
        C_BRA            L007e   # 0x0066
L0068:  LD_LOCAL         R3, 180   # 0x0068
        C_ADDI           R3, 1   # 0x006c
        LD_LOCAL         R0, 184   # 0x006e
        SETP_EQ_NP       P0, R0, R3, R0   # 0x0072
        LD_LOCAL         R9, 188   # 0x0076
        BRA_PRED         0, L3c40   # 0x007a
L007e:  LD_LOCAL         R0, 164   # 0x007e
        SETP_LE_NP       P0, R0, R0, R9   # 0x0082
        ST_LOCAL         R3, 180   # 0x0086
        BRA_PRED         0, L0068   # 0x008a
        MOVI             R0, 6271   # 0x008e
        MUL_LO           R0, R3, R0, R0   # 0x0092
        C_ADDI           R0, 1   # 0x0096
        ST_LOCAL         R0, 168   # 0x0098
        C_BRA            L00ee   # 0x009c
L009e:  MOVI             R2, 2   # 0x009e
        LD_GLOBAL        R0, R2, 36   # 0x00a2
        MOVI             R1, 12   # 0x00a6
        LD_LOCAL         R9, 160   # 0x00aa
        MAD_ACC          R0, R9, R1   # 0x00ae
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x00b0
        C_FADD           R5, R1   # 0x00b4
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x00b6
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x00ba
        C_FADD           R4, R1   # 0x00be
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x00c0
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x00c4
        C_FADD           R3, R1   # 0x00c8
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x00ca
        LD_LOCAL         R0, 172   # 0x00ce
        C_ADD            R9, R0   # 0x00d2
        LD_LOCAL         R0, 164   # 0x00d4
        SETP_LT_NP       P0, R0, R9, R0   # 0x00d8
        LD_LOCAL         R11, 176   # 0x00dc
        MOVI             R5, 1   # 0x00e0
        MOVI48           R6, 8388608   # 0x00e4
        BRA_PRED         4, L0068   # 0x00ea
L00ee:  SRAI             R0, R11, 31   # 0x00ee
        XOR              R1, R11, R0, R0   # 0x00f2
        SUB              R0, R1, R0, R0   # 0x00f6
        SRAI             R1, R9, 31   # 0x00fa
        XOR              R2, R9, R1, R0   # 0x00fe
        SUB              R1, R2, R1, R0   # 0x0102
        RCP_U32          R2, R0, R0, R0   # 0x0106
        MUL_LO           R3, R2, R0, R0   # 0x010a
        C_NEG            R3, R3   # 0x010e
        MUL_HI_U         R3, R2, R3, R0   # 0x0110
        C_ADD            R2, R3   # 0x0114
        MUL_HI_U         R4, R1, R2, R0   # 0x0116
        MUL_LO           R2, R4, R0, R0   # 0x011a
        C_SUB            R1, R2   # 0x011e
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x0120
        ADDI             R2, R4, 1   # 0x0124
        MOV_P            R4, 0, R2, R0, R0   # 0x0128
        SUB              R2, R1, R0, R0   # 0x012c
        MOV_P            R1, 0, R2, R0, R0   # 0x0130
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x0134
        ADDI             R0, R4, 1   # 0x0138
        MOV_P            R4, 0, R0, R0, R0   # 0x013c
        XOR              R0, R9, R11, R0   # 0x0140
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0144
        C_NEG            R0, R4   # 0x0148
        MOV_P            R4, 0, R0, R0, R0   # 0x014a
        MOVI             R0, 9781   # 0x014e
        LD_LOCAL         R1, 168   # 0x0152
        MADLO            R0, R9, R0, R1   # 0x0156
        SHRI             R1, R0, 16   # 0x015a
        C_XOR            R0, R1   # 0x015e
        XORI             R0, R0, 61   # 0x0160
        MULI             R0, R0, 9   # 0x0164
        C_MOV            R1, R0   # 0x0168
        C_SHRI           R1, 4   # 0x016a
        XOR              R0, R1, R0, R0   # 0x016c
        MOVI48           R1, 668265261   # 0x0170
        C_MUL_LO         R0, R1   # 0x0176
        C_MOV            R1, R0   # 0x0178
        C_SHRI           R1, 15   # 0x017a
        XOR              R0, R1, R0, R0   # 0x017c
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0180
        MOVI             R1, 1   # 0x0184
        MOV_P            R1, 0, R0, R0, R0   # 0x0188
        LD_LOCAL         R3, 156   # 0x018c
        FABS_F0          R0, R3, R0, R0   # 0x0190
        MOVI48           R8, 1266679808   # 0x0194
        C_FMUL           R0, R8   # 0x019a
        MOVI48           R2, 2147483647   # 0x019c
        C_AND            R3, R2   # 0x01a2
        ST_LOCAL         R3, 12   # 0x01a4
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x01a8
        ST_PRED_LOCAL    1, 192   # 0x01ac
        MOV_P            R3, 0, R0, R0, R0   # 0x01b0
        ST_LOCAL         R3, 32   # 0x01b4
        MOVI48           R0, 8388607   # 0x01b8
        AND              R0, R3, R0, R0   # 0x01be
        MOVI48           R14, 1065353216   # 0x01c2
        OR               R13, R0, R14, R0   # 0x01c8
        RCP_F32          R0, R13, R0, R0   # 0x01cc
        FNEG_F0          R7, R13, R0, R0   # 0x01d0
        MOVI48           R5, 1065353216   # 0x01d4
        FFMA_F0          R2, R7, R0, R5   # 0x01da
        FFMA_ACC_F0      R0, R0, R2   # 0x01de
        C_MOV            R2, R1   # 0x01e0
        C_SHLI           R2, 13   # 0x01e2
        XOR              R1, R2, R1, R0   # 0x01e4
        FFMA_F0          R2, R7, R0, R5   # 0x01e8
        FFMA_ACC_F0      R0, R0, R2   # 0x01ec
        SHRI             R2, R1, 17   # 0x01ee
        XOR              R1, R2, R1, R0   # 0x01f2
        C_MOV            R2, R1   # 0x01f6
        C_SHLI           R2, 5   # 0x01f8
        C_XOR            R2, R1   # 0x01fa
        C_MOV            R1, R2   # 0x01fc
        C_SHLI           R1, 13   # 0x01fe
        C_XOR            R1, R2   # 0x0200
        SHRI             R5, R1, 17   # 0x0202
        XOR              R1, R5, R1, R0   # 0x0206
        C_MOV            R5, R1   # 0x020a
        C_SHLI           R5, 5   # 0x020c
        XOR              R1, R5, R1, R0   # 0x020e
        ST_LOCAL         R1, 96   # 0x0212
        C_SHRI           R1, 8   # 0x0216
        CVT_F32_U32      R3, R1, R0, R0   # 0x0218
        MOVI48           R1, 864026624   # 0x021c
        C_FMUL           R3, R1   # 0x0222
        CVT_F32_S32      R1, R4, R0, R0   # 0x0224
        C_FADD           R3, R1   # 0x0228
        ST_LOCAL         R3, 24   # 0x022a
        FABS_F0          R1, R3, R0, R0   # 0x022e
        C_FMUL           R1, R8   # 0x0232
        MOVI48           R10, 2147483647   # 0x0234
        AND              R12, R3, R10, R0   # 0x023a
        ST_LOCAL         R12, 20   # 0x023e
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x0242
        ST_PRED_LOCAL    1, 204   # 0x0246
        MOV_P            R12, 0, R1, R0, R0   # 0x024a
        ST_LOCAL         R12, 44   # 0x024e
        MOVI48           R3, 8388607   # 0x0252
        AND              R1, R12, R3, R0   # 0x0258
        MOVI48           R6, 8388608   # 0x025c
        OR               R12, R1, R14, R0   # 0x0262
        C_MOV            R1, R12   # 0x0266
        C_FMUL           R1, R0   # 0x0268
        FFMA_F0          R5, R7, R1, R12   # 0x026a
        FFMA_ACC_F0      R1, R5, R0   # 0x026e
        LD_LOCAL         R5, 152   # 0x0270
        FABS_F0          R0, R5, R0, R0   # 0x0274
        C_FMUL           R0, R8   # 0x0278
        AND              R8, R5, R10, R0   # 0x027a
        ST_LOCAL         R8, 16   # 0x027e
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x0282
        ST_PRED_LOCAL    1, 196   # 0x0286
        MOV_P            R8, 0, R0, R0, R0   # 0x028a
        ST_LOCAL         R8, 36   # 0x028e
        AND              R0, R8, R3, R0   # 0x0292
        OR               R6, R0, R14, R0   # 0x0296
        RCP_F32          R5, R6, R0, R0   # 0x029a
        FNEG_F0          R8, R6, R0, R0   # 0x029e
        MOVI48           R0, 1065353216   # 0x02a2
        FFMA_F0          R10, R8, R5, R0   # 0x02a8
        FFMA_ACC_F0      R5, R5, R10   # 0x02ac
        FFMA_F0          R10, R8, R5, R0   # 0x02ae
        MOVI48           R0, 1266679808   # 0x02b2
        FFMA_F0          R14, R5, R10, R5   # 0x02b8
        C_SHRI           R2, 8   # 0x02bc
        CVT_F32_U32      R5, R2, R0, R0   # 0x02be
        MOVI48           R2, 864026624   # 0x02c2
        C_FMUL           R5, R2   # 0x02c8
        MUL_LO           R2, R4, R11, R0   # 0x02ca
        ST_LOCAL         R9, 160   # 0x02ce
        SUB              R2, R9, R2, R0   # 0x02d2
        CVT_F32_S32      R2, R2, R0, R0   # 0x02d6
        C_FADD           R5, R2   # 0x02da
        FABS_F0          R2, R5, R0, R0   # 0x02dc
        C_FMUL           R2, R0   # 0x02e0
        MOVI48           R0, 2147483647   # 0x02e2
        AND              R11, R5, R0, R0   # 0x02e8
        ST_LOCAL         R11, 28   # 0x02ec
        MOVI48           R0, 8388608   # 0x02f0
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x02f6
        ST_PRED_LOCAL    1, 200   # 0x02fa
        MOV_P            R11, 0, R2, R0, R0   # 0x02fe
        AND              R2, R11, R3, R0   # 0x0302
        MOVI48           R0, 1065353216   # 0x0306
        OR               R0, R2, R0, R0   # 0x030c
        C_MOV            R2, R0   # 0x0310
        C_FMUL           R2, R14   # 0x0312
        FFMA_F0          R4, R8, R2, R0   # 0x0314
        C_MOV            R9, R0   # 0x0318
        ST_LOCAL         R9, 48   # 0x031a
        FFMA_F0          R14, R4, R14, R2   # 0x031e
        ADDI             R4, R1, -1   # 0x0322
        FSUB             R0, R1, R4, R0   # 0x0326
        MOVI48           R2, 1056964608   # 0x032a
        C_FMUL           R0, R2   # 0x0330
        FFMA_F0          R2, R7, R1, R12   # 0x0332
        FFMA_F0          R0, R13, R0, R2   # 0x0336
        ANDI             R3, R1, 1   # 0x033a
        SETP_NE_NPI      P2, R0, R3, 0   # 0x033e
        C_MOV            R3, R1   # 0x0342
        MOV_P            R3, 2, R4, R0, R0   # 0x0344
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0348
        C_MOV            R10, R1   # 0x034c
        MOV_P            R10, 1, R3, R0, R0   # 0x034e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0352
        MOV_P            R10, 1, R4, R0, R0   # 0x0356
        ADDI             R0, R14, -1   # 0x035a
        FSUB             R4, R14, R0, R0   # 0x035e
        MOVI48           R3, 1056964608   # 0x0362
        C_FMUL           R4, R3   # 0x0368
        MOVI48           R13, 1056964608   # 0x036a
        FFMA_F0          R3, R8, R14, R9   # 0x0370
        FFMA_F0          R4, R6, R4, R3   # 0x0374
        ANDI             R6, R14, 1   # 0x0378
        SETP_NE_NPI      P1, R0, R6, 0   # 0x037c
        C_MOV            R6, R14   # 0x0380
        MOV_P            R6, 1, R0, R0, R0   # 0x0382
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x0386
        C_MOV            R9, R14   # 0x038a
        MOV_P            R9, 0, R6, R0, R0   # 0x038c
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x0390
        MOV_P            R9, 0, R0, R0, R0   # 0x0394
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x0398
        C_MOV            R0, R1   # 0x039c
        MOV_P            R0, 0, R10, R0, R0   # 0x039e
        ADDI             R4, R1, 1   # 0x03a2
        FSUB             R1, R4, R1, R0   # 0x03a6
        C_MOV            R6, R0   # 0x03aa
        MOV_P            R6, 2, R4, R0, R0   # 0x03ac
        C_FMUL           R1, R13   # 0x03b0
        FFMA_F0          R1, R7, R1, R2   # 0x03b2
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x03b6
        C_MOV            R10, R0   # 0x03ba
        MOV_P            R10, 0, R6, R0, R0   # 0x03bc
        MOVI             R6, 0   # 0x03c0
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x03c4
        MOV_P            R10, 0, R4, R0, R0   # 0x03c8
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x03cc
        C_MOV            R1, R14   # 0x03d0
        MOV_P            R1, 0, R9, R0, R0   # 0x03d2
        ADDI             R4, R14, 1   # 0x03d6
        FSUB             R6, R4, R14, R0   # 0x03da
        C_MOV            R9, R1   # 0x03de
        MOV_P            R9, 1, R4, R0, R0   # 0x03e0
        C_FMUL           R6, R13   # 0x03e4
        FFMA_F0          R6, R8, R6, R3   # 0x03e6
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x03ea
        C_MOV            R14, R1   # 0x03ee
        MOV_P            R14, 0, R9, R0, R0   # 0x03f0
        MOVI             R9, 0   # 0x03f4
        SETP_LT_F_NP     P0, R0, R9, R6   # 0x03f8
        MOV_P            R14, 0, R4, R0, R0   # 0x03fc
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x0400
        MOV_P            R0, 0, R10, R0, R0   # 0x0404
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x0408
        MOVI             R13, 0   # 0x040c
        MOV_P            R1, 0, R14, R0, R0   # 0x0410
        LD_LOCAL         R2, 32   # 0x0414
        SHRI             R2, R2, 23   # 0x0418
        MOVI             R3, 0   # 0x041c
        MOVI             R9, 24   # 0x0420
        LD_PRED_LOCAL    1, 192   # 0x0424
        MOV_P            R3, 0, R9, R0, R0   # 0x0428
        SUB              R2, R3, R2, R0   # 0x042c
        LD_LOCAL         R3, 44   # 0x0430
        SHRI             R3, R3, 23   # 0x0434
        MOVI             R4, 0   # 0x0438
        LD_PRED_LOCAL    1, 204   # 0x043c
        MOV_P            R4, 0, R9, R0, R0   # 0x0440
        C_SUB            R3, R4   # 0x0444
        ADD              R2, R3, R2, R0   # 0x0446
        SHRI             R3, R0, 23   # 0x044a
        ADD              R2, R3, R2, R0   # 0x044e
        FFMA_F0          R3, R7, R0, R12   # 0x0452
        MOVI             R7, 1   # 0x0456
        SUB              R4, R7, R2, R0   # 0x045a
        SETP_LT_NP       P0, R0, R9, R4   # 0x045e
        ST_PRED_LOCAL    1, 192   # 0x0462
        MOV_P            R4, 0, R9, R0, R0   # 0x0466
        ADDI             R6, R4, -1   # 0x046a
        SHL              R6, R7, R6, R0   # 0x046e
        C_SHL            R7, R4   # 0x0472
        ADDI             R7, R7, -1   # 0x0474
        MOVI48           R14, 8388607   # 0x0478
        C_AND            R0, R14   # 0x047e
        MOVI48           R12, 8388608   # 0x0480
        OR               R9, R0, R12, R0   # 0x0486
        AND              R7, R9, R7, R0   # 0x048a
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x048e
        ST_PRED_LOCAL    1, 204   # 0x0492
        SETP_EQ_NP       P2, R0, R7, R6   # 0x0496
        SHR              R6, R9, R4, R0   # 0x049a
        ANDI             R4, R6, 1   # 0x049e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x04a2
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x04a6
        PAND             P0, 1, 0   # 0x04aa
        SETP_LT_F_NP     P1, R0, R13, R3   # 0x04ac
        POR              P0, 1, 0   # 0x04b0
        PAND             P0, 2, 0   # 0x04b2
        ADDI             R2, R2, -127   # 0x04b4
        SHLI             R3, R2, 23   # 0x04b8
        OR               R0, R3, R0, R0   # 0x04bc
        LD_PRED_LOCAL    2, 200   # 0x04c0
        POR              P0, 1, 0   # 0x04c4
        ADDI_P           R6, 0, R6, 1   # 0x04c6
        LD_PRED_LOCAL    1, 192   # 0x04ca
        MOV_P            R6, 0, R13, R0, R0   # 0x04ce
        MOVI48           R3, 1065353216   # 0x04d2
        C_ADD            R0, R3   # 0x04d8
        MOVI48           R3, 4294967169   # 0x04da
        SETP_LT_NP       P0, R0, R3, R2   # 0x04e0
        MOV_P            R6, 0, R0, R0, R0   # 0x04e4
        LD_LOCAL         R0, 36   # 0x04e8
        SHRI             R0, R0, 23   # 0x04ec
        MOVI             R3, 0   # 0x04f0
        MOVI             R9, 24   # 0x04f4
        LD_PRED_LOCAL    1, 196   # 0x04f8
        MOV_P            R3, 0, R9, R0, R0   # 0x04fc
        SUB              R0, R3, R0, R0   # 0x0500
        SHRI             R3, R11, 23   # 0x0504
        MOVI             R4, 0   # 0x0508
        LD_PRED_LOCAL    1, 200   # 0x050c
        MOV_P            R4, 0, R9, R0, R0   # 0x0510
        C_SUB            R3, R4   # 0x0514
        ADD              R0, R3, R0, R0   # 0x0516
        SHRI             R3, R1, 23   # 0x051a
        C_ADD            R3, R0   # 0x051e
        LD_LOCAL         R0, 48   # 0x0520
        FFMA_F0          R4, R8, R1, R0   # 0x0524
        MOVI             R8, 1   # 0x0528
        SUB              R0, R8, R3, R0   # 0x052c
        SETP_LT_NP       P0, R0, R9, R0   # 0x0530
        ST_PRED_LOCAL    1, 192   # 0x0534
        MOV_P            R0, 0, R9, R0, R0   # 0x0538
        ADDI             R7, R0, -1   # 0x053c
        SHL              R7, R8, R7, R0   # 0x0540
        C_SHL            R8, R0   # 0x0544
        ADDI             R8, R8, -1   # 0x0546
        C_AND            R1, R14   # 0x054a
        OR               R9, R1, R12, R0   # 0x054c
        AND              R8, R9, R8, R0   # 0x0550
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x0554
        ST_PRED_LOCAL    1, 196   # 0x0558
        MOVI48           R10, 1065353216   # 0x055c
        SETP_EQ_NP       P2, R0, R8, R7   # 0x0562
        SHR              R0, R9, R0, R0   # 0x0566
        ANDI             R7, R0, 1   # 0x056a
        SETP_NE_NPI      P0, R0, R7, 0   # 0x056e
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x0572
        PAND             P0, 1, 0   # 0x0576
        MOVI             R9, 0   # 0x0578
        SETP_LT_F_NP     P1, R0, R9, R4   # 0x057c
        POR              P0, 1, 0   # 0x0580
        PAND             P0, 2, 0   # 0x0582
        ADDI             R3, R3, -127   # 0x0584
        SHLI             R4, R3, 23   # 0x0588
        OR               R1, R4, R1, R0   # 0x058c
        LD_PRED_LOCAL    2, 192   # 0x0590
        POR              P0, 1, 0   # 0x0594
        ADDI_P           R0, 0, R0, 1   # 0x0596
        LD_PRED_LOCAL    1, 192   # 0x059a
        MOV_P            R0, 0, R9, R0, R0   # 0x059e
        C_ADD            R1, R10   # 0x05a2
        MOVI48           R4, 4294967169   # 0x05a4
        SETP_LT_NP       P0, R0, R4, R3   # 0x05aa
        MOV_P            R0, 0, R1, R0, R0   # 0x05ae
        LD_LOCAL         R1, 156   # 0x05b2
        LD_LOCAL         R4, 24   # 0x05b6
        XOR              R1, R4, R1, R0   # 0x05ba
        MOVI             R4, 127   # 0x05be
        SETP_LT_NP       P0, R0, R4, R2   # 0x05c2
        MOVI             R8, 127   # 0x05c6
        MOVI48           R11, 2139095040   # 0x05ca
        MOV_P            R6, 0, R11, R0, R0   # 0x05d0
        LD_LOCAL         R4, 12   # 0x05d4
        SETP_EQ_NP       P0, R0, R4, R11   # 0x05d8
        MOV_P            R6, 0, R9, R0, R0   # 0x05dc
        LD_LOCAL         R7, 20   # 0x05e0
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x05e4
        MOV_P            R6, 1, R9, R0, R0   # 0x05e8
        MOVI             R10, 0   # 0x05ec
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x05f0
        MOV_P            R6, 1, R11, R0, R0   # 0x05f4
        MOVI48           R2, 2147483648   # 0x05f8
        C_AND            R1, R2   # 0x05fe
        MOVI48           R9, 2147483648   # 0x0600
        SETP_EQ_NP       P1, R0, R7, R11   # 0x0606
        MOV_P            R6, 1, R11, R0, R0   # 0x060a
        OR               R1, R6, R1, R0   # 0x060e
        C_MOV            R2, R1   # 0x0612
        MOVI48           R6, 2147483647   # 0x0614
        MOV_P            R2, 0, R6, R0, R0   # 0x061a
        MOV_P            R1, 1, R2, R0, R0   # 0x061e
        LD_LOCAL         R2, 152   # 0x0622
        XOR              R2, R5, R2, R0   # 0x0626
        SETP_LT_NP       P0, R0, R8, R3   # 0x062a
        MOV_P            R0, 0, R11, R0, R0   # 0x062e
        LD_LOCAL         R5, 16   # 0x0632
        SETP_EQ_NP       P0, R0, R5, R11   # 0x0636
        MOV_P            R0, 0, R10, R0, R0   # 0x063a
        LD_LOCAL         R6, 28   # 0x063e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0642
        MOV_P            R0, 1, R10, R0, R0   # 0x0646
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x064a
        MOV_P            R0, 1, R11, R0, R0   # 0x064e
        C_AND            R2, R9   # 0x0652
        SETP_EQ_NP       P1, R0, R6, R11   # 0x0654
        MOV_P            R0, 1, R11, R0, R0   # 0x0658
        OR               R10, R0, R2, R0   # 0x065c
        C_MOV            R0, R10   # 0x0660
        MOVI48           R2, 2147483647   # 0x0662
        MOV_P            R0, 0, R2, R0, R0   # 0x0668
        MOV_P            R10, 1, R0, R0, R0   # 0x066c
        OR               R0, R7, R4, R0   # 0x0670
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0674
        MOV_P            R1, 0, R2, R0, R0   # 0x0678
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x067c
        MOV_P            R1, 0, R2, R0, R0   # 0x0680
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x0684
        MOV_P            R1, 0, R2, R0, R0   # 0x0688
        OR               R0, R6, R5, R0   # 0x068c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0690
        MOV_P            R10, 0, R2, R0, R0   # 0x0694
        SETP_LT_U_NP     P0, R0, R11, R5   # 0x0698
        MOV_P            R10, 0, R2, R0, R0   # 0x069c
        SETP_LT_U_NP     P0, R0, R11, R6   # 0x06a0
        MOV_P            R10, 0, R2, R0, R0   # 0x06a4
        C_FADD           R10, R10   # 0x06a8
        MOVI48           R0, 3212836864   # 0x06aa
        C_FADD           R10, R0   # 0x06b0
        C_FADD           R1, R1   # 0x06b2
        MOVI48           R2, 1065353216   # 0x06b4
        FSUB             R12, R2, R1, R0   # 0x06ba
        MOVI48           R0, 1056964608   # 0x06be
        C_FMUL           R12, R0   # 0x06c4
        C_FMUL           R10, R0   # 0x06c6
        MOVI48           R13, 1056964608   # 0x06c8
        C_MOV            R0, R10   # 0x06ce
        C_FMUL           R0, R0   # 0x06d0
        FFMA_F0          R1, R12, R12, R0   # 0x06d2
        C_FADD           R1, R2   # 0x06d6
        C_MOV            R0, R1   # 0x06d8
        MOVI48           R8, 1266679808   # 0x06da
        C_FMUL           R0, R8   # 0x06e0
        MOVI48           R9, 8388608   # 0x06e2
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x06e8
        C_MOV            R2, R1   # 0x06ec
        MOV_P            R2, 0, R0, R0, R0   # 0x06ee
        MOVI             R0, 0   # 0x06f2
        MOVI             R3, 24   # 0x06f6
        MOV_P            R0, 0, R3, R0, R0   # 0x06fa
        SHRI             R3, R2, 23   # 0x06fe
        SUB              R0, R3, R0, R0   # 0x0702
        MOVI48           R7, 8388607   # 0x0706
        C_AND            R2, R7   # 0x070c
        ADDI             R0, R0, -127   # 0x070e
        ANDI             R3, R0, 1   # 0x0712
        SHLI             R3, R3, 23   # 0x0716
        OR               R2, R3, R2, R0   # 0x071a
        MOVI48           R14, 1065353216   # 0x071e
        C_ADD            R2, R14   # 0x0724
        RSQRT_F32        R3, R2, R0, R0   # 0x0726
        C_MOV            R4, R2   # 0x072a
        C_FMUL           R4, R3   # 0x072c
        C_FMUL           R3, R13   # 0x072e
        FNEG_F0          R5, R4, R0, R0   # 0x0730
        FFMA_F0          R5, R5, R3, R13   # 0x0734
        FFMA_ACC_F0      R4, R4, R5   # 0x0738
        FNEG_F0          R6, R4, R0, R0   # 0x073a
        FFMA_ACC_F0      R2, R6, R4   # 0x073e
        FFMA_ACC_F0      R3, R3, R5   # 0x0740
        FFMA_F0          R2, R2, R3, R4   # 0x0742
        ANDI             R0, R0, 1022   # 0x0746
        SHLI             R0, R0, 22   # 0x074a
        ADD              R0, R2, R0, R0   # 0x074e
        SETP_EQ_NP       P0, R0, R1, R11   # 0x0752
        MOV_P            R0, 0, R1, R0, R0   # 0x0756
        MOVI48           R4, 2147483647   # 0x075a
        AND              R2, R1, R4, R0   # 0x0760
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0764
        MOV_P            R0, 0, R1, R0, R0   # 0x0768
        SETP_LT_NPI      P0, R0, R1, 0   # 0x076c
        C_MOV            R1, R0   # 0x0770
        MOV_P            R1, 0, R4, R0, R0   # 0x0772
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0776
        MOV_P            R0, 0, R1, R0, R0   # 0x077a
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x077e
        MOV_P            R0, 0, R4, R0, R0   # 0x0782
        AND              R1, R0, R4, R0   # 0x0786
        C_MOV            R2, R1   # 0x078a
        C_FMUL           R2, R8   # 0x078c
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x078e
        C_MOV            R3, R1   # 0x0792
        MOV_P            R3, 0, R2, R0, R0   # 0x0794
        AND              R2, R3, R7, R0   # 0x0798
        OR               R4, R2, R14, R0   # 0x079c
        RCP_F32          R5, R4, R0, R0   # 0x07a0
        FNEG_F0          R2, R4, R0, R0   # 0x07a4
        MOVI48           R8, 1065353216   # 0x07a8
        FFMA_F0          R6, R2, R5, R8   # 0x07ae
        FFMA_ACC_F0      R5, R5, R6   # 0x07b2
        FFMA_F0          R6, R2, R5, R8   # 0x07b4
        FFMA_ACC_F0      R5, R5, R6   # 0x07b8
        FFMA_F0          R6, R2, R5, R8   # 0x07ba
        FFMA_ACC_F0      R5, R6, R5   # 0x07be
        ADDI             R6, R5, -1   # 0x07c0
        FSUB             R7, R5, R6, R0   # 0x07c4
        C_FMUL           R7, R13   # 0x07c8
        FFMA_ACC_F0      R8, R2, R5   # 0x07ca
        FFMA_F0          R4, R4, R7, R8   # 0x07cc
        ANDI             R7, R5, 1   # 0x07d0
        SETP_NE_NPI      P1, R0, R7, 0   # 0x07d4
        C_MOV            R7, R5   # 0x07d8
        MOV_P            R7, 1, R6, R0, R0   # 0x07da
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x07de
        C_MOV            R9, R5   # 0x07e2
        MOV_P            R9, 2, R7, R0, R0   # 0x07e4
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x07e8
        MOV_P            R9, 2, R6, R0, R0   # 0x07ec
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x07f0
        C_MOV            R4, R5   # 0x07f4
        MOV_P            R4, 2, R9, R0, R0   # 0x07f6
        ADDI             R6, R5, 1   # 0x07fa
        FSUB             R5, R6, R5, R0   # 0x07fe
        C_FMUL           R5, R13   # 0x0802
        C_MOV            R7, R4   # 0x0804
        MOV_P            R7, 1, R6, R0, R0   # 0x0806
        FFMA_F0          R5, R2, R5, R8   # 0x080a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x080e
        C_MOV            R9, R4   # 0x0812
        MOV_P            R9, 1, R7, R0, R0   # 0x0814
        MOVI             R7, 0   # 0x0818
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x081c
        MOV_P            R9, 1, R6, R0, R0   # 0x0820
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x0824
        MOVI             R13, 0   # 0x0828
        MOV_P            R4, 1, R9, R0, R0   # 0x082c
        SHRI             R3, R3, 23   # 0x0830
        MOVI             R5, 0   # 0x0834
        MOVI             R6, 24   # 0x0838
        MOV_P            R5, 0, R6, R0, R0   # 0x083c
        SUB              R3, R5, R3, R0   # 0x0840
        SHRI             R5, R4, 23   # 0x0844
        C_ADD            R5, R3   # 0x0848
        MOVI48           R3, 4294967170   # 0x084a
        C_SUB            R3, R5   # 0x0850
        SETP_LT_NP       P0, R0, R6, R3   # 0x0852
        ST_PRED_LOCAL    1, 192   # 0x0856
        MOVI             R6, 24   # 0x085a
        MOV_P            R3, 0, R6, R0, R0   # 0x085e
        ADDI             R6, R3, -1   # 0x0862
        MOVI             R7, 1   # 0x0866
        SHL              R6, R7, R6, R0   # 0x086a
        C_SHL            R7, R3   # 0x086e
        MOVI48           R8, 8388607   # 0x0870
        AND              R8, R4, R8, R0   # 0x0876
        MOVI48           R9, 8388608   # 0x087a
        OR               R9, R8, R9, R0   # 0x0880
        SHR              R3, R9, R3, R0   # 0x0884
        ADDI             R7, R7, -1   # 0x0888
        AND              R7, R9, R7, R0   # 0x088c
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0890
        ST_PRED_LOCAL    1, 196   # 0x0894
        SETP_EQ_NP       P2, R0, R7, R6   # 0x0898
        SHLI             R6, R5, 23   # 0x089c
        C_OR             R6, R8   # 0x08a0
        MOVI48           R7, 1065353216   # 0x08a2
        ST_LOCAL         R7, 128   # 0x08a8
        FFMA_F0          R2, R2, R4, R14   # 0x08ac
        ANDI             R4, R3, 1   # 0x08b0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x08b4
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x08b8
        PAND             P0, 1, 0   # 0x08bc
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x08be
        POR              P0, 1, 0   # 0x08c2
        PAND             P0, 2, 0   # 0x08c4
        MOVI48           R2, 1065353216   # 0x08c6
        ADD              R2, R6, R2, R0   # 0x08cc
        LD_PRED_LOCAL    2, 192   # 0x08d0
        POR              P0, 1, 0   # 0x08d4
        ADDI_P           R3, 0, R3, 1   # 0x08d6
        LD_PRED_LOCAL    1, 192   # 0x08da
        MOV_P            R3, 0, R13, R0, R0   # 0x08de
        MOVI48           R4, 4294967169   # 0x08e2
        SETP_LT_NP       P0, R0, R4, R5   # 0x08e8
        MOV_P            R3, 0, R2, R0, R0   # 0x08ec
        MOVI             R2, 127   # 0x08f0
        SETP_LT_NP       P0, R0, R2, R5   # 0x08f4
        MOV_P            R3, 0, R11, R0, R0   # 0x08f8
        SETP_EQ_NP       P0, R0, R1, R11   # 0x08fc
        MOV_P            R3, 0, R13, R0, R0   # 0x0900
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x0904
        MOV_P            R3, 0, R11, R0, R0   # 0x0908
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x090c
        MOVI48           R1, 2147483648   # 0x0910
        C_AND            R0, R1   # 0x0916
        OR               R0, R3, R0, R0   # 0x0918
        MOVI48           R1, 2147483647   # 0x091c
        MOV_P            R0, 0, R1, R0, R0   # 0x0922
        MOVI48           R1, 1080452710   # 0x0926
        ST_LOCAL         R1, 12   # 0x092c
        C_FMUL           R12, R0   # 0x0930
        ST_LOCAL         R12, 24   # 0x0932
        C_FMUL           R10, R0   # 0x0936
        ST_LOCAL         R10, 28   # 0x0938
        FNEG_F0          R0, R0, R0, R0   # 0x093c
        ST_LOCAL         R0, 32   # 0x0940
        MOVI             R3, 0   # 0x0944
        MOVI             R4, 0   # 0x0948
        MOVI             R5, 0   # 0x094c
        MOVI             R0, 0   # 0x0950
        ST_LOCAL         R0, 16   # 0x0954
        ST_LOCAL         R0, 20   # 0x0958
        MOVI48           R0, 1065353216   # 0x095c
        ST_LOCAL         R0, 132   # 0x0962
        ST_LOCAL         R0, 136   # 0x0966
        MOVI             R0, 0   # 0x096a
        ST_LOCAL         R0, 92   # 0x096e
L0972:  ST_LOCAL         R5, 124   # 0x0972
        ST_LOCAL         R4, 120   # 0x0976
        ST_LOCAL         R3, 116   # 0x097a
        LD_LOCAL         R0, 24   # 0x097e
        ST_LOCAL         R0, 24   # 0x0982
        FABS_F0          R1, R0, R0, R0   # 0x0986
        MOVI48           R4, 1266679808   # 0x098a
        C_FMUL           R1, R4   # 0x0990
        MOVI48           R7, 2147483647   # 0x0992
        AND              R2, R0, R7, R0   # 0x0998
        ST_LOCAL         R2, 64   # 0x099c
        MOVI48           R0, 8388608   # 0x09a0
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x09a6
        ST_PRED_LOCAL    1, 196   # 0x09aa
        MOVI48           R9, 8388608   # 0x09ae
        ST_LOCAL         R1, 104   # 0x09b4
        MOV_P            R2, 0, R1, R0, R0   # 0x09b8
        ST_LOCAL         R2, 44   # 0x09bc
        MOVI48           R0, 8388607   # 0x09c0
        AND              R0, R2, R0, R0   # 0x09c6
        MOVI48           R11, 8388607   # 0x09ca
        MOVI48           R3, 1065353216   # 0x09d0
        C_OR             R0, R3   # 0x09d6
        RCP_F32          R1, R0, R0, R0   # 0x09d8
        FNEG_F0          R6, R0, R0, R0   # 0x09dc
        FFMA_F0          R2, R6, R1, R3   # 0x09e0
        FFMA_ACC_F0      R1, R1, R2   # 0x09e4
        FFMA_F0          R2, R6, R1, R3   # 0x09e6
        FFMA_ACC_F0      R1, R1, R2   # 0x09ea
        FFMA_F0          R2, R6, R1, R3   # 0x09ec
        FFMA_ACC_F0      R1, R2, R1   # 0x09f0
        ADDI             R2, R1, -1   # 0x09f2
        FSUB             R5, R1, R2, R0   # 0x09f6
        MOVI48           R8, 1056964608   # 0x09fa
        C_FMUL           R5, R8   # 0x0a00
        MOVI48           R14, 1056964608   # 0x0a02
        FFMA_F0          R10, R6, R1, R3   # 0x0a08
        ST_LOCAL         R6, 48   # 0x0a0c
        FFMA_F0          R0, R0, R5, R10   # 0x0a10
        ANDI             R5, R1, 1   # 0x0a14
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0a18
        C_MOV            R5, R1   # 0x0a1c
        MOV_P            R5, 0, R2, R0, R0   # 0x0a1e
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0a22
        C_MOV            R8, R1   # 0x0a26
        MOV_P            R8, 1, R5, R0, R0   # 0x0a28
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0a2c
        MOV_P            R8, 1, R2, R0, R0   # 0x0a30
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x0a34
        C_MOV            R5, R1   # 0x0a38
        MOV_P            R5, 1, R8, R0, R0   # 0x0a3a
        ADDI             R0, R1, 1   # 0x0a3e
        FSUB             R1, R0, R1, R0   # 0x0a42
        C_MOV            R8, R5   # 0x0a46
        MOV_P            R8, 0, R0, R0, R0   # 0x0a48
        C_FMUL           R1, R14   # 0x0a4c
        FFMA_F0          R1, R6, R1, R10   # 0x0a4e
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0a52
        C_MOV            R6, R5   # 0x0a56
        MOV_P            R6, 0, R8, R0, R0   # 0x0a58
        MOVI             R2, 0   # 0x0a5c
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x0a60
        MOV_P            R6, 0, R0, R0, R0   # 0x0a64
        LD_LOCAL         R0, 28   # 0x0a68
        ST_LOCAL         R0, 28   # 0x0a6c
        FABS_F0          R1, R0, R0, R0   # 0x0a70
        C_FMUL           R1, R4   # 0x0a74
        AND              R2, R0, R7, R0   # 0x0a76
        ST_LOCAL         R2, 68   # 0x0a7a
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x0a7e
        ST_PRED_LOCAL    1, 192   # 0x0a82
        ST_LOCAL         R1, 108   # 0x0a86
        MOV_P            R2, 0, R1, R0, R0   # 0x0a8a
        ST_LOCAL         R2, 36   # 0x0a8e
        AND              R0, R2, R11, R0   # 0x0a92
        C_OR             R0, R3   # 0x0a96
        RCP_F32          R1, R0, R0, R0   # 0x0a98
        FNEG_F0          R12, R0, R0, R0   # 0x0a9c
        FFMA_F0          R8, R12, R1, R3   # 0x0aa0
        FFMA_ACC_F0      R1, R1, R8   # 0x0aa4
        FFMA_F0          R8, R12, R1, R3   # 0x0aa6
        FFMA_ACC_F0      R1, R1, R8   # 0x0aaa
        FFMA_F0          R8, R12, R1, R3   # 0x0aac
        FFMA_F0          R13, R8, R1, R1   # 0x0ab0
        ADDI             R1, R13, -1   # 0x0ab4
        FSUB             R8, R13, R1, R0   # 0x0ab8
        C_FMUL           R8, R14   # 0x0abc
        FFMA_F0          R11, R12, R13, R3   # 0x0abe
        ST_LOCAL         R12, 52   # 0x0ac2
        FFMA_F0          R8, R0, R8, R11   # 0x0ac6
        ANDI             R0, R13, 1   # 0x0aca
        SETP_NE_NPI      P1, R0, R0, 0   # 0x0ace
        C_MOV            R9, R13   # 0x0ad2
        MOV_P            R9, 1, R1, R0, R0   # 0x0ad4
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x0ad8
        C_MOV            R2, R13   # 0x0adc
        MOV_P            R2, 0, R9, R0, R0   # 0x0ade
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x0ae2
        MOV_P            R2, 0, R1, R0, R0   # 0x0ae6
        LD_LOCAL         R1, 32   # 0x0aea
        ST_LOCAL         R1, 32   # 0x0aee
        FABS_F0          R0, R1, R0, R0   # 0x0af2
        C_FMUL           R0, R4   # 0x0af6
        AND              R4, R1, R7, R0   # 0x0af8
        ST_LOCAL         R4, 60   # 0x0afc
        MOVI48           R1, 8388608   # 0x0b00
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x0b06
        ST_PRED_LOCAL    1, 200   # 0x0b0a
        ST_LOCAL         R0, 100   # 0x0b0e
        MOV_P            R4, 0, R0, R0, R0   # 0x0b12
        ST_LOCAL         R4, 112   # 0x0b16
        MOVI48           R0, 8388607   # 0x0b1a
        AND              R1, R4, R0, R0   # 0x0b20
        OR               R4, R1, R3, R0   # 0x0b24
        RCP_F32          R1, R4, R0, R0   # 0x0b28
        FNEG_F0          R8, R4, R0, R0   # 0x0b2c
        FFMA_F0          R9, R8, R1, R3   # 0x0b30
        FFMA_ACC_F0      R1, R1, R9   # 0x0b34
        FFMA_F0          R9, R8, R1, R3   # 0x0b36
        FFMA_ACC_F0      R1, R1, R9   # 0x0b3a
        FFMA_F0          R9, R8, R1, R3   # 0x0b3c
        FFMA_F0          R9, R9, R1, R1   # 0x0b40
        ADDI             R0, R9, -1   # 0x0b44
        FSUB             R7, R9, R0, R0   # 0x0b48
        C_FMUL           R7, R14   # 0x0b4c
        FFMA_F0          R1, R8, R9, R3   # 0x0b4e
        FFMA_F0          R4, R4, R7, R1   # 0x0b52
        ANDI             R7, R9, 1   # 0x0b56
        SETP_NE_NPI      P0, R0, R7, 0   # 0x0b5a
        C_MOV            R7, R9   # 0x0b5e
        MOV_P            R7, 0, R0, R0, R0   # 0x0b60
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0b64
        C_MOV            R14, R9   # 0x0b68
        MOV_P            R14, 2, R7, R0, R0   # 0x0b6a
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0b6e
        MOV_P            R14, 2, R0, R0, R0   # 0x0b72
        MOVI             R0, 0   # 0x0b76
        SETP_LT_F_NP     P2, R0, R0, R10   # 0x0b7a
        MOV_P            R5, 2, R6, R0, R0   # 0x0b7e
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x0b82
        C_MOV            R6, R13   # 0x0b86
        MOV_P            R6, 2, R2, R0, R0   # 0x0b88
        ADDI             R0, R13, 1   # 0x0b8c
        FSUB             R2, R0, R13, R0   # 0x0b90
        C_MOV            R3, R6   # 0x0b94
        MOV_P            R3, 1, R0, R0, R0   # 0x0b96
        MOVI48           R7, 1056964608   # 0x0b9a
        C_FMUL           R2, R7   # 0x0ba0
        FFMA_F0          R2, R12, R2, R11   # 0x0ba2
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0ba6
        C_MOV            R4, R6   # 0x0baa
        MOV_P            R4, 1, R3, R0, R0   # 0x0bac
        MOVI             R3, 0   # 0x0bb0
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x0bb4
        MOV_P            R4, 1, R0, R0, R0   # 0x0bb8
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x0bbc
        C_MOV            R0, R9   # 0x0bc0
        MOV_P            R0, 1, R14, R0, R0   # 0x0bc2
        ADDI             R2, R9, 1   # 0x0bc6
        FSUB             R3, R2, R9, R0   # 0x0bca
        C_FMUL           R3, R7   # 0x0bce
        C_MOV            R7, R0   # 0x0bd0
        MOV_P            R7, 0, R2, R0, R0   # 0x0bd2
        FFMA_F0          R3, R8, R3, R1   # 0x0bd6
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x0bda
        C_MOV            R9, R0   # 0x0bde
        MOV_P            R9, 0, R7, R0, R0   # 0x0be0
        MOVI             R7, 0   # 0x0be4
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x0be8
        MOV_P            R9, 0, R2, R0, R0   # 0x0bec
        SETP_LT_F_NP     P0, R0, R7, R1   # 0x0bf0
        MOV_P            R0, 0, R9, R0, R0   # 0x0bf4
        SETP_LT_F_NP     P0, R0, R7, R11   # 0x0bf8
        MOVI             R13, 0   # 0x0bfc
        MOV_P            R6, 0, R4, R0, R0   # 0x0c00
        LD_LOCAL         R1, 44   # 0x0c04
        SHRI             R1, R1, 23   # 0x0c08
        MOVI             R2, 0   # 0x0c0c
        MOVI             R11, 24   # 0x0c10
        LD_PRED_LOCAL    1, 196   # 0x0c14
        MOV_P            R2, 0, R11, R0, R0   # 0x0c18
        SUB              R1, R2, R1, R0   # 0x0c1c
        SHRI             R2, R5, 23   # 0x0c20
        MOVI48           R14, 1065353216   # 0x0c24
        ADD              R10, R2, R1, R0   # 0x0c2a
        MOVI48           R1, 4294967170   # 0x0c2e
        C_SUB            R1, R10   # 0x0c34
        SETP_LT_NP       P0, R0, R11, R1   # 0x0c36
        ST_PRED_LOCAL    1, 196   # 0x0c3a
        MOV_P            R1, 0, R11, R0, R0   # 0x0c3e
        MOVI             R9, 1   # 0x0c42
        SHL              R2, R9, R1, R0   # 0x0c46
        ADDI             R2, R2, -1   # 0x0c4a
        LD_LOCAL         R3, 48   # 0x0c4e
        FFMA_F0          R4, R3, R5, R14   # 0x0c52
        MOVI48           R3, 8388607   # 0x0c56
        C_AND            R5, R3   # 0x0c5c
        MOVI48           R12, 8388608   # 0x0c5e
        OR               R3, R5, R12, R0   # 0x0c64
        AND              R2, R3, R2, R0   # 0x0c68
        C_SHR            R3, R1   # 0x0c6c
        ADDI             R1, R1, -1   # 0x0c6e
        SHL              R1, R9, R1, R0   # 0x0c72
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x0c76
        ST_PRED_LOCAL    1, 204   # 0x0c7a
        SETP_EQ_NP       P1, R0, R2, R1   # 0x0c7e
        SHLI             R1, R10, 23   # 0x0c82
        C_OR             R1, R5   # 0x0c86
        ANDI             R2, R3, 1   # 0x0c88
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0c8c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0c90
        PAND             P0, 2, 0   # 0x0c94
        SETP_LT_F_NP     P2, R0, R13, R4   # 0x0c96
        POR              P0, 2, 0   # 0x0c9a
        PAND             P0, 1, 0   # 0x0c9c
        LD_PRED_LOCAL    2, 200   # 0x0c9e
        POR              P0, 1, 0   # 0x0ca2
        ADDI_P           R3, 0, R3, 1   # 0x0ca4
        LD_PRED_LOCAL    1, 196   # 0x0ca8
        MOV_P            R3, 0, R13, R0, R0   # 0x0cac
        C_ADD            R1, R14   # 0x0cb0
        MOVI48           R2, 4294967169   # 0x0cb2
        SETP_LT_NP       P0, R0, R2, R10   # 0x0cb8
        MOV_P            R3, 0, R1, R0, R0   # 0x0cbc
        LD_LOCAL         R1, 112   # 0x0cc0
        SHRI             R1, R1, 23   # 0x0cc4
        MOVI             R2, 0   # 0x0cc8
        LD_PRED_LOCAL    1, 200   # 0x0ccc
        MOV_P            R2, 0, R11, R0, R0   # 0x0cd0
        SUB              R1, R2, R1, R0   # 0x0cd4
        SHRI             R2, R0, 23   # 0x0cd8
        ADD              R5, R2, R1, R0   # 0x0cdc
        MOVI48           R1, 4294967170   # 0x0ce0
        C_SUB            R1, R5   # 0x0ce6
        SETP_LT_NP       P0, R0, R11, R1   # 0x0ce8
        ST_PRED_LOCAL    1, 196   # 0x0cec
        MOV_P            R1, 0, R11, R0, R0   # 0x0cf0
        SHL              R2, R9, R1, R0   # 0x0cf4
        ADDI             R2, R2, -1   # 0x0cf8
        FFMA_F0          R4, R8, R0, R14   # 0x0cfc
        MOVI48           R7, 8388607   # 0x0d00
        C_AND            R0, R7   # 0x0d06
        OR               R7, R0, R12, R0   # 0x0d08
        AND              R8, R7, R2, R0   # 0x0d0c
        SHR              R2, R7, R1, R0   # 0x0d10
        ADDI             R1, R1, -1   # 0x0d14
        SHL              R1, R9, R1, R0   # 0x0d18
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x0d1c
        ST_PRED_LOCAL    1, 200   # 0x0d20
        SETP_EQ_NP       P2, R0, R8, R1   # 0x0d24
        SHLI             R1, R5, 23   # 0x0d28
        OR               R0, R1, R0, R0   # 0x0d2c
        ANDI             R1, R2, 1   # 0x0d30
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0d34
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x0d38
        PAND             P0, 1, 0   # 0x0d3c
        MOVI             R1, 0   # 0x0d3e
        SETP_LT_F_NP     P1, R0, R1, R4   # 0x0d42
        MOVI             R12, 0   # 0x0d46
        POR              P0, 1, 0   # 0x0d4a
        PAND             P0, 2, 0   # 0x0d4c
        LD_PRED_LOCAL    2, 196   # 0x0d4e
        POR              P0, 1, 0   # 0x0d52
        ADDI_P           R2, 0, R2, 1   # 0x0d54
        LD_PRED_LOCAL    1, 196   # 0x0d58
        MOV_P            R2, 0, R13, R0, R0   # 0x0d5c
        C_ADD            R0, R14   # 0x0d60
        MOVI48           R1, 4294967169   # 0x0d62
        SETP_LT_NP       P0, R0, R1, R5   # 0x0d68
        MOV_P            R2, 0, R0, R0, R0   # 0x0d6c
        LD_LOCAL         R0, 36   # 0x0d70
        SHRI             R0, R0, 23   # 0x0d74
        MOVI             R1, 0   # 0x0d78
        LD_PRED_LOCAL    1, 192   # 0x0d7c
        MOV_P            R1, 0, R11, R0, R0   # 0x0d80
        SUB              R0, R1, R0, R0   # 0x0d84
        SHRI             R1, R6, 23   # 0x0d88
        C_ADD            R1, R0   # 0x0d8c
        MOVI48           R0, 4294967170   # 0x0d8e
        C_SUB            R0, R1   # 0x0d94
        SETP_LT_NP       P0, R0, R11, R0   # 0x0d96
        ST_PRED_LOCAL    1, 192   # 0x0d9a
        MOV_P            R0, 0, R11, R0, R0   # 0x0d9e
        LD_LOCAL         R4, 52   # 0x0da2
        FFMA_F0          R4, R4, R6, R14   # 0x0da6
        MOVI48           R7, 8388607   # 0x0daa
        C_AND            R6, R7   # 0x0db0
        ADDI             R7, R0, -1   # 0x0db2
        SHL              R7, R9, R7, R0   # 0x0db6
        SHL              R8, R9, R0, R0   # 0x0dba
        MOVI48           R9, 8388608   # 0x0dbe
        OR               R9, R6, R9, R0   # 0x0dc4
        SHR              R0, R9, R0, R0   # 0x0dc8
        ADDI             R8, R8, -1   # 0x0dcc
        AND              R8, R9, R8, R0   # 0x0dd0
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x0dd4
        ST_PRED_LOCAL    1, 196   # 0x0dd8
        SETP_EQ_NP       P0, R0, R8, R7   # 0x0ddc
        ST_PRED_LOCAL    1, 200   # 0x0de0
        SHLI             R7, R1, 23   # 0x0de4
        OR               R6, R7, R6, R0   # 0x0de8
        ANDI             R7, R0, 1   # 0x0dec
        SETP_NE_NPI      P0, R0, R7, 0   # 0x0df0
        MOVI             R11, 0   # 0x0df4
        SETP_LT_F_NP     P1, R0, R12, R4   # 0x0df8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0dfc
        PAND             P0, 2, 0   # 0x0e00
        POR              P0, 1, 0   # 0x0e02
        LD_PRED_LOCAL    2, 196   # 0x0e04
        PAND             P0, 1, 0   # 0x0e08
        ADD              R4, R6, R14, R0   # 0x0e0a
        LD_PRED_LOCAL    2, 192   # 0x0e0e
        POR              P0, 1, 0   # 0x0e12
        ADDI_P           R0, 0, R0, 1   # 0x0e14
        LD_PRED_LOCAL    1, 192   # 0x0e18
        MOV_P            R0, 0, R13, R0, R0   # 0x0e1c
        MOVI48           R6, 4294967169   # 0x0e20
        SETP_LT_NP       P0, R0, R6, R1   # 0x0e26
        MOV_P            R0, 0, R4, R0, R0   # 0x0e2a
        MOVI             R6, 127   # 0x0e2e
        SETP_LT_NP       P0, R0, R6, R10   # 0x0e32
        SETP_LT_NP       P1, R0, R6, R5   # 0x0e36
        SETP_LT_NP       P2, R0, R6, R1   # 0x0e3a
        MOVI48           R4, 2139095040   # 0x0e3e
        MOV_P            R0, 2, R4, R0, R0   # 0x0e44
        MOV_P            R2, 1, R4, R0, R0   # 0x0e48
        LD_LOCAL         R7, 60   # 0x0e4c
        SETP_EQ_NP       P1, R0, R7, R4   # 0x0e50
        MOV_P            R2, 1, R13, R0, R0   # 0x0e54
        LD_LOCAL         R6, 68   # 0x0e58
        SETP_EQ_NP       P1, R0, R6, R4   # 0x0e5c
        MOV_P            R0, 1, R13, R0, R0   # 0x0e60
        MOV_P            R3, 0, R4, R0, R0   # 0x0e64
        LD_LOCAL         R5, 64   # 0x0e68
        SETP_EQ_NP       P0, R0, R5, R4   # 0x0e6c
        MOV_P            R3, 0, R13, R0, R0   # 0x0e70
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0e74
        MOV_P            R3, 0, R4, R0, R0   # 0x0e78
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0e7c
        MOV_P            R0, 0, R4, R0, R0   # 0x0e80
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0e84
        MOV_P            R2, 0, R4, R0, R0   # 0x0e88
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x0e8c
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x0e90
        C_MOV            R1, R7   # 0x0e94
        SETP_LT_U_NP     P2, R0, R4, R1   # 0x0e96
        MOVI48           R5, 2147483648   # 0x0e9a
        LD_LOCAL         R1, 24   # 0x0ea0
        C_AND            R1, R5   # 0x0ea4
        LD_LOCAL         R4, 28   # 0x0ea6
        C_AND            R4, R5   # 0x0eaa
        LD_LOCAL         R6, 32   # 0x0eac
        AND              R5, R6, R5, R0   # 0x0eb0
        C_OR             R2, R5   # 0x0eb4
        MOVI48           R5, 2147483647   # 0x0eb6
        MOV_P            R2, 2, R5, R0, R0   # 0x0ebc
        ST_LOCAL         R2, 48   # 0x0ec0
        C_OR             R0, R4   # 0x0ec4
        OR               R6, R3, R1, R0   # 0x0ec6
        MOV_P            R6, 1, R5, R0, R0   # 0x0eca
        MOVI48           R1, 2147483647   # 0x0ece
        MOV_P            R0, 0, R1, R0, R0   # 0x0ed4
        ST_LOCAL         R0, 52   # 0x0ed8
        MOVI48           R0, 4294967295   # 0x0edc
        ST_LOCAL         R0, 44   # 0x0ee2
        MOVI48           R0, 1900671690   # 0x0ee6
        ST_LOCAL         R0, 36   # 0x0eec
        MOVI             R3, 0   # 0x0ef0
        MOVI             R8, 0   # 0x0ef4
        MOVI             R2, 2   # 0x0ef8
L0efc:  LD_GLOBAL        R9, R2, 28   # 0x0efc
        MULI             R13, R3, 24   # 0x0f00
        ADDI             R1, R13, 2816   # 0x0f04
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x0f08
        LD_LOCAL         R0, 20   # 0x0f0c
        FSUB             R1, R1, R0, R0   # 0x0f10
        ADDI             R4, R13, 2828   # 0x0f14
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x0f18
        FSUB             R4, R4, R0, R0   # 0x0f1c
        LD_LOCAL         R0, 52   # 0x0f20
        C_MOV            R5, R0   # 0x0f24
        C_FMUL           R5, R4   # 0x0f26
        C_MOV            R4, R0   # 0x0f28
        C_FMUL           R4, R1   # 0x0f2a
        SETP_LT_F_NP     P1, R0, R4, R5   # 0x0f2c
        C_MOV            R7, R4   # 0x0f30
        MOV_P            R7, 1, R5, R0, R0   # 0x0f32
        LD_LOCAL         R0, 36   # 0x0f36
        SETP_LT_F_NP     P0, R0, R7, R0   # 0x0f3a
        C_MOV            R1, R0   # 0x0f3e
        MOV_P            R1, 0, R7, R0, R0   # 0x0f40
        ADDI             R7, R13, 2820   # 0x0f44
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x0f48
        LD_LOCAL         R0, 16   # 0x0f4c
        FSUB             R7, R7, R0, R0   # 0x0f50
        ADDI             R14, R13, 2832   # 0x0f54
        LD_GLOBAL_IDX    R14, R9, R14, 0, 0   # 0x0f58
        FSUB             R12, R14, R0, R0   # 0x0f5c
        C_MOV            R14, R6   # 0x0f60
        C_FMUL           R14, R12   # 0x0f62
        C_MOV            R12, R6   # 0x0f64
        C_FMUL           R12, R7   # 0x0f66
        SETP_LT_F_NP     P0, R0, R12, R14   # 0x0f68
        C_MOV            R7, R12   # 0x0f6c
        MOV_P            R7, 0, R14, R0, R0   # 0x0f6e
        SETP_LT_F_NP     P2, R0, R7, R1   # 0x0f72
        MOV_P            R1, 2, R7, R0, R0   # 0x0f76
        MOV_P            R5, 1, R4, R0, R0   # 0x0f7a
        ADDI             R4, R13, 2836   # 0x0f7e
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x0f82
        ADDI             R7, R13, 2824   # 0x0f86
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x0f8a
        LD_LOCAL         R0, 12   # 0x0f8e
        FSUB             R7, R7, R0, R0   # 0x0f92
        FSUB             R4, R4, R0, R0   # 0x0f96
        LD_LOCAL         R0, 48   # 0x0f9a
        C_MOV            R9, R0   # 0x0f9e
        C_FMUL           R9, R4   # 0x0fa0
        C_MOV            R4, R0   # 0x0fa2
        C_FMUL           R4, R7   # 0x0fa4
        SETP_LT_F_NP     P1, R0, R4, R9   # 0x0fa6
        C_MOV            R7, R4   # 0x0faa
        MOV_P            R7, 1, R9, R0, R0   # 0x0fac
        SETP_LT_F_NP     P2, R0, R7, R1   # 0x0fb0
        MOV_P            R1, 2, R7, R0, R0   # 0x0fb4
        SETP_LT_F_NP     P2, R0, R11, R5   # 0x0fb8
        MOVI             R7, 0   # 0x0fbc
        MOV_P            R7, 2, R5, R0, R0   # 0x0fc0
        MOV_P            R14, 0, R12, R0, R0   # 0x0fc4
        SETP_LT_F_NP     P0, R0, R7, R14   # 0x0fc8
        MOV_P            R7, 0, R14, R0, R0   # 0x0fcc
        MOV_P            R9, 1, R4, R0, R0   # 0x0fd0
        SETP_LT_F_NP     P0, R0, R7, R9   # 0x0fd4
        MOV_P            R7, 0, R9, R0, R0   # 0x0fd8
        SETP_LE_F_NP     P1, R0, R7, R1   # 0x0fdc
        PMOV_IMM         P0, 4294967295   # 0x0fe0
        PXOR             P1, 1, 0   # 0x0fe6
        LD_LOCAL         R0, 40   # 0x0fe8
        C_ADDI           R0, 1   # 0x0fec
        ST_LOCAL         R0, 40   # 0x0fee
        BRA_PRED         1, L12e4   # 0x0ff2
        MOVI             R0, 32   # 0x0ff6
        SUB              R9, R0, R3, R0   # 0x0ffa
        MOVI48           R0, 321332815   # 0x0ffe
        SHL              R1, R0, R9, R0   # 0x1004
        MOVI48           R7, 642665631   # 0x1008
        SHR              R4, R7, R3, R0   # 0x100e
        OR               R1, R4, R1, R0   # 0x1012
        ADDI             R13, R3, -32   # 0x1016
        SHR              R4, R0, R13, R0   # 0x101a
        SETP_LT_U_NPI    P1, R0, R3, 32   # 0x101e
        MOV_P            R4, 1, R1, R0, R0   # 0x1022
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1026
        MOV_P            R4, 1, R7, R0, R0   # 0x102a
        LD_GLOBAL        R1, R2, 28   # 0x102e
        C_MOV            R14, R3   # 0x1032
        C_SHLI           R14, 3   # 0x1034
        ADDI48           R5, R14, 4328   # 0x1036
        LD_GLOBAL_IDX    R1, R1, R5, 0, 0   # 0x103c
        ANDI             R5, R4, 1   # 0x1040
        SETP_NE_NPI      P1, R0, R5, 0   # 0x1044
        BRA_PRED         1, L1216   # 0x1048
        MOVI48           R0, 1826150832   # 0x104c
        SHL              R4, R0, R9, R0   # 0x1052
        MOVI48           R10, 3652301664   # 0x1056
        SHR              R7, R10, R3, R0   # 0x105c
        OR               R4, R7, R4, R0   # 0x1060
        SHR              R7, R0, R13, R0   # 0x1064
        SETP_LT_U_NPI    P1, R0, R3, 32   # 0x1068
        MOV_P            R7, 1, R4, R0, R0   # 0x106c
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1070
        MOV_P            R7, 1, R10, R0, R0   # 0x1074
        LD_GLOBAL        R4, R2, 28   # 0x1078
        ADDI48           R9, R14, 4332   # 0x107c
        LD_GLOBAL_IDX    R9, R4, R9, 0, 0   # 0x1082
        ANDI             R4, R7, 1   # 0x1086
        SETP_NE_NPI      P1, R0, R4, 0   # 0x108a
        BRA_PRED         5, L12dc   # 0x108e
        ADD              R14, R9, R1, R0   # 0x1092
        C_BRA            L10a6   # 0x1096
L1098:  MOVI             R2, 2   # 0x1098
L109c:  C_ADDI           R1, 1   # 0x109c
        SETP_LT_NP       P1, R0, R1, R14   # 0x109e
        BRA_PRED         5, L12dc   # 0x10a2
L10a6:  MULI             R4, R1, 40   # 0x10a6
        LD_GLOBAL        R7, R2, 28   # 0x10aa
        LD_GLOBAL_IDX    R9, R7, R4, 0, 4   # 0x10ae
        LD_LOCAL         R0, 16   # 0x10b2
        FSUB             R9, R0, R9, R0   # 0x10b6
        LD_GLOBAL_IDX    R10, R7, R4, 0, 0   # 0x10ba
        LD_LOCAL         R0, 20   # 0x10be
        FSUB             R10, R0, R10, R0   # 0x10c2
        LD_LOCAL         R12, 28   # 0x10c6
        C_FMUL           R12, R10   # 0x10ca
        LD_LOCAL         R0, 24   # 0x10cc
        FFMA_ACC_F0      R12, R9, R0   # 0x10d0
        LD_GLOBAL_IDX    R13, R7, R4, 0, 8   # 0x10d2
        LD_LOCAL         R0, 12   # 0x10d6
        FSUB             R0, R0, R13, R0   # 0x10da
        LD_LOCAL         R11, 32   # 0x10de
        FFMA_F0          R13, R0, R11, R12   # 0x10e2
        C_FMUL           R10, R10   # 0x10e6
        FFMA_F0          R9, R9, R9, R10   # 0x10e8
        FFMA_F0          R0, R0, R0, R9   # 0x10ec
        LD_GLOBAL_IDX    R4, R7, R4, 0, 12   # 0x10f0
        FNEG_F0          R7, R4, R0, R0   # 0x10f4
        FFMA_ACC_F0      R0, R4, R7   # 0x10f8
        FNEG_F0          R0, R0, R0, R0   # 0x10fa
        FFMA_F0          R9, R13, R13, R0   # 0x10fe
        MOVI             R0, 0   # 0x1102
        SETP_LT_F_NP     P1, R0, R0, R9   # 0x1106
        MOVI             R11, 0   # 0x110a
        PXOR             P1, 1, 0   # 0x110e
        BRA_PRED         1, L109c   # 0x1110
        MOVI48           R0, 8388608   # 0x1114
        SETP_LT_U_NP     P1, R0, R9, R0   # 0x111a
        MOVI             R0, 0   # 0x111e
        MOVI             R2, 24   # 0x1122
        MOV_P            R0, 1, R2, R0, R0   # 0x1126
        C_MOV            R4, R9   # 0x112a
        MOVI48           R2, 1266679808   # 0x112c
        C_FMUL           R4, R2   # 0x1132
        C_MOV            R7, R9   # 0x1134
        MOV_P            R7, 1, R4, R0, R0   # 0x1136
        MOVI48           R2, 8388607   # 0x113a
        AND              R4, R7, R2, R0   # 0x1140
        SHRI             R7, R7, 23   # 0x1144
        SUB              R0, R7, R0, R0   # 0x1148
        ADDI             R0, R0, -127   # 0x114c
        ANDI             R7, R0, 1   # 0x1150
        SHLI             R7, R7, 23   # 0x1154
        OR               R4, R7, R4, R0   # 0x1158
        MOVI48           R2, 1065353216   # 0x115c
        C_ADD            R4, R2   # 0x1162
        RSQRT_F32        R7, R4, R0, R0   # 0x1164
        C_MOV            R10, R4   # 0x1168
        C_FMUL           R10, R7   # 0x116a
        MOVI48           R2, 1056964608   # 0x116c
        C_FMUL           R7, R2   # 0x1172
        FNEG_F0          R12, R10, R0, R0   # 0x1174
        FFMA_F0          R12, R12, R7, R2   # 0x1178
        FFMA_ACC_F0      R10, R10, R12   # 0x117c
        FNEG_F0          R2, R10, R0, R0   # 0x117e
        FFMA_F0          R2, R2, R10, R4   # 0x1182
        FFMA_F0          R4, R7, R12, R7   # 0x1186
        FFMA_F0          R2, R2, R4, R10   # 0x118a
        ANDI             R0, R0, 1022   # 0x118e
        SHLI             R0, R0, 22   # 0x1192
        ADD              R0, R2, R0, R0   # 0x1196
        MOVI48           R12, 2139095040   # 0x119a
        SETP_EQ_NP       P1, R0, R9, R12   # 0x11a0
        MOV_P            R0, 1, R9, R0, R0   # 0x11a4
        MOVI48           R10, 2147483647   # 0x11a8
        AND              R2, R9, R10, R0   # 0x11ae
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x11b2
        MOV_P            R0, 1, R9, R0, R0   # 0x11b6
        SETP_LT_NPI      P1, R0, R9, 0   # 0x11ba
        C_MOV            R4, R0   # 0x11be
        MOV_P            R4, 1, R10, R0, R0   # 0x11c0
        SETP_NE_NPI      P1, R0, R2, 0   # 0x11c4
        MOV_P            R0, 1, R4, R0, R0   # 0x11c8
        SETP_LT_U_NP     P1, R0, R12, R2   # 0x11cc
        MOV_P            R0, 1, R10, R0, R0   # 0x11d0
        FNEG_F0          R2, R13, R0, R0   # 0x11d4
        FSUB             R4, R0, R13, R0   # 0x11d8
        FSUB             R9, R2, R0, R0   # 0x11dc
        MOVI48           R2, 953267991   # 0x11e0
        SETP_LE_F_NP     P1, R0, R9, R2   # 0x11e6
        MOV_P            R9, 1, R4, R0, R0   # 0x11ea
        SETP_LT_F_NP     P1, R0, R2, R9   # 0x11ee
        PXOR             P1, 1, 0   # 0x11f2
        BRA_PRED         1, L1098   # 0x11f4
        LD_LOCAL         R0, 36   # 0x11f8
        SETP_LT_F_NP     P1, R0, R9, R0   # 0x11fc
        PXOR             P1, 1, 0   # 0x1200
        MOVI             R2, 2   # 0x1202
        BRA_PRED         1, L109c   # 0x1206
        ST_LOCAL         R9, 36   # 0x120a
        ST_LOCAL         R1, 44   # 0x120e
        BRA              L109c   # 0x1212
L1216:  LD_GLOBAL        R14, R2, 28   # 0x1216
        MULI             R9, R1, 24   # 0x121a
        ADDI             R0, R9, 2832   # 0x121e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x1222
        ADDI             R2, R9, 2820   # 0x1226
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x122a
        C_FADD           R2, R0   # 0x122e
        ADDI             R13, R3, 1   # 0x1230
        MULI             R3, R13, 24   # 0x1234
        ADDI             R0, R3, 2832   # 0x1238
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x123c
        ADDI             R4, R3, 2820   # 0x1240
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x1244
        C_FADD           R4, R0   # 0x1248
        ADDI             R0, R3, 2828   # 0x124a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x124e
        ADDI             R7, R3, 2816   # 0x1252
        LD_GLOBAL_IDX    R7, R14, R7, 0, 0   # 0x1256
        C_FADD           R7, R0   # 0x125a
        ADDI             R0, R9, 2828   # 0x125c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x1260
        ADDI             R10, R9, 2816   # 0x1264
        LD_GLOBAL_IDX    R10, R14, R10, 0, 0   # 0x1268
        C_FADD           R10, R0   # 0x126c
        LD_LOCAL         R12, 28   # 0x126e
        C_MOV            R0, R12   # 0x1272
        C_FMUL           R0, R10   # 0x1274
        C_MOV            R10, R12   # 0x1276
        C_FMUL           R10, R7   # 0x1278
        LD_LOCAL         R7, 24   # 0x127a
        FFMA_F0          R4, R7, R4, R10   # 0x127e
        FFMA_ACC_F0      R0, R7, R2   # 0x1282
        ADDI             R2, R9, 2836   # 0x1284
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x1288
        ADDI             R7, R9, 2824   # 0x128c
        LD_GLOBAL_IDX    R7, R14, R7, 0, 0   # 0x1290
        C_FADD           R7, R2   # 0x1294
        LD_LOCAL         R10, 32   # 0x1296
        FFMA_F0          R9, R10, R7, R0   # 0x129a
        ADDI             R0, R3, 2836   # 0x129e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x12a2
        ADDI             R2, R3, 2824   # 0x12a6
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x12aa
        C_FADD           R2, R0   # 0x12ae
        FFMA_F0          R14, R10, R2, R4   # 0x12b0
        MOVI             R0, 23   # 0x12b4
        SETP_LT_NP       P1, R0, R0, R8   # 0x12b8
        SETP_LT_F_NP     P2, R0, R9, R14   # 0x12bc
        C_MOV            R3, R13   # 0x12c0
        MOV_P            R3, 2, R1, R0, R0   # 0x12c2
        BRA_PRED         1, L12d8   # 0x12c6
        SETP_LT_F_NP     P1, R0, R9, R14   # 0x12ca
        MOV_P            R1, 1, R13, R0, R0   # 0x12ce
        ST_GLOBAL_IDX    R1, R15, R8, 1, 0   # 0x12d2
        C_ADDI           R8, 1   # 0x12d6
L12d8:  MOVI             R2, 2   # 0x12d8
L12dc:  SETP_NE_NPI      P1, R0, R5, 0   # 0x12dc
        BRA_PRED         1, L0efc   # 0x12e0
L12e4:  SETP_EQ_NPI      P1, R0, R8, 0   # 0x12e4
        BRA_PRED         1, L12f8   # 0x12e8
        ADDI             R8, R8, -1   # 0x12ec
        LD_GLOBAL_IDX    R3, R15, R8, 1, 0   # 0x12f0
        BRA              L0efc   # 0x12f4
L12f8:  LD_LOCAL         R0, 28   # 0x12f8
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x12fc
        PXOR             P1, 1, 0   # 0x1300
        BRA_PRED         1, L158a   # 0x1302
        MOVI48           R0, 3212836864   # 0x1306
        LD_LOCAL         R1, 20   # 0x130c
        FSUB             R14, R0, R1, R0   # 0x1310
        MOVI48           R0, 8388608   # 0x1314
        LD_LOCAL         R12, 68   # 0x131a
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x131e
        ST_PRED_LOCAL    2, 188   # 0x1322
        MOVI48           R8, 8388608   # 0x1326
        C_MOV            R1, R12   # 0x132c
        LD_LOCAL         R0, 108   # 0x132e
        MOV_P            R1, 1, R0, R0, R0   # 0x1332
        MOVI48           R0, 8388607   # 0x1336
        AND              R0, R1, R0, R0   # 0x133c
        MOVI48           R10, 8388607   # 0x1340
        MOVI48           R9, 1065353216   # 0x1346
        C_OR             R0, R9   # 0x134c
        RCP_F32          R2, R0, R0, R0   # 0x134e
        FNEG_F0          R5, R0, R0, R0   # 0x1352
        FFMA_F0          R4, R5, R2, R9   # 0x1356
        FFMA_ACC_F0      R2, R2, R4   # 0x135a
        FABS_F0          R4, R14, R0, R0   # 0x135c
        MOVI48           R3, 1266679808   # 0x1360
        C_FMUL           R4, R3   # 0x1366
        FFMA_F0          R6, R5, R2, R9   # 0x1368
        FFMA_F0          R7, R2, R6, R2   # 0x136c
        MOVI48           R2, 2147483647   # 0x1370
        AND              R2, R14, R2, R0   # 0x1376
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x137a
        ST_PRED_LOCAL    2, 192   # 0x137e
        C_MOV            R8, R2   # 0x1382
        MOV_P            R8, 1, R4, R0, R0   # 0x1384
        AND              R4, R8, R10, R0   # 0x1388
        OR               R6, R4, R9, R0   # 0x138c
        C_MOV            R4, R6   # 0x1390
        C_FMUL           R4, R7   # 0x1392
        FFMA_F0          R9, R5, R4, R6   # 0x1394
        FFMA_ACC_F0      R4, R9, R7   # 0x1398
        ADDI             R7, R4, -1   # 0x139a
        FSUB             R9, R4, R7, R0   # 0x139e
        MOVI48           R3, 1056964608   # 0x13a2
        C_FMUL           R9, R3   # 0x13a8
        FFMA_F0          R10, R5, R4, R6   # 0x13aa
        FFMA_F0          R0, R0, R9, R10   # 0x13ae
        ANDI             R9, R4, 1   # 0x13b2
        SETP_NE_NPI      P2, R0, R9, 0   # 0x13b6
        C_MOV            R9, R4   # 0x13ba
        MOV_P            R9, 2, R7, R0, R0   # 0x13bc
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x13c0
        C_MOV            R11, R4   # 0x13c4
        MOV_P            R11, 1, R9, R0, R0   # 0x13c6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x13ca
        MOV_P            R11, 1, R7, R0, R0   # 0x13ce
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x13d2
        C_MOV            R9, R4   # 0x13d6
        MOV_P            R9, 1, R11, R0, R0   # 0x13d8
        ADDI             R0, R4, 1   # 0x13dc
        FSUB             R4, R0, R4, R0   # 0x13e0
        C_FMUL           R4, R3   # 0x13e4
        C_MOV            R7, R9   # 0x13e6
        MOV_P            R7, 2, R0, R0, R0   # 0x13e8
        FFMA_F0          R4, R5, R4, R10   # 0x13ec
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x13f0
        C_MOV            R11, R9   # 0x13f4
        MOV_P            R11, 1, R7, R0, R0   # 0x13f6
        MOVI             R13, 0   # 0x13fa
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x13fe
        MOV_P            R11, 1, R0, R0, R0   # 0x1402
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1406
        MOV_P            R9, 1, R11, R0, R0   # 0x140a
        SHRI             R0, R1, 23   # 0x140e
        MOVI             R1, 0   # 0x1412
        MOVI             R4, 0   # 0x1416
        MOVI             R3, 24   # 0x141a
        LD_PRED_LOCAL    2, 188   # 0x141e
        MOV_P            R4, 1, R3, R0, R0   # 0x1422
        SUB              R0, R4, R0, R0   # 0x1426
        SHRI             R4, R8, 23   # 0x142a
        MOVI             R7, 0   # 0x142e
        LD_PRED_LOCAL    2, 192   # 0x1432
        MOV_P            R7, 1, R3, R0, R0   # 0x1436
        C_SUB            R4, R7   # 0x143a
        ADD              R0, R4, R0, R0   # 0x143c
        SHRI             R4, R9, 23   # 0x1440
        ADD              R0, R4, R0, R0   # 0x1444
        MOVI             R8, 1   # 0x1448
        SUB              R4, R8, R0, R0   # 0x144c
        SETP_LT_NP       P1, R0, R3, R4   # 0x1450
        ST_PRED_LOCAL    2, 188   # 0x1454
        MOV_P            R4, 1, R3, R0, R0   # 0x1458
        FFMA_ACC_F0      R6, R5, R9   # 0x145c
        MOVI48           R3, 8388607   # 0x145e
        AND              R7, R9, R3, R0   # 0x1464
        ADDI             R5, R4, -1   # 0x1468
        SHL              R5, R8, R5, R0   # 0x146c
        C_SHL            R8, R4   # 0x1470
        ADDI             R8, R8, -1   # 0x1472
        MOVI48           R3, 8388608   # 0x1476
        OR               R9, R7, R3, R0   # 0x147c
        AND              R8, R9, R8, R0   # 0x1480
        SETP_LT_U_NP     P1, R0, R5, R8   # 0x1484
        ST_PRED_LOCAL    2, 192   # 0x1488
        MOVI48           R10, 1065353216   # 0x148c
        SETP_EQ_NP       P1, R0, R8, R5   # 0x1492
        ST_PRED_LOCAL    2, 196   # 0x1496
        SHR              R5, R9, R4, R0   # 0x149a
        ANDI             R4, R5, 1   # 0x149e
        SETP_NE_NPI      P1, R0, R4, 0   # 0x14a2
        ST_PRED_LOCAL    2, 200   # 0x14a6
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x14aa
        ST_PRED_LOCAL    2, 204   # 0x14ae
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x14b2
        LD_PRED_LOCAL    4, 196   # 0x14b6
        PAND             P1, 1, 2   # 0x14ba
        LD_PRED_LOCAL    4, 200   # 0x14bc
        POR              P1, 2, 1   # 0x14c0
        LD_PRED_LOCAL    4, 192   # 0x14c2
        PAND             P1, 2, 1   # 0x14c6
        ADDI             R0, R0, -127   # 0x14c8
        SHLI             R4, R0, 23   # 0x14cc
        C_OR             R4, R7   # 0x14d0
        LD_PRED_LOCAL    4, 188   # 0x14d2
        POR              P1, 2, 1   # 0x14d6
        C_ADD            R4, R10   # 0x14d8
        ADDI_P           R5, 1, R5, 1   # 0x14da
        LD_PRED_LOCAL    2, 188   # 0x14de
        MOV_P            R5, 1, R1, R0, R0   # 0x14e2
        MOVI48           R3, 4294967169   # 0x14e6
        SETP_LT_NP       P1, R0, R3, R0   # 0x14ec
        MOV_P            R5, 1, R4, R0, R0   # 0x14f0
        LD_LOCAL         R3, 28   # 0x14f4
        XOR              R3, R14, R3, R0   # 0x14f8
        MOVI48           R4, 2147483648   # 0x14fc
        C_AND            R3, R4   # 0x1502
        MOVI             R4, 127   # 0x1504
        SETP_LT_NP       P1, R0, R4, R0   # 0x1508
        MOVI48           R4, 2139095040   # 0x150c
        MOV_P            R5, 1, R4, R0, R0   # 0x1512
        SETP_EQ_NP       P1, R0, R12, R4   # 0x1516
        MOV_P            R5, 1, R1, R0, R0   # 0x151a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x151e
        MOV_P            R5, 2, R1, R0, R0   # 0x1522
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x1526
        MOV_P            R5, 2, R4, R0, R0   # 0x152a
        SETP_EQ_NP       P2, R0, R2, R4   # 0x152e
        MOV_P            R5, 2, R4, R0, R0   # 0x1532
        OR               R3, R5, R3, R0   # 0x1536
        C_MOV            R0, R3   # 0x153a
        MOVI48           R5, 2147483647   # 0x153c
        MOV_P            R0, 1, R5, R0, R0   # 0x1542
        MOV_P            R3, 2, R0, R0, R0   # 0x1546
        OR               R0, R2, R12, R0   # 0x154a
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x154e
        ST_PRED_LOCAL    2, 188   # 0x1552
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x1556
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x155a
        MOVI48           R0, 2147483647   # 0x155e
        MOV_P            R3, 1, R0, R0, R0   # 0x1564
        MOV_P            R3, 2, R0, R0, R0   # 0x1568
        LD_PRED_LOCAL    2, 188   # 0x156c
        MOV_P            R3, 1, R0, R0, R0   # 0x1570
        MOVI48           R2, 4294967295   # 0x1574
        LD_LOCAL         R0, 36   # 0x157a
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x157e
        BRA_PRED         1, L1804   # 0x1582
        BRA              L180a   # 0x1586
L158a:  MOVI48           R0, 8388608   # 0x158a
        LD_LOCAL         R13, 68   # 0x1590
        SETP_LT_U_NP     P1, R0, R13, R0   # 0x1594
        ST_PRED_LOCAL    2, 188   # 0x1598
        MOVI48           R8, 8388608   # 0x159c
        C_MOV            R1, R13   # 0x15a2
        LD_LOCAL         R0, 108   # 0x15a4
        MOV_P            R1, 1, R0, R0, R0   # 0x15a8
        MOVI48           R0, 8388607   # 0x15ac
        AND              R0, R1, R0, R0   # 0x15b2
        MOVI48           R10, 8388607   # 0x15b6
        MOVI48           R9, 1065353216   # 0x15bc
        C_OR             R0, R9   # 0x15c2
        RCP_F32          R2, R0, R0, R0   # 0x15c4
        FNEG_F0          R5, R0, R0, R0   # 0x15c8
        FFMA_F0          R3, R5, R2, R9   # 0x15cc
        FFMA_ACC_F0      R2, R2, R3   # 0x15d0
        LD_LOCAL         R3, 20   # 0x15d2
        FSUB             R12, R9, R3, R0   # 0x15d6
        FABS_F0          R4, R12, R0, R0   # 0x15da
        MOVI48           R3, 1266679808   # 0x15de
        C_FMUL           R4, R3   # 0x15e4
        FFMA_F0          R6, R5, R2, R9   # 0x15e6
        FFMA_F0          R7, R2, R6, R2   # 0x15ea
        MOVI48           R2, 2147483647   # 0x15ee
        AND              R2, R12, R2, R0   # 0x15f4
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x15f8
        ST_PRED_LOCAL    2, 192   # 0x15fc
        C_MOV            R8, R2   # 0x1600
        MOV_P            R8, 1, R4, R0, R0   # 0x1602
        AND              R4, R8, R10, R0   # 0x1606
        OR               R6, R4, R9, R0   # 0x160a
        C_MOV            R4, R6   # 0x160e
        C_FMUL           R4, R7   # 0x1610
        FFMA_F0          R9, R5, R4, R6   # 0x1612
        FFMA_ACC_F0      R4, R9, R7   # 0x1616
        ADDI             R7, R4, -1   # 0x1618
        FSUB             R9, R4, R7, R0   # 0x161c
        MOVI48           R3, 1056964608   # 0x1620
        C_FMUL           R9, R3   # 0x1626
        FFMA_F0          R10, R5, R4, R6   # 0x1628
        FFMA_F0          R0, R0, R9, R10   # 0x162c
        ANDI             R9, R4, 1   # 0x1630
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1634
        C_MOV            R9, R4   # 0x1638
        MOV_P            R9, 2, R7, R0, R0   # 0x163a
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x163e
        C_MOV            R11, R4   # 0x1642
        MOV_P            R11, 1, R9, R0, R0   # 0x1644
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1648
        MOV_P            R11, 1, R7, R0, R0   # 0x164c
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1650
        C_MOV            R9, R4   # 0x1654
        MOV_P            R9, 1, R11, R0, R0   # 0x1656
        ADDI             R0, R4, 1   # 0x165a
        FSUB             R4, R0, R4, R0   # 0x165e
        C_FMUL           R4, R3   # 0x1662
        C_MOV            R7, R9   # 0x1664
        MOV_P            R7, 2, R0, R0, R0   # 0x1666
        FFMA_F0          R4, R5, R4, R10   # 0x166a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x166e
        C_MOV            R11, R9   # 0x1672
        MOV_P            R11, 1, R7, R0, R0   # 0x1674
        MOVI             R14, 0   # 0x1678
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x167c
        MOV_P            R11, 1, R0, R0, R0   # 0x1680
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x1684
        MOV_P            R9, 1, R11, R0, R0   # 0x1688
        SHRI             R0, R1, 23   # 0x168c
        MOVI             R1, 0   # 0x1690
        MOVI             R3, 24   # 0x1694
        LD_PRED_LOCAL    2, 188   # 0x1698
        MOV_P            R1, 1, R3, R0, R0   # 0x169c
        SUB              R0, R1, R0, R0   # 0x16a0
        SHRI             R1, R8, 23   # 0x16a4
        MOVI             R4, 0   # 0x16a8
        LD_PRED_LOCAL    2, 192   # 0x16ac
        MOV_P            R4, 1, R3, R0, R0   # 0x16b0
        C_SUB            R1, R4   # 0x16b4
        ADD              R0, R1, R0, R0   # 0x16b6
        SHRI             R1, R9, 23   # 0x16ba
        ADD              R0, R1, R0, R0   # 0x16be
        MOVI             R1, 1   # 0x16c2
        SUB              R4, R1, R0, R0   # 0x16c6
        SETP_LT_NP       P1, R0, R3, R4   # 0x16ca
        ST_PRED_LOCAL    2, 188   # 0x16ce
        MOV_P            R4, 1, R3, R0, R0   # 0x16d2
        FFMA_ACC_F0      R6, R5, R9   # 0x16d6
        MOVI48           R3, 8388607   # 0x16d8
        AND              R7, R9, R3, R0   # 0x16de
        ADDI             R5, R4, -1   # 0x16e2
        SHL              R5, R1, R5, R0   # 0x16e6
        SHL              R8, R1, R4, R0   # 0x16ea
        ADDI             R8, R8, -1   # 0x16ee
        MOVI48           R3, 8388608   # 0x16f2
        OR               R9, R7, R3, R0   # 0x16f8
        AND              R8, R9, R8, R0   # 0x16fc
        SETP_LT_U_NP     P1, R0, R5, R8   # 0x1700
        ST_PRED_LOCAL    2, 192   # 0x1704
        MOVI48           R10, 1065353216   # 0x1708
        SETP_EQ_NP       P1, R0, R8, R5   # 0x170e
        ST_PRED_LOCAL    2, 196   # 0x1712
        SHR              R5, R9, R4, R0   # 0x1716
        ANDI             R4, R5, 1   # 0x171a
        SETP_NE_NPI      P1, R0, R4, 0   # 0x171e
        ST_PRED_LOCAL    2, 200   # 0x1722
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x1726
        ST_PRED_LOCAL    2, 204   # 0x172a
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x172e
        LD_PRED_LOCAL    4, 196   # 0x1732
        PAND             P1, 1, 2   # 0x1736
        LD_PRED_LOCAL    4, 200   # 0x1738
        POR              P1, 2, 1   # 0x173c
        LD_PRED_LOCAL    4, 192   # 0x173e
        PAND             P1, 2, 1   # 0x1742
        ADDI             R0, R0, -127   # 0x1744
        SHLI             R4, R0, 23   # 0x1748
        C_OR             R4, R7   # 0x174c
        LD_PRED_LOCAL    4, 188   # 0x174e
        POR              P1, 2, 1   # 0x1752
        C_ADD            R4, R10   # 0x1754
        ADDI_P           R5, 1, R5, 1   # 0x1756
        LD_PRED_LOCAL    2, 188   # 0x175a
        MOV_P            R5, 1, R14, R0, R0   # 0x175e
        MOVI48           R3, 4294967169   # 0x1762
        SETP_LT_NP       P1, R0, R3, R0   # 0x1768
        MOV_P            R5, 1, R4, R0, R0   # 0x176c
        MOVI             R3, 127   # 0x1770
        SETP_LT_NP       P1, R0, R3, R0   # 0x1774
        MOVI48           R4, 2139095040   # 0x1778
        MOV_P            R5, 1, R4, R0, R0   # 0x177e
        SETP_EQ_NP       P1, R0, R13, R4   # 0x1782
        MOV_P            R5, 1, R14, R0, R0   # 0x1786
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x178a
        MOV_P            R5, 2, R14, R0, R0   # 0x178e
        LD_LOCAL         R0, 28   # 0x1792
        XOR              R0, R12, R0, R0   # 0x1796
        MOVI48           R3, 2147483648   # 0x179a
        C_AND            R0, R3   # 0x17a0
        SETP_EQ_NPI      P2, R0, R13, 0   # 0x17a2
        MOV_P            R5, 2, R4, R0, R0   # 0x17a6
        SETP_EQ_NP       P2, R0, R2, R4   # 0x17aa
        MOV_P            R5, 2, R4, R0, R0   # 0x17ae
        OR               R3, R5, R0, R0   # 0x17b2
        C_MOV            R0, R3   # 0x17b6
        MOVI48           R5, 2147483647   # 0x17b8
        MOV_P            R0, 1, R5, R0, R0   # 0x17be
        MOV_P            R3, 2, R0, R0, R0   # 0x17c2
        OR               R0, R2, R13, R0   # 0x17c6
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x17ca
        ST_PRED_LOCAL    2, 188   # 0x17ce
        SETP_LT_U_NP     P2, R0, R4, R13   # 0x17d2
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x17d6
        MOVI48           R0, 2147483647   # 0x17da
        MOV_P            R3, 1, R0, R0, R0   # 0x17e0
        MOV_P            R3, 2, R0, R0, R0   # 0x17e4
        LD_PRED_LOCAL    2, 188   # 0x17e8
        MOV_P            R3, 1, R0, R0, R0   # 0x17ec
        LD_LOCAL         R0, 36   # 0x17f0
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x17f4
        PXOR             P1, 1, 0   # 0x17f8
        MOVI48           R2, 4294967295   # 0x17fa
        BRA_PRED         1, L180a   # 0x1800
L1804:  ST_LOCAL         R3, 36   # 0x1804
        C_MOV            R2, R1   # 0x1808
L180a:  ST_LOCAL         R2, 48   # 0x180a
        LD_LOCAL         R0, 24   # 0x180e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1812
        PXOR             P1, 1, 0   # 0x1816
        BRA_PRED         1, L1a94   # 0x1818
        MOVI48           R0, 3212836864   # 0x181c
        LD_LOCAL         R1, 16   # 0x1822
        FSUB             R12, R0, R1, R0   # 0x1826
        MOVI48           R0, 8388608   # 0x182a
        LD_LOCAL         R14, 64   # 0x1830
        SETP_LT_U_NP     P1, R0, R14, R0   # 0x1834
        ST_PRED_LOCAL    2, 188   # 0x1838
        MOVI48           R8, 8388608   # 0x183c
        C_MOV            R5, R14   # 0x1842
        LD_LOCAL         R0, 104   # 0x1844
        MOV_P            R5, 1, R0, R0, R0   # 0x1848
        MOVI48           R0, 8388607   # 0x184c
        AND              R0, R5, R0, R0   # 0x1852
        MOVI48           R9, 8388607   # 0x1856
        C_OR             R0, R10   # 0x185c
        RCP_F32          R2, R0, R0, R0   # 0x185e
        FNEG_F0          R3, R0, R0, R0   # 0x1862
        FFMA_F0          R4, R3, R2, R10   # 0x1866
        FFMA_ACC_F0      R2, R2, R4   # 0x186a
        FABS_F0          R4, R12, R0, R0   # 0x186c
        MOVI48           R1, 1266679808   # 0x1870
        C_FMUL           R4, R1   # 0x1876
        FFMA_F0          R6, R3, R2, R10   # 0x1878
        FFMA_F0          R7, R2, R6, R2   # 0x187c
        MOVI48           R1, 2147483647   # 0x1880
        AND              R2, R12, R1, R0   # 0x1886
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x188a
        ST_PRED_LOCAL    2, 192   # 0x188e
        C_MOV            R8, R2   # 0x1892
        MOV_P            R8, 1, R4, R0, R0   # 0x1894
        AND              R4, R8, R9, R0   # 0x1898
        OR               R6, R4, R10, R0   # 0x189c
        C_MOV            R4, R6   # 0x18a0
        C_FMUL           R4, R7   # 0x18a2
        FFMA_F0          R9, R3, R4, R6   # 0x18a4
        FFMA_ACC_F0      R4, R9, R7   # 0x18a8
        ADDI             R7, R4, -1   # 0x18aa
        FSUB             R9, R4, R7, R0   # 0x18ae
        MOVI48           R1, 1056964608   # 0x18b2
        C_FMUL           R9, R1   # 0x18b8
        FFMA_F0          R10, R3, R4, R6   # 0x18ba
        FFMA_F0          R0, R0, R9, R10   # 0x18be
        ANDI             R9, R4, 1   # 0x18c2
        SETP_NE_NPI      P2, R0, R9, 0   # 0x18c6
        C_MOV            R9, R4   # 0x18ca
        MOV_P            R9, 2, R7, R0, R0   # 0x18cc
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x18d0
        C_MOV            R11, R4   # 0x18d4
        MOV_P            R11, 1, R9, R0, R0   # 0x18d6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x18da
        MOV_P            R11, 1, R7, R0, R0   # 0x18de
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x18e2
        C_MOV            R9, R4   # 0x18e6
        MOV_P            R9, 1, R11, R0, R0   # 0x18e8
        ADDI             R0, R4, 1   # 0x18ec
        FSUB             R4, R0, R4, R0   # 0x18f0
        C_FMUL           R4, R1   # 0x18f4
        C_MOV            R7, R9   # 0x18f6
        MOV_P            R7, 2, R0, R0, R0   # 0x18f8
        FFMA_F0          R4, R3, R4, R10   # 0x18fc
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x1900
        C_MOV            R11, R9   # 0x1904
        MOV_P            R11, 1, R7, R0, R0   # 0x1906
        MOVI             R13, 0   # 0x190a
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x190e
        MOV_P            R11, 1, R0, R0, R0   # 0x1912
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1916
        MOVI48           R10, 1065353216   # 0x191a
        MOV_P            R9, 1, R11, R0, R0   # 0x1920
        SHRI             R0, R5, 23   # 0x1924
        MOVI             R4, 0   # 0x1928
        MOVI             R1, 24   # 0x192c
        LD_PRED_LOCAL    2, 188   # 0x1930
        MOV_P            R4, 1, R1, R0, R0   # 0x1934
        SUB              R0, R4, R0, R0   # 0x1938
        SHRI             R4, R8, 23   # 0x193c
        MOVI             R5, 0   # 0x1940
        LD_PRED_LOCAL    2, 192   # 0x1944
        MOV_P            R5, 1, R1, R0, R0   # 0x1948
        C_SUB            R4, R5   # 0x194c
        ADD              R0, R4, R0, R0   # 0x194e
        SHRI             R4, R9, 23   # 0x1952
        ADD              R0, R4, R0, R0   # 0x1956
        MOVI             R7, 1   # 0x195a
        SUB              R4, R7, R0, R0   # 0x195e
        SETP_LT_NP       P1, R0, R1, R4   # 0x1962
        ST_PRED_LOCAL    2, 188   # 0x1966
        MOV_P            R4, 1, R1, R0, R0   # 0x196a
        FFMA_F0          R5, R3, R9, R6   # 0x196e
        MOVI48           R1, 8388607   # 0x1972
        AND              R6, R9, R1, R0   # 0x1978
        ADDI             R3, R4, -1   # 0x197c
        SHL              R3, R7, R3, R0   # 0x1980
        C_SHL            R7, R4   # 0x1984
        ADDI             R7, R7, -1   # 0x1986
        MOVI48           R1, 8388608   # 0x198a
        OR               R8, R6, R1, R0   # 0x1990
        AND              R7, R8, R7, R0   # 0x1994
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x1998
        ST_PRED_LOCAL    2, 192   # 0x199c
        SETP_EQ_NP       P1, R0, R7, R3   # 0x19a0
        ST_PRED_LOCAL    2, 196   # 0x19a4
        SHR              R3, R8, R4, R0   # 0x19a8
        ANDI             R4, R3, 1   # 0x19ac
        SETP_NE_NPI      P1, R0, R4, 0   # 0x19b0
        ST_PRED_LOCAL    2, 200   # 0x19b4
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x19b8
        ST_PRED_LOCAL    2, 204   # 0x19bc
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x19c0
        LD_PRED_LOCAL    4, 196   # 0x19c4
        PAND             P1, 1, 2   # 0x19c8
        LD_PRED_LOCAL    4, 200   # 0x19ca
        POR              P1, 2, 1   # 0x19ce
        LD_PRED_LOCAL    4, 192   # 0x19d0
        PAND             P1, 2, 1   # 0x19d4
        ADDI             R0, R0, -127   # 0x19d6
        SHLI             R4, R0, 23   # 0x19da
        C_OR             R4, R6   # 0x19de
        LD_PRED_LOCAL    4, 188   # 0x19e0
        POR              P1, 2, 1   # 0x19e4
        C_ADD            R4, R10   # 0x19e6
        ADDI_P           R3, 1, R3, 1   # 0x19e8
        LD_PRED_LOCAL    2, 188   # 0x19ec
        MOV_P            R3, 1, R13, R0, R0   # 0x19f0
        MOVI48           R1, 4294967169   # 0x19f4
        SETP_LT_NP       P1, R0, R1, R0   # 0x19fa
        MOV_P            R3, 1, R4, R0, R0   # 0x19fe
        MOVI             R1, 127   # 0x1a02
        SETP_LT_NP       P1, R0, R1, R0   # 0x1a06
        MOVI48           R4, 2139095040   # 0x1a0a
        MOV_P            R3, 1, R4, R0, R0   # 0x1a10
        SETP_EQ_NP       P1, R0, R14, R4   # 0x1a14
        MOV_P            R3, 1, R13, R0, R0   # 0x1a18
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1a1c
        MOV_P            R3, 2, R13, R0, R0   # 0x1a20
        LD_LOCAL         R0, 24   # 0x1a24
        XOR              R0, R12, R0, R0   # 0x1a28
        MOVI48           R1, 2147483648   # 0x1a2c
        C_AND            R0, R1   # 0x1a32
        SETP_EQ_NPI      P2, R0, R14, 0   # 0x1a34
        MOV_P            R3, 2, R4, R0, R0   # 0x1a38
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1a3c
        MOV_P            R3, 2, R4, R0, R0   # 0x1a40
        C_OR             R3, R0   # 0x1a44
        C_MOV            R0, R3   # 0x1a46
        MOVI48           R1, 2147483647   # 0x1a48
        MOV_P            R0, 1, R1, R0, R0   # 0x1a4e
        MOV_P            R3, 2, R0, R0, R0   # 0x1a52
        OR               R0, R2, R14, R0   # 0x1a56
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1a5a
        ST_PRED_LOCAL    2, 188   # 0x1a5e
        SETP_LT_U_NP     P2, R0, R4, R14   # 0x1a62
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1a66
        MOVI48           R0, 2147483647   # 0x1a6a
        MOV_P            R3, 1, R0, R0, R0   # 0x1a70
        MOV_P            R3, 2, R0, R0, R0   # 0x1a74
        LD_PRED_LOCAL    2, 188   # 0x1a78
        MOV_P            R3, 1, R0, R0, R0   # 0x1a7c
        MOVI             R1, 2   # 0x1a80
        LD_LOCAL         R0, 36   # 0x1a84
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x1a88
        BRA_PRED         1, L1d04   # 0x1a8c
        BRA              L1d0c   # 0x1a90
L1a94:  MOVI48           R0, 8388608   # 0x1a94
        LD_LOCAL         R12, 64   # 0x1a9a
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x1a9e
        ST_PRED_LOCAL    2, 188   # 0x1aa2
        MOVI48           R8, 8388608   # 0x1aa6
        C_MOV            R5, R12   # 0x1aac
        LD_LOCAL         R0, 104   # 0x1aae
        MOV_P            R5, 1, R0, R0, R0   # 0x1ab2
        MOVI48           R0, 8388607   # 0x1ab6
        AND              R0, R5, R0, R0   # 0x1abc
        MOVI48           R9, 8388607   # 0x1ac0
        C_OR             R0, R10   # 0x1ac6
        RCP_F32          R1, R0, R0, R0   # 0x1ac8
        FNEG_F0          R3, R0, R0, R0   # 0x1acc
        FFMA_F0          R2, R3, R1, R10   # 0x1ad0
        FFMA_ACC_F0      R1, R1, R2   # 0x1ad4
        LD_LOCAL         R2, 16   # 0x1ad6
        FSUB             R13, R10, R2, R0   # 0x1ada
        FABS_F0          R4, R13, R0, R0   # 0x1ade
        MOVI48           R2, 1266679808   # 0x1ae2
        C_FMUL           R4, R2   # 0x1ae8
        FFMA_F0          R6, R3, R1, R10   # 0x1aea
        FFMA_F0          R7, R1, R6, R1   # 0x1aee
        MOVI48           R1, 2147483647   # 0x1af2
        AND              R1, R13, R1, R0   # 0x1af8
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x1afc
        ST_PRED_LOCAL    2, 192   # 0x1b00
        C_MOV            R8, R1   # 0x1b04
        MOV_P            R8, 1, R4, R0, R0   # 0x1b06
        AND              R4, R8, R9, R0   # 0x1b0a
        OR               R6, R4, R10, R0   # 0x1b0e
        C_MOV            R4, R6   # 0x1b12
        C_FMUL           R4, R7   # 0x1b14
        FFMA_F0          R9, R3, R4, R6   # 0x1b16
        FFMA_ACC_F0      R4, R9, R7   # 0x1b1a
        ADDI             R7, R4, -1   # 0x1b1c
        FSUB             R9, R4, R7, R0   # 0x1b20
        MOVI48           R2, 1056964608   # 0x1b24
        C_FMUL           R9, R2   # 0x1b2a
        FFMA_F0          R10, R3, R4, R6   # 0x1b2c
        FFMA_F0          R0, R0, R9, R10   # 0x1b30
        ANDI             R9, R4, 1   # 0x1b34
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1b38
        C_MOV            R9, R4   # 0x1b3c
        MOV_P            R9, 2, R7, R0, R0   # 0x1b3e
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x1b42
        C_MOV            R11, R4   # 0x1b46
        MOV_P            R11, 1, R9, R0, R0   # 0x1b48
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1b4c
        MOV_P            R11, 1, R7, R0, R0   # 0x1b50
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1b54
        C_MOV            R9, R4   # 0x1b58
        MOV_P            R9, 1, R11, R0, R0   # 0x1b5a
        ADDI             R0, R4, 1   # 0x1b5e
        FSUB             R4, R0, R4, R0   # 0x1b62
        C_FMUL           R4, R2   # 0x1b66
        C_MOV            R7, R9   # 0x1b68
        MOV_P            R7, 2, R0, R0, R0   # 0x1b6a
        FFMA_F0          R4, R3, R4, R10   # 0x1b6e
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x1b72
        C_MOV            R11, R9   # 0x1b76
        MOV_P            R11, 1, R7, R0, R0   # 0x1b78
        MOVI             R14, 0   # 0x1b7c
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x1b80
        MOV_P            R11, 1, R0, R0, R0   # 0x1b84
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x1b88
        MOVI48           R10, 1065353216   # 0x1b8c
        MOV_P            R9, 1, R11, R0, R0   # 0x1b92
        SHRI             R0, R5, 23   # 0x1b96
        MOVI             R4, 0   # 0x1b9a
        MOVI             R2, 24   # 0x1b9e
        LD_PRED_LOCAL    2, 188   # 0x1ba2
        MOV_P            R4, 1, R2, R0, R0   # 0x1ba6
        SUB              R0, R4, R0, R0   # 0x1baa
        SHRI             R4, R8, 23   # 0x1bae
        MOVI             R5, 0   # 0x1bb2
        LD_PRED_LOCAL    2, 192   # 0x1bb6
        MOV_P            R5, 1, R2, R0, R0   # 0x1bba
        C_SUB            R4, R5   # 0x1bbe
        ADD              R0, R4, R0, R0   # 0x1bc0
        SHRI             R4, R9, 23   # 0x1bc4
        ADD              R0, R4, R0, R0   # 0x1bc8
        MOVI             R7, 1   # 0x1bcc
        SUB              R4, R7, R0, R0   # 0x1bd0
        SETP_LT_NP       P1, R0, R2, R4   # 0x1bd4
        ST_PRED_LOCAL    2, 188   # 0x1bd8
        MOV_P            R4, 1, R2, R0, R0   # 0x1bdc
        FFMA_F0          R5, R3, R9, R6   # 0x1be0
        MOVI48           R2, 8388607   # 0x1be4
        AND              R6, R9, R2, R0   # 0x1bea
        ADDI             R3, R4, -1   # 0x1bee
        SHL              R3, R7, R3, R0   # 0x1bf2
        C_SHL            R7, R4   # 0x1bf6
        ADDI             R7, R7, -1   # 0x1bf8
        MOVI48           R2, 8388608   # 0x1bfc
        OR               R8, R6, R2, R0   # 0x1c02
        AND              R7, R8, R7, R0   # 0x1c06
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x1c0a
        ST_PRED_LOCAL    2, 192   # 0x1c0e
        SETP_EQ_NP       P1, R0, R7, R3   # 0x1c12
        ST_PRED_LOCAL    2, 196   # 0x1c16
        SHR              R3, R8, R4, R0   # 0x1c1a
        ANDI             R4, R3, 1   # 0x1c1e
        SETP_NE_NPI      P1, R0, R4, 0   # 0x1c22
        ST_PRED_LOCAL    2, 200   # 0x1c26
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x1c2a
        ST_PRED_LOCAL    2, 204   # 0x1c2e
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1c32
        LD_PRED_LOCAL    4, 196   # 0x1c36
        PAND             P1, 1, 2   # 0x1c3a
        LD_PRED_LOCAL    4, 200   # 0x1c3c
        POR              P1, 2, 1   # 0x1c40
        LD_PRED_LOCAL    4, 192   # 0x1c42
        PAND             P1, 2, 1   # 0x1c46
        ADDI             R0, R0, -127   # 0x1c48
        SHLI             R4, R0, 23   # 0x1c4c
        C_OR             R4, R6   # 0x1c50
        LD_PRED_LOCAL    4, 188   # 0x1c52
        POR              P1, 2, 1   # 0x1c56
        C_ADD            R4, R10   # 0x1c58
        ADDI_P           R3, 1, R3, 1   # 0x1c5a
        LD_PRED_LOCAL    2, 188   # 0x1c5e
        MOV_P            R3, 1, R14, R0, R0   # 0x1c62
        MOVI48           R2, 4294967169   # 0x1c66
        SETP_LT_NP       P1, R0, R2, R0   # 0x1c6c
        MOV_P            R3, 1, R4, R0, R0   # 0x1c70
        MOVI             R2, 127   # 0x1c74
        SETP_LT_NP       P1, R0, R2, R0   # 0x1c78
        MOVI48           R4, 2139095040   # 0x1c7c
        MOV_P            R3, 1, R4, R0, R0   # 0x1c82
        SETP_EQ_NP       P1, R0, R12, R4   # 0x1c86
        MOV_P            R3, 1, R14, R0, R0   # 0x1c8a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1c8e
        MOV_P            R3, 2, R14, R0, R0   # 0x1c92
        LD_LOCAL         R0, 24   # 0x1c96
        XOR              R0, R13, R0, R0   # 0x1c9a
        MOVI48           R2, 2147483648   # 0x1c9e
        C_AND            R0, R2   # 0x1ca4
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x1ca6
        MOV_P            R3, 2, R4, R0, R0   # 0x1caa
        SETP_EQ_NP       P2, R0, R1, R4   # 0x1cae
        MOV_P            R3, 2, R4, R0, R0   # 0x1cb2
        C_OR             R3, R0   # 0x1cb6
        C_MOV            R0, R3   # 0x1cb8
        MOVI48           R2, 2147483647   # 0x1cba
        MOV_P            R0, 1, R2, R0, R0   # 0x1cc0
        MOV_P            R3, 2, R0, R0, R0   # 0x1cc4
        OR               R0, R1, R12, R0   # 0x1cc8
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x1ccc
        ST_PRED_LOCAL    2, 188   # 0x1cd0
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x1cd4
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1cd8
        MOVI48           R0, 2147483647   # 0x1cdc
        MOV_P            R3, 1, R0, R0, R0   # 0x1ce2
        MOV_P            R3, 2, R0, R0, R0   # 0x1ce6
        LD_PRED_LOCAL    2, 188   # 0x1cea
        MOV_P            R3, 1, R0, R0, R0   # 0x1cee
        LD_LOCAL         R0, 36   # 0x1cf2
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x1cf6
        PXOR             P1, 1, 0   # 0x1cfa
        MOVI             R1, 3   # 0x1cfc
        BRA_PRED         1, L1d0c   # 0x1d00
L1d04:  ST_LOCAL         R3, 36   # 0x1d04
        ST_LOCAL         R1, 48   # 0x1d08
L1d0c:  LD_LOCAL         R0, 32   # 0x1d0c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1d10
        PXOR             P1, 1, 0   # 0x1d14
        BRA_PRED         1, L1fa0   # 0x1d16
        MOVI48           R0, 3212836864   # 0x1d1a
        LD_LOCAL         R1, 12   # 0x1d20
        FSUB             R1, R0, R1, R0   # 0x1d24
        MOVI48           R0, 8388608   # 0x1d28
        LD_LOCAL         R12, 60   # 0x1d2e
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x1d32
        ST_PRED_LOCAL    2, 188   # 0x1d36
        MOVI48           R8, 8388608   # 0x1d3a
        C_MOV            R5, R12   # 0x1d40
        LD_LOCAL         R0, 100   # 0x1d42
        MOV_P            R5, 1, R0, R0, R0   # 0x1d46
        MOVI48           R0, 8388607   # 0x1d4a
        AND              R0, R5, R0, R0   # 0x1d50
        MOVI48           R9, 8388607   # 0x1d54
        C_OR             R0, R10   # 0x1d5a
        RCP_F32          R2, R0, R0, R0   # 0x1d5c
        FNEG_F0          R3, R0, R0, R0   # 0x1d60
        FFMA_F0          R4, R3, R2, R10   # 0x1d64
        FFMA_ACC_F0      R2, R2, R4   # 0x1d68
        FABS_F0          R4, R1, R0, R0   # 0x1d6a
        MOVI48           R6, 1266679808   # 0x1d6e
        C_FMUL           R4, R6   # 0x1d74
        FFMA_F0          R6, R3, R2, R10   # 0x1d76
        FFMA_F0          R7, R2, R6, R2   # 0x1d7a
        MOVI48           R2, 2147483647   # 0x1d7e
        AND              R2, R1, R2, R0   # 0x1d84
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x1d88
        ST_PRED_LOCAL    2, 192   # 0x1d8c
        C_MOV            R8, R2   # 0x1d90
        MOV_P            R8, 1, R4, R0, R0   # 0x1d92
        AND              R4, R8, R9, R0   # 0x1d96
        OR               R6, R4, R10, R0   # 0x1d9a
        C_MOV            R4, R6   # 0x1d9e
        C_FMUL           R4, R7   # 0x1da0
        FFMA_F0          R9, R3, R4, R6   # 0x1da2
        FFMA_ACC_F0      R4, R9, R7   # 0x1da6
        ADDI             R7, R4, -1   # 0x1da8
        FSUB             R9, R4, R7, R0   # 0x1dac
        MOVI48           R14, 1056964608   # 0x1db0
        C_FMUL           R9, R14   # 0x1db6
        FFMA_F0          R10, R3, R4, R6   # 0x1db8
        FFMA_F0          R0, R0, R9, R10   # 0x1dbc
        ANDI             R9, R4, 1   # 0x1dc0
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1dc4
        C_MOV            R9, R4   # 0x1dc8
        MOV_P            R9, 2, R7, R0, R0   # 0x1dca
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x1dce
        C_MOV            R11, R4   # 0x1dd2
        MOV_P            R11, 1, R9, R0, R0   # 0x1dd4
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1dd8
        MOV_P            R11, 1, R7, R0, R0   # 0x1ddc
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1de0
        C_MOV            R9, R4   # 0x1de4
        MOV_P            R9, 1, R11, R0, R0   # 0x1de6
        ADDI             R0, R4, 1   # 0x1dea
        FSUB             R4, R0, R4, R0   # 0x1dee
        C_FMUL           R4, R14   # 0x1df2
        C_MOV            R7, R9   # 0x1df4
        MOV_P            R7, 2, R0, R0, R0   # 0x1df6
        FFMA_F0          R4, R3, R4, R10   # 0x1dfa
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x1dfe
        C_MOV            R11, R9   # 0x1e02
        MOV_P            R11, 1, R7, R0, R0   # 0x1e04
        MOVI             R13, 0   # 0x1e08
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1e0c
        MOV_P            R11, 1, R0, R0, R0   # 0x1e10
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1e14
        MOV_P            R9, 1, R11, R0, R0   # 0x1e18
        SHRI             R0, R5, 23   # 0x1e1c
        MOVI             R4, 0   # 0x1e20
        MOVI             R10, 24   # 0x1e24
        LD_PRED_LOCAL    2, 188   # 0x1e28
        MOV_P            R4, 1, R10, R0, R0   # 0x1e2c
        SUB              R0, R4, R0, R0   # 0x1e30
        SHRI             R4, R8, 23   # 0x1e34
        MOVI             R5, 0   # 0x1e38
        LD_PRED_LOCAL    2, 192   # 0x1e3c
        MOV_P            R5, 1, R10, R0, R0   # 0x1e40
        C_SUB            R4, R5   # 0x1e44
        ADD              R0, R4, R0, R0   # 0x1e46
        SHRI             R4, R9, 23   # 0x1e4a
        ADD              R0, R4, R0, R0   # 0x1e4e
        MOVI             R7, 1   # 0x1e52
        SUB              R4, R7, R0, R0   # 0x1e56
        SETP_LT_NP       P1, R0, R10, R4   # 0x1e5a
        ST_PRED_LOCAL    2, 188   # 0x1e5e
        MOV_P            R4, 1, R10, R0, R0   # 0x1e62
        FFMA_F0          R5, R3, R9, R6   # 0x1e66
        MOVI48           R3, 8388607   # 0x1e6a
        AND              R6, R9, R3, R0   # 0x1e70
        ADDI             R3, R4, -1   # 0x1e74
        SHL              R3, R7, R3, R0   # 0x1e78
        C_SHL            R7, R4   # 0x1e7c
        ADDI             R7, R7, -1   # 0x1e7e
        MOVI48           R8, 8388608   # 0x1e82
        OR               R8, R6, R8, R0   # 0x1e88
        AND              R7, R8, R7, R0   # 0x1e8c
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x1e90
        ST_PRED_LOCAL    2, 192   # 0x1e94
        SETP_EQ_NP       P1, R0, R7, R3   # 0x1e98
        ST_PRED_LOCAL    2, 196   # 0x1e9c
        SHR              R3, R8, R4, R0   # 0x1ea0
        ANDI             R4, R3, 1   # 0x1ea4
        SETP_NE_NPI      P1, R0, R4, 0   # 0x1ea8
        ST_PRED_LOCAL    2, 200   # 0x1eac
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x1eb0
        ST_PRED_LOCAL    2, 204   # 0x1eb4
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1eb8
        LD_PRED_LOCAL    4, 196   # 0x1ebc
        PAND             P1, 1, 2   # 0x1ec0
        LD_PRED_LOCAL    4, 200   # 0x1ec2
        POR              P1, 2, 1   # 0x1ec6
        LD_PRED_LOCAL    4, 192   # 0x1ec8
        PAND             P1, 2, 1   # 0x1ecc
        ADDI             R0, R0, -127   # 0x1ece
        SHLI             R4, R0, 23   # 0x1ed2
        C_OR             R4, R6   # 0x1ed6
        LD_PRED_LOCAL    4, 188   # 0x1ed8
        POR              P1, 2, 1   # 0x1edc
        MOVI48           R14, 1065353216   # 0x1ede
        MOVI48           R5, 1065353216   # 0x1ee4
        C_ADD            R4, R5   # 0x1eea
        ADDI_P           R3, 1, R3, 1   # 0x1eec
        LD_PRED_LOCAL    2, 188   # 0x1ef0
        MOV_P            R3, 1, R13, R0, R0   # 0x1ef4
        MOVI48           R5, 4294967169   # 0x1ef8
        SETP_LT_NP       P1, R0, R5, R0   # 0x1efe
        MOV_P            R3, 1, R4, R0, R0   # 0x1f02
        MOVI             R4, 127   # 0x1f06
        SETP_LT_NP       P1, R0, R4, R0   # 0x1f0a
        MOVI48           R4, 2139095040   # 0x1f0e
        MOV_P            R3, 1, R4, R0, R0   # 0x1f14
        SETP_EQ_NP       P1, R0, R12, R4   # 0x1f18
        MOV_P            R3, 1, R13, R0, R0   # 0x1f1c
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1f20
        MOV_P            R3, 2, R13, R0, R0   # 0x1f24
        LD_LOCAL         R5, 32   # 0x1f28
        XOR              R0, R1, R5, R0   # 0x1f2c
        MOVI48           R1, 2147483648   # 0x1f30
        C_AND            R0, R1   # 0x1f36
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x1f38
        MOV_P            R3, 2, R4, R0, R0   # 0x1f3c
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1f40
        MOV_P            R3, 2, R4, R0, R0   # 0x1f44
        OR               R1, R3, R0, R0   # 0x1f48
        C_MOV            R0, R1   # 0x1f4c
        MOVI48           R3, 2147483647   # 0x1f4e
        MOV_P            R0, 1, R3, R0, R0   # 0x1f54
        MOV_P            R1, 2, R0, R0, R0   # 0x1f58
        OR               R0, R2, R12, R0   # 0x1f5c
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1f60
        ST_PRED_LOCAL    2, 188   # 0x1f64
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x1f68
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1f6c
        MOVI48           R0, 2147483647   # 0x1f70
        MOV_P            R1, 1, R0, R0, R0   # 0x1f76
        MOV_P            R1, 2, R0, R0, R0   # 0x1f7a
        LD_PRED_LOCAL    2, 188   # 0x1f7e
        MOV_P            R1, 1, R0, R0, R0   # 0x1f82
        MOVI             R2, 4   # 0x1f86
        LD_LOCAL         R0, 36   # 0x1f8a
        SETP_LT_F_NP     P1, R0, R1, R0   # 0x1f8e
        C_MOV            R3, R5   # 0x1f92
        LD_LOCAL         R5, 48   # 0x1f94
        BRA_PRED         1, L2218   # 0x1f98
        BRA              L221e   # 0x1f9c
L1fa0:  MOVI48           R0, 1082130432   # 0x1fa0
        LD_LOCAL         R1, 12   # 0x1fa6
        FSUB             R1, R0, R1, R0   # 0x1faa
        MOVI48           R0, 8388608   # 0x1fae
        LD_LOCAL         R14, 60   # 0x1fb4
        SETP_LT_U_NP     P1, R0, R14, R0   # 0x1fb8
        ST_PRED_LOCAL    2, 188   # 0x1fbc
        MOVI48           R8, 8388608   # 0x1fc0
        C_MOV            R5, R14   # 0x1fc6
        LD_LOCAL         R0, 100   # 0x1fc8
        MOV_P            R5, 1, R0, R0, R0   # 0x1fcc
        MOVI48           R13, 8388607   # 0x1fd0
        AND              R0, R5, R13, R0   # 0x1fd6
        C_OR             R0, R10   # 0x1fda
        RCP_F32          R2, R0, R0, R0   # 0x1fdc
        FNEG_F0          R3, R0, R0, R0   # 0x1fe0
        FFMA_F0          R4, R3, R2, R10   # 0x1fe4
        FFMA_ACC_F0      R2, R2, R4   # 0x1fe8
        FABS_F0          R4, R1, R0, R0   # 0x1fea
        MOVI48           R6, 1266679808   # 0x1fee
        C_FMUL           R4, R6   # 0x1ff4
        FFMA_F0          R6, R3, R2, R10   # 0x1ff6
        FFMA_F0          R7, R2, R6, R2   # 0x1ffa
        MOVI48           R2, 2147483647   # 0x1ffe
        AND              R2, R1, R2, R0   # 0x2004
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x2008
        ST_PRED_LOCAL    2, 192   # 0x200c
        C_MOV            R8, R2   # 0x2010
        MOV_P            R8, 1, R4, R0, R0   # 0x2012
        AND              R4, R8, R13, R0   # 0x2016
        OR               R6, R4, R10, R0   # 0x201a
        C_MOV            R4, R6   # 0x201e
        C_FMUL           R4, R7   # 0x2020
        FFMA_F0          R9, R3, R4, R6   # 0x2022
        FFMA_ACC_F0      R4, R9, R7   # 0x2026
        ADDI             R7, R4, -1   # 0x2028
        FSUB             R9, R4, R7, R0   # 0x202c
        MOVI48           R12, 1056964608   # 0x2030
        C_FMUL           R9, R12   # 0x2036
        FFMA_F0          R10, R3, R4, R6   # 0x2038
        FFMA_F0          R0, R0, R9, R10   # 0x203c
        ANDI             R9, R4, 1   # 0x2040
        SETP_NE_NPI      P2, R0, R9, 0   # 0x2044
        C_MOV            R9, R4   # 0x2048
        MOV_P            R9, 2, R7, R0, R0   # 0x204a
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x204e
        C_MOV            R11, R4   # 0x2052
        MOV_P            R11, 1, R9, R0, R0   # 0x2054
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x2058
        MOV_P            R11, 1, R7, R0, R0   # 0x205c
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x2060
        C_MOV            R9, R4   # 0x2064
        MOV_P            R9, 1, R11, R0, R0   # 0x2066
        ADDI             R0, R4, 1   # 0x206a
        FSUB             R4, R0, R4, R0   # 0x206e
        C_FMUL           R4, R12   # 0x2072
        C_MOV            R7, R9   # 0x2074
        MOV_P            R7, 2, R0, R0, R0   # 0x2076
        FFMA_F0          R4, R3, R4, R10   # 0x207a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x207e
        C_MOV            R11, R9   # 0x2082
        MOV_P            R11, 1, R7, R0, R0   # 0x2084
        MOVI             R12, 0   # 0x2088
        SETP_LT_F_NP     P1, R0, R12, R4   # 0x208c
        MOV_P            R11, 1, R0, R0, R0   # 0x2090
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x2094
        MOV_P            R9, 1, R11, R0, R0   # 0x2098
        SHRI             R0, R5, 23   # 0x209c
        MOVI             R4, 0   # 0x20a0
        MOVI             R10, 24   # 0x20a4
        LD_PRED_LOCAL    2, 188   # 0x20a8
        MOV_P            R4, 1, R10, R0, R0   # 0x20ac
        SUB              R0, R4, R0, R0   # 0x20b0
        SHRI             R4, R8, 23   # 0x20b4
        MOVI             R5, 0   # 0x20b8
        LD_PRED_LOCAL    2, 192   # 0x20bc
        MOV_P            R5, 1, R10, R0, R0   # 0x20c0
        C_SUB            R4, R5   # 0x20c4
        ADD              R0, R4, R0, R0   # 0x20c6
        SHRI             R4, R9, 23   # 0x20ca
        ADD              R0, R4, R0, R0   # 0x20ce
        MOVI             R7, 1   # 0x20d2
        SUB              R4, R7, R0, R0   # 0x20d6
        SETP_LT_NP       P1, R0, R10, R4   # 0x20da
        ST_PRED_LOCAL    2, 188   # 0x20de
        MOV_P            R4, 1, R10, R0, R0   # 0x20e2
        FFMA_F0          R5, R3, R9, R6   # 0x20e6
        AND              R6, R9, R13, R0   # 0x20ea
        ADDI             R3, R4, -1   # 0x20ee
        SHL              R3, R7, R3, R0   # 0x20f2
        C_SHL            R7, R4   # 0x20f6
        ADDI             R7, R7, -1   # 0x20f8
        MOVI48           R8, 8388608   # 0x20fc
        OR               R8, R6, R8, R0   # 0x2102
        AND              R7, R8, R7, R0   # 0x2106
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x210a
        ST_PRED_LOCAL    2, 192   # 0x210e
        SETP_EQ_NP       P1, R0, R7, R3   # 0x2112
        ST_PRED_LOCAL    2, 196   # 0x2116
        SHR              R3, R8, R4, R0   # 0x211a
        ANDI             R4, R3, 1   # 0x211e
        SETP_NE_NPI      P1, R0, R4, 0   # 0x2122
        ST_PRED_LOCAL    2, 200   # 0x2126
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x212a
        ST_PRED_LOCAL    2, 204   # 0x212e
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2132
        LD_PRED_LOCAL    4, 196   # 0x2136
        PAND             P1, 1, 2   # 0x213a
        LD_PRED_LOCAL    4, 200   # 0x213c
        POR              P1, 2, 1   # 0x2140
        LD_PRED_LOCAL    4, 192   # 0x2142
        PAND             P1, 2, 1   # 0x2146
        ADDI             R0, R0, -127   # 0x2148
        SHLI             R4, R0, 23   # 0x214c
        C_OR             R4, R6   # 0x2150
        LD_PRED_LOCAL    4, 188   # 0x2152
        POR              P1, 2, 1   # 0x2156
        MOVI48           R5, 1065353216   # 0x2158
        C_ADD            R4, R5   # 0x215e
        ADDI_P           R3, 1, R3, 1   # 0x2160
        LD_PRED_LOCAL    2, 188   # 0x2164
        MOV_P            R3, 1, R12, R0, R0   # 0x2168
        MOVI48           R5, 4294967169   # 0x216c
        SETP_LT_NP       P1, R0, R5, R0   # 0x2172
        MOV_P            R3, 1, R4, R0, R0   # 0x2176
        MOVI             R4, 127   # 0x217a
        SETP_LT_NP       P1, R0, R4, R0   # 0x217e
        MOVI48           R4, 2139095040   # 0x2182
        MOV_P            R3, 1, R4, R0, R0   # 0x2188
        SETP_EQ_NP       P1, R0, R14, R4   # 0x218c
        MOV_P            R3, 1, R12, R0, R0   # 0x2190
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x2194
        MOV_P            R3, 2, R12, R0, R0   # 0x2198
        LD_LOCAL         R5, 32   # 0x219c
        XOR              R0, R1, R5, R0   # 0x21a0
        MOVI48           R1, 2147483648   # 0x21a4
        C_AND            R0, R1   # 0x21aa
        SETP_EQ_NPI      P2, R0, R14, 0   # 0x21ac
        MOV_P            R3, 2, R4, R0, R0   # 0x21b0
        SETP_EQ_NP       P2, R0, R2, R4   # 0x21b4
        MOV_P            R3, 2, R4, R0, R0   # 0x21b8
        OR               R1, R3, R0, R0   # 0x21bc
        C_MOV            R0, R1   # 0x21c0
        MOVI48           R3, 2147483647   # 0x21c2
        MOV_P            R0, 1, R3, R0, R0   # 0x21c8
        MOV_P            R1, 2, R0, R0, R0   # 0x21cc
        OR               R0, R2, R14, R0   # 0x21d0
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x21d4
        ST_PRED_LOCAL    2, 188   # 0x21d8
        SETP_LT_U_NP     P2, R0, R4, R14   # 0x21dc
        MOVI48           R14, 1065353216   # 0x21e0
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x21e6
        MOVI48           R0, 2147483647   # 0x21ea
        MOV_P            R1, 1, R0, R0, R0   # 0x21f0
        MOV_P            R1, 2, R0, R0, R0   # 0x21f4
        LD_PRED_LOCAL    2, 188   # 0x21f8
        MOV_P            R1, 1, R0, R0, R0   # 0x21fc
        LD_LOCAL         R0, 36   # 0x2200
        SETP_LT_F_NP     P1, R0, R1, R0   # 0x2204
        PXOR             P1, 1, 0   # 0x2208
        MOVI             R2, 5   # 0x220a
        C_MOV            R3, R5   # 0x220e
        LD_LOCAL         R5, 48   # 0x2210
        BRA_PRED         1, L221e   # 0x2214
L2218:  ST_LOCAL         R1, 36   # 0x2218
        C_MOV            R5, R2   # 0x221c
L221e:  MOVI             R0, 2   # 0x221e
        SETP_LT_NP       P1, R0, R0, R5   # 0x2222
        LD_LOCAL         R7, 96   # 0x2226
        LD_LOCAL         R6, 88   # 0x222a
        LD_LOCAL         R10, 72   # 0x222e
        LD_LOCAL         R8, 76   # 0x2232
        LD_LOCAL         R11, 80   # 0x2236
        LD_LOCAL         R12, 56   # 0x223a
        LD_LOCAL         R9, 84   # 0x223e
        LD_LOCAL         R4, 28   # 0x2242
        LD_LOCAL         R2, 24   # 0x2246
        BRA_PRED         1, L2270   # 0x224a
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x224e
        BRA_PRED         1, L22a6   # 0x2252
        SETP_EQ_NPI      P1, R0, R5, 1   # 0x2256
        BRA_PRED         1, L22e0   # 0x225a
        C_MOV            R1, R5   # 0x225e
        SETP_EQ_NPI      P1, R0, R5, 2   # 0x2260
        BRA_PRED         5, L2302   # 0x2264
        MOVI48           R10, 1065353216   # 0x2268
        C_BRA            L22c8   # 0x226e
L2270:  SETP_EQ_NPI      P1, R0, R5, 3   # 0x2270
        BRA_PRED         1, L22c0   # 0x2274
        SETP_EQ_NPI      P1, R0, R5, 4   # 0x2278
        BRA_PRED         1, L3100   # 0x227c
        C_MOV            R1, R5   # 0x2280
        SETP_EQ_NPI      P1, R0, R5, 5   # 0x2282
        BRA_PRED         5, L2302   # 0x2286
        MOVI48           R8, 3212836864   # 0x228a
        MOVI             R11, 0   # 0x2290
        MOVI             R12, 0   # 0x2294
        MOVI             R9, 0   # 0x2298
        MOVI             R6, 0   # 0x229c
        MOVI             R10, 0   # 0x22a0
        C_BRA            L2302   # 0x22a4
L22a6:  C_MOV            R1, R5   # 0x22a6
        MOVI             R10, 0   # 0x22a8
        MOVI48           R6, 1065353216   # 0x22ac
        MOVI48           R12, 1048576000   # 0x22b2
        MOVI48           R11, 1061158912   # 0x22b8
        C_BRA            L22f8   # 0x22be
L22c0:  C_MOV            R1, R5   # 0x22c0
        MOVI48           R10, 3212836864   # 0x22c2
L22c8:  MOVI             R6, 0   # 0x22c8
        MOVI48           R11, 1061158912   # 0x22cc
        MOVI48           R12, 1061158912   # 0x22d2
        MOVI48           R9, 1061158912   # 0x22d8
        C_BRA            L22fe   # 0x22de
L22e0:  C_MOV            R1, R5   # 0x22e0
        MOVI             R10, 0   # 0x22e2
        MOVI48           R6, 3212836864   # 0x22e6
        MOVI48           R12, 1061158912   # 0x22ec
        MOVI48           R11, 1048576000   # 0x22f2
L22f8:  MOVI48           R9, 1048576000   # 0x22f8
L22fe:  MOVI             R8, 0   # 0x22fe
L2302:  ST_LOCAL         R12, 56   # 0x2302
        C_MOV            R12, R6   # 0x2306
        LD_LOCAL         R0, 12   # 0x2308
        LD_LOCAL         R5, 36   # 0x230c
        FFMA_F0          R13, R3, R5, R0   # 0x2310
        LD_LOCAL         R0, 16   # 0x2314
        FFMA_F0          R6, R2, R5, R0   # 0x2318
        LD_LOCAL         R0, 20   # 0x231c
        FFMA_F0          R3, R4, R5, R0   # 0x2320
        MOVI48           R0, 4294967295   # 0x2324
        SETP_LT_NP       P1, R0, R0, R1   # 0x232a
        ST_LOCAL         R3, 52   # 0x232e
        ST_LOCAL         R6, 60   # 0x2332
        ST_LOCAL         R13, 48   # 0x2336
        BRA_PRED         5, L2356   # 0x233a
        MOVI             R6, 0   # 0x233e
        MOVI             R2, 0   # 0x2342
        MOVI             R5, 0   # 0x2346
        MOVI             R3, 0   # 0x234a
        MOVI             R13, 0   # 0x234e
        BRA              L2654   # 0x2352
L2356:  MOVI             R0, 2   # 0x2356
        LD_GLOBAL        R0, R0, 28   # 0x235a
        LD_LOCAL         R1, 44   # 0x235e
        ST_LOCAL         R1, 44   # 0x2362
        MULI             R1, R1, 40   # 0x2366
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x236a
        FSUB             R4, R13, R2, R0   # 0x236e
        ST_LOCAL         R4, 76   # 0x2372
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x2376
        FSUB             R5, R6, R2, R0   # 0x237a
        ST_LOCAL         R5, 72   # 0x237e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x2382
        FSUB             R13, R3, R2, R0   # 0x2386
        C_MOV            R2, R13   # 0x238a
        C_FMUL           R2, R2   # 0x238c
        FFMA_ACC_F0      R2, R5, R5   # 0x238e
        FFMA_F0          R3, R4, R4, R2   # 0x2390
        C_MOV            R2, R3   # 0x2394
        MOVI48           R9, 1266679808   # 0x2396
        C_FMUL           R2, R9   # 0x239c
        MOVI48           R4, 8388608   # 0x239e
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x23a4
        MOVI48           R11, 8388608   # 0x23a8
        C_MOV            R4, R3   # 0x23ae
        MOV_P            R4, 1, R2, R0, R0   # 0x23b0
        MOVI             R2, 0   # 0x23b4
        MOVI             R5, 24   # 0x23b8
        MOV_P            R2, 1, R5, R0, R0   # 0x23bc
        SHRI             R5, R4, 23   # 0x23c0
        SUB              R2, R5, R2, R0   # 0x23c4
        MOVI48           R5, 8388607   # 0x23c8
        C_AND            R4, R5   # 0x23ce
        MOVI48           R14, 8388607   # 0x23d0
        ADDI             R2, R2, -127   # 0x23d6
        ANDI             R5, R2, 1   # 0x23da
        SHLI             R5, R5, 23   # 0x23de
        OR               R4, R5, R4, R0   # 0x23e2
        MOVI48           R10, 1065353216   # 0x23e6
        C_ADD            R4, R10   # 0x23ec
        RSQRT_F32        R5, R4, R0, R0   # 0x23ee
        C_MOV            R6, R4   # 0x23f2
        C_FMUL           R6, R5   # 0x23f4
        MOVI48           R12, 1056964608   # 0x23f6
        C_FMUL           R5, R12   # 0x23fc
        FNEG_F0          R7, R6, R0, R0   # 0x23fe
        FFMA_F0          R7, R7, R5, R12   # 0x2402
        FFMA_ACC_F0      R6, R6, R7   # 0x2406
        FNEG_F0          R8, R6, R0, R0   # 0x2408
        FFMA_ACC_F0      R4, R8, R6   # 0x240c
        FFMA_ACC_F0      R5, R5, R7   # 0x240e
        FFMA_F0          R4, R4, R5, R6   # 0x2410
        ANDI             R2, R2, 1022   # 0x2414
        SHLI             R2, R2, 22   # 0x2418
        ADD              R2, R4, R2, R0   # 0x241c
        MOVI48           R7, 2139095040   # 0x2420
        SETP_EQ_NP       P1, R0, R3, R7   # 0x2426
        MOV_P            R2, 1, R3, R0, R0   # 0x242a
        MOVI48           R6, 2147483647   # 0x242e
        AND              R4, R3, R6, R0   # 0x2434
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x2438
        MOV_P            R2, 1, R3, R0, R0   # 0x243c
        SETP_LT_NPI      P1, R0, R3, 0   # 0x2440
        C_MOV            R3, R2   # 0x2444
        MOV_P            R3, 1, R6, R0, R0   # 0x2446
        SETP_NE_NPI      P1, R0, R4, 0   # 0x244a
        MOV_P            R2, 1, R3, R0, R0   # 0x244e
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x2452
        MOV_P            R2, 1, R6, R0, R0   # 0x2456
        AND              R3, R2, R6, R0   # 0x245a
        C_MOV            R4, R3   # 0x245e
        C_FMUL           R4, R9   # 0x2460
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x2462
        ST_PRED_LOCAL    2, 188   # 0x2466
        C_MOV            R6, R3   # 0x246a
        MOV_P            R6, 1, R4, R0, R0   # 0x246c
        AND              R4, R6, R14, R0   # 0x2470
        C_OR             R4, R10   # 0x2474
        RCP_F32          R7, R4, R0, R0   # 0x2476
        FNEG_F0          R5, R4, R0, R0   # 0x247a
        FFMA_F0          R8, R5, R7, R10   # 0x247e
        FFMA_ACC_F0      R7, R7, R8   # 0x2482
        FFMA_F0          R8, R5, R7, R10   # 0x2484
        FFMA_ACC_F0      R7, R7, R8   # 0x2488
        FFMA_F0          R8, R5, R7, R10   # 0x248a
        FFMA_ACC_F0      R7, R8, R7   # 0x248e
        ADDI             R8, R7, -1   # 0x2490
        FSUB             R9, R7, R8, R0   # 0x2494
        C_FMUL           R9, R12   # 0x2498
        MOVI48           R14, 1065353216   # 0x249a
        FFMA_F0          R10, R5, R7, R14   # 0x24a0
        FFMA_F0          R4, R4, R9, R10   # 0x24a4
        ANDI             R9, R7, 1   # 0x24a8
        SETP_NE_NPI      P2, R0, R9, 0   # 0x24ac
        C_MOV            R9, R7   # 0x24b0
        MOV_P            R9, 2, R8, R0, R0   # 0x24b2
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x24b6
        C_MOV            R11, R7   # 0x24ba
        MOV_P            R11, 1, R9, R0, R0   # 0x24bc
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x24c0
        MOV_P            R11, 1, R8, R0, R0   # 0x24c4
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x24c8
        C_MOV            R4, R7   # 0x24cc
        MOV_P            R4, 1, R11, R0, R0   # 0x24ce
        ADDI             R8, R7, 1   # 0x24d2
        FSUB             R7, R8, R7, R0   # 0x24d6
        C_FMUL           R7, R12   # 0x24da
        C_MOV            R12, R13   # 0x24dc
        C_MOV            R9, R4   # 0x24de
        MOV_P            R9, 2, R8, R0, R0   # 0x24e0
        FFMA_F0          R7, R5, R7, R10   # 0x24e4
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x24e8
        C_MOV            R11, R4   # 0x24ec
        MOV_P            R11, 1, R9, R0, R0   # 0x24ee
        MOVI             R13, 0   # 0x24f2
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x24f6
        MOV_P            R11, 1, R8, R0, R0   # 0x24fa
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x24fe
        MOV_P            R4, 1, R11, R0, R0   # 0x2502
        SHRI             R6, R6, 23   # 0x2506
        MOVI             R7, 0   # 0x250a
        MOVI             R8, 24   # 0x250e
        LD_PRED_LOCAL    2, 188   # 0x2512
        MOV_P            R7, 1, R8, R0, R0   # 0x2516
        SUB              R6, R7, R6, R0   # 0x251a
        SHRI             R7, R4, 23   # 0x251e
        ADD              R6, R7, R6, R0   # 0x2522
        MOVI48           R7, 4294967170   # 0x2526
        C_SUB            R7, R6   # 0x252c
        SETP_LT_NP       P1, R0, R8, R7   # 0x252e
        ST_PRED_LOCAL    2, 188   # 0x2532
        MOVI             R8, 24   # 0x2536
        MOV_P            R7, 1, R8, R0, R0   # 0x253a
        FFMA_F0          R8, R5, R4, R14   # 0x253e
        MOVI48           R5, 8388607   # 0x2542
        C_AND            R4, R5   # 0x2548
        ADDI             R5, R7, -1   # 0x254a
        MOVI             R10, 1   # 0x254e
        SHL              R9, R10, R5, R0   # 0x2552
        C_SHL            R10, R7   # 0x2556
        MOVI48           R5, 8388608   # 0x2558
        OR               R11, R4, R5, R0   # 0x255e
        SHR              R5, R11, R7, R0   # 0x2562
        ADDI             R7, R10, -1   # 0x2566
        AND              R7, R11, R7, R0   # 0x256a
        SETP_LT_U_NP     P1, R0, R9, R7   # 0x256e
        ST_PRED_LOCAL    2, 192   # 0x2572
        LD_LOCAL         R10, 72   # 0x2576
        MOVI48           R11, 1065353216   # 0x257a
        SETP_EQ_NP       P1, R0, R7, R9   # 0x2580
        ST_PRED_LOCAL    2, 196   # 0x2584
        SHLI             R7, R6, 23   # 0x2588
        OR               R4, R7, R4, R0   # 0x258c
        ANDI             R7, R5, 1   # 0x2590
        SETP_NE_NPI      P1, R0, R7, 0   # 0x2594
        ST_PRED_LOCAL    2, 200   # 0x2598
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x259c
        ST_PRED_LOCAL    2, 204   # 0x25a0
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x25a4
        LD_LOCAL         R8, 76   # 0x25a8
        LD_PRED_LOCAL    4, 196   # 0x25ac
        PAND             P1, 1, 2   # 0x25b0
        LD_PRED_LOCAL    4, 200   # 0x25b2
        POR              P1, 2, 1   # 0x25b6
        LD_PRED_LOCAL    4, 192   # 0x25b8
        PAND             P1, 2, 1   # 0x25bc
        C_ADD            R4, R11   # 0x25be
        LD_PRED_LOCAL    4, 188   # 0x25c0
        POR              P1, 2, 1   # 0x25c4
        ADDI_P           R5, 1, R5, 1   # 0x25c6
        LD_PRED_LOCAL    2, 188   # 0x25ca
        MOV_P            R5, 1, R13, R0, R0   # 0x25ce
        MOVI48           R7, 4294967169   # 0x25d2
        SETP_LT_NP       P1, R0, R7, R6   # 0x25d8
        LD_LOCAL         R7, 96   # 0x25dc
        MOV_P            R5, 1, R4, R0, R0   # 0x25e0
        MOVI             R4, 127   # 0x25e4
        SETP_LT_NP       P1, R0, R4, R6   # 0x25e8
        MOVI48           R6, 2139095040   # 0x25ec
        MOV_P            R5, 1, R6, R0, R0   # 0x25f2
        SETP_EQ_NP       P1, R0, R3, R6   # 0x25f6
        MOV_P            R5, 1, R13, R0, R0   # 0x25fa
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x25fe
        MOV_P            R5, 1, R6, R0, R0   # 0x2602
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x2606
        MOVI48           R3, 2147483648   # 0x260a
        C_AND            R2, R3   # 0x2610
        OR               R4, R5, R2, R0   # 0x2612
        MOVI48           R2, 2147483647   # 0x2616
        MOV_P            R4, 1, R2, R0, R0   # 0x261c
        LD_LOCAL         R2, 44   # 0x2620
        C_SHLI           R2, 2   # 0x2624
        ADDI             R6, R2, 2560   # 0x2626
        LD_GLOBAL_IDX    R3, R0, R1, 0, 36   # 0x262a
        LD_GLOBAL_IDX    R5, R0, R1, 0, 32   # 0x262e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x2632
        LD_GLOBAL_IDX    R9, R0, R1, 0, 24   # 0x2636
        LD_GLOBAL_IDX    R11, R0, R1, 0, 20   # 0x263a
        ST_LOCAL         R11, 56   # 0x263e
        LD_GLOBAL_IDX    R11, R0, R1, 0, 16   # 0x2642
        LD_GLOBAL_IDX    R6, R0, R6, 0, 0   # 0x2646
        C_FMUL           R8, R4   # 0x264a
        C_FMUL           R10, R4   # 0x264c
        C_FMUL           R12, R4   # 0x264e
        LD_LOCAL         R4, 28   # 0x2650
L2654:  LD_LOCAL         R1, 132   # 0x2654
        C_FMUL           R1, R5   # 0x2658
        LD_LOCAL         R0, 136   # 0x265a
        C_FMUL           R0, R2   # 0x265e
        ST_LOCAL         R0, 44   # 0x2660
        LD_LOCAL         R0, 128   # 0x2664
        C_FMUL           R0, R3   # 0x2668
        ST_LOCAL         R0, 36   # 0x266a
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x266e
        MOVI             R2, 2   # 0x2672
        ST_LOCAL         R12, 88   # 0x2676
        ST_LOCAL         R10, 72   # 0x267a
        ST_LOCAL         R8, 76   # 0x267e
        BRA_PRED         5, L269e   # 0x2682
        LD_LOCAL         R3, 116   # 0x2686
        LD_LOCAL         R4, 120   # 0x268a
        LD_LOCAL         R5, 124   # 0x268e
        C_MOV            R12, R9   # 0x2692
        C_MOV            R9, R11   # 0x2694
        LD_LOCAL         R10, 56   # 0x2696
        BRA              L3bfc   # 0x269a
L269e:  ST_LOCAL         R1, 104   # 0x269e
        C_MOV            R0, R4   # 0x26a2
        C_FMUL           R0, R12   # 0x26a4
        LD_LOCAL         R3, 24   # 0x26a6
        FFMA_ACC_F0      R0, R10, R3   # 0x26aa
        LD_LOCAL         R1, 32   # 0x26ac
        FFMA_ACC_F0      R0, R8, R1   # 0x26b0
        ST_LOCAL         R0, 108   # 0x26b2
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x26b6
        FNEG_F0          R0, R8, R0, R0   # 0x26ba
        MOV_P            R0, 1, R8, R0, R0   # 0x26be
        ST_LOCAL         R0, 100   # 0x26c2
        FNEG_F0          R13, R10, R0, R0   # 0x26c6
        MOV_P            R13, 1, R10, R0, R0   # 0x26ca
        FNEG_F0          R5, R12, R0, R0   # 0x26ce
        MOV_P            R5, 1, R12, R0, R0   # 0x26d2
        LD_LOCAL         R0, 92   # 0x26d6
        SETP_LT_U_NPI    P1, R0, R0, 3   # 0x26da
        ST_LOCAL         R5, 64   # 0x26de
        ST_LOCAL         R13, 68   # 0x26e2
        BRA_PRED         1, L2980   # 0x26e6
        C_MOV            R12, R9   # 0x26ea
        LD_LOCAL         R13, 56   # 0x26ec
        SETP_LT_F_NP     P1, R0, R12, R13   # 0x26f0
        C_MOV            R1, R12   # 0x26f4
        MOV_P            R1, 1, R13, R0, R0   # 0x26f6
        C_MOV            R9, R11   # 0x26fa
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x26fc
        C_MOV            R3, R1   # 0x2700
        MOV_P            R3, 1, R9, R0, R0   # 0x2702
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x2706
        MOV_P            R1, 1, R3, R0, R0   # 0x270a
        C_MOV            R3, R7   # 0x270e
        C_SHLI           R3, 13   # 0x2710
        C_XOR            R3, R7   # 0x2712
        SHRI             R4, R3, 17   # 0x2714
        XOR              R3, R4, R3, R0   # 0x2718
        C_MOV            R4, R3   # 0x271c
        C_SHLI           R4, 5   # 0x271e
        XOR              R7, R4, R3, R0   # 0x2720
        C_MOV            R3, R7   # 0x2724
        C_SHRI           R3, 8   # 0x2726
        CVT_F32_U32      R5, R3, R0, R0   # 0x2728
        MOVI48           R0, 864026624   # 0x272c
        C_FMUL           R5, R0   # 0x2732
        SETP_LE_F_NP     P1, R0, R1, R5   # 0x2734
        MOVI48           R0, 8388607   # 0x2738
        ST_LOCAL         R7, 96   # 0x273e
        BRA_PRED         1, L2968   # 0x2742
        FABS_F0          R4, R1, R0, R0   # 0x2746
        MOVI48           R3, 1266679808   # 0x274a
        C_FMUL           R4, R3   # 0x2750
        MOVI48           R2, 2147483647   # 0x2752
        AND              R8, R1, R2, R0   # 0x2758
        MOVI48           R2, 8388608   # 0x275c
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x2762
        ST_PRED_LOCAL    2, 188   # 0x2766
        C_MOV            R3, R8   # 0x276a
        MOV_P            R3, 1, R4, R0, R0   # 0x276c
        AND              R4, R3, R0, R0   # 0x2770
        MOVI48           R0, 1065353216   # 0x2774
        C_OR             R4, R0   # 0x277a
        RCP_F32          R7, R4, R0, R0   # 0x277c
        ST_LOCAL         R13, 56   # 0x2780
        FNEG_F0          R11, R4, R0, R0   # 0x2784
        ST_LOCAL         R9, 80   # 0x2788
        FFMA_F0          R9, R11, R7, R0   # 0x278c
        FFMA_ACC_F0      R7, R7, R9   # 0x2790
        FFMA_F0          R9, R11, R7, R0   # 0x2792
        FFMA_ACC_F0      R7, R7, R9   # 0x2796
        FFMA_F0          R9, R11, R7, R0   # 0x2798
        FFMA_ACC_F0      R7, R9, R7   # 0x279c
        ADDI             R9, R7, -1   # 0x279e
        FSUB             R10, R7, R9, R0   # 0x27a2
        MOVI48           R0, 1056964608   # 0x27a6
        C_FMUL           R10, R0   # 0x27ac
        MOVI             R14, 0   # 0x27ae
        ST_LOCAL         R12, 84   # 0x27b2
        MOVI48           R12, 1065353216   # 0x27b6
        FFMA_ACC_F0      R12, R11, R7   # 0x27bc
        FFMA_F0          R4, R4, R10, R12   # 0x27be
        ANDI             R10, R7, 1   # 0x27c2
        SETP_NE_NPI      P2, R0, R10, 0   # 0x27c6
        C_MOV            R10, R7   # 0x27ca
        MOV_P            R10, 2, R9, R0, R0   # 0x27cc
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x27d0
        C_MOV            R13, R7   # 0x27d4
        MOV_P            R13, 1, R10, R0, R0   # 0x27d6
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x27da
        MOV_P            R13, 1, R9, R0, R0   # 0x27de
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x27e2
        C_MOV            R4, R7   # 0x27e6
        MOV_P            R4, 1, R13, R0, R0   # 0x27e8
        ADDI             R9, R7, 1   # 0x27ec
        FSUB             R7, R9, R7, R0   # 0x27f0
        C_FMUL           R7, R0   # 0x27f4
        C_MOV            R10, R4   # 0x27f6
        MOV_P            R10, 2, R9, R0, R0   # 0x27f8
        FFMA_F0          R7, R11, R7, R12   # 0x27fc
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x2800
        C_MOV            R13, R4   # 0x2804
        MOV_P            R13, 1, R10, R0, R0   # 0x2806
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x280a
        MOV_P            R13, 1, R9, R0, R0   # 0x280e
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x2812
        MOV_P            R4, 1, R13, R0, R0   # 0x2816
        SHRI             R7, R3, 23   # 0x281a
        MOVI             R2, 0   # 0x281e
        MOVI             R9, 0   # 0x2822
        MOVI             R0, 24   # 0x2826
        LD_PRED_LOCAL    2, 188   # 0x282a
        MOV_P            R9, 1, R0, R0, R0   # 0x282e
        SUB              R7, R9, R7, R0   # 0x2832
        SHRI             R9, R4, 23   # 0x2836
        C_ADD            R9, R7   # 0x283a
        MOVI48           R3, 4294967170   # 0x283c
        SUB              R7, R3, R9, R0   # 0x2842
        SETP_LT_NP       P1, R0, R0, R7   # 0x2846
        ST_PRED_LOCAL    2, 188   # 0x284a
        MOV_P            R7, 1, R0, R0, R0   # 0x284e
        MOVI48           R0, 1065353216   # 0x2852
        FFMA_F0          R10, R11, R4, R0   # 0x2858
        MOVI48           R0, 8388607   # 0x285c
        C_AND            R4, R0   # 0x2862
        ADDI             R11, R7, -1   # 0x2864
        MOVI             R0, 1   # 0x2868
        SHL              R12, R0, R11, R0   # 0x286c
        SHL              R13, R0, R7, R0   # 0x2870
        MOVI48           R0, 8388607   # 0x2874
        MOVI48           R3, 8388608   # 0x287a
        OR               R14, R4, R3, R0   # 0x2880
        SHR              R11, R14, R7, R0   # 0x2884
        ADDI             R7, R13, -1   # 0x2888
        AND              R7, R14, R7, R0   # 0x288c
        SETP_LT_U_NP     P1, R0, R12, R7   # 0x2890
        ST_PRED_LOCAL    2, 192   # 0x2894
        SETP_EQ_NP       P1, R0, R7, R12   # 0x2898
        ST_PRED_LOCAL    2, 196   # 0x289c
        LD_LOCAL         R12, 84   # 0x28a0
        LD_LOCAL         R3, 88   # 0x28a4
        MOVI             R3, 0   # 0x28a8
        SHLI             R7, R9, 23   # 0x28ac
        OR               R4, R7, R4, R0   # 0x28b0
        ANDI             R7, R11, 1   # 0x28b4
        SETP_NE_NPI      P1, R0, R7, 0   # 0x28b8
        ST_PRED_LOCAL    2, 200   # 0x28bc
        SETP_LT_F_NP     P1, R0, R3, R10   # 0x28c0
        ST_PRED_LOCAL    2, 204   # 0x28c4
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x28c8
        LD_LOCAL         R10, 72   # 0x28cc
        MOVI48           R3, 1065353216   # 0x28d0
        LD_PRED_LOCAL    4, 196   # 0x28d6
        PAND             P1, 1, 2   # 0x28da
        LD_PRED_LOCAL    4, 200   # 0x28dc
        POR              P1, 2, 1   # 0x28e0
        LD_PRED_LOCAL    4, 192   # 0x28e2
        PAND             P1, 2, 1   # 0x28e6
        MOVI48           R14, 1065353216   # 0x28e8
        C_ADD            R4, R3   # 0x28ee
        LD_PRED_LOCAL    4, 188   # 0x28f0
        POR              P1, 2, 1   # 0x28f4
        ADDI_P           R11, 1, R11, 1   # 0x28f6
        LD_PRED_LOCAL    2, 188   # 0x28fa
        MOV_P            R11, 1, R2, R0, R0   # 0x28fe
        MOVI48           R3, 4294967169   # 0x2902
        SETP_LT_NP       P1, R0, R3, R9   # 0x2908
        LD_LOCAL         R7, 96   # 0x290c
        MOV_P            R11, 1, R4, R0, R0   # 0x2910
        MOVI             R3, 127   # 0x2914
        SETP_LT_NP       P1, R0, R3, R9   # 0x2918
        LD_LOCAL         R9, 80   # 0x291c
        MOVI48           R3, 2139095040   # 0x2920
        MOV_P            R11, 1, R3, R0, R0   # 0x2926
        SETP_EQ_NP       P1, R0, R8, R3   # 0x292a
        MOV_P            R11, 1, R2, R0, R0   # 0x292e
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x2932
        MOV_P            R11, 1, R3, R0, R0   # 0x2936
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x293a
        LD_LOCAL         R8, 76   # 0x293e
        MOVI48           R3, 2147483648   # 0x2942
        AND              R4, R1, R3, R0   # 0x2948
        OR               R4, R11, R4, R0   # 0x294c
        LD_LOCAL         R3, 56   # 0x2950
        MOVI48           R11, 2147483647   # 0x2954
        MOV_P            R4, 1, R11, R0, R0   # 0x295a
        C_FMUL           R12, R4   # 0x295e
        C_FMUL           R3, R4   # 0x2960
        ST_LOCAL         R3, 56   # 0x2962
        C_FMUL           R9, R4   # 0x2966
L2968:  LD_LOCAL         R13, 48   # 0x2968
        SETP_LE_F_NP     P1, R0, R1, R5   # 0x296c
        LD_LOCAL         R4, 28   # 0x2970
        LD_LOCAL         R3, 24   # 0x2974
        BRA_PRED         5, L298e   # 0x2978
        BRA              L3184   # 0x297c
L2980:  MOVI48           R0, 8388607   # 0x2980
        LD_LOCAL         R13, 48   # 0x2986
        C_MOV            R12, R9   # 0x298a
        C_MOV            R9, R11   # 0x298c
L298e:  LD_LOCAL         R1, 128   # 0x298e
        C_FMUL           R1, R12   # 0x2992
        ST_LOCAL         R1, 128   # 0x2994
        LD_LOCAL         R1, 132   # 0x2998
        LD_LOCAL         R2, 56   # 0x299c
        C_FMUL           R1, R2   # 0x29a0
        ST_LOCAL         R1, 132   # 0x29a2
        LD_LOCAL         R1, 136   # 0x29a6
        C_FMUL           R1, R9   # 0x29aa
        ST_LOCAL         R1, 136   # 0x29ac
        SETP_EQ_NPI      P1, R0, R6, 1   # 0x29b0
        BRA_PRED         1, L3126   # 0x29b4
        SETP_NE_NPI      P1, R0, R6, 0   # 0x29b8
        LD_LOCAL         R2, 108   # 0x29bc
        ST_LOCAL         R9, 80   # 0x29c0
        ST_LOCAL         R12, 84   # 0x29c4
        BRA_PRED         1, L319c   # 0x29c8
        LD_LOCAL         R1, 56   # 0x29cc
        ST_LOCAL         R1, 56   # 0x29d0
        MOVI48           R5, 864026624   # 0x29d4
        MOVI48           R6, 3212836864   # 0x29da
L29e0:  C_MOV            R1, R7   # 0x29e0
        C_SHLI           R1, 13   # 0x29e2
        C_XOR            R1, R7   # 0x29e4
        SHRI             R2, R1, 17   # 0x29e6
        XOR              R1, R2, R1, R0   # 0x29ea
        C_MOV            R2, R1   # 0x29ee
        C_SHLI           R2, 5   # 0x29f0
        XOR              R1, R2, R1, R0   # 0x29f2
        C_MOV            R2, R1   # 0x29f6
        C_SHLI           R2, 13   # 0x29f8
        C_XOR            R2, R1   # 0x29fa
        SHRI             R3, R2, 17   # 0x29fc
        XOR              R2, R3, R2, R0   # 0x2a00
        C_MOV            R3, R2   # 0x2a04
        C_SHLI           R3, 5   # 0x2a06
        XOR              R7, R3, R2, R0   # 0x2a08
        C_SHRI           R1, 8   # 0x2a0c
        C_MOV            R2, R7   # 0x2a0e
        C_SHRI           R2, 8   # 0x2a10
        CVT_F32_U32      R2, R2, R0, R0   # 0x2a12
        CVT_F32_U32      R4, R1, R0, R0   # 0x2a16
        C_FMUL           R2, R5   # 0x2a1a
        C_FMUL           R4, R5   # 0x2a1c
        C_FADD           R2, R2   # 0x2a1e
        C_FADD           R4, R4   # 0x2a20
        C_FADD           R2, R6   # 0x2a22
        C_FADD           R4, R6   # 0x2a24
        C_MOV            R1, R2   # 0x2a26
        C_FMUL           R1, R1   # 0x2a28
        FFMA_ACC_F0      R1, R4, R4   # 0x2a2a
        SETP_LE_F_NP     P0, R0, R14, R1   # 0x2a2c
        BRA_PRED         0, L29e0   # 0x2a30
        ST_LOCAL         R7, 96   # 0x2a34
        MOVI48           R9, 1065353216   # 0x2a38
        FSUB             R7, R9, R1, R0   # 0x2a3e
        C_MOV            R1, R7   # 0x2a42
        MOVI48           R12, 1266679808   # 0x2a44
        C_FMUL           R1, R12   # 0x2a4a
        MOVI48           R3, 8388608   # 0x2a4c
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x2a52
        C_MOV            R5, R7   # 0x2a56
        MOV_P            R5, 0, R1, R0, R0   # 0x2a58
        MOVI             R1, 0   # 0x2a5c
        MOVI             R13, 24   # 0x2a60
        MOV_P            R1, 0, R13, R0, R0   # 0x2a64
        SHRI             R6, R5, 23   # 0x2a68
        SUB              R1, R6, R1, R0   # 0x2a6c
        C_AND            R5, R0   # 0x2a70
        ADDI             R8, R1, -127   # 0x2a72
        ANDI             R1, R8, 1   # 0x2a76
        SHLI             R1, R1, 23   # 0x2a7a
        C_OR             R1, R5   # 0x2a7e
        C_ADD            R1, R9   # 0x2a80
        RSQRT_F32        R5, R1, R0, R0   # 0x2a82
        C_MOV            R6, R1   # 0x2a86
        C_FMUL           R6, R5   # 0x2a88
        MOVI48           R3, 1056964608   # 0x2a8a
        C_FMUL           R5, R3   # 0x2a90
        FNEG_F0          R9, R6, R0, R0   # 0x2a92
        FFMA_F0          R9, R9, R5, R3   # 0x2a96
        FFMA_ACC_F0      R6, R6, R9   # 0x2a9a
        FNEG_F0          R10, R6, R0, R0   # 0x2a9c
        FFMA_ACC_F0      R1, R10, R6   # 0x2aa0
        FFMA_ACC_F0      R5, R5, R9   # 0x2aa2
        FFMA_F0          R0, R1, R5, R6   # 0x2aa4
        ST_LOCAL         R0, 16   # 0x2aa8
        LD_LOCAL         R1, 88   # 0x2aac
        FABS_F0          R1, R1, R0, R0   # 0x2ab0
        MOVI48           R3, 1036831949   # 0x2ab4
        SETP_LT_F_NP     P0, R0, R3, R1   # 0x2aba
        MOVI48           R1, 1065353216   # 0x2abe
        MOVI             R9, 0   # 0x2ac4
        MOV_P            R1, 0, R9, R0, R0   # 0x2ac8
        MOVI             R6, 0   # 0x2acc
        MOVI48           R3, 1065353216   # 0x2ad0
        MOV_P            R6, 0, R3, R0, R0   # 0x2ad6
        C_MOV            R5, R6   # 0x2ada
        LD_LOCAL         R11, 64   # 0x2adc
        C_FMUL           R5, R11   # 0x2ae0
        C_MOV            R10, R1   # 0x2ae2
        LD_LOCAL         R3, 68   # 0x2ae4
        C_FMUL           R10, R3   # 0x2ae8
        FSUB             R0, R10, R5, R0   # 0x2aea
        ST_LOCAL         R0, 12   # 0x2aee
        LD_LOCAL         R14, 100   # 0x2af2
        C_FMUL           R1, R14   # 0x2af6
        C_MOV            R10, R11   # 0x2af8
        C_FMUL           R10, R9   # 0x2afa
        FSUB             R5, R10, R1, R0   # 0x2afc
        C_FMUL           R6, R14   # 0x2b00
        C_MOV            R10, R3   # 0x2b02
        C_FMUL           R10, R9   # 0x2b04
        FSUB             R6, R6, R10, R0   # 0x2b06
        C_MOV            R10, R6   # 0x2b0a
        C_FMUL           R10, R10   # 0x2b0c
        FFMA_ACC_F0      R10, R5, R5   # 0x2b0e
        FFMA_ACC_F0      R10, R0, R0   # 0x2b10
        C_MOV            R11, R10   # 0x2b12
        C_FMUL           R11, R12   # 0x2b14
        MOVI48           R0, 8388608   # 0x2b16
        SETP_LT_U_NP     P0, R0, R10, R0   # 0x2b1c
        C_MOV            R12, R10   # 0x2b20
        MOV_P            R12, 0, R11, R0, R0   # 0x2b22
        MOVI             R11, 0   # 0x2b26
        MOV_P            R11, 0, R13, R0, R0   # 0x2b2a
        SHRI             R13, R12, 23   # 0x2b2e
        SUB              R11, R13, R11, R0   # 0x2b32
        MOVI48           R0, 8388607   # 0x2b36
        C_AND            R12, R0   # 0x2b3c
        ADDI             R11, R11, -127   # 0x2b3e
        ANDI             R13, R11, 1   # 0x2b42
        SHLI             R13, R13, 23   # 0x2b46
        OR               R12, R13, R12, R0   # 0x2b4a
        MOVI48           R0, 1065353216   # 0x2b4e
        C_ADD            R12, R0   # 0x2b54
        RSQRT_F32        R13, R12, R0, R0   # 0x2b56
        C_MOV            R14, R12   # 0x2b5a
        C_FMUL           R14, R13   # 0x2b5c
        MOVI48           R0, 1056964608   # 0x2b5e
        C_FMUL           R13, R0   # 0x2b64
        FNEG_F0          R9, R14, R0, R0   # 0x2b66
        FFMA_F0          R9, R9, R13, R0   # 0x2b6a
        FFMA_ACC_F0      R14, R14, R9   # 0x2b6e
        FNEG_F0          R0, R14, R0, R0   # 0x2b70
        FFMA_F0          R0, R0, R14, R12   # 0x2b74
        FFMA_F0          R9, R13, R9, R13   # 0x2b78
        FFMA_F0          R0, R0, R9, R14   # 0x2b7c
        ANDI             R8, R8, 1022   # 0x2b80
        SHLI             R8, R8, 22   # 0x2b84
        LD_LOCAL         R1, 16   # 0x2b88
        ADD              R8, R1, R8, R0   # 0x2b8c
        MOVI48           R3, 2139095040   # 0x2b90
        SETP_EQ_NP       P0, R0, R7, R3   # 0x2b96
        MOV_P            R8, 0, R7, R0, R0   # 0x2b9a
        MOVI48           R1, 2147483647   # 0x2b9e
        AND              R9, R7, R1, R0   # 0x2ba4
        ST_LOCAL         R9, 24   # 0x2ba8
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2bac
        MOV_P            R8, 0, R7, R0, R0   # 0x2bb0
        SETP_LT_NPI      P0, R0, R7, 0   # 0x2bb4
        C_MOV            R7, R8   # 0x2bb8
        MOV_P            R7, 0, R1, R0, R0   # 0x2bba
        SETP_NE_NPI      P0, R0, R9, 0   # 0x2bbe
        MOV_P            R8, 0, R7, R0, R0   # 0x2bc2
        ANDI             R7, R11, 1022   # 0x2bc6
        SHLI             R7, R7, 22   # 0x2bca
        ADD              R7, R0, R7, R0   # 0x2bce
        SETP_EQ_NP       P0, R0, R10, R3   # 0x2bd2
        MOV_P            R7, 0, R10, R0, R0   # 0x2bd6
        AND              R0, R10, R1, R0   # 0x2bda
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2bde
        MOV_P            R7, 0, R10, R0, R0   # 0x2be2
        SETP_LT_NPI      P0, R0, R10, 0   # 0x2be6
        C_MOV            R10, R7   # 0x2bea
        MOV_P            R10, 0, R1, R0, R0   # 0x2bec
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2bf0
        MOV_P            R7, 0, R10, R0, R0   # 0x2bf4
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x2bf8
        MOV_P            R7, 0, R1, R0, R0   # 0x2bfc
        AND              R10, R7, R1, R0   # 0x2c00
        C_MOV            R0, R10   # 0x2c04
        MOVI48           R1, 1266679808   # 0x2c06
        C_FMUL           R0, R1   # 0x2c0c
        MOVI48           R1, 8388608   # 0x2c0e
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x2c14
        C_MOV            R12, R10   # 0x2c18
        MOV_P            R12, 0, R0, R0, R0   # 0x2c1a
        MOVI48           R0, 8388607   # 0x2c1e
        AND              R0, R12, R0, R0   # 0x2c24
        MOVI48           R1, 1065353216   # 0x2c28
        C_OR             R0, R1   # 0x2c2e
        RCP_F32          R13, R0, R0, R0   # 0x2c30
        FNEG_F0          R11, R0, R0, R0   # 0x2c34
        FFMA_F0          R14, R11, R13, R1   # 0x2c38
        FFMA_ACC_F0      R13, R13, R14   # 0x2c3c
        FFMA_F0          R14, R11, R13, R1   # 0x2c3e
        FFMA_ACC_F0      R13, R13, R14   # 0x2c42
        FFMA_F0          R14, R11, R13, R1   # 0x2c44
        FFMA_F0          R14, R14, R13, R13   # 0x2c48
        ADDI             R13, R14, -1   # 0x2c4c
        FSUB             R3, R14, R13, R0   # 0x2c50
        MOVI48           R1, 1056964608   # 0x2c54
        C_FMUL           R3, R1   # 0x2c5a
        MOVI48           R1, 1065353216   # 0x2c5c
        FFMA_ACC_F0      R1, R11, R14   # 0x2c62
        FFMA_F0          R0, R0, R3, R1   # 0x2c64
        ANDI             R3, R14, 1   # 0x2c68
        SETP_NE_NPI      P1, R0, R3, 0   # 0x2c6c
        C_MOV            R3, R14   # 0x2c70
        MOV_P            R3, 1, R13, R0, R0   # 0x2c72
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x2c76
        C_MOV            R9, R14   # 0x2c7a
        MOV_P            R9, 2, R3, R0, R0   # 0x2c7c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x2c80
        MOV_P            R9, 2, R13, R0, R0   # 0x2c84
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x2c88
        C_MOV            R13, R14   # 0x2c8c
        MOV_P            R13, 2, R9, R0, R0   # 0x2c8e
        ADDI             R0, R14, 1   # 0x2c92
        FSUB             R3, R0, R14, R0   # 0x2c96
        C_MOV            R9, R13   # 0x2c9a
        MOV_P            R9, 1, R0, R0, R0   # 0x2c9c
        MOVI48           R14, 1056964608   # 0x2ca0
        C_FMUL           R3, R14   # 0x2ca6
        FFMA_F0          R3, R11, R3, R1   # 0x2ca8
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x2cac
        C_MOV            R14, R13   # 0x2cb0
        MOV_P            R14, 1, R9, R0, R0   # 0x2cb2
        MOVI             R9, 0   # 0x2cb6
        SETP_LT_F_NP     P1, R0, R9, R3   # 0x2cba
        MOV_P            R14, 1, R0, R0, R0   # 0x2cbe
        MOVI             R0, 0   # 0x2cc2
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x2cc6
        MOV_P            R13, 1, R14, R0, R0   # 0x2cca
        SHRI             R0, R12, 23   # 0x2cce
        MOVI             R1, 0   # 0x2cd2
        MOVI             R3, 24   # 0x2cd6
        MOV_P            R1, 0, R3, R0, R0   # 0x2cda
        SUB              R0, R1, R0, R0   # 0x2cde
        SHRI             R1, R13, 23   # 0x2ce2
        ADD              R12, R1, R0, R0   # 0x2ce6
        MOVI48           R0, 4294967170   # 0x2cea
        C_SUB            R0, R12   # 0x2cf0
        SETP_LT_NP       P0, R0, R3, R0   # 0x2cf2
        ST_PRED_LOCAL    1, 192   # 0x2cf6
        MOV_P            R0, 0, R3, R0, R0   # 0x2cfa
        MOVI             R14, 1   # 0x2cfe
        SHL              R1, R14, R0, R0   # 0x2d02
        ADDI             R1, R1, -1   # 0x2d06
        MOVI48           R3, 1065353216   # 0x2d0a
        FFMA_ACC_F0      R3, R11, R13   # 0x2d10
        MOVI48           R9, 8388607   # 0x2d12
        AND              R9, R13, R9, R0   # 0x2d18
        MOVI48           R11, 8388608   # 0x2d1c
        OR               R11, R9, R11, R0   # 0x2d22
        AND              R1, R11, R1, R0   # 0x2d26
        C_SHR            R11, R0   # 0x2d2a
        ADDI             R0, R0, -1   # 0x2d2c
        SHL              R0, R14, R0, R0   # 0x2d30
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x2d34
        ST_PRED_LOCAL    1, 196   # 0x2d38
        SETP_EQ_NP       P2, R0, R1, R0   # 0x2d3c
        SHLI             R0, R12, 23   # 0x2d40
        C_OR             R0, R9   # 0x2d44
        ANDI             R1, R11, 1   # 0x2d46
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2d4a
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x2d4e
        PAND             P0, 1, 0   # 0x2d52
        MOVI             R1, 0   # 0x2d54
        SETP_LT_F_NP     P1, R0, R1, R3   # 0x2d58
        POR              P0, 1, 0   # 0x2d5c
        PAND             P0, 2, 0   # 0x2d5e
        LD_PRED_LOCAL    2, 192   # 0x2d60
        POR              P0, 1, 0   # 0x2d64
        ADDI_P           R11, 0, R11, 1   # 0x2d66
        MOVI             R3, 0   # 0x2d6a
        LD_PRED_LOCAL    1, 192   # 0x2d6e
        MOV_P            R11, 0, R3, R0, R0   # 0x2d72
        MOVI48           R1, 1065353216   # 0x2d76
        C_ADD            R0, R1   # 0x2d7c
        MOVI48           R1, 4294967169   # 0x2d7e
        SETP_LT_NP       P0, R0, R1, R12   # 0x2d84
        MOV_P            R11, 0, R0, R0, R0   # 0x2d88
        MOVI             R0, 127   # 0x2d8c
        SETP_LT_NP       P0, R0, R0, R12   # 0x2d90
        MOVI48           R1, 2139095040   # 0x2d94
        MOV_P            R11, 0, R1, R0, R0   # 0x2d9a
        SETP_EQ_NP       P0, R0, R10, R1   # 0x2d9e
        MOV_P            R11, 0, R3, R0, R0   # 0x2da2
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2da6
        MOV_P            R11, 0, R1, R0, R0   # 0x2daa
        MOVI48           R0, 2147483648   # 0x2dae
        AND              R0, R7, R0, R0   # 0x2db4
        OR               R0, R11, R0, R0   # 0x2db8
        SETP_LT_U_NP     P0, R0, R1, R10   # 0x2dbc
        MOVI48           R14, 1065353216   # 0x2dc0
        MOVI48           R13, 2147483647   # 0x2dc6
        MOV_P            R0, 0, R13, R0, R0   # 0x2dcc
        LD_LOCAL         R11, 12   # 0x2dd0
        C_FMUL           R11, R0   # 0x2dd4
        C_FMUL           R5, R0   # 0x2dd6
        C_FMUL           R6, R0   # 0x2dd8
        LD_LOCAL         R12, 68   # 0x2dda
        C_MOV            R0, R12   # 0x2dde
        C_FMUL           R0, R6   # 0x2de0
        LD_LOCAL         R3, 64   # 0x2de2
        C_MOV            R1, R3   # 0x2de6
        C_FMUL           R1, R5   # 0x2de8
        FSUB             R0, R1, R0, R0   # 0x2dea
        C_MOV            R1, R3   # 0x2dee
        C_MOV            R9, R3   # 0x2df0
        C_FMUL           R1, R11   # 0x2df2
        LD_LOCAL         R7, 100   # 0x2df4
        C_MOV            R3, R7   # 0x2df8
        C_FMUL           R3, R6   # 0x2dfa
        FSUB             R1, R3, R1, R0   # 0x2dfc
        C_MOV            R3, R7   # 0x2e00
        C_MOV            R10, R7   # 0x2e02
        C_FMUL           R3, R5   # 0x2e04
        C_MOV            R7, R12   # 0x2e06
        C_FMUL           R7, R11   # 0x2e08
        FSUB             R3, R7, R3, R0   # 0x2e0a
        C_FMUL           R11, R4   # 0x2e0e
        C_FMUL           R5, R4   # 0x2e10
        C_FMUL           R6, R4   # 0x2e12
        FFMA_F0          R3, R3, R2, R6   # 0x2e14
        FFMA_F0          R1, R1, R2, R5   # 0x2e18
        FFMA_F0          R0, R0, R2, R11   # 0x2e1c
        MOVI48           R2, 953267991   # 0x2e20
        LD_LOCAL         R4, 48   # 0x2e26
        FFMA_ACC_F0      R4, R10, R2   # 0x2e2a
        ST_LOCAL         R4, 12   # 0x2e2c
        LD_LOCAL         R4, 60   # 0x2e30
        FFMA_ACC_F0      R4, R12, R2   # 0x2e34
        ST_LOCAL         R4, 16   # 0x2e36
        LD_LOCAL         R4, 52   # 0x2e3a
        FFMA_F0          R2, R9, R2, R4   # 0x2e3e
        ST_LOCAL         R2, 20   # 0x2e42
        LD_LOCAL         R2, 24   # 0x2e46
        MOVI48           R4, 2139095040   # 0x2e4a
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x2e50
        MOV_P            R8, 0, R13, R0, R0   # 0x2e54
        FFMA_F0          R10, R10, R8, R0   # 0x2e58
        FFMA_F0          R11, R12, R8, R1   # 0x2e5c
        FFMA_F0          R12, R9, R8, R3   # 0x2e60
        C_MOV            R0, R12   # 0x2e64
        C_FMUL           R0, R0   # 0x2e66
        FFMA_ACC_F0      R0, R11, R11   # 0x2e68
        FFMA_F0          R1, R10, R10, R0   # 0x2e6a
        C_MOV            R0, R1   # 0x2e6e
        MOVI48           R2, 1266679808   # 0x2e70
        C_FMUL           R0, R2   # 0x2e76
        MOVI48           R7, 8388608   # 0x2e78
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x2e7e
        C_MOV            R2, R1   # 0x2e82
        MOV_P            R2, 0, R0, R0, R0   # 0x2e84
        MOVI             R0, 0   # 0x2e88
        MOVI             R3, 24   # 0x2e8c
        MOV_P            R0, 0, R3, R0, R0   # 0x2e90
        SHRI             R3, R2, 23   # 0x2e94
        SUB              R0, R3, R0, R0   # 0x2e98
        MOVI48           R8, 8388607   # 0x2e9c
        C_AND            R2, R8   # 0x2ea2
        ADDI             R0, R0, -127   # 0x2ea4
        ANDI             R3, R0, 1   # 0x2ea8
        SHLI             R3, R3, 23   # 0x2eac
        OR               R2, R3, R2, R0   # 0x2eb0
        C_ADD            R2, R14   # 0x2eb4
        RSQRT_F32        R3, R2, R0, R0   # 0x2eb6
        C_MOV            R4, R2   # 0x2eba
        C_FMUL           R4, R3   # 0x2ebc
        MOVI48           R6, 1056964608   # 0x2ebe
        C_FMUL           R3, R6   # 0x2ec4
        FNEG_F0          R5, R4, R0, R0   # 0x2ec6
        FFMA_F0          R5, R5, R3, R6   # 0x2eca
        MOVI48           R13, 1056964608   # 0x2ece
        FFMA_ACC_F0      R4, R4, R5   # 0x2ed4
        FNEG_F0          R6, R4, R0, R0   # 0x2ed6
        FFMA_ACC_F0      R2, R6, R4   # 0x2eda
        FFMA_ACC_F0      R3, R3, R5   # 0x2edc
        FFMA_F0          R2, R2, R3, R4   # 0x2ede
        ANDI             R0, R0, 1022   # 0x2ee2
        SHLI             R0, R0, 22   # 0x2ee6
        ADD              R0, R2, R0, R0   # 0x2eea
        MOVI48           R5, 2139095040   # 0x2eee
        SETP_EQ_NP       P0, R0, R1, R5   # 0x2ef4
        MOV_P            R0, 0, R1, R0, R0   # 0x2ef8
        MOVI48           R4, 2147483647   # 0x2efc
        AND              R2, R1, R4, R0   # 0x2f02
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2f06
        MOV_P            R0, 0, R1, R0, R0   # 0x2f0a
        SETP_LT_NPI      P0, R0, R1, 0   # 0x2f0e
        C_MOV            R1, R0   # 0x2f12
        MOV_P            R1, 0, R4, R0, R0   # 0x2f14
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2f18
        MOV_P            R0, 0, R1, R0, R0   # 0x2f1c
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x2f20
        MOV_P            R0, 0, R4, R0, R0   # 0x2f24
        AND              R1, R0, R4, R0   # 0x2f28
        C_MOV            R2, R1   # 0x2f2c
        MOVI48           R3, 1266679808   # 0x2f2e
        C_FMUL           R2, R3   # 0x2f34
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x2f36
        C_MOV            R5, R1   # 0x2f3a
        MOV_P            R5, 0, R2, R0, R0   # 0x2f3c
        AND              R2, R5, R8, R0   # 0x2f40
        OR               R3, R2, R14, R0   # 0x2f44
        RCP_F32          R4, R3, R0, R0   # 0x2f48
        FNEG_F0          R2, R3, R0, R0   # 0x2f4c
        FFMA_F0          R6, R2, R4, R14   # 0x2f50
        FFMA_ACC_F0      R4, R4, R6   # 0x2f54
        FFMA_F0          R6, R2, R4, R14   # 0x2f56
        FFMA_ACC_F0      R4, R4, R6   # 0x2f5a
        FFMA_F0          R6, R2, R4, R14   # 0x2f5c
        FFMA_ACC_F0      R4, R6, R4   # 0x2f60
        ADDI             R6, R4, -1   # 0x2f62
        FSUB             R7, R4, R6, R0   # 0x2f66
        C_FMUL           R7, R13   # 0x2f6a
        FFMA_F0          R8, R2, R4, R14   # 0x2f6c
        FFMA_F0          R3, R3, R7, R8   # 0x2f70
        ANDI             R7, R4, 1   # 0x2f74
        SETP_NE_NPI      P1, R0, R7, 0   # 0x2f78
        C_MOV            R7, R4   # 0x2f7c
        MOV_P            R7, 1, R6, R0, R0   # 0x2f7e
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x2f82
        C_MOV            R9, R4   # 0x2f86
        MOV_P            R9, 2, R7, R0, R0   # 0x2f88
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x2f8c
        MOV_P            R9, 2, R6, R0, R0   # 0x2f90
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x2f94
        C_MOV            R3, R4   # 0x2f98
        MOV_P            R3, 2, R9, R0, R0   # 0x2f9a
        ADDI             R6, R4, 1   # 0x2f9e
        FSUB             R4, R6, R4, R0   # 0x2fa2
        C_FMUL           R4, R13   # 0x2fa6
        C_MOV            R7, R3   # 0x2fa8
        MOV_P            R7, 1, R6, R0, R0   # 0x2faa
        FFMA_F0          R4, R2, R4, R8   # 0x2fae
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x2fb2
        C_MOV            R9, R3   # 0x2fb6
        MOV_P            R9, 1, R7, R0, R0   # 0x2fb8
        MOVI             R7, 0   # 0x2fbc
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x2fc0
        MOV_P            R9, 1, R6, R0, R0   # 0x2fc4
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x2fc8
        MOVI             R13, 0   # 0x2fcc
        MOV_P            R3, 1, R9, R0, R0   # 0x2fd0
        SHRI             R4, R5, 23   # 0x2fd4
        MOVI             R5, 0   # 0x2fd8
        MOVI             R6, 24   # 0x2fdc
        MOV_P            R5, 0, R6, R0, R0   # 0x2fe0
        SUB              R4, R5, R4, R0   # 0x2fe4
        SHRI             R5, R3, 23   # 0x2fe8
        C_ADD            R5, R4   # 0x2fec
        MOVI48           R4, 4294967170   # 0x2fee
        C_SUB            R4, R5   # 0x2ff4
        SETP_LT_NP       P0, R0, R6, R4   # 0x2ff6
        ST_PRED_LOCAL    1, 192   # 0x2ffa
        MOVI             R6, 24   # 0x2ffe
        MOV_P            R4, 0, R6, R0, R0   # 0x3002
        FFMA_F0          R6, R2, R3, R14   # 0x3006
        MOVI48           R2, 8388607   # 0x300a
        C_AND            R3, R2   # 0x3010
        ADDI             R2, R4, -1   # 0x3012
        MOVI             R8, 1   # 0x3016
        SHL              R7, R8, R2, R0   # 0x301a
        C_SHL            R8, R4   # 0x301e
        MOVI48           R2, 8388608   # 0x3020
        OR               R9, R3, R2, R0   # 0x3026
        SHR              R2, R9, R4, R0   # 0x302a
        ADDI             R4, R8, -1   # 0x302e
        AND              R4, R9, R4, R0   # 0x3032
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x3036
        ST_PRED_LOCAL    1, 196   # 0x303a
        SETP_EQ_NP       P0, R0, R4, R7   # 0x303e
        ST_PRED_LOCAL    1, 200   # 0x3042
        SHLI             R4, R5, 23   # 0x3046
        OR               R3, R4, R3, R0   # 0x304a
        ANDI             R4, R2, 1   # 0x304e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3052
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x3056
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x305a
        PAND             P0, 2, 0   # 0x305e
        POR              P0, 1, 0   # 0x3060
        LD_PRED_LOCAL    2, 196   # 0x3062
        PAND             P0, 1, 0   # 0x3066
        C_ADD            R3, R14   # 0x3068
        LD_PRED_LOCAL    2, 192   # 0x306a
        POR              P0, 1, 0   # 0x306e
        ADDI_P           R2, 0, R2, 1   # 0x3070
        MOVI             R6, 0   # 0x3074
        LD_PRED_LOCAL    1, 192   # 0x3078
        MOV_P            R2, 0, R6, R0, R0   # 0x307c
        MOVI48           R4, 4294967169   # 0x3080
        SETP_LT_NP       P0, R0, R4, R5   # 0x3086
        MOV_P            R2, 0, R3, R0, R0   # 0x308a
        MOVI             R3, 127   # 0x308e
        SETP_LT_NP       P0, R0, R3, R5   # 0x3092
        MOVI48           R4, 2139095040   # 0x3096
        MOV_P            R2, 0, R4, R0, R0   # 0x309c
        SETP_EQ_NP       P0, R0, R1, R4   # 0x30a0
        MOV_P            R2, 0, R6, R0, R0   # 0x30a4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x30a8
        MOV_P            R2, 0, R4, R0, R0   # 0x30ac
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x30b0
        MOVI48           R1, 2147483648   # 0x30b4
        C_AND            R0, R1   # 0x30ba
        OR               R0, R2, R0, R0   # 0x30bc
        MOVI             R2, 0   # 0x30c0
        MOVI48           R1, 2147483647   # 0x30c4
        MOV_P            R0, 0, R1, R0, R0   # 0x30ca
        C_FMUL           R10, R0   # 0x30ce
        ST_LOCAL         R10, 32   # 0x30d0
        C_FMUL           R11, R0   # 0x30d4
        ST_LOCAL         R11, 24   # 0x30d6
        C_FMUL           R12, R0   # 0x30da
        ST_LOCAL         R12, 28   # 0x30dc
        LD_LOCAL         R3, 116   # 0x30e0
        LD_LOCAL         R4, 120   # 0x30e4
        LD_LOCAL         R5, 124   # 0x30e8
        LD_LOCAL         R9, 80   # 0x30ec
        LD_LOCAL         R10, 56   # 0x30f0
        LD_LOCAL         R12, 84   # 0x30f4
        LD_LOCAL         R1, 104   # 0x30f8
        BRA              L3bfc   # 0x30fc
L3100:  C_MOV            R1, R5   # 0x3100
        MOVI48           R8, 1065353216   # 0x3102
        MOVI             R6, 0   # 0x3108
        MOVI48           R11, 1061158912   # 0x310c
        MOVI48           R12, 1061158912   # 0x3112
        MOVI48           R9, 1061158912   # 0x3118
        MOVI             R10, 0   # 0x311e
        BRA              L2302   # 0x3122
L3126:  ST_LOCAL         R7, 96   # 0x3126
        MOVI48           R0, 953267991   # 0x312a
        LD_LOCAL         R1, 100   # 0x3130
        FFMA_F0          R1, R1, R0, R13   # 0x3134
        ST_LOCAL         R1, 12   # 0x3138
        LD_LOCAL         R1, 60   # 0x313c
        LD_LOCAL         R5, 68   # 0x3140
        FFMA_ACC_F0      R1, R5, R0   # 0x3144
        ST_LOCAL         R1, 16   # 0x3146
        LD_LOCAL         R1, 52   # 0x314a
        LD_LOCAL         R5, 64   # 0x314e
        FFMA_F0          R0, R5, R0, R1   # 0x3152
        ST_LOCAL         R0, 20   # 0x3156
        MOVI48           R0, 3221225472   # 0x315a
        LD_LOCAL         R1, 108   # 0x3160
        C_FMUL           R1, R0   # 0x3164
        LD_LOCAL         R0, 32   # 0x3166
        FFMA_ACC_F0      R0, R8, R1   # 0x316a
        ST_LOCAL         R0, 32   # 0x316c
        FFMA_ACC_F0      R3, R10, R1   # 0x3170
        ST_LOCAL         R3, 24   # 0x3172
        LD_LOCAL         R0, 88   # 0x3176
        FFMA_ACC_F0      R4, R0, R1   # 0x317a
        ST_LOCAL         R4, 28   # 0x317c
        MOVI             R2, 0   # 0x3180
L3184:  LD_LOCAL         R3, 116   # 0x3184
        LD_LOCAL         R4, 120   # 0x3188
        LD_LOCAL         R5, 124   # 0x318c
        LD_LOCAL         R1, 104   # 0x3190
        LD_LOCAL         R10, 56   # 0x3194
        BRA              L3bfc   # 0x3198
L319c:  SETP_LT_F_NPI    P1, R0, R2, 0   # 0x319c
        MOVI48           R0, 1074790400   # 0x31a0
        MOVI48           R1, 1055100474   # 0x31a6
        MOV_P            R0, 1, R1, R0, R0   # 0x31ac
        C_MOV            R1, R4   # 0x31b0
        LD_LOCAL         R5, 64   # 0x31b2
        C_FMUL           R1, R5   # 0x31b6
        LD_LOCAL         R6, 68   # 0x31b8
        FFMA_ACC_F0      R1, R3, R6   # 0x31bc
        LD_LOCAL         R9, 32   # 0x31be
        C_MOV            R12, R2   # 0x31c2
        LD_LOCAL         R2, 100   # 0x31c4
        FFMA_F0          R11, R9, R2, R1   # 0x31c8
        C_MOV            R1, R12   # 0x31cc
        C_MOV            R14, R3   # 0x31ce
        MOVI48           R3, 3221225472   # 0x31d0
        C_FMUL           R1, R3   # 0x31d6
        FFMA_F0          R3, R8, R1, R9   # 0x31d8
        ST_LOCAL         R3, 112   # 0x31dc
        FFMA_F0          R3, R10, R1, R14   # 0x31e0
        ST_LOCAL         R3, 144   # 0x31e4
        LD_LOCAL         R14, 88   # 0x31e8
        FFMA_F0          R1, R14, R1, R4   # 0x31ec
        ST_LOCAL         R1, 148   # 0x31f0
        ST_LOCAL         R11, 12   # 0x31f4
        C_FMUL           R11, R11   # 0x31f8
        MOVI48           R3, 1065353216   # 0x31fa
        FSUB             R1, R3, R11, R0   # 0x3200
        C_FMUL           R0, R1   # 0x3204
        FSUB             R1, R3, R0, R0   # 0x3206
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x320a
        PXOR             P1, 1, 0   # 0x320e
        MOVI             R3, 24   # 0x3210
        ST_LOCAL         R1, 140   # 0x3214
        BRA_PRED         5, L38d6   # 0x3218
        LD_LOCAL         R0, 112   # 0x321c
        LD_LOCAL         R0, 84   # 0x3220
        LD_LOCAL         R0, 56   # 0x3224
        ST_LOCAL         R0, 56   # 0x3228
        LD_LOCAL         R0, 80   # 0x322c
        C_MOV            R0, R1   # 0x3230
        MOVI48           R2, 1266679808   # 0x3232
        C_FMUL           R0, R2   # 0x3238
        MOVI48           R5, 8388608   # 0x323a
        C_MOV            R2, R1   # 0x3240
        SETP_LT_U_NP     P1, R0, R2, R5   # 0x3242
        C_MOV            R1, R2   # 0x3246
        MOV_P            R1, 1, R0, R0, R0   # 0x3248
        MOVI             R0, 0   # 0x324c
        MOV_P            R0, 1, R3, R0, R0   # 0x3250
        SHRI             R3, R1, 23   # 0x3254
        SUB              R0, R3, R0, R0   # 0x3258
        MOVI48           R3, 8388607   # 0x325c
        C_AND            R1, R3   # 0x3262
        ADDI             R0, R0, -127   # 0x3264
        ANDI             R3, R0, 1   # 0x3268
        SHLI             R3, R3, 23   # 0x326c
        OR               R1, R3, R1, R0   # 0x3270
        MOVI48           R3, 1065353216   # 0x3274
        C_ADD            R1, R3   # 0x327a
        RSQRT_F32        R3, R1, R0, R0   # 0x327c
        C_MOV            R9, R4   # 0x3280
        C_MOV            R4, R1   # 0x3282
        C_FMUL           R4, R3   # 0x3284
        MOVI48           R5, 1056964608   # 0x3286
        C_FMUL           R3, R5   # 0x328c
        MOVI48           R6, 1056964608   # 0x328e
        FNEG_F0          R5, R4, R0, R0   # 0x3294
        FFMA_F0          R5, R5, R3, R6   # 0x3298
        FFMA_ACC_F0      R4, R4, R5   # 0x329c
        ST_LOCAL         R7, 96   # 0x329e
        FNEG_F0          R7, R4, R0, R0   # 0x32a2
        FFMA_ACC_F0      R1, R7, R4   # 0x32a6
        FFMA_ACC_F0      R3, R3, R5   # 0x32a8
        FFMA_F0          R1, R1, R3, R4   # 0x32aa
        ANDI             R0, R0, 1022   # 0x32ae
        SHLI             R0, R0, 22   # 0x32b2
        ADD              R0, R1, R0, R0   # 0x32b6
        MOVI48           R13, 2139095040   # 0x32ba
        SETP_EQ_NP       P1, R0, R2, R13   # 0x32c0
        MOV_P            R0, 1, R2, R0, R0   # 0x32c4
        MOVI48           R11, 2147483647   # 0x32c8
        AND              R1, R2, R11, R0   # 0x32ce
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x32d2
        MOV_P            R0, 1, R2, R0, R0   # 0x32d6
        SETP_LT_NPI      P1, R0, R2, 0   # 0x32da
        C_MOV            R3, R0   # 0x32de
        MOV_P            R3, 1, R11, R0, R0   # 0x32e0
        SETP_NE_NPI      P1, R0, R1, 0   # 0x32e4
        MOV_P            R0, 1, R3, R0, R0   # 0x32e8
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x32ec
        MOVI48           R2, 1069547520   # 0x32f0
        MOVI48           R3, 1059760811   # 0x32f6
        MOV_P            R2, 1, R3, R0, R0   # 0x32fc
        POR              P2, 1, 1   # 0x3300
        ST_PRED_LOCAL    4, 184   # 0x3302
        SETP_LT_U_NP     P1, R0, R13, R1   # 0x3306
        MOV_P            R0, 1, R11, R0, R0   # 0x330a
        C_FMUL           R9, R2   # 0x330e
        LD_LOCAL         R4, 24   # 0x3310
        C_FMUL           R4, R2   # 0x3314
        LD_LOCAL         R3, 32   # 0x3316
        C_FMUL           R3, R2   # 0x331a
        LD_LOCAL         R1, 12   # 0x331c
        C_FMUL           R2, R1   # 0x3320
        C_FADD           R2, R0   # 0x3322
        FNEG_F0          R0, R2, R0, R0   # 0x3324
        MOV_P            R0, 2, R2, R0, R0   # 0x3328
        C_MOV            R1, R8   # 0x332c
        C_FMUL           R1, R0   # 0x332e
        FSUB             R3, R3, R1, R0   # 0x3330
        ST_LOCAL         R3, 24   # 0x3334
        C_MOV            R1, R10   # 0x3338
        C_FMUL           R1, R0   # 0x333a
        FSUB             R4, R4, R1, R0   # 0x333c
        C_MOV            R1, R14   # 0x3340
        C_FMUL           R1, R0   # 0x3342
        FSUB             R2, R9, R1, R0   # 0x3344
        C_MOV            R0, R2   # 0x3348
        C_FMUL           R0, R0   # 0x334a
        FFMA_ACC_F0      R0, R4, R4   # 0x334c
        FFMA_F0          R5, R3, R3, R0   # 0x334e
        C_MOV            R0, R5   # 0x3352
        MOVI48           R1, 1266679808   # 0x3354
        C_FMUL           R0, R1   # 0x335a
        MOVI48           R3, 8388608   # 0x335c
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x3362
        C_MOV            R1, R5   # 0x3366
        MOV_P            R1, 1, R0, R0, R0   # 0x3368
        MOVI             R0, 0   # 0x336c
        MOVI             R6, 24   # 0x3370
        MOV_P            R0, 1, R6, R0, R0   # 0x3374
        SHRI             R7, R1, 23   # 0x3378
        SUB              R0, R7, R0, R0   # 0x337c
        MOVI48           R12, 8388607   # 0x3380
        C_AND            R1, R12   # 0x3386
        ADDI             R0, R0, -127   # 0x3388
        ANDI             R7, R0, 1   # 0x338c
        SHLI             R7, R7, 23   # 0x3390
        OR               R1, R7, R1, R0   # 0x3394
        MOVI48           R6, 1065353216   # 0x3398
        C_ADD            R1, R6   # 0x339e
        RSQRT_F32        R7, R1, R0, R0   # 0x33a0
        C_MOV            R8, R1   # 0x33a4
        C_FMUL           R8, R7   # 0x33a6
        MOVI48           R6, 1056964608   # 0x33a8
        C_FMUL           R7, R6   # 0x33ae
        FNEG_F0          R9, R8, R0, R0   # 0x33b0
        FFMA_F0          R9, R9, R7, R6   # 0x33b4
        FFMA_ACC_F0      R8, R8, R9   # 0x33b8
        MOVI48           R6, 1065353216   # 0x33ba
        FNEG_F0          R10, R8, R0, R0   # 0x33c0
        FFMA_ACC_F0      R1, R10, R8   # 0x33c4
        FFMA_ACC_F0      R7, R7, R9   # 0x33c6
        FFMA_F0          R1, R1, R7, R8   # 0x33c8
        ANDI             R0, R0, 1022   # 0x33cc
        SHLI             R0, R0, 22   # 0x33d0
        C_ADD            R1, R0   # 0x33d4
        SETP_EQ_NP       P1, R0, R5, R13   # 0x33d6
        MOV_P            R1, 1, R5, R0, R0   # 0x33da
        AND              R0, R5, R11, R0   # 0x33de
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x33e2
        MOV_P            R1, 1, R5, R0, R0   # 0x33e6
        SETP_LT_NPI      P1, R0, R5, 0   # 0x33ea
        C_MOV            R5, R1   # 0x33ee
        MOV_P            R5, 1, R11, R0, R0   # 0x33f0
        SETP_NE_NPI      P1, R0, R0, 0   # 0x33f4
        MOV_P            R1, 1, R5, R0, R0   # 0x33f8
        SETP_LT_U_NP     P1, R0, R13, R0   # 0x33fc
        MOV_P            R1, 1, R11, R0, R0   # 0x3400
        AND              R5, R1, R11, R0   # 0x3404
        C_MOV            R0, R5   # 0x3408
        MOVI48           R7, 1266679808   # 0x340a
        C_FMUL           R0, R7   # 0x3410
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x3412
        ST_PRED_LOCAL    2, 192   # 0x3416
        MOVI48           R14, 8388608   # 0x341a
        C_MOV            R8, R5   # 0x3420
        MOV_P            R8, 1, R0, R0, R0   # 0x3422
        AND              R0, R8, R12, R0   # 0x3426
        C_OR             R0, R6   # 0x342a
        RCP_F32          R9, R0, R0, R0   # 0x342c
        FNEG_F0          R7, R0, R0, R0   # 0x3430
        FFMA_F0          R10, R7, R9, R6   # 0x3434
        FFMA_ACC_F0      R9, R9, R10   # 0x3438
        FFMA_F0          R10, R7, R9, R6   # 0x343a
        FFMA_ACC_F0      R9, R9, R10   # 0x343e
        FFMA_F0          R10, R7, R9, R6   # 0x3440
        FFMA_F0          R10, R10, R9, R9   # 0x3444
        ADDI             R9, R10, -1   # 0x3448
        FSUB             R11, R10, R9, R0   # 0x344c
        MOVI48           R3, 1056964608   # 0x3450
        C_FMUL           R11, R3   # 0x3456
        FFMA_F0          R12, R7, R10, R6   # 0x3458
        FFMA_F0          R0, R0, R11, R12   # 0x345c
        ANDI             R11, R10, 1   # 0x3460
        SETP_NE_NPI      P1, R0, R11, 0   # 0x3464
        C_MOV            R11, R10   # 0x3468
        MOV_P            R11, 1, R9, R0, R0   # 0x346a
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x346e
        C_MOV            R13, R10   # 0x3472
        MOV_P            R13, 2, R11, R0, R0   # 0x3474
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x3478
        MOV_P            R13, 2, R9, R0, R0   # 0x347c
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x3480
        C_MOV            R9, R10   # 0x3484
        MOV_P            R9, 2, R13, R0, R0   # 0x3486
        ADDI             R0, R10, 1   # 0x348a
        FSUB             R10, R0, R10, R0   # 0x348e
        C_MOV            R11, R9   # 0x3492
        MOV_P            R11, 1, R0, R0, R0   # 0x3494
        C_FMUL           R10, R3   # 0x3498
        FFMA_F0          R10, R7, R10, R12   # 0x349a
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x349e
        C_MOV            R13, R9   # 0x34a2
        MOV_P            R13, 1, R11, R0, R0   # 0x34a4
        MOVI             R3, 0   # 0x34a8
        SETP_LT_F_NP     P1, R0, R3, R10   # 0x34ac
        MOV_P            R13, 1, R0, R0, R0   # 0x34b0
        SETP_LT_F_NP     P1, R0, R3, R12   # 0x34b4
        MOV_P            R9, 1, R13, R0, R0   # 0x34b8
        SHRI             R0, R8, 23   # 0x34bc
        MOVI             R8, 0   # 0x34c0
        MOVI             R3, 24   # 0x34c4
        LD_PRED_LOCAL    2, 192   # 0x34c8
        MOV_P            R8, 1, R3, R0, R0   # 0x34cc
        SUB              R0, R8, R0, R0   # 0x34d0
        SHRI             R8, R9, 23   # 0x34d4
        ADD              R10, R8, R0, R0   # 0x34d8
        MOVI48           R0, 4294967170   # 0x34dc
        C_SUB            R0, R10   # 0x34e2
        SETP_LT_NP       P1, R0, R3, R0   # 0x34e4
        ST_PRED_LOCAL    2, 192   # 0x34e8
        MOV_P            R0, 1, R3, R0, R0   # 0x34ec
        ADDI             R8, R0, -1   # 0x34f0
        MOVI             R12, 1   # 0x34f4
        SHL              R11, R12, R8, R0   # 0x34f8
        C_SHL            R12, R0   # 0x34fc
        MOVI48           R3, 8388607   # 0x34fe
        AND              R13, R9, R3, R0   # 0x3504
        OR               R14, R13, R14, R0   # 0x3508
        SHR              R8, R14, R0, R0   # 0x350c
        ADDI             R0, R12, -1   # 0x3510
        AND              R0, R14, R0, R0   # 0x3514
        MOVI48           R14, 2147483647   # 0x3518
        SETP_LT_U_NP     P1, R0, R11, R0   # 0x351e
        ST_PRED_LOCAL    2, 196   # 0x3522
        SETP_EQ_NP       P1, R0, R0, R11   # 0x3526
        ST_PRED_LOCAL    2, 200   # 0x352a
        SHLI             R0, R10, 23   # 0x352e
        C_OR             R0, R13   # 0x3532
        FFMA_F0          R7, R7, R9, R6   # 0x3534
        ANDI             R9, R8, 1   # 0x3538
        SETP_NE_NPI      P1, R0, R9, 0   # 0x353c
        ST_PRED_LOCAL    2, 204   # 0x3540
        MOVI             R3, 0   # 0x3544
        SETP_LT_F_NP     P1, R0, R3, R7   # 0x3548
        ST_PRED_LOCAL    2, 208   # 0x354c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x3550
        LD_PRED_LOCAL    4, 200   # 0x3554
        PAND             P1, 1, 2   # 0x3558
        LD_PRED_LOCAL    4, 204   # 0x355a
        POR              P1, 2, 1   # 0x355e
        LD_PRED_LOCAL    4, 196   # 0x3560
        PAND             P1, 2, 1   # 0x3564
        C_ADD            R0, R6   # 0x3566
        LD_PRED_LOCAL    4, 192   # 0x3568
        POR              P1, 2, 1   # 0x356c
        ADDI_P           R8, 1, R8, 1   # 0x356e
        LD_PRED_LOCAL    2, 192   # 0x3572
        MOV_P            R8, 1, R3, R0, R0   # 0x3576
        MOVI48           R6, 4294967169   # 0x357a
        SETP_LT_NP       P1, R0, R6, R10   # 0x3580
        MOV_P            R8, 1, R0, R0, R0   # 0x3584
        MOVI             R0, 127   # 0x3588
        SETP_LT_NP       P1, R0, R0, R10   # 0x358c
        MOVI48           R10, 1065353216   # 0x3590
        MOVI48           R6, 2139095040   # 0x3596
        MOV_P            R8, 1, R6, R0, R0   # 0x359c
        SETP_EQ_NP       P1, R0, R5, R6   # 0x35a0
        MOV_P            R8, 1, R3, R0, R0   # 0x35a4
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x35a8
        MOV_P            R8, 1, R6, R0, R0   # 0x35ac
        SETP_LT_U_NP     P1, R0, R6, R5   # 0x35b0
        MOVI48           R0, 2147483648   # 0x35b4
        AND              R0, R1, R0, R0   # 0x35ba
        OR               R0, R8, R0, R0   # 0x35be
        MOV_P            R0, 1, R14, R0, R0   # 0x35c2
        C_FMUL           R4, R0   # 0x35c6
        C_FMUL           R2, R0   # 0x35c8
        LD_LOCAL         R1, 88   # 0x35ca
        ST_LOCAL         R2, 32   # 0x35ce
        C_FMUL           R1, R2   # 0x35d2
        ST_LOCAL         R4, 28   # 0x35d4
        LD_LOCAL         R2, 72   # 0x35d8
        FFMA_ACC_F0      R1, R4, R2   # 0x35dc
        LD_LOCAL         R2, 24   # 0x35de
        C_FMUL           R2, R0   # 0x35e2
        ST_LOCAL         R2, 24   # 0x35e4
        LD_LOCAL         R0, 76   # 0x35e8
        FFMA_F0          R0, R2, R0, R1   # 0x35ec
        LD_LOCAL         R1, 12   # 0x35f0
        FNEG_F0          R1, R1, R0, R0   # 0x35f4
        LD_PRED_LOCAL    2, 188   # 0x35f8
        MOV_P            R0, 1, R1, R0, R0   # 0x35fc
        LD_LOCAL         R2, 96   # 0x3600
        C_MOV            R1, R2   # 0x3604
        C_SHLI           R1, 13   # 0x3606
        C_XOR            R1, R2   # 0x3608
        SHRI             R5, R1, 17   # 0x360a
        XOR              R1, R5, R1, R0   # 0x360e
        C_MOV            R5, R1   # 0x3612
        C_SHLI           R5, 5   # 0x3614
        XOR              R1, R5, R1, R0   # 0x3616
        ST_LOCAL         R1, 96   # 0x361a
        C_SHRI           R1, 8   # 0x361e
        CVT_F32_U32      R6, R1, R0, R0   # 0x3620
        MOVI48           R1, 864026624   # 0x3624
        C_FMUL           R6, R1   # 0x362a
        FSUB             R1, R10, R0, R0   # 0x362c
        C_MOV            R0, R1   # 0x3630
        C_FMUL           R0, R0   # 0x3632
        C_MOV            R5, R0   # 0x3634
        MOVI48           R2, 1064682127   # 0x3636
        C_FMUL           R5, R2   # 0x363c
        C_FMUL           R0, R5   # 0x363e
        C_FMUL           R1, R0   # 0x3640
        MOVI48           R0, 1025758986   # 0x3642
        C_FADD           R1, R0   # 0x3648
        C_MOV            R5, R1   # 0x364a
        MOVI48           R0, 1056964608   # 0x364c
        C_FMUL           R5, R0   # 0x3652
        MOVI48           R0, 1048576000   # 0x3654
        C_FADD           R5, R0   # 0x365a
        SETP_LT_F_NP     P1, R0, R6, R5   # 0x365c
        PXOR             P0, 1, 0   # 0x3660
        BRA_PRED         0, L3912   # 0x3662
        MOVI48           R0, 953267991   # 0x3666
        LD_LOCAL         R2, 48   # 0x366c
        LD_LOCAL         R3, 100   # 0x3670
        FFMA_ACC_F0      R2, R3, R0   # 0x3674
        ST_LOCAL         R2, 12   # 0x3676
        LD_LOCAL         R2, 60   # 0x367a
        LD_LOCAL         R3, 68   # 0x367e
        FFMA_ACC_F0      R2, R3, R0   # 0x3682
        ST_LOCAL         R2, 16   # 0x3684
        LD_LOCAL         R2, 52   # 0x3688
        LD_LOCAL         R3, 64   # 0x368c
        FFMA_F0          R0, R3, R0, R2   # 0x3690
        ST_LOCAL         R0, 20   # 0x3694
        FABS_F0          R2, R5, R0, R0   # 0x3698
        MOVI48           R8, 1266679808   # 0x369c
        C_FMUL           R2, R8   # 0x36a2
        AND              R0, R5, R14, R0   # 0x36a4
        MOVI48           R3, 8388608   # 0x36a8
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x36ae
        ST_PRED_LOCAL    1, 192   # 0x36b2
        MOVI48           R11, 8388608   # 0x36b6
        C_MOV            R4, R0   # 0x36bc
        MOV_P            R4, 0, R2, R0, R0   # 0x36be
        MOVI48           R2, 8388607   # 0x36c2
        AND              R2, R4, R2, R0   # 0x36c8
        MOVI48           R12, 8388607   # 0x36cc
        OR               R7, R2, R10, R0   # 0x36d2
        RCP_F32          R2, R7, R0, R0   # 0x36d6
        FNEG_F0          R3, R7, R0, R0   # 0x36da
        FFMA_F0          R6, R3, R2, R10   # 0x36de
        FFMA_ACC_F0      R2, R2, R6   # 0x36e2
        FABS_F0          R6, R1, R0, R0   # 0x36e4
        C_FMUL           R6, R8   # 0x36e8
        FFMA_F0          R8, R3, R2, R10   # 0x36ea
        FFMA_F0          R9, R2, R8, R2   # 0x36ee
        AND              R2, R1, R14, R0   # 0x36f2
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x36f6
        C_MOV            R8, R2   # 0x36fa
        MOV_P            R8, 1, R6, R0, R0   # 0x36fc
        AND              R6, R8, R12, R0   # 0x3700
        C_OR             R6, R10   # 0x3704
        C_MOV            R10, R6   # 0x3706
        C_FMUL           R10, R9   # 0x3708
        FFMA_F0          R11, R3, R10, R6   # 0x370a
        FFMA_ACC_F0      R10, R11, R9   # 0x370e
        ADDI             R9, R10, -1   # 0x3710
        FSUB             R11, R10, R9, R0   # 0x3714
        MOVI48           R14, 1056964608   # 0x3718
        C_FMUL           R11, R14   # 0x371e
        FFMA_F0          R12, R3, R10, R6   # 0x3720
        FFMA_F0          R7, R7, R11, R12   # 0x3724
        ANDI             R11, R10, 1   # 0x3728
        SETP_NE_NPI      P2, R0, R11, 0   # 0x372c
        C_MOV            R11, R10   # 0x3730
        MOV_P            R11, 2, R9, R0, R0   # 0x3732
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x3736
        C_MOV            R13, R10   # 0x373a
        MOV_P            R13, 0, R11, R0, R0   # 0x373c
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x3740
        MOV_P            R13, 0, R9, R0, R0   # 0x3744
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3748
        C_MOV            R9, R10   # 0x374c
        MOV_P            R9, 0, R13, R0, R0   # 0x374e
        ADDI             R7, R10, 1   # 0x3752
        FSUB             R10, R7, R10, R0   # 0x3756
        C_FMUL           R10, R14   # 0x375a
        C_MOV            R11, R9   # 0x375c
        MOV_P            R11, 2, R7, R0, R0   # 0x375e
        FFMA_F0          R10, R3, R10, R12   # 0x3762
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x3766
        C_MOV            R13, R9   # 0x376a
        MOV_P            R13, 0, R11, R0, R0   # 0x376c
        MOVI             R14, 0   # 0x3770
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x3774
        MOV_P            R13, 0, R7, R0, R0   # 0x3778
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x377c
        MOV_P            R9, 0, R13, R0, R0   # 0x3780
        SHRI             R4, R4, 23   # 0x3784
        MOVI             R7, 0   # 0x3788
        MOVI             R10, 24   # 0x378c
        LD_PRED_LOCAL    1, 192   # 0x3790
        MOV_P            R7, 0, R10, R0, R0   # 0x3794
        SUB              R4, R7, R4, R0   # 0x3798
        SHRI             R7, R8, 23   # 0x379c
        MOVI             R8, 0   # 0x37a0
        MOV_P            R8, 1, R10, R0, R0   # 0x37a4
        C_SUB            R7, R8   # 0x37a8
        ADD              R4, R7, R4, R0   # 0x37aa
        SHRI             R7, R9, 23   # 0x37ae
        ADD              R4, R7, R4, R0   # 0x37b2
        MOVI             R11, 1   # 0x37b6
        SUB              R7, R11, R4, R0   # 0x37ba
        SETP_LT_NP       P0, R0, R10, R7   # 0x37be
        ST_PRED_LOCAL    1, 192   # 0x37c2
        MOV_P            R7, 0, R10, R0, R0   # 0x37c6
        FFMA_ACC_F0      R6, R3, R9   # 0x37ca
        MOVI48           R3, 8388607   # 0x37cc
        AND              R8, R9, R3, R0   # 0x37d2
        ADDI             R3, R7, -1   # 0x37d6
        SHL              R3, R11, R3, R0   # 0x37da
        SHL              R9, R11, R7, R0   # 0x37de
        ADDI             R9, R9, -1   # 0x37e2
        MOVI48           R10, 8388608   # 0x37e6
        OR               R10, R8, R10, R0   # 0x37ec
        AND              R9, R10, R9, R0   # 0x37f0
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x37f4
        ST_PRED_LOCAL    1, 196   # 0x37f8
        SETP_EQ_NP       P0, R0, R9, R3   # 0x37fc
        ST_PRED_LOCAL    1, 200   # 0x3800
        SHR              R3, R10, R7, R0   # 0x3804
        MOVI48           R9, 1065353216   # 0x3808
        ANDI             R7, R3, 1   # 0x380e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x3812
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x3816
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x381a
        PAND             P0, 2, 0   # 0x381e
        POR              P0, 1, 0   # 0x3820
        LD_PRED_LOCAL    2, 196   # 0x3822
        PAND             P0, 1, 0   # 0x3826
        ADDI             R4, R4, -127   # 0x3828
        SHLI             R6, R4, 23   # 0x382c
        C_OR             R6, R8   # 0x3830
        LD_PRED_LOCAL    2, 192   # 0x3832
        POR              P0, 1, 0   # 0x3836
        C_ADD            R6, R9   # 0x3838
        ADDI_P           R3, 0, R3, 1   # 0x383a
        LD_PRED_LOCAL    1, 192   # 0x383e
        MOV_P            R3, 0, R14, R0, R0   # 0x3842
        MOVI48           R7, 4294967169   # 0x3846
        SETP_LT_NP       P0, R0, R7, R4   # 0x384c
        MOV_P            R3, 0, R6, R0, R0   # 0x3850
        MOVI             R6, 127   # 0x3854
        SETP_LT_NP       P0, R0, R6, R4   # 0x3858
        MOVI48           R6, 2139095040   # 0x385c
        MOV_P            R3, 0, R6, R0, R0   # 0x3862
        SETP_EQ_NP       P0, R0, R0, R6   # 0x3866
        MOV_P            R3, 0, R14, R0, R0   # 0x386a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x386e
        MOV_P            R3, 1, R14, R0, R0   # 0x3872
        C_XOR            R1, R5   # 0x3876
        MOVI48           R4, 2147483648   # 0x3878
        C_AND            R1, R4   # 0x387e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x3880
        MOV_P            R3, 1, R6, R0, R0   # 0x3884
        SETP_EQ_NP       P1, R0, R2, R6   # 0x3888
        MOV_P            R3, 1, R6, R0, R0   # 0x388c
        OR               R5, R3, R1, R0   # 0x3890
        C_MOV            R1, R5   # 0x3894
        MOVI48           R3, 2147483647   # 0x3896
        MOV_P            R1, 0, R3, R0, R0   # 0x389c
        MOV_P            R5, 1, R1, R0, R0   # 0x38a0
        OR               R1, R2, R0, R0   # 0x38a4
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x38a8
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x38ac
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x38b0
        MOVI48           R0, 2147483647   # 0x38b4
        MOV_P            R5, 2, R0, R0, R0   # 0x38ba
        MOV_P            R5, 1, R0, R0, R0   # 0x38be
        MOV_P            R5, 0, R0, R0, R0   # 0x38c2
        LD_LOCAL         R0, 112   # 0x38c6
        LD_LOCAL         R6, 144   # 0x38ca
        LD_LOCAL         R8, 148   # 0x38ce
        BRA              L3b8e   # 0x38d2
L38d6:  MOVI48           R0, 953267991   # 0x38d6
        FFMA_F0          R1, R2, R0, R13   # 0x38dc
        ST_LOCAL         R1, 12   # 0x38e0
        LD_LOCAL         R1, 60   # 0x38e4
        FFMA_ACC_F0      R1, R6, R0   # 0x38e8
        ST_LOCAL         R1, 16   # 0x38ea
        LD_LOCAL         R1, 52   # 0x38ee
        FFMA_F0          R0, R5, R0, R1   # 0x38f2
        ST_LOCAL         R0, 20   # 0x38f6
        MOVI             R2, 4   # 0x38fa
        LD_LOCAL         R1, 104   # 0x38fe
        LD_LOCAL         R6, 144   # 0x3902
        LD_LOCAL         R8, 148   # 0x3906
        LD_LOCAL         R10, 56   # 0x390a
        BRA              L3bc4   # 0x390e
L3912:  MOVI48           R0, 3100751639   # 0x3912
        LD_LOCAL         R2, 48   # 0x3918
        LD_LOCAL         R3, 100   # 0x391c
        FFMA_ACC_F0      R2, R3, R0   # 0x3920
        ST_LOCAL         R2, 12   # 0x3922
        LD_LOCAL         R2, 60   # 0x3926
        LD_LOCAL         R3, 68   # 0x392a
        FFMA_ACC_F0      R2, R3, R0   # 0x392e
        ST_LOCAL         R2, 16   # 0x3930
        LD_LOCAL         R2, 52   # 0x3934
        LD_LOCAL         R3, 64   # 0x3938
        FFMA_F0          R0, R3, R0, R2   # 0x393c
        ST_LOCAL         R0, 20   # 0x3940
        FSUB             R0, R10, R5, R0   # 0x3944
        ST_LOCAL         R0, 48   # 0x3948
        FABS_F0          R6, R0, R0, R0   # 0x394c
        MOVI48           R4, 1266679808   # 0x3950
        C_FMUL           R6, R4   # 0x3956
        C_AND            R0, R14   # 0x3958
        MOVI48           R2, 8388608   # 0x395a
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x3960
        ST_PRED_LOCAL    1, 192   # 0x3964
        MOVI48           R5, 8388608   # 0x3968
        C_MOV            R9, R0   # 0x396e
        MOV_P            R9, 0, R6, R0, R0   # 0x3970
        MOVI48           R3, 8388607   # 0x3974
        AND              R6, R9, R3, R0   # 0x397a
        OR               R7, R6, R10, R0   # 0x397e
        RCP_F32          R6, R7, R0, R0   # 0x3982
        FNEG_F0          R8, R7, R0, R0   # 0x3986
        MOVI48           R2, 1065353216   # 0x398a
        FFMA_F0          R10, R8, R6, R2   # 0x3990
        FFMA_F0          R10, R6, R10, R6   # 0x3994
        FSUB             R6, R2, R1, R0   # 0x3998
        FABS_F0          R11, R6, R0, R0   # 0x399c
        C_FMUL           R11, R4   # 0x39a0
        FFMA_F0          R1, R8, R10, R2   # 0x39a2
        FFMA_ACC_F0      R10, R10, R1   # 0x39a6
        AND              R1, R6, R14, R0   # 0x39a8
        SETP_LT_U_NP     P1, R0, R1, R5   # 0x39ac
        C_MOV            R13, R1   # 0x39b0
        MOV_P            R13, 1, R11, R0, R0   # 0x39b2
        AND              R11, R13, R3, R0   # 0x39b6
        C_OR             R11, R2   # 0x39ba
        C_MOV            R12, R11   # 0x39bc
        C_FMUL           R12, R10   # 0x39be
        FFMA_F0          R14, R8, R12, R11   # 0x39c0
        FFMA_F0          R10, R14, R10, R12   # 0x39c4
        ADDI             R12, R10, -1   # 0x39c8
        FSUB             R14, R10, R12, R0   # 0x39cc
        MOVI48           R4, 1056964608   # 0x39d0
        C_FMUL           R14, R4   # 0x39d6
        FFMA_F0          R2, R8, R10, R11   # 0x39d8
        FFMA_F0          R7, R7, R14, R2   # 0x39dc
        ANDI             R14, R10, 1   # 0x39e0
        SETP_NE_NPI      P2, R0, R14, 0   # 0x39e4
        C_MOV            R14, R10   # 0x39e8
        MOV_P            R14, 2, R12, R0, R0   # 0x39ea
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x39ee
        C_MOV            R5, R10   # 0x39f2
        MOV_P            R5, 0, R14, R0, R0   # 0x39f4
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x39f8
        MOV_P            R5, 0, R12, R0, R0   # 0x39fc
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3a00
        C_MOV            R14, R10   # 0x3a04
        MOV_P            R14, 0, R5, R0, R0   # 0x3a06
        ADDI             R5, R10, 1   # 0x3a0a
        FSUB             R7, R5, R10, R0   # 0x3a0e
        C_FMUL           R7, R4   # 0x3a12
        C_MOV            R10, R14   # 0x3a14
        MOV_P            R10, 2, R5, R0, R0   # 0x3a16
        FFMA_F0          R7, R8, R7, R2   # 0x3a1a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x3a1e
        C_MOV            R12, R14   # 0x3a22
        MOV_P            R12, 0, R10, R0, R0   # 0x3a24
        MOVI             R4, 0   # 0x3a28
        SETP_LT_F_NP     P0, R0, R4, R7   # 0x3a2c
        MOV_P            R12, 0, R5, R0, R0   # 0x3a30
        SETP_LT_F_NP     P0, R0, R4, R2   # 0x3a34
        MOV_P            R14, 0, R12, R0, R0   # 0x3a38
        SHRI             R2, R9, 23   # 0x3a3c
        MOVI             R5, 0   # 0x3a40
        MOVI             R9, 24   # 0x3a44
        LD_PRED_LOCAL    1, 192   # 0x3a48
        MOV_P            R5, 0, R9, R0, R0   # 0x3a4c
        SUB              R2, R5, R2, R0   # 0x3a50
        SHRI             R5, R13, 23   # 0x3a54
        MOVI             R7, 0   # 0x3a58
        MOV_P            R7, 1, R9, R0, R0   # 0x3a5c
        C_SUB            R5, R7   # 0x3a60
        ADD              R2, R5, R2, R0   # 0x3a62
        SHRI             R5, R14, 23   # 0x3a66
        ADD              R2, R5, R2, R0   # 0x3a6a
        MOVI             R10, 1   # 0x3a6e
        SUB              R5, R10, R2, R0   # 0x3a72
        SETP_LT_NP       P0, R0, R9, R5   # 0x3a76
        ST_PRED_LOCAL    1, 192   # 0x3a7a
        MOV_P            R5, 0, R9, R0, R0   # 0x3a7e
        FFMA_F0          R7, R8, R14, R11   # 0x3a82
        AND              R9, R14, R3, R0   # 0x3a86
        ADDI             R8, R5, -1   # 0x3a8a
        SHL              R8, R10, R8, R0   # 0x3a8e
        C_SHL            R10, R5   # 0x3a92
        ADDI             R10, R10, -1   # 0x3a94
        MOVI48           R3, 8388608   # 0x3a98
        OR               R11, R9, R3, R0   # 0x3a9e
        AND              R10, R11, R10, R0   # 0x3aa2
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x3aa6
        ST_PRED_LOCAL    1, 196   # 0x3aaa
        SETP_EQ_NP       P0, R0, R10, R8   # 0x3aae
        ST_PRED_LOCAL    1, 200   # 0x3ab2
        MOVI48           R3, 1065353216   # 0x3ab6
        SHR              R8, R11, R5, R0   # 0x3abc
        ANDI             R5, R8, 1   # 0x3ac0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x3ac4
        SETP_LT_F_NP     P1, R0, R4, R7   # 0x3ac8
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3acc
        PAND             P0, 2, 0   # 0x3ad0
        POR              P0, 1, 0   # 0x3ad2
        LD_PRED_LOCAL    2, 196   # 0x3ad4
        PAND             P0, 1, 0   # 0x3ad8
        ADDI             R2, R2, -127   # 0x3ada
        SHLI             R5, R2, 23   # 0x3ade
        C_OR             R5, R9   # 0x3ae2
        LD_PRED_LOCAL    2, 192   # 0x3ae4
        POR              P0, 1, 0   # 0x3ae8
        C_ADD            R5, R3   # 0x3aea
        ADDI_P           R8, 0, R8, 1   # 0x3aec
        LD_PRED_LOCAL    1, 192   # 0x3af0
        MOV_P            R8, 0, R4, R0, R0   # 0x3af4
        MOVI48           R3, 4294967169   # 0x3af8
        SETP_LT_NP       P0, R0, R3, R2   # 0x3afe
        MOV_P            R8, 0, R5, R0, R0   # 0x3b02
        MOVI             R3, 127   # 0x3b06
        SETP_LT_NP       P0, R0, R3, R2   # 0x3b0a
        MOVI48           R3, 2139095040   # 0x3b0e
        MOV_P            R8, 0, R3, R0, R0   # 0x3b14
        SETP_EQ_NP       P0, R0, R0, R3   # 0x3b18
        MOV_P            R8, 0, R4, R0, R0   # 0x3b1c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3b20
        MOV_P            R8, 1, R4, R0, R0   # 0x3b24
        LD_LOCAL         R2, 48   # 0x3b28
        XOR              R2, R6, R2, R0   # 0x3b2c
        MOVI48           R4, 2147483648   # 0x3b30
        C_AND            R2, R4   # 0x3b36
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x3b38
        MOV_P            R8, 1, R3, R0, R0   # 0x3b3c
        SETP_EQ_NP       P1, R0, R1, R3   # 0x3b40
        MOV_P            R8, 1, R3, R0, R0   # 0x3b44
        OR               R5, R8, R2, R0   # 0x3b48
        C_MOV            R2, R5   # 0x3b4c
        MOVI48           R4, 2147483647   # 0x3b4e
        MOV_P            R2, 0, R4, R0, R0   # 0x3b54
        MOV_P            R5, 1, R2, R0, R0   # 0x3b58
        OR               R2, R1, R0, R0   # 0x3b5c
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x3b60
        SETP_LT_U_NP     P1, R0, R3, R0   # 0x3b64
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x3b68
        MOVI48           R0, 2147483647   # 0x3b6c
        MOV_P            R5, 2, R0, R0, R0   # 0x3b72
        MOV_P            R5, 1, R0, R0, R0   # 0x3b76
        MOV_P            R5, 0, R0, R0, R0   # 0x3b7a
        LD_LOCAL         R8, 32   # 0x3b7e
        LD_LOCAL         R6, 28   # 0x3b82
        LD_LOCAL         R0, 24   # 0x3b86
        ST_LOCAL         R0, 112   # 0x3b8a
L3b8e:  LD_LOCAL         R0, 136   # 0x3b8e
        C_FMUL           R0, R5   # 0x3b92
        ST_LOCAL         R0, 136   # 0x3b94
        LD_LOCAL         R0, 132   # 0x3b98
        C_FMUL           R0, R5   # 0x3b9c
        ST_LOCAL         R0, 132   # 0x3b9e
        LD_LOCAL         R0, 128   # 0x3ba2
        C_FMUL           R0, R5   # 0x3ba6
        ST_LOCAL         R0, 128   # 0x3ba8
        MOVI             R2, 0   # 0x3bac
        LD_LOCAL         R7, 96   # 0x3bb0
        LD_LOCAL         R0, 80   # 0x3bb4
        LD_LOCAL         R10, 56   # 0x3bb8
        LD_LOCAL         R0, 84   # 0x3bbc
        LD_LOCAL         R1, 104   # 0x3bc0
L3bc4:  ST_LOCAL         R7, 96   # 0x3bc4
        LD_LOCAL         R0, 140   # 0x3bc8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x3bcc
        LD_LOCAL         R3, 116   # 0x3bd0
        LD_LOCAL         R4, 120   # 0x3bd4
        LD_LOCAL         R5, 124   # 0x3bd8
        BRA_PRED         0, L3be4   # 0x3bdc
        MOVI             R2, 0   # 0x3be0
L3be4:  ST_LOCAL         R8, 28   # 0x3be4
        ST_LOCAL         R6, 24   # 0x3be8
        LD_LOCAL         R0, 112   # 0x3bec
        ST_LOCAL         R0, 32   # 0x3bf0
        LD_LOCAL         R12, 84   # 0x3bf4
        LD_LOCAL         R9, 80   # 0x3bf8
L3bfc:  ST_LOCAL         R12, 84   # 0x3bfc
        ST_LOCAL         R10, 56   # 0x3c00
        ST_LOCAL         R9, 80   # 0x3c04
        LD_LOCAL         R0, 44   # 0x3c08
        C_FADD           R5, R0   # 0x3c0c
        C_FADD           R4, R1   # 0x3c0e
        LD_LOCAL         R0, 36   # 0x3c10
        C_FADD           R3, R0   # 0x3c14
        ORI              R0, R2, 4   # 0x3c16
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x3c1a
        BRA_PRED         4, L009e   # 0x3c1e
        LD_LOCAL         R0, 92   # 0x3c22
        C_ADDI           R0, 1   # 0x3c26
        ST_LOCAL         R0, 92   # 0x3c28
        SETP_NE_NPI      P0, R0, R0, 8   # 0x3c2c
        BRA_PRED         0, L0972   # 0x3c30
        BRA              L009e   # 0x3c34
L3c38:  MOVI             R0, 0   # 0x3c38
        ST_LOCAL         R0, 40   # 0x3c3c
L3c40:  C_SHLI           R9, 2   # 0x3c40
        LD_GLOBAL        R0, R2, 44   # 0x3c42
        C_ADD            R0, R9   # 0x3c46
        LD_LOCAL         R1, 40   # 0x3c48
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x3c4c
        C_EXIT           0   # 0x3c50

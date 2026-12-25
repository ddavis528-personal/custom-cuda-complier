# pathtrace-spp1: test/pathtrace/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x0.
        MOVI             R15, 2   # 0x0000
        LD_GLOBAL        R15, R15, 24   # 0x0004
        SRD              R14, 3   # 0x0008
        C_ADD            R15, R14   # 0x000a
        MOVI             R0, 0   # 0x000c
        ST_LOCAL         R0, 60   # 0x0010
        SRD              R1, 0   # 0x0014
        MOVI             R0, 2   # 0x0016
        LD_GLOBAL        R4, R0, 52   # 0x001a
        LD_GLOBAL        R2, R0, 48   # 0x001e
        C_LD_GLOBAL      R3, R0   # 0x0022
        ST_LOCAL         R3, 172   # 0x0024
        LD_GLOBAL        R0, R0, 56   # 0x0028
        ST_LOCAL         R0, 192   # 0x002c
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0030
        ST_LOCAL         R2, 168   # 0x0034
        ST_LOCAL         R4, 180   # 0x0038
        C_MUL_LO         R2, R4   # 0x003c
        PMOV_IMM         P1, 4294967295   # 0x003e
        ST_PRED_LOCAL    2, 192   # 0x0044
        ST_LOCAL         R1, 188   # 0x0048
        ST_LOCAL         R2, 176   # 0x004c
        BRA_PRED         0, L3a2e   # 0x0050
        SETP_LE_NP       P0, R0, R2, R1   # 0x0054
        BRA_PRED         0, L3a2e   # 0x0058
        LD_LOCAL         R0, 180   # 0x005c
        CVT_F32_S32      R0, R0, R0, R0   # 0x0060
        ST_LOCAL         R0, 152   # 0x0064
        LD_LOCAL         R1, 168   # 0x0068
        CVT_F32_S32      R0, R1, R0, R0   # 0x006c
        ST_LOCAL         R0, 156   # 0x0070
        SRAI             R0, R1, 31   # 0x0074
        C_XOR            R1, R0   # 0x0078
        SUB              R0, R1, R0, R0   # 0x007a
        ST_LOCAL         R0, 164   # 0x007e
        MOVI             R4, 1   # 0x0082
        MOVI48           R14, 2147483647   # 0x0086
        MOVI48           R10, 8388608   # 0x008c
        MOVI48           R5, 1065353216   # 0x0092
        LD_LOCAL         R12, 188   # 0x0098
        MOVI             R0, 0   # 0x009c
        ST_LOCAL         R0, 60   # 0x00a0
        C_BRA            L00ec   # 0x00a4
L00a6:  MOVI             R0, 2   # 0x00a6
        LD_GLOBAL        R0, R0, 36   # 0x00aa
        MOVI             R1, 12   # 0x00ae
        LD_LOCAL         R12, 160   # 0x00b2
        MAD_ACC          R0, R12, R1   # 0x00b6
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x00b8
        C_FADD           R4, R1   # 0x00bc
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x00be
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x00c2
        C_FADD           R3, R1   # 0x00c6
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x00c8
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x00cc
        C_FADD           R2, R1   # 0x00d0
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x00d2
        LD_LOCAL         R0, 172   # 0x00d6
        C_ADD            R12, R0   # 0x00da
        LD_LOCAL         R2, 176   # 0x00dc
        SETP_LT_NP       P0, R0, R12, R2   # 0x00e0
        MOVI             R4, 1   # 0x00e4
        BRA_PRED         4, L3a2e   # 0x00e8
L00ec:  SRAI             R0, R12, 31   # 0x00ec
        XOR              R1, R12, R0, R0   # 0x00f0
        C_SUB            R1, R0   # 0x00f4
        LD_LOCAL         R3, 164   # 0x00f6
        RCP_U32          R0, R3, R0, R0   # 0x00fa
        MUL_LO           R2, R0, R3, R0   # 0x00fe
        C_NEG            R2, R2   # 0x0102
        MUL_HI_U         R2, R0, R2, R0   # 0x0104
        C_ADD            R0, R2   # 0x0108
        MUL_HI_U         R0, R1, R0, R0   # 0x010a
        MUL_LO           R2, R0, R3, R0   # 0x010e
        C_SUB            R1, R2   # 0x0112
        SETP_LE_U_NP     P0, R0, R3, R1   # 0x0114
        ADDI             R2, R0, 1   # 0x0118
        MOV_P            R0, 0, R2, R0, R0   # 0x011c
        SUB              R2, R1, R3, R0   # 0x0120
        MOV_P            R1, 0, R2, R0, R0   # 0x0124
        SETP_LE_U_NP     P0, R0, R3, R1   # 0x0128
        ADDI             R1, R0, 1   # 0x012c
        MOV_P            R0, 0, R1, R0, R0   # 0x0130
        LD_LOCAL         R8, 168   # 0x0134
        XOR              R1, R12, R8, R0   # 0x0138
        SETP_LT_NPI      P0, R0, R1, 0   # 0x013c
        C_NEG            R1, R0   # 0x0140
        MOV_P            R0, 0, R1, R0, R0   # 0x0142
        MOVI             R1, 9781   # 0x0146
        C_MUL_LO         R1, R12   # 0x014a
        C_ADDI           R1, 1   # 0x014c
        SHRI             R2, R1, 16   # 0x014e
        C_XOR            R1, R2   # 0x0152
        XORI             R1, R1, 61   # 0x0154
        MULI             R1, R1, 9   # 0x0158
        SHRI             R2, R1, 4   # 0x015c
        C_XOR            R1, R2   # 0x0160
        MOVI48           R2, 668265261   # 0x0162
        C_MUL_LO         R1, R2   # 0x0168
        SHRI             R2, R1, 15   # 0x016a
        C_XOR            R1, R2   # 0x016e
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x0170
        MOVI             R2, 1   # 0x0174
        MOV_P            R2, 0, R1, R0, R0   # 0x0178
        LD_LOCAL         R3, 152   # 0x017c
        FABS_F0          R1, R3, R0, R0   # 0x0180
        MOVI48           R4, 1266679808   # 0x0184
        C_FMUL           R1, R4   # 0x018a
        AND              R4, R3, R14, R0   # 0x018c
        ST_LOCAL         R4, 12   # 0x0190
        SETP_LT_U_NP     P0, R0, R4, R10   # 0x0194
        ST_PRED_LOCAL    1, 32   # 0x0198
        MOV_P            R4, 0, R1, R0, R0   # 0x019c
        ST_LOCAL         R4, 40   # 0x01a0
        MOVI48           R1, 8388607   # 0x01a4
        C_AND            R1, R4   # 0x01aa
        MOVI48           R11, 8388607   # 0x01ac
        OR               R3, R1, R5, R0   # 0x01b2
        RCP_F32          R1, R3, R0, R0   # 0x01b6
        FNEG_F0          R6, R3, R0, R0   # 0x01ba
        FFMA_F0          R4, R6, R1, R5   # 0x01be
        FFMA_ACC_F0      R1, R1, R4   # 0x01c2
        SHLI             R4, R2, 13   # 0x01c4
        C_XOR            R2, R4   # 0x01c8
        FFMA_F0          R4, R6, R1, R5   # 0x01ca
        FFMA_ACC_F0      R1, R1, R4   # 0x01ce
        SHRI             R4, R2, 17   # 0x01d0
        C_XOR            R2, R4   # 0x01d4
        SHLI             R4, R2, 5   # 0x01d6
        C_XOR            R4, R2   # 0x01da
        SHLI             R2, R4, 13   # 0x01dc
        C_XOR            R2, R4   # 0x01e0
        SHRI             R5, R2, 17   # 0x01e2
        C_XOR            R2, R5   # 0x01e6
        SHLI             R5, R2, 5   # 0x01e8
        C_XOR            R2, R5   # 0x01ec
        ST_LOCAL         R2, 140   # 0x01ee
        SHRI             R2, R2, 8   # 0x01f2
        CVT_F32_U32      R2, R2, R0, R0   # 0x01f6
        MOVI48           R5, 864026624   # 0x01fa
        C_FMUL           R2, R5   # 0x0200
        CVT_F32_S32      R5, R0, R0, R0   # 0x0202
        C_FADD           R5, R2   # 0x0206
        ST_LOCAL         R5, 24   # 0x0208
        FABS_F0          R2, R5, R0, R0   # 0x020c
        MOVI48           R7, 1266679808   # 0x0210
        C_FMUL           R2, R7   # 0x0216
        AND              R9, R5, R14, R0   # 0x0218
        ST_LOCAL         R9, 20   # 0x021c
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x0220
        ST_PRED_LOCAL    1, 208   # 0x0224
        MOV_P            R9, 0, R2, R0, R0   # 0x0228
        AND              R2, R9, R11, R0   # 0x022c
        MOVI48           R5, 1065353216   # 0x0230
        OR               R13, R2, R5, R0   # 0x0236
        FMUL             R2, R13, R1, R0   # 0x023a
        FFMA_F0          R5, R6, R2, R13   # 0x023e
        FFMA_ACC_F0      R2, R5, R1   # 0x0242
        LD_LOCAL         R5, 156   # 0x0244
        FABS_F0          R1, R5, R0, R0   # 0x0248
        C_FMUL           R1, R7   # 0x024c
        AND              R7, R5, R14, R0   # 0x024e
        ST_LOCAL         R7, 16   # 0x0252
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x0256
        ST_PRED_LOCAL    1, 200   # 0x025a
        MOV_P            R7, 0, R1, R0, R0   # 0x025e
        ST_LOCAL         R7, 44   # 0x0262
        AND              R1, R7, R11, R0   # 0x0266
        MOVI48           R5, 1065353216   # 0x026a
        C_OR             R1, R5   # 0x0270
        RCP_F32          R5, R1, R0, R0   # 0x0272
        FNEG_F0          R7, R1, R0, R0   # 0x0276
        MOVI48           R10, 1065353216   # 0x027a
        FFMA_F0          R11, R7, R5, R10   # 0x0280
        FFMA_ACC_F0      R5, R5, R11   # 0x0284
        FFMA_F0          R11, R7, R5, R10   # 0x0286
        MOVI48           R10, 2147483647   # 0x028a
        FFMA_F0          R14, R5, R11, R5   # 0x0290
        C_SHRI           R4, 8   # 0x0294
        CVT_F32_U32      R4, R4, R0, R0   # 0x0296
        MOVI48           R5, 864026624   # 0x029a
        C_FMUL           R4, R5   # 0x02a0
        C_MUL_LO         R0, R8   # 0x02a2
        ST_LOCAL         R12, 160   # 0x02a4
        SUB              R0, R12, R0, R0   # 0x02a8
        CVT_F32_S32      R5, R0, R0, R0   # 0x02ac
        C_FADD           R5, R4   # 0x02b0
        ST_LOCAL         R5, 36   # 0x02b2
        FABS_F0          R0, R5, R0, R0   # 0x02b6
        MOVI48           R4, 1266679808   # 0x02ba
        C_FMUL           R0, R4   # 0x02c0
        AND              R12, R5, R10, R0   # 0x02c2
        ST_LOCAL         R12, 28   # 0x02c6
        MOVI48           R4, 8388608   # 0x02ca
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x02d0
        ST_PRED_LOCAL    1, 204   # 0x02d4
        MOV_P            R12, 0, R0, R0, R0   # 0x02d8
        MOVI48           R0, 8388607   # 0x02dc
        C_AND            R0, R12   # 0x02e2
        MOVI48           R4, 1065353216   # 0x02e4
        OR               R11, R0, R4, R0   # 0x02ea
        FMUL             R0, R11, R14, R0   # 0x02ee
        FFMA_F0          R5, R7, R0, R11   # 0x02f2
        FFMA_F0          R14, R5, R14, R0   # 0x02f6
        ADDI             R5, R2, -1   # 0x02fa
        FSUB             R0, R2, R5, R0   # 0x02fe
        MOVI48           R4, 1056964608   # 0x0302
        C_FMUL           R0, R4   # 0x0308
        MOVI48           R10, 1056964608   # 0x030a
        FFMA_F0          R4, R6, R2, R13   # 0x0310
        FFMA_F0          R0, R3, R0, R4   # 0x0314
        ANDI             R3, R2, 1   # 0x0318
        SETP_NE_NPI      P2, R0, R3, 0   # 0x031c
        C_MOV            R3, R2   # 0x0320
        MOV_P            R3, 2, R5, R0, R0   # 0x0322
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0326
        C_MOV            R8, R2   # 0x032a
        MOV_P            R8, 1, R3, R0, R0   # 0x032c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0330
        MOV_P            R8, 1, R5, R0, R0   # 0x0334
        ADDI             R0, R14, -1   # 0x0338
        FSUB             R5, R14, R0, R0   # 0x033c
        C_FMUL           R5, R10   # 0x0340
        FFMA_F0          R3, R7, R14, R11   # 0x0342
        FFMA_F0          R1, R1, R5, R3   # 0x0346
        ANDI             R5, R14, 1   # 0x034a
        SETP_NE_NPI      P1, R0, R5, 0   # 0x034e
        C_MOV            R5, R14   # 0x0352
        MOV_P            R5, 1, R0, R0, R0   # 0x0354
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0358
        C_MOV            R10, R14   # 0x035c
        MOV_P            R10, 0, R5, R0, R0   # 0x035e
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x0362
        MOV_P            R10, 0, R0, R0, R0   # 0x0366
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x036a
        C_MOV            R1, R2   # 0x036e
        MOV_P            R1, 0, R8, R0, R0   # 0x0370
        ADDI             R0, R2, 1   # 0x0374
        FSUB             R2, R0, R2, R0   # 0x0378
        C_MOV            R5, R1   # 0x037c
        MOV_P            R5, 2, R0, R0, R0   # 0x037e
        MOVI48           R8, 1056964608   # 0x0382
        C_FMUL           R2, R8   # 0x0388
        FFMA_F0          R2, R6, R2, R4   # 0x038a
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x038e
        C_MOV            R8, R1   # 0x0392
        MOV_P            R8, 0, R5, R0, R0   # 0x0394
        MOVI             R5, 0   # 0x0398
        SETP_LT_F_NP     P0, R0, R5, R2   # 0x039c
        MOV_P            R8, 0, R0, R0, R0   # 0x03a0
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x03a4
        C_MOV            R2, R14   # 0x03a8
        MOV_P            R2, 0, R10, R0, R0   # 0x03aa
        ADDI             R0, R14, 1   # 0x03ae
        FSUB             R5, R0, R14, R0   # 0x03b2
        C_MOV            R10, R2   # 0x03b6
        MOV_P            R10, 1, R0, R0, R0   # 0x03b8
        MOVI48           R14, 1056964608   # 0x03bc
        C_FMUL           R5, R14   # 0x03c2
        FFMA_F0          R5, R7, R5, R3   # 0x03c4
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x03c8
        C_MOV            R14, R2   # 0x03cc
        MOV_P            R14, 0, R10, R0, R0   # 0x03ce
        MOVI             R10, 0   # 0x03d2
        SETP_LT_F_NP     P0, R0, R10, R5   # 0x03d6
        MOVI48           R10, 8388608   # 0x03da
        MOV_P            R14, 0, R0, R0, R0   # 0x03e0
        MOVI             R0, 0   # 0x03e4
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x03e8
        MOV_P            R1, 0, R8, R0, R0   # 0x03ec
        MOVI             R0, 0   # 0x03f0
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x03f4
        MOV_P            R2, 0, R14, R0, R0   # 0x03f8
        MOVI48           R14, 2147483647   # 0x03fc
        LD_LOCAL         R0, 40   # 0x0402
        SHRI             R0, R0, 23   # 0x0406
        MOVI             R3, 0   # 0x040a
        MOVI             R8, 24   # 0x040e
        LD_PRED_LOCAL    1, 32   # 0x0412
        MOV_P            R3, 0, R8, R0, R0   # 0x0416
        SUB              R0, R3, R0, R0   # 0x041a
        SHRI             R3, R9, 23   # 0x041e
        MOVI             R4, 0   # 0x0422
        LD_PRED_LOCAL    1, 208   # 0x0426
        MOV_P            R4, 0, R8, R0, R0   # 0x042a
        C_SUB            R3, R4   # 0x042e
        C_ADD            R0, R3   # 0x0430
        SHRI             R3, R1, 23   # 0x0432
        C_ADD            R0, R3   # 0x0436
        FFMA_F0          R3, R6, R1, R13   # 0x0438
        MOVI             R6, 1   # 0x043c
        SUB              R4, R6, R0, R0   # 0x0440
        SETP_LT_NP       P0, R0, R8, R4   # 0x0444
        ST_PRED_LOCAL    1, 32   # 0x0448
        MOV_P            R4, 0, R8, R0, R0   # 0x044c
        ADDI             R5, R4, -1   # 0x0450
        SHL              R5, R6, R5, R0   # 0x0454
        C_SHL            R6, R4   # 0x0458
        ADDI             R6, R6, -1   # 0x045a
        MOVI48           R13, 8388607   # 0x045e
        AND              R8, R1, R13, R0   # 0x0464
        OR               R1, R8, R10, R0   # 0x0468
        C_AND            R6, R1   # 0x046c
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x046e
        ST_PRED_LOCAL    1, 208   # 0x0472
        SETP_EQ_NP       P2, R0, R6, R5   # 0x0476
        SHR              R6, R1, R4, R0   # 0x047a
        ANDI             R1, R6, 1   # 0x047e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0482
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x0486
        PAND             P0, 1, 0   # 0x048a
        MOVI             R1, 0   # 0x048c
        SETP_LT_F_NP     P1, R0, R1, R3   # 0x0490
        POR              P0, 1, 0   # 0x0494
        PAND             P0, 2, 0   # 0x0496
        ADDI             R1, R0, -127   # 0x0498
        SHLI             R0, R1, 23   # 0x049c
        C_OR             R0, R8   # 0x04a0
        LD_PRED_LOCAL    2, 204   # 0x04a2
        POR              P0, 1, 0   # 0x04a6
        ADDI_P           R6, 0, R6, 1   # 0x04a8
        MOVI             R3, 0   # 0x04ac
        LD_PRED_LOCAL    1, 32   # 0x04b0
        MOV_P            R6, 0, R3, R0, R0   # 0x04b4
        MOVI48           R3, 1065353216   # 0x04b8
        C_ADD            R0, R3   # 0x04be
        MOVI48           R3, 4294967169   # 0x04c0
        SETP_LT_NP       P0, R0, R3, R1   # 0x04c6
        MOV_P            R6, 0, R0, R0, R0   # 0x04ca
        LD_LOCAL         R0, 44   # 0x04ce
        SHRI             R0, R0, 23   # 0x04d2
        MOVI             R3, 0   # 0x04d6
        MOVI             R8, 24   # 0x04da
        LD_PRED_LOCAL    1, 200   # 0x04de
        MOV_P            R3, 0, R8, R0, R0   # 0x04e2
        SUB              R0, R3, R0, R0   # 0x04e6
        SHRI             R3, R12, 23   # 0x04ea
        MOVI             R4, 0   # 0x04ee
        LD_PRED_LOCAL    1, 204   # 0x04f2
        MOV_P            R4, 0, R8, R0, R0   # 0x04f6
        C_SUB            R3, R4   # 0x04fa
        C_ADD            R0, R3   # 0x04fc
        SHRI             R3, R2, 23   # 0x04fe
        C_ADD            R3, R0   # 0x0502
        FFMA_F0          R4, R7, R2, R11   # 0x0504
        MOVI             R7, 1   # 0x0508
        SUB              R0, R7, R3, R0   # 0x050c
        SETP_LT_NP       P0, R0, R8, R0   # 0x0510
        ST_PRED_LOCAL    1, 32   # 0x0514
        MOV_P            R0, 0, R8, R0, R0   # 0x0518
        ADDI             R5, R0, -1   # 0x051c
        SHL              R5, R7, R5, R0   # 0x0520
        C_SHL            R7, R0   # 0x0524
        ADDI             R7, R7, -1   # 0x0526
        AND              R8, R2, R13, R0   # 0x052a
        OR               R2, R8, R10, R0   # 0x052e
        C_AND            R7, R2   # 0x0532
        SETP_LT_U_NP     P0, R0, R5, R7   # 0x0534
        ST_PRED_LOCAL    1, 200   # 0x0538
        SETP_EQ_NP       P2, R0, R7, R5   # 0x053c
        SHR              R0, R2, R0, R0   # 0x0540
        ANDI             R2, R0, 1   # 0x0544
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0548
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x054c
        PAND             P0, 1, 0   # 0x0550
        MOVI             R2, 0   # 0x0552
        SETP_LT_F_NP     P1, R0, R2, R4   # 0x0556
        POR              P0, 1, 0   # 0x055a
        PAND             P0, 2, 0   # 0x055c
        ADDI             R2, R3, -127   # 0x055e
        SHLI             R3, R2, 23   # 0x0562
        C_OR             R3, R8   # 0x0566
        LD_PRED_LOCAL    2, 196   # 0x0568
        POR              P0, 1, 0   # 0x056c
        ADDI_P           R0, 0, R0, 1   # 0x056e
        MOVI             R4, 0   # 0x0572
        LD_PRED_LOCAL    1, 32   # 0x0576
        MOV_P            R0, 0, R4, R0, R0   # 0x057a
        MOVI48           R4, 1065353216   # 0x057e
        C_ADD            R3, R4   # 0x0584
        MOVI48           R4, 4294967169   # 0x0586
        SETP_LT_NP       P0, R0, R4, R2   # 0x058c
        MOV_P            R0, 0, R3, R0, R0   # 0x0590
        LD_LOCAL         R3, 152   # 0x0594
        LD_LOCAL         R4, 24   # 0x0598
        C_XOR            R3, R4   # 0x059c
        MOVI             R4, 127   # 0x059e
        SETP_LT_NP       P0, R0, R4, R1   # 0x05a2
        MOVI             R7, 127   # 0x05a6
        MOVI48           R12, 2139095040   # 0x05aa
        MOV_P            R6, 0, R12, R0, R0   # 0x05b0
        LD_LOCAL         R4, 12   # 0x05b4
        SETP_EQ_NP       P0, R0, R4, R12   # 0x05b8
        MOVI             R1, 0   # 0x05bc
        MOV_P            R6, 0, R1, R0, R0   # 0x05c0
        LD_LOCAL         R5, 20   # 0x05c4
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x05c8
        MOVI             R1, 0   # 0x05cc
        MOV_P            R6, 1, R1, R0, R0   # 0x05d0
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x05d4
        MOV_P            R6, 1, R12, R0, R0   # 0x05d8
        MOVI48           R1, 2147483648   # 0x05dc
        C_AND            R1, R3   # 0x05e2
        MOVI48           R8, 2147483648   # 0x05e4
        SETP_EQ_NP       P1, R0, R5, R12   # 0x05ea
        MOV_P            R6, 1, R12, R0, R0   # 0x05ee
        C_OR             R1, R6   # 0x05f2
        C_MOV            R3, R1   # 0x05f4
        MOV_P            R3, 0, R14, R0, R0   # 0x05f6
        MOV_P            R1, 1, R3, R0, R0   # 0x05fa
        LD_LOCAL         R3, 156   # 0x05fe
        LD_LOCAL         R6, 36   # 0x0602
        C_XOR            R3, R6   # 0x0606
        SETP_LT_NP       P0, R0, R7, R2   # 0x0608
        MOV_P            R0, 0, R12, R0, R0   # 0x060c
        LD_LOCAL         R6, 16   # 0x0610
        SETP_EQ_NP       P0, R0, R6, R12   # 0x0614
        MOVI             R2, 0   # 0x0618
        MOV_P            R0, 0, R2, R0, R0   # 0x061c
        LD_LOCAL         R7, 28   # 0x0620
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x0624
        MOVI             R2, 0   # 0x0628
        MOV_P            R0, 1, R2, R0, R0   # 0x062c
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0630
        MOV_P            R0, 1, R12, R0, R0   # 0x0634
        AND              R2, R3, R8, R0   # 0x0638
        SETP_EQ_NP       P1, R0, R7, R12   # 0x063c
        MOV_P            R0, 1, R12, R0, R0   # 0x0640
        OR               R11, R0, R2, R0   # 0x0644
        C_MOV            R0, R11   # 0x0648
        MOV_P            R0, 0, R14, R0, R0   # 0x064a
        MOV_P            R11, 1, R0, R0, R0   # 0x064e
        OR               R0, R5, R4, R0   # 0x0652
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0656
        MOV_P            R1, 0, R14, R0, R0   # 0x065a
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x065e
        MOV_P            R1, 0, R14, R0, R0   # 0x0662
        OR               R0, R7, R6, R0   # 0x0666
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x066a
        MOV_P            R11, 0, R14, R0, R0   # 0x066e
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x0672
        MOV_P            R1, 0, R14, R0, R0   # 0x0676
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x067a
        MOV_P            R11, 0, R14, R0, R0   # 0x067e
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x0682
        MOV_P            R11, 0, R14, R0, R0   # 0x0686
        C_FADD           R11, R11   # 0x068a
        MOVI48           R0, 3212836864   # 0x068c
        C_FADD           R11, R0   # 0x0692
        C_FADD           R1, R1   # 0x0694
        MOVI48           R0, 1065353216   # 0x0696
        FSUB             R13, R0, R1, R0   # 0x069c
        MOVI48           R0, 1056964608   # 0x06a0
        C_FMUL           R13, R0   # 0x06a6
        C_FMUL           R11, R0   # 0x06a8
        MOVI48           R6, 1056964608   # 0x06aa
        FMUL             R0, R11, R11, R0   # 0x06b0
        FFMA_F0          R1, R13, R13, R0   # 0x06b4
        MOVI48           R0, 1065353216   # 0x06b8
        C_FADD           R1, R0   # 0x06be
        MOVI48           R8, 1266679808   # 0x06c0
        FMUL             R0, R1, R8, R0   # 0x06c6
        SETP_LT_U_NP     P0, R0, R1, R10   # 0x06ca
        C_MOV            R2, R1   # 0x06ce
        MOV_P            R2, 0, R0, R0, R0   # 0x06d0
        MOVI             R0, 0   # 0x06d4
        MOVI             R3, 24   # 0x06d8
        MOV_P            R0, 0, R3, R0, R0   # 0x06dc
        SHRI             R3, R2, 23   # 0x06e0
        SUB              R0, R3, R0, R0   # 0x06e4
        MOVI48           R7, 8388607   # 0x06e8
        C_AND            R2, R7   # 0x06ee
        ADDI             R0, R0, -127   # 0x06f0
        ANDI             R3, R0, 1   # 0x06f4
        SHLI             R3, R3, 23   # 0x06f8
        C_OR             R2, R3   # 0x06fc
        MOVI48           R3, 1065353216   # 0x06fe
        C_ADD            R2, R3   # 0x0704
        RSQRT_F32        R3, R2, R0, R0   # 0x0706
        FMUL             R4, R2, R3, R0   # 0x070a
        C_FMUL           R3, R6   # 0x070e
        FNEG_F0          R5, R4, R0, R0   # 0x0710
        FFMA_F0          R5, R5, R3, R6   # 0x0714
        MOVI48           R9, 1056964608   # 0x0718
        FFMA_ACC_F0      R4, R4, R5   # 0x071e
        FNEG_F0          R6, R4, R0, R0   # 0x0720
        FFMA_ACC_F0      R2, R6, R4   # 0x0724
        FFMA_ACC_F0      R3, R3, R5   # 0x0726
        FFMA_F0          R2, R2, R3, R4   # 0x0728
        ANDI             R0, R0, 1022   # 0x072c
        SHLI             R0, R0, 22   # 0x0730
        C_ADD            R0, R2   # 0x0734
        SETP_EQ_NP       P0, R0, R1, R12   # 0x0736
        MOV_P            R0, 0, R1, R0, R0   # 0x073a
        AND              R2, R1, R14, R0   # 0x073e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0742
        MOV_P            R0, 0, R1, R0, R0   # 0x0746
        SETP_LT_NPI      P0, R0, R1, 0   # 0x074a
        C_MOV            R1, R0   # 0x074e
        MOV_P            R1, 0, R14, R0, R0   # 0x0750
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0754
        MOV_P            R0, 0, R1, R0, R0   # 0x0758
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x075c
        MOV_P            R0, 0, R14, R0, R0   # 0x0760
        AND              R1, R0, R14, R0   # 0x0764
        FMUL             R2, R1, R8, R0   # 0x0768
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x076c
        C_MOV            R3, R1   # 0x0770
        MOV_P            R3, 1, R2, R0, R0   # 0x0772
        AND              R2, R3, R7, R0   # 0x0776
        MOVI48           R4, 1065353216   # 0x077a
        C_OR             R4, R2   # 0x0780
        RCP_F32          R5, R4, R0, R0   # 0x0782
        FNEG_F0          R2, R4, R0, R0   # 0x0786
        MOVI48           R6, 1065353216   # 0x078a
        FFMA_ACC_F0      R6, R2, R5   # 0x0790
        FFMA_ACC_F0      R5, R5, R6   # 0x0792
        MOVI48           R6, 1065353216   # 0x0794
        FFMA_ACC_F0      R6, R2, R5   # 0x079a
        FFMA_ACC_F0      R5, R5, R6   # 0x079c
        MOVI48           R6, 1065353216   # 0x079e
        FFMA_ACC_F0      R6, R2, R5   # 0x07a4
        FFMA_ACC_F0      R5, R6, R5   # 0x07a6
        ADDI             R6, R5, -1   # 0x07a8
        FSUB             R7, R5, R6, R0   # 0x07ac
        C_FMUL           R7, R9   # 0x07b0
        MOVI48           R8, 1065353216   # 0x07b2
        FFMA_ACC_F0      R8, R2, R5   # 0x07b8
        FFMA_F0          R4, R4, R7, R8   # 0x07ba
        ANDI             R7, R5, 1   # 0x07be
        SETP_NE_NPI      P0, R0, R7, 0   # 0x07c2
        C_MOV            R7, R5   # 0x07c6
        MOV_P            R7, 0, R6, R0, R0   # 0x07c8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x07cc
        C_MOV            R9, R5   # 0x07d0
        MOV_P            R9, 2, R7, R0, R0   # 0x07d2
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x07d6
        MOV_P            R9, 2, R6, R0, R0   # 0x07da
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x07de
        C_MOV            R4, R5   # 0x07e2
        MOV_P            R4, 2, R9, R0, R0   # 0x07e4
        ADDI             R6, R5, 1   # 0x07e8
        FSUB             R5, R6, R5, R0   # 0x07ec
        MOVI48           R7, 1056964608   # 0x07f0
        C_FMUL           R5, R7   # 0x07f6
        C_MOV            R7, R4   # 0x07f8
        MOV_P            R7, 0, R6, R0, R0   # 0x07fa
        FFMA_F0          R5, R2, R5, R8   # 0x07fe
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x0802
        C_MOV            R9, R4   # 0x0806
        MOV_P            R9, 0, R7, R0, R0   # 0x0808
        MOVI             R7, 0   # 0x080c
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x0810
        MOV_P            R9, 0, R6, R0, R0   # 0x0814
        MOVI             R5, 0   # 0x0818
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x081c
        MOV_P            R4, 0, R9, R0, R0   # 0x0820
        SHRI             R3, R3, 23   # 0x0824
        MOVI             R5, 0   # 0x0828
        MOVI             R6, 24   # 0x082c
        MOV_P            R5, 1, R6, R0, R0   # 0x0830
        SUB              R3, R5, R3, R0   # 0x0834
        SHRI             R5, R4, 23   # 0x0838
        C_ADD            R5, R3   # 0x083c
        MOVI48           R3, 4294967170   # 0x083e
        C_SUB            R3, R5   # 0x0844
        SETP_LT_NP       P0, R0, R6, R3   # 0x0846
        ST_PRED_LOCAL    1, 32   # 0x084a
        MOVI             R6, 24   # 0x084e
        MOV_P            R3, 0, R6, R0, R0   # 0x0852
        ADDI             R6, R3, -1   # 0x0856
        MOVI             R7, 1   # 0x085a
        SHL              R6, R7, R6, R0   # 0x085e
        C_SHL            R7, R3   # 0x0862
        MOVI48           R8, 8388607   # 0x0864
        C_AND            R8, R4   # 0x086a
        OR               R9, R8, R10, R0   # 0x086c
        SHR              R3, R9, R3, R0   # 0x0870
        ADDI             R7, R7, -1   # 0x0874
        C_AND            R7, R9   # 0x0878
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x087a
        ST_PRED_LOCAL    1, 200   # 0x087e
        SETP_EQ_NP       P2, R0, R7, R6   # 0x0882
        MOVI             R7, 0   # 0x0886
        SHLI             R6, R5, 23   # 0x088a
        C_OR             R6, R8   # 0x088e
        MOVI48           R8, 1065353216   # 0x0890
        FFMA_F0          R2, R2, R4, R8   # 0x0896
        ANDI             R4, R3, 1   # 0x089a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x089e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x08a2
        PAND             P0, 1, 0   # 0x08a6
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x08a8
        POR              P0, 1, 0   # 0x08ac
        PAND             P0, 2, 0   # 0x08ae
        MOVI48           R2, 1065353216   # 0x08b0
        C_ADD            R2, R6   # 0x08b6
        LD_PRED_LOCAL    2, 196   # 0x08b8
        POR              P0, 1, 0   # 0x08bc
        ADDI_P           R3, 0, R3, 1   # 0x08be
        LD_PRED_LOCAL    1, 32   # 0x08c2
        MOV_P            R3, 0, R7, R0, R0   # 0x08c6
        MOVI48           R4, 4294967169   # 0x08ca
        SETP_LT_NP       P0, R0, R4, R5   # 0x08d0
        MOV_P            R3, 0, R2, R0, R0   # 0x08d4
        MOVI             R2, 127   # 0x08d8
        SETP_LT_NP       P0, R0, R2, R5   # 0x08dc
        MOVI48           R5, 1065353216   # 0x08e0
        MOV_P            R3, 0, R12, R0, R0   # 0x08e6
        SETP_EQ_NP       P0, R0, R1, R12   # 0x08ea
        MOV_P            R3, 0, R7, R0, R0   # 0x08ee
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x08f2
        MOV_P            R3, 0, R12, R0, R0   # 0x08f6
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x08fa
        MOVI48           R1, 2147483648   # 0x08fe
        C_AND            R0, R1   # 0x0904
        C_OR             R0, R3   # 0x0906
        MOV_P            R0, 0, R14, R0, R0   # 0x0908
        MOVI48           R1, 1080452710   # 0x090c
        ST_LOCAL         R1, 12   # 0x0912
        C_FMUL           R13, R0   # 0x0916
        ST_LOCAL         R13, 36   # 0x0918
        C_FMUL           R11, R0   # 0x091c
        ST_LOCAL         R11, 24   # 0x091e
        FNEG_F0          R0, R0, R0, R0   # 0x0922
        ST_LOCAL         R0, 28   # 0x0926
        MOVI             R2, 0   # 0x092a
        MOVI             R3, 0   # 0x092e
        MOVI             R4, 0   # 0x0932
        MOVI             R0, 0   # 0x0936
        ST_LOCAL         R0, 16   # 0x093a
        ST_LOCAL         R0, 20   # 0x093e
        MOVI48           R0, 1065353216   # 0x0942
        ST_LOCAL         R0, 128   # 0x0948
        ST_LOCAL         R0, 132   # 0x094c
        ST_LOCAL         R0, 136   # 0x0950
        MOVI             R0, 0   # 0x0954
        ST_LOCAL         R0, 88   # 0x0958
L095c:  ST_LOCAL         R4, 124   # 0x095c
        ST_LOCAL         R3, 120   # 0x0960
        ST_LOCAL         R2, 116   # 0x0964
        LD_LOCAL         R0, 36   # 0x0968
        ST_LOCAL         R0, 36   # 0x096c
        FABS_F0          R1, R0, R0, R0   # 0x0970
        MOVI48           R8, 1266679808   # 0x0974
        C_FMUL           R1, R8   # 0x097a
        AND              R2, R0, R14, R0   # 0x097c
        ST_LOCAL         R2, 64   # 0x0980
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x0984
        ST_PRED_LOCAL    1, 200   # 0x0988
        ST_LOCAL         R1, 104   # 0x098c
        MOV_P            R2, 0, R1, R0, R0   # 0x0990
        ST_LOCAL         R2, 44   # 0x0994
        MOVI48           R0, 8388607   # 0x0998
        C_AND            R0, R2   # 0x099e
        MOVI48           R9, 8388607   # 0x09a0
        C_OR             R0, R5   # 0x09a6
        RCP_F32          R1, R0, R0, R0   # 0x09a8
        FNEG_F0          R3, R0, R0, R0   # 0x09ac
        FFMA_F0          R2, R3, R1, R5   # 0x09b0
        FFMA_ACC_F0      R1, R1, R2   # 0x09b4
        FFMA_F0          R2, R3, R1, R5   # 0x09b6
        FFMA_ACC_F0      R1, R1, R2   # 0x09ba
        FFMA_F0          R2, R3, R1, R5   # 0x09bc
        FFMA_ACC_F0      R1, R2, R1   # 0x09c0
        ADDI             R2, R1, -1   # 0x09c2
        FSUB             R4, R1, R2, R0   # 0x09c6
        MOVI48           R13, 1056964608   # 0x09ca
        C_FMUL           R4, R13   # 0x09d0
        FFMA_F0          R11, R3, R1, R5   # 0x09d2
        ST_LOCAL         R3, 48   # 0x09d6
        FFMA_F0          R0, R0, R4, R11   # 0x09da
        ANDI             R4, R1, 1   # 0x09de
        SETP_NE_NPI      P0, R0, R4, 0   # 0x09e2
        C_MOV            R4, R1   # 0x09e6
        MOV_P            R4, 0, R2, R0, R0   # 0x09e8
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x09ec
        C_MOV            R6, R1   # 0x09f0
        MOV_P            R6, 1, R4, R0, R0   # 0x09f2
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x09f6
        MOV_P            R6, 1, R2, R0, R0   # 0x09fa
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x09fe
        C_MOV            R7, R1   # 0x0a02
        MOV_P            R7, 1, R6, R0, R0   # 0x0a04
        ADDI             R0, R1, 1   # 0x0a08
        FSUB             R1, R0, R1, R0   # 0x0a0c
        C_MOV            R2, R7   # 0x0a10
        MOV_P            R2, 0, R0, R0, R0   # 0x0a12
        C_FMUL           R1, R13   # 0x0a16
        FFMA_F0          R1, R3, R1, R11   # 0x0a18
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0a1c
        MOVI48           R3, 1065353216   # 0x0a20
        C_MOV            R5, R7   # 0x0a26
        MOV_P            R5, 0, R2, R0, R0   # 0x0a28
        MOVI             R2, 0   # 0x0a2c
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x0a30
        MOV_P            R5, 0, R0, R0, R0   # 0x0a34
        LD_LOCAL         R0, 24   # 0x0a38
        ST_LOCAL         R0, 24   # 0x0a3c
        FABS_F0          R1, R0, R0, R0   # 0x0a40
        C_FMUL           R1, R8   # 0x0a44
        AND              R2, R0, R14, R0   # 0x0a46
        ST_LOCAL         R2, 68   # 0x0a4a
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x0a4e
        ST_PRED_LOCAL    1, 32   # 0x0a52
        ST_LOCAL         R1, 108   # 0x0a56
        MOV_P            R2, 0, R1, R0, R0   # 0x0a5a
        ST_LOCAL         R2, 40   # 0x0a5e
        AND              R0, R2, R9, R0   # 0x0a62
        MOVI48           R10, 2147483647   # 0x0a66
        MOVI48           R14, 8388608   # 0x0a6c
        C_OR             R0, R3   # 0x0a72
        RCP_F32          R1, R0, R0, R0   # 0x0a74
        FNEG_F0          R4, R0, R0, R0   # 0x0a78
        FFMA_F0          R2, R4, R1, R3   # 0x0a7c
        FFMA_ACC_F0      R1, R1, R2   # 0x0a80
        FFMA_F0          R2, R4, R1, R3   # 0x0a82
        FFMA_ACC_F0      R1, R1, R2   # 0x0a86
        FFMA_F0          R2, R4, R1, R3   # 0x0a88
        FFMA_F0          R6, R2, R1, R1   # 0x0a8c
        ADDI             R1, R6, -1   # 0x0a90
        FSUB             R2, R6, R1, R0   # 0x0a94
        C_FMUL           R2, R13   # 0x0a98
        MOVI48           R9, 1266679808   # 0x0a9a
        FFMA_F0          R12, R4, R6, R3   # 0x0aa0
        C_MOV            R3, R4   # 0x0aa4
        ST_LOCAL         R3, 52   # 0x0aa6
        FFMA_F0          R2, R0, R2, R12   # 0x0aaa
        ANDI             R0, R6, 1   # 0x0aae
        SETP_NE_NPI      P2, R0, R0, 0   # 0x0ab2
        C_MOV            R8, R6   # 0x0ab6
        MOV_P            R8, 2, R1, R0, R0   # 0x0ab8
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x0abc
        C_MOV            R4, R6   # 0x0ac0
        MOV_P            R4, 0, R8, R0, R0   # 0x0ac2
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x0ac6
        MOV_P            R4, 0, R1, R0, R0   # 0x0aca
        LD_LOCAL         R1, 28   # 0x0ace
        ST_LOCAL         R1, 28   # 0x0ad2
        FABS_F0          R0, R1, R0, R0   # 0x0ad6
        C_FMUL           R0, R9   # 0x0ada
        AND              R2, R1, R10, R0   # 0x0adc
        ST_LOCAL         R2, 56   # 0x0ae0
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x0ae4
        ST_PRED_LOCAL    1, 204   # 0x0ae8
        ST_LOCAL         R0, 100   # 0x0aec
        MOV_P            R2, 0, R0, R0, R0   # 0x0af0
        ST_LOCAL         R2, 112   # 0x0af4
        MOVI48           R0, 8388607   # 0x0af8
        AND              R1, R2, R0, R0   # 0x0afe
        MOVI48           R0, 1065353216   # 0x0b02
        OR               R2, R1, R0, R0   # 0x0b08
        RCP_F32          R1, R2, R0, R0   # 0x0b0c
        FNEG_F0          R9, R2, R0, R0   # 0x0b10
        FFMA_F0          R8, R9, R1, R0   # 0x0b14
        FFMA_ACC_F0      R1, R1, R8   # 0x0b18
        FFMA_F0          R8, R9, R1, R0   # 0x0b1a
        FFMA_ACC_F0      R1, R1, R8   # 0x0b1e
        FFMA_F0          R8, R9, R1, R0   # 0x0b20
        MOVI48           R14, 1065353216   # 0x0b24
        FFMA_F0          R8, R8, R1, R1   # 0x0b2a
        ADDI             R10, R8, -1   # 0x0b2e
        FSUB             R0, R8, R10, R0   # 0x0b32
        C_FMUL           R0, R13   # 0x0b36
        FFMA_F0          R1, R9, R8, R14   # 0x0b38
        FFMA_F0          R0, R2, R0, R1   # 0x0b3c
        ANDI             R2, R8, 1   # 0x0b40
        SETP_NE_NPI      P1, R0, R2, 0   # 0x0b44
        C_MOV            R2, R8   # 0x0b48
        MOV_P            R2, 1, R10, R0, R0   # 0x0b4a
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x0b4e
        C_MOV            R14, R8   # 0x0b52
        MOV_P            R14, 0, R2, R0, R0   # 0x0b54
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x0b58
        MOV_P            R14, 0, R10, R0, R0   # 0x0b5c
        MOVI             R0, 0   # 0x0b60
        SETP_LT_F_NP     P0, R0, R0, R11   # 0x0b64
        MOV_P            R7, 0, R5, R0, R0   # 0x0b68
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x0b6c
        C_MOV            R11, R6   # 0x0b70
        MOV_P            R11, 0, R4, R0, R0   # 0x0b72
        ADDI             R0, R6, 1   # 0x0b76
        FSUB             R2, R0, R6, R0   # 0x0b7a
        C_MOV            R4, R11   # 0x0b7e
        MOV_P            R4, 2, R0, R0, R0   # 0x0b80
        C_FMUL           R2, R13   # 0x0b84
        FFMA_F0          R2, R3, R2, R12   # 0x0b86
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x0b8a
        C_MOV            R5, R11   # 0x0b8e
        MOV_P            R5, 0, R4, R0, R0   # 0x0b90
        MOVI             R4, 0   # 0x0b94
        SETP_LT_F_NP     P0, R0, R4, R2   # 0x0b98
        MOV_P            R5, 0, R0, R0, R0   # 0x0b9c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x0ba0
        C_MOV            R0, R8   # 0x0ba4
        MOV_P            R0, 0, R14, R0, R0   # 0x0ba6
        ADDI             R2, R8, 1   # 0x0baa
        FSUB             R4, R2, R8, R0   # 0x0bae
        C_FMUL           R4, R13   # 0x0bb2
        C_MOV            R6, R0   # 0x0bb4
        MOV_P            R6, 1, R2, R0, R0   # 0x0bb6
        FFMA_F0          R4, R9, R4, R1   # 0x0bba
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x0bbe
        C_MOV            R8, R0   # 0x0bc2
        MOV_P            R8, 0, R6, R0, R0   # 0x0bc4
        MOVI             R6, 0   # 0x0bc8
        SETP_LT_F_NP     P0, R0, R6, R4   # 0x0bcc
        MOV_P            R8, 0, R2, R0, R0   # 0x0bd0
        MOVI             R2, 0   # 0x0bd4
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x0bd8
        MOV_P            R0, 0, R8, R0, R0   # 0x0bdc
        MOVI             R1, 0   # 0x0be0
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x0be4
        MOV_P            R11, 0, R5, R0, R0   # 0x0be8
        LD_LOCAL         R1, 44   # 0x0bec
        SHRI             R1, R1, 23   # 0x0bf0
        MOVI             R12, 0   # 0x0bf4
        MOVI             R13, 24   # 0x0bf8
        LD_PRED_LOCAL    1, 200   # 0x0bfc
        MOV_P            R2, 0, R13, R0, R0   # 0x0c00
        SUB              R1, R2, R1, R0   # 0x0c04
        SHRI             R2, R7, 23   # 0x0c08
        C_ADD            R1, R2   # 0x0c0c
        MOVI48           R2, 4294967170   # 0x0c0e
        C_SUB            R2, R1   # 0x0c14
        SETP_LT_NP       P0, R0, R13, R2   # 0x0c16
        ST_PRED_LOCAL    1, 200   # 0x0c1a
        MOV_P            R2, 0, R13, R0, R0   # 0x0c1e
        MOVI             R10, 1   # 0x0c22
        SHL              R4, R10, R2, R0   # 0x0c26
        ADDI             R4, R4, -1   # 0x0c2a
        LD_LOCAL         R3, 48   # 0x0c2e
        MOVI48           R14, 1065353216   # 0x0c32
        FFMA_F0          R5, R3, R7, R14   # 0x0c38
        MOVI48           R3, 8388607   # 0x0c3c
        AND              R6, R7, R3, R0   # 0x0c42
        MOVI48           R3, 8388608   # 0x0c46
        OR               R7, R6, R3, R0   # 0x0c4c
        AND              R8, R7, R4, R0   # 0x0c50
        SHR              R4, R7, R2, R0   # 0x0c54
        ADDI             R2, R2, -1   # 0x0c58
        SHL              R2, R10, R2, R0   # 0x0c5c
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x0c60
        ST_PRED_LOCAL    1, 208   # 0x0c64
        SETP_EQ_NP       P2, R0, R8, R2   # 0x0c68
        SHLI             R2, R1, 23   # 0x0c6c
        C_OR             R2, R6   # 0x0c70
        ANDI             R6, R4, 1   # 0x0c72
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0c76
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0c7a
        PAND             P0, 1, 0   # 0x0c7e
        MOVI             R6, 0   # 0x0c80
        SETP_LT_F_NP     P1, R0, R6, R5   # 0x0c84
        POR              P0, 1, 0   # 0x0c88
        PAND             P0, 2, 0   # 0x0c8a
        LD_PRED_LOCAL    2, 204   # 0x0c8c
        POR              P0, 1, 0   # 0x0c90
        ADDI_P           R4, 0, R4, 1   # 0x0c92
        LD_PRED_LOCAL    1, 200   # 0x0c96
        MOV_P            R4, 0, R12, R0, R0   # 0x0c9a
        C_ADD            R2, R14   # 0x0c9e
        MOVI48           R6, 1065353216   # 0x0ca0
        MOVI48           R5, 4294967169   # 0x0ca6
        SETP_LT_NP       P0, R0, R5, R1   # 0x0cac
        MOV_P            R4, 0, R2, R0, R0   # 0x0cb0
        LD_LOCAL         R2, 112   # 0x0cb4
        SHRI             R2, R2, 23   # 0x0cb8
        MOVI             R5, 0   # 0x0cbc
        LD_PRED_LOCAL    1, 204   # 0x0cc0
        MOV_P            R5, 0, R13, R0, R0   # 0x0cc4
        SUB              R2, R5, R2, R0   # 0x0cc8
        SHRI             R5, R0, 23   # 0x0ccc
        ADD              R14, R5, R2, R0   # 0x0cd0
        MOVI48           R2, 4294967170   # 0x0cd4
        C_SUB            R2, R14   # 0x0cda
        SETP_LT_NP       P0, R0, R13, R2   # 0x0cdc
        ST_PRED_LOCAL    1, 200   # 0x0ce0
        MOV_P            R2, 0, R13, R0, R0   # 0x0ce4
        SHL              R5, R10, R2, R0   # 0x0ce8
        ADDI             R5, R5, -1   # 0x0cec
        FFMA_ACC_F0      R6, R9, R0   # 0x0cf0
        MOVI48           R9, 8388607   # 0x0cf2
        C_AND            R0, R9   # 0x0cf8
        OR               R7, R0, R3, R0   # 0x0cfa
        C_AND            R5, R7   # 0x0cfe
        C_SHR            R7, R2   # 0x0d00
        ADDI             R2, R2, -1   # 0x0d02
        SHL              R2, R10, R2, R0   # 0x0d06
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0d0a
        ST_PRED_LOCAL    1, 204   # 0x0d0e
        SETP_EQ_NP       P2, R0, R5, R2   # 0x0d12
        SHLI             R2, R14, 23   # 0x0d16
        C_OR             R0, R2   # 0x0d1a
        ANDI             R2, R7, 1   # 0x0d1c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d20
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x0d24
        PAND             P0, 1, 0   # 0x0d28
        MOVI             R2, 0   # 0x0d2a
        SETP_LT_F_NP     P1, R0, R2, R6   # 0x0d2e
        POR              P0, 1, 0   # 0x0d32
        PAND             P0, 2, 0   # 0x0d34
        LD_PRED_LOCAL    2, 200   # 0x0d36
        POR              P0, 1, 0   # 0x0d3a
        ADDI_P           R7, 0, R7, 1   # 0x0d3c
        LD_PRED_LOCAL    1, 200   # 0x0d40
        MOV_P            R7, 0, R12, R0, R0   # 0x0d44
        MOVI48           R6, 1065353216   # 0x0d48
        C_ADD            R0, R6   # 0x0d4e
        MOVI48           R2, 4294967169   # 0x0d50
        SETP_LT_NP       P0, R0, R2, R14   # 0x0d56
        MOV_P            R7, 0, R0, R0, R0   # 0x0d5a
        LD_LOCAL         R0, 40   # 0x0d5e
        SHRI             R0, R0, 23   # 0x0d62
        MOVI             R2, 0   # 0x0d66
        LD_PRED_LOCAL    1, 32   # 0x0d6a
        MOV_P            R2, 0, R13, R0, R0   # 0x0d6e
        SUB              R0, R2, R0, R0   # 0x0d72
        SHRI             R2, R11, 23   # 0x0d76
        ADD              R5, R2, R0, R0   # 0x0d7a
        MOVI48           R0, 4294967170   # 0x0d7e
        C_SUB            R0, R5   # 0x0d84
        SETP_LT_NP       P0, R0, R13, R0   # 0x0d86
        ST_PRED_LOCAL    1, 32   # 0x0d8a
        MOV_P            R0, 0, R13, R0, R0   # 0x0d8e
        LD_LOCAL         R2, 52   # 0x0d92
        FFMA_F0          R2, R2, R11, R6   # 0x0d96
        MOVI48           R3, 1065353216   # 0x0d9a
        AND              R6, R11, R9, R0   # 0x0da0
        ADDI             R8, R0, -1   # 0x0da4
        SHL              R8, R10, R8, R0   # 0x0da8
        SHL              R9, R10, R0, R0   # 0x0dac
        MOVI48           R10, 8388608   # 0x0db0
        C_OR             R10, R6   # 0x0db6
        SHR              R0, R10, R0, R0   # 0x0db8
        ADDI             R9, R9, -1   # 0x0dbc
        C_AND            R9, R10   # 0x0dc0
        SETP_LT_U_NP     P0, R0, R8, R9   # 0x0dc2
        ST_PRED_LOCAL    1, 200   # 0x0dc6
        SETP_EQ_NP       P0, R0, R9, R8   # 0x0dca
        ST_PRED_LOCAL    1, 204   # 0x0dce
        SHLI             R8, R5, 23   # 0x0dd2
        C_OR             R6, R8   # 0x0dd6
        ANDI             R8, R0, 1   # 0x0dd8
        SETP_NE_NPI      P0, R0, R8, 0   # 0x0ddc
        MOVI             R8, 0   # 0x0de0
        SETP_LT_F_NP     P1, R0, R8, R2   # 0x0de4
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0de8
        PAND             P0, 2, 0   # 0x0dec
        POR              P0, 1, 0   # 0x0dee
        LD_PRED_LOCAL    2, 200   # 0x0df0
        PAND             P0, 1, 0   # 0x0df4
        ADD              R2, R6, R3, R0   # 0x0df6
        LD_PRED_LOCAL    2, 196   # 0x0dfa
        POR              P0, 1, 0   # 0x0dfe
        ADDI_P           R0, 0, R0, 1   # 0x0e00
        LD_PRED_LOCAL    1, 32   # 0x0e04
        MOV_P            R0, 0, R12, R0, R0   # 0x0e08
        MOVI48           R3, 4294967169   # 0x0e0c
        SETP_LT_NP       P0, R0, R3, R5   # 0x0e12
        MOV_P            R0, 0, R2, R0, R0   # 0x0e16
        MOVI             R2, 127   # 0x0e1a
        SETP_LT_NP       P0, R0, R2, R1   # 0x0e1e
        SETP_LT_NP       P1, R0, R2, R14   # 0x0e22
        LD_LOCAL         R14, 36   # 0x0e26
        SETP_LT_NP       P2, R0, R2, R5   # 0x0e2a
        MOVI48           R2, 2139095040   # 0x0e2e
        MOV_P            R0, 2, R2, R0, R0   # 0x0e34
        MOV_P            R7, 1, R2, R0, R0   # 0x0e38
        LD_LOCAL         R6, 56   # 0x0e3c
        SETP_EQ_NP       P1, R0, R6, R2   # 0x0e40
        MOV_P            R7, 1, R12, R0, R0   # 0x0e44
        LD_LOCAL         R5, 68   # 0x0e48
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0e4c
        MOV_P            R0, 1, R12, R0, R0   # 0x0e50
        MOV_P            R4, 0, R2, R0, R0   # 0x0e54
        LD_LOCAL         R3, 64   # 0x0e58
        SETP_EQ_NP       P0, R0, R3, R2   # 0x0e5c
        MOV_P            R4, 0, R12, R0, R0   # 0x0e60
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e64
        MOV_P            R4, 0, R2, R0, R0   # 0x0e68
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0e6c
        MOV_P            R0, 0, R2, R0, R0   # 0x0e70
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0e74
        MOV_P            R7, 0, R2, R0, R0   # 0x0e78
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0e7c
        SETP_LT_U_NP     P1, R0, R2, R3   # 0x0e80
        C_MOV            R1, R6   # 0x0e84
        SETP_LT_U_NP     P2, R0, R2, R1   # 0x0e86
        MOVI48           R3, 2147483648   # 0x0e8a
        AND              R1, R14, R3, R0   # 0x0e90
        LD_LOCAL         R2, 24   # 0x0e94
        C_AND            R2, R3   # 0x0e98
        LD_LOCAL         R5, 28   # 0x0e9a
        C_AND            R5, R3   # 0x0e9e
        OR               R3, R7, R5, R0   # 0x0ea0
        MOVI             R5, 0   # 0x0ea4
        MOVI48           R6, 2147483647   # 0x0ea8
        MOV_P            R3, 2, R6, R0, R0   # 0x0eae
        ST_LOCAL         R3, 48   # 0x0eb2
        C_OR             R0, R2   # 0x0eb6
        C_OR             R1, R4   # 0x0eb8
        MOV_P            R1, 1, R6, R0, R0   # 0x0eba
        MOV_P            R0, 0, R6, R0, R0   # 0x0ebe
        ST_LOCAL         R0, 52   # 0x0ec2
        MOVI48           R0, 4294967295   # 0x0ec6
        ST_LOCAL         R0, 44   # 0x0ecc
        MOVI48           R0, 1900671690   # 0x0ed0
        ST_LOCAL         R0, 40   # 0x0ed6
        MOVI             R11, 0   # 0x0eda
        MOVI             R7, 2   # 0x0ede
L0ee2:  LD_GLOBAL        R8, R7, 28   # 0x0ee2
        MULI             R9, R12, 24   # 0x0ee6
        ADDI             R0, R9, 2816   # 0x0eea
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0eee
        LD_LOCAL         R2, 20   # 0x0ef2
        FSUB             R4, R0, R2, R0   # 0x0ef6
        ADDI             R0, R9, 2828   # 0x0efa
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0efe
        FSUB             R0, R0, R2, R0   # 0x0f02
        LD_LOCAL         R2, 52   # 0x0f06
        C_FMUL           R0, R2   # 0x0f0a
        C_FMUL           R4, R2   # 0x0f0c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x0f0e
        ST_PRED_LOCAL    1, 32   # 0x0f12
        C_MOV            R2, R4   # 0x0f16
        MOV_P            R2, 0, R0, R0, R0   # 0x0f18
        LD_LOCAL         R3, 40   # 0x0f1c
        SETP_LT_F_NP     P0, R0, R2, R3   # 0x0f20
        C_MOV            R6, R3   # 0x0f24
        MOV_P            R6, 0, R2, R0, R0   # 0x0f26
        ADDI             R2, R9, 2820   # 0x0f2a
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x0f2e
        LD_LOCAL         R3, 16   # 0x0f32
        FSUB             R2, R2, R3, R0   # 0x0f36
        ADDI             R10, R9, 2832   # 0x0f3a
        LD_GLOBAL_IDX    R10, R8, R10, 0, 0   # 0x0f3e
        FSUB             R10, R10, R3, R0   # 0x0f42
        C_FMUL           R10, R1   # 0x0f46
        C_FMUL           R2, R1   # 0x0f48
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x0f4a
        C_MOV            R13, R2   # 0x0f4e
        MOV_P            R13, 0, R10, R0, R0   # 0x0f50
        SETP_LT_F_NP     P2, R0, R13, R6   # 0x0f54
        MOV_P            R6, 2, R13, R0, R0   # 0x0f58
        ADDI             R3, R9, 2836   # 0x0f5c
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x0f60
        ADDI             R9, R9, 2824   # 0x0f64
        LD_GLOBAL_IDX    R8, R8, R9, 0, 0   # 0x0f68
        LD_LOCAL         R9, 12   # 0x0f6c
        FSUB             R8, R8, R9, R0   # 0x0f70
        FSUB             R3, R3, R9, R0   # 0x0f74
        LD_LOCAL         R9, 48   # 0x0f78
        C_FMUL           R3, R9   # 0x0f7c
        C_FMUL           R8, R9   # 0x0f7e
        SETP_LT_F_NP     P2, R0, R8, R3   # 0x0f80
        C_MOV            R9, R8   # 0x0f84
        MOV_P            R9, 2, R3, R0, R0   # 0x0f86
        SETP_LT_F_NP     P1, R0, R9, R6   # 0x0f8a
        MOV_P            R6, 1, R9, R0, R0   # 0x0f8e
        MOV_P            R10, 0, R2, R0, R0   # 0x0f92
        LD_PRED_LOCAL    1, 32   # 0x0f96
        MOV_P            R0, 0, R4, R0, R0   # 0x0f9a
        C_FMAX           R0, R5   # 0x0f9e
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x0fa0
        MOV_P            R0, 0, R10, R0, R0   # 0x0fa4
        MOV_P            R3, 2, R8, R0, R0   # 0x0fa8
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x0fac
        MOV_P            R0, 0, R3, R0, R0   # 0x0fb0
        SETP_LE_F_NP     P0, R0, R0, R6   # 0x0fb4
        LD_PRED_LOCAL    2, 192   # 0x0fb8
        PXOR             P0, 0, 1   # 0x0fbc
        LD_LOCAL         R0, 60   # 0x0fbe
        C_ADDI           R0, 1   # 0x0fc2
        ST_LOCAL         R0, 60   # 0x0fc4
        BRA_PRED         0, L12ac   # 0x0fc8
        MOVI             R0, 32   # 0x0fcc
        SUB              R2, R0, R12, R0   # 0x0fd0
        MOVI48           R4, 321332815   # 0x0fd4
        SHL              R0, R4, R2, R0   # 0x0fda
        MOVI48           R8, 642665631   # 0x0fde
        SHR              R3, R8, R12, R0   # 0x0fe4
        C_OR             R0, R3   # 0x0fe8
        ADDI             R6, R12, -32   # 0x0fea
        SHR              R3, R4, R6, R0   # 0x0fee
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0ff2
        MOV_P            R3, 0, R0, R0, R0   # 0x0ff6
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0ffa
        MOV_P            R3, 0, R8, R0, R0   # 0x0ffe
        LD_GLOBAL        R0, R7, 28   # 0x1002
        SHLI             R8, R12, 3   # 0x1006
        ADDI48           R4, R8, 4328   # 0x100a
        LD_GLOBAL_IDX    R4, R0, R4, 0, 0   # 0x1010
        ANDI             R0, R3, 1   # 0x1014
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1018
        BRA_PRED         0, L11e2   # 0x101c
        MOVI48           R9, 1826150832   # 0x1020
        SHL              R2, R9, R2, R0   # 0x1026
        MOVI48           R10, 3652301664   # 0x102a
        SHR              R3, R10, R12, R0   # 0x1030
        C_OR             R2, R3   # 0x1034
        SHR              R3, R9, R6, R0   # 0x1036
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x103a
        MOV_P            R3, 0, R2, R0, R0   # 0x103e
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x1042
        MOV_P            R3, 0, R10, R0, R0   # 0x1046
        LD_GLOBAL        R2, R7, 28   # 0x104a
        ADDI48           R6, R8, 4332   # 0x104e
        LD_GLOBAL_IDX    R2, R2, R6, 0, 0   # 0x1054
        C_ANDI           R3, 1   # 0x1058
        SETP_NE_NPI      P0, R0, R3, 0   # 0x105a
        BRA_PRED         4, L12a4   # 0x105e
        ADD              R9, R2, R4, R0   # 0x1062
        C_BRA            L107e   # 0x1066
L1068:  MOVI             R5, 0   # 0x1068
        MOVI             R7, 2   # 0x106c
L1070:  LD_LOCAL         R14, 36   # 0x1070
L1074:  C_ADDI           R4, 1   # 0x1074
        SETP_LT_NP       P0, R0, R4, R9   # 0x1076
        BRA_PRED         4, L12a4   # 0x107a
L107e:  MULI             R2, R4, 40   # 0x107e
        LD_GLOBAL        R3, R7, 28   # 0x1082
        LD_GLOBAL_IDX    R6, R3, R2, 0, 4   # 0x1086
        LD_LOCAL         R8, 16   # 0x108a
        FSUB             R8, R8, R6, R0   # 0x108e
        LD_GLOBAL_IDX    R6, R3, R2, 0, 0   # 0x1092
        LD_LOCAL         R10, 20   # 0x1096
        FSUB             R10, R10, R6, R0   # 0x109a
        LD_LOCAL         R6, 24   # 0x109e
        FMUL             R6, R6, R10, R0   # 0x10a2
        FFMA_ACC_F0      R6, R8, R14   # 0x10a6
        LD_GLOBAL_IDX    R13, R3, R2, 0, 8   # 0x10a8
        LD_LOCAL         R14, 12   # 0x10ac
        FSUB             R13, R14, R13, R0   # 0x10b0
        LD_LOCAL         R14, 28   # 0x10b4
        FFMA_ACC_F0      R6, R13, R14   # 0x10b8
        C_FMUL           R10, R10   # 0x10ba
        FFMA_F0          R8, R8, R8, R10   # 0x10bc
        FFMA_ACC_F0      R8, R13, R13   # 0x10c0
        LD_GLOBAL_IDX    R2, R3, R2, 0, 12   # 0x10c2
        FNEG_F0          R3, R2, R0, R0   # 0x10c6
        FFMA_F0          R2, R2, R3, R8   # 0x10ca
        FNEG_F0          R2, R2, R0, R0   # 0x10ce
        FFMA_F0          R8, R6, R6, R2   # 0x10d2
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x10d6
        PXOR             P0, 0, 1   # 0x10da
        BRA_PRED         0, L1070   # 0x10dc
        MOVI48           R2, 8388608   # 0x10e0
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x10e6
        MOVI             R2, 0   # 0x10ea
        MOVI             R3, 24   # 0x10ee
        MOV_P            R2, 0, R3, R0, R0   # 0x10f2
        MOVI48           R3, 1266679808   # 0x10f6
        FMUL             R3, R8, R3, R0   # 0x10fc
        C_MOV            R10, R8   # 0x1100
        MOV_P            R10, 0, R3, R0, R0   # 0x1102
        MOVI48           R3, 8388607   # 0x1106
        C_AND            R3, R10   # 0x110c
        SHRI             R10, R10, 23   # 0x110e
        SUB              R2, R10, R2, R0   # 0x1112
        ADDI             R2, R2, -127   # 0x1116
        ANDI             R10, R2, 1   # 0x111a
        SHLI             R10, R10, 23   # 0x111e
        C_OR             R3, R10   # 0x1122
        MOVI48           R5, 1065353216   # 0x1124
        C_ADD            R3, R5   # 0x112a
        RSQRT_F32        R10, R3, R0, R0   # 0x112c
        FMUL             R13, R3, R10, R0   # 0x1130
        MOVI48           R5, 1056964608   # 0x1134
        C_FMUL           R10, R5   # 0x113a
        FNEG_F0          R7, R13, R0, R0   # 0x113c
        FFMA_F0          R7, R7, R10, R5   # 0x1140
        FFMA_ACC_F0      R13, R13, R7   # 0x1144
        FNEG_F0          R5, R13, R0, R0   # 0x1146
        FFMA_ACC_F0      R3, R5, R13   # 0x114a
        FFMA_F0          R5, R10, R7, R10   # 0x114c
        FFMA_F0          R3, R3, R5, R13   # 0x1150
        ANDI             R2, R2, 1022   # 0x1154
        SHLI             R2, R2, 22   # 0x1158
        C_ADD            R2, R3   # 0x115c
        MOVI48           R13, 2139095040   # 0x115e
        SETP_EQ_NP       P0, R0, R8, R13   # 0x1164
        MOV_P            R2, 0, R8, R0, R0   # 0x1168
        MOVI48           R10, 2147483647   # 0x116c
        AND              R3, R8, R10, R0   # 0x1172
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1176
        MOV_P            R2, 0, R8, R0, R0   # 0x117a
        SETP_LT_NPI      P0, R0, R8, 0   # 0x117e
        C_MOV            R5, R2   # 0x1182
        MOV_P            R5, 0, R10, R0, R0   # 0x1184
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1188
        MOV_P            R2, 0, R5, R0, R0   # 0x118c
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x1190
        MOV_P            R2, 0, R10, R0, R0   # 0x1194
        FNEG_F0          R3, R6, R0, R0   # 0x1198
        FSUB             R5, R2, R6, R0   # 0x119c
        FSUB             R2, R3, R2, R0   # 0x11a0
        MOVI48           R6, 953267991   # 0x11a4
        SETP_LE_F_NP     P0, R0, R2, R6   # 0x11aa
        MOV_P            R2, 0, R5, R0, R0   # 0x11ae
        SETP_LT_F_NP     P0, R0, R6, R2   # 0x11b2
        PXOR             P0, 0, 1   # 0x11b6
        BRA_PRED         0, L1068   # 0x11b8
        LD_LOCAL         R3, 40   # 0x11bc
        SETP_LT_F_NP     P0, R0, R2, R3   # 0x11c0
        PXOR             P0, 0, 1   # 0x11c4
        MOVI             R5, 0   # 0x11c6
        MOVI             R7, 2   # 0x11ca
        LD_LOCAL         R14, 36   # 0x11ce
        BRA_PRED         0, L1074   # 0x11d2
        ST_LOCAL         R2, 40   # 0x11d6
        ST_LOCAL         R4, 44   # 0x11da
        BRA              L1074   # 0x11de
L11e2:  LD_GLOBAL        R9, R7, 28   # 0x11e2
        MULI             R8, R4, 24   # 0x11e6
        ADDI             R2, R8, 2832   # 0x11ea
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x11ee
        ADDI             R3, R8, 2820   # 0x11f2
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x11f6
        C_FADD           R3, R2   # 0x11fa
        ADDI             R6, R12, 1   # 0x11fc
        MULI             R10, R6, 24   # 0x1200
        ADDI             R2, R10, 2832   # 0x1204
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x1208
        ADDI             R5, R10, 2820   # 0x120c
        LD_GLOBAL_IDX    R5, R9, R5, 0, 0   # 0x1210
        C_FADD           R5, R2   # 0x1214
        ADDI             R2, R10, 2828   # 0x1216
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x121a
        ADDI             R7, R10, 2816   # 0x121e
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x1222
        C_FADD           R7, R2   # 0x1226
        ADDI             R2, R8, 2828   # 0x1228
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x122c
        ADDI             R12, R8, 2816   # 0x1230
        LD_GLOBAL_IDX    R12, R9, R12, 0, 0   # 0x1234
        C_FADD           R12, R2   # 0x1238
        LD_LOCAL         R2, 24   # 0x123a
        C_FMUL           R12, R2   # 0x123e
        C_FMUL           R7, R2   # 0x1240
        FFMA_F0          R5, R14, R5, R7   # 0x1242
        FFMA_F0          R2, R14, R3, R12   # 0x1246
        ADDI             R3, R8, 2836   # 0x124a
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x124e
        ADDI             R7, R8, 2824   # 0x1252
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x1256
        C_FADD           R7, R3   # 0x125a
        LD_LOCAL         R8, 28   # 0x125c
        FFMA_ACC_F0      R2, R8, R7   # 0x1260
        ADDI             R3, R10, 2836   # 0x1262
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1266
        ADDI             R7, R10, 2824   # 0x126a
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x126e
        C_FADD           R7, R3   # 0x1272
        FFMA_F0          R8, R8, R7, R5   # 0x1274
        MOVI             R3, 23   # 0x1278
        SETP_LT_NP       P0, R0, R3, R11   # 0x127c
        SETP_LT_F_NP     P1, R0, R2, R8   # 0x1280
        C_MOV            R12, R6   # 0x1284
        MOV_P            R12, 1, R4, R0, R0   # 0x1286
        BRA_PRED         0, L129c   # 0x128a
        SETP_LT_F_NP     P0, R0, R2, R8   # 0x128e
        MOV_P            R4, 0, R6, R0, R0   # 0x1292
        ST_GLOBAL_IDX    R4, R15, R11, 1, 0   # 0x1296
        C_ADDI           R11, 1   # 0x129a
L129c:  MOVI             R5, 0   # 0x129c
        MOVI             R7, 2   # 0x12a0
L12a4:  SETP_NE_NPI      P0, R0, R0, 0   # 0x12a4
        BRA_PRED         0, L0ee2   # 0x12a8
L12ac:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x12ac
        BRA_PRED         0, L12c0   # 0x12b0
        ADDI             R11, R11, -1   # 0x12b4
        LD_GLOBAL_IDX    R12, R15, R11, 1, 0   # 0x12b8
        BRA              L0ee2   # 0x12bc
L12c0:  LD_LOCAL         R0, 24   # 0x12c0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x12c4
        LD_PRED_LOCAL    2, 192   # 0x12c8
        PXOR             P0, 0, 1   # 0x12cc
        BRA_PRED         0, L152a   # 0x12ce
        MOVI48           R0, 3212836864   # 0x12d2
        LD_LOCAL         R1, 20   # 0x12d8
        FSUB             R4, R0, R1, R0   # 0x12dc
        MOVI48           R0, 8388608   # 0x12e0
        LD_LOCAL         R14, 68   # 0x12e6
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x12ea
        ST_PRED_LOCAL    1, 32   # 0x12ee
        MOVI48           R8, 8388608   # 0x12f2
        C_MOV            R0, R14   # 0x12f8
        LD_LOCAL         R1, 108   # 0x12fa
        MOV_P            R0, 0, R1, R0, R0   # 0x12fe
        MOVI48           R1, 8388607   # 0x1302
        C_AND            R1, R0   # 0x1308
        MOVI48           R10, 8388607   # 0x130a
        MOVI48           R13, 1065353216   # 0x1310
        OR               R2, R1, R13, R0   # 0x1316
        RCP_F32          R1, R2, R0, R0   # 0x131a
        FNEG_F0          R5, R2, R0, R0   # 0x131e
        FFMA_F0          R3, R5, R1, R13   # 0x1322
        FFMA_ACC_F0      R1, R1, R3   # 0x1326
        FABS_F0          R3, R4, R0, R0   # 0x1328
        MOVI48           R6, 1266679808   # 0x132c
        C_FMUL           R3, R6   # 0x1332
        FFMA_F0          R6, R5, R1, R13   # 0x1334
        FFMA_F0          R7, R1, R6, R1   # 0x1338
        MOVI48           R1, 2147483647   # 0x133c
        C_AND            R1, R4   # 0x1342
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x1344
        C_MOV            R9, R1   # 0x1348
        MOV_P            R9, 2, R3, R0, R0   # 0x134a
        AND              R3, R9, R10, R0   # 0x134e
        OR               R6, R3, R13, R0   # 0x1352
        FMUL             R3, R6, R7, R0   # 0x1356
        FFMA_F0          R8, R5, R3, R6   # 0x135a
        FFMA_ACC_F0      R3, R8, R7   # 0x135e
        ADDI             R7, R3, -1   # 0x1360
        FSUB             R8, R3, R7, R0   # 0x1364
        MOVI48           R12, 1056964608   # 0x1368
        C_FMUL           R8, R12   # 0x136e
        FFMA_F0          R10, R5, R3, R6   # 0x1370
        FFMA_F0          R2, R2, R8, R10   # 0x1374
        ANDI             R8, R3, 1   # 0x1378
        SETP_NE_NPI      P1, R0, R8, 0   # 0x137c
        C_MOV            R8, R3   # 0x1380
        MOV_P            R8, 1, R7, R0, R0   # 0x1382
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1386
        C_MOV            R11, R3   # 0x138a
        MOV_P            R11, 0, R8, R0, R0   # 0x138c
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1390
        MOV_P            R11, 0, R7, R0, R0   # 0x1394
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1398
        C_MOV            R8, R3   # 0x139c
        MOV_P            R8, 0, R11, R0, R0   # 0x139e
        ADDI             R2, R3, 1   # 0x13a2
        FSUB             R3, R2, R3, R0   # 0x13a6
        C_FMUL           R3, R12   # 0x13aa
        C_MOV            R7, R8   # 0x13ac
        MOV_P            R7, 1, R2, R0, R0   # 0x13ae
        FFMA_F0          R3, R5, R3, R10   # 0x13b2
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x13b6
        C_MOV            R11, R8   # 0x13ba
        MOV_P            R11, 0, R7, R0, R0   # 0x13bc
        MOVI             R12, 0   # 0x13c0
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x13c4
        MOV_P            R11, 0, R2, R0, R0   # 0x13c8
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x13cc
        MOV_P            R8, 0, R11, R0, R0   # 0x13d0
        SHRI             R2, R0, 23   # 0x13d4
        MOVI             R0, 0   # 0x13d8
        MOVI             R3, 0   # 0x13dc
        MOVI             R10, 24   # 0x13e0
        LD_PRED_LOCAL    1, 32   # 0x13e4
        MOV_P            R3, 0, R10, R0, R0   # 0x13e8
        SUB              R2, R3, R2, R0   # 0x13ec
        SHRI             R3, R9, 23   # 0x13f0
        MOVI             R7, 0   # 0x13f4
        MOV_P            R7, 2, R10, R0, R0   # 0x13f8
        C_SUB            R3, R7   # 0x13fc
        C_ADD            R2, R3   # 0x13fe
        SHRI             R3, R8, 23   # 0x1400
        C_ADD            R2, R3   # 0x1404
        MOVI             R9, 1   # 0x1406
        SUB              R3, R9, R2, R0   # 0x140a
        SETP_LT_NP       P0, R0, R10, R3   # 0x140e
        ST_PRED_LOCAL    1, 32   # 0x1412
        MOV_P            R3, 0, R10, R0, R0   # 0x1416
        FFMA_ACC_F0      R6, R5, R8   # 0x141a
        MOVI48           R5, 8388607   # 0x141c
        AND              R7, R8, R5, R0   # 0x1422
        ADDI             R5, R3, -1   # 0x1426
        SHL              R5, R9, R5, R0   # 0x142a
        SHL              R8, R9, R3, R0   # 0x142e
        ADDI             R8, R8, -1   # 0x1432
        MOVI48           R9, 8388608   # 0x1436
        C_OR             R9, R7   # 0x143c
        C_AND            R8, R9   # 0x143e
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x1440
        ST_PRED_LOCAL    1, 200   # 0x1444
        SETP_EQ_NP       P0, R0, R8, R5   # 0x1448
        ST_PRED_LOCAL    1, 204   # 0x144c
        SHR              R5, R9, R3, R0   # 0x1450
        ANDI             R3, R5, 1   # 0x1454
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1458
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x145c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1460
        PAND             P0, 2, 0   # 0x1464
        POR              P0, 1, 0   # 0x1466
        LD_PRED_LOCAL    2, 200   # 0x1468
        PAND             P0, 1, 0   # 0x146c
        ADDI             R2, R2, -127   # 0x146e
        SHLI             R3, R2, 23   # 0x1472
        C_OR             R3, R7   # 0x1476
        LD_PRED_LOCAL    2, 196   # 0x1478
        POR              P0, 1, 0   # 0x147c
        C_ADD            R3, R13   # 0x147e
        ADDI_P           R5, 0, R5, 1   # 0x1480
        LD_PRED_LOCAL    1, 32   # 0x1484
        MOV_P            R5, 0, R0, R0, R0   # 0x1488
        MOVI48           R6, 4294967169   # 0x148c
        SETP_LT_NP       P0, R0, R6, R2   # 0x1492
        MOV_P            R5, 0, R3, R0, R0   # 0x1496
        LD_LOCAL         R3, 24   # 0x149a
        C_XOR            R3, R4   # 0x149e
        MOVI48           R4, 2147483648   # 0x14a0
        C_AND            R3, R4   # 0x14a6
        MOVI             R4, 127   # 0x14a8
        SETP_LT_NP       P0, R0, R4, R2   # 0x14ac
        MOVI48           R6, 2139095040   # 0x14b0
        MOV_P            R5, 0, R6, R0, R0   # 0x14b6
        SETP_EQ_NP       P0, R0, R14, R6   # 0x14ba
        MOV_P            R5, 0, R0, R0, R0   # 0x14be
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x14c2
        MOV_P            R5, 1, R0, R0, R0   # 0x14c6
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x14ca
        MOV_P            R5, 1, R6, R0, R0   # 0x14ce
        SETP_EQ_NP       P1, R0, R1, R6   # 0x14d2
        MOV_P            R5, 1, R6, R0, R0   # 0x14d6
        OR               R4, R5, R3, R0   # 0x14da
        C_MOV            R2, R4   # 0x14de
        MOVI48           R3, 2147483647   # 0x14e0
        MOV_P            R2, 0, R3, R0, R0   # 0x14e6
        MOV_P            R4, 1, R2, R0, R0   # 0x14ea
        OR               R2, R1, R14, R0   # 0x14ee
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x14f2
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x14f6
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x14fa
        MOVI48           R1, 2147483647   # 0x14fe
        MOV_P            R4, 2, R1, R0, R0   # 0x1504
        MOV_P            R4, 1, R1, R0, R0   # 0x1508
        MOV_P            R4, 0, R1, R0, R0   # 0x150c
        MOVI48           R2, 4294967295   # 0x1510
        LD_LOCAL         R1, 40   # 0x1516
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x151a
        LD_PRED_LOCAL    2, 192   # 0x151e
        BRA_PRED         0, L1776   # 0x1522
        BRA              L177c   # 0x1526
L152a:  MOVI48           R0, 8388608   # 0x152a
        LD_LOCAL         R14, 68   # 0x1530
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1534
        ST_PRED_LOCAL    1, 32   # 0x1538
        MOVI48           R8, 8388608   # 0x153c
        C_MOV            R0, R14   # 0x1542
        LD_LOCAL         R1, 108   # 0x1544
        MOV_P            R0, 0, R1, R0, R0   # 0x1548
        MOVI48           R1, 8388607   # 0x154c
        C_AND            R1, R0   # 0x1552
        MOVI48           R10, 8388607   # 0x1554
        MOVI48           R13, 1065353216   # 0x155a
        OR               R2, R1, R13, R0   # 0x1560
        RCP_F32          R1, R2, R0, R0   # 0x1564
        FNEG_F0          R5, R2, R0, R0   # 0x1568
        FFMA_F0          R3, R5, R1, R13   # 0x156c
        FFMA_ACC_F0      R1, R1, R3   # 0x1570
        LD_LOCAL         R3, 20   # 0x1572
        FSUB             R4, R13, R3, R0   # 0x1576
        FABS_F0          R3, R4, R0, R0   # 0x157a
        MOVI48           R6, 1266679808   # 0x157e
        C_FMUL           R3, R6   # 0x1584
        FFMA_F0          R6, R5, R1, R13   # 0x1586
        FFMA_F0          R7, R1, R6, R1   # 0x158a
        MOVI48           R1, 2147483647   # 0x158e
        C_AND            R1, R4   # 0x1594
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x1596
        C_MOV            R9, R1   # 0x159a
        MOV_P            R9, 2, R3, R0, R0   # 0x159c
        AND              R3, R9, R10, R0   # 0x15a0
        OR               R6, R3, R13, R0   # 0x15a4
        FMUL             R3, R6, R7, R0   # 0x15a8
        FFMA_F0          R8, R5, R3, R6   # 0x15ac
        FFMA_ACC_F0      R3, R8, R7   # 0x15b0
        ADDI             R7, R3, -1   # 0x15b2
        FSUB             R8, R3, R7, R0   # 0x15b6
        MOVI48           R12, 1056964608   # 0x15ba
        C_FMUL           R8, R12   # 0x15c0
        FFMA_F0          R10, R5, R3, R6   # 0x15c2
        FFMA_F0          R2, R2, R8, R10   # 0x15c6
        ANDI             R8, R3, 1   # 0x15ca
        SETP_NE_NPI      P1, R0, R8, 0   # 0x15ce
        C_MOV            R8, R3   # 0x15d2
        MOV_P            R8, 1, R7, R0, R0   # 0x15d4
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x15d8
        C_MOV            R11, R3   # 0x15dc
        MOV_P            R11, 0, R8, R0, R0   # 0x15de
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x15e2
        MOV_P            R11, 0, R7, R0, R0   # 0x15e6
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x15ea
        C_MOV            R8, R3   # 0x15ee
        MOV_P            R8, 0, R11, R0, R0   # 0x15f0
        ADDI             R2, R3, 1   # 0x15f4
        FSUB             R3, R2, R3, R0   # 0x15f8
        C_FMUL           R3, R12   # 0x15fc
        C_MOV            R7, R8   # 0x15fe
        MOV_P            R7, 1, R2, R0, R0   # 0x1600
        FFMA_F0          R3, R5, R3, R10   # 0x1604
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1608
        C_MOV            R11, R8   # 0x160c
        MOV_P            R11, 0, R7, R0, R0   # 0x160e
        MOVI             R12, 0   # 0x1612
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1616
        MOV_P            R11, 0, R2, R0, R0   # 0x161a
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x161e
        MOV_P            R8, 0, R11, R0, R0   # 0x1622
        SHRI             R0, R0, 23   # 0x1626
        MOVI             R2, 0   # 0x162a
        MOVI             R10, 24   # 0x162e
        LD_PRED_LOCAL    1, 32   # 0x1632
        MOV_P            R2, 0, R10, R0, R0   # 0x1636
        SUB              R0, R2, R0, R0   # 0x163a
        SHRI             R2, R9, 23   # 0x163e
        MOVI             R3, 0   # 0x1642
        MOV_P            R3, 2, R10, R0, R0   # 0x1646
        C_SUB            R2, R3   # 0x164a
        C_ADD            R0, R2   # 0x164c
        SHRI             R2, R8, 23   # 0x164e
        C_ADD            R2, R0   # 0x1652
        MOVI             R0, 1   # 0x1654
        SUB              R3, R0, R2, R0   # 0x1658
        SETP_LT_NP       P0, R0, R10, R3   # 0x165c
        ST_PRED_LOCAL    1, 32   # 0x1660
        MOV_P            R3, 0, R10, R0, R0   # 0x1664
        FFMA_ACC_F0      R6, R5, R8   # 0x1668
        MOVI48           R5, 8388607   # 0x166a
        AND              R7, R8, R5, R0   # 0x1670
        ADDI             R5, R3, -1   # 0x1674
        SHL              R5, R0, R5, R0   # 0x1678
        SHL              R8, R0, R3, R0   # 0x167c
        ADDI             R8, R8, -1   # 0x1680
        MOVI48           R9, 8388608   # 0x1684
        C_OR             R9, R7   # 0x168a
        C_AND            R8, R9   # 0x168c
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x168e
        ST_PRED_LOCAL    1, 200   # 0x1692
        SETP_EQ_NP       P0, R0, R8, R5   # 0x1696
        ST_PRED_LOCAL    1, 204   # 0x169a
        SHR              R5, R9, R3, R0   # 0x169e
        ANDI             R3, R5, 1   # 0x16a2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x16a6
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x16aa
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x16ae
        PAND             P0, 2, 0   # 0x16b2
        POR              P0, 1, 0   # 0x16b4
        LD_PRED_LOCAL    2, 200   # 0x16b6
        PAND             P0, 1, 0   # 0x16ba
        ADDI             R2, R2, -127   # 0x16bc
        SHLI             R3, R2, 23   # 0x16c0
        C_OR             R3, R7   # 0x16c4
        LD_PRED_LOCAL    2, 196   # 0x16c6
        POR              P0, 1, 0   # 0x16ca
        C_ADD            R3, R13   # 0x16cc
        ADDI_P           R5, 0, R5, 1   # 0x16ce
        LD_PRED_LOCAL    1, 32   # 0x16d2
        MOV_P            R5, 0, R12, R0, R0   # 0x16d6
        MOVI48           R6, 4294967169   # 0x16da
        SETP_LT_NP       P0, R0, R6, R2   # 0x16e0
        MOV_P            R5, 0, R3, R0, R0   # 0x16e4
        MOVI             R3, 127   # 0x16e8
        SETP_LT_NP       P0, R0, R3, R2   # 0x16ec
        MOVI48           R6, 2139095040   # 0x16f0
        MOV_P            R5, 0, R6, R0, R0   # 0x16f6
        SETP_EQ_NP       P0, R0, R14, R6   # 0x16fa
        MOV_P            R5, 0, R12, R0, R0   # 0x16fe
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1702
        MOV_P            R5, 1, R12, R0, R0   # 0x1706
        LD_LOCAL         R2, 24   # 0x170a
        C_XOR            R2, R4   # 0x170e
        MOVI48           R3, 2147483648   # 0x1710
        C_AND            R2, R3   # 0x1716
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1718
        MOV_P            R5, 1, R6, R0, R0   # 0x171c
        SETP_EQ_NP       P1, R0, R1, R6   # 0x1720
        MOV_P            R5, 1, R6, R0, R0   # 0x1724
        OR               R4, R5, R2, R0   # 0x1728
        C_MOV            R2, R4   # 0x172c
        MOVI48           R3, 2147483647   # 0x172e
        MOV_P            R2, 0, R3, R0, R0   # 0x1734
        MOV_P            R4, 1, R2, R0, R0   # 0x1738
        OR               R2, R1, R14, R0   # 0x173c
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x1740
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x1744
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1748
        MOVI48           R1, 2147483647   # 0x174c
        MOV_P            R4, 2, R1, R0, R0   # 0x1752
        MOV_P            R4, 1, R1, R0, R0   # 0x1756
        MOV_P            R4, 0, R1, R0, R0   # 0x175a
        LD_LOCAL         R1, 40   # 0x175e
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1762
        LD_PRED_LOCAL    2, 192   # 0x1766
        PXOR             P0, 0, 1   # 0x176a
        MOVI48           R2, 4294967295   # 0x176c
        BRA_PRED         0, L177c   # 0x1772
L1776:  ST_LOCAL         R4, 40   # 0x1776
        C_MOV            R2, R0   # 0x177a
L177c:  ST_LOCAL         R2, 48   # 0x177c
        LD_LOCAL         R0, 36   # 0x1780
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1784
        PXOR             P0, 0, 1   # 0x1788
        BRA_PRED         0, L19e0   # 0x178a
        MOVI48           R0, 3212836864   # 0x178e
        LD_LOCAL         R1, 16   # 0x1794
        FSUB             R0, R0, R1, R0   # 0x1798
        MOVI48           R8, 8388608   # 0x179c
        LD_LOCAL         R13, 64   # 0x17a2
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x17a6
        ST_PRED_LOCAL    1, 32   # 0x17aa
        C_MOV            R5, R13   # 0x17ae
        LD_LOCAL         R1, 104   # 0x17b0
        MOV_P            R5, 0, R1, R0, R0   # 0x17b4
        MOVI48           R1, 8388607   # 0x17b8
        C_AND            R1, R5   # 0x17be
        MOVI48           R10, 8388607   # 0x17c0
        MOVI48           R14, 1065353216   # 0x17c6
        OR               R2, R1, R14, R0   # 0x17cc
        RCP_F32          R1, R2, R0, R0   # 0x17d0
        FNEG_F0          R4, R2, R0, R0   # 0x17d4
        FFMA_F0          R3, R4, R1, R14   # 0x17d8
        FFMA_ACC_F0      R1, R1, R3   # 0x17dc
        FABS_F0          R3, R0, R0, R0   # 0x17de
        MOVI48           R6, 1266679808   # 0x17e2
        C_FMUL           R3, R6   # 0x17e8
        FFMA_F0          R6, R4, R1, R14   # 0x17ea
        FFMA_F0          R7, R1, R6, R1   # 0x17ee
        MOVI48           R1, 2147483647   # 0x17f2
        C_AND            R1, R0   # 0x17f8
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x17fa
        C_MOV            R9, R1   # 0x17fe
        MOV_P            R9, 2, R3, R0, R0   # 0x1800
        AND              R3, R9, R10, R0   # 0x1804
        OR               R6, R3, R14, R0   # 0x1808
        FMUL             R3, R6, R7, R0   # 0x180c
        FFMA_F0          R8, R4, R3, R6   # 0x1810
        FFMA_ACC_F0      R3, R8, R7   # 0x1814
        ADDI             R7, R3, -1   # 0x1816
        FSUB             R8, R3, R7, R0   # 0x181a
        MOVI48           R12, 1056964608   # 0x181e
        C_FMUL           R8, R12   # 0x1824
        FFMA_F0          R10, R4, R3, R6   # 0x1826
        FFMA_F0          R2, R2, R8, R10   # 0x182a
        ANDI             R8, R3, 1   # 0x182e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1832
        C_MOV            R8, R3   # 0x1836
        MOV_P            R8, 1, R7, R0, R0   # 0x1838
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x183c
        C_MOV            R11, R3   # 0x1840
        MOV_P            R11, 0, R8, R0, R0   # 0x1842
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1846
        MOV_P            R11, 0, R7, R0, R0   # 0x184a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x184e
        C_MOV            R8, R3   # 0x1852
        MOV_P            R8, 0, R11, R0, R0   # 0x1854
        ADDI             R2, R3, 1   # 0x1858
        FSUB             R3, R2, R3, R0   # 0x185c
        C_FMUL           R3, R12   # 0x1860
        C_MOV            R7, R8   # 0x1862
        MOV_P            R7, 1, R2, R0, R0   # 0x1864
        FFMA_F0          R3, R4, R3, R10   # 0x1868
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x186c
        C_MOV            R11, R8   # 0x1870
        MOV_P            R11, 0, R7, R0, R0   # 0x1872
        MOVI             R7, 0   # 0x1876
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x187a
        MOV_P            R11, 0, R2, R0, R0   # 0x187e
        SETP_LT_F_NP     P0, R0, R7, R10   # 0x1882
        MOVI48           R10, 8388608   # 0x1886
        MOV_P            R8, 0, R11, R0, R0   # 0x188c
        SHRI             R2, R5, 23   # 0x1890
        MOVI             R3, 0   # 0x1894
        MOVI             R7, 24   # 0x1898
        LD_PRED_LOCAL    1, 32   # 0x189c
        MOV_P            R3, 0, R7, R0, R0   # 0x18a0
        SUB              R2, R3, R2, R0   # 0x18a4
        SHRI             R3, R9, 23   # 0x18a8
        MOVI             R5, 0   # 0x18ac
        MOV_P            R5, 2, R7, R0, R0   # 0x18b0
        C_SUB            R3, R5   # 0x18b4
        C_ADD            R2, R3   # 0x18b6
        SHRI             R3, R8, 23   # 0x18b8
        C_ADD            R2, R3   # 0x18bc
        MOVI             R9, 1   # 0x18be
        SUB              R3, R9, R2, R0   # 0x18c2
        SETP_LT_NP       P0, R0, R7, R3   # 0x18c6
        ST_PRED_LOCAL    1, 32   # 0x18ca
        MOV_P            R3, 0, R7, R0, R0   # 0x18ce
        FFMA_F0          R5, R4, R8, R6   # 0x18d2
        MOVI48           R4, 8388607   # 0x18d6
        AND              R6, R8, R4, R0   # 0x18dc
        ADDI             R4, R3, -1   # 0x18e0
        SHL              R4, R9, R4, R0   # 0x18e4
        SHL              R7, R9, R3, R0   # 0x18e8
        ADDI             R7, R7, -1   # 0x18ec
        OR               R8, R6, R10, R0   # 0x18f0
        C_AND            R7, R8   # 0x18f4
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x18f6
        ST_PRED_LOCAL    1, 200   # 0x18fa
        SETP_EQ_NP       P0, R0, R7, R4   # 0x18fe
        ST_PRED_LOCAL    1, 204   # 0x1902
        MOVI             R7, 0   # 0x1906
        SHR              R4, R8, R3, R0   # 0x190a
        ANDI             R3, R4, 1   # 0x190e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1912
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x1916
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x191a
        PAND             P0, 2, 0   # 0x191e
        POR              P0, 1, 0   # 0x1920
        LD_PRED_LOCAL    2, 200   # 0x1922
        PAND             P0, 1, 0   # 0x1926
        ADDI             R2, R2, -127   # 0x1928
        SHLI             R3, R2, 23   # 0x192c
        C_OR             R3, R6   # 0x1930
        LD_PRED_LOCAL    2, 196   # 0x1932
        POR              P0, 1, 0   # 0x1936
        C_ADD            R3, R14   # 0x1938
        ADDI_P           R4, 0, R4, 1   # 0x193a
        LD_PRED_LOCAL    1, 32   # 0x193e
        MOV_P            R4, 0, R7, R0, R0   # 0x1942
        MOVI48           R5, 4294967169   # 0x1946
        SETP_LT_NP       P0, R0, R5, R2   # 0x194c
        MOV_P            R4, 0, R3, R0, R0   # 0x1950
        MOVI             R3, 127   # 0x1954
        SETP_LT_NP       P0, R0, R3, R2   # 0x1958
        MOVI48           R3, 2139095040   # 0x195c
        MOV_P            R4, 0, R3, R0, R0   # 0x1962
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1966
        MOV_P            R4, 0, R7, R0, R0   # 0x196a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x196e
        MOV_P            R4, 1, R7, R0, R0   # 0x1972
        LD_LOCAL         R2, 36   # 0x1976
        C_XOR            R0, R2   # 0x197a
        MOVI48           R2, 2147483648   # 0x197c
        C_AND            R0, R2   # 0x1982
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1984
        MOV_P            R4, 1, R3, R0, R0   # 0x1988
        SETP_EQ_NP       P1, R0, R1, R3   # 0x198c
        MOV_P            R4, 1, R3, R0, R0   # 0x1990
        C_OR             R4, R0   # 0x1994
        C_MOV            R0, R4   # 0x1996
        MOVI48           R2, 2147483647   # 0x1998
        MOV_P            R0, 0, R2, R0, R0   # 0x199e
        MOV_P            R4, 1, R0, R0, R0   # 0x19a2
        OR               R0, R1, R13, R0   # 0x19a6
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x19aa
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x19ae
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x19b2
        MOVI48           R0, 2147483647   # 0x19b6
        MOV_P            R4, 2, R0, R0, R0   # 0x19bc
        MOV_P            R4, 1, R0, R0, R0   # 0x19c0
        MOV_P            R4, 0, R0, R0, R0   # 0x19c4
        MOVI             R0, 2   # 0x19c8
        LD_LOCAL         R1, 40   # 0x19cc
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x19d0
        LD_PRED_LOCAL    2, 192   # 0x19d4
        BRA_PRED         0, L1c2a   # 0x19d8
        BRA              L1c32   # 0x19dc
L19e0:  MOVI48           R8, 8388608   # 0x19e0
        LD_LOCAL         R13, 64   # 0x19e6
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x19ea
        ST_PRED_LOCAL    1, 32   # 0x19ee
        C_MOV            R5, R13   # 0x19f2
        LD_LOCAL         R0, 104   # 0x19f4
        MOV_P            R5, 0, R0, R0, R0   # 0x19f8
        MOVI48           R0, 8388607   # 0x19fc
        C_AND            R0, R5   # 0x1a02
        MOVI48           R10, 8388607   # 0x1a04
        MOVI48           R14, 1065353216   # 0x1a0a
        OR               R2, R0, R14, R0   # 0x1a10
        RCP_F32          R0, R2, R0, R0   # 0x1a14
        FNEG_F0          R4, R2, R0, R0   # 0x1a18
        FFMA_F0          R1, R4, R0, R14   # 0x1a1c
        FFMA_ACC_F0      R0, R0, R1   # 0x1a20
        LD_LOCAL         R1, 16   # 0x1a22
        FSUB             R1, R14, R1, R0   # 0x1a26
        FABS_F0          R3, R1, R0, R0   # 0x1a2a
        MOVI48           R6, 1266679808   # 0x1a2e
        C_FMUL           R3, R6   # 0x1a34
        FFMA_F0          R6, R4, R0, R14   # 0x1a36
        FFMA_F0          R7, R0, R6, R0   # 0x1a3a
        MOVI48           R0, 2147483647   # 0x1a3e
        C_AND            R0, R1   # 0x1a44
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x1a46
        C_MOV            R9, R0   # 0x1a4a
        MOV_P            R9, 2, R3, R0, R0   # 0x1a4c
        AND              R3, R9, R10, R0   # 0x1a50
        OR               R6, R3, R14, R0   # 0x1a54
        FMUL             R3, R6, R7, R0   # 0x1a58
        FFMA_F0          R8, R4, R3, R6   # 0x1a5c
        FFMA_ACC_F0      R3, R8, R7   # 0x1a60
        ADDI             R7, R3, -1   # 0x1a62
        FSUB             R8, R3, R7, R0   # 0x1a66
        MOVI48           R12, 1056964608   # 0x1a6a
        C_FMUL           R8, R12   # 0x1a70
        FFMA_F0          R10, R4, R3, R6   # 0x1a72
        FFMA_F0          R2, R2, R8, R10   # 0x1a76
        ANDI             R8, R3, 1   # 0x1a7a
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1a7e
        C_MOV            R8, R3   # 0x1a82
        MOV_P            R8, 1, R7, R0, R0   # 0x1a84
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1a88
        C_MOV            R11, R3   # 0x1a8c
        MOV_P            R11, 0, R8, R0, R0   # 0x1a8e
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1a92
        MOV_P            R11, 0, R7, R0, R0   # 0x1a96
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1a9a
        C_MOV            R8, R3   # 0x1a9e
        MOV_P            R8, 0, R11, R0, R0   # 0x1aa0
        ADDI             R2, R3, 1   # 0x1aa4
        FSUB             R3, R2, R3, R0   # 0x1aa8
        C_FMUL           R3, R12   # 0x1aac
        C_MOV            R7, R8   # 0x1aae
        MOV_P            R7, 1, R2, R0, R0   # 0x1ab0
        FFMA_F0          R3, R4, R3, R10   # 0x1ab4
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1ab8
        C_MOV            R11, R8   # 0x1abc
        MOV_P            R11, 0, R7, R0, R0   # 0x1abe
        MOVI             R7, 0   # 0x1ac2
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x1ac6
        MOV_P            R11, 0, R2, R0, R0   # 0x1aca
        SETP_LT_F_NP     P0, R0, R7, R10   # 0x1ace
        MOVI48           R10, 8388608   # 0x1ad2
        MOV_P            R8, 0, R11, R0, R0   # 0x1ad8
        SHRI             R2, R5, 23   # 0x1adc
        MOVI             R3, 0   # 0x1ae0
        MOVI             R7, 24   # 0x1ae4
        LD_PRED_LOCAL    1, 32   # 0x1ae8
        MOV_P            R3, 0, R7, R0, R0   # 0x1aec
        SUB              R2, R3, R2, R0   # 0x1af0
        SHRI             R3, R9, 23   # 0x1af4
        MOVI             R5, 0   # 0x1af8
        MOV_P            R5, 2, R7, R0, R0   # 0x1afc
        C_SUB            R3, R5   # 0x1b00
        C_ADD            R2, R3   # 0x1b02
        SHRI             R3, R8, 23   # 0x1b04
        C_ADD            R2, R3   # 0x1b08
        MOVI             R9, 1   # 0x1b0a
        SUB              R3, R9, R2, R0   # 0x1b0e
        SETP_LT_NP       P0, R0, R7, R3   # 0x1b12
        ST_PRED_LOCAL    1, 32   # 0x1b16
        MOV_P            R3, 0, R7, R0, R0   # 0x1b1a
        FFMA_F0          R5, R4, R8, R6   # 0x1b1e
        MOVI48           R4, 8388607   # 0x1b22
        AND              R6, R8, R4, R0   # 0x1b28
        ADDI             R4, R3, -1   # 0x1b2c
        SHL              R4, R9, R4, R0   # 0x1b30
        SHL              R7, R9, R3, R0   # 0x1b34
        ADDI             R7, R7, -1   # 0x1b38
        OR               R8, R6, R10, R0   # 0x1b3c
        C_AND            R7, R8   # 0x1b40
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1b42
        ST_PRED_LOCAL    1, 200   # 0x1b46
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1b4a
        ST_PRED_LOCAL    1, 204   # 0x1b4e
        MOVI             R7, 0   # 0x1b52
        SHR              R4, R8, R3, R0   # 0x1b56
        ANDI             R3, R4, 1   # 0x1b5a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1b5e
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x1b62
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1b66
        PAND             P0, 2, 0   # 0x1b6a
        POR              P0, 1, 0   # 0x1b6c
        LD_PRED_LOCAL    2, 200   # 0x1b6e
        PAND             P0, 1, 0   # 0x1b72
        ADDI             R2, R2, -127   # 0x1b74
        SHLI             R3, R2, 23   # 0x1b78
        C_OR             R3, R6   # 0x1b7c
        LD_PRED_LOCAL    2, 196   # 0x1b7e
        POR              P0, 1, 0   # 0x1b82
        C_ADD            R3, R14   # 0x1b84
        ADDI_P           R4, 0, R4, 1   # 0x1b86
        LD_PRED_LOCAL    1, 32   # 0x1b8a
        MOV_P            R4, 0, R7, R0, R0   # 0x1b8e
        MOVI48           R5, 4294967169   # 0x1b92
        SETP_LT_NP       P0, R0, R5, R2   # 0x1b98
        MOV_P            R4, 0, R3, R0, R0   # 0x1b9c
        MOVI             R3, 127   # 0x1ba0
        SETP_LT_NP       P0, R0, R3, R2   # 0x1ba4
        MOVI48           R3, 2139095040   # 0x1ba8
        MOV_P            R4, 0, R3, R0, R0   # 0x1bae
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1bb2
        MOV_P            R4, 0, R7, R0, R0   # 0x1bb6
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1bba
        MOV_P            R4, 1, R7, R0, R0   # 0x1bbe
        LD_LOCAL         R2, 36   # 0x1bc2
        C_XOR            R1, R2   # 0x1bc6
        MOVI48           R2, 2147483648   # 0x1bc8
        C_AND            R1, R2   # 0x1bce
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1bd0
        MOV_P            R4, 1, R3, R0, R0   # 0x1bd4
        SETP_EQ_NP       P1, R0, R0, R3   # 0x1bd8
        MOV_P            R4, 1, R3, R0, R0   # 0x1bdc
        C_OR             R4, R1   # 0x1be0
        C_MOV            R1, R4   # 0x1be2
        MOVI48           R2, 2147483647   # 0x1be4
        MOV_P            R1, 0, R2, R0, R0   # 0x1bea
        MOV_P            R4, 1, R1, R0, R0   # 0x1bee
        OR               R1, R0, R13, R0   # 0x1bf2
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x1bf6
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1bfa
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1bfe
        MOVI48           R0, 2147483647   # 0x1c02
        MOV_P            R4, 2, R0, R0, R0   # 0x1c08
        MOV_P            R4, 1, R0, R0, R0   # 0x1c0c
        MOV_P            R4, 0, R0, R0, R0   # 0x1c10
        LD_LOCAL         R0, 40   # 0x1c14
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x1c18
        LD_PRED_LOCAL    2, 192   # 0x1c1c
        PXOR             P0, 0, 1   # 0x1c20
        MOVI             R0, 3   # 0x1c22
        BRA_PRED         0, L1c32   # 0x1c26
L1c2a:  ST_LOCAL         R4, 40   # 0x1c2a
        ST_LOCAL         R0, 48   # 0x1c2e
L1c32:  LD_LOCAL         R0, 28   # 0x1c32
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1c36
        PXOR             P0, 0, 1   # 0x1c3a
        BRA_PRED         0, L1e84   # 0x1c3c
        MOVI48           R0, 3212836864   # 0x1c40
        LD_LOCAL         R1, 12   # 0x1c46
        FSUB             R0, R0, R1, R0   # 0x1c4a
        LD_LOCAL         R13, 56   # 0x1c4e
        SETP_LT_U_NP     P0, R0, R13, R10   # 0x1c52
        ST_PRED_LOCAL    1, 32   # 0x1c56
        C_MOV            R5, R13   # 0x1c5a
        LD_LOCAL         R1, 100   # 0x1c5c
        MOV_P            R5, 0, R1, R0, R0   # 0x1c60
        MOVI48           R1, 8388607   # 0x1c64
        C_AND            R1, R5   # 0x1c6a
        MOVI48           R8, 8388607   # 0x1c6c
        OR               R2, R1, R14, R0   # 0x1c72
        RCP_F32          R1, R2, R0, R0   # 0x1c76
        FNEG_F0          R4, R2, R0, R0   # 0x1c7a
        FFMA_F0          R3, R4, R1, R14   # 0x1c7e
        FFMA_ACC_F0      R1, R1, R3   # 0x1c82
        FABS_F0          R3, R0, R0, R0   # 0x1c84
        MOVI48           R6, 1266679808   # 0x1c88
        C_FMUL           R3, R6   # 0x1c8e
        FFMA_F0          R6, R4, R1, R14   # 0x1c90
        FFMA_F0          R7, R1, R6, R1   # 0x1c94
        MOVI48           R1, 2147483647   # 0x1c98
        C_AND            R1, R0   # 0x1c9e
        SETP_LT_U_NP     P2, R0, R1, R10   # 0x1ca0
        C_MOV            R9, R1   # 0x1ca4
        MOV_P            R9, 2, R3, R0, R0   # 0x1ca6
        AND              R3, R9, R8, R0   # 0x1caa
        OR               R6, R3, R14, R0   # 0x1cae
        FMUL             R3, R6, R7, R0   # 0x1cb2
        FFMA_F0          R8, R4, R3, R6   # 0x1cb6
        FFMA_ACC_F0      R3, R8, R7   # 0x1cba
        ADDI             R7, R3, -1   # 0x1cbc
        FSUB             R8, R3, R7, R0   # 0x1cc0
        C_FMUL           R8, R12   # 0x1cc4
        FFMA_F0          R10, R4, R3, R6   # 0x1cc6
        FFMA_F0          R2, R2, R8, R10   # 0x1cca
        ANDI             R8, R3, 1   # 0x1cce
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1cd2
        C_MOV            R8, R3   # 0x1cd6
        MOV_P            R8, 1, R7, R0, R0   # 0x1cd8
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1cdc
        C_MOV            R11, R3   # 0x1ce0
        MOV_P            R11, 0, R8, R0, R0   # 0x1ce2
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1ce6
        MOV_P            R11, 0, R7, R0, R0   # 0x1cea
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1cee
        C_MOV            R8, R3   # 0x1cf2
        MOV_P            R8, 0, R11, R0, R0   # 0x1cf4
        ADDI             R2, R3, 1   # 0x1cf8
        FSUB             R3, R2, R3, R0   # 0x1cfc
        C_FMUL           R3, R12   # 0x1d00
        C_MOV            R7, R8   # 0x1d02
        MOV_P            R7, 1, R2, R0, R0   # 0x1d04
        FFMA_F0          R3, R4, R3, R10   # 0x1d08
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1d0c
        C_MOV            R11, R8   # 0x1d10
        MOV_P            R11, 0, R7, R0, R0   # 0x1d12
        MOVI             R7, 0   # 0x1d16
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x1d1a
        MOV_P            R11, 0, R2, R0, R0   # 0x1d1e
        SETP_LT_F_NP     P0, R0, R7, R10   # 0x1d22
        MOVI48           R10, 8388608   # 0x1d26
        MOV_P            R8, 0, R11, R0, R0   # 0x1d2c
        SHRI             R2, R5, 23   # 0x1d30
        MOVI             R3, 0   # 0x1d34
        MOVI             R11, 24   # 0x1d38
        LD_PRED_LOCAL    1, 32   # 0x1d3c
        MOV_P            R3, 0, R11, R0, R0   # 0x1d40
        SUB              R2, R3, R2, R0   # 0x1d44
        SHRI             R3, R9, 23   # 0x1d48
        MOVI             R5, 0   # 0x1d4c
        MOV_P            R5, 2, R11, R0, R0   # 0x1d50
        C_SUB            R3, R5   # 0x1d54
        C_ADD            R2, R3   # 0x1d56
        SHRI             R3, R8, 23   # 0x1d58
        C_ADD            R2, R3   # 0x1d5c
        MOVI             R7, 1   # 0x1d5e
        SUB              R3, R7, R2, R0   # 0x1d62
        SETP_LT_NP       P0, R0, R11, R3   # 0x1d66
        ST_PRED_LOCAL    1, 32   # 0x1d6a
        MOV_P            R3, 0, R11, R0, R0   # 0x1d6e
        FFMA_F0          R5, R4, R8, R6   # 0x1d72
        MOVI48           R4, 8388607   # 0x1d76
        AND              R6, R8, R4, R0   # 0x1d7c
        ADDI             R4, R3, -1   # 0x1d80
        SHL              R4, R7, R4, R0   # 0x1d84
        C_SHL            R7, R3   # 0x1d88
        ADDI             R7, R7, -1   # 0x1d8a
        OR               R8, R6, R10, R0   # 0x1d8e
        C_AND            R7, R8   # 0x1d92
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1d94
        ST_PRED_LOCAL    1, 200   # 0x1d98
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1d9c
        ST_PRED_LOCAL    1, 204   # 0x1da0
        MOVI             R7, 0   # 0x1da4
        SHR              R4, R8, R3, R0   # 0x1da8
        ANDI             R3, R4, 1   # 0x1dac
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1db0
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x1db4
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1db8
        PAND             P0, 2, 0   # 0x1dbc
        POR              P0, 1, 0   # 0x1dbe
        LD_PRED_LOCAL    2, 200   # 0x1dc0
        PAND             P0, 1, 0   # 0x1dc4
        ADDI             R2, R2, -127   # 0x1dc6
        SHLI             R3, R2, 23   # 0x1dca
        C_OR             R3, R6   # 0x1dce
        LD_PRED_LOCAL    2, 196   # 0x1dd0
        POR              P0, 1, 0   # 0x1dd4
        C_ADD            R3, R14   # 0x1dd6
        ADDI_P           R4, 0, R4, 1   # 0x1dd8
        LD_PRED_LOCAL    1, 32   # 0x1ddc
        MOV_P            R4, 0, R7, R0, R0   # 0x1de0
        MOVI48           R5, 4294967169   # 0x1de4
        SETP_LT_NP       P0, R0, R5, R2   # 0x1dea
        MOV_P            R4, 0, R3, R0, R0   # 0x1dee
        MOVI             R3, 127   # 0x1df2
        SETP_LT_NP       P0, R0, R3, R2   # 0x1df6
        MOVI48           R3, 2139095040   # 0x1dfa
        MOV_P            R4, 0, R3, R0, R0   # 0x1e00
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1e04
        MOV_P            R4, 0, R7, R0, R0   # 0x1e08
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e0c
        MOV_P            R4, 1, R7, R0, R0   # 0x1e10
        LD_LOCAL         R5, 28   # 0x1e14
        C_XOR            R0, R5   # 0x1e18
        MOVI48           R2, 2147483648   # 0x1e1a
        C_AND            R0, R2   # 0x1e20
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1e22
        MOV_P            R4, 1, R3, R0, R0   # 0x1e26
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1e2a
        MOV_P            R4, 1, R3, R0, R0   # 0x1e2e
        C_OR             R0, R4   # 0x1e32
        C_MOV            R2, R0   # 0x1e34
        MOVI48           R4, 2147483647   # 0x1e36
        MOV_P            R2, 0, R4, R0, R0   # 0x1e3c
        MOV_P            R0, 1, R2, R0, R0   # 0x1e40
        OR               R2, R1, R13, R0   # 0x1e44
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1e48
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1e4c
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1e50
        MOVI48           R1, 2147483647   # 0x1e54
        MOV_P            R0, 2, R1, R0, R0   # 0x1e5a
        MOV_P            R0, 1, R1, R0, R0   # 0x1e5e
        MOV_P            R0, 0, R1, R0, R0   # 0x1e62
        MOVI             R1, 4   # 0x1e66
        LD_LOCAL         R2, 40   # 0x1e6a
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1e6e
        LD_PRED_LOCAL    2, 192   # 0x1e72
        C_MOV            R2, R5   # 0x1e76
        LD_LOCAL         R5, 48   # 0x1e78
        BRA_PRED         0, L20c6   # 0x1e7c
        BRA              L20cc   # 0x1e80
L1e84:  MOVI48           R0, 1082130432   # 0x1e84
        LD_LOCAL         R1, 12   # 0x1e8a
        FSUB             R0, R0, R1, R0   # 0x1e8e
        LD_LOCAL         R13, 56   # 0x1e92
        SETP_LT_U_NP     P0, R0, R13, R10   # 0x1e96
        ST_PRED_LOCAL    1, 32   # 0x1e9a
        C_MOV            R5, R13   # 0x1e9e
        LD_LOCAL         R1, 100   # 0x1ea0
        MOV_P            R5, 0, R1, R0, R0   # 0x1ea4
        MOVI48           R1, 8388607   # 0x1ea8
        C_AND            R1, R5   # 0x1eae
        MOVI48           R8, 8388607   # 0x1eb0
        OR               R2, R1, R14, R0   # 0x1eb6
        RCP_F32          R1, R2, R0, R0   # 0x1eba
        FNEG_F0          R4, R2, R0, R0   # 0x1ebe
        FFMA_F0          R3, R4, R1, R14   # 0x1ec2
        FFMA_ACC_F0      R1, R1, R3   # 0x1ec6
        FABS_F0          R3, R0, R0, R0   # 0x1ec8
        MOVI48           R6, 1266679808   # 0x1ecc
        C_FMUL           R3, R6   # 0x1ed2
        FFMA_F0          R6, R4, R1, R14   # 0x1ed4
        FFMA_F0          R7, R1, R6, R1   # 0x1ed8
        MOVI48           R1, 2147483647   # 0x1edc
        C_AND            R1, R0   # 0x1ee2
        SETP_LT_U_NP     P2, R0, R1, R10   # 0x1ee4
        C_MOV            R9, R1   # 0x1ee8
        MOV_P            R9, 2, R3, R0, R0   # 0x1eea
        AND              R3, R9, R8, R0   # 0x1eee
        OR               R6, R3, R14, R0   # 0x1ef2
        FMUL             R3, R6, R7, R0   # 0x1ef6
        FFMA_F0          R8, R4, R3, R6   # 0x1efa
        FFMA_ACC_F0      R3, R8, R7   # 0x1efe
        ADDI             R7, R3, -1   # 0x1f00
        FSUB             R8, R3, R7, R0   # 0x1f04
        C_FMUL           R8, R12   # 0x1f08
        FFMA_F0          R10, R4, R3, R6   # 0x1f0a
        FFMA_F0          R2, R2, R8, R10   # 0x1f0e
        ANDI             R8, R3, 1   # 0x1f12
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1f16
        C_MOV            R8, R3   # 0x1f1a
        MOV_P            R8, 1, R7, R0, R0   # 0x1f1c
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1f20
        C_MOV            R11, R3   # 0x1f24
        MOV_P            R11, 0, R8, R0, R0   # 0x1f26
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1f2a
        MOV_P            R11, 0, R7, R0, R0   # 0x1f2e
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1f32
        C_MOV            R8, R3   # 0x1f36
        MOV_P            R8, 0, R11, R0, R0   # 0x1f38
        ADDI             R2, R3, 1   # 0x1f3c
        FSUB             R3, R2, R3, R0   # 0x1f40
        C_FMUL           R3, R12   # 0x1f44
        C_MOV            R7, R8   # 0x1f46
        MOV_P            R7, 1, R2, R0, R0   # 0x1f48
        FFMA_F0          R3, R4, R3, R10   # 0x1f4c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1f50
        C_MOV            R11, R8   # 0x1f54
        MOV_P            R11, 0, R7, R0, R0   # 0x1f56
        MOVI             R7, 0   # 0x1f5a
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x1f5e
        MOV_P            R11, 0, R2, R0, R0   # 0x1f62
        SETP_LT_F_NP     P0, R0, R7, R10   # 0x1f66
        MOVI48           R10, 8388608   # 0x1f6a
        MOV_P            R8, 0, R11, R0, R0   # 0x1f70
        SHRI             R2, R5, 23   # 0x1f74
        MOVI             R3, 0   # 0x1f78
        MOVI             R11, 24   # 0x1f7c
        LD_PRED_LOCAL    1, 32   # 0x1f80
        MOV_P            R3, 0, R11, R0, R0   # 0x1f84
        SUB              R2, R3, R2, R0   # 0x1f88
        SHRI             R3, R9, 23   # 0x1f8c
        MOVI             R5, 0   # 0x1f90
        MOV_P            R5, 2, R11, R0, R0   # 0x1f94
        C_SUB            R3, R5   # 0x1f98
        C_ADD            R2, R3   # 0x1f9a
        SHRI             R3, R8, 23   # 0x1f9c
        C_ADD            R2, R3   # 0x1fa0
        MOVI             R7, 1   # 0x1fa2
        SUB              R3, R7, R2, R0   # 0x1fa6
        SETP_LT_NP       P0, R0, R11, R3   # 0x1faa
        ST_PRED_LOCAL    1, 32   # 0x1fae
        MOV_P            R3, 0, R11, R0, R0   # 0x1fb2
        FFMA_F0          R5, R4, R8, R6   # 0x1fb6
        MOVI48           R4, 8388607   # 0x1fba
        AND              R6, R8, R4, R0   # 0x1fc0
        ADDI             R4, R3, -1   # 0x1fc4
        SHL              R4, R7, R4, R0   # 0x1fc8
        C_SHL            R7, R3   # 0x1fcc
        ADDI             R7, R7, -1   # 0x1fce
        OR               R8, R6, R10, R0   # 0x1fd2
        C_AND            R7, R8   # 0x1fd6
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1fd8
        ST_PRED_LOCAL    1, 200   # 0x1fdc
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1fe0
        ST_PRED_LOCAL    1, 204   # 0x1fe4
        MOVI             R7, 0   # 0x1fe8
        SHR              R4, R8, R3, R0   # 0x1fec
        ANDI             R3, R4, 1   # 0x1ff0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1ff4
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x1ff8
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1ffc
        PAND             P0, 2, 0   # 0x2000
        POR              P0, 1, 0   # 0x2002
        LD_PRED_LOCAL    2, 200   # 0x2004
        PAND             P0, 1, 0   # 0x2008
        ADDI             R2, R2, -127   # 0x200a
        SHLI             R3, R2, 23   # 0x200e
        C_OR             R3, R6   # 0x2012
        LD_PRED_LOCAL    2, 196   # 0x2014
        POR              P0, 1, 0   # 0x2018
        C_ADD            R3, R14   # 0x201a
        ADDI_P           R4, 0, R4, 1   # 0x201c
        LD_PRED_LOCAL    1, 32   # 0x2020
        MOV_P            R4, 0, R7, R0, R0   # 0x2024
        MOVI48           R5, 4294967169   # 0x2028
        SETP_LT_NP       P0, R0, R5, R2   # 0x202e
        MOV_P            R4, 0, R3, R0, R0   # 0x2032
        MOVI             R3, 127   # 0x2036
        SETP_LT_NP       P0, R0, R3, R2   # 0x203a
        MOVI48           R3, 2139095040   # 0x203e
        MOV_P            R4, 0, R3, R0, R0   # 0x2044
        SETP_EQ_NP       P0, R0, R13, R3   # 0x2048
        MOV_P            R4, 0, R7, R0, R0   # 0x204c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x2050
        MOV_P            R4, 1, R7, R0, R0   # 0x2054
        LD_LOCAL         R5, 28   # 0x2058
        C_XOR            R0, R5   # 0x205c
        MOVI48           R2, 2147483648   # 0x205e
        C_AND            R0, R2   # 0x2064
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x2066
        MOV_P            R4, 1, R3, R0, R0   # 0x206a
        SETP_EQ_NP       P1, R0, R1, R3   # 0x206e
        MOV_P            R4, 1, R3, R0, R0   # 0x2072
        C_OR             R0, R4   # 0x2076
        C_MOV            R2, R0   # 0x2078
        MOVI48           R4, 2147483647   # 0x207a
        MOV_P            R2, 0, R4, R0, R0   # 0x2080
        MOV_P            R0, 1, R2, R0, R0   # 0x2084
        OR               R2, R1, R13, R0   # 0x2088
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x208c
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x2090
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x2094
        MOVI48           R1, 2147483647   # 0x2098
        MOV_P            R0, 2, R1, R0, R0   # 0x209e
        MOV_P            R0, 1, R1, R0, R0   # 0x20a2
        MOV_P            R0, 0, R1, R0, R0   # 0x20a6
        LD_LOCAL         R1, 40   # 0x20aa
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x20ae
        LD_PRED_LOCAL    2, 192   # 0x20b2
        PXOR             P0, 0, 1   # 0x20b6
        MOVI             R1, 5   # 0x20b8
        C_MOV            R2, R5   # 0x20bc
        LD_LOCAL         R5, 48   # 0x20be
        BRA_PRED         0, L20cc   # 0x20c2
L20c6:  ST_LOCAL         R0, 40   # 0x20c6
        C_MOV            R5, R1   # 0x20ca
L20cc:  MOVI             R0, 2   # 0x20cc
        SETP_LT_NP       P0, R0, R0, R5   # 0x20d0
        LD_LOCAL         R12, 72   # 0x20d4
        LD_LOCAL         R13, 76   # 0x20d8
        LD_LOCAL         R14, 92   # 0x20dc
        LD_LOCAL         R3, 96   # 0x20e0
        LD_LOCAL         R8, 80   # 0x20e4
        LD_LOCAL         R9, 84   # 0x20e8
        LD_LOCAL         R4, 24   # 0x20ec
        BRA_PRED         0, L2116   # 0x20f0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x20f4
        BRA_PRED         0, L214c   # 0x20f8
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x20fc
        BRA_PRED         0, L2186   # 0x2100
        C_MOV            R7, R5   # 0x2104
        SETP_EQ_NPI      P0, R0, R5, 2   # 0x2106
        BRA_PRED         4, L21a8   # 0x210a
        MOVI48           R12, 1065353216   # 0x210e
        C_BRA            L216e   # 0x2114
L2116:  SETP_EQ_NPI      P0, R0, R5, 3   # 0x2116
        BRA_PRED         0, L2166   # 0x211a
        SETP_EQ_NPI      P0, R0, R5, 4   # 0x211e
        BRA_PRED         0, L2f40   # 0x2122
        C_MOV            R7, R5   # 0x2126
        SETP_EQ_NPI      P0, R0, R5, 5   # 0x2128
        BRA_PRED         4, L21a8   # 0x212c
        MOVI48           R13, 3212836864   # 0x2130
        MOVI             R3, 0   # 0x2136
        MOVI             R8, 0   # 0x213a
        MOVI             R9, 0   # 0x213e
        MOVI             R14, 0   # 0x2142
        MOVI             R12, 0   # 0x2146
        C_BRA            L21a8   # 0x214a
L214c:  C_MOV            R7, R5   # 0x214c
        MOVI             R12, 0   # 0x214e
        MOVI48           R14, 1065353216   # 0x2152
        MOVI48           R8, 1048576000   # 0x2158
        MOVI48           R3, 1061158912   # 0x215e
        C_BRA            L219e   # 0x2164
L2166:  C_MOV            R7, R5   # 0x2166
        MOVI48           R12, 3212836864   # 0x2168
L216e:  MOVI             R14, 0   # 0x216e
        MOVI48           R3, 1061158912   # 0x2172
        MOVI48           R8, 1061158912   # 0x2178
        MOVI48           R9, 1061158912   # 0x217e
        C_BRA            L21a4   # 0x2184
L2186:  C_MOV            R7, R5   # 0x2186
        MOVI             R12, 0   # 0x2188
        MOVI48           R14, 3212836864   # 0x218c
        MOVI48           R8, 1061158912   # 0x2192
        MOVI48           R3, 1048576000   # 0x2198
L219e:  MOVI48           R9, 1048576000   # 0x219e
L21a4:  MOVI             R13, 0   # 0x21a4
L21a8:  LD_LOCAL         R0, 12   # 0x21a8
        LD_LOCAL         R5, 40   # 0x21ac
        FFMA_F0          R10, R2, R5, R0   # 0x21b0
        LD_LOCAL         R0, 16   # 0x21b4
        LD_LOCAL         R1, 36   # 0x21b8
        FFMA_F0          R6, R1, R5, R0   # 0x21bc
        LD_LOCAL         R0, 20   # 0x21c0
        FFMA_F0          R2, R4, R5, R0   # 0x21c4
        MOVI48           R0, 4294967295   # 0x21c8
        SETP_LT_NP       P0, R0, R0, R7   # 0x21ce
        ST_LOCAL         R2, 56   # 0x21d2
        ST_LOCAL         R6, 64   # 0x21d6
        ST_LOCAL         R10, 48   # 0x21da
        BRA_PRED         4, L2204   # 0x21de
        MOVI             R0, 0   # 0x21e2
        ST_LOCAL         R0, 52   # 0x21e6
        MOVI             R6, 0   # 0x21ea
        MOVI             R5, 0   # 0x21ee
        MOVI             R1, 0   # 0x21f2
        MOVI48           R10, 8388608   # 0x21f6
        MOVI             R7, 0   # 0x21fc
        BRA              L24e2   # 0x2200
L2204:  MOVI             R0, 2   # 0x2204
        LD_GLOBAL        R0, R0, 28   # 0x2208
        LD_LOCAL         R1, 44   # 0x220c
        ST_LOCAL         R1, 44   # 0x2210
        MULI             R4, R1, 40   # 0x2214
        LD_GLOBAL_IDX    R1, R0, R4, 0, 8   # 0x2218
        FSUB             R3, R10, R1, R0   # 0x221c
        ST_LOCAL         R3, 76   # 0x2220
        LD_GLOBAL_IDX    R1, R0, R4, 0, 4   # 0x2224
        FSUB             R5, R6, R1, R0   # 0x2228
        ST_LOCAL         R5, 72   # 0x222c
        LD_GLOBAL_IDX    R1, R0, R4, 0, 0   # 0x2230
        FSUB             R1, R2, R1, R0   # 0x2234
        ST_LOCAL         R1, 40   # 0x2238
        FMUL             R2, R1, R1, R0   # 0x223c
        FFMA_ACC_F0      R2, R5, R5   # 0x2240
        FFMA_F0          R6, R3, R3, R2   # 0x2242
        MOVI48           R12, 1266679808   # 0x2246
        FMUL             R2, R6, R12, R0   # 0x224c
        MOVI48           R10, 8388608   # 0x2250
        SETP_LT_U_NP     P0, R0, R6, R10   # 0x2256
        C_MOV            R3, R6   # 0x225a
        MOV_P            R3, 0, R2, R0, R0   # 0x225c
        MOVI             R2, 0   # 0x2260
        MOV_P            R2, 0, R11, R0, R0   # 0x2264
        SHRI             R5, R3, 23   # 0x2268
        SUB              R2, R5, R2, R0   # 0x226c
        MOVI48           R11, 8388607   # 0x2270
        C_AND            R3, R11   # 0x2276
        ADDI             R2, R2, -127   # 0x2278
        ANDI             R5, R2, 1   # 0x227c
        SHLI             R5, R5, 23   # 0x2280
        C_OR             R3, R5   # 0x2284
        MOVI48           R1, 1065353216   # 0x2286
        C_ADD            R3, R1   # 0x228c
        RSQRT_F32        R5, R3, R0, R0   # 0x228e
        FMUL             R7, R3, R5, R0   # 0x2292
        MOVI48           R14, 1056964608   # 0x2296
        C_FMUL           R5, R14   # 0x229c
        FNEG_F0          R8, R7, R0, R0   # 0x229e
        FFMA_F0          R8, R8, R5, R14   # 0x22a2
        FFMA_ACC_F0      R7, R7, R8   # 0x22a6
        FNEG_F0          R9, R7, R0, R0   # 0x22a8
        FFMA_ACC_F0      R3, R9, R7   # 0x22ac
        FFMA_ACC_F0      R5, R5, R8   # 0x22ae
        FFMA_F0          R3, R3, R5, R7   # 0x22b0
        ANDI             R2, R2, 1022   # 0x22b4
        SHLI             R2, R2, 22   # 0x22b8
        ADD              R5, R3, R2, R0   # 0x22bc
        MOVI48           R8, 2139095040   # 0x22c0
        SETP_EQ_NP       P0, R0, R6, R8   # 0x22c6
        MOV_P            R5, 0, R6, R0, R0   # 0x22ca
        MOVI48           R7, 2147483647   # 0x22ce
        AND              R2, R6, R7, R0   # 0x22d4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x22d8
        MOV_P            R5, 0, R6, R0, R0   # 0x22dc
        SETP_LT_NPI      P0, R0, R6, 0   # 0x22e0
        C_MOV            R3, R5   # 0x22e4
        MOV_P            R3, 0, R7, R0, R0   # 0x22e6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x22ea
        MOV_P            R5, 0, R3, R0, R0   # 0x22ee
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x22f2
        MOV_P            R5, 0, R7, R0, R0   # 0x22f6
        C_AND            R7, R5   # 0x22fa
        FMUL             R2, R7, R12, R0   # 0x22fc
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x2300
        C_MOV            R9, R7   # 0x2304
        MOV_P            R9, 1, R2, R0, R0   # 0x2306
        AND              R2, R9, R11, R0   # 0x230a
        C_OR             R2, R1   # 0x230e
        RCP_F32          R3, R2, R0, R0   # 0x2310
        FNEG_F0          R6, R2, R0, R0   # 0x2314
        FFMA_F0          R8, R6, R3, R1   # 0x2318
        FFMA_ACC_F0      R3, R3, R8   # 0x231c
        FFMA_F0          R8, R6, R3, R1   # 0x231e
        FFMA_ACC_F0      R3, R3, R8   # 0x2322
        FFMA_F0          R8, R6, R3, R1   # 0x2324
        FFMA_ACC_F0      R3, R8, R3   # 0x2328
        ADDI             R8, R3, -1   # 0x232a
        FSUB             R10, R3, R8, R0   # 0x232e
        C_FMUL           R10, R14   # 0x2332
        MOVI             R13, 24   # 0x2334
        FFMA_F0          R11, R6, R3, R1   # 0x2338
        FFMA_F0          R2, R2, R10, R11   # 0x233c
        ANDI             R10, R3, 1   # 0x2340
        SETP_NE_NPI      P0, R0, R10, 0   # 0x2344
        C_MOV            R10, R3   # 0x2348
        MOV_P            R10, 0, R8, R0, R0   # 0x234a
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x234e
        C_MOV            R12, R3   # 0x2352
        MOV_P            R12, 2, R10, R0, R0   # 0x2354
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2358
        MOV_P            R12, 2, R8, R0, R0   # 0x235c
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x2360
        C_MOV            R2, R3   # 0x2364
        MOV_P            R2, 2, R12, R0, R0   # 0x2366
        ADDI             R8, R3, 1   # 0x236a
        FSUB             R3, R8, R3, R0   # 0x236e
        C_FMUL           R3, R14   # 0x2372
        MOVI48           R14, 4294967169   # 0x2374
        C_MOV            R10, R2   # 0x237a
        MOV_P            R10, 0, R8, R0, R0   # 0x237c
        FFMA_F0          R3, R6, R3, R11   # 0x2380
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x2384
        C_MOV            R12, R2   # 0x2388
        MOV_P            R12, 0, R10, R0, R0   # 0x238a
        MOVI             R10, 0   # 0x238e
        SETP_LT_F_NP     P0, R0, R10, R3   # 0x2392
        MOV_P            R12, 0, R8, R0, R0   # 0x2396
        MOVI             R3, 0   # 0x239a
        SETP_LT_F_NP     P0, R0, R3, R11   # 0x239e
        MOV_P            R2, 0, R12, R0, R0   # 0x23a2
        SHRI             R3, R9, 23   # 0x23a6
        MOVI             R8, 0   # 0x23aa
        MOV_P            R8, 1, R13, R0, R0   # 0x23ae
        SUB              R3, R8, R3, R0   # 0x23b2
        SHRI             R8, R2, 23   # 0x23b6
        C_ADD            R8, R3   # 0x23ba
        MOVI48           R3, 4294967170   # 0x23bc
        C_SUB            R3, R8   # 0x23c2
        SETP_LT_NP       P0, R0, R13, R3   # 0x23c4
        ST_PRED_LOCAL    1, 32   # 0x23c8
        MOV_P            R3, 0, R13, R0, R0   # 0x23cc
        FFMA_F0          R9, R6, R2, R1   # 0x23d0
        MOVI48           R6, 8388607   # 0x23d4
        C_AND            R2, R6   # 0x23da
        ADDI             R6, R3, -1   # 0x23dc
        MOVI             R11, 1   # 0x23e0
        SHL              R10, R11, R6, R0   # 0x23e4
        C_SHL            R11, R3   # 0x23e8
        MOVI48           R6, 8388608   # 0x23ea
        OR               R12, R2, R6, R0   # 0x23f0
        SHR              R6, R12, R3, R0   # 0x23f4
        ADDI             R3, R11, -1   # 0x23f8
        C_AND            R3, R12   # 0x23fc
        SETP_LT_U_NP     P0, R0, R10, R3   # 0x23fe
        ST_PRED_LOCAL    1, 200   # 0x2402
        SETP_EQ_NP       P0, R0, R3, R10   # 0x2406
        ST_PRED_LOCAL    1, 204   # 0x240a
        MOVI48           R10, 8388608   # 0x240e
        SHLI             R3, R8, 23   # 0x2414
        C_OR             R2, R3   # 0x2418
        ANDI             R3, R6, 1   # 0x241a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x241e
        MOVI             R3, 0   # 0x2422
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x2426
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x242a
        PAND             P0, 2, 0   # 0x242e
        POR              P0, 1, 0   # 0x2430
        LD_PRED_LOCAL    2, 192   # 0x2432
        LD_PRED_LOCAL    4, 196   # 0x2436
        PAND             P0, 2, 0   # 0x243a
        C_ADD            R2, R1   # 0x243c
        LD_PRED_LOCAL    4, 192   # 0x243e
        POR              P0, 2, 0   # 0x2442
        ADDI_P           R6, 0, R6, 1   # 0x2444
        MOVI             R1, 0   # 0x2448
        LD_PRED_LOCAL    1, 32   # 0x244c
        MOV_P            R6, 0, R1, R0, R0   # 0x2450
        SETP_LT_NP       P0, R0, R14, R8   # 0x2454
        LD_LOCAL         R13, 76   # 0x2458
        LD_LOCAL         R12, 72   # 0x245c
        MOV_P            R6, 0, R2, R0, R0   # 0x2460
        MOVI             R1, 127   # 0x2464
        SETP_LT_NP       P0, R0, R1, R8   # 0x2468
        MOVI48           R3, 2139095040   # 0x246c
        MOV_P            R6, 0, R3, R0, R0   # 0x2472
        SETP_EQ_NP       P0, R0, R7, R3   # 0x2476
        MOVI             R1, 0   # 0x247a
        MOV_P            R6, 0, R1, R0, R0   # 0x247e
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2482
        MOV_P            R6, 0, R3, R0, R0   # 0x2486
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x248a
        MOVI             R7, 0   # 0x248e
        MOVI48           R1, 2147483648   # 0x2492
        AND              R2, R5, R1, R0   # 0x2498
        OR               R14, R6, R2, R0   # 0x249c
        MOVI48           R1, 2147483647   # 0x24a0
        MOV_P            R14, 0, R1, R0, R0   # 0x24a6
        LD_LOCAL         R1, 44   # 0x24aa
        C_SHLI           R1, 2   # 0x24ae
        ADDI             R2, R1, 2560   # 0x24b0
        LD_GLOBAL_IDX    R1, R0, R4, 0, 36   # 0x24b4
        LD_GLOBAL_IDX    R5, R0, R4, 0, 32   # 0x24b8
        LD_GLOBAL_IDX    R6, R0, R4, 0, 28   # 0x24bc
        LD_GLOBAL_IDX    R9, R0, R4, 0, 24   # 0x24c0
        LD_GLOBAL_IDX    R8, R0, R4, 0, 20   # 0x24c4
        LD_GLOBAL_IDX    R3, R0, R4, 0, 16   # 0x24c8
        LD_LOCAL         R4, 24   # 0x24cc
        LD_GLOBAL_IDX    R0, R0, R2, 0, 0   # 0x24d0
        ST_LOCAL         R0, 52   # 0x24d4
        C_FMUL           R13, R14   # 0x24d8
        C_FMUL           R12, R14   # 0x24da
        LD_LOCAL         R0, 40   # 0x24dc
        C_FMUL           R14, R0   # 0x24e0
L24e2:  LD_LOCAL         R0, 132   # 0x24e2
        C_FMUL           R5, R0   # 0x24e6
        ST_LOCAL         R5, 40   # 0x24e8
        LD_LOCAL         R0, 136   # 0x24ec
        FMUL             R0, R0, R6, R0   # 0x24f0
        ST_LOCAL         R0, 44   # 0x24f4
        LD_LOCAL         R0, 128   # 0x24f8
        C_FMUL           R1, R0   # 0x24fc
        SETP_LT_F_NP     P0, R0, R7, R6   # 0x24fe
        MOVI             R11, 2   # 0x2502
        ST_LOCAL         R12, 72   # 0x2506
        ST_LOCAL         R13, 76   # 0x250a
        ST_LOCAL         R14, 92   # 0x250e
        BRA_PRED         4, L2536   # 0x2512
        ST_LOCAL         R3, 96   # 0x2516
        MOVI48           R14, 2147483647   # 0x251a
        MOVI48           R5, 1065353216   # 0x2520
        LD_LOCAL         R2, 116   # 0x2526
        LD_LOCAL         R3, 120   # 0x252a
        LD_LOCAL         R4, 124   # 0x252e
        BRA              L39f6   # 0x2532
L2536:  ST_LOCAL         R1, 108   # 0x2536
        FMUL             R0, R4, R14, R0   # 0x253a
        LD_LOCAL         R1, 36   # 0x253e
        FFMA_ACC_F0      R0, R12, R1   # 0x2542
        LD_LOCAL         R6, 28   # 0x2544
        FFMA_F0          R1, R13, R6, R0   # 0x2548
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x254c
        FNEG_F0          R0, R13, R0, R0   # 0x2550
        MOV_P            R0, 0, R13, R0, R0   # 0x2554
        ST_LOCAL         R0, 100   # 0x2558
        FNEG_F0          R5, R12, R0, R0   # 0x255c
        MOV_P            R5, 0, R12, R0, R0   # 0x2560
        FNEG_F0          R0, R14, R0, R0   # 0x2564
        MOV_P            R0, 0, R14, R0, R0   # 0x2568
        ST_LOCAL         R0, 68   # 0x256c
        LD_LOCAL         R0, 88   # 0x2570
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x2574
        BRA_PRED         0, L27d2   # 0x2578
        ST_LOCAL         R5, 104   # 0x257c
        SETP_LT_F_NP     P0, R0, R9, R8   # 0x2580
        C_MOV            R0, R9   # 0x2584
        MOV_P            R0, 0, R8, R0, R0   # 0x2586
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x258a
        C_MOV            R2, R0   # 0x258e
        MOV_P            R2, 0, R3, R0, R0   # 0x2590
        C_MOV            R5, R3   # 0x2594
        SETP_LT_F_NP     P0, R0, R8, R5   # 0x2596
        MOV_P            R0, 0, R2, R0, R0   # 0x259a
        LD_LOCAL         R3, 140   # 0x259e
        SHLI             R2, R3, 13   # 0x25a2
        C_XOR            R2, R3   # 0x25a6
        SHRI             R3, R2, 17   # 0x25a8
        C_XOR            R2, R3   # 0x25ac
        SHLI             R3, R2, 5   # 0x25ae
        C_XOR            R2, R3   # 0x25b2
        ST_LOCAL         R2, 140   # 0x25b4
        SHRI             R2, R2, 8   # 0x25b8
        CVT_F32_U32      R4, R2, R0, R0   # 0x25bc
        MOVI48           R2, 864026624   # 0x25c0
        C_FMUL           R4, R2   # 0x25c6
        SETP_LE_F_NP     P0, R0, R0, R4   # 0x25c8
        BRA_PRED         0, L27b4   # 0x25cc
        FABS_F0          R2, R0, R0, R0   # 0x25d0
        MOVI48           R3, 1266679808   # 0x25d4
        C_FMUL           R2, R3   # 0x25da
        MOVI48           R3, 2147483647   # 0x25dc
        ST_LOCAL         R9, 84   # 0x25e2
        AND              R9, R0, R3, R0   # 0x25e6
        SETP_LT_U_NP     P1, R0, R9, R10   # 0x25ea
        C_MOV            R11, R9   # 0x25ee
        MOV_P            R11, 1, R2, R0, R0   # 0x25f0
        MOVI48           R2, 8388607   # 0x25f4
        C_AND            R2, R11   # 0x25fa
        MOVI48           R10, 1065353216   # 0x25fc
        C_OR             R2, R10   # 0x2602
        RCP_F32          R3, R2, R0, R0   # 0x2604
        FNEG_F0          R6, R2, R0, R0   # 0x2608
        ST_LOCAL         R8, 80   # 0x260c
        FFMA_F0          R8, R6, R3, R10   # 0x2610
        FFMA_ACC_F0      R3, R3, R8   # 0x2614
        FFMA_F0          R8, R6, R3, R10   # 0x2616
        FFMA_ACC_F0      R3, R3, R8   # 0x261a
        FFMA_F0          R8, R6, R3, R10   # 0x261c
        FFMA_ACC_F0      R3, R8, R3   # 0x2620
        ADDI             R8, R3, -1   # 0x2622
        FSUB             R10, R3, R8, R0   # 0x2626
        MOVI48           R14, 1056964608   # 0x262a
        C_FMUL           R10, R14   # 0x2630
        MOVI48           R12, 1065353216   # 0x2632
        FFMA_ACC_F0      R12, R6, R3   # 0x2638
        FFMA_F0          R2, R2, R10, R12   # 0x263a
        ANDI             R10, R3, 1   # 0x263e
        SETP_NE_NPI      P0, R0, R10, 0   # 0x2642
        C_MOV            R10, R3   # 0x2646
        MOV_P            R10, 0, R8, R0, R0   # 0x2648
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x264c
        C_MOV            R13, R3   # 0x2650
        MOV_P            R13, 2, R10, R0, R0   # 0x2652
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2656
        MOV_P            R13, 2, R8, R0, R0   # 0x265a
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x265e
        C_MOV            R2, R3   # 0x2662
        MOV_P            R2, 2, R13, R0, R0   # 0x2664
        ADDI             R8, R3, 1   # 0x2668
        FSUB             R3, R8, R3, R0   # 0x266c
        C_FMUL           R3, R14   # 0x2670
        C_MOV            R10, R2   # 0x2672
        MOV_P            R10, 0, R8, R0, R0   # 0x2674
        FFMA_F0          R3, R6, R3, R12   # 0x2678
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x267c
        C_MOV            R13, R2   # 0x2680
        MOV_P            R13, 0, R10, R0, R0   # 0x2682
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x2686
        MOV_P            R13, 0, R8, R0, R0   # 0x268a
        SETP_LT_F_NP     P0, R0, R7, R12   # 0x268e
        MOV_P            R2, 0, R13, R0, R0   # 0x2692
        SHRI             R3, R11, 23   # 0x2696
        MOVI             R11, 0   # 0x269a
        MOVI             R8, 0   # 0x269e
        MOVI             R12, 24   # 0x26a2
        MOV_P            R8, 1, R12, R0, R0   # 0x26a6
        SUB              R3, R8, R3, R0   # 0x26aa
        SHRI             R8, R2, 23   # 0x26ae
        C_ADD            R8, R3   # 0x26b2
        MOVI48           R3, 4294967170   # 0x26b4
        C_SUB            R3, R8   # 0x26ba
        SETP_LT_NP       P0, R0, R12, R3   # 0x26bc
        ST_PRED_LOCAL    1, 32   # 0x26c0
        MOV_P            R3, 0, R12, R0, R0   # 0x26c4
        MOVI48           R10, 1065353216   # 0x26c8
        FFMA_ACC_F0      R10, R6, R2   # 0x26ce
        MOVI48           R6, 8388607   # 0x26d0
        C_AND            R2, R6   # 0x26d6
        ADDI             R6, R3, -1   # 0x26d8
        MOVI             R13, 1   # 0x26dc
        SHL              R12, R13, R6, R0   # 0x26e0
        C_SHL            R13, R3   # 0x26e4
        MOVI48           R6, 8388608   # 0x26e6
        OR               R14, R2, R6, R0   # 0x26ec
        SHR              R6, R14, R3, R0   # 0x26f0
        ADDI             R3, R13, -1   # 0x26f4
        C_AND            R3, R14   # 0x26f8
        MOVI48           R14, 4294967169   # 0x26fa
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x2700
        ST_PRED_LOCAL    1, 200   # 0x2704
        SETP_EQ_NP       P0, R0, R3, R12   # 0x2708
        ST_PRED_LOCAL    1, 204   # 0x270c
        SHLI             R3, R8, 23   # 0x2710
        C_OR             R2, R3   # 0x2714
        ANDI             R3, R6, 1   # 0x2716
        SETP_NE_NPI      P0, R0, R3, 0   # 0x271a
        SETP_LT_F_NP     P1, R0, R7, R10   # 0x271e
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x2722
        MOVI48           R10, 8388608   # 0x2726
        PAND             P0, 2, 0   # 0x272c
        POR              P0, 1, 0   # 0x272e
        LD_PRED_LOCAL    2, 192   # 0x2730
        LD_PRED_LOCAL    4, 196   # 0x2734
        PAND             P0, 2, 0   # 0x2738
        MOVI48           R3, 1065353216   # 0x273a
        C_ADD            R2, R3   # 0x2740
        LD_PRED_LOCAL    4, 192   # 0x2742
        POR              P0, 2, 0   # 0x2746
        ADDI_P           R6, 0, R6, 1   # 0x2748
        LD_PRED_LOCAL    1, 32   # 0x274c
        MOV_P            R6, 0, R11, R0, R0   # 0x2750
        SETP_LT_NP       P0, R0, R14, R8   # 0x2754
        LD_LOCAL         R14, 92   # 0x2758
        LD_LOCAL         R13, 76   # 0x275c
        LD_LOCAL         R12, 72   # 0x2760
        MOV_P            R6, 0, R2, R0, R0   # 0x2764
        MOVI             R2, 127   # 0x2768
        SETP_LT_NP       P0, R0, R2, R8   # 0x276c
        LD_LOCAL         R8, 80   # 0x2770
        MOVI48           R3, 2139095040   # 0x2774
        MOV_P            R6, 0, R3, R0, R0   # 0x277a
        SETP_EQ_NP       P0, R0, R9, R3   # 0x277e
        MOV_P            R6, 0, R11, R0, R0   # 0x2782
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2786
        MOV_P            R6, 0, R3, R0, R0   # 0x278a
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x278e
        LD_LOCAL         R9, 84   # 0x2792
        MOVI48           R2, 2147483648   # 0x2796
        C_AND            R2, R0   # 0x279c
        C_OR             R2, R6   # 0x279e
        LD_LOCAL         R6, 28   # 0x27a0
        MOVI48           R3, 2147483647   # 0x27a4
        MOV_P            R2, 0, R3, R0, R0   # 0x27aa
        C_FMUL           R5, R2   # 0x27ae
        C_FMUL           R8, R2   # 0x27b0
        C_FMUL           R9, R2   # 0x27b2
L27b4:  C_MOV            R3, R5   # 0x27b4
        LD_LOCAL         R2, 48   # 0x27b6
        SETP_LE_F_NP     P0, R0, R0, R4   # 0x27ba
        LD_LOCAL         R4, 24   # 0x27be
        LD_LOCAL         R5, 104   # 0x27c2
        BRA_PRED         4, L27d6   # 0x27c6
        ST_LOCAL         R3, 96   # 0x27ca
        BRA              L2fb2   # 0x27ce
L27d2:  LD_LOCAL         R2, 48   # 0x27d2
L27d6:  LD_LOCAL         R0, 128   # 0x27d6
        C_FMUL           R0, R9   # 0x27da
        ST_LOCAL         R0, 128   # 0x27dc
        LD_LOCAL         R0, 132   # 0x27e0
        C_FMUL           R0, R8   # 0x27e4
        ST_LOCAL         R0, 132   # 0x27e6
        LD_LOCAL         R0, 136   # 0x27ea
        C_FMUL           R0, R3   # 0x27ee
        ST_LOCAL         R0, 136   # 0x27f0
        LD_LOCAL         R11, 52   # 0x27f4
        SETP_EQ_NPI      P0, R0, R11, 1   # 0x27f8
        ST_LOCAL         R3, 96   # 0x27fc
        BRA_PRED         0, L2f66   # 0x2800
        SETP_NE_NPI      P0, R0, R11, 0   # 0x2804
        BRA_PRED         0, L2fd2   # 0x2808
        ST_LOCAL         R5, 104   # 0x280c
        ST_LOCAL         R9, 84   # 0x2810
        ST_LOCAL         R8, 80   # 0x2814
        MOVI48           R4, 1065353216   # 0x2818
        MOVI48           R5, 864026624   # 0x281e
        MOVI48           R6, 3212836864   # 0x2824
        LD_LOCAL         R8, 140   # 0x282a
L282e:  SHLI             R0, R8, 13   # 0x282e
        C_XOR            R0, R8   # 0x2832
        SHRI             R1, R0, 17   # 0x2834
        C_XOR            R0, R1   # 0x2838
        SHLI             R1, R0, 5   # 0x283a
        C_XOR            R0, R1   # 0x283e
        SHLI             R1, R0, 13   # 0x2840
        C_XOR            R1, R0   # 0x2844
        SHRI             R2, R1, 17   # 0x2846
        C_XOR            R1, R2   # 0x284a
        SHLI             R2, R1, 5   # 0x284c
        XOR              R8, R2, R1, R0   # 0x2850
        C_SHRI           R0, 8   # 0x2854
        SHRI             R1, R8, 8   # 0x2856
        CVT_F32_U32      R1, R1, R0, R0   # 0x285a
        CVT_F32_U32      R2, R0, R0, R0   # 0x285e
        C_FMUL           R1, R5   # 0x2862
        C_FMUL           R2, R5   # 0x2864
        C_FADD           R1, R1   # 0x2866
        C_FADD           R2, R2   # 0x2868
        C_FADD           R1, R6   # 0x286a
        C_FADD           R2, R6   # 0x286c
        FMUL             R0, R1, R1, R0   # 0x286e
        FFMA_ACC_F0      R0, R2, R2   # 0x2872
        SETP_LE_F_NP     P0, R0, R4, R0   # 0x2874
        BRA_PRED         0, L282e   # 0x2878
        ST_LOCAL         R8, 140   # 0x287c
        FSUB             R8, R4, R0, R0   # 0x2880
        MOVI48           R12, 1266679808   # 0x2884
        FMUL             R0, R8, R12, R0   # 0x288a
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x288e
        C_MOV            R3, R8   # 0x2892
        MOV_P            R3, 0, R0, R0, R0   # 0x2894
        MOVI             R0, 0   # 0x2898
        MOVI             R13, 24   # 0x289c
        MOV_P            R0, 0, R13, R0, R0   # 0x28a0
        SHRI             R4, R3, 23   # 0x28a4
        SUB              R0, R4, R0, R0   # 0x28a8
        MOVI48           R4, 8388607   # 0x28ac
        C_AND            R3, R4   # 0x28b2
        ADDI             R5, R0, -127   # 0x28b4
        ANDI             R0, R5, 1   # 0x28b8
        SHLI             R0, R0, 23   # 0x28bc
        C_OR             R0, R3   # 0x28c0
        MOVI48           R3, 1065353216   # 0x28c2
        C_ADD            R0, R3   # 0x28c8
        RSQRT_F32        R3, R0, R0, R0   # 0x28ca
        FMUL             R4, R0, R3, R0   # 0x28ce
        MOVI48           R9, 1056964608   # 0x28d2
        C_FMUL           R3, R9   # 0x28d8
        FNEG_F0          R6, R4, R0, R0   # 0x28da
        FFMA_F0          R6, R6, R3, R9   # 0x28de
        FFMA_ACC_F0      R4, R4, R6   # 0x28e2
        FNEG_F0          R9, R4, R0, R0   # 0x28e4
        FFMA_ACC_F0      R0, R9, R4   # 0x28e8
        FFMA_ACC_F0      R3, R3, R6   # 0x28ea
        FFMA_F0          R6, R0, R3, R4   # 0x28ec
        FABS_F0          R0, R14, R0, R0   # 0x28f0
        MOVI48           R3, 1036831949   # 0x28f4
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x28fa
        MOVI48           R3, 1065353216   # 0x28fe
        MOV_P            R3, 0, R7, R0, R0   # 0x2904
        MOVI             R4, 0   # 0x2908
        MOVI48           R0, 1065353216   # 0x290c
        MOV_P            R4, 0, R0, R0, R0   # 0x2912
        LD_LOCAL         R11, 68   # 0x2916
        FMUL             R0, R4, R11, R0   # 0x291a
        LD_LOCAL         R10, 104   # 0x291e
        FMUL             R9, R3, R10, R0   # 0x2922
        FSUB             R14, R9, R0, R0   # 0x2926
        ST_LOCAL         R14, 20   # 0x292a
        LD_LOCAL         R0, 100   # 0x292e
        C_FMUL           R3, R0   # 0x2932
        FMUL             R9, R11, R7, R0   # 0x2934
        FSUB             R3, R9, R3, R0   # 0x2938
        ST_LOCAL         R3, 16   # 0x293c
        C_FMUL           R4, R0   # 0x2940
        FMUL             R9, R10, R7, R0   # 0x2942
        FSUB             R0, R4, R9, R0   # 0x2946
        ST_LOCAL         R0, 12   # 0x294a
        FMUL             R9, R0, R0, R0   # 0x294e
        FFMA_ACC_F0      R9, R3, R3   # 0x2952
        FFMA_ACC_F0      R9, R14, R14   # 0x2954
        FMUL             R10, R9, R12, R0   # 0x2956
        MOVI48           R0, 1266679808   # 0x295a
        MOVI48           R4, 8388608   # 0x2960
        SETP_LT_U_NP     P0, R0, R9, R4   # 0x2966
        C_MOV            R12, R9   # 0x296a
        MOV_P            R12, 0, R10, R0, R0   # 0x296c
        MOVI             R10, 0   # 0x2970
        MOV_P            R10, 0, R13, R0, R0   # 0x2974
        SHRI             R13, R12, 23   # 0x2978
        SUB              R10, R13, R10, R0   # 0x297c
        MOVI48           R3, 8388607   # 0x2980
        C_AND            R12, R3   # 0x2986
        ADDI             R10, R10, -127   # 0x2988
        ANDI             R13, R10, 1   # 0x298c
        SHLI             R13, R13, 23   # 0x2990
        C_OR             R12, R13   # 0x2994
        MOVI48           R4, 1065353216   # 0x2996
        C_ADD            R12, R4   # 0x299c
        RSQRT_F32        R13, R12, R0, R0   # 0x299e
        FMUL             R14, R12, R13, R0   # 0x29a2
        MOVI48           R3, 1056964608   # 0x29a6
        C_FMUL           R13, R3   # 0x29ac
        FNEG_F0          R4, R14, R0, R0   # 0x29ae
        FFMA_F0          R4, R4, R13, R3   # 0x29b2
        MOVI48           R11, 1056964608   # 0x29b6
        FFMA_ACC_F0      R14, R14, R4   # 0x29bc
        FNEG_F0          R7, R14, R0, R0   # 0x29be
        FFMA_F0          R7, R7, R14, R12   # 0x29c2
        FFMA_F0          R4, R13, R4, R13   # 0x29c6
        FFMA_F0          R4, R7, R4, R14   # 0x29ca
        ANDI             R5, R5, 1022   # 0x29ce
        SHLI             R5, R5, 22   # 0x29d2
        C_ADD            R5, R6   # 0x29d6
        MOVI48           R12, 2139095040   # 0x29d8
        SETP_EQ_NP       P0, R0, R8, R12   # 0x29de
        MOV_P            R5, 0, R8, R0, R0   # 0x29e2
        MOVI48           R6, 2147483647   # 0x29e6
        AND              R3, R8, R6, R0   # 0x29ec
        ST_LOCAL         R3, 24   # 0x29f0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x29f4
        MOV_P            R5, 0, R8, R0, R0   # 0x29f8
        SETP_LT_NPI      P0, R0, R8, 0   # 0x29fc
        C_MOV            R7, R5   # 0x2a00
        MOV_P            R7, 0, R6, R0, R0   # 0x2a02
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2a06
        MOV_P            R5, 0, R7, R0, R0   # 0x2a0a
        ANDI             R7, R10, 1022   # 0x2a0e
        SHLI             R7, R7, 22   # 0x2a12
        ADD              R8, R4, R7, R0   # 0x2a16
        SETP_EQ_NP       P0, R0, R9, R12   # 0x2a1a
        MOV_P            R8, 0, R9, R0, R0   # 0x2a1e
        AND              R4, R9, R6, R0   # 0x2a22
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x2a26
        MOV_P            R8, 0, R9, R0, R0   # 0x2a2a
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2a2e
        C_MOV            R7, R8   # 0x2a32
        MOV_P            R7, 0, R6, R0, R0   # 0x2a34
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2a38
        MOV_P            R8, 0, R7, R0, R0   # 0x2a3c
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x2a40
        MOV_P            R8, 0, R6, R0, R0   # 0x2a44
        AND              R9, R8, R6, R0   # 0x2a48
        FMUL             R4, R9, R0, R0   # 0x2a4c
        MOVI48           R0, 8388608   # 0x2a50
        SETP_LT_U_NP     P1, R0, R9, R0   # 0x2a56
        C_MOV            R12, R9   # 0x2a5a
        MOV_P            R12, 1, R4, R0, R0   # 0x2a5c
        MOVI48           R0, 8388607   # 0x2a60
        AND              R4, R12, R0, R0   # 0x2a66
        MOVI48           R0, 1065353216   # 0x2a6a
        C_OR             R4, R0   # 0x2a70
        RCP_F32          R7, R4, R0, R0   # 0x2a72
        FNEG_F0          R10, R4, R0, R0   # 0x2a76
        FFMA_F0          R13, R10, R7, R0   # 0x2a7a
        FFMA_ACC_F0      R7, R7, R13   # 0x2a7e
        FFMA_F0          R13, R10, R7, R0   # 0x2a80
        FFMA_ACC_F0      R7, R7, R13   # 0x2a84
        FFMA_F0          R13, R10, R7, R0   # 0x2a86
        FFMA_ACC_F0      R7, R13, R7   # 0x2a8a
        ADDI             R13, R7, -1   # 0x2a8c
        FSUB             R14, R7, R13, R0   # 0x2a90
        C_FMUL           R14, R11   # 0x2a94
        FFMA_ACC_F0      R0, R10, R7   # 0x2a96
        FFMA_F0          R4, R4, R14, R0   # 0x2a98
        ANDI             R14, R7, 1   # 0x2a9c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x2aa0
        C_MOV            R14, R7   # 0x2aa4
        MOV_P            R14, 0, R13, R0, R0   # 0x2aa6
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x2aaa
        C_MOV            R6, R7   # 0x2aae
        MOV_P            R6, 2, R14, R0, R0   # 0x2ab0
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x2ab4
        MOV_P            R6, 2, R13, R0, R0   # 0x2ab8
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x2abc
        C_MOV            R13, R7   # 0x2ac0
        MOV_P            R13, 2, R6, R0, R0   # 0x2ac2
        ADDI             R4, R7, 1   # 0x2ac6
        FSUB             R6, R4, R7, R0   # 0x2aca
        C_MOV            R7, R13   # 0x2ace
        MOV_P            R7, 0, R4, R0, R0   # 0x2ad0
        C_FMUL           R6, R11   # 0x2ad4
        FFMA_F0          R6, R10, R6, R0   # 0x2ad6
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x2ada
        C_MOV            R14, R13   # 0x2ade
        MOV_P            R14, 0, R7, R0, R0   # 0x2ae0
        MOVI             R7, 0   # 0x2ae4
        SETP_LT_F_NP     P0, R0, R7, R6   # 0x2ae8
        MOV_P            R14, 0, R4, R0, R0   # 0x2aec
        MOVI             R4, 0   # 0x2af0
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x2af4
        MOV_P            R13, 0, R14, R0, R0   # 0x2af8
        SHRI             R0, R12, 23   # 0x2afc
        MOVI             R6, 24   # 0x2b00
        MOV_P            R4, 1, R6, R0, R0   # 0x2b04
        SUB              R0, R4, R0, R0   # 0x2b08
        SHRI             R4, R13, 23   # 0x2b0c
        ADD              R12, R4, R0, R0   # 0x2b10
        MOVI48           R0, 4294967170   # 0x2b14
        C_SUB            R0, R12   # 0x2b1a
        SETP_LT_NP       P0, R0, R6, R0   # 0x2b1c
        ST_PRED_LOCAL    1, 32   # 0x2b20
        MOV_P            R0, 0, R6, R0, R0   # 0x2b24
        MOVI             R3, 1   # 0x2b28
        SHL              R4, R3, R0, R0   # 0x2b2c
        ADDI             R4, R4, -1   # 0x2b30
        MOVI48           R6, 1065353216   # 0x2b34
        FFMA_ACC_F0      R6, R10, R13   # 0x2b3a
        MOVI48           R7, 8388607   # 0x2b3c
        C_AND            R7, R13   # 0x2b42
        MOVI48           R10, 8388608   # 0x2b44
        C_OR             R10, R7   # 0x2b4a
        C_AND            R4, R10   # 0x2b4c
        C_SHR            R10, R0   # 0x2b4e
        ADDI             R0, R0, -1   # 0x2b50
        SHL              R0, R3, R0, R0   # 0x2b54
        SETP_LT_U_NP     P0, R0, R0, R4   # 0x2b58
        ST_PRED_LOCAL    1, 200   # 0x2b5c
        SETP_EQ_NP       P2, R0, R4, R0   # 0x2b60
        SHLI             R0, R12, 23   # 0x2b64
        C_OR             R0, R7   # 0x2b68
        ANDI             R4, R10, 1   # 0x2b6a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2b6e
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2b72
        PAND             P0, 1, 0   # 0x2b76
        MOVI             R4, 0   # 0x2b78
        SETP_LT_F_NP     P1, R0, R4, R6   # 0x2b7c
        POR              P0, 1, 0   # 0x2b80
        PAND             P0, 2, 0   # 0x2b82
        LD_PRED_LOCAL    2, 196   # 0x2b84
        POR              P0, 1, 0   # 0x2b88
        ADDI_P           R10, 0, R10, 1   # 0x2b8a
        MOVI             R3, 0   # 0x2b8e
        LD_PRED_LOCAL    1, 32   # 0x2b92
        MOV_P            R10, 0, R3, R0, R0   # 0x2b96
        MOVI48           R4, 1065353216   # 0x2b9a
        C_ADD            R0, R4   # 0x2ba0
        MOVI48           R4, 4294967169   # 0x2ba2
        SETP_LT_NP       P0, R0, R4, R12   # 0x2ba8
        MOV_P            R10, 0, R0, R0, R0   # 0x2bac
        MOVI             R0, 127   # 0x2bb0
        SETP_LT_NP       P0, R0, R0, R12   # 0x2bb4
        MOVI48           R4, 2139095040   # 0x2bb8
        MOV_P            R10, 0, R4, R0, R0   # 0x2bbe
        SETP_EQ_NP       P0, R0, R9, R4   # 0x2bc2
        MOV_P            R10, 0, R3, R0, R0   # 0x2bc6
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2bca
        MOV_P            R10, 0, R4, R0, R0   # 0x2bce
        MOVI48           R0, 2147483648   # 0x2bd2
        C_AND            R0, R8   # 0x2bd8
        C_OR             R0, R10   # 0x2bda
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x2bdc
        MOVI48           R14, 2147483647   # 0x2be0
        MOV_P            R0, 0, R14, R0, R0   # 0x2be6
        LD_LOCAL         R3, 20   # 0x2bea
        C_FMUL           R3, R0   # 0x2bee
        LD_LOCAL         R10, 16   # 0x2bf0
        C_FMUL           R10, R0   # 0x2bf4
        LD_LOCAL         R4, 12   # 0x2bf6
        C_FMUL           R0, R4   # 0x2bfa
        LD_LOCAL         R12, 104   # 0x2bfc
        FMUL             R4, R12, R0, R0   # 0x2c00
        LD_LOCAL         R7, 68   # 0x2c04
        FMUL             R6, R7, R10, R0   # 0x2c08
        FSUB             R4, R6, R4, R0   # 0x2c0c
        FMUL             R6, R7, R3, R0   # 0x2c10
        C_MOV            R9, R7   # 0x2c14
        LD_LOCAL         R11, 100   # 0x2c16
        FMUL             R7, R11, R0, R0   # 0x2c1a
        FSUB             R6, R7, R6, R0   # 0x2c1e
        FMUL             R7, R11, R10, R0   # 0x2c22
        FMUL             R8, R12, R3, R0   # 0x2c26
        C_MOV            R13, R12   # 0x2c2a
        FSUB             R7, R8, R7, R0   # 0x2c2c
        C_FMUL           R3, R2   # 0x2c30
        C_FMUL           R10, R2   # 0x2c32
        C_FMUL           R0, R2   # 0x2c34
        FFMA_ACC_F0      R0, R7, R1   # 0x2c36
        FFMA_F0          R2, R6, R1, R10   # 0x2c38
        FFMA_F0          R1, R4, R1, R3   # 0x2c3c
        MOVI48           R3, 953267991   # 0x2c40
        LD_LOCAL         R4, 48   # 0x2c46
        FFMA_ACC_F0      R4, R11, R3   # 0x2c4a
        ST_LOCAL         R4, 12   # 0x2c4c
        LD_LOCAL         R4, 64   # 0x2c50
        FFMA_ACC_F0      R4, R13, R3   # 0x2c54
        ST_LOCAL         R4, 16   # 0x2c56
        LD_LOCAL         R4, 56   # 0x2c5a
        FFMA_F0          R3, R9, R3, R4   # 0x2c5e
        ST_LOCAL         R3, 20   # 0x2c62
        LD_LOCAL         R3, 24   # 0x2c66
        MOVI48           R4, 2139095040   # 0x2c6a
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2c70
        MOV_P            R5, 0, R14, R0, R0   # 0x2c74
        FFMA_F0          R12, R11, R5, R1   # 0x2c78
        MOVI             R11, 0   # 0x2c7c
        FFMA_F0          R13, R13, R5, R2   # 0x2c80
        FFMA_ACC_F0      R0, R9, R5   # 0x2c84
        ST_LOCAL         R0, 24   # 0x2c86
        FMUL             R1, R0, R0, R0   # 0x2c8a
        FFMA_ACC_F0      R1, R13, R13   # 0x2c8e
        FFMA_F0          R4, R12, R12, R1   # 0x2c90
        MOVI48           R9, 1266679808   # 0x2c94
        FMUL             R1, R4, R9, R0   # 0x2c9a
        MOVI48           R2, 8388608   # 0x2c9e
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x2ca4
        C_MOV            R2, R4   # 0x2ca8
        MOV_P            R2, 0, R1, R0, R0   # 0x2caa
        MOVI             R1, 0   # 0x2cae
        MOVI             R0, 24   # 0x2cb2
        MOV_P            R1, 0, R0, R0, R0   # 0x2cb6
        SHRI             R3, R2, 23   # 0x2cba
        SUB              R1, R3, R1, R0   # 0x2cbe
        MOVI48           R8, 8388607   # 0x2cc2
        C_AND            R2, R8   # 0x2cc8
        ADDI             R1, R1, -127   # 0x2cca
        ANDI             R3, R1, 1   # 0x2cce
        SHLI             R3, R3, 23   # 0x2cd2
        C_OR             R2, R3   # 0x2cd6
        MOVI48           R3, 1065353216   # 0x2cd8
        C_ADD            R2, R3   # 0x2cde
        RSQRT_F32        R3, R2, R0, R0   # 0x2ce0
        FMUL             R5, R2, R3, R0   # 0x2ce4
        MOVI48           R0, 1056964608   # 0x2ce8
        C_FMUL           R3, R0   # 0x2cee
        FNEG_F0          R6, R5, R0, R0   # 0x2cf0
        FFMA_F0          R6, R6, R3, R0   # 0x2cf4
        FFMA_ACC_F0      R5, R5, R6   # 0x2cf8
        FNEG_F0          R7, R5, R0, R0   # 0x2cfa
        FFMA_ACC_F0      R2, R7, R5   # 0x2cfe
        FFMA_ACC_F0      R3, R3, R6   # 0x2d00
        FFMA_F0          R2, R2, R3, R5   # 0x2d02
        ANDI             R1, R1, 1022   # 0x2d06
        SHLI             R1, R1, 22   # 0x2d0a
        C_ADD            R1, R2   # 0x2d0e
        MOVI48           R6, 2139095040   # 0x2d10
        SETP_EQ_NP       P0, R0, R4, R6   # 0x2d16
        MOV_P            R1, 0, R4, R0, R0   # 0x2d1a
        MOVI48           R5, 2147483647   # 0x2d1e
        AND              R2, R4, R5, R0   # 0x2d24
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2d28
        MOV_P            R1, 0, R4, R0, R0   # 0x2d2c
        SETP_LT_NPI      P0, R0, R4, 0   # 0x2d30
        C_MOV            R3, R1   # 0x2d34
        MOV_P            R3, 0, R5, R0, R0   # 0x2d36
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2d3a
        MOV_P            R1, 0, R3, R0, R0   # 0x2d3e
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x2d42
        MOV_P            R1, 0, R5, R0, R0   # 0x2d46
        AND              R4, R1, R5, R0   # 0x2d4a
        FMUL             R2, R4, R9, R0   # 0x2d4e
        MOVI48           R3, 8388608   # 0x2d52
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x2d58
        C_MOV            R6, R4   # 0x2d5c
        MOV_P            R6, 1, R2, R0, R0   # 0x2d5e
        AND              R2, R6, R8, R0   # 0x2d62
        MOVI48           R14, 8388607   # 0x2d66
        MOVI48           R3, 1065353216   # 0x2d6c
        C_OR             R2, R3   # 0x2d72
        RCP_F32          R3, R2, R0, R0   # 0x2d74
        FNEG_F0          R5, R2, R0, R0   # 0x2d78
        MOVI48           R7, 1065353216   # 0x2d7c
        FFMA_ACC_F0      R7, R5, R3   # 0x2d82
        FFMA_ACC_F0      R3, R3, R7   # 0x2d84
        MOVI48           R7, 1065353216   # 0x2d86
        FFMA_ACC_F0      R7, R5, R3   # 0x2d8c
        FFMA_ACC_F0      R3, R3, R7   # 0x2d8e
        MOVI48           R7, 1065353216   # 0x2d90
        FFMA_ACC_F0      R7, R5, R3   # 0x2d96
        FFMA_ACC_F0      R3, R7, R3   # 0x2d98
        ADDI             R7, R3, -1   # 0x2d9a
        FSUB             R8, R3, R7, R0   # 0x2d9e
        C_FMUL           R8, R0   # 0x2da2
        MOVI48           R9, 1065353216   # 0x2da4
        FFMA_ACC_F0      R9, R5, R3   # 0x2daa
        FFMA_F0          R2, R2, R8, R9   # 0x2dac
        ANDI             R8, R3, 1   # 0x2db0
        SETP_NE_NPI      P0, R0, R8, 0   # 0x2db4
        C_MOV            R8, R3   # 0x2db8
        MOV_P            R8, 0, R7, R0, R0   # 0x2dba
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2dbe
        C_MOV            R10, R3   # 0x2dc2
        MOV_P            R10, 2, R8, R0, R0   # 0x2dc4
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2dc8
        MOV_P            R10, 2, R7, R0, R0   # 0x2dcc
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2dd0
        C_MOV            R2, R3   # 0x2dd4
        MOV_P            R2, 2, R10, R0, R0   # 0x2dd6
        ADDI             R7, R3, 1   # 0x2dda
        FSUB             R3, R7, R3, R0   # 0x2dde
        C_FMUL           R3, R0   # 0x2de2
        C_MOV            R8, R2   # 0x2de4
        MOV_P            R8, 0, R7, R0, R0   # 0x2de6
        FFMA_F0          R3, R5, R3, R9   # 0x2dea
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x2dee
        C_MOV            R10, R2   # 0x2df2
        MOV_P            R10, 0, R8, R0, R0   # 0x2df4
        MOVI             R8, 0   # 0x2df8
        SETP_LT_F_NP     P0, R0, R8, R3   # 0x2dfc
        MOV_P            R10, 0, R7, R0, R0   # 0x2e00
        MOVI             R3, 0   # 0x2e04
        SETP_LT_F_NP     P0, R0, R3, R9   # 0x2e08
        MOV_P            R2, 0, R10, R0, R0   # 0x2e0c
        SHRI             R3, R6, 23   # 0x2e10
        MOVI             R6, 0   # 0x2e14
        MOVI             R0, 24   # 0x2e18
        MOV_P            R6, 1, R0, R0, R0   # 0x2e1c
        SUB              R3, R6, R3, R0   # 0x2e20
        SHRI             R6, R2, 23   # 0x2e24
        C_ADD            R6, R3   # 0x2e28
        MOVI48           R3, 4294967170   # 0x2e2a
        C_SUB            R3, R6   # 0x2e30
        SETP_LT_NP       P0, R0, R0, R3   # 0x2e32
        ST_PRED_LOCAL    1, 32   # 0x2e36
        MOV_P            R3, 0, R0, R0, R0   # 0x2e3a
        MOVI48           R7, 1065353216   # 0x2e3e
        FFMA_ACC_F0      R7, R5, R2   # 0x2e44
        C_AND            R2, R14   # 0x2e46
        ADDI             R5, R3, -1   # 0x2e48
        MOVI             R0, 1   # 0x2e4c
        SHL              R8, R0, R5, R0   # 0x2e50
        SHL              R9, R0, R3, R0   # 0x2e54
        MOVI48           R14, 2147483647   # 0x2e58
        MOVI48           R5, 8388608   # 0x2e5e
        OR               R10, R2, R5, R0   # 0x2e64
        SHR              R5, R10, R3, R0   # 0x2e68
        ADDI             R3, R9, -1   # 0x2e6c
        C_AND            R3, R10   # 0x2e70
        MOVI48           R10, 8388608   # 0x2e72
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2e78
        ST_PRED_LOCAL    1, 200   # 0x2e7c
        SETP_EQ_NP       P0, R0, R3, R8   # 0x2e80
        ST_PRED_LOCAL    1, 204   # 0x2e84
        SHLI             R3, R6, 23   # 0x2e88
        C_OR             R2, R3   # 0x2e8c
        ANDI             R3, R5, 1   # 0x2e8e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2e92
        MOVI             R3, 0   # 0x2e96
        SETP_LT_F_NP     P1, R0, R3, R7   # 0x2e9a
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2e9e
        PAND             P0, 2, 0   # 0x2ea2
        POR              P0, 1, 0   # 0x2ea4
        LD_PRED_LOCAL    2, 200   # 0x2ea6
        PAND             P0, 1, 0   # 0x2eaa
        MOVI48           R3, 1065353216   # 0x2eac
        C_ADD            R2, R3   # 0x2eb2
        LD_PRED_LOCAL    2, 196   # 0x2eb4
        POR              P0, 1, 0   # 0x2eb8
        ADDI_P           R5, 0, R5, 1   # 0x2eba
        LD_PRED_LOCAL    1, 32   # 0x2ebe
        MOV_P            R5, 0, R11, R0, R0   # 0x2ec2
        MOVI48           R0, 4294967169   # 0x2ec6
        SETP_LT_NP       P0, R0, R0, R6   # 0x2ecc
        MOV_P            R5, 0, R2, R0, R0   # 0x2ed0
        MOVI             R0, 127   # 0x2ed4
        SETP_LT_NP       P0, R0, R0, R6   # 0x2ed8
        MOVI48           R0, 2139095040   # 0x2edc
        MOV_P            R5, 0, R0, R0, R0   # 0x2ee2
        SETP_EQ_NP       P0, R0, R4, R0   # 0x2ee6
        MOV_P            R5, 0, R11, R0, R0   # 0x2eea
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x2eee
        MOV_P            R5, 0, R0, R0, R0   # 0x2ef2
        SETP_LT_U_NP     P0, R0, R0, R4   # 0x2ef6
        MOVI48           R0, 2147483648   # 0x2efa
        C_AND            R1, R0   # 0x2f00
        C_OR             R1, R5   # 0x2f02
        MOVI48           R5, 1065353216   # 0x2f04
        MOV_P            R1, 0, R14, R0, R0   # 0x2f0a
        C_FMUL           R12, R1   # 0x2f0e
        ST_LOCAL         R12, 28   # 0x2f10
        C_FMUL           R13, R1   # 0x2f14
        ST_LOCAL         R13, 36   # 0x2f16
        LD_LOCAL         R0, 24   # 0x2f1a
        C_FMUL           R1, R0   # 0x2f1e
        ST_LOCAL         R1, 24   # 0x2f20
        LD_LOCAL         R2, 116   # 0x2f24
        LD_LOCAL         R3, 120   # 0x2f28
        LD_LOCAL         R4, 124   # 0x2f2c
        LD_LOCAL         R8, 80   # 0x2f30
        LD_LOCAL         R9, 84   # 0x2f34
        LD_LOCAL         R1, 108   # 0x2f38
        BRA              L39f6   # 0x2f3c
L2f40:  C_MOV            R7, R5   # 0x2f40
        MOVI48           R13, 1065353216   # 0x2f42
        MOVI             R14, 0   # 0x2f48
        MOVI48           R3, 1061158912   # 0x2f4c
        MOVI48           R8, 1061158912   # 0x2f52
        MOVI48           R9, 1061158912   # 0x2f58
        MOVI             R12, 0   # 0x2f5e
        BRA              L21a8   # 0x2f62
L2f66:  MOVI48           R0, 953267991   # 0x2f66
        LD_LOCAL         R3, 100   # 0x2f6c
        FFMA_ACC_F0      R2, R3, R0   # 0x2f70
        ST_LOCAL         R2, 12   # 0x2f72
        LD_LOCAL         R2, 64   # 0x2f76
        FFMA_ACC_F0      R2, R5, R0   # 0x2f7a
        ST_LOCAL         R2, 16   # 0x2f7c
        LD_LOCAL         R2, 56   # 0x2f80
        LD_LOCAL         R3, 68   # 0x2f84
        FFMA_F0          R0, R3, R0, R2   # 0x2f88
        ST_LOCAL         R0, 20   # 0x2f8c
        MOVI48           R0, 3221225472   # 0x2f90
        C_FMUL           R1, R0   # 0x2f96
        FFMA_ACC_F0      R6, R13, R1   # 0x2f98
        ST_LOCAL         R6, 28   # 0x2f9a
        LD_LOCAL         R0, 36   # 0x2f9e
        FFMA_ACC_F0      R0, R12, R1   # 0x2fa2
        ST_LOCAL         R0, 36   # 0x2fa4
        FFMA_ACC_F0      R4, R14, R1   # 0x2fa8
        ST_LOCAL         R4, 24   # 0x2faa
        MOVI             R11, 0   # 0x2fae
L2fb2:  MOVI48           R14, 2147483647   # 0x2fb2
        MOVI48           R5, 1065353216   # 0x2fb8
        LD_LOCAL         R2, 116   # 0x2fbe
        LD_LOCAL         R3, 120   # 0x2fc2
        LD_LOCAL         R4, 124   # 0x2fc6
        LD_LOCAL         R1, 108   # 0x2fca
        BRA              L39f6   # 0x2fce
L2fd2:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2fd2
        MOVI48           R0, 1074790400   # 0x2fd6
        MOVI48           R2, 1055100474   # 0x2fdc
        MOV_P            R0, 0, R2, R0, R0   # 0x2fe2
        LD_LOCAL         R2, 68   # 0x2fe6
        FMUL             R2, R4, R2, R0   # 0x2fea
        C_MOV            R7, R1   # 0x2fee
        LD_LOCAL         R1, 36   # 0x2ff0
        FFMA_ACC_F0      R2, R1, R5   # 0x2ff4
        LD_LOCAL         R10, 100   # 0x2ff6
        FFMA_F0          R11, R6, R10, R2   # 0x2ffa
        MOVI48           R3, 3221225472   # 0x2ffe
        ST_LOCAL         R7, 16   # 0x3004
        FMUL             R3, R7, R3, R0   # 0x3008
        FFMA_F0          R2, R13, R3, R6   # 0x300c
        ST_LOCAL         R2, 52   # 0x3010
        FFMA_F0          R2, R12, R3, R1   # 0x3014
        ST_LOCAL         R2, 112   # 0x3018
        FFMA_F0          R2, R14, R3, R4   # 0x301c
        ST_LOCAL         R2, 144   # 0x3020
        ST_LOCAL         R11, 12   # 0x3024
        FMUL             R3, R11, R11, R0   # 0x3028
        C_MOV            R2, R5   # 0x302c
        MOVI48           R5, 1065353216   # 0x302e
        FSUB             R3, R5, R3, R0   # 0x3034
        C_FMUL           R3, R0   # 0x3038
        FSUB             R3, R5, R3, R0   # 0x303a
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x303e
        PXOR             P0, 0, 1   # 0x3042
        C_MOV            R11, R13   # 0x3044
        BRA_PRED         4, L36da   # 0x3046
        ST_LOCAL         R2, 104   # 0x304a
        ST_LOCAL         R9, 84   # 0x304e
        ST_LOCAL         R8, 80   # 0x3052
        MOVI48           R0, 1266679808   # 0x3056
        FMUL             R0, R3, R0, R0   # 0x305c
        MOVI48           R1, 8388608   # 0x3060
        C_MOV            R10, R3   # 0x3066
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x3068
        C_MOV            R3, R10   # 0x306c
        MOV_P            R3, 0, R0, R0, R0   # 0x306e
        MOVI             R0, 0   # 0x3072
        MOVI             R1, 24   # 0x3076
        MOV_P            R0, 0, R1, R0, R0   # 0x307a
        C_MOV            R8, R4   # 0x307e
        SHRI             R4, R3, 23   # 0x3080
        SUB              R0, R4, R0, R0   # 0x3084
        MOVI48           R2, 8388607   # 0x3088
        C_AND            R3, R2   # 0x308e
        ADDI             R0, R0, -127   # 0x3090
        ANDI             R4, R0, 1   # 0x3094
        SHLI             R4, R4, 23   # 0x3098
        C_OR             R3, R4   # 0x309c
        C_ADD            R3, R5   # 0x309e
        RSQRT_F32        R4, R3, R0, R0   # 0x30a0
        FMUL             R5, R3, R4, R0   # 0x30a4
        C_MOV            R2, R14   # 0x30a8
        MOVI48           R14, 1056964608   # 0x30aa
        C_FMUL           R4, R14   # 0x30b0
        C_MOV            R9, R6   # 0x30b2
        FNEG_F0          R6, R5, R0, R0   # 0x30b4
        FFMA_F0          R6, R6, R4, R14   # 0x30b8
        FFMA_ACC_F0      R5, R5, R6   # 0x30bc
        FNEG_F0          R7, R5, R0, R0   # 0x30be
        FFMA_ACC_F0      R3, R7, R5   # 0x30c2
        FFMA_ACC_F0      R4, R4, R6   # 0x30c4
        FFMA_F0          R3, R3, R4, R5   # 0x30c6
        ANDI             R0, R0, 1022   # 0x30ca
        SHLI             R0, R0, 22   # 0x30ce
        C_ADD            R0, R3   # 0x30d2
        MOVI48           R13, 2139095040   # 0x30d4
        SETP_EQ_NP       P0, R0, R10, R13   # 0x30da
        MOV_P            R0, 0, R10, R0, R0   # 0x30de
        C_MOV            R6, R12   # 0x30e2
        MOVI48           R12, 2147483647   # 0x30e4
        AND              R3, R10, R12, R0   # 0x30ea
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x30ee
        MOV_P            R0, 0, R10, R0, R0   # 0x30f2
        ST_LOCAL         R10, 148   # 0x30f6
        SETP_LT_NPI      P0, R0, R10, 0   # 0x30fa
        C_MOV            R4, R0   # 0x30fe
        MOV_P            R4, 0, R12, R0, R0   # 0x3100
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3104
        MOV_P            R0, 0, R4, R0, R0   # 0x3108
        LD_LOCAL         R1, 16   # 0x310c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3110
        MOVI48           R1, 1069547520   # 0x3114
        MOVI48           R4, 1059760811   # 0x311a
        MOV_P            R1, 0, R4, R0, R0   # 0x3120
        POR              P2, 0, 0   # 0x3124
        ST_PRED_LOCAL    4, 24   # 0x3126
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x312a
        MOV_P            R0, 0, R12, R0, R0   # 0x312e
        C_FMUL           R8, R1   # 0x3132
        LD_LOCAL         R4, 36   # 0x3134
        C_FMUL           R4, R1   # 0x3138
        C_FMUL           R9, R1   # 0x313a
        LD_LOCAL         R3, 12   # 0x313c
        C_FMUL           R1, R3   # 0x3140
        C_FADD           R1, R0   # 0x3142
        FNEG_F0          R0, R1, R0, R0   # 0x3144
        MOV_P            R0, 2, R1, R0, R0   # 0x3148
        FMUL             R1, R11, R0, R0   # 0x314c
        FSUB             R3, R9, R1, R0   # 0x3150
        ST_LOCAL         R3, 16   # 0x3154
        FMUL             R1, R6, R0, R0   # 0x3158
        FSUB             R5, R4, R1, R0   # 0x315c
        C_FMUL           R0, R2   # 0x3160
        FSUB             R2, R8, R0, R0   # 0x3162
        FMUL             R0, R2, R2, R0   # 0x3166
        FFMA_ACC_F0      R0, R5, R5   # 0x316a
        FFMA_F0          R4, R3, R3, R0   # 0x316c
        MOVI48           R3, 1266679808   # 0x3170
        FMUL             R0, R4, R3, R0   # 0x3176
        MOVI48           R1, 8388608   # 0x317a
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x3180
        C_MOV            R6, R4   # 0x3184
        MOV_P            R6, 0, R0, R0, R0   # 0x3186
        MOVI             R0, 0   # 0x318a
        MOVI             R1, 24   # 0x318e
        MOV_P            R0, 0, R1, R0, R0   # 0x3192
        SHRI             R7, R6, 23   # 0x3196
        SUB              R0, R7, R0, R0   # 0x319a
        MOVI48           R1, 8388607   # 0x319e
        C_AND            R6, R1   # 0x31a4
        ADDI             R0, R0, -127   # 0x31a6
        ANDI             R7, R0, 1   # 0x31aa
        SHLI             R7, R7, 23   # 0x31ae
        C_OR             R6, R7   # 0x31b2
        MOVI48           R7, 1065353216   # 0x31b4
        C_ADD            R6, R7   # 0x31ba
        RSQRT_F32        R7, R6, R0, R0   # 0x31bc
        FMUL             R8, R6, R7, R0   # 0x31c0
        C_FMUL           R7, R14   # 0x31c4
        FNEG_F0          R9, R8, R0, R0   # 0x31c6
        FFMA_F0          R9, R9, R7, R14   # 0x31ca
        FFMA_ACC_F0      R8, R8, R9   # 0x31ce
        FNEG_F0          R10, R8, R0, R0   # 0x31d0
        FFMA_ACC_F0      R6, R10, R8   # 0x31d4
        FFMA_ACC_F0      R7, R7, R9   # 0x31d6
        FFMA_F0          R6, R6, R7, R8   # 0x31d8
        ANDI             R0, R0, 1022   # 0x31dc
        SHLI             R0, R0, 22   # 0x31e0
        C_ADD            R0, R6   # 0x31e4
        SETP_EQ_NP       P0, R0, R4, R13   # 0x31e6
        MOV_P            R0, 0, R4, R0, R0   # 0x31ea
        AND              R6, R4, R12, R0   # 0x31ee
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x31f2
        MOV_P            R0, 0, R4, R0, R0   # 0x31f6
        SETP_LT_NPI      P0, R0, R4, 0   # 0x31fa
        C_MOV            R4, R0   # 0x31fe
        MOV_P            R4, 0, R12, R0, R0   # 0x3200
        SETP_NE_NPI      P0, R0, R6, 0   # 0x3204
        MOV_P            R0, 0, R4, R0, R0   # 0x3208
        SETP_LT_U_NP     P0, R0, R13, R6   # 0x320c
        MOV_P            R0, 0, R12, R0, R0   # 0x3210
        AND              R4, R0, R12, R0   # 0x3214
        FMUL             R6, R4, R3, R0   # 0x3218
        MOVI48           R3, 8388608   # 0x321c
        SETP_LT_U_NP     P2, R0, R4, R3   # 0x3222
        C_MOV            R8, R4   # 0x3226
        MOV_P            R8, 2, R6, R0, R0   # 0x3228
        AND              R6, R8, R1, R0   # 0x322c
        MOVI48           R1, 1065353216   # 0x3230
        OR               R7, R6, R1, R0   # 0x3236
        RCP_F32          R9, R7, R0, R0   # 0x323a
        FNEG_F0          R6, R7, R0, R0   # 0x323e
        FFMA_F0          R10, R6, R9, R1   # 0x3242
        FFMA_ACC_F0      R9, R9, R10   # 0x3246
        FFMA_F0          R10, R6, R9, R1   # 0x3248
        FFMA_ACC_F0      R9, R9, R10   # 0x324c
        FFMA_F0          R10, R6, R9, R1   # 0x324e
        FFMA_F0          R10, R10, R9, R9   # 0x3252
        ADDI             R9, R10, -1   # 0x3256
        FSUB             R11, R10, R9, R0   # 0x325a
        C_FMUL           R11, R14   # 0x325e
        FFMA_F0          R12, R6, R10, R1   # 0x3260
        FFMA_F0          R7, R7, R11, R12   # 0x3264
        ANDI             R11, R10, 1   # 0x3268
        SETP_NE_NPI      P0, R0, R11, 0   # 0x326c
        C_MOV            R11, R10   # 0x3270
        MOV_P            R11, 0, R9, R0, R0   # 0x3272
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x3276
        C_MOV            R13, R10   # 0x327a
        MOV_P            R13, 1, R11, R0, R0   # 0x327c
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x3280
        MOV_P            R13, 1, R9, R0, R0   # 0x3284
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x3288
        C_MOV            R9, R10   # 0x328c
        MOV_P            R9, 1, R13, R0, R0   # 0x328e
        ADDI             R7, R10, 1   # 0x3292
        FSUB             R10, R7, R10, R0   # 0x3296
        C_MOV            R11, R9   # 0x329a
        MOV_P            R11, 0, R7, R0, R0   # 0x329c
        C_FMUL           R10, R14   # 0x32a0
        FFMA_F0          R10, R6, R10, R12   # 0x32a2
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x32a6
        C_MOV            R13, R9   # 0x32aa
        MOV_P            R13, 0, R11, R0, R0   # 0x32ac
        MOVI             R1, 0   # 0x32b0
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x32b4
        MOV_P            R13, 0, R7, R0, R0   # 0x32b8
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x32bc
        MOVI             R3, 0   # 0x32c0
        MOV_P            R9, 0, R13, R0, R0   # 0x32c4
        SHRI             R7, R8, 23   # 0x32c8
        MOVI             R8, 0   # 0x32cc
        MOVI             R11, 24   # 0x32d0
        MOV_P            R8, 2, R11, R0, R0   # 0x32d4
        SUB              R7, R8, R7, R0   # 0x32d8
        SHRI             R8, R9, 23   # 0x32dc
        ADD              R10, R8, R7, R0   # 0x32e0
        MOVI48           R1, 4294967170   # 0x32e4
        SUB              R7, R1, R10, R0   # 0x32ea
        SETP_LT_NP       P0, R0, R11, R7   # 0x32ee
        ST_PRED_LOCAL    1, 200   # 0x32f2
        MOVI             R1, 24   # 0x32f6
        MOV_P            R7, 0, R1, R0, R0   # 0x32fa
        ADDI             R8, R7, -1   # 0x32fe
        MOVI             R1, 1   # 0x3302
        SHL              R11, R1, R8, R0   # 0x3306
        SHL              R12, R1, R7, R0   # 0x330a
        MOVI48           R1, 8388607   # 0x330e
        AND              R13, R9, R1, R0   # 0x3314
        MOVI48           R1, 8388608   # 0x3318
        OR               R14, R13, R1, R0   # 0x331e
        SHR              R8, R14, R7, R0   # 0x3322
        ADDI             R7, R12, -1   # 0x3326
        C_AND            R7, R14   # 0x332a
        MOVI48           R14, 2147483647   # 0x332c
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x3332
        ST_PRED_LOCAL    1, 204   # 0x3336
        SETP_EQ_NP       P0, R0, R7, R11   # 0x333a
        ST_PRED_LOCAL    1, 208   # 0x333e
        SHLI             R7, R10, 23   # 0x3342
        C_OR             R7, R13   # 0x3346
        MOVI48           R1, 1065353216   # 0x3348
        FFMA_F0          R6, R6, R9, R1   # 0x334e
        ANDI             R9, R8, 1   # 0x3352
        SETP_NE_NPI      P0, R0, R9, 0   # 0x3356
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x335a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x335e
        PAND             P0, 2, 0   # 0x3362
        POR              P0, 1, 0   # 0x3364
        LD_PRED_LOCAL    2, 204   # 0x3366
        PAND             P0, 1, 0   # 0x336a
        ADD              R6, R7, R1, R0   # 0x336c
        MOVI48           R9, 1065353216   # 0x3370
        LD_PRED_LOCAL    2, 200   # 0x3376
        POR              P0, 1, 0   # 0x337a
        ADDI_P           R8, 0, R8, 1   # 0x337c
        LD_PRED_LOCAL    1, 200   # 0x3380
        MOV_P            R8, 0, R3, R0, R0   # 0x3384
        MOVI48           R1, 4294967169   # 0x3388
        SETP_LT_NP       P0, R0, R1, R10   # 0x338e
        MOV_P            R8, 0, R6, R0, R0   # 0x3392
        MOVI             R1, 127   # 0x3396
        SETP_LT_NP       P0, R0, R1, R10   # 0x339a
        MOVI48           R1, 2139095040   # 0x339e
        MOV_P            R8, 0, R1, R0, R0   # 0x33a4
        SETP_EQ_NP       P0, R0, R4, R1   # 0x33a8
        MOV_P            R8, 0, R3, R0, R0   # 0x33ac
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x33b0
        MOV_P            R8, 0, R1, R0, R0   # 0x33b4
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x33b8
        MOVI48           R1, 2147483648   # 0x33bc
        C_AND            R0, R1   # 0x33c2
        C_OR             R0, R8   # 0x33c4
        MOV_P            R0, 0, R14, R0, R0   # 0x33c6
        C_FMUL           R5, R0   # 0x33ca
        C_FMUL           R2, R0   # 0x33cc
        LD_LOCAL         R1, 92   # 0x33ce
        ST_LOCAL         R2, 28   # 0x33d2
        FMUL             R4, R1, R2, R0   # 0x33d6
        LD_LOCAL         R1, 72   # 0x33da
        ST_LOCAL         R5, 24   # 0x33de
        FFMA_ACC_F0      R4, R5, R1   # 0x33e2
        LD_LOCAL         R1, 16   # 0x33e4
        C_FMUL           R0, R1   # 0x33e8
        LD_LOCAL         R1, 76   # 0x33ea
        FFMA_F0          R3, R0, R1, R4   # 0x33ee
        LD_LOCAL         R1, 12   # 0x33f2
        FNEG_F0          R2, R1, R0, R0   # 0x33f6
        LD_PRED_LOCAL    1, 32   # 0x33fa
        MOV_P            R3, 0, R2, R0, R0   # 0x33fe
        LD_LOCAL         R1, 140   # 0x3402
        SHLI             R2, R1, 13   # 0x3406
        C_XOR            R2, R1   # 0x340a
        SHRI             R4, R2, 17   # 0x340c
        C_XOR            R2, R4   # 0x3410
        SHLI             R4, R2, 5   # 0x3412
        XOR              R1, R4, R2, R0   # 0x3416
        ST_LOCAL         R1, 140   # 0x341a
        SHRI             R2, R1, 8   # 0x341e
        CVT_F32_U32      R2, R2, R0, R0   # 0x3422
        MOVI48           R1, 864026624   # 0x3426
        C_FMUL           R2, R1   # 0x342c
        MOVI48           R1, 1056964608   # 0x342e
        FSUB             R3, R9, R3, R0   # 0x3434
        FMUL             R4, R3, R3, R0   # 0x3438
        MOVI48           R6, 1064682127   # 0x343c
        FMUL             R6, R4, R6, R0   # 0x3442
        C_FMUL           R4, R6   # 0x3446
        C_FMUL           R4, R3   # 0x3448
        MOVI48           R3, 1025758986   # 0x344a
        C_FADD           R4, R3   # 0x3450
        FMUL             R6, R4, R1, R0   # 0x3452
        MOVI48           R3, 1048576000   # 0x3456
        C_FADD           R6, R3   # 0x345c
        SETP_LT_F_NP     P0, R0, R2, R6   # 0x345e
        LD_PRED_LOCAL    2, 192   # 0x3462
        PXOR             P0, 0, 1   # 0x3466
        BRA_PRED         0, L3728   # 0x3468
        MOVI48           R0, 953267991   # 0x346c
        LD_LOCAL         R1, 48   # 0x3472
        LD_LOCAL         R2, 100   # 0x3476
        FFMA_ACC_F0      R1, R2, R0   # 0x347a
        ST_LOCAL         R1, 12   # 0x347c
        LD_LOCAL         R1, 64   # 0x3480
        LD_LOCAL         R2, 104   # 0x3484
        FFMA_ACC_F0      R1, R2, R0   # 0x3488
        ST_LOCAL         R1, 16   # 0x348a
        LD_LOCAL         R1, 56   # 0x348e
        LD_LOCAL         R2, 68   # 0x3492
        FFMA_F0          R0, R2, R0, R1   # 0x3496
        ST_LOCAL         R0, 20   # 0x349a
        MOVI48           R13, 1056964608   # 0x349e
        FABS_F0          R1, R6, R0, R0   # 0x34a4
        MOVI48           R8, 1266679808   # 0x34a8
        C_FMUL           R1, R8   # 0x34ae
        AND              R0, R6, R14, R0   # 0x34b0
        MOVI48           R2, 8388608   # 0x34b4
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x34ba
        ST_PRED_LOCAL    1, 32   # 0x34be
        C_MOV            R7, R0   # 0x34c2
        MOV_P            R7, 0, R1, R0, R0   # 0x34c4
        MOVI48           R1, 8388607   # 0x34c8
        C_AND            R1, R7   # 0x34ce
        MOVI48           R12, 8388607   # 0x34d0
        MOVI48           R11, 1065353216   # 0x34d6
        OR               R2, R1, R11, R0   # 0x34dc
        RCP_F32          R1, R2, R0, R0   # 0x34e0
        MOVI48           R9, 8388608   # 0x34e4
        FNEG_F0          R5, R2, R0, R0   # 0x34ea
        FFMA_F0          R3, R5, R1, R11   # 0x34ee
        FFMA_ACC_F0      R1, R1, R3   # 0x34f2
        FABS_F0          R3, R4, R0, R0   # 0x34f4
        C_FMUL           R3, R8   # 0x34f8
        FFMA_F0          R8, R5, R1, R11   # 0x34fa
        FFMA_F0          R10, R1, R8, R1   # 0x34fe
        AND              R1, R4, R14, R0   # 0x3502
        SETP_LT_U_NP     P2, R0, R1, R9   # 0x3506
        C_MOV            R9, R1   # 0x350a
        MOV_P            R9, 2, R3, R0, R0   # 0x350c
        AND              R3, R9, R12, R0   # 0x3510
        OR               R8, R3, R11, R0   # 0x3514
        FMUL             R3, R8, R10, R0   # 0x3518
        FFMA_F0          R11, R5, R3, R8   # 0x351c
        FFMA_ACC_F0      R3, R11, R10   # 0x3520
        ADDI             R10, R3, -1   # 0x3522
        FSUB             R11, R3, R10, R0   # 0x3526
        C_FMUL           R11, R13   # 0x352a
        FFMA_F0          R12, R5, R3, R8   # 0x352c
        FFMA_F0          R2, R2, R11, R12   # 0x3530
        ANDI             R11, R3, 1   # 0x3534
        SETP_NE_NPI      P1, R0, R11, 0   # 0x3538
        C_MOV            R11, R3   # 0x353c
        MOV_P            R11, 1, R10, R0, R0   # 0x353e
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x3542
        C_MOV            R13, R3   # 0x3546
        MOV_P            R13, 0, R11, R0, R0   # 0x3548
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x354c
        MOV_P            R13, 0, R10, R0, R0   # 0x3550
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3554
        C_MOV            R10, R3   # 0x3558
        MOV_P            R10, 0, R13, R0, R0   # 0x355a
        ADDI             R2, R3, 1   # 0x355e
        FSUB             R3, R2, R3, R0   # 0x3562
        MOVI48           R11, 1056964608   # 0x3566
        C_FMUL           R3, R11   # 0x356c
        C_MOV            R11, R10   # 0x356e
        MOV_P            R11, 1, R2, R0, R0   # 0x3570
        FFMA_F0          R3, R5, R3, R12   # 0x3574
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3578
        C_MOV            R13, R10   # 0x357c
        MOV_P            R13, 0, R11, R0, R0   # 0x357e
        MOVI             R11, 0   # 0x3582
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x3586
        MOV_P            R13, 0, R2, R0, R0   # 0x358a
        SETP_LT_F_NP     P0, R0, R11, R12   # 0x358e
        MOVI             R12, 0   # 0x3592
        MOV_P            R10, 0, R13, R0, R0   # 0x3596
        SHRI             R2, R7, 23   # 0x359a
        MOVI             R3, 0   # 0x359e
        MOVI             R11, 24   # 0x35a2
        LD_PRED_LOCAL    1, 32   # 0x35a6
        MOV_P            R3, 0, R11, R0, R0   # 0x35aa
        SUB              R2, R3, R2, R0   # 0x35ae
        SHRI             R3, R9, 23   # 0x35b2
        MOVI             R7, 0   # 0x35b6
        MOV_P            R7, 2, R11, R0, R0   # 0x35ba
        C_SUB            R3, R7   # 0x35be
        C_ADD            R2, R3   # 0x35c0
        SHRI             R3, R10, 23   # 0x35c2
        C_ADD            R2, R3   # 0x35c6
        MOVI             R9, 1   # 0x35c8
        SUB              R3, R9, R2, R0   # 0x35cc
        SETP_LT_NP       P0, R0, R11, R3   # 0x35d0
        ST_PRED_LOCAL    1, 32   # 0x35d4
        MOV_P            R3, 0, R11, R0, R0   # 0x35d8
        FFMA_F0          R7, R5, R10, R8   # 0x35dc
        MOVI48           R5, 8388607   # 0x35e0
        AND              R8, R10, R5, R0   # 0x35e6
        ADDI             R5, R3, -1   # 0x35ea
        SHL              R5, R9, R5, R0   # 0x35ee
        C_SHL            R9, R3   # 0x35f2
        ADDI             R9, R9, -1   # 0x35f4
        MOVI48           R10, 8388608   # 0x35f8
        C_OR             R10, R8   # 0x35fe
        C_AND            R9, R10   # 0x3600
        SETP_LT_U_NP     P0, R0, R5, R9   # 0x3602
        ST_PRED_LOCAL    1, 200   # 0x3606
        SETP_EQ_NP       P0, R0, R9, R5   # 0x360a
        ST_PRED_LOCAL    1, 204   # 0x360e
        SHR              R5, R10, R3, R0   # 0x3612
        ANDI             R3, R5, 1   # 0x3616
        SETP_NE_NPI      P0, R0, R3, 0   # 0x361a
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x361e
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3622
        PAND             P0, 2, 0   # 0x3626
        POR              P0, 1, 0   # 0x3628
        LD_PRED_LOCAL    2, 200   # 0x362a
        PAND             P0, 1, 0   # 0x362e
        ADDI             R2, R2, -127   # 0x3630
        SHLI             R3, R2, 23   # 0x3634
        C_OR             R3, R8   # 0x3638
        LD_PRED_LOCAL    2, 196   # 0x363a
        POR              P0, 1, 0   # 0x363e
        MOVI48           R7, 1065353216   # 0x3640
        C_ADD            R3, R7   # 0x3646
        ADDI_P           R5, 0, R5, 1   # 0x3648
        LD_PRED_LOCAL    1, 32   # 0x364c
        MOV_P            R5, 0, R12, R0, R0   # 0x3650
        MOVI48           R7, 4294967169   # 0x3654
        SETP_LT_NP       P0, R0, R7, R2   # 0x365a
        MOV_P            R5, 0, R3, R0, R0   # 0x365e
        MOVI             R3, 127   # 0x3662
        SETP_LT_NP       P0, R0, R3, R2   # 0x3666
        MOVI48           R8, 2139095040   # 0x366a
        MOV_P            R5, 0, R8, R0, R0   # 0x3670
        SETP_EQ_NP       P0, R0, R0, R8   # 0x3674
        MOV_P            R5, 0, R12, R0, R0   # 0x3678
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x367c
        MOV_P            R5, 1, R12, R0, R0   # 0x3680
        XOR              R2, R4, R6, R0   # 0x3684
        MOVI48           R3, 2147483648   # 0x3688
        C_AND            R2, R3   # 0x368e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x3690
        MOV_P            R5, 1, R8, R0, R0   # 0x3694
        SETP_EQ_NP       P1, R0, R1, R8   # 0x3698
        MOV_P            R5, 1, R8, R0, R0   # 0x369c
        OR               R7, R5, R2, R0   # 0x36a0
        C_MOV            R2, R7   # 0x36a4
        MOV_P            R2, 0, R14, R0, R0   # 0x36a6
        MOV_P            R7, 1, R2, R0, R0   # 0x36aa
        OR               R2, R1, R0, R0   # 0x36ae
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x36b2
        SETP_LT_U_NP     P1, R0, R8, R0   # 0x36b6
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x36ba
        MOV_P            R7, 2, R14, R0, R0   # 0x36be
        MOV_P            R7, 1, R14, R0, R0   # 0x36c2
        MOV_P            R7, 0, R14, R0, R0   # 0x36c6
        LD_LOCAL         R6, 52   # 0x36ca
        LD_LOCAL         R12, 112   # 0x36ce
        LD_LOCAL         R13, 144   # 0x36d2
        BRA              L3994   # 0x36d6
L36da:  MOVI48           R0, 953267991   # 0x36da
        LD_LOCAL         R1, 48   # 0x36e0
        FFMA_ACC_F0      R1, R10, R0   # 0x36e4
        ST_LOCAL         R1, 12   # 0x36e6
        LD_LOCAL         R1, 64   # 0x36ea
        FFMA_ACC_F0      R1, R2, R0   # 0x36ee
        ST_LOCAL         R1, 16   # 0x36f0
        LD_LOCAL         R1, 56   # 0x36f4
        LD_LOCAL         R2, 68   # 0x36f8
        FFMA_F0          R0, R2, R0, R1   # 0x36fc
        ST_LOCAL         R0, 20   # 0x3700
        MOVI             R11, 4   # 0x3704
        MOVI48           R14, 2147483647   # 0x3708
        LD_LOCAL         R1, 108   # 0x370e
        MOVI48           R10, 8388608   # 0x3712
        LD_LOCAL         R6, 52   # 0x3718
        LD_LOCAL         R12, 112   # 0x371c
        LD_LOCAL         R13, 144   # 0x3720
        BRA              L39d2   # 0x3724
L3728:  MOVI48           R2, 3100751639   # 0x3728
        LD_LOCAL         R3, 48   # 0x372e
        LD_LOCAL         R7, 100   # 0x3732
        FFMA_ACC_F0      R3, R7, R2   # 0x3736
        ST_LOCAL         R3, 12   # 0x3738
        LD_LOCAL         R3, 64   # 0x373c
        LD_LOCAL         R7, 104   # 0x3740
        FFMA_ACC_F0      R3, R7, R2   # 0x3744
        ST_LOCAL         R3, 16   # 0x3746
        LD_LOCAL         R3, 56   # 0x374a
        LD_LOCAL         R7, 68   # 0x374e
        FFMA_F0          R2, R7, R2, R3   # 0x3752
        ST_LOCAL         R2, 20   # 0x3756
        MOVI48           R12, 1065353216   # 0x375a
        FSUB             R3, R12, R6, R0   # 0x3760
        ST_LOCAL         R3, 36   # 0x3764
        FABS_F0          R2, R3, R0, R0   # 0x3768
        MOVI48           R7, 1266679808   # 0x376c
        C_FMUL           R2, R7   # 0x3772
        AND              R6, R3, R14, R0   # 0x3774
        MOVI48           R5, 8388608   # 0x3778
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x377e
        ST_PRED_LOCAL    1, 32   # 0x3782
        C_MOV            R10, R6   # 0x3786
        MOV_P            R10, 0, R2, R0, R0   # 0x3788
        MOVI48           R2, 8388607   # 0x378c
        C_AND            R2, R10   # 0x3792
        MOVI48           R13, 8388607   # 0x3794
        C_OR             R2, R12   # 0x379a
        RCP_F32          R3, R2, R0, R0   # 0x379c
        FNEG_F0          R9, R2, R0, R0   # 0x37a0
        FFMA_F0          R8, R9, R3, R12   # 0x37a4
        FFMA_ACC_F0      R3, R3, R8   # 0x37a8
        FSUB             R8, R12, R4, R0   # 0x37aa
        FABS_F0          R11, R8, R0, R0   # 0x37ae
        C_FMUL           R11, R7   # 0x37b2
        FFMA_F0          R4, R9, R3, R12   # 0x37b4
        MOVI48           R7, 1065353216   # 0x37b8
        FFMA_ACC_F0      R3, R3, R4   # 0x37be
        AND              R4, R8, R14, R0   # 0x37c0
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x37c4
        C_MOV            R12, R4   # 0x37c8
        MOV_P            R12, 2, R11, R0, R0   # 0x37ca
        AND              R11, R12, R13, R0   # 0x37ce
        C_OR             R11, R7   # 0x37d2
        FMUL             R13, R11, R3, R0   # 0x37d4
        FFMA_F0          R14, R9, R13, R11   # 0x37d8
        FFMA_F0          R3, R14, R3, R13   # 0x37dc
        ADDI             R13, R3, -1   # 0x37e0
        FSUB             R14, R3, R13, R0   # 0x37e4
        C_FMUL           R14, R1   # 0x37e8
        MOVI48           R5, 1056964608   # 0x37ea
        FFMA_F0          R1, R9, R3, R11   # 0x37f0
        FFMA_F0          R2, R2, R14, R1   # 0x37f4
        ANDI             R14, R3, 1   # 0x37f8
        SETP_NE_NPI      P1, R0, R14, 0   # 0x37fc
        C_MOV            R14, R3   # 0x3800
        MOV_P            R14, 1, R13, R0, R0   # 0x3802
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x3806
        C_MOV            R7, R3   # 0x380a
        MOV_P            R7, 0, R14, R0, R0   # 0x380c
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3810
        MOV_P            R7, 0, R13, R0, R0   # 0x3814
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3818
        C_MOV            R14, R3   # 0x381c
        MOV_P            R14, 0, R7, R0, R0   # 0x381e
        ADDI             R2, R3, 1   # 0x3822
        FSUB             R3, R2, R3, R0   # 0x3826
        C_FMUL           R3, R5   # 0x382a
        C_MOV            R7, R14   # 0x382c
        MOV_P            R7, 1, R2, R0, R0   # 0x382e
        FFMA_F0          R3, R9, R3, R1   # 0x3832
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3836
        C_MOV            R13, R14   # 0x383a
        MOV_P            R13, 0, R7, R0, R0   # 0x383c
        MOVI             R5, 0   # 0x3840
        SETP_LT_F_NP     P0, R0, R5, R3   # 0x3844
        MOV_P            R13, 0, R2, R0, R0   # 0x3848
        SETP_LT_F_NP     P0, R0, R5, R1   # 0x384c
        MOV_P            R14, 0, R13, R0, R0   # 0x3850
        SHRI             R1, R10, 23   # 0x3854
        MOVI             R2, 0   # 0x3858
        MOVI             R7, 24   # 0x385c
        LD_PRED_LOCAL    1, 32   # 0x3860
        MOV_P            R2, 0, R7, R0, R0   # 0x3864
        SUB              R1, R2, R1, R0   # 0x3868
        SHRI             R2, R12, 23   # 0x386c
        MOVI             R3, 0   # 0x3870
        MOV_P            R3, 2, R7, R0, R0   # 0x3874
        C_SUB            R2, R3   # 0x3878
        C_ADD            R1, R2   # 0x387a
        SHRI             R2, R14, 23   # 0x387c
        C_ADD            R1, R2   # 0x3880
        MOVI             R10, 1   # 0x3882
        SUB              R2, R10, R1, R0   # 0x3886
        SETP_LT_NP       P0, R0, R7, R2   # 0x388a
        ST_PRED_LOCAL    1, 32   # 0x388e
        MOV_P            R2, 0, R7, R0, R0   # 0x3892
        FFMA_F0          R3, R9, R14, R11   # 0x3896
        MOVI48           R7, 8388607   # 0x389a
        C_AND            R7, R14   # 0x38a0
        MOVI48           R14, 2147483647   # 0x38a2
        ADDI             R9, R2, -1   # 0x38a8
        SHL              R9, R10, R9, R0   # 0x38ac
        C_SHL            R10, R2   # 0x38b0
        ADDI             R10, R10, -1   # 0x38b2
        MOVI48           R11, 8388608   # 0x38b6
        C_OR             R11, R7   # 0x38bc
        C_AND            R10, R11   # 0x38be
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x38c0
        ST_PRED_LOCAL    1, 200   # 0x38c4
        SETP_EQ_NP       P0, R0, R10, R9   # 0x38c8
        ST_PRED_LOCAL    1, 204   # 0x38cc
        SHR              R9, R11, R2, R0   # 0x38d0
        ANDI             R2, R9, 1   # 0x38d4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x38d8
        SETP_LT_F_NP     P1, R0, R5, R3   # 0x38dc
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x38e0
        PAND             P0, 2, 0   # 0x38e4
        POR              P0, 1, 0   # 0x38e6
        LD_PRED_LOCAL    2, 200   # 0x38e8
        PAND             P0, 1, 0   # 0x38ec
        ADDI             R1, R1, -127   # 0x38ee
        SHLI             R2, R1, 23   # 0x38f2
        C_OR             R2, R7   # 0x38f6
        LD_PRED_LOCAL    2, 196   # 0x38f8
        POR              P0, 1, 0   # 0x38fc
        MOVI48           R3, 1065353216   # 0x38fe
        C_ADD            R2, R3   # 0x3904
        ADDI_P           R9, 0, R9, 1   # 0x3906
        LD_PRED_LOCAL    1, 32   # 0x390a
        MOV_P            R9, 0, R5, R0, R0   # 0x390e
        MOVI48           R3, 4294967169   # 0x3912
        SETP_LT_NP       P0, R0, R3, R1   # 0x3918
        MOV_P            R9, 0, R2, R0, R0   # 0x391c
        MOVI             R2, 127   # 0x3920
        SETP_LT_NP       P0, R0, R2, R1   # 0x3924
        MOVI48           R3, 2139095040   # 0x3928
        MOV_P            R9, 0, R3, R0, R0   # 0x392e
        SETP_EQ_NP       P0, R0, R6, R3   # 0x3932
        MOV_P            R9, 0, R5, R0, R0   # 0x3936
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x393a
        MOV_P            R9, 1, R5, R0, R0   # 0x393e
        LD_LOCAL         R1, 36   # 0x3942
        C_XOR            R1, R8   # 0x3946
        MOVI48           R2, 2147483648   # 0x3948
        C_AND            R1, R2   # 0x394e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3950
        MOV_P            R9, 1, R3, R0, R0   # 0x3954
        SETP_EQ_NP       P1, R0, R4, R3   # 0x3958
        MOV_P            R9, 1, R3, R0, R0   # 0x395c
        OR               R7, R9, R1, R0   # 0x3960
        C_MOV            R1, R7   # 0x3964
        MOV_P            R1, 0, R14, R0, R0   # 0x3966
        MOV_P            R7, 1, R1, R0, R0   # 0x396a
        OR               R1, R4, R6, R0   # 0x396e
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3972
        SETP_LT_U_NP     P1, R0, R3, R6   # 0x3976
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x397a
        MOV_P            R7, 2, R14, R0, R0   # 0x397e
        MOV_P            R7, 1, R14, R0, R0   # 0x3982
        MOV_P            R7, 0, R14, R0, R0   # 0x3986
        LD_LOCAL         R13, 28   # 0x398a
        LD_LOCAL         R12, 24   # 0x398e
        C_MOV            R6, R0   # 0x3992
L3994:  LD_LOCAL         R0, 136   # 0x3994
        C_FMUL           R0, R7   # 0x3998
        ST_LOCAL         R0, 136   # 0x399a
        LD_LOCAL         R0, 132   # 0x399e
        C_FMUL           R0, R7   # 0x39a2
        ST_LOCAL         R0, 132   # 0x39a4
        LD_LOCAL         R0, 128   # 0x39a8
        C_FMUL           R0, R7   # 0x39ac
        ST_LOCAL         R0, 128   # 0x39ae
        MOVI             R11, 0   # 0x39b2
        MOVI48           R10, 8388608   # 0x39b6
        MOVI48           R5, 1065353216   # 0x39bc
        LD_LOCAL         R8, 80   # 0x39c2
        LD_LOCAL         R9, 84   # 0x39c6
        LD_LOCAL         R1, 108   # 0x39ca
        LD_LOCAL         R3, 148   # 0x39ce
L39d2:  SETP_LT_F_NPI    P0, R0, R3, 0   # 0x39d2
        LD_LOCAL         R2, 116   # 0x39d6
        LD_LOCAL         R3, 120   # 0x39da
        LD_LOCAL         R4, 124   # 0x39de
        BRA_PRED         0, L39ea   # 0x39e2
        MOVI             R11, 0   # 0x39e6
L39ea:  ST_LOCAL         R13, 24   # 0x39ea
        ST_LOCAL         R12, 36   # 0x39ee
        ST_LOCAL         R6, 28   # 0x39f2
L39f6:  ST_LOCAL         R9, 84   # 0x39f6
        ST_LOCAL         R8, 80   # 0x39fa
        LD_LOCAL         R0, 44   # 0x39fe
        C_FADD           R4, R0   # 0x3a02
        LD_LOCAL         R0, 40   # 0x3a04
        C_FADD           R3, R0   # 0x3a08
        C_FADD           R2, R1   # 0x3a0a
        ORI              R0, R11, 4   # 0x3a0c
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x3a10
        BRA_PRED         4, L00a6   # 0x3a14
        LD_LOCAL         R0, 88   # 0x3a18
        C_ADDI           R0, 1   # 0x3a1c
        ST_LOCAL         R0, 88   # 0x3a1e
        SETP_NE_NPI      P0, R0, R0, 8   # 0x3a22
        BRA_PRED         0, L095c   # 0x3a26
        BRA              L00a6   # 0x3a2a
L3a2e:  LD_LOCAL         R0, 192   # 0x3a2e
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3a32
        BRA_PRED         0, L745e   # 0x3a36
        MOVI             R4, 1   # 0x3a3a
        LD_LOCAL         R0, 180   # 0x3a3e
        CVT_F32_S32      R0, R0, R0, R0   # 0x3a42
        ST_LOCAL         R0, 156   # 0x3a46
        LD_LOCAL         R0, 168   # 0x3a4a
        CVT_F32_S32      R0, R0, R0, R0   # 0x3a4e
        ST_LOCAL         R0, 160   # 0x3a52
        MOVI48           R10, 2147483647   # 0x3a56
        MOVI48           R13, 8388608   # 0x3a5c
        MOVI48           R12, 8388607   # 0x3a62
        MOVI48           R8, 1065353216   # 0x3a68
        MOVI             R0, 1   # 0x3a6e
        ST_LOCAL         R0, 184   # 0x3a72
        LD_LOCAL         R1, 188   # 0x3a76
        C_BRA            L3aa4   # 0x3a7a
L3a7c:  LD_LOCAL         R0, 60   # 0x3a7c
        LD_LOCAL         R1, 44   # 0x3a80
        C_ADD            R0, R1   # 0x3a84
        ST_LOCAL         R0, 60   # 0x3a86
        LD_LOCAL         R1, 184   # 0x3a8a
        C_ADDI           R1, 1   # 0x3a8e
        LD_LOCAL         R0, 192   # 0x3a90
        ST_LOCAL         R1, 184   # 0x3a94
        SETP_NE_NP       P0, R0, R1, R0   # 0x3a98
        LD_LOCAL         R1, 188   # 0x3a9c
        BRA_PRED         4, L7462   # 0x3aa0
L3aa4:  SETP_LE_NP       P0, R0, R2, R1   # 0x3aa4
        MOVI             R0, 0   # 0x3aa8
        ST_LOCAL         R0, 44   # 0x3aac
        BRA_PRED         0, L3a7c   # 0x3ab0
        MOVI             R0, 6271   # 0x3ab4
        LD_LOCAL         R1, 184   # 0x3ab8
        C_MUL_LO         R0, R1   # 0x3abc
        C_ADDI           R0, 1   # 0x3abe
        ST_LOCAL         R0, 180   # 0x3ac0
        LD_LOCAL         R9, 188   # 0x3ac4
        MOVI             R0, 0   # 0x3ac8
        ST_LOCAL         R0, 44   # 0x3acc
        C_BRA            L3b18   # 0x3ad0
L3ad2:  MOVI             R0, 2   # 0x3ad2
        LD_GLOBAL        R0, R0, 36   # 0x3ad6
        MOVI             R1, 12   # 0x3ada
        LD_LOCAL         R9, 164   # 0x3ade
        MAD_ACC          R0, R9, R1   # 0x3ae2
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3ae4
        C_FADD           R4, R1   # 0x3ae8
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x3aea
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3aee
        C_FADD           R3, R1   # 0x3af2
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x3af4
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3af8
        C_FADD           R2, R1   # 0x3afc
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3afe
        LD_LOCAL         R0, 172   # 0x3b02
        C_ADD            R9, R0   # 0x3b06
        LD_LOCAL         R2, 176   # 0x3b08
        SETP_LT_NP       P0, R0, R9, R2   # 0x3b0c
        MOVI             R4, 1   # 0x3b10
        BRA_PRED         4, L3a7c   # 0x3b14
L3b18:  LD_LOCAL         R11, 168   # 0x3b18
        SRAI             R0, R11, 31   # 0x3b1c
        XOR              R1, R11, R0, R0   # 0x3b20
        SUB              R0, R1, R0, R0   # 0x3b24
        SRAI             R1, R9, 31   # 0x3b28
        XOR              R2, R9, R1, R0   # 0x3b2c
        SUB              R1, R2, R1, R0   # 0x3b30
        RCP_U32          R2, R0, R0, R0   # 0x3b34
        MUL_LO           R3, R2, R0, R0   # 0x3b38
        C_NEG            R3, R3   # 0x3b3c
        MUL_HI_U         R3, R2, R3, R0   # 0x3b3e
        C_ADD            R2, R3   # 0x3b42
        MUL_HI_U         R2, R1, R2, R0   # 0x3b44
        MUL_LO           R3, R2, R0, R0   # 0x3b48
        C_SUB            R1, R3   # 0x3b4c
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3b4e
        ADDI             R3, R2, 1   # 0x3b52
        MOV_P            R2, 0, R3, R0, R0   # 0x3b56
        SUB              R3, R1, R0, R0   # 0x3b5a
        MOV_P            R1, 0, R3, R0, R0   # 0x3b5e
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3b62
        ADDI             R0, R2, 1   # 0x3b66
        MOV_P            R2, 0, R0, R0, R0   # 0x3b6a
        XOR              R0, R9, R11, R0   # 0x3b6e
        SETP_LT_NPI      P0, R0, R0, 0   # 0x3b72
        C_NEG            R0, R2   # 0x3b76
        MOV_P            R2, 0, R0, R0, R0   # 0x3b78
        MOVI             R0, 9781   # 0x3b7c
        LD_LOCAL         R1, 180   # 0x3b80
        MADLO            R0, R9, R0, R1   # 0x3b84
        SHRI             R1, R0, 16   # 0x3b88
        C_XOR            R0, R1   # 0x3b8c
        XORI             R0, R0, 61   # 0x3b8e
        MULI             R0, R0, 9   # 0x3b92
        SHRI             R1, R0, 4   # 0x3b96
        C_XOR            R0, R1   # 0x3b9a
        MOVI48           R1, 668265261   # 0x3b9c
        C_MUL_LO         R0, R1   # 0x3ba2
        SHRI             R1, R0, 15   # 0x3ba4
        C_XOR            R0, R1   # 0x3ba8
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x3baa
        MOVI             R1, 1   # 0x3bae
        MOV_P            R1, 0, R0, R0, R0   # 0x3bb2
        LD_LOCAL         R3, 156   # 0x3bb6
        FABS_F0          R0, R3, R0, R0   # 0x3bba
        MOVI48           R6, 1266679808   # 0x3bbe
        C_FMUL           R0, R6   # 0x3bc4
        AND              R4, R3, R10, R0   # 0x3bc6
        ST_LOCAL         R4, 12   # 0x3bca
        SETP_LT_U_NP     P0, R0, R4, R13   # 0x3bce
        ST_PRED_LOCAL    1, 32   # 0x3bd2
        MOV_P            R4, 0, R0, R0, R0   # 0x3bd6
        ST_LOCAL         R4, 40   # 0x3bda
        AND              R0, R4, R12, R0   # 0x3bde
        OR               R3, R0, R8, R0   # 0x3be2
        RCP_F32          R0, R3, R0, R0   # 0x3be6
        FNEG_F0          R8, R3, R0, R0   # 0x3bea
        MOVI48           R5, 1065353216   # 0x3bee
        FFMA_F0          R4, R8, R0, R5   # 0x3bf4
        FFMA_ACC_F0      R0, R0, R4   # 0x3bf8
        SHLI             R4, R1, 13   # 0x3bfa
        C_XOR            R1, R4   # 0x3bfe
        FFMA_F0          R4, R8, R0, R5   # 0x3c00
        FFMA_ACC_F0      R0, R0, R4   # 0x3c04
        SHRI             R4, R1, 17   # 0x3c06
        C_XOR            R1, R4   # 0x3c0a
        SHLI             R4, R1, 5   # 0x3c0c
        C_XOR            R4, R1   # 0x3c10
        SHLI             R1, R4, 13   # 0x3c12
        C_XOR            R1, R4   # 0x3c16
        SHRI             R5, R1, 17   # 0x3c18
        C_XOR            R1, R5   # 0x3c1c
        SHLI             R5, R1, 5   # 0x3c1e
        C_XOR            R1, R5   # 0x3c22
        ST_LOCAL         R1, 140   # 0x3c24
        SHRI             R1, R1, 8   # 0x3c28
        CVT_F32_U32      R1, R1, R0, R0   # 0x3c2c
        MOVI48           R5, 864026624   # 0x3c30
        C_FMUL           R1, R5   # 0x3c36
        CVT_F32_S32      R5, R2, R0, R0   # 0x3c38
        C_FADD           R5, R1   # 0x3c3c
        ST_LOCAL         R5, 24   # 0x3c3e
        FABS_F0          R1, R5, R0, R0   # 0x3c42
        C_FMUL           R1, R6   # 0x3c46
        AND              R7, R5, R10, R0   # 0x3c48
        ST_LOCAL         R7, 20   # 0x3c4c
        SETP_LT_U_NP     P0, R0, R7, R13   # 0x3c50
        ST_PRED_LOCAL    1, 208   # 0x3c54
        C_MOV            R13, R7   # 0x3c58
        MOV_P            R13, 0, R1, R0, R0   # 0x3c5a
        AND              R1, R13, R12, R0   # 0x3c5e
        MOVI48           R5, 1065353216   # 0x3c62
        OR               R12, R1, R5, R0   # 0x3c68
        FMUL             R1, R12, R0, R0   # 0x3c6c
        FFMA_F0          R5, R8, R1, R12   # 0x3c70
        FFMA_ACC_F0      R1, R5, R0   # 0x3c74
        LD_LOCAL         R5, 160   # 0x3c76
        FABS_F0          R0, R5, R0, R0   # 0x3c7a
        C_FMUL           R0, R6   # 0x3c7e
        AND              R6, R5, R10, R0   # 0x3c80
        ST_LOCAL         R6, 16   # 0x3c84
        MOVI48           R5, 8388608   # 0x3c88
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x3c8e
        ST_PRED_LOCAL    1, 200   # 0x3c92
        MOV_P            R6, 0, R0, R0, R0   # 0x3c96
        ST_LOCAL         R6, 48   # 0x3c9a
        MOVI48           R0, 8388607   # 0x3c9e
        C_AND            R0, R6   # 0x3ca4
        MOVI48           R5, 1065353216   # 0x3ca6
        OR               R6, R0, R5, R0   # 0x3cac
        RCP_F32          R5, R6, R0, R0   # 0x3cb0
        FNEG_F0          R7, R6, R0, R0   # 0x3cb4
        MOVI48           R0, 1065353216   # 0x3cb8
        FFMA_F0          R10, R7, R5, R0   # 0x3cbe
        FFMA_ACC_F0      R5, R5, R10   # 0x3cc2
        FFMA_F0          R10, R7, R5, R0   # 0x3cc4
        MOVI48           R0, 1266679808   # 0x3cc8
        FFMA_F0          R14, R5, R10, R5   # 0x3cce
        C_SHRI           R4, 8   # 0x3cd2
        CVT_F32_U32      R4, R4, R0, R0   # 0x3cd4
        MOVI48           R5, 864026624   # 0x3cd8
        C_FMUL           R4, R5   # 0x3cde
        C_MUL_LO         R2, R11   # 0x3ce0
        ST_LOCAL         R9, 164   # 0x3ce2
        SUB              R2, R9, R2, R0   # 0x3ce6
        CVT_F32_S32      R5, R2, R0, R0   # 0x3cea
        C_FADD           R5, R4   # 0x3cee
        ST_LOCAL         R5, 36   # 0x3cf0
        FABS_F0          R2, R5, R0, R0   # 0x3cf4
        C_FMUL           R2, R0   # 0x3cf8
        MOVI48           R0, 2147483647   # 0x3cfa
        AND              R11, R5, R0, R0   # 0x3d00
        ST_LOCAL         R11, 28   # 0x3d04
        MOVI48           R0, 8388608   # 0x3d08
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x3d0e
        ST_PRED_LOCAL    1, 204   # 0x3d12
        MOV_P            R11, 0, R2, R0, R0   # 0x3d16
        MOVI48           R0, 8388607   # 0x3d1a
        AND              R2, R11, R0, R0   # 0x3d20
        MOVI48           R0, 1065353216   # 0x3d24
        OR               R10, R2, R0, R0   # 0x3d2a
        FMUL             R2, R10, R14, R0   # 0x3d2e
        FFMA_F0          R5, R7, R2, R10   # 0x3d32
        FFMA_F0          R14, R5, R14, R2   # 0x3d36
        ADDI             R5, R1, -1   # 0x3d3a
        FSUB             R0, R1, R5, R0   # 0x3d3e
        MOVI48           R2, 1056964608   # 0x3d42
        C_FMUL           R0, R2   # 0x3d48
        MOVI48           R9, 1056964608   # 0x3d4a
        FFMA_F0          R2, R8, R1, R12   # 0x3d50
        FFMA_F0          R0, R3, R0, R2   # 0x3d54
        ANDI             R3, R1, 1   # 0x3d58
        SETP_NE_NPI      P2, R0, R3, 0   # 0x3d5c
        C_MOV            R3, R1   # 0x3d60
        MOV_P            R3, 2, R5, R0, R0   # 0x3d62
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x3d66
        C_MOV            R4, R1   # 0x3d6a
        MOV_P            R4, 1, R3, R0, R0   # 0x3d6c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3d70
        MOV_P            R4, 1, R5, R0, R0   # 0x3d74
        ADDI             R0, R14, -1   # 0x3d78
        FSUB             R5, R14, R0, R0   # 0x3d7c
        C_FMUL           R5, R9   # 0x3d80
        FFMA_F0          R3, R7, R14, R10   # 0x3d82
        FFMA_F0          R5, R6, R5, R3   # 0x3d86
        ANDI             R6, R14, 1   # 0x3d8a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x3d8e
        C_MOV            R6, R14   # 0x3d92
        MOV_P            R6, 1, R0, R0, R0   # 0x3d94
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3d98
        C_MOV            R9, R14   # 0x3d9c
        MOV_P            R9, 0, R6, R0, R0   # 0x3d9e
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x3da2
        MOV_P            R9, 0, R0, R0, R0   # 0x3da6
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3daa
        C_MOV            R0, R1   # 0x3dae
        MOV_P            R0, 0, R4, R0, R0   # 0x3db0
        ADDI             R4, R1, 1   # 0x3db4
        FSUB             R1, R4, R1, R0   # 0x3db8
        C_MOV            R5, R0   # 0x3dbc
        MOV_P            R5, 2, R4, R0, R0   # 0x3dbe
        MOVI48           R6, 1056964608   # 0x3dc2
        C_FMUL           R1, R6   # 0x3dc8
        FFMA_F0          R1, R8, R1, R2   # 0x3dca
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3dce
        C_MOV            R6, R0   # 0x3dd2
        MOV_P            R6, 0, R5, R0, R0   # 0x3dd4
        MOVI             R5, 0   # 0x3dd8
        SETP_LT_F_NP     P0, R0, R5, R1   # 0x3ddc
        MOV_P            R6, 0, R4, R0, R0   # 0x3de0
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3de4
        C_MOV            R1, R14   # 0x3de8
        MOV_P            R1, 0, R9, R0, R0   # 0x3dea
        ADDI             R4, R14, 1   # 0x3dee
        FSUB             R5, R4, R14, R0   # 0x3df2
        C_MOV            R9, R1   # 0x3df6
        MOV_P            R9, 1, R4, R0, R0   # 0x3df8
        MOVI48           R14, 1056964608   # 0x3dfc
        C_FMUL           R5, R14   # 0x3e02
        FFMA_F0          R5, R7, R5, R3   # 0x3e04
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3e08
        C_MOV            R14, R1   # 0x3e0c
        MOV_P            R14, 0, R9, R0, R0   # 0x3e0e
        MOVI             R9, 0   # 0x3e12
        SETP_LT_F_NP     P0, R0, R9, R5   # 0x3e16
        MOV_P            R14, 0, R4, R0, R0   # 0x3e1a
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x3e1e
        MOV_P            R0, 0, R6, R0, R0   # 0x3e22
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x3e26
        MOV_P            R1, 0, R14, R0, R0   # 0x3e2a
        LD_LOCAL         R2, 40   # 0x3e2e
        SHRI             R2, R2, 23   # 0x3e32
        MOVI             R3, 0   # 0x3e36
        MOVI             R14, 24   # 0x3e3a
        LD_PRED_LOCAL    1, 32   # 0x3e3e
        MOV_P            R3, 0, R14, R0, R0   # 0x3e42
        SUB              R2, R3, R2, R0   # 0x3e46
        SHRI             R3, R13, 23   # 0x3e4a
        MOVI48           R9, 8388608   # 0x3e4e
        MOVI             R4, 0   # 0x3e54
        LD_PRED_LOCAL    1, 208   # 0x3e58
        MOV_P            R4, 0, R14, R0, R0   # 0x3e5c
        C_SUB            R3, R4   # 0x3e60
        C_ADD            R2, R3   # 0x3e62
        SHRI             R3, R0, 23   # 0x3e64
        C_ADD            R2, R3   # 0x3e68
        FFMA_F0          R3, R8, R0, R12   # 0x3e6a
        MOVI48           R12, 8388607   # 0x3e6e
        MOVI             R6, 1   # 0x3e74
        SUB              R4, R6, R2, R0   # 0x3e78
        SETP_LT_NP       P0, R0, R14, R4   # 0x3e7c
        ST_PRED_LOCAL    1, 32   # 0x3e80
        MOV_P            R4, 0, R14, R0, R0   # 0x3e84
        ADDI             R5, R4, -1   # 0x3e88
        SHL              R5, R6, R5, R0   # 0x3e8c
        C_SHL            R6, R4   # 0x3e90
        ADDI             R6, R6, -1   # 0x3e92
        C_AND            R0, R12   # 0x3e96
        OR               R8, R0, R9, R0   # 0x3e98
        MOVI48           R14, 8388608   # 0x3e9c
        C_AND            R6, R8   # 0x3ea2
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x3ea4
        ST_PRED_LOCAL    1, 208   # 0x3ea8
        SETP_EQ_NP       P2, R0, R6, R5   # 0x3eac
        SHR              R6, R8, R4, R0   # 0x3eb0
        ANDI             R4, R6, 1   # 0x3eb4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3eb8
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x3ebc
        PAND             P0, 1, 0   # 0x3ec0
        MOVI             R4, 0   # 0x3ec2
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x3ec6
        POR              P0, 1, 0   # 0x3eca
        PAND             P0, 2, 0   # 0x3ecc
        ADDI             R2, R2, -127   # 0x3ece
        SHLI             R3, R2, 23   # 0x3ed2
        C_OR             R0, R3   # 0x3ed6
        LD_PRED_LOCAL    2, 204   # 0x3ed8
        POR              P0, 1, 0   # 0x3edc
        ADDI_P           R6, 0, R6, 1   # 0x3ede
        LD_PRED_LOCAL    1, 32   # 0x3ee2
        MOV_P            R6, 0, R4, R0, R0   # 0x3ee6
        MOVI48           R3, 1065353216   # 0x3eea
        C_ADD            R0, R3   # 0x3ef0
        MOVI48           R3, 4294967169   # 0x3ef2
        SETP_LT_NP       P0, R0, R3, R2   # 0x3ef8
        MOVI48           R13, 4294967169   # 0x3efc
        MOV_P            R6, 0, R0, R0, R0   # 0x3f02
        LD_LOCAL         R0, 48   # 0x3f06
        SHRI             R0, R0, 23   # 0x3f0a
        MOVI             R3, 0   # 0x3f0e
        MOVI             R8, 24   # 0x3f12
        LD_PRED_LOCAL    1, 200   # 0x3f16
        MOV_P            R3, 0, R8, R0, R0   # 0x3f1a
        SUB              R0, R3, R0, R0   # 0x3f1e
        SHRI             R3, R11, 23   # 0x3f22
        LD_PRED_LOCAL    1, 204   # 0x3f26
        MOV_P            R4, 0, R8, R0, R0   # 0x3f2a
        C_SUB            R3, R4   # 0x3f2e
        C_ADD            R0, R3   # 0x3f30
        SHRI             R3, R1, 23   # 0x3f32
        C_ADD            R3, R0   # 0x3f36
        FFMA_F0          R4, R7, R1, R10   # 0x3f38
        MOVI48           R10, 2147483647   # 0x3f3c
        MOVI             R7, 1   # 0x3f42
        SUB              R0, R7, R3, R0   # 0x3f46
        SETP_LT_NP       P0, R0, R8, R0   # 0x3f4a
        ST_PRED_LOCAL    1, 32   # 0x3f4e
        MOV_P            R0, 0, R8, R0, R0   # 0x3f52
        ADDI             R5, R0, -1   # 0x3f56
        SHL              R5, R7, R5, R0   # 0x3f5a
        C_SHL            R7, R0   # 0x3f5e
        ADDI             R7, R7, -1   # 0x3f60
        C_AND            R1, R12   # 0x3f64
        OR               R8, R1, R14, R0   # 0x3f66
        C_AND            R7, R8   # 0x3f6a
        SETP_LT_U_NP     P0, R0, R5, R7   # 0x3f6c
        ST_PRED_LOCAL    1, 200   # 0x3f70
        SETP_EQ_NP       P2, R0, R7, R5   # 0x3f74
        SHR              R0, R8, R0, R0   # 0x3f78
        ANDI             R5, R0, 1   # 0x3f7c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x3f80
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x3f84
        PAND             P0, 1, 0   # 0x3f88
        MOVI             R8, 0   # 0x3f8a
        SETP_LT_F_NP     P1, R0, R8, R4   # 0x3f8e
        POR              P0, 1, 0   # 0x3f92
        PAND             P0, 2, 0   # 0x3f94
        ADDI             R3, R3, -127   # 0x3f96
        SHLI             R4, R3, 23   # 0x3f9a
        C_OR             R1, R4   # 0x3f9e
        LD_PRED_LOCAL    2, 196   # 0x3fa0
        POR              P0, 1, 0   # 0x3fa4
        ADDI_P           R0, 0, R0, 1   # 0x3fa6
        LD_PRED_LOCAL    1, 32   # 0x3faa
        MOV_P            R0, 0, R8, R0, R0   # 0x3fae
        MOVI48           R4, 1065353216   # 0x3fb2
        C_ADD            R1, R4   # 0x3fb8
        SETP_LT_NP       P0, R0, R13, R3   # 0x3fba
        MOV_P            R0, 0, R1, R0, R0   # 0x3fbe
        LD_LOCAL         R1, 156   # 0x3fc2
        LD_LOCAL         R4, 24   # 0x3fc6
        C_XOR            R1, R4   # 0x3fca
        MOVI             R4, 127   # 0x3fcc
        SETP_LT_NP       P0, R0, R4, R2   # 0x3fd0
        MOVI             R7, 127   # 0x3fd4
        MOVI48           R13, 2139095040   # 0x3fd8
        MOV_P            R6, 0, R13, R0, R0   # 0x3fde
        LD_LOCAL         R4, 12   # 0x3fe2
        SETP_EQ_NP       P0, R0, R4, R13   # 0x3fe6
        MOV_P            R6, 0, R8, R0, R0   # 0x3fea
        LD_LOCAL         R5, 20   # 0x3fee
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3ff2
        MOV_P            R6, 1, R8, R0, R0   # 0x3ff6
        MOVI             R9, 0   # 0x3ffa
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3ffe
        MOV_P            R6, 1, R13, R0, R0   # 0x4002
        MOVI48           R2, 2147483648   # 0x4006
        C_AND            R1, R2   # 0x400c
        MOVI48           R8, 2147483648   # 0x400e
        SETP_EQ_NP       P1, R0, R5, R13   # 0x4014
        MOV_P            R6, 1, R13, R0, R0   # 0x4018
        C_OR             R1, R6   # 0x401c
        C_MOV            R2, R1   # 0x401e
        MOV_P            R2, 0, R10, R0, R0   # 0x4020
        MOV_P            R1, 1, R2, R0, R0   # 0x4024
        LD_LOCAL         R2, 160   # 0x4028
        LD_LOCAL         R6, 36   # 0x402c
        C_XOR            R2, R6   # 0x4030
        SETP_LT_NP       P0, R0, R7, R3   # 0x4032
        MOV_P            R0, 0, R13, R0, R0   # 0x4036
        LD_LOCAL         R6, 16   # 0x403a
        SETP_EQ_NP       P0, R0, R6, R13   # 0x403e
        MOV_P            R0, 0, R9, R0, R0   # 0x4042
        LD_LOCAL         R7, 28   # 0x4046
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x404a
        MOV_P            R0, 1, R9, R0, R0   # 0x404e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x4052
        MOV_P            R0, 1, R13, R0, R0   # 0x4056
        C_AND            R2, R8   # 0x405a
        SETP_EQ_NP       P1, R0, R7, R13   # 0x405c
        MOV_P            R0, 1, R13, R0, R0   # 0x4060
        OR               R11, R0, R2, R0   # 0x4064
        C_MOV            R0, R11   # 0x4068
        MOV_P            R0, 0, R10, R0, R0   # 0x406a
        MOV_P            R11, 1, R0, R0, R0   # 0x406e
        OR               R0, R5, R4, R0   # 0x4072
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x4076
        MOV_P            R1, 0, R10, R0, R0   # 0x407a
        SETP_LT_U_NP     P0, R0, R13, R4   # 0x407e
        MOV_P            R1, 0, R10, R0, R0   # 0x4082
        SETP_LT_U_NP     P0, R0, R13, R5   # 0x4086
        MOV_P            R1, 0, R10, R0, R0   # 0x408a
        OR               R0, R7, R6, R0   # 0x408e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x4092
        MOV_P            R11, 0, R10, R0, R0   # 0x4096
        SETP_LT_U_NP     P0, R0, R13, R6   # 0x409a
        MOV_P            R11, 0, R10, R0, R0   # 0x409e
        SETP_LT_U_NP     P0, R0, R13, R7   # 0x40a2
        MOV_P            R11, 0, R10, R0, R0   # 0x40a6
        C_FADD           R11, R11   # 0x40aa
        MOVI48           R0, 3212836864   # 0x40ac
        C_FADD           R11, R0   # 0x40b2
        C_FADD           R1, R1   # 0x40b4
        MOVI48           R2, 1065353216   # 0x40b6
        FSUB             R14, R2, R1, R0   # 0x40bc
        MOVI48           R0, 1056964608   # 0x40c0
        C_FMUL           R14, R0   # 0x40c6
        C_FMUL           R11, R0   # 0x40c8
        MOVI48           R6, 1056964608   # 0x40ca
        FMUL             R0, R11, R11, R0   # 0x40d0
        FFMA_F0          R1, R14, R14, R0   # 0x40d4
        C_FADD           R1, R2   # 0x40d8
        MOVI48           R8, 1266679808   # 0x40da
        FMUL             R0, R1, R8, R0   # 0x40e0
        MOVI48           R7, 8388608   # 0x40e4
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x40ea
        C_MOV            R2, R1   # 0x40ee
        MOV_P            R2, 0, R0, R0, R0   # 0x40f0
        MOVI             R0, 0   # 0x40f4
        MOVI             R3, 24   # 0x40f8
        MOV_P            R0, 0, R3, R0, R0   # 0x40fc
        SHRI             R3, R2, 23   # 0x4100
        SUB              R0, R3, R0, R0   # 0x4104
        C_AND            R2, R12   # 0x4108
        ADDI             R0, R0, -127   # 0x410a
        ANDI             R3, R0, 1   # 0x410e
        SHLI             R3, R3, 23   # 0x4112
        C_OR             R2, R3   # 0x4116
        MOVI48           R3, 1065353216   # 0x4118
        C_ADD            R2, R3   # 0x411e
        RSQRT_F32        R3, R2, R0, R0   # 0x4120
        FMUL             R4, R2, R3, R0   # 0x4124
        C_FMUL           R3, R6   # 0x4128
        FNEG_F0          R5, R4, R0, R0   # 0x412a
        FFMA_F0          R5, R5, R3, R6   # 0x412e
        MOVI48           R9, 1056964608   # 0x4132
        FFMA_ACC_F0      R4, R4, R5   # 0x4138
        FNEG_F0          R6, R4, R0, R0   # 0x413a
        FFMA_ACC_F0      R2, R6, R4   # 0x413e
        FFMA_ACC_F0      R3, R3, R5   # 0x4140
        FFMA_F0          R2, R2, R3, R4   # 0x4142
        ANDI             R0, R0, 1022   # 0x4146
        SHLI             R0, R0, 22   # 0x414a
        C_ADD            R0, R2   # 0x414e
        SETP_EQ_NP       P0, R0, R1, R13   # 0x4150
        MOV_P            R0, 0, R1, R0, R0   # 0x4154
        AND              R2, R1, R10, R0   # 0x4158
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x415c
        MOV_P            R0, 0, R1, R0, R0   # 0x4160
        SETP_LT_NPI      P0, R0, R1, 0   # 0x4164
        C_MOV            R1, R0   # 0x4168
        MOV_P            R1, 0, R10, R0, R0   # 0x416a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x416e
        MOV_P            R0, 0, R1, R0, R0   # 0x4172
        SETP_LT_U_NP     P0, R0, R13, R2   # 0x4176
        MOV_P            R0, 0, R10, R0, R0   # 0x417a
        AND              R1, R0, R10, R0   # 0x417e
        FMUL             R2, R1, R8, R0   # 0x4182
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x4186
        C_MOV            R3, R1   # 0x418a
        MOV_P            R3, 1, R2, R0, R0   # 0x418c
        AND              R2, R3, R12, R0   # 0x4190
        MOVI48           R4, 1065353216   # 0x4194
        C_OR             R4, R2   # 0x419a
        RCP_F32          R5, R4, R0, R0   # 0x419c
        FNEG_F0          R2, R4, R0, R0   # 0x41a0
        MOVI48           R8, 1065353216   # 0x41a4
        FFMA_F0          R6, R2, R5, R8   # 0x41aa
        FFMA_ACC_F0      R5, R5, R6   # 0x41ae
        FFMA_F0          R6, R2, R5, R8   # 0x41b0
        FFMA_ACC_F0      R5, R5, R6   # 0x41b4
        FFMA_F0          R6, R2, R5, R8   # 0x41b6
        FFMA_ACC_F0      R5, R6, R5   # 0x41ba
        ADDI             R6, R5, -1   # 0x41bc
        FSUB             R7, R5, R6, R0   # 0x41c0
        C_FMUL           R7, R9   # 0x41c4
        FFMA_ACC_F0      R8, R2, R5   # 0x41c6
        FFMA_F0          R4, R4, R7, R8   # 0x41c8
        ANDI             R7, R5, 1   # 0x41cc
        SETP_NE_NPI      P0, R0, R7, 0   # 0x41d0
        C_MOV            R7, R5   # 0x41d4
        MOV_P            R7, 0, R6, R0, R0   # 0x41d6
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x41da
        C_MOV            R9, R5   # 0x41de
        MOV_P            R9, 2, R7, R0, R0   # 0x41e0
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x41e4
        MOV_P            R9, 2, R6, R0, R0   # 0x41e8
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x41ec
        C_MOV            R4, R5   # 0x41f0
        MOV_P            R4, 2, R9, R0, R0   # 0x41f2
        ADDI             R6, R5, 1   # 0x41f6
        FSUB             R5, R6, R5, R0   # 0x41fa
        MOVI48           R7, 1056964608   # 0x41fe
        C_FMUL           R5, R7   # 0x4204
        C_MOV            R7, R4   # 0x4206
        MOV_P            R7, 0, R6, R0, R0   # 0x4208
        FFMA_F0          R5, R2, R5, R8   # 0x420c
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x4210
        C_MOV            R9, R4   # 0x4214
        MOV_P            R9, 0, R7, R0, R0   # 0x4216
        MOVI             R7, 0   # 0x421a
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x421e
        MOV_P            R9, 0, R6, R0, R0   # 0x4222
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x4226
        MOV_P            R4, 0, R9, R0, R0   # 0x422a
        SHRI             R3, R3, 23   # 0x422e
        MOVI             R5, 0   # 0x4232
        MOVI             R6, 24   # 0x4236
        MOV_P            R5, 1, R6, R0, R0   # 0x423a
        SUB              R3, R5, R3, R0   # 0x423e
        SHRI             R5, R4, 23   # 0x4242
        C_ADD            R5, R3   # 0x4246
        MOVI48           R3, 4294967170   # 0x4248
        C_SUB            R3, R5   # 0x424e
        SETP_LT_NP       P0, R0, R6, R3   # 0x4250
        ST_PRED_LOCAL    1, 32   # 0x4254
        MOVI             R6, 24   # 0x4258
        MOV_P            R3, 0, R6, R0, R0   # 0x425c
        ADDI             R6, R3, -1   # 0x4260
        MOVI             R7, 1   # 0x4264
        SHL              R6, R7, R6, R0   # 0x4268
        C_SHL            R7, R3   # 0x426c
        AND              R8, R4, R12, R0   # 0x426e
        MOVI48           R9, 8388608   # 0x4272
        C_OR             R9, R8   # 0x4278
        SHR              R3, R9, R3, R0   # 0x427a
        ADDI             R7, R7, -1   # 0x427e
        C_AND            R7, R9   # 0x4282
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x4284
        ST_PRED_LOCAL    1, 200   # 0x4288
        SETP_EQ_NP       P2, R0, R7, R6   # 0x428c
        SHLI             R6, R5, 23   # 0x4290
        C_OR             R6, R8   # 0x4294
        MOVI48           R8, 1065353216   # 0x4296
        MOVI48           R7, 1065353216   # 0x429c
        ST_LOCAL         R7, 128   # 0x42a2
        FFMA_F0          R2, R2, R4, R7   # 0x42a6
        ANDI             R4, R3, 1   # 0x42aa
        SETP_NE_NPI      P0, R0, R4, 0   # 0x42ae
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x42b2
        PAND             P0, 1, 0   # 0x42b6
        MOVI             R4, 0   # 0x42b8
        SETP_LT_F_NP     P1, R0, R4, R2   # 0x42bc
        POR              P0, 1, 0   # 0x42c0
        PAND             P0, 2, 0   # 0x42c2
        ADD              R2, R6, R8, R0   # 0x42c4
        LD_PRED_LOCAL    2, 196   # 0x42c8
        POR              P0, 1, 0   # 0x42cc
        ADDI_P           R3, 0, R3, 1   # 0x42ce
        LD_PRED_LOCAL    1, 32   # 0x42d2
        MOV_P            R3, 0, R4, R0, R0   # 0x42d6
        MOVI             R6, 0   # 0x42da
        MOVI48           R4, 4294967169   # 0x42de
        SETP_LT_NP       P0, R0, R4, R5   # 0x42e4
        MOV_P            R3, 0, R2, R0, R0   # 0x42e8
        MOVI             R2, 127   # 0x42ec
        SETP_LT_NP       P0, R0, R2, R5   # 0x42f0
        MOV_P            R3, 0, R13, R0, R0   # 0x42f4
        SETP_EQ_NP       P0, R0, R1, R13   # 0x42f8
        MOV_P            R3, 0, R6, R0, R0   # 0x42fc
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4300
        MOV_P            R3, 0, R13, R0, R0   # 0x4304
        SETP_LT_U_NP     P0, R0, R13, R1   # 0x4308
        MOVI48           R13, 8388608   # 0x430c
        MOVI48           R1, 2147483648   # 0x4312
        C_AND            R0, R1   # 0x4318
        C_OR             R0, R3   # 0x431a
        MOV_P            R0, 0, R10, R0, R0   # 0x431c
        MOVI48           R1, 1080452710   # 0x4320
        ST_LOCAL         R1, 12   # 0x4326
        C_FMUL           R14, R0   # 0x432a
        ST_LOCAL         R14, 24   # 0x432c
        C_FMUL           R11, R0   # 0x4330
        ST_LOCAL         R11, 28   # 0x4332
        FNEG_F0          R11, R0, R0, R0   # 0x4336
        MOVI             R2, 0   # 0x433a
        MOVI             R3, 0   # 0x433e
        MOVI             R4, 0   # 0x4342
        MOVI             R0, 0   # 0x4346
        ST_LOCAL         R0, 16   # 0x434a
        ST_LOCAL         R0, 20   # 0x434e
        MOVI48           R0, 1065353216   # 0x4352
        ST_LOCAL         R0, 132   # 0x4358
        ST_LOCAL         R0, 136   # 0x435c
        MOVI             R0, 0   # 0x4360
        ST_LOCAL         R0, 88   # 0x4364
L4368:  ST_LOCAL         R11, 36   # 0x4368
        ST_LOCAL         R4, 112   # 0x436c
        ST_LOCAL         R3, 108   # 0x4370
        ST_LOCAL         R2, 104   # 0x4374
        LD_LOCAL         R0, 24   # 0x4378
        ST_LOCAL         R0, 24   # 0x437c
        FABS_F0          R1, R0, R0, R0   # 0x4380
        MOVI48           R8, 1266679808   # 0x4384
        C_FMUL           R1, R8   # 0x438a
        AND              R2, R0, R10, R0   # 0x438c
        ST_LOCAL         R2, 68   # 0x4390
        SETP_LT_U_NP     P0, R0, R2, R13   # 0x4394
        ST_PRED_LOCAL    1, 200   # 0x4398
        ST_LOCAL         R1, 120   # 0x439c
        MOV_P            R2, 0, R1, R0, R0   # 0x43a0
        ST_LOCAL         R2, 52   # 0x43a4
        AND              R0, R2, R12, R0   # 0x43a8
        MOVI48           R4, 1065353216   # 0x43ac
        C_OR             R0, R4   # 0x43b2
        RCP_F32          R1, R0, R0, R0   # 0x43b4
        MOVI48           R9, 8388608   # 0x43b8
        FNEG_F0          R13, R0, R0, R0   # 0x43be
        FFMA_F0          R2, R13, R1, R4   # 0x43c2
        FFMA_ACC_F0      R1, R1, R2   # 0x43c6
        FFMA_F0          R2, R13, R1, R4   # 0x43c8
        FFMA_ACC_F0      R1, R1, R2   # 0x43cc
        FFMA_F0          R2, R13, R1, R4   # 0x43ce
        FFMA_ACC_F0      R1, R2, R1   # 0x43d2
        ADDI             R2, R1, -1   # 0x43d4
        FSUB             R3, R1, R2, R0   # 0x43d8
        MOVI48           R5, 1056964608   # 0x43dc
        C_FMUL           R3, R5   # 0x43e2
        MOVI48           R7, 1056964608   # 0x43e4
        MOVI48           R14, 2147483647   # 0x43ea
        FFMA_F0          R10, R13, R1, R4   # 0x43f0
        FFMA_F0          R0, R0, R3, R10   # 0x43f4
        ANDI             R3, R1, 1   # 0x43f8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x43fc
        C_MOV            R3, R1   # 0x4400
        MOV_P            R3, 0, R2, R0, R0   # 0x4402
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x4406
        C_MOV            R6, R1   # 0x440a
        MOV_P            R6, 1, R3, R0, R0   # 0x440c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4410
        MOV_P            R6, 1, R2, R0, R0   # 0x4414
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x4418
        C_MOV            R5, R1   # 0x441c
        MOV_P            R5, 1, R6, R0, R0   # 0x441e
        ADDI             R0, R1, 1   # 0x4422
        FSUB             R1, R0, R1, R0   # 0x4426
        C_MOV            R2, R5   # 0x442a
        MOV_P            R2, 0, R0, R0, R0   # 0x442c
        C_FMUL           R1, R7   # 0x4430
        MOVI48           R4, 1056964608   # 0x4432
        FFMA_F0          R1, R13, R1, R10   # 0x4438
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x443c
        MOVI48           R3, 8388607   # 0x4440
        C_MOV            R12, R5   # 0x4446
        MOV_P            R12, 0, R2, R0, R0   # 0x4448
        MOVI             R2, 0   # 0x444c
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4450
        MOV_P            R12, 0, R0, R0, R0   # 0x4454
        LD_LOCAL         R0, 28   # 0x4458
        ST_LOCAL         R0, 28   # 0x445c
        FABS_F0          R1, R0, R0, R0   # 0x4460
        C_FMUL           R1, R8   # 0x4464
        AND              R2, R0, R14, R0   # 0x4466
        ST_LOCAL         R2, 72   # 0x446a
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x446e
        ST_PRED_LOCAL    1, 32   # 0x4472
        ST_LOCAL         R1, 124   # 0x4476
        MOV_P            R2, 0, R1, R0, R0   # 0x447a
        ST_LOCAL         R2, 48   # 0x447e
        AND              R0, R2, R3, R0   # 0x4482
        MOVI48           R3, 1065353216   # 0x4486
        C_OR             R0, R3   # 0x448c
        RCP_F32          R1, R0, R0, R0   # 0x448e
        FNEG_F0          R7, R0, R0, R0   # 0x4492
        ST_LOCAL         R7, 40   # 0x4496
        FFMA_F0          R2, R7, R1, R3   # 0x449a
        FFMA_ACC_F0      R1, R1, R2   # 0x449e
        FFMA_F0          R2, R7, R1, R3   # 0x44a0
        FFMA_ACC_F0      R1, R1, R2   # 0x44a4
        FFMA_F0          R2, R7, R1, R3   # 0x44a6
        FFMA_F0          R6, R2, R1, R1   # 0x44aa
        ADDI             R2, R6, -1   # 0x44ae
        FSUB             R1, R6, R2, R0   # 0x44b2
        C_FMUL           R1, R4   # 0x44b6
        FFMA_F0          R7, R7, R6, R3   # 0x44b8
        LD_LOCAL         R9, 40   # 0x44bc
        FFMA_F0          R0, R0, R1, R7   # 0x44c0
        ANDI             R1, R6, 1   # 0x44c4
        SETP_NE_NPI      P1, R0, R1, 0   # 0x44c8
        C_MOV            R9, R6   # 0x44cc
        MOV_P            R9, 1, R2, R0, R0   # 0x44ce
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x44d2
        C_MOV            R1, R6   # 0x44d6
        MOV_P            R1, 0, R9, R0, R0   # 0x44d8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x44dc
        MOV_P            R1, 0, R2, R0, R0   # 0x44e0
        FABS_F0          R2, R11, R0, R0   # 0x44e4
        C_FMUL           R2, R8   # 0x44e8
        AND              R4, R11, R14, R0   # 0x44ea
        ST_LOCAL         R4, 64   # 0x44ee
        MOVI48           R0, 8388608   # 0x44f2
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x44f8
        ST_PRED_LOCAL    1, 204   # 0x44fc
        ST_LOCAL         R2, 116   # 0x4500
        MOV_P            R4, 0, R2, R0, R0   # 0x4504
        ST_LOCAL         R4, 56   # 0x4508
        MOVI48           R0, 8388607   # 0x450c
        C_AND            R0, R4   # 0x4512
        C_OR             R0, R3   # 0x4514
        RCP_F32          R2, R0, R0, R0   # 0x4516
        FNEG_F0          R11, R0, R0, R0   # 0x451a
        FFMA_F0          R9, R11, R2, R3   # 0x451e
        FFMA_ACC_F0      R2, R2, R9   # 0x4522
        FFMA_F0          R9, R11, R2, R3   # 0x4524
        FFMA_ACC_F0      R2, R2, R9   # 0x4528
        FFMA_F0          R9, R11, R2, R3   # 0x452a
        FFMA_F0          R14, R9, R2, R2   # 0x452e
        ADDI             R9, R14, -1   # 0x4532
        MOVI48           R2, 1065353216   # 0x4536
        FSUB             R8, R14, R9, R0   # 0x453c
        MOVI48           R3, 1056964608   # 0x4540
        C_FMUL           R8, R3   # 0x4546
        FFMA_ACC_F0      R2, R11, R14   # 0x4548
        FFMA_F0          R0, R0, R8, R2   # 0x454a
        ANDI             R8, R14, 1   # 0x454e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x4552
        C_MOV            R8, R14   # 0x4556
        MOV_P            R8, 0, R9, R0, R0   # 0x4558
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x455c
        C_MOV            R4, R14   # 0x4560
        MOV_P            R4, 2, R8, R0, R0   # 0x4562
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4566
        MOV_P            R4, 2, R9, R0, R0   # 0x456a
        MOVI             R0, 0   # 0x456e
        SETP_LT_F_NP     P2, R0, R0, R10   # 0x4572
        MOV_P            R5, 2, R12, R0, R0   # 0x4576
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x457a
        C_MOV            R10, R6   # 0x457e
        MOV_P            R10, 2, R1, R0, R0   # 0x4580
        ADDI             R0, R6, 1   # 0x4584
        FSUB             R1, R0, R6, R0   # 0x4588
        C_MOV            R6, R10   # 0x458c
        MOV_P            R6, 1, R0, R0, R0   # 0x458e
        MOVI48           R9, 1056964608   # 0x4592
        C_FMUL           R1, R9   # 0x4598
        LD_LOCAL         R3, 40   # 0x459a
        FFMA_F0          R1, R3, R1, R7   # 0x459e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x45a2
        C_MOV            R8, R10   # 0x45a6
        MOV_P            R8, 1, R6, R0, R0   # 0x45a8
        MOVI             R3, 0   # 0x45ac
        SETP_LT_F_NP     P1, R0, R3, R1   # 0x45b0
        MOV_P            R8, 1, R0, R0, R0   # 0x45b4
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x45b8
        C_MOV            R12, R14   # 0x45bc
        MOV_P            R12, 1, R4, R0, R0   # 0x45be
        ADDI             R0, R14, 1   # 0x45c2
        FSUB             R1, R0, R14, R0   # 0x45c6
        C_FMUL           R1, R9   # 0x45ca
        C_MOV            R4, R12   # 0x45cc
        MOV_P            R4, 0, R0, R0, R0   # 0x45ce
        FFMA_F0          R1, R11, R1, R2   # 0x45d2
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x45d6
        C_MOV            R6, R12   # 0x45da
        MOV_P            R6, 0, R4, R0, R0   # 0x45dc
        MOVI             R4, 0   # 0x45e0
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x45e4
        MOV_P            R6, 0, R0, R0, R0   # 0x45e8
        SETP_LT_F_NP     P0, R0, R4, R2   # 0x45ec
        MOV_P            R12, 0, R6, R0, R0   # 0x45f0
        SETP_LT_F_NP     P0, R0, R4, R7   # 0x45f4
        MOV_P            R10, 0, R8, R0, R0   # 0x45f8
        LD_LOCAL         R0, 52   # 0x45fc
        SHRI             R0, R0, 23   # 0x4600
        MOVI             R1, 0   # 0x4604
        MOVI             R14, 24   # 0x4608
        LD_PRED_LOCAL    1, 200   # 0x460c
        MOV_P            R1, 0, R14, R0, R0   # 0x4610
        SUB              R0, R1, R0, R0   # 0x4614
        SHRI             R1, R5, 23   # 0x4618
        ADD              R2, R1, R0, R0   # 0x461c
        MOVI48           R0, 4294967170   # 0x4620
        C_SUB            R0, R2   # 0x4626
        SETP_LT_NP       P0, R0, R14, R0   # 0x4628
        ST_PRED_LOCAL    1, 200   # 0x462c
        MOV_P            R0, 0, R14, R0, R0   # 0x4630
        MOVI             R7, 1   # 0x4634
        SHL              R1, R7, R0, R0   # 0x4638
        ADDI             R1, R1, -1   # 0x463c
        MOVI48           R3, 1065353216   # 0x4640
        FFMA_F0          R6, R13, R5, R3   # 0x4646
        MOVI48           R3, 8388607   # 0x464a
        C_AND            R5, R3   # 0x4650
        MOVI48           R9, 8388608   # 0x4652
        OR               R3, R5, R9, R0   # 0x4658
        C_AND            R1, R3   # 0x465c
        C_SHR            R3, R0   # 0x465e
        ADDI             R0, R0, -1   # 0x4660
        SHL              R0, R7, R0, R0   # 0x4664
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x4668
        ST_PRED_LOCAL    1, 208   # 0x466c
        SETP_EQ_NP       P1, R0, R1, R0   # 0x4670
        SHLI             R0, R2, 23   # 0x4674
        C_OR             R0, R5   # 0x4678
        ANDI             R1, R3, 1   # 0x467a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x467e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4682
        PAND             P0, 2, 0   # 0x4686
        MOVI             R1, 0   # 0x4688
        SETP_LT_F_NP     P2, R0, R1, R6   # 0x468c
        POR              P0, 2, 0   # 0x4690
        PAND             P0, 1, 0   # 0x4692
        LD_PRED_LOCAL    2, 204   # 0x4694
        POR              P0, 1, 0   # 0x4698
        ADDI_P           R3, 0, R3, 1   # 0x469a
        LD_PRED_LOCAL    1, 200   # 0x469e
        MOV_P            R3, 0, R4, R0, R0   # 0x46a2
        MOVI48           R5, 1065353216   # 0x46a6
        C_ADD            R0, R5   # 0x46ac
        MOVI48           R1, 4294967169   # 0x46ae
        SETP_LT_NP       P0, R0, R1, R2   # 0x46b4
        MOV_P            R3, 0, R0, R0, R0   # 0x46b8
        LD_LOCAL         R0, 56   # 0x46bc
        SHRI             R0, R0, 23   # 0x46c0
        MOVI             R1, 0   # 0x46c4
        LD_PRED_LOCAL    1, 204   # 0x46c8
        MOV_P            R1, 0, R14, R0, R0   # 0x46cc
        SUB              R0, R1, R0, R0   # 0x46d0
        SHRI             R1, R12, 23   # 0x46d4
        ADD              R13, R1, R0, R0   # 0x46d8
        MOVI48           R0, 4294967170   # 0x46dc
        C_SUB            R0, R13   # 0x46e2
        SETP_LT_NP       P0, R0, R14, R0   # 0x46e4
        ST_PRED_LOCAL    1, 200   # 0x46e8
        MOV_P            R0, 0, R14, R0, R0   # 0x46ec
        SHL              R1, R7, R0, R0   # 0x46f0
        ADDI             R1, R1, -1   # 0x46f4
        FFMA_F0          R6, R11, R12, R5   # 0x46f8
        MOVI48           R11, 8388607   # 0x46fc
        AND              R8, R12, R11, R0   # 0x4702
        OR               R5, R8, R9, R0   # 0x4706
        MOVI48           R12, 8388608   # 0x470a
        C_AND            R1, R5   # 0x4710
        C_SHR            R5, R0   # 0x4712
        ADDI             R0, R0, -1   # 0x4714
        SHL              R0, R7, R0, R0   # 0x4718
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x471c
        ST_PRED_LOCAL    1, 204   # 0x4720
        SETP_EQ_NP       P2, R0, R1, R0   # 0x4724
        SHLI             R0, R13, 23   # 0x4728
        C_OR             R0, R8   # 0x472c
        ANDI             R1, R5, 1   # 0x472e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4732
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x4736
        PAND             P0, 1, 0   # 0x473a
        MOVI             R1, 0   # 0x473c
        SETP_LT_F_NP     P1, R0, R1, R6   # 0x4740
        POR              P0, 1, 0   # 0x4744
        PAND             P0, 2, 0   # 0x4746
        LD_PRED_LOCAL    2, 200   # 0x4748
        POR              P0, 1, 0   # 0x474c
        ADDI_P           R5, 0, R5, 1   # 0x474e
        LD_PRED_LOCAL    1, 200   # 0x4752
        MOV_P            R5, 0, R4, R0, R0   # 0x4756
        MOVI48           R8, 1065353216   # 0x475a
        C_ADD            R0, R8   # 0x4760
        MOVI48           R1, 4294967169   # 0x4762
        SETP_LT_NP       P0, R0, R1, R13   # 0x4768
        MOV_P            R5, 0, R0, R0, R0   # 0x476c
        LD_LOCAL         R0, 48   # 0x4770
        SHRI             R0, R0, 23   # 0x4774
        MOVI             R1, 0   # 0x4778
        LD_PRED_LOCAL    1, 32   # 0x477c
        MOV_P            R1, 0, R14, R0, R0   # 0x4780
        SUB              R0, R1, R0, R0   # 0x4784
        SHRI             R1, R10, 23   # 0x4788
        ADD              R6, R1, R0, R0   # 0x478c
        MOVI48           R0, 4294967170   # 0x4790
        C_SUB            R0, R6   # 0x4796
        SETP_LT_NP       P0, R0, R14, R0   # 0x4798
        ST_PRED_LOCAL    1, 32   # 0x479c
        MOV_P            R0, 0, R14, R0, R0   # 0x47a0
        LD_LOCAL         R1, 40   # 0x47a4
        FFMA_ACC_F0      R8, R1, R10   # 0x47a8
        MOVI48           R14, 1065353216   # 0x47aa
        AND              R9, R10, R11, R0   # 0x47b0
        ADDI             R1, R0, -1   # 0x47b4
        SHL              R10, R7, R1, R0   # 0x47b8
        SHL              R11, R7, R0, R0   # 0x47bc
        C_OR             R12, R9   # 0x47c0
        SHR              R1, R12, R0, R0   # 0x47c2
        ADDI             R0, R11, -1   # 0x47c6
        C_AND            R0, R12   # 0x47ca
        SETP_LT_U_NP     P0, R0, R10, R0   # 0x47cc
        ST_PRED_LOCAL    1, 200   # 0x47d0
        SETP_EQ_NP       P0, R0, R0, R10   # 0x47d4
        ST_PRED_LOCAL    1, 204   # 0x47d8
        SHLI             R0, R6, 23   # 0x47dc
        C_OR             R0, R9   # 0x47e0
        ANDI             R9, R1, 1   # 0x47e2
        SETP_NE_NPI      P0, R0, R9, 0   # 0x47e6
        MOVI             R7, 0   # 0x47ea
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x47ee
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x47f2
        PAND             P0, 2, 0   # 0x47f6
        POR              P0, 1, 0   # 0x47f8
        LD_PRED_LOCAL    2, 200   # 0x47fa
        PAND             P0, 1, 0   # 0x47fe
        C_ADD            R0, R14   # 0x4800
        LD_PRED_LOCAL    2, 196   # 0x4802
        POR              P0, 1, 0   # 0x4806
        ADDI_P           R1, 0, R1, 1   # 0x4808
        LD_PRED_LOCAL    1, 32   # 0x480c
        MOV_P            R1, 0, R4, R0, R0   # 0x4810
        MOVI48           R7, 4294967169   # 0x4814
        SETP_LT_NP       P0, R0, R7, R6   # 0x481a
        MOV_P            R1, 0, R0, R0, R0   # 0x481e
        MOVI             R7, 127   # 0x4822
        SETP_LT_NP       P0, R0, R7, R2   # 0x4826
        SETP_LT_NP       P1, R0, R7, R13   # 0x482a
        SETP_LT_NP       P2, R0, R7, R6   # 0x482e
        MOVI48           R2, 2139095040   # 0x4832
        MOV_P            R1, 2, R2, R0, R0   # 0x4838
        MOV_P            R5, 1, R2, R0, R0   # 0x483c
        LD_LOCAL         R8, 64   # 0x4840
        SETP_EQ_NP       P1, R0, R8, R2   # 0x4844
        MOV_P            R5, 1, R4, R0, R0   # 0x4848
        LD_LOCAL         R7, 72   # 0x484c
        SETP_EQ_NP       P1, R0, R7, R2   # 0x4850
        MOV_P            R1, 1, R4, R0, R0   # 0x4854
        MOV_P            R3, 0, R2, R0, R0   # 0x4858
        LD_LOCAL         R6, 68   # 0x485c
        SETP_EQ_NP       P0, R0, R6, R2   # 0x4860
        MOV_P            R3, 0, R4, R0, R0   # 0x4864
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4868
        MOV_P            R3, 0, R2, R0, R0   # 0x486c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x4870
        MOV_P            R1, 0, R2, R0, R0   # 0x4874
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x4878
        MOV_P            R5, 0, R2, R0, R0   # 0x487c
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x4880
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x4884
        C_MOV            R0, R8   # 0x4888
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x488a
        MOVI48           R6, 2147483648   # 0x488e
        LD_LOCAL         R0, 24   # 0x4894
        C_AND            R0, R6   # 0x4898
        LD_LOCAL         R2, 28   # 0x489a
        C_AND            R2, R6   # 0x489e
        LD_LOCAL         R7, 36   # 0x48a0
        C_AND            R6, R7   # 0x48a4
        C_OR             R5, R6   # 0x48a6
        MOVI48           R6, 2147483647   # 0x48a8
        MOV_P            R5, 2, R6, R0, R0   # 0x48ae
        ST_LOCAL         R5, 52   # 0x48b2
        C_OR             R2, R1   # 0x48b6
        OR               R1, R3, R0, R0   # 0x48b8
        MOVI             R3, 0   # 0x48bc
        MOV_P            R1, 1, R6, R0, R0   # 0x48c0
        MOVI48           R0, 2147483647   # 0x48c4
        MOV_P            R2, 0, R0, R0, R0   # 0x48ca
        ST_LOCAL         R2, 56   # 0x48ce
        MOVI48           R0, 4294967295   # 0x48d2
        ST_LOCAL         R0, 48   # 0x48d8
        MOVI48           R0, 1900671690   # 0x48dc
        ST_LOCAL         R0, 40   # 0x48e2
        MOVI             R11, 0   # 0x48e6
        MOVI             R6, 2   # 0x48ea
L48ee:  LD_GLOBAL        R13, R6, 28   # 0x48ee
        MULI             R14, R4, 24   # 0x48f2
        ADDI             R0, R14, 2816   # 0x48f6
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x48fa
        LD_LOCAL         R2, 20   # 0x48fe
        FSUB             R5, R0, R2, R0   # 0x4902
        ADDI             R0, R14, 2828   # 0x4906
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x490a
        FSUB             R2, R0, R2, R0   # 0x490e
        LD_LOCAL         R0, 56   # 0x4912
        C_FMUL           R2, R0   # 0x4916
        C_FMUL           R5, R0   # 0x4918
        SETP_LT_F_NP     P0, R0, R5, R2   # 0x491a
        ST_PRED_LOCAL    1, 32   # 0x491e
        C_MOV            R0, R5   # 0x4922
        MOV_P            R0, 0, R2, R0, R0   # 0x4924
        LD_LOCAL         R12, 40   # 0x4928
        SETP_LT_F_NP     P0, R0, R0, R12   # 0x492c
        MOV_P            R12, 0, R0, R0, R0   # 0x4930
        ADDI             R0, R14, 2820   # 0x4934
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4938
        LD_LOCAL         R7, 16   # 0x493c
        FSUB             R0, R0, R7, R0   # 0x4940
        ADDI             R8, R14, 2832   # 0x4944
        LD_GLOBAL_IDX    R8, R13, R8, 0, 0   # 0x4948
        FSUB             R9, R8, R7, R0   # 0x494c
        C_FMUL           R9, R1   # 0x4950
        C_FMUL           R0, R1   # 0x4952
        SETP_LT_F_NP     P0, R0, R0, R9   # 0x4954
        C_MOV            R8, R0   # 0x4958
        MOV_P            R8, 0, R9, R0, R0   # 0x495a
        SETP_LT_F_NP     P2, R0, R8, R12   # 0x495e
        MOV_P            R12, 2, R8, R0, R0   # 0x4962
        ADDI             R7, R14, 2836   # 0x4966
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x496a
        ADDI             R8, R14, 2824   # 0x496e
        LD_GLOBAL_IDX    R8, R13, R8, 0, 0   # 0x4972
        LD_LOCAL         R10, 12   # 0x4976
        FSUB             R8, R8, R10, R0   # 0x497a
        FSUB             R7, R7, R10, R0   # 0x497e
        LD_LOCAL         R10, 52   # 0x4982
        C_FMUL           R7, R10   # 0x4986
        C_FMUL           R8, R10   # 0x4988
        SETP_LT_F_NP     P2, R0, R8, R7   # 0x498a
        C_MOV            R13, R8   # 0x498e
        MOV_P            R13, 2, R7, R0, R0   # 0x4990
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x4994
        MOV_P            R12, 1, R13, R0, R0   # 0x4998
        MOV_P            R9, 0, R0, R0, R0   # 0x499c
        LD_PRED_LOCAL    1, 32   # 0x49a0
        MOV_P            R2, 0, R5, R0, R0   # 0x49a4
        C_FMAX           R2, R3   # 0x49a8
        SETP_LT_F_NP     P0, R0, R2, R9   # 0x49aa
        MOV_P            R2, 0, R9, R0, R0   # 0x49ae
        MOV_P            R7, 2, R8, R0, R0   # 0x49b2
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x49b6
        MOV_P            R2, 0, R7, R0, R0   # 0x49ba
        SETP_LE_F_NP     P0, R0, R2, R12   # 0x49be
        LD_PRED_LOCAL    2, 192   # 0x49c2
        PXOR             P0, 0, 1   # 0x49c6
        LD_LOCAL         R0, 44   # 0x49c8
        C_ADDI           R0, 1   # 0x49cc
        ST_LOCAL         R0, 44   # 0x49ce
        BRA_PRED         0, L4cb6   # 0x49d2
        MOVI             R0, 32   # 0x49d6
        C_SUB            R0, R4   # 0x49da
        MOVI48           R7, 321332815   # 0x49dc
        SHL              R2, R7, R0, R0   # 0x49e2
        MOVI48           R8, 642665631   # 0x49e6
        SHR              R5, R8, R4, R0   # 0x49ec
        C_OR             R2, R5   # 0x49f0
        ADDI             R9, R4, -32   # 0x49f2
        SHR              R5, R7, R9, R0   # 0x49f6
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x49fa
        MOV_P            R5, 0, R2, R0, R0   # 0x49fe
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4a02
        MOV_P            R5, 0, R8, R0, R0   # 0x4a06
        LD_GLOBAL        R2, R6, 28   # 0x4a0a
        SHLI             R12, R4, 3   # 0x4a0e
        ADDI48           R7, R12, 4328   # 0x4a12
        LD_GLOBAL_IDX    R2, R2, R7, 0, 0   # 0x4a18
        C_ANDI           R5, 1   # 0x4a1c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x4a1e
        BRA_PRED         0, L4be8   # 0x4a22
        MOVI48           R8, 1826150832   # 0x4a26
        SHL              R0, R8, R0, R0   # 0x4a2c
        MOVI48           R13, 3652301664   # 0x4a30
        SHR              R7, R13, R4, R0   # 0x4a36
        C_OR             R0, R7   # 0x4a3a
        SHR              R7, R8, R9, R0   # 0x4a3c
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4a40
        MOV_P            R7, 0, R0, R0, R0   # 0x4a44
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4a48
        MOV_P            R7, 0, R13, R0, R0   # 0x4a4c
        LD_GLOBAL        R0, R6, 28   # 0x4a50
        ADDI48           R8, R12, 4332   # 0x4a54
        LD_GLOBAL_IDX    R0, R0, R8, 0, 0   # 0x4a5a
        C_ANDI           R7, 1   # 0x4a5e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4a60
        BRA_PRED         4, L4cae   # 0x4a64
        ADD              R13, R0, R2, R0   # 0x4a68
        C_BRA            L4a80   # 0x4a6c
L4a6e:  MOVI             R3, 0   # 0x4a6e
        MOVI             R6, 2   # 0x4a72
L4a76:  C_ADDI           R2, 1   # 0x4a76
        SETP_LT_NP       P0, R0, R2, R13   # 0x4a78
        BRA_PRED         4, L4cae   # 0x4a7c
L4a80:  MULI             R0, R2, 40   # 0x4a80
        LD_GLOBAL        R7, R6, 28   # 0x4a84
        LD_GLOBAL_IDX    R8, R7, R0, 0, 4   # 0x4a88
        LD_LOCAL         R9, 16   # 0x4a8c
        FSUB             R8, R9, R8, R0   # 0x4a90
        LD_GLOBAL_IDX    R9, R7, R0, 0, 0   # 0x4a94
        LD_LOCAL         R10, 20   # 0x4a98
        FSUB             R9, R10, R9, R0   # 0x4a9c
        LD_LOCAL         R10, 28   # 0x4aa0
        FMUL             R12, R10, R9, R0   # 0x4aa4
        LD_LOCAL         R10, 24   # 0x4aa8
        FFMA_ACC_F0      R12, R8, R10   # 0x4aac
        LD_GLOBAL_IDX    R14, R7, R0, 0, 8   # 0x4aae
        LD_LOCAL         R10, 12   # 0x4ab2
        FSUB             R14, R10, R14, R0   # 0x4ab6
        LD_LOCAL         R10, 36   # 0x4aba
        FFMA_ACC_F0      R12, R14, R10   # 0x4abe
        C_FMUL           R9, R9   # 0x4ac0
        FFMA_F0          R8, R8, R8, R9   # 0x4ac2
        FFMA_ACC_F0      R8, R14, R14   # 0x4ac6
        LD_GLOBAL_IDX    R0, R7, R0, 0, 12   # 0x4ac8
        FNEG_F0          R7, R0, R0, R0   # 0x4acc
        FFMA_F0          R0, R0, R7, R8   # 0x4ad0
        FNEG_F0          R0, R0, R0, R0   # 0x4ad4
        FFMA_F0          R14, R12, R12, R0   # 0x4ad8
        SETP_LT_F_NP     P0, R0, R3, R14   # 0x4adc
        PXOR             P0, 0, 1   # 0x4ae0
        BRA_PRED         0, L4a76   # 0x4ae2
        MOVI48           R0, 8388608   # 0x4ae6
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4aec
        MOVI             R0, 0   # 0x4af0
        MOVI             R3, 24   # 0x4af4
        MOV_P            R0, 0, R3, R0, R0   # 0x4af8
        MOVI48           R3, 1266679808   # 0x4afc
        FMUL             R7, R14, R3, R0   # 0x4b02
        C_MOV            R8, R14   # 0x4b06
        MOV_P            R8, 0, R7, R0, R0   # 0x4b08
        MOVI48           R3, 8388607   # 0x4b0c
        AND              R7, R8, R3, R0   # 0x4b12
        SHRI             R8, R8, 23   # 0x4b16
        SUB              R0, R8, R0, R0   # 0x4b1a
        ADDI             R0, R0, -127   # 0x4b1e
        ANDI             R8, R0, 1   # 0x4b22
        SHLI             R8, R8, 23   # 0x4b26
        C_OR             R7, R8   # 0x4b2a
        MOVI48           R3, 1065353216   # 0x4b2c
        C_ADD            R7, R3   # 0x4b32
        RSQRT_F32        R8, R7, R0, R0   # 0x4b34
        FMUL             R9, R7, R8, R0   # 0x4b38
        MOVI48           R6, 1056964608   # 0x4b3c
        C_FMUL           R8, R6   # 0x4b42
        FNEG_F0          R3, R9, R0, R0   # 0x4b44
        FFMA_F0          R3, R3, R8, R6   # 0x4b48
        FFMA_ACC_F0      R9, R9, R3   # 0x4b4c
        FNEG_F0          R6, R9, R0, R0   # 0x4b4e
        FFMA_F0          R6, R6, R9, R7   # 0x4b52
        FFMA_F0          R3, R8, R3, R8   # 0x4b56
        FFMA_F0          R3, R6, R3, R9   # 0x4b5a
        ANDI             R0, R0, 1022   # 0x4b5e
        SHLI             R0, R0, 22   # 0x4b62
        C_ADD            R0, R3   # 0x4b66
        MOVI48           R9, 2139095040   # 0x4b68
        SETP_EQ_NP       P0, R0, R14, R9   # 0x4b6e
        MOV_P            R0, 0, R14, R0, R0   # 0x4b72
        MOVI48           R8, 2147483647   # 0x4b76
        AND              R3, R14, R8, R0   # 0x4b7c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4b80
        MOV_P            R0, 0, R14, R0, R0   # 0x4b84
        SETP_LT_NPI      P0, R0, R14, 0   # 0x4b88
        C_MOV            R6, R0   # 0x4b8c
        MOV_P            R6, 0, R8, R0, R0   # 0x4b8e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4b92
        MOV_P            R0, 0, R6, R0, R0   # 0x4b96
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x4b9a
        MOV_P            R0, 0, R8, R0, R0   # 0x4b9e
        FNEG_F0          R3, R12, R0, R0   # 0x4ba2
        FSUB             R6, R0, R12, R0   # 0x4ba6
        FSUB             R0, R3, R0, R0   # 0x4baa
        MOVI48           R7, 953267991   # 0x4bae
        SETP_LE_F_NP     P0, R0, R0, R7   # 0x4bb4
        MOV_P            R0, 0, R6, R0, R0   # 0x4bb8
        SETP_LT_F_NP     P0, R0, R7, R0   # 0x4bbc
        PXOR             P0, 0, 1   # 0x4bc0
        BRA_PRED         0, L4a6e   # 0x4bc2
        LD_LOCAL         R3, 40   # 0x4bc6
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x4bca
        PXOR             P0, 0, 1   # 0x4bce
        MOVI             R3, 0   # 0x4bd0
        MOVI             R6, 2   # 0x4bd4
        BRA_PRED         0, L4a76   # 0x4bd8
        ST_LOCAL         R0, 40   # 0x4bdc
        ST_LOCAL         R2, 48   # 0x4be0
        BRA              L4a76   # 0x4be4
L4be8:  LD_GLOBAL        R13, R6, 28   # 0x4be8
        MULI             R9, R2, 24   # 0x4bec
        ADDI             R0, R9, 2832   # 0x4bf0
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4bf4
        ADDI             R3, R9, 2820   # 0x4bf8
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4bfc
        C_FADD           R3, R0   # 0x4c00
        ADDI             R12, R4, 1   # 0x4c02
        MULI             R4, R12, 24   # 0x4c06
        ADDI             R0, R4, 2832   # 0x4c0a
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4c0e
        ADDI             R6, R4, 2820   # 0x4c12
        LD_GLOBAL_IDX    R6, R13, R6, 0, 0   # 0x4c16
        C_FADD           R6, R0   # 0x4c1a
        ADDI             R0, R4, 2828   # 0x4c1c
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4c20
        ADDI             R7, R4, 2816   # 0x4c24
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x4c28
        C_FADD           R7, R0   # 0x4c2c
        ADDI             R0, R9, 2828   # 0x4c2e
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4c32
        ADDI             R8, R9, 2816   # 0x4c36
        LD_GLOBAL_IDX    R8, R13, R8, 0, 0   # 0x4c3a
        C_FADD           R8, R0   # 0x4c3e
        LD_LOCAL         R0, 28   # 0x4c40
        C_FMUL           R8, R0   # 0x4c44
        C_FMUL           R7, R0   # 0x4c46
        LD_LOCAL         R0, 24   # 0x4c48
        FFMA_F0          R6, R0, R6, R7   # 0x4c4c
        FFMA_F0          R0, R0, R3, R8   # 0x4c50
        ADDI             R3, R9, 2836   # 0x4c54
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4c58
        ADDI             R7, R9, 2824   # 0x4c5c
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x4c60
        C_FADD           R7, R3   # 0x4c64
        LD_LOCAL         R8, 36   # 0x4c66
        FFMA_ACC_F0      R0, R8, R7   # 0x4c6a
        ADDI             R3, R4, 2836   # 0x4c6c
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4c70
        ADDI             R4, R4, 2824   # 0x4c74
        LD_GLOBAL_IDX    R4, R13, R4, 0, 0   # 0x4c78
        C_FADD           R4, R3   # 0x4c7c
        FFMA_F0          R9, R8, R4, R6   # 0x4c7e
        MOVI             R3, 23   # 0x4c82
        SETP_LT_NP       P0, R0, R3, R11   # 0x4c86
        SETP_LT_F_NP     P1, R0, R0, R9   # 0x4c8a
        C_MOV            R4, R12   # 0x4c8e
        MOV_P            R4, 1, R2, R0, R0   # 0x4c90
        BRA_PRED         0, L4ca6   # 0x4c94
        SETP_LT_F_NP     P0, R0, R0, R9   # 0x4c98
        MOV_P            R2, 0, R12, R0, R0   # 0x4c9c
        ST_GLOBAL_IDX    R2, R15, R11, 1, 96   # 0x4ca0
        C_ADDI           R11, 1   # 0x4ca4
L4ca6:  MOVI             R3, 0   # 0x4ca6
        MOVI             R6, 2   # 0x4caa
L4cae:  SETP_NE_NPI      P0, R0, R5, 0   # 0x4cae
        BRA_PRED         0, L48ee   # 0x4cb2
L4cb6:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x4cb6
        BRA_PRED         0, L4cca   # 0x4cba
        ADDI             R11, R11, -1   # 0x4cbe
        LD_GLOBAL_IDX    R4, R15, R11, 1, 96   # 0x4cc2
        BRA              L48ee   # 0x4cc6
L4cca:  LD_LOCAL         R0, 28   # 0x4cca
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4cce
        LD_PRED_LOCAL    2, 192   # 0x4cd2
        PXOR             P0, 0, 1   # 0x4cd6
        BRA_PRED         0, L4f2e   # 0x4cd8
        MOVI48           R0, 3212836864   # 0x4cdc
        LD_LOCAL         R1, 20   # 0x4ce2
        FSUB             R4, R0, R1, R0   # 0x4ce6
        MOVI48           R0, 8388608   # 0x4cea
        LD_LOCAL         R13, 72   # 0x4cf0
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x4cf4
        ST_PRED_LOCAL    1, 32   # 0x4cf8
        MOVI48           R10, 8388608   # 0x4cfc
        C_MOV            R1, R13   # 0x4d02
        LD_LOCAL         R0, 124   # 0x4d04
        MOV_P            R1, 0, R0, R0, R0   # 0x4d08
        MOVI48           R8, 8388607   # 0x4d0c
        AND              R0, R1, R8, R0   # 0x4d12
        MOVI48           R9, 1065353216   # 0x4d16
        C_OR             R0, R9   # 0x4d1c
        RCP_F32          R2, R0, R0, R0   # 0x4d1e
        FNEG_F0          R5, R0, R0, R0   # 0x4d22
        FFMA_F0          R3, R5, R2, R9   # 0x4d26
        FFMA_ACC_F0      R2, R2, R3   # 0x4d2a
        FABS_F0          R3, R4, R0, R0   # 0x4d2c
        MOVI48           R6, 1266679808   # 0x4d30
        C_FMUL           R3, R6   # 0x4d36
        FFMA_F0          R6, R5, R2, R9   # 0x4d38
        FFMA_F0          R7, R2, R6, R2   # 0x4d3c
        MOVI48           R2, 2147483647   # 0x4d40
        C_AND            R2, R4   # 0x4d46
        SETP_LT_U_NP     P2, R0, R2, R10   # 0x4d48
        C_MOV            R10, R2   # 0x4d4c
        MOV_P            R10, 2, R3, R0, R0   # 0x4d4e
        AND              R3, R10, R8, R0   # 0x4d52
        OR               R6, R3, R9, R0   # 0x4d56
        FMUL             R3, R6, R7, R0   # 0x4d5a
        FFMA_F0          R8, R5, R3, R6   # 0x4d5e
        FFMA_ACC_F0      R3, R8, R7   # 0x4d62
        ADDI             R7, R3, -1   # 0x4d64
        FSUB             R8, R3, R7, R0   # 0x4d68
        MOVI48           R14, 1056964608   # 0x4d6c
        C_FMUL           R8, R14   # 0x4d72
        FFMA_F0          R11, R5, R3, R6   # 0x4d74
        FFMA_F0          R0, R0, R8, R11   # 0x4d78
        ANDI             R8, R3, 1   # 0x4d7c
        SETP_NE_NPI      P1, R0, R8, 0   # 0x4d80
        C_MOV            R8, R3   # 0x4d84
        MOV_P            R8, 1, R7, R0, R0   # 0x4d86
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4d8a
        C_MOV            R12, R3   # 0x4d8e
        MOV_P            R12, 0, R8, R0, R0   # 0x4d90
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4d94
        MOV_P            R12, 0, R7, R0, R0   # 0x4d98
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x4d9c
        C_MOV            R9, R3   # 0x4da0
        MOV_P            R9, 0, R12, R0, R0   # 0x4da2
        MOVI48           R12, 8388607   # 0x4da6
        ADDI             R0, R3, 1   # 0x4dac
        FSUB             R3, R0, R3, R0   # 0x4db0
        C_FMUL           R3, R14   # 0x4db4
        C_MOV            R7, R9   # 0x4db6
        MOV_P            R7, 1, R0, R0, R0   # 0x4db8
        FFMA_F0          R3, R5, R3, R11   # 0x4dbc
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4dc0
        C_MOV            R8, R9   # 0x4dc4
        MOV_P            R8, 0, R7, R0, R0   # 0x4dc6
        MOVI             R14, 0   # 0x4dca
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x4dce
        MOV_P            R8, 0, R0, R0, R0   # 0x4dd2
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x4dd6
        MOV_P            R9, 0, R8, R0, R0   # 0x4dda
        SHRI             R0, R1, 23   # 0x4dde
        MOVI             R1, 0   # 0x4de2
        MOVI             R3, 0   # 0x4de6
        MOVI             R8, 24   # 0x4dea
        LD_PRED_LOCAL    1, 32   # 0x4dee
        MOV_P            R3, 0, R8, R0, R0   # 0x4df2
        SUB              R0, R3, R0, R0   # 0x4df6
        SHRI             R3, R10, 23   # 0x4dfa
        MOVI             R7, 0   # 0x4dfe
        MOV_P            R7, 2, R8, R0, R0   # 0x4e02
        C_SUB            R3, R7   # 0x4e06
        C_ADD            R0, R3   # 0x4e08
        SHRI             R3, R9, 23   # 0x4e0a
        C_ADD            R0, R3   # 0x4e0e
        MOVI             R10, 1   # 0x4e10
        SUB              R3, R10, R0, R0   # 0x4e14
        SETP_LT_NP       P0, R0, R8, R3   # 0x4e18
        ST_PRED_LOCAL    1, 32   # 0x4e1c
        MOV_P            R3, 0, R8, R0, R0   # 0x4e20
        FFMA_ACC_F0      R6, R5, R9   # 0x4e24
        AND              R7, R9, R12, R0   # 0x4e26
        ADDI             R5, R3, -1   # 0x4e2a
        SHL              R5, R10, R5, R0   # 0x4e2e
        SHL              R8, R10, R3, R0   # 0x4e32
        ADDI             R8, R8, -1   # 0x4e36
        MOVI48           R9, 8388608   # 0x4e3a
        C_OR             R9, R7   # 0x4e40
        C_AND            R8, R9   # 0x4e42
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4e44
        ST_PRED_LOCAL    1, 200   # 0x4e48
        MOVI48           R10, 2147483647   # 0x4e4c
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4e52
        ST_PRED_LOCAL    1, 204   # 0x4e56
        MOVI48           R8, 1065353216   # 0x4e5a
        SHR              R5, R9, R3, R0   # 0x4e60
        ANDI             R3, R5, 1   # 0x4e64
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4e68
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x4e6c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4e70
        PAND             P0, 2, 0   # 0x4e74
        POR              P0, 1, 0   # 0x4e76
        LD_PRED_LOCAL    2, 200   # 0x4e78
        PAND             P0, 1, 0   # 0x4e7c
        ADDI             R0, R0, -127   # 0x4e7e
        SHLI             R3, R0, 23   # 0x4e82
        C_OR             R3, R7   # 0x4e86
        LD_PRED_LOCAL    2, 196   # 0x4e88
        POR              P0, 1, 0   # 0x4e8c
        C_ADD            R3, R8   # 0x4e8e
        ADDI_P           R5, 0, R5, 1   # 0x4e90
        LD_PRED_LOCAL    1, 32   # 0x4e94
        MOV_P            R5, 0, R1, R0, R0   # 0x4e98
        MOVI48           R6, 4294967169   # 0x4e9c
        SETP_LT_NP       P0, R0, R6, R0   # 0x4ea2
        MOV_P            R5, 0, R3, R0, R0   # 0x4ea6
        LD_LOCAL         R3, 28   # 0x4eaa
        C_XOR            R3, R4   # 0x4eae
        MOVI48           R4, 2147483648   # 0x4eb0
        C_AND            R3, R4   # 0x4eb6
        MOVI             R4, 127   # 0x4eb8
        SETP_LT_NP       P0, R0, R4, R0   # 0x4ebc
        MOVI48           R6, 2139095040   # 0x4ec0
        MOV_P            R5, 0, R6, R0, R0   # 0x4ec6
        SETP_EQ_NP       P0, R0, R13, R6   # 0x4eca
        MOV_P            R5, 0, R1, R0, R0   # 0x4ece
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4ed2
        MOV_P            R5, 1, R1, R0, R0   # 0x4ed6
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x4eda
        MOV_P            R5, 1, R6, R0, R0   # 0x4ede
        SETP_EQ_NP       P1, R0, R2, R6   # 0x4ee2
        MOV_P            R5, 1, R6, R0, R0   # 0x4ee6
        OR               R4, R5, R3, R0   # 0x4eea
        C_MOV            R0, R4   # 0x4eee
        MOV_P            R0, 0, R10, R0, R0   # 0x4ef0
        MOV_P            R4, 1, R0, R0, R0   # 0x4ef4
        OR               R0, R2, R13, R0   # 0x4ef8
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x4efc
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x4f00
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x4f04
        MOV_P            R4, 2, R10, R0, R0   # 0x4f08
        MOV_P            R4, 1, R10, R0, R0   # 0x4f0c
        MOV_P            R4, 0, R10, R0, R0   # 0x4f10
        MOVI48           R2, 4294967295   # 0x4f14
        LD_LOCAL         R0, 40   # 0x4f1a
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x4f1e
        LD_PRED_LOCAL    2, 192   # 0x4f22
        BRA_PRED         0, L5174   # 0x4f26
        BRA              L517a   # 0x4f2a
L4f2e:  MOVI48           R0, 8388608   # 0x4f2e
        LD_LOCAL         R13, 72   # 0x4f34
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x4f38
        ST_PRED_LOCAL    1, 32   # 0x4f3c
        MOVI48           R10, 8388608   # 0x4f40
        C_MOV            R1, R13   # 0x4f46
        LD_LOCAL         R0, 124   # 0x4f48
        MOV_P            R1, 0, R0, R0, R0   # 0x4f4c
        MOVI48           R8, 8388607   # 0x4f50
        AND              R0, R1, R8, R0   # 0x4f56
        MOVI48           R9, 1065353216   # 0x4f5a
        C_OR             R0, R9   # 0x4f60
        RCP_F32          R2, R0, R0, R0   # 0x4f62
        FNEG_F0          R5, R0, R0, R0   # 0x4f66
        FFMA_F0          R3, R5, R2, R9   # 0x4f6a
        FFMA_ACC_F0      R2, R2, R3   # 0x4f6e
        LD_LOCAL         R3, 20   # 0x4f70
        FSUB             R4, R9, R3, R0   # 0x4f74
        FABS_F0          R3, R4, R0, R0   # 0x4f78
        MOVI48           R6, 1266679808   # 0x4f7c
        C_FMUL           R3, R6   # 0x4f82
        FFMA_F0          R6, R5, R2, R9   # 0x4f84
        FFMA_F0          R7, R2, R6, R2   # 0x4f88
        MOVI48           R2, 2147483647   # 0x4f8c
        C_AND            R2, R4   # 0x4f92
        SETP_LT_U_NP     P2, R0, R2, R10   # 0x4f94
        C_MOV            R10, R2   # 0x4f98
        MOV_P            R10, 2, R3, R0, R0   # 0x4f9a
        AND              R3, R10, R8, R0   # 0x4f9e
        OR               R6, R3, R9, R0   # 0x4fa2
        FMUL             R3, R6, R7, R0   # 0x4fa6
        FFMA_F0          R8, R5, R3, R6   # 0x4faa
        FFMA_ACC_F0      R3, R8, R7   # 0x4fae
        ADDI             R7, R3, -1   # 0x4fb0
        FSUB             R8, R3, R7, R0   # 0x4fb4
        MOVI48           R14, 1056964608   # 0x4fb8
        C_FMUL           R8, R14   # 0x4fbe
        FFMA_F0          R11, R5, R3, R6   # 0x4fc0
        FFMA_F0          R0, R0, R8, R11   # 0x4fc4
        ANDI             R8, R3, 1   # 0x4fc8
        SETP_NE_NPI      P1, R0, R8, 0   # 0x4fcc
        C_MOV            R8, R3   # 0x4fd0
        MOV_P            R8, 1, R7, R0, R0   # 0x4fd2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4fd6
        C_MOV            R12, R3   # 0x4fda
        MOV_P            R12, 0, R8, R0, R0   # 0x4fdc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4fe0
        MOV_P            R12, 0, R7, R0, R0   # 0x4fe4
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x4fe8
        C_MOV            R9, R3   # 0x4fec
        MOV_P            R9, 0, R12, R0, R0   # 0x4fee
        MOVI48           R12, 8388607   # 0x4ff2
        ADDI             R0, R3, 1   # 0x4ff8
        FSUB             R3, R0, R3, R0   # 0x4ffc
        C_FMUL           R3, R14   # 0x5000
        C_MOV            R7, R9   # 0x5002
        MOV_P            R7, 1, R0, R0, R0   # 0x5004
        FFMA_F0          R3, R5, R3, R11   # 0x5008
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x500c
        C_MOV            R8, R9   # 0x5010
        MOV_P            R8, 0, R7, R0, R0   # 0x5012
        MOVI             R14, 0   # 0x5016
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x501a
        MOV_P            R8, 0, R0, R0, R0   # 0x501e
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x5022
        MOV_P            R9, 0, R8, R0, R0   # 0x5026
        SHRI             R0, R1, 23   # 0x502a
        MOVI             R1, 0   # 0x502e
        MOVI             R8, 24   # 0x5032
        LD_PRED_LOCAL    1, 32   # 0x5036
        MOV_P            R1, 0, R8, R0, R0   # 0x503a
        SUB              R0, R1, R0, R0   # 0x503e
        SHRI             R1, R10, 23   # 0x5042
        MOVI             R3, 0   # 0x5046
        MOV_P            R3, 2, R8, R0, R0   # 0x504a
        C_SUB            R1, R3   # 0x504e
        C_ADD            R0, R1   # 0x5050
        SHRI             R1, R9, 23   # 0x5052
        C_ADD            R0, R1   # 0x5056
        MOVI             R1, 1   # 0x5058
        SUB              R3, R1, R0, R0   # 0x505c
        SETP_LT_NP       P0, R0, R8, R3   # 0x5060
        ST_PRED_LOCAL    1, 32   # 0x5064
        MOV_P            R3, 0, R8, R0, R0   # 0x5068
        FFMA_ACC_F0      R6, R5, R9   # 0x506c
        AND              R7, R9, R12, R0   # 0x506e
        ADDI             R5, R3, -1   # 0x5072
        SHL              R5, R1, R5, R0   # 0x5076
        SHL              R8, R1, R3, R0   # 0x507a
        ADDI             R8, R8, -1   # 0x507e
        MOVI48           R9, 8388608   # 0x5082
        C_OR             R9, R7   # 0x5088
        C_AND            R8, R9   # 0x508a
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x508c
        ST_PRED_LOCAL    1, 200   # 0x5090
        MOVI48           R10, 2147483647   # 0x5094
        SETP_EQ_NP       P0, R0, R8, R5   # 0x509a
        ST_PRED_LOCAL    1, 204   # 0x509e
        MOVI48           R8, 1065353216   # 0x50a2
        SHR              R5, R9, R3, R0   # 0x50a8
        ANDI             R3, R5, 1   # 0x50ac
        SETP_NE_NPI      P0, R0, R3, 0   # 0x50b0
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x50b4
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x50b8
        PAND             P0, 2, 0   # 0x50bc
        POR              P0, 1, 0   # 0x50be
        LD_PRED_LOCAL    2, 200   # 0x50c0
        PAND             P0, 1, 0   # 0x50c4
        ADDI             R0, R0, -127   # 0x50c6
        SHLI             R3, R0, 23   # 0x50ca
        C_OR             R3, R7   # 0x50ce
        LD_PRED_LOCAL    2, 196   # 0x50d0
        POR              P0, 1, 0   # 0x50d4
        C_ADD            R3, R8   # 0x50d6
        ADDI_P           R5, 0, R5, 1   # 0x50d8
        LD_PRED_LOCAL    1, 32   # 0x50dc
        MOV_P            R5, 0, R14, R0, R0   # 0x50e0
        MOVI48           R6, 4294967169   # 0x50e4
        SETP_LT_NP       P0, R0, R6, R0   # 0x50ea
        MOV_P            R5, 0, R3, R0, R0   # 0x50ee
        MOVI             R3, 127   # 0x50f2
        SETP_LT_NP       P0, R0, R3, R0   # 0x50f6
        MOVI48           R6, 2139095040   # 0x50fa
        MOV_P            R5, 0, R6, R0, R0   # 0x5100
        SETP_EQ_NP       P0, R0, R13, R6   # 0x5104
        MOV_P            R5, 0, R14, R0, R0   # 0x5108
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x510c
        MOV_P            R5, 1, R14, R0, R0   # 0x5110
        LD_LOCAL         R0, 28   # 0x5114
        C_XOR            R0, R4   # 0x5118
        MOVI48           R3, 2147483648   # 0x511a
        C_AND            R0, R3   # 0x5120
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x5122
        MOV_P            R5, 1, R6, R0, R0   # 0x5126
        SETP_EQ_NP       P1, R0, R2, R6   # 0x512a
        MOV_P            R5, 1, R6, R0, R0   # 0x512e
        OR               R4, R5, R0, R0   # 0x5132
        C_MOV            R0, R4   # 0x5136
        MOV_P            R0, 0, R10, R0, R0   # 0x5138
        MOV_P            R4, 1, R0, R0, R0   # 0x513c
        OR               R0, R2, R13, R0   # 0x5140
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x5144
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x5148
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x514c
        MOV_P            R4, 2, R10, R0, R0   # 0x5150
        MOV_P            R4, 1, R10, R0, R0   # 0x5154
        MOV_P            R4, 0, R10, R0, R0   # 0x5158
        LD_LOCAL         R0, 40   # 0x515c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x5160
        LD_PRED_LOCAL    2, 192   # 0x5164
        PXOR             P0, 0, 1   # 0x5168
        MOVI48           R2, 4294967295   # 0x516a
        BRA_PRED         0, L517a   # 0x5170
L5174:  ST_LOCAL         R4, 40   # 0x5174
        C_MOV            R2, R1   # 0x5178
L517a:  ST_LOCAL         R2, 52   # 0x517a
        LD_LOCAL         R0, 24   # 0x517e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5182
        PXOR             P0, 0, 1   # 0x5186
        BRA_PRED         0, L53c8   # 0x5188
        MOVI48           R0, 3212836864   # 0x518c
        LD_LOCAL         R1, 16   # 0x5192
        FSUB             R1, R0, R1, R0   # 0x5196
        MOVI48           R0, 8388608   # 0x519a
        LD_LOCAL         R13, 68   # 0x51a0
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x51a4
        ST_PRED_LOCAL    1, 32   # 0x51a8
        MOVI48           R9, 8388608   # 0x51ac
        C_MOV            R5, R13   # 0x51b2
        LD_LOCAL         R0, 120   # 0x51b4
        MOV_P            R5, 0, R0, R0, R0   # 0x51b8
        AND              R0, R5, R12, R0   # 0x51bc
        C_OR             R0, R8   # 0x51c0
        RCP_F32          R2, R0, R0, R0   # 0x51c2
        FNEG_F0          R4, R0, R0, R0   # 0x51c6
        FFMA_F0          R3, R4, R2, R8   # 0x51ca
        FFMA_ACC_F0      R2, R2, R3   # 0x51ce
        FABS_F0          R3, R1, R0, R0   # 0x51d0
        MOVI48           R6, 1266679808   # 0x51d4
        C_FMUL           R3, R6   # 0x51da
        FFMA_F0          R6, R4, R2, R8   # 0x51dc
        FFMA_F0          R7, R2, R6, R2   # 0x51e0
        AND              R2, R1, R10, R0   # 0x51e4
        SETP_LT_U_NP     P2, R0, R2, R9   # 0x51e8
        C_MOV            R10, R2   # 0x51ec
        MOV_P            R10, 2, R3, R0, R0   # 0x51ee
        AND              R3, R10, R12, R0   # 0x51f2
        OR               R6, R3, R8, R0   # 0x51f6
        FMUL             R3, R6, R7, R0   # 0x51fa
        FFMA_F0          R8, R4, R3, R6   # 0x51fe
        FFMA_ACC_F0      R3, R8, R7   # 0x5202
        ADDI             R7, R3, -1   # 0x5204
        FSUB             R8, R3, R7, R0   # 0x5208
        MOVI48           R14, 1056964608   # 0x520c
        C_FMUL           R8, R14   # 0x5212
        FFMA_F0          R11, R4, R3, R6   # 0x5214
        FFMA_F0          R0, R0, R8, R11   # 0x5218
        ANDI             R8, R3, 1   # 0x521c
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5220
        C_MOV            R8, R3   # 0x5224
        MOV_P            R8, 1, R7, R0, R0   # 0x5226
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x522a
        C_MOV            R12, R3   # 0x522e
        MOV_P            R12, 0, R8, R0, R0   # 0x5230
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5234
        MOV_P            R12, 0, R7, R0, R0   # 0x5238
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x523c
        C_MOV            R9, R3   # 0x5240
        MOV_P            R9, 0, R12, R0, R0   # 0x5242
        MOVI48           R12, 8388607   # 0x5246
        ADDI             R0, R3, 1   # 0x524c
        FSUB             R3, R0, R3, R0   # 0x5250
        C_FMUL           R3, R14   # 0x5254
        C_MOV            R7, R9   # 0x5256
        MOV_P            R7, 1, R0, R0, R0   # 0x5258
        FFMA_F0          R3, R4, R3, R11   # 0x525c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5260
        C_MOV            R8, R9   # 0x5264
        MOV_P            R8, 0, R7, R0, R0   # 0x5266
        MOVI             R14, 0   # 0x526a
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x526e
        MOV_P            R8, 0, R0, R0, R0   # 0x5272
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x5276
        MOV_P            R9, 0, R8, R0, R0   # 0x527a
        SHRI             R0, R5, 23   # 0x527e
        MOVI             R3, 0   # 0x5282
        MOVI             R7, 24   # 0x5286
        LD_PRED_LOCAL    1, 32   # 0x528a
        MOV_P            R3, 0, R7, R0, R0   # 0x528e
        SUB              R0, R3, R0, R0   # 0x5292
        SHRI             R3, R10, 23   # 0x5296
        MOVI48           R10, 2147483647   # 0x529a
        MOVI             R5, 0   # 0x52a0
        MOV_P            R5, 2, R7, R0, R0   # 0x52a4
        C_SUB            R3, R5   # 0x52a8
        C_ADD            R0, R3   # 0x52aa
        SHRI             R3, R9, 23   # 0x52ac
        C_ADD            R0, R3   # 0x52b0
        MOVI             R8, 1   # 0x52b2
        SUB              R3, R8, R0, R0   # 0x52b6
        SETP_LT_NP       P0, R0, R7, R3   # 0x52ba
        ST_PRED_LOCAL    1, 32   # 0x52be
        MOV_P            R3, 0, R7, R0, R0   # 0x52c2
        FFMA_F0          R5, R4, R9, R6   # 0x52c6
        AND              R6, R9, R12, R0   # 0x52ca
        ADDI             R4, R3, -1   # 0x52ce
        SHL              R4, R8, R4, R0   # 0x52d2
        SHL              R7, R8, R3, R0   # 0x52d6
        ADDI             R7, R7, -1   # 0x52da
        MOVI48           R8, 8388608   # 0x52de
        C_OR             R8, R6   # 0x52e4
        C_AND            R7, R8   # 0x52e6
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x52e8
        ST_PRED_LOCAL    1, 200   # 0x52ec
        SETP_EQ_NP       P0, R0, R7, R4   # 0x52f0
        ST_PRED_LOCAL    1, 204   # 0x52f4
        SHR              R4, R8, R3, R0   # 0x52f8
        MOVI48           R8, 1065353216   # 0x52fc
        ANDI             R3, R4, 1   # 0x5302
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5306
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x530a
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x530e
        PAND             P0, 2, 0   # 0x5312
        POR              P0, 1, 0   # 0x5314
        LD_PRED_LOCAL    2, 200   # 0x5316
        PAND             P0, 1, 0   # 0x531a
        ADDI             R0, R0, -127   # 0x531c
        SHLI             R3, R0, 23   # 0x5320
        C_OR             R3, R6   # 0x5324
        LD_PRED_LOCAL    2, 196   # 0x5326
        POR              P0, 1, 0   # 0x532a
        C_ADD            R3, R8   # 0x532c
        ADDI_P           R4, 0, R4, 1   # 0x532e
        LD_PRED_LOCAL    1, 32   # 0x5332
        MOV_P            R4, 0, R14, R0, R0   # 0x5336
        MOVI48           R5, 4294967169   # 0x533a
        SETP_LT_NP       P0, R0, R5, R0   # 0x5340
        MOV_P            R4, 0, R3, R0, R0   # 0x5344
        MOVI             R3, 127   # 0x5348
        SETP_LT_NP       P0, R0, R3, R0   # 0x534c
        MOVI48           R3, 2139095040   # 0x5350
        MOV_P            R4, 0, R3, R0, R0   # 0x5356
        SETP_EQ_NP       P0, R0, R13, R3   # 0x535a
        MOV_P            R4, 0, R14, R0, R0   # 0x535e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5362
        MOV_P            R4, 1, R14, R0, R0   # 0x5366
        LD_LOCAL         R0, 24   # 0x536a
        C_XOR            R0, R1   # 0x536e
        MOVI48           R1, 2147483648   # 0x5370
        C_AND            R0, R1   # 0x5376
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x5378
        MOV_P            R4, 1, R3, R0, R0   # 0x537c
        SETP_EQ_NP       P1, R0, R2, R3   # 0x5380
        MOV_P            R4, 1, R3, R0, R0   # 0x5384
        C_OR             R4, R0   # 0x5388
        C_MOV            R0, R4   # 0x538a
        MOV_P            R0, 0, R10, R0, R0   # 0x538c
        MOV_P            R4, 1, R0, R0, R0   # 0x5390
        OR               R0, R2, R13, R0   # 0x5394
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x5398
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x539c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x53a0
        MOV_P            R4, 2, R10, R0, R0   # 0x53a4
        MOV_P            R4, 1, R10, R0, R0   # 0x53a8
        MOV_P            R4, 0, R10, R0, R0   # 0x53ac
        MOVI             R0, 2   # 0x53b0
        LD_LOCAL         R1, 40   # 0x53b4
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x53b8
        LD_PRED_LOCAL    2, 192   # 0x53bc
        BRA_PRED         0, L55fc   # 0x53c0
        BRA              L5604   # 0x53c4
L53c8:  MOVI48           R0, 8388608   # 0x53c8
        LD_LOCAL         R13, 68   # 0x53ce
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x53d2
        ST_PRED_LOCAL    1, 32   # 0x53d6
        MOVI48           R9, 8388608   # 0x53da
        C_MOV            R5, R13   # 0x53e0
        LD_LOCAL         R0, 120   # 0x53e2
        MOV_P            R5, 0, R0, R0, R0   # 0x53e6
        AND              R0, R5, R12, R0   # 0x53ea
        C_OR             R0, R8   # 0x53ee
        RCP_F32          R1, R0, R0, R0   # 0x53f0
        FNEG_F0          R4, R0, R0, R0   # 0x53f4
        FFMA_F0          R2, R4, R1, R8   # 0x53f8
        FFMA_ACC_F0      R1, R1, R2   # 0x53fc
        LD_LOCAL         R2, 16   # 0x53fe
        FSUB             R2, R8, R2, R0   # 0x5402
        FABS_F0          R3, R2, R0, R0   # 0x5406
        MOVI48           R6, 1266679808   # 0x540a
        C_FMUL           R3, R6   # 0x5410
        FFMA_F0          R6, R4, R1, R8   # 0x5412
        FFMA_F0          R7, R1, R6, R1   # 0x5416
        AND              R1, R2, R10, R0   # 0x541a
        SETP_LT_U_NP     P2, R0, R1, R9   # 0x541e
        C_MOV            R10, R1   # 0x5422
        MOV_P            R10, 2, R3, R0, R0   # 0x5424
        AND              R3, R10, R12, R0   # 0x5428
        OR               R6, R3, R8, R0   # 0x542c
        FMUL             R3, R6, R7, R0   # 0x5430
        FFMA_F0          R8, R4, R3, R6   # 0x5434
        FFMA_ACC_F0      R3, R8, R7   # 0x5438
        ADDI             R7, R3, -1   # 0x543a
        FSUB             R8, R3, R7, R0   # 0x543e
        MOVI48           R14, 1056964608   # 0x5442
        C_FMUL           R8, R14   # 0x5448
        FFMA_F0          R11, R4, R3, R6   # 0x544a
        FFMA_F0          R0, R0, R8, R11   # 0x544e
        ANDI             R8, R3, 1   # 0x5452
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5456
        C_MOV            R8, R3   # 0x545a
        MOV_P            R8, 1, R7, R0, R0   # 0x545c
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5460
        C_MOV            R12, R3   # 0x5464
        MOV_P            R12, 0, R8, R0, R0   # 0x5466
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x546a
        MOV_P            R12, 0, R7, R0, R0   # 0x546e
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x5472
        C_MOV            R9, R3   # 0x5476
        MOV_P            R9, 0, R12, R0, R0   # 0x5478
        MOVI48           R12, 8388607   # 0x547c
        ADDI             R0, R3, 1   # 0x5482
        FSUB             R3, R0, R3, R0   # 0x5486
        C_FMUL           R3, R14   # 0x548a
        C_MOV            R7, R9   # 0x548c
        MOV_P            R7, 1, R0, R0, R0   # 0x548e
        FFMA_F0          R3, R4, R3, R11   # 0x5492
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5496
        C_MOV            R8, R9   # 0x549a
        MOV_P            R8, 0, R7, R0, R0   # 0x549c
        MOVI             R14, 0   # 0x54a0
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x54a4
        MOV_P            R8, 0, R0, R0, R0   # 0x54a8
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x54ac
        MOV_P            R9, 0, R8, R0, R0   # 0x54b0
        SHRI             R0, R5, 23   # 0x54b4
        MOVI             R3, 0   # 0x54b8
        MOVI             R7, 24   # 0x54bc
        LD_PRED_LOCAL    1, 32   # 0x54c0
        MOV_P            R3, 0, R7, R0, R0   # 0x54c4
        SUB              R0, R3, R0, R0   # 0x54c8
        SHRI             R3, R10, 23   # 0x54cc
        MOVI48           R10, 2147483647   # 0x54d0
        MOVI             R5, 0   # 0x54d6
        MOV_P            R5, 2, R7, R0, R0   # 0x54da
        C_SUB            R3, R5   # 0x54de
        C_ADD            R0, R3   # 0x54e0
        SHRI             R3, R9, 23   # 0x54e2
        C_ADD            R0, R3   # 0x54e6
        MOVI             R8, 1   # 0x54e8
        SUB              R3, R8, R0, R0   # 0x54ec
        SETP_LT_NP       P0, R0, R7, R3   # 0x54f0
        ST_PRED_LOCAL    1, 32   # 0x54f4
        MOV_P            R3, 0, R7, R0, R0   # 0x54f8
        FFMA_F0          R5, R4, R9, R6   # 0x54fc
        AND              R6, R9, R12, R0   # 0x5500
        ADDI             R4, R3, -1   # 0x5504
        SHL              R4, R8, R4, R0   # 0x5508
        SHL              R7, R8, R3, R0   # 0x550c
        ADDI             R7, R7, -1   # 0x5510
        MOVI48           R8, 8388608   # 0x5514
        C_OR             R8, R6   # 0x551a
        C_AND            R7, R8   # 0x551c
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x551e
        ST_PRED_LOCAL    1, 200   # 0x5522
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5526
        ST_PRED_LOCAL    1, 204   # 0x552a
        SHR              R4, R8, R3, R0   # 0x552e
        MOVI48           R8, 1065353216   # 0x5532
        ANDI             R3, R4, 1   # 0x5538
        SETP_NE_NPI      P0, R0, R3, 0   # 0x553c
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x5540
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5544
        PAND             P0, 2, 0   # 0x5548
        POR              P0, 1, 0   # 0x554a
        LD_PRED_LOCAL    2, 200   # 0x554c
        PAND             P0, 1, 0   # 0x5550
        ADDI             R0, R0, -127   # 0x5552
        SHLI             R3, R0, 23   # 0x5556
        C_OR             R3, R6   # 0x555a
        LD_PRED_LOCAL    2, 196   # 0x555c
        POR              P0, 1, 0   # 0x5560
        C_ADD            R3, R8   # 0x5562
        ADDI_P           R4, 0, R4, 1   # 0x5564
        LD_PRED_LOCAL    1, 32   # 0x5568
        MOV_P            R4, 0, R14, R0, R0   # 0x556c
        MOVI48           R5, 4294967169   # 0x5570
        SETP_LT_NP       P0, R0, R5, R0   # 0x5576
        MOV_P            R4, 0, R3, R0, R0   # 0x557a
        MOVI             R3, 127   # 0x557e
        SETP_LT_NP       P0, R0, R3, R0   # 0x5582
        MOVI48           R3, 2139095040   # 0x5586
        MOV_P            R4, 0, R3, R0, R0   # 0x558c
        SETP_EQ_NP       P0, R0, R13, R3   # 0x5590
        MOV_P            R4, 0, R14, R0, R0   # 0x5594
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5598
        MOV_P            R4, 1, R14, R0, R0   # 0x559c
        LD_LOCAL         R0, 24   # 0x55a0
        C_XOR            R0, R2   # 0x55a4
        MOVI48           R2, 2147483648   # 0x55a6
        C_AND            R0, R2   # 0x55ac
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x55ae
        MOV_P            R4, 1, R3, R0, R0   # 0x55b2
        SETP_EQ_NP       P1, R0, R1, R3   # 0x55b6
        MOV_P            R4, 1, R3, R0, R0   # 0x55ba
        C_OR             R4, R0   # 0x55be
        C_MOV            R0, R4   # 0x55c0
        MOV_P            R0, 0, R10, R0, R0   # 0x55c2
        MOV_P            R4, 1, R0, R0, R0   # 0x55c6
        OR               R0, R1, R13, R0   # 0x55ca
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x55ce
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x55d2
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x55d6
        MOV_P            R4, 2, R10, R0, R0   # 0x55da
        MOV_P            R4, 1, R10, R0, R0   # 0x55de
        MOV_P            R4, 0, R10, R0, R0   # 0x55e2
        LD_LOCAL         R0, 40   # 0x55e6
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x55ea
        LD_PRED_LOCAL    2, 192   # 0x55ee
        PXOR             P0, 0, 1   # 0x55f2
        MOVI             R0, 3   # 0x55f4
        BRA_PRED         0, L5604   # 0x55f8
L55fc:  ST_LOCAL         R4, 40   # 0x55fc
        ST_LOCAL         R0, 52   # 0x5600
L5604:  LD_LOCAL         R0, 36   # 0x5604
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5608
        PXOR             P0, 0, 1   # 0x560c
        BRA_PRED         0, L585e   # 0x560e
        MOVI48           R0, 3212836864   # 0x5612
        LD_LOCAL         R1, 12   # 0x5618
        FSUB             R1, R0, R1, R0   # 0x561c
        MOVI48           R0, 8388608   # 0x5620
        LD_LOCAL         R13, 64   # 0x5626
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x562a
        ST_PRED_LOCAL    1, 32   # 0x562e
        MOVI48           R9, 8388608   # 0x5632
        C_MOV            R5, R13   # 0x5638
        LD_LOCAL         R0, 116   # 0x563a
        MOV_P            R5, 0, R0, R0, R0   # 0x563e
        AND              R0, R5, R12, R0   # 0x5642
        C_OR             R0, R8   # 0x5646
        RCP_F32          R2, R0, R0, R0   # 0x5648
        FNEG_F0          R4, R0, R0, R0   # 0x564c
        FFMA_F0          R3, R4, R2, R8   # 0x5650
        FFMA_ACC_F0      R2, R2, R3   # 0x5654
        FABS_F0          R3, R1, R0, R0   # 0x5656
        MOVI48           R6, 1266679808   # 0x565a
        C_FMUL           R3, R6   # 0x5660
        FFMA_F0          R6, R4, R2, R8   # 0x5662
        FFMA_F0          R7, R2, R6, R2   # 0x5666
        AND              R2, R1, R10, R0   # 0x566a
        SETP_LT_U_NP     P2, R0, R2, R9   # 0x566e
        C_MOV            R10, R2   # 0x5672
        MOV_P            R10, 2, R3, R0, R0   # 0x5674
        AND              R3, R10, R12, R0   # 0x5678
        OR               R6, R3, R8, R0   # 0x567c
        FMUL             R3, R6, R7, R0   # 0x5680
        FFMA_F0          R8, R4, R3, R6   # 0x5684
        FFMA_ACC_F0      R3, R8, R7   # 0x5688
        ADDI             R7, R3, -1   # 0x568a
        FSUB             R8, R3, R7, R0   # 0x568e
        MOVI48           R14, 1056964608   # 0x5692
        C_FMUL           R8, R14   # 0x5698
        FFMA_F0          R11, R4, R3, R6   # 0x569a
        FFMA_F0          R0, R0, R8, R11   # 0x569e
        ANDI             R8, R3, 1   # 0x56a2
        SETP_NE_NPI      P1, R0, R8, 0   # 0x56a6
        C_MOV            R8, R3   # 0x56aa
        MOV_P            R8, 1, R7, R0, R0   # 0x56ac
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x56b0
        C_MOV            R12, R3   # 0x56b4
        MOV_P            R12, 0, R8, R0, R0   # 0x56b6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x56ba
        MOV_P            R12, 0, R7, R0, R0   # 0x56be
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x56c2
        C_MOV            R9, R3   # 0x56c6
        MOV_P            R9, 0, R12, R0, R0   # 0x56c8
        MOVI48           R12, 8388607   # 0x56cc
        ADDI             R0, R3, 1   # 0x56d2
        FSUB             R3, R0, R3, R0   # 0x56d6
        C_FMUL           R3, R14   # 0x56da
        C_MOV            R7, R9   # 0x56dc
        MOV_P            R7, 1, R0, R0, R0   # 0x56de
        FFMA_F0          R3, R4, R3, R11   # 0x56e2
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x56e6
        C_MOV            R8, R9   # 0x56ea
        MOV_P            R8, 0, R7, R0, R0   # 0x56ec
        MOVI             R14, 0   # 0x56f0
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x56f4
        MOV_P            R8, 0, R0, R0, R0   # 0x56f8
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x56fc
        MOV_P            R9, 0, R8, R0, R0   # 0x5700
        SHRI             R0, R5, 23   # 0x5704
        MOVI             R3, 0   # 0x5708
        MOVI             R7, 24   # 0x570c
        LD_PRED_LOCAL    1, 32   # 0x5710
        MOV_P            R3, 0, R7, R0, R0   # 0x5714
        SUB              R0, R3, R0, R0   # 0x5718
        SHRI             R3, R10, 23   # 0x571c
        MOVI48           R10, 2147483647   # 0x5720
        MOVI             R5, 0   # 0x5726
        MOV_P            R5, 2, R7, R0, R0   # 0x572a
        C_SUB            R3, R5   # 0x572e
        C_ADD            R0, R3   # 0x5730
        SHRI             R3, R9, 23   # 0x5732
        C_ADD            R0, R3   # 0x5736
        MOVI             R8, 1   # 0x5738
        SUB              R3, R8, R0, R0   # 0x573c
        SETP_LT_NP       P0, R0, R7, R3   # 0x5740
        ST_PRED_LOCAL    1, 32   # 0x5744
        MOV_P            R3, 0, R7, R0, R0   # 0x5748
        FFMA_F0          R5, R4, R9, R6   # 0x574c
        AND              R6, R9, R12, R0   # 0x5750
        ADDI             R4, R3, -1   # 0x5754
        SHL              R4, R8, R4, R0   # 0x5758
        SHL              R7, R8, R3, R0   # 0x575c
        ADDI             R7, R7, -1   # 0x5760
        MOVI48           R8, 8388608   # 0x5764
        C_OR             R8, R6   # 0x576a
        C_AND            R7, R8   # 0x576c
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x576e
        ST_PRED_LOCAL    1, 200   # 0x5772
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5776
        ST_PRED_LOCAL    1, 204   # 0x577a
        SHR              R4, R8, R3, R0   # 0x577e
        MOVI48           R7, 1065353216   # 0x5782
        ANDI             R3, R4, 1   # 0x5788
        SETP_NE_NPI      P0, R0, R3, 0   # 0x578c
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x5790
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5794
        PAND             P0, 2, 0   # 0x5798
        POR              P0, 1, 0   # 0x579a
        LD_PRED_LOCAL    2, 200   # 0x579c
        PAND             P0, 1, 0   # 0x57a0
        ADDI             R0, R0, -127   # 0x57a2
        SHLI             R3, R0, 23   # 0x57a6
        C_OR             R3, R6   # 0x57aa
        LD_PRED_LOCAL    2, 196   # 0x57ac
        POR              P0, 1, 0   # 0x57b0
        MOVI48           R8, 1065353216   # 0x57b2
        C_ADD            R3, R7   # 0x57b8
        ADDI_P           R4, 0, R4, 1   # 0x57ba
        LD_PRED_LOCAL    1, 32   # 0x57be
        MOV_P            R4, 0, R14, R0, R0   # 0x57c2
        MOVI48           R5, 4294967169   # 0x57c6
        SETP_LT_NP       P0, R0, R5, R0   # 0x57cc
        MOV_P            R4, 0, R3, R0, R0   # 0x57d0
        MOVI             R3, 127   # 0x57d4
        SETP_LT_NP       P0, R0, R3, R0   # 0x57d8
        MOVI48           R3, 2139095040   # 0x57dc
        MOV_P            R4, 0, R3, R0, R0   # 0x57e2
        SETP_EQ_NP       P0, R0, R13, R3   # 0x57e6
        MOV_P            R4, 0, R14, R0, R0   # 0x57ea
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x57ee
        MOV_P            R4, 1, R14, R0, R0   # 0x57f2
        LD_LOCAL         R5, 36   # 0x57f6
        XOR              R0, R1, R5, R0   # 0x57fa
        MOVI48           R1, 2147483648   # 0x57fe
        C_AND            R0, R1   # 0x5804
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x5806
        MOV_P            R4, 1, R3, R0, R0   # 0x580a
        SETP_EQ_NP       P1, R0, R2, R3   # 0x580e
        MOV_P            R4, 1, R3, R0, R0   # 0x5812
        OR               R1, R4, R0, R0   # 0x5816
        C_MOV            R0, R1   # 0x581a
        MOV_P            R0, 0, R10, R0, R0   # 0x581c
        MOV_P            R1, 1, R0, R0, R0   # 0x5820
        OR               R0, R2, R13, R0   # 0x5824
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x5828
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x582c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5830
        MOV_P            R1, 2, R10, R0, R0   # 0x5834
        MOV_P            R1, 1, R10, R0, R0   # 0x5838
        MOV_P            R1, 0, R10, R0, R0   # 0x583c
        MOVI             R0, 4   # 0x5840
        LD_LOCAL         R2, 40   # 0x5844
        SETP_LT_F_NP     P0, R0, R1, R2   # 0x5848
        LD_PRED_LOCAL    2, 192   # 0x584c
        C_MOV            R13, R5   # 0x5850
        LD_LOCAL         R2, 52   # 0x5852
        BRA_PRED         0, L5aa8   # 0x5856
        BRA              L5aae   # 0x585a
L585e:  MOVI48           R0, 1082130432   # 0x585e
        LD_LOCAL         R1, 12   # 0x5864
        FSUB             R1, R0, R1, R0   # 0x5868
        MOVI48           R0, 8388608   # 0x586c
        LD_LOCAL         R13, 64   # 0x5872
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x5876
        ST_PRED_LOCAL    1, 32   # 0x587a
        MOVI48           R9, 8388608   # 0x587e
        C_MOV            R5, R13   # 0x5884
        LD_LOCAL         R0, 116   # 0x5886
        MOV_P            R5, 0, R0, R0, R0   # 0x588a
        AND              R0, R5, R12, R0   # 0x588e
        C_OR             R0, R8   # 0x5892
        RCP_F32          R2, R0, R0, R0   # 0x5894
        FNEG_F0          R4, R0, R0, R0   # 0x5898
        FFMA_F0          R3, R4, R2, R8   # 0x589c
        FFMA_ACC_F0      R2, R2, R3   # 0x58a0
        FABS_F0          R3, R1, R0, R0   # 0x58a2
        MOVI48           R6, 1266679808   # 0x58a6
        C_FMUL           R3, R6   # 0x58ac
        FFMA_F0          R6, R4, R2, R8   # 0x58ae
        FFMA_F0          R7, R2, R6, R2   # 0x58b2
        AND              R2, R1, R10, R0   # 0x58b6
        SETP_LT_U_NP     P2, R0, R2, R9   # 0x58ba
        C_MOV            R10, R2   # 0x58be
        MOV_P            R10, 2, R3, R0, R0   # 0x58c0
        AND              R3, R10, R12, R0   # 0x58c4
        OR               R6, R3, R8, R0   # 0x58c8
        FMUL             R3, R6, R7, R0   # 0x58cc
        FFMA_F0          R8, R4, R3, R6   # 0x58d0
        FFMA_ACC_F0      R3, R8, R7   # 0x58d4
        ADDI             R7, R3, -1   # 0x58d6
        FSUB             R8, R3, R7, R0   # 0x58da
        MOVI48           R14, 1056964608   # 0x58de
        C_FMUL           R8, R14   # 0x58e4
        FFMA_F0          R11, R4, R3, R6   # 0x58e6
        FFMA_F0          R0, R0, R8, R11   # 0x58ea
        ANDI             R8, R3, 1   # 0x58ee
        SETP_NE_NPI      P1, R0, R8, 0   # 0x58f2
        C_MOV            R8, R3   # 0x58f6
        MOV_P            R8, 1, R7, R0, R0   # 0x58f8
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x58fc
        C_MOV            R12, R3   # 0x5900
        MOV_P            R12, 0, R8, R0, R0   # 0x5902
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5906
        MOV_P            R12, 0, R7, R0, R0   # 0x590a
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x590e
        C_MOV            R9, R3   # 0x5912
        MOV_P            R9, 0, R12, R0, R0   # 0x5914
        MOVI48           R12, 8388607   # 0x5918
        ADDI             R0, R3, 1   # 0x591e
        FSUB             R3, R0, R3, R0   # 0x5922
        C_FMUL           R3, R14   # 0x5926
        C_MOV            R7, R9   # 0x5928
        MOV_P            R7, 1, R0, R0, R0   # 0x592a
        FFMA_F0          R3, R4, R3, R11   # 0x592e
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5932
        C_MOV            R8, R9   # 0x5936
        MOV_P            R8, 0, R7, R0, R0   # 0x5938
        MOVI             R14, 0   # 0x593c
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x5940
        MOV_P            R8, 0, R0, R0, R0   # 0x5944
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x5948
        MOV_P            R9, 0, R8, R0, R0   # 0x594c
        SHRI             R0, R5, 23   # 0x5950
        MOVI             R3, 0   # 0x5954
        MOVI             R7, 24   # 0x5958
        LD_PRED_LOCAL    1, 32   # 0x595c
        MOV_P            R3, 0, R7, R0, R0   # 0x5960
        SUB              R0, R3, R0, R0   # 0x5964
        SHRI             R3, R10, 23   # 0x5968
        MOVI48           R10, 2147483647   # 0x596c
        MOVI             R5, 0   # 0x5972
        MOV_P            R5, 2, R7, R0, R0   # 0x5976
        C_SUB            R3, R5   # 0x597a
        C_ADD            R0, R3   # 0x597c
        SHRI             R3, R9, 23   # 0x597e
        C_ADD            R0, R3   # 0x5982
        MOVI             R8, 1   # 0x5984
        SUB              R3, R8, R0, R0   # 0x5988
        SETP_LT_NP       P0, R0, R7, R3   # 0x598c
        ST_PRED_LOCAL    1, 32   # 0x5990
        MOV_P            R3, 0, R7, R0, R0   # 0x5994
        FFMA_F0          R5, R4, R9, R6   # 0x5998
        AND              R6, R9, R12, R0   # 0x599c
        ADDI             R4, R3, -1   # 0x59a0
        SHL              R4, R8, R4, R0   # 0x59a4
        SHL              R7, R8, R3, R0   # 0x59a8
        ADDI             R7, R7, -1   # 0x59ac
        MOVI48           R8, 8388608   # 0x59b0
        C_OR             R8, R6   # 0x59b6
        C_AND            R7, R8   # 0x59b8
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x59ba
        ST_PRED_LOCAL    1, 200   # 0x59be
        SETP_EQ_NP       P0, R0, R7, R4   # 0x59c2
        ST_PRED_LOCAL    1, 204   # 0x59c6
        SHR              R4, R8, R3, R0   # 0x59ca
        MOVI48           R7, 1065353216   # 0x59ce
        ANDI             R3, R4, 1   # 0x59d4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x59d8
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x59dc
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x59e0
        PAND             P0, 2, 0   # 0x59e4
        POR              P0, 1, 0   # 0x59e6
        LD_PRED_LOCAL    2, 200   # 0x59e8
        PAND             P0, 1, 0   # 0x59ec
        ADDI             R0, R0, -127   # 0x59ee
        SHLI             R3, R0, 23   # 0x59f2
        C_OR             R3, R6   # 0x59f6
        LD_PRED_LOCAL    2, 196   # 0x59f8
        POR              P0, 1, 0   # 0x59fc
        MOVI48           R8, 1065353216   # 0x59fe
        C_ADD            R3, R7   # 0x5a04
        ADDI_P           R4, 0, R4, 1   # 0x5a06
        LD_PRED_LOCAL    1, 32   # 0x5a0a
        MOV_P            R4, 0, R14, R0, R0   # 0x5a0e
        MOVI48           R5, 4294967169   # 0x5a12
        SETP_LT_NP       P0, R0, R5, R0   # 0x5a18
        MOV_P            R4, 0, R3, R0, R0   # 0x5a1c
        MOVI             R3, 127   # 0x5a20
        SETP_LT_NP       P0, R0, R3, R0   # 0x5a24
        MOVI48           R3, 2139095040   # 0x5a28
        MOV_P            R4, 0, R3, R0, R0   # 0x5a2e
        SETP_EQ_NP       P0, R0, R13, R3   # 0x5a32
        MOV_P            R4, 0, R14, R0, R0   # 0x5a36
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5a3a
        MOV_P            R4, 1, R14, R0, R0   # 0x5a3e
        LD_LOCAL         R5, 36   # 0x5a42
        XOR              R0, R1, R5, R0   # 0x5a46
        MOVI48           R1, 2147483648   # 0x5a4a
        C_AND            R0, R1   # 0x5a50
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x5a52
        MOV_P            R4, 1, R3, R0, R0   # 0x5a56
        SETP_EQ_NP       P1, R0, R2, R3   # 0x5a5a
        MOV_P            R4, 1, R3, R0, R0   # 0x5a5e
        OR               R1, R4, R0, R0   # 0x5a62
        C_MOV            R0, R1   # 0x5a66
        MOV_P            R0, 0, R10, R0, R0   # 0x5a68
        MOV_P            R1, 1, R0, R0, R0   # 0x5a6c
        OR               R0, R2, R13, R0   # 0x5a70
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x5a74
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x5a78
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5a7c
        MOV_P            R1, 2, R10, R0, R0   # 0x5a80
        MOV_P            R1, 1, R10, R0, R0   # 0x5a84
        MOV_P            R1, 0, R10, R0, R0   # 0x5a88
        LD_LOCAL         R0, 40   # 0x5a8c
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x5a90
        LD_PRED_LOCAL    2, 192   # 0x5a94
        PXOR             P0, 0, 1   # 0x5a98
        MOVI             R0, 5   # 0x5a9a
        C_MOV            R13, R5   # 0x5a9e
        LD_LOCAL         R2, 52   # 0x5aa0
        BRA_PRED         0, L5aae   # 0x5aa4
L5aa8:  ST_LOCAL         R1, 40   # 0x5aa8
        C_MOV            R2, R0   # 0x5aac
L5aae:  MOVI             R1, 2   # 0x5aae
        SETP_LT_NP       P0, R0, R1, R2   # 0x5ab2
        LD_LOCAL         R9, 76   # 0x5ab6
        LD_LOCAL         R6, 80   # 0x5aba
        LD_LOCAL         R14, 100   # 0x5abe
        LD_LOCAL         R3, 92   # 0x5ac2
        LD_LOCAL         R7, 84   # 0x5ac6
        LD_LOCAL         R4, 96   # 0x5aca
        LD_LOCAL         R5, 28   # 0x5ace
        BRA_PRED         0, L5af8   # 0x5ad2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x5ad6
        BRA_PRED         0, L5b2e   # 0x5ada
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x5ade
        BRA_PRED         0, L5b68   # 0x5ae2
        C_MOV            R10, R2   # 0x5ae6
        SETP_EQ_NPI      P0, R0, R2, 2   # 0x5ae8
        BRA_PRED         4, L5b8a   # 0x5aec
        MOVI48           R9, 1065353216   # 0x5af0
        C_BRA            L5b50   # 0x5af6
L5af8:  SETP_EQ_NPI      P0, R0, R2, 3   # 0x5af8
        BRA_PRED         0, L5b48   # 0x5afc
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x5b00
        BRA_PRED         0, L61a6   # 0x5b04
        C_MOV            R10, R2   # 0x5b08
        SETP_EQ_NPI      P0, R0, R2, 5   # 0x5b0a
        BRA_PRED         4, L5b8a   # 0x5b0e
        MOVI48           R6, 3212836864   # 0x5b12
        MOVI             R3, 0   # 0x5b18
        MOVI             R7, 0   # 0x5b1c
        MOVI             R4, 0   # 0x5b20
        MOVI             R14, 0   # 0x5b24
        MOVI             R9, 0   # 0x5b28
        C_BRA            L5b8a   # 0x5b2c
L5b2e:  C_MOV            R10, R2   # 0x5b2e
        MOVI             R9, 0   # 0x5b30
        MOVI48           R14, 1065353216   # 0x5b34
        MOVI48           R7, 1048576000   # 0x5b3a
        MOVI48           R3, 1061158912   # 0x5b40
        C_BRA            L5b80   # 0x5b46
L5b48:  C_MOV            R10, R2   # 0x5b48
        MOVI48           R9, 3212836864   # 0x5b4a
L5b50:  MOVI             R14, 0   # 0x5b50
        MOVI48           R3, 1061158912   # 0x5b54
        MOVI48           R7, 1061158912   # 0x5b5a
        MOVI48           R4, 1061158912   # 0x5b60
        C_BRA            L5b86   # 0x5b66
L5b68:  C_MOV            R10, R2   # 0x5b68
        MOVI             R9, 0   # 0x5b6a
        MOVI48           R14, 3212836864   # 0x5b6e
        MOVI48           R7, 1061158912   # 0x5b74
        MOVI48           R3, 1048576000   # 0x5b7a
L5b80:  MOVI48           R4, 1048576000   # 0x5b80
L5b86:  MOVI             R6, 0   # 0x5b86
L5b8a:  LD_LOCAL         R0, 12   # 0x5b8a
        LD_LOCAL         R11, 40   # 0x5b8e
        FFMA_F0          R12, R13, R11, R0   # 0x5b92
        LD_LOCAL         R0, 16   # 0x5b96
        LD_LOCAL         R2, 24   # 0x5b9a
        FFMA_F0          R13, R2, R11, R0   # 0x5b9e
        LD_LOCAL         R0, 20   # 0x5ba2
        FFMA_F0          R2, R5, R11, R0   # 0x5ba6
        MOVI48           R0, 4294967295   # 0x5baa
        SETP_LT_NP       P0, R0, R0, R10   # 0x5bb0
        ST_LOCAL         R2, 52   # 0x5bb4
        ST_LOCAL         R13, 56   # 0x5bb8
        ST_LOCAL         R12, 64   # 0x5bbc
        BRA_PRED         4, L5bec   # 0x5bc0
        MOVI             R0, 0   # 0x5bc4
        ST_LOCAL         R0, 68   # 0x5bc8
        MOVI             R5, 0   # 0x5bcc
        MOVI             R11, 0   # 0x5bd0
        MOVI             R1, 0   # 0x5bd4
        MOVI             R13, 0   # 0x5bd8
        MOVI48           R12, 8388607   # 0x5bdc
        MOVI48           R10, 2147483647   # 0x5be2
        BRA              L5ec4   # 0x5be8
L5bec:  LD_GLOBAL        R1, R1, 28   # 0x5bec
        LD_LOCAL         R0, 48   # 0x5bf0
        ST_LOCAL         R0, 48   # 0x5bf4
        MULI             R3, R0, 40   # 0x5bf8
        LD_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x5bfc
        FSUB             R4, R12, R0, R0   # 0x5c00
        ST_LOCAL         R4, 80   # 0x5c04
        LD_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x5c08
        FSUB             R5, R13, R0, R0   # 0x5c0c
        ST_LOCAL         R5, 76   # 0x5c10
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x5c14
        FSUB             R0, R2, R0, R0   # 0x5c18
        ST_LOCAL         R0, 40   # 0x5c1c
        FMUL             R0, R0, R0, R0   # 0x5c20
        FFMA_ACC_F0      R0, R5, R5   # 0x5c24
        FFMA_F0          R5, R4, R4, R0   # 0x5c26
        MOVI48           R7, 8388607   # 0x5c2a
        MOVI48           R12, 1266679808   # 0x5c30
        FMUL             R0, R5, R12, R0   # 0x5c36
        MOVI48           R11, 8388608   # 0x5c3a
        SETP_LT_U_NP     P0, R0, R5, R11   # 0x5c40
        C_MOV            R4, R5   # 0x5c44
        MOV_P            R4, 0, R0, R0, R0   # 0x5c46
        MOVI             R0, 0   # 0x5c4a
        MOVI             R2, 24   # 0x5c4e
        MOV_P            R0, 0, R2, R0, R0   # 0x5c52
        SHRI             R6, R4, 23   # 0x5c56
        SUB              R0, R6, R0, R0   # 0x5c5a
        C_AND            R4, R7   # 0x5c5e
        ADDI             R0, R0, -127   # 0x5c60
        ANDI             R6, R0, 1   # 0x5c64
        SHLI             R6, R6, 23   # 0x5c68
        C_OR             R4, R6   # 0x5c6c
        C_ADD            R4, R8   # 0x5c6e
        RSQRT_F32        R6, R4, R0, R0   # 0x5c70
        FMUL             R7, R4, R6, R0   # 0x5c74
        MOVI48           R13, 1056964608   # 0x5c78
        C_FMUL           R6, R13   # 0x5c7e
        MOVI48           R2, 1065353216   # 0x5c80
        FNEG_F0          R8, R7, R0, R0   # 0x5c86
        FFMA_F0          R8, R8, R6, R13   # 0x5c8a
        FFMA_ACC_F0      R7, R7, R8   # 0x5c8e
        FNEG_F0          R9, R7, R0, R0   # 0x5c90
        FFMA_ACC_F0      R4, R9, R7   # 0x5c94
        FFMA_ACC_F0      R6, R6, R8   # 0x5c96
        FFMA_F0          R4, R4, R6, R7   # 0x5c98
        ANDI             R0, R0, 1022   # 0x5c9c
        SHLI             R0, R0, 22   # 0x5ca0
        C_ADD            R4, R0   # 0x5ca4
        MOVI48           R14, 2139095040   # 0x5ca6
        SETP_EQ_NP       P0, R0, R5, R14   # 0x5cac
        MOV_P            R4, 0, R5, R0, R0   # 0x5cb0
        MOVI48           R7, 2147483647   # 0x5cb4
        AND              R0, R5, R7, R0   # 0x5cba
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x5cbe
        MOV_P            R4, 0, R5, R0, R0   # 0x5cc2
        SETP_LT_NPI      P0, R0, R5, 0   # 0x5cc6
        C_MOV            R5, R4   # 0x5cca
        MOV_P            R5, 0, R7, R0, R0   # 0x5ccc
        SETP_NE_NPI      P0, R0, R0, 0   # 0x5cd0
        MOV_P            R4, 0, R5, R0, R0   # 0x5cd4
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x5cd8
        MOV_P            R4, 0, R7, R0, R0   # 0x5cdc
        AND              R5, R4, R7, R0   # 0x5ce0
        FMUL             R0, R5, R12, R0   # 0x5ce4
        SETP_LT_U_NP     P1, R0, R5, R11   # 0x5ce8
        C_MOV            R10, R5   # 0x5cec
        MOV_P            R10, 1, R0, R0, R0   # 0x5cee
        MOVI48           R0, 8388607   # 0x5cf2
        C_AND            R0, R10   # 0x5cf8
        C_OR             R0, R2   # 0x5cfa
        RCP_F32          R7, R0, R0, R0   # 0x5cfc
        FNEG_F0          R6, R0, R0, R0   # 0x5d00
        FFMA_F0          R8, R6, R7, R2   # 0x5d04
        FFMA_ACC_F0      R7, R7, R8   # 0x5d08
        FFMA_F0          R8, R6, R7, R2   # 0x5d0a
        FFMA_ACC_F0      R7, R7, R8   # 0x5d0e
        FFMA_F0          R8, R6, R7, R2   # 0x5d10
        FFMA_ACC_F0      R7, R8, R7   # 0x5d14
        ADDI             R8, R7, -1   # 0x5d16
        FSUB             R9, R7, R8, R0   # 0x5d1a
        C_FMUL           R9, R13   # 0x5d1e
        FFMA_F0          R11, R6, R7, R2   # 0x5d20
        FFMA_F0          R0, R0, R9, R11   # 0x5d24
        ANDI             R9, R7, 1   # 0x5d28
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5d2c
        C_MOV            R9, R7   # 0x5d30
        MOV_P            R9, 0, R8, R0, R0   # 0x5d32
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5d36
        C_MOV            R12, R7   # 0x5d3a
        MOV_P            R12, 2, R9, R0, R0   # 0x5d3c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5d40
        MOV_P            R12, 2, R8, R0, R0   # 0x5d44
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x5d48
        C_MOV            R0, R7   # 0x5d4c
        MOV_P            R0, 2, R12, R0, R0   # 0x5d4e
        ADDI             R8, R7, 1   # 0x5d52
        FSUB             R7, R8, R7, R0   # 0x5d56
        C_FMUL           R7, R13   # 0x5d5a
        C_MOV            R9, R0   # 0x5d5c
        MOV_P            R9, 0, R8, R0, R0   # 0x5d5e
        FFMA_F0          R7, R6, R7, R11   # 0x5d62
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5d66
        C_MOV            R12, R0   # 0x5d6a
        MOV_P            R12, 0, R9, R0, R0   # 0x5d6c
        MOVI             R13, 0   # 0x5d70
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5d74
        MOV_P            R12, 0, R8, R0, R0   # 0x5d78
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x5d7c
        MOV_P            R0, 0, R12, R0, R0   # 0x5d80
        SHRI             R7, R10, 23   # 0x5d84
        MOVI             R8, 0   # 0x5d88
        MOVI             R10, 24   # 0x5d8c
        MOV_P            R8, 1, R10, R0, R0   # 0x5d90
        SUB              R7, R8, R7, R0   # 0x5d94
        SHRI             R8, R0, 23   # 0x5d98
        ADD              R9, R8, R7, R0   # 0x5d9c
        MOVI48           R7, 4294967170   # 0x5da0
        C_SUB            R7, R9   # 0x5da6
        SETP_LT_NP       P0, R0, R10, R7   # 0x5da8
        ST_PRED_LOCAL    1, 32   # 0x5dac
        MOVI             R8, 24   # 0x5db0
        MOV_P            R7, 0, R8, R0, R0   # 0x5db4
        FFMA_F0          R8, R6, R0, R2   # 0x5db8
        MOVI48           R2, 8388607   # 0x5dbc
        C_AND            R0, R2   # 0x5dc2
        ADDI             R6, R7, -1   # 0x5dc4
        MOVI             R2, 1   # 0x5dc8
        SHL              R10, R2, R6, R0   # 0x5dcc
        SHL              R11, R2, R7, R0   # 0x5dd0
        MOVI48           R2, 8388608   # 0x5dd4
        OR               R12, R0, R2, R0   # 0x5dda
        SHR              R6, R12, R7, R0   # 0x5dde
        ADDI             R7, R11, -1   # 0x5de2
        C_AND            R7, R12   # 0x5de6
        MOVI48           R12, 8388607   # 0x5de8
        SETP_LT_U_NP     P0, R0, R10, R7   # 0x5dee
        ST_PRED_LOCAL    1, 200   # 0x5df2
        SETP_EQ_NP       P0, R0, R7, R10   # 0x5df6
        ST_PRED_LOCAL    1, 204   # 0x5dfa
        MOVI48           R10, 2147483647   # 0x5dfe
        SHLI             R7, R9, 23   # 0x5e04
        C_OR             R0, R7   # 0x5e08
        ANDI             R7, R6, 1   # 0x5e0a
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5e0e
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x5e12
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5e16
        MOVI48           R2, 1065353216   # 0x5e1a
        PAND             P0, 2, 0   # 0x5e20
        POR              P0, 1, 0   # 0x5e22
        LD_PRED_LOCAL    2, 192   # 0x5e24
        LD_PRED_LOCAL    4, 196   # 0x5e28
        PAND             P0, 2, 0   # 0x5e2c
        MOVI48           R8, 1065353216   # 0x5e2e
        C_ADD            R0, R2   # 0x5e34
        LD_PRED_LOCAL    4, 192   # 0x5e36
        POR              P0, 2, 0   # 0x5e3a
        ADDI_P           R6, 0, R6, 1   # 0x5e3c
        LD_PRED_LOCAL    1, 32   # 0x5e40
        MOV_P            R6, 0, R13, R0, R0   # 0x5e44
        MOVI48           R2, 4294967169   # 0x5e48
        SETP_LT_NP       P0, R0, R2, R9   # 0x5e4e
        MOV_P            R6, 0, R0, R0, R0   # 0x5e52
        MOVI             R0, 127   # 0x5e56
        SETP_LT_NP       P0, R0, R0, R9   # 0x5e5a
        LD_LOCAL         R9, 76   # 0x5e5e
        MOV_P            R6, 0, R14, R0, R0   # 0x5e62
        SETP_EQ_NP       P0, R0, R5, R14   # 0x5e66
        MOV_P            R6, 0, R13, R0, R0   # 0x5e6a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x5e6e
        MOV_P            R6, 0, R14, R0, R0   # 0x5e72
        SETP_LT_U_NP     P0, R0, R14, R5   # 0x5e76
        MOVI48           R0, 2147483648   # 0x5e7a
        C_AND            R0, R4   # 0x5e80
        OR               R14, R6, R0, R0   # 0x5e82
        LD_LOCAL         R6, 80   # 0x5e86
        MOV_P            R14, 0, R10, R0, R0   # 0x5e8a
        LD_LOCAL         R0, 48   # 0x5e8e
        C_SHLI           R0, 2   # 0x5e92
        ADDI             R0, R0, 2560   # 0x5e94
        LD_GLOBAL_IDX    R2, R1, R3, 0, 36   # 0x5e98
        LD_GLOBAL_IDX    R11, R1, R3, 0, 32   # 0x5e9c
        LD_GLOBAL_IDX    R5, R1, R3, 0, 28   # 0x5ea0
        LD_GLOBAL_IDX    R4, R1, R3, 0, 24   # 0x5ea4
        LD_GLOBAL_IDX    R7, R1, R3, 0, 20   # 0x5ea8
        LD_GLOBAL_IDX    R3, R1, R3, 0, 16   # 0x5eac
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x5eb0
        ST_LOCAL         R0, 68   # 0x5eb4
        C_MOV            R1, R2   # 0x5eb8
        C_FMUL           R6, R14   # 0x5eba
        C_FMUL           R9, R14   # 0x5ebc
        LD_LOCAL         R0, 40   # 0x5ebe
        C_FMUL           R14, R0   # 0x5ec2
L5ec4:  LD_LOCAL         R0, 132   # 0x5ec4
        C_FMUL           R11, R0   # 0x5ec8
        ST_LOCAL         R11, 40   # 0x5eca
        LD_LOCAL         R0, 136   # 0x5ece
        FMUL             R0, R0, R5, R0   # 0x5ed2
        ST_LOCAL         R0, 48   # 0x5ed6
        LD_LOCAL         R0, 128   # 0x5eda
        C_FMUL           R1, R0   # 0x5ede
        SETP_LT_F_NP     P0, R0, R13, R5   # 0x5ee0
        MOVI             R11, 2   # 0x5ee4
        ST_LOCAL         R9, 76   # 0x5ee8
        ST_LOCAL         R6, 80   # 0x5eec
        ST_LOCAL         R14, 100   # 0x5ef0
        BRA_PRED         4, L5f16   # 0x5ef4
        ST_LOCAL         R4, 96   # 0x5ef8
        ST_LOCAL         R3, 92   # 0x5efc
        LD_LOCAL         R2, 104   # 0x5f00
        LD_LOCAL         R3, 108   # 0x5f04
        LD_LOCAL         R4, 112   # 0x5f08
        MOVI48           R13, 8388608   # 0x5f0c
        BRA              L7426   # 0x5f12
L5f16:  ST_LOCAL         R1, 120   # 0x5f16
        LD_LOCAL         R5, 28   # 0x5f1a
        FMUL             R0, R5, R14, R0   # 0x5f1e
        LD_LOCAL         R1, 24   # 0x5f22
        FFMA_ACC_F0      R0, R9, R1   # 0x5f26
        LD_LOCAL         R1, 36   # 0x5f28
        FFMA_F0          R1, R6, R1, R0   # 0x5f2c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x5f30
        FNEG_F0          R13, R6, R0, R0   # 0x5f34
        MOV_P            R13, 0, R6, R0, R0   # 0x5f38
        FNEG_F0          R2, R9, R0, R0   # 0x5f3c
        MOV_P            R2, 0, R9, R0, R0   # 0x5f40
        FNEG_F0          R0, R14, R0, R0   # 0x5f44
        MOV_P            R0, 0, R14, R0, R0   # 0x5f48
        ST_LOCAL         R0, 116   # 0x5f4c
        LD_LOCAL         R0, 88   # 0x5f50
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x5f54
        ST_LOCAL         R2, 72   # 0x5f58
        BRA_PRED         0, L61e8   # 0x5f5c
        SETP_LT_F_NP     P0, R0, R4, R7   # 0x5f60
        C_MOV            R2, R4   # 0x5f64
        MOV_P            R2, 0, R7, R0, R0   # 0x5f66
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x5f6a
        C_MOV            R0, R2   # 0x5f6e
        MOV_P            R0, 0, R3, R0, R0   # 0x5f70
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x5f74
        MOV_P            R2, 0, R0, R0, R0   # 0x5f78
        ST_LOCAL         R3, 92   # 0x5f7c
        LD_LOCAL         R3, 140   # 0x5f80
        SHLI             R0, R3, 13   # 0x5f84
        C_XOR            R0, R3   # 0x5f88
        SHRI             R5, R0, 17   # 0x5f8a
        C_XOR            R0, R5   # 0x5f8e
        SHLI             R5, R0, 5   # 0x5f90
        C_XOR            R0, R5   # 0x5f94
        ST_LOCAL         R0, 140   # 0x5f96
        SHRI             R0, R0, 8   # 0x5f9a
        CVT_F32_U32      R5, R0, R0, R0   # 0x5f9e
        MOVI48           R0, 864026624   # 0x5fa2
        C_FMUL           R5, R0   # 0x5fa8
        SETP_LE_F_NP     P0, R0, R2, R5   # 0x5faa
        BRA_PRED         0, L61cc   # 0x5fae
        FABS_F0          R0, R2, R0, R0   # 0x5fb2
        MOVI48           R3, 1266679808   # 0x5fb6
        C_FMUL           R0, R3   # 0x5fbc
        AND              R6, R2, R10, R0   # 0x5fbe
        ST_LOCAL         R7, 84   # 0x5fc2
        MOVI48           R3, 8388608   # 0x5fc6
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x5fcc
        C_MOV            R11, R6   # 0x5fd0
        MOV_P            R11, 1, R0, R0, R0   # 0x5fd2
        AND              R0, R11, R12, R0   # 0x5fd6
        C_OR             R0, R8   # 0x5fda
        RCP_F32          R7, R0, R0, R0   # 0x5fdc
        FNEG_F0          R10, R0, R0, R0   # 0x5fe0
        MOVI48           R3, 1065353216   # 0x5fe4
        FFMA_F0          R8, R10, R7, R3   # 0x5fea
        FFMA_ACC_F0      R7, R7, R8   # 0x5fee
        FFMA_F0          R8, R10, R7, R3   # 0x5ff0
        FFMA_ACC_F0      R7, R7, R8   # 0x5ff4
        FFMA_F0          R8, R10, R7, R3   # 0x5ff6
        FFMA_ACC_F0      R7, R8, R7   # 0x5ffa
        ADDI             R8, R7, -1   # 0x5ffc
        FSUB             R9, R7, R8, R0   # 0x6000
        MOVI48           R14, 1056964608   # 0x6004
        C_FMUL           R9, R14   # 0x600a
        FFMA_F0          R12, R10, R7, R3   # 0x600c
        FFMA_F0          R0, R0, R9, R12   # 0x6010
        ANDI             R9, R7, 1   # 0x6014
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6018
        C_MOV            R9, R7   # 0x601c
        MOV_P            R9, 0, R8, R0, R0   # 0x601e
        ST_LOCAL         R13, 124   # 0x6022
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x6026
        C_MOV            R13, R7   # 0x602a
        MOV_P            R13, 2, R9, R0, R0   # 0x602c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x6030
        MOV_P            R13, 2, R8, R0, R0   # 0x6034
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x6038
        C_MOV            R0, R7   # 0x603c
        MOV_P            R0, 2, R13, R0, R0   # 0x603e
        ADDI             R8, R7, 1   # 0x6042
        FSUB             R7, R8, R7, R0   # 0x6046
        C_FMUL           R7, R14   # 0x604a
        C_MOV            R9, R0   # 0x604c
        MOV_P            R9, 0, R8, R0, R0   # 0x604e
        FFMA_F0          R7, R10, R7, R12   # 0x6052
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6056
        C_MOV            R13, R0   # 0x605a
        MOV_P            R13, 0, R9, R0, R0   # 0x605c
        MOVI             R9, 0   # 0x6060
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x6064
        MOV_P            R13, 0, R8, R0, R0   # 0x6068
        MOVI             R7, 0   # 0x606c
        SETP_LT_F_NP     P0, R0, R7, R12   # 0x6070
        MOV_P            R0, 0, R13, R0, R0   # 0x6074
        SHRI             R7, R11, 23   # 0x6078
        MOVI             R11, 0   # 0x607c
        MOVI             R8, 0   # 0x6080
        MOVI             R12, 24   # 0x6084
        MOV_P            R8, 1, R12, R0, R0   # 0x6088
        SUB              R7, R8, R7, R0   # 0x608c
        SHRI             R8, R0, 23   # 0x6090
        ADD              R9, R8, R7, R0   # 0x6094
        MOVI48           R7, 4294967170   # 0x6098
        C_SUB            R7, R9   # 0x609e
        SETP_LT_NP       P0, R0, R12, R7   # 0x60a0
        ST_PRED_LOCAL    1, 32   # 0x60a4
        MOV_P            R7, 0, R12, R0, R0   # 0x60a8
        FFMA_F0          R8, R10, R0, R3   # 0x60ac
        MOVI48           R10, 8388607   # 0x60b0
        C_AND            R0, R10   # 0x60b6
        ADDI             R10, R7, -1   # 0x60b8
        MOVI             R3, 1   # 0x60bc
        SHL              R12, R3, R10, R0   # 0x60c0
        SHL              R13, R3, R7, R0   # 0x60c4
        MOVI48           R3, 8388608   # 0x60c8
        OR               R14, R0, R3, R0   # 0x60ce
        SHR              R10, R14, R7, R0   # 0x60d2
        ADDI             R7, R13, -1   # 0x60d6
        C_AND            R7, R14   # 0x60da
        LD_LOCAL         R14, 100   # 0x60dc
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x60e0
        ST_PRED_LOCAL    1, 200   # 0x60e4
        LD_LOCAL         R13, 124   # 0x60e8
        SETP_EQ_NP       P0, R0, R7, R12   # 0x60ec
        ST_PRED_LOCAL    1, 204   # 0x60f0
        MOVI48           R12, 8388607   # 0x60f4
        SHLI             R7, R9, 23   # 0x60fa
        C_OR             R0, R7   # 0x60fe
        ANDI             R7, R10, 1   # 0x6100
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6104
        MOVI             R3, 0   # 0x6108
        SETP_LT_F_NP     P1, R0, R3, R8   # 0x610c
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x6110
        MOVI48           R3, 1065353216   # 0x6114
        PAND             P0, 2, 0   # 0x611a
        POR              P0, 1, 0   # 0x611c
        LD_PRED_LOCAL    2, 192   # 0x611e
        LD_PRED_LOCAL    4, 196   # 0x6122
        PAND             P0, 2, 0   # 0x6126
        MOVI48           R8, 1065353216   # 0x6128
        C_ADD            R0, R3   # 0x612e
        LD_PRED_LOCAL    4, 192   # 0x6130
        POR              P0, 2, 0   # 0x6134
        ADDI_P           R10, 0, R10, 1   # 0x6136
        LD_PRED_LOCAL    1, 32   # 0x613a
        MOV_P            R10, 0, R11, R0, R0   # 0x613e
        MOVI48           R3, 4294967169   # 0x6142
        SETP_LT_NP       P0, R0, R3, R9   # 0x6148
        LD_LOCAL         R7, 84   # 0x614c
        MOV_P            R10, 0, R0, R0, R0   # 0x6150
        MOVI             R0, 127   # 0x6154
        SETP_LT_NP       P0, R0, R0, R9   # 0x6158
        LD_LOCAL         R9, 76   # 0x615c
        MOVI48           R3, 2139095040   # 0x6160
        MOV_P            R10, 0, R3, R0, R0   # 0x6166
        SETP_EQ_NP       P0, R0, R6, R3   # 0x616a
        MOV_P            R10, 0, R11, R0, R0   # 0x616e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x6172
        MOV_P            R10, 0, R3, R0, R0   # 0x6176
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x617a
        LD_LOCAL         R6, 80   # 0x617e
        MOVI48           R0, 2147483648   # 0x6182
        C_AND            R0, R2   # 0x6188
        C_OR             R0, R10   # 0x618a
        MOVI48           R10, 2147483647   # 0x618c
        MOV_P            R0, 0, R10, R0, R0   # 0x6192
        LD_LOCAL         R3, 92   # 0x6196
        C_FMUL           R3, R0   # 0x619a
        C_FMUL           R7, R0   # 0x619c
        C_FMUL           R4, R0   # 0x619e
        ST_LOCAL         R4, 96   # 0x61a0
        C_BRA            L61d4   # 0x61a4
L61a6:  C_MOV            R10, R2   # 0x61a6
        MOVI48           R6, 1065353216   # 0x61a8
        MOVI             R14, 0   # 0x61ae
        MOVI48           R3, 1061158912   # 0x61b2
        MOVI48           R7, 1061158912   # 0x61b8
        MOVI48           R4, 1061158912   # 0x61be
        MOVI             R9, 0   # 0x61c4
        BRA              L5b8a   # 0x61c8
L61cc:  ST_LOCAL         R4, 96   # 0x61cc
        LD_LOCAL         R3, 92   # 0x61d0
L61d4:  SETP_LE_F_NP     P0, R0, R2, R5   # 0x61d4
        LD_LOCAL         R4, 96   # 0x61d8
        LD_LOCAL         R5, 28   # 0x61dc
        LD_LOCAL         R2, 72   # 0x61e0
        BRA_PRED         0, L69ae   # 0x61e4
L61e8:  LD_LOCAL         R0, 128   # 0x61e8
        C_FMUL           R0, R4   # 0x61ec
        ST_LOCAL         R0, 128   # 0x61ee
        LD_LOCAL         R0, 132   # 0x61f2
        C_FMUL           R0, R7   # 0x61f6
        ST_LOCAL         R0, 132   # 0x61f8
        LD_LOCAL         R0, 136   # 0x61fc
        C_FMUL           R0, R3   # 0x6200
        ST_LOCAL         R0, 136   # 0x6202
        LD_LOCAL         R11, 68   # 0x6206
        SETP_EQ_NPI      P0, R0, R11, 1   # 0x620a
        ST_LOCAL         R3, 92   # 0x620e
        ST_LOCAL         R4, 96   # 0x6212
        BRA_PRED         0, L695a   # 0x6216
        SETP_NE_NPI      P0, R0, R11, 0   # 0x621a
        BRA_PRED         0, L69cc   # 0x621e
        ST_LOCAL         R7, 84   # 0x6222
        MOVI48           R3, 864026624   # 0x6226
        MOVI48           R5, 3212836864   # 0x622c
        LD_LOCAL         R6, 140   # 0x6232
L6236:  SHLI             R0, R6, 13   # 0x6236
        C_XOR            R0, R6   # 0x623a
        SHRI             R1, R0, 17   # 0x623c
        C_XOR            R0, R1   # 0x6240
        SHLI             R1, R0, 5   # 0x6242
        C_XOR            R1, R0   # 0x6246
        SHLI             R0, R1, 13   # 0x6248
        C_XOR            R0, R1   # 0x624c
        SHRI             R2, R0, 17   # 0x624e
        C_XOR            R0, R2   # 0x6252
        SHLI             R2, R0, 5   # 0x6254
        XOR              R6, R2, R0, R0   # 0x6258
        C_SHRI           R1, 8   # 0x625c
        SHRI             R0, R6, 8   # 0x625e
        CVT_F32_U32      R0, R0, R0, R0   # 0x6262
        CVT_F32_U32      R1, R1, R0, R0   # 0x6266
        C_FMUL           R0, R3   # 0x626a
        C_FMUL           R1, R3   # 0x626c
        C_FADD           R0, R0   # 0x626e
        C_FADD           R1, R1   # 0x6270
        C_FADD           R0, R5   # 0x6272
        C_FADD           R1, R5   # 0x6274
        FMUL             R2, R0, R0, R0   # 0x6276
        FFMA_ACC_F0      R2, R1, R1   # 0x627a
        SETP_LE_F_NP     P0, R0, R8, R2   # 0x627c
        BRA_PRED         0, L6236   # 0x6280
        ST_LOCAL         R6, 140   # 0x6284
        MOVI48           R3, 1065353216   # 0x6288
        FSUB             R7, R3, R2, R0   # 0x628e
        MOVI48           R10, 1266679808   # 0x6292
        FMUL             R2, R7, R10, R0   # 0x6298
        MOVI48           R4, 8388608   # 0x629c
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x62a2
        C_MOV            R4, R7   # 0x62a6
        MOV_P            R4, 0, R2, R0, R0   # 0x62a8
        MOVI             R11, 0   # 0x62ac
        MOVI             R2, 0   # 0x62b0
        MOVI             R5, 24   # 0x62b4
        MOV_P            R2, 0, R5, R0, R0   # 0x62b8
        SHRI             R5, R4, 23   # 0x62bc
        SUB              R2, R5, R2, R0   # 0x62c0
        C_AND            R4, R12   # 0x62c4
        ADDI             R6, R2, -127   # 0x62c6
        ANDI             R2, R6, 1   # 0x62ca
        SHLI             R2, R2, 23   # 0x62ce
        C_OR             R2, R4   # 0x62d2
        C_ADD            R2, R3   # 0x62d4
        RSQRT_F32        R4, R2, R0, R0   # 0x62d6
        FMUL             R5, R2, R4, R0   # 0x62da
        MOVI48           R3, 1056964608   # 0x62de
        C_FMUL           R4, R3   # 0x62e4
        FNEG_F0          R8, R5, R0, R0   # 0x62e6
        FFMA_F0          R8, R8, R4, R3   # 0x62ea
        FFMA_ACC_F0      R5, R5, R8   # 0x62ee
        FNEG_F0          R9, R5, R0, R0   # 0x62f0
        FFMA_ACC_F0      R2, R9, R5   # 0x62f4
        FFMA_ACC_F0      R4, R4, R8   # 0x62f6
        FFMA_F0          R2, R2, R4, R5   # 0x62f8
        ST_LOCAL         R2, 20   # 0x62fc
        FABS_F0          R2, R14, R0, R0   # 0x6300
        MOVI48           R3, 1036831949   # 0x6304
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x630a
        MOVI48           R4, 1065353216   # 0x630e
        MOVI             R3, 0   # 0x6314
        MOV_P            R4, 0, R3, R0, R0   # 0x6318
        MOVI             R5, 0   # 0x631c
        MOVI48           R2, 1065353216   # 0x6320
        MOV_P            R5, 0, R2, R0, R0   # 0x6326
        LD_LOCAL         R12, 116   # 0x632a
        FMUL             R2, R5, R12, R0   # 0x632e
        LD_LOCAL         R9, 72   # 0x6332
        FMUL             R8, R4, R9, R0   # 0x6336
        FSUB             R2, R8, R2, R0   # 0x633a
        ST_LOCAL         R2, 16   # 0x633e
        C_FMUL           R4, R13   # 0x6342
        FMUL             R8, R12, R3, R0   # 0x6344
        FSUB             R4, R8, R4, R0   # 0x6348
        C_FMUL           R5, R13   # 0x634c
        FMUL             R8, R9, R3, R0   # 0x634e
        FSUB             R3, R5, R8, R0   # 0x6352
        ST_LOCAL         R3, 12   # 0x6356
        FMUL             R8, R3, R3, R0   # 0x635a
        FFMA_ACC_F0      R8, R4, R4   # 0x635e
        FFMA_ACC_F0      R8, R2, R2   # 0x6360
        FMUL             R10, R8, R10, R0   # 0x6362
        MOVI48           R2, 8388608   # 0x6366
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x636c
        C_MOV            R12, R8   # 0x6370
        MOV_P            R12, 0, R10, R0, R0   # 0x6372
        MOVI             R10, 0   # 0x6376
        MOVI             R2, 24   # 0x637a
        MOV_P            R10, 0, R2, R0, R0   # 0x637e
        ST_LOCAL         R13, 124   # 0x6382
        SHRI             R13, R12, 23   # 0x6386
        SUB              R10, R13, R10, R0   # 0x638a
        MOVI48           R2, 8388607   # 0x638e
        C_AND            R12, R2   # 0x6394
        ADDI             R10, R10, -127   # 0x6396
        ANDI             R13, R10, 1   # 0x639a
        SHLI             R13, R13, 23   # 0x639e
        C_OR             R12, R13   # 0x63a2
        MOVI48           R2, 1065353216   # 0x63a4
        C_ADD            R12, R2   # 0x63aa
        RSQRT_F32        R13, R12, R0, R0   # 0x63ac
        FMUL             R14, R12, R13, R0   # 0x63b0
        MOVI48           R2, 1056964608   # 0x63b4
        C_FMUL           R13, R2   # 0x63ba
        FNEG_F0          R5, R14, R0, R0   # 0x63bc
        FFMA_F0          R5, R5, R13, R2   # 0x63c0
        FFMA_ACC_F0      R14, R14, R5   # 0x63c4
        FNEG_F0          R3, R14, R0, R0   # 0x63c6
        FFMA_F0          R3, R3, R14, R12   # 0x63ca
        FFMA_F0          R5, R13, R5, R13   # 0x63ce
        FFMA_F0          R3, R3, R5, R14   # 0x63d2
        ANDI             R5, R6, 1022   # 0x63d6
        SHLI             R5, R5, 22   # 0x63da
        LD_LOCAL         R2, 20   # 0x63de
        ADD              R6, R2, R5, R0   # 0x63e2
        MOVI48           R2, 2139095040   # 0x63e6
        SETP_EQ_NP       P0, R0, R7, R2   # 0x63ec
        MOV_P            R6, 0, R7, R0, R0   # 0x63f0
        MOVI48           R9, 2147483647   # 0x63f4
        AND              R12, R7, R9, R0   # 0x63fa
        ST_LOCAL         R12, 24   # 0x63fe
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x6402
        MOV_P            R6, 0, R7, R0, R0   # 0x6406
        SETP_LT_NPI      P0, R0, R7, 0   # 0x640a
        C_MOV            R5, R6   # 0x640e
        MOV_P            R5, 0, R9, R0, R0   # 0x6410
        SETP_NE_NPI      P0, R0, R12, 0   # 0x6414
        MOV_P            R6, 0, R5, R0, R0   # 0x6418
        ANDI             R5, R10, 1022   # 0x641c
        SHLI             R5, R5, 22   # 0x6420
        ADD              R7, R3, R5, R0   # 0x6424
        SETP_EQ_NP       P0, R0, R8, R2   # 0x6428
        MOV_P            R7, 0, R8, R0, R0   # 0x642c
        AND              R3, R8, R9, R0   # 0x6430
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6434
        MOV_P            R7, 0, R8, R0, R0   # 0x6438
        SETP_LT_NPI      P0, R0, R8, 0   # 0x643c
        C_MOV            R5, R7   # 0x6440
        MOV_P            R5, 0, R9, R0, R0   # 0x6442
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6446
        MOV_P            R7, 0, R5, R0, R0   # 0x644a
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x644e
        MOV_P            R7, 0, R9, R0, R0   # 0x6452
        AND              R8, R7, R9, R0   # 0x6456
        MOVI48           R2, 1266679808   # 0x645a
        FMUL             R3, R8, R2, R0   # 0x6460
        MOVI48           R2, 8388608   # 0x6464
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x646a
        C_MOV            R12, R8   # 0x646e
        MOV_P            R12, 1, R3, R0, R0   # 0x6470
        MOVI48           R2, 8388607   # 0x6474
        AND              R3, R12, R2, R0   # 0x647a
        MOVI48           R2, 1065353216   # 0x647e
        C_OR             R3, R2   # 0x6484
        RCP_F32          R5, R3, R0, R0   # 0x6486
        FNEG_F0          R10, R3, R0, R0   # 0x648a
        FFMA_F0          R13, R10, R5, R2   # 0x648e
        FFMA_ACC_F0      R5, R5, R13   # 0x6492
        FFMA_F0          R13, R10, R5, R2   # 0x6494
        FFMA_ACC_F0      R5, R5, R13   # 0x6498
        FFMA_F0          R13, R10, R5, R2   # 0x649a
        FFMA_ACC_F0      R5, R13, R5   # 0x649e
        ADDI             R13, R5, -1   # 0x64a0
        FSUB             R14, R5, R13, R0   # 0x64a4
        MOVI48           R2, 1056964608   # 0x64a8
        C_FMUL           R14, R2   # 0x64ae
        MOVI48           R2, 1065353216   # 0x64b0
        FFMA_ACC_F0      R2, R10, R5   # 0x64b6
        FFMA_F0          R3, R3, R14, R2   # 0x64b8
        ANDI             R14, R5, 1   # 0x64bc
        SETP_NE_NPI      P0, R0, R14, 0   # 0x64c0
        C_MOV            R14, R5   # 0x64c4
        MOV_P            R14, 0, R13, R0, R0   # 0x64c6
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x64ca
        C_MOV            R9, R5   # 0x64ce
        MOV_P            R9, 2, R14, R0, R0   # 0x64d0
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x64d4
        MOV_P            R9, 2, R13, R0, R0   # 0x64d8
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x64dc
        C_MOV            R13, R5   # 0x64e0
        MOV_P            R13, 2, R9, R0, R0   # 0x64e2
        ADDI             R3, R5, 1   # 0x64e6
        FSUB             R5, R3, R5, R0   # 0x64ea
        C_MOV            R9, R13   # 0x64ee
        MOV_P            R9, 0, R3, R0, R0   # 0x64f0
        MOVI48           R14, 1056964608   # 0x64f4
        C_FMUL           R5, R14   # 0x64fa
        FFMA_F0          R5, R10, R5, R2   # 0x64fc
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x6500
        C_MOV            R14, R13   # 0x6504
        MOV_P            R14, 0, R9, R0, R0   # 0x6506
        MOVI             R9, 0   # 0x650a
        SETP_LT_F_NP     P0, R0, R9, R5   # 0x650e
        MOV_P            R14, 0, R3, R0, R0   # 0x6512
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x6516
        MOV_P            R13, 0, R14, R0, R0   # 0x651a
        SHRI             R2, R12, 23   # 0x651e
        MOVI             R3, 0   # 0x6522
        MOVI             R5, 24   # 0x6526
        MOV_P            R3, 1, R5, R0, R0   # 0x652a
        SUB              R2, R3, R2, R0   # 0x652e
        SHRI             R3, R13, 23   # 0x6532
        ADD              R12, R3, R2, R0   # 0x6536
        MOVI48           R2, 4294967170   # 0x653a
        C_SUB            R2, R12   # 0x6540
        SETP_LT_NP       P0, R0, R5, R2   # 0x6542
        ST_PRED_LOCAL    1, 32   # 0x6546
        MOV_P            R2, 0, R5, R0, R0   # 0x654a
        MOVI             R14, 1   # 0x654e
        SHL              R3, R14, R2, R0   # 0x6552
        ADDI             R3, R3, -1   # 0x6556
        MOVI48           R5, 1065353216   # 0x655a
        FFMA_ACC_F0      R5, R10, R13   # 0x6560
        MOVI48           R9, 8388607   # 0x6562
        C_AND            R9, R13   # 0x6568
        MOVI48           R10, 8388608   # 0x656a
        C_OR             R10, R9   # 0x6570
        C_AND            R3, R10   # 0x6572
        C_SHR            R10, R2   # 0x6574
        ADDI             R2, R2, -1   # 0x6576
        SHL              R2, R14, R2, R0   # 0x657a
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x657e
        ST_PRED_LOCAL    1, 200   # 0x6582
        SETP_EQ_NP       P2, R0, R3, R2   # 0x6586
        SHLI             R2, R12, 23   # 0x658a
        C_OR             R2, R9   # 0x658e
        ANDI             R3, R10, 1   # 0x6590
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6594
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x6598
        PAND             P0, 1, 0   # 0x659c
        MOVI             R3, 0   # 0x659e
        SETP_LT_F_NP     P1, R0, R3, R5   # 0x65a2
        POR              P0, 1, 0   # 0x65a6
        PAND             P0, 2, 0   # 0x65a8
        LD_PRED_LOCAL    2, 196   # 0x65aa
        POR              P0, 1, 0   # 0x65ae
        ADDI_P           R10, 0, R10, 1   # 0x65b0
        LD_PRED_LOCAL    1, 32   # 0x65b4
        MOV_P            R10, 0, R11, R0, R0   # 0x65b8
        MOVI48           R3, 1065353216   # 0x65bc
        C_ADD            R2, R3   # 0x65c2
        MOVI48           R3, 4294967169   # 0x65c4
        SETP_LT_NP       P0, R0, R3, R12   # 0x65ca
        MOV_P            R10, 0, R2, R0, R0   # 0x65ce
        MOVI             R2, 127   # 0x65d2
        SETP_LT_NP       P0, R0, R2, R12   # 0x65d6
        MOVI48           R3, 2139095040   # 0x65da
        MOV_P            R10, 0, R3, R0, R0   # 0x65e0
        SETP_EQ_NP       P0, R0, R8, R3   # 0x65e4
        MOV_P            R10, 0, R11, R0, R0   # 0x65e8
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x65ec
        MOV_P            R10, 0, R3, R0, R0   # 0x65f0
        MOVI48           R2, 2147483648   # 0x65f4
        C_AND            R2, R7   # 0x65fa
        C_OR             R2, R10   # 0x65fc
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x65fe
        MOVI48           R14, 2147483647   # 0x6602
        MOV_P            R2, 0, R14, R0, R0   # 0x6608
        LD_LOCAL         R12, 16   # 0x660c
        C_FMUL           R12, R2   # 0x6610
        C_FMUL           R4, R2   # 0x6612
        LD_LOCAL         R3, 12   # 0x6614
        C_FMUL           R2, R3   # 0x6618
        LD_LOCAL         R10, 72   # 0x661a
        FMUL             R3, R10, R2, R0   # 0x661e
        LD_LOCAL         R7, 116   # 0x6622
        FMUL             R5, R7, R4, R0   # 0x6626
        FSUB             R3, R5, R3, R0   # 0x662a
        FMUL             R5, R7, R12, R0   # 0x662e
        C_MOV            R9, R7   # 0x6632
        LD_LOCAL         R8, 124   # 0x6634
        FMUL             R7, R8, R2, R0   # 0x6638
        FSUB             R5, R7, R5, R0   # 0x663c
        FMUL             R7, R8, R4, R0   # 0x6640
        C_MOV            R13, R8   # 0x6644
        FMUL             R8, R10, R12, R0   # 0x6646
        FSUB             R7, R8, R7, R0   # 0x664a
        C_FMUL           R12, R1   # 0x664e
        C_FMUL           R4, R1   # 0x6650
        C_FMUL           R2, R1   # 0x6652
        FFMA_F0          R1, R7, R0, R2   # 0x6654
        FFMA_F0          R2, R5, R0, R4   # 0x6658
        FFMA_F0          R0, R3, R0, R12   # 0x665c
        MOVI48           R3, 953267991   # 0x6660
        LD_LOCAL         R4, 64   # 0x6666
        FFMA_ACC_F0      R4, R13, R3   # 0x666a
        ST_LOCAL         R4, 12   # 0x666c
        LD_LOCAL         R4, 56   # 0x6670
        FFMA_ACC_F0      R4, R10, R3   # 0x6674
        ST_LOCAL         R4, 16   # 0x6676
        LD_LOCAL         R4, 52   # 0x667a
        FFMA_F0          R3, R9, R3, R4   # 0x667e
        ST_LOCAL         R3, 20   # 0x6682
        LD_LOCAL         R3, 24   # 0x6686
        MOVI48           R4, 2139095040   # 0x668a
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x6690
        MOV_P            R6, 0, R14, R0, R0   # 0x6694
        FFMA_F0          R12, R13, R6, R0   # 0x6698
        FFMA_F0          R13, R10, R6, R2   # 0x669c
        FFMA_F0          R0, R9, R6, R1   # 0x66a0
        ST_LOCAL         R0, 28   # 0x66a4
        FMUL             R0, R0, R0, R0   # 0x66a8
        FFMA_ACC_F0      R0, R13, R13   # 0x66ac
        FFMA_F0          R3, R12, R12, R0   # 0x66ae
        MOVI48           R0, 1266679808   # 0x66b2
        FMUL             R0, R3, R0, R0   # 0x66b8
        MOVI48           R8, 8388608   # 0x66bc
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x66c2
        C_MOV            R2, R3   # 0x66c6
        MOV_P            R2, 0, R0, R0, R0   # 0x66c8
        MOVI             R0, 0   # 0x66cc
        MOVI             R1, 24   # 0x66d0
        MOV_P            R0, 0, R1, R0, R0   # 0x66d4
        SHRI             R4, R2, 23   # 0x66d8
        SUB              R0, R4, R0, R0   # 0x66dc
        MOVI48           R9, 8388607   # 0x66e0
        C_AND            R2, R9   # 0x66e6
        ADDI             R0, R0, -127   # 0x66e8
        ANDI             R4, R0, 1   # 0x66ec
        SHLI             R4, R4, 23   # 0x66f0
        C_OR             R2, R4   # 0x66f4
        MOVI48           R4, 1065353216   # 0x66f6
        C_ADD            R2, R4   # 0x66fc
        RSQRT_F32        R4, R2, R0, R0   # 0x66fe
        FMUL             R5, R2, R4, R0   # 0x6702
        MOVI48           R1, 1056964608   # 0x6706
        C_FMUL           R4, R1   # 0x670c
        FNEG_F0          R6, R5, R0, R0   # 0x670e
        FFMA_F0          R6, R6, R4, R1   # 0x6712
        FFMA_ACC_F0      R5, R5, R6   # 0x6716
        FNEG_F0          R7, R5, R0, R0   # 0x6718
        FFMA_ACC_F0      R2, R7, R5   # 0x671c
        FFMA_ACC_F0      R4, R4, R6   # 0x671e
        FFMA_F0          R2, R2, R4, R5   # 0x6720
        ANDI             R0, R0, 1022   # 0x6724
        SHLI             R0, R0, 22   # 0x6728
        C_ADD            R2, R0   # 0x672c
        MOVI48           R6, 2139095040   # 0x672e
        SETP_EQ_NP       P0, R0, R3, R6   # 0x6734
        MOV_P            R2, 0, R3, R0, R0   # 0x6738
        MOVI48           R5, 2147483647   # 0x673c
        AND              R0, R3, R5, R0   # 0x6742
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x6746
        MOV_P            R2, 0, R3, R0, R0   # 0x674a
        SETP_LT_NPI      P0, R0, R3, 0   # 0x674e
        C_MOV            R3, R2   # 0x6752
        MOV_P            R3, 0, R5, R0, R0   # 0x6754
        SETP_NE_NPI      P0, R0, R0, 0   # 0x6758
        MOV_P            R2, 0, R3, R0, R0   # 0x675c
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x6760
        MOV_P            R2, 0, R5, R0, R0   # 0x6764
        AND              R3, R2, R5, R0   # 0x6768
        MOVI48           R0, 1266679808   # 0x676c
        FMUL             R0, R3, R0, R0   # 0x6772
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x6776
        MOVI48           R14, 8388608   # 0x677a
        C_MOV            R5, R3   # 0x6780
        MOV_P            R5, 1, R0, R0, R0   # 0x6782
        AND              R0, R5, R9, R0   # 0x6786
        MOVI48           R4, 1065353216   # 0x678a
        C_OR             R0, R4   # 0x6790
        RCP_F32          R6, R0, R0, R0   # 0x6792
        FNEG_F0          R4, R0, R0, R0   # 0x6796
        MOVI48           R7, 1065353216   # 0x679a
        FFMA_ACC_F0      R7, R4, R6   # 0x67a0
        FFMA_ACC_F0      R6, R6, R7   # 0x67a2
        MOVI48           R7, 1065353216   # 0x67a4
        FFMA_ACC_F0      R7, R4, R6   # 0x67aa
        FFMA_ACC_F0      R6, R6, R7   # 0x67ac
        MOVI48           R7, 1065353216   # 0x67ae
        FFMA_ACC_F0      R7, R4, R6   # 0x67b4
        FFMA_ACC_F0      R6, R7, R6   # 0x67b6
        ADDI             R7, R6, -1   # 0x67b8
        FSUB             R8, R6, R7, R0   # 0x67bc
        C_FMUL           R8, R1   # 0x67c0
        MOVI48           R9, 1065353216   # 0x67c2
        FFMA_ACC_F0      R9, R4, R6   # 0x67c8
        FFMA_F0          R0, R0, R8, R9   # 0x67ca
        ANDI             R8, R6, 1   # 0x67ce
        SETP_NE_NPI      P0, R0, R8, 0   # 0x67d2
        C_MOV            R8, R6   # 0x67d6
        MOV_P            R8, 0, R7, R0, R0   # 0x67d8
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x67dc
        C_MOV            R10, R6   # 0x67e0
        MOV_P            R10, 2, R8, R0, R0   # 0x67e2
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x67e6
        MOV_P            R10, 2, R7, R0, R0   # 0x67ea
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x67ee
        C_MOV            R0, R6   # 0x67f2
        MOV_P            R0, 2, R10, R0, R0   # 0x67f4
        ADDI             R7, R6, 1   # 0x67f8
        FSUB             R6, R7, R6, R0   # 0x67fc
        C_FMUL           R6, R1   # 0x6800
        C_MOV            R8, R0   # 0x6802
        MOV_P            R8, 0, R7, R0, R0   # 0x6804
        FFMA_F0          R6, R4, R6, R9   # 0x6808
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x680c
        C_MOV            R10, R0   # 0x6810
        MOV_P            R10, 0, R8, R0, R0   # 0x6812
        MOVI             R1, 0   # 0x6816
        SETP_LT_F_NP     P0, R0, R1, R6   # 0x681a
        MOV_P            R10, 0, R7, R0, R0   # 0x681e
        SETP_LT_F_NP     P0, R0, R1, R9   # 0x6822
        MOV_P            R0, 0, R10, R0, R0   # 0x6826
        SHRI             R5, R5, 23   # 0x682a
        MOVI             R6, 0   # 0x682e
        MOVI             R7, 24   # 0x6832
        MOV_P            R6, 1, R7, R0, R0   # 0x6836
        SUB              R5, R6, R5, R0   # 0x683a
        SHRI             R6, R0, 23   # 0x683e
        C_ADD            R5, R6   # 0x6842
        MOVI48           R6, 4294967170   # 0x6844
        C_SUB            R6, R5   # 0x684a
        SETP_LT_NP       P0, R0, R7, R6   # 0x684c
        ST_PRED_LOCAL    1, 32   # 0x6850
        MOVI             R7, 24   # 0x6854
        MOV_P            R6, 0, R7, R0, R0   # 0x6858
        MOVI48           R7, 1065353216   # 0x685c
        FFMA_ACC_F0      R7, R4, R0   # 0x6862
        MOVI48           R4, 8388607   # 0x6864
        C_AND            R0, R4   # 0x686a
        ADDI             R4, R6, -1   # 0x686c
        MOVI             R9, 1   # 0x6870
        SHL              R8, R9, R4, R0   # 0x6874
        C_SHL            R9, R6   # 0x6878
        OR               R10, R0, R14, R0   # 0x687a
        SHR              R4, R10, R6, R0   # 0x687e
        ADDI             R6, R9, -1   # 0x6882
        C_AND            R6, R10   # 0x6886
        MOVI48           R10, 2147483647   # 0x6888
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x688e
        ST_PRED_LOCAL    1, 200   # 0x6892
        SETP_EQ_NP       P0, R0, R6, R8   # 0x6896
        ST_PRED_LOCAL    1, 204   # 0x689a
        MOVI48           R9, 1065353216   # 0x689e
        SHLI             R6, R5, 23   # 0x68a4
        C_OR             R0, R6   # 0x68a8
        ANDI             R6, R4, 1   # 0x68aa
        SETP_NE_NPI      P0, R0, R6, 0   # 0x68ae
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x68b2
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x68b6
        PAND             P0, 2, 0   # 0x68ba
        POR              P0, 1, 0   # 0x68bc
        LD_PRED_LOCAL    2, 200   # 0x68be
        PAND             P0, 1, 0   # 0x68c2
        MOVI48           R8, 1065353216   # 0x68c4
        C_ADD            R0, R9   # 0x68ca
        LD_PRED_LOCAL    2, 196   # 0x68cc
        POR              P0, 1, 0   # 0x68d0
        ADDI_P           R4, 0, R4, 1   # 0x68d2
        LD_PRED_LOCAL    1, 32   # 0x68d6
        MOV_P            R4, 0, R11, R0, R0   # 0x68da
        MOVI48           R1, 4294967169   # 0x68de
        SETP_LT_NP       P0, R0, R1, R5   # 0x68e4
        MOV_P            R4, 0, R0, R0, R0   # 0x68e8
        MOVI             R0, 127   # 0x68ec
        SETP_LT_NP       P0, R0, R0, R5   # 0x68f0
        MOVI48           R1, 2139095040   # 0x68f4
        MOV_P            R4, 0, R1, R0, R0   # 0x68fa
        SETP_EQ_NP       P0, R0, R3, R1   # 0x68fe
        MOV_P            R4, 0, R11, R0, R0   # 0x6902
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6906
        MOV_P            R4, 0, R1, R0, R0   # 0x690a
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x690e
        MOVI48           R0, 2147483648   # 0x6912
        C_AND            R0, R2   # 0x6918
        C_OR             R0, R4   # 0x691a
        MOV_P            R0, 0, R10, R0, R0   # 0x691c
        C_FMUL           R12, R0   # 0x6920
        ST_LOCAL         R12, 36   # 0x6922
        MOVI48           R12, 8388607   # 0x6926
        C_FMUL           R13, R0   # 0x692c
        ST_LOCAL         R13, 24   # 0x692e
        MOVI48           R13, 8388608   # 0x6932
        LD_LOCAL         R1, 28   # 0x6938
        C_FMUL           R0, R1   # 0x693c
        ST_LOCAL         R0, 28   # 0x693e
        LD_LOCAL         R2, 104   # 0x6942
        LD_LOCAL         R3, 108   # 0x6946
        LD_LOCAL         R4, 112   # 0x694a
        LD_LOCAL         R7, 84   # 0x694e
        LD_LOCAL         R1, 120   # 0x6952
        BRA              L7426   # 0x6956
L695a:  MOVI48           R0, 953267991   # 0x695a
        C_MOV            R3, R2   # 0x6960
        LD_LOCAL         R2, 64   # 0x6962
        FFMA_ACC_F0      R2, R13, R0   # 0x6966
        ST_LOCAL         R2, 12   # 0x6968
        LD_LOCAL         R2, 56   # 0x696c
        FFMA_ACC_F0      R2, R3, R0   # 0x6970
        ST_LOCAL         R2, 16   # 0x6972
        LD_LOCAL         R2, 52   # 0x6976
        LD_LOCAL         R3, 116   # 0x697a
        FFMA_F0          R0, R3, R0, R2   # 0x697e
        ST_LOCAL         R0, 20   # 0x6982
        MOVI48           R0, 3221225472   # 0x6986
        C_FMUL           R1, R0   # 0x698c
        LD_LOCAL         R0, 36   # 0x698e
        FFMA_ACC_F0      R0, R6, R1   # 0x6992
        ST_LOCAL         R0, 36   # 0x6994
        LD_LOCAL         R0, 24   # 0x6998
        FFMA_ACC_F0      R0, R9, R1   # 0x699c
        ST_LOCAL         R0, 24   # 0x699e
        FFMA_ACC_F0      R5, R14, R1   # 0x69a2
        ST_LOCAL         R5, 28   # 0x69a4
        MOVI             R11, 0   # 0x69a8
        C_BRA            L69b2   # 0x69ac
L69ae:  ST_LOCAL         R3, 92   # 0x69ae
L69b2:  LD_LOCAL         R2, 104   # 0x69b2
        LD_LOCAL         R3, 108   # 0x69b6
        LD_LOCAL         R4, 112   # 0x69ba
        LD_LOCAL         R1, 120   # 0x69be
        MOVI48           R13, 8388608   # 0x69c2
        BRA              L7426   # 0x69c8
L69cc:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x69cc
        MOVI48           R2, 1074790400   # 0x69d0
        MOVI48           R0, 1055100474   # 0x69d6
        MOV_P            R2, 0, R0, R0, R0   # 0x69dc
        LD_LOCAL         R4, 116   # 0x69e0
        FMUL             R0, R5, R4, R0   # 0x69e4
        LD_LOCAL         R11, 24   # 0x69e8
        LD_LOCAL         R12, 72   # 0x69ec
        FFMA_ACC_F0      R0, R11, R12   # 0x69f0
        C_MOV            R8, R1   # 0x69f2
        LD_LOCAL         R1, 36   # 0x69f4
        FFMA_F0          R10, R1, R13, R0   # 0x69f8
        MOVI48           R3, 3221225472   # 0x69fc
        ST_LOCAL         R8, 12   # 0x6a02
        FMUL             R3, R8, R3, R0   # 0x6a06
        FFMA_F0          R0, R6, R3, R1   # 0x6a0a
        ST_LOCAL         R0, 144   # 0x6a0e
        FFMA_F0          R0, R9, R3, R11   # 0x6a12
        ST_LOCAL         R0, 148   # 0x6a16
        FFMA_F0          R0, R14, R3, R5   # 0x6a1a
        ST_LOCAL         R0, 152   # 0x6a1e
        C_MOV            R0, R10   # 0x6a22
        FMUL             R3, R10, R10, R0   # 0x6a24
        MOVI48           R1, 1065353216   # 0x6a28
        FSUB             R3, R1, R3, R0   # 0x6a2e
        C_FMUL           R3, R2   # 0x6a32
        MOVI48           R8, 1065353216   # 0x6a34
        FSUB             R3, R1, R3, R0   # 0x6a3a
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x6a3e
        PXOR             P0, 0, 1   # 0x6a42
        ST_LOCAL         R3, 68   # 0x6a44
        BRA_PRED         4, L70e4   # 0x6a48
        ST_LOCAL         R13, 124   # 0x6a4c
        ST_LOCAL         R7, 84   # 0x6a50
        MOVI48           R2, 1266679808   # 0x6a54
        FMUL             R2, R3, R2, R0   # 0x6a5a
        C_MOV            R12, R3   # 0x6a5e
        MOVI48           R3, 8388608   # 0x6a60
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x6a66
        C_MOV            R3, R12   # 0x6a6a
        MOV_P            R3, 0, R2, R0, R0   # 0x6a6c
        MOVI             R2, 0   # 0x6a70
        MOVI             R1, 24   # 0x6a74
        MOV_P            R2, 0, R1, R0, R0   # 0x6a78
        SHRI             R4, R3, 23   # 0x6a7c
        SUB              R2, R4, R2, R0   # 0x6a80
        MOVI48           R4, 8388607   # 0x6a84
        C_AND            R3, R4   # 0x6a8a
        ADDI             R2, R2, -127   # 0x6a8c
        ANDI             R4, R2, 1   # 0x6a90
        SHLI             R4, R4, 23   # 0x6a94
        C_OR             R3, R4   # 0x6a98
        C_ADD            R3, R8   # 0x6a9a
        RSQRT_F32        R4, R3, R0, R0   # 0x6a9c
        C_MOV            R13, R5   # 0x6aa0
        FMUL             R5, R3, R4, R0   # 0x6aa2
        MOVI48           R7, 1056964608   # 0x6aa6
        C_FMUL           R4, R7   # 0x6aac
        C_MOV            R10, R6   # 0x6aae
        FNEG_F0          R6, R5, R0, R0   # 0x6ab0
        FFMA_F0          R6, R6, R4, R7   # 0x6ab4
        FFMA_ACC_F0      R5, R5, R6   # 0x6ab8
        FNEG_F0          R7, R5, R0, R0   # 0x6aba
        FFMA_ACC_F0      R3, R7, R5   # 0x6abe
        FFMA_ACC_F0      R4, R4, R6   # 0x6ac0
        FFMA_F0          R3, R3, R4, R5   # 0x6ac2
        ANDI             R2, R2, 1022   # 0x6ac6
        SHLI             R2, R2, 22   # 0x6aca
        C_ADD            R2, R3   # 0x6ace
        MOVI48           R3, 2139095040   # 0x6ad0
        SETP_EQ_NP       P0, R0, R12, R3   # 0x6ad6
        MOVI48           R7, 2139095040   # 0x6ada
        MOV_P            R2, 0, R12, R0, R0   # 0x6ae0
        MOVI48           R6, 2147483647   # 0x6ae4
        AND              R3, R12, R6, R0   # 0x6aea
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6aee
        MOV_P            R2, 0, R12, R0, R0   # 0x6af2
        SETP_LT_NPI      P0, R0, R12, 0   # 0x6af6
        C_MOV            R4, R2   # 0x6afa
        MOV_P            R4, 0, R6, R0, R0   # 0x6afc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6b00
        MOV_P            R2, 0, R4, R0, R0   # 0x6b04
        LD_LOCAL         R1, 12   # 0x6b08
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6b0c
        MOVI48           R1, 1069547520   # 0x6b10
        MOVI48           R4, 1059760811   # 0x6b16
        MOV_P            R1, 0, R4, R0, R0   # 0x6b1c
        POR              P2, 0, 0   # 0x6b20
        ST_PRED_LOCAL    4, 24   # 0x6b22
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x6b26
        MOV_P            R2, 0, R6, R0, R0   # 0x6b2a
        C_FMUL           R13, R1   # 0x6b2e
        C_FMUL           R11, R1   # 0x6b30
        LD_LOCAL         R3, 36   # 0x6b32
        C_FMUL           R3, R1   # 0x6b36
        ST_LOCAL         R0, 16   # 0x6b38
        C_FMUL           R1, R0   # 0x6b3c
        C_FADD           R1, R2   # 0x6b3e
        FNEG_F0          R2, R1, R0, R0   # 0x6b40
        MOV_P            R2, 2, R1, R0, R0   # 0x6b44
        FMUL             R1, R10, R2, R0   # 0x6b48
        FSUB             R0, R3, R1, R0   # 0x6b4c
        ST_LOCAL         R0, 12   # 0x6b50
        FMUL             R1, R9, R2, R0   # 0x6b54
        FSUB             R5, R11, R1, R0   # 0x6b58
        C_FMUL           R2, R14   # 0x6b5c
        FSUB             R4, R13, R2, R0   # 0x6b5e
        FMUL             R2, R4, R4, R0   # 0x6b62
        FFMA_ACC_F0      R2, R5, R5   # 0x6b66
        FFMA_F0          R6, R0, R0, R2   # 0x6b68
        MOVI48           R11, 1266679808   # 0x6b6c
        FMUL             R2, R6, R11, R0   # 0x6b72
        MOVI48           R13, 8388608   # 0x6b76
        SETP_LT_U_NP     P0, R0, R6, R13   # 0x6b7c
        C_MOV            R3, R6   # 0x6b80
        MOV_P            R3, 0, R2, R0, R0   # 0x6b82
        MOVI             R2, 0   # 0x6b86
        MOVI             R0, 24   # 0x6b8a
        MOV_P            R2, 0, R0, R0, R0   # 0x6b8e
        SHRI             R7, R3, 23   # 0x6b92
        SUB              R2, R7, R2, R0   # 0x6b96
        MOVI48           R12, 8388607   # 0x6b9a
        C_AND            R3, R12   # 0x6ba0
        ADDI             R2, R2, -127   # 0x6ba2
        ANDI             R7, R2, 1   # 0x6ba6
        SHLI             R7, R7, 23   # 0x6baa
        C_OR             R3, R7   # 0x6bae
        C_ADD            R3, R8   # 0x6bb0
        RSQRT_F32        R7, R3, R0, R0   # 0x6bb2
        FMUL             R8, R3, R7, R0   # 0x6bb6
        MOVI48           R0, 1056964608   # 0x6bba
        C_FMUL           R7, R0   # 0x6bc0
        FNEG_F0          R9, R8, R0, R0   # 0x6bc2
        FFMA_F0          R9, R9, R7, R0   # 0x6bc6
        MOVI48           R14, 1056964608   # 0x6bca
        FFMA_ACC_F0      R8, R8, R9   # 0x6bd0
        MOVI48           R1, 2147483647   # 0x6bd2
        FNEG_F0          R10, R8, R0, R0   # 0x6bd8
        FFMA_ACC_F0      R3, R10, R8   # 0x6bdc
        FFMA_ACC_F0      R7, R7, R9   # 0x6bde
        FFMA_F0          R3, R3, R7, R8   # 0x6be0
        ANDI             R2, R2, 1022   # 0x6be4
        SHLI             R2, R2, 22   # 0x6be8
        C_ADD            R2, R3   # 0x6bec
        MOVI48           R0, 2139095040   # 0x6bee
        SETP_EQ_NP       P0, R0, R6, R0   # 0x6bf4
        MOV_P            R2, 0, R6, R0, R0   # 0x6bf8
        AND              R3, R6, R1, R0   # 0x6bfc
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6c00
        MOV_P            R2, 0, R6, R0, R0   # 0x6c04
        SETP_LT_NPI      P0, R0, R6, 0   # 0x6c08
        C_MOV            R6, R2   # 0x6c0c
        MOV_P            R6, 0, R1, R0, R0   # 0x6c0e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6c12
        MOV_P            R2, 0, R6, R0, R0   # 0x6c16
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x6c1a
        MOV_P            R2, 0, R1, R0, R0   # 0x6c1e
        AND              R6, R2, R1, R0   # 0x6c22
        FMUL             R3, R6, R11, R0   # 0x6c26
        SETP_LT_U_NP     P2, R0, R6, R13   # 0x6c2a
        C_MOV            R8, R6   # 0x6c2e
        MOV_P            R8, 2, R3, R0, R0   # 0x6c30
        AND              R3, R8, R12, R0   # 0x6c34
        MOVI48           R0, 1065353216   # 0x6c38
        C_OR             R3, R0   # 0x6c3e
        RCP_F32          R9, R3, R0, R0   # 0x6c40
        FNEG_F0          R7, R3, R0, R0   # 0x6c44
        FFMA_F0          R10, R7, R9, R0   # 0x6c48
        FFMA_ACC_F0      R9, R9, R10   # 0x6c4c
        FFMA_F0          R10, R7, R9, R0   # 0x6c4e
        FFMA_ACC_F0      R9, R9, R10   # 0x6c52
        FFMA_F0          R10, R7, R9, R0   # 0x6c54
        FFMA_F0          R10, R10, R9, R9   # 0x6c58
        ADDI             R9, R10, -1   # 0x6c5c
        FSUB             R11, R10, R9, R0   # 0x6c60
        C_FMUL           R11, R14   # 0x6c64
        FFMA_F0          R12, R7, R10, R0   # 0x6c66
        FFMA_F0          R3, R3, R11, R12   # 0x6c6a
        ANDI             R11, R10, 1   # 0x6c6e
        SETP_NE_NPI      P0, R0, R11, 0   # 0x6c72
        C_MOV            R11, R10   # 0x6c76
        MOV_P            R11, 0, R9, R0, R0   # 0x6c78
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x6c7c
        C_MOV            R13, R10   # 0x6c80
        MOV_P            R13, 1, R11, R0, R0   # 0x6c82
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x6c86
        MOV_P            R13, 1, R9, R0, R0   # 0x6c8a
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6c8e
        C_MOV            R9, R10   # 0x6c92
        MOV_P            R9, 1, R13, R0, R0   # 0x6c94
        ADDI             R3, R10, 1   # 0x6c98
        FSUB             R10, R3, R10, R0   # 0x6c9c
        C_MOV            R11, R9   # 0x6ca0
        MOV_P            R11, 0, R3, R0, R0   # 0x6ca2
        C_FMUL           R10, R14   # 0x6ca6
        FFMA_F0          R10, R7, R10, R12   # 0x6ca8
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x6cac
        C_MOV            R13, R9   # 0x6cb0
        MOV_P            R13, 0, R11, R0, R0   # 0x6cb2
        MOVI             R0, 0   # 0x6cb6
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x6cba
        MOV_P            R13, 0, R3, R0, R0   # 0x6cbe
        SETP_LT_F_NP     P0, R0, R0, R12   # 0x6cc2
        MOV_P            R9, 0, R13, R0, R0   # 0x6cc6
        SHRI             R3, R8, 23   # 0x6cca
        MOVI             R8, 0   # 0x6cce
        MOVI             R11, 24   # 0x6cd2
        MOV_P            R8, 2, R11, R0, R0   # 0x6cd6
        SUB              R3, R8, R3, R0   # 0x6cda
        SHRI             R8, R9, 23   # 0x6cde
        ADD              R10, R8, R3, R0   # 0x6ce2
        MOVI48           R1, 4294967170   # 0x6ce6
        SUB              R3, R1, R10, R0   # 0x6cec
        SETP_LT_NP       P0, R0, R11, R3   # 0x6cf0
        ST_PRED_LOCAL    1, 200   # 0x6cf4
        MOVI             R1, 24   # 0x6cf8
        MOV_P            R3, 0, R1, R0, R0   # 0x6cfc
        ADDI             R8, R3, -1   # 0x6d00
        MOVI             R1, 1   # 0x6d04
        SHL              R11, R1, R8, R0   # 0x6d08
        SHL              R12, R1, R3, R0   # 0x6d0c
        MOVI48           R1, 8388607   # 0x6d10
        AND              R13, R9, R1, R0   # 0x6d16
        MOVI48           R1, 8388608   # 0x6d1a
        OR               R14, R13, R1, R0   # 0x6d20
        SHR              R8, R14, R3, R0   # 0x6d24
        ADDI             R3, R12, -1   # 0x6d28
        C_AND            R3, R14   # 0x6d2c
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x6d2e
        ST_PRED_LOCAL    1, 204   # 0x6d32
        SETP_EQ_NP       P0, R0, R3, R11   # 0x6d36
        ST_PRED_LOCAL    1, 208   # 0x6d3a
        SHLI             R3, R10, 23   # 0x6d3e
        C_OR             R3, R13   # 0x6d42
        MOVI48           R12, 1056964608   # 0x6d44
        MOVI48           R1, 1065353216   # 0x6d4a
        FFMA_F0          R7, R7, R9, R1   # 0x6d50
        ANDI             R9, R8, 1   # 0x6d54
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6d58
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x6d5c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6d60
        PAND             P0, 2, 0   # 0x6d64
        POR              P0, 1, 0   # 0x6d66
        LD_PRED_LOCAL    2, 204   # 0x6d68
        PAND             P0, 1, 0   # 0x6d6c
        C_ADD            R3, R1   # 0x6d6e
        LD_PRED_LOCAL    2, 200   # 0x6d70
        POR              P0, 1, 0   # 0x6d74
        ADDI_P           R8, 0, R8, 1   # 0x6d76
        LD_PRED_LOCAL    1, 200   # 0x6d7a
        MOV_P            R8, 0, R0, R0, R0   # 0x6d7e
        MOVI48           R1, 4294967169   # 0x6d82
        SETP_LT_NP       P0, R0, R1, R10   # 0x6d88
        MOV_P            R8, 0, R3, R0, R0   # 0x6d8c
        MOVI             R1, 127   # 0x6d90
        SETP_LT_NP       P0, R0, R1, R10   # 0x6d94
        MOVI48           R9, 2147483647   # 0x6d98
        MOVI48           R1, 2139095040   # 0x6d9e
        MOV_P            R8, 0, R1, R0, R0   # 0x6da4
        SETP_EQ_NP       P0, R0, R6, R1   # 0x6da8
        MOV_P            R8, 0, R0, R0, R0   # 0x6dac
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x6db0
        MOV_P            R8, 0, R1, R0, R0   # 0x6db4
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x6db8
        MOVI48           R0, 2147483648   # 0x6dbc
        C_AND            R2, R0   # 0x6dc2
        C_OR             R2, R8   # 0x6dc4
        MOVI48           R8, 1065353216   # 0x6dc6
        MOV_P            R2, 0, R9, R0, R0   # 0x6dcc
        C_FMUL           R5, R2   # 0x6dd0
        C_FMUL           R4, R2   # 0x6dd2
        ST_LOCAL         R4, 28   # 0x6dd4
        LD_LOCAL         R0, 100   # 0x6dd8
        FMUL             R3, R0, R4, R0   # 0x6ddc
        ST_LOCAL         R5, 24   # 0x6de0
        LD_LOCAL         R0, 76   # 0x6de4
        FFMA_ACC_F0      R3, R5, R0   # 0x6de8
        LD_LOCAL         R0, 12   # 0x6dea
        C_FMUL           R2, R0   # 0x6dee
        LD_LOCAL         R0, 80   # 0x6df0
        FFMA_ACC_F0      R3, R2, R0   # 0x6df4
        LD_LOCAL         R0, 16   # 0x6df6
        FNEG_F0          R0, R0, R0, R0   # 0x6dfa
        LD_PRED_LOCAL    1, 32   # 0x6dfe
        MOV_P            R3, 0, R0, R0, R0   # 0x6e02
        LD_LOCAL         R1, 140   # 0x6e06
        SHLI             R0, R1, 13   # 0x6e0a
        C_XOR            R0, R1   # 0x6e0e
        SHRI             R5, R0, 17   # 0x6e10
        C_XOR            R0, R5   # 0x6e14
        SHLI             R5, R0, 5   # 0x6e16
        C_XOR            R0, R5   # 0x6e1a
        ST_LOCAL         R0, 140   # 0x6e1c
        SHRI             R0, R0, 8   # 0x6e20
        CVT_F32_U32      R0, R0, R0, R0   # 0x6e24
        MOVI48           R1, 864026624   # 0x6e28
        C_FMUL           R0, R1   # 0x6e2e
        FSUB             R3, R8, R3, R0   # 0x6e30
        FMUL             R5, R3, R3, R0   # 0x6e34
        MOVI48           R1, 1064682127   # 0x6e38
        FMUL             R6, R5, R1, R0   # 0x6e3e
        C_FMUL           R5, R6   # 0x6e42
        C_FMUL           R5, R3   # 0x6e44
        MOVI48           R1, 1025758986   # 0x6e46
        C_FADD           R5, R1   # 0x6e4c
        FMUL             R6, R5, R12, R0   # 0x6e4e
        MOVI48           R1, 1048576000   # 0x6e52
        C_FADD           R6, R1   # 0x6e58
        SETP_LT_F_NP     P0, R0, R0, R6   # 0x6e5a
        LD_PRED_LOCAL    2, 192   # 0x6e5e
        PXOR             P0, 0, 1   # 0x6e62
        BRA_PRED         0, L7140   # 0x6e64
        MOVI48           R0, 953267991   # 0x6e68
        LD_LOCAL         R1, 64   # 0x6e6e
        LD_LOCAL         R2, 124   # 0x6e72
        FFMA_ACC_F0      R1, R2, R0   # 0x6e76
        ST_LOCAL         R1, 12   # 0x6e78
        LD_LOCAL         R1, 56   # 0x6e7c
        LD_LOCAL         R2, 72   # 0x6e80
        FFMA_ACC_F0      R1, R2, R0   # 0x6e84
        ST_LOCAL         R1, 16   # 0x6e86
        LD_LOCAL         R1, 52   # 0x6e8a
        LD_LOCAL         R2, 116   # 0x6e8e
        FFMA_F0          R0, R2, R0, R1   # 0x6e92
        ST_LOCAL         R0, 20   # 0x6e96
        FABS_F0          R0, R6, R0, R0   # 0x6e9a
        MOVI48           R10, 1266679808   # 0x6e9e
        C_FMUL           R0, R10   # 0x6ea4
        AND              R1, R6, R9, R0   # 0x6ea6
        MOVI48           R2, 8388608   # 0x6eaa
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x6eb0
        ST_PRED_LOCAL    1, 32   # 0x6eb4
        MOVI48           R13, 8388608   # 0x6eb8
        C_MOV            R4, R1   # 0x6ebe
        MOV_P            R4, 0, R0, R0, R0   # 0x6ec0
        MOVI48           R0, 8388607   # 0x6ec4
        C_AND            R0, R4   # 0x6eca
        MOVI48           R14, 8388607   # 0x6ecc
        C_OR             R0, R8   # 0x6ed2
        RCP_F32          R2, R0, R0, R0   # 0x6ed4
        FNEG_F0          R3, R0, R0, R0   # 0x6ed8
        FFMA_F0          R7, R3, R2, R8   # 0x6edc
        FFMA_ACC_F0      R2, R2, R7   # 0x6ee0
        FABS_F0          R7, R5, R0, R0   # 0x6ee2
        C_FMUL           R7, R10   # 0x6ee6
        MOVI48           R11, 1065353216   # 0x6ee8
        FFMA_F0          R8, R3, R2, R11   # 0x6eee
        FFMA_F0          R8, R2, R8, R2   # 0x6ef2
        AND              R2, R5, R9, R0   # 0x6ef6
        SETP_LT_U_NP     P2, R0, R2, R13   # 0x6efa
        C_MOV            R10, R2   # 0x6efe
        MOV_P            R10, 2, R7, R0, R0   # 0x6f00
        AND              R7, R10, R14, R0   # 0x6f04
        OR               R9, R7, R11, R0   # 0x6f08
        FMUL             R7, R9, R8, R0   # 0x6f0c
        FFMA_F0          R11, R3, R7, R9   # 0x6f10
        FFMA_ACC_F0      R7, R11, R8   # 0x6f14
        ADDI             R8, R7, -1   # 0x6f16
        FSUB             R11, R7, R8, R0   # 0x6f1a
        C_FMUL           R11, R12   # 0x6f1e
        FFMA_F0          R12, R3, R7, R9   # 0x6f20
        FFMA_F0          R0, R0, R11, R12   # 0x6f24
        ANDI             R11, R7, 1   # 0x6f28
        SETP_NE_NPI      P1, R0, R11, 0   # 0x6f2c
        C_MOV            R11, R7   # 0x6f30
        MOV_P            R11, 1, R8, R0, R0   # 0x6f32
        MOVI48           R14, 1056964608   # 0x6f36
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x6f3c
        C_MOV            R13, R7   # 0x6f40
        MOV_P            R13, 0, R11, R0, R0   # 0x6f42
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6f46
        MOV_P            R13, 0, R8, R0, R0   # 0x6f4a
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6f4e
        C_MOV            R11, R7   # 0x6f52
        MOV_P            R11, 0, R13, R0, R0   # 0x6f54
        ADDI             R0, R7, 1   # 0x6f58
        FSUB             R7, R0, R7, R0   # 0x6f5c
        C_FMUL           R7, R14   # 0x6f60
        C_MOV            R8, R11   # 0x6f62
        MOV_P            R8, 1, R0, R0, R0   # 0x6f64
        FFMA_F0          R7, R3, R7, R12   # 0x6f68
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6f6c
        C_MOV            R13, R11   # 0x6f70
        MOV_P            R13, 0, R8, R0, R0   # 0x6f72
        MOVI             R14, 0   # 0x6f76
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x6f7a
        MOV_P            R13, 0, R0, R0, R0   # 0x6f7e
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x6f82
        MOV_P            R11, 0, R13, R0, R0   # 0x6f86
        SHRI             R0, R4, 23   # 0x6f8a
        MOVI             R4, 0   # 0x6f8e
        MOVI             R8, 24   # 0x6f92
        LD_PRED_LOCAL    1, 32   # 0x6f96
        MOV_P            R4, 0, R8, R0, R0   # 0x6f9a
        SUB              R0, R4, R0, R0   # 0x6f9e
        SHRI             R4, R10, 23   # 0x6fa2
        MOVI             R7, 0   # 0x6fa6
        MOV_P            R7, 2, R8, R0, R0   # 0x6faa
        C_SUB            R4, R7   # 0x6fae
        C_ADD            R0, R4   # 0x6fb0
        SHRI             R4, R11, 23   # 0x6fb2
        C_ADD            R0, R4   # 0x6fb6
        MOVI             R10, 1   # 0x6fb8
        SUB              R4, R10, R0, R0   # 0x6fbc
        SETP_LT_NP       P0, R0, R8, R4   # 0x6fc0
        ST_PRED_LOCAL    1, 32   # 0x6fc4
        MOV_P            R4, 0, R8, R0, R0   # 0x6fc8
        FFMA_F0          R7, R3, R11, R9   # 0x6fcc
        MOVI48           R3, 8388607   # 0x6fd0
        AND              R8, R11, R3, R0   # 0x6fd6
        ADDI             R3, R4, -1   # 0x6fda
        SHL              R3, R10, R3, R0   # 0x6fde
        SHL              R9, R10, R4, R0   # 0x6fe2
        ADDI             R9, R9, -1   # 0x6fe6
        MOVI48           R10, 8388608   # 0x6fea
        C_OR             R10, R8   # 0x6ff0
        C_AND            R9, R10   # 0x6ff2
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x6ff4
        ST_PRED_LOCAL    1, 200   # 0x6ff8
        SETP_EQ_NP       P0, R0, R9, R3   # 0x6ffc
        ST_PRED_LOCAL    1, 204   # 0x7000
        SHR              R3, R10, R4, R0   # 0x7004
        MOVI48           R10, 2147483647   # 0x7008
        ANDI             R4, R3, 1   # 0x700e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x7012
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x7016
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x701a
        PAND             P0, 2, 0   # 0x701e
        POR              P0, 1, 0   # 0x7020
        LD_PRED_LOCAL    2, 200   # 0x7022
        PAND             P0, 1, 0   # 0x7026
        ADDI             R0, R0, -127   # 0x7028
        SHLI             R4, R0, 23   # 0x702c
        C_OR             R4, R8   # 0x7030
        MOVI48           R7, 1065353216   # 0x7032
        LD_PRED_LOCAL    2, 196   # 0x7038
        POR              P0, 1, 0   # 0x703c
        MOVI48           R8, 1065353216   # 0x703e
        C_ADD            R4, R7   # 0x7044
        ADDI_P           R3, 0, R3, 1   # 0x7046
        LD_PRED_LOCAL    1, 32   # 0x704a
        MOV_P            R3, 0, R14, R0, R0   # 0x704e
        MOVI48           R7, 4294967169   # 0x7052
        SETP_LT_NP       P0, R0, R7, R0   # 0x7058
        MOV_P            R3, 0, R4, R0, R0   # 0x705c
        MOVI             R4, 127   # 0x7060
        SETP_LT_NP       P0, R0, R4, R0   # 0x7064
        MOVI48           R7, 2139095040   # 0x7068
        MOV_P            R3, 0, R7, R0, R0   # 0x706e
        SETP_EQ_NP       P0, R0, R1, R7   # 0x7072
        MOV_P            R3, 0, R14, R0, R0   # 0x7076
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x707a
        MOV_P            R3, 1, R14, R0, R0   # 0x707e
        XOR              R0, R5, R6, R0   # 0x7082
        MOVI48           R4, 2147483648   # 0x7086
        C_AND            R0, R4   # 0x708c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x708e
        MOV_P            R3, 1, R7, R0, R0   # 0x7092
        SETP_EQ_NP       P1, R0, R2, R7   # 0x7096
        MOV_P            R3, 1, R7, R0, R0   # 0x709a
        OR               R6, R3, R0, R0   # 0x709e
        C_MOV            R0, R6   # 0x70a2
        MOV_P            R0, 0, R10, R0, R0   # 0x70a4
        MOV_P            R6, 1, R0, R0, R0   # 0x70a8
        OR               R0, R2, R1, R0   # 0x70ac
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x70b0
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x70b4
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x70b8
        MOV_P            R6, 2, R10, R0, R0   # 0x70bc
        MOV_P            R6, 1, R10, R0, R0   # 0x70c0
        MOV_P            R6, 0, R10, R0, R0   # 0x70c4
        MOVI48           R13, 8388608   # 0x70c8
        MOVI48           R12, 8388607   # 0x70ce
        LD_LOCAL         R5, 144   # 0x70d4
        LD_LOCAL         R9, 148   # 0x70d8
        LD_LOCAL         R14, 152   # 0x70dc
        BRA              L73d4   # 0x70e0
L70e4:  MOVI48           R0, 953267991   # 0x70e4
        LD_LOCAL         R1, 64   # 0x70ea
        FFMA_ACC_F0      R1, R13, R0   # 0x70ee
        ST_LOCAL         R1, 12   # 0x70f0
        LD_LOCAL         R1, 56   # 0x70f4
        FFMA_ACC_F0      R1, R12, R0   # 0x70f8
        ST_LOCAL         R1, 16   # 0x70fa
        LD_LOCAL         R1, 52   # 0x70fe
        FFMA_F0          R0, R4, R0, R1   # 0x7102
        ST_LOCAL         R0, 20   # 0x7106
        MOVI             R11, 4   # 0x710a
        LD_LOCAL         R2, 104   # 0x710e
        LD_LOCAL         R3, 108   # 0x7112
        LD_LOCAL         R4, 112   # 0x7116
        MOVI48           R12, 8388607   # 0x711a
        LD_LOCAL         R1, 120   # 0x7120
        MOVI48           R13, 8388608   # 0x7124
        LD_LOCAL         R5, 144   # 0x712a
        LD_LOCAL         R9, 148   # 0x712e
        LD_LOCAL         R14, 152   # 0x7132
        MOVI48           R10, 2147483647   # 0x7136
        BRA              L740a   # 0x713c
L7140:  MOVI48           R0, 3100751639   # 0x7140
        LD_LOCAL         R1, 64   # 0x7146
        LD_LOCAL         R3, 124   # 0x714a
        FFMA_ACC_F0      R1, R3, R0   # 0x714e
        ST_LOCAL         R1, 12   # 0x7150
        LD_LOCAL         R1, 56   # 0x7154
        LD_LOCAL         R3, 72   # 0x7158
        FFMA_ACC_F0      R1, R3, R0   # 0x715c
        ST_LOCAL         R1, 16   # 0x715e
        LD_LOCAL         R1, 52   # 0x7162
        LD_LOCAL         R3, 116   # 0x7166
        FFMA_F0          R0, R3, R0, R1   # 0x716a
        ST_LOCAL         R0, 20   # 0x716e
        FSUB             R1, R8, R6, R0   # 0x7172
        ST_LOCAL         R1, 36   # 0x7176
        FABS_F0          R0, R1, R0, R0   # 0x717a
        MOVI48           R6, 1266679808   # 0x717e
        C_FMUL           R0, R6   # 0x7184
        AND              R3, R1, R9, R0   # 0x7186
        MOVI48           R1, 8388608   # 0x718a
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x7190
        ST_PRED_LOCAL    1, 32   # 0x7194
        MOVI48           R12, 8388608   # 0x7198
        C_MOV            R11, R3   # 0x719e
        MOV_P            R11, 0, R0, R0, R0   # 0x71a0
        MOVI48           R0, 8388607   # 0x71a4
        C_AND            R0, R11   # 0x71aa
        MOVI48           R14, 8388607   # 0x71ac
        C_OR             R0, R8   # 0x71b2
        RCP_F32          R7, R0, R0, R0   # 0x71b4
        MOVI48           R1, 2147483647   # 0x71b8
        FNEG_F0          R10, R0, R0, R0   # 0x71be
        MOVI48           R4, 1065353216   # 0x71c2
        FFMA_F0          R8, R10, R7, R4   # 0x71c8
        FFMA_ACC_F0      R7, R7, R8   # 0x71cc
        FSUB             R9, R4, R5, R0   # 0x71ce
        ST_LOCAL         R9, 52   # 0x71d2
        FABS_F0          R8, R9, R0, R0   # 0x71d6
        C_FMUL           R8, R6   # 0x71da
        FFMA_F0          R5, R10, R7, R4   # 0x71dc
        FFMA_ACC_F0      R7, R7, R5   # 0x71e0
        AND              R5, R9, R1, R0   # 0x71e2
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x71e6
        MOVI48           R9, 1056964608   # 0x71ea
        C_MOV            R13, R5   # 0x71f0
        MOV_P            R13, 2, R8, R0, R0   # 0x71f2
        AND              R8, R13, R14, R0   # 0x71f6
        OR               R12, R8, R4, R0   # 0x71fa
        FMUL             R8, R12, R7, R0   # 0x71fe
        FFMA_F0          R14, R10, R8, R12   # 0x7202
        FFMA_F0          R7, R14, R7, R8   # 0x7206
        ADDI             R8, R7, -1   # 0x720a
        FSUB             R14, R7, R8, R0   # 0x720e
        C_FMUL           R14, R9   # 0x7212
        FFMA_F0          R1, R10, R7, R12   # 0x7214
        FFMA_F0          R0, R0, R14, R1   # 0x7218
        ANDI             R14, R7, 1   # 0x721c
        SETP_NE_NPI      P1, R0, R14, 0   # 0x7220
        C_MOV            R14, R7   # 0x7224
        MOV_P            R14, 1, R8, R0, R0   # 0x7226
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x722a
        C_MOV            R6, R7   # 0x722e
        MOV_P            R6, 0, R14, R0, R0   # 0x7230
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x7234
        MOV_P            R6, 0, R8, R0, R0   # 0x7238
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x723c
        C_MOV            R14, R7   # 0x7240
        MOV_P            R14, 0, R6, R0, R0   # 0x7242
        ADDI             R0, R7, 1   # 0x7246
        FSUB             R6, R0, R7, R0   # 0x724a
        C_FMUL           R6, R9   # 0x724e
        C_MOV            R7, R14   # 0x7250
        MOV_P            R7, 1, R0, R0, R0   # 0x7252
        FFMA_F0          R6, R10, R6, R1   # 0x7256
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x725a
        C_MOV            R8, R14   # 0x725e
        MOV_P            R8, 0, R7, R0, R0   # 0x7260
        MOVI             R9, 0   # 0x7264
        SETP_LT_F_NP     P0, R0, R9, R6   # 0x7268
        MOV_P            R8, 0, R0, R0, R0   # 0x726c
        SETP_LT_F_NP     P0, R0, R9, R1   # 0x7270
        MOV_P            R14, 0, R8, R0, R0   # 0x7274
        SHRI             R0, R11, 23   # 0x7278
        MOVI             R1, 0   # 0x727c
        MOVI             R4, 24   # 0x7280
        LD_PRED_LOCAL    1, 32   # 0x7284
        MOV_P            R1, 0, R4, R0, R0   # 0x7288
        SUB              R0, R1, R0, R0   # 0x728c
        SHRI             R1, R13, 23   # 0x7290
        MOVI             R6, 0   # 0x7294
        MOV_P            R6, 2, R4, R0, R0   # 0x7298
        C_SUB            R1, R6   # 0x729c
        C_ADD            R0, R1   # 0x729e
        SHRI             R1, R14, 23   # 0x72a0
        C_ADD            R0, R1   # 0x72a4
        MOVI             R11, 1   # 0x72a6
        SUB              R1, R11, R0, R0   # 0x72aa
        SETP_LT_NP       P0, R0, R4, R1   # 0x72ae
        ST_PRED_LOCAL    1, 32   # 0x72b2
        MOV_P            R1, 0, R4, R0, R0   # 0x72b6
        FFMA_F0          R6, R10, R14, R12   # 0x72ba
        MOVI48           R4, 8388607   # 0x72be
        AND              R7, R14, R4, R0   # 0x72c4
        ADDI             R8, R1, -1   # 0x72c8
        SHL              R8, R11, R8, R0   # 0x72cc
        SHL              R10, R11, R1, R0   # 0x72d0
        ADDI             R10, R10, -1   # 0x72d4
        MOVI48           R4, 8388608   # 0x72d8
        OR               R11, R7, R4, R0   # 0x72de
        C_AND            R10, R11   # 0x72e2
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x72e4
        ST_PRED_LOCAL    1, 200   # 0x72e8
        SETP_EQ_NP       P0, R0, R10, R8   # 0x72ec
        ST_PRED_LOCAL    1, 204   # 0x72f0
        MOVI48           R4, 1065353216   # 0x72f4
        SHR              R10, R11, R1, R0   # 0x72fa
        ANDI             R1, R10, 1   # 0x72fe
        SETP_NE_NPI      P0, R0, R1, 0   # 0x7302
        SETP_LT_F_NP     P1, R0, R9, R6   # 0x7306
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x730a
        PAND             P0, 2, 0   # 0x730e
        POR              P0, 1, 0   # 0x7310
        LD_PRED_LOCAL    2, 200   # 0x7312
        PAND             P0, 1, 0   # 0x7316
        ADDI             R0, R0, -127   # 0x7318
        SHLI             R1, R0, 23   # 0x731c
        C_OR             R1, R7   # 0x7320
        LD_PRED_LOCAL    2, 196   # 0x7322
        POR              P0, 1, 0   # 0x7326
        MOVI48           R8, 1065353216   # 0x7328
        C_ADD            R1, R4   # 0x732e
        ADDI_P           R10, 0, R10, 1   # 0x7330
        LD_PRED_LOCAL    1, 32   # 0x7334
        MOV_P            R10, 0, R9, R0, R0   # 0x7338
        MOVI48           R4, 4294967169   # 0x733c
        SETP_LT_NP       P0, R0, R4, R0   # 0x7342
        MOV_P            R10, 0, R1, R0, R0   # 0x7346
        MOVI             R1, 127   # 0x734a
        SETP_LT_NP       P0, R0, R1, R0   # 0x734e
        MOVI48           R4, 2139095040   # 0x7352
        MOV_P            R10, 0, R4, R0, R0   # 0x7358
        SETP_EQ_NP       P0, R0, R3, R4   # 0x735c
        MOV_P            R10, 0, R9, R0, R0   # 0x7360
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x7364
        MOV_P            R10, 1, R9, R0, R0   # 0x7368
        LD_LOCAL         R0, 36   # 0x736c
        LD_LOCAL         R1, 52   # 0x7370
        C_XOR            R0, R1   # 0x7374
        MOVI48           R1, 2147483648   # 0x7376
        C_AND            R0, R1   # 0x737c
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x737e
        MOV_P            R10, 1, R4, R0, R0   # 0x7382
        SETP_EQ_NP       P1, R0, R5, R4   # 0x7386
        MOV_P            R10, 1, R4, R0, R0   # 0x738a
        OR               R6, R10, R0, R0   # 0x738e
        MOVI48           R10, 2147483647   # 0x7392
        C_MOV            R0, R6   # 0x7398
        MOV_P            R0, 0, R10, R0, R0   # 0x739a
        MOV_P            R6, 1, R0, R0, R0   # 0x739e
        OR               R0, R5, R3, R0   # 0x73a2
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x73a6
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x73aa
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x73ae
        MOV_P            R6, 2, R10, R0, R0   # 0x73b2
        MOV_P            R6, 1, R10, R0, R0   # 0x73b6
        MOV_P            R6, 0, R10, R0, R0   # 0x73ba
        LD_LOCAL         R14, 28   # 0x73be
        LD_LOCAL         R9, 24   # 0x73c2
        C_MOV            R5, R2   # 0x73c6
        MOVI48           R13, 8388608   # 0x73c8
        MOVI48           R12, 8388607   # 0x73ce
L73d4:  LD_LOCAL         R0, 136   # 0x73d4
        C_FMUL           R0, R6   # 0x73d8
        ST_LOCAL         R0, 136   # 0x73da
        LD_LOCAL         R0, 132   # 0x73de
        C_FMUL           R0, R6   # 0x73e2
        ST_LOCAL         R0, 132   # 0x73e4
        LD_LOCAL         R0, 128   # 0x73e8
        C_FMUL           R0, R6   # 0x73ec
        ST_LOCAL         R0, 128   # 0x73ee
        MOVI             R11, 0   # 0x73f2
        LD_LOCAL         R2, 104   # 0x73f6
        LD_LOCAL         R3, 108   # 0x73fa
        LD_LOCAL         R4, 112   # 0x73fe
        LD_LOCAL         R7, 84   # 0x7402
        LD_LOCAL         R1, 120   # 0x7406
L740a:  LD_LOCAL         R0, 68   # 0x740a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x740e
        BRA_PRED         0, L741a   # 0x7412
        MOVI             R11, 0   # 0x7416
L741a:  ST_LOCAL         R14, 28   # 0x741a
        ST_LOCAL         R9, 24   # 0x741e
        ST_LOCAL         R5, 36   # 0x7422
L7426:  ST_LOCAL         R7, 84   # 0x7426
        LD_LOCAL         R0, 48   # 0x742a
        C_FADD           R4, R0   # 0x742e
        LD_LOCAL         R0, 40   # 0x7430
        C_FADD           R3, R0   # 0x7434
        C_FADD           R2, R1   # 0x7436
        ORI              R0, R11, 4   # 0x7438
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x743c
        LD_LOCAL         R11, 36   # 0x7440
        BRA_PRED         4, L3ad2   # 0x7444
        LD_LOCAL         R0, 88   # 0x7448
        C_ADDI           R0, 1   # 0x744c
        ST_LOCAL         R0, 88   # 0x744e
        SETP_NE_NPI      P0, R0, R0, 8   # 0x7452
        BRA_PRED         0, L4368   # 0x7456
        BRA              L3ad2   # 0x745a
L745e:  LD_LOCAL         R1, 188   # 0x745e
L7462:  C_SHLI           R1, 2   # 0x7462
        MOVI             R0, 2   # 0x7464
        LD_GLOBAL        R0, R0, 44   # 0x7468
        C_ADD            R0, R1   # 0x746c
        LD_LOCAL         R1, 60   # 0x746e
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x7472
        C_EXIT           0   # 0x7476

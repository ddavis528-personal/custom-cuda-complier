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
        ST_LOCAL         R2, 156   # 0x0034
        ST_LOCAL         R4, 180   # 0x0038
        C_MUL_LO         R2, R4   # 0x003c
        PMOV_IMM         P1, 4294967295   # 0x003e
        ST_PRED_LOCAL    2, 192   # 0x0044
        ST_LOCAL         R1, 188   # 0x0048
        ST_LOCAL         R2, 176   # 0x004c
        BRA_PRED         0, L3930   # 0x0050
        SETP_LE_NP       P0, R0, R2, R1   # 0x0054
        BRA_PRED         0, L3930   # 0x0058
        LD_LOCAL         R0, 180   # 0x005c
        CVT_F32_S32      R0, R0, R0, R0   # 0x0060
        ST_LOCAL         R0, 152   # 0x0064
        LD_LOCAL         R1, 156   # 0x0068
        CVT_F32_S32      R0, R1, R0, R0   # 0x006c
        ST_LOCAL         R0, 160   # 0x0070
        SRAI             R0, R1, 31   # 0x0074
        C_XOR            R1, R0   # 0x0078
        SUB              R0, R1, R0, R0   # 0x007a
        ST_LOCAL         R0, 168   # 0x007e
        MOVI             R4, 1   # 0x0082
        MOVI48           R14, 8388608   # 0x0086
        MOVI48           R5, 864026624   # 0x008c
        LD_LOCAL         R10, 188   # 0x0092
        MOVI             R0, 0   # 0x0096
        ST_LOCAL         R0, 60   # 0x009a
L009e:  SRAI             R0, R10, 31   # 0x009e
        XOR              R1, R10, R0, R0   # 0x00a2
        SUB              R0, R1, R0, R0   # 0x00a6
        LD_LOCAL         R3, 168   # 0x00aa
        RCP_U32          R1, R3, R0, R0   # 0x00ae
        MUL_LO           R2, R1, R3, R0   # 0x00b2
        C_NEG            R2, R2   # 0x00b6
        MUL_HI_U         R2, R1, R2, R0   # 0x00b8
        C_ADD            R1, R2   # 0x00bc
        MUL_HI_U         R1, R0, R1, R0   # 0x00be
        MUL_LO           R2, R1, R3, R0   # 0x00c2
        C_SUB            R0, R2   # 0x00c6
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00c8
        ADDI             R2, R1, 1   # 0x00cc
        MOV_P            R1, 0, R2, R0, R0   # 0x00d0
        SUB              R2, R0, R3, R0   # 0x00d4
        MOV_P            R0, 0, R2, R0, R0   # 0x00d8
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00dc
        ADDI             R0, R1, 1   # 0x00e0
        MOV_P            R1, 0, R0, R0, R0   # 0x00e4
        LD_LOCAL         R11, 156   # 0x00e8
        XOR              R0, R10, R11, R0   # 0x00ec
        SETP_LT_NPI      P0, R0, R0, 0   # 0x00f0
        C_NEG            R0, R1   # 0x00f4
        MOV_P            R1, 0, R0, R0, R0   # 0x00f6
        MOVI             R0, 9781   # 0x00fa
        C_MUL_LO         R0, R10   # 0x00fe
        C_ADDI           R0, 1   # 0x0100
        SHRI             R2, R0, 16   # 0x0102
        C_XOR            R0, R2   # 0x0106
        XORI             R0, R0, 61   # 0x0108
        MULI             R0, R0, 9   # 0x010c
        SHRI             R2, R0, 4   # 0x0110
        C_XOR            R0, R2   # 0x0114
        MOVI48           R2, 668265261   # 0x0116
        C_MUL_LO         R0, R2   # 0x011c
        SHRI             R2, R0, 15   # 0x011e
        C_XOR            R0, R2   # 0x0122
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0124
        SEL              R0, 0, R0, R4, R0   # 0x0128
        LD_LOCAL         R3, 152   # 0x012c
        FABS_F0          R2, R3, R0, R0   # 0x0130
        MOVI48           R13, 1266679808   # 0x0134
        C_FMUL           R2, R13   # 0x013a
        MOVI48           R6, 2147483647   # 0x013c
        AND              R4, R3, R6, R0   # 0x0142
        ST_LOCAL         R4, 12   # 0x0146
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x014a
        ST_PRED_LOCAL    1, 32   # 0x014e
        SEL              R3, 0, R2, R4, R0   # 0x0152
        ST_LOCAL         R3, 36   # 0x0156
        MOVI48           R2, 8388607   # 0x015a
        C_AND            R2, R3   # 0x0160
        MOVI48           R9, 8388607   # 0x0162
        MOVI48           R4, 1065353216   # 0x0168
        OR               R14, R2, R4, R0   # 0x016e
        RCP_F32          R2, R14, R0, R0   # 0x0172
        FNEG_F0          R7, R14, R0, R0   # 0x0176
        FFMA_F0          R3, R7, R2, R4   # 0x017a
        FFMA_ACC_F0      R2, R2, R3   # 0x017e
        SHLI             R3, R0, 13   # 0x0180
        C_XOR            R0, R3   # 0x0184
        FFMA_F0          R3, R7, R2, R4   # 0x0186
        MOVI48           R8, 1065353216   # 0x018a
        FFMA_F0          R3, R2, R3, R2   # 0x0190
        SHRI             R2, R0, 17   # 0x0194
        C_XOR            R0, R2   # 0x0198
        SHLI             R2, R0, 5   # 0x019a
        C_XOR            R2, R0   # 0x019e
        SHLI             R0, R2, 13   # 0x01a0
        C_XOR            R0, R2   # 0x01a4
        SHRI             R4, R0, 17   # 0x01a6
        C_XOR            R0, R4   # 0x01aa
        SHLI             R4, R0, 5   # 0x01ac
        C_XOR            R0, R4   # 0x01b0
        ST_LOCAL         R0, 96   # 0x01b2
        SHRI             R0, R0, 8   # 0x01b6
        CVT_F32_U32      R0, R0, R0, R0   # 0x01ba
        C_FMUL           R0, R5   # 0x01be
        CVT_F32_S32      R4, R1, R0, R0   # 0x01c0
        C_FADD           R4, R0   # 0x01c4
        ST_LOCAL         R4, 24   # 0x01c6
        FABS_F0          R0, R4, R0, R0   # 0x01ca
        C_FMUL           R0, R13   # 0x01ce
        AND              R5, R4, R6, R0   # 0x01d0
        ST_LOCAL         R5, 20   # 0x01d4
        MOVI48           R4, 8388608   # 0x01d8
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x01de
        ST_PRED_LOCAL    1, 208   # 0x01e2
        SEL              R0, 0, R0, R5, R0   # 0x01e6
        ST_LOCAL         R0, 48   # 0x01ea
        C_AND            R0, R9   # 0x01ee
        OR               R12, R0, R8, R0   # 0x01f0
        FMUL             R0, R12, R3, R0   # 0x01f4
        FFMA_F0          R4, R7, R0, R12   # 0x01f8
        FFMA_F0          R6, R4, R3, R0   # 0x01fc
        LD_LOCAL         R4, 160   # 0x0200
        FABS_F0          R3, R4, R0, R0   # 0x0204
        C_FMUL           R3, R13   # 0x0208
        MOVI48           R0, 2147483647   # 0x020a
        AND              R5, R4, R0, R0   # 0x0210
        ST_LOCAL         R5, 16   # 0x0214
        MOVI48           R0, 8388608   # 0x0218
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x021e
        ST_PRED_LOCAL    1, 200   # 0x0222
        SEL              R0, 0, R3, R5, R0   # 0x0226
        ST_LOCAL         R0, 40   # 0x022a
        AND              R3, R0, R9, R0   # 0x022e
        MOVI48           R0, 1065353216   # 0x0232
        C_OR             R3, R0   # 0x0238
        RCP_F32          R4, R3, R0, R0   # 0x023a
        FNEG_F0          R8, R3, R0, R0   # 0x023e
        MOVI48           R9, 864026624   # 0x0242
        FFMA_F0          R5, R8, R4, R0   # 0x0248
        FFMA_ACC_F0      R4, R4, R5   # 0x024c
        FFMA_F0          R5, R8, R4, R0   # 0x024e
        FFMA_ACC_F0      R4, R4, R5   # 0x0252
        C_SHRI           R2, 8   # 0x0254
        CVT_F32_U32      R2, R2, R0, R0   # 0x0256
        C_FMUL           R2, R9   # 0x025a
        C_MUL_LO         R1, R11   # 0x025c
        ST_LOCAL         R10, 164   # 0x025e
        SUB              R1, R10, R1, R0   # 0x0262
        CVT_F32_S32      R10, R1, R0, R0   # 0x0266
        C_FADD           R10, R2   # 0x026a
        FABS_F0          R1, R10, R0, R0   # 0x026c
        C_FMUL           R1, R13   # 0x0270
        MOVI48           R0, 2147483647   # 0x0272
        AND              R5, R10, R0, R0   # 0x0278
        ST_LOCAL         R5, 28   # 0x027c
        MOVI48           R0, 8388608   # 0x0280
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0286
        ST_PRED_LOCAL    1, 204   # 0x028a
        SEL              R0, 0, R1, R5, R0   # 0x028e
        ST_LOCAL         R0, 44   # 0x0292
        MOVI48           R1, 8388607   # 0x0296
        C_AND            R1, R0   # 0x029c
        MOVI48           R0, 1065353216   # 0x029e
        OR               R9, R1, R0, R0   # 0x02a4
        FMUL             R1, R9, R4, R0   # 0x02a8
        FFMA_F0          R2, R8, R1, R9   # 0x02ac
        FFMA_ACC_F0      R1, R2, R4   # 0x02b0
        ADDI             R2, R6, -1   # 0x02b2
        FSUB             R0, R6, R2, R0   # 0x02b6
        MOVI48           R5, 1056964608   # 0x02ba
        C_FMUL           R0, R5   # 0x02c0
        FFMA_F0          R4, R7, R6, R12   # 0x02c2
        FFMA_F0          R0, R14, R0, R4   # 0x02c6
        ANDI             R14, R6, 1   # 0x02ca
        SETP_NE_NPI      P1, R0, R14, 0   # 0x02ce
        SEL              R14, 1, R2, R6, R0   # 0x02d2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x02d6
        SEL              R13, 0, R14, R6, R0   # 0x02da
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x02de
        MOV_P            R13, 0, R2, R0, R0   # 0x02e2
        ADDI             R0, R1, -1   # 0x02e6
        FSUB             R14, R1, R0, R0   # 0x02ea
        C_FMUL           R14, R5   # 0x02ee
        FFMA_F0          R2, R8, R1, R9   # 0x02f0
        FFMA_F0          R3, R3, R14, R2   # 0x02f4
        ANDI             R14, R1, 1   # 0x02f8
        SETP_NE_NPI      P0, R0, R14, 0   # 0x02fc
        SEL              R14, 0, R0, R1, R0   # 0x0300
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x0304
        SEL              R11, 2, R14, R1, R0   # 0x0308
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x030c
        MOV_P            R11, 2, R0, R0, R0   # 0x0310
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0314
        SEL              R3, 2, R13, R6, R0   # 0x0318
        ADDI             R0, R6, 1   # 0x031c
        FSUB             R6, R0, R6, R0   # 0x0320
        SEL              R13, 1, R0, R3, R0   # 0x0324
        C_FMUL           R6, R5   # 0x0328
        FFMA_F0          R6, R7, R6, R4   # 0x032a
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x032e
        SEL              R13, 1, R13, R3, R0   # 0x0332
        MOVI             R14, 0   # 0x0336
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x033a
        MOV_P            R13, 1, R0, R0, R0   # 0x033e
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x0342
        SEL              R14, 1, R11, R1, R0   # 0x0346
        ADDI             R0, R1, 1   # 0x034a
        FSUB             R1, R0, R1, R0   # 0x034e
        SEL              R6, 0, R0, R14, R0   # 0x0352
        C_FMUL           R1, R5   # 0x0356
        FFMA_F0          R1, R8, R1, R2   # 0x0358
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x035c
        SEL              R6, 0, R6, R14, R0   # 0x0360
        MOVI             R11, 0   # 0x0364
        SETP_LT_F_NP     P0, R0, R11, R1   # 0x0368
        MOV_P            R6, 0, R0, R0, R0   # 0x036c
        MOVI             R0, 0   # 0x0370
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x0374
        MOV_P            R3, 0, R13, R0, R0   # 0x0378
        MOVI             R0, 0   # 0x037c
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x0380
        MOV_P            R14, 0, R6, R0, R0   # 0x0384
        LD_LOCAL         R0, 36   # 0x0388
        SHRI             R0, R0, 23   # 0x038c
        MOVI             R1, 0   # 0x0390
        MOVI             R5, 24   # 0x0394
        LD_PRED_LOCAL    1, 32   # 0x0398
        SEL              R1, 0, R5, R1, R0   # 0x039c
        SUB              R0, R1, R0, R0   # 0x03a0
        LD_LOCAL         R1, 48   # 0x03a4
        SHRI             R1, R1, 23   # 0x03a8
        MOVI             R2, 0   # 0x03ac
        LD_PRED_LOCAL    1, 208   # 0x03b0
        SEL              R2, 0, R5, R2, R0   # 0x03b4
        C_SUB            R1, R2   # 0x03b8
        C_ADD            R0, R1   # 0x03ba
        SHRI             R1, R3, 23   # 0x03bc
        C_ADD            R0, R1   # 0x03c0
        FFMA_F0          R1, R7, R3, R12   # 0x03c2
        MOVI             R6, 1   # 0x03c6
        SUB              R2, R6, R0, R0   # 0x03ca
        SETP_LT_NP       P0, R0, R5, R2   # 0x03ce
        ST_PRED_LOCAL    1, 32   # 0x03d2
        MOV_P            R2, 0, R5, R0, R0   # 0x03d6
        ADDI             R4, R2, -1   # 0x03da
        SHL              R4, R6, R4, R0   # 0x03de
        C_SHL            R6, R2   # 0x03e2
        ADDI             R6, R6, -1   # 0x03e4
        MOVI48           R5, 8388607   # 0x03e8
        C_AND            R3, R5   # 0x03ee
        MOVI48           R7, 8388608   # 0x03f0
        C_OR             R7, R3   # 0x03f6
        C_AND            R6, R7   # 0x03f8
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x03fa
        ST_PRED_LOCAL    1, 208   # 0x03fe
        SETP_EQ_NP       P2, R0, R6, R4   # 0x0402
        C_SHR            R7, R2   # 0x0406
        ANDI             R2, R7, 1   # 0x0408
        SETP_NE_NPI      P0, R0, R2, 0   # 0x040c
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0410
        PAND             P0, 1, 0   # 0x0414
        MOVI             R2, 0   # 0x0416
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x041a
        POR              P0, 1, 0   # 0x041e
        PAND             P0, 2, 0   # 0x0420
        ADDI             R12, R0, -127   # 0x0422
        SHLI             R0, R12, 23   # 0x0426
        C_OR             R0, R3   # 0x042a
        LD_PRED_LOCAL    2, 204   # 0x042c
        POR              P0, 1, 0   # 0x0430
        ADDI_P           R7, 0, R7, 1   # 0x0432
        MOVI             R1, 0   # 0x0436
        LD_PRED_LOCAL    1, 32   # 0x043a
        MOV_P            R7, 0, R1, R0, R0   # 0x043e
        MOVI48           R13, 1065353216   # 0x0442
        C_ADD            R0, R13   # 0x0448
        MOVI48           R1, 4294967169   # 0x044a
        SETP_LT_NP       P0, R0, R1, R12   # 0x0450
        MOVI48           R11, 4294967169   # 0x0454
        MOV_P            R7, 0, R0, R0, R0   # 0x045a
        LD_LOCAL         R0, 40   # 0x045e
        SHRI             R0, R0, 23   # 0x0462
        MOVI             R1, 0   # 0x0466
        MOVI             R5, 24   # 0x046a
        LD_PRED_LOCAL    1, 200   # 0x046e
        SEL              R1, 0, R5, R1, R0   # 0x0472
        SUB              R0, R1, R0, R0   # 0x0476
        LD_LOCAL         R1, 44   # 0x047a
        SHRI             R1, R1, 23   # 0x047e
        LD_PRED_LOCAL    1, 204   # 0x0482
        SEL              R2, 0, R5, R2, R0   # 0x0486
        C_SUB            R1, R2   # 0x048a
        C_ADD            R0, R1   # 0x048c
        SHRI             R1, R14, 23   # 0x048e
        C_ADD            R1, R0   # 0x0492
        FFMA_F0          R2, R8, R14, R9   # 0x0494
        MOVI             R4, 1   # 0x0498
        SUB              R0, R4, R1, R0   # 0x049c
        SETP_LT_NP       P0, R0, R5, R0   # 0x04a0
        ST_PRED_LOCAL    1, 32   # 0x04a4
        MOV_P            R0, 0, R5, R0, R0   # 0x04a8
        MOVI             R9, 24   # 0x04ac
        ADDI             R3, R0, -1   # 0x04b0
        SHL              R3, R4, R3, R0   # 0x04b4
        C_SHL            R4, R0   # 0x04b8
        ADDI             R4, R4, -1   # 0x04ba
        MOVI48           R5, 8388607   # 0x04be
        C_AND            R5, R14   # 0x04c4
        MOVI48           R14, 8388608   # 0x04c6
        OR               R6, R5, R14, R0   # 0x04cc
        C_AND            R4, R6   # 0x04d0
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x04d2
        ST_PRED_LOCAL    1, 200   # 0x04d6
        SETP_EQ_NP       P2, R0, R4, R3   # 0x04da
        SHR              R0, R6, R0, R0   # 0x04de
        ANDI             R3, R0, 1   # 0x04e2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x04e6
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x04ea
        PAND             P0, 1, 0   # 0x04ee
        MOVI             R3, 0   # 0x04f0
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x04f4
        POR              P0, 1, 0   # 0x04f8
        PAND             P0, 2, 0   # 0x04fa
        ADDI             R2, R1, -127   # 0x04fc
        SHLI             R1, R2, 23   # 0x0500
        C_OR             R1, R5   # 0x0504
        LD_PRED_LOCAL    2, 196   # 0x0506
        POR              P0, 1, 0   # 0x050a
        ADDI_P           R0, 0, R0, 1   # 0x050c
        LD_PRED_LOCAL    1, 32   # 0x0510
        MOV_P            R0, 0, R3, R0, R0   # 0x0514
        C_ADD            R1, R13   # 0x0518
        SETP_LT_NP       P0, R0, R11, R2   # 0x051a
        MOV_P            R0, 0, R1, R0, R0   # 0x051e
        LD_LOCAL         R1, 152   # 0x0522
        LD_LOCAL         R3, 24   # 0x0526
        C_XOR            R1, R3   # 0x052a
        MOVI             R3, 127   # 0x052c
        SETP_LT_NP       P0, R0, R3, R12   # 0x0530
        MOVI             R6, 127   # 0x0534
        MOVI48           R13, 2147483647   # 0x0538
        MOVI48           R12, 2139095040   # 0x053e
        MOV_P            R7, 0, R12, R0, R0   # 0x0544
        LD_LOCAL         R4, 12   # 0x0548
        SETP_EQ_NP       P0, R0, R4, R12   # 0x054c
        MOVI             R3, 0   # 0x0550
        MOV_P            R7, 0, R3, R0, R0   # 0x0554
        LD_LOCAL         R5, 20   # 0x0558
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x055c
        MOVI             R3, 0   # 0x0560
        MOV_P            R7, 1, R3, R0, R0   # 0x0564
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x0568
        MOV_P            R7, 1, R12, R0, R0   # 0x056c
        MOVI48           R3, 2147483648   # 0x0570
        C_AND            R1, R3   # 0x0576
        MOVI48           R8, 2147483648   # 0x0578
        SETP_EQ_NP       P1, R0, R5, R12   # 0x057e
        MOV_P            R7, 1, R12, R0, R0   # 0x0582
        C_OR             R1, R7   # 0x0586
        SEL              R3, 0, R13, R1, R0   # 0x0588
        MOV_P            R1, 1, R3, R0, R0   # 0x058c
        LD_LOCAL         R3, 160   # 0x0590
        C_XOR            R3, R10   # 0x0594
        SETP_LT_NP       P0, R0, R6, R2   # 0x0596
        MOV_P            R0, 0, R12, R0, R0   # 0x059a
        LD_LOCAL         R6, 16   # 0x059e
        SETP_EQ_NP       P0, R0, R6, R12   # 0x05a2
        MOVI             R2, 0   # 0x05a6
        MOV_P            R0, 0, R2, R0, R0   # 0x05aa
        LD_LOCAL         R7, 28   # 0x05ae
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x05b2
        MOVI             R2, 0   # 0x05b6
        MOV_P            R0, 1, R2, R0, R0   # 0x05ba
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x05be
        MOV_P            R0, 1, R12, R0, R0   # 0x05c2
        AND              R2, R3, R8, R0   # 0x05c6
        SETP_EQ_NP       P1, R0, R7, R12   # 0x05ca
        MOV_P            R0, 1, R12, R0, R0   # 0x05ce
        OR               R10, R0, R2, R0   # 0x05d2
        SEL              R0, 0, R13, R10, R0   # 0x05d6
        MOV_P            R10, 1, R0, R0, R0   # 0x05da
        OR               R0, R5, R4, R0   # 0x05de
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x05e2
        MOV_P            R1, 0, R13, R0, R0   # 0x05e6
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x05ea
        MOV_P            R1, 0, R13, R0, R0   # 0x05ee
        OR               R0, R7, R6, R0   # 0x05f2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x05f6
        MOV_P            R10, 0, R13, R0, R0   # 0x05fa
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x05fe
        MOV_P            R1, 0, R13, R0, R0   # 0x0602
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x0606
        MOV_P            R10, 0, R13, R0, R0   # 0x060a
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x060e
        MOV_P            R10, 0, R13, R0, R0   # 0x0612
        C_FADD           R10, R10   # 0x0616
        MOVI48           R0, 3212836864   # 0x0618
        C_FADD           R10, R0   # 0x061e
        C_FADD           R1, R1   # 0x0620
        MOVI48           R2, 1065353216   # 0x0622
        FSUB             R11, R2, R1, R0   # 0x0628
        MOVI48           R0, 1056964608   # 0x062c
        C_FMUL           R11, R0   # 0x0632
        C_FMUL           R10, R0   # 0x0634
        MOVI48           R6, 1056964608   # 0x0636
        FMUL             R0, R10, R10, R0   # 0x063c
        FFMA_F0          R1, R11, R11, R0   # 0x0640
        C_FADD           R1, R2   # 0x0644
        MOVI48           R4, 1065353216   # 0x0646
        MOVI48           R8, 1266679808   # 0x064c
        FMUL             R0, R1, R8, R0   # 0x0652
        SETP_LT_U_NP     P0, R0, R1, R14   # 0x0656
        SEL              R0, 0, R0, R1, R0   # 0x065a
        MOVI             R2, 0   # 0x065e
        SEL              R2, 0, R9, R2, R0   # 0x0662
        SHRI             R3, R0, 23   # 0x0666
        SUB              R2, R3, R2, R0   # 0x066a
        MOVI48           R7, 8388607   # 0x066e
        C_AND            R0, R7   # 0x0674
        ADDI             R2, R2, -127   # 0x0676
        ANDI             R3, R2, 1   # 0x067a
        SHLI             R3, R3, 23   # 0x067e
        C_OR             R0, R3   # 0x0682
        C_ADD            R0, R4   # 0x0684
        RSQRT_F32        R3, R0, R0, R0   # 0x0686
        FMUL             R4, R0, R3, R0   # 0x068a
        C_FMUL           R3, R6   # 0x068e
        FNEG_F0          R5, R4, R0, R0   # 0x0690
        FFMA_F0          R5, R5, R3, R6   # 0x0694
        MOVI48           R9, 1056964608   # 0x0698
        FFMA_ACC_F0      R4, R4, R5   # 0x069e
        FNEG_F0          R6, R4, R0, R0   # 0x06a0
        FFMA_ACC_F0      R0, R6, R4   # 0x06a4
        FFMA_ACC_F0      R3, R3, R5   # 0x06a6
        FFMA_F0          R0, R0, R3, R4   # 0x06a8
        ANDI             R2, R2, 1022   # 0x06ac
        SHLI             R2, R2, 22   # 0x06b0
        C_ADD            R0, R2   # 0x06b4
        SETP_EQ_NP       P0, R0, R1, R12   # 0x06b6
        MOV_P            R0, 0, R1, R0, R0   # 0x06ba
        AND              R2, R1, R13, R0   # 0x06be
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x06c2
        MOV_P            R0, 0, R1, R0, R0   # 0x06c6
        SETP_LT_NPI      P0, R0, R1, 0   # 0x06ca
        SEL              R1, 0, R13, R0, R0   # 0x06ce
        SETP_NE_NPI      P0, R0, R2, 0   # 0x06d2
        MOV_P            R0, 0, R1, R0, R0   # 0x06d6
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x06da
        MOV_P            R0, 0, R13, R0, R0   # 0x06de
        AND              R1, R0, R13, R0   # 0x06e2
        FMUL             R2, R1, R8, R0   # 0x06e6
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x06ea
        SEL              R3, 1, R2, R1, R0   # 0x06ee
        AND              R2, R3, R7, R0   # 0x06f2
        MOVI48           R8, 1065353216   # 0x06f6
        OR               R4, R2, R8, R0   # 0x06fc
        RCP_F32          R5, R4, R0, R0   # 0x0700
        FNEG_F0          R2, R4, R0, R0   # 0x0704
        FFMA_F0          R6, R2, R5, R8   # 0x0708
        FFMA_ACC_F0      R5, R5, R6   # 0x070c
        FFMA_F0          R6, R2, R5, R8   # 0x070e
        FFMA_ACC_F0      R5, R5, R6   # 0x0712
        FFMA_F0          R6, R2, R5, R8   # 0x0714
        FFMA_ACC_F0      R5, R6, R5   # 0x0718
        ADDI             R6, R5, -1   # 0x071a
        FSUB             R7, R5, R6, R0   # 0x071e
        C_FMUL           R7, R9   # 0x0722
        FFMA_ACC_F0      R8, R2, R5   # 0x0724
        FFMA_F0          R4, R4, R7, R8   # 0x0726
        ANDI             R7, R5, 1   # 0x072a
        SETP_NE_NPI      P0, R0, R7, 0   # 0x072e
        SEL              R7, 0, R6, R5, R0   # 0x0732
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0736
        SEL              R7, 2, R7, R5, R0   # 0x073a
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x073e
        MOV_P            R7, 2, R6, R0, R0   # 0x0742
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x0746
        SEL              R4, 2, R7, R5, R0   # 0x074a
        ADDI             R6, R5, 1   # 0x074e
        FSUB             R5, R6, R5, R0   # 0x0752
        MOVI48           R7, 1056964608   # 0x0756
        C_FMUL           R5, R7   # 0x075c
        SEL              R7, 0, R6, R4, R0   # 0x075e
        FFMA_F0          R5, R2, R5, R8   # 0x0762
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x0766
        SEL              R7, 0, R7, R4, R0   # 0x076a
        MOVI             R9, 0   # 0x076e
        SETP_LT_F_NP     P0, R0, R9, R5   # 0x0772
        MOV_P            R7, 0, R6, R0, R0   # 0x0776
        MOVI             R5, 0   # 0x077a
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x077e
        MOV_P            R4, 0, R7, R0, R0   # 0x0782
        SHRI             R3, R3, 23   # 0x0786
        MOVI             R5, 0   # 0x078a
        MOVI             R6, 24   # 0x078e
        SEL              R5, 1, R6, R5, R0   # 0x0792
        SUB              R3, R5, R3, R0   # 0x0796
        SHRI             R5, R4, 23   # 0x079a
        C_ADD            R5, R3   # 0x079e
        MOVI48           R3, 4294967170   # 0x07a0
        C_SUB            R3, R5   # 0x07a6
        SETP_LT_NP       P0, R0, R6, R3   # 0x07a8
        ST_PRED_LOCAL    1, 32   # 0x07ac
        MOVI             R6, 24   # 0x07b0
        MOV_P            R3, 0, R6, R0, R0   # 0x07b4
        ADDI             R6, R3, -1   # 0x07b8
        MOVI             R7, 1   # 0x07bc
        SHL              R6, R7, R6, R0   # 0x07c0
        C_SHL            R7, R3   # 0x07c4
        MOVI48           R8, 8388607   # 0x07c6
        C_AND            R8, R4   # 0x07cc
        OR               R9, R8, R14, R0   # 0x07ce
        SHR              R3, R9, R3, R0   # 0x07d2
        ADDI             R7, R7, -1   # 0x07d6
        C_AND            R7, R9   # 0x07da
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x07dc
        ST_PRED_LOCAL    1, 200   # 0x07e0
        SETP_EQ_NP       P2, R0, R7, R6   # 0x07e4
        MOVI             R7, 0   # 0x07e8
        SHLI             R6, R5, 23   # 0x07ec
        C_OR             R6, R8   # 0x07f0
        MOVI48           R8, 1065353216   # 0x07f2
        FFMA_F0          R2, R2, R4, R8   # 0x07f8
        ANDI             R4, R3, 1   # 0x07fc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0800
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0804
        PAND             P0, 1, 0   # 0x0808
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x080a
        POR              P0, 1, 0   # 0x080e
        PAND             P0, 2, 0   # 0x0810
        ADD              R2, R6, R8, R0   # 0x0812
        LD_PRED_LOCAL    2, 196   # 0x0816
        POR              P0, 1, 0   # 0x081a
        ADDI_P           R3, 0, R3, 1   # 0x081c
        LD_PRED_LOCAL    1, 32   # 0x0820
        MOV_P            R3, 0, R7, R0, R0   # 0x0824
        MOVI48           R4, 4294967169   # 0x0828
        SETP_LT_NP       P0, R0, R4, R5   # 0x082e
        MOV_P            R3, 0, R2, R0, R0   # 0x0832
        MOVI             R2, 127   # 0x0836
        SETP_LT_NP       P0, R0, R2, R5   # 0x083a
        MOVI48           R5, 1056964608   # 0x083e
        MOV_P            R3, 0, R12, R0, R0   # 0x0844
        SETP_EQ_NP       P0, R0, R1, R12   # 0x0848
        MOV_P            R3, 0, R7, R0, R0   # 0x084c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x0850
        MOV_P            R3, 0, R12, R0, R0   # 0x0854
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x0858
        MOVI48           R1, 8388607   # 0x085c
        MOVI48           R2, 2147483648   # 0x0862
        C_AND            R0, R2   # 0x0868
        C_OR             R0, R3   # 0x086a
        MOV_P            R0, 0, R13, R0, R0   # 0x086c
        MOVI48           R2, 1080452710   # 0x0870
        ST_LOCAL         R2, 12   # 0x0876
        C_FMUL           R11, R0   # 0x087a
        ST_LOCAL         R11, 36   # 0x087c
        C_FMUL           R10, R0   # 0x0880
        ST_LOCAL         R10, 24   # 0x0882
        FNEG_F0          R0, R0, R0, R0   # 0x0886
        ST_LOCAL         R0, 28   # 0x088a
        MOVI             R2, 0   # 0x088e
        MOVI             R3, 0   # 0x0892
        MOVI             R4, 0   # 0x0896
        MOVI             R0, 0   # 0x089a
        ST_LOCAL         R0, 16   # 0x089e
        ST_LOCAL         R0, 20   # 0x08a2
        MOVI48           R0, 1065353216   # 0x08a6
        ST_LOCAL         R0, 128   # 0x08ac
        ST_LOCAL         R0, 132   # 0x08b0
        ST_LOCAL         R0, 136   # 0x08b4
        MOVI             R0, 0   # 0x08b8
        ST_LOCAL         R0, 92   # 0x08bc
L08c0:  ST_LOCAL         R4, 112   # 0x08c0
        ST_LOCAL         R3, 108   # 0x08c4
        ST_LOCAL         R2, 104   # 0x08c8
        LD_LOCAL         R0, 36   # 0x08cc
        ST_LOCAL         R0, 36   # 0x08d0
        FABS_F0          R3, R0, R0, R0   # 0x08d4
        MOVI48           R2, 1266679808   # 0x08d8
        C_FMUL           R3, R2   # 0x08de
        MOVI48           R10, 2147483647   # 0x08e0
        AND              R4, R0, R10, R0   # 0x08e6
        ST_LOCAL         R4, 76   # 0x08ea
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x08ee
        ST_PRED_LOCAL    1, 200   # 0x08f2
        ST_LOCAL         R3, 120   # 0x08f6
        SEL              R0, 0, R3, R4, R0   # 0x08fa
        ST_LOCAL         R0, 48   # 0x08fe
        C_AND            R0, R1   # 0x0902
        MOVI48           R12, 8388607   # 0x0904
        MOVI48           R3, 1065353216   # 0x090a
        OR               R1, R0, R3, R0   # 0x0910
        RCP_F32          R0, R1, R0, R0   # 0x0914
        FNEG_F0          R7, R1, R0, R0   # 0x0918
        FFMA_F0          R4, R7, R0, R3   # 0x091c
        FFMA_ACC_F0      R0, R0, R4   # 0x0920
        FFMA_F0          R4, R7, R0, R3   # 0x0922
        FFMA_ACC_F0      R0, R0, R4   # 0x0926
        FFMA_F0          R4, R7, R0, R3   # 0x0928
        FFMA_F0          R4, R4, R0, R0   # 0x092c
        ADDI             R6, R4, -1   # 0x0930
        FSUB             R8, R4, R6, R0   # 0x0934
        C_FMUL           R8, R5   # 0x0938
        MOVI48           R0, 1056964608   # 0x093a
        FFMA_F0          R5, R7, R4, R3   # 0x0940
        FFMA_F0          R1, R1, R8, R5   # 0x0944
        ANDI             R8, R4, 1   # 0x0948
        SETP_NE_NPI      P0, R0, R8, 0   # 0x094c
        SEL              R8, 0, R6, R4, R0   # 0x0950
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0954
        SEL              R8, 1, R8, R4, R0   # 0x0958
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x095c
        MOV_P            R8, 1, R6, R0, R0   # 0x0960
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x0964
        SEL              R9, 1, R8, R4, R0   # 0x0968
        ADDI             R1, R4, 1   # 0x096c
        FSUB             R4, R1, R4, R0   # 0x0970
        SEL              R6, 0, R1, R9, R0   # 0x0974
        C_FMUL           R4, R0   # 0x0978
        MOVI48           R13, 1056964608   # 0x097a
        FFMA_F0          R4, R7, R4, R5   # 0x0980
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x0984
        SEL              R11, 0, R6, R9, R0   # 0x0988
        MOVI             R0, 0   # 0x098c
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x0990
        MOV_P            R11, 0, R1, R0, R0   # 0x0994
        LD_LOCAL         R1, 24   # 0x0998
        ST_LOCAL         R1, 24   # 0x099c
        FABS_F0          R0, R1, R0, R0   # 0x09a0
        C_FMUL           R0, R2   # 0x09a4
        AND              R4, R1, R10, R0   # 0x09a6
        ST_LOCAL         R4, 80   # 0x09aa
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x09ae
        ST_PRED_LOCAL    1, 32   # 0x09b2
        ST_LOCAL         R0, 124   # 0x09b6
        SEL              R0, 0, R0, R4, R0   # 0x09ba
        ST_LOCAL         R0, 44   # 0x09be
        AND              R1, R0, R12, R0   # 0x09c2
        MOVI48           R14, 8388608   # 0x09c6
        C_OR             R1, R3   # 0x09cc
        RCP_F32          R4, R1, R0, R0   # 0x09ce
        FNEG_F0          R0, R1, R0, R0   # 0x09d2
        FFMA_F0          R6, R0, R4, R3   # 0x09d6
        FFMA_ACC_F0      R4, R4, R6   # 0x09da
        FFMA_F0          R6, R0, R4, R3   # 0x09dc
        FFMA_ACC_F0      R4, R4, R6   # 0x09e0
        FFMA_F0          R6, R0, R4, R3   # 0x09e2
        ST_LOCAL         R0, 40   # 0x09e6
        FFMA_F0          R6, R6, R4, R4   # 0x09ea
        ADDI             R4, R6, -1   # 0x09ee
        FSUB             R8, R6, R4, R0   # 0x09f2
        C_FMUL           R8, R13   # 0x09f6
        MOVI48           R13, 2147483647   # 0x09f8
        FFMA_F0          R12, R0, R6, R3   # 0x09fe
        FFMA_F0          R1, R1, R8, R12   # 0x0a02
        ANDI             R8, R6, 1   # 0x0a06
        SETP_NE_NPI      P2, R0, R8, 0   # 0x0a0a
        SEL              R8, 2, R4, R6, R0   # 0x0a0e
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0a12
        SEL              R8, 0, R8, R6, R0   # 0x0a16
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x0a1a
        MOV_P            R8, 0, R4, R0, R0   # 0x0a1e
        LD_LOCAL         R1, 28   # 0x0a22
        ST_LOCAL         R1, 28   # 0x0a26
        FABS_F0          R0, R1, R0, R0   # 0x0a2a
        C_FMUL           R0, R2   # 0x0a2e
        AND              R2, R1, R13, R0   # 0x0a30
        ST_LOCAL         R2, 72   # 0x0a34
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x0a38
        ST_PRED_LOCAL    1, 204   # 0x0a3c
        ST_LOCAL         R0, 116   # 0x0a40
        SEL              R0, 0, R0, R2, R0   # 0x0a44
        ST_LOCAL         R0, 52   # 0x0a48
        MOVI48           R1, 8388607   # 0x0a4c
        C_AND            R1, R0   # 0x0a52
        OR               R0, R1, R3, R0   # 0x0a54
        RCP_F32          R1, R0, R0, R0   # 0x0a58
        FNEG_F0          R14, R0, R0, R0   # 0x0a5c
        FFMA_F0          R10, R14, R1, R3   # 0x0a60
        FFMA_ACC_F0      R1, R1, R10   # 0x0a64
        FFMA_F0          R10, R14, R1, R3   # 0x0a66
        FFMA_ACC_F0      R1, R1, R10   # 0x0a6a
        FFMA_F0          R10, R14, R1, R3   # 0x0a6c
        FFMA_F0          R10, R10, R1, R1   # 0x0a70
        ADDI             R2, R10, -1   # 0x0a74
        FSUB             R13, R10, R2, R0   # 0x0a78
        MOVI48           R1, 1056964608   # 0x0a7c
        C_FMUL           R13, R1   # 0x0a82
        FFMA_F0          R1, R14, R10, R3   # 0x0a84
        FFMA_F0          R0, R0, R13, R1   # 0x0a88
        ANDI             R13, R10, 1   # 0x0a8c
        SETP_NE_NPI      P1, R0, R13, 0   # 0x0a90
        SEL              R13, 1, R2, R10, R0   # 0x0a94
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x0a98
        SEL              R4, 0, R13, R10, R0   # 0x0a9c
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x0aa0
        MOV_P            R4, 0, R2, R0, R0   # 0x0aa4
        MOVI             R0, 0   # 0x0aa8
        SETP_LT_F_NP     P0, R0, R0, R5   # 0x0aac
        MOV_P            R9, 0, R11, R0, R0   # 0x0ab0
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x0ab4
        SEL              R11, 0, R8, R6, R0   # 0x0ab8
        ADDI             R0, R6, 1   # 0x0abc
        FSUB             R2, R0, R6, R0   # 0x0ac0
        SEL              R5, 2, R0, R11, R0   # 0x0ac4
        MOVI48           R8, 1056964608   # 0x0ac8
        C_FMUL           R2, R8   # 0x0ace
        LD_LOCAL         R6, 40   # 0x0ad0
        FFMA_F0          R2, R6, R2, R12   # 0x0ad4
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x0ad8
        SEL              R5, 0, R5, R11, R0   # 0x0adc
        MOVI             R6, 0   # 0x0ae0
        SETP_LT_F_NP     P0, R0, R6, R2   # 0x0ae4
        MOV_P            R5, 0, R0, R0, R0   # 0x0ae8
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x0aec
        SEL              R0, 0, R4, R10, R0   # 0x0af0
        ADDI             R2, R10, 1   # 0x0af4
        FSUB             R4, R2, R10, R0   # 0x0af8
        C_FMUL           R4, R8   # 0x0afc
        SEL              R6, 1, R2, R0, R0   # 0x0afe
        FFMA_F0          R4, R14, R4, R1   # 0x0b02
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x0b06
        SEL              R6, 0, R6, R0, R0   # 0x0b0a
        MOVI             R8, 0   # 0x0b0e
        SETP_LT_F_NP     P0, R0, R8, R4   # 0x0b12
        MOV_P            R6, 0, R2, R0, R0   # 0x0b16
        MOVI             R2, 0   # 0x0b1a
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x0b1e
        MOV_P            R0, 0, R6, R0, R0   # 0x0b22
        MOVI             R1, 0   # 0x0b26
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x0b2a
        MOV_P            R11, 0, R5, R0, R0   # 0x0b2e
        LD_LOCAL         R1, 48   # 0x0b32
        SHRI             R1, R1, 23   # 0x0b36
        MOVI             R12, 0   # 0x0b3a
        MOVI             R13, 24   # 0x0b3e
        LD_PRED_LOCAL    1, 200   # 0x0b42
        SEL              R2, 0, R13, R12, R0   # 0x0b46
        SUB              R1, R2, R1, R0   # 0x0b4a
        SHRI             R2, R9, 23   # 0x0b4e
        C_ADD            R1, R2   # 0x0b52
        MOVI48           R2, 4294967170   # 0x0b54
        C_SUB            R2, R1   # 0x0b5a
        SETP_LT_NP       P0, R0, R13, R2   # 0x0b5c
        ST_PRED_LOCAL    1, 200   # 0x0b60
        MOV_P            R2, 0, R13, R0, R0   # 0x0b64
        MOVI             R10, 1   # 0x0b68
        SHL              R4, R10, R2, R0   # 0x0b6c
        ADDI             R4, R4, -1   # 0x0b70
        FFMA_F0          R5, R7, R9, R3   # 0x0b74
        MOVI48           R6, 8388607   # 0x0b78
        C_AND            R6, R9   # 0x0b7e
        MOVI48           R9, 8388608   # 0x0b80
        OR               R7, R6, R9, R0   # 0x0b86
        C_AND            R4, R7   # 0x0b8a
        C_SHR            R7, R2   # 0x0b8c
        ADDI             R2, R2, -1   # 0x0b8e
        SHL              R2, R10, R2, R0   # 0x0b92
        SETP_LT_U_NP     P0, R0, R2, R4   # 0x0b96
        ST_PRED_LOCAL    1, 208   # 0x0b9a
        SETP_EQ_NP       P2, R0, R4, R2   # 0x0b9e
        SHLI             R2, R1, 23   # 0x0ba2
        C_OR             R2, R6   # 0x0ba6
        ANDI             R4, R7, 1   # 0x0ba8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0bac
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0bb0
        PAND             P0, 1, 0   # 0x0bb4
        MOVI             R4, 0   # 0x0bb6
        SETP_LT_F_NP     P1, R0, R4, R5   # 0x0bba
        POR              P0, 1, 0   # 0x0bbe
        PAND             P0, 2, 0   # 0x0bc0
        LD_PRED_LOCAL    2, 204   # 0x0bc2
        POR              P0, 1, 0   # 0x0bc6
        ADDI_P           R7, 0, R7, 1   # 0x0bc8
        LD_PRED_LOCAL    1, 200   # 0x0bcc
        MOV_P            R7, 0, R12, R0, R0   # 0x0bd0
        C_ADD            R2, R3   # 0x0bd4
        MOVI48           R4, 4294967169   # 0x0bd6
        SETP_LT_NP       P0, R0, R4, R1   # 0x0bdc
        MOV_P            R7, 0, R2, R0, R0   # 0x0be0
        LD_LOCAL         R2, 52   # 0x0be4
        SHRI             R2, R2, 23   # 0x0be8
        LD_PRED_LOCAL    1, 204   # 0x0bec
        SEL              R4, 0, R13, R12, R0   # 0x0bf0
        SUB              R2, R4, R2, R0   # 0x0bf4
        SHRI             R4, R0, 23   # 0x0bf8
        ADD              R5, R4, R2, R0   # 0x0bfc
        MOVI48           R2, 4294967170   # 0x0c00
        C_SUB            R2, R5   # 0x0c06
        SETP_LT_NP       P0, R0, R13, R2   # 0x0c08
        ST_PRED_LOCAL    1, 200   # 0x0c0c
        MOV_P            R2, 0, R13, R0, R0   # 0x0c10
        SHL              R4, R10, R2, R0   # 0x0c14
        ADDI             R4, R4, -1   # 0x0c18
        FFMA_F0          R6, R14, R0, R3   # 0x0c1c
        LD_LOCAL         R14, 36   # 0x0c20
        MOVI48           R8, 8388607   # 0x0c24
        C_AND            R0, R8   # 0x0c2a
        OR               R8, R0, R9, R0   # 0x0c2c
        AND              R9, R8, R4, R0   # 0x0c30
        SHR              R4, R8, R2, R0   # 0x0c34
        ADDI             R2, R2, -1   # 0x0c38
        SHL              R2, R10, R2, R0   # 0x0c3c
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x0c40
        ST_PRED_LOCAL    1, 204   # 0x0c44
        SETP_EQ_NP       P2, R0, R9, R2   # 0x0c48
        SHLI             R2, R5, 23   # 0x0c4c
        C_OR             R0, R2   # 0x0c50
        ANDI             R2, R4, 1   # 0x0c52
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0c56
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x0c5a
        PAND             P0, 1, 0   # 0x0c5e
        MOVI             R2, 0   # 0x0c60
        SETP_LT_F_NP     P1, R0, R2, R6   # 0x0c64
        POR              P0, 1, 0   # 0x0c68
        PAND             P0, 2, 0   # 0x0c6a
        LD_PRED_LOCAL    2, 200   # 0x0c6c
        POR              P0, 1, 0   # 0x0c70
        ADDI_P           R4, 0, R4, 1   # 0x0c72
        LD_PRED_LOCAL    1, 200   # 0x0c76
        MOV_P            R4, 0, R12, R0, R0   # 0x0c7a
        C_ADD            R0, R3   # 0x0c7e
        MOVI48           R2, 4294967169   # 0x0c80
        SETP_LT_NP       P0, R0, R2, R5   # 0x0c86
        MOV_P            R4, 0, R0, R0, R0   # 0x0c8a
        LD_LOCAL         R0, 44   # 0x0c8e
        SHRI             R0, R0, 23   # 0x0c92
        LD_PRED_LOCAL    1, 32   # 0x0c96
        SEL              R2, 0, R13, R12, R0   # 0x0c9a
        SUB              R0, R2, R0, R0   # 0x0c9e
        SHRI             R2, R11, 23   # 0x0ca2
        ADD              R6, R2, R0, R0   # 0x0ca6
        MOVI48           R0, 4294967170   # 0x0caa
        C_SUB            R0, R6   # 0x0cb0
        SETP_LT_NP       P0, R0, R13, R0   # 0x0cb2
        ST_PRED_LOCAL    1, 32   # 0x0cb6
        MOV_P            R0, 0, R13, R0, R0   # 0x0cba
        LD_LOCAL         R2, 40   # 0x0cbe
        FFMA_F0          R2, R2, R11, R3   # 0x0cc2
        MOVI48           R8, 8388607   # 0x0cc6
        C_AND            R8, R11   # 0x0ccc
        ADDI             R9, R0, -1   # 0x0cce
        SHL              R9, R10, R9, R0   # 0x0cd2
        C_SHL            R10, R0   # 0x0cd6
        MOVI48           R11, 8388608   # 0x0cd8
        C_OR             R11, R8   # 0x0cde
        SHR              R0, R11, R0, R0   # 0x0ce0
        ADDI             R10, R10, -1   # 0x0ce4
        C_AND            R10, R11   # 0x0ce8
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x0cea
        ST_PRED_LOCAL    1, 200   # 0x0cee
        SETP_EQ_NP       P0, R0, R10, R9   # 0x0cf2
        ST_PRED_LOCAL    1, 204   # 0x0cf6
        SHLI             R9, R6, 23   # 0x0cfa
        C_OR             R8, R9   # 0x0cfe
        ANDI             R9, R0, 1   # 0x0d00
        SETP_NE_NPI      P0, R0, R9, 0   # 0x0d04
        MOVI             R9, 0   # 0x0d08
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x0d0c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0d10
        PAND             P0, 2, 0   # 0x0d14
        POR              P0, 1, 0   # 0x0d16
        LD_PRED_LOCAL    2, 200   # 0x0d18
        PAND             P0, 1, 0   # 0x0d1c
        ADD              R2, R8, R3, R0   # 0x0d1e
        LD_PRED_LOCAL    2, 196   # 0x0d22
        POR              P0, 1, 0   # 0x0d26
        ADDI_P           R0, 0, R0, 1   # 0x0d28
        LD_PRED_LOCAL    1, 32   # 0x0d2c
        MOV_P            R0, 0, R12, R0, R0   # 0x0d30
        MOVI48           R3, 4294967169   # 0x0d34
        SETP_LT_NP       P0, R0, R3, R6   # 0x0d3a
        MOV_P            R0, 0, R2, R0, R0   # 0x0d3e
        MOVI             R2, 127   # 0x0d42
        SETP_LT_NP       P0, R0, R2, R1   # 0x0d46
        SETP_LT_NP       P1, R0, R2, R5   # 0x0d4a
        SETP_LT_NP       P2, R0, R2, R6   # 0x0d4e
        MOVI48           R2, 2139095040   # 0x0d52
        MOV_P            R0, 2, R2, R0, R0   # 0x0d58
        MOV_P            R4, 1, R2, R0, R0   # 0x0d5c
        LD_LOCAL         R6, 72   # 0x0d60
        SETP_EQ_NP       P1, R0, R6, R2   # 0x0d64
        MOV_P            R4, 1, R12, R0, R0   # 0x0d68
        LD_LOCAL         R5, 80   # 0x0d6c
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0d70
        MOV_P            R0, 1, R12, R0, R0   # 0x0d74
        MOV_P            R7, 0, R2, R0, R0   # 0x0d78
        LD_LOCAL         R3, 76   # 0x0d7c
        SETP_EQ_NP       P0, R0, R3, R2   # 0x0d80
        MOV_P            R7, 0, R12, R0, R0   # 0x0d84
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0d88
        MOV_P            R7, 0, R2, R0, R0   # 0x0d8c
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0d90
        MOV_P            R0, 0, R2, R0, R0   # 0x0d94
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0d98
        MOV_P            R4, 0, R2, R0, R0   # 0x0d9c
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0da0
        SETP_LT_U_NP     P1, R0, R2, R3   # 0x0da4
        C_MOV            R1, R6   # 0x0da8
        SETP_LT_U_NP     P2, R0, R2, R1   # 0x0daa
        MOVI48           R3, 2147483648   # 0x0dae
        AND              R1, R14, R3, R0   # 0x0db4
        LD_LOCAL         R2, 24   # 0x0db8
        C_AND            R2, R3   # 0x0dbc
        LD_LOCAL         R5, 28   # 0x0dbe
        C_AND            R5, R3   # 0x0dc2
        OR               R3, R4, R5, R0   # 0x0dc4
        MOVI48           R4, 2147483647   # 0x0dc8
        MOV_P            R3, 2, R4, R0, R0   # 0x0dce
        ST_LOCAL         R3, 48   # 0x0dd2
        C_OR             R0, R2   # 0x0dd6
        C_OR             R1, R7   # 0x0dd8
        MOVI             R5, 0   # 0x0dda
        MOV_P            R1, 1, R4, R0, R0   # 0x0dde
        MOVI48           R2, 2147483647   # 0x0de2
        MOV_P            R0, 0, R2, R0, R0   # 0x0de8
        ST_LOCAL         R0, 52   # 0x0dec
        MOVI48           R0, 4294967295   # 0x0df0
        ST_LOCAL         R0, 44   # 0x0df6
        MOVI48           R0, 1900671690   # 0x0dfa
        ST_LOCAL         R0, 40   # 0x0e00
        MOVI             R11, 0   # 0x0e04
        MOVI             R7, 2   # 0x0e08
L0e0c:  LD_GLOBAL        R8, R7, 28   # 0x0e0c
        MULI             R10, R12, 24   # 0x0e10
        ADDI             R0, R10, 2816   # 0x0e14
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0e18
        LD_LOCAL         R2, 20   # 0x0e1c
        FSUB             R4, R0, R2, R0   # 0x0e20
        ADDI             R0, R10, 2828   # 0x0e24
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0e28
        FSUB             R0, R0, R2, R0   # 0x0e2c
        LD_LOCAL         R2, 52   # 0x0e30
        C_FMUL           R0, R2   # 0x0e34
        C_FMUL           R4, R2   # 0x0e36
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x0e38
        ST_PRED_LOCAL    1, 32   # 0x0e3c
        SEL              R2, 0, R0, R4, R0   # 0x0e40
        LD_LOCAL         R3, 40   # 0x0e44
        SETP_LT_F_NP     P0, R0, R2, R3   # 0x0e48
        SEL              R6, 0, R2, R3, R0   # 0x0e4c
        ADDI             R2, R10, 2820   # 0x0e50
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x0e54
        LD_LOCAL         R3, 16   # 0x0e58
        FSUB             R2, R2, R3, R0   # 0x0e5c
        ADDI             R9, R10, 2832   # 0x0e60
        LD_GLOBAL_IDX    R9, R8, R9, 0, 0   # 0x0e64
        FSUB             R9, R9, R3, R0   # 0x0e68
        C_FMUL           R9, R1   # 0x0e6c
        C_FMUL           R2, R1   # 0x0e6e
        SETP_LT_F_NP     P0, R0, R2, R9   # 0x0e70
        SEL              R13, 0, R9, R2, R0   # 0x0e74
        SETP_LT_F_NP     P2, R0, R13, R6   # 0x0e78
        MOV_P            R6, 2, R13, R0, R0   # 0x0e7c
        ADDI             R3, R10, 2836   # 0x0e80
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x0e84
        ADDI             R10, R10, 2824   # 0x0e88
        LD_GLOBAL_IDX    R8, R8, R10, 0, 0   # 0x0e8c
        LD_LOCAL         R10, 12   # 0x0e90
        FSUB             R8, R8, R10, R0   # 0x0e94
        FSUB             R3, R3, R10, R0   # 0x0e98
        LD_LOCAL         R10, 48   # 0x0e9c
        C_FMUL           R3, R10   # 0x0ea0
        C_FMUL           R8, R10   # 0x0ea2
        SETP_LT_F_NP     P2, R0, R8, R3   # 0x0ea4
        SEL              R10, 2, R3, R8, R0   # 0x0ea8
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x0eac
        MOV_P            R6, 1, R10, R0, R0   # 0x0eb0
        MOV_P            R9, 0, R2, R0, R0   # 0x0eb4
        LD_PRED_LOCAL    1, 32   # 0x0eb8
        MOV_P            R0, 0, R4, R0, R0   # 0x0ebc
        C_FMAX           R0, R5   # 0x0ec0
        SETP_LT_F_NP     P0, R0, R0, R9   # 0x0ec2
        MOV_P            R0, 0, R9, R0, R0   # 0x0ec6
        MOV_P            R3, 2, R8, R0, R0   # 0x0eca
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x0ece
        MOV_P            R0, 0, R3, R0, R0   # 0x0ed2
        SETP_LE_F_NP     P0, R0, R0, R6   # 0x0ed6
        LD_PRED_LOCAL    2, 192   # 0x0eda
        PXOR             P0, 0, 1   # 0x0ede
        LD_LOCAL         R0, 60   # 0x0ee0
        C_ADDI           R0, 1   # 0x0ee4
        ST_LOCAL         R0, 60   # 0x0ee6
        BRA_PRED         0, L11c4   # 0x0eea
        MOVI             R0, 32   # 0x0eee
        C_SUB            R0, R12   # 0x0ef2
        MOVI48           R4, 321332815   # 0x0ef4
        SHL              R2, R4, R0, R0   # 0x0efa
        MOVI48           R8, 642665631   # 0x0efe
        SHR              R3, R8, R12, R0   # 0x0f04
        C_OR             R2, R3   # 0x0f08
        ADDI             R6, R12, -32   # 0x0f0a
        SHR              R3, R4, R6, R0   # 0x0f0e
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0f12
        MOV_P            R3, 0, R2, R0, R0   # 0x0f16
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0f1a
        MOV_P            R3, 0, R8, R0, R0   # 0x0f1e
        LD_GLOBAL        R2, R7, 28   # 0x0f22
        SHLI             R8, R12, 3   # 0x0f26
        ADDI48           R4, R8, 4328   # 0x0f2a
        LD_GLOBAL_IDX    R9, R2, R4, 0, 0   # 0x0f30
        ANDI             R4, R3, 1   # 0x0f34
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f38
        BRA_PRED         0, L10fa   # 0x0f3c
        MOVI48           R3, 1826150832   # 0x0f40
        SHL              R0, R3, R0, R0   # 0x0f46
        MOVI48           R10, 3652301664   # 0x0f4a
        SHR              R2, R10, R12, R0   # 0x0f50
        C_OR             R0, R2   # 0x0f54
        SHR              R2, R3, R6, R0   # 0x0f56
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0f5a
        MOV_P            R2, 0, R0, R0, R0   # 0x0f5e
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0f62
        MOV_P            R2, 0, R10, R0, R0   # 0x0f66
        LD_GLOBAL        R0, R7, 28   # 0x0f6a
        ADDI48           R3, R8, 4332   # 0x0f6e
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x0f74
        C_ANDI           R2, 1   # 0x0f78
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0f7a
        BRA_PRED         4, L11bc   # 0x0f7e
        C_ADD            R0, R9   # 0x0f82
L0f84:  MULI             R2, R9, 40   # 0x0f84
        LD_GLOBAL        R3, R7, 28   # 0x0f88
        LD_GLOBAL_IDX    R6, R3, R2, 0, 4   # 0x0f8c
        LD_LOCAL         R8, 16   # 0x0f90
        FSUB             R8, R8, R6, R0   # 0x0f94
        LD_GLOBAL_IDX    R6, R3, R2, 0, 0   # 0x0f98
        LD_LOCAL         R10, 20   # 0x0f9c
        FSUB             R10, R10, R6, R0   # 0x0fa0
        LD_LOCAL         R6, 24   # 0x0fa4
        FMUL             R6, R6, R10, R0   # 0x0fa8
        FFMA_ACC_F0      R6, R8, R14   # 0x0fac
        LD_GLOBAL_IDX    R13, R3, R2, 0, 8   # 0x0fae
        LD_LOCAL         R14, 12   # 0x0fb2
        FSUB             R13, R14, R13, R0   # 0x0fb6
        LD_LOCAL         R14, 28   # 0x0fba
        FFMA_ACC_F0      R6, R13, R14   # 0x0fbe
        C_FMUL           R10, R10   # 0x0fc0
        FFMA_F0          R8, R8, R8, R10   # 0x0fc2
        FFMA_ACC_F0      R8, R13, R13   # 0x0fc6
        LD_GLOBAL_IDX    R2, R3, R2, 0, 12   # 0x0fc8
        FNEG_F0          R3, R2, R0, R0   # 0x0fcc
        FFMA_F0          R2, R2, R3, R8   # 0x0fd0
        FNEG_F0          R2, R2, R0, R0   # 0x0fd4
        FFMA_F0          R8, R6, R6, R2   # 0x0fd8
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x0fdc
        PXOR             P0, 0, 1   # 0x0fe0
        BRA_PRED         0, L10c4   # 0x0fe2
        MOVI48           R2, 8388608   # 0x0fe6
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x0fec
        MOVI             R2, 24   # 0x0ff0
        SEL              R2, 0, R2, R5, R0   # 0x0ff4
        MOVI48           R3, 1266679808   # 0x0ff8
        FMUL             R3, R8, R3, R0   # 0x0ffe
        SEL              R3, 0, R3, R8, R0   # 0x1002
        MOVI48           R5, 8388607   # 0x1006
        AND              R10, R3, R5, R0   # 0x100c
        SHRI             R3, R3, 23   # 0x1010
        SUB              R2, R3, R2, R0   # 0x1014
        ADDI             R2, R2, -127   # 0x1018
        ANDI             R3, R2, 1   # 0x101c
        SHLI             R3, R3, 23   # 0x1020
        C_OR             R3, R10   # 0x1024
        MOVI48           R5, 1065353216   # 0x1026
        C_ADD            R3, R5   # 0x102c
        RSQRT_F32        R10, R3, R0, R0   # 0x102e
        FMUL             R13, R3, R10, R0   # 0x1032
        MOVI48           R5, 1056964608   # 0x1036
        C_FMUL           R10, R5   # 0x103c
        FNEG_F0          R7, R13, R0, R0   # 0x103e
        FFMA_F0          R7, R7, R10, R5   # 0x1042
        FFMA_ACC_F0      R13, R13, R7   # 0x1046
        FNEG_F0          R5, R13, R0, R0   # 0x1048
        FFMA_ACC_F0      R3, R5, R13   # 0x104c
        FFMA_F0          R5, R10, R7, R10   # 0x104e
        FFMA_F0          R3, R3, R5, R13   # 0x1052
        ANDI             R2, R2, 1022   # 0x1056
        SHLI             R2, R2, 22   # 0x105a
        C_ADD            R2, R3   # 0x105e
        MOVI48           R13, 2139095040   # 0x1060
        SETP_EQ_NP       P0, R0, R8, R13   # 0x1066
        MOV_P            R2, 0, R8, R0, R0   # 0x106a
        MOVI48           R10, 2147483647   # 0x106e
        AND              R3, R8, R10, R0   # 0x1074
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1078
        MOV_P            R2, 0, R8, R0, R0   # 0x107c
        SETP_LT_NPI      P0, R0, R8, 0   # 0x1080
        SEL              R5, 0, R10, R2, R0   # 0x1084
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1088
        MOV_P            R2, 0, R5, R0, R0   # 0x108c
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x1090
        MOV_P            R2, 0, R10, R0, R0   # 0x1094
        FNEG_F0          R3, R6, R0, R0   # 0x1098
        FSUB             R5, R2, R6, R0   # 0x109c
        FSUB             R6, R3, R2, R0   # 0x10a0
        MOVI48           R3, 953267991   # 0x10a4
        SETP_LE_F_NP     P0, R0, R6, R3   # 0x10aa
        MOV_P            R6, 0, R5, R0, R0   # 0x10ae
        SETP_LT_F_NP     P0, R0, R3, R6   # 0x10b2
        PXOR             P0, 0, 1   # 0x10b6
        BRA_PRED         4, L10ca   # 0x10b8
        MOVI             R5, 0   # 0x10bc
        MOVI             R7, 2   # 0x10c0
L10c4:  LD_LOCAL         R14, 36   # 0x10c4
        C_BRA            L10ec   # 0x10c8
L10ca:  LD_LOCAL         R2, 40   # 0x10ca
        SETP_LT_F_NP     P0, R0, R6, R2   # 0x10ce
        PXOR             P0, 0, 1   # 0x10d2
        MOVI             R5, 0   # 0x10d4
        MOVI             R7, 2   # 0x10d8
        LD_LOCAL         R14, 36   # 0x10dc
        BRA_PRED         0, L10ec   # 0x10e0
        ST_LOCAL         R6, 40   # 0x10e4
        ST_LOCAL         R9, 44   # 0x10e8
L10ec:  C_ADDI           R9, 1   # 0x10ec
        SETP_LT_NP       P0, R0, R9, R0   # 0x10ee
        BRA_PRED         4, L11bc   # 0x10f2
        BRA              L0f84   # 0x10f6
L10fa:  LD_GLOBAL        R6, R7, 28   # 0x10fa
        MULI             R8, R9, 24   # 0x10fe
        ADDI             R0, R8, 2832   # 0x1102
        LD_GLOBAL_IDX    R0, R6, R0, 0, 0   # 0x1106
        ADDI             R2, R8, 2820   # 0x110a
        LD_GLOBAL_IDX    R2, R6, R2, 0, 0   # 0x110e
        C_FADD           R2, R0   # 0x1112
        ADDI             R0, R12, 1   # 0x1114
        MULI             R10, R0, 24   # 0x1118
        ADDI             R3, R10, 2832   # 0x111c
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1120
        ADDI             R5, R10, 2820   # 0x1124
        LD_GLOBAL_IDX    R5, R6, R5, 0, 0   # 0x1128
        C_FADD           R5, R3   # 0x112c
        ADDI             R3, R10, 2828   # 0x112e
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1132
        ADDI             R7, R10, 2816   # 0x1136
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x113a
        C_FADD           R7, R3   # 0x113e
        ADDI             R3, R8, 2828   # 0x1140
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1144
        ADDI             R12, R8, 2816   # 0x1148
        LD_GLOBAL_IDX    R12, R6, R12, 0, 0   # 0x114c
        C_FADD           R12, R3   # 0x1150
        LD_LOCAL         R3, 24   # 0x1152
        C_FMUL           R12, R3   # 0x1156
        C_FMUL           R7, R3   # 0x1158
        FFMA_F0          R3, R14, R5, R7   # 0x115a
        FFMA_F0          R2, R14, R2, R12   # 0x115e
        ADDI             R5, R8, 2836   # 0x1162
        LD_GLOBAL_IDX    R5, R6, R5, 0, 0   # 0x1166
        ADDI             R7, R8, 2824   # 0x116a
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x116e
        C_FADD           R7, R5   # 0x1172
        LD_LOCAL         R12, 28   # 0x1174
        FFMA_F0          R8, R12, R7, R2   # 0x1178
        ADDI             R2, R10, 2836   # 0x117c
        LD_GLOBAL_IDX    R2, R6, R2, 0, 0   # 0x1180
        ADDI             R5, R10, 2824   # 0x1184
        LD_GLOBAL_IDX    R5, R6, R5, 0, 0   # 0x1188
        C_FADD           R5, R2   # 0x118c
        FFMA_F0          R6, R12, R5, R3   # 0x118e
        MOVI             R2, 23   # 0x1192
        SETP_LT_NP       P0, R0, R2, R11   # 0x1196
        SETP_LT_F_NP     P1, R0, R8, R6   # 0x119a
        SEL              R12, 1, R9, R0, R0   # 0x119e
        BRA_PRED         0, L11b4   # 0x11a2
        SETP_LT_F_NP     P0, R0, R8, R6   # 0x11a6
        MOV_P            R9, 0, R0, R0, R0   # 0x11aa
        ST_GLOBAL_IDX    R9, R15, R11, 1, 0   # 0x11ae
        C_ADDI           R11, 1   # 0x11b2
L11b4:  MOVI             R5, 0   # 0x11b4
        MOVI             R7, 2   # 0x11b8
L11bc:  SETP_NE_NPI      P0, R0, R4, 0   # 0x11bc
        BRA_PRED         0, L0e0c   # 0x11c0
L11c4:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x11c4
        BRA_PRED         0, L11d8   # 0x11c8
        ADDI             R11, R11, -1   # 0x11cc
        LD_GLOBAL_IDX    R12, R15, R11, 1, 0   # 0x11d0
        BRA              L0e0c   # 0x11d4
L11d8:  LD_LOCAL         R0, 24   # 0x11d8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x11dc
        LD_PRED_LOCAL    2, 192   # 0x11e0
        PXOR             P0, 0, 1   # 0x11e4
        BRA_PRED         0, L142a   # 0x11e6
        MOVI48           R0, 3212836864   # 0x11ea
        LD_LOCAL         R1, 20   # 0x11f0
        FSUB             R12, R0, R1, R0   # 0x11f4
        MOVI48           R0, 8388608   # 0x11f8
        LD_LOCAL         R14, 80   # 0x11fe
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1202
        ST_PRED_LOCAL    1, 32   # 0x1206
        MOVI48           R8, 8388608   # 0x120a
        LD_LOCAL         R0, 124   # 0x1210
        SEL              R1, 0, R0, R14, R0   # 0x1214
        MOVI48           R0, 8388607   # 0x1218
        C_AND            R0, R1   # 0x121e
        MOVI48           R10, 8388607   # 0x1220
        MOVI48           R13, 1065353216   # 0x1226
        OR               R2, R0, R13, R0   # 0x122c
        RCP_F32          R0, R2, R0, R0   # 0x1230
        FNEG_F0          R5, R2, R0, R0   # 0x1234
        FFMA_F0          R3, R5, R0, R13   # 0x1238
        FFMA_ACC_F0      R0, R0, R3   # 0x123c
        FABS_F0          R3, R12, R0, R0   # 0x123e
        MOVI48           R4, 1266679808   # 0x1242
        C_FMUL           R3, R4   # 0x1248
        FFMA_F0          R6, R5, R0, R13   # 0x124a
        FFMA_F0          R7, R0, R6, R0   # 0x124e
        MOVI48           R0, 2147483647   # 0x1252
        C_AND            R0, R12   # 0x1258
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x125a
        SEL              R9, 2, R3, R0, R0   # 0x125e
        AND              R3, R9, R10, R0   # 0x1262
        OR               R6, R3, R13, R0   # 0x1266
        FMUL             R3, R6, R7, R0   # 0x126a
        FFMA_F0          R8, R5, R3, R6   # 0x126e
        FFMA_ACC_F0      R3, R8, R7   # 0x1272
        ADDI             R7, R3, -1   # 0x1274
        FSUB             R8, R3, R7, R0   # 0x1278
        MOVI48           R4, 1056964608   # 0x127c
        C_FMUL           R8, R4   # 0x1282
        FFMA_F0          R10, R5, R3, R6   # 0x1284
        FFMA_F0          R2, R2, R8, R10   # 0x1288
        ANDI             R8, R3, 1   # 0x128c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x1290
        SEL              R8, 0, R7, R3, R0   # 0x1294
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x1298
        SEL              R8, 1, R8, R3, R0   # 0x129c
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x12a0
        MOV_P            R8, 1, R7, R0, R0   # 0x12a4
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x12a8
        SEL              R2, 1, R8, R3, R0   # 0x12ac
        ADDI             R7, R3, 1   # 0x12b0
        FSUB             R3, R7, R3, R0   # 0x12b4
        C_FMUL           R3, R4   # 0x12b8
        SEL              R8, 0, R7, R2, R0   # 0x12ba
        FFMA_F0          R3, R5, R3, R10   # 0x12be
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x12c2
        SEL              R8, 0, R8, R2, R0   # 0x12c6
        MOVI             R11, 0   # 0x12ca
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x12ce
        MOV_P            R8, 0, R7, R0, R0   # 0x12d2
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x12d6
        MOV_P            R2, 0, R8, R0, R0   # 0x12da
        SHRI             R3, R1, 23   # 0x12de
        MOVI             R1, 0   # 0x12e2
        MOVI             R4, 24   # 0x12e6
        LD_PRED_LOCAL    1, 32   # 0x12ea
        SEL              R7, 0, R4, R1, R0   # 0x12ee
        SUB              R3, R7, R3, R0   # 0x12f2
        SHRI             R7, R9, 23   # 0x12f6
        SEL              R8, 2, R4, R1, R0   # 0x12fa
        C_SUB            R7, R8   # 0x12fe
        C_ADD            R3, R7   # 0x1300
        SHRI             R7, R2, 23   # 0x1302
        C_ADD            R3, R7   # 0x1306
        MOVI             R9, 1   # 0x1308
        SUB              R7, R9, R3, R0   # 0x130c
        SETP_LT_NP       P0, R0, R4, R7   # 0x1310
        ST_PRED_LOCAL    1, 32   # 0x1314
        MOV_P            R7, 0, R4, R0, R0   # 0x1318
        FFMA_ACC_F0      R6, R5, R2   # 0x131c
        MOVI48           R4, 8388607   # 0x131e
        C_AND            R2, R4   # 0x1324
        ADDI             R5, R7, -1   # 0x1326
        SHL              R5, R9, R5, R0   # 0x132a
        SHL              R8, R9, R7, R0   # 0x132e
        ADDI             R8, R8, -1   # 0x1332
        MOVI48           R4, 8388608   # 0x1336
        OR               R9, R2, R4, R0   # 0x133c
        C_AND            R8, R9   # 0x1340
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x1342
        ST_PRED_LOCAL    1, 200   # 0x1346
        SETP_EQ_NP       P0, R0, R8, R5   # 0x134a
        ST_PRED_LOCAL    1, 204   # 0x134e
        SHR              R5, R9, R7, R0   # 0x1352
        ANDI             R7, R5, 1   # 0x1356
        SETP_NE_NPI      P0, R0, R7, 0   # 0x135a
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x135e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1362
        PAND             P0, 2, 0   # 0x1366
        POR              P0, 1, 0   # 0x1368
        LD_PRED_LOCAL    2, 200   # 0x136a
        PAND             P0, 1, 0   # 0x136e
        ADDI             R3, R3, -127   # 0x1370
        SHLI             R6, R3, 23   # 0x1374
        C_OR             R2, R6   # 0x1378
        LD_PRED_LOCAL    2, 196   # 0x137a
        POR              P0, 1, 0   # 0x137e
        C_ADD            R2, R13   # 0x1380
        ADDI_P           R5, 0, R5, 1   # 0x1382
        LD_PRED_LOCAL    1, 32   # 0x1386
        MOV_P            R5, 0, R1, R0, R0   # 0x138a
        MOVI48           R4, 4294967169   # 0x138e
        SETP_LT_NP       P0, R0, R4, R3   # 0x1394
        MOV_P            R5, 0, R2, R0, R0   # 0x1398
        LD_LOCAL         R2, 24   # 0x139c
        C_XOR            R2, R12   # 0x13a0
        MOVI48           R4, 2147483648   # 0x13a2
        C_AND            R2, R4   # 0x13a8
        MOVI             R4, 127   # 0x13aa
        SETP_LT_NP       P0, R0, R4, R3   # 0x13ae
        MOVI48           R6, 2139095040   # 0x13b2
        MOV_P            R5, 0, R6, R0, R0   # 0x13b8
        SETP_EQ_NP       P0, R0, R14, R6   # 0x13bc
        MOV_P            R5, 0, R1, R0, R0   # 0x13c0
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x13c4
        MOV_P            R5, 1, R1, R0, R0   # 0x13c8
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x13cc
        MOV_P            R5, 1, R6, R0, R0   # 0x13d0
        SETP_EQ_NP       P1, R0, R0, R6   # 0x13d4
        MOV_P            R5, 1, R6, R0, R0   # 0x13d8
        OR               R4, R5, R2, R0   # 0x13dc
        MOVI48           R2, 2147483647   # 0x13e0
        SEL              R2, 0, R2, R4, R0   # 0x13e6
        MOV_P            R4, 1, R2, R0, R0   # 0x13ea
        OR               R2, R0, R14, R0   # 0x13ee
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x13f2
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x13f6
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x13fa
        MOVI48           R0, 2147483647   # 0x13fe
        MOV_P            R4, 2, R0, R0, R0   # 0x1404
        MOV_P            R4, 1, R0, R0, R0   # 0x1408
        MOV_P            R4, 0, R0, R0, R0   # 0x140c
        MOVI48           R2, 4294967295   # 0x1410
        LD_LOCAL         R0, 40   # 0x1416
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x141a
        LD_PRED_LOCAL    2, 192   # 0x141e
        BRA_PRED         0, L165e   # 0x1422
        BRA              L1664   # 0x1426
L142a:  MOVI48           R0, 8388608   # 0x142a
        LD_LOCAL         R14, 80   # 0x1430
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1434
        ST_PRED_LOCAL    1, 32   # 0x1438
        MOVI48           R8, 8388608   # 0x143c
        LD_LOCAL         R0, 124   # 0x1442
        SEL              R1, 0, R0, R14, R0   # 0x1446
        MOVI48           R0, 8388607   # 0x144a
        C_AND            R0, R1   # 0x1450
        MOVI48           R10, 8388607   # 0x1452
        MOVI48           R13, 1065353216   # 0x1458
        OR               R2, R0, R13, R0   # 0x145e
        RCP_F32          R0, R2, R0, R0   # 0x1462
        FNEG_F0          R5, R2, R0, R0   # 0x1466
        FFMA_F0          R3, R5, R0, R13   # 0x146a
        FFMA_ACC_F0      R0, R0, R3   # 0x146e
        LD_LOCAL         R3, 20   # 0x1470
        FSUB             R12, R13, R3, R0   # 0x1474
        FABS_F0          R3, R12, R0, R0   # 0x1478
        MOVI48           R4, 1266679808   # 0x147c
        C_FMUL           R3, R4   # 0x1482
        FFMA_F0          R6, R5, R0, R13   # 0x1484
        FFMA_F0          R7, R0, R6, R0   # 0x1488
        MOVI48           R0, 2147483647   # 0x148c
        C_AND            R0, R12   # 0x1492
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x1494
        SEL              R9, 2, R3, R0, R0   # 0x1498
        AND              R3, R9, R10, R0   # 0x149c
        OR               R6, R3, R13, R0   # 0x14a0
        FMUL             R3, R6, R7, R0   # 0x14a4
        FFMA_F0          R8, R5, R3, R6   # 0x14a8
        FFMA_ACC_F0      R3, R8, R7   # 0x14ac
        ADDI             R7, R3, -1   # 0x14ae
        FSUB             R8, R3, R7, R0   # 0x14b2
        MOVI48           R4, 1056964608   # 0x14b6
        C_FMUL           R8, R4   # 0x14bc
        FFMA_F0          R10, R5, R3, R6   # 0x14be
        FFMA_F0          R2, R2, R8, R10   # 0x14c2
        ANDI             R8, R3, 1   # 0x14c6
        SETP_NE_NPI      P0, R0, R8, 0   # 0x14ca
        SEL              R8, 0, R7, R3, R0   # 0x14ce
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x14d2
        SEL              R8, 1, R8, R3, R0   # 0x14d6
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x14da
        MOV_P            R8, 1, R7, R0, R0   # 0x14de
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x14e2
        SEL              R2, 1, R8, R3, R0   # 0x14e6
        ADDI             R7, R3, 1   # 0x14ea
        FSUB             R3, R7, R3, R0   # 0x14ee
        C_FMUL           R3, R4   # 0x14f2
        SEL              R8, 0, R7, R2, R0   # 0x14f4
        FFMA_F0          R3, R5, R3, R10   # 0x14f8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x14fc
        SEL              R8, 0, R8, R2, R0   # 0x1500
        MOVI             R11, 0   # 0x1504
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1508
        MOV_P            R8, 0, R7, R0, R0   # 0x150c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1510
        MOV_P            R2, 0, R8, R0, R0   # 0x1514
        SHRI             R1, R1, 23   # 0x1518
        MOVI             R4, 24   # 0x151c
        LD_PRED_LOCAL    1, 32   # 0x1520
        SEL              R3, 0, R4, R11, R0   # 0x1524
        SUB              R1, R3, R1, R0   # 0x1528
        SHRI             R3, R9, 23   # 0x152c
        SEL              R7, 2, R4, R11, R0   # 0x1530
        C_SUB            R3, R7   # 0x1534
        C_ADD            R1, R3   # 0x1536
        SHRI             R3, R2, 23   # 0x1538
        C_ADD            R3, R1   # 0x153c
        MOVI             R1, 1   # 0x153e
        SUB              R7, R1, R3, R0   # 0x1542
        SETP_LT_NP       P0, R0, R4, R7   # 0x1546
        ST_PRED_LOCAL    1, 32   # 0x154a
        MOV_P            R7, 0, R4, R0, R0   # 0x154e
        FFMA_ACC_F0      R6, R5, R2   # 0x1552
        MOVI48           R4, 8388607   # 0x1554
        C_AND            R2, R4   # 0x155a
        ADDI             R5, R7, -1   # 0x155c
        SHL              R5, R1, R5, R0   # 0x1560
        SHL              R8, R1, R7, R0   # 0x1564
        ADDI             R8, R8, -1   # 0x1568
        MOVI48           R4, 8388608   # 0x156c
        OR               R9, R2, R4, R0   # 0x1572
        C_AND            R8, R9   # 0x1576
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x1578
        ST_PRED_LOCAL    1, 200   # 0x157c
        SETP_EQ_NP       P0, R0, R8, R5   # 0x1580
        ST_PRED_LOCAL    1, 204   # 0x1584
        SHR              R5, R9, R7, R0   # 0x1588
        ANDI             R7, R5, 1   # 0x158c
        SETP_NE_NPI      P0, R0, R7, 0   # 0x1590
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x1594
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1598
        PAND             P0, 2, 0   # 0x159c
        POR              P0, 1, 0   # 0x159e
        LD_PRED_LOCAL    2, 200   # 0x15a0
        PAND             P0, 1, 0   # 0x15a4
        ADDI             R3, R3, -127   # 0x15a6
        SHLI             R6, R3, 23   # 0x15aa
        C_OR             R2, R6   # 0x15ae
        LD_PRED_LOCAL    2, 196   # 0x15b0
        POR              P0, 1, 0   # 0x15b4
        C_ADD            R2, R13   # 0x15b6
        ADDI_P           R5, 0, R5, 1   # 0x15b8
        LD_PRED_LOCAL    1, 32   # 0x15bc
        MOV_P            R5, 0, R11, R0, R0   # 0x15c0
        MOVI48           R4, 4294967169   # 0x15c4
        SETP_LT_NP       P0, R0, R4, R3   # 0x15ca
        MOV_P            R5, 0, R2, R0, R0   # 0x15ce
        MOVI             R2, 127   # 0x15d2
        SETP_LT_NP       P0, R0, R2, R3   # 0x15d6
        MOVI48           R6, 2139095040   # 0x15da
        MOV_P            R5, 0, R6, R0, R0   # 0x15e0
        SETP_EQ_NP       P0, R0, R14, R6   # 0x15e4
        MOV_P            R5, 0, R11, R0, R0   # 0x15e8
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x15ec
        MOV_P            R5, 1, R11, R0, R0   # 0x15f0
        LD_LOCAL         R2, 24   # 0x15f4
        C_XOR            R2, R12   # 0x15f8
        MOVI48           R3, 2147483648   # 0x15fa
        C_AND            R2, R3   # 0x1600
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1602
        MOV_P            R5, 1, R6, R0, R0   # 0x1606
        SETP_EQ_NP       P1, R0, R0, R6   # 0x160a
        MOV_P            R5, 1, R6, R0, R0   # 0x160e
        OR               R4, R5, R2, R0   # 0x1612
        MOVI48           R2, 2147483647   # 0x1616
        SEL              R2, 0, R2, R4, R0   # 0x161c
        MOV_P            R4, 1, R2, R0, R0   # 0x1620
        OR               R2, R0, R14, R0   # 0x1624
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x1628
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x162c
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1630
        MOVI48           R0, 2147483647   # 0x1634
        MOV_P            R4, 2, R0, R0, R0   # 0x163a
        MOV_P            R4, 1, R0, R0, R0   # 0x163e
        MOV_P            R4, 0, R0, R0, R0   # 0x1642
        LD_LOCAL         R0, 40   # 0x1646
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x164a
        LD_PRED_LOCAL    2, 192   # 0x164e
        PXOR             P0, 0, 1   # 0x1652
        MOVI48           R2, 4294967295   # 0x1654
        BRA_PRED         0, L1664   # 0x165a
L165e:  ST_LOCAL         R4, 40   # 0x165e
        C_MOV            R2, R1   # 0x1662
L1664:  ST_LOCAL         R2, 48   # 0x1664
        LD_LOCAL         R0, 36   # 0x1668
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x166c
        PXOR             P0, 0, 1   # 0x1670
        BRA_PRED         0, L18b0   # 0x1672
        MOVI48           R0, 3212836864   # 0x1676
        LD_LOCAL         R1, 16   # 0x167c
        FSUB             R12, R0, R1, R0   # 0x1680
        MOVI48           R0, 8388608   # 0x1684
        LD_LOCAL         R14, 76   # 0x168a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x168e
        ST_PRED_LOCAL    1, 32   # 0x1692
        MOVI48           R8, 8388608   # 0x1696
        LD_LOCAL         R0, 120   # 0x169c
        SEL              R5, 0, R0, R14, R0   # 0x16a0
        MOVI48           R0, 8388607   # 0x16a4
        AND              R1, R5, R0, R0   # 0x16aa
        MOVI48           R10, 8388607   # 0x16ae
        OR               R2, R1, R13, R0   # 0x16b4
        RCP_F32          R1, R2, R0, R0   # 0x16b8
        FNEG_F0          R4, R2, R0, R0   # 0x16bc
        FFMA_F0          R3, R4, R1, R13   # 0x16c0
        FFMA_ACC_F0      R1, R1, R3   # 0x16c4
        FABS_F0          R3, R12, R0, R0   # 0x16c6
        MOVI48           R0, 1266679808   # 0x16ca
        C_FMUL           R3, R0   # 0x16d0
        FFMA_F0          R6, R4, R1, R13   # 0x16d2
        FFMA_F0          R7, R1, R6, R1   # 0x16d6
        MOVI48           R0, 2147483647   # 0x16da
        AND              R1, R12, R0, R0   # 0x16e0
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x16e4
        SEL              R9, 2, R3, R1, R0   # 0x16e8
        AND              R3, R9, R10, R0   # 0x16ec
        OR               R6, R3, R13, R0   # 0x16f0
        FMUL             R3, R6, R7, R0   # 0x16f4
        FFMA_F0          R8, R4, R3, R6   # 0x16f8
        FFMA_ACC_F0      R3, R8, R7   # 0x16fc
        ADDI             R7, R3, -1   # 0x16fe
        FSUB             R8, R3, R7, R0   # 0x1702
        MOVI48           R0, 1056964608   # 0x1706
        C_FMUL           R8, R0   # 0x170c
        FFMA_F0          R10, R4, R3, R6   # 0x170e
        FFMA_F0          R2, R2, R8, R10   # 0x1712
        ANDI             R8, R3, 1   # 0x1716
        SETP_NE_NPI      P0, R0, R8, 0   # 0x171a
        SEL              R8, 0, R7, R3, R0   # 0x171e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x1722
        SEL              R8, 1, R8, R3, R0   # 0x1726
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x172a
        MOV_P            R8, 1, R7, R0, R0   # 0x172e
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1732
        SEL              R2, 1, R8, R3, R0   # 0x1736
        ADDI             R7, R3, 1   # 0x173a
        FSUB             R3, R7, R3, R0   # 0x173e
        C_FMUL           R3, R0   # 0x1742
        SEL              R8, 0, R7, R2, R0   # 0x1744
        FFMA_F0          R3, R4, R3, R10   # 0x1748
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x174c
        SEL              R8, 0, R8, R2, R0   # 0x1750
        MOVI             R11, 0   # 0x1754
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1758
        MOV_P            R8, 0, R7, R0, R0   # 0x175c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1760
        MOV_P            R2, 0, R8, R0, R0   # 0x1764
        SHRI             R3, R5, 23   # 0x1768
        MOVI             R0, 24   # 0x176c
        LD_PRED_LOCAL    1, 32   # 0x1770
        SEL              R5, 0, R0, R11, R0   # 0x1774
        SUB              R3, R5, R3, R0   # 0x1778
        SHRI             R5, R9, 23   # 0x177c
        SEL              R7, 2, R0, R11, R0   # 0x1780
        C_SUB            R5, R7   # 0x1784
        C_ADD            R3, R5   # 0x1786
        SHRI             R5, R2, 23   # 0x1788
        C_ADD            R3, R5   # 0x178c
        MOVI             R8, 1   # 0x178e
        SUB              R5, R8, R3, R0   # 0x1792
        SETP_LT_NP       P0, R0, R0, R5   # 0x1796
        ST_PRED_LOCAL    1, 32   # 0x179a
        MOV_P            R5, 0, R0, R0, R0   # 0x179e
        FFMA_ACC_F0      R6, R4, R2   # 0x17a2
        MOVI48           R0, 8388607   # 0x17a4
        C_AND            R2, R0   # 0x17aa
        ADDI             R4, R5, -1   # 0x17ac
        SHL              R4, R8, R4, R0   # 0x17b0
        SHL              R7, R8, R5, R0   # 0x17b4
        ADDI             R7, R7, -1   # 0x17b8
        MOVI48           R0, 8388608   # 0x17bc
        OR               R8, R2, R0, R0   # 0x17c2
        C_AND            R7, R8   # 0x17c6
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x17c8
        ST_PRED_LOCAL    1, 200   # 0x17cc
        SETP_EQ_NP       P0, R0, R7, R4   # 0x17d0
        ST_PRED_LOCAL    1, 204   # 0x17d4
        MOVI             R7, 0   # 0x17d8
        SHR              R4, R8, R5, R0   # 0x17dc
        ANDI             R5, R4, 1   # 0x17e0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x17e4
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x17e8
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x17ec
        PAND             P0, 2, 0   # 0x17f0
        POR              P0, 1, 0   # 0x17f2
        LD_PRED_LOCAL    2, 200   # 0x17f4
        PAND             P0, 1, 0   # 0x17f8
        ADDI             R3, R3, -127   # 0x17fa
        SHLI             R5, R3, 23   # 0x17fe
        C_OR             R2, R5   # 0x1802
        LD_PRED_LOCAL    2, 196   # 0x1804
        POR              P0, 1, 0   # 0x1808
        C_ADD            R2, R13   # 0x180a
        ADDI_P           R4, 0, R4, 1   # 0x180c
        LD_PRED_LOCAL    1, 32   # 0x1810
        MOV_P            R4, 0, R7, R0, R0   # 0x1814
        MOVI48           R0, 4294967169   # 0x1818
        SETP_LT_NP       P0, R0, R0, R3   # 0x181e
        MOV_P            R4, 0, R2, R0, R0   # 0x1822
        MOVI             R0, 127   # 0x1826
        SETP_LT_NP       P0, R0, R0, R3   # 0x182a
        MOVI48           R3, 2139095040   # 0x182e
        MOV_P            R4, 0, R3, R0, R0   # 0x1834
        SETP_EQ_NP       P0, R0, R14, R3   # 0x1838
        MOV_P            R4, 0, R7, R0, R0   # 0x183c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1840
        MOV_P            R4, 1, R7, R0, R0   # 0x1844
        LD_LOCAL         R0, 36   # 0x1848
        C_XOR            R0, R12   # 0x184c
        MOVI48           R2, 2147483648   # 0x184e
        C_AND            R0, R2   # 0x1854
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1856
        MOV_P            R4, 1, R3, R0, R0   # 0x185a
        SETP_EQ_NP       P1, R0, R1, R3   # 0x185e
        MOV_P            R4, 1, R3, R0, R0   # 0x1862
        C_OR             R4, R0   # 0x1866
        MOVI48           R0, 2147483647   # 0x1868
        SEL              R0, 0, R0, R4, R0   # 0x186e
        MOV_P            R4, 1, R0, R0, R0   # 0x1872
        OR               R0, R1, R14, R0   # 0x1876
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x187a
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x187e
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x1882
        MOVI48           R0, 2147483647   # 0x1886
        MOV_P            R4, 2, R0, R0, R0   # 0x188c
        MOV_P            R4, 1, R0, R0, R0   # 0x1890
        MOV_P            R4, 0, R0, R0, R0   # 0x1894
        MOVI             R0, 2   # 0x1898
        LD_LOCAL         R1, 40   # 0x189c
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x18a0
        LD_PRED_LOCAL    2, 192   # 0x18a4
        BRA_PRED         0, L1ade   # 0x18a8
        BRA              L1ae6   # 0x18ac
L18b0:  MOVI48           R0, 8388608   # 0x18b0
        LD_LOCAL         R14, 76   # 0x18b6
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x18ba
        ST_PRED_LOCAL    1, 32   # 0x18be
        MOVI48           R8, 8388608   # 0x18c2
        LD_LOCAL         R0, 120   # 0x18c8
        SEL              R5, 0, R0, R14, R0   # 0x18cc
        MOVI48           R0, 8388607   # 0x18d0
        C_AND            R0, R5   # 0x18d6
        MOVI48           R10, 8388607   # 0x18d8
        OR               R2, R0, R13, R0   # 0x18de
        RCP_F32          R0, R2, R0, R0   # 0x18e2
        FNEG_F0          R4, R2, R0, R0   # 0x18e6
        FFMA_F0          R1, R4, R0, R13   # 0x18ea
        FFMA_ACC_F0      R0, R0, R1   # 0x18ee
        LD_LOCAL         R1, 16   # 0x18f0
        FSUB             R12, R13, R1, R0   # 0x18f4
        FABS_F0          R3, R12, R0, R0   # 0x18f8
        MOVI48           R1, 1266679808   # 0x18fc
        C_FMUL           R3, R1   # 0x1902
        FFMA_F0          R6, R4, R0, R13   # 0x1904
        FFMA_F0          R7, R0, R6, R0   # 0x1908
        MOVI48           R0, 2147483647   # 0x190c
        C_AND            R0, R12   # 0x1912
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x1914
        SEL              R9, 2, R3, R0, R0   # 0x1918
        AND              R3, R9, R10, R0   # 0x191c
        OR               R6, R3, R13, R0   # 0x1920
        FMUL             R3, R6, R7, R0   # 0x1924
        FFMA_F0          R8, R4, R3, R6   # 0x1928
        FFMA_ACC_F0      R3, R8, R7   # 0x192c
        ADDI             R7, R3, -1   # 0x192e
        FSUB             R8, R3, R7, R0   # 0x1932
        MOVI48           R1, 1056964608   # 0x1936
        C_FMUL           R8, R1   # 0x193c
        FFMA_F0          R10, R4, R3, R6   # 0x193e
        FFMA_F0          R2, R2, R8, R10   # 0x1942
        ANDI             R8, R3, 1   # 0x1946
        SETP_NE_NPI      P0, R0, R8, 0   # 0x194a
        SEL              R8, 0, R7, R3, R0   # 0x194e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x1952
        SEL              R8, 1, R8, R3, R0   # 0x1956
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x195a
        MOV_P            R8, 1, R7, R0, R0   # 0x195e
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1962
        SEL              R2, 1, R8, R3, R0   # 0x1966
        ADDI             R7, R3, 1   # 0x196a
        FSUB             R3, R7, R3, R0   # 0x196e
        C_FMUL           R3, R1   # 0x1972
        SEL              R8, 0, R7, R2, R0   # 0x1974
        FFMA_F0          R3, R4, R3, R10   # 0x1978
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x197c
        SEL              R8, 0, R8, R2, R0   # 0x1980
        MOVI             R11, 0   # 0x1984
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1988
        MOV_P            R8, 0, R7, R0, R0   # 0x198c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1990
        MOV_P            R2, 0, R8, R0, R0   # 0x1994
        SHRI             R3, R5, 23   # 0x1998
        MOVI             R1, 24   # 0x199c
        LD_PRED_LOCAL    1, 32   # 0x19a0
        SEL              R5, 0, R1, R11, R0   # 0x19a4
        SUB              R3, R5, R3, R0   # 0x19a8
        SHRI             R5, R9, 23   # 0x19ac
        SEL              R7, 2, R1, R11, R0   # 0x19b0
        C_SUB            R5, R7   # 0x19b4
        C_ADD            R3, R5   # 0x19b6
        SHRI             R5, R2, 23   # 0x19b8
        C_ADD            R3, R5   # 0x19bc
        MOVI             R8, 1   # 0x19be
        SUB              R5, R8, R3, R0   # 0x19c2
        SETP_LT_NP       P0, R0, R1, R5   # 0x19c6
        ST_PRED_LOCAL    1, 32   # 0x19ca
        MOV_P            R5, 0, R1, R0, R0   # 0x19ce
        FFMA_ACC_F0      R6, R4, R2   # 0x19d2
        MOVI48           R1, 8388607   # 0x19d4
        C_AND            R2, R1   # 0x19da
        ADDI             R4, R5, -1   # 0x19dc
        SHL              R4, R8, R4, R0   # 0x19e0
        SHL              R7, R8, R5, R0   # 0x19e4
        ADDI             R7, R7, -1   # 0x19e8
        MOVI48           R1, 8388608   # 0x19ec
        OR               R8, R2, R1, R0   # 0x19f2
        C_AND            R7, R8   # 0x19f6
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x19f8
        ST_PRED_LOCAL    1, 200   # 0x19fc
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1a00
        ST_PRED_LOCAL    1, 204   # 0x1a04
        MOVI             R7, 0   # 0x1a08
        SHR              R4, R8, R5, R0   # 0x1a0c
        ANDI             R5, R4, 1   # 0x1a10
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1a14
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x1a18
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1a1c
        PAND             P0, 2, 0   # 0x1a20
        POR              P0, 1, 0   # 0x1a22
        LD_PRED_LOCAL    2, 200   # 0x1a24
        PAND             P0, 1, 0   # 0x1a28
        ADDI             R3, R3, -127   # 0x1a2a
        SHLI             R5, R3, 23   # 0x1a2e
        C_OR             R2, R5   # 0x1a32
        LD_PRED_LOCAL    2, 196   # 0x1a34
        POR              P0, 1, 0   # 0x1a38
        C_ADD            R2, R13   # 0x1a3a
        ADDI_P           R4, 0, R4, 1   # 0x1a3c
        LD_PRED_LOCAL    1, 32   # 0x1a40
        MOV_P            R4, 0, R7, R0, R0   # 0x1a44
        MOVI48           R1, 4294967169   # 0x1a48
        SETP_LT_NP       P0, R0, R1, R3   # 0x1a4e
        MOV_P            R4, 0, R2, R0, R0   # 0x1a52
        MOVI             R1, 127   # 0x1a56
        SETP_LT_NP       P0, R0, R1, R3   # 0x1a5a
        MOVI48           R3, 2139095040   # 0x1a5e
        MOV_P            R4, 0, R3, R0, R0   # 0x1a64
        SETP_EQ_NP       P0, R0, R14, R3   # 0x1a68
        MOV_P            R4, 0, R7, R0, R0   # 0x1a6c
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1a70
        MOV_P            R4, 1, R7, R0, R0   # 0x1a74
        LD_LOCAL         R1, 36   # 0x1a78
        C_XOR            R1, R12   # 0x1a7c
        MOVI48           R2, 2147483648   # 0x1a7e
        C_AND            R1, R2   # 0x1a84
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1a86
        MOV_P            R4, 1, R3, R0, R0   # 0x1a8a
        SETP_EQ_NP       P1, R0, R0, R3   # 0x1a8e
        MOV_P            R4, 1, R3, R0, R0   # 0x1a92
        C_OR             R4, R1   # 0x1a96
        MOVI48           R1, 2147483647   # 0x1a98
        SEL              R1, 0, R1, R4, R0   # 0x1a9e
        MOV_P            R4, 1, R1, R0, R0   # 0x1aa2
        OR               R1, R0, R14, R0   # 0x1aa6
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x1aaa
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x1aae
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1ab2
        MOVI48           R0, 2147483647   # 0x1ab6
        MOV_P            R4, 2, R0, R0, R0   # 0x1abc
        MOV_P            R4, 1, R0, R0, R0   # 0x1ac0
        MOV_P            R4, 0, R0, R0, R0   # 0x1ac4
        LD_LOCAL         R0, 40   # 0x1ac8
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x1acc
        LD_PRED_LOCAL    2, 192   # 0x1ad0
        PXOR             P0, 0, 1   # 0x1ad4
        MOVI             R0, 3   # 0x1ad6
        BRA_PRED         0, L1ae6   # 0x1ada
L1ade:  ST_LOCAL         R4, 40   # 0x1ade
        ST_LOCAL         R0, 48   # 0x1ae2
L1ae6:  LD_LOCAL         R0, 28   # 0x1ae6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1aea
        PXOR             P0, 0, 1   # 0x1aee
        BRA_PRED         0, L1d34   # 0x1af0
        MOVI48           R0, 3212836864   # 0x1af4
        LD_LOCAL         R1, 12   # 0x1afa
        FSUB             R12, R0, R1, R0   # 0x1afe
        MOVI48           R0, 8388608   # 0x1b02
        LD_LOCAL         R14, 72   # 0x1b08
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1b0c
        ST_PRED_LOCAL    1, 32   # 0x1b10
        MOVI48           R8, 8388608   # 0x1b14
        LD_LOCAL         R0, 116   # 0x1b1a
        SEL              R5, 0, R0, R14, R0   # 0x1b1e
        MOVI48           R0, 8388607   # 0x1b22
        AND              R1, R5, R0, R0   # 0x1b28
        MOVI48           R10, 8388607   # 0x1b2c
        OR               R2, R1, R13, R0   # 0x1b32
        RCP_F32          R1, R2, R0, R0   # 0x1b36
        FNEG_F0          R4, R2, R0, R0   # 0x1b3a
        FFMA_F0          R3, R4, R1, R13   # 0x1b3e
        FFMA_ACC_F0      R1, R1, R3   # 0x1b42
        FABS_F0          R3, R12, R0, R0   # 0x1b44
        MOVI48           R0, 1266679808   # 0x1b48
        C_FMUL           R3, R0   # 0x1b4e
        FFMA_F0          R6, R4, R1, R13   # 0x1b50
        FFMA_F0          R7, R1, R6, R1   # 0x1b54
        MOVI48           R0, 2147483647   # 0x1b58
        AND              R1, R12, R0, R0   # 0x1b5e
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x1b62
        SEL              R9, 2, R3, R1, R0   # 0x1b66
        AND              R3, R9, R10, R0   # 0x1b6a
        OR               R6, R3, R13, R0   # 0x1b6e
        FMUL             R3, R6, R7, R0   # 0x1b72
        FFMA_F0          R8, R4, R3, R6   # 0x1b76
        FFMA_ACC_F0      R3, R8, R7   # 0x1b7a
        ADDI             R7, R3, -1   # 0x1b7c
        FSUB             R8, R3, R7, R0   # 0x1b80
        MOVI48           R0, 1056964608   # 0x1b84
        C_FMUL           R8, R0   # 0x1b8a
        FFMA_F0          R10, R4, R3, R6   # 0x1b8c
        FFMA_F0          R2, R2, R8, R10   # 0x1b90
        ANDI             R8, R3, 1   # 0x1b94
        SETP_NE_NPI      P0, R0, R8, 0   # 0x1b98
        SEL              R8, 0, R7, R3, R0   # 0x1b9c
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x1ba0
        SEL              R8, 1, R8, R3, R0   # 0x1ba4
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x1ba8
        MOV_P            R8, 1, R7, R0, R0   # 0x1bac
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1bb0
        SEL              R2, 1, R8, R3, R0   # 0x1bb4
        ADDI             R7, R3, 1   # 0x1bb8
        FSUB             R3, R7, R3, R0   # 0x1bbc
        C_FMUL           R3, R0   # 0x1bc0
        SEL              R8, 0, R7, R2, R0   # 0x1bc2
        FFMA_F0          R3, R4, R3, R10   # 0x1bc6
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1bca
        SEL              R8, 0, R8, R2, R0   # 0x1bce
        MOVI             R11, 0   # 0x1bd2
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1bd6
        MOV_P            R8, 0, R7, R0, R0   # 0x1bda
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1bde
        MOV_P            R2, 0, R8, R0, R0   # 0x1be2
        SHRI             R3, R5, 23   # 0x1be6
        MOVI             R0, 24   # 0x1bea
        LD_PRED_LOCAL    1, 32   # 0x1bee
        SEL              R5, 0, R0, R11, R0   # 0x1bf2
        SUB              R3, R5, R3, R0   # 0x1bf6
        SHRI             R5, R9, 23   # 0x1bfa
        SEL              R7, 2, R0, R11, R0   # 0x1bfe
        C_SUB            R5, R7   # 0x1c02
        C_ADD            R3, R5   # 0x1c04
        SHRI             R5, R2, 23   # 0x1c06
        C_ADD            R3, R5   # 0x1c0a
        MOVI             R8, 1   # 0x1c0c
        SUB              R5, R8, R3, R0   # 0x1c10
        SETP_LT_NP       P0, R0, R0, R5   # 0x1c14
        ST_PRED_LOCAL    1, 32   # 0x1c18
        MOV_P            R5, 0, R0, R0, R0   # 0x1c1c
        FFMA_ACC_F0      R6, R4, R2   # 0x1c20
        MOVI48           R0, 8388607   # 0x1c22
        C_AND            R2, R0   # 0x1c28
        ADDI             R4, R5, -1   # 0x1c2a
        SHL              R4, R8, R4, R0   # 0x1c2e
        SHL              R7, R8, R5, R0   # 0x1c32
        ADDI             R7, R7, -1   # 0x1c36
        MOVI48           R0, 8388608   # 0x1c3a
        OR               R8, R2, R0, R0   # 0x1c40
        C_AND            R7, R8   # 0x1c44
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1c46
        ST_PRED_LOCAL    1, 200   # 0x1c4a
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1c4e
        ST_PRED_LOCAL    1, 204   # 0x1c52
        MOVI             R7, 0   # 0x1c56
        SHR              R4, R8, R5, R0   # 0x1c5a
        ANDI             R5, R4, 1   # 0x1c5e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1c62
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x1c66
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1c6a
        PAND             P0, 2, 0   # 0x1c6e
        POR              P0, 1, 0   # 0x1c70
        LD_PRED_LOCAL    2, 200   # 0x1c72
        PAND             P0, 1, 0   # 0x1c76
        ADDI             R3, R3, -127   # 0x1c78
        SHLI             R5, R3, 23   # 0x1c7c
        C_OR             R2, R5   # 0x1c80
        LD_PRED_LOCAL    2, 196   # 0x1c82
        POR              P0, 1, 0   # 0x1c86
        C_ADD            R2, R13   # 0x1c88
        ADDI_P           R4, 0, R4, 1   # 0x1c8a
        LD_PRED_LOCAL    1, 32   # 0x1c8e
        MOV_P            R4, 0, R7, R0, R0   # 0x1c92
        MOVI48           R0, 4294967169   # 0x1c96
        SETP_LT_NP       P0, R0, R0, R3   # 0x1c9c
        MOV_P            R4, 0, R2, R0, R0   # 0x1ca0
        MOVI             R0, 127   # 0x1ca4
        SETP_LT_NP       P0, R0, R0, R3   # 0x1ca8
        MOVI48           R3, 2139095040   # 0x1cac
        MOV_P            R4, 0, R3, R0, R0   # 0x1cb2
        SETP_EQ_NP       P0, R0, R14, R3   # 0x1cb6
        MOV_P            R4, 0, R7, R0, R0   # 0x1cba
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1cbe
        MOV_P            R4, 1, R7, R0, R0   # 0x1cc2
        LD_LOCAL         R6, 28   # 0x1cc6
        XOR              R0, R12, R6, R0   # 0x1cca
        MOVI48           R2, 2147483648   # 0x1cce
        C_AND            R0, R2   # 0x1cd4
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1cd6
        MOV_P            R4, 1, R3, R0, R0   # 0x1cda
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1cde
        MOV_P            R4, 1, R3, R0, R0   # 0x1ce2
        C_OR             R0, R4   # 0x1ce6
        MOVI48           R2, 2147483647   # 0x1ce8
        SEL              R2, 0, R2, R0, R0   # 0x1cee
        MOV_P            R0, 1, R2, R0, R0   # 0x1cf2
        OR               R2, R1, R14, R0   # 0x1cf6
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1cfa
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x1cfe
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1d02
        MOVI48           R1, 2147483647   # 0x1d06
        MOV_P            R0, 2, R1, R0, R0   # 0x1d0c
        MOV_P            R0, 1, R1, R0, R0   # 0x1d10
        MOV_P            R0, 0, R1, R0, R0   # 0x1d14
        MOVI             R1, 4   # 0x1d18
        LD_LOCAL         R2, 40   # 0x1d1c
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1d20
        LD_PRED_LOCAL    2, 192   # 0x1d24
        LD_LOCAL         R5, 48   # 0x1d28
        BRA_PRED         0, L1f72   # 0x1d2c
        BRA              L1f78   # 0x1d30
L1d34:  MOVI48           R0, 1082130432   # 0x1d34
        LD_LOCAL         R1, 12   # 0x1d3a
        FSUB             R12, R0, R1, R0   # 0x1d3e
        MOVI48           R0, 8388608   # 0x1d42
        LD_LOCAL         R14, 72   # 0x1d48
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1d4c
        ST_PRED_LOCAL    1, 32   # 0x1d50
        MOVI48           R8, 8388608   # 0x1d54
        LD_LOCAL         R0, 116   # 0x1d5a
        SEL              R5, 0, R0, R14, R0   # 0x1d5e
        MOVI48           R0, 8388607   # 0x1d62
        AND              R1, R5, R0, R0   # 0x1d68
        MOVI48           R10, 8388607   # 0x1d6c
        OR               R2, R1, R13, R0   # 0x1d72
        RCP_F32          R1, R2, R0, R0   # 0x1d76
        FNEG_F0          R4, R2, R0, R0   # 0x1d7a
        FFMA_F0          R3, R4, R1, R13   # 0x1d7e
        FFMA_ACC_F0      R1, R1, R3   # 0x1d82
        FABS_F0          R3, R12, R0, R0   # 0x1d84
        MOVI48           R0, 1266679808   # 0x1d88
        C_FMUL           R3, R0   # 0x1d8e
        FFMA_F0          R6, R4, R1, R13   # 0x1d90
        FFMA_F0          R7, R1, R6, R1   # 0x1d94
        MOVI48           R0, 2147483647   # 0x1d98
        AND              R1, R12, R0, R0   # 0x1d9e
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x1da2
        SEL              R9, 2, R3, R1, R0   # 0x1da6
        AND              R3, R9, R10, R0   # 0x1daa
        OR               R6, R3, R13, R0   # 0x1dae
        FMUL             R3, R6, R7, R0   # 0x1db2
        FFMA_F0          R8, R4, R3, R6   # 0x1db6
        FFMA_ACC_F0      R3, R8, R7   # 0x1dba
        ADDI             R7, R3, -1   # 0x1dbc
        FSUB             R8, R3, R7, R0   # 0x1dc0
        MOVI48           R0, 1056964608   # 0x1dc4
        C_FMUL           R8, R0   # 0x1dca
        FFMA_F0          R10, R4, R3, R6   # 0x1dcc
        FFMA_F0          R2, R2, R8, R10   # 0x1dd0
        ANDI             R8, R3, 1   # 0x1dd4
        SETP_NE_NPI      P0, R0, R8, 0   # 0x1dd8
        SEL              R8, 0, R7, R3, R0   # 0x1ddc
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x1de0
        SEL              R8, 1, R8, R3, R0   # 0x1de4
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x1de8
        MOV_P            R8, 1, R7, R0, R0   # 0x1dec
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1df0
        SEL              R2, 1, R8, R3, R0   # 0x1df4
        ADDI             R7, R3, 1   # 0x1df8
        FSUB             R3, R7, R3, R0   # 0x1dfc
        C_FMUL           R3, R0   # 0x1e00
        SEL              R8, 0, R7, R2, R0   # 0x1e02
        FFMA_F0          R3, R4, R3, R10   # 0x1e06
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1e0a
        SEL              R8, 0, R8, R2, R0   # 0x1e0e
        MOVI             R11, 0   # 0x1e12
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1e16
        MOV_P            R8, 0, R7, R0, R0   # 0x1e1a
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1e1e
        MOV_P            R2, 0, R8, R0, R0   # 0x1e22
        SHRI             R3, R5, 23   # 0x1e26
        MOVI             R0, 24   # 0x1e2a
        LD_PRED_LOCAL    1, 32   # 0x1e2e
        SEL              R5, 0, R0, R11, R0   # 0x1e32
        SUB              R3, R5, R3, R0   # 0x1e36
        SHRI             R5, R9, 23   # 0x1e3a
        SEL              R7, 2, R0, R11, R0   # 0x1e3e
        C_SUB            R5, R7   # 0x1e42
        C_ADD            R3, R5   # 0x1e44
        SHRI             R5, R2, 23   # 0x1e46
        C_ADD            R3, R5   # 0x1e4a
        MOVI             R8, 1   # 0x1e4c
        SUB              R5, R8, R3, R0   # 0x1e50
        SETP_LT_NP       P0, R0, R0, R5   # 0x1e54
        ST_PRED_LOCAL    1, 32   # 0x1e58
        MOV_P            R5, 0, R0, R0, R0   # 0x1e5c
        FFMA_ACC_F0      R6, R4, R2   # 0x1e60
        MOVI48           R0, 8388607   # 0x1e62
        C_AND            R2, R0   # 0x1e68
        ADDI             R4, R5, -1   # 0x1e6a
        SHL              R4, R8, R4, R0   # 0x1e6e
        SHL              R7, R8, R5, R0   # 0x1e72
        ADDI             R7, R7, -1   # 0x1e76
        MOVI48           R0, 8388608   # 0x1e7a
        OR               R8, R2, R0, R0   # 0x1e80
        C_AND            R7, R8   # 0x1e84
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1e86
        ST_PRED_LOCAL    1, 200   # 0x1e8a
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1e8e
        ST_PRED_LOCAL    1, 204   # 0x1e92
        MOVI             R7, 0   # 0x1e96
        SHR              R4, R8, R5, R0   # 0x1e9a
        ANDI             R5, R4, 1   # 0x1e9e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1ea2
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x1ea6
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1eaa
        PAND             P0, 2, 0   # 0x1eae
        POR              P0, 1, 0   # 0x1eb0
        LD_PRED_LOCAL    2, 200   # 0x1eb2
        PAND             P0, 1, 0   # 0x1eb6
        ADDI             R3, R3, -127   # 0x1eb8
        SHLI             R5, R3, 23   # 0x1ebc
        C_OR             R2, R5   # 0x1ec0
        LD_PRED_LOCAL    2, 196   # 0x1ec2
        POR              P0, 1, 0   # 0x1ec6
        C_ADD            R2, R13   # 0x1ec8
        ADDI_P           R4, 0, R4, 1   # 0x1eca
        LD_PRED_LOCAL    1, 32   # 0x1ece
        MOV_P            R4, 0, R7, R0, R0   # 0x1ed2
        MOVI48           R0, 4294967169   # 0x1ed6
        SETP_LT_NP       P0, R0, R0, R3   # 0x1edc
        MOV_P            R4, 0, R2, R0, R0   # 0x1ee0
        MOVI             R0, 127   # 0x1ee4
        SETP_LT_NP       P0, R0, R0, R3   # 0x1ee8
        MOVI48           R3, 2139095040   # 0x1eec
        MOV_P            R4, 0, R3, R0, R0   # 0x1ef2
        SETP_EQ_NP       P0, R0, R14, R3   # 0x1ef6
        MOV_P            R4, 0, R7, R0, R0   # 0x1efa
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1efe
        MOV_P            R4, 1, R7, R0, R0   # 0x1f02
        LD_LOCAL         R6, 28   # 0x1f06
        XOR              R0, R12, R6, R0   # 0x1f0a
        MOVI48           R2, 2147483648   # 0x1f0e
        C_AND            R0, R2   # 0x1f14
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1f16
        MOV_P            R4, 1, R3, R0, R0   # 0x1f1a
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1f1e
        MOV_P            R4, 1, R3, R0, R0   # 0x1f22
        C_OR             R0, R4   # 0x1f26
        MOVI48           R2, 2147483647   # 0x1f28
        SEL              R2, 0, R2, R0, R0   # 0x1f2e
        MOV_P            R0, 1, R2, R0, R0   # 0x1f32
        OR               R2, R1, R14, R0   # 0x1f36
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1f3a
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x1f3e
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1f42
        MOVI48           R1, 2147483647   # 0x1f46
        MOV_P            R0, 2, R1, R0, R0   # 0x1f4c
        MOV_P            R0, 1, R1, R0, R0   # 0x1f50
        MOV_P            R0, 0, R1, R0, R0   # 0x1f54
        LD_LOCAL         R1, 40   # 0x1f58
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1f5c
        LD_PRED_LOCAL    2, 192   # 0x1f60
        PXOR             P0, 0, 1   # 0x1f64
        MOVI             R1, 5   # 0x1f66
        LD_LOCAL         R5, 48   # 0x1f6a
        BRA_PRED         0, L1f78   # 0x1f6e
L1f72:  ST_LOCAL         R0, 40   # 0x1f72
        C_MOV            R5, R1   # 0x1f76
L1f78:  MOVI             R0, 2   # 0x1f78
        SETP_LT_NP       P0, R0, R0, R5   # 0x1f7c
        LD_LOCAL         R8, 96   # 0x1f80
        LD_LOCAL         R14, 68   # 0x1f84
        LD_LOCAL         R3, 64   # 0x1f88
        LD_LOCAL         R12, 100   # 0x1f8c
        LD_LOCAL         R10, 84   # 0x1f90
        LD_LOCAL         R7, 88   # 0x1f94
        LD_LOCAL         R1, 56   # 0x1f98
        LD_LOCAL         R4, 24   # 0x1f9c
        BRA_PRED         0, L1fc4   # 0x1fa0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1fa4
        BRA_PRED         0, L1ff8   # 0x1fa8
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x1fac
        BRA_PRED         0, L202e   # 0x1fb0
        SETP_EQ_NPI      P0, R0, R5, 2   # 0x1fb4
        BRA_PRED         4, L2070   # 0x1fb8
        MOVI48           R14, 1065353216   # 0x1fbc
        C_BRA            L2016   # 0x1fc2
L1fc4:  SETP_EQ_NPI      P0, R0, R5, 3   # 0x1fc4
        BRA_PRED         0, L2010   # 0x1fc8
        SETP_EQ_NPI      P0, R0, R5, 4   # 0x1fcc
        BRA_PRED         0, L2050   # 0x1fd0
        SETP_EQ_NPI      P0, R0, R5, 5   # 0x1fd4
        BRA_PRED         4, L2070   # 0x1fd8
        MOVI48           R3, 3212836864   # 0x1fdc
        MOVI             R10, 0   # 0x1fe2
        MOVI             R7, 0   # 0x1fe6
        MOVI             R1, 0   # 0x1fea
        MOVI             R12, 0   # 0x1fee
        MOVI             R14, 0   # 0x1ff2
        C_BRA            L2070   # 0x1ff6
L1ff8:  MOVI             R14, 0   # 0x1ff8
        MOVI48           R12, 1065353216   # 0x1ffc
        MOVI48           R7, 1048576000   # 0x2002
        MOVI48           R10, 1061158912   # 0x2008
        C_BRA            L2044   # 0x200e
L2010:  MOVI48           R14, 3212836864   # 0x2010
L2016:  MOVI             R12, 0   # 0x2016
        MOVI48           R10, 1061158912   # 0x201a
        MOVI48           R7, 1061158912   # 0x2020
        MOVI48           R1, 1061158912   # 0x2026
        C_BRA            L204a   # 0x202c
L202e:  MOVI             R14, 0   # 0x202e
        MOVI48           R12, 3212836864   # 0x2032
        MOVI48           R7, 1061158912   # 0x2038
        MOVI48           R10, 1048576000   # 0x203e
L2044:  MOVI48           R1, 1048576000   # 0x2044
L204a:  MOVI             R3, 0   # 0x204a
        C_BRA            L2070   # 0x204e
L2050:  MOVI48           R3, 1065353216   # 0x2050
        MOVI             R12, 0   # 0x2056
        MOVI48           R10, 1061158912   # 0x205a
        MOVI48           R7, 1061158912   # 0x2060
        MOVI48           R1, 1061158912   # 0x2066
        MOVI             R14, 0   # 0x206c
L2070:  ST_LOCAL         R1, 56   # 0x2070
        LD_LOCAL         R0, 12   # 0x2074
        LD_LOCAL         R2, 40   # 0x2078
        FFMA_F0          R13, R6, R2, R0   # 0x207c
        LD_LOCAL         R0, 16   # 0x2080
        LD_LOCAL         R1, 36   # 0x2084
        FFMA_F0          R9, R1, R2, R0   # 0x2088
        LD_LOCAL         R0, 20   # 0x208c
        FFMA_F0          R2, R4, R2, R0   # 0x2090
        MOVI48           R0, 4294967295   # 0x2094
        SETP_LT_NP       P0, R0, R0, R5   # 0x209a
        ST_LOCAL         R2, 72   # 0x209e
        ST_LOCAL         R9, 76   # 0x20a2
        BRA_PRED         4, L20be   # 0x20a6
        MOVI             R0, 0   # 0x20aa
        ST_LOCAL         R0, 52   # 0x20ae
        MOVI             R2, 0   # 0x20b2
        MOVI             R9, 0   # 0x20b6
        BRA              L23aa   # 0x20ba
L20be:  MOVI             R0, 2   # 0x20be
        LD_GLOBAL        R1, R0, 28   # 0x20c2
        LD_LOCAL         R0, 44   # 0x20c6
        ST_LOCAL         R0, 44   # 0x20ca
        MULI             R5, R0, 40   # 0x20ce
        LD_GLOBAL_IDX    R0, R1, R5, 0, 8   # 0x20d2
        FSUB             R3, R13, R0, R0   # 0x20d6
        ST_LOCAL         R3, 64   # 0x20da
        LD_GLOBAL_IDX    R0, R1, R5, 0, 4   # 0x20de
        FSUB             R4, R9, R0, R0   # 0x20e2
        ST_LOCAL         R4, 68   # 0x20e6
        LD_GLOBAL_IDX    R0, R1, R5, 0, 0   # 0x20ea
        FSUB             R0, R2, R0, R0   # 0x20ee
        ST_LOCAL         R0, 40   # 0x20f2
        FMUL             R0, R0, R0, R0   # 0x20f6
        FFMA_ACC_F0      R0, R4, R4   # 0x20fa
        FFMA_F0          R6, R3, R3, R0   # 0x20fc
        MOVI48           R0, 1266679808   # 0x2100
        FMUL             R0, R6, R0, R0   # 0x2106
        MOVI48           R2, 8388608   # 0x210a
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x2110
        MOVI48           R11, 8388608   # 0x2114
        SEL              R0, 0, R0, R6, R0   # 0x211a
        MOVI             R3, 24   # 0x211e
        MOVI             R2, 0   # 0x2122
        SEL              R2, 0, R3, R2, R0   # 0x2126
        SHRI             R3, R0, 23   # 0x212a
        SUB              R2, R3, R2, R0   # 0x212e
        MOVI48           R3, 8388607   # 0x2132
        C_AND            R0, R3   # 0x2138
        MOVI48           R12, 8388607   # 0x213a
        ADDI             R2, R2, -127   # 0x2140
        ANDI             R3, R2, 1   # 0x2144
        SHLI             R3, R3, 23   # 0x2148
        C_OR             R0, R3   # 0x214c
        ST_LOCAL         R13, 48   # 0x214e
        MOVI48           R14, 1065353216   # 0x2152
        C_ADD            R0, R14   # 0x2158
        RSQRT_F32        R3, R0, R0, R0   # 0x215a
        MOVI48           R10, 1266679808   # 0x215e
        FMUL             R7, R0, R3, R0   # 0x2164
        MOVI48           R4, 1056964608   # 0x2168
        C_FMUL           R3, R4   # 0x216e
        FNEG_F0          R8, R7, R0, R0   # 0x2170
        FFMA_F0          R8, R8, R3, R4   # 0x2174
        FFMA_ACC_F0      R7, R7, R8   # 0x2178
        FNEG_F0          R9, R7, R0, R0   # 0x217a
        FFMA_ACC_F0      R0, R9, R7   # 0x217e
        FFMA_ACC_F0      R3, R3, R8   # 0x2180
        FFMA_F0          R0, R0, R3, R7   # 0x2182
        ANDI             R2, R2, 1022   # 0x2186
        SHLI             R2, R2, 22   # 0x218a
        C_ADD            R0, R2   # 0x218e
        MOVI48           R13, 2139095040   # 0x2190
        SETP_EQ_NP       P0, R0, R6, R13   # 0x2196
        MOV_P            R0, 0, R6, R0, R0   # 0x219a
        MOVI48           R7, 2147483647   # 0x219e
        AND              R2, R6, R7, R0   # 0x21a4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x21a8
        MOV_P            R0, 0, R6, R0, R0   # 0x21ac
        SETP_LT_NPI      P0, R0, R6, 0   # 0x21b0
        SEL              R3, 0, R7, R0, R0   # 0x21b4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x21b8
        MOV_P            R0, 0, R3, R0, R0   # 0x21bc
        SETP_LT_U_NP     P0, R0, R13, R2   # 0x21c0
        MOV_P            R0, 0, R7, R0, R0   # 0x21c4
        C_AND            R7, R0   # 0x21c8
        FMUL             R2, R7, R10, R0   # 0x21ca
        SETP_LT_U_NP     P1, R0, R7, R11   # 0x21ce
        SEL              R9, 1, R2, R7, R0   # 0x21d2
        AND              R2, R9, R12, R0   # 0x21d6
        C_OR             R2, R14   # 0x21da
        RCP_F32          R3, R2, R0, R0   # 0x21dc
        FNEG_F0          R6, R2, R0, R0   # 0x21e0
        FFMA_F0          R8, R6, R3, R14   # 0x21e4
        FFMA_ACC_F0      R3, R3, R8   # 0x21e8
        FFMA_F0          R8, R6, R3, R14   # 0x21ea
        FFMA_ACC_F0      R3, R3, R8   # 0x21ee
        FFMA_F0          R8, R6, R3, R14   # 0x21f0
        FFMA_ACC_F0      R3, R8, R3   # 0x21f4
        ADDI             R8, R3, -1   # 0x21f6
        FSUB             R10, R3, R8, R0   # 0x21fa
        C_FMUL           R10, R4   # 0x21fe
        FFMA_F0          R11, R6, R3, R14   # 0x2200
        FFMA_F0          R2, R2, R10, R11   # 0x2204
        ANDI             R10, R3, 1   # 0x2208
        SETP_NE_NPI      P0, R0, R10, 0   # 0x220c
        SEL              R10, 0, R8, R3, R0   # 0x2210
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2214
        SEL              R10, 2, R10, R3, R0   # 0x2218
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x221c
        MOV_P            R10, 2, R8, R0, R0   # 0x2220
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x2224
        SEL              R2, 2, R10, R3, R0   # 0x2228
        ADDI             R8, R3, 1   # 0x222c
        FSUB             R3, R8, R3, R0   # 0x2230
        C_FMUL           R3, R4   # 0x2234
        SEL              R10, 0, R8, R2, R0   # 0x2236
        FFMA_F0          R3, R6, R3, R11   # 0x223a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x223e
        SEL              R10, 0, R10, R2, R0   # 0x2242
        MOVI             R4, 0   # 0x2246
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x224a
        MOV_P            R10, 0, R8, R0, R0   # 0x224e
        MOVI             R3, 0   # 0x2252
        SETP_LT_F_NP     P0, R0, R3, R11   # 0x2256
        MOV_P            R2, 0, R10, R0, R0   # 0x225a
        SHRI             R3, R9, 23   # 0x225e
        MOVI             R9, 24   # 0x2262
        SEL              R8, 1, R9, R4, R0   # 0x2266
        SUB              R3, R8, R3, R0   # 0x226a
        SHRI             R8, R2, 23   # 0x226e
        C_ADD            R8, R3   # 0x2272
        MOVI48           R3, 4294967170   # 0x2274
        C_SUB            R3, R8   # 0x227a
        SETP_LT_NP       P0, R0, R9, R3   # 0x227c
        ST_PRED_LOCAL    1, 32   # 0x2280
        MOVI             R4, 24   # 0x2284
        MOV_P            R3, 0, R4, R0, R0   # 0x2288
        FFMA_F0          R9, R6, R2, R14   # 0x228c
        MOVI48           R4, 8388607   # 0x2290
        C_AND            R2, R4   # 0x2296
        ADDI             R6, R3, -1   # 0x2298
        MOVI             R4, 1   # 0x229c
        SHL              R10, R4, R6, R0   # 0x22a0
        SHL              R11, R4, R3, R0   # 0x22a4
        MOVI48           R4, 8388608   # 0x22a8
        OR               R12, R2, R4, R0   # 0x22ae
        SHR              R6, R12, R3, R0   # 0x22b2
        ADDI             R3, R11, -1   # 0x22b6
        C_AND            R3, R12   # 0x22ba
        SETP_LT_U_NP     P0, R0, R10, R3   # 0x22bc
        ST_PRED_LOCAL    1, 200   # 0x22c0
        MOVI48           R4, 4294967169   # 0x22c4
        SETP_EQ_NP       P0, R0, R3, R10   # 0x22ca
        ST_PRED_LOCAL    1, 204   # 0x22ce
        SHLI             R3, R8, 23   # 0x22d2
        C_OR             R2, R3   # 0x22d6
        ANDI             R3, R6, 1   # 0x22d8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x22dc
        MOVI             R3, 0   # 0x22e0
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x22e4
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x22e8
        PAND             P0, 2, 0   # 0x22ec
        POR              P0, 1, 0   # 0x22ee
        LD_PRED_LOCAL    2, 192   # 0x22f0
        LD_PRED_LOCAL    4, 196   # 0x22f4
        PAND             P0, 2, 0   # 0x22f8
        C_ADD            R2, R14   # 0x22fa
        LD_LOCAL         R14, 68   # 0x22fc
        LD_PRED_LOCAL    4, 192   # 0x2300
        POR              P0, 2, 0   # 0x2304
        ADDI_P           R6, 0, R6, 1   # 0x2306
        MOVI             R3, 0   # 0x230a
        LD_PRED_LOCAL    1, 32   # 0x230e
        MOV_P            R6, 0, R3, R0, R0   # 0x2312
        SETP_LT_NP       P0, R0, R4, R8   # 0x2316
        LD_LOCAL         R4, 24   # 0x231a
        LD_LOCAL         R3, 64   # 0x231e
        MOV_P            R6, 0, R2, R0, R0   # 0x2322
        MOVI             R2, 127   # 0x2326
        SETP_LT_NP       P0, R0, R2, R8   # 0x232a
        LD_LOCAL         R8, 96   # 0x232e
        MOV_P            R6, 0, R13, R0, R0   # 0x2332
        SETP_EQ_NP       P0, R0, R7, R13   # 0x2336
        MOVI             R2, 0   # 0x233a
        MOV_P            R6, 0, R2, R0, R0   # 0x233e
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2342
        MOV_P            R6, 0, R13, R0, R0   # 0x2346
        SETP_LT_U_NP     P0, R0, R13, R7   # 0x234a
        MOVI             R11, 0   # 0x234e
        MOVI48           R2, 2147483648   # 0x2352
        C_AND            R0, R2   # 0x2358
        OR               R12, R6, R0, R0   # 0x235a
        LD_LOCAL         R6, 28   # 0x235e
        MOVI48           R0, 2147483647   # 0x2362
        MOV_P            R12, 0, R0, R0, R0   # 0x2368
        LD_LOCAL         R0, 44   # 0x236c
        C_SHLI           R0, 2   # 0x2370
        ADDI             R10, R0, 2560   # 0x2372
        LD_GLOBAL_IDX    R9, R1, R5, 0, 36   # 0x2376
        LD_GLOBAL_IDX    R2, R1, R5, 0, 32   # 0x237a
        LD_GLOBAL_IDX    R0, R1, R5, 0, 28   # 0x237e
        LD_GLOBAL_IDX    R7, R1, R5, 0, 24   # 0x2382
        ST_LOCAL         R7, 56   # 0x2386
        LD_GLOBAL_IDX    R7, R1, R5, 0, 20   # 0x238a
        LD_GLOBAL_IDX    R5, R1, R5, 0, 16   # 0x238e
        LD_GLOBAL_IDX    R1, R1, R10, 0, 0   # 0x2392
        ST_LOCAL         R1, 52   # 0x2396
        C_MOV            R10, R5   # 0x239a
        LD_LOCAL         R13, 48   # 0x239c
        C_FMUL           R3, R12   # 0x23a0
        C_FMUL           R14, R12   # 0x23a2
        LD_LOCAL         R1, 40   # 0x23a4
        C_FMUL           R12, R1   # 0x23a8
L23aa:  LD_LOCAL         R1, 132   # 0x23aa
        C_FMUL           R2, R1   # 0x23ae
        LD_LOCAL         R1, 136   # 0x23b0
        FMUL             R1, R1, R0, R0   # 0x23b4
        ST_LOCAL         R1, 44   # 0x23b8
        LD_LOCAL         R1, 128   # 0x23bc
        C_FMUL           R9, R1   # 0x23c0
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x23c2
        ST_LOCAL         R3, 64   # 0x23c6
        ST_LOCAL         R12, 100   # 0x23ca
        ST_LOCAL         R14, 68   # 0x23ce
        ST_LOCAL         R2, 40   # 0x23d2
        BRA_PRED         4, L2406   # 0x23d6
        MOVI48           R14, 8388608   # 0x23da
        MOVI48           R1, 8388607   # 0x23e0
        MOVI48           R5, 1056964608   # 0x23e6
        LD_LOCAL         R2, 104   # 0x23ec
        LD_LOCAL         R3, 108   # 0x23f0
        LD_LOCAL         R4, 112   # 0x23f4
        MOVI             R6, 2   # 0x23f8
        LD_LOCAL         R13, 56   # 0x23fc
        C_MOV            R11, R7   # 0x2400
        BRA              L38ac   # 0x2402
L2406:  ST_LOCAL         R13, 48   # 0x2406
        C_MOV            R5, R10   # 0x240a
        FMUL             R0, R4, R12, R0   # 0x240c
        LD_LOCAL         R1, 36   # 0x2410
        C_MOV            R10, R14   # 0x2414
        FFMA_ACC_F0      R0, R10, R1   # 0x2416
        FFMA_ACC_F0      R0, R3, R6   # 0x2418
        ST_LOCAL         R0, 140   # 0x241a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x241e
        FNEG_F0          R0, R3, R0, R0   # 0x2422
        MOV_P            R0, 0, R3, R0, R0   # 0x2426
        ST_LOCAL         R0, 120   # 0x242a
        FNEG_F0          R6, R10, R0, R0   # 0x242e
        MOV_P            R6, 0, R10, R0, R0   # 0x2432
        FNEG_F0          R0, R12, R0, R0   # 0x2436
        C_MOV            R1, R12   # 0x243a
        MOV_P            R0, 0, R12, R0, R0   # 0x243c
        ST_LOCAL         R0, 80   # 0x2440
        LD_LOCAL         R0, 92   # 0x2444
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x2448
        C_MOV            R11, R7   # 0x244c
        ST_LOCAL         R9, 124   # 0x244e
        ST_LOCAL         R6, 116   # 0x2452
        BRA_PRED         0, L2698   # 0x2456
        LD_LOCAL         R13, 56   # 0x245a
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x245e
        SEL              R4, 0, R11, R13, R0   # 0x2462
        C_MOV            R10, R5   # 0x2466
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x2468
        SEL              R0, 0, R10, R4, R0   # 0x246c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x2470
        MOV_P            R4, 0, R0, R0, R0   # 0x2474
        SHLI             R0, R8, 13   # 0x2478
        C_XOR            R0, R8   # 0x247c
        SHRI             R2, R0, 17   # 0x247e
        C_XOR            R0, R2   # 0x2482
        SHLI             R2, R0, 5   # 0x2484
        XOR              R8, R2, R0, R0   # 0x2488
        SHRI             R0, R8, 8   # 0x248c
        CVT_F32_U32      R9, R0, R0, R0   # 0x2490
        MOVI48           R0, 864026624   # 0x2494
        C_FMUL           R9, R0   # 0x249a
        MOVI             R0, 2   # 0x249c
        ST_LOCAL         R0, 144   # 0x24a0
        SETP_LE_F_NP     P0, R0, R4, R9   # 0x24a4
        ST_LOCAL         R8, 96   # 0x24a8
        BRA_PRED         0, L26ae   # 0x24ac
        FABS_F0          R2, R4, R0, R0   # 0x24b0
        MOVI48           R0, 1266679808   # 0x24b4
        C_FMUL           R2, R0   # 0x24ba
        MOVI48           R0, 2147483647   # 0x24bc
        C_AND            R0, R4   # 0x24c2
        MOVI48           R1, 8388608   # 0x24c4
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x24ca
        ST_LOCAL         R11, 88   # 0x24ce
        SEL              R11, 1, R2, R0, R0   # 0x24d2
        MOVI48           R1, 8388607   # 0x24d6
        AND              R2, R11, R1, R0   # 0x24dc
        MOVI48           R1, 1065353216   # 0x24e0
        C_OR             R2, R1   # 0x24e6
        RCP_F32          R3, R2, R0, R0   # 0x24e8
        FNEG_F0          R6, R2, R0, R0   # 0x24ec
        FFMA_F0          R8, R6, R3, R1   # 0x24f0
        FFMA_ACC_F0      R3, R3, R8   # 0x24f4
        FFMA_F0          R8, R6, R3, R1   # 0x24f6
        FFMA_ACC_F0      R3, R3, R8   # 0x24fa
        FFMA_F0          R8, R6, R3, R1   # 0x24fc
        FFMA_ACC_F0      R3, R8, R3   # 0x2500
        ADDI             R8, R3, -1   # 0x2502
        ST_LOCAL         R10, 84   # 0x2506
        FSUB             R10, R3, R8, R0   # 0x250a
        LD_LOCAL         R5, 48   # 0x250e
        MOVI48           R14, 1056964608   # 0x2512
        C_FMUL           R10, R14   # 0x2518
        FFMA_F0          R12, R6, R3, R1   # 0x251a
        FFMA_F0          R2, R2, R10, R12   # 0x251e
        ANDI             R10, R3, 1   # 0x2522
        SETP_NE_NPI      P0, R0, R10, 0   # 0x2526
        SEL              R10, 0, R8, R3, R0   # 0x252a
        ST_LOCAL         R13, 56   # 0x252e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2532
        SEL              R10, 2, R10, R3, R0   # 0x2536
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x253a
        MOV_P            R10, 2, R8, R0, R0   # 0x253e
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x2542
        SEL              R2, 2, R10, R3, R0   # 0x2546
        ADDI             R8, R3, 1   # 0x254a
        FSUB             R3, R8, R3, R0   # 0x254e
        C_FMUL           R3, R14   # 0x2552
        SEL              R10, 0, R8, R2, R0   # 0x2554
        FFMA_F0          R3, R6, R3, R12   # 0x2558
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x255c
        SEL              R10, 0, R10, R2, R0   # 0x2560
        MOVI             R7, 0   # 0x2564
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x2568
        MOV_P            R10, 0, R8, R0, R0   # 0x256c
        SETP_LT_F_NP     P0, R0, R7, R12   # 0x2570
        MOV_P            R2, 0, R10, R0, R0   # 0x2574
        SHRI             R3, R11, 23   # 0x2578
        MOVI             R5, 0   # 0x257c
        MOVI             R11, 24   # 0x2580
        SEL              R8, 1, R11, R5, R0   # 0x2584
        SUB              R3, R8, R3, R0   # 0x2588
        SHRI             R8, R2, 23   # 0x258c
        C_ADD            R8, R3   # 0x2590
        MOVI48           R3, 4294967170   # 0x2592
        C_SUB            R3, R8   # 0x2598
        SETP_LT_NP       P0, R0, R11, R3   # 0x259a
        ST_PRED_LOCAL    1, 32   # 0x259e
        MOV_P            R3, 0, R11, R0, R0   # 0x25a2
        MOVI48           R11, 4294967169   # 0x25a6
        FFMA_F0          R10, R6, R2, R1   # 0x25ac
        MOVI48           R5, 8388607   # 0x25b0
        C_AND            R2, R5   # 0x25b6
        ADDI             R6, R3, -1   # 0x25b8
        MOVI             R13, 1   # 0x25bc
        SHL              R12, R13, R6, R0   # 0x25c0
        C_SHL            R13, R3   # 0x25c4
        MOVI48           R5, 8388608   # 0x25c6
        OR               R14, R2, R5, R0   # 0x25cc
        SHR              R6, R14, R3, R0   # 0x25d0
        ADDI             R3, R13, -1   # 0x25d4
        C_AND            R3, R14   # 0x25d8
        LD_LOCAL         R5, 48   # 0x25da
        LD_LOCAL         R14, 68   # 0x25de
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x25e2
        ST_PRED_LOCAL    1, 200   # 0x25e6
        LD_LOCAL         R13, 56   # 0x25ea
        SETP_EQ_NP       P0, R0, R3, R12   # 0x25ee
        ST_PRED_LOCAL    1, 204   # 0x25f2
        LD_LOCAL         R12, 100   # 0x25f6
        SHLI             R3, R8, 23   # 0x25fa
        C_OR             R2, R3   # 0x25fe
        ANDI             R3, R6, 1   # 0x2600
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2604
        SETP_LT_F_NP     P1, R0, R7, R10   # 0x2608
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x260c
        LD_LOCAL         R10, 84   # 0x2610
        PAND             P0, 2, 0   # 0x2614
        POR              P0, 1, 0   # 0x2616
        LD_PRED_LOCAL    2, 192   # 0x2618
        LD_PRED_LOCAL    4, 196   # 0x261c
        PAND             P0, 2, 0   # 0x2620
        C_ADD            R2, R1   # 0x2622
        LD_PRED_LOCAL    4, 192   # 0x2624
        POR              P0, 2, 0   # 0x2628
        ADDI_P           R6, 0, R6, 1   # 0x262a
        MOVI             R1, 0   # 0x262e
        LD_PRED_LOCAL    1, 32   # 0x2632
        MOV_P            R6, 0, R1, R0, R0   # 0x2636
        SETP_LT_NP       P0, R0, R11, R8   # 0x263a
        LD_LOCAL         R11, 88   # 0x263e
        MOV_P            R6, 0, R2, R0, R0   # 0x2642
        MOVI             R2, 127   # 0x2646
        SETP_LT_NP       P0, R0, R2, R8   # 0x264a
        LD_LOCAL         R8, 96   # 0x264e
        MOVI48           R3, 2139095040   # 0x2652
        MOV_P            R6, 0, R3, R0, R0   # 0x2658
        SETP_EQ_NP       P0, R0, R0, R3   # 0x265c
        MOVI             R2, 0   # 0x2660
        ST_LOCAL         R2, 144   # 0x2664
        MOV_P            R6, 0, R1, R0, R0   # 0x2668
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x266c
        MOV_P            R6, 0, R3, R0, R0   # 0x2670
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x2674
        LD_LOCAL         R3, 64   # 0x2678
        MOVI48           R0, 2147483648   # 0x267c
        C_AND            R0, R4   # 0x2682
        C_OR             R0, R6   # 0x2684
        MOVI48           R1, 2147483647   # 0x2686
        MOV_P            R0, 0, R1, R0, R0   # 0x268c
        C_FMUL           R10, R0   # 0x2690
        C_FMUL           R11, R0   # 0x2692
        C_FMUL           R13, R0   # 0x2694
        C_BRA            L26b4   # 0x2696
L2698:  C_MOV            R10, R5   # 0x2698
        LD_LOCAL         R5, 48   # 0x269a
        LD_LOCAL         R13, 56   # 0x269e
        C_MOV            R12, R1   # 0x26a2
        LD_LOCAL         R1, 140   # 0x26a4
        LD_LOCAL         R7, 52   # 0x26a8
        C_BRA            L26d0   # 0x26ac
L26ae:  LD_LOCAL         R5, 48   # 0x26ae
        C_MOV            R12, R1   # 0x26b2
L26b4:  LD_LOCAL         R1, 140   # 0x26b4
        LD_LOCAL         R7, 52   # 0x26b8
        SETP_LE_F_NP     P0, R0, R4, R9   # 0x26bc
        LD_LOCAL         R4, 24   # 0x26c0
        LD_LOCAL         R9, 124   # 0x26c4
        LD_LOCAL         R2, 40   # 0x26c8
        BRA_PRED         0, L2e60   # 0x26cc
L26d0:  LD_LOCAL         R0, 128   # 0x26d0
        C_FMUL           R0, R13   # 0x26d4
        ST_LOCAL         R0, 128   # 0x26d6
        LD_LOCAL         R0, 132   # 0x26da
        C_FMUL           R0, R11   # 0x26de
        ST_LOCAL         R0, 132   # 0x26e0
        LD_LOCAL         R0, 136   # 0x26e4
        C_FMUL           R0, R10   # 0x26e8
        ST_LOCAL         R0, 136   # 0x26ea
        SETP_EQ_NPI      P0, R0, R7, 1   # 0x26ee
        MOVI48           R6, 3212836864   # 0x26f2
        BRA_PRED         0, L2de4   # 0x26f8
        SETP_NE_NPI      P0, R0, R7, 0   # 0x26fc
        ST_LOCAL         R10, 84   # 0x2700
        ST_LOCAL         R13, 56   # 0x2704
        BRA_PRED         0, L2e86   # 0x2708
        ST_LOCAL         R11, 88   # 0x270c
        MOVI48           R10, 1065353216   # 0x2710
        MOVI48           R4, 864026624   # 0x2716
        MOVI             R5, 24   # 0x271c
L2720:  SHLI             R0, R8, 13   # 0x2720
        C_XOR            R0, R8   # 0x2724
        SHRI             R1, R0, 17   # 0x2726
        C_XOR            R0, R1   # 0x272a
        SHLI             R1, R0, 5   # 0x272c
        C_XOR            R0, R1   # 0x2730
        SHLI             R1, R0, 13   # 0x2732
        C_XOR            R1, R0   # 0x2736
        SHRI             R2, R1, 17   # 0x2738
        C_XOR            R1, R2   # 0x273c
        SHLI             R2, R1, 5   # 0x273e
        XOR              R8, R2, R1, R0   # 0x2742
        C_SHRI           R0, 8   # 0x2746
        SHRI             R1, R8, 8   # 0x2748
        CVT_F32_U32      R1, R1, R0, R0   # 0x274c
        CVT_F32_U32      R2, R0, R0, R0   # 0x2750
        C_FMUL           R1, R4   # 0x2754
        C_FMUL           R2, R4   # 0x2756
        C_FADD           R1, R1   # 0x2758
        C_FADD           R2, R2   # 0x275a
        C_FADD           R1, R6   # 0x275c
        C_FADD           R2, R6   # 0x275e
        FMUL             R0, R1, R1, R0   # 0x2760
        FFMA_ACC_F0      R0, R2, R2   # 0x2764
        SETP_LE_F_NP     P0, R0, R10, R0   # 0x2766
        BRA_PRED         0, L2720   # 0x276a
        ST_LOCAL         R8, 96   # 0x276e
        FSUB             R11, R10, R0, R0   # 0x2772
        MOVI48           R13, 1266679808   # 0x2776
        FMUL             R3, R11, R13, R0   # 0x277c
        MOVI48           R4, 8388608   # 0x2780
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x2786
        SEL              R3, 0, R3, R11, R0   # 0x278a
        MOVI             R4, 0   # 0x278e
        SEL              R4, 0, R5, R4, R0   # 0x2792
        MOVI             R14, 24   # 0x2796
        SHRI             R5, R3, 23   # 0x279a
        SUB              R4, R5, R4, R0   # 0x279e
        MOVI48           R5, 8388607   # 0x27a2
        C_AND            R3, R5   # 0x27a8
        ADDI             R6, R4, -127   # 0x27aa
        ANDI             R4, R6, 1   # 0x27ae
        SHLI             R4, R4, 23   # 0x27b2
        C_OR             R3, R4   # 0x27b6
        C_ADD            R3, R10   # 0x27b8
        RSQRT_F32        R4, R3, R0, R0   # 0x27ba
        FMUL             R5, R3, R4, R0   # 0x27be
        MOVI48           R0, 1056964608   # 0x27c2
        C_FMUL           R4, R0   # 0x27c8
        FNEG_F0          R8, R5, R0, R0   # 0x27ca
        FFMA_F0          R8, R8, R4, R0   # 0x27ce
        FFMA_ACC_F0      R5, R5, R8   # 0x27d2
        FNEG_F0          R9, R5, R0, R0   # 0x27d4
        FFMA_ACC_F0      R3, R9, R5   # 0x27d8
        FFMA_ACC_F0      R4, R4, R8   # 0x27da
        FFMA_F0          R8, R3, R4, R5   # 0x27dc
        FABS_F0          R3, R12, R0, R0   # 0x27e0
        MOVI48           R4, 1036831949   # 0x27e4
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x27ea
        MOVI             R7, 0   # 0x27ee
        SEL              R4, 0, R7, R10, R0   # 0x27f2
        SEL              R5, 0, R10, R7, R0   # 0x27f6
        LD_LOCAL         R10, 80   # 0x27fa
        FMUL             R3, R5, R10, R0   # 0x27fe
        LD_LOCAL         R0, 116   # 0x2802
        FMUL             R9, R4, R0, R0   # 0x2806
        FSUB             R3, R9, R3, R0   # 0x280a
        LD_LOCAL         R12, 120   # 0x280e
        C_FMUL           R4, R12   # 0x2812
        FMUL             R9, R10, R7, R0   # 0x2814
        FSUB             R4, R9, R4, R0   # 0x2818
        C_FMUL           R5, R12   # 0x281c
        FMUL             R9, R0, R7, R0   # 0x281e
        FSUB             R0, R5, R9, R0   # 0x2822
        ST_LOCAL         R0, 12   # 0x2826
        FMUL             R9, R0, R0, R0   # 0x282a
        FFMA_ACC_F0      R9, R4, R4   # 0x282e
        FFMA_ACC_F0      R9, R3, R3   # 0x2830
        FMUL             R10, R9, R13, R0   # 0x2832
        MOVI48           R5, 1065353216   # 0x2836
        MOVI48           R0, 8388608   # 0x283c
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x2842
        SEL              R10, 0, R10, R9, R0   # 0x2846
        MOVI             R0, 0   # 0x284a
        SEL              R12, 0, R14, R0, R0   # 0x284e
        SHRI             R13, R10, 23   # 0x2852
        SUB              R12, R13, R12, R0   # 0x2856
        MOVI48           R0, 8388607   # 0x285a
        AND              R13, R10, R0, R0   # 0x2860
        ADDI             R10, R12, -127   # 0x2864
        ANDI             R12, R10, 1   # 0x2868
        SHLI             R12, R12, 23   # 0x286c
        C_OR             R12, R13   # 0x2870
        C_ADD            R12, R5   # 0x2872
        RSQRT_F32        R13, R12, R0, R0   # 0x2874
        FMUL             R14, R12, R13, R0   # 0x2878
        MOVI48           R0, 1056964608   # 0x287c
        C_FMUL           R13, R0   # 0x2882
        FNEG_F0          R5, R14, R0, R0   # 0x2884
        FFMA_F0          R5, R5, R13, R0   # 0x2888
        FFMA_ACC_F0      R14, R14, R5   # 0x288c
        FNEG_F0          R7, R14, R0, R0   # 0x288e
        FFMA_F0          R7, R7, R14, R12   # 0x2892
        FFMA_F0          R5, R13, R5, R13   # 0x2896
        FFMA_F0          R5, R7, R5, R14   # 0x289a
        ANDI             R6, R6, 1022   # 0x289e
        SHLI             R6, R6, 22   # 0x28a2
        C_ADD            R8, R6   # 0x28a6
        MOVI48           R12, 2139095040   # 0x28a8
        SETP_EQ_NP       P0, R0, R11, R12   # 0x28ae
        MOV_P            R8, 0, R11, R0, R0   # 0x28b2
        MOVI48           R6, 2147483647   # 0x28b6
        AND              R13, R11, R6, R0   # 0x28bc
        ST_LOCAL         R13, 24   # 0x28c0
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x28c4
        MOV_P            R8, 0, R11, R0, R0   # 0x28c8
        SETP_LT_NPI      P0, R0, R11, 0   # 0x28cc
        SEL              R0, 0, R6, R8, R0   # 0x28d0
        SETP_NE_NPI      P0, R0, R13, 0   # 0x28d4
        MOV_P            R8, 0, R0, R0, R0   # 0x28d8
        ANDI             R0, R10, 1022   # 0x28dc
        SHLI             R0, R0, 22   # 0x28e0
        C_ADD            R0, R5   # 0x28e4
        SETP_EQ_NP       P0, R0, R9, R12   # 0x28e6
        MOV_P            R0, 0, R9, R0, R0   # 0x28ea
        AND              R5, R9, R6, R0   # 0x28ee
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x28f2
        MOV_P            R0, 0, R9, R0, R0   # 0x28f6
        SETP_LT_NPI      P0, R0, R9, 0   # 0x28fa
        SEL              R7, 0, R6, R0, R0   # 0x28fe
        SETP_NE_NPI      P0, R0, R5, 0   # 0x2902
        MOV_P            R0, 0, R7, R0, R0   # 0x2906
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x290a
        MOV_P            R0, 0, R6, R0, R0   # 0x290e
        AND              R9, R0, R6, R0   # 0x2912
        MOVI48           R5, 1266679808   # 0x2916
        FMUL             R5, R9, R5, R0   # 0x291c
        MOVI48           R6, 8388608   # 0x2920
        SETP_LT_U_NP     P1, R0, R9, R6   # 0x2926
        SEL              R12, 1, R5, R9, R0   # 0x292a
        MOVI48           R5, 8388607   # 0x292e
        C_AND            R5, R12   # 0x2934
        MOVI48           R6, 1065353216   # 0x2936
        C_OR             R5, R6   # 0x293c
        RCP_F32          R7, R5, R0, R0   # 0x293e
        FNEG_F0          R10, R5, R0, R0   # 0x2942
        FFMA_F0          R13, R10, R7, R6   # 0x2946
        FFMA_ACC_F0      R7, R7, R13   # 0x294a
        FFMA_F0          R13, R10, R7, R6   # 0x294c
        FFMA_ACC_F0      R7, R7, R13   # 0x2950
        FFMA_F0          R13, R10, R7, R6   # 0x2952
        FFMA_ACC_F0      R7, R13, R7   # 0x2956
        ADDI             R13, R7, -1   # 0x2958
        FSUB             R14, R7, R13, R0   # 0x295c
        MOVI48           R11, 1056964608   # 0x2960
        C_FMUL           R14, R11   # 0x2966
        FFMA_F0          R11, R10, R7, R6   # 0x2968
        FFMA_F0          R5, R5, R14, R11   # 0x296c
        ANDI             R14, R7, 1   # 0x2970
        SETP_NE_NPI      P0, R0, R14, 0   # 0x2974
        SEL              R14, 0, R13, R7, R0   # 0x2978
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x297c
        SEL              R6, 2, R14, R7, R0   # 0x2980
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x2984
        MOV_P            R6, 2, R13, R0, R0   # 0x2988
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x298c
        SEL              R5, 2, R6, R7, R0   # 0x2990
        ADDI             R6, R7, 1   # 0x2994
        FSUB             R7, R6, R7, R0   # 0x2998
        SEL              R13, 0, R6, R5, R0   # 0x299c
        MOVI48           R14, 1056964608   # 0x29a0
        C_FMUL           R7, R14   # 0x29a6
        FFMA_F0          R7, R10, R7, R11   # 0x29a8
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x29ac
        SEL              R13, 0, R13, R5, R0   # 0x29b0
        MOVI             R14, 0   # 0x29b4
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x29b8
        MOV_P            R13, 0, R6, R0, R0   # 0x29bc
        MOVI             R6, 0   # 0x29c0
        SETP_LT_F_NP     P0, R0, R6, R11   # 0x29c4
        MOV_P            R5, 0, R13, R0, R0   # 0x29c8
        SHRI             R6, R12, 23   # 0x29cc
        MOVI             R11, 24   # 0x29d0
        MOVI             R7, 0   # 0x29d4
        SEL              R7, 1, R11, R7, R0   # 0x29d8
        SUB              R6, R7, R6, R0   # 0x29dc
        SHRI             R7, R5, 23   # 0x29e0
        ADD              R12, R7, R6, R0   # 0x29e4
        MOVI48           R6, 4294967170   # 0x29e8
        C_SUB            R6, R12   # 0x29ee
        SETP_LT_NP       P0, R0, R11, R6   # 0x29f0
        ST_PRED_LOCAL    1, 32   # 0x29f4
        MOV_P            R6, 0, R11, R0, R0   # 0x29f8
        MOVI             R13, 1   # 0x29fc
        SHL              R7, R13, R6, R0   # 0x2a00
        ADDI             R7, R7, -1   # 0x2a04
        MOVI48           R14, 1065353216   # 0x2a08
        FFMA_F0          R11, R10, R5, R14   # 0x2a0e
        MOVI48           R10, 8388607   # 0x2a12
        C_AND            R5, R10   # 0x2a18
        MOVI48           R10, 8388608   # 0x2a1a
        C_OR             R10, R5   # 0x2a20
        C_AND            R7, R10   # 0x2a22
        C_SHR            R10, R6   # 0x2a24
        ADDI             R6, R6, -1   # 0x2a26
        SHL              R6, R13, R6, R0   # 0x2a2a
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x2a2e
        ST_PRED_LOCAL    1, 200   # 0x2a32
        SETP_EQ_NP       P2, R0, R7, R6   # 0x2a36
        SHLI             R6, R12, 23   # 0x2a3a
        C_OR             R5, R6   # 0x2a3e
        ANDI             R6, R10, 1   # 0x2a40
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2a44
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x2a48
        PAND             P0, 1, 0   # 0x2a4c
        MOVI             R6, 0   # 0x2a4e
        SETP_LT_F_NP     P1, R0, R6, R11   # 0x2a52
        POR              P0, 1, 0   # 0x2a56
        PAND             P0, 2, 0   # 0x2a58
        LD_PRED_LOCAL    2, 196   # 0x2a5a
        POR              P0, 1, 0   # 0x2a5e
        ADDI_P           R10, 0, R10, 1   # 0x2a60
        MOVI             R7, 0   # 0x2a64
        LD_PRED_LOCAL    1, 32   # 0x2a68
        MOV_P            R10, 0, R7, R0, R0   # 0x2a6c
        C_ADD            R5, R14   # 0x2a70
        MOVI48           R6, 4294967169   # 0x2a72
        SETP_LT_NP       P0, R0, R6, R12   # 0x2a78
        MOV_P            R10, 0, R5, R0, R0   # 0x2a7c
        MOVI             R5, 127   # 0x2a80
        SETP_LT_NP       P0, R0, R5, R12   # 0x2a84
        MOVI48           R12, 2147483647   # 0x2a88
        MOVI48           R6, 2139095040   # 0x2a8e
        MOV_P            R10, 0, R6, R0, R0   # 0x2a94
        SETP_EQ_NP       P0, R0, R9, R6   # 0x2a98
        MOV_P            R10, 0, R7, R0, R0   # 0x2a9c
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2aa0
        MOV_P            R10, 0, R6, R0, R0   # 0x2aa4
        MOVI48           R5, 2147483648   # 0x2aa8
        C_AND            R0, R5   # 0x2aae
        C_OR             R0, R10   # 0x2ab0
        SETP_LT_U_NP     P0, R0, R6, R9   # 0x2ab2
        MOVI48           R13, 2139095040   # 0x2ab6
        MOV_P            R0, 0, R12, R0, R0   # 0x2abc
        C_FMUL           R3, R0   # 0x2ac0
        C_FMUL           R4, R0   # 0x2ac2
        LD_LOCAL         R5, 12   # 0x2ac4
        C_FMUL           R0, R5   # 0x2ac8
        LD_LOCAL         R11, 116   # 0x2aca
        FMUL             R5, R11, R0, R0   # 0x2ace
        LD_LOCAL         R7, 80   # 0x2ad2
        FMUL             R6, R7, R4, R0   # 0x2ad6
        FSUB             R5, R6, R5, R0   # 0x2ada
        FMUL             R6, R7, R3, R0   # 0x2ade
        C_MOV            R10, R7   # 0x2ae2
        LD_LOCAL         R9, 120   # 0x2ae4
        FMUL             R7, R9, R0, R0   # 0x2ae8
        FSUB             R6, R7, R6, R0   # 0x2aec
        FMUL             R7, R9, R4, R0   # 0x2af0
        C_MOV            R14, R9   # 0x2af4
        FMUL             R9, R11, R3, R0   # 0x2af6
        FSUB             R7, R9, R7, R0   # 0x2afa
        C_FMUL           R3, R2   # 0x2afe
        C_FMUL           R4, R2   # 0x2b00
        C_FMUL           R0, R2   # 0x2b02
        FFMA_ACC_F0      R0, R7, R1   # 0x2b04
        FFMA_F0          R2, R6, R1, R4   # 0x2b06
        FFMA_F0          R1, R5, R1, R3   # 0x2b0a
        MOVI48           R3, 953267991   # 0x2b0e
        LD_LOCAL         R4, 48   # 0x2b14
        FFMA_ACC_F0      R4, R14, R3   # 0x2b18
        ST_LOCAL         R4, 12   # 0x2b1a
        LD_LOCAL         R4, 76   # 0x2b1e
        FFMA_ACC_F0      R4, R11, R3   # 0x2b22
        ST_LOCAL         R4, 16   # 0x2b24
        LD_LOCAL         R4, 72   # 0x2b28
        FFMA_F0          R3, R10, R3, R4   # 0x2b2c
        ST_LOCAL         R3, 20   # 0x2b30
        LD_LOCAL         R3, 24   # 0x2b34
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x2b38
        MOV_P            R8, 0, R12, R0, R0   # 0x2b3c
        FFMA_ACC_F0      R1, R14, R8   # 0x2b40
        FFMA_F0          R11, R11, R8, R2   # 0x2b42
        FFMA_ACC_F0      R0, R10, R8   # 0x2b46
        ST_LOCAL         R0, 24   # 0x2b48
        FMUL             R0, R0, R0, R0   # 0x2b4c
        FFMA_ACC_F0      R0, R11, R11   # 0x2b50
        FFMA_F0          R4, R1, R1, R0   # 0x2b52
        MOVI48           R10, 1266679808   # 0x2b56
        FMUL             R0, R4, R10, R0   # 0x2b5c
        MOVI48           R9, 8388608   # 0x2b60
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x2b66
        SEL              R0, 0, R0, R4, R0   # 0x2b6a
        MOVI             R2, 24   # 0x2b6e
        MOVI             R3, 0   # 0x2b72
        SEL              R2, 0, R2, R3, R0   # 0x2b76
        SHRI             R3, R0, 23   # 0x2b7a
        SUB              R2, R3, R2, R0   # 0x2b7e
        MOVI48           R8, 8388607   # 0x2b82
        C_AND            R0, R8   # 0x2b88
        ADDI             R2, R2, -127   # 0x2b8a
        ANDI             R3, R2, 1   # 0x2b8e
        SHLI             R3, R3, 23   # 0x2b92
        C_OR             R0, R3   # 0x2b96
        MOVI48           R3, 1065353216   # 0x2b98
        C_ADD            R0, R3   # 0x2b9e
        RSQRT_F32        R3, R0, R0, R0   # 0x2ba0
        FMUL             R5, R0, R3, R0   # 0x2ba4
        MOVI48           R7, 1056964608   # 0x2ba8
        C_FMUL           R3, R7   # 0x2bae
        FNEG_F0          R6, R5, R0, R0   # 0x2bb0
        FFMA_F0          R6, R6, R3, R7   # 0x2bb4
        MOVI48           R14, 1056964608   # 0x2bb8
        FFMA_ACC_F0      R5, R5, R6   # 0x2bbe
        FNEG_F0          R7, R5, R0, R0   # 0x2bc0
        FFMA_ACC_F0      R0, R7, R5   # 0x2bc4
        FFMA_ACC_F0      R3, R3, R6   # 0x2bc6
        FFMA_F0          R0, R0, R3, R5   # 0x2bc8
        ANDI             R2, R2, 1022   # 0x2bcc
        SHLI             R2, R2, 22   # 0x2bd0
        C_ADD            R0, R2   # 0x2bd4
        SETP_EQ_NP       P0, R0, R4, R13   # 0x2bd6
        MOV_P            R0, 0, R4, R0, R0   # 0x2bda
        MOVI48           R5, 2147483647   # 0x2bde
        AND              R2, R4, R5, R0   # 0x2be4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2be8
        MOV_P            R0, 0, R4, R0, R0   # 0x2bec
        SETP_LT_NPI      P0, R0, R4, 0   # 0x2bf0
        SEL              R3, 0, R5, R0, R0   # 0x2bf4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2bf8
        MOV_P            R0, 0, R3, R0, R0   # 0x2bfc
        SETP_LT_U_NP     P0, R0, R13, R2   # 0x2c00
        MOV_P            R0, 0, R5, R0, R0   # 0x2c04
        AND              R4, R0, R5, R0   # 0x2c08
        FMUL             R2, R4, R10, R0   # 0x2c0c
        SETP_LT_U_NP     P1, R0, R4, R9   # 0x2c10
        SEL              R6, 1, R2, R4, R0   # 0x2c14
        AND              R2, R6, R8, R0   # 0x2c18
        MOVI48           R9, 1065353216   # 0x2c1c
        C_OR             R2, R9   # 0x2c22
        RCP_F32          R3, R2, R0, R0   # 0x2c24
        FNEG_F0          R5, R2, R0, R0   # 0x2c28
        FFMA_F0          R7, R5, R3, R9   # 0x2c2c
        FFMA_ACC_F0      R3, R3, R7   # 0x2c30
        FFMA_F0          R7, R5, R3, R9   # 0x2c32
        FFMA_ACC_F0      R3, R3, R7   # 0x2c36
        FFMA_F0          R7, R5, R3, R9   # 0x2c38
        FFMA_ACC_F0      R3, R7, R3   # 0x2c3c
        ADDI             R7, R3, -1   # 0x2c3e
        FSUB             R8, R3, R7, R0   # 0x2c42
        C_FMUL           R8, R14   # 0x2c46
        FFMA_ACC_F0      R9, R5, R3   # 0x2c48
        FFMA_F0          R2, R2, R8, R9   # 0x2c4a
        ANDI             R8, R3, 1   # 0x2c4e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x2c52
        SEL              R8, 0, R7, R3, R0   # 0x2c56
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2c5a
        SEL              R8, 2, R8, R3, R0   # 0x2c5e
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2c62
        MOV_P            R8, 2, R7, R0, R0   # 0x2c66
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2c6a
        SEL              R2, 2, R8, R3, R0   # 0x2c6e
        ADDI             R7, R3, 1   # 0x2c72
        FSUB             R3, R7, R3, R0   # 0x2c76
        C_FMUL           R3, R14   # 0x2c7a
        SEL              R8, 0, R7, R2, R0   # 0x2c7c
        FFMA_F0          R3, R5, R3, R9   # 0x2c80
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x2c84
        SEL              R8, 0, R8, R2, R0   # 0x2c88
        MOVI             R10, 0   # 0x2c8c
        SETP_LT_F_NP     P0, R0, R10, R3   # 0x2c90
        MOV_P            R8, 0, R7, R0, R0   # 0x2c94
        MOVI             R3, 0   # 0x2c98
        SETP_LT_F_NP     P0, R0, R3, R9   # 0x2c9c
        MOV_P            R2, 0, R8, R0, R0   # 0x2ca0
        SHRI             R3, R6, 23   # 0x2ca4
        MOVI             R7, 24   # 0x2ca8
        MOVI             R12, 0   # 0x2cac
        SEL              R6, 1, R7, R12, R0   # 0x2cb0
        SUB              R3, R6, R3, R0   # 0x2cb4
        SHRI             R6, R2, 23   # 0x2cb8
        C_ADD            R6, R3   # 0x2cbc
        MOVI48           R3, 4294967170   # 0x2cbe
        C_SUB            R3, R6   # 0x2cc4
        SETP_LT_NP       P0, R0, R7, R3   # 0x2cc6
        ST_PRED_LOCAL    1, 32   # 0x2cca
        MOVI             R7, 24   # 0x2cce
        MOV_P            R3, 0, R7, R0, R0   # 0x2cd2
        MOVI48           R7, 1065353216   # 0x2cd6
        FFMA_ACC_F0      R7, R5, R2   # 0x2cdc
        MOVI48           R13, 1065353216   # 0x2cde
        MOVI48           R5, 8388607   # 0x2ce4
        C_AND            R2, R5   # 0x2cea
        ADDI             R5, R3, -1   # 0x2cec
        MOVI             R9, 1   # 0x2cf0
        SHL              R8, R9, R5, R0   # 0x2cf4
        C_SHL            R9, R3   # 0x2cf8
        MOVI48           R14, 8388608   # 0x2cfa
        OR               R10, R2, R14, R0   # 0x2d00
        SHR              R5, R10, R3, R0   # 0x2d04
        ADDI             R3, R9, -1   # 0x2d08
        C_AND            R3, R10   # 0x2d0c
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2d0e
        ST_PRED_LOCAL    1, 200   # 0x2d12
        SETP_EQ_NP       P0, R0, R3, R8   # 0x2d16
        ST_PRED_LOCAL    1, 204   # 0x2d1a
        SHLI             R3, R6, 23   # 0x2d1e
        C_OR             R2, R3   # 0x2d22
        ANDI             R3, R5, 1   # 0x2d24
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2d28
        MOVI             R3, 0   # 0x2d2c
        SETP_LT_F_NP     P1, R0, R3, R7   # 0x2d30
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2d34
        PAND             P0, 2, 0   # 0x2d38
        POR              P0, 1, 0   # 0x2d3a
        LD_PRED_LOCAL    2, 200   # 0x2d3c
        PAND             P0, 1, 0   # 0x2d40
        C_ADD            R2, R13   # 0x2d42
        LD_PRED_LOCAL    2, 196   # 0x2d44
        POR              P0, 1, 0   # 0x2d48
        ADDI_P           R5, 0, R5, 1   # 0x2d4a
        LD_PRED_LOCAL    1, 32   # 0x2d4e
        MOV_P            R5, 0, R12, R0, R0   # 0x2d52
        MOVI48           R3, 4294967169   # 0x2d56
        SETP_LT_NP       P0, R0, R3, R6   # 0x2d5c
        MOV_P            R5, 0, R2, R0, R0   # 0x2d60
        MOVI             R2, 127   # 0x2d64
        SETP_LT_NP       P0, R0, R2, R6   # 0x2d68
        MOVI             R6, 0   # 0x2d6c
        MOVI48           R3, 2139095040   # 0x2d70
        MOV_P            R5, 0, R3, R0, R0   # 0x2d76
        SETP_EQ_NP       P0, R0, R4, R3   # 0x2d7a
        MOV_P            R5, 0, R6, R0, R0   # 0x2d7e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x2d82
        MOV_P            R5, 0, R3, R0, R0   # 0x2d86
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x2d8a
        MOVI48           R2, 2147483648   # 0x2d8e
        C_AND            R0, R2   # 0x2d94
        C_OR             R0, R5   # 0x2d96
        MOVI48           R5, 1056964608   # 0x2d98
        MOVI48           R2, 2147483647   # 0x2d9e
        MOV_P            R0, 0, R2, R0, R0   # 0x2da4
        C_FMUL           R1, R0   # 0x2da8
        ST_LOCAL         R1, 28   # 0x2daa
        C_FMUL           R11, R0   # 0x2dae
        ST_LOCAL         R11, 36   # 0x2db0
        LD_LOCAL         R1, 24   # 0x2db4
        C_FMUL           R0, R1   # 0x2db8
        ST_LOCAL         R0, 24   # 0x2dba
        MOVI48           R1, 8388607   # 0x2dbe
        LD_LOCAL         R2, 104   # 0x2dc4
        LD_LOCAL         R3, 108   # 0x2dc8
        LD_LOCAL         R4, 112   # 0x2dcc
        LD_LOCAL         R10, 84   # 0x2dd0
        LD_LOCAL         R11, 88   # 0x2dd4
        LD_LOCAL         R13, 56   # 0x2dd8
        LD_LOCAL         R9, 124   # 0x2ddc
        BRA              L38ac   # 0x2de0
L2de4:  ST_LOCAL         R8, 96   # 0x2de4
        MOVI48           R0, 953267991   # 0x2de8
        LD_LOCAL         R2, 120   # 0x2dee
        FFMA_F0          R2, R2, R0, R5   # 0x2df2
        ST_LOCAL         R2, 12   # 0x2df6
        LD_LOCAL         R2, 76   # 0x2dfa
        LD_LOCAL         R5, 116   # 0x2dfe
        FFMA_ACC_F0      R2, R5, R0   # 0x2e02
        ST_LOCAL         R2, 16   # 0x2e04
        LD_LOCAL         R2, 72   # 0x2e08
        LD_LOCAL         R5, 80   # 0x2e0c
        FFMA_F0          R0, R5, R0, R2   # 0x2e10
        ST_LOCAL         R0, 20   # 0x2e14
        MOVI48           R0, 3221225472   # 0x2e18
        C_FMUL           R1, R0   # 0x2e1e
        LD_LOCAL         R0, 28   # 0x2e20
        FFMA_ACC_F0      R0, R3, R1   # 0x2e24
        ST_LOCAL         R0, 28   # 0x2e26
        LD_LOCAL         R0, 36   # 0x2e2a
        FFMA_ACC_F0      R0, R14, R1   # 0x2e2e
        ST_LOCAL         R0, 36   # 0x2e30
        FFMA_ACC_F0      R4, R12, R1   # 0x2e34
        ST_LOCAL         R4, 24   # 0x2e36
        MOVI             R6, 0   # 0x2e3a
        MOVI48           R14, 8388608   # 0x2e3e
        MOVI48           R1, 8388607   # 0x2e44
        MOVI48           R5, 1056964608   # 0x2e4a
        LD_LOCAL         R2, 104   # 0x2e50
        LD_LOCAL         R3, 108   # 0x2e54
        LD_LOCAL         R4, 112   # 0x2e58
        BRA              L38ac   # 0x2e5c
L2e60:  MOVI48           R14, 8388608   # 0x2e60
        MOVI48           R1, 8388607   # 0x2e66
        MOVI48           R5, 1056964608   # 0x2e6c
        LD_LOCAL         R2, 104   # 0x2e72
        LD_LOCAL         R3, 108   # 0x2e76
        LD_LOCAL         R4, 112   # 0x2e7a
        LD_LOCAL         R6, 144   # 0x2e7e
        BRA              L38ac   # 0x2e82
L2e86:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2e86
        MOVI48           R0, 1055100474   # 0x2e8a
        MOVI48           R2, 1074790400   # 0x2e90
        SEL              R0, 0, R0, R2, R0   # 0x2e96
        LD_LOCAL         R5, 80   # 0x2e9a
        FMUL             R2, R4, R5, R0   # 0x2e9e
        LD_LOCAL         R13, 36   # 0x2ea2
        LD_LOCAL         R9, 116   # 0x2ea6
        FFMA_ACC_F0      R2, R13, R9   # 0x2eaa
        LD_LOCAL         R6, 28   # 0x2eac
        LD_LOCAL         R3, 120   # 0x2eb0
        FFMA_F0          R7, R6, R3, R2   # 0x2eb4
        C_MOV            R2, R3   # 0x2eb8
        MOVI48           R3, 3221225472   # 0x2eba
        FMUL             R3, R1, R3, R0   # 0x2ec0
        LD_LOCAL         R10, 64   # 0x2ec4
        FFMA_F0          R10, R10, R3, R6   # 0x2ec8
        ST_LOCAL         R10, 52   # 0x2ecc
        FFMA_F0          R10, R14, R3, R13   # 0x2ed0
        ST_LOCAL         R10, 148   # 0x2ed4
        FFMA_F0          R3, R12, R3, R4   # 0x2ed8
        ST_LOCAL         R3, 140   # 0x2edc
        C_MOV            R14, R7   # 0x2ee0
        FMUL             R3, R7, R7, R0   # 0x2ee2
        MOVI48           R10, 1065353216   # 0x2ee6
        FSUB             R3, R10, R3, R0   # 0x2eec
        C_FMUL           R3, R0   # 0x2ef0
        FSUB             R3, R10, R3, R0   # 0x2ef2
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x2ef6
        PXOR             P0, 0, 1   # 0x2efa
        ST_LOCAL         R8, 96   # 0x2efc
        ST_LOCAL         R3, 144   # 0x2f00
        BRA_PRED         4, L357e   # 0x2f04
        LD_LOCAL         R0, 140   # 0x2f08
        LD_LOCAL         R0, 52   # 0x2f0c
        LD_LOCAL         R0, 48   # 0x2f10
        LD_LOCAL         R0, 56   # 0x2f14
        ST_LOCAL         R11, 88   # 0x2f18
        LD_LOCAL         R0, 84   # 0x2f1c
        MOVI48           R0, 1266679808   # 0x2f20
        FMUL             R0, R3, R0, R0   # 0x2f26
        MOVI48           R2, 8388608   # 0x2f2a
        C_MOV            R9, R3   # 0x2f30
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x2f32
        SEL              R0, 0, R0, R9, R0   # 0x2f36
        MOVI             R3, 24   # 0x2f3a
        MOVI             R2, 0   # 0x2f3e
        SEL              R3, 0, R3, R2, R0   # 0x2f42
        C_MOV            R10, R4   # 0x2f46
        SHRI             R4, R0, 23   # 0x2f48
        SUB              R3, R4, R3, R0   # 0x2f4c
        MOVI48           R4, 8388607   # 0x2f50
        C_AND            R0, R4   # 0x2f56
        ADDI             R3, R3, -127   # 0x2f58
        ANDI             R4, R3, 1   # 0x2f5c
        SHLI             R4, R4, 23   # 0x2f60
        C_OR             R0, R4   # 0x2f64
        MOVI48           R12, 1065353216   # 0x2f66
        C_ADD            R0, R12   # 0x2f6c
        RSQRT_F32        R4, R0, R0, R0   # 0x2f6e
        FMUL             R5, R0, R4, R0   # 0x2f72
        MOVI48           R2, 1056964608   # 0x2f76
        C_FMUL           R4, R2   # 0x2f7c
        C_MOV            R11, R6   # 0x2f7e
        FNEG_F0          R6, R5, R0, R0   # 0x2f80
        FFMA_F0          R6, R6, R4, R2   # 0x2f84
        FFMA_ACC_F0      R5, R5, R6   # 0x2f88
        FNEG_F0          R7, R5, R0, R0   # 0x2f8a
        FFMA_ACC_F0      R0, R7, R5   # 0x2f8e
        FFMA_ACC_F0      R4, R4, R6   # 0x2f90
        FFMA_F0          R0, R0, R4, R5   # 0x2f92
        ANDI             R3, R3, 1022   # 0x2f96
        SHLI             R3, R3, 22   # 0x2f9a
        C_ADD            R0, R3   # 0x2f9e
        MOVI48           R13, 2139095040   # 0x2fa0
        SETP_EQ_NP       P0, R0, R9, R13   # 0x2fa6
        MOV_P            R0, 0, R9, R0, R0   # 0x2faa
        MOVI48           R2, 2147483647   # 0x2fae
        AND              R3, R9, R2, R0   # 0x2fb4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2fb8
        MOV_P            R0, 0, R9, R0, R0   # 0x2fbc
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2fc0
        SEL              R4, 0, R2, R0, R0   # 0x2fc4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2fc8
        MOV_P            R0, 0, R4, R0, R0   # 0x2fcc
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2fd0
        MOVI48           R1, 1059760811   # 0x2fd4
        MOVI48           R4, 1069547520   # 0x2fda
        SEL              R1, 0, R1, R4, R0   # 0x2fe0
        POR              P2, 0, 0   # 0x2fe4
        ST_PRED_LOCAL    4, 24   # 0x2fe6
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x2fea
        MOV_P            R0, 0, R2, R0, R0   # 0x2fee
        C_FMUL           R10, R1   # 0x2ff2
        LD_LOCAL         R3, 36   # 0x2ff4
        C_FMUL           R3, R1   # 0x2ff8
        C_FMUL           R11, R1   # 0x2ffa
        ST_LOCAL         R14, 12   # 0x2ffc
        C_FMUL           R1, R14   # 0x3000
        C_FADD           R1, R0   # 0x3002
        FNEG_F0          R0, R1, R0, R0   # 0x3004
        MOV_P            R0, 2, R1, R0, R0   # 0x3008
        LD_LOCAL         R1, 64   # 0x300c
        FMUL             R1, R1, R0, R0   # 0x3010
        FSUB             R4, R11, R1, R0   # 0x3014
        ST_LOCAL         R4, 16   # 0x3018
        LD_LOCAL         R14, 68   # 0x301c
        FMUL             R1, R14, R0, R0   # 0x3020
        FSUB             R3, R3, R1, R0   # 0x3024
        MOVI48           R5, 8388607   # 0x3028
        LD_LOCAL         R1, 100   # 0x302e
        C_FMUL           R0, R1   # 0x3032
        FSUB             R1, R10, R0, R0   # 0x3034
        FMUL             R0, R1, R1, R0   # 0x3038
        FFMA_ACC_F0      R0, R3, R3   # 0x303c
        FFMA_F0          R4, R4, R4, R0   # 0x303e
        MOVI48           R11, 1266679808   # 0x3042
        FMUL             R0, R4, R11, R0   # 0x3048
        MOVI48           R6, 8388608   # 0x304c
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x3052
        SEL              R0, 0, R0, R4, R0   # 0x3056
        MOVI             R6, 24   # 0x305a
        MOVI             R7, 0   # 0x305e
        SEL              R6, 0, R6, R7, R0   # 0x3062
        SHRI             R7, R0, 23   # 0x3066
        SUB              R6, R7, R6, R0   # 0x306a
        C_AND            R0, R5   # 0x306e
        ADDI             R6, R6, -127   # 0x3070
        ANDI             R7, R6, 1   # 0x3074
        SHLI             R7, R7, 23   # 0x3078
        C_OR             R0, R7   # 0x307c
        C_ADD            R0, R12   # 0x307e
        RSQRT_F32        R7, R0, R0, R0   # 0x3080
        FMUL             R8, R0, R7, R0   # 0x3084
        MOVI48           R5, 1056964608   # 0x3088
        C_FMUL           R7, R5   # 0x308e
        FNEG_F0          R9, R8, R0, R0   # 0x3090
        FFMA_F0          R9, R9, R7, R5   # 0x3094
        FFMA_ACC_F0      R8, R8, R9   # 0x3098
        FNEG_F0          R10, R8, R0, R0   # 0x309a
        FFMA_ACC_F0      R0, R10, R8   # 0x309e
        FFMA_ACC_F0      R7, R7, R9   # 0x30a0
        FFMA_F0          R0, R0, R7, R8   # 0x30a2
        ANDI             R6, R6, 1022   # 0x30a6
        SHLI             R6, R6, 22   # 0x30aa
        C_ADD            R0, R6   # 0x30ae
        SETP_EQ_NP       P0, R0, R4, R13   # 0x30b0
        MOV_P            R0, 0, R4, R0, R0   # 0x30b4
        AND              R6, R4, R2, R0   # 0x30b8
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x30bc
        MOV_P            R0, 0, R4, R0, R0   # 0x30c0
        SETP_LT_NPI      P0, R0, R4, 0   # 0x30c4
        SEL              R4, 0, R2, R0, R0   # 0x30c8
        SETP_NE_NPI      P0, R0, R6, 0   # 0x30cc
        MOV_P            R0, 0, R4, R0, R0   # 0x30d0
        SETP_LT_U_NP     P0, R0, R13, R6   # 0x30d4
        MOV_P            R0, 0, R2, R0, R0   # 0x30d8
        AND              R4, R0, R2, R0   # 0x30dc
        FMUL             R6, R4, R11, R0   # 0x30e0
        MOVI48           R2, 8388608   # 0x30e4
        SETP_LT_U_NP     P2, R0, R4, R2   # 0x30ea
        SEL              R8, 2, R6, R4, R0   # 0x30ee
        MOVI48           R2, 8388607   # 0x30f2
        AND              R6, R8, R2, R0   # 0x30f8
        MOVI48           R2, 1065353216   # 0x30fc
        OR               R7, R6, R2, R0   # 0x3102
        RCP_F32          R9, R7, R0, R0   # 0x3106
        FNEG_F0          R6, R7, R0, R0   # 0x310a
        FFMA_F0          R10, R6, R9, R2   # 0x310e
        FFMA_ACC_F0      R9, R9, R10   # 0x3112
        FFMA_F0          R10, R6, R9, R2   # 0x3114
        FFMA_ACC_F0      R9, R9, R10   # 0x3118
        FFMA_F0          R10, R6, R9, R2   # 0x311a
        FFMA_F0          R10, R10, R9, R9   # 0x311e
        ADDI             R9, R10, -1   # 0x3122
        FSUB             R11, R10, R9, R0   # 0x3126
        C_FMUL           R11, R5   # 0x312a
        FFMA_F0          R12, R6, R10, R2   # 0x312c
        FFMA_F0          R7, R7, R11, R12   # 0x3130
        ANDI             R11, R10, 1   # 0x3134
        SETP_NE_NPI      P0, R0, R11, 0   # 0x3138
        SEL              R11, 0, R9, R10, R0   # 0x313c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x3140
        SEL              R11, 1, R11, R10, R0   # 0x3144
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x3148
        MOV_P            R11, 1, R9, R0, R0   # 0x314c
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x3150
        SEL              R9, 1, R11, R10, R0   # 0x3154
        ADDI             R7, R10, 1   # 0x3158
        FSUB             R10, R7, R10, R0   # 0x315c
        SEL              R11, 0, R7, R9, R0   # 0x3160
        C_FMUL           R10, R5   # 0x3164
        FFMA_F0          R10, R6, R10, R12   # 0x3166
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x316a
        SEL              R11, 0, R11, R9, R0   # 0x316e
        MOVI             R2, 0   # 0x3172
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x3176
        MOV_P            R11, 0, R7, R0, R0   # 0x317a
        SETP_LT_F_NP     P0, R0, R2, R12   # 0x317e
        MOV_P            R9, 0, R11, R0, R0   # 0x3182
        SHRI             R7, R8, 23   # 0x3186
        MOVI             R5, 24   # 0x318a
        SEL              R8, 2, R5, R2, R0   # 0x318e
        SUB              R7, R8, R7, R0   # 0x3192
        SHRI             R8, R9, 23   # 0x3196
        ADD              R10, R8, R7, R0   # 0x319a
        MOVI48           R7, 4294967170   # 0x319e
        C_SUB            R7, R10   # 0x31a4
        SETP_LT_NP       P0, R0, R5, R7   # 0x31a6
        ST_PRED_LOCAL    1, 200   # 0x31aa
        MOVI             R2, 24   # 0x31ae
        MOV_P            R7, 0, R2, R0, R0   # 0x31b2
        ADDI             R8, R7, -1   # 0x31b6
        MOVI             R2, 1   # 0x31ba
        SHL              R11, R2, R8, R0   # 0x31be
        SHL              R12, R2, R7, R0   # 0x31c2
        MOVI48           R2, 8388607   # 0x31c6
        AND              R13, R9, R2, R0   # 0x31cc
        C_MOV            R5, R14   # 0x31d0
        MOVI48           R2, 8388608   # 0x31d2
        OR               R14, R13, R2, R0   # 0x31d8
        SHR              R8, R14, R7, R0   # 0x31dc
        ADDI             R7, R12, -1   # 0x31e0
        C_AND            R7, R14   # 0x31e4
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x31e6
        ST_PRED_LOCAL    1, 204   # 0x31ea
        MOVI48           R12, 2147483647   # 0x31ee
        SETP_EQ_NP       P0, R0, R7, R11   # 0x31f4
        ST_PRED_LOCAL    1, 208   # 0x31f8
        SHLI             R7, R10, 23   # 0x31fc
        C_OR             R7, R13   # 0x3200
        MOVI48           R2, 1065353216   # 0x3202
        FFMA_F0          R6, R6, R9, R2   # 0x3208
        ANDI             R9, R8, 1   # 0x320c
        SETP_NE_NPI      P0, R0, R9, 0   # 0x3210
        MOVI             R11, 0   # 0x3214
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x3218
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x321c
        PAND             P0, 2, 0   # 0x3220
        POR              P0, 1, 0   # 0x3222
        LD_PRED_LOCAL    2, 204   # 0x3224
        PAND             P0, 1, 0   # 0x3228
        ADD              R6, R7, R2, R0   # 0x322a
        MOVI48           R9, 1065353216   # 0x322e
        LD_PRED_LOCAL    2, 200   # 0x3234
        POR              P0, 1, 0   # 0x3238
        ADDI_P           R8, 0, R8, 1   # 0x323a
        LD_PRED_LOCAL    1, 200   # 0x323e
        MOV_P            R8, 0, R11, R0, R0   # 0x3242
        MOVI48           R2, 4294967169   # 0x3246
        SETP_LT_NP       P0, R0, R2, R10   # 0x324c
        MOV_P            R8, 0, R6, R0, R0   # 0x3250
        MOVI             R2, 127   # 0x3254
        SETP_LT_NP       P0, R0, R2, R10   # 0x3258
        MOVI48           R2, 2139095040   # 0x325c
        MOV_P            R8, 0, R2, R0, R0   # 0x3262
        SETP_EQ_NP       P0, R0, R4, R2   # 0x3266
        MOV_P            R8, 0, R11, R0, R0   # 0x326a
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x326e
        MOV_P            R8, 0, R2, R0, R0   # 0x3272
        SETP_LT_U_NP     P0, R0, R2, R4   # 0x3276
        MOVI48           R2, 2147483648   # 0x327a
        C_AND            R0, R2   # 0x3280
        OR               R4, R8, R0, R0   # 0x3282
        MOV_P            R4, 0, R12, R0, R0   # 0x3286
        C_FMUL           R3, R4   # 0x328a
        C_FMUL           R1, R4   # 0x328c
        ST_LOCAL         R1, 28   # 0x328e
        LD_LOCAL         R0, 100   # 0x3292
        FMUL             R0, R0, R1, R0   # 0x3296
        ST_LOCAL         R3, 24   # 0x329a
        FFMA_ACC_F0      R0, R3, R5   # 0x329e
        LD_LOCAL         R1, 16   # 0x32a0
        C_FMUL           R4, R1   # 0x32a4
        LD_LOCAL         R1, 64   # 0x32a6
        FFMA_ACC_F0      R0, R4, R1   # 0x32aa
        LD_LOCAL         R1, 12   # 0x32ac
        FNEG_F0          R2, R1, R0, R0   # 0x32b0
        LD_PRED_LOCAL    1, 32   # 0x32b4
        MOV_P            R0, 0, R2, R0, R0   # 0x32b8
        LD_LOCAL         R1, 96   # 0x32bc
        SHLI             R2, R1, 13   # 0x32c0
        C_XOR            R2, R1   # 0x32c4
        SHRI             R3, R2, 17   # 0x32c6
        C_XOR            R2, R3   # 0x32ca
        SHLI             R3, R2, 5   # 0x32cc
        XOR              R1, R3, R2, R0   # 0x32d0
        ST_LOCAL         R1, 96   # 0x32d4
        SHRI             R2, R1, 8   # 0x32d8
        CVT_F32_U32      R2, R2, R0, R0   # 0x32dc
        MOVI48           R3, 864026624   # 0x32e0
        C_FMUL           R2, R3   # 0x32e6
        FSUB             R0, R9, R0, R0   # 0x32e8
        FMUL             R6, R0, R0, R0   # 0x32ec
        MOVI48           R3, 1064682127   # 0x32f0
        FMUL             R3, R6, R3, R0   # 0x32f6
        C_FMUL           R6, R3   # 0x32fa
        C_FMUL           R6, R0   # 0x32fc
        MOVI48           R0, 1025758986   # 0x32fe
        C_FADD           R6, R0   # 0x3304
        MOVI48           R0, 1056964608   # 0x3306
        FMUL             R8, R6, R0, R0   # 0x330c
        MOVI48           R0, 1048576000   # 0x3310
        C_FADD           R8, R0   # 0x3316
        SETP_LT_F_NP     P0, R0, R2, R8   # 0x3318
        LD_PRED_LOCAL    2, 192   # 0x331c
        PXOR             P0, 0, 1   # 0x3320
        BRA_PRED         0, L35de   # 0x3322
        MOVI48           R0, 953267991   # 0x3326
        LD_LOCAL         R1, 48   # 0x332c
        LD_LOCAL         R2, 120   # 0x3330
        FFMA_ACC_F0      R1, R2, R0   # 0x3334
        ST_LOCAL         R1, 12   # 0x3336
        LD_LOCAL         R1, 76   # 0x333a
        LD_LOCAL         R2, 116   # 0x333e
        FFMA_ACC_F0      R1, R2, R0   # 0x3342
        ST_LOCAL         R1, 16   # 0x3344
        LD_LOCAL         R1, 72   # 0x3348
        LD_LOCAL         R2, 80   # 0x334c
        FFMA_F0          R0, R2, R0, R1   # 0x3350
        ST_LOCAL         R0, 20   # 0x3354
        FABS_F0          R0, R8, R0, R0   # 0x3358
        MOVI48           R7, 1266679808   # 0x335c
        C_FMUL           R0, R7   # 0x3362
        MOVI48           R3, 8388607   # 0x3364
        AND              R1, R8, R12, R0   # 0x336a
        MOVI48           R2, 8388608   # 0x336e
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x3374
        ST_PRED_LOCAL    1, 32   # 0x3378
        MOVI48           R9, 8388608   # 0x337c
        SEL              R5, 0, R0, R1, R0   # 0x3382
        AND              R0, R5, R3, R0   # 0x3386
        MOVI48           R13, 8388607   # 0x338a
        MOVI48           R11, 1065353216   # 0x3390
        OR               R2, R0, R11, R0   # 0x3396
        RCP_F32          R0, R2, R0, R0   # 0x339a
        FNEG_F0          R4, R2, R0, R0   # 0x339e
        FFMA_F0          R3, R4, R0, R11   # 0x33a2
        FFMA_ACC_F0      R0, R0, R3   # 0x33a6
        FABS_F0          R3, R6, R0, R0   # 0x33a8
        C_FMUL           R3, R7   # 0x33ac
        FFMA_F0          R7, R4, R0, R11   # 0x33ae
        FFMA_F0          R10, R0, R7, R0   # 0x33b2
        AND              R0, R6, R12, R0   # 0x33b6
        SETP_LT_U_NP     P2, R0, R0, R9   # 0x33ba
        SEL              R9, 2, R3, R0, R0   # 0x33be
        AND              R3, R9, R13, R0   # 0x33c2
        OR               R7, R3, R11, R0   # 0x33c6
        FMUL             R3, R7, R10, R0   # 0x33ca
        FFMA_F0          R11, R4, R3, R7   # 0x33ce
        FFMA_ACC_F0      R3, R11, R10   # 0x33d2
        ADDI             R10, R3, -1   # 0x33d4
        FSUB             R11, R3, R10, R0   # 0x33d8
        MOVI48           R14, 1056964608   # 0x33dc
        C_FMUL           R11, R14   # 0x33e2
        FFMA_F0          R12, R4, R3, R7   # 0x33e4
        FFMA_F0          R2, R2, R11, R12   # 0x33e8
        ANDI             R11, R3, 1   # 0x33ec
        SETP_NE_NPI      P0, R0, R11, 0   # 0x33f0
        SEL              R11, 0, R10, R3, R0   # 0x33f4
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x33f8
        SEL              R11, 1, R11, R3, R0   # 0x33fc
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x3400
        MOV_P            R11, 1, R10, R0, R0   # 0x3404
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x3408
        SEL              R2, 1, R11, R3, R0   # 0x340c
        ADDI             R10, R3, 1   # 0x3410
        FSUB             R3, R10, R3, R0   # 0x3414
        C_FMUL           R3, R14   # 0x3418
        SEL              R11, 0, R10, R2, R0   # 0x341a
        FFMA_F0          R3, R4, R3, R12   # 0x341e
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3422
        SEL              R11, 0, R11, R2, R0   # 0x3426
        MOVI             R13, 0   # 0x342a
        SETP_LT_F_NP     P0, R0, R13, R3   # 0x342e
        MOV_P            R11, 0, R10, R0, R0   # 0x3432
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x3436
        MOVI48           R12, 2147483647   # 0x343a
        MOV_P            R2, 0, R11, R0, R0   # 0x3440
        SHRI             R3, R5, 23   # 0x3444
        MOVI             R10, 24   # 0x3448
        LD_PRED_LOCAL    1, 32   # 0x344c
        SEL              R5, 0, R10, R13, R0   # 0x3450
        SUB              R3, R5, R3, R0   # 0x3454
        SHRI             R5, R9, 23   # 0x3458
        SEL              R9, 2, R10, R13, R0   # 0x345c
        C_SUB            R5, R9   # 0x3460
        C_ADD            R3, R5   # 0x3462
        SHRI             R5, R2, 23   # 0x3464
        C_ADD            R3, R5   # 0x3468
        MOVI             R11, 1   # 0x346a
        SUB              R5, R11, R3, R0   # 0x346e
        SETP_LT_NP       P0, R0, R10, R5   # 0x3472
        ST_PRED_LOCAL    1, 32   # 0x3476
        MOV_P            R5, 0, R10, R0, R0   # 0x347a
        FFMA_ACC_F0      R7, R4, R2   # 0x347e
        MOVI48           R4, 8388607   # 0x3480
        C_AND            R2, R4   # 0x3486
        ADDI             R4, R5, -1   # 0x3488
        SHL              R4, R11, R4, R0   # 0x348c
        SHL              R9, R11, R5, R0   # 0x3490
        ADDI             R9, R9, -1   # 0x3494
        MOVI48           R10, 8388608   # 0x3498
        C_OR             R10, R2   # 0x349e
        C_AND            R9, R10   # 0x34a0
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x34a2
        ST_PRED_LOCAL    1, 200   # 0x34a6
        SETP_EQ_NP       P0, R0, R9, R4   # 0x34aa
        ST_PRED_LOCAL    1, 204   # 0x34ae
        SHR              R4, R10, R5, R0   # 0x34b2
        ANDI             R5, R4, 1   # 0x34b6
        SETP_NE_NPI      P0, R0, R5, 0   # 0x34ba
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x34be
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x34c2
        PAND             P0, 2, 0   # 0x34c6
        POR              P0, 1, 0   # 0x34c8
        LD_PRED_LOCAL    2, 200   # 0x34ca
        PAND             P0, 1, 0   # 0x34ce
        ADDI             R3, R3, -127   # 0x34d0
        SHLI             R5, R3, 23   # 0x34d4
        C_OR             R2, R5   # 0x34d8
        LD_PRED_LOCAL    2, 196   # 0x34da
        POR              P0, 1, 0   # 0x34de
        MOVI48           R5, 1065353216   # 0x34e0
        C_ADD            R2, R5   # 0x34e6
        ADDI_P           R4, 0, R4, 1   # 0x34e8
        LD_PRED_LOCAL    1, 32   # 0x34ec
        MOV_P            R4, 0, R13, R0, R0   # 0x34f0
        MOVI48           R5, 4294967169   # 0x34f4
        SETP_LT_NP       P0, R0, R5, R3   # 0x34fa
        MOV_P            R4, 0, R2, R0, R0   # 0x34fe
        MOVI             R2, 127   # 0x3502
        SETP_LT_NP       P0, R0, R2, R3   # 0x3506
        MOVI48           R5, 2139095040   # 0x350a
        MOV_P            R4, 0, R5, R0, R0   # 0x3510
        SETP_EQ_NP       P0, R0, R1, R5   # 0x3514
        MOV_P            R4, 0, R13, R0, R0   # 0x3518
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x351c
        MOV_P            R4, 1, R13, R0, R0   # 0x3520
        XOR              R2, R6, R8, R0   # 0x3524
        MOVI48           R3, 2147483648   # 0x3528
        C_AND            R2, R3   # 0x352e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3530
        MOV_P            R4, 1, R5, R0, R0   # 0x3534
        SETP_EQ_NP       P1, R0, R0, R5   # 0x3538
        MOV_P            R4, 1, R5, R0, R0   # 0x353c
        OR               R8, R4, R2, R0   # 0x3540
        SEL              R2, 0, R12, R8, R0   # 0x3544
        MOV_P            R8, 1, R2, R0, R0   # 0x3548
        OR               R2, R0, R1, R0   # 0x354c
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x3550
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x3554
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x3558
        MOV_P            R8, 2, R12, R0, R0   # 0x355c
        MOV_P            R8, 1, R12, R0, R0   # 0x3560
        MOV_P            R8, 0, R12, R0, R0   # 0x3564
        MOVI48           R14, 8388608   # 0x3568
        LD_LOCAL         R0, 52   # 0x356e
        LD_LOCAL         R12, 148   # 0x3572
        LD_LOCAL         R0, 140   # 0x3576
        BRA              L383e   # 0x357a
L357e:  LD_LOCAL         R0, 68   # 0x357e
        MOVI48           R0, 953267991   # 0x3582
        LD_LOCAL         R1, 48   # 0x3588
        FFMA_ACC_F0      R1, R2, R0   # 0x358c
        ST_LOCAL         R1, 12   # 0x358e
        LD_LOCAL         R1, 76   # 0x3592
        FFMA_ACC_F0      R1, R9, R0   # 0x3596
        ST_LOCAL         R1, 16   # 0x3598
        LD_LOCAL         R1, 72   # 0x359c
        FFMA_F0          R0, R5, R0, R1   # 0x35a0
        ST_LOCAL         R0, 20   # 0x35a4
        MOVI             R6, 4   # 0x35a8
        MOVI48           R14, 8388608   # 0x35ac
        MOVI48           R1, 8388607   # 0x35b2
        MOVI48           R5, 1056964608   # 0x35b8
        LD_LOCAL         R2, 104   # 0x35be
        LD_LOCAL         R3, 108   # 0x35c2
        LD_LOCAL         R4, 112   # 0x35c6
        LD_LOCAL         R9, 124   # 0x35ca
        LD_LOCAL         R12, 148   # 0x35ce
        LD_LOCAL         R10, 84   # 0x35d2
        LD_LOCAL         R13, 56   # 0x35d6
        BRA              L3888   # 0x35da
L35de:  MOVI48           R0, 3100751639   # 0x35de
        LD_LOCAL         R1, 48   # 0x35e4
        LD_LOCAL         R2, 120   # 0x35e8
        FFMA_ACC_F0      R1, R2, R0   # 0x35ec
        ST_LOCAL         R1, 12   # 0x35ee
        LD_LOCAL         R1, 76   # 0x35f2
        LD_LOCAL         R2, 116   # 0x35f6
        FFMA_ACC_F0      R1, R2, R0   # 0x35fa
        ST_LOCAL         R1, 16   # 0x35fc
        LD_LOCAL         R1, 72   # 0x3600
        LD_LOCAL         R2, 80   # 0x3604
        FFMA_F0          R0, R2, R0, R1   # 0x3608
        ST_LOCAL         R0, 20   # 0x360c
        MOVI48           R5, 1065353216   # 0x3610
        FSUB             R0, R5, R8, R0   # 0x3616
        ST_LOCAL         R0, 36   # 0x361a
        FABS_F0          R2, R0, R0, R0   # 0x361e
        MOVI48           R1, 1266679808   # 0x3622
        C_FMUL           R2, R1   # 0x3628
        AND              R7, R0, R12, R0   # 0x362a
        MOVI48           R0, 8388608   # 0x362e
        SETP_LT_U_NP     P0, R0, R7, R0   # 0x3634
        ST_PRED_LOCAL    1, 32   # 0x3638
        MOVI48           R13, 8388608   # 0x363c
        SEL              R10, 0, R2, R7, R0   # 0x3642
        MOVI48           R0, 8388607   # 0x3646
        AND              R2, R10, R0, R0   # 0x364c
        C_OR             R2, R5   # 0x3650
        RCP_F32          R3, R2, R0, R0   # 0x3652
        FNEG_F0          R9, R2, R0, R0   # 0x3656
        FFMA_F0          R8, R9, R3, R5   # 0x365a
        FFMA_ACC_F0      R3, R3, R8   # 0x365e
        FSUB             R8, R5, R6, R0   # 0x3660
        FABS_F0          R11, R8, R0, R0   # 0x3664
        C_FMUL           R11, R1   # 0x3668
        FFMA_F0          R6, R9, R3, R5   # 0x366a
        FFMA_ACC_F0      R3, R3, R6   # 0x366e
        AND              R6, R8, R12, R0   # 0x3670
        SETP_LT_U_NP     P2, R0, R6, R13   # 0x3674
        SEL              R12, 2, R11, R6, R0   # 0x3678
        AND              R11, R12, R0, R0   # 0x367c
        C_OR             R11, R5   # 0x3680
        FMUL             R13, R11, R3, R0   # 0x3682
        FFMA_F0          R14, R9, R13, R11   # 0x3686
        FFMA_F0          R3, R14, R3, R13   # 0x368a
        ADDI             R13, R3, -1   # 0x368e
        FSUB             R14, R3, R13, R0   # 0x3692
        MOVI48           R5, 1056964608   # 0x3696
        C_FMUL           R14, R5   # 0x369c
        FFMA_F0          R0, R9, R3, R11   # 0x369e
        FFMA_F0          R2, R2, R14, R0   # 0x36a2
        ANDI             R14, R3, 1   # 0x36a6
        SETP_NE_NPI      P0, R0, R14, 0   # 0x36aa
        SEL              R14, 0, R13, R3, R0   # 0x36ae
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x36b2
        SEL              R1, 1, R14, R3, R0   # 0x36b6
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x36ba
        MOV_P            R1, 1, R13, R0, R0   # 0x36be
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x36c2
        SEL              R1, 1, R1, R3, R0   # 0x36c6
        ADDI             R2, R3, 1   # 0x36ca
        FSUB             R3, R2, R3, R0   # 0x36ce
        C_FMUL           R3, R5   # 0x36d2
        SEL              R13, 0, R2, R1, R0   # 0x36d4
        FFMA_F0          R3, R9, R3, R0   # 0x36d8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x36dc
        SEL              R13, 0, R13, R1, R0   # 0x36e0
        MOVI             R14, 0   # 0x36e4
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x36e8
        MOV_P            R13, 0, R2, R0, R0   # 0x36ec
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x36f0
        MOV_P            R1, 0, R13, R0, R0   # 0x36f4
        SHRI             R0, R10, 23   # 0x36f8
        MOVI             R10, 24   # 0x36fc
        LD_PRED_LOCAL    1, 32   # 0x3700
        SEL              R2, 0, R10, R14, R0   # 0x3704
        SUB              R0, R2, R0, R0   # 0x3708
        SHRI             R2, R12, 23   # 0x370c
        SEL              R3, 2, R10, R14, R0   # 0x3710
        C_SUB            R2, R3   # 0x3714
        C_ADD            R0, R2   # 0x3716
        SHRI             R2, R1, 23   # 0x3718
        C_ADD            R0, R2   # 0x371c
        MOVI             R5, 1   # 0x371e
        SUB              R2, R5, R0, R0   # 0x3722
        SETP_LT_NP       P0, R0, R10, R2   # 0x3726
        ST_PRED_LOCAL    1, 32   # 0x372a
        MOV_P            R2, 0, R10, R0, R0   # 0x372e
        FFMA_F0          R3, R9, R1, R11   # 0x3732
        MOVI48           R9, 8388607   # 0x3736
        C_AND            R1, R9   # 0x373c
        ADDI             R9, R2, -1   # 0x373e
        SHL              R9, R5, R9, R0   # 0x3742
        SHL              R10, R5, R2, R0   # 0x3746
        ADDI             R10, R10, -1   # 0x374a
        MOVI48           R5, 8388608   # 0x374e
        OR               R11, R1, R5, R0   # 0x3754
        C_AND            R10, R11   # 0x3758
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x375a
        ST_PRED_LOCAL    1, 200   # 0x375e
        MOVI48           R12, 2147483647   # 0x3762
        SETP_EQ_NP       P0, R0, R10, R9   # 0x3768
        ST_PRED_LOCAL    1, 204   # 0x376c
        SHR              R9, R11, R2, R0   # 0x3770
        ANDI             R2, R9, 1   # 0x3774
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3778
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x377c
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x3780
        PAND             P0, 2, 0   # 0x3784
        POR              P0, 1, 0   # 0x3786
        LD_PRED_LOCAL    2, 200   # 0x3788
        PAND             P0, 1, 0   # 0x378c
        ADDI             R0, R0, -127   # 0x378e
        SHLI             R2, R0, 23   # 0x3792
        C_OR             R1, R2   # 0x3796
        LD_PRED_LOCAL    2, 196   # 0x3798
        POR              P0, 1, 0   # 0x379c
        MOVI48           R2, 1065353216   # 0x379e
        C_ADD            R1, R2   # 0x37a4
        ADDI_P           R9, 0, R9, 1   # 0x37a6
        LD_PRED_LOCAL    1, 32   # 0x37aa
        MOV_P            R9, 0, R14, R0, R0   # 0x37ae
        MOVI48           R2, 4294967169   # 0x37b2
        SETP_LT_NP       P0, R0, R2, R0   # 0x37b8
        MOV_P            R9, 0, R1, R0, R0   # 0x37bc
        MOVI             R1, 127   # 0x37c0
        SETP_LT_NP       P0, R0, R1, R0   # 0x37c4
        MOVI48           R2, 2139095040   # 0x37c8
        MOV_P            R9, 0, R2, R0, R0   # 0x37ce
        SETP_EQ_NP       P0, R0, R7, R2   # 0x37d2
        MOV_P            R9, 0, R14, R0, R0   # 0x37d6
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x37da
        MOV_P            R9, 1, R14, R0, R0   # 0x37de
        LD_LOCAL         R0, 36   # 0x37e2
        C_XOR            R0, R8   # 0x37e6
        MOVI48           R1, 2147483648   # 0x37e8
        C_AND            R0, R1   # 0x37ee
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x37f0
        MOV_P            R9, 1, R2, R0, R0   # 0x37f4
        SETP_EQ_NP       P1, R0, R6, R2   # 0x37f8
        MOV_P            R9, 1, R2, R0, R0   # 0x37fc
        OR               R8, R9, R0, R0   # 0x3800
        SEL              R0, 0, R12, R8, R0   # 0x3804
        MOV_P            R8, 1, R0, R0, R0   # 0x3808
        OR               R0, R6, R7, R0   # 0x380c
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x3810
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x3814
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3818
        MOV_P            R8, 2, R12, R0, R0   # 0x381c
        MOV_P            R8, 1, R12, R0, R0   # 0x3820
        MOV_P            R8, 0, R12, R0, R0   # 0x3824
        LD_LOCAL         R0, 28   # 0x3828
        ST_LOCAL         R0, 140   # 0x382c
        LD_LOCAL         R12, 24   # 0x3830
        ST_LOCAL         R4, 52   # 0x3834
        MOVI48           R14, 8388608   # 0x3838
L383e:  LD_LOCAL         R0, 136   # 0x383e
        C_FMUL           R0, R8   # 0x3842
        ST_LOCAL         R0, 136   # 0x3844
        LD_LOCAL         R0, 132   # 0x3848
        C_FMUL           R0, R8   # 0x384c
        ST_LOCAL         R0, 132   # 0x384e
        LD_LOCAL         R0, 128   # 0x3852
        C_FMUL           R0, R8   # 0x3856
        ST_LOCAL         R0, 128   # 0x3858
        MOVI             R6, 0   # 0x385c
        MOVI48           R1, 8388607   # 0x3860
        MOVI48           R5, 1056964608   # 0x3866
        LD_LOCAL         R2, 104   # 0x386c
        LD_LOCAL         R3, 108   # 0x3870
        LD_LOCAL         R4, 112   # 0x3874
        LD_LOCAL         R10, 84   # 0x3878
        LD_LOCAL         R11, 88   # 0x387c
        LD_LOCAL         R13, 56   # 0x3880
        LD_LOCAL         R9, 124   # 0x3884
L3888:  LD_LOCAL         R0, 144   # 0x3888
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x388c
        BRA_PRED         0, L3898   # 0x3890
        MOVI             R6, 0   # 0x3894
L3898:  LD_LOCAL         R0, 140   # 0x3898
        ST_LOCAL         R0, 24   # 0x389c
        ST_LOCAL         R12, 36   # 0x38a0
        LD_LOCAL         R0, 52   # 0x38a4
        ST_LOCAL         R0, 28   # 0x38a8
L38ac:  ST_LOCAL         R13, 56   # 0x38ac
        ST_LOCAL         R11, 88   # 0x38b0
        ST_LOCAL         R10, 84   # 0x38b4
        LD_LOCAL         R0, 44   # 0x38b8
        C_FADD           R4, R0   # 0x38bc
        LD_LOCAL         R0, 40   # 0x38be
        C_FADD           R3, R0   # 0x38c2
        C_FADD           R2, R9   # 0x38c4
        ORI              R0, R6, 4   # 0x38c6
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x38ca
        BRA_PRED         4, L38e4   # 0x38ce
        LD_LOCAL         R0, 92   # 0x38d2
        C_ADDI           R0, 1   # 0x38d6
        ST_LOCAL         R0, 92   # 0x38d8
        SETP_NE_NPI      P0, R0, R0, 8   # 0x38dc
        BRA_PRED         0, L08c0   # 0x38e0
L38e4:  MOVI             R0, 2   # 0x38e4
        LD_GLOBAL        R0, R0, 36   # 0x38e8
        MOVI             R1, 12   # 0x38ec
        LD_LOCAL         R10, 164   # 0x38f0
        MAD_ACC          R0, R10, R1   # 0x38f4
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x38f6
        C_FADD           R4, R1   # 0x38fa
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x38fc
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3900
        C_FADD           R3, R1   # 0x3904
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x3906
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x390a
        C_FADD           R2, R1   # 0x390e
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3910
        LD_LOCAL         R0, 172   # 0x3914
        C_ADD            R10, R0   # 0x3918
        LD_LOCAL         R2, 176   # 0x391a
        SETP_LT_NP       P0, R0, R10, R2   # 0x391e
        MOVI             R4, 1   # 0x3922
        MOVI48           R5, 864026624   # 0x3926
        BRA_PRED         0, L009e   # 0x392c
L3930:  LD_LOCAL         R0, 192   # 0x3930
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3934
        BRA_PRED         0, L71bc   # 0x3938
        MOVI             R4, 1   # 0x393c
        LD_LOCAL         R0, 180   # 0x3940
        CVT_F32_S32      R0, R0, R0, R0   # 0x3944
        ST_LOCAL         R0, 160   # 0x3948
        LD_LOCAL         R0, 156   # 0x394c
        CVT_F32_S32      R0, R0, R0, R0   # 0x3950
        ST_LOCAL         R0, 164   # 0x3954
        MOVI48           R14, 8388608   # 0x3958
        MOVI48           R5, 8388607   # 0x395e
        MOVI48           R8, 864026624   # 0x3964
        MOVI             R0, 1   # 0x396a
        ST_LOCAL         R0, 184   # 0x396e
        LD_LOCAL         R1, 188   # 0x3972
L3976:  SETP_LE_NP       P0, R0, R2, R1   # 0x3976
        MOVI             R0, 0   # 0x397a
        ST_LOCAL         R0, 44   # 0x397e
        BRA_PRED         0, L7190   # 0x3982
        MOVI             R0, 6271   # 0x3986
        LD_LOCAL         R1, 184   # 0x398a
        C_MUL_LO         R0, R1   # 0x398e
        C_ADDI           R0, 1   # 0x3990
        ST_LOCAL         R0, 180   # 0x3992
        LD_LOCAL         R11, 188   # 0x3996
        MOVI             R0, 0   # 0x399a
        ST_LOCAL         R0, 44   # 0x399e
L39a2:  LD_LOCAL         R2, 156   # 0x39a2
        SRAI             R0, R2, 31   # 0x39a6
        XOR              R1, R2, R0, R0   # 0x39aa
        C_MOV            R6, R2   # 0x39ae
        SUB              R0, R1, R0, R0   # 0x39b0
        SRAI             R1, R11, 31   # 0x39b4
        XOR              R2, R11, R1, R0   # 0x39b8
        SUB              R1, R2, R1, R0   # 0x39bc
        RCP_U32          R2, R0, R0, R0   # 0x39c0
        MUL_LO           R3, R2, R0, R0   # 0x39c4
        C_NEG            R3, R3   # 0x39c8
        MUL_HI_U         R3, R2, R3, R0   # 0x39ca
        C_ADD            R2, R3   # 0x39ce
        MUL_HI_U         R2, R1, R2, R0   # 0x39d0
        MUL_LO           R3, R2, R0, R0   # 0x39d4
        C_SUB            R1, R3   # 0x39d8
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x39da
        ADDI             R3, R2, 1   # 0x39de
        MOV_P            R2, 0, R3, R0, R0   # 0x39e2
        SUB              R3, R1, R0, R0   # 0x39e6
        MOV_P            R1, 0, R3, R0, R0   # 0x39ea
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x39ee
        ADDI             R0, R2, 1   # 0x39f2
        MOV_P            R2, 0, R0, R0, R0   # 0x39f6
        XOR              R0, R11, R6, R0   # 0x39fa
        SETP_LT_NPI      P0, R0, R0, 0   # 0x39fe
        C_NEG            R0, R2   # 0x3a02
        MOV_P            R2, 0, R0, R0, R0   # 0x3a04
        MOVI             R0, 9781   # 0x3a08
        LD_LOCAL         R1, 180   # 0x3a0c
        MADLO            R0, R11, R0, R1   # 0x3a10
        SHRI             R1, R0, 16   # 0x3a14
        C_XOR            R0, R1   # 0x3a18
        XORI             R0, R0, 61   # 0x3a1a
        MULI             R0, R0, 9   # 0x3a1e
        SHRI             R1, R0, 4   # 0x3a22
        C_XOR            R0, R1   # 0x3a26
        MOVI48           R1, 668265261   # 0x3a28
        C_MUL_LO         R0, R1   # 0x3a2e
        SHRI             R1, R0, 15   # 0x3a30
        C_XOR            R0, R1   # 0x3a34
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x3a36
        SEL              R0, 0, R0, R4, R0   # 0x3a3a
        LD_LOCAL         R4, 160   # 0x3a3e
        FABS_F0          R1, R4, R0, R0   # 0x3a42
        MOVI48           R3, 1266679808   # 0x3a46
        C_FMUL           R1, R3   # 0x3a4c
        MOVI48           R3, 2147483647   # 0x3a4e
        C_AND            R4, R3   # 0x3a54
        ST_LOCAL         R4, 12   # 0x3a56
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x3a5a
        ST_PRED_LOCAL    1, 32   # 0x3a5e
        SEL              R1, 0, R1, R4, R0   # 0x3a62
        ST_LOCAL         R1, 40   # 0x3a66
        C_AND            R1, R5   # 0x3a6a
        MOVI48           R3, 1065353216   # 0x3a6c
        OR               R14, R1, R3, R0   # 0x3a72
        RCP_F32          R1, R14, R0, R0   # 0x3a76
        FNEG_F0          R7, R14, R0, R0   # 0x3a7a
        MOVI48           R4, 1065353216   # 0x3a7e
        FFMA_F0          R3, R7, R1, R4   # 0x3a84
        FFMA_ACC_F0      R1, R1, R3   # 0x3a88
        SHLI             R3, R0, 13   # 0x3a8a
        C_XOR            R0, R3   # 0x3a8e
        FFMA_F0          R3, R7, R1, R4   # 0x3a90
        FFMA_ACC_F0      R1, R1, R3   # 0x3a94
        SHRI             R3, R0, 17   # 0x3a96
        C_XOR            R0, R3   # 0x3a9a
        SHLI             R3, R0, 5   # 0x3a9c
        C_XOR            R0, R3   # 0x3aa0
        SHLI             R3, R0, 13   # 0x3aa2
        C_XOR            R3, R0   # 0x3aa6
        SHRI             R4, R3, 17   # 0x3aa8
        C_XOR            R3, R4   # 0x3aac
        SHLI             R4, R3, 5   # 0x3aae
        C_XOR            R3, R4   # 0x3ab2
        ST_LOCAL         R3, 140   # 0x3ab4
        SHRI             R3, R3, 8   # 0x3ab8
        CVT_F32_U32      R3, R3, R0, R0   # 0x3abc
        C_FMUL           R3, R8   # 0x3ac0
        CVT_F32_S32      R10, R2, R0, R0   # 0x3ac2
        C_FADD           R10, R3   # 0x3ac6
        ST_LOCAL         R10, 24   # 0x3ac8
        FABS_F0          R3, R10, R0, R0   # 0x3acc
        MOVI48           R4, 1266679808   # 0x3ad0
        C_FMUL           R3, R4   # 0x3ad6
        MOVI48           R8, 2147483647   # 0x3ad8
        AND              R12, R10, R8, R0   # 0x3ade
        ST_LOCAL         R12, 20   # 0x3ae2
        MOVI48           R9, 8388608   # 0x3ae6
        SETP_LT_U_NP     P0, R0, R12, R9   # 0x3aec
        ST_PRED_LOCAL    1, 208   # 0x3af0
        SEL              R3, 0, R3, R12, R0   # 0x3af4
        ST_LOCAL         R3, 56   # 0x3af8
        C_AND            R3, R5   # 0x3afc
        MOVI48           R10, 1065353216   # 0x3afe
        OR               R12, R3, R10, R0   # 0x3b04
        FMUL             R3, R12, R1, R0   # 0x3b08
        FFMA_F0          R4, R7, R3, R12   # 0x3b0c
        FFMA_F0          R1, R4, R1, R3   # 0x3b10
        LD_LOCAL         R13, 164   # 0x3b14
        FABS_F0          R3, R13, R0, R0   # 0x3b18
        MOVI48           R4, 1266679808   # 0x3b1c
        C_FMUL           R3, R4   # 0x3b22
        C_AND            R8, R13   # 0x3b24
        ST_LOCAL         R8, 16   # 0x3b26
        MOVI48           R13, 2147483647   # 0x3b2a
        SETP_LT_U_NP     P0, R0, R8, R9   # 0x3b30
        ST_PRED_LOCAL    1, 200   # 0x3b34
        SEL              R3, 0, R3, R8, R0   # 0x3b38
        ST_LOCAL         R3, 48   # 0x3b3c
        C_AND            R3, R5   # 0x3b40
        OR               R6, R3, R10, R0   # 0x3b42
        RCP_F32          R3, R6, R0, R0   # 0x3b46
        FNEG_F0          R8, R6, R0, R0   # 0x3b4a
        MOVI48           R5, 1065353216   # 0x3b4e
        FFMA_F0          R4, R8, R3, R5   # 0x3b54
        FFMA_ACC_F0      R3, R3, R4   # 0x3b58
        FFMA_F0          R4, R8, R3, R5   # 0x3b5a
        FFMA_ACC_F0      R3, R3, R4   # 0x3b5e
        C_SHRI           R0, 8   # 0x3b60
        CVT_F32_U32      R0, R0, R0, R0   # 0x3b62
        MOVI48           R4, 864026624   # 0x3b66
        C_FMUL           R0, R4   # 0x3b6c
        LD_LOCAL         R4, 156   # 0x3b6e
        C_MUL_LO         R2, R4   # 0x3b72
        ST_LOCAL         R11, 168   # 0x3b74
        SUB              R2, R11, R2, R0   # 0x3b78
        CVT_F32_S32      R4, R2, R0, R0   # 0x3b7c
        C_FADD           R4, R0   # 0x3b80
        ST_LOCAL         R4, 36   # 0x3b82
        FABS_F0          R0, R4, R0, R0   # 0x3b86
        MOVI48           R2, 1266679808   # 0x3b8a
        C_FMUL           R0, R2   # 0x3b90
        C_AND            R4, R13   # 0x3b92
        ST_LOCAL         R4, 28   # 0x3b94
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x3b98
        ST_PRED_LOCAL    1, 204   # 0x3b9c
        SEL              R2, 0, R0, R4, R0   # 0x3ba0
        ST_LOCAL         R2, 52   # 0x3ba4
        MOVI48           R0, 8388607   # 0x3ba8
        C_AND            R0, R2   # 0x3bae
        C_OR             R10, R0   # 0x3bb0
        FMUL             R0, R10, R3, R0   # 0x3bb2
        FFMA_F0          R2, R8, R0, R10   # 0x3bb6
        FFMA_ACC_F0      R0, R2, R3   # 0x3bba
        ADDI             R2, R1, -1   # 0x3bbc
        FSUB             R3, R1, R2, R0   # 0x3bc0
        MOVI48           R9, 1056964608   # 0x3bc4
        C_FMUL           R3, R9   # 0x3bca
        FFMA_F0          R4, R7, R1, R12   # 0x3bcc
        FFMA_F0          R3, R14, R3, R4   # 0x3bd0
        ANDI             R14, R1, 1   # 0x3bd4
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3bd8
        SEL              R14, 1, R2, R1, R0   # 0x3bdc
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3be0
        SEL              R13, 0, R14, R1, R0   # 0x3be4
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3be8
        MOV_P            R13, 0, R2, R0, R0   # 0x3bec
        ADDI             R2, R0, -1   # 0x3bf0
        FSUB             R14, R0, R2, R0   # 0x3bf4
        C_FMUL           R14, R9   # 0x3bf8
        FFMA_F0          R3, R8, R0, R10   # 0x3bfa
        FFMA_F0          R5, R6, R14, R3   # 0x3bfe
        ANDI             R14, R0, 1   # 0x3c02
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3c06
        SEL              R14, 0, R2, R0, R0   # 0x3c0a
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x3c0e
        SEL              R11, 2, R14, R0, R0   # 0x3c12
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x3c16
        MOV_P            R11, 2, R2, R0, R0   # 0x3c1a
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3c1e
        SEL              R2, 2, R13, R1, R0   # 0x3c22
        ADDI             R5, R1, 1   # 0x3c26
        FSUB             R1, R5, R1, R0   # 0x3c2a
        SEL              R13, 1, R5, R2, R0   # 0x3c2e
        C_FMUL           R1, R9   # 0x3c32
        FFMA_F0          R1, R7, R1, R4   # 0x3c34
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3c38
        SEL              R13, 1, R13, R2, R0   # 0x3c3c
        MOVI             R6, 0   # 0x3c40
        SETP_LT_F_NP     P1, R0, R6, R1   # 0x3c44
        MOV_P            R13, 1, R5, R0, R0   # 0x3c48
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3c4c
        SEL              R14, 1, R11, R0, R0   # 0x3c50
        ADDI             R1, R0, 1   # 0x3c54
        FSUB             R0, R1, R0, R0   # 0x3c58
        SEL              R5, 0, R1, R14, R0   # 0x3c5c
        C_FMUL           R0, R9   # 0x3c60
        FFMA_F0          R0, R8, R0, R3   # 0x3c62
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3c66
        SEL              R5, 0, R5, R14, R0   # 0x3c6a
        MOVI             R9, 0   # 0x3c6e
        SETP_LT_F_NP     P0, R0, R9, R0   # 0x3c72
        MOV_P            R5, 0, R1, R0, R0   # 0x3c76
        SETP_LT_F_NP     P0, R0, R9, R4   # 0x3c7a
        MOV_P            R2, 0, R13, R0, R0   # 0x3c7e
        MOVI48           R6, 8388608   # 0x3c82
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x3c88
        MOVI             R13, 0   # 0x3c8c
        MOV_P            R14, 0, R5, R0, R0   # 0x3c90
        LD_LOCAL         R0, 40   # 0x3c94
        SHRI             R0, R0, 23   # 0x3c98
        MOVI             R11, 24   # 0x3c9c
        LD_PRED_LOCAL    1, 32   # 0x3ca0
        SEL              R1, 0, R11, R13, R0   # 0x3ca4
        SUB              R0, R1, R0, R0   # 0x3ca8
        LD_LOCAL         R1, 56   # 0x3cac
        SHRI             R1, R1, 23   # 0x3cb0
        LD_PRED_LOCAL    1, 208   # 0x3cb4
        SEL              R3, 0, R11, R13, R0   # 0x3cb8
        C_SUB            R1, R3   # 0x3cbc
        C_ADD            R0, R1   # 0x3cbe
        SHRI             R1, R2, 23   # 0x3cc0
        C_ADD            R0, R1   # 0x3cc4
        FFMA_F0          R1, R7, R2, R12   # 0x3cc6
        MOVI             R5, 1   # 0x3cca
        SUB              R3, R5, R0, R0   # 0x3cce
        SETP_LT_NP       P0, R0, R11, R3   # 0x3cd2
        ST_PRED_LOCAL    1, 32   # 0x3cd6
        MOV_P            R3, 0, R11, R0, R0   # 0x3cda
        ADDI             R4, R3, -1   # 0x3cde
        SHL              R4, R5, R4, R0   # 0x3ce2
        C_SHL            R5, R3   # 0x3ce6
        ADDI             R5, R5, -1   # 0x3ce8
        MOVI48           R7, 8388607   # 0x3cec
        C_AND            R2, R7   # 0x3cf2
        OR               R7, R2, R6, R0   # 0x3cf4
        C_AND            R5, R7   # 0x3cf8
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3cfa
        ST_PRED_LOCAL    1, 208   # 0x3cfe
        SETP_EQ_NP       P2, R0, R5, R4   # 0x3d02
        C_SHR            R7, R3   # 0x3d06
        ANDI             R3, R7, 1   # 0x3d08
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3d0c
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3d10
        PAND             P0, 1, 0   # 0x3d14
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x3d16
        POR              P0, 1, 0   # 0x3d1a
        PAND             P0, 2, 0   # 0x3d1c
        ADDI             R12, R0, -127   # 0x3d1e
        SHLI             R0, R12, 23   # 0x3d22
        C_OR             R0, R2   # 0x3d26
        LD_PRED_LOCAL    2, 204   # 0x3d28
        POR              P0, 1, 0   # 0x3d2c
        ADDI_P           R7, 0, R7, 1   # 0x3d2e
        LD_PRED_LOCAL    1, 32   # 0x3d32
        MOV_P            R7, 0, R13, R0, R0   # 0x3d36
        MOVI48           R9, 1065353216   # 0x3d3a
        C_ADD            R0, R9   # 0x3d40
        MOVI48           R1, 4294967169   # 0x3d42
        SETP_LT_NP       P0, R0, R1, R12   # 0x3d48
        MOVI48           R11, 4294967169   # 0x3d4c
        MOV_P            R7, 0, R0, R0, R0   # 0x3d52
        LD_LOCAL         R0, 48   # 0x3d56
        SHRI             R0, R0, 23   # 0x3d5a
        MOVI             R5, 24   # 0x3d5e
        LD_PRED_LOCAL    1, 200   # 0x3d62
        SEL              R1, 0, R5, R13, R0   # 0x3d66
        SUB              R0, R1, R0, R0   # 0x3d6a
        LD_LOCAL         R1, 52   # 0x3d6e
        SHRI             R1, R1, 23   # 0x3d72
        LD_PRED_LOCAL    1, 204   # 0x3d76
        SEL              R2, 0, R5, R13, R0   # 0x3d7a
        C_SUB            R1, R2   # 0x3d7e
        C_ADD            R0, R1   # 0x3d80
        SHRI             R1, R14, 23   # 0x3d82
        C_ADD            R1, R0   # 0x3d86
        FFMA_F0          R2, R8, R14, R10   # 0x3d88
        MOVI             R4, 1   # 0x3d8c
        SUB              R0, R4, R1, R0   # 0x3d90
        SETP_LT_NP       P0, R0, R5, R0   # 0x3d94
        ST_PRED_LOCAL    1, 32   # 0x3d98
        MOV_P            R0, 0, R5, R0, R0   # 0x3d9c
        ADDI             R3, R0, -1   # 0x3da0
        SHL              R3, R4, R3, R0   # 0x3da4
        C_SHL            R4, R0   # 0x3da8
        ADDI             R4, R4, -1   # 0x3daa
        MOVI48           R5, 8388607   # 0x3dae
        C_AND            R5, R14   # 0x3db4
        C_OR             R6, R5   # 0x3db6
        C_AND            R4, R6   # 0x3db8
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3dba
        ST_PRED_LOCAL    1, 200   # 0x3dbe
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3dc2
        SHR              R0, R6, R0, R0   # 0x3dc6
        ANDI             R3, R0, 1   # 0x3dca
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3dce
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3dd2
        PAND             P0, 1, 0   # 0x3dd6
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x3dd8
        POR              P0, 1, 0   # 0x3ddc
        PAND             P0, 2, 0   # 0x3dde
        ADDI             R1, R1, -127   # 0x3de0
        SHLI             R2, R1, 23   # 0x3de4
        C_OR             R2, R5   # 0x3de8
        LD_PRED_LOCAL    2, 196   # 0x3dea
        POR              P0, 1, 0   # 0x3dee
        ADDI_P           R0, 0, R0, 1   # 0x3df0
        LD_PRED_LOCAL    1, 32   # 0x3df4
        MOV_P            R0, 0, R13, R0, R0   # 0x3df8
        C_ADD            R2, R9   # 0x3dfc
        SETP_LT_NP       P0, R0, R11, R1   # 0x3dfe
        MOV_P            R0, 0, R2, R0, R0   # 0x3e02
        LD_LOCAL         R2, 160   # 0x3e06
        LD_LOCAL         R3, 24   # 0x3e0a
        C_XOR            R2, R3   # 0x3e0e
        MOVI             R3, 127   # 0x3e10
        SETP_LT_NP       P0, R0, R3, R12   # 0x3e14
        MOVI             R6, 127   # 0x3e18
        MOVI48           R12, 2139095040   # 0x3e1c
        MOV_P            R7, 0, R12, R0, R0   # 0x3e22
        LD_LOCAL         R5, 12   # 0x3e26
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3e2a
        MOV_P            R7, 0, R13, R0, R0   # 0x3e2e
        LD_LOCAL         R4, 20   # 0x3e32
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3e36
        MOV_P            R7, 1, R13, R0, R0   # 0x3e3a
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3e3e
        MOV_P            R7, 1, R12, R0, R0   # 0x3e42
        MOVI48           R3, 2147483648   # 0x3e46
        C_AND            R2, R3   # 0x3e4c
        MOVI48           R8, 2147483648   # 0x3e4e
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3e54
        C_MOV            R3, R4   # 0x3e58
        MOV_P            R7, 1, R12, R0, R0   # 0x3e5a
        OR               R4, R7, R2, R0   # 0x3e5e
        MOVI48           R2, 2147483647   # 0x3e62
        SEL              R2, 0, R2, R4, R0   # 0x3e68
        MOV_P            R4, 1, R2, R0, R0   # 0x3e6c
        LD_LOCAL         R2, 164   # 0x3e70
        LD_LOCAL         R7, 36   # 0x3e74
        C_XOR            R2, R7   # 0x3e78
        SETP_LT_NP       P0, R0, R6, R1   # 0x3e7a
        MOV_P            R0, 0, R12, R0, R0   # 0x3e7e
        LD_LOCAL         R6, 16   # 0x3e82
        SETP_EQ_NP       P0, R0, R6, R12   # 0x3e86
        MOV_P            R0, 0, R13, R0, R0   # 0x3e8a
        LD_LOCAL         R7, 28   # 0x3e8e
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3e92
        MOV_P            R0, 1, R13, R0, R0   # 0x3e96
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3e9a
        MOV_P            R0, 1, R12, R0, R0   # 0x3e9e
        AND              R1, R2, R8, R0   # 0x3ea2
        SETP_EQ_NP       P1, R0, R7, R12   # 0x3ea6
        MOV_P            R0, 1, R12, R0, R0   # 0x3eaa
        OR               R11, R0, R1, R0   # 0x3eae
        MOVI48           R1, 2147483647   # 0x3eb2
        SEL              R0, 0, R1, R11, R0   # 0x3eb8
        MOV_P            R11, 1, R0, R0, R0   # 0x3ebc
        OR               R0, R3, R5, R0   # 0x3ec0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3ec4
        MOV_P            R4, 0, R1, R0, R0   # 0x3ec8
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3ecc
        MOV_P            R4, 0, R1, R0, R0   # 0x3ed0
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3ed4
        MOV_P            R4, 0, R1, R0, R0   # 0x3ed8
        OR               R0, R7, R6, R0   # 0x3edc
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3ee0
        MOV_P            R11, 0, R1, R0, R0   # 0x3ee4
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3ee8
        MOV_P            R11, 0, R1, R0, R0   # 0x3eec
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x3ef0
        MOV_P            R11, 0, R1, R0, R0   # 0x3ef4
        C_FADD           R11, R11   # 0x3ef8
        MOVI48           R0, 3212836864   # 0x3efa
        C_FADD           R11, R0   # 0x3f00
        C_FADD           R4, R4   # 0x3f02
        MOVI48           R2, 1065353216   # 0x3f04
        FSUB             R10, R2, R4, R0   # 0x3f0a
        MOVI48           R0, 1056964608   # 0x3f0e
        C_FMUL           R10, R0   # 0x3f14
        C_FMUL           R11, R0   # 0x3f16
        MOVI48           R14, 1056964608   # 0x3f18
        FMUL             R0, R11, R11, R0   # 0x3f1e
        FFMA_F0          R1, R10, R10, R0   # 0x3f22
        C_FADD           R1, R2   # 0x3f26
        MOVI48           R9, 1266679808   # 0x3f28
        FMUL             R0, R1, R9, R0   # 0x3f2e
        MOVI48           R8, 8388608   # 0x3f32
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x3f38
        SEL              R0, 0, R0, R1, R0   # 0x3f3c
        MOVI             R2, 24   # 0x3f40
        SEL              R2, 0, R2, R13, R0   # 0x3f44
        SHRI             R3, R0, 23   # 0x3f48
        SUB              R2, R3, R2, R0   # 0x3f4c
        MOVI48           R3, 8388607   # 0x3f50
        C_AND            R0, R3   # 0x3f56
        ADDI             R2, R2, -127   # 0x3f58
        ANDI             R3, R2, 1   # 0x3f5c
        SHLI             R3, R3, 23   # 0x3f60
        C_OR             R0, R3   # 0x3f64
        MOVI48           R7, 1065353216   # 0x3f66
        C_ADD            R0, R7   # 0x3f6c
        RSQRT_F32        R3, R0, R0, R0   # 0x3f6e
        FMUL             R4, R0, R3, R0   # 0x3f72
        C_FMUL           R3, R14   # 0x3f76
        FNEG_F0          R5, R4, R0, R0   # 0x3f78
        FFMA_F0          R5, R5, R3, R14   # 0x3f7c
        FFMA_ACC_F0      R4, R4, R5   # 0x3f80
        FNEG_F0          R6, R4, R0, R0   # 0x3f82
        FFMA_ACC_F0      R0, R6, R4   # 0x3f86
        FFMA_ACC_F0      R3, R3, R5   # 0x3f88
        FFMA_F0          R0, R0, R3, R4   # 0x3f8a
        ANDI             R2, R2, 1022   # 0x3f8e
        SHLI             R2, R2, 22   # 0x3f92
        C_ADD            R0, R2   # 0x3f96
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3f98
        MOV_P            R0, 0, R1, R0, R0   # 0x3f9c
        MOVI48           R4, 2147483647   # 0x3fa0
        AND              R2, R1, R4, R0   # 0x3fa6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3faa
        MOV_P            R0, 0, R1, R0, R0   # 0x3fae
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3fb2
        SEL              R1, 0, R4, R0, R0   # 0x3fb6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3fba
        MOV_P            R0, 0, R1, R0, R0   # 0x3fbe
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3fc2
        MOV_P            R0, 0, R4, R0, R0   # 0x3fc6
        AND              R1, R0, R4, R0   # 0x3fca
        FMUL             R2, R1, R9, R0   # 0x3fce
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x3fd2
        SEL              R3, 1, R2, R1, R0   # 0x3fd6
        MOVI48           R2, 8388607   # 0x3fda
        C_AND            R2, R3   # 0x3fe0
        OR               R4, R2, R7, R0   # 0x3fe2
        RCP_F32          R5, R4, R0, R0   # 0x3fe6
        FNEG_F0          R2, R4, R0, R0   # 0x3fea
        MOVI48           R8, 1065353216   # 0x3fee
        FFMA_F0          R6, R2, R5, R8   # 0x3ff4
        FFMA_ACC_F0      R5, R5, R6   # 0x3ff8
        FFMA_F0          R6, R2, R5, R8   # 0x3ffa
        FFMA_ACC_F0      R5, R5, R6   # 0x3ffe
        FFMA_F0          R6, R2, R5, R8   # 0x4000
        FFMA_ACC_F0      R5, R6, R5   # 0x4004
        ADDI             R6, R5, -1   # 0x4006
        FSUB             R7, R5, R6, R0   # 0x400a
        C_FMUL           R7, R14   # 0x400e
        FFMA_ACC_F0      R8, R2, R5   # 0x4010
        FFMA_F0          R4, R4, R7, R8   # 0x4012
        ANDI             R7, R5, 1   # 0x4016
        SETP_NE_NPI      P0, R0, R7, 0   # 0x401a
        SEL              R7, 0, R6, R5, R0   # 0x401e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4022
        SEL              R7, 2, R7, R5, R0   # 0x4026
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x402a
        MOV_P            R7, 2, R6, R0, R0   # 0x402e
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x4032
        SEL              R4, 2, R7, R5, R0   # 0x4036
        ADDI             R6, R5, 1   # 0x403a
        FSUB             R5, R6, R5, R0   # 0x403e
        C_FMUL           R5, R14   # 0x4042
        SEL              R7, 0, R6, R4, R0   # 0x4044
        FFMA_F0          R5, R2, R5, R8   # 0x4048
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x404c
        SEL              R7, 0, R7, R4, R0   # 0x4050
        SETP_LT_F_NP     P0, R0, R13, R5   # 0x4054
        MOV_P            R7, 0, R6, R0, R0   # 0x4058
        SETP_LT_F_NP     P0, R0, R13, R8   # 0x405c
        MOV_P            R4, 0, R7, R0, R0   # 0x4060
        SHRI             R3, R3, 23   # 0x4064
        MOVI             R6, 24   # 0x4068
        SEL              R5, 1, R6, R13, R0   # 0x406c
        SUB              R3, R5, R3, R0   # 0x4070
        SHRI             R5, R4, 23   # 0x4074
        C_ADD            R5, R3   # 0x4078
        MOVI48           R3, 4294967170   # 0x407a
        C_SUB            R3, R5   # 0x4080
        SETP_LT_NP       P0, R0, R6, R3   # 0x4082
        ST_PRED_LOCAL    1, 32   # 0x4086
        MOVI             R6, 24   # 0x408a
        MOV_P            R3, 0, R6, R0, R0   # 0x408e
        ADDI             R6, R3, -1   # 0x4092
        MOVI             R7, 1   # 0x4096
        SHL              R6, R7, R6, R0   # 0x409a
        C_SHL            R7, R3   # 0x409e
        MOVI48           R8, 8388607   # 0x40a0
        C_AND            R8, R4   # 0x40a6
        MOVI48           R9, 8388608   # 0x40a8
        C_OR             R9, R8   # 0x40ae
        SHR              R3, R9, R3, R0   # 0x40b0
        ADDI             R7, R7, -1   # 0x40b4
        C_AND            R7, R9   # 0x40b8
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x40ba
        ST_PRED_LOCAL    1, 200   # 0x40be
        SETP_EQ_NP       P2, R0, R7, R6   # 0x40c2
        SHLI             R6, R5, 23   # 0x40c6
        C_OR             R6, R8   # 0x40ca
        MOVI48           R7, 1065353216   # 0x40cc
        ST_LOCAL         R7, 128   # 0x40d2
        FFMA_F0          R2, R2, R4, R7   # 0x40d6
        ANDI             R4, R3, 1   # 0x40da
        SETP_NE_NPI      P0, R0, R4, 0   # 0x40de
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x40e2
        PAND             P0, 1, 0   # 0x40e6
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x40e8
        POR              P0, 1, 0   # 0x40ec
        PAND             P0, 2, 0   # 0x40ee
        MOVI48           R2, 1065353216   # 0x40f0
        C_ADD            R2, R6   # 0x40f6
        LD_PRED_LOCAL    2, 196   # 0x40f8
        POR              P0, 1, 0   # 0x40fc
        ADDI_P           R3, 0, R3, 1   # 0x40fe
        LD_PRED_LOCAL    1, 32   # 0x4102
        MOV_P            R3, 0, R13, R0, R0   # 0x4106
        MOVI48           R4, 4294967169   # 0x410a
        SETP_LT_NP       P0, R0, R4, R5   # 0x4110
        MOV_P            R3, 0, R2, R0, R0   # 0x4114
        MOVI             R2, 127   # 0x4118
        SETP_LT_NP       P0, R0, R2, R5   # 0x411c
        MOVI48           R5, 8388607   # 0x4120
        MOV_P            R3, 0, R12, R0, R0   # 0x4126
        SETP_EQ_NP       P0, R0, R1, R12   # 0x412a
        MOV_P            R3, 0, R13, R0, R0   # 0x412e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4132
        MOV_P            R3, 0, R12, R0, R0   # 0x4136
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x413a
        MOVI48           R1, 2147483648   # 0x413e
        C_AND            R0, R1   # 0x4144
        MOVI48           R14, 8388608   # 0x4146
        OR               R1, R3, R0, R0   # 0x414c
        MOVI48           R0, 2147483647   # 0x4150
        MOV_P            R1, 0, R0, R0, R0   # 0x4156
        MOVI48           R0, 1080452710   # 0x415a
        ST_LOCAL         R0, 12   # 0x4160
        C_FMUL           R10, R1   # 0x4164
        C_FMUL           R11, R1   # 0x4166
        ST_LOCAL         R11, 24   # 0x4168
        FNEG_F0          R0, R1, R0, R0   # 0x416c
        ST_LOCAL         R0, 28   # 0x4170
        MOVI48           R1, 2147483647   # 0x4174
        MOVI             R2, 0   # 0x417a
        MOVI             R3, 0   # 0x417e
        MOVI             R4, 0   # 0x4182
        MOVI             R0, 0   # 0x4186
        ST_LOCAL         R0, 16   # 0x418a
        ST_LOCAL         R0, 20   # 0x418e
        MOVI48           R0, 1065353216   # 0x4192
        ST_LOCAL         R0, 132   # 0x4198
        ST_LOCAL         R0, 136   # 0x419c
        MOVI             R0, 0   # 0x41a0
        ST_LOCAL         R0, 92   # 0x41a4
L41a8:  ST_LOCAL         R10, 36   # 0x41a8
        ST_LOCAL         R4, 112   # 0x41ac
        ST_LOCAL         R3, 108   # 0x41b0
        ST_LOCAL         R2, 104   # 0x41b4
        FABS_F0          R2, R10, R0, R0   # 0x41b8
        MOVI48           R0, 1266679808   # 0x41bc
        C_FMUL           R2, R0   # 0x41c2
        AND              R3, R10, R1, R0   # 0x41c4
        ST_LOCAL         R3, 68   # 0x41c8
        MOVI48           R11, 2147483647   # 0x41cc
        SETP_LT_U_NP     P0, R0, R3, R14   # 0x41d2
        ST_PRED_LOCAL    1, 200   # 0x41d6
        ST_LOCAL         R2, 120   # 0x41da
        SEL              R1, 0, R2, R3, R0   # 0x41de
        ST_LOCAL         R1, 52   # 0x41e2
        C_AND            R1, R5   # 0x41e6
        MOVI48           R4, 1065353216   # 0x41e8
        C_OR             R1, R4   # 0x41ee
        RCP_F32          R2, R1, R0, R0   # 0x41f0
        FNEG_F0          R3, R1, R0, R0   # 0x41f4
        MOVI48           R8, 8388607   # 0x41f8
        FFMA_F0          R5, R3, R2, R4   # 0x41fe
        FFMA_ACC_F0      R2, R2, R5   # 0x4202
        FFMA_F0          R5, R3, R2, R4   # 0x4204
        FFMA_ACC_F0      R2, R2, R5   # 0x4208
        FFMA_F0          R5, R3, R2, R4   # 0x420a
        FFMA_ACC_F0      R2, R5, R2   # 0x420e
        ADDI             R6, R2, -1   # 0x4210
        FSUB             R9, R2, R6, R0   # 0x4214
        MOVI48           R5, 1056964608   # 0x4218
        C_FMUL           R9, R5   # 0x421e
        MOVI48           R7, 1056964608   # 0x4220
        FFMA_F0          R5, R3, R2, R4   # 0x4226
        FFMA_F0          R1, R1, R9, R5   # 0x422a
        ANDI             R9, R2, 1   # 0x422e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x4232
        SEL              R9, 0, R6, R2, R0   # 0x4236
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x423a
        SEL              R9, 1, R9, R2, R0   # 0x423e
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x4242
        MOV_P            R9, 1, R6, R0, R0   # 0x4246
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x424a
        SEL              R6, 1, R9, R2, R0   # 0x424e
        ADDI             R1, R2, 1   # 0x4252
        FSUB             R2, R1, R2, R0   # 0x4256
        SEL              R9, 0, R1, R6, R0   # 0x425a
        C_FMUL           R2, R7   # 0x425e
        MOVI48           R13, 1056964608   # 0x4260
        FFMA_F0          R2, R3, R2, R5   # 0x4266
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x426a
        SEL              R10, 0, R9, R6, R0   # 0x426e
        MOVI             R7, 0   # 0x4272
        SETP_LT_F_NP     P0, R0, R7, R2   # 0x4276
        MOV_P            R10, 0, R1, R0, R0   # 0x427a
        LD_LOCAL         R1, 24   # 0x427e
        ST_LOCAL         R1, 24   # 0x4282
        FABS_F0          R2, R1, R0, R0   # 0x4286
        C_FMUL           R2, R0   # 0x428a
        AND              R0, R1, R11, R0   # 0x428c
        ST_LOCAL         R0, 72   # 0x4290
        SETP_LT_U_NP     P0, R0, R0, R14   # 0x4294
        ST_PRED_LOCAL    1, 32   # 0x4298
        ST_LOCAL         R2, 124   # 0x429c
        SEL              R0, 0, R2, R0, R0   # 0x42a0
        ST_LOCAL         R0, 48   # 0x42a4
        AND              R1, R0, R8, R0   # 0x42a8
        MOVI48           R7, 8388607   # 0x42ac
        C_OR             R1, R4   # 0x42b2
        RCP_F32          R2, R1, R0, R0   # 0x42b4
        FNEG_F0          R0, R1, R0, R0   # 0x42b8
        ST_LOCAL         R0, 40   # 0x42bc
        FFMA_F0          R9, R0, R2, R4   # 0x42c0
        FFMA_ACC_F0      R2, R2, R9   # 0x42c4
        FFMA_F0          R9, R0, R2, R4   # 0x42c6
        FFMA_ACC_F0      R2, R2, R9   # 0x42ca
        FFMA_F0          R9, R0, R2, R4   # 0x42cc
        FFMA_F0          R12, R9, R2, R2   # 0x42d0
        ADDI             R9, R12, -1   # 0x42d4
        FSUB             R11, R12, R9, R0   # 0x42d8
        C_FMUL           R11, R13   # 0x42dc
        FFMA_F0          R2, R0, R12, R4   # 0x42de
        FFMA_F0          R1, R1, R11, R2   # 0x42e2
        ANDI             R11, R12, 1   # 0x42e6
        SETP_NE_NPI      P1, R0, R11, 0   # 0x42ea
        SEL              R11, 1, R9, R12, R0   # 0x42ee
        MOVI48           R8, 8388608   # 0x42f2
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x42f8
        MOVI48           R0, 1266679808   # 0x42fc
        SEL              R14, 0, R11, R12, R0   # 0x4302
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x4306
        MOV_P            R14, 0, R9, R0, R0   # 0x430a
        LD_LOCAL         R1, 28   # 0x430e
        ST_LOCAL         R1, 28   # 0x4312
        FABS_F0          R4, R1, R0, R0   # 0x4316
        C_FMUL           R4, R0   # 0x431a
        MOVI48           R0, 2147483647   # 0x431c
        C_AND            R0, R1   # 0x4322
        ST_LOCAL         R0, 64   # 0x4324
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x4328
        ST_PRED_LOCAL    1, 204   # 0x432c
        ST_LOCAL         R4, 116   # 0x4330
        SEL              R0, 0, R4, R0, R0   # 0x4334
        ST_LOCAL         R0, 56   # 0x4338
        AND              R1, R0, R7, R0   # 0x433c
        MOVI48           R4, 1065353216   # 0x4340
        OR               R0, R1, R4, R0   # 0x4346
        RCP_F32          R1, R0, R0, R0   # 0x434a
        FNEG_F0          R11, R0, R0, R0   # 0x434e
        FFMA_F0          R9, R11, R1, R4   # 0x4352
        FFMA_ACC_F0      R1, R1, R9   # 0x4356
        FFMA_F0          R9, R11, R1, R4   # 0x4358
        FFMA_ACC_F0      R1, R1, R9   # 0x435c
        FFMA_F0          R9, R11, R1, R4   # 0x435e
        FFMA_F0          R9, R9, R1, R1   # 0x4362
        ADDI             R8, R9, -1   # 0x4366
        FSUB             R7, R9, R8, R0   # 0x436a
        MOVI48           R1, 1056964608   # 0x436e
        C_FMUL           R7, R1   # 0x4374
        FFMA_F0          R1, R11, R9, R4   # 0x4376
        FFMA_F0          R0, R0, R7, R1   # 0x437a
        ANDI             R7, R9, 1   # 0x437e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4382
        SEL              R7, 0, R8, R9, R0   # 0x4386
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x438a
        SEL              R4, 2, R7, R9, R0   # 0x438e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4392
        MOV_P            R4, 2, R8, R0, R0   # 0x4396
        MOVI             R13, 0   # 0x439a
        SETP_LT_F_NP     P2, R0, R13, R5   # 0x439e
        MOV_P            R6, 2, R10, R0, R0   # 0x43a2
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x43a6
        SEL              R10, 2, R14, R12, R0   # 0x43aa
        ADDI             R0, R12, 1   # 0x43ae
        FSUB             R5, R0, R12, R0   # 0x43b2
        SEL              R7, 1, R0, R10, R0   # 0x43b6
        MOVI48           R12, 1056964608   # 0x43ba
        C_FMUL           R5, R12   # 0x43c0
        LD_LOCAL         R8, 40   # 0x43c2
        FFMA_F0          R5, R8, R5, R2   # 0x43c6
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x43ca
        SEL              R7, 1, R7, R10, R0   # 0x43ce
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x43d2
        MOV_P            R7, 1, R0, R0, R0   # 0x43d6
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x43da
        SEL              R5, 1, R4, R9, R0   # 0x43de
        ADDI             R0, R9, 1   # 0x43e2
        FSUB             R4, R0, R9, R0   # 0x43e6
        C_FMUL           R4, R12   # 0x43ea
        SEL              R8, 0, R0, R5, R0   # 0x43ec
        FFMA_F0          R4, R11, R4, R1   # 0x43f0
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x43f4
        SEL              R8, 0, R8, R5, R0   # 0x43f8
        MOVI             R9, 0   # 0x43fc
        SETP_LT_F_NP     P0, R0, R9, R4   # 0x4400
        MOV_P            R8, 0, R0, R0, R0   # 0x4404
        SETP_LT_F_NP     P0, R0, R9, R1   # 0x4408
        MOV_P            R5, 0, R8, R0, R0   # 0x440c
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x4410
        MOV_P            R10, 0, R7, R0, R0   # 0x4414
        LD_LOCAL         R0, 52   # 0x4418
        SHRI             R0, R0, 23   # 0x441c
        MOVI             R4, 0   # 0x4420
        MOVI             R9, 24   # 0x4424
        LD_PRED_LOCAL    1, 200   # 0x4428
        SEL              R1, 0, R9, R4, R0   # 0x442c
        SUB              R0, R1, R0, R0   # 0x4430
        SHRI             R1, R6, 23   # 0x4434
        C_ADD            R1, R0   # 0x4438
        MOVI48           R0, 4294967170   # 0x443a
        C_SUB            R0, R1   # 0x4440
        SETP_LT_NP       P0, R0, R9, R0   # 0x4442
        ST_PRED_LOCAL    1, 200   # 0x4446
        MOV_P            R0, 0, R9, R0, R0   # 0x444a
        MOVI             R12, 1   # 0x444e
        SHL              R2, R12, R0, R0   # 0x4452
        ADDI             R2, R2, -1   # 0x4456
        MOVI48           R7, 1065353216   # 0x445a
        FFMA_ACC_F0      R7, R3, R6   # 0x4460
        MOVI48           R3, 8388607   # 0x4462
        C_AND            R6, R3   # 0x4468
        MOVI48           R14, 8388608   # 0x446a
        OR               R3, R6, R14, R0   # 0x4470
        C_AND            R2, R3   # 0x4474
        C_SHR            R3, R0   # 0x4476
        ADDI             R0, R0, -1   # 0x4478
        SHL              R0, R12, R0, R0   # 0x447c
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x4480
        ST_PRED_LOCAL    1, 208   # 0x4484
        SETP_EQ_NP       P1, R0, R2, R0   # 0x4488
        SHLI             R0, R1, 23   # 0x448c
        C_OR             R0, R6   # 0x4490
        ANDI             R2, R3, 1   # 0x4492
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4496
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x449a
        PAND             P0, 2, 0   # 0x449e
        SETP_LT_F_NP     P2, R0, R13, R7   # 0x44a0
        POR              P0, 2, 0   # 0x44a4
        PAND             P0, 1, 0   # 0x44a6
        LD_PRED_LOCAL    2, 204   # 0x44a8
        POR              P0, 1, 0   # 0x44ac
        ADDI_P           R3, 0, R3, 1   # 0x44ae
        LD_PRED_LOCAL    1, 200   # 0x44b2
        MOV_P            R3, 0, R4, R0, R0   # 0x44b6
        MOVI48           R6, 1065353216   # 0x44ba
        C_ADD            R0, R6   # 0x44c0
        MOVI48           R2, 4294967169   # 0x44c2
        SETP_LT_NP       P0, R0, R2, R1   # 0x44c8
        MOV_P            R3, 0, R0, R0, R0   # 0x44cc
        LD_LOCAL         R0, 56   # 0x44d0
        SHRI             R0, R0, 23   # 0x44d4
        LD_PRED_LOCAL    1, 204   # 0x44d8
        SEL              R2, 0, R9, R4, R0   # 0x44dc
        SUB              R0, R2, R0, R0   # 0x44e0
        SHRI             R2, R5, 23   # 0x44e4
        ADD              R13, R2, R0, R0   # 0x44e8
        MOVI48           R0, 4294967170   # 0x44ec
        C_SUB            R0, R13   # 0x44f2
        SETP_LT_NP       P0, R0, R9, R0   # 0x44f4
        ST_PRED_LOCAL    1, 200   # 0x44f8
        MOV_P            R0, 0, R9, R0, R0   # 0x44fc
        SHL              R2, R12, R0, R0   # 0x4500
        ADDI             R2, R2, -1   # 0x4504
        FFMA_F0          R7, R11, R5, R6   # 0x4508
        MOVI48           R11, 8388607   # 0x450c
        C_AND            R5, R11   # 0x4512
        OR               R6, R5, R14, R0   # 0x4514
        C_AND            R2, R6   # 0x4518
        C_SHR            R6, R0   # 0x451a
        ADDI             R0, R0, -1   # 0x451c
        SHL              R0, R12, R0, R0   # 0x4520
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x4524
        ST_PRED_LOCAL    1, 204   # 0x4528
        SETP_EQ_NP       P2, R0, R2, R0   # 0x452c
        SHLI             R0, R13, 23   # 0x4530
        C_OR             R0, R5   # 0x4534
        ANDI             R2, R6, 1   # 0x4536
        SETP_NE_NPI      P0, R0, R2, 0   # 0x453a
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x453e
        PAND             P0, 1, 0   # 0x4542
        MOVI             R2, 0   # 0x4544
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x4548
        POR              P0, 1, 0   # 0x454c
        PAND             P0, 2, 0   # 0x454e
        LD_PRED_LOCAL    2, 200   # 0x4550
        POR              P0, 1, 0   # 0x4554
        ADDI_P           R6, 0, R6, 1   # 0x4556
        LD_PRED_LOCAL    1, 200   # 0x455a
        MOV_P            R6, 0, R4, R0, R0   # 0x455e
        MOVI48           R7, 1065353216   # 0x4562
        C_ADD            R0, R7   # 0x4568
        MOVI48           R2, 4294967169   # 0x456a
        SETP_LT_NP       P0, R0, R2, R13   # 0x4570
        MOV_P            R6, 0, R0, R0, R0   # 0x4574
        LD_LOCAL         R0, 48   # 0x4578
        SHRI             R0, R0, 23   # 0x457c
        LD_PRED_LOCAL    1, 32   # 0x4580
        SEL              R2, 0, R9, R4, R0   # 0x4584
        SUB              R0, R2, R0, R0   # 0x4588
        SHRI             R2, R10, 23   # 0x458c
        ADD              R5, R2, R0, R0   # 0x4590
        MOVI48           R0, 4294967170   # 0x4594
        C_SUB            R0, R5   # 0x459a
        SETP_LT_NP       P0, R0, R9, R0   # 0x459c
        ST_PRED_LOCAL    1, 32   # 0x45a0
        MOV_P            R0, 0, R9, R0, R0   # 0x45a4
        LD_LOCAL         R2, 40   # 0x45a8
        FFMA_ACC_F0      R7, R2, R10   # 0x45ac
        MOVI48           R14, 1065353216   # 0x45ae
        AND              R8, R10, R11, R0   # 0x45b4
        ADDI             R2, R0, -1   # 0x45b8
        SHL              R9, R12, R2, R0   # 0x45bc
        SHL              R10, R12, R0, R0   # 0x45c0
        MOVI48           R2, 8388608   # 0x45c4
        OR               R11, R8, R2, R0   # 0x45ca
        SHR              R2, R11, R0, R0   # 0x45ce
        ADDI             R0, R10, -1   # 0x45d2
        C_AND            R0, R11   # 0x45d6
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x45d8
        ST_PRED_LOCAL    1, 200   # 0x45dc
        LD_LOCAL         R10, 36   # 0x45e0
        SETP_EQ_NP       P0, R0, R0, R9   # 0x45e4
        ST_PRED_LOCAL    1, 204   # 0x45e8
        SHLI             R0, R5, 23   # 0x45ec
        C_OR             R0, R8   # 0x45f0
        ANDI             R8, R2, 1   # 0x45f2
        SETP_NE_NPI      P0, R0, R8, 0   # 0x45f6
        MOVI             R8, 0   # 0x45fa
        SETP_LT_F_NP     P1, R0, R8, R7   # 0x45fe
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x4602
        PAND             P0, 2, 0   # 0x4606
        POR              P0, 1, 0   # 0x4608
        LD_PRED_LOCAL    2, 200   # 0x460a
        PAND             P0, 1, 0   # 0x460e
        C_ADD            R0, R14   # 0x4610
        LD_PRED_LOCAL    2, 196   # 0x4612
        POR              P0, 1, 0   # 0x4616
        ADDI_P           R2, 0, R2, 1   # 0x4618
        LD_PRED_LOCAL    1, 32   # 0x461c
        MOV_P            R2, 0, R4, R0, R0   # 0x4620
        MOVI48           R7, 4294967169   # 0x4624
        SETP_LT_NP       P0, R0, R7, R5   # 0x462a
        MOV_P            R2, 0, R0, R0, R0   # 0x462e
        MOVI             R7, 127   # 0x4632
        SETP_LT_NP       P0, R0, R7, R1   # 0x4636
        SETP_LT_NP       P1, R0, R7, R13   # 0x463a
        SETP_LT_NP       P2, R0, R7, R5   # 0x463e
        MOVI48           R1, 2139095040   # 0x4642
        MOV_P            R2, 2, R1, R0, R0   # 0x4648
        MOV_P            R6, 1, R1, R0, R0   # 0x464c
        LD_LOCAL         R8, 64   # 0x4650
        SETP_EQ_NP       P1, R0, R8, R1   # 0x4654
        MOV_P            R6, 1, R4, R0, R0   # 0x4658
        LD_LOCAL         R7, 72   # 0x465c
        SETP_EQ_NP       P1, R0, R7, R1   # 0x4660
        MOV_P            R2, 1, R4, R0, R0   # 0x4664
        MOV_P            R3, 0, R1, R0, R0   # 0x4668
        LD_LOCAL         R5, 68   # 0x466c
        SETP_EQ_NP       P0, R0, R5, R1   # 0x4670
        MOV_P            R3, 0, R4, R0, R0   # 0x4674
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x4678
        MOV_P            R3, 0, R1, R0, R0   # 0x467c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x4680
        MOV_P            R2, 0, R1, R0, R0   # 0x4684
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x4688
        MOV_P            R6, 0, R1, R0, R0   # 0x468c
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x4690
        SETP_LT_U_NP     P1, R0, R1, R5   # 0x4694
        C_MOV            R0, R8   # 0x4698
        SETP_LT_U_NP     P2, R0, R1, R0   # 0x469a
        MOVI48           R5, 2147483648   # 0x469e
        AND              R0, R10, R5, R0   # 0x46a4
        LD_LOCAL         R1, 24   # 0x46a8
        C_AND            R1, R5   # 0x46ac
        LD_LOCAL         R7, 28   # 0x46ae
        C_AND            R5, R7   # 0x46b2
        C_OR             R5, R6   # 0x46b4
        MOVI48           R6, 2147483647   # 0x46b6
        MOV_P            R5, 2, R6, R0, R0   # 0x46bc
        ST_LOCAL         R5, 52   # 0x46c0
        C_OR             R2, R1   # 0x46c4
        OR               R1, R3, R0, R0   # 0x46c6
        MOVI             R3, 0   # 0x46ca
        MOV_P            R1, 1, R6, R0, R0   # 0x46ce
        MOVI48           R0, 2147483647   # 0x46d2
        MOV_P            R2, 0, R0, R0, R0   # 0x46d8
        ST_LOCAL         R2, 56   # 0x46dc
        MOVI48           R0, 4294967295   # 0x46e0
        ST_LOCAL         R0, 48   # 0x46e6
        MOVI48           R0, 1900671690   # 0x46ea
        ST_LOCAL         R0, 40   # 0x46f0
        MOVI             R11, 0   # 0x46f4
        MOVI             R6, 2   # 0x46f8
L46fc:  LD_GLOBAL        R9, R6, 28   # 0x46fc
        MULI             R14, R4, 24   # 0x4700
        ADDI             R0, R14, 2816   # 0x4704
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x4708
        LD_LOCAL         R2, 20   # 0x470c
        FSUB             R5, R0, R2, R0   # 0x4710
        ADDI             R0, R14, 2828   # 0x4714
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x4718
        FSUB             R2, R0, R2, R0   # 0x471c
        LD_LOCAL         R0, 56   # 0x4720
        C_FMUL           R2, R0   # 0x4724
        C_FMUL           R5, R0   # 0x4726
        SETP_LT_F_NP     P0, R0, R5, R2   # 0x4728
        ST_PRED_LOCAL    1, 32   # 0x472c
        SEL              R0, 0, R2, R5, R0   # 0x4730
        LD_LOCAL         R8, 40   # 0x4734
        SETP_LT_F_NP     P0, R0, R0, R8   # 0x4738
        SEL              R12, 0, R0, R8, R0   # 0x473c
        ADDI             R0, R14, 2820   # 0x4740
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x4744
        LD_LOCAL         R8, 16   # 0x4748
        FSUB             R0, R0, R8, R0   # 0x474c
        ADDI             R7, R14, 2832   # 0x4750
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x4754
        FSUB             R13, R7, R8, R0   # 0x4758
        C_FMUL           R13, R1   # 0x475c
        C_FMUL           R0, R1   # 0x475e
        SETP_LT_F_NP     P0, R0, R0, R13   # 0x4760
        SEL              R7, 0, R13, R0, R0   # 0x4764
        SETP_LT_F_NP     P2, R0, R7, R12   # 0x4768
        MOV_P            R12, 2, R7, R0, R0   # 0x476c
        ADDI             R7, R14, 2836   # 0x4770
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x4774
        ADDI             R8, R14, 2824   # 0x4778
        LD_GLOBAL_IDX    R8, R9, R8, 0, 0   # 0x477c
        LD_LOCAL         R9, 12   # 0x4780
        FSUB             R8, R8, R9, R0   # 0x4784
        FSUB             R7, R7, R9, R0   # 0x4788
        LD_LOCAL         R9, 52   # 0x478c
        C_FMUL           R7, R9   # 0x4790
        C_FMUL           R8, R9   # 0x4792
        SETP_LT_F_NP     P2, R0, R8, R7   # 0x4794
        SEL              R9, 2, R7, R8, R0   # 0x4798
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x479c
        MOV_P            R12, 1, R9, R0, R0   # 0x47a0
        MOV_P            R13, 0, R0, R0, R0   # 0x47a4
        LD_PRED_LOCAL    1, 32   # 0x47a8
        MOV_P            R2, 0, R5, R0, R0   # 0x47ac
        C_FMAX           R2, R3   # 0x47b0
        SETP_LT_F_NP     P0, R0, R2, R13   # 0x47b2
        MOV_P            R2, 0, R13, R0, R0   # 0x47b6
        MOV_P            R7, 2, R8, R0, R0   # 0x47ba
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x47be
        MOV_P            R2, 0, R7, R0, R0   # 0x47c2
        SETP_LE_F_NP     P0, R0, R2, R12   # 0x47c6
        LD_PRED_LOCAL    2, 192   # 0x47ca
        PXOR             P0, 0, 1   # 0x47ce
        LD_LOCAL         R0, 44   # 0x47d0
        C_ADDI           R0, 1   # 0x47d4
        ST_LOCAL         R0, 44   # 0x47d6
        BRA_PRED         0, L4ac0   # 0x47da
        MOVI             R0, 32   # 0x47de
        SUB              R5, R0, R4, R0   # 0x47e2
        MOVI48           R7, 321332815   # 0x47e6
        SHL              R0, R7, R5, R0   # 0x47ec
        MOVI48           R8, 642665631   # 0x47f0
        SHR              R2, R8, R4, R0   # 0x47f6
        C_OR             R0, R2   # 0x47fa
        ADDI             R9, R4, -32   # 0x47fc
        SHR              R2, R7, R9, R0   # 0x4800
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4804
        MOV_P            R2, 0, R0, R0, R0   # 0x4808
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x480c
        MOV_P            R2, 0, R8, R0, R0   # 0x4810
        LD_GLOBAL        R0, R6, 28   # 0x4814
        SHLI             R12, R4, 3   # 0x4818
        ADDI48           R7, R12, 4328   # 0x481c
        LD_GLOBAL_IDX    R13, R0, R7, 0, 0   # 0x4822
        C_ANDI           R2, 1   # 0x4826
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4828
        BRA_PRED         0, L49e8   # 0x482c
        MOVI48           R7, 1826150832   # 0x4830
        SHL              R0, R7, R5, R0   # 0x4836
        MOVI48           R8, 3652301664   # 0x483a
        SHR              R5, R8, R4, R0   # 0x4840
        C_OR             R0, R5   # 0x4844
        C_SHR            R7, R9   # 0x4846
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4848
        MOV_P            R7, 0, R0, R0, R0   # 0x484c
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4850
        MOV_P            R7, 0, R8, R0, R0   # 0x4854
        LD_GLOBAL        R0, R6, 28   # 0x4858
        ADDI48           R5, R12, 4332   # 0x485c
        LD_GLOBAL_IDX    R5, R0, R5, 0, 0   # 0x4862
        ANDI             R0, R7, 1   # 0x4866
        SETP_NE_NPI      P0, R0, R0, 0   # 0x486a
        BRA_PRED         4, L4aaa   # 0x486e
        C_ADD            R5, R13   # 0x4872
L4874:  MULI             R0, R13, 40   # 0x4874
        LD_GLOBAL        R7, R6, 28   # 0x4878
        LD_GLOBAL_IDX    R8, R7, R0, 0, 4   # 0x487c
        LD_LOCAL         R9, 16   # 0x4880
        FSUB             R8, R9, R8, R0   # 0x4884
        LD_GLOBAL_IDX    R9, R7, R0, 0, 0   # 0x4888
        LD_LOCAL         R10, 20   # 0x488c
        FSUB             R9, R10, R9, R0   # 0x4890
        LD_LOCAL         R10, 24   # 0x4894
        FMUL             R12, R10, R9, R0   # 0x4898
        LD_LOCAL         R10, 36   # 0x489c
        FFMA_ACC_F0      R12, R8, R10   # 0x48a0
        LD_GLOBAL_IDX    R14, R7, R0, 0, 8   # 0x48a2
        LD_LOCAL         R10, 12   # 0x48a6
        FSUB             R14, R10, R14, R0   # 0x48aa
        LD_LOCAL         R10, 28   # 0x48ae
        FFMA_ACC_F0      R12, R14, R10   # 0x48b2
        C_FMUL           R9, R9   # 0x48b4
        FFMA_F0          R8, R8, R8, R9   # 0x48b6
        FFMA_ACC_F0      R8, R14, R14   # 0x48ba
        LD_GLOBAL_IDX    R0, R7, R0, 0, 12   # 0x48bc
        FNEG_F0          R7, R0, R0, R0   # 0x48c0
        FFMA_F0          R0, R0, R7, R8   # 0x48c4
        FNEG_F0          R0, R0, R0, R0   # 0x48c8
        FFMA_F0          R14, R12, R12, R0   # 0x48cc
        SETP_LT_F_NP     P0, R0, R3, R14   # 0x48d0
        PXOR             P0, 0, 1   # 0x48d4
        BRA_PRED         0, L49da   # 0x48d6
        MOVI48           R0, 8388608   # 0x48da
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x48e0
        MOVI             R0, 24   # 0x48e4
        SEL              R0, 0, R0, R3, R0   # 0x48e8
        MOVI48           R3, 1266679808   # 0x48ec
        FMUL             R7, R14, R3, R0   # 0x48f2
        SEL              R7, 0, R7, R14, R0   # 0x48f6
        MOVI48           R3, 8388607   # 0x48fa
        AND              R8, R7, R3, R0   # 0x4900
        SHRI             R7, R7, 23   # 0x4904
        SUB              R0, R7, R0, R0   # 0x4908
        ADDI             R0, R0, -127   # 0x490c
        ANDI             R7, R0, 1   # 0x4910
        SHLI             R7, R7, 23   # 0x4914
        C_OR             R7, R8   # 0x4918
        MOVI48           R3, 1065353216   # 0x491a
        C_ADD            R7, R3   # 0x4920
        RSQRT_F32        R8, R7, R0, R0   # 0x4922
        FMUL             R9, R7, R8, R0   # 0x4926
        MOVI48           R6, 1056964608   # 0x492a
        C_FMUL           R8, R6   # 0x4930
        FNEG_F0          R3, R9, R0, R0   # 0x4932
        FFMA_F0          R3, R3, R8, R6   # 0x4936
        FFMA_ACC_F0      R9, R9, R3   # 0x493a
        FNEG_F0          R6, R9, R0, R0   # 0x493c
        FFMA_F0          R6, R6, R9, R7   # 0x4940
        FFMA_F0          R3, R8, R3, R8   # 0x4944
        FFMA_F0          R3, R6, R3, R9   # 0x4948
        ANDI             R0, R0, 1022   # 0x494c
        SHLI             R0, R0, 22   # 0x4950
        C_ADD            R0, R3   # 0x4954
        MOVI48           R9, 2139095040   # 0x4956
        SETP_EQ_NP       P0, R0, R14, R9   # 0x495c
        MOV_P            R0, 0, R14, R0, R0   # 0x4960
        MOVI48           R8, 2147483647   # 0x4964
        AND              R3, R14, R8, R0   # 0x496a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x496e
        MOV_P            R0, 0, R14, R0, R0   # 0x4972
        SETP_LT_NPI      P0, R0, R14, 0   # 0x4976
        SEL              R6, 0, R8, R0, R0   # 0x497a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x497e
        MOV_P            R0, 0, R6, R0, R0   # 0x4982
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x4986
        MOV_P            R0, 0, R8, R0, R0   # 0x498a
        FNEG_F0          R3, R12, R0, R0   # 0x498e
        FSUB             R6, R0, R12, R0   # 0x4992
        FSUB             R9, R3, R0, R0   # 0x4996
        MOVI48           R3, 953267991   # 0x499a
        SETP_LE_F_NP     P0, R0, R9, R3   # 0x49a0
        MOV_P            R9, 0, R6, R0, R0   # 0x49a4
        SETP_LT_F_NP     P0, R0, R3, R9   # 0x49a8
        PXOR             P0, 0, 1   # 0x49ac
        BRA_PRED         4, L49bc   # 0x49ae
        MOVI             R3, 0   # 0x49b2
        MOVI             R6, 2   # 0x49b6
        C_BRA            L49da   # 0x49ba
L49bc:  LD_LOCAL         R0, 40   # 0x49bc
        SETP_LT_F_NP     P0, R0, R9, R0   # 0x49c0
        PXOR             P0, 0, 1   # 0x49c4
        MOVI             R3, 0   # 0x49c6
        MOVI             R6, 2   # 0x49ca
        BRA_PRED         0, L49da   # 0x49ce
        ST_LOCAL         R9, 40   # 0x49d2
        ST_LOCAL         R13, 48   # 0x49d6
L49da:  C_ADDI           R13, 1   # 0x49da
        SETP_LT_NP       P0, R0, R13, R5   # 0x49dc
        BRA_PRED         4, L4ab4   # 0x49e0
        BRA              L4874   # 0x49e4
L49e8:  LD_GLOBAL        R12, R6, 28   # 0x49e8
        MULI             R14, R13, 24   # 0x49ec
        ADDI             R0, R14, 2832   # 0x49f0
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x49f4
        ADDI             R3, R14, 2820   # 0x49f8
        LD_GLOBAL_IDX    R3, R12, R3, 0, 0   # 0x49fc
        C_FADD           R3, R0   # 0x4a00
        ADDI             R5, R4, 1   # 0x4a02
        MULI             R4, R5, 24   # 0x4a06
        ADDI             R0, R4, 2832   # 0x4a0a
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4a0e
        ADDI             R6, R4, 2820   # 0x4a12
        LD_GLOBAL_IDX    R6, R12, R6, 0, 0   # 0x4a16
        C_FADD           R6, R0   # 0x4a1a
        ADDI             R0, R4, 2828   # 0x4a1c
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4a20
        ADDI             R7, R4, 2816   # 0x4a24
        LD_GLOBAL_IDX    R7, R12, R7, 0, 0   # 0x4a28
        C_FADD           R7, R0   # 0x4a2c
        ADDI             R0, R14, 2828   # 0x4a2e
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4a32
        ADDI             R8, R14, 2816   # 0x4a36
        LD_GLOBAL_IDX    R8, R12, R8, 0, 0   # 0x4a3a
        C_FADD           R8, R0   # 0x4a3e
        LD_LOCAL         R0, 24   # 0x4a40
        C_FMUL           R8, R0   # 0x4a44
        C_FMUL           R7, R0   # 0x4a46
        FFMA_F0          R0, R10, R6, R7   # 0x4a48
        FFMA_F0          R3, R10, R3, R8   # 0x4a4c
        ADDI             R6, R14, 2836   # 0x4a50
        LD_GLOBAL_IDX    R6, R12, R6, 0, 0   # 0x4a54
        ADDI             R7, R14, 2824   # 0x4a58
        LD_GLOBAL_IDX    R7, R12, R7, 0, 0   # 0x4a5c
        C_FADD           R7, R6   # 0x4a60
        LD_LOCAL         R6, 28   # 0x4a62
        FFMA_F0          R9, R6, R7, R3   # 0x4a66
        ADDI             R3, R4, 2836   # 0x4a6a
        LD_GLOBAL_IDX    R3, R12, R3, 0, 0   # 0x4a6e
        ADDI             R4, R4, 2824   # 0x4a72
        LD_GLOBAL_IDX    R4, R12, R4, 0, 0   # 0x4a76
        C_FADD           R4, R3   # 0x4a7a
        FFMA_F0          R12, R6, R4, R0   # 0x4a7c
        MOVI             R0, 23   # 0x4a80
        SETP_LT_NP       P0, R0, R0, R11   # 0x4a84
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x4a88
        SEL              R4, 1, R13, R5, R0   # 0x4a8c
        BRA_PRED         0, L4aa2   # 0x4a90
        SETP_LT_F_NP     P0, R0, R9, R12   # 0x4a94
        MOV_P            R13, 0, R5, R0, R0   # 0x4a98
        ST_GLOBAL_IDX    R13, R15, R11, 1, 96   # 0x4a9c
        C_ADDI           R11, 1   # 0x4aa0
L4aa2:  MOVI             R3, 0   # 0x4aa2
        MOVI             R6, 2   # 0x4aa6
L4aaa:  SETP_NE_NPI      P0, R0, R2, 0   # 0x4aaa
        BRA_PRED         0, L46fc   # 0x4aae
        C_BRA            L4ac0   # 0x4ab2
L4ab4:  LD_LOCAL         R10, 36   # 0x4ab4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4ab8
        BRA_PRED         0, L46fc   # 0x4abc
L4ac0:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x4ac0
        BRA_PRED         0, L4ad4   # 0x4ac4
        ADDI             R11, R11, -1   # 0x4ac8
        LD_GLOBAL_IDX    R4, R15, R11, 1, 96   # 0x4acc
        BRA              L46fc   # 0x4ad0
L4ad4:  LD_LOCAL         R0, 24   # 0x4ad4
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4ad8
        LD_PRED_LOCAL    2, 192   # 0x4adc
        PXOR             P0, 0, 1   # 0x4ae0
        BRA_PRED         0, L4d24   # 0x4ae2
        MOVI48           R0, 3212836864   # 0x4ae6
        LD_LOCAL         R1, 20   # 0x4aec
        FSUB             R12, R0, R1, R0   # 0x4af0
        MOVI48           R0, 8388608   # 0x4af4
        LD_LOCAL         R14, 72   # 0x4afa
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4afe
        ST_PRED_LOCAL    1, 32   # 0x4b02
        MOVI48           R8, 8388608   # 0x4b06
        LD_LOCAL         R0, 124   # 0x4b0c
        SEL              R1, 0, R0, R14, R0   # 0x4b10
        MOVI48           R0, 8388607   # 0x4b14
        C_AND            R0, R1   # 0x4b1a
        MOVI48           R9, 8388607   # 0x4b1c
        MOVI48           R13, 1065353216   # 0x4b22
        C_OR             R0, R13   # 0x4b28
        RCP_F32          R2, R0, R0, R0   # 0x4b2a
        FNEG_F0          R5, R0, R0, R0   # 0x4b2e
        FFMA_F0          R3, R5, R2, R13   # 0x4b32
        FFMA_ACC_F0      R2, R2, R3   # 0x4b36
        FABS_F0          R3, R12, R0, R0   # 0x4b38
        MOVI48           R4, 1266679808   # 0x4b3c
        C_FMUL           R3, R4   # 0x4b42
        FFMA_F0          R6, R5, R2, R13   # 0x4b44
        FFMA_F0          R7, R2, R6, R2   # 0x4b48
        MOVI48           R2, 2147483647   # 0x4b4c
        C_AND            R2, R12   # 0x4b52
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x4b54
        SEL              R10, 2, R3, R2, R0   # 0x4b58
        AND              R3, R10, R9, R0   # 0x4b5c
        OR               R6, R3, R13, R0   # 0x4b60
        FMUL             R3, R6, R7, R0   # 0x4b64
        FFMA_F0          R8, R5, R3, R6   # 0x4b68
        FFMA_ACC_F0      R3, R8, R7   # 0x4b6c
        ADDI             R7, R3, -1   # 0x4b6e
        FSUB             R8, R3, R7, R0   # 0x4b72
        MOVI48           R4, 1056964608   # 0x4b76
        C_FMUL           R8, R4   # 0x4b7c
        FFMA_F0          R9, R5, R3, R6   # 0x4b7e
        FFMA_F0          R0, R0, R8, R9   # 0x4b82
        ANDI             R8, R3, 1   # 0x4b86
        SETP_NE_NPI      P0, R0, R8, 0   # 0x4b8a
        SEL              R8, 0, R7, R3, R0   # 0x4b8e
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x4b92
        SEL              R8, 1, R8, R3, R0   # 0x4b96
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4b9a
        MOV_P            R8, 1, R7, R0, R0   # 0x4b9e
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x4ba2
        SEL              R0, 1, R8, R3, R0   # 0x4ba6
        ADDI             R7, R3, 1   # 0x4baa
        FSUB             R3, R7, R3, R0   # 0x4bae
        C_FMUL           R3, R4   # 0x4bb2
        SEL              R8, 0, R7, R0, R0   # 0x4bb4
        FFMA_F0          R3, R5, R3, R9   # 0x4bb8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4bbc
        SEL              R8, 0, R8, R0, R0   # 0x4bc0
        MOVI             R11, 0   # 0x4bc4
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x4bc8
        MOV_P            R8, 0, R7, R0, R0   # 0x4bcc
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x4bd0
        MOV_P            R0, 0, R8, R0, R0   # 0x4bd4
        SHRI             R3, R1, 23   # 0x4bd8
        MOVI             R1, 0   # 0x4bdc
        MOVI             R4, 24   # 0x4be0
        LD_PRED_LOCAL    1, 32   # 0x4be4
        SEL              R7, 0, R4, R1, R0   # 0x4be8
        SUB              R3, R7, R3, R0   # 0x4bec
        SHRI             R7, R10, 23   # 0x4bf0
        SEL              R8, 2, R4, R1, R0   # 0x4bf4
        C_SUB            R7, R8   # 0x4bf8
        C_ADD            R3, R7   # 0x4bfa
        SHRI             R7, R0, 23   # 0x4bfc
        C_ADD            R3, R7   # 0x4c00
        MOVI             R9, 1   # 0x4c02
        SUB              R7, R9, R3, R0   # 0x4c06
        SETP_LT_NP       P0, R0, R4, R7   # 0x4c0a
        ST_PRED_LOCAL    1, 32   # 0x4c0e
        MOV_P            R7, 0, R4, R0, R0   # 0x4c12
        FFMA_ACC_F0      R6, R5, R0   # 0x4c16
        MOVI48           R4, 8388607   # 0x4c18
        C_AND            R0, R4   # 0x4c1e
        ADDI             R5, R7, -1   # 0x4c20
        SHL              R5, R9, R5, R0   # 0x4c24
        SHL              R8, R9, R7, R0   # 0x4c28
        ADDI             R8, R8, -1   # 0x4c2c
        MOVI48           R4, 8388608   # 0x4c30
        OR               R9, R0, R4, R0   # 0x4c36
        C_AND            R8, R9   # 0x4c3a
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4c3c
        ST_PRED_LOCAL    1, 200   # 0x4c40
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4c44
        ST_PRED_LOCAL    1, 204   # 0x4c48
        SHR              R5, R9, R7, R0   # 0x4c4c
        ANDI             R7, R5, 1   # 0x4c50
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4c54
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x4c58
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4c5c
        PAND             P0, 2, 0   # 0x4c60
        POR              P0, 1, 0   # 0x4c62
        LD_PRED_LOCAL    2, 200   # 0x4c64
        PAND             P0, 1, 0   # 0x4c68
        ADDI             R3, R3, -127   # 0x4c6a
        SHLI             R6, R3, 23   # 0x4c6e
        C_OR             R0, R6   # 0x4c72
        LD_PRED_LOCAL    2, 196   # 0x4c74
        POR              P0, 1, 0   # 0x4c78
        C_ADD            R0, R13   # 0x4c7a
        ADDI_P           R5, 0, R5, 1   # 0x4c7c
        LD_PRED_LOCAL    1, 32   # 0x4c80
        MOV_P            R5, 0, R1, R0, R0   # 0x4c84
        MOVI48           R4, 4294967169   # 0x4c88
        SETP_LT_NP       P0, R0, R4, R3   # 0x4c8e
        MOV_P            R5, 0, R0, R0, R0   # 0x4c92
        LD_LOCAL         R0, 24   # 0x4c96
        C_XOR            R0, R12   # 0x4c9a
        MOVI48           R4, 2147483648   # 0x4c9c
        C_AND            R0, R4   # 0x4ca2
        MOVI             R4, 127   # 0x4ca4
        SETP_LT_NP       P0, R0, R4, R3   # 0x4ca8
        MOVI48           R6, 2139095040   # 0x4cac
        MOV_P            R5, 0, R6, R0, R0   # 0x4cb2
        SETP_EQ_NP       P0, R0, R14, R6   # 0x4cb6
        MOV_P            R5, 0, R1, R0, R0   # 0x4cba
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4cbe
        MOV_P            R5, 1, R1, R0, R0   # 0x4cc2
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4cc6
        MOV_P            R5, 1, R6, R0, R0   # 0x4cca
        SETP_EQ_NP       P1, R0, R2, R6   # 0x4cce
        MOV_P            R5, 1, R6, R0, R0   # 0x4cd2
        OR               R4, R5, R0, R0   # 0x4cd6
        MOVI48           R0, 2147483647   # 0x4cda
        SEL              R0, 0, R0, R4, R0   # 0x4ce0
        MOV_P            R4, 1, R0, R0, R0   # 0x4ce4
        OR               R0, R2, R14, R0   # 0x4ce8
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x4cec
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x4cf0
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x4cf4
        MOVI48           R0, 2147483647   # 0x4cf8
        MOV_P            R4, 2, R0, R0, R0   # 0x4cfe
        MOV_P            R4, 1, R0, R0, R0   # 0x4d02
        MOV_P            R4, 0, R0, R0, R0   # 0x4d06
        MOVI48           R2, 4294967295   # 0x4d0a
        LD_LOCAL         R0, 40   # 0x4d10
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x4d14
        LD_PRED_LOCAL    2, 192   # 0x4d18
        BRA_PRED         0, L4f56   # 0x4d1c
        BRA              L4f5c   # 0x4d20
L4d24:  MOVI48           R0, 8388608   # 0x4d24
        LD_LOCAL         R14, 72   # 0x4d2a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4d2e
        ST_PRED_LOCAL    1, 32   # 0x4d32
        MOVI48           R8, 8388608   # 0x4d36
        LD_LOCAL         R0, 124   # 0x4d3c
        SEL              R1, 0, R0, R14, R0   # 0x4d40
        MOVI48           R0, 8388607   # 0x4d44
        C_AND            R0, R1   # 0x4d4a
        MOVI48           R9, 8388607   # 0x4d4c
        MOVI48           R13, 1065353216   # 0x4d52
        C_OR             R0, R13   # 0x4d58
        RCP_F32          R2, R0, R0, R0   # 0x4d5a
        FNEG_F0          R5, R0, R0, R0   # 0x4d5e
        FFMA_F0          R3, R5, R2, R13   # 0x4d62
        FFMA_ACC_F0      R2, R2, R3   # 0x4d66
        LD_LOCAL         R3, 20   # 0x4d68
        FSUB             R12, R13, R3, R0   # 0x4d6c
        FABS_F0          R3, R12, R0, R0   # 0x4d70
        MOVI48           R4, 1266679808   # 0x4d74
        C_FMUL           R3, R4   # 0x4d7a
        FFMA_F0          R6, R5, R2, R13   # 0x4d7c
        FFMA_F0          R7, R2, R6, R2   # 0x4d80
        MOVI48           R2, 2147483647   # 0x4d84
        C_AND            R2, R12   # 0x4d8a
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x4d8c
        SEL              R10, 2, R3, R2, R0   # 0x4d90
        AND              R3, R10, R9, R0   # 0x4d94
        OR               R6, R3, R13, R0   # 0x4d98
        FMUL             R3, R6, R7, R0   # 0x4d9c
        FFMA_F0          R8, R5, R3, R6   # 0x4da0
        FFMA_ACC_F0      R3, R8, R7   # 0x4da4
        ADDI             R7, R3, -1   # 0x4da6
        FSUB             R8, R3, R7, R0   # 0x4daa
        MOVI48           R4, 1056964608   # 0x4dae
        C_FMUL           R8, R4   # 0x4db4
        FFMA_F0          R9, R5, R3, R6   # 0x4db6
        FFMA_F0          R0, R0, R8, R9   # 0x4dba
        ANDI             R8, R3, 1   # 0x4dbe
        SETP_NE_NPI      P0, R0, R8, 0   # 0x4dc2
        SEL              R8, 0, R7, R3, R0   # 0x4dc6
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x4dca
        SEL              R8, 1, R8, R3, R0   # 0x4dce
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4dd2
        MOV_P            R8, 1, R7, R0, R0   # 0x4dd6
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x4dda
        SEL              R0, 1, R8, R3, R0   # 0x4dde
        ADDI             R7, R3, 1   # 0x4de2
        FSUB             R3, R7, R3, R0   # 0x4de6
        C_FMUL           R3, R4   # 0x4dea
        SEL              R8, 0, R7, R0, R0   # 0x4dec
        FFMA_F0          R3, R5, R3, R9   # 0x4df0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4df4
        SEL              R8, 0, R8, R0, R0   # 0x4df8
        MOVI             R11, 0   # 0x4dfc
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x4e00
        MOV_P            R8, 0, R7, R0, R0   # 0x4e04
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x4e08
        MOV_P            R0, 0, R8, R0, R0   # 0x4e0c
        SHRI             R1, R1, 23   # 0x4e10
        MOVI             R4, 24   # 0x4e14
        LD_PRED_LOCAL    1, 32   # 0x4e18
        SEL              R3, 0, R4, R11, R0   # 0x4e1c
        SUB              R1, R3, R1, R0   # 0x4e20
        SHRI             R3, R10, 23   # 0x4e24
        SEL              R7, 2, R4, R11, R0   # 0x4e28
        C_SUB            R3, R7   # 0x4e2c
        C_ADD            R1, R3   # 0x4e2e
        SHRI             R3, R0, 23   # 0x4e30
        C_ADD            R3, R1   # 0x4e34
        MOVI             R1, 1   # 0x4e36
        SUB              R7, R1, R3, R0   # 0x4e3a
        SETP_LT_NP       P0, R0, R4, R7   # 0x4e3e
        ST_PRED_LOCAL    1, 32   # 0x4e42
        MOV_P            R7, 0, R4, R0, R0   # 0x4e46
        FFMA_ACC_F0      R6, R5, R0   # 0x4e4a
        MOVI48           R4, 8388607   # 0x4e4c
        C_AND            R0, R4   # 0x4e52
        ADDI             R5, R7, -1   # 0x4e54
        SHL              R5, R1, R5, R0   # 0x4e58
        SHL              R8, R1, R7, R0   # 0x4e5c
        ADDI             R8, R8, -1   # 0x4e60
        MOVI48           R4, 8388608   # 0x4e64
        OR               R9, R0, R4, R0   # 0x4e6a
        C_AND            R8, R9   # 0x4e6e
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4e70
        ST_PRED_LOCAL    1, 200   # 0x4e74
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4e78
        ST_PRED_LOCAL    1, 204   # 0x4e7c
        SHR              R5, R9, R7, R0   # 0x4e80
        ANDI             R7, R5, 1   # 0x4e84
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4e88
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x4e8c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4e90
        PAND             P0, 2, 0   # 0x4e94
        POR              P0, 1, 0   # 0x4e96
        LD_PRED_LOCAL    2, 200   # 0x4e98
        PAND             P0, 1, 0   # 0x4e9c
        ADDI             R3, R3, -127   # 0x4e9e
        SHLI             R6, R3, 23   # 0x4ea2
        C_OR             R0, R6   # 0x4ea6
        LD_PRED_LOCAL    2, 196   # 0x4ea8
        POR              P0, 1, 0   # 0x4eac
        C_ADD            R0, R13   # 0x4eae
        ADDI_P           R5, 0, R5, 1   # 0x4eb0
        LD_PRED_LOCAL    1, 32   # 0x4eb4
        MOV_P            R5, 0, R11, R0, R0   # 0x4eb8
        MOVI48           R4, 4294967169   # 0x4ebc
        SETP_LT_NP       P0, R0, R4, R3   # 0x4ec2
        MOV_P            R5, 0, R0, R0, R0   # 0x4ec6
        MOVI             R0, 127   # 0x4eca
        SETP_LT_NP       P0, R0, R0, R3   # 0x4ece
        MOVI48           R6, 2139095040   # 0x4ed2
        MOV_P            R5, 0, R6, R0, R0   # 0x4ed8
        SETP_EQ_NP       P0, R0, R14, R6   # 0x4edc
        MOV_P            R5, 0, R11, R0, R0   # 0x4ee0
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4ee4
        MOV_P            R5, 1, R11, R0, R0   # 0x4ee8
        LD_LOCAL         R0, 24   # 0x4eec
        C_XOR            R0, R12   # 0x4ef0
        MOVI48           R3, 2147483648   # 0x4ef2
        C_AND            R0, R3   # 0x4ef8
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4efa
        MOV_P            R5, 1, R6, R0, R0   # 0x4efe
        SETP_EQ_NP       P1, R0, R2, R6   # 0x4f02
        MOV_P            R5, 1, R6, R0, R0   # 0x4f06
        OR               R4, R5, R0, R0   # 0x4f0a
        MOVI48           R0, 2147483647   # 0x4f0e
        SEL              R0, 0, R0, R4, R0   # 0x4f14
        MOV_P            R4, 1, R0, R0, R0   # 0x4f18
        OR               R0, R2, R14, R0   # 0x4f1c
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x4f20
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x4f24
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x4f28
        MOVI48           R0, 2147483647   # 0x4f2c
        MOV_P            R4, 2, R0, R0, R0   # 0x4f32
        MOV_P            R4, 1, R0, R0, R0   # 0x4f36
        MOV_P            R4, 0, R0, R0, R0   # 0x4f3a
        LD_LOCAL         R0, 40   # 0x4f3e
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x4f42
        LD_PRED_LOCAL    2, 192   # 0x4f46
        PXOR             P0, 0, 1   # 0x4f4a
        MOVI48           R2, 4294967295   # 0x4f4c
        BRA_PRED         0, L4f5c   # 0x4f52
L4f56:  ST_LOCAL         R4, 40   # 0x4f56
        C_MOV            R2, R1   # 0x4f5a
L4f5c:  ST_LOCAL         R2, 52   # 0x4f5c
        LD_LOCAL         R0, 36   # 0x4f60
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4f64
        PXOR             P0, 0, 1   # 0x4f68
        BRA_PRED         0, L51a0   # 0x4f6a
        MOVI48           R0, 3212836864   # 0x4f6e
        LD_LOCAL         R1, 16   # 0x4f74
        FSUB             R12, R0, R1, R0   # 0x4f78
        MOVI48           R0, 8388608   # 0x4f7c
        LD_LOCAL         R14, 68   # 0x4f82
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4f86
        ST_PRED_LOCAL    1, 32   # 0x4f8a
        MOVI48           R8, 8388608   # 0x4f8e
        LD_LOCAL         R0, 120   # 0x4f94
        SEL              R5, 0, R0, R14, R0   # 0x4f98
        MOVI48           R0, 8388607   # 0x4f9c
        C_AND            R0, R5   # 0x4fa2
        MOVI48           R9, 8388607   # 0x4fa4
        C_OR             R0, R13   # 0x4faa
        RCP_F32          R2, R0, R0, R0   # 0x4fac
        FNEG_F0          R4, R0, R0, R0   # 0x4fb0
        FFMA_F0          R3, R4, R2, R13   # 0x4fb4
        FFMA_ACC_F0      R2, R2, R3   # 0x4fb8
        FABS_F0          R3, R12, R0, R0   # 0x4fba
        MOVI48           R1, 1266679808   # 0x4fbe
        C_FMUL           R3, R1   # 0x4fc4
        FFMA_F0          R6, R4, R2, R13   # 0x4fc6
        FFMA_F0          R7, R2, R6, R2   # 0x4fca
        MOVI48           R1, 2147483647   # 0x4fce
        AND              R2, R12, R1, R0   # 0x4fd4
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x4fd8
        SEL              R10, 2, R3, R2, R0   # 0x4fdc
        AND              R3, R10, R9, R0   # 0x4fe0
        OR               R6, R3, R13, R0   # 0x4fe4
        FMUL             R3, R6, R7, R0   # 0x4fe8
        FFMA_F0          R8, R4, R3, R6   # 0x4fec
        FFMA_ACC_F0      R3, R8, R7   # 0x4ff0
        ADDI             R7, R3, -1   # 0x4ff2
        FSUB             R8, R3, R7, R0   # 0x4ff6
        MOVI48           R1, 1056964608   # 0x4ffa
        C_FMUL           R8, R1   # 0x5000
        FFMA_F0          R9, R4, R3, R6   # 0x5002
        FFMA_F0          R0, R0, R8, R9   # 0x5006
        ANDI             R8, R3, 1   # 0x500a
        SETP_NE_NPI      P0, R0, R8, 0   # 0x500e
        SEL              R8, 0, R7, R3, R0   # 0x5012
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x5016
        SEL              R8, 1, R8, R3, R0   # 0x501a
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x501e
        MOV_P            R8, 1, R7, R0, R0   # 0x5022
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x5026
        SEL              R0, 1, R8, R3, R0   # 0x502a
        ADDI             R7, R3, 1   # 0x502e
        FSUB             R3, R7, R3, R0   # 0x5032
        C_FMUL           R3, R1   # 0x5036
        SEL              R8, 0, R7, R0, R0   # 0x5038
        FFMA_F0          R3, R4, R3, R9   # 0x503c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5040
        SEL              R8, 0, R8, R0, R0   # 0x5044
        MOVI             R11, 0   # 0x5048
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x504c
        MOV_P            R8, 0, R7, R0, R0   # 0x5050
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x5054
        MOV_P            R0, 0, R8, R0, R0   # 0x5058
        SHRI             R3, R5, 23   # 0x505c
        MOVI             R1, 24   # 0x5060
        LD_PRED_LOCAL    1, 32   # 0x5064
        SEL              R5, 0, R1, R11, R0   # 0x5068
        SUB              R3, R5, R3, R0   # 0x506c
        SHRI             R5, R10, 23   # 0x5070
        SEL              R7, 2, R1, R11, R0   # 0x5074
        C_SUB            R5, R7   # 0x5078
        C_ADD            R3, R5   # 0x507a
        SHRI             R5, R0, 23   # 0x507c
        C_ADD            R3, R5   # 0x5080
        MOVI             R8, 1   # 0x5082
        SUB              R5, R8, R3, R0   # 0x5086
        SETP_LT_NP       P0, R0, R1, R5   # 0x508a
        ST_PRED_LOCAL    1, 32   # 0x508e
        MOV_P            R5, 0, R1, R0, R0   # 0x5092
        FFMA_ACC_F0      R6, R4, R0   # 0x5096
        MOVI48           R1, 8388607   # 0x5098
        C_AND            R0, R1   # 0x509e
        ADDI             R4, R5, -1   # 0x50a0
        SHL              R4, R8, R4, R0   # 0x50a4
        SHL              R7, R8, R5, R0   # 0x50a8
        ADDI             R7, R7, -1   # 0x50ac
        MOVI48           R1, 8388608   # 0x50b0
        OR               R8, R0, R1, R0   # 0x50b6
        C_AND            R7, R8   # 0x50ba
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x50bc
        ST_PRED_LOCAL    1, 200   # 0x50c0
        SETP_EQ_NP       P0, R0, R7, R4   # 0x50c4
        ST_PRED_LOCAL    1, 204   # 0x50c8
        SHR              R4, R8, R5, R0   # 0x50cc
        ANDI             R5, R4, 1   # 0x50d0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x50d4
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x50d8
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x50dc
        PAND             P0, 2, 0   # 0x50e0
        POR              P0, 1, 0   # 0x50e2
        LD_PRED_LOCAL    2, 200   # 0x50e4
        PAND             P0, 1, 0   # 0x50e8
        ADDI             R3, R3, -127   # 0x50ea
        SHLI             R5, R3, 23   # 0x50ee
        C_OR             R0, R5   # 0x50f2
        LD_PRED_LOCAL    2, 196   # 0x50f4
        POR              P0, 1, 0   # 0x50f8
        C_ADD            R0, R13   # 0x50fa
        ADDI_P           R4, 0, R4, 1   # 0x50fc
        LD_PRED_LOCAL    1, 32   # 0x5100
        MOV_P            R4, 0, R11, R0, R0   # 0x5104
        MOVI48           R1, 4294967169   # 0x5108
        SETP_LT_NP       P0, R0, R1, R3   # 0x510e
        MOV_P            R4, 0, R0, R0, R0   # 0x5112
        MOVI             R0, 127   # 0x5116
        SETP_LT_NP       P0, R0, R0, R3   # 0x511a
        MOVI48           R3, 2139095040   # 0x511e
        MOV_P            R4, 0, R3, R0, R0   # 0x5124
        SETP_EQ_NP       P0, R0, R14, R3   # 0x5128
        MOV_P            R4, 0, R11, R0, R0   # 0x512c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5130
        MOV_P            R4, 1, R11, R0, R0   # 0x5134
        LD_LOCAL         R0, 36   # 0x5138
        C_XOR            R0, R12   # 0x513c
        MOVI48           R1, 2147483648   # 0x513e
        C_AND            R0, R1   # 0x5144
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5146
        MOV_P            R4, 1, R3, R0, R0   # 0x514a
        SETP_EQ_NP       P1, R0, R2, R3   # 0x514e
        MOV_P            R4, 1, R3, R0, R0   # 0x5152
        C_OR             R4, R0   # 0x5156
        MOVI48           R0, 2147483647   # 0x5158
        SEL              R0, 0, R0, R4, R0   # 0x515e
        MOV_P            R4, 1, R0, R0, R0   # 0x5162
        OR               R0, R2, R14, R0   # 0x5166
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x516a
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x516e
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5172
        MOVI48           R0, 2147483647   # 0x5176
        MOV_P            R4, 2, R0, R0, R0   # 0x517c
        MOV_P            R4, 1, R0, R0, R0   # 0x5180
        MOV_P            R4, 0, R0, R0, R0   # 0x5184
        MOVI             R1, 2   # 0x5188
        LD_LOCAL         R0, 40   # 0x518c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x5190
        LD_PRED_LOCAL    2, 192   # 0x5194
        BRA_PRED         0, L53c8   # 0x5198
        BRA              L53d0   # 0x519c
L51a0:  MOVI48           R0, 8388608   # 0x51a0
        LD_LOCAL         R14, 68   # 0x51a6
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x51aa
        ST_PRED_LOCAL    1, 32   # 0x51ae
        MOVI48           R8, 8388608   # 0x51b2
        LD_LOCAL         R0, 120   # 0x51b8
        SEL              R5, 0, R0, R14, R0   # 0x51bc
        MOVI48           R0, 8388607   # 0x51c0
        C_AND            R0, R5   # 0x51c6
        MOVI48           R9, 8388607   # 0x51c8
        C_OR             R0, R13   # 0x51ce
        RCP_F32          R1, R0, R0, R0   # 0x51d0
        FNEG_F0          R4, R0, R0, R0   # 0x51d4
        FFMA_F0          R2, R4, R1, R13   # 0x51d8
        FFMA_ACC_F0      R1, R1, R2   # 0x51dc
        LD_LOCAL         R2, 16   # 0x51de
        FSUB             R12, R13, R2, R0   # 0x51e2
        FABS_F0          R3, R12, R0, R0   # 0x51e6
        MOVI48           R2, 1266679808   # 0x51ea
        C_FMUL           R3, R2   # 0x51f0
        FFMA_F0          R6, R4, R1, R13   # 0x51f2
        FFMA_F0          R7, R1, R6, R1   # 0x51f6
        MOVI48           R1, 2147483647   # 0x51fa
        C_AND            R1, R12   # 0x5200
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x5202
        SEL              R10, 2, R3, R1, R0   # 0x5206
        AND              R3, R10, R9, R0   # 0x520a
        OR               R6, R3, R13, R0   # 0x520e
        FMUL             R3, R6, R7, R0   # 0x5212
        FFMA_F0          R8, R4, R3, R6   # 0x5216
        FFMA_ACC_F0      R3, R8, R7   # 0x521a
        ADDI             R7, R3, -1   # 0x521c
        FSUB             R8, R3, R7, R0   # 0x5220
        MOVI48           R2, 1056964608   # 0x5224
        C_FMUL           R8, R2   # 0x522a
        FFMA_F0          R9, R4, R3, R6   # 0x522c
        FFMA_F0          R0, R0, R8, R9   # 0x5230
        ANDI             R8, R3, 1   # 0x5234
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5238
        SEL              R8, 0, R7, R3, R0   # 0x523c
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x5240
        SEL              R8, 1, R8, R3, R0   # 0x5244
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5248
        MOV_P            R8, 1, R7, R0, R0   # 0x524c
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x5250
        SEL              R0, 1, R8, R3, R0   # 0x5254
        ADDI             R7, R3, 1   # 0x5258
        FSUB             R3, R7, R3, R0   # 0x525c
        C_FMUL           R3, R2   # 0x5260
        SEL              R8, 0, R7, R0, R0   # 0x5262
        FFMA_F0          R3, R4, R3, R9   # 0x5266
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x526a
        SEL              R8, 0, R8, R0, R0   # 0x526e
        MOVI             R11, 0   # 0x5272
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x5276
        MOV_P            R8, 0, R7, R0, R0   # 0x527a
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x527e
        MOV_P            R0, 0, R8, R0, R0   # 0x5282
        SHRI             R3, R5, 23   # 0x5286
        MOVI             R2, 24   # 0x528a
        LD_PRED_LOCAL    1, 32   # 0x528e
        SEL              R5, 0, R2, R11, R0   # 0x5292
        SUB              R3, R5, R3, R0   # 0x5296
        SHRI             R5, R10, 23   # 0x529a
        SEL              R7, 2, R2, R11, R0   # 0x529e
        C_SUB            R5, R7   # 0x52a2
        C_ADD            R3, R5   # 0x52a4
        SHRI             R5, R0, 23   # 0x52a6
        C_ADD            R3, R5   # 0x52aa
        MOVI             R8, 1   # 0x52ac
        SUB              R5, R8, R3, R0   # 0x52b0
        SETP_LT_NP       P0, R0, R2, R5   # 0x52b4
        ST_PRED_LOCAL    1, 32   # 0x52b8
        MOV_P            R5, 0, R2, R0, R0   # 0x52bc
        FFMA_ACC_F0      R6, R4, R0   # 0x52c0
        MOVI48           R2, 8388607   # 0x52c2
        C_AND            R0, R2   # 0x52c8
        ADDI             R4, R5, -1   # 0x52ca
        SHL              R4, R8, R4, R0   # 0x52ce
        SHL              R7, R8, R5, R0   # 0x52d2
        ADDI             R7, R7, -1   # 0x52d6
        MOVI48           R2, 8388608   # 0x52da
        OR               R8, R0, R2, R0   # 0x52e0
        C_AND            R7, R8   # 0x52e4
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x52e6
        ST_PRED_LOCAL    1, 200   # 0x52ea
        SETP_EQ_NP       P0, R0, R7, R4   # 0x52ee
        ST_PRED_LOCAL    1, 204   # 0x52f2
        SHR              R4, R8, R5, R0   # 0x52f6
        ANDI             R5, R4, 1   # 0x52fa
        SETP_NE_NPI      P0, R0, R5, 0   # 0x52fe
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x5302
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5306
        PAND             P0, 2, 0   # 0x530a
        POR              P0, 1, 0   # 0x530c
        LD_PRED_LOCAL    2, 200   # 0x530e
        PAND             P0, 1, 0   # 0x5312
        ADDI             R3, R3, -127   # 0x5314
        SHLI             R5, R3, 23   # 0x5318
        C_OR             R0, R5   # 0x531c
        LD_PRED_LOCAL    2, 196   # 0x531e
        POR              P0, 1, 0   # 0x5322
        C_ADD            R0, R13   # 0x5324
        ADDI_P           R4, 0, R4, 1   # 0x5326
        LD_PRED_LOCAL    1, 32   # 0x532a
        MOV_P            R4, 0, R11, R0, R0   # 0x532e
        MOVI48           R2, 4294967169   # 0x5332
        SETP_LT_NP       P0, R0, R2, R3   # 0x5338
        MOV_P            R4, 0, R0, R0, R0   # 0x533c
        MOVI             R0, 127   # 0x5340
        SETP_LT_NP       P0, R0, R0, R3   # 0x5344
        MOVI48           R3, 2139095040   # 0x5348
        MOV_P            R4, 0, R3, R0, R0   # 0x534e
        SETP_EQ_NP       P0, R0, R14, R3   # 0x5352
        MOV_P            R4, 0, R11, R0, R0   # 0x5356
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x535a
        MOV_P            R4, 1, R11, R0, R0   # 0x535e
        LD_LOCAL         R0, 36   # 0x5362
        C_XOR            R0, R12   # 0x5366
        MOVI48           R2, 2147483648   # 0x5368
        C_AND            R0, R2   # 0x536e
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5370
        MOV_P            R4, 1, R3, R0, R0   # 0x5374
        SETP_EQ_NP       P1, R0, R1, R3   # 0x5378
        MOV_P            R4, 1, R3, R0, R0   # 0x537c
        C_OR             R4, R0   # 0x5380
        MOVI48           R0, 2147483647   # 0x5382
        SEL              R0, 0, R0, R4, R0   # 0x5388
        MOV_P            R4, 1, R0, R0, R0   # 0x538c
        OR               R0, R1, R14, R0   # 0x5390
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x5394
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x5398
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x539c
        MOVI48           R0, 2147483647   # 0x53a0
        MOV_P            R4, 2, R0, R0, R0   # 0x53a6
        MOV_P            R4, 1, R0, R0, R0   # 0x53aa
        MOV_P            R4, 0, R0, R0, R0   # 0x53ae
        LD_LOCAL         R0, 40   # 0x53b2
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x53b6
        LD_PRED_LOCAL    2, 192   # 0x53ba
        PXOR             P0, 0, 1   # 0x53be
        MOVI             R1, 3   # 0x53c0
        BRA_PRED         0, L53d0   # 0x53c4
L53c8:  ST_LOCAL         R4, 40   # 0x53c8
        ST_LOCAL         R1, 52   # 0x53cc
L53d0:  LD_LOCAL         R0, 28   # 0x53d0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x53d4
        PXOR             P0, 0, 1   # 0x53d8
        BRA_PRED         0, L5626   # 0x53da
        MOVI48           R0, 3212836864   # 0x53de
        LD_LOCAL         R1, 12   # 0x53e4
        FSUB             R14, R0, R1, R0   # 0x53e8
        MOVI48           R0, 8388608   # 0x53ec
        LD_LOCAL         R13, 64   # 0x53f2
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x53f6
        ST_PRED_LOCAL    1, 32   # 0x53fa
        MOVI48           R9, 8388608   # 0x53fe
        LD_LOCAL         R0, 116   # 0x5404
        SEL              R5, 0, R0, R13, R0   # 0x5408
        MOVI48           R0, 8388607   # 0x540c
        C_AND            R0, R5   # 0x5412
        MOVI48           R11, 8388607   # 0x5414
        MOVI48           R8, 1065353216   # 0x541a
        C_OR             R0, R8   # 0x5420
        RCP_F32          R2, R0, R0, R0   # 0x5422
        FNEG_F0          R4, R0, R0, R0   # 0x5426
        FFMA_F0          R3, R4, R2, R8   # 0x542a
        FFMA_ACC_F0      R2, R2, R3   # 0x542e
        FABS_F0          R3, R14, R0, R0   # 0x5430
        MOVI48           R1, 1266679808   # 0x5434
        C_FMUL           R3, R1   # 0x543a
        FFMA_F0          R6, R4, R2, R8   # 0x543c
        FFMA_F0          R7, R2, R6, R2   # 0x5440
        MOVI48           R1, 2147483647   # 0x5444
        AND              R2, R14, R1, R0   # 0x544a
        SETP_LT_U_NP     P2, R0, R2, R9   # 0x544e
        SEL              R10, 2, R3, R2, R0   # 0x5452
        AND              R3, R10, R11, R0   # 0x5456
        OR               R6, R3, R8, R0   # 0x545a
        FMUL             R3, R6, R7, R0   # 0x545e
        FFMA_F0          R8, R4, R3, R6   # 0x5462
        FFMA_ACC_F0      R3, R8, R7   # 0x5466
        ADDI             R7, R3, -1   # 0x5468
        FSUB             R8, R3, R7, R0   # 0x546c
        MOVI48           R1, 1056964608   # 0x5470
        C_FMUL           R8, R1   # 0x5476
        FFMA_F0          R9, R4, R3, R6   # 0x5478
        FFMA_F0          R0, R0, R8, R9   # 0x547c
        ANDI             R8, R3, 1   # 0x5480
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5484
        SEL              R8, 0, R7, R3, R0   # 0x5488
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x548c
        SEL              R8, 1, R8, R3, R0   # 0x5490
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5494
        MOV_P            R8, 1, R7, R0, R0   # 0x5498
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x549c
        SEL              R0, 1, R8, R3, R0   # 0x54a0
        ADDI             R7, R3, 1   # 0x54a4
        FSUB             R3, R7, R3, R0   # 0x54a8
        C_FMUL           R3, R1   # 0x54ac
        SEL              R8, 0, R7, R0, R0   # 0x54ae
        FFMA_F0          R3, R4, R3, R9   # 0x54b2
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x54b6
        SEL              R8, 0, R8, R0, R0   # 0x54ba
        MOVI             R11, 0   # 0x54be
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x54c2
        MOV_P            R8, 0, R7, R0, R0   # 0x54c6
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x54ca
        MOV_P            R0, 0, R8, R0, R0   # 0x54ce
        SHRI             R3, R5, 23   # 0x54d2
        MOVI             R12, 24   # 0x54d6
        LD_PRED_LOCAL    1, 32   # 0x54da
        SEL              R5, 0, R12, R11, R0   # 0x54de
        SUB              R3, R5, R3, R0   # 0x54e2
        SHRI             R5, R10, 23   # 0x54e6
        SEL              R7, 2, R12, R11, R0   # 0x54ea
        C_SUB            R5, R7   # 0x54ee
        C_ADD            R3, R5   # 0x54f0
        SHRI             R5, R0, 23   # 0x54f2
        C_ADD            R3, R5   # 0x54f6
        MOVI             R1, 1   # 0x54f8
        SUB              R5, R1, R3, R0   # 0x54fc
        SETP_LT_NP       P0, R0, R12, R5   # 0x5500
        ST_PRED_LOCAL    1, 32   # 0x5504
        MOV_P            R5, 0, R12, R0, R0   # 0x5508
        FFMA_ACC_F0      R6, R4, R0   # 0x550c
        MOVI48           R4, 8388607   # 0x550e
        C_AND            R0, R4   # 0x5514
        ADDI             R4, R5, -1   # 0x5516
        SHL              R4, R1, R4, R0   # 0x551a
        SHL              R7, R1, R5, R0   # 0x551e
        ADDI             R7, R7, -1   # 0x5522
        MOVI48           R1, 8388608   # 0x5526
        OR               R8, R0, R1, R0   # 0x552c
        C_AND            R7, R8   # 0x5530
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x5532
        ST_PRED_LOCAL    1, 200   # 0x5536
        SETP_EQ_NP       P0, R0, R7, R4   # 0x553a
        ST_PRED_LOCAL    1, 204   # 0x553e
        SHR              R4, R8, R5, R0   # 0x5542
        ANDI             R5, R4, 1   # 0x5546
        SETP_NE_NPI      P0, R0, R5, 0   # 0x554a
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x554e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5552
        PAND             P0, 2, 0   # 0x5556
        POR              P0, 1, 0   # 0x5558
        LD_PRED_LOCAL    2, 200   # 0x555a
        PAND             P0, 1, 0   # 0x555e
        ADDI             R3, R3, -127   # 0x5560
        SHLI             R5, R3, 23   # 0x5564
        C_OR             R0, R5   # 0x5568
        LD_PRED_LOCAL    2, 196   # 0x556a
        POR              P0, 1, 0   # 0x556e
        MOVI48           R1, 1065353216   # 0x5570
        C_ADD            R0, R1   # 0x5576
        ADDI_P           R4, 0, R4, 1   # 0x5578
        LD_PRED_LOCAL    1, 32   # 0x557c
        MOV_P            R4, 0, R11, R0, R0   # 0x5580
        MOVI48           R1, 4294967169   # 0x5584
        SETP_LT_NP       P0, R0, R1, R3   # 0x558a
        MOV_P            R4, 0, R0, R0, R0   # 0x558e
        MOVI             R0, 127   # 0x5592
        SETP_LT_NP       P0, R0, R0, R3   # 0x5596
        MOVI48           R3, 2139095040   # 0x559a
        MOV_P            R4, 0, R3, R0, R0   # 0x55a0
        SETP_EQ_NP       P0, R0, R13, R3   # 0x55a4
        MOV_P            R4, 0, R11, R0, R0   # 0x55a8
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x55ac
        MOV_P            R4, 1, R11, R0, R0   # 0x55b0
        LD_LOCAL         R5, 28   # 0x55b4
        XOR              R0, R14, R5, R0   # 0x55b8
        MOVI48           R1, 2147483648   # 0x55bc
        C_AND            R0, R1   # 0x55c2
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x55c4
        MOV_P            R4, 1, R3, R0, R0   # 0x55c8
        SETP_EQ_NP       P1, R0, R2, R3   # 0x55cc
        MOV_P            R4, 1, R3, R0, R0   # 0x55d0
        OR               R1, R4, R0, R0   # 0x55d4
        MOVI48           R0, 2147483647   # 0x55d8
        SEL              R0, 0, R0, R1, R0   # 0x55de
        MOV_P            R1, 1, R0, R0, R0   # 0x55e2
        OR               R0, R2, R13, R0   # 0x55e6
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x55ea
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x55ee
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x55f2
        MOVI48           R0, 2147483647   # 0x55f6
        MOV_P            R1, 2, R0, R0, R0   # 0x55fc
        MOV_P            R1, 1, R0, R0, R0   # 0x5600
        MOV_P            R1, 0, R0, R0, R0   # 0x5604
        MOVI             R2, 4   # 0x5608
        LD_LOCAL         R0, 40   # 0x560c
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x5610
        LD_PRED_LOCAL    2, 192   # 0x5614
        C_MOV            R4, R5   # 0x5618
        LD_LOCAL         R14, 52   # 0x561a
        BRA_PRED         0, L586c   # 0x561e
        BRA              L5872   # 0x5622
L5626:  MOVI48           R0, 1082130432   # 0x5626
        LD_LOCAL         R1, 12   # 0x562c
        FSUB             R14, R0, R1, R0   # 0x5630
        MOVI48           R0, 8388608   # 0x5634
        LD_LOCAL         R13, 64   # 0x563a
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x563e
        ST_PRED_LOCAL    1, 32   # 0x5642
        MOVI48           R9, 8388608   # 0x5646
        LD_LOCAL         R0, 116   # 0x564c
        SEL              R5, 0, R0, R13, R0   # 0x5650
        MOVI48           R0, 8388607   # 0x5654
        C_AND            R0, R5   # 0x565a
        MOVI48           R11, 8388607   # 0x565c
        MOVI48           R8, 1065353216   # 0x5662
        C_OR             R0, R8   # 0x5668
        RCP_F32          R2, R0, R0, R0   # 0x566a
        FNEG_F0          R4, R0, R0, R0   # 0x566e
        FFMA_F0          R3, R4, R2, R8   # 0x5672
        FFMA_ACC_F0      R2, R2, R3   # 0x5676
        FABS_F0          R3, R14, R0, R0   # 0x5678
        MOVI48           R1, 1266679808   # 0x567c
        C_FMUL           R3, R1   # 0x5682
        FFMA_F0          R6, R4, R2, R8   # 0x5684
        FFMA_F0          R7, R2, R6, R2   # 0x5688
        MOVI48           R1, 2147483647   # 0x568c
        AND              R2, R14, R1, R0   # 0x5692
        SETP_LT_U_NP     P2, R0, R2, R9   # 0x5696
        SEL              R10, 2, R3, R2, R0   # 0x569a
        AND              R3, R10, R11, R0   # 0x569e
        OR               R6, R3, R8, R0   # 0x56a2
        FMUL             R3, R6, R7, R0   # 0x56a6
        FFMA_F0          R8, R4, R3, R6   # 0x56aa
        FFMA_ACC_F0      R3, R8, R7   # 0x56ae
        ADDI             R7, R3, -1   # 0x56b0
        FSUB             R8, R3, R7, R0   # 0x56b4
        MOVI48           R1, 1056964608   # 0x56b8
        C_FMUL           R8, R1   # 0x56be
        FFMA_F0          R9, R4, R3, R6   # 0x56c0
        FFMA_F0          R0, R0, R8, R9   # 0x56c4
        ANDI             R8, R3, 1   # 0x56c8
        SETP_NE_NPI      P0, R0, R8, 0   # 0x56cc
        SEL              R8, 0, R7, R3, R0   # 0x56d0
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x56d4
        SEL              R8, 1, R8, R3, R0   # 0x56d8
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x56dc
        MOV_P            R8, 1, R7, R0, R0   # 0x56e0
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x56e4
        SEL              R0, 1, R8, R3, R0   # 0x56e8
        ADDI             R7, R3, 1   # 0x56ec
        FSUB             R3, R7, R3, R0   # 0x56f0
        C_FMUL           R3, R1   # 0x56f4
        SEL              R8, 0, R7, R0, R0   # 0x56f6
        FFMA_F0          R3, R4, R3, R9   # 0x56fa
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x56fe
        SEL              R8, 0, R8, R0, R0   # 0x5702
        MOVI             R11, 0   # 0x5706
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x570a
        MOV_P            R8, 0, R7, R0, R0   # 0x570e
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x5712
        MOV_P            R0, 0, R8, R0, R0   # 0x5716
        SHRI             R3, R5, 23   # 0x571a
        MOVI             R12, 24   # 0x571e
        LD_PRED_LOCAL    1, 32   # 0x5722
        SEL              R5, 0, R12, R11, R0   # 0x5726
        SUB              R3, R5, R3, R0   # 0x572a
        SHRI             R5, R10, 23   # 0x572e
        SEL              R7, 2, R12, R11, R0   # 0x5732
        C_SUB            R5, R7   # 0x5736
        C_ADD            R3, R5   # 0x5738
        SHRI             R5, R0, 23   # 0x573a
        C_ADD            R3, R5   # 0x573e
        MOVI             R1, 1   # 0x5740
        SUB              R5, R1, R3, R0   # 0x5744
        SETP_LT_NP       P0, R0, R12, R5   # 0x5748
        ST_PRED_LOCAL    1, 32   # 0x574c
        MOV_P            R5, 0, R12, R0, R0   # 0x5750
        FFMA_ACC_F0      R6, R4, R0   # 0x5754
        MOVI48           R4, 8388607   # 0x5756
        C_AND            R0, R4   # 0x575c
        ADDI             R4, R5, -1   # 0x575e
        SHL              R4, R1, R4, R0   # 0x5762
        SHL              R7, R1, R5, R0   # 0x5766
        ADDI             R7, R7, -1   # 0x576a
        MOVI48           R1, 8388608   # 0x576e
        OR               R8, R0, R1, R0   # 0x5774
        C_AND            R7, R8   # 0x5778
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x577a
        ST_PRED_LOCAL    1, 200   # 0x577e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5782
        ST_PRED_LOCAL    1, 204   # 0x5786
        SHR              R4, R8, R5, R0   # 0x578a
        ANDI             R5, R4, 1   # 0x578e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5792
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x5796
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x579a
        PAND             P0, 2, 0   # 0x579e
        POR              P0, 1, 0   # 0x57a0
        LD_PRED_LOCAL    2, 200   # 0x57a2
        PAND             P0, 1, 0   # 0x57a6
        ADDI             R3, R3, -127   # 0x57a8
        SHLI             R5, R3, 23   # 0x57ac
        C_OR             R0, R5   # 0x57b0
        LD_PRED_LOCAL    2, 196   # 0x57b2
        POR              P0, 1, 0   # 0x57b6
        MOVI48           R1, 1065353216   # 0x57b8
        C_ADD            R0, R1   # 0x57be
        ADDI_P           R4, 0, R4, 1   # 0x57c0
        LD_PRED_LOCAL    1, 32   # 0x57c4
        MOV_P            R4, 0, R11, R0, R0   # 0x57c8
        MOVI48           R1, 4294967169   # 0x57cc
        SETP_LT_NP       P0, R0, R1, R3   # 0x57d2
        MOV_P            R4, 0, R0, R0, R0   # 0x57d6
        MOVI             R0, 127   # 0x57da
        SETP_LT_NP       P0, R0, R0, R3   # 0x57de
        MOVI48           R3, 2139095040   # 0x57e2
        MOV_P            R4, 0, R3, R0, R0   # 0x57e8
        SETP_EQ_NP       P0, R0, R13, R3   # 0x57ec
        MOV_P            R4, 0, R11, R0, R0   # 0x57f0
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x57f4
        MOV_P            R4, 1, R11, R0, R0   # 0x57f8
        LD_LOCAL         R5, 28   # 0x57fc
        XOR              R0, R14, R5, R0   # 0x5800
        MOVI48           R1, 2147483648   # 0x5804
        C_AND            R0, R1   # 0x580a
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x580c
        MOV_P            R4, 1, R3, R0, R0   # 0x5810
        SETP_EQ_NP       P1, R0, R2, R3   # 0x5814
        MOV_P            R4, 1, R3, R0, R0   # 0x5818
        OR               R1, R4, R0, R0   # 0x581c
        MOVI48           R0, 2147483647   # 0x5820
        SEL              R0, 0, R0, R1, R0   # 0x5826
        MOV_P            R1, 1, R0, R0, R0   # 0x582a
        OR               R0, R2, R13, R0   # 0x582e
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x5832
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x5836
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x583a
        MOVI48           R0, 2147483647   # 0x583e
        MOV_P            R1, 2, R0, R0, R0   # 0x5844
        MOV_P            R1, 1, R0, R0, R0   # 0x5848
        MOV_P            R1, 0, R0, R0, R0   # 0x584c
        LD_LOCAL         R0, 40   # 0x5850
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x5854
        LD_PRED_LOCAL    2, 192   # 0x5858
        PXOR             P0, 0, 1   # 0x585c
        MOVI             R2, 5   # 0x585e
        C_MOV            R4, R5   # 0x5862
        LD_LOCAL         R14, 52   # 0x5864
        BRA_PRED         0, L5872   # 0x5868
L586c:  ST_LOCAL         R1, 40   # 0x586c
        C_MOV            R14, R2   # 0x5870
L5872:  MOVI             R1, 2   # 0x5872
        SETP_LT_NP       P0, R0, R1, R14   # 0x5876
        LD_LOCAL         R9, 76   # 0x587a
        LD_LOCAL         R8, 80   # 0x587e
        LD_LOCAL         R10, 100   # 0x5882
        LD_LOCAL         R3, 96   # 0x5886
        LD_LOCAL         R7, 84   # 0x588a
        LD_LOCAL         R13, 88   # 0x588e
        LD_LOCAL         R6, 24   # 0x5892
        BRA_PRED         0, L58ba   # 0x5896
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x589a
        BRA_PRED         0, L58ee   # 0x589e
        SETP_EQ_NPI      P0, R0, R14, 1   # 0x58a2
        BRA_PRED         0, L5924   # 0x58a6
        SETP_EQ_NPI      P0, R0, R14, 2   # 0x58aa
        BRA_PRED         4, L5966   # 0x58ae
        MOVI48           R9, 1065353216   # 0x58b2
        C_BRA            L590c   # 0x58b8
L58ba:  SETP_EQ_NPI      P0, R0, R14, 3   # 0x58ba
        BRA_PRED         0, L5906   # 0x58be
        SETP_EQ_NPI      P0, R0, R14, 4   # 0x58c2
        BRA_PRED         0, L5946   # 0x58c6
        SETP_EQ_NPI      P0, R0, R14, 5   # 0x58ca
        BRA_PRED         4, L5966   # 0x58ce
        MOVI48           R8, 3212836864   # 0x58d2
        MOVI             R3, 0   # 0x58d8
        MOVI             R7, 0   # 0x58dc
        MOVI             R13, 0   # 0x58e0
        MOVI             R10, 0   # 0x58e4
        MOVI             R9, 0   # 0x58e8
        C_BRA            L5966   # 0x58ec
L58ee:  MOVI             R9, 0   # 0x58ee
        MOVI48           R10, 1065353216   # 0x58f2
        MOVI48           R7, 1048576000   # 0x58f8
        MOVI48           R3, 1061158912   # 0x58fe
        C_BRA            L593a   # 0x5904
L5906:  MOVI48           R9, 3212836864   # 0x5906
L590c:  MOVI             R10, 0   # 0x590c
        MOVI48           R3, 1061158912   # 0x5910
        MOVI48           R7, 1061158912   # 0x5916
        MOVI48           R13, 1061158912   # 0x591c
        C_BRA            L5940   # 0x5922
L5924:  MOVI             R9, 0   # 0x5924
        MOVI48           R10, 3212836864   # 0x5928
        MOVI48           R7, 1061158912   # 0x592e
        MOVI48           R3, 1048576000   # 0x5934
L593a:  MOVI48           R13, 1048576000   # 0x593a
L5940:  MOVI             R8, 0   # 0x5940
        C_BRA            L5966   # 0x5944
L5946:  MOVI48           R8, 1065353216   # 0x5946
        MOVI             R10, 0   # 0x594c
        MOVI48           R3, 1061158912   # 0x5950
        MOVI48           R7, 1061158912   # 0x5956
        MOVI48           R13, 1061158912   # 0x595c
        MOVI             R9, 0   # 0x5962
L5966:  LD_LOCAL         R0, 12   # 0x5966
        LD_LOCAL         R5, 40   # 0x596a
        FFMA_F0          R11, R4, R5, R0   # 0x596e
        LD_LOCAL         R0, 16   # 0x5972
        LD_LOCAL         R2, 36   # 0x5976
        FFMA_F0          R4, R2, R5, R0   # 0x597a
        LD_LOCAL         R0, 20   # 0x597e
        FFMA_F0          R2, R6, R5, R0   # 0x5982
        MOVI48           R0, 4294967295   # 0x5986
        SETP_LT_NP       P0, R0, R0, R14   # 0x598c
        ST_LOCAL         R2, 52   # 0x5990
        ST_LOCAL         R4, 56   # 0x5994
        ST_LOCAL         R11, 64   # 0x5998
        BRA_PRED         4, L59b8   # 0x599c
        MOVI             R4, 0   # 0x59a0
        MOVI             R5, 0   # 0x59a4
        MOVI             R2, 0   # 0x59a8
        MOVI             R12, 0   # 0x59ac
        MOVI             R14, 0   # 0x59b0
        BRA              L5c70   # 0x59b4
L59b8:  LD_GLOBAL        R1, R1, 28   # 0x59b8
        LD_LOCAL         R0, 48   # 0x59bc
        ST_LOCAL         R0, 48   # 0x59c0
        MULI             R3, R0, 40   # 0x59c4
        LD_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x59c8
        FSUB             R5, R11, R0, R0   # 0x59cc
        ST_LOCAL         R5, 80   # 0x59d0
        LD_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x59d4
        FSUB             R4, R4, R0, R0   # 0x59d8
        ST_LOCAL         R4, 76   # 0x59dc
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x59e0
        FSUB             R0, R2, R0, R0   # 0x59e4
        ST_LOCAL         R0, 40   # 0x59e8
        FMUL             R0, R0, R0, R0   # 0x59ec
        FFMA_ACC_F0      R0, R4, R4   # 0x59f0
        FFMA_F0          R5, R5, R5, R0   # 0x59f2
        MOVI48           R2, 1266679808   # 0x59f6
        FMUL             R0, R5, R2, R0   # 0x59fc
        MOVI48           R10, 8388608   # 0x5a00
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x5a06
        SEL              R0, 0, R0, R5, R0   # 0x5a0a
        MOVI             R14, 0   # 0x5a0e
        SEL              R4, 0, R12, R14, R0   # 0x5a12
        SHRI             R6, R0, 23   # 0x5a16
        SUB              R4, R6, R4, R0   # 0x5a1a
        MOVI48           R6, 8388607   # 0x5a1e
        C_AND            R0, R6   # 0x5a24
        MOVI48           R11, 8388607   # 0x5a26
        ADDI             R4, R4, -127   # 0x5a2c
        ANDI             R6, R4, 1   # 0x5a30
        SHLI             R6, R6, 23   # 0x5a34
        C_OR             R0, R6   # 0x5a38
        MOVI48           R13, 1065353216   # 0x5a3a
        C_ADD            R0, R13   # 0x5a40
        RSQRT_F32        R6, R0, R0, R0   # 0x5a42
        FMUL             R7, R0, R6, R0   # 0x5a46
        MOVI48           R9, 1056964608   # 0x5a4a
        C_FMUL           R6, R9   # 0x5a50
        FNEG_F0          R8, R7, R0, R0   # 0x5a52
        FFMA_F0          R8, R8, R6, R9   # 0x5a56
        MOVI48           R12, 1056964608   # 0x5a5a
        FFMA_ACC_F0      R7, R7, R8   # 0x5a60
        FNEG_F0          R9, R7, R0, R0   # 0x5a62
        FFMA_ACC_F0      R0, R9, R7   # 0x5a66
        FFMA_ACC_F0      R6, R6, R8   # 0x5a68
        FFMA_F0          R0, R0, R6, R7   # 0x5a6a
        ANDI             R4, R4, 1022   # 0x5a6e
        SHLI             R4, R4, 22   # 0x5a72
        C_ADD            R4, R0   # 0x5a76
        MOVI48           R8, 2139095040   # 0x5a78
        SETP_EQ_NP       P0, R0, R5, R8   # 0x5a7e
        MOV_P            R4, 0, R5, R0, R0   # 0x5a82
        MOVI48           R7, 2147483647   # 0x5a86
        AND              R0, R5, R7, R0   # 0x5a8c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x5a90
        MOV_P            R4, 0, R5, R0, R0   # 0x5a94
        SETP_LT_NPI      P0, R0, R5, 0   # 0x5a98
        SEL              R5, 0, R7, R4, R0   # 0x5a9c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x5aa0
        MOV_P            R4, 0, R5, R0, R0   # 0x5aa4
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x5aa8
        MOV_P            R4, 0, R7, R0, R0   # 0x5aac
        AND              R5, R4, R7, R0   # 0x5ab0
        FMUL             R0, R5, R2, R0   # 0x5ab4
        SETP_LT_U_NP     P1, R0, R5, R10   # 0x5ab8
        SEL              R10, 1, R0, R5, R0   # 0x5abc
        AND              R0, R10, R11, R0   # 0x5ac0
        C_OR             R0, R13   # 0x5ac4
        RCP_F32          R7, R0, R0, R0   # 0x5ac6
        FNEG_F0          R6, R0, R0, R0   # 0x5aca
        FFMA_F0          R8, R6, R7, R13   # 0x5ace
        FFMA_ACC_F0      R7, R7, R8   # 0x5ad2
        FFMA_F0          R8, R6, R7, R13   # 0x5ad4
        FFMA_ACC_F0      R7, R7, R8   # 0x5ad8
        FFMA_F0          R8, R6, R7, R13   # 0x5ada
        FFMA_ACC_F0      R7, R8, R7   # 0x5ade
        ADDI             R8, R7, -1   # 0x5ae0
        FSUB             R9, R7, R8, R0   # 0x5ae4
        C_FMUL           R9, R12   # 0x5ae8
        MOVI             R2, 24   # 0x5aea
        FFMA_F0          R11, R6, R7, R13   # 0x5aee
        FFMA_F0          R0, R0, R9, R11   # 0x5af2
        ANDI             R9, R7, 1   # 0x5af6
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5afa
        SEL              R9, 0, R8, R7, R0   # 0x5afe
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5b02
        SEL              R9, 2, R9, R7, R0   # 0x5b06
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5b0a
        MOV_P            R9, 2, R8, R0, R0   # 0x5b0e
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x5b12
        SEL              R0, 2, R9, R7, R0   # 0x5b16
        ADDI             R8, R7, 1   # 0x5b1a
        FSUB             R7, R8, R7, R0   # 0x5b1e
        MOVI48           R9, 1056964608   # 0x5b22
        C_FMUL           R7, R9   # 0x5b28
        SEL              R9, 0, R8, R0, R0   # 0x5b2a
        FFMA_F0          R7, R6, R7, R11   # 0x5b2e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5b32
        SEL              R9, 0, R9, R0, R0   # 0x5b36
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x5b3a
        MOV_P            R9, 0, R8, R0, R0   # 0x5b3e
        SETP_LT_F_NP     P0, R0, R14, R11   # 0x5b42
        MOV_P            R0, 0, R9, R0, R0   # 0x5b46
        SHRI             R7, R10, 23   # 0x5b4a
        SEL              R8, 1, R2, R14, R0   # 0x5b4e
        SUB              R7, R8, R7, R0   # 0x5b52
        SHRI             R8, R0, 23   # 0x5b56
        ADD              R9, R8, R7, R0   # 0x5b5a
        MOVI48           R7, 4294967170   # 0x5b5e
        C_SUB            R7, R9   # 0x5b64
        SETP_LT_NP       P0, R0, R2, R7   # 0x5b66
        ST_PRED_LOCAL    1, 32   # 0x5b6a
        MOV_P            R7, 0, R2, R0, R0   # 0x5b6e
        FFMA_F0          R8, R6, R0, R13   # 0x5b72
        MOVI48           R2, 8388607   # 0x5b76
        C_AND            R0, R2   # 0x5b7c
        ADDI             R6, R7, -1   # 0x5b7e
        MOVI             R2, 1   # 0x5b82
        SHL              R10, R2, R6, R0   # 0x5b86
        SHL              R11, R2, R7, R0   # 0x5b8a
        MOVI48           R2, 8388608   # 0x5b8e
        OR               R12, R0, R2, R0   # 0x5b94
        SHR              R6, R12, R7, R0   # 0x5b98
        ADDI             R7, R11, -1   # 0x5b9c
        C_AND            R7, R12   # 0x5ba0
        SETP_LT_U_NP     P0, R0, R10, R7   # 0x5ba2
        ST_PRED_LOCAL    1, 200   # 0x5ba6
        SETP_EQ_NP       P0, R0, R7, R10   # 0x5baa
        ST_PRED_LOCAL    1, 204   # 0x5bae
        SHLI             R7, R9, 23   # 0x5bb2
        C_OR             R0, R7   # 0x5bb6
        ANDI             R7, R6, 1   # 0x5bb8
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5bbc
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x5bc0
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5bc4
        LD_LOCAL         R8, 80   # 0x5bc8
        PAND             P0, 2, 0   # 0x5bcc
        POR              P0, 1, 0   # 0x5bce
        LD_PRED_LOCAL    2, 192   # 0x5bd0
        LD_PRED_LOCAL    4, 196   # 0x5bd4
        PAND             P0, 2, 0   # 0x5bd8
        C_ADD            R0, R13   # 0x5bda
        LD_PRED_LOCAL    4, 192   # 0x5bdc
        POR              P0, 2, 0   # 0x5be0
        ADDI_P           R6, 0, R6, 1   # 0x5be2
        LD_PRED_LOCAL    1, 32   # 0x5be6
        MOV_P            R6, 0, R14, R0, R0   # 0x5bea
        MOVI48           R2, 4294967169   # 0x5bee
        SETP_LT_NP       P0, R0, R2, R9   # 0x5bf4
        MOV_P            R6, 0, R0, R0, R0   # 0x5bf8
        MOVI             R0, 127   # 0x5bfc
        SETP_LT_NP       P0, R0, R0, R9   # 0x5c00
        LD_LOCAL         R9, 76   # 0x5c04
        MOVI48           R2, 2139095040   # 0x5c08
        MOV_P            R6, 0, R2, R0, R0   # 0x5c0e
        SETP_EQ_NP       P0, R0, R5, R2   # 0x5c12
        MOV_P            R6, 0, R14, R0, R0   # 0x5c16
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x5c1a
        MOV_P            R6, 0, R2, R0, R0   # 0x5c1e
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x5c22
        MOVI48           R0, 2147483648   # 0x5c26
        C_AND            R0, R4   # 0x5c2c
        OR               R10, R6, R0, R0   # 0x5c2e
        LD_LOCAL         R6, 24   # 0x5c32
        MOVI48           R0, 2147483647   # 0x5c36
        MOV_P            R10, 0, R0, R0, R0   # 0x5c3c
        LD_LOCAL         R0, 48   # 0x5c40
        C_SHLI           R0, 2   # 0x5c44
        ADDI             R0, R0, 2560   # 0x5c46
        LD_GLOBAL_IDX    R12, R1, R3, 0, 36   # 0x5c4a
        LD_GLOBAL_IDX    R2, R1, R3, 0, 32   # 0x5c4e
        LD_GLOBAL_IDX    R5, R1, R3, 0, 28   # 0x5c52
        LD_GLOBAL_IDX    R13, R1, R3, 0, 24   # 0x5c56
        LD_GLOBAL_IDX    R7, R1, R3, 0, 20   # 0x5c5a
        LD_GLOBAL_IDX    R3, R1, R3, 0, 16   # 0x5c5e
        LD_GLOBAL_IDX    R4, R1, R0, 0, 0   # 0x5c62
        C_FMUL           R8, R10   # 0x5c66
        C_FMUL           R9, R10   # 0x5c68
        LD_LOCAL         R0, 40   # 0x5c6a
        C_FMUL           R10, R0   # 0x5c6e
L5c70:  LD_LOCAL         R0, 132   # 0x5c70
        C_FMUL           R2, R0   # 0x5c74
        ST_LOCAL         R2, 40   # 0x5c76
        LD_LOCAL         R0, 136   # 0x5c7a
        FMUL             R0, R0, R5, R0   # 0x5c7e
        ST_LOCAL         R0, 48   # 0x5c82
        LD_LOCAL         R0, 128   # 0x5c86
        C_FMUL           R12, R0   # 0x5c8a
        SETP_LT_F_NP     P0, R0, R14, R5   # 0x5c8c
        MOVI             R11, 2   # 0x5c90
        ST_LOCAL         R9, 76   # 0x5c94
        ST_LOCAL         R8, 80   # 0x5c98
        ST_LOCAL         R10, 100   # 0x5c9c
        BRA_PRED         4, L5cce   # 0x5ca0
        ST_LOCAL         R3, 96   # 0x5ca4
        MOVI48           R1, 2147483647   # 0x5ca8
        MOVI48           R5, 8388607   # 0x5cae
        LD_LOCAL         R2, 104   # 0x5cb4
        LD_LOCAL         R3, 108   # 0x5cb8
        LD_LOCAL         R4, 112   # 0x5cbc
        LD_LOCAL         R10, 36   # 0x5cc0
        MOVI48           R14, 8388608   # 0x5cc4
        BRA              L7110   # 0x5cca
L5cce:  FMUL             R0, R6, R10, R0   # 0x5cce
        LD_LOCAL         R1, 36   # 0x5cd2
        FFMA_ACC_F0      R0, R9, R1   # 0x5cd6
        LD_LOCAL         R1, 28   # 0x5cd8
        FFMA_F0          R1, R8, R1, R0   # 0x5cdc
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x5ce0
        FNEG_F0          R5, R8, R0, R0   # 0x5ce4
        MOV_P            R5, 0, R8, R0, R0   # 0x5ce8
        FNEG_F0          R2, R9, R0, R0   # 0x5cec
        MOV_P            R2, 0, R9, R0, R0   # 0x5cf0
        FNEG_F0          R0, R10, R0, R0   # 0x5cf4
        MOV_P            R0, 0, R10, R0, R0   # 0x5cf8
        ST_LOCAL         R0, 116   # 0x5cfc
        LD_LOCAL         R0, 92   # 0x5d00
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x5d04
        MOVI48           R14, 8388608   # 0x5d08
        ST_LOCAL         R2, 68   # 0x5d0e
        ST_LOCAL         R5, 72   # 0x5d12
        BRA_PRED         0, L5f4a   # 0x5d16
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5d1a
        SEL              R2, 0, R7, R13, R0   # 0x5d1e
        SETP_LT_F_NP     P0, R0, R13, R3   # 0x5d22
        SEL              R0, 0, R3, R2, R0   # 0x5d26
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x5d2a
        MOV_P            R2, 0, R0, R0, R0   # 0x5d2e
        ST_LOCAL         R3, 96   # 0x5d32
        LD_LOCAL         R3, 140   # 0x5d36
        SHLI             R0, R3, 13   # 0x5d3a
        C_XOR            R0, R3   # 0x5d3e
        SHRI             R5, R0, 17   # 0x5d40
        C_XOR            R0, R5   # 0x5d44
        SHLI             R5, R0, 5   # 0x5d46
        C_XOR            R0, R5   # 0x5d4a
        ST_LOCAL         R0, 140   # 0x5d4c
        SHRI             R0, R0, 8   # 0x5d50
        CVT_F32_U32      R6, R0, R0, R0   # 0x5d54
        MOVI48           R0, 864026624   # 0x5d58
        C_FMUL           R6, R0   # 0x5d5e
        SETP_LE_F_NP     P0, R0, R2, R6   # 0x5d60
        BRA_PRED         0, L5f52   # 0x5d64
        FABS_F0          R0, R2, R0, R0   # 0x5d68
        MOVI48           R3, 1266679808   # 0x5d6c
        C_FMUL           R0, R3   # 0x5d72
        MOVI48           R3, 2147483647   # 0x5d74
        AND              R5, R2, R3, R0   # 0x5d7a
        ST_LOCAL         R7, 84   # 0x5d7e
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x5d82
        SEL              R11, 1, R0, R5, R0   # 0x5d86
        MOVI48           R0, 8388607   # 0x5d8a
        C_AND            R0, R11   # 0x5d90
        MOVI48           R14, 1065353216   # 0x5d92
        C_OR             R0, R14   # 0x5d98
        RCP_F32          R7, R0, R0, R0   # 0x5d9a
        FNEG_F0          R10, R0, R0, R0   # 0x5d9e
        FFMA_F0          R8, R10, R7, R14   # 0x5da2
        FFMA_ACC_F0      R7, R7, R8   # 0x5da6
        FFMA_F0          R8, R10, R7, R14   # 0x5da8
        FFMA_ACC_F0      R7, R7, R8   # 0x5dac
        FFMA_F0          R8, R10, R7, R14   # 0x5dae
        FFMA_ACC_F0      R7, R8, R7   # 0x5db2
        ADDI             R8, R7, -1   # 0x5db4
        FSUB             R9, R7, R8, R0   # 0x5db8
        MOVI48           R3, 1056964608   # 0x5dbc
        C_FMUL           R9, R3   # 0x5dc2
        ST_LOCAL         R13, 88   # 0x5dc4
        ST_LOCAL         R12, 120   # 0x5dc8
        FFMA_F0          R12, R10, R7, R14   # 0x5dcc
        FFMA_F0          R0, R0, R9, R12   # 0x5dd0
        ANDI             R9, R7, 1   # 0x5dd4
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5dd8
        SEL              R9, 0, R8, R7, R0   # 0x5ddc
        MOVI             R14, 1   # 0x5de0
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5de4
        SEL              R9, 2, R9, R7, R0   # 0x5de8
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5dec
        MOV_P            R9, 2, R8, R0, R0   # 0x5df0
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5df4
        SEL              R0, 2, R9, R7, R0   # 0x5df8
        ADDI             R8, R7, 1   # 0x5dfc
        FSUB             R7, R8, R7, R0   # 0x5e00
        C_FMUL           R7, R3   # 0x5e04
        SEL              R9, 0, R8, R0, R0   # 0x5e06
        FFMA_F0          R7, R10, R7, R12   # 0x5e0a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5e0e
        SEL              R9, 0, R9, R0, R0   # 0x5e12
        MOVI             R3, 0   # 0x5e16
        SETP_LT_F_NP     P0, R0, R3, R7   # 0x5e1a
        MOV_P            R9, 0, R8, R0, R0   # 0x5e1e
        SETP_LT_F_NP     P0, R0, R3, R12   # 0x5e22
        MOV_P            R0, 0, R9, R0, R0   # 0x5e26
        SHRI             R7, R11, 23   # 0x5e2a
        MOVI             R11, 0   # 0x5e2e
        MOVI             R3, 24   # 0x5e32
        SEL              R8, 1, R3, R11, R0   # 0x5e36
        SUB              R7, R8, R7, R0   # 0x5e3a
        SHRI             R8, R0, 23   # 0x5e3e
        ADD              R9, R8, R7, R0   # 0x5e42
        MOVI48           R7, 4294967170   # 0x5e46
        C_SUB            R7, R9   # 0x5e4c
        SETP_LT_NP       P0, R0, R3, R7   # 0x5e4e
        ST_PRED_LOCAL    1, 32   # 0x5e52
        MOV_P            R7, 0, R3, R0, R0   # 0x5e56
        MOVI48           R3, 1065353216   # 0x5e5a
        FFMA_F0          R8, R10, R0, R3   # 0x5e60
        MOVI48           R3, 8388607   # 0x5e64
        C_AND            R0, R3   # 0x5e6a
        ADDI             R10, R7, -1   # 0x5e6c
        SHL              R12, R14, R10, R0   # 0x5e70
        SHL              R13, R14, R7, R0   # 0x5e74
        MOVI48           R3, 8388608   # 0x5e78
        OR               R14, R0, R3, R0   # 0x5e7e
        SHR              R10, R14, R7, R0   # 0x5e82
        ADDI             R7, R13, -1   # 0x5e86
        C_AND            R7, R14   # 0x5e8a
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x5e8c
        ST_PRED_LOCAL    1, 200   # 0x5e90
        SETP_EQ_NP       P0, R0, R7, R12   # 0x5e94
        ST_PRED_LOCAL    1, 204   # 0x5e98
        LD_LOCAL         R12, 120   # 0x5e9c
        LD_LOCAL         R13, 88   # 0x5ea0
        SHLI             R7, R9, 23   # 0x5ea4
        C_OR             R0, R7   # 0x5ea8
        ANDI             R7, R10, 1   # 0x5eaa
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5eae
        MOVI             R3, 0   # 0x5eb2
        SETP_LT_F_NP     P1, R0, R3, R8   # 0x5eb6
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5eba
        LD_LOCAL         R8, 80   # 0x5ebe
        PAND             P0, 2, 0   # 0x5ec2
        POR              P0, 1, 0   # 0x5ec4
        LD_PRED_LOCAL    2, 192   # 0x5ec6
        LD_PRED_LOCAL    4, 196   # 0x5eca
        PAND             P0, 2, 0   # 0x5ece
        MOVI48           R3, 1065353216   # 0x5ed0
        C_ADD            R0, R3   # 0x5ed6
        LD_PRED_LOCAL    4, 192   # 0x5ed8
        POR              P0, 2, 0   # 0x5edc
        ADDI_P           R10, 0, R10, 1   # 0x5ede
        LD_PRED_LOCAL    1, 32   # 0x5ee2
        MOV_P            R10, 0, R11, R0, R0   # 0x5ee6
        MOVI48           R3, 4294967169   # 0x5eea
        SETP_LT_NP       P0, R0, R3, R9   # 0x5ef0
        LD_LOCAL         R7, 84   # 0x5ef4
        MOV_P            R10, 0, R0, R0, R0   # 0x5ef8
        MOVI             R0, 127   # 0x5efc
        SETP_LT_NP       P0, R0, R0, R9   # 0x5f00
        LD_LOCAL         R9, 76   # 0x5f04
        MOVI48           R3, 2139095040   # 0x5f08
        MOV_P            R10, 0, R3, R0, R0   # 0x5f0e
        SETP_EQ_NP       P0, R0, R5, R3   # 0x5f12
        MOV_P            R10, 0, R11, R0, R0   # 0x5f16
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x5f1a
        MOV_P            R10, 0, R3, R0, R0   # 0x5f1e
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x5f22
        MOVI48           R0, 2147483648   # 0x5f26
        C_AND            R0, R2   # 0x5f2c
        C_OR             R0, R10   # 0x5f2e
        LD_LOCAL         R10, 100   # 0x5f30
        MOVI48           R3, 2147483647   # 0x5f34
        MOV_P            R0, 0, R3, R0, R0   # 0x5f3a
        LD_LOCAL         R3, 96   # 0x5f3e
        C_FMUL           R3, R0   # 0x5f42
        C_FMUL           R7, R0   # 0x5f44
        C_FMUL           R13, R0   # 0x5f46
        C_BRA            L5f56   # 0x5f48
L5f4a:  MOVI48           R14, 8388607   # 0x5f4a
        C_BRA            L5f70   # 0x5f50
L5f52:  LD_LOCAL         R3, 96   # 0x5f52
L5f56:  SETP_LE_F_NP     P0, R0, R2, R6   # 0x5f56
        MOVI48           R14, 8388607   # 0x5f5a
        LD_LOCAL         R6, 24   # 0x5f60
        LD_LOCAL         R2, 68   # 0x5f64
        LD_LOCAL         R5, 72   # 0x5f68
        BRA_PRED         0, L66fa   # 0x5f6c
L5f70:  LD_LOCAL         R0, 128   # 0x5f70
        C_FMUL           R0, R13   # 0x5f74
        ST_LOCAL         R0, 128   # 0x5f76
        LD_LOCAL         R0, 132   # 0x5f7a
        C_FMUL           R0, R7   # 0x5f7e
        ST_LOCAL         R0, 132   # 0x5f80
        LD_LOCAL         R0, 136   # 0x5f84
        C_FMUL           R0, R3   # 0x5f88
        ST_LOCAL         R0, 136   # 0x5f8a
        SETP_EQ_NPI      P0, R0, R4, 1   # 0x5f8e
        ST_LOCAL         R3, 96   # 0x5f92
        BRA_PRED         0, L6696   # 0x5f96
        SETP_NE_NPI      P0, R0, R4, 0   # 0x5f9a
        BRA_PRED         0, L6724   # 0x5f9e
        ST_LOCAL         R12, 120   # 0x5fa2
        ST_LOCAL         R13, 88   # 0x5fa6
        ST_LOCAL         R7, 84   # 0x5faa
        MOVI48           R3, 1065353216   # 0x5fae
        MOVI48           R5, 864026624   # 0x5fb4
        MOVI48           R6, 3212836864   # 0x5fba
        LD_LOCAL         R7, 140   # 0x5fc0
L5fc4:  SHLI             R0, R7, 13   # 0x5fc4
        C_XOR            R0, R7   # 0x5fc8
        SHRI             R1, R0, 17   # 0x5fca
        C_XOR            R0, R1   # 0x5fce
        SHLI             R1, R0, 5   # 0x5fd0
        C_XOR            R1, R0   # 0x5fd4
        SHLI             R0, R1, 13   # 0x5fd6
        C_XOR            R0, R1   # 0x5fda
        SHRI             R2, R0, 17   # 0x5fdc
        C_XOR            R0, R2   # 0x5fe0
        SHLI             R2, R0, 5   # 0x5fe2
        XOR              R7, R2, R0, R0   # 0x5fe6
        C_SHRI           R1, 8   # 0x5fea
        SHRI             R0, R7, 8   # 0x5fec
        CVT_F32_U32      R0, R0, R0, R0   # 0x5ff0
        CVT_F32_U32      R1, R1, R0, R0   # 0x5ff4
        C_FMUL           R0, R5   # 0x5ff8
        C_FMUL           R1, R5   # 0x5ffa
        C_FADD           R0, R0   # 0x5ffc
        C_FADD           R1, R1   # 0x5ffe
        C_FADD           R0, R6   # 0x6000
        C_FADD           R1, R6   # 0x6002
        FMUL             R2, R0, R0, R0   # 0x6004
        FFMA_ACC_F0      R2, R1, R1   # 0x6008
        SETP_LE_F_NP     P0, R0, R3, R2   # 0x600a
        BRA_PRED         0, L5fc4   # 0x600e
        ST_LOCAL         R7, 140   # 0x6012
        MOVI48           R14, 1065353216   # 0x6016
        FSUB             R5, R14, R2, R0   # 0x601c
        MOVI48           R12, 1266679808   # 0x6020
        FMUL             R2, R5, R12, R0   # 0x6026
        MOVI48           R3, 8388608   # 0x602a
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x6030
        SEL              R2, 0, R2, R5, R0   # 0x6034
        MOVI             R3, 0   # 0x6038
        MOVI             R13, 24   # 0x603c
        SEL              R4, 0, R13, R3, R0   # 0x6040
        SHRI             R6, R2, 23   # 0x6044
        SUB              R4, R6, R4, R0   # 0x6048
        MOVI48           R3, 8388607   # 0x604c
        C_AND            R2, R3   # 0x6052
        ADDI             R7, R4, -127   # 0x6054
        ANDI             R4, R7, 1   # 0x6058
        SHLI             R4, R4, 23   # 0x605c
        C_OR             R2, R4   # 0x6060
        C_ADD            R2, R14   # 0x6062
        RSQRT_F32        R4, R2, R0, R0   # 0x6064
        FMUL             R6, R2, R4, R0   # 0x6068
        MOVI48           R3, 1056964608   # 0x606c
        C_FMUL           R4, R3   # 0x6072
        FNEG_F0          R8, R6, R0, R0   # 0x6074
        FFMA_F0          R8, R8, R4, R3   # 0x6078
        FFMA_ACC_F0      R6, R6, R8   # 0x607c
        FNEG_F0          R9, R6, R0, R0   # 0x607e
        FFMA_ACC_F0      R2, R9, R6   # 0x6082
        FFMA_ACC_F0      R4, R4, R8   # 0x6084
        FFMA_F0          R2, R2, R4, R6   # 0x6086
        ST_LOCAL         R2, 20   # 0x608a
        FABS_F0          R2, R10, R0, R0   # 0x608e
        MOVI48           R3, 1036831949   # 0x6092
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x6098
        MOVI             R3, 0   # 0x609c
        SEL              R4, 0, R3, R14, R0   # 0x60a0
        SEL              R6, 0, R14, R3, R0   # 0x60a4
        LD_LOCAL         R9, 116   # 0x60a8
        FMUL             R2, R6, R9, R0   # 0x60ac
        LD_LOCAL         R10, 68   # 0x60b0
        FMUL             R8, R4, R10, R0   # 0x60b4
        FSUB             R11, R8, R2, R0   # 0x60b8
        ST_LOCAL         R11, 16   # 0x60bc
        LD_LOCAL         R2, 72   # 0x60c0
        C_FMUL           R4, R2   # 0x60c4
        FMUL             R8, R9, R3, R0   # 0x60c6
        FSUB             R4, R8, R4, R0   # 0x60ca
        C_FMUL           R6, R2   # 0x60ce
        FMUL             R8, R10, R3, R0   # 0x60d0
        FSUB             R2, R6, R8, R0   # 0x60d4
        ST_LOCAL         R2, 12   # 0x60d8
        FMUL             R8, R2, R2, R0   # 0x60dc
        FFMA_ACC_F0      R8, R4, R4   # 0x60e0
        FFMA_ACC_F0      R8, R11, R11   # 0x60e2
        MOVI             R11, 0   # 0x60e4
        FMUL             R10, R8, R12, R0   # 0x60e8
        MOVI48           R2, 8388608   # 0x60ec
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x60f2
        SEL              R10, 0, R10, R8, R0   # 0x60f6
        SEL              R12, 0, R13, R11, R0   # 0x60fa
        SHRI             R13, R10, 23   # 0x60fe
        SUB              R12, R13, R12, R0   # 0x6102
        MOVI48           R2, 8388607   # 0x6106
        C_AND            R10, R2   # 0x610c
        ADDI             R12, R12, -127   # 0x610e
        ANDI             R13, R12, 1   # 0x6112
        SHLI             R13, R13, 23   # 0x6116
        C_OR             R10, R13   # 0x611a
        C_ADD            R10, R14   # 0x611c
        RSQRT_F32        R13, R10, R0, R0   # 0x611e
        FMUL             R14, R10, R13, R0   # 0x6122
        MOVI48           R2, 1056964608   # 0x6126
        C_FMUL           R13, R2   # 0x612c
        FNEG_F0          R6, R14, R0, R0   # 0x612e
        FFMA_F0          R6, R6, R13, R2   # 0x6132
        FFMA_ACC_F0      R14, R14, R6   # 0x6136
        FNEG_F0          R3, R14, R0, R0   # 0x6138
        FFMA_F0          R3, R3, R14, R10   # 0x613c
        FFMA_F0          R6, R13, R6, R13   # 0x6140
        FFMA_F0          R3, R3, R6, R14   # 0x6144
        ANDI             R6, R7, 1022   # 0x6148
        SHLI             R6, R6, 22   # 0x614c
        LD_LOCAL         R2, 20   # 0x6150
        ADD              R10, R2, R6, R0   # 0x6154
        MOVI48           R2, 2139095040   # 0x6158
        SETP_EQ_NP       P0, R0, R5, R2   # 0x615e
        MOV_P            R10, 0, R5, R0, R0   # 0x6162
        MOVI48           R9, 2147483647   # 0x6166
        AND              R7, R5, R9, R0   # 0x616c
        ST_LOCAL         R7, 24   # 0x6170
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x6174
        MOV_P            R10, 0, R5, R0, R0   # 0x6178
        SETP_LT_NPI      P0, R0, R5, 0   # 0x617c
        SEL              R5, 0, R9, R10, R0   # 0x6180
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6184
        MOV_P            R10, 0, R5, R0, R0   # 0x6188
        ANDI             R5, R12, 1022   # 0x618c
        SHLI             R5, R5, 22   # 0x6190
        C_ADD            R5, R3   # 0x6194
        SETP_EQ_NP       P0, R0, R8, R2   # 0x6196
        MOV_P            R5, 0, R8, R0, R0   # 0x619a
        AND              R3, R8, R9, R0   # 0x619e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x61a2
        MOV_P            R5, 0, R8, R0, R0   # 0x61a6
        SETP_LT_NPI      P0, R0, R8, 0   # 0x61aa
        SEL              R6, 0, R9, R5, R0   # 0x61ae
        SETP_NE_NPI      P0, R0, R3, 0   # 0x61b2
        MOV_P            R5, 0, R6, R0, R0   # 0x61b6
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x61ba
        MOV_P            R5, 0, R9, R0, R0   # 0x61be
        AND              R7, R5, R9, R0   # 0x61c2
        MOVI48           R2, 1266679808   # 0x61c6
        FMUL             R3, R7, R2, R0   # 0x61cc
        MOVI48           R2, 8388608   # 0x61d0
        SETP_LT_U_NP     P1, R0, R7, R2   # 0x61d6
        SEL              R12, 1, R3, R7, R0   # 0x61da
        MOVI48           R2, 8388607   # 0x61de
        AND              R3, R12, R2, R0   # 0x61e4
        MOVI48           R2, 1065353216   # 0x61e8
        C_OR             R3, R2   # 0x61ee
        RCP_F32          R6, R3, R0, R0   # 0x61f0
        FNEG_F0          R8, R3, R0, R0   # 0x61f4
        FFMA_F0          R13, R8, R6, R2   # 0x61f8
        FFMA_ACC_F0      R6, R6, R13   # 0x61fc
        FFMA_F0          R13, R8, R6, R2   # 0x61fe
        FFMA_ACC_F0      R6, R6, R13   # 0x6202
        FFMA_F0          R13, R8, R6, R2   # 0x6204
        FFMA_ACC_F0      R6, R13, R6   # 0x6208
        ADDI             R13, R6, -1   # 0x620a
        FSUB             R14, R6, R13, R0   # 0x620e
        MOVI48           R9, 1056964608   # 0x6212
        C_FMUL           R14, R9   # 0x6218
        FFMA_ACC_F0      R2, R8, R6   # 0x621a
        FFMA_F0          R3, R3, R14, R2   # 0x621c
        ANDI             R14, R6, 1   # 0x6220
        SETP_NE_NPI      P0, R0, R14, 0   # 0x6224
        SEL              R14, 0, R13, R6, R0   # 0x6228
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x622c
        SEL              R9, 2, R14, R6, R0   # 0x6230
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x6234
        MOV_P            R9, 2, R13, R0, R0   # 0x6238
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x623c
        SEL              R3, 2, R9, R6, R0   # 0x6240
        ADDI             R9, R6, 1   # 0x6244
        FSUB             R6, R9, R6, R0   # 0x6248
        SEL              R13, 0, R9, R3, R0   # 0x624c
        MOVI48           R14, 1056964608   # 0x6250
        C_FMUL           R6, R14   # 0x6256
        FFMA_F0          R6, R8, R6, R2   # 0x6258
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x625c
        SEL              R13, 0, R13, R3, R0   # 0x6260
        MOVI             R14, 0   # 0x6264
        SETP_LT_F_NP     P0, R0, R14, R6   # 0x6268
        MOV_P            R13, 0, R9, R0, R0   # 0x626c
        SETP_LT_F_NP     P0, R0, R14, R2   # 0x6270
        MOV_P            R3, 0, R13, R0, R0   # 0x6274
        SHRI             R2, R12, 23   # 0x6278
        MOVI             R9, 24   # 0x627c
        SEL              R6, 1, R9, R11, R0   # 0x6280
        SUB              R2, R6, R2, R0   # 0x6284
        SHRI             R6, R3, 23   # 0x6288
        ADD              R12, R6, R2, R0   # 0x628c
        MOVI48           R2, 4294967170   # 0x6290
        C_SUB            R2, R12   # 0x6296
        SETP_LT_NP       P0, R0, R9, R2   # 0x6298
        ST_PRED_LOCAL    1, 32   # 0x629c
        MOV_P            R2, 0, R9, R0, R0   # 0x62a0
        MOVI             R13, 1   # 0x62a4
        SHL              R6, R13, R2, R0   # 0x62a8
        ADDI             R6, R6, -1   # 0x62ac
        MOVI48           R14, 1065353216   # 0x62b0
        FFMA_F0          R9, R8, R3, R14   # 0x62b6
        MOVI48           R8, 8388607   # 0x62ba
        C_AND            R3, R8   # 0x62c0
        MOVI48           R8, 8388608   # 0x62c2
        C_OR             R8, R3   # 0x62c8
        C_AND            R6, R8   # 0x62ca
        C_SHR            R8, R2   # 0x62cc
        ADDI             R2, R2, -1   # 0x62ce
        SHL              R2, R13, R2, R0   # 0x62d2
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x62d6
        ST_PRED_LOCAL    1, 200   # 0x62da
        SETP_EQ_NP       P2, R0, R6, R2   # 0x62de
        SHLI             R2, R12, 23   # 0x62e2
        C_OR             R2, R3   # 0x62e6
        ANDI             R3, R8, 1   # 0x62e8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x62ec
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x62f0
        PAND             P0, 1, 0   # 0x62f4
        MOVI             R3, 0   # 0x62f6
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x62fa
        POR              P0, 1, 0   # 0x62fe
        PAND             P0, 2, 0   # 0x6300
        LD_PRED_LOCAL    2, 196   # 0x6302
        POR              P0, 1, 0   # 0x6306
        ADDI_P           R8, 0, R8, 1   # 0x6308
        LD_PRED_LOCAL    1, 32   # 0x630c
        MOV_P            R8, 0, R11, R0, R0   # 0x6310
        C_ADD            R2, R14   # 0x6314
        MOVI48           R3, 4294967169   # 0x6316
        SETP_LT_NP       P0, R0, R3, R12   # 0x631c
        MOV_P            R8, 0, R2, R0, R0   # 0x6320
        MOVI             R2, 127   # 0x6324
        SETP_LT_NP       P0, R0, R2, R12   # 0x6328
        MOVI48           R3, 2139095040   # 0x632c
        MOV_P            R8, 0, R3, R0, R0   # 0x6332
        SETP_EQ_NP       P0, R0, R7, R3   # 0x6336
        MOV_P            R8, 0, R11, R0, R0   # 0x633a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x633e
        MOV_P            R8, 0, R3, R0, R0   # 0x6342
        MOVI48           R2, 2147483648   # 0x6346
        C_AND            R2, R5   # 0x634c
        C_OR             R2, R8   # 0x634e
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x6350
        MOVI48           R14, 2147483647   # 0x6354
        MOV_P            R2, 0, R14, R0, R0   # 0x635a
        LD_LOCAL         R13, 16   # 0x635e
        C_FMUL           R13, R2   # 0x6362
        C_FMUL           R4, R2   # 0x6364
        LD_LOCAL         R3, 12   # 0x6366
        C_FMUL           R2, R3   # 0x636a
        LD_LOCAL         R9, 68   # 0x636c
        FMUL             R3, R9, R2, R0   # 0x6370
        LD_LOCAL         R6, 116   # 0x6374
        FMUL             R5, R6, R4, R0   # 0x6378
        FSUB             R3, R5, R3, R0   # 0x637c
        FMUL             R5, R6, R13, R0   # 0x6380
        C_MOV            R8, R6   # 0x6384
        LD_LOCAL         R7, 72   # 0x6386
        FMUL             R6, R7, R2, R0   # 0x638a
        FSUB             R5, R6, R5, R0   # 0x638e
        FMUL             R6, R7, R4, R0   # 0x6392
        C_MOV            R12, R7   # 0x6396
        FMUL             R7, R9, R13, R0   # 0x6398
        FSUB             R6, R7, R6, R0   # 0x639c
        C_FMUL           R13, R1   # 0x63a0
        C_FMUL           R4, R1   # 0x63a2
        C_FMUL           R2, R1   # 0x63a4
        FFMA_F0          R1, R6, R0, R2   # 0x63a6
        FFMA_F0          R2, R5, R0, R4   # 0x63aa
        FFMA_F0          R0, R3, R0, R13   # 0x63ae
        MOVI48           R3, 953267991   # 0x63b2
        LD_LOCAL         R4, 64   # 0x63b8
        FFMA_ACC_F0      R4, R12, R3   # 0x63bc
        ST_LOCAL         R4, 12   # 0x63be
        LD_LOCAL         R4, 56   # 0x63c2
        FFMA_ACC_F0      R4, R9, R3   # 0x63c6
        ST_LOCAL         R4, 16   # 0x63c8
        LD_LOCAL         R4, 52   # 0x63cc
        FFMA_F0          R3, R8, R3, R4   # 0x63d0
        ST_LOCAL         R3, 20   # 0x63d4
        LD_LOCAL         R3, 24   # 0x63d8
        MOVI48           R4, 2139095040   # 0x63dc
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x63e2
        MOV_P            R10, 0, R14, R0, R0   # 0x63e6
        FFMA_F0          R12, R12, R10, R0   # 0x63ea
        FFMA_F0          R14, R9, R10, R2   # 0x63ee
        FFMA_F0          R0, R8, R10, R1   # 0x63f2
        ST_LOCAL         R0, 24   # 0x63f6
        FMUL             R0, R0, R0, R0   # 0x63fa
        FFMA_ACC_F0      R0, R14, R14   # 0x63fe
        FFMA_F0          R3, R12, R12, R0   # 0x6400
        MOVI48           R0, 1266679808   # 0x6404
        FMUL             R0, R3, R0, R0   # 0x640a
        MOVI48           R9, 8388608   # 0x640e
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x6414
        SEL              R0, 0, R0, R3, R0   # 0x6418
        MOVI             R1, 24   # 0x641c
        SEL              R2, 0, R1, R11, R0   # 0x6420
        SHRI             R4, R0, 23   # 0x6424
        SUB              R2, R4, R2, R0   # 0x6428
        MOVI48           R8, 8388607   # 0x642c
        C_AND            R0, R8   # 0x6432
        ADDI             R2, R2, -127   # 0x6434
        ANDI             R4, R2, 1   # 0x6438
        SHLI             R4, R4, 23   # 0x643c
        C_OR             R0, R4   # 0x6440
        MOVI48           R1, 1065353216   # 0x6442
        C_ADD            R0, R1   # 0x6448
        RSQRT_F32        R4, R0, R0, R0   # 0x644a
        FMUL             R5, R0, R4, R0   # 0x644e
        MOVI48           R1, 1056964608   # 0x6452
        C_FMUL           R4, R1   # 0x6458
        FNEG_F0          R6, R5, R0, R0   # 0x645a
        FFMA_F0          R6, R6, R4, R1   # 0x645e
        MOVI48           R10, 1056964608   # 0x6462
        FFMA_ACC_F0      R5, R5, R6   # 0x6468
        FNEG_F0          R7, R5, R0, R0   # 0x646a
        FFMA_ACC_F0      R0, R7, R5   # 0x646e
        FFMA_ACC_F0      R4, R4, R6   # 0x6470
        FFMA_F0          R0, R0, R4, R5   # 0x6472
        ANDI             R2, R2, 1022   # 0x6476
        SHLI             R2, R2, 22   # 0x647a
        C_ADD            R2, R0   # 0x647e
        MOVI48           R1, 2139095040   # 0x6480
        SETP_EQ_NP       P0, R0, R3, R1   # 0x6486
        MOV_P            R2, 0, R3, R0, R0   # 0x648a
        MOVI48           R5, 2147483647   # 0x648e
        AND              R0, R3, R5, R0   # 0x6494
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x6498
        MOV_P            R2, 0, R3, R0, R0   # 0x649c
        SETP_LT_NPI      P0, R0, R3, 0   # 0x64a0
        SEL              R3, 0, R5, R2, R0   # 0x64a4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x64a8
        MOV_P            R2, 0, R3, R0, R0   # 0x64ac
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x64b0
        MOV_P            R2, 0, R5, R0, R0   # 0x64b4
        AND              R3, R2, R5, R0   # 0x64b8
        MOVI48           R0, 1266679808   # 0x64bc
        FMUL             R0, R3, R0, R0   # 0x64c2
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x64c6
        SEL              R5, 1, R0, R3, R0   # 0x64ca
        AND              R0, R5, R8, R0   # 0x64ce
        MOVI48           R1, 1065353216   # 0x64d2
        C_OR             R0, R1   # 0x64d8
        RCP_F32          R6, R0, R0, R0   # 0x64da
        FNEG_F0          R4, R0, R0, R0   # 0x64de
        FFMA_F0          R7, R4, R6, R1   # 0x64e2
        FFMA_ACC_F0      R6, R6, R7   # 0x64e6
        FFMA_F0          R7, R4, R6, R1   # 0x64e8
        FFMA_ACC_F0      R6, R6, R7   # 0x64ec
        FFMA_F0          R7, R4, R6, R1   # 0x64ee
        FFMA_ACC_F0      R6, R7, R6   # 0x64f2
        ADDI             R7, R6, -1   # 0x64f4
        FSUB             R8, R6, R7, R0   # 0x64f8
        C_FMUL           R8, R10   # 0x64fc
        MOVI48           R13, 1056964608   # 0x64fe
        FFMA_F0          R9, R4, R6, R1   # 0x6504
        FFMA_F0          R0, R0, R8, R9   # 0x6508
        ANDI             R8, R6, 1   # 0x650c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6510
        SEL              R8, 0, R7, R6, R0   # 0x6514
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x6518
        SEL              R8, 2, R8, R6, R0   # 0x651c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x6520
        MOV_P            R8, 2, R7, R0, R0   # 0x6524
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x6528
        SEL              R0, 2, R8, R6, R0   # 0x652c
        ADDI             R7, R6, 1   # 0x6530
        FSUB             R6, R7, R6, R0   # 0x6534
        C_FMUL           R6, R13   # 0x6538
        SEL              R8, 0, R7, R0, R0   # 0x653a
        FFMA_F0          R6, R4, R6, R9   # 0x653e
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x6542
        SEL              R8, 0, R8, R0, R0   # 0x6546
        MOVI             R10, 0   # 0x654a
        SETP_LT_F_NP     P0, R0, R10, R6   # 0x654e
        MOV_P            R8, 0, R7, R0, R0   # 0x6552
        SETP_LT_F_NP     P0, R0, R10, R9   # 0x6556
        MOVI             R1, 0   # 0x655a
        MOV_P            R0, 0, R8, R0, R0   # 0x655e
        SHRI             R5, R5, 23   # 0x6562
        MOVI             R7, 24   # 0x6566
        SEL              R6, 1, R7, R11, R0   # 0x656a
        SUB              R5, R6, R5, R0   # 0x656e
        SHRI             R6, R0, 23   # 0x6572
        C_ADD            R5, R6   # 0x6576
        MOVI48           R6, 4294967170   # 0x6578
        C_SUB            R6, R5   # 0x657e
        SETP_LT_NP       P0, R0, R7, R6   # 0x6580
        ST_PRED_LOCAL    1, 32   # 0x6584
        MOVI             R7, 24   # 0x6588
        MOV_P            R6, 0, R7, R0, R0   # 0x658c
        MOVI48           R7, 1065353216   # 0x6590
        FFMA_ACC_F0      R7, R4, R0   # 0x6596
        MOVI48           R13, 1065353216   # 0x6598
        MOVI48           R4, 8388607   # 0x659e
        C_AND            R0, R4   # 0x65a4
        ADDI             R4, R6, -1   # 0x65a6
        MOVI             R9, 1   # 0x65aa
        SHL              R8, R9, R4, R0   # 0x65ae
        C_SHL            R9, R6   # 0x65b2
        MOVI48           R4, 8388608   # 0x65b4
        OR               R10, R0, R4, R0   # 0x65ba
        SHR              R4, R10, R6, R0   # 0x65be
        ADDI             R6, R9, -1   # 0x65c2
        C_AND            R6, R10   # 0x65c6
        C_MOV            R10, R14   # 0x65c8
        MOVI48           R14, 8388608   # 0x65ca
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x65d0
        ST_PRED_LOCAL    1, 200   # 0x65d4
        SETP_EQ_NP       P0, R0, R6, R8   # 0x65d8
        ST_PRED_LOCAL    1, 204   # 0x65dc
        SHLI             R6, R5, 23   # 0x65e0
        C_OR             R0, R6   # 0x65e4
        ANDI             R6, R4, 1   # 0x65e6
        SETP_NE_NPI      P0, R0, R6, 0   # 0x65ea
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x65ee
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x65f2
        PAND             P0, 2, 0   # 0x65f6
        POR              P0, 1, 0   # 0x65f8
        LD_PRED_LOCAL    2, 200   # 0x65fa
        PAND             P0, 1, 0   # 0x65fe
        C_ADD            R0, R13   # 0x6600
        LD_PRED_LOCAL    2, 196   # 0x6602
        POR              P0, 1, 0   # 0x6606
        ADDI_P           R4, 0, R4, 1   # 0x6608
        LD_PRED_LOCAL    1, 32   # 0x660c
        MOV_P            R4, 0, R11, R0, R0   # 0x6610
        MOVI48           R1, 4294967169   # 0x6614
        SETP_LT_NP       P0, R0, R1, R5   # 0x661a
        MOV_P            R4, 0, R0, R0, R0   # 0x661e
        MOVI             R0, 127   # 0x6622
        SETP_LT_NP       P0, R0, R0, R5   # 0x6626
        MOVI48           R5, 8388607   # 0x662a
        MOVI48           R1, 2139095040   # 0x6630
        MOV_P            R4, 0, R1, R0, R0   # 0x6636
        SETP_EQ_NP       P0, R0, R3, R1   # 0x663a
        MOV_P            R4, 0, R11, R0, R0   # 0x663e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6642
        MOV_P            R4, 0, R1, R0, R0   # 0x6646
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x664a
        MOVI48           R0, 2147483648   # 0x664e
        C_AND            R0, R2   # 0x6654
        C_OR             R0, R4   # 0x6656
        MOVI48           R1, 2147483647   # 0x6658
        MOV_P            R0, 0, R1, R0, R0   # 0x665e
        C_FMUL           R12, R0   # 0x6662
        ST_LOCAL         R12, 28   # 0x6664
        C_FMUL           R10, R0   # 0x6668
        LD_LOCAL         R1, 24   # 0x666a
        C_FMUL           R0, R1   # 0x666e
        ST_LOCAL         R0, 24   # 0x6670
        MOVI48           R1, 2147483647   # 0x6674
        LD_LOCAL         R2, 104   # 0x667a
        LD_LOCAL         R3, 108   # 0x667e
        LD_LOCAL         R4, 112   # 0x6682
        LD_LOCAL         R7, 84   # 0x6686
        LD_LOCAL         R13, 88   # 0x668a
        LD_LOCAL         R12, 120   # 0x668e
        BRA              L7110   # 0x6692
L6696:  MOVI48           R0, 953267991   # 0x6696
        C_MOV            R3, R2   # 0x669c
        LD_LOCAL         R2, 64   # 0x669e
        FFMA_ACC_F0      R2, R5, R0   # 0x66a2
        ST_LOCAL         R2, 12   # 0x66a4
        LD_LOCAL         R2, 56   # 0x66a8
        FFMA_ACC_F0      R2, R3, R0   # 0x66ac
        ST_LOCAL         R2, 16   # 0x66ae
        LD_LOCAL         R2, 52   # 0x66b2
        LD_LOCAL         R3, 116   # 0x66b6
        FFMA_F0          R0, R3, R0, R2   # 0x66ba
        ST_LOCAL         R0, 20   # 0x66be
        MOVI48           R0, 3221225472   # 0x66c2
        C_FMUL           R1, R0   # 0x66c8
        LD_LOCAL         R0, 28   # 0x66ca
        FFMA_ACC_F0      R0, R8, R1   # 0x66ce
        ST_LOCAL         R0, 28   # 0x66d0
        LD_LOCAL         R0, 36   # 0x66d4
        FFMA_ACC_F0      R0, R9, R1   # 0x66d8
        FFMA_ACC_F0      R6, R10, R1   # 0x66da
        ST_LOCAL         R6, 24   # 0x66dc
        C_MOV            R10, R0   # 0x66e0
        MOVI             R11, 0   # 0x66e2
        MOVI48           R1, 2147483647   # 0x66e6
        LD_LOCAL         R2, 104   # 0x66ec
        LD_LOCAL         R3, 108   # 0x66f0
        LD_LOCAL         R4, 112   # 0x66f4
        C_BRA            L6714   # 0x66f8
L66fa:  ST_LOCAL         R3, 96   # 0x66fa
        MOVI48           R1, 2147483647   # 0x66fe
        LD_LOCAL         R2, 104   # 0x6704
        LD_LOCAL         R3, 108   # 0x6708
        LD_LOCAL         R4, 112   # 0x670c
        LD_LOCAL         R10, 36   # 0x6710
L6714:  MOVI48           R5, 8388607   # 0x6714
        MOVI48           R14, 8388608   # 0x671a
        BRA              L7110   # 0x6720
L6724:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6724
        MOVI48           R0, 1055100474   # 0x6728
        MOVI48           R2, 1074790400   # 0x672e
        SEL              R0, 0, R0, R2, R0   # 0x6734
        ST_LOCAL         R0, 16   # 0x6738
        LD_LOCAL         R0, 116   # 0x673c
        FMUL             R0, R6, R0, R0   # 0x6740
        C_MOV            R2, R1   # 0x6744
        LD_LOCAL         R1, 36   # 0x6746
        LD_LOCAL         R3, 68   # 0x674a
        FFMA_ACC_F0      R0, R1, R3   # 0x674e
        LD_LOCAL         R5, 28   # 0x6750
        LD_LOCAL         R11, 72   # 0x6754
        FFMA_F0          R4, R5, R11, R0   # 0x6758
        MOVI48           R3, 3221225472   # 0x675c
        ST_LOCAL         R2, 20   # 0x6762
        FMUL             R3, R2, R3, R0   # 0x6766
        FFMA_F0          R0, R8, R3, R5   # 0x676a
        ST_LOCAL         R0, 144   # 0x676e
        FFMA_F0          R0, R9, R3, R1   # 0x6772
        ST_LOCAL         R0, 148   # 0x6776
        FFMA_F0          R0, R10, R3, R6   # 0x677a
        ST_LOCAL         R0, 152   # 0x677e
        ST_LOCAL         R4, 12   # 0x6782
        FMUL             R3, R4, R4, R0   # 0x6786
        MOVI48           R0, 1065353216   # 0x678a
        FSUB             R3, R0, R3, R0   # 0x6790
        LD_LOCAL         R1, 16   # 0x6794
        C_FMUL           R3, R1   # 0x6798
        FSUB             R3, R0, R3, R0   # 0x679a
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x679e
        PXOR             P0, 0, 1   # 0x67a2
        ST_LOCAL         R3, 124   # 0x67a4
        BRA_PRED         4, L6df8   # 0x67a8
        ST_LOCAL         R12, 120   # 0x67ac
        ST_LOCAL         R13, 88   # 0x67b0
        ST_LOCAL         R7, 84   # 0x67b4
        MOVI48           R2, 1266679808   # 0x67b8
        FMUL             R2, R3, R2, R0   # 0x67be
        MOVI48           R4, 8388608   # 0x67c2
        C_MOV            R11, R3   # 0x67c8
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x67ca
        SEL              R2, 0, R2, R11, R0   # 0x67ce
        MOVI             R1, 24   # 0x67d2
        MOVI             R3, 0   # 0x67d6
        SEL              R3, 0, R1, R3, R0   # 0x67da
        SHRI             R4, R2, 23   # 0x67de
        SUB              R3, R4, R3, R0   # 0x67e2
        C_AND            R2, R14   # 0x67e6
        ADDI             R3, R3, -127   # 0x67e8
        ANDI             R4, R3, 1   # 0x67ec
        SHLI             R4, R4, 23   # 0x67f0
        C_OR             R2, R4   # 0x67f4
        C_ADD            R2, R0   # 0x67f6
        RSQRT_F32        R4, R2, R0, R0   # 0x67f8
        FMUL             R5, R2, R4, R0   # 0x67fc
        MOVI48           R0, 1056964608   # 0x6800
        C_FMUL           R4, R0   # 0x6806
        C_MOV            R12, R6   # 0x6808
        FNEG_F0          R6, R5, R0, R0   # 0x680a
        FFMA_F0          R6, R6, R4, R0   # 0x680e
        MOVI48           R14, 1056964608   # 0x6812
        FFMA_ACC_F0      R5, R5, R6   # 0x6818
        FNEG_F0          R7, R5, R0, R0   # 0x681a
        FFMA_ACC_F0      R2, R7, R5   # 0x681e
        FFMA_ACC_F0      R4, R4, R6   # 0x6820
        FFMA_F0          R2, R2, R4, R5   # 0x6822
        ANDI             R3, R3, 1022   # 0x6826
        SHLI             R3, R3, 22   # 0x682a
        C_ADD            R2, R3   # 0x682e
        MOVI48           R0, 2139095040   # 0x6830
        SETP_EQ_NP       P0, R0, R11, R0   # 0x6836
        MOV_P            R2, 0, R11, R0, R0   # 0x683a
        MOVI48           R6, 2147483647   # 0x683e
        AND              R3, R11, R6, R0   # 0x6844
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6848
        MOV_P            R2, 0, R11, R0, R0   # 0x684c
        SETP_LT_NPI      P0, R0, R11, 0   # 0x6850
        SEL              R4, 0, R6, R2, R0   # 0x6854
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6858
        MOV_P            R2, 0, R4, R0, R0   # 0x685c
        LD_LOCAL         R1, 20   # 0x6860
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6864
        MOVI48           R1, 1059760811   # 0x6868
        MOVI48           R4, 1069547520   # 0x686e
        SEL              R1, 0, R1, R4, R0   # 0x6874
        POR              P2, 0, 0   # 0x6878
        ST_PRED_LOCAL    4, 24   # 0x687a
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x687e
        MOV_P            R2, 0, R6, R0, R0   # 0x6882
        C_FMUL           R12, R1   # 0x6886
        LD_LOCAL         R4, 36   # 0x6888
        C_FMUL           R4, R1   # 0x688c
        LD_LOCAL         R5, 28   # 0x688e
        C_FMUL           R5, R1   # 0x6892
        LD_LOCAL         R3, 12   # 0x6894
        C_FMUL           R1, R3   # 0x6898
        C_FADD           R1, R2   # 0x689a
        FNEG_F0          R2, R1, R0, R0   # 0x689c
        MOV_P            R2, 2, R1, R0, R0   # 0x68a0
        FMUL             R1, R8, R2, R0   # 0x68a4
        FSUB             R3, R5, R1, R0   # 0x68a8
        ST_LOCAL         R3, 16   # 0x68ac
        FMUL             R1, R9, R2, R0   # 0x68b0
        FSUB             R4, R4, R1, R0   # 0x68b4
        C_FMUL           R2, R10   # 0x68b8
        FSUB             R1, R12, R2, R0   # 0x68ba
        FMUL             R2, R1, R1, R0   # 0x68be
        FFMA_ACC_F0      R2, R4, R4   # 0x68c2
        FFMA_F0          R5, R3, R3, R2   # 0x68c4
        MOVI48           R12, 1266679808   # 0x68c8
        FMUL             R2, R5, R12, R0   # 0x68ce
        MOVI48           R13, 8388608   # 0x68d2
        SETP_LT_U_NP     P0, R0, R5, R13   # 0x68d8
        SEL              R2, 0, R2, R5, R0   # 0x68dc
        MOVI             R3, 24   # 0x68e0
        MOVI             R7, 0   # 0x68e4
        SEL              R3, 0, R3, R7, R0   # 0x68e8
        SHRI             R7, R2, 23   # 0x68ec
        SUB              R3, R7, R3, R0   # 0x68f0
        MOVI48           R11, 8388607   # 0x68f4
        C_AND            R2, R11   # 0x68fa
        ADDI             R3, R3, -127   # 0x68fc
        ANDI             R7, R3, 1   # 0x6900
        SHLI             R7, R7, 23   # 0x6904
        C_OR             R2, R7   # 0x6908
        MOVI48           R7, 1065353216   # 0x690a
        C_ADD            R2, R7   # 0x6910
        RSQRT_F32        R7, R2, R0, R0   # 0x6912
        FMUL             R8, R2, R7, R0   # 0x6916
        C_FMUL           R7, R14   # 0x691a
        FNEG_F0          R9, R8, R0, R0   # 0x691c
        FFMA_F0          R9, R9, R7, R14   # 0x6920
        FFMA_ACC_F0      R8, R8, R9   # 0x6924
        FNEG_F0          R10, R8, R0, R0   # 0x6926
        FFMA_ACC_F0      R2, R10, R8   # 0x692a
        FFMA_ACC_F0      R7, R7, R9   # 0x692c
        FFMA_F0          R2, R2, R7, R8   # 0x692e
        ANDI             R3, R3, 1022   # 0x6932
        SHLI             R3, R3, 22   # 0x6936
        C_ADD            R2, R3   # 0x693a
        SETP_EQ_NP       P0, R0, R5, R0   # 0x693c
        MOV_P            R2, 0, R5, R0, R0   # 0x6940
        AND              R3, R5, R6, R0   # 0x6944
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6948
        MOV_P            R2, 0, R5, R0, R0   # 0x694c
        SETP_LT_NPI      P0, R0, R5, 0   # 0x6950
        SEL              R5, 0, R6, R2, R0   # 0x6954
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6958
        MOV_P            R2, 0, R5, R0, R0   # 0x695c
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x6960
        MOV_P            R2, 0, R6, R0, R0   # 0x6964
        AND              R5, R2, R6, R0   # 0x6968
        FMUL             R3, R5, R12, R0   # 0x696c
        SETP_LT_U_NP     P2, R0, R5, R13   # 0x6970
        SEL              R8, 2, R3, R5, R0   # 0x6974
        AND              R3, R8, R11, R0   # 0x6978
        MOVI48           R6, 1065353216   # 0x697c
        C_OR             R3, R6   # 0x6982
        RCP_F32          R9, R3, R0, R0   # 0x6984
        FNEG_F0          R7, R3, R0, R0   # 0x6988
        FFMA_F0          R10, R7, R9, R6   # 0x698c
        FFMA_ACC_F0      R9, R9, R10   # 0x6990
        FFMA_F0          R10, R7, R9, R6   # 0x6992
        FFMA_ACC_F0      R9, R9, R10   # 0x6996
        FFMA_F0          R10, R7, R9, R6   # 0x6998
        FFMA_F0          R10, R10, R9, R9   # 0x699c
        ADDI             R9, R10, -1   # 0x69a0
        FSUB             R11, R10, R9, R0   # 0x69a4
        C_FMUL           R11, R14   # 0x69a8
        FFMA_F0          R12, R7, R10, R6   # 0x69aa
        FFMA_F0          R3, R3, R11, R12   # 0x69ae
        ANDI             R11, R10, 1   # 0x69b2
        SETP_NE_NPI      P0, R0, R11, 0   # 0x69b6
        SEL              R11, 0, R9, R10, R0   # 0x69ba
        MOVI48           R6, 8388608   # 0x69be
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x69c4
        SEL              R11, 1, R11, R10, R0   # 0x69c8
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x69cc
        MOV_P            R11, 1, R9, R0, R0   # 0x69d0
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x69d4
        SEL              R9, 1, R11, R10, R0   # 0x69d8
        ADDI             R3, R10, 1   # 0x69dc
        FSUB             R10, R3, R10, R0   # 0x69e0
        SEL              R11, 0, R3, R9, R0   # 0x69e4
        C_FMUL           R10, R14   # 0x69e8
        FFMA_F0          R10, R7, R10, R12   # 0x69ea
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x69ee
        SEL              R11, 0, R11, R9, R0   # 0x69f2
        MOVI             R0, 0   # 0x69f6
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x69fa
        MOV_P            R11, 0, R3, R0, R0   # 0x69fe
        SETP_LT_F_NP     P0, R0, R0, R12   # 0x6a02
        MOV_P            R9, 0, R11, R0, R0   # 0x6a06
        SHRI             R3, R8, 23   # 0x6a0a
        MOVI             R11, 24   # 0x6a0e
        SEL              R8, 2, R11, R0, R0   # 0x6a12
        SUB              R3, R8, R3, R0   # 0x6a16
        SHRI             R8, R9, 23   # 0x6a1a
        ADD              R10, R8, R3, R0   # 0x6a1e
        MOVI48           R3, 4294967170   # 0x6a22
        C_SUB            R3, R10   # 0x6a28
        SETP_LT_NP       P0, R0, R11, R3   # 0x6a2a
        ST_PRED_LOCAL    1, 200   # 0x6a2e
        MOVI             R8, 24   # 0x6a32
        MOV_P            R3, 0, R8, R0, R0   # 0x6a36
        ADDI             R8, R3, -1   # 0x6a3a
        MOVI             R12, 1   # 0x6a3e
        SHL              R11, R12, R8, R0   # 0x6a42
        C_SHL            R12, R3   # 0x6a46
        MOVI48           R8, 8388607   # 0x6a48
        AND              R13, R9, R8, R0   # 0x6a4e
        OR               R14, R13, R6, R0   # 0x6a52
        SHR              R8, R14, R3, R0   # 0x6a56
        ADDI             R3, R12, -1   # 0x6a5a
        C_AND            R3, R14   # 0x6a5e
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x6a60
        ST_PRED_LOCAL    1, 204   # 0x6a64
        MOVI48           R12, 2147483647   # 0x6a68
        SETP_EQ_NP       P0, R0, R3, R11   # 0x6a6e
        ST_PRED_LOCAL    1, 208   # 0x6a72
        SHLI             R3, R10, 23   # 0x6a76
        C_OR             R3, R13   # 0x6a7a
        MOVI48           R6, 1065353216   # 0x6a7c
        FFMA_F0          R7, R7, R9, R6   # 0x6a82
        ANDI             R9, R8, 1   # 0x6a86
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6a8a
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x6a8e
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6a92
        PAND             P0, 2, 0   # 0x6a96
        POR              P0, 1, 0   # 0x6a98
        LD_PRED_LOCAL    2, 204   # 0x6a9a
        PAND             P0, 1, 0   # 0x6a9e
        C_ADD            R3, R6   # 0x6aa0
        MOVI48           R9, 1065353216   # 0x6aa2
        LD_PRED_LOCAL    2, 200   # 0x6aa8
        POR              P0, 1, 0   # 0x6aac
        ADDI_P           R8, 0, R8, 1   # 0x6aae
        LD_PRED_LOCAL    1, 200   # 0x6ab2
        MOV_P            R8, 0, R0, R0, R0   # 0x6ab6
        MOVI48           R6, 4294967169   # 0x6aba
        SETP_LT_NP       P0, R0, R6, R10   # 0x6ac0
        MOV_P            R8, 0, R3, R0, R0   # 0x6ac4
        MOVI             R3, 127   # 0x6ac8
        SETP_LT_NP       P0, R0, R3, R10   # 0x6acc
        MOVI48           R6, 2139095040   # 0x6ad0
        MOV_P            R8, 0, R6, R0, R0   # 0x6ad6
        SETP_EQ_NP       P0, R0, R5, R6   # 0x6ada
        MOV_P            R8, 0, R0, R0, R0   # 0x6ade
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x6ae2
        MOV_P            R8, 0, R6, R0, R0   # 0x6ae6
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x6aea
        MOVI48           R0, 2147483648   # 0x6aee
        C_AND            R2, R0   # 0x6af4
        C_OR             R2, R8   # 0x6af6
        MOV_P            R2, 0, R12, R0, R0   # 0x6af8
        C_FMUL           R4, R2   # 0x6afc
        C_FMUL           R1, R2   # 0x6afe
        ST_LOCAL         R1, 24   # 0x6b00
        LD_LOCAL         R0, 100   # 0x6b04
        FMUL             R3, R0, R1, R0   # 0x6b08
        LD_LOCAL         R0, 76   # 0x6b0c
        FFMA_ACC_F0      R3, R4, R0   # 0x6b10
        LD_LOCAL         R0, 16   # 0x6b12
        C_FMUL           R2, R0   # 0x6b16
        LD_LOCAL         R0, 80   # 0x6b18
        FFMA_ACC_F0      R3, R2, R0   # 0x6b1c
        LD_LOCAL         R0, 12   # 0x6b1e
        FNEG_F0          R0, R0, R0, R0   # 0x6b22
        LD_PRED_LOCAL    1, 32   # 0x6b26
        MOV_P            R3, 0, R0, R0, R0   # 0x6b2a
        LD_LOCAL         R5, 140   # 0x6b2e
        SHLI             R0, R5, 13   # 0x6b32
        C_XOR            R0, R5   # 0x6b36
        SHRI             R5, R0, 17   # 0x6b38
        C_XOR            R0, R5   # 0x6b3c
        SHLI             R5, R0, 5   # 0x6b3e
        C_XOR            R0, R5   # 0x6b42
        ST_LOCAL         R0, 140   # 0x6b44
        SHRI             R0, R0, 8   # 0x6b48
        CVT_F32_U32      R0, R0, R0, R0   # 0x6b4c
        MOVI48           R5, 864026624   # 0x6b50
        C_FMUL           R0, R5   # 0x6b56
        FSUB             R3, R9, R3, R0   # 0x6b58
        FMUL             R6, R3, R3, R0   # 0x6b5c
        MOVI48           R5, 1064682127   # 0x6b60
        FMUL             R5, R6, R5, R0   # 0x6b66
        C_FMUL           R6, R5   # 0x6b6a
        MOVI48           R5, 1056964608   # 0x6b6c
        C_FMUL           R6, R3   # 0x6b72
        MOVI48           R3, 1025758986   # 0x6b74
        C_FADD           R6, R3   # 0x6b7a
        FMUL             R9, R6, R5, R0   # 0x6b7c
        MOVI48           R3, 1048576000   # 0x6b80
        C_FADD           R9, R3   # 0x6b86
        SETP_LT_F_NP     P0, R0, R0, R9   # 0x6b88
        LD_PRED_LOCAL    2, 192   # 0x6b8c
        PXOR             P0, 0, 1   # 0x6b90
        BRA_PRED         0, L6e58   # 0x6b92
        MOVI48           R0, 953267991   # 0x6b96
        LD_LOCAL         R1, 64   # 0x6b9c
        LD_LOCAL         R2, 72   # 0x6ba0
        FFMA_ACC_F0      R1, R2, R0   # 0x6ba4
        ST_LOCAL         R1, 12   # 0x6ba6
        LD_LOCAL         R1, 56   # 0x6baa
        LD_LOCAL         R2, 68   # 0x6bae
        FFMA_ACC_F0      R1, R2, R0   # 0x6bb2
        ST_LOCAL         R1, 16   # 0x6bb4
        LD_LOCAL         R1, 52   # 0x6bb8
        LD_LOCAL         R2, 116   # 0x6bbc
        FFMA_F0          R0, R2, R0, R1   # 0x6bc0
        ST_LOCAL         R0, 20   # 0x6bc4
        FABS_F0          R0, R9, R0, R0   # 0x6bc8
        MOVI48           R7, 1266679808   # 0x6bcc
        C_FMUL           R0, R7   # 0x6bd2
        MOVI48           R1, 2147483647   # 0x6bd4
        C_AND            R1, R9   # 0x6bda
        MOVI48           R2, 8388608   # 0x6bdc
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x6be2
        ST_PRED_LOCAL    1, 32   # 0x6be6
        MOVI48           R8, 8388608   # 0x6bea
        SEL              R4, 0, R0, R1, R0   # 0x6bf0
        MOVI48           R0, 8388607   # 0x6bf4
        C_AND            R0, R4   # 0x6bfa
        MOVI48           R11, 8388607   # 0x6bfc
        MOVI48           R14, 1065353216   # 0x6c02
        C_OR             R0, R14   # 0x6c08
        RCP_F32          R2, R0, R0, R0   # 0x6c0a
        FNEG_F0          R3, R0, R0, R0   # 0x6c0e
        MOVI48           R12, 1056964608   # 0x6c12
        FFMA_F0          R5, R3, R2, R14   # 0x6c18
        FFMA_ACC_F0      R2, R2, R5   # 0x6c1c
        FABS_F0          R5, R6, R0, R0   # 0x6c1e
        C_FMUL           R5, R7   # 0x6c22
        FFMA_F0          R7, R3, R2, R14   # 0x6c24
        FFMA_F0          R7, R2, R7, R2   # 0x6c28
        MOVI48           R2, 2147483647   # 0x6c2c
        C_AND            R2, R6   # 0x6c32
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x6c34
        SEL              R10, 2, R5, R2, R0   # 0x6c38
        AND              R5, R10, R11, R0   # 0x6c3c
        C_OR             R5, R14   # 0x6c40
        FMUL             R8, R5, R7, R0   # 0x6c42
        FFMA_F0          R11, R3, R8, R5   # 0x6c46
        FFMA_F0          R7, R11, R7, R8   # 0x6c4a
        ADDI             R8, R7, -1   # 0x6c4e
        FSUB             R11, R7, R8, R0   # 0x6c52
        C_FMUL           R11, R12   # 0x6c56
        FFMA_F0          R12, R3, R7, R5   # 0x6c58
        FFMA_F0          R0, R0, R11, R12   # 0x6c5c
        ANDI             R11, R7, 1   # 0x6c60
        SETP_NE_NPI      P0, R0, R11, 0   # 0x6c64
        SEL              R11, 0, R8, R7, R0   # 0x6c68
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x6c6c
        SEL              R11, 1, R11, R7, R0   # 0x6c70
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6c74
        MOV_P            R11, 1, R8, R0, R0   # 0x6c78
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6c7c
        SEL              R0, 1, R11, R7, R0   # 0x6c80
        ADDI             R8, R7, 1   # 0x6c84
        FSUB             R7, R8, R7, R0   # 0x6c88
        MOVI48           R11, 1056964608   # 0x6c8c
        C_FMUL           R7, R11   # 0x6c92
        SEL              R11, 0, R8, R0, R0   # 0x6c94
        FFMA_F0          R7, R3, R7, R12   # 0x6c98
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6c9c
        SEL              R11, 0, R11, R0, R0   # 0x6ca0
        MOVI             R13, 0   # 0x6ca4
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x6ca8
        MOV_P            R11, 0, R8, R0, R0   # 0x6cac
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6cb0
        MOV_P            R0, 0, R11, R0, R0   # 0x6cb4
        SHRI             R4, R4, 23   # 0x6cb8
        MOVI             R11, 24   # 0x6cbc
        LD_PRED_LOCAL    1, 32   # 0x6cc0
        SEL              R7, 0, R11, R13, R0   # 0x6cc4
        SUB              R4, R7, R4, R0   # 0x6cc8
        SHRI             R7, R10, 23   # 0x6ccc
        SEL              R8, 2, R11, R13, R0   # 0x6cd0
        C_SUB            R7, R8   # 0x6cd4
        C_ADD            R4, R7   # 0x6cd6
        SHRI             R7, R0, 23   # 0x6cd8
        C_ADD            R4, R7   # 0x6cdc
        MOVI             R10, 1   # 0x6cde
        SUB              R7, R10, R4, R0   # 0x6ce2
        SETP_LT_NP       P0, R0, R11, R7   # 0x6ce6
        ST_PRED_LOCAL    1, 32   # 0x6cea
        MOV_P            R7, 0, R11, R0, R0   # 0x6cee
        FFMA_ACC_F0      R5, R3, R0   # 0x6cf2
        MOVI48           R3, 8388607   # 0x6cf4
        C_AND            R0, R3   # 0x6cfa
        ADDI             R3, R7, -1   # 0x6cfc
        SHL              R3, R10, R3, R0   # 0x6d00
        SHL              R8, R10, R7, R0   # 0x6d04
        ADDI             R8, R8, -1   # 0x6d08
        MOVI48           R10, 8388608   # 0x6d0c
        C_OR             R10, R0   # 0x6d12
        C_AND            R8, R10   # 0x6d14
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x6d16
        ST_PRED_LOCAL    1, 200   # 0x6d1a
        SETP_EQ_NP       P0, R0, R8, R3   # 0x6d1e
        ST_PRED_LOCAL    1, 204   # 0x6d22
        SHR              R3, R10, R7, R0   # 0x6d26
        ANDI             R7, R3, 1   # 0x6d2a
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6d2e
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x6d32
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x6d36
        PAND             P0, 2, 0   # 0x6d3a
        POR              P0, 1, 0   # 0x6d3c
        LD_PRED_LOCAL    2, 200   # 0x6d3e
        PAND             P0, 1, 0   # 0x6d42
        ADDI             R4, R4, -127   # 0x6d44
        SHLI             R5, R4, 23   # 0x6d48
        C_OR             R0, R5   # 0x6d4c
        LD_PRED_LOCAL    2, 196   # 0x6d4e
        POR              P0, 1, 0   # 0x6d52
        C_ADD            R0, R14   # 0x6d54
        ADDI_P           R3, 0, R3, 1   # 0x6d56
        LD_PRED_LOCAL    1, 32   # 0x6d5a
        MOV_P            R3, 0, R13, R0, R0   # 0x6d5e
        MOVI48           R5, 4294967169   # 0x6d62
        SETP_LT_NP       P0, R0, R5, R4   # 0x6d68
        MOV_P            R3, 0, R0, R0, R0   # 0x6d6c
        MOVI             R0, 127   # 0x6d70
        SETP_LT_NP       P0, R0, R0, R4   # 0x6d74
        MOVI48           R7, 2139095040   # 0x6d78
        MOV_P            R3, 0, R7, R0, R0   # 0x6d7e
        SETP_EQ_NP       P0, R0, R1, R7   # 0x6d82
        MOV_P            R3, 0, R13, R0, R0   # 0x6d86
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6d8a
        MOV_P            R3, 1, R13, R0, R0   # 0x6d8e
        XOR              R0, R6, R9, R0   # 0x6d92
        MOVI48           R4, 2147483648   # 0x6d96
        C_AND            R0, R4   # 0x6d9c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x6d9e
        MOV_P            R3, 1, R7, R0, R0   # 0x6da2
        SETP_EQ_NP       P1, R0, R2, R7   # 0x6da6
        MOV_P            R3, 1, R7, R0, R0   # 0x6daa
        OR               R5, R3, R0, R0   # 0x6dae
        MOVI48           R0, 2147483647   # 0x6db2
        SEL              R0, 0, R0, R5, R0   # 0x6db8
        MOV_P            R5, 1, R0, R0, R0   # 0x6dbc
        OR               R0, R2, R1, R0   # 0x6dc0
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x6dc4
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x6dc8
        MOVI48           R1, 2147483647   # 0x6dcc
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6dd2
        MOV_P            R5, 2, R1, R0, R0   # 0x6dd6
        MOV_P            R5, 1, R1, R0, R0   # 0x6dda
        MOV_P            R5, 0, R1, R0, R0   # 0x6dde
        MOVI48           R14, 8388608   # 0x6de2
        LD_LOCAL         R6, 144   # 0x6de8
        LD_LOCAL         R10, 148   # 0x6dec
        LD_LOCAL         R8, 152   # 0x6df0
        BRA              L70b8   # 0x6df4
L6df8:  MOVI48           R0, 953267991   # 0x6df8
        LD_LOCAL         R1, 64   # 0x6dfe
        FFMA_ACC_F0      R1, R11, R0   # 0x6e02
        ST_LOCAL         R1, 12   # 0x6e04
        LD_LOCAL         R1, 56   # 0x6e08
        LD_LOCAL         R2, 68   # 0x6e0c
        FFMA_ACC_F0      R1, R2, R0   # 0x6e10
        ST_LOCAL         R1, 16   # 0x6e12
        LD_LOCAL         R1, 52   # 0x6e16
        LD_LOCAL         R2, 116   # 0x6e1a
        FFMA_F0          R0, R2, R0, R1   # 0x6e1e
        ST_LOCAL         R0, 20   # 0x6e22
        MOVI             R11, 4   # 0x6e26
        MOVI48           R1, 2147483647   # 0x6e2a
        LD_LOCAL         R2, 104   # 0x6e30
        LD_LOCAL         R3, 108   # 0x6e34
        LD_LOCAL         R4, 112   # 0x6e38
        MOVI48           R14, 8388608   # 0x6e3c
        MOVI48           R5, 8388607   # 0x6e42
        LD_LOCAL         R6, 144   # 0x6e48
        LD_LOCAL         R10, 148   # 0x6e4c
        LD_LOCAL         R8, 152   # 0x6e50
        BRA              L70f8   # 0x6e54
L6e58:  MOVI48           R0, 3100751639   # 0x6e58
        LD_LOCAL         R3, 64   # 0x6e5e
        LD_LOCAL         R7, 72   # 0x6e62
        FFMA_ACC_F0      R3, R7, R0   # 0x6e66
        ST_LOCAL         R3, 12   # 0x6e68
        LD_LOCAL         R3, 56   # 0x6e6c
        LD_LOCAL         R7, 68   # 0x6e70
        FFMA_ACC_F0      R3, R7, R0   # 0x6e74
        ST_LOCAL         R3, 16   # 0x6e76
        LD_LOCAL         R3, 52   # 0x6e7a
        LD_LOCAL         R7, 116   # 0x6e7e
        FFMA_F0          R0, R7, R0, R3   # 0x6e82
        ST_LOCAL         R0, 20   # 0x6e86
        ST_LOCAL         R4, 28   # 0x6e8a
        MOVI48           R4, 1065353216   # 0x6e8e
        FSUB             R3, R4, R9, R0   # 0x6e94
        ST_LOCAL         R3, 36   # 0x6e98
        FABS_F0          R0, R3, R0, R0   # 0x6e9c
        MOVI48           R1, 1266679808   # 0x6ea0
        C_FMUL           R0, R1   # 0x6ea6
        C_AND            R3, R12   # 0x6ea8
        MOVI48           R7, 8388608   # 0x6eaa
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x6eb0
        ST_PRED_LOCAL    1, 32   # 0x6eb4
        MOVI48           R13, 8388608   # 0x6eb8
        SEL              R11, 0, R0, R3, R0   # 0x6ebe
        MOVI48           R0, 8388607   # 0x6ec2
        C_AND            R0, R11   # 0x6ec8
        MOVI48           R14, 8388607   # 0x6eca
        C_OR             R0, R4   # 0x6ed0
        RCP_F32          R7, R0, R0, R0   # 0x6ed2
        FNEG_F0          R10, R0, R0, R0   # 0x6ed6
        FFMA_F0          R8, R10, R7, R4   # 0x6eda
        FFMA_ACC_F0      R7, R7, R8   # 0x6ede
        FSUB             R9, R4, R6, R0   # 0x6ee0
        FABS_F0          R8, R9, R0, R0   # 0x6ee4
        C_FMUL           R8, R1   # 0x6ee8
        FFMA_F0          R6, R10, R7, R4   # 0x6eea
        FFMA_ACC_F0      R7, R7, R6   # 0x6eee
        AND              R6, R9, R12, R0   # 0x6ef0
        SETP_LT_U_NP     P2, R0, R6, R13   # 0x6ef4
        SEL              R13, 2, R8, R6, R0   # 0x6ef8
        AND              R8, R13, R14, R0   # 0x6efc
        OR               R12, R8, R4, R0   # 0x6f00
        FMUL             R8, R12, R7, R0   # 0x6f04
        FFMA_F0          R14, R10, R8, R12   # 0x6f08
        FFMA_F0          R7, R14, R7, R8   # 0x6f0c
        ADDI             R8, R7, -1   # 0x6f10
        FSUB             R14, R7, R8, R0   # 0x6f14
        C_FMUL           R14, R5   # 0x6f18
        FFMA_F0          R1, R10, R7, R12   # 0x6f1a
        FFMA_F0          R0, R0, R14, R1   # 0x6f1e
        ANDI             R14, R7, 1   # 0x6f22
        SETP_NE_NPI      P0, R0, R14, 0   # 0x6f26
        SEL              R14, 0, R8, R7, R0   # 0x6f2a
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x6f2e
        SEL              R5, 1, R14, R7, R0   # 0x6f32
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6f36
        MOV_P            R5, 1, R8, R0, R0   # 0x6f3a
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x6f3e
        SEL              R0, 1, R5, R7, R0   # 0x6f42
        ADDI             R5, R7, 1   # 0x6f46
        FSUB             R7, R5, R7, R0   # 0x6f4a
        MOVI48           R8, 1056964608   # 0x6f4e
        C_FMUL           R7, R8   # 0x6f54
        SEL              R8, 0, R5, R0, R0   # 0x6f56
        FFMA_F0          R7, R10, R7, R1   # 0x6f5a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6f5e
        SEL              R8, 0, R8, R0, R0   # 0x6f62
        MOVI             R14, 0   # 0x6f66
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x6f6a
        MOV_P            R8, 0, R5, R0, R0   # 0x6f6e
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x6f72
        MOV_P            R0, 0, R8, R0, R0   # 0x6f76
        SHRI             R1, R11, 23   # 0x6f7a
        MOVI             R8, 24   # 0x6f7e
        LD_PRED_LOCAL    1, 32   # 0x6f82
        SEL              R5, 0, R8, R14, R0   # 0x6f86
        SUB              R1, R5, R1, R0   # 0x6f8a
        SHRI             R5, R13, 23   # 0x6f8e
        SEL              R7, 2, R8, R14, R0   # 0x6f92
        C_SUB            R5, R7   # 0x6f96
        C_ADD            R1, R5   # 0x6f98
        SHRI             R5, R0, 23   # 0x6f9a
        C_ADD            R1, R5   # 0x6f9e
        MOVI             R11, 1   # 0x6fa0
        SUB              R5, R11, R1, R0   # 0x6fa4
        SETP_LT_NP       P0, R0, R8, R5   # 0x6fa8
        ST_PRED_LOCAL    1, 32   # 0x6fac
        MOV_P            R5, 0, R8, R0, R0   # 0x6fb0
        FFMA_F0          R7, R10, R0, R12   # 0x6fb4
        MOVI48           R8, 8388607   # 0x6fb8
        C_AND            R0, R8   # 0x6fbe
        ADDI             R8, R5, -1   # 0x6fc0
        SHL              R8, R11, R8, R0   # 0x6fc4
        SHL              R10, R11, R5, R0   # 0x6fc8
        ADDI             R10, R10, -1   # 0x6fcc
        MOVI48           R11, 8388608   # 0x6fd0
        C_OR             R11, R0   # 0x6fd6
        C_AND            R10, R11   # 0x6fd8
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x6fda
        ST_PRED_LOCAL    1, 200   # 0x6fde
        SETP_EQ_NP       P0, R0, R10, R8   # 0x6fe2
        ST_PRED_LOCAL    1, 204   # 0x6fe6
        SHR              R10, R11, R5, R0   # 0x6fea
        ANDI             R5, R10, 1   # 0x6fee
        SETP_NE_NPI      P0, R0, R5, 0   # 0x6ff2
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x6ff6
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6ffa
        PAND             P0, 2, 0   # 0x6ffe
        POR              P0, 1, 0   # 0x7000
        LD_PRED_LOCAL    2, 200   # 0x7002
        PAND             P0, 1, 0   # 0x7006
        ADDI             R1, R1, -127   # 0x7008
        SHLI             R5, R1, 23   # 0x700c
        C_OR             R0, R5   # 0x7010
        LD_PRED_LOCAL    2, 196   # 0x7012
        POR              P0, 1, 0   # 0x7016
        C_ADD            R0, R4   # 0x7018
        ADDI_P           R10, 0, R10, 1   # 0x701a
        LD_PRED_LOCAL    1, 32   # 0x701e
        MOV_P            R10, 0, R14, R0, R0   # 0x7022
        MOVI48           R4, 4294967169   # 0x7026
        SETP_LT_NP       P0, R0, R4, R1   # 0x702c
        MOV_P            R10, 0, R0, R0, R0   # 0x7030
        MOVI             R0, 127   # 0x7034
        SETP_LT_NP       P0, R0, R0, R1   # 0x7038
        MOVI48           R7, 2139095040   # 0x703c
        MOV_P            R10, 0, R7, R0, R0   # 0x7042
        SETP_EQ_NP       P0, R0, R3, R7   # 0x7046
        MOV_P            R10, 0, R14, R0, R0   # 0x704a
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x704e
        MOV_P            R10, 1, R14, R0, R0   # 0x7052
        LD_LOCAL         R0, 36   # 0x7056
        C_XOR            R0, R9   # 0x705a
        MOVI48           R1, 2147483648   # 0x705c
        C_AND            R0, R1   # 0x7062
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x7064
        MOV_P            R10, 1, R7, R0, R0   # 0x7068
        SETP_EQ_NP       P1, R0, R6, R7   # 0x706c
        MOV_P            R10, 1, R7, R0, R0   # 0x7070
        OR               R5, R10, R0, R0   # 0x7074
        MOVI48           R0, 2147483647   # 0x7078
        SEL              R0, 0, R0, R5, R0   # 0x707e
        MOV_P            R5, 1, R0, R0, R0   # 0x7082
        OR               R0, R6, R3, R0   # 0x7086
        SETP_LT_U_NP     P0, R0, R7, R6   # 0x708a
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x708e
        MOVI48           R1, 2147483647   # 0x7092
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x7098
        MOV_P            R5, 2, R1, R0, R0   # 0x709c
        MOV_P            R5, 1, R1, R0, R0   # 0x70a0
        MOV_P            R5, 0, R1, R0, R0   # 0x70a4
        LD_LOCAL         R8, 24   # 0x70a8
        LD_LOCAL         R10, 28   # 0x70ac
        C_MOV            R6, R2   # 0x70b0
        MOVI48           R14, 8388608   # 0x70b2
L70b8:  LD_LOCAL         R0, 136   # 0x70b8
        C_FMUL           R0, R5   # 0x70bc
        ST_LOCAL         R0, 136   # 0x70be
        LD_LOCAL         R0, 132   # 0x70c2
        C_FMUL           R0, R5   # 0x70c6
        ST_LOCAL         R0, 132   # 0x70c8
        LD_LOCAL         R0, 128   # 0x70cc
        C_FMUL           R0, R5   # 0x70d0
        ST_LOCAL         R0, 128   # 0x70d2
        MOVI             R11, 0   # 0x70d6
        MOVI48           R5, 8388607   # 0x70da
        LD_LOCAL         R2, 104   # 0x70e0
        LD_LOCAL         R3, 108   # 0x70e4
        LD_LOCAL         R4, 112   # 0x70e8
        LD_LOCAL         R7, 84   # 0x70ec
        LD_LOCAL         R13, 88   # 0x70f0
        LD_LOCAL         R12, 120   # 0x70f4
L70f8:  LD_LOCAL         R0, 124   # 0x70f8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x70fc
        BRA_PRED         0, L7108   # 0x7100
        MOVI             R11, 0   # 0x7104
L7108:  ST_LOCAL         R8, 24   # 0x7108
        ST_LOCAL         R6, 28   # 0x710c
L7110:  ST_LOCAL         R13, 88   # 0x7110
        ST_LOCAL         R7, 84   # 0x7114
        LD_LOCAL         R0, 48   # 0x7118
        C_FADD           R4, R0   # 0x711c
        LD_LOCAL         R0, 40   # 0x711e
        C_FADD           R3, R0   # 0x7122
        C_FADD           R2, R12   # 0x7124
        ORI              R0, R11, 4   # 0x7126
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x712a
        BRA_PRED         4, L7144   # 0x712e
        LD_LOCAL         R0, 92   # 0x7132
        C_ADDI           R0, 1   # 0x7136
        ST_LOCAL         R0, 92   # 0x7138
        SETP_NE_NPI      P0, R0, R0, 8   # 0x713c
        BRA_PRED         0, L41a8   # 0x7140
L7144:  MOVI             R0, 2   # 0x7144
        LD_GLOBAL        R0, R0, 36   # 0x7148
        MOVI             R1, 12   # 0x714c
        LD_LOCAL         R11, 168   # 0x7150
        MAD_ACC          R0, R11, R1   # 0x7154
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x7156
        C_FADD           R4, R1   # 0x715a
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x715c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x7160
        C_FADD           R3, R1   # 0x7164
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x7166
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x716a
        C_FADD           R2, R1   # 0x716e
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x7170
        LD_LOCAL         R0, 172   # 0x7174
        C_ADD            R11, R0   # 0x7178
        LD_LOCAL         R2, 176   # 0x717a
        SETP_LT_NP       P0, R0, R11, R2   # 0x717e
        MOVI             R4, 1   # 0x7182
        MOVI48           R8, 864026624   # 0x7186
        BRA_PRED         0, L39a2   # 0x718c
L7190:  LD_LOCAL         R0, 60   # 0x7190
        LD_LOCAL         R1, 44   # 0x7194
        C_ADD            R0, R1   # 0x7198
        ST_LOCAL         R0, 60   # 0x719a
        LD_LOCAL         R1, 184   # 0x719e
        C_ADDI           R1, 1   # 0x71a2
        LD_LOCAL         R0, 192   # 0x71a4
        ST_LOCAL         R1, 184   # 0x71a8
        SETP_NE_NP       P0, R0, R1, R0   # 0x71ac
        LD_LOCAL         R1, 188   # 0x71b0
        BRA_PRED         4, L71c0   # 0x71b4
        BRA              L3976   # 0x71b8
L71bc:  LD_LOCAL         R1, 188   # 0x71bc
L71c0:  C_SHLI           R1, 2   # 0x71c0
        MOVI             R0, 2   # 0x71c2
        LD_GLOBAL        R0, R0, 44   # 0x71c6
        C_ADD            R0, R1   # 0x71ca
        LD_LOCAL         R1, 60   # 0x71cc
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x71d0
        C_EXIT           0   # 0x71d4

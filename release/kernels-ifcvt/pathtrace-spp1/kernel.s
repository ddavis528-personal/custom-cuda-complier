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
        ST_LOCAL         R3, 168   # 0x0024
        LD_GLOBAL        R0, R0, 56   # 0x0028
        ST_LOCAL         R0, 188   # 0x002c
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0030
        ST_LOCAL         R2, 164   # 0x0034
        ST_LOCAL         R4, 176   # 0x0038
        C_MUL_LO         R2, R4   # 0x003c
        ST_LOCAL         R1, 184   # 0x003e
        ST_LOCAL         R2, 172   # 0x0042
        BRA_PRED         0, L37b2   # 0x0046
        SETP_LE_NP       P0, R0, R2, R1   # 0x004a
        BRA_PRED         0, L37b2   # 0x004e
        LD_LOCAL         R0, 176   # 0x0052
        CVT_F32_S32      R0, R0, R0, R0   # 0x0056
        ST_LOCAL         R0, 148   # 0x005a
        LD_LOCAL         R1, 164   # 0x005e
        CVT_F32_S32      R0, R1, R0, R0   # 0x0062
        ST_LOCAL         R0, 152   # 0x0066
        SRAI             R0, R1, 31   # 0x006a
        C_XOR            R1, R0   # 0x006e
        SUB              R0, R1, R0, R0   # 0x0070
        ST_LOCAL         R0, 160   # 0x0074
        MOVI             R4, 1   # 0x0078
        MOVI48           R5, 2147483647   # 0x007c
        MOVI48           R6, 8388608   # 0x0082
        MOVI48           R7, 8388607   # 0x0088
        MOVI48           R12, 1065353216   # 0x008e
        MOVI48           R13, 864026624   # 0x0094
        LD_LOCAL         R11, 184   # 0x009a
        MOVI             R0, 0   # 0x009e
        ST_LOCAL         R0, 60   # 0x00a2
L00a6:  SRAI             R0, R11, 31   # 0x00a6
        XOR              R1, R11, R0, R0   # 0x00aa
        SUB              R0, R1, R0, R0   # 0x00ae
        LD_LOCAL         R3, 160   # 0x00b2
        RCP_U32          R1, R3, R0, R0   # 0x00b6
        MUL_LO           R2, R1, R3, R0   # 0x00ba
        C_NEG            R2, R2   # 0x00be
        MUL_HI_U         R2, R1, R2, R0   # 0x00c0
        C_ADD            R1, R2   # 0x00c4
        MUL_HI_U         R1, R0, R1, R0   # 0x00c6
        MUL_LO           R2, R1, R3, R0   # 0x00ca
        C_SUB            R0, R2   # 0x00ce
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00d0
        ADDI             R2, R1, 1   # 0x00d4
        MOV_P            R1, 0, R2, R0, R0   # 0x00d8
        SUB              R2, R0, R3, R0   # 0x00dc
        MOV_P            R0, 0, R2, R0, R0   # 0x00e0
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00e4
        ADDI             R0, R1, 1   # 0x00e8
        MOV_P            R1, 0, R0, R0, R0   # 0x00ec
        LD_LOCAL         R0, 164   # 0x00f0
        C_XOR            R0, R11   # 0x00f4
        SETP_LT_NPI      P0, R0, R0, 0   # 0x00f6
        C_NEG            R0, R1   # 0x00fa
        MOV_P            R1, 0, R0, R0, R0   # 0x00fc
        MOVI             R0, 9781   # 0x0100
        C_MUL_LO         R0, R11   # 0x0104
        C_ADDI           R0, 1   # 0x0106
        SHRI             R2, R0, 16   # 0x0108
        C_XOR            R0, R2   # 0x010c
        XORI             R0, R0, 61   # 0x010e
        MULI             R0, R0, 9   # 0x0112
        SHRI             R2, R0, 4   # 0x0116
        C_XOR            R0, R2   # 0x011a
        MOVI48           R2, 668265261   # 0x011c
        C_MUL_LO         R0, R2   # 0x0122
        SHRI             R2, R0, 15   # 0x0124
        C_XOR            R0, R2   # 0x0128
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x012a
        SEL              R0, 0, R0, R4, R0   # 0x012e
        LD_LOCAL         R3, 148   # 0x0132
        FABS_F0          R2, R3, R0, R0   # 0x0136
        MOVI48           R4, 1266679808   # 0x013a
        C_FMUL           R2, R4   # 0x0140
        AND              R4, R3, R5, R0   # 0x0142
        ST_LOCAL         R4, 12   # 0x0146
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x014a
        ST_PRED_LOCAL    1, 192   # 0x014e
        SEL              R2, 0, R2, R4, R0   # 0x0152
        ST_LOCAL         R2, 32   # 0x0156
        C_AND            R2, R7   # 0x015a
        OR               R14, R2, R12, R0   # 0x015c
        RCP_F32          R2, R14, R0, R0   # 0x0160
        FNEG_F0          R8, R14, R0, R0   # 0x0164
        FFMA_F0          R3, R8, R2, R12   # 0x0168
        FFMA_ACC_F0      R2, R2, R3   # 0x016c
        SHLI             R3, R0, 13   # 0x016e
        C_XOR            R0, R3   # 0x0172
        FFMA_F0          R3, R8, R2, R12   # 0x0174
        FFMA_F0          R3, R2, R3, R2   # 0x0178
        SHRI             R2, R0, 17   # 0x017c
        C_XOR            R0, R2   # 0x0180
        SHLI             R2, R0, 5   # 0x0182
        C_XOR            R2, R0   # 0x0186
        SHLI             R0, R2, 13   # 0x0188
        C_XOR            R0, R2   # 0x018c
        SHRI             R4, R0, 17   # 0x018e
        C_XOR            R0, R4   # 0x0192
        SHLI             R4, R0, 5   # 0x0194
        C_XOR            R0, R4   # 0x0198
        ST_LOCAL         R0, 132   # 0x019a
        SHRI             R0, R0, 8   # 0x019e
        CVT_F32_U32      R0, R0, R0, R0   # 0x01a2
        C_FMUL           R0, R13   # 0x01a6
        CVT_F32_S32      R4, R1, R0, R0   # 0x01a8
        C_FADD           R4, R0   # 0x01ac
        ST_LOCAL         R4, 24   # 0x01ae
        FABS_F0          R0, R4, R0, R0   # 0x01b2
        MOVI48           R10, 1266679808   # 0x01b6
        C_FMUL           R0, R10   # 0x01bc
        MOVI48           R9, 2147483647   # 0x01be
        AND              R6, R4, R9, R0   # 0x01c4
        ST_LOCAL         R6, 20   # 0x01c8
        MOVI48           R5, 8388608   # 0x01cc
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x01d2
        ST_PRED_LOCAL    1, 204   # 0x01d6
        SEL              R0, 0, R0, R6, R0   # 0x01da
        ST_LOCAL         R0, 44   # 0x01de
        MOVI48           R7, 8388607   # 0x01e2
        C_AND            R0, R7   # 0x01e8
        MOVI48           R4, 1065353216   # 0x01ea
        OR               R12, R0, R4, R0   # 0x01f0
        FMUL             R0, R12, R3, R0   # 0x01f4
        FFMA_F0          R4, R8, R0, R12   # 0x01f8
        FFMA_F0          R6, R4, R3, R0   # 0x01fc
        LD_LOCAL         R0, 152   # 0x0200
        FABS_F0          R3, R0, R0, R0   # 0x0204
        C_FMUL           R3, R10   # 0x0208
        C_AND            R0, R9   # 0x020a
        ST_LOCAL         R0, 16   # 0x020c
        SETP_LT_U_NP     P0, R0, R0, R5   # 0x0210
        ST_PRED_LOCAL    1, 196   # 0x0214
        SEL              R0, 0, R3, R0, R0   # 0x0218
        ST_LOCAL         R0, 36   # 0x021c
        AND              R3, R0, R7, R0   # 0x0220
        MOVI48           R0, 1065353216   # 0x0224
        C_OR             R3, R0   # 0x022a
        RCP_F32          R4, R3, R0, R0   # 0x022c
        FNEG_F0          R7, R3, R0, R0   # 0x0230
        FFMA_F0          R5, R7, R4, R0   # 0x0234
        FFMA_ACC_F0      R4, R4, R5   # 0x0238
        FFMA_F0          R5, R7, R4, R0   # 0x023a
        FFMA_ACC_F0      R4, R4, R5   # 0x023e
        C_SHRI           R2, 8   # 0x0240
        CVT_F32_U32      R2, R2, R0, R0   # 0x0242
        C_FMUL           R2, R13   # 0x0246
        LD_LOCAL         R0, 164   # 0x0248
        C_MUL_LO         R1, R0   # 0x024c
        ST_LOCAL         R11, 156   # 0x024e
        SUB              R1, R11, R1, R0   # 0x0252
        CVT_F32_S32      R0, R1, R0, R0   # 0x0256
        C_FADD           R0, R2   # 0x025a
        ST_LOCAL         R0, 28   # 0x025c
        FABS_F0          R1, R0, R0, R0   # 0x0260
        C_FMUL           R1, R10   # 0x0264
        C_AND            R9, R0   # 0x0266
        MOVI48           R0, 8388608   # 0x0268
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x026e
        ST_PRED_LOCAL    1, 200   # 0x0272
        SEL              R0, 0, R1, R9, R0   # 0x0276
        ST_LOCAL         R0, 40   # 0x027a
        MOVI48           R1, 8388607   # 0x027e
        C_AND            R1, R0   # 0x0284
        MOVI48           R0, 1065353216   # 0x0286
        OR               R10, R1, R0, R0   # 0x028c
        FMUL             R1, R10, R4, R0   # 0x0290
        FFMA_F0          R2, R7, R1, R10   # 0x0294
        FFMA_ACC_F0      R1, R2, R4   # 0x0298
        ADDI             R2, R6, -1   # 0x029a
        FSUB             R0, R6, R2, R0   # 0x029e
        MOVI48           R5, 1056964608   # 0x02a2
        C_FMUL           R0, R5   # 0x02a8
        FFMA_F0          R4, R8, R6, R12   # 0x02aa
        FFMA_F0          R0, R14, R0, R4   # 0x02ae
        ANDI             R14, R6, 1   # 0x02b2
        SETP_NE_NPI      P1, R0, R14, 0   # 0x02b6
        SEL              R14, 1, R2, R6, R0   # 0x02ba
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x02be
        SEL              R13, 0, R14, R6, R0   # 0x02c2
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x02c6
        MOV_P            R13, 0, R2, R0, R0   # 0x02ca
        ADDI             R0, R1, -1   # 0x02ce
        FSUB             R14, R1, R0, R0   # 0x02d2
        C_FMUL           R14, R5   # 0x02d6
        FFMA_F0          R2, R7, R1, R10   # 0x02d8
        FFMA_F0          R3, R3, R14, R2   # 0x02dc
        ANDI             R14, R1, 1   # 0x02e0
        SETP_NE_NPI      P0, R0, R14, 0   # 0x02e4
        SEL              R14, 0, R0, R1, R0   # 0x02e8
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x02ec
        SEL              R11, 2, R14, R1, R0   # 0x02f0
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x02f4
        MOV_P            R11, 2, R0, R0, R0   # 0x02f8
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x02fc
        SEL              R3, 2, R13, R6, R0   # 0x0300
        ADDI             R0, R6, 1   # 0x0304
        FSUB             R6, R0, R6, R0   # 0x0308
        SEL              R13, 1, R0, R3, R0   # 0x030c
        C_FMUL           R6, R5   # 0x0310
        FFMA_F0          R6, R8, R6, R4   # 0x0312
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x0316
        SEL              R13, 1, R13, R3, R0   # 0x031a
        MOVI             R14, 0   # 0x031e
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x0322
        MOV_P            R13, 1, R0, R0, R0   # 0x0326
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x032a
        SEL              R14, 1, R11, R1, R0   # 0x032e
        ADDI             R0, R1, 1   # 0x0332
        FSUB             R1, R0, R1, R0   # 0x0336
        SEL              R6, 0, R0, R14, R0   # 0x033a
        C_FMUL           R1, R5   # 0x033e
        FFMA_F0          R1, R7, R1, R2   # 0x0340
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0344
        SEL              R6, 0, R6, R14, R0   # 0x0348
        MOVI             R11, 0   # 0x034c
        SETP_LT_F_NP     P0, R0, R11, R1   # 0x0350
        MOV_P            R6, 0, R0, R0, R0   # 0x0354
        MOVI             R0, 0   # 0x0358
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x035c
        MOV_P            R3, 0, R13, R0, R0   # 0x0360
        MOVI             R0, 0   # 0x0364
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x0368
        MOV_P            R14, 0, R6, R0, R0   # 0x036c
        LD_LOCAL         R0, 32   # 0x0370
        SHRI             R0, R0, 23   # 0x0374
        MOVI             R1, 0   # 0x0378
        MOVI             R5, 24   # 0x037c
        LD_PRED_LOCAL    1, 192   # 0x0380
        SEL              R1, 0, R5, R1, R0   # 0x0384
        SUB              R0, R1, R0, R0   # 0x0388
        LD_LOCAL         R1, 44   # 0x038c
        SHRI             R1, R1, 23   # 0x0390
        MOVI             R2, 0   # 0x0394
        LD_PRED_LOCAL    1, 204   # 0x0398
        SEL              R2, 0, R5, R2, R0   # 0x039c
        C_SUB            R1, R2   # 0x03a0
        C_ADD            R0, R1   # 0x03a2
        SHRI             R1, R3, 23   # 0x03a4
        C_ADD            R0, R1   # 0x03a8
        FFMA_F0          R1, R8, R3, R12   # 0x03aa
        MOVI             R6, 1   # 0x03ae
        SUB              R2, R6, R0, R0   # 0x03b2
        SETP_LT_NP       P0, R0, R5, R2   # 0x03b6
        ST_PRED_LOCAL    1, 192   # 0x03ba
        MOV_P            R2, 0, R5, R0, R0   # 0x03be
        ADDI             R4, R2, -1   # 0x03c2
        SHL              R4, R6, R4, R0   # 0x03c6
        C_SHL            R6, R2   # 0x03ca
        ADDI             R6, R6, -1   # 0x03cc
        MOVI48           R5, 8388607   # 0x03d0
        C_AND            R3, R5   # 0x03d6
        MOVI48           R13, 8388608   # 0x03d8
        OR               R8, R3, R13, R0   # 0x03de
        C_AND            R6, R8   # 0x03e2
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x03e4
        ST_PRED_LOCAL    1, 204   # 0x03e8
        SETP_EQ_NP       P2, R0, R6, R4   # 0x03ec
        SHR              R6, R8, R2, R0   # 0x03f0
        ANDI             R2, R6, 1   # 0x03f4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x03f8
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x03fc
        PAND             P0, 1, 0   # 0x0400
        MOVI             R2, 0   # 0x0402
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x0406
        POR              P0, 1, 0   # 0x040a
        PAND             P0, 2, 0   # 0x040c
        ADDI             R12, R0, -127   # 0x040e
        SHLI             R0, R12, 23   # 0x0412
        C_OR             R0, R3   # 0x0416
        LD_PRED_LOCAL    2, 200   # 0x0418
        POR              P0, 1, 0   # 0x041c
        ADDI_P           R6, 0, R6, 1   # 0x041e
        MOVI             R1, 0   # 0x0422
        LD_PRED_LOCAL    1, 192   # 0x0426
        MOV_P            R6, 0, R1, R0, R0   # 0x042a
        MOVI48           R1, 1065353216   # 0x042e
        C_ADD            R0, R1   # 0x0434
        MOVI48           R1, 4294967169   # 0x0436
        SETP_LT_NP       P0, R0, R1, R12   # 0x043c
        MOVI48           R11, 4294967169   # 0x0440
        MOV_P            R6, 0, R0, R0, R0   # 0x0446
        LD_LOCAL         R0, 36   # 0x044a
        SHRI             R0, R0, 23   # 0x044e
        MOVI             R1, 0   # 0x0452
        MOVI             R5, 24   # 0x0456
        LD_PRED_LOCAL    1, 196   # 0x045a
        SEL              R1, 0, R5, R1, R0   # 0x045e
        SUB              R0, R1, R0, R0   # 0x0462
        LD_LOCAL         R1, 40   # 0x0466
        SHRI             R1, R1, 23   # 0x046a
        LD_PRED_LOCAL    1, 200   # 0x046e
        SEL              R2, 0, R5, R2, R0   # 0x0472
        C_SUB            R1, R2   # 0x0476
        C_ADD            R0, R1   # 0x0478
        SHRI             R1, R14, 23   # 0x047a
        C_ADD            R1, R0   # 0x047e
        FFMA_F0          R2, R7, R14, R10   # 0x0480
        MOVI             R4, 1   # 0x0484
        SUB              R0, R4, R1, R0   # 0x0488
        SETP_LT_NP       P0, R0, R5, R0   # 0x048c
        ST_PRED_LOCAL    1, 192   # 0x0490
        MOV_P            R0, 0, R5, R0, R0   # 0x0494
        ADDI             R3, R0, -1   # 0x0498
        SHL              R3, R4, R3, R0   # 0x049c
        C_SHL            R4, R0   # 0x04a0
        ADDI             R4, R4, -1   # 0x04a2
        MOVI48           R5, 8388607   # 0x04a6
        AND              R7, R14, R5, R0   # 0x04ac
        MOVI             R14, 0   # 0x04b0
        OR               R8, R7, R13, R0   # 0x04b4
        C_AND            R4, R8   # 0x04b8
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x04ba
        ST_PRED_LOCAL    1, 196   # 0x04be
        SETP_EQ_NP       P2, R0, R4, R3   # 0x04c2
        SHR              R0, R8, R0, R0   # 0x04c6
        ANDI             R3, R0, 1   # 0x04ca
        SETP_NE_NPI      P0, R0, R3, 0   # 0x04ce
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x04d2
        PAND             P0, 1, 0   # 0x04d6
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x04d8
        POR              P0, 1, 0   # 0x04dc
        PAND             P0, 2, 0   # 0x04de
        ADDI             R1, R1, -127   # 0x04e0
        SHLI             R2, R1, 23   # 0x04e4
        C_OR             R2, R7   # 0x04e8
        LD_PRED_LOCAL    2, 192   # 0x04ea
        POR              P0, 1, 0   # 0x04ee
        ADDI_P           R0, 0, R0, 1   # 0x04f0
        LD_PRED_LOCAL    1, 192   # 0x04f4
        MOV_P            R0, 0, R14, R0, R0   # 0x04f8
        MOVI48           R3, 1065353216   # 0x04fc
        C_ADD            R2, R3   # 0x0502
        SETP_LT_NP       P0, R0, R11, R1   # 0x0504
        MOV_P            R0, 0, R2, R0, R0   # 0x0508
        LD_LOCAL         R2, 148   # 0x050c
        LD_LOCAL         R3, 24   # 0x0510
        C_XOR            R2, R3   # 0x0514
        MOVI             R3, 127   # 0x0516
        SETP_LT_NP       P0, R0, R3, R12   # 0x051a
        MOVI             R7, 127   # 0x051e
        MOVI48           R12, 1065353216   # 0x0522
        MOVI48           R11, 2139095040   # 0x0528
        MOV_P            R6, 0, R11, R0, R0   # 0x052e
        LD_LOCAL         R5, 12   # 0x0532
        SETP_EQ_NP       P0, R0, R5, R11   # 0x0536
        MOV_P            R6, 0, R14, R0, R0   # 0x053a
        LD_LOCAL         R4, 20   # 0x053e
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x0542
        MOV_P            R6, 1, R14, R0, R0   # 0x0546
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x054a
        MOV_P            R6, 1, R11, R0, R0   # 0x054e
        MOVI48           R3, 2147483648   # 0x0552
        C_AND            R2, R3   # 0x0558
        MOVI48           R8, 2147483648   # 0x055a
        SETP_EQ_NP       P1, R0, R4, R11   # 0x0560
        C_MOV            R3, R4   # 0x0564
        MOV_P            R6, 1, R11, R0, R0   # 0x0566
        OR               R4, R6, R2, R0   # 0x056a
        MOVI48           R2, 2147483647   # 0x056e
        SEL              R2, 0, R2, R4, R0   # 0x0574
        MOV_P            R4, 1, R2, R0, R0   # 0x0578
        LD_LOCAL         R2, 152   # 0x057c
        LD_LOCAL         R6, 28   # 0x0580
        C_XOR            R2, R6   # 0x0584
        SETP_LT_NP       P0, R0, R7, R1   # 0x0586
        MOV_P            R0, 0, R11, R0, R0   # 0x058a
        LD_LOCAL         R6, 16   # 0x058e
        SETP_EQ_NP       P0, R0, R6, R11   # 0x0592
        MOV_P            R0, 0, R14, R0, R0   # 0x0596
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x059a
        MOV_P            R0, 1, R14, R0, R0   # 0x059e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x05a2
        MOV_P            R0, 1, R11, R0, R0   # 0x05a6
        AND              R1, R2, R8, R0   # 0x05aa
        SETP_EQ_NP       P1, R0, R9, R11   # 0x05ae
        MOV_P            R0, 1, R11, R0, R0   # 0x05b2
        OR               R10, R0, R1, R0   # 0x05b6
        MOVI48           R1, 2147483647   # 0x05ba
        SEL              R0, 0, R1, R10, R0   # 0x05c0
        MOV_P            R10, 1, R0, R0, R0   # 0x05c4
        OR               R0, R3, R5, R0   # 0x05c8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x05cc
        MOV_P            R4, 0, R1, R0, R0   # 0x05d0
        SETP_LT_U_NP     P0, R0, R11, R5   # 0x05d4
        MOV_P            R4, 0, R1, R0, R0   # 0x05d8
        OR               R0, R9, R6, R0   # 0x05dc
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x05e0
        MOV_P            R10, 0, R1, R0, R0   # 0x05e4
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x05e8
        MOV_P            R4, 0, R1, R0, R0   # 0x05ec
        SETP_LT_U_NP     P0, R0, R11, R6   # 0x05f0
        MOV_P            R10, 0, R1, R0, R0   # 0x05f4
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x05f8
        MOV_P            R10, 0, R1, R0, R0   # 0x05fc
        C_FADD           R10, R10   # 0x0600
        MOVI48           R0, 3212836864   # 0x0602
        C_FADD           R10, R0   # 0x0608
        C_FADD           R4, R4   # 0x060a
        FSUB             R1, R12, R4, R0   # 0x060c
        MOVI48           R0, 1056964608   # 0x0610
        C_FMUL           R1, R0   # 0x0616
        ST_LOCAL         R1, 32   # 0x0618
        C_FMUL           R10, R0   # 0x061c
        MOVI48           R6, 1056964608   # 0x061e
        FMUL             R0, R10, R10, R0   # 0x0624
        FFMA_F0          R1, R1, R1, R0   # 0x0628
        C_FADD           R1, R12   # 0x062c
        MOVI48           R8, 1266679808   # 0x062e
        FMUL             R0, R1, R8, R0   # 0x0634
        MOVI48           R9, 8388608   # 0x0638
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x063e
        SEL              R0, 0, R0, R1, R0   # 0x0642
        MOVI             R2, 24   # 0x0646
        SEL              R2, 0, R2, R14, R0   # 0x064a
        SHRI             R3, R0, 23   # 0x064e
        SUB              R2, R3, R2, R0   # 0x0652
        MOVI48           R7, 8388607   # 0x0656
        C_AND            R0, R7   # 0x065c
        ADDI             R2, R2, -127   # 0x065e
        ANDI             R3, R2, 1   # 0x0662
        SHLI             R3, R3, 23   # 0x0666
        C_OR             R0, R3   # 0x066a
        C_ADD            R0, R12   # 0x066c
        RSQRT_F32        R3, R0, R0, R0   # 0x066e
        FMUL             R4, R0, R3, R0   # 0x0672
        C_FMUL           R3, R6   # 0x0676
        FNEG_F0          R5, R4, R0, R0   # 0x0678
        FFMA_F0          R5, R5, R3, R6   # 0x067c
        FFMA_ACC_F0      R4, R4, R5   # 0x0680
        FNEG_F0          R6, R4, R0, R0   # 0x0682
        FFMA_ACC_F0      R0, R6, R4   # 0x0686
        FFMA_ACC_F0      R3, R3, R5   # 0x0688
        FFMA_F0          R0, R0, R3, R4   # 0x068a
        ANDI             R2, R2, 1022   # 0x068e
        SHLI             R2, R2, 22   # 0x0692
        C_ADD            R0, R2   # 0x0696
        SETP_EQ_NP       P0, R0, R1, R11   # 0x0698
        MOV_P            R0, 0, R1, R0, R0   # 0x069c
        MOVI48           R4, 2147483647   # 0x06a0
        AND              R2, R1, R4, R0   # 0x06a6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x06aa
        MOV_P            R0, 0, R1, R0, R0   # 0x06ae
        SETP_LT_NPI      P0, R0, R1, 0   # 0x06b2
        SEL              R1, 0, R4, R0, R0   # 0x06b6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x06ba
        MOV_P            R0, 0, R1, R0, R0   # 0x06be
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x06c2
        MOV_P            R0, 0, R4, R0, R0   # 0x06c6
        AND              R1, R0, R4, R0   # 0x06ca
        FMUL             R2, R1, R8, R0   # 0x06ce
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x06d2
        SEL              R3, 0, R2, R1, R0   # 0x06d6
        AND              R2, R3, R7, R0   # 0x06da
        OR               R4, R2, R12, R0   # 0x06de
        RCP_F32          R5, R4, R0, R0   # 0x06e2
        FNEG_F0          R2, R4, R0, R0   # 0x06e6
        FFMA_F0          R6, R2, R5, R12   # 0x06ea
        FFMA_ACC_F0      R5, R5, R6   # 0x06ee
        FFMA_F0          R6, R2, R5, R12   # 0x06f0
        FFMA_ACC_F0      R5, R5, R6   # 0x06f4
        FFMA_F0          R6, R2, R5, R12   # 0x06f6
        FFMA_ACC_F0      R5, R6, R5   # 0x06fa
        ADDI             R6, R5, -1   # 0x06fc
        FSUB             R7, R5, R6, R0   # 0x0700
        MOVI48           R13, 1056964608   # 0x0704
        C_FMUL           R7, R13   # 0x070a
        FFMA_F0          R8, R2, R5, R12   # 0x070c
        FFMA_F0          R4, R4, R7, R8   # 0x0710
        ANDI             R7, R5, 1   # 0x0714
        SETP_NE_NPI      P1, R0, R7, 0   # 0x0718
        SEL              R7, 1, R6, R5, R0   # 0x071c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0720
        SEL              R7, 2, R7, R5, R0   # 0x0724
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0728
        MOV_P            R7, 2, R6, R0, R0   # 0x072c
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x0730
        SEL              R4, 2, R7, R5, R0   # 0x0734
        ADDI             R6, R5, 1   # 0x0738
        FSUB             R5, R6, R5, R0   # 0x073c
        C_FMUL           R5, R13   # 0x0740
        SEL              R7, 1, R6, R4, R0   # 0x0742
        FFMA_F0          R5, R2, R5, R8   # 0x0746
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x074a
        SEL              R7, 1, R7, R4, R0   # 0x074e
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x0752
        MOV_P            R7, 1, R6, R0, R0   # 0x0756
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x075a
        MOV_P            R4, 1, R7, R0, R0   # 0x075e
        SHRI             R3, R3, 23   # 0x0762
        MOVI             R6, 24   # 0x0766
        SEL              R5, 0, R6, R14, R0   # 0x076a
        SUB              R3, R5, R3, R0   # 0x076e
        SHRI             R5, R4, 23   # 0x0772
        C_ADD            R5, R3   # 0x0776
        MOVI48           R3, 4294967170   # 0x0778
        C_SUB            R3, R5   # 0x077e
        SETP_LT_NP       P0, R0, R6, R3   # 0x0780
        ST_PRED_LOCAL    1, 192   # 0x0784
        MOVI             R6, 24   # 0x0788
        MOV_P            R3, 0, R6, R0, R0   # 0x078c
        ADDI             R6, R3, -1   # 0x0790
        MOVI             R7, 1   # 0x0794
        SHL              R6, R7, R6, R0   # 0x0798
        C_SHL            R7, R3   # 0x079c
        MOVI48           R8, 8388607   # 0x079e
        C_AND            R8, R4   # 0x07a4
        MOVI48           R9, 8388608   # 0x07a6
        C_OR             R9, R8   # 0x07ac
        SHR              R3, R9, R3, R0   # 0x07ae
        ADDI             R7, R7, -1   # 0x07b2
        C_AND            R7, R9   # 0x07b6
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x07b8
        ST_PRED_LOCAL    1, 196   # 0x07bc
        SETP_EQ_NP       P2, R0, R7, R6   # 0x07c0
        SHLI             R6, R5, 23   # 0x07c4
        C_OR             R6, R8   # 0x07c8
        FFMA_F0          R2, R2, R4, R12   # 0x07ca
        ANDI             R4, R3, 1   # 0x07ce
        SETP_NE_NPI      P0, R0, R4, 0   # 0x07d2
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x07d6
        PAND             P0, 1, 0   # 0x07da
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x07dc
        POR              P0, 1, 0   # 0x07e0
        PAND             P0, 2, 0   # 0x07e2
        ADD              R2, R6, R12, R0   # 0x07e4
        LD_LOCAL         R6, 32   # 0x07e8
        LD_PRED_LOCAL    2, 192   # 0x07ec
        POR              P0, 1, 0   # 0x07f0
        ADDI_P           R3, 0, R3, 1   # 0x07f2
        LD_PRED_LOCAL    1, 192   # 0x07f6
        MOV_P            R3, 0, R14, R0, R0   # 0x07fa
        MOVI48           R4, 4294967169   # 0x07fe
        SETP_LT_NP       P0, R0, R4, R5   # 0x0804
        MOV_P            R3, 0, R2, R0, R0   # 0x0808
        MOVI             R2, 127   # 0x080c
        SETP_LT_NP       P0, R0, R2, R5   # 0x0810
        MOV_P            R3, 0, R11, R0, R0   # 0x0814
        SETP_EQ_NP       P0, R0, R1, R11   # 0x0818
        MOV_P            R3, 0, R14, R0, R0   # 0x081c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x0820
        MOV_P            R3, 0, R11, R0, R0   # 0x0824
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x0828
        MOVI48           R1, 2147483648   # 0x082c
        C_AND            R0, R1   # 0x0832
        C_OR             R0, R3   # 0x0834
        MOVI48           R1, 2147483647   # 0x0836
        MOV_P            R0, 0, R1, R0, R0   # 0x083c
        MOVI48           R1, 1080452710   # 0x0840
        ST_LOCAL         R1, 12   # 0x0846
        C_FMUL           R6, R0   # 0x084a
        C_FMUL           R10, R0   # 0x084c
        ST_LOCAL         R10, 28   # 0x084e
        FNEG_F0          R0, R0, R0, R0   # 0x0852
        ST_LOCAL         R0, 24   # 0x0856
        MOVI             R2, 0   # 0x085a
        MOVI             R3, 0   # 0x085e
        MOVI             R4, 0   # 0x0862
        MOVI             R0, 0   # 0x0866
        ST_LOCAL         R0, 16   # 0x086a
        ST_LOCAL         R0, 20   # 0x086e
        MOVI48           R0, 1065353216   # 0x0872
        ST_LOCAL         R0, 120   # 0x0878
        ST_LOCAL         R0, 124   # 0x087c
        ST_LOCAL         R0, 128   # 0x0880
        MOVI             R0, 0   # 0x0884
        ST_LOCAL         R0, 76   # 0x0888
L088c:  ST_LOCAL         R6, 32   # 0x088c
        ST_LOCAL         R4, 104   # 0x0890
        ST_LOCAL         R3, 100   # 0x0894
        ST_LOCAL         R2, 96   # 0x0898
        FABS_F0          R1, R6, R0, R0   # 0x089c
        MOVI48           R3, 1266679808   # 0x08a0
        C_FMUL           R1, R3   # 0x08a6
        MOVI48           R13, 2147483647   # 0x08a8
        AND              R2, R6, R13, R0   # 0x08ae
        ST_LOCAL         R2, 64   # 0x08b2
        MOVI48           R0, 8388608   # 0x08b6
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x08bc
        ST_PRED_LOCAL    1, 196   # 0x08c0
        MOVI48           R9, 8388608   # 0x08c4
        ST_LOCAL         R1, 112   # 0x08ca
        SEL              R1, 0, R1, R2, R0   # 0x08ce
        ST_LOCAL         R1, 44   # 0x08d2
        MOVI48           R0, 8388607   # 0x08d6
        C_AND            R0, R1   # 0x08dc
        MOVI48           R10, 8388607   # 0x08de
        C_OR             R0, R12   # 0x08e4
        RCP_F32          R1, R0, R0, R0   # 0x08e6
        FNEG_F0          R4, R0, R0, R0   # 0x08ea
        FFMA_F0          R2, R4, R1, R12   # 0x08ee
        FFMA_ACC_F0      R1, R1, R2   # 0x08f2
        FFMA_F0          R2, R4, R1, R12   # 0x08f4
        FFMA_ACC_F0      R1, R1, R2   # 0x08f8
        FFMA_F0          R2, R4, R1, R12   # 0x08fa
        FFMA_ACC_F0      R1, R2, R1   # 0x08fe
        ADDI             R2, R1, -1   # 0x0900
        FSUB             R6, R1, R2, R0   # 0x0904
        MOVI48           R7, 1056964608   # 0x0908
        C_FMUL           R6, R7   # 0x090e
        MOVI48           R5, 1056964608   # 0x0910
        FFMA_F0          R7, R4, R1, R12   # 0x0916
        FFMA_F0          R0, R0, R6, R7   # 0x091a
        ANDI             R6, R1, 1   # 0x091e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0922
        SEL              R6, 0, R2, R1, R0   # 0x0926
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x092a
        SEL              R6, 1, R6, R1, R0   # 0x092e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0932
        MOV_P            R6, 1, R2, R0, R0   # 0x0936
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x093a
        SEL              R6, 1, R6, R1, R0   # 0x093e
        ADDI             R0, R1, 1   # 0x0942
        FSUB             R1, R0, R1, R0   # 0x0946
        SEL              R2, 0, R0, R6, R0   # 0x094a
        C_FMUL           R1, R5   # 0x094e
        FFMA_F0          R1, R4, R1, R7   # 0x0950
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0954
        MOVI48           R11, 1065353216   # 0x0958
        SEL              R12, 0, R2, R6, R0   # 0x095e
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x0962
        MOV_P            R12, 0, R0, R0, R0   # 0x0966
        LD_LOCAL         R0, 28   # 0x096a
        ST_LOCAL         R0, 28   # 0x096e
        FABS_F0          R1, R0, R0, R0   # 0x0972
        C_FMUL           R1, R3   # 0x0976
        AND              R2, R0, R13, R0   # 0x0978
        ST_LOCAL         R2, 68   # 0x097c
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x0980
        ST_PRED_LOCAL    1, 192   # 0x0984
        ST_LOCAL         R1, 116   # 0x0988
        SEL              R0, 0, R1, R2, R0   # 0x098c
        ST_LOCAL         R0, 40   # 0x0990
        C_AND            R0, R10   # 0x0994
        C_OR             R0, R11   # 0x0996
        RCP_F32          R2, R0, R0, R0   # 0x0998
        FNEG_F0          R1, R0, R0, R0   # 0x099c
        ST_LOCAL         R1, 36   # 0x09a0
        FFMA_F0          R8, R1, R2, R11   # 0x09a4
        FFMA_ACC_F0      R2, R2, R8   # 0x09a8
        FFMA_F0          R8, R1, R2, R11   # 0x09aa
        FFMA_ACC_F0      R2, R2, R8   # 0x09ae
        FFMA_F0          R8, R1, R2, R11   # 0x09b0
        FFMA_F0          R10, R8, R2, R2   # 0x09b4
        ADDI             R2, R10, -1   # 0x09b8
        FSUB             R8, R10, R2, R0   # 0x09bc
        C_FMUL           R8, R5   # 0x09c0
        FFMA_ACC_F0      R11, R1, R10   # 0x09c2
        FFMA_F0          R0, R0, R8, R11   # 0x09c4
        ANDI             R8, R10, 1   # 0x09c8
        SETP_NE_NPI      P1, R0, R8, 0   # 0x09cc
        SEL              R8, 1, R2, R10, R0   # 0x09d0
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x09d4
        MOVI             R9, 0   # 0x09d8
        SEL              R14, 0, R8, R10, R0   # 0x09dc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x09e0
        MOV_P            R14, 0, R2, R0, R0   # 0x09e4
        LD_LOCAL         R0, 24   # 0x09e8
        ST_LOCAL         R0, 24   # 0x09ec
        FABS_F0          R1, R0, R0, R0   # 0x09f0
        C_FMUL           R1, R3   # 0x09f4
        AND              R2, R0, R13, R0   # 0x09f6
        ST_LOCAL         R2, 56   # 0x09fa
        MOVI48           R0, 8388608   # 0x09fe
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x0a04
        ST_PRED_LOCAL    1, 200   # 0x0a08
        ST_LOCAL         R1, 108   # 0x0a0c
        SEL              R0, 0, R1, R2, R0   # 0x0a10
        ST_LOCAL         R0, 48   # 0x0a14
        MOVI48           R1, 8388607   # 0x0a18
        C_AND            R0, R1   # 0x0a1e
        MOVI48           R1, 1065353216   # 0x0a20
        OR               R13, R0, R1, R0   # 0x0a26
        RCP_F32          R0, R13, R0, R0   # 0x0a2a
        FNEG_F0          R8, R13, R0, R0   # 0x0a2e
        FFMA_F0          R2, R8, R0, R1   # 0x0a32
        FFMA_ACC_F0      R0, R0, R2   # 0x0a36
        FFMA_F0          R2, R8, R0, R1   # 0x0a38
        FFMA_ACC_F0      R0, R0, R2   # 0x0a3c
        FFMA_F0          R2, R8, R0, R1   # 0x0a3e
        FFMA_F0          R2, R2, R0, R0   # 0x0a42
        ADDI             R0, R2, -1   # 0x0a46
        FSUB             R3, R2, R0, R0   # 0x0a4a
        C_FMUL           R3, R5   # 0x0a4e
        FFMA_ACC_F0      R1, R8, R2   # 0x0a50
        FFMA_F0          R3, R13, R3, R1   # 0x0a52
        ANDI             R13, R2, 1   # 0x0a56
        SETP_NE_NPI      P0, R0, R13, 0   # 0x0a5a
        SEL              R13, 0, R0, R2, R0   # 0x0a5e
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x0a62
        SEL              R5, 2, R13, R2, R0   # 0x0a66
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x0a6a
        MOV_P            R5, 2, R0, R0, R0   # 0x0a6e
        SETP_LT_F_NP     P2, R0, R9, R7   # 0x0a72
        MOV_P            R6, 2, R12, R0, R0   # 0x0a76
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x0a7a
        SEL              R7, 2, R14, R10, R0   # 0x0a7e
        ADDI             R0, R10, 1   # 0x0a82
        FSUB             R3, R0, R10, R0   # 0x0a86
        SEL              R10, 1, R0, R7, R0   # 0x0a8a
        MOVI48           R13, 1056964608   # 0x0a8e
        C_FMUL           R3, R13   # 0x0a94
        LD_LOCAL         R12, 36   # 0x0a96
        FFMA_F0          R3, R12, R3, R11   # 0x0a9a
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x0a9e
        SEL              R10, 1, R10, R7, R0   # 0x0aa2
        SETP_LT_F_NP     P1, R0, R9, R3   # 0x0aa6
        MOV_P            R10, 1, R0, R0, R0   # 0x0aaa
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x0aae
        SEL              R14, 1, R5, R2, R0   # 0x0ab2
        ADDI             R0, R2, 1   # 0x0ab6
        FSUB             R2, R0, R2, R0   # 0x0aba
        C_FMUL           R2, R13   # 0x0abe
        SEL              R3, 0, R0, R14, R0   # 0x0ac0
        FFMA_F0          R2, R8, R2, R1   # 0x0ac4
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x0ac8
        SEL              R3, 0, R3, R14, R0   # 0x0acc
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x0ad0
        MOV_P            R3, 0, R0, R0, R0   # 0x0ad4
        SETP_LT_F_NP     P0, R0, R9, R1   # 0x0ad8
        MOV_P            R14, 0, R3, R0, R0   # 0x0adc
        SETP_LT_F_NP     P0, R0, R9, R11   # 0x0ae0
        MOV_P            R7, 0, R10, R0, R0   # 0x0ae4
        LD_LOCAL         R0, 44   # 0x0ae8
        SHRI             R0, R0, 23   # 0x0aec
        MOVI             R12, 0   # 0x0af0
        MOVI             R11, 24   # 0x0af4
        LD_PRED_LOCAL    1, 196   # 0x0af8
        SEL              R1, 0, R11, R12, R0   # 0x0afc
        SUB              R0, R1, R0, R0   # 0x0b00
        SHRI             R1, R6, 23   # 0x0b04
        ADD              R5, R1, R0, R0   # 0x0b08
        MOVI48           R0, 4294967170   # 0x0b0c
        C_SUB            R0, R5   # 0x0b12
        SETP_LT_NP       P0, R0, R11, R0   # 0x0b14
        ST_PRED_LOCAL    1, 196   # 0x0b18
        MOV_P            R0, 0, R11, R0, R0   # 0x0b1c
        MOVI             R10, 1   # 0x0b20
        SHL              R1, R10, R0, R0   # 0x0b24
        ADDI             R1, R1, -1   # 0x0b28
        MOVI48           R2, 1065353216   # 0x0b2c
        FFMA_ACC_F0      R2, R4, R6   # 0x0b32
        MOVI48           R13, 8388607   # 0x0b34
        AND              R3, R6, R13, R0   # 0x0b3a
        MOVI48           R4, 8388608   # 0x0b3e
        C_OR             R4, R3   # 0x0b44
        C_AND            R1, R4   # 0x0b46
        C_SHR            R4, R0   # 0x0b48
        ADDI             R0, R0, -1   # 0x0b4a
        SHL              R0, R10, R0, R0   # 0x0b4e
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0b52
        ST_PRED_LOCAL    1, 204   # 0x0b56
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0b5a
        SHLI             R0, R5, 23   # 0x0b5e
        C_OR             R0, R3   # 0x0b62
        ANDI             R1, R4, 1   # 0x0b64
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0b68
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0b6c
        PAND             P0, 2, 0   # 0x0b70
        SETP_LT_F_NP     P2, R0, R9, R2   # 0x0b72
        POR              P0, 2, 0   # 0x0b76
        PAND             P0, 1, 0   # 0x0b78
        LD_PRED_LOCAL    2, 200   # 0x0b7a
        POR              P0, 1, 0   # 0x0b7e
        ADDI_P           R4, 0, R4, 1   # 0x0b80
        LD_PRED_LOCAL    1, 196   # 0x0b84
        MOV_P            R4, 0, R12, R0, R0   # 0x0b88
        MOVI48           R2, 1065353216   # 0x0b8c
        C_ADD            R0, R2   # 0x0b92
        MOVI48           R1, 4294967169   # 0x0b94
        SETP_LT_NP       P0, R0, R1, R5   # 0x0b9a
        MOV_P            R4, 0, R0, R0, R0   # 0x0b9e
        LD_LOCAL         R0, 48   # 0x0ba2
        SHRI             R0, R0, 23   # 0x0ba6
        LD_PRED_LOCAL    1, 200   # 0x0baa
        SEL              R1, 0, R11, R12, R0   # 0x0bae
        SUB              R0, R1, R0, R0   # 0x0bb2
        SHRI             R1, R14, 23   # 0x0bb6
        ADD              R9, R1, R0, R0   # 0x0bba
        MOVI48           R0, 4294967170   # 0x0bbe
        C_SUB            R0, R9   # 0x0bc4
        SETP_LT_NP       P0, R0, R11, R0   # 0x0bc6
        ST_PRED_LOCAL    1, 196   # 0x0bca
        MOV_P            R0, 0, R11, R0, R0   # 0x0bce
        SHL              R1, R10, R0, R0   # 0x0bd2
        ADDI             R1, R1, -1   # 0x0bd6
        FFMA_ACC_F0      R2, R8, R14   # 0x0bda
        AND              R3, R14, R13, R0   # 0x0bdc
        MOVI             R14, 0   # 0x0be0
        MOVI48           R6, 8388608   # 0x0be4
        C_OR             R6, R3   # 0x0bea
        C_AND            R1, R6   # 0x0bec
        C_SHR            R6, R0   # 0x0bee
        ADDI             R0, R0, -1   # 0x0bf0
        SHL              R0, R10, R0, R0   # 0x0bf4
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0bf8
        ST_PRED_LOCAL    1, 200   # 0x0bfc
        SETP_EQ_NP       P2, R0, R1, R0   # 0x0c00
        SHLI             R0, R9, 23   # 0x0c04
        C_OR             R0, R3   # 0x0c08
        ANDI             R1, R6, 1   # 0x0c0a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0c0e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0c12
        PAND             P0, 1, 0   # 0x0c16
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x0c18
        POR              P0, 1, 0   # 0x0c1c
        PAND             P0, 2, 0   # 0x0c1e
        LD_PRED_LOCAL    2, 196   # 0x0c20
        POR              P0, 1, 0   # 0x0c24
        ADDI_P           R6, 0, R6, 1   # 0x0c26
        LD_PRED_LOCAL    1, 196   # 0x0c2a
        MOV_P            R6, 0, R12, R0, R0   # 0x0c2e
        MOVI48           R3, 1065353216   # 0x0c32
        C_ADD            R0, R3   # 0x0c38
        MOVI48           R1, 4294967169   # 0x0c3a
        SETP_LT_NP       P0, R0, R1, R9   # 0x0c40
        MOV_P            R6, 0, R0, R0, R0   # 0x0c44
        LD_LOCAL         R0, 40   # 0x0c48
        SHRI             R0, R0, 23   # 0x0c4c
        LD_PRED_LOCAL    1, 192   # 0x0c50
        SEL              R1, 0, R11, R12, R0   # 0x0c54
        SUB              R0, R1, R0, R0   # 0x0c58
        SHRI             R1, R7, 23   # 0x0c5c
        ADD              R2, R1, R0, R0   # 0x0c60
        MOVI48           R0, 4294967170   # 0x0c64
        C_SUB            R0, R2   # 0x0c6a
        SETP_LT_NP       P0, R0, R11, R0   # 0x0c6c
        ST_PRED_LOCAL    1, 192   # 0x0c70
        MOV_P            R0, 0, R11, R0, R0   # 0x0c74
        LD_LOCAL         R1, 36   # 0x0c78
        FFMA_F0          R1, R1, R7, R3   # 0x0c7c
        MOVI48           R11, 1065353216   # 0x0c80
        AND              R3, R7, R13, R0   # 0x0c86
        ADDI             R7, R0, -1   # 0x0c8a
        SHL              R7, R10, R7, R0   # 0x0c8e
        SHL              R8, R10, R0, R0   # 0x0c92
        MOVI48           R10, 8388608   # 0x0c96
        C_OR             R10, R3   # 0x0c9c
        SHR              R0, R10, R0, R0   # 0x0c9e
        ADDI             R8, R8, -1   # 0x0ca2
        C_AND            R8, R10   # 0x0ca6
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x0ca8
        ST_PRED_LOCAL    1, 196   # 0x0cac
        SETP_EQ_NP       P0, R0, R8, R7   # 0x0cb0
        ST_PRED_LOCAL    1, 200   # 0x0cb4
        SHLI             R7, R2, 23   # 0x0cb8
        C_OR             R3, R7   # 0x0cbc
        ANDI             R7, R0, 1   # 0x0cbe
        SETP_NE_NPI      P0, R0, R7, 0   # 0x0cc2
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x0cc6
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x0cca
        PAND             P0, 2, 0   # 0x0cce
        POR              P0, 1, 0   # 0x0cd0
        LD_PRED_LOCAL    2, 196   # 0x0cd2
        PAND             P0, 1, 0   # 0x0cd6
        ADD              R1, R3, R11, R0   # 0x0cd8
        LD_PRED_LOCAL    2, 192   # 0x0cdc
        POR              P0, 1, 0   # 0x0ce0
        ADDI_P           R0, 0, R0, 1   # 0x0ce2
        LD_PRED_LOCAL    1, 192   # 0x0ce6
        MOV_P            R0, 0, R12, R0, R0   # 0x0cea
        MOVI48           R3, 4294967169   # 0x0cee
        SETP_LT_NP       P0, R0, R3, R2   # 0x0cf4
        MOV_P            R0, 0, R1, R0, R0   # 0x0cf8
        MOVI             R3, 127   # 0x0cfc
        SETP_LT_NP       P0, R0, R3, R5   # 0x0d00
        SETP_LT_NP       P1, R0, R3, R9   # 0x0d04
        SETP_LT_NP       P2, R0, R3, R2   # 0x0d08
        MOVI48           R2, 2139095040   # 0x0d0c
        MOV_P            R0, 2, R2, R0, R0   # 0x0d12
        MOV_P            R6, 1, R2, R0, R0   # 0x0d16
        LD_LOCAL         R7, 56   # 0x0d1a
        SETP_EQ_NP       P1, R0, R7, R2   # 0x0d1e
        MOV_P            R6, 1, R12, R0, R0   # 0x0d22
        LD_LOCAL         R5, 68   # 0x0d26
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0d2a
        MOV_P            R0, 1, R12, R0, R0   # 0x0d2e
        MOV_P            R4, 0, R2, R0, R0   # 0x0d32
        LD_LOCAL         R3, 64   # 0x0d36
        SETP_EQ_NP       P0, R0, R3, R2   # 0x0d3a
        MOV_P            R4, 0, R12, R0, R0   # 0x0d3e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0d42
        MOV_P            R4, 0, R2, R0, R0   # 0x0d46
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0d4a
        MOV_P            R0, 0, R2, R0, R0   # 0x0d4e
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0d52
        MOV_P            R6, 0, R2, R0, R0   # 0x0d56
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0d5a
        SETP_LT_U_NP     P1, R0, R2, R3   # 0x0d5e
        C_MOV            R1, R7   # 0x0d62
        SETP_LT_U_NP     P2, R0, R2, R1   # 0x0d64
        MOVI48           R3, 2147483648   # 0x0d68
        LD_LOCAL         R1, 32   # 0x0d6e
        C_AND            R1, R3   # 0x0d72
        LD_LOCAL         R2, 28   # 0x0d74
        C_AND            R2, R3   # 0x0d78
        LD_LOCAL         R5, 24   # 0x0d7a
        C_AND            R3, R5   # 0x0d7e
        C_OR             R3, R6   # 0x0d80
        MOVI48           R5, 2147483647   # 0x0d82
        MOV_P            R3, 2, R5, R0, R0   # 0x0d88
        ST_LOCAL         R3, 44   # 0x0d8c
        C_OR             R0, R2   # 0x0d90
        C_OR             R1, R4   # 0x0d92
        MOV_P            R1, 1, R5, R0, R0   # 0x0d94
        MOVI48           R2, 2147483647   # 0x0d98
        MOV_P            R0, 0, R2, R0, R0   # 0x0d9e
        ST_LOCAL         R0, 48   # 0x0da2
        MOVI48           R0, 4294967295   # 0x0da6
        ST_LOCAL         R0, 40   # 0x0dac
        MOVI48           R0, 1900671690   # 0x0db0
        ST_LOCAL         R0, 36   # 0x0db6
        MOVI48           R4, 1900671690   # 0x0dba
        MOVI             R9, 0   # 0x0dc0
        MOVI             R5, 2   # 0x0dc4
L0dc8:  LD_GLOBAL        R2, R5, 28   # 0x0dc8
        MULI             R13, R12, 24   # 0x0dcc
        ADDI             R0, R13, 2816   # 0x0dd0
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x0dd4
        LD_LOCAL         R3, 20   # 0x0dd8
        FSUB             R6, R0, R3, R0   # 0x0ddc
        ADDI             R0, R13, 2828   # 0x0de0
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x0de4
        FSUB             R0, R0, R3, R0   # 0x0de8
        LD_LOCAL         R3, 48   # 0x0dec
        C_FMUL           R0, R3   # 0x0df0
        C_FMUL           R6, R3   # 0x0df2
        SETP_LT_F_NP     P0, R0, R6, R0   # 0x0df4
        ST_PRED_LOCAL    1, 192   # 0x0df8
        SEL              R3, 0, R0, R6, R0   # 0x0dfc
        SETP_LT_F_NP     P1, R0, R3, R4   # 0x0e00
        SEL              R8, 1, R3, R4, R0   # 0x0e04
        ADDI             R3, R13, 2820   # 0x0e08
        LD_GLOBAL_IDX    R3, R2, R3, 0, 0   # 0x0e0c
        LD_LOCAL         R7, 16   # 0x0e10
        FSUB             R3, R3, R7, R0   # 0x0e14
        ADDI             R10, R13, 2832   # 0x0e18
        LD_GLOBAL_IDX    R10, R2, R10, 0, 0   # 0x0e1c
        FSUB             R10, R10, R7, R0   # 0x0e20
        C_FMUL           R10, R1   # 0x0e24
        C_FMUL           R3, R1   # 0x0e26
        SETP_LT_F_NP     P1, R0, R3, R10   # 0x0e28
        SEL              R11, 1, R10, R3, R0   # 0x0e2c
        SETP_LT_F_NP     P2, R0, R11, R8   # 0x0e30
        MOV_P            R8, 2, R11, R0, R0   # 0x0e34
        ADDI             R7, R13, 2836   # 0x0e38
        LD_GLOBAL_IDX    R7, R2, R7, 0, 0   # 0x0e3c
        ADDI             R11, R13, 2824   # 0x0e40
        LD_GLOBAL_IDX    R2, R2, R11, 0, 0   # 0x0e44
        LD_LOCAL         R11, 12   # 0x0e48
        FSUB             R2, R2, R11, R0   # 0x0e4c
        FSUB             R7, R7, R11, R0   # 0x0e50
        LD_LOCAL         R11, 44   # 0x0e54
        C_FMUL           R7, R11   # 0x0e58
        C_FMUL           R2, R11   # 0x0e5a
        SETP_LT_F_NP     P2, R0, R2, R7   # 0x0e5c
        SEL              R11, 2, R7, R2, R0   # 0x0e60
        SETP_LT_F_NP     P0, R0, R11, R8   # 0x0e64
        MOV_P            R8, 0, R11, R0, R0   # 0x0e68
        MOV_P            R10, 1, R3, R0, R0   # 0x0e6c
        LD_PRED_LOCAL    1, 192   # 0x0e70
        MOV_P            R0, 0, R6, R0, R0   # 0x0e74
        C_FMAX           R0, R14   # 0x0e78
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x0e7a
        MOV_P            R0, 0, R10, R0, R0   # 0x0e7e
        MOV_P            R7, 2, R2, R0, R0   # 0x0e82
        SETP_LT_F_NP     P0, R0, R0, R7   # 0x0e86
        MOV_P            R0, 0, R7, R0, R0   # 0x0e8a
        SETP_LE_F_NP     P0, R0, R0, R8   # 0x0e8e
        LD_LOCAL         R0, 60   # 0x0e92
        C_ADDI           R0, 1   # 0x0e96
        ST_LOCAL         R0, 60   # 0x0e98
        BRA_PRED         4, L1172   # 0x0e9c
        MOVI             R0, 32   # 0x0ea0
        SUB              R2, R0, R12, R0   # 0x0ea4
        MOVI48           R6, 321332815   # 0x0ea8
        SHL              R0, R6, R2, R0   # 0x0eae
        MOVI48           R7, 642665631   # 0x0eb2
        SHR              R3, R7, R12, R0   # 0x0eb8
        C_OR             R0, R3   # 0x0ebc
        ADDI             R8, R12, -32   # 0x0ebe
        SHR              R3, R6, R8, R0   # 0x0ec2
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0ec6
        MOV_P            R3, 0, R0, R0, R0   # 0x0eca
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0ece
        MOV_P            R3, 0, R7, R0, R0   # 0x0ed2
        LD_GLOBAL        R0, R5, 28   # 0x0ed6
        SHLI             R10, R12, 3   # 0x0eda
        ADDI48           R6, R10, 4328   # 0x0ede
        LD_GLOBAL_IDX    R6, R0, R6, 0, 0   # 0x0ee4
        ANDI             R0, R3, 1   # 0x0ee8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0eec
        BRA_PRED         0, L10a4   # 0x0ef0
        MOVI48           R7, 1826150832   # 0x0ef4
        SHL              R2, R7, R2, R0   # 0x0efa
        MOVI48           R11, 3652301664   # 0x0efe
        SHR              R3, R11, R12, R0   # 0x0f04
        C_OR             R2, R3   # 0x0f08
        SHR              R3, R7, R8, R0   # 0x0f0a
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0f0e
        MOV_P            R3, 0, R2, R0, R0   # 0x0f12
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0f16
        MOV_P            R3, 0, R11, R0, R0   # 0x0f1a
        LD_GLOBAL        R2, R5, 28   # 0x0f1e
        ADDI48           R7, R10, 4332   # 0x0f22
        LD_GLOBAL_IDX    R2, R2, R7, 0, 0   # 0x0f28
        C_ANDI           R3, 1   # 0x0f2c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f2e
        BRA_PRED         4, L116a   # 0x0f32
        ADD              R8, R2, R6, R0   # 0x0f36
L0f3a:  MULI             R2, R6, 40   # 0x0f3a
        LD_GLOBAL        R3, R5, 28   # 0x0f3e
        LD_GLOBAL_IDX    R7, R3, R2, 0, 4   # 0x0f42
        LD_LOCAL         R10, 16   # 0x0f46
        FSUB             R7, R10, R7, R0   # 0x0f4a
        LD_GLOBAL_IDX    R10, R3, R2, 0, 0   # 0x0f4e
        LD_LOCAL         R11, 20   # 0x0f52
        FSUB             R11, R11, R10, R0   # 0x0f56
        LD_LOCAL         R10, 28   # 0x0f5a
        FMUL             R10, R10, R11, R0   # 0x0f5e
        LD_LOCAL         R13, 32   # 0x0f62
        FFMA_ACC_F0      R10, R7, R13   # 0x0f66
        LD_GLOBAL_IDX    R13, R3, R2, 0, 8   # 0x0f68
        LD_LOCAL         R14, 12   # 0x0f6c
        FSUB             R13, R14, R13, R0   # 0x0f70
        LD_LOCAL         R14, 24   # 0x0f74
        FFMA_ACC_F0      R10, R13, R14   # 0x0f78
        C_FMUL           R11, R11   # 0x0f7a
        FFMA_F0          R7, R7, R7, R11   # 0x0f7c
        FFMA_ACC_F0      R7, R13, R13   # 0x0f80
        LD_GLOBAL_IDX    R2, R3, R2, 0, 12   # 0x0f82
        FNEG_F0          R3, R2, R0, R0   # 0x0f86
        FFMA_F0          R2, R2, R3, R7   # 0x0f8a
        FNEG_F0          R2, R2, R0, R0   # 0x0f8e
        FFMA_ACC_F0      R2, R10, R10   # 0x0f92
        MOVI             R7, 0   # 0x0f94
        SETP_LT_F_NP     P0, R0, R7, R2   # 0x0f98
        BRA_PRED         4, L1096   # 0x0f9c
        MOVI48           R3, 8388608   # 0x0fa0
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x0fa6
        MOVI             R3, 24   # 0x0faa
        SEL              R3, 0, R3, R7, R0   # 0x0fae
        MOVI48           R5, 1266679808   # 0x0fb2
        FMUL             R7, R2, R5, R0   # 0x0fb8
        SEL              R7, 0, R7, R2, R0   # 0x0fbc
        MOVI48           R5, 8388607   # 0x0fc0
        AND              R11, R7, R5, R0   # 0x0fc6
        SHRI             R7, R7, 23   # 0x0fca
        SUB              R3, R7, R3, R0   # 0x0fce
        ADDI             R3, R3, -127   # 0x0fd2
        ANDI             R7, R3, 1   # 0x0fd6
        SHLI             R7, R7, 23   # 0x0fda
        C_OR             R7, R11   # 0x0fde
        MOVI48           R5, 1065353216   # 0x0fe0
        C_ADD            R7, R5   # 0x0fe6
        RSQRT_F32        R11, R7, R0, R0   # 0x0fe8
        FMUL             R13, R7, R11, R0   # 0x0fec
        MOVI48           R14, 1056964608   # 0x0ff0
        C_FMUL           R11, R14   # 0x0ff6
        FNEG_F0          R5, R13, R0, R0   # 0x0ff8
        FFMA_F0          R5, R5, R11, R14   # 0x0ffc
        FFMA_ACC_F0      R13, R13, R5   # 0x1000
        FNEG_F0          R14, R13, R0, R0   # 0x1002
        FFMA_ACC_F0      R7, R14, R13   # 0x1006
        FFMA_F0          R5, R11, R5, R11   # 0x1008
        FFMA_F0          R5, R7, R5, R13   # 0x100c
        ANDI             R3, R3, 1022   # 0x1010
        SHLI             R3, R3, 22   # 0x1014
        C_ADD            R3, R5   # 0x1018
        MOVI48           R13, 2139095040   # 0x101a
        SETP_EQ_NP       P0, R0, R2, R13   # 0x1020
        MOV_P            R3, 0, R2, R0, R0   # 0x1024
        MOVI48           R11, 2147483647   # 0x1028
        AND              R5, R2, R11, R0   # 0x102e
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1032
        MOV_P            R3, 0, R2, R0, R0   # 0x1036
        SETP_LT_NPI      P0, R0, R2, 0   # 0x103a
        SEL              R2, 0, R11, R3, R0   # 0x103e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1042
        MOV_P            R3, 0, R2, R0, R0   # 0x1046
        SETP_LT_U_NP     P0, R0, R13, R5   # 0x104a
        MOV_P            R3, 0, R11, R0, R0   # 0x104e
        FNEG_F0          R2, R10, R0, R0   # 0x1052
        FSUB             R5, R3, R10, R0   # 0x1056
        FSUB             R2, R2, R3, R0   # 0x105a
        MOVI48           R7, 953267991   # 0x105e
        SETP_LE_F_NP     P0, R0, R2, R7   # 0x1064
        MOV_P            R2, 0, R5, R0, R0   # 0x1068
        MOVI             R5, 2   # 0x106c
        SETP_LT_F_NP     P0, R0, R7, R2   # 0x1070
        SETP_LT_F_NP     P1, R0, R2, R4   # 0x1074
        PAND             P0, 0, 1   # 0x1078
        LD_LOCAL         R3, 40   # 0x107a
        MOV_P            R3, 0, R6, R0, R0   # 0x107e
        ST_LOCAL         R3, 40   # 0x1082
        MOV_P            R4, 0, R2, R0, R0   # 0x1086
        LD_LOCAL         R3, 36   # 0x108a
        MOV_P            R3, 0, R2, R0, R0   # 0x108e
        ST_LOCAL         R3, 36   # 0x1092
L1096:  C_ADDI           R6, 1   # 0x1096
        SETP_LT_NP       P0, R0, R6, R8   # 0x1098
        BRA_PRED         4, L1166   # 0x109c
        BRA              L0f3a   # 0x10a0
L10a4:  LD_GLOBAL        R10, R5, 28   # 0x10a4
        MULI             R2, R6, 24   # 0x10a8
        ADDI             R3, R2, 2832   # 0x10ac
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x10b0
        ADDI             R5, R2, 2820   # 0x10b4
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x10b8
        C_FADD           R5, R3   # 0x10bc
        ADDI             R8, R12, 1   # 0x10be
        MULI             R12, R8, 24   # 0x10c2
        ADDI             R3, R12, 2832   # 0x10c6
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x10ca
        ADDI             R7, R12, 2820   # 0x10ce
        LD_GLOBAL_IDX    R7, R10, R7, 0, 0   # 0x10d2
        C_FADD           R7, R3   # 0x10d6
        ADDI             R3, R12, 2828   # 0x10d8
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x10dc
        ADDI             R11, R12, 2816   # 0x10e0
        LD_GLOBAL_IDX    R11, R10, R11, 0, 0   # 0x10e4
        C_FADD           R11, R3   # 0x10e8
        ADDI             R3, R2, 2828   # 0x10ea
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x10ee
        ADDI             R13, R2, 2816   # 0x10f2
        LD_GLOBAL_IDX    R13, R10, R13, 0, 0   # 0x10f6
        C_FADD           R13, R3   # 0x10fa
        LD_LOCAL         R3, 28   # 0x10fc
        C_FMUL           R13, R3   # 0x1100
        C_FMUL           R11, R3   # 0x1102
        LD_LOCAL         R14, 32   # 0x1104
        FFMA_F0          R3, R14, R7, R11   # 0x1108
        FFMA_F0          R5, R14, R5, R13   # 0x110c
        ADDI             R7, R2, 2836   # 0x1110
        LD_GLOBAL_IDX    R7, R10, R7, 0, 0   # 0x1114
        ADDI             R2, R2, 2824   # 0x1118
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x111c
        C_FADD           R2, R7   # 0x1120
        LD_LOCAL         R11, 24   # 0x1122
        FFMA_F0          R2, R11, R2, R5   # 0x1126
        ADDI             R5, R12, 2836   # 0x112a
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x112e
        ADDI             R7, R12, 2824   # 0x1132
        LD_GLOBAL_IDX    R7, R10, R7, 0, 0   # 0x1136
        C_FADD           R7, R5   # 0x113a
        FFMA_F0          R10, R11, R7, R3   # 0x113c
        MOVI             R3, 23   # 0x1140
        SETP_LT_NP       P0, R0, R3, R9   # 0x1144
        SETP_LT_F_NP     P1, R0, R2, R10   # 0x1148
        SEL              R12, 1, R6, R8, R0   # 0x114c
        BRA_PRED         0, L1162   # 0x1150
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x1154
        MOV_P            R6, 0, R8, R0, R0   # 0x1158
        ST_GLOBAL_IDX    R6, R15, R9, 1, 0   # 0x115c
        C_ADDI           R9, 1   # 0x1160
L1162:  MOVI             R5, 2   # 0x1162
L1166:  MOVI             R14, 0   # 0x1166
L116a:  SETP_NE_NPI      P0, R0, R0, 0   # 0x116a
        BRA_PRED         0, L1182   # 0x116e
L1172:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x1172
        BRA_PRED         0, L1186   # 0x1176
        ADDI             R9, R9, -1   # 0x117a
        LD_GLOBAL_IDX    R12, R15, R9, 1, 0   # 0x117e
L1182:  BRA              L0dc8   # 0x1182
L1186:  LD_LOCAL         R0, 28   # 0x1186
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x118a
        BRA_PRED         4, L138c   # 0x118e
        MOVI48           R0, 3212836864   # 0x1192
        LD_LOCAL         R1, 20   # 0x1198
        FSUB             R4, R0, R1, R0   # 0x119c
        MOVI48           R0, 8388608   # 0x11a0
        LD_LOCAL         R12, 68   # 0x11a6
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x11aa
        ST_PRED_LOCAL    1, 192   # 0x11ae
        MOVI48           R8, 8388608   # 0x11b2
        LD_LOCAL         R0, 116   # 0x11b8
        SEL              R0, 0, R0, R12, R0   # 0x11bc
        MOVI48           R1, 8388607   # 0x11c0
        C_AND            R1, R0   # 0x11c6
        MOVI48           R10, 8388607   # 0x11c8
        MOVI48           R9, 1065353216   # 0x11ce
        OR               R2, R1, R9, R0   # 0x11d4
        RCP_F32          R1, R2, R0, R0   # 0x11d8
        FNEG_F0          R5, R2, R0, R0   # 0x11dc
        FFMA_F0          R3, R5, R1, R9   # 0x11e0
        FFMA_ACC_F0      R1, R1, R3   # 0x11e4
        FABS_F0          R3, R4, R0, R0   # 0x11e6
        MOVI48           R6, 1266679808   # 0x11ea
        C_FMUL           R3, R6   # 0x11f0
        FFMA_F0          R6, R5, R1, R9   # 0x11f2
        FFMA_F0          R7, R1, R6, R1   # 0x11f6
        MOVI48           R1, 2147483647   # 0x11fa
        C_AND            R1, R4   # 0x1200
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x1202
        SEL              R8, 1, R3, R1, R0   # 0x1206
        AND              R3, R8, R10, R0   # 0x120a
        OR               R6, R3, R9, R0   # 0x120e
        FMUL             R3, R6, R7, R0   # 0x1212
        FFMA_F0          R9, R5, R3, R6   # 0x1216
        FFMA_ACC_F0      R3, R9, R7   # 0x121a
        ADDI             R7, R3, -1   # 0x121c
        FSUB             R9, R3, R7, R0   # 0x1220
        MOVI48           R13, 1056964608   # 0x1224
        C_FMUL           R9, R13   # 0x122a
        FFMA_F0          R10, R5, R3, R6   # 0x122c
        FFMA_F0          R2, R2, R9, R10   # 0x1230
        ANDI             R9, R3, 1   # 0x1234
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1238
        SEL              R9, 2, R7, R3, R0   # 0x123c
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1240
        SEL              R9, 0, R9, R3, R0   # 0x1244
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1248
        MOV_P            R9, 0, R7, R0, R0   # 0x124c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1250
        SEL              R2, 0, R9, R3, R0   # 0x1254
        ADDI             R7, R3, 1   # 0x1258
        FSUB             R3, R7, R3, R0   # 0x125c
        C_FMUL           R3, R13   # 0x1260
        SEL              R9, 2, R7, R2, R0   # 0x1262
        FFMA_F0          R3, R5, R3, R10   # 0x1266
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x126a
        SEL              R9, 0, R9, R2, R0   # 0x126e
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x1272
        MOV_P            R9, 0, R7, R0, R0   # 0x1276
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x127a
        MOV_P            R2, 0, R9, R0, R0   # 0x127e
        SHRI             R3, R0, 23   # 0x1282
        MOVI             R0, 0   # 0x1286
        MOVI             R9, 24   # 0x128a
        LD_PRED_LOCAL    1, 192   # 0x128e
        SEL              R7, 0, R9, R0, R0   # 0x1292
        SUB              R3, R7, R3, R0   # 0x1296
        SHRI             R7, R8, 23   # 0x129a
        SEL              R8, 1, R9, R0, R0   # 0x129e
        C_SUB            R7, R8   # 0x12a2
        C_ADD            R3, R7   # 0x12a4
        SHRI             R7, R2, 23   # 0x12a6
        C_ADD            R3, R7   # 0x12aa
        MOVI             R10, 1   # 0x12ac
        SUB              R7, R10, R3, R0   # 0x12b0
        SETP_LT_NP       P0, R0, R9, R7   # 0x12b4
        ST_PRED_LOCAL    1, 192   # 0x12b8
        MOV_P            R7, 0, R9, R0, R0   # 0x12bc
        FFMA_F0          R5, R5, R2, R6   # 0x12c0
        MOVI48           R6, 8388607   # 0x12c4
        C_AND            R6, R2   # 0x12ca
        ADDI             R2, R7, -1   # 0x12cc
        SHL              R2, R10, R2, R0   # 0x12d0
        SHL              R8, R10, R7, R0   # 0x12d4
        ADDI             R8, R8, -1   # 0x12d8
        MOVI48           R9, 8388608   # 0x12dc
        C_OR             R9, R6   # 0x12e2
        C_AND            R8, R9   # 0x12e4
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x12e6
        ST_PRED_LOCAL    1, 196   # 0x12ea
        SETP_EQ_NP       P0, R0, R8, R2   # 0x12ee
        ST_PRED_LOCAL    1, 200   # 0x12f2
        SHR              R2, R9, R7, R0   # 0x12f6
        ANDI             R7, R2, 1   # 0x12fa
        SETP_NE_NPI      P0, R0, R7, 0   # 0x12fe
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x1302
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1306
        PAND             P0, 2, 0   # 0x130a
        POR              P0, 1, 0   # 0x130c
        LD_PRED_LOCAL    2, 196   # 0x130e
        PAND             P0, 1, 0   # 0x1312
        ADDI             R3, R3, -127   # 0x1314
        SHLI             R5, R3, 23   # 0x1318
        C_OR             R5, R6   # 0x131c
        LD_PRED_LOCAL    2, 192   # 0x131e
        POR              P0, 1, 0   # 0x1322
        MOVI48           R6, 1065353216   # 0x1324
        C_ADD            R5, R6   # 0x132a
        ADDI_P           R2, 0, R2, 1   # 0x132c
        LD_PRED_LOCAL    1, 192   # 0x1330
        MOV_P            R2, 0, R0, R0, R0   # 0x1334
        MOVI48           R6, 4294967169   # 0x1338
        SETP_LT_NP       P0, R0, R6, R3   # 0x133e
        MOV_P            R2, 0, R5, R0, R0   # 0x1342
        LD_LOCAL         R5, 28   # 0x1346
        C_XOR            R4, R5   # 0x134a
        MOVI48           R5, 2147483648   # 0x134c
        C_AND            R4, R5   # 0x1352
        MOVI             R5, 127   # 0x1354
        SETP_LT_NP       P0, R0, R5, R3   # 0x1358
        MOVI48           R5, 2139095040   # 0x135c
        MOV_P            R2, 0, R5, R0, R0   # 0x1362
        SETP_EQ_NP       P0, R0, R12, R5   # 0x1366
        MOV_P            R2, 0, R0, R0, R0   # 0x136a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x136e
        MOV_P            R2, 1, R0, R0, R0   # 0x1372
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x1376
        MOV_P            R2, 1, R5, R0, R0   # 0x137a
        SETP_EQ_NP       P1, R0, R1, R5   # 0x137e
        MOV_P            R2, 1, R5, R0, R0   # 0x1382
        C_OR             R4, R2   # 0x1386
        BRA              L157e   # 0x1388
L138c:  MOVI48           R0, 8388608   # 0x138c
        LD_LOCAL         R12, 68   # 0x1392
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x1396
        ST_PRED_LOCAL    1, 192   # 0x139a
        MOVI48           R8, 8388608   # 0x139e
        LD_LOCAL         R0, 116   # 0x13a4
        SEL              R0, 0, R0, R12, R0   # 0x13a8
        MOVI48           R1, 8388607   # 0x13ac
        C_AND            R1, R0   # 0x13b2
        MOVI48           R10, 8388607   # 0x13b4
        MOVI48           R9, 1065353216   # 0x13ba
        OR               R2, R1, R9, R0   # 0x13c0
        RCP_F32          R1, R2, R0, R0   # 0x13c4
        FNEG_F0          R5, R2, R0, R0   # 0x13c8
        FFMA_F0          R3, R5, R1, R9   # 0x13cc
        FFMA_ACC_F0      R1, R1, R3   # 0x13d0
        LD_LOCAL         R3, 20   # 0x13d2
        FSUB             R13, R9, R3, R0   # 0x13d6
        FABS_F0          R3, R13, R0, R0   # 0x13da
        MOVI48           R4, 1266679808   # 0x13de
        C_FMUL           R3, R4   # 0x13e4
        FFMA_F0          R6, R5, R1, R9   # 0x13e6
        FFMA_F0          R7, R1, R6, R1   # 0x13ea
        MOVI48           R1, 2147483647   # 0x13ee
        C_AND            R1, R13   # 0x13f4
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x13f6
        SEL              R8, 1, R3, R1, R0   # 0x13fa
        AND              R3, R8, R10, R0   # 0x13fe
        OR               R6, R3, R9, R0   # 0x1402
        FMUL             R3, R6, R7, R0   # 0x1406
        FFMA_F0          R9, R5, R3, R6   # 0x140a
        FFMA_ACC_F0      R3, R9, R7   # 0x140e
        ADDI             R7, R3, -1   # 0x1410
        FSUB             R9, R3, R7, R0   # 0x1414
        MOVI48           R4, 1056964608   # 0x1418
        C_FMUL           R9, R4   # 0x141e
        FFMA_F0          R10, R5, R3, R6   # 0x1420
        FFMA_F0          R2, R2, R9, R10   # 0x1424
        ANDI             R9, R3, 1   # 0x1428
        SETP_NE_NPI      P2, R0, R9, 0   # 0x142c
        SEL              R9, 2, R7, R3, R0   # 0x1430
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1434
        SEL              R9, 0, R9, R3, R0   # 0x1438
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x143c
        MOV_P            R9, 0, R7, R0, R0   # 0x1440
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1444
        SEL              R2, 0, R9, R3, R0   # 0x1448
        ADDI             R7, R3, 1   # 0x144c
        FSUB             R3, R7, R3, R0   # 0x1450
        C_FMUL           R3, R4   # 0x1454
        SEL              R9, 2, R7, R2, R0   # 0x1456
        FFMA_F0          R3, R5, R3, R10   # 0x145a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x145e
        SEL              R9, 0, R9, R2, R0   # 0x1462
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x1466
        MOV_P            R9, 0, R7, R0, R0   # 0x146a
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x146e
        MOV_P            R2, 0, R9, R0, R0   # 0x1472
        SHRI             R0, R0, 23   # 0x1476
        MOVI             R4, 24   # 0x147a
        LD_PRED_LOCAL    1, 192   # 0x147e
        SEL              R3, 0, R4, R14, R0   # 0x1482
        SUB              R0, R3, R0, R0   # 0x1486
        SHRI             R3, R8, 23   # 0x148a
        SEL              R7, 1, R4, R14, R0   # 0x148e
        C_SUB            R3, R7   # 0x1492
        C_ADD            R0, R3   # 0x1494
        SHRI             R3, R2, 23   # 0x1496
        C_ADD            R3, R0   # 0x149a
        MOVI             R0, 1   # 0x149c
        SUB              R7, R0, R3, R0   # 0x14a0
        SETP_LT_NP       P0, R0, R4, R7   # 0x14a4
        ST_PRED_LOCAL    1, 192   # 0x14a8
        MOV_P            R7, 0, R4, R0, R0   # 0x14ac
        FFMA_F0          R5, R5, R2, R6   # 0x14b0
        MOVI48           R4, 8388607   # 0x14b4
        AND              R6, R2, R4, R0   # 0x14ba
        ADDI             R2, R7, -1   # 0x14be
        SHL              R2, R0, R2, R0   # 0x14c2
        SHL              R8, R0, R7, R0   # 0x14c6
        ADDI             R8, R8, -1   # 0x14ca
        MOVI48           R4, 8388608   # 0x14ce
        OR               R9, R6, R4, R0   # 0x14d4
        C_AND            R8, R9   # 0x14d8
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x14da
        ST_PRED_LOCAL    1, 196   # 0x14de
        SETP_EQ_NP       P0, R0, R8, R2   # 0x14e2
        ST_PRED_LOCAL    1, 200   # 0x14e6
        SHR              R2, R9, R7, R0   # 0x14ea
        ANDI             R7, R2, 1   # 0x14ee
        SETP_NE_NPI      P0, R0, R7, 0   # 0x14f2
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x14f6
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x14fa
        PAND             P0, 2, 0   # 0x14fe
        POR              P0, 1, 0   # 0x1500
        LD_PRED_LOCAL    2, 196   # 0x1502
        PAND             P0, 1, 0   # 0x1506
        ADDI             R3, R3, -127   # 0x1508
        SHLI             R5, R3, 23   # 0x150c
        C_OR             R5, R6   # 0x1510
        LD_PRED_LOCAL    2, 192   # 0x1512
        POR              P0, 1, 0   # 0x1516
        MOVI48           R4, 1065353216   # 0x1518
        C_ADD            R5, R4   # 0x151e
        ADDI_P           R2, 0, R2, 1   # 0x1520
        LD_PRED_LOCAL    1, 192   # 0x1524
        MOV_P            R2, 0, R14, R0, R0   # 0x1528
        MOVI48           R4, 4294967169   # 0x152c
        SETP_LT_NP       P0, R0, R4, R3   # 0x1532
        MOV_P            R2, 0, R5, R0, R0   # 0x1536
        MOVI             R4, 127   # 0x153a
        SETP_LT_NP       P0, R0, R4, R3   # 0x153e
        MOVI48           R5, 2139095040   # 0x1542
        MOV_P            R2, 0, R5, R0, R0   # 0x1548
        SETP_EQ_NP       P0, R0, R12, R5   # 0x154c
        MOV_P            R2, 0, R14, R0, R0   # 0x1550
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1554
        MOV_P            R2, 1, R14, R0, R0   # 0x1558
        LD_LOCAL         R3, 28   # 0x155c
        C_XOR            R3, R13   # 0x1560
        MOVI48           R4, 2147483648   # 0x1562
        C_AND            R3, R4   # 0x1568
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x156a
        MOV_P            R2, 1, R5, R0, R0   # 0x156e
        SETP_EQ_NP       P1, R0, R1, R5   # 0x1572
        MOV_P            R2, 1, R5, R0, R0   # 0x1576
        OR               R4, R2, R3, R0   # 0x157a
L157e:  MOVI48           R2, 2147483647   # 0x157e
        SEL              R2, 0, R2, R4, R0   # 0x1584
        MOV_P            R4, 1, R2, R0, R0   # 0x1588
        OR               R2, R1, R12, R0   # 0x158c
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x1590
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x1594
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1598
        MOVI48           R1, 2147483647   # 0x159c
        MOV_P            R4, 2, R1, R0, R0   # 0x15a2
        MOV_P            R4, 1, R1, R0, R0   # 0x15a6
        MOV_P            R4, 0, R1, R0, R0   # 0x15aa
        MOVI48           R2, 4294967295   # 0x15ae
        LD_LOCAL         R1, 36   # 0x15b4
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x15b8
        BRA_PRED         4, L15c6   # 0x15bc
        ST_LOCAL         R4, 36   # 0x15c0
        C_MOV            R2, R0   # 0x15c4
L15c6:  ST_LOCAL         R2, 44   # 0x15c6
        LD_LOCAL         R0, 32   # 0x15ca
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x15ce
        BRA_PRED         4, L180a   # 0x15d2
        MOVI48           R0, 3212836864   # 0x15d6
        LD_LOCAL         R1, 16   # 0x15dc
        FSUB             R12, R0, R1, R0   # 0x15e0
        MOVI48           R0, 8388608   # 0x15e4
        LD_LOCAL         R13, 64   # 0x15ea
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x15ee
        ST_PRED_LOCAL    1, 192   # 0x15f2
        MOVI48           R8, 8388608   # 0x15f6
        LD_LOCAL         R0, 112   # 0x15fc
        SEL              R5, 0, R0, R13, R0   # 0x1600
        MOVI48           R0, 8388607   # 0x1604
        AND              R1, R5, R0, R0   # 0x160a
        MOVI48           R10, 8388607   # 0x160e
        MOVI48           R9, 1065353216   # 0x1614
        OR               R2, R1, R9, R0   # 0x161a
        RCP_F32          R1, R2, R0, R0   # 0x161e
        FNEG_F0          R4, R2, R0, R0   # 0x1622
        FFMA_F0          R3, R4, R1, R9   # 0x1626
        FFMA_ACC_F0      R1, R1, R3   # 0x162a
        FABS_F0          R3, R12, R0, R0   # 0x162c
        MOVI48           R0, 1266679808   # 0x1630
        C_FMUL           R3, R0   # 0x1636
        FFMA_F0          R6, R4, R1, R9   # 0x1638
        FFMA_F0          R7, R1, R6, R1   # 0x163c
        MOVI48           R0, 2147483647   # 0x1640
        AND              R1, R12, R0, R0   # 0x1646
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x164a
        SEL              R8, 1, R3, R1, R0   # 0x164e
        AND              R3, R8, R10, R0   # 0x1652
        OR               R6, R3, R9, R0   # 0x1656
        FMUL             R3, R6, R7, R0   # 0x165a
        FFMA_F0          R9, R4, R3, R6   # 0x165e
        FFMA_ACC_F0      R3, R9, R7   # 0x1662
        ADDI             R7, R3, -1   # 0x1664
        FSUB             R9, R3, R7, R0   # 0x1668
        MOVI48           R0, 1056964608   # 0x166c
        C_FMUL           R9, R0   # 0x1672
        FFMA_F0          R10, R4, R3, R6   # 0x1674
        FFMA_F0          R2, R2, R9, R10   # 0x1678
        ANDI             R9, R3, 1   # 0x167c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1680
        SEL              R9, 2, R7, R3, R0   # 0x1684
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1688
        SEL              R9, 0, R9, R3, R0   # 0x168c
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1690
        MOV_P            R9, 0, R7, R0, R0   # 0x1694
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1698
        SEL              R2, 0, R9, R3, R0   # 0x169c
        ADDI             R7, R3, 1   # 0x16a0
        FSUB             R3, R7, R3, R0   # 0x16a4
        C_FMUL           R3, R0   # 0x16a8
        SEL              R9, 2, R7, R2, R0   # 0x16aa
        FFMA_F0          R3, R4, R3, R10   # 0x16ae
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x16b2
        SEL              R9, 0, R9, R2, R0   # 0x16b6
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x16ba
        MOV_P            R9, 0, R7, R0, R0   # 0x16be
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x16c2
        MOV_P            R2, 0, R9, R0, R0   # 0x16c6
        SHRI             R3, R5, 23   # 0x16ca
        MOVI             R0, 24   # 0x16ce
        LD_PRED_LOCAL    1, 192   # 0x16d2
        SEL              R5, 0, R0, R14, R0   # 0x16d6
        SUB              R3, R5, R3, R0   # 0x16da
        SHRI             R5, R8, 23   # 0x16de
        SEL              R7, 1, R0, R14, R0   # 0x16e2
        C_SUB            R5, R7   # 0x16e6
        C_ADD            R3, R5   # 0x16e8
        SHRI             R5, R2, 23   # 0x16ea
        C_ADD            R3, R5   # 0x16ee
        MOVI             R8, 1   # 0x16f0
        SUB              R5, R8, R3, R0   # 0x16f4
        SETP_LT_NP       P0, R0, R0, R5   # 0x16f8
        ST_PRED_LOCAL    1, 192   # 0x16fc
        MOV_P            R5, 0, R0, R0, R0   # 0x1700
        FFMA_F0          R4, R4, R2, R6   # 0x1704
        MOVI48           R0, 8388607   # 0x1708
        AND              R6, R2, R0, R0   # 0x170e
        ADDI             R2, R5, -1   # 0x1712
        SHL              R2, R8, R2, R0   # 0x1716
        SHL              R7, R8, R5, R0   # 0x171a
        ADDI             R7, R7, -1   # 0x171e
        MOVI48           R0, 8388608   # 0x1722
        OR               R8, R6, R0, R0   # 0x1728
        C_AND            R7, R8   # 0x172c
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x172e
        ST_PRED_LOCAL    1, 196   # 0x1732
        SETP_EQ_NP       P0, R0, R7, R2   # 0x1736
        ST_PRED_LOCAL    1, 200   # 0x173a
        SHR              R2, R8, R5, R0   # 0x173e
        ANDI             R5, R2, 1   # 0x1742
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1746
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x174a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x174e
        PAND             P0, 2, 0   # 0x1752
        POR              P0, 1, 0   # 0x1754
        LD_PRED_LOCAL    2, 196   # 0x1756
        PAND             P0, 1, 0   # 0x175a
        ADDI             R3, R3, -127   # 0x175c
        SHLI             R4, R3, 23   # 0x1760
        C_OR             R4, R6   # 0x1764
        LD_PRED_LOCAL    2, 192   # 0x1766
        POR              P0, 1, 0   # 0x176a
        MOVI48           R0, 1065353216   # 0x176c
        C_ADD            R4, R0   # 0x1772
        ADDI_P           R2, 0, R2, 1   # 0x1774
        LD_PRED_LOCAL    1, 192   # 0x1778
        MOV_P            R2, 0, R14, R0, R0   # 0x177c
        MOVI48           R0, 4294967169   # 0x1780
        SETP_LT_NP       P0, R0, R0, R3   # 0x1786
        MOV_P            R2, 0, R4, R0, R0   # 0x178a
        MOVI             R0, 127   # 0x178e
        SETP_LT_NP       P0, R0, R0, R3   # 0x1792
        MOVI48           R5, 2139095040   # 0x1796
        MOV_P            R2, 0, R5, R0, R0   # 0x179c
        SETP_EQ_NP       P0, R0, R13, R5   # 0x17a0
        MOV_P            R2, 0, R14, R0, R0   # 0x17a4
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x17a8
        MOV_P            R2, 1, R14, R0, R0   # 0x17ac
        LD_LOCAL         R0, 32   # 0x17b0
        C_XOR            R0, R12   # 0x17b4
        MOVI48           R3, 2147483648   # 0x17b6
        C_AND            R0, R3   # 0x17bc
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x17be
        MOV_P            R2, 1, R5, R0, R0   # 0x17c2
        SETP_EQ_NP       P1, R0, R1, R5   # 0x17c6
        MOV_P            R2, 1, R5, R0, R0   # 0x17ca
        OR               R4, R2, R0, R0   # 0x17ce
        MOVI48           R0, 2147483647   # 0x17d2
        SEL              R0, 0, R0, R4, R0   # 0x17d8
        MOV_P            R4, 1, R0, R0, R0   # 0x17dc
        OR               R0, R1, R13, R0   # 0x17e0
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x17e4
        SETP_LT_U_NP     P1, R0, R5, R13   # 0x17e8
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x17ec
        MOVI48           R0, 2147483647   # 0x17f0
        MOV_P            R4, 2, R0, R0, R0   # 0x17f6
        MOV_P            R4, 1, R0, R0, R0   # 0x17fa
        MOV_P            R4, 0, R0, R0, R0   # 0x17fe
        MOVI             R0, 2   # 0x1802
        BRA              L1a2c   # 0x1806
L180a:  MOVI48           R0, 8388608   # 0x180a
        LD_LOCAL         R12, 64   # 0x1810
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x1814
        ST_PRED_LOCAL    1, 192   # 0x1818
        MOVI48           R8, 8388608   # 0x181c
        LD_LOCAL         R0, 112   # 0x1822
        SEL              R5, 0, R0, R12, R0   # 0x1826
        MOVI48           R0, 8388607   # 0x182a
        C_AND            R0, R5   # 0x1830
        MOVI48           R10, 8388607   # 0x1832
        MOVI48           R9, 1065353216   # 0x1838
        OR               R2, R0, R9, R0   # 0x183e
        RCP_F32          R0, R2, R0, R0   # 0x1842
        FNEG_F0          R4, R2, R0, R0   # 0x1846
        FFMA_F0          R1, R4, R0, R9   # 0x184a
        FFMA_ACC_F0      R0, R0, R1   # 0x184e
        LD_LOCAL         R1, 16   # 0x1850
        FSUB             R1, R9, R1, R0   # 0x1854
        FABS_F0          R3, R1, R0, R0   # 0x1858
        MOVI48           R6, 1266679808   # 0x185c
        C_FMUL           R3, R6   # 0x1862
        FFMA_F0          R6, R4, R0, R9   # 0x1864
        FFMA_F0          R7, R0, R6, R0   # 0x1868
        MOVI48           R0, 2147483647   # 0x186c
        C_AND            R0, R1   # 0x1872
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x1874
        SEL              R8, 1, R3, R0, R0   # 0x1878
        AND              R3, R8, R10, R0   # 0x187c
        OR               R6, R3, R9, R0   # 0x1880
        FMUL             R3, R6, R7, R0   # 0x1884
        FFMA_F0          R9, R4, R3, R6   # 0x1888
        FFMA_ACC_F0      R3, R9, R7   # 0x188c
        ADDI             R7, R3, -1   # 0x188e
        FSUB             R9, R3, R7, R0   # 0x1892
        MOVI48           R13, 1056964608   # 0x1896
        C_FMUL           R9, R13   # 0x189c
        FFMA_F0          R10, R4, R3, R6   # 0x189e
        FFMA_F0          R2, R2, R9, R10   # 0x18a2
        ANDI             R9, R3, 1   # 0x18a6
        SETP_NE_NPI      P2, R0, R9, 0   # 0x18aa
        SEL              R9, 2, R7, R3, R0   # 0x18ae
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x18b2
        SEL              R9, 0, R9, R3, R0   # 0x18b6
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x18ba
        MOV_P            R9, 0, R7, R0, R0   # 0x18be
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x18c2
        SEL              R2, 0, R9, R3, R0   # 0x18c6
        ADDI             R7, R3, 1   # 0x18ca
        FSUB             R3, R7, R3, R0   # 0x18ce
        C_FMUL           R3, R13   # 0x18d2
        SEL              R9, 2, R7, R2, R0   # 0x18d4
        FFMA_F0          R3, R4, R3, R10   # 0x18d8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x18dc
        SEL              R9, 0, R9, R2, R0   # 0x18e0
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x18e4
        MOV_P            R9, 0, R7, R0, R0   # 0x18e8
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x18ec
        MOV_P            R2, 0, R9, R0, R0   # 0x18f0
        SHRI             R3, R5, 23   # 0x18f4
        MOVI             R9, 24   # 0x18f8
        LD_PRED_LOCAL    1, 192   # 0x18fc
        SEL              R5, 0, R9, R14, R0   # 0x1900
        SUB              R3, R5, R3, R0   # 0x1904
        SHRI             R5, R8, 23   # 0x1908
        SEL              R7, 1, R9, R14, R0   # 0x190c
        C_SUB            R5, R7   # 0x1910
        C_ADD            R3, R5   # 0x1912
        SHRI             R5, R2, 23   # 0x1914
        C_ADD            R3, R5   # 0x1918
        MOVI             R8, 1   # 0x191a
        SUB              R5, R8, R3, R0   # 0x191e
        SETP_LT_NP       P0, R0, R9, R5   # 0x1922
        ST_PRED_LOCAL    1, 192   # 0x1926
        MOV_P            R5, 0, R9, R0, R0   # 0x192a
        FFMA_F0          R4, R4, R2, R6   # 0x192e
        MOVI48           R6, 8388607   # 0x1932
        C_AND            R6, R2   # 0x1938
        ADDI             R2, R5, -1   # 0x193a
        SHL              R2, R8, R2, R0   # 0x193e
        SHL              R7, R8, R5, R0   # 0x1942
        ADDI             R7, R7, -1   # 0x1946
        MOVI48           R8, 8388608   # 0x194a
        C_OR             R8, R6   # 0x1950
        C_AND            R7, R8   # 0x1952
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x1954
        ST_PRED_LOCAL    1, 196   # 0x1958
        SETP_EQ_NP       P0, R0, R7, R2   # 0x195c
        ST_PRED_LOCAL    1, 200   # 0x1960
        SHR              R2, R8, R5, R0   # 0x1964
        ANDI             R5, R2, 1   # 0x1968
        SETP_NE_NPI      P0, R0, R5, 0   # 0x196c
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x1970
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1974
        PAND             P0, 2, 0   # 0x1978
        POR              P0, 1, 0   # 0x197a
        LD_PRED_LOCAL    2, 196   # 0x197c
        PAND             P0, 1, 0   # 0x1980
        ADDI             R3, R3, -127   # 0x1982
        SHLI             R4, R3, 23   # 0x1986
        C_OR             R4, R6   # 0x198a
        LD_PRED_LOCAL    2, 192   # 0x198c
        POR              P0, 1, 0   # 0x1990
        MOVI48           R5, 1065353216   # 0x1992
        C_ADD            R4, R5   # 0x1998
        ADDI_P           R2, 0, R2, 1   # 0x199a
        LD_PRED_LOCAL    1, 192   # 0x199e
        MOV_P            R2, 0, R14, R0, R0   # 0x19a2
        MOVI48           R5, 4294967169   # 0x19a6
        SETP_LT_NP       P0, R0, R5, R3   # 0x19ac
        MOV_P            R2, 0, R4, R0, R0   # 0x19b0
        MOVI             R4, 127   # 0x19b4
        SETP_LT_NP       P0, R0, R4, R3   # 0x19b8
        MOVI48           R5, 2139095040   # 0x19bc
        MOV_P            R2, 0, R5, R0, R0   # 0x19c2
        SETP_EQ_NP       P0, R0, R12, R5   # 0x19c6
        MOV_P            R2, 0, R14, R0, R0   # 0x19ca
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x19ce
        MOV_P            R2, 1, R14, R0, R0   # 0x19d2
        LD_LOCAL         R3, 32   # 0x19d6
        C_XOR            R1, R3   # 0x19da
        MOVI48           R3, 2147483648   # 0x19dc
        C_AND            R1, R3   # 0x19e2
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x19e4
        MOV_P            R2, 1, R5, R0, R0   # 0x19e8
        SETP_EQ_NP       P1, R0, R0, R5   # 0x19ec
        MOV_P            R2, 1, R5, R0, R0   # 0x19f0
        OR               R4, R2, R1, R0   # 0x19f4
        MOVI48           R1, 2147483647   # 0x19f8
        SEL              R1, 0, R1, R4, R0   # 0x19fe
        MOV_P            R4, 1, R1, R0, R0   # 0x1a02
        OR               R1, R0, R12, R0   # 0x1a06
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x1a0a
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x1a0e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1a12
        MOVI48           R0, 2147483647   # 0x1a16
        MOV_P            R4, 2, R0, R0, R0   # 0x1a1c
        MOV_P            R4, 1, R0, R0, R0   # 0x1a20
        MOV_P            R4, 0, R0, R0, R0   # 0x1a24
        MOVI             R0, 3   # 0x1a28
L1a2c:  LD_LOCAL         R1, 36   # 0x1a2c
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1a30
        BRA_PRED         4, L1a40   # 0x1a34
        ST_LOCAL         R4, 36   # 0x1a38
        ST_LOCAL         R0, 44   # 0x1a3c
L1a40:  LD_LOCAL         R0, 24   # 0x1a40
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1a44
        BRA_PRED         4, L1c76   # 0x1a48
        MOVI48           R0, 3212836864   # 0x1a4c
        LD_LOCAL         R1, 12   # 0x1a52
        FSUB             R0, R0, R1, R0   # 0x1a56
        MOVI48           R1, 8388608   # 0x1a5a
        LD_LOCAL         R12, 56   # 0x1a60
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x1a64
        ST_PRED_LOCAL    1, 192   # 0x1a68
        MOVI48           R8, 8388608   # 0x1a6c
        LD_LOCAL         R1, 108   # 0x1a72
        SEL              R5, 0, R1, R12, R0   # 0x1a76
        MOVI48           R1, 8388607   # 0x1a7a
        C_AND            R1, R5   # 0x1a80
        MOVI48           R10, 8388607   # 0x1a82
        MOVI48           R9, 1065353216   # 0x1a88
        OR               R2, R1, R9, R0   # 0x1a8e
        RCP_F32          R1, R2, R0, R0   # 0x1a92
        FNEG_F0          R4, R2, R0, R0   # 0x1a96
        FFMA_F0          R3, R4, R1, R9   # 0x1a9a
        FFMA_ACC_F0      R1, R1, R3   # 0x1a9e
        FABS_F0          R3, R0, R0, R0   # 0x1aa0
        MOVI48           R6, 1266679808   # 0x1aa4
        C_FMUL           R3, R6   # 0x1aaa
        FFMA_F0          R6, R4, R1, R9   # 0x1aac
        FFMA_F0          R7, R1, R6, R1   # 0x1ab0
        MOVI48           R1, 2147483647   # 0x1ab4
        C_AND            R1, R0   # 0x1aba
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x1abc
        SEL              R8, 1, R3, R1, R0   # 0x1ac0
        AND              R3, R8, R10, R0   # 0x1ac4
        OR               R6, R3, R9, R0   # 0x1ac8
        FMUL             R3, R6, R7, R0   # 0x1acc
        FFMA_F0          R9, R4, R3, R6   # 0x1ad0
        FFMA_ACC_F0      R3, R9, R7   # 0x1ad4
        ADDI             R7, R3, -1   # 0x1ad6
        FSUB             R9, R3, R7, R0   # 0x1ada
        MOVI48           R13, 1056964608   # 0x1ade
        C_FMUL           R9, R13   # 0x1ae4
        FFMA_F0          R10, R4, R3, R6   # 0x1ae6
        FFMA_F0          R2, R2, R9, R10   # 0x1aea
        ANDI             R9, R3, 1   # 0x1aee
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1af2
        SEL              R9, 2, R7, R3, R0   # 0x1af6
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1afa
        SEL              R9, 0, R9, R3, R0   # 0x1afe
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1b02
        MOV_P            R9, 0, R7, R0, R0   # 0x1b06
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1b0a
        SEL              R2, 0, R9, R3, R0   # 0x1b0e
        ADDI             R7, R3, 1   # 0x1b12
        FSUB             R3, R7, R3, R0   # 0x1b16
        C_FMUL           R3, R13   # 0x1b1a
        SEL              R9, 2, R7, R2, R0   # 0x1b1c
        FFMA_F0          R3, R4, R3, R10   # 0x1b20
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1b24
        SEL              R9, 0, R9, R2, R0   # 0x1b28
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x1b2c
        MOV_P            R9, 0, R7, R0, R0   # 0x1b30
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x1b34
        MOV_P            R2, 0, R9, R0, R0   # 0x1b38
        SHRI             R3, R5, 23   # 0x1b3c
        MOVI             R9, 24   # 0x1b40
        LD_PRED_LOCAL    1, 192   # 0x1b44
        SEL              R5, 0, R9, R14, R0   # 0x1b48
        SUB              R3, R5, R3, R0   # 0x1b4c
        SHRI             R5, R8, 23   # 0x1b50
        SEL              R7, 1, R9, R14, R0   # 0x1b54
        C_SUB            R5, R7   # 0x1b58
        C_ADD            R3, R5   # 0x1b5a
        SHRI             R5, R2, 23   # 0x1b5c
        C_ADD            R3, R5   # 0x1b60
        MOVI             R8, 1   # 0x1b62
        SUB              R5, R8, R3, R0   # 0x1b66
        SETP_LT_NP       P0, R0, R9, R5   # 0x1b6a
        ST_PRED_LOCAL    1, 192   # 0x1b6e
        MOV_P            R5, 0, R9, R0, R0   # 0x1b72
        FFMA_F0          R4, R4, R2, R6   # 0x1b76
        MOVI48           R6, 8388607   # 0x1b7a
        C_AND            R6, R2   # 0x1b80
        ADDI             R2, R5, -1   # 0x1b82
        SHL              R2, R8, R2, R0   # 0x1b86
        SHL              R7, R8, R5, R0   # 0x1b8a
        MOVI48           R10, 1065353216   # 0x1b8e
        ADDI             R7, R7, -1   # 0x1b94
        MOVI48           R8, 8388608   # 0x1b98
        C_OR             R8, R6   # 0x1b9e
        C_AND            R7, R8   # 0x1ba0
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x1ba2
        ST_PRED_LOCAL    1, 196   # 0x1ba6
        SETP_EQ_NP       P0, R0, R7, R2   # 0x1baa
        ST_PRED_LOCAL    1, 200   # 0x1bae
        SHR              R2, R8, R5, R0   # 0x1bb2
        ANDI             R5, R2, 1   # 0x1bb6
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1bba
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x1bbe
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1bc2
        PAND             P0, 2, 0   # 0x1bc6
        POR              P0, 1, 0   # 0x1bc8
        LD_PRED_LOCAL    2, 196   # 0x1bca
        PAND             P0, 1, 0   # 0x1bce
        ADDI             R3, R3, -127   # 0x1bd0
        SHLI             R4, R3, 23   # 0x1bd4
        C_OR             R4, R6   # 0x1bd8
        LD_PRED_LOCAL    2, 192   # 0x1bda
        POR              P0, 1, 0   # 0x1bde
        C_ADD            R4, R10   # 0x1be0
        ADDI_P           R2, 0, R2, 1   # 0x1be2
        LD_PRED_LOCAL    1, 192   # 0x1be6
        MOV_P            R2, 0, R14, R0, R0   # 0x1bea
        MOVI48           R5, 4294967169   # 0x1bee
        SETP_LT_NP       P0, R0, R5, R3   # 0x1bf4
        MOV_P            R2, 0, R4, R0, R0   # 0x1bf8
        MOVI             R4, 127   # 0x1bfc
        SETP_LT_NP       P0, R0, R4, R3   # 0x1c00
        MOVI48           R10, 2139095040   # 0x1c04
        MOV_P            R2, 0, R10, R0, R0   # 0x1c0a
        SETP_EQ_NP       P0, R0, R12, R10   # 0x1c0e
        MOV_P            R2, 0, R14, R0, R0   # 0x1c12
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1c16
        MOV_P            R2, 1, R14, R0, R0   # 0x1c1a
        LD_LOCAL         R3, 24   # 0x1c1e
        C_XOR            R0, R3   # 0x1c22
        MOVI48           R3, 2147483648   # 0x1c24
        C_AND            R0, R3   # 0x1c2a
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x1c2c
        MOV_P            R2, 1, R10, R0, R0   # 0x1c30
        SETP_EQ_NP       P1, R0, R1, R10   # 0x1c34
        MOV_P            R2, 1, R10, R0, R0   # 0x1c38
        C_OR             R0, R2   # 0x1c3c
        MOVI48           R2, 2147483647   # 0x1c3e
        SEL              R2, 0, R2, R0, R0   # 0x1c44
        MOV_P            R0, 1, R2, R0, R0   # 0x1c48
        OR               R2, R1, R12, R0   # 0x1c4c
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x1c50
        SETP_LT_U_NP     P1, R0, R10, R12   # 0x1c54
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1c58
        MOVI48           R1, 2147483647   # 0x1c5c
        MOV_P            R0, 2, R1, R0, R0   # 0x1c62
        MOV_P            R0, 1, R1, R0, R0   # 0x1c66
        MOV_P            R0, 0, R1, R0, R0   # 0x1c6a
        MOVI             R1, 4   # 0x1c6e
        BRA              L1e9c   # 0x1c72
L1c76:  MOVI48           R0, 1082130432   # 0x1c76
        LD_LOCAL         R1, 12   # 0x1c7c
        FSUB             R0, R0, R1, R0   # 0x1c80
        MOVI48           R1, 8388608   # 0x1c84
        LD_LOCAL         R12, 56   # 0x1c8a
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x1c8e
        ST_PRED_LOCAL    1, 192   # 0x1c92
        MOVI48           R8, 8388608   # 0x1c96
        LD_LOCAL         R1, 108   # 0x1c9c
        SEL              R5, 0, R1, R12, R0   # 0x1ca0
        MOVI48           R1, 8388607   # 0x1ca4
        C_AND            R1, R5   # 0x1caa
        MOVI48           R10, 8388607   # 0x1cac
        MOVI48           R9, 1065353216   # 0x1cb2
        OR               R2, R1, R9, R0   # 0x1cb8
        RCP_F32          R1, R2, R0, R0   # 0x1cbc
        FNEG_F0          R4, R2, R0, R0   # 0x1cc0
        FFMA_F0          R3, R4, R1, R9   # 0x1cc4
        FFMA_ACC_F0      R1, R1, R3   # 0x1cc8
        FABS_F0          R3, R0, R0, R0   # 0x1cca
        MOVI48           R6, 1266679808   # 0x1cce
        C_FMUL           R3, R6   # 0x1cd4
        FFMA_F0          R6, R4, R1, R9   # 0x1cd6
        FFMA_F0          R7, R1, R6, R1   # 0x1cda
        MOVI48           R1, 2147483647   # 0x1cde
        C_AND            R1, R0   # 0x1ce4
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x1ce6
        SEL              R8, 1, R3, R1, R0   # 0x1cea
        AND              R3, R8, R10, R0   # 0x1cee
        OR               R6, R3, R9, R0   # 0x1cf2
        FMUL             R3, R6, R7, R0   # 0x1cf6
        FFMA_F0          R9, R4, R3, R6   # 0x1cfa
        FFMA_ACC_F0      R3, R9, R7   # 0x1cfe
        ADDI             R7, R3, -1   # 0x1d00
        FSUB             R9, R3, R7, R0   # 0x1d04
        MOVI48           R13, 1056964608   # 0x1d08
        C_FMUL           R9, R13   # 0x1d0e
        FFMA_F0          R10, R4, R3, R6   # 0x1d10
        FFMA_F0          R2, R2, R9, R10   # 0x1d14
        ANDI             R9, R3, 1   # 0x1d18
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1d1c
        SEL              R9, 2, R7, R3, R0   # 0x1d20
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1d24
        SEL              R9, 0, R9, R3, R0   # 0x1d28
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1d2c
        MOV_P            R9, 0, R7, R0, R0   # 0x1d30
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1d34
        SEL              R2, 0, R9, R3, R0   # 0x1d38
        ADDI             R7, R3, 1   # 0x1d3c
        FSUB             R3, R7, R3, R0   # 0x1d40
        C_FMUL           R3, R13   # 0x1d44
        SEL              R9, 2, R7, R2, R0   # 0x1d46
        FFMA_F0          R3, R4, R3, R10   # 0x1d4a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1d4e
        SEL              R9, 0, R9, R2, R0   # 0x1d52
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x1d56
        MOV_P            R9, 0, R7, R0, R0   # 0x1d5a
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x1d5e
        MOV_P            R2, 0, R9, R0, R0   # 0x1d62
        SHRI             R3, R5, 23   # 0x1d66
        MOVI             R9, 24   # 0x1d6a
        LD_PRED_LOCAL    1, 192   # 0x1d6e
        SEL              R5, 0, R9, R14, R0   # 0x1d72
        SUB              R3, R5, R3, R0   # 0x1d76
        SHRI             R5, R8, 23   # 0x1d7a
        SEL              R7, 1, R9, R14, R0   # 0x1d7e
        C_SUB            R5, R7   # 0x1d82
        C_ADD            R3, R5   # 0x1d84
        SHRI             R5, R2, 23   # 0x1d86
        C_ADD            R3, R5   # 0x1d8a
        MOVI             R8, 1   # 0x1d8c
        SUB              R5, R8, R3, R0   # 0x1d90
        SETP_LT_NP       P0, R0, R9, R5   # 0x1d94
        ST_PRED_LOCAL    1, 192   # 0x1d98
        MOV_P            R5, 0, R9, R0, R0   # 0x1d9c
        FFMA_F0          R4, R4, R2, R6   # 0x1da0
        MOVI48           R6, 8388607   # 0x1da4
        C_AND            R6, R2   # 0x1daa
        ADDI             R2, R5, -1   # 0x1dac
        SHL              R2, R8, R2, R0   # 0x1db0
        SHL              R7, R8, R5, R0   # 0x1db4
        MOVI48           R10, 1065353216   # 0x1db8
        ADDI             R7, R7, -1   # 0x1dbe
        MOVI48           R8, 8388608   # 0x1dc2
        C_OR             R8, R6   # 0x1dc8
        C_AND            R7, R8   # 0x1dca
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x1dcc
        ST_PRED_LOCAL    1, 196   # 0x1dd0
        SETP_EQ_NP       P0, R0, R7, R2   # 0x1dd4
        ST_PRED_LOCAL    1, 200   # 0x1dd8
        SHR              R2, R8, R5, R0   # 0x1ddc
        ANDI             R5, R2, 1   # 0x1de0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1de4
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x1de8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1dec
        PAND             P0, 2, 0   # 0x1df0
        POR              P0, 1, 0   # 0x1df2
        LD_PRED_LOCAL    2, 196   # 0x1df4
        PAND             P0, 1, 0   # 0x1df8
        ADDI             R3, R3, -127   # 0x1dfa
        SHLI             R4, R3, 23   # 0x1dfe
        C_OR             R4, R6   # 0x1e02
        LD_PRED_LOCAL    2, 192   # 0x1e04
        POR              P0, 1, 0   # 0x1e08
        C_ADD            R4, R10   # 0x1e0a
        ADDI_P           R2, 0, R2, 1   # 0x1e0c
        LD_PRED_LOCAL    1, 192   # 0x1e10
        MOV_P            R2, 0, R14, R0, R0   # 0x1e14
        MOVI48           R5, 4294967169   # 0x1e18
        SETP_LT_NP       P0, R0, R5, R3   # 0x1e1e
        MOV_P            R2, 0, R4, R0, R0   # 0x1e22
        MOVI             R4, 127   # 0x1e26
        SETP_LT_NP       P0, R0, R4, R3   # 0x1e2a
        MOVI48           R10, 2139095040   # 0x1e2e
        MOV_P            R2, 0, R10, R0, R0   # 0x1e34
        SETP_EQ_NP       P0, R0, R12, R10   # 0x1e38
        MOV_P            R2, 0, R14, R0, R0   # 0x1e3c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e40
        MOV_P            R2, 1, R14, R0, R0   # 0x1e44
        LD_LOCAL         R3, 24   # 0x1e48
        C_XOR            R0, R3   # 0x1e4c
        MOVI48           R3, 2147483648   # 0x1e4e
        C_AND            R0, R3   # 0x1e54
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x1e56
        MOV_P            R2, 1, R10, R0, R0   # 0x1e5a
        SETP_EQ_NP       P1, R0, R1, R10   # 0x1e5e
        MOV_P            R2, 1, R10, R0, R0   # 0x1e62
        C_OR             R0, R2   # 0x1e66
        MOVI48           R2, 2147483647   # 0x1e68
        SEL              R2, 0, R2, R0, R0   # 0x1e6e
        MOV_P            R0, 1, R2, R0, R0   # 0x1e72
        OR               R2, R1, R12, R0   # 0x1e76
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x1e7a
        SETP_LT_U_NP     P1, R0, R10, R12   # 0x1e7e
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1e82
        MOVI48           R1, 2147483647   # 0x1e86
        MOV_P            R0, 2, R1, R0, R0   # 0x1e8c
        MOV_P            R0, 1, R1, R0, R0   # 0x1e90
        MOV_P            R0, 0, R1, R0, R0   # 0x1e94
        MOVI             R1, 5   # 0x1e98
L1e9c:  LD_LOCAL         R2, 36   # 0x1e9c
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1ea0
        LD_LOCAL         R5, 44   # 0x1ea4
        BRA_PRED         4, L1eb2   # 0x1ea8
        ST_LOCAL         R0, 36   # 0x1eac
        C_MOV            R5, R1   # 0x1eb0
L1eb2:  MOVI             R0, 2   # 0x1eb2
        SETP_LT_NP       P0, R0, R0, R5   # 0x1eb6
        LD_LOCAL         R8, 92   # 0x1eba
        LD_LOCAL         R9, 72   # 0x1ebe
        LD_LOCAL         R7, 88   # 0x1ec2
        LD_LOCAL         R3, 80   # 0x1ec6
        LD_LOCAL         R11, 52   # 0x1eca
        LD_LOCAL         R2, 84   # 0x1ece
        LD_LOCAL         R4, 28   # 0x1ed2
        BRA_PRED         0, L1f00   # 0x1ed6
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1eda
        LD_LOCAL         R6, 32   # 0x1ede
        BRA_PRED         0, L1f3a   # 0x1ee2
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x1ee6
        BRA_PRED         0, L1f74   # 0x1eea
        C_MOV            R1, R5   # 0x1eee
        SETP_EQ_NPI      P0, R0, R5, 2   # 0x1ef0
        BRA_PRED         4, L1fba   # 0x1ef4
        MOVI48           R8, 1065353216   # 0x1ef8
        C_BRA            L1f5c   # 0x1efe
L1f00:  SETP_EQ_NPI      P0, R0, R5, 3   # 0x1f00
        LD_LOCAL         R6, 32   # 0x1f04
        BRA_PRED         0, L1f54   # 0x1f08
        SETP_EQ_NPI      P0, R0, R5, 4   # 0x1f0c
        BRA_PRED         0, L1f98   # 0x1f10
        C_MOV            R1, R5   # 0x1f14
        SETP_EQ_NPI      P0, R0, R5, 5   # 0x1f16
        BRA_PRED         4, L1fba   # 0x1f1a
        MOVI48           R9, 3212836864   # 0x1f1e
        MOVI             R3, 0   # 0x1f24
        MOVI             R11, 0   # 0x1f28
        MOVI             R2, 0   # 0x1f2c
        MOVI             R7, 0   # 0x1f30
        MOVI             R8, 0   # 0x1f34
        C_BRA            L1fba   # 0x1f38
L1f3a:  C_MOV            R1, R5   # 0x1f3a
        MOVI             R8, 0   # 0x1f3c
        MOVI48           R7, 1065353216   # 0x1f40
        MOVI48           R11, 1048576000   # 0x1f46
        MOVI48           R3, 1061158912   # 0x1f4c
        C_BRA            L1f8c   # 0x1f52
L1f54:  C_MOV            R1, R5   # 0x1f54
        MOVI48           R8, 3212836864   # 0x1f56
L1f5c:  MOVI             R7, 0   # 0x1f5c
        MOVI48           R3, 1061158912   # 0x1f60
        MOVI48           R11, 1061158912   # 0x1f66
        MOVI48           R2, 1061158912   # 0x1f6c
        C_BRA            L1f92   # 0x1f72
L1f74:  C_MOV            R1, R5   # 0x1f74
        MOVI             R8, 0   # 0x1f76
        MOVI48           R7, 3212836864   # 0x1f7a
        MOVI48           R11, 1061158912   # 0x1f80
        MOVI48           R3, 1048576000   # 0x1f86
L1f8c:  MOVI48           R2, 1048576000   # 0x1f8c
L1f92:  MOVI             R9, 0   # 0x1f92
        C_BRA            L1fba   # 0x1f96
L1f98:  C_MOV            R1, R5   # 0x1f98
        MOVI48           R9, 1065353216   # 0x1f9a
        MOVI             R7, 0   # 0x1fa0
        MOVI48           R3, 1061158912   # 0x1fa4
        MOVI48           R11, 1061158912   # 0x1faa
        MOVI48           R2, 1061158912   # 0x1fb0
        MOVI             R8, 0   # 0x1fb6
L1fba:  ST_LOCAL         R11, 52   # 0x1fba
        LD_LOCAL         R0, 12   # 0x1fbe
        LD_LOCAL         R5, 24   # 0x1fc2
        LD_LOCAL         R11, 36   # 0x1fc6
        FFMA_F0          R12, R5, R11, R0   # 0x1fca
        LD_LOCAL         R0, 16   # 0x1fce
        FFMA_F0          R13, R6, R11, R0   # 0x1fd2
        LD_LOCAL         R0, 20   # 0x1fd6
        FFMA_F0          R5, R4, R11, R0   # 0x1fda
        MOVI48           R0, 4294967295   # 0x1fde
        SETP_LT_NP       P0, R0, R0, R1   # 0x1fe4
        ST_LOCAL         R5, 44   # 0x1fe8
        ST_LOCAL         R13, 48   # 0x1fec
        ST_LOCAL         R12, 56   # 0x1ff0
        BRA_PRED         4, L2016   # 0x1ff4
        MOVI             R0, 0   # 0x1ff8
        ST_LOCAL         R0, 40   # 0x1ffc
        MOVI             R5, 0   # 0x2000
        MOVI             R11, 0   # 0x2004
        MOVI             R1, 0   # 0x2008
        MOVI48           R12, 1065353216   # 0x200c
        BRA              L22d6   # 0x2012
L2016:  MOVI             R0, 2   # 0x2016
        LD_GLOBAL        R0, R0, 28   # 0x201a
        LD_LOCAL         R1, 40   # 0x201e
        ST_LOCAL         R1, 40   # 0x2022
        MULI             R4, R1, 40   # 0x2026
        LD_GLOBAL_IDX    R1, R0, R4, 0, 8   # 0x202a
        FSUB             R3, R12, R1, R0   # 0x202e
        ST_LOCAL         R3, 72   # 0x2032
        LD_GLOBAL_IDX    R1, R0, R4, 0, 4   # 0x2036
        FSUB             R13, R13, R1, R0   # 0x203a
        LD_GLOBAL_IDX    R1, R0, R4, 0, 0   # 0x203e
        FSUB             R1, R5, R1, R0   # 0x2042
        ST_LOCAL         R1, 36   # 0x2046
        FMUL             R2, R1, R1, R0   # 0x204a
        FFMA_ACC_F0      R2, R13, R13   # 0x204e
        FFMA_ACC_F0      R2, R3, R3   # 0x2050
        MOVI48           R11, 1266679808   # 0x2052
        FMUL             R3, R2, R11, R0   # 0x2058
        MOVI48           R1, 8388608   # 0x205c
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x2062
        SEL              R3, 0, R3, R2, R0   # 0x2066
        MOVI             R1, 24   # 0x206a
        SEL              R5, 0, R1, R14, R0   # 0x206e
        SHRI             R6, R3, 23   # 0x2072
        SUB              R5, R6, R5, R0   # 0x2076
        MOVI48           R1, 8388607   # 0x207a
        C_AND            R3, R1   # 0x2080
        ADDI             R5, R5, -127   # 0x2082
        ANDI             R6, R5, 1   # 0x2086
        SHLI             R6, R6, 23   # 0x208a
        C_OR             R3, R6   # 0x208e
        MOVI48           R12, 1065353216   # 0x2090
        C_ADD            R3, R12   # 0x2096
        RSQRT_F32        R6, R3, R0, R0   # 0x2098
        FMUL             R7, R3, R6, R0   # 0x209c
        MOVI48           R1, 1056964608   # 0x20a0
        C_FMUL           R6, R1   # 0x20a6
        FNEG_F0          R8, R7, R0, R0   # 0x20a8
        FFMA_F0          R8, R8, R6, R1   # 0x20ac
        FFMA_ACC_F0      R7, R7, R8   # 0x20b0
        FNEG_F0          R9, R7, R0, R0   # 0x20b2
        FFMA_ACC_F0      R3, R9, R7   # 0x20b6
        FFMA_ACC_F0      R6, R6, R8   # 0x20b8
        FFMA_F0          R3, R3, R6, R7   # 0x20ba
        ANDI             R5, R5, 1022   # 0x20be
        SHLI             R5, R5, 22   # 0x20c2
        C_ADD            R5, R3   # 0x20c6
        SETP_EQ_NP       P0, R0, R2, R10   # 0x20c8
        MOV_P            R5, 0, R2, R0, R0   # 0x20cc
        MOVI48           R7, 2147483647   # 0x20d0
        AND              R3, R2, R7, R0   # 0x20d6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20da
        MOV_P            R5, 0, R2, R0, R0   # 0x20de
        SETP_LT_NPI      P0, R0, R2, 0   # 0x20e2
        SEL              R2, 0, R7, R5, R0   # 0x20e6
        SETP_NE_NPI      P0, R0, R3, 0   # 0x20ea
        MOV_P            R5, 0, R2, R0, R0   # 0x20ee
        SETP_LT_U_NP     P0, R0, R10, R3   # 0x20f2
        MOV_P            R5, 0, R7, R0, R0   # 0x20f6
        AND              R6, R5, R7, R0   # 0x20fa
        FMUL             R2, R6, R11, R0   # 0x20fe
        MOVI48           R3, 8388608   # 0x2102
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x2108
        SEL              R8, 0, R2, R6, R0   # 0x210c
        MOVI48           R2, 8388607   # 0x2110
        C_AND            R2, R8   # 0x2116
        C_OR             R2, R12   # 0x2118
        RCP_F32          R3, R2, R0, R0   # 0x211a
        FNEG_F0          R7, R2, R0, R0   # 0x211e
        FFMA_F0          R9, R7, R3, R12   # 0x2122
        FFMA_ACC_F0      R3, R3, R9   # 0x2126
        FFMA_F0          R9, R7, R3, R12   # 0x2128
        FFMA_ACC_F0      R3, R3, R9   # 0x212c
        FFMA_F0          R9, R7, R3, R12   # 0x212e
        FFMA_ACC_F0      R3, R9, R3   # 0x2132
        ADDI             R9, R3, -1   # 0x2134
        FSUB             R10, R3, R9, R0   # 0x2138
        C_FMUL           R10, R1   # 0x213c
        FFMA_F0          R11, R7, R3, R12   # 0x213e
        FFMA_F0          R2, R2, R10, R11   # 0x2142
        ANDI             R10, R3, 1   # 0x2146
        SETP_NE_NPI      P1, R0, R10, 0   # 0x214a
        SEL              R10, 1, R9, R3, R0   # 0x214e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2152
        SEL              R10, 2, R10, R3, R0   # 0x2156
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x215a
        MOV_P            R10, 2, R9, R0, R0   # 0x215e
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x2162
        SEL              R9, 2, R10, R3, R0   # 0x2166
        ADDI             R2, R3, 1   # 0x216a
        FSUB             R3, R2, R3, R0   # 0x216e
        C_FMUL           R3, R1   # 0x2172
        SEL              R10, 1, R2, R9, R0   # 0x2174
        FFMA_F0          R3, R7, R3, R11   # 0x2178
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x217c
        SEL              R10, 1, R10, R9, R0   # 0x2180
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x2184
        MOV_P            R10, 1, R2, R0, R0   # 0x2188
        SETP_LT_F_NP     P1, R0, R14, R11   # 0x218c
        MOV_P            R9, 1, R10, R0, R0   # 0x2190
        SHRI             R2, R8, 23   # 0x2194
        MOVI             R8, 24   # 0x2198
        SEL              R3, 0, R8, R14, R0   # 0x219c
        SUB              R2, R3, R2, R0   # 0x21a0
        SHRI             R3, R9, 23   # 0x21a4
        C_ADD            R2, R3   # 0x21a8
        MOVI48           R1, 4294967170   # 0x21aa
        SUB              R3, R1, R2, R0   # 0x21b0
        SETP_LT_NP       P0, R0, R8, R3   # 0x21b4
        ST_PRED_LOCAL    1, 192   # 0x21b8
        MOVI             R1, 24   # 0x21bc
        MOV_P            R3, 0, R1, R0, R0   # 0x21c0
        MOVI48           R1, 1065353216   # 0x21c4
        FFMA_F0          R8, R7, R9, R1   # 0x21ca
        MOVI48           R1, 8388607   # 0x21ce
        C_AND            R9, R1   # 0x21d4
        ADDI             R7, R3, -1   # 0x21d6
        MOVI             R11, 1   # 0x21da
        SHL              R10, R11, R7, R0   # 0x21de
        C_SHL            R11, R3   # 0x21e2
        MOVI48           R1, 8388608   # 0x21e4
        OR               R12, R9, R1, R0   # 0x21ea
        SHR              R7, R12, R3, R0   # 0x21ee
        ADDI             R3, R11, -1   # 0x21f2
        C_AND            R3, R12   # 0x21f6
        MOVI48           R12, 1065353216   # 0x21f8
        SETP_LT_U_NP     P0, R0, R10, R3   # 0x21fe
        ST_PRED_LOCAL    1, 196   # 0x2202
        SETP_EQ_NP       P0, R0, R3, R10   # 0x2206
        ST_PRED_LOCAL    1, 200   # 0x220a
        MOVI48           R10, 2139095040   # 0x220e
        SHLI             R3, R2, 23   # 0x2214
        C_OR             R3, R9   # 0x2218
        ANDI             R9, R7, 1   # 0x221a
        SETP_NE_NPI      P0, R0, R9, 0   # 0x221e
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x2222
        LD_LOCAL         R9, 72   # 0x2226
        MOVI48           R1, 4294967169   # 0x222a
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x2230
        PAND             P0, 2, 0   # 0x2234
        POR              P0, 1, 0   # 0x2236
        LD_PRED_LOCAL    2, 196   # 0x2238
        PAND             P0, 1, 0   # 0x223c
        C_ADD            R3, R12   # 0x223e
        LD_PRED_LOCAL    2, 192   # 0x2240
        POR              P0, 1, 0   # 0x2244
        ADDI_P           R7, 0, R7, 1   # 0x2246
        LD_PRED_LOCAL    1, 192   # 0x224a
        MOV_P            R7, 0, R14, R0, R0   # 0x224e
        SETP_LT_NP       P0, R0, R1, R2   # 0x2252
        C_MOV            R8, R13   # 0x2256
        MOV_P            R7, 0, R3, R0, R0   # 0x2258
        MOVI             R1, 127   # 0x225c
        SETP_LT_NP       P0, R0, R1, R2   # 0x2260
        MOV_P            R7, 0, R10, R0, R0   # 0x2264
        SETP_EQ_NP       P0, R0, R6, R10   # 0x2268
        MOV_P            R7, 0, R14, R0, R0   # 0x226c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2270
        MOV_P            R7, 0, R10, R0, R0   # 0x2274
        SETP_LT_U_NP     P0, R0, R10, R6   # 0x2278
        LD_LOCAL         R6, 32   # 0x227c
        MOVI48           R1, 2147483648   # 0x2280
        AND              R2, R5, R1, R0   # 0x2286
        C_OR             R7, R2   # 0x228a
        MOVI48           R1, 2147483647   # 0x228c
        MOV_P            R7, 0, R1, R0, R0   # 0x2292
        LD_LOCAL         R1, 40   # 0x2296
        C_SHLI           R1, 2   # 0x229a
        ADDI             R2, R1, 2560   # 0x229c
        LD_GLOBAL_IDX    R13, R0, R4, 0, 36   # 0x22a0
        LD_GLOBAL_IDX    R11, R0, R4, 0, 32   # 0x22a4
        LD_GLOBAL_IDX    R5, R0, R4, 0, 28   # 0x22a8
        LD_GLOBAL_IDX    R1, R0, R4, 0, 24   # 0x22ac
        LD_GLOBAL_IDX    R3, R0, R4, 0, 20   # 0x22b0
        ST_LOCAL         R3, 52   # 0x22b4
        LD_GLOBAL_IDX    R3, R0, R4, 0, 16   # 0x22b8
        LD_LOCAL         R4, 28   # 0x22bc
        LD_GLOBAL_IDX    R0, R0, R2, 0, 0   # 0x22c0
        ST_LOCAL         R0, 40   # 0x22c4
        C_MOV            R2, R1   # 0x22c8
        C_MOV            R1, R13   # 0x22ca
        C_FMUL           R9, R7   # 0x22cc
        C_FMUL           R8, R7   # 0x22ce
        LD_LOCAL         R0, 36   # 0x22d0
        C_FMUL           R7, R0   # 0x22d4
L22d6:  LD_LOCAL         R0, 124   # 0x22d6
        C_FMUL           R11, R0   # 0x22da
        ST_LOCAL         R11, 36   # 0x22dc
        LD_LOCAL         R0, 128   # 0x22e0
        FMUL             R13, R0, R5, R0   # 0x22e4
        LD_LOCAL         R0, 120   # 0x22e8
        C_FMUL           R1, R0   # 0x22ec
        SETP_LT_F_NP     P0, R0, R14, R5   # 0x22ee
        MOVI             R11, 2   # 0x22f2
        ST_LOCAL         R8, 92   # 0x22f6
        ST_LOCAL         R9, 72   # 0x22fa
        ST_LOCAL         R7, 88   # 0x22fe
        BRA_PRED         4, L231e   # 0x2302
        ST_LOCAL         R2, 84   # 0x2306
        ST_LOCAL         R3, 80   # 0x230a
        LD_LOCAL         R2, 96   # 0x230e
        LD_LOCAL         R3, 100   # 0x2312
        LD_LOCAL         R4, 104   # 0x2316
        BRA              L3724   # 0x231a
L231e:  ST_LOCAL         R1, 108   # 0x231e
        FMUL             R0, R4, R7, R0   # 0x2322
        FFMA_ACC_F0      R0, R8, R6   # 0x2326
        LD_LOCAL         R1, 24   # 0x2328
        FFMA_F0          R1, R9, R1, R0   # 0x232c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2330
        FNEG_F0          R6, R9, R0, R0   # 0x2334
        MOV_P            R6, 0, R9, R0, R0   # 0x2338
        FNEG_F0          R0, R8, R0, R0   # 0x233c
        MOV_P            R0, 0, R8, R0, R0   # 0x2340
        ST_LOCAL         R0, 68   # 0x2344
        FNEG_F0          R5, R7, R0, R0   # 0x2348
        MOV_P            R5, 0, R7, R0, R0   # 0x234c
        LD_LOCAL         R0, 76   # 0x2350
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x2354
        ST_LOCAL         R13, 64   # 0x2358
        BRA_PRED         0, L25ae   # 0x235c
        ST_LOCAL         R5, 112   # 0x2360
        LD_LOCAL         R4, 52   # 0x2364
        SETP_LT_F_NP     P0, R0, R2, R4   # 0x2368
        SEL              R0, 0, R4, R2, R0   # 0x236c
        ST_LOCAL         R2, 84   # 0x2370
        SETP_LT_F_NP     P0, R0, R2, R3   # 0x2374
        SEL              R2, 0, R3, R0, R0   # 0x2378
        ST_LOCAL         R3, 80   # 0x237c
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x2380
        MOV_P            R0, 0, R2, R0, R0   # 0x2384
        LD_LOCAL         R3, 132   # 0x2388
        SHLI             R2, R3, 13   # 0x238c
        C_XOR            R2, R3   # 0x2390
        SHRI             R3, R2, 17   # 0x2392
        C_XOR            R2, R3   # 0x2396
        SHLI             R3, R2, 5   # 0x2398
        C_XOR            R2, R3   # 0x239c
        ST_LOCAL         R2, 132   # 0x239e
        SHRI             R2, R2, 8   # 0x23a2
        CVT_F32_U32      R5, R2, R0, R0   # 0x23a6
        MOVI48           R2, 864026624   # 0x23aa
        C_FMUL           R5, R2   # 0x23b0
        SETP_LE_F_NP     P0, R0, R0, R5   # 0x23b2
        BRA_PRED         0, L2596   # 0x23b6
        FABS_F0          R2, R0, R0, R0   # 0x23ba
        MOVI48           R3, 1266679808   # 0x23be
        C_FMUL           R2, R3   # 0x23c4
        MOVI48           R3, 2147483647   # 0x23c6
        MOVI48           R7, 1056964608   # 0x23cc
        ST_LOCAL         R6, 116   # 0x23d2
        AND              R6, R0, R3, R0   # 0x23d6
        MOVI48           R3, 8388608   # 0x23da
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x23e0
        SEL              R9, 0, R2, R6, R0   # 0x23e4
        MOVI48           R2, 8388607   # 0x23e8
        C_AND            R2, R9   # 0x23ee
        C_OR             R2, R12   # 0x23f0
        RCP_F32          R3, R2, R0, R0   # 0x23f2
        FNEG_F0          R8, R2, R0, R0   # 0x23f6
        FFMA_F0          R10, R8, R3, R12   # 0x23fa
        FFMA_ACC_F0      R3, R3, R10   # 0x23fe
        FFMA_F0          R10, R8, R3, R12   # 0x2400
        FFMA_ACC_F0      R3, R3, R10   # 0x2404
        FFMA_F0          R10, R8, R3, R12   # 0x2406
        FFMA_ACC_F0      R3, R10, R3   # 0x240a
        ADDI             R10, R3, -1   # 0x240c
        FSUB             R11, R3, R10, R0   # 0x2410
        C_FMUL           R11, R7   # 0x2414
        FFMA_ACC_F0      R12, R8, R3   # 0x2416
        FFMA_F0          R2, R2, R11, R12   # 0x2418
        ANDI             R11, R3, 1   # 0x241c
        SETP_NE_NPI      P1, R0, R11, 0   # 0x2420
        SEL              R11, 1, R10, R3, R0   # 0x2424
        ST_LOCAL         R4, 52   # 0x2428
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x242c
        SEL              R11, 2, R11, R3, R0   # 0x2430
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2434
        MOV_P            R11, 2, R10, R0, R0   # 0x2438
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x243c
        SEL              R10, 2, R11, R3, R0   # 0x2440
        ADDI             R2, R3, 1   # 0x2444
        FSUB             R3, R2, R3, R0   # 0x2448
        C_FMUL           R3, R7   # 0x244c
        SEL              R11, 1, R2, R10, R0   # 0x244e
        FFMA_F0          R3, R8, R3, R12   # 0x2452
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x2456
        SEL              R11, 1, R11, R10, R0   # 0x245a
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x245e
        MOV_P            R11, 1, R2, R0, R0   # 0x2462
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x2466
        MOV_P            R10, 1, R11, R0, R0   # 0x246a
        SHRI             R2, R9, 23   # 0x246e
        MOVI             R11, 0   # 0x2472
        MOVI             R7, 24   # 0x2476
        SEL              R3, 0, R7, R11, R0   # 0x247a
        SUB              R2, R3, R2, R0   # 0x247e
        SHRI             R3, R10, 23   # 0x2482
        C_ADD            R2, R3   # 0x2486
        MOVI48           R3, 4294967170   # 0x2488
        C_SUB            R3, R2   # 0x248e
        SETP_LT_NP       P0, R0, R7, R3   # 0x2490
        ST_PRED_LOCAL    1, 192   # 0x2494
        MOV_P            R3, 0, R7, R0, R0   # 0x2498
        MOVI48           R7, 1065353216   # 0x249c
        FFMA_F0          R9, R8, R10, R7   # 0x24a2
        MOVI48           R4, 8388607   # 0x24a6
        C_AND            R10, R4   # 0x24ac
        ADDI             R8, R3, -1   # 0x24ae
        MOVI             R7, 1   # 0x24b2
        SHL              R12, R7, R8, R0   # 0x24b6
        SHL              R13, R7, R3, R0   # 0x24ba
        LD_LOCAL         R7, 88   # 0x24be
        MOVI48           R4, 8388608   # 0x24c2
        OR               R14, R10, R4, R0   # 0x24c8
        SHR              R8, R14, R3, R0   # 0x24cc
        ADDI             R3, R13, -1   # 0x24d0
        C_AND            R3, R14   # 0x24d4
        MOVI             R14, 0   # 0x24d6
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x24da
        ST_PRED_LOCAL    1, 196   # 0x24de
        LD_LOCAL         R13, 64   # 0x24e2
        LD_LOCAL         R4, 52   # 0x24e6
        SETP_EQ_NP       P0, R0, R3, R12   # 0x24ea
        ST_PRED_LOCAL    1, 200   # 0x24ee
        MOVI48           R12, 1065353216   # 0x24f2
        SHLI             R3, R2, 23   # 0x24f8
        C_OR             R3, R10   # 0x24fc
        ANDI             R10, R8, 1   # 0x24fe
        SETP_NE_NPI      P0, R0, R10, 0   # 0x2502
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x2506
        MOVI48           R10, 2139095040   # 0x250a
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x2510
        PAND             P0, 2, 0   # 0x2514
        POR              P0, 1, 0   # 0x2516
        LD_PRED_LOCAL    2, 196   # 0x2518
        PAND             P0, 1, 0   # 0x251c
        C_ADD            R3, R12   # 0x251e
        LD_PRED_LOCAL    2, 192   # 0x2520
        POR              P0, 1, 0   # 0x2524
        ADDI_P           R8, 0, R8, 1   # 0x2526
        LD_PRED_LOCAL    1, 192   # 0x252a
        MOV_P            R8, 0, R11, R0, R0   # 0x252e
        MOVI48           R9, 4294967169   # 0x2532
        SETP_LT_NP       P0, R0, R9, R2   # 0x2538
        LD_LOCAL         R9, 72   # 0x253c
        MOV_P            R8, 0, R3, R0, R0   # 0x2540
        MOVI             R3, 127   # 0x2544
        SETP_LT_NP       P0, R0, R3, R2   # 0x2548
        MOV_P            R8, 0, R10, R0, R0   # 0x254c
        SETP_EQ_NP       P0, R0, R6, R10   # 0x2550
        MOV_P            R8, 0, R11, R0, R0   # 0x2554
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2558
        MOV_P            R8, 0, R10, R0, R0   # 0x255c
        SETP_LT_U_NP     P0, R0, R10, R6   # 0x2560
        LD_LOCAL         R6, 116   # 0x2564
        MOVI48           R2, 2147483648   # 0x2568
        C_AND            R2, R0   # 0x256e
        C_OR             R2, R8   # 0x2570
        LD_LOCAL         R8, 92   # 0x2572
        MOVI48           R3, 2147483647   # 0x2576
        MOV_P            R2, 0, R3, R0, R0   # 0x257c
        LD_LOCAL         R3, 80   # 0x2580
        C_FMUL           R3, R2   # 0x2584
        C_FMUL           R4, R2   # 0x2586
        ST_LOCAL         R4, 52   # 0x2588
        LD_LOCAL         R4, 84   # 0x258c
        C_FMUL           R4, R2   # 0x2590
        C_MOV            R2, R4   # 0x2592
        C_BRA            L259e   # 0x2594
L2596:  LD_LOCAL         R3, 80   # 0x2596
        LD_LOCAL         R2, 84   # 0x259a
L259e:  SETP_LE_F_NP     P0, R0, R0, R5   # 0x259e
        LD_LOCAL         R4, 28   # 0x25a2
        LD_LOCAL         R5, 112   # 0x25a6
        BRA_PRED         0, L2d0a   # 0x25aa
L25ae:  C_MOV            R13, R1   # 0x25ae
        LD_LOCAL         R0, 120   # 0x25b0
        C_FMUL           R0, R2   # 0x25b4
        ST_LOCAL         R0, 120   # 0x25b6
        LD_LOCAL         R0, 124   # 0x25ba
        LD_LOCAL         R11, 52   # 0x25be
        C_FMUL           R0, R11   # 0x25c2
        ST_LOCAL         R0, 124   # 0x25c4
        LD_LOCAL         R0, 128   # 0x25c8
        C_FMUL           R0, R3   # 0x25cc
        ST_LOCAL         R0, 128   # 0x25ce
        LD_LOCAL         R1, 40   # 0x25d2
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x25d6
        ST_LOCAL         R3, 80   # 0x25da
        ST_LOCAL         R2, 84   # 0x25de
        BRA_PRED         0, L2ca6   # 0x25e2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x25e6
        BRA_PRED         0, L2d2a   # 0x25ea
        ST_LOCAL         R6, 116   # 0x25ee
        C_MOV            R10, R5   # 0x25f2
        LD_LOCAL         R0, 64   # 0x25f4
        ST_LOCAL         R11, 52   # 0x25f8
        MOVI48           R4, 864026624   # 0x25fc
        MOVI48           R5, 3212836864   # 0x2602
        LD_LOCAL         R7, 132   # 0x2608
L260c:  SHLI             R0, R7, 13   # 0x260c
        C_XOR            R0, R7   # 0x2610
        SHRI             R1, R0, 17   # 0x2612
        C_XOR            R0, R1   # 0x2616
        SHLI             R1, R0, 5   # 0x2618
        C_XOR            R0, R1   # 0x261c
        SHLI             R1, R0, 13   # 0x261e
        C_XOR            R1, R0   # 0x2622
        SHRI             R2, R1, 17   # 0x2624
        C_XOR            R1, R2   # 0x2628
        SHLI             R2, R1, 5   # 0x262a
        XOR              R7, R2, R1, R0   # 0x262e
        C_SHRI           R0, 8   # 0x2632
        SHRI             R1, R7, 8   # 0x2634
        CVT_F32_U32      R1, R1, R0, R0   # 0x2638
        CVT_F32_U32      R2, R0, R0, R0   # 0x263c
        C_FMUL           R1, R4   # 0x2640
        C_FMUL           R2, R4   # 0x2642
        C_FADD           R1, R1   # 0x2644
        C_FADD           R2, R2   # 0x2646
        C_FADD           R1, R5   # 0x2648
        C_FADD           R2, R5   # 0x264a
        FMUL             R0, R1, R1, R0   # 0x264c
        FFMA_ACC_F0      R0, R2, R2   # 0x2650
        SETP_LE_F_NP     P0, R0, R12, R0   # 0x2652
        BRA_PRED         0, L260c   # 0x2656
        ST_LOCAL         R7, 132   # 0x265a
        FSUB             R8, R12, R0, R0   # 0x265e
        MOVI48           R7, 1266679808   # 0x2662
        FMUL             R0, R8, R7, R0   # 0x2668
        MOVI48           R3, 8388608   # 0x266c
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2672
        SEL              R0, 0, R0, R8, R0   # 0x2676
        MOVI             R3, 0   # 0x267a
        MOVI             R13, 24   # 0x267e
        SEL              R3, 0, R13, R3, R0   # 0x2682
        SHRI             R4, R0, 23   # 0x2686
        SUB              R3, R4, R3, R0   # 0x268a
        MOVI48           R4, 8388607   # 0x268e
        C_AND            R0, R4   # 0x2694
        ADDI             R11, R3, -127   # 0x2696
        ANDI             R3, R11, 1   # 0x269a
        SHLI             R3, R3, 23   # 0x269e
        C_OR             R0, R3   # 0x26a2
        C_ADD            R0, R12   # 0x26a4
        RSQRT_F32        R3, R0, R0, R0   # 0x26a6
        FMUL             R4, R0, R3, R0   # 0x26aa
        MOVI48           R6, 1056964608   # 0x26ae
        C_FMUL           R3, R6   # 0x26b4
        MOVI48           R5, 1056964608   # 0x26b6
        FNEG_F0          R6, R4, R0, R0   # 0x26bc
        FFMA_F0          R6, R6, R3, R5   # 0x26c0
        FFMA_ACC_F0      R4, R4, R6   # 0x26c4
        FNEG_F0          R9, R4, R0, R0   # 0x26c6
        FFMA_ACC_F0      R0, R9, R4   # 0x26ca
        FFMA_ACC_F0      R3, R3, R6   # 0x26cc
        FFMA_F0          R6, R0, R3, R4   # 0x26ce
        LD_LOCAL         R0, 88   # 0x26d2
        FABS_F0          R0, R0, R0, R0   # 0x26d6
        MOVI48           R3, 1036831949   # 0x26da
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x26e0
        SEL              R3, 0, R14, R12, R0   # 0x26e4
        SEL              R4, 0, R12, R14, R0   # 0x26e8
        ST_LOCAL         R10, 112   # 0x26ec
        FMUL             R0, R4, R10, R0   # 0x26f0
        LD_LOCAL         R12, 68   # 0x26f4
        FMUL             R9, R3, R12, R0   # 0x26f8
        FSUB             R5, R9, R0, R0   # 0x26fc
        ST_LOCAL         R5, 20   # 0x2700
        LD_LOCAL         R0, 116   # 0x2704
        C_FMUL           R3, R0   # 0x2708
        FMUL             R9, R10, R14, R0   # 0x270a
        FSUB             R3, R9, R3, R0   # 0x270e
        ST_LOCAL         R3, 16   # 0x2712
        C_FMUL           R4, R0   # 0x2716
        FMUL             R9, R12, R14, R0   # 0x2718
        FSUB             R0, R4, R9, R0   # 0x271c
        ST_LOCAL         R0, 12   # 0x2720
        FMUL             R9, R0, R0, R0   # 0x2724
        FFMA_ACC_F0      R9, R3, R3   # 0x2728
        FFMA_ACC_F0      R9, R5, R5   # 0x272a
        FMUL             R10, R9, R7, R0   # 0x272c
        MOVI48           R3, 8388608   # 0x2730
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x2736
        SEL              R10, 0, R10, R9, R0   # 0x273a
        MOVI             R0, 0   # 0x273e
        SEL              R12, 0, R13, R0, R0   # 0x2742
        SHRI             R13, R10, 23   # 0x2746
        SUB              R12, R13, R12, R0   # 0x274a
        MOVI48           R0, 8388607   # 0x274e
        AND              R13, R10, R0, R0   # 0x2754
        ADDI             R10, R12, -127   # 0x2758
        ANDI             R12, R10, 1   # 0x275c
        SHLI             R12, R12, 23   # 0x2760
        C_OR             R12, R13   # 0x2764
        MOVI48           R4, 1065353216   # 0x2766
        C_ADD            R12, R4   # 0x276c
        RSQRT_F32        R13, R12, R0, R0   # 0x276e
        FMUL             R14, R12, R13, R0   # 0x2772
        MOVI48           R5, 1056964608   # 0x2776
        C_FMUL           R13, R5   # 0x277c
        FNEG_F0          R4, R14, R0, R0   # 0x277e
        FFMA_F0          R4, R4, R13, R5   # 0x2782
        FFMA_ACC_F0      R14, R14, R4   # 0x2786
        FNEG_F0          R7, R14, R0, R0   # 0x2788
        FFMA_F0          R7, R7, R14, R12   # 0x278c
        FFMA_F0          R4, R13, R4, R13   # 0x2790
        FFMA_F0          R4, R7, R4, R14   # 0x2794
        ANDI             R5, R11, 1022   # 0x2798
        SHLI             R5, R5, 22   # 0x279c
        C_ADD            R5, R6   # 0x27a0
        MOVI48           R12, 2139095040   # 0x27a2
        SETP_EQ_NP       P0, R0, R8, R12   # 0x27a8
        MOV_P            R5, 0, R8, R0, R0   # 0x27ac
        MOVI48           R6, 2147483647   # 0x27b0
        AND              R11, R8, R6, R0   # 0x27b6
        ST_LOCAL         R11, 24   # 0x27ba
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x27be
        MOV_P            R5, 0, R8, R0, R0   # 0x27c2
        SETP_LT_NPI      P0, R0, R8, 0   # 0x27c6
        SEL              R7, 0, R6, R5, R0   # 0x27ca
        SETP_NE_NPI      P0, R0, R11, 0   # 0x27ce
        MOV_P            R5, 0, R7, R0, R0   # 0x27d2
        ANDI             R7, R10, 1022   # 0x27d6
        SHLI             R7, R7, 22   # 0x27da
        ADD              R8, R4, R7, R0   # 0x27de
        SETP_EQ_NP       P0, R0, R9, R12   # 0x27e2
        MOV_P            R8, 0, R9, R0, R0   # 0x27e6
        AND              R4, R9, R6, R0   # 0x27ea
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x27ee
        MOV_P            R8, 0, R9, R0, R0   # 0x27f2
        SETP_LT_NPI      P0, R0, R9, 0   # 0x27f6
        SEL              R7, 0, R6, R8, R0   # 0x27fa
        SETP_NE_NPI      P0, R0, R4, 0   # 0x27fe
        MOV_P            R8, 0, R7, R0, R0   # 0x2802
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x2806
        MOV_P            R8, 0, R6, R0, R0   # 0x280a
        AND              R9, R8, R6, R0   # 0x280e
        MOVI48           R4, 1266679808   # 0x2812
        FMUL             R4, R9, R4, R0   # 0x2818
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x281c
        SEL              R12, 0, R4, R9, R0   # 0x2820
        AND              R4, R12, R0, R0   # 0x2824
        MOVI48           R11, 8388607   # 0x2828
        MOVI48           R0, 1065353216   # 0x282e
        C_OR             R4, R0   # 0x2834
        RCP_F32          R7, R4, R0, R0   # 0x2836
        FNEG_F0          R10, R4, R0, R0   # 0x283a
        FFMA_F0          R13, R10, R7, R0   # 0x283e
        FFMA_ACC_F0      R7, R7, R13   # 0x2842
        FFMA_F0          R13, R10, R7, R0   # 0x2844
        FFMA_ACC_F0      R7, R7, R13   # 0x2848
        FFMA_F0          R13, R10, R7, R0   # 0x284a
        FFMA_ACC_F0      R7, R13, R7   # 0x284e
        ADDI             R13, R7, -1   # 0x2850
        FSUB             R14, R7, R13, R0   # 0x2854
        MOVI48           R3, 1056964608   # 0x2858
        C_FMUL           R14, R3   # 0x285e
        FFMA_ACC_F0      R0, R10, R7   # 0x2860
        FFMA_F0          R4, R4, R14, R0   # 0x2862
        ANDI             R14, R7, 1   # 0x2866
        SETP_NE_NPI      P1, R0, R14, 0   # 0x286a
        SEL              R14, 1, R13, R7, R0   # 0x286e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x2872
        SEL              R6, 2, R14, R7, R0   # 0x2876
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x287a
        MOV_P            R6, 2, R13, R0, R0   # 0x287e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x2882
        SEL              R4, 2, R6, R7, R0   # 0x2886
        ADDI             R6, R7, 1   # 0x288a
        FSUB             R7, R6, R7, R0   # 0x288e
        SEL              R13, 1, R6, R4, R0   # 0x2892
        C_FMUL           R7, R3   # 0x2896
        FFMA_F0          R7, R10, R7, R0   # 0x2898
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x289c
        MOVI             R14, 0   # 0x28a0
        SEL              R13, 1, R13, R4, R0   # 0x28a4
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x28a8
        MOV_P            R13, 1, R6, R0, R0   # 0x28ac
        SETP_LT_F_NP     P1, R0, R14, R0   # 0x28b0
        MOV_P            R4, 1, R13, R0, R0   # 0x28b4
        SHRI             R0, R12, 23   # 0x28b8
        MOVI             R7, 24   # 0x28bc
        MOVI             R3, 0   # 0x28c0
        SEL              R6, 0, R7, R3, R0   # 0x28c4
        SUB              R0, R6, R0, R0   # 0x28c8
        SHRI             R6, R4, 23   # 0x28cc
        ADD              R12, R6, R0, R0   # 0x28d0
        MOVI48           R0, 4294967170   # 0x28d4
        C_SUB            R0, R12   # 0x28da
        SETP_LT_NP       P0, R0, R7, R0   # 0x28dc
        ST_PRED_LOCAL    1, 192   # 0x28e0
        MOV_P            R0, 0, R7, R0, R0   # 0x28e4
        MOVI             R3, 1   # 0x28e8
        SHL              R6, R3, R0, R0   # 0x28ec
        ADDI             R6, R6, -1   # 0x28f0
        MOVI48           R7, 1065353216   # 0x28f4
        FFMA_ACC_F0      R7, R10, R4   # 0x28fa
        C_AND            R4, R11   # 0x28fc
        MOVI48           R10, 8388608   # 0x28fe
        C_OR             R10, R4   # 0x2904
        C_AND            R6, R10   # 0x2906
        C_SHR            R10, R0   # 0x2908
        ADDI             R0, R0, -1   # 0x290a
        SHL              R0, R3, R0, R0   # 0x290e
        SETP_LT_U_NP     P0, R0, R0, R6   # 0x2912
        ST_PRED_LOCAL    1, 196   # 0x2916
        SETP_EQ_NP       P2, R0, R6, R0   # 0x291a
        SHLI             R0, R12, 23   # 0x291e
        C_OR             R0, R4   # 0x2922
        ANDI             R4, R10, 1   # 0x2924
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2928
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x292c
        PAND             P0, 1, 0   # 0x2930
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x2932
        POR              P0, 1, 0   # 0x2936
        PAND             P0, 2, 0   # 0x2938
        LD_PRED_LOCAL    2, 192   # 0x293a
        POR              P0, 1, 0   # 0x293e
        ADDI_P           R10, 0, R10, 1   # 0x2940
        MOVI             R6, 0   # 0x2944
        LD_PRED_LOCAL    1, 192   # 0x2948
        MOV_P            R10, 0, R6, R0, R0   # 0x294c
        MOVI48           R4, 1065353216   # 0x2950
        C_ADD            R0, R4   # 0x2956
        MOVI48           R3, 4294967169   # 0x2958
        SETP_LT_NP       P0, R0, R3, R12   # 0x295e
        MOV_P            R10, 0, R0, R0, R0   # 0x2962
        MOVI             R0, 127   # 0x2966
        SETP_LT_NP       P0, R0, R0, R12   # 0x296a
        MOVI48           R4, 2139095040   # 0x296e
        MOV_P            R10, 0, R4, R0, R0   # 0x2974
        SETP_EQ_NP       P0, R0, R9, R4   # 0x2978
        MOV_P            R10, 0, R6, R0, R0   # 0x297c
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2980
        MOV_P            R10, 0, R4, R0, R0   # 0x2984
        MOVI48           R0, 2147483648   # 0x2988
        C_AND            R0, R8   # 0x298e
        C_OR             R0, R10   # 0x2990
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x2992
        MOVI48           R13, 2147483647   # 0x2996
        MOV_P            R0, 0, R13, R0, R0   # 0x299c
        LD_LOCAL         R3, 20   # 0x29a0
        C_FMUL           R3, R0   # 0x29a4
        LD_LOCAL         R12, 16   # 0x29a6
        C_FMUL           R12, R0   # 0x29aa
        LD_LOCAL         R4, 12   # 0x29ac
        C_FMUL           R0, R4   # 0x29b0
        LD_LOCAL         R10, 68   # 0x29b2
        FMUL             R4, R10, R0, R0   # 0x29b6
        LD_LOCAL         R7, 112   # 0x29ba
        FMUL             R6, R7, R12, R0   # 0x29be
        FSUB             R4, R6, R4, R0   # 0x29c2
        FMUL             R6, R7, R3, R0   # 0x29c6
        C_MOV            R9, R7   # 0x29ca
        LD_LOCAL         R11, 116   # 0x29cc
        FMUL             R7, R11, R0, R0   # 0x29d0
        FSUB             R6, R7, R6, R0   # 0x29d4
        FMUL             R7, R11, R12, R0   # 0x29d8
        FMUL             R8, R10, R3, R0   # 0x29dc
        FSUB             R7, R8, R7, R0   # 0x29e0
        C_FMUL           R3, R2   # 0x29e4
        C_FMUL           R12, R2   # 0x29e6
        C_FMUL           R0, R2   # 0x29e8
        FFMA_ACC_F0      R0, R7, R1   # 0x29ea
        FFMA_F0          R2, R6, R1, R12   # 0x29ec
        FFMA_F0          R1, R4, R1, R3   # 0x29f0
        MOVI48           R3, 953267991   # 0x29f4
        LD_LOCAL         R4, 56   # 0x29fa
        FFMA_ACC_F0      R4, R11, R3   # 0x29fe
        ST_LOCAL         R4, 12   # 0x2a00
        LD_LOCAL         R4, 48   # 0x2a04
        FFMA_ACC_F0      R4, R10, R3   # 0x2a08
        ST_LOCAL         R4, 16   # 0x2a0a
        LD_LOCAL         R4, 44   # 0x2a0e
        FFMA_F0          R3, R9, R3, R4   # 0x2a12
        ST_LOCAL         R3, 20   # 0x2a16
        LD_LOCAL         R3, 24   # 0x2a1a
        MOVI48           R4, 2139095040   # 0x2a1e
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2a24
        MOV_P            R5, 0, R13, R0, R0   # 0x2a28
        FFMA_F0          R12, R11, R5, R1   # 0x2a2c
        MOVI             R11, 0   # 0x2a30
        FFMA_ACC_F0      R2, R10, R5   # 0x2a34
        ST_LOCAL         R2, 32   # 0x2a36
        FFMA_ACC_F0      R0, R9, R5   # 0x2a3a
        ST_LOCAL         R0, 28   # 0x2a3c
        FMUL             R1, R0, R0, R0   # 0x2a40
        FFMA_ACC_F0      R1, R2, R2   # 0x2a44
        FFMA_F0          R2, R12, R12, R1   # 0x2a46
        MOVI48           R10, 1266679808   # 0x2a4a
        FMUL             R1, R2, R10, R0   # 0x2a50
        MOVI48           R8, 8388608   # 0x2a54
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x2a5a
        SEL              R1, 0, R1, R2, R0   # 0x2a5e
        MOVI             R0, 24   # 0x2a62
        SEL              R3, 0, R0, R11, R0   # 0x2a66
        SHRI             R4, R1, 23   # 0x2a6a
        SUB              R3, R4, R3, R0   # 0x2a6e
        MOVI48           R9, 8388607   # 0x2a72
        C_AND            R1, R9   # 0x2a78
        ADDI             R3, R3, -127   # 0x2a7a
        ANDI             R4, R3, 1   # 0x2a7e
        SHLI             R4, R4, 23   # 0x2a82
        C_OR             R1, R4   # 0x2a86
        MOVI48           R0, 1065353216   # 0x2a88
        C_ADD            R1, R0   # 0x2a8e
        RSQRT_F32        R4, R1, R0, R0   # 0x2a90
        FMUL             R5, R1, R4, R0   # 0x2a94
        MOVI48           R0, 1056964608   # 0x2a98
        C_FMUL           R4, R0   # 0x2a9e
        FNEG_F0          R6, R5, R0, R0   # 0x2aa0
        FFMA_F0          R6, R6, R4, R0   # 0x2aa4
        FFMA_ACC_F0      R5, R5, R6   # 0x2aa8
        FNEG_F0          R7, R5, R0, R0   # 0x2aaa
        FFMA_ACC_F0      R1, R7, R5   # 0x2aae
        FFMA_ACC_F0      R4, R4, R6   # 0x2ab0
        FFMA_F0          R1, R1, R4, R5   # 0x2ab2
        ANDI             R3, R3, 1022   # 0x2ab6
        SHLI             R3, R3, 22   # 0x2aba
        C_ADD            R1, R3   # 0x2abe
        MOVI48           R6, 2139095040   # 0x2ac0
        SETP_EQ_NP       P0, R0, R2, R6   # 0x2ac6
        MOV_P            R1, 0, R2, R0, R0   # 0x2aca
        MOVI48           R5, 2147483647   # 0x2ace
        AND              R3, R2, R5, R0   # 0x2ad4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2ad8
        MOV_P            R1, 0, R2, R0, R0   # 0x2adc
        SETP_LT_NPI      P0, R0, R2, 0   # 0x2ae0
        SEL              R2, 0, R5, R1, R0   # 0x2ae4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2ae8
        MOV_P            R1, 0, R2, R0, R0   # 0x2aec
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x2af0
        MOV_P            R1, 0, R5, R0, R0   # 0x2af4
        AND              R4, R1, R5, R0   # 0x2af8
        FMUL             R2, R4, R10, R0   # 0x2afc
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x2b00
        SEL              R6, 0, R2, R4, R0   # 0x2b04
        AND              R2, R6, R9, R0   # 0x2b08
        MOVI48           R9, 1065353216   # 0x2b0c
        C_OR             R2, R9   # 0x2b12
        RCP_F32          R3, R2, R0, R0   # 0x2b14
        FNEG_F0          R5, R2, R0, R0   # 0x2b18
        FFMA_F0          R7, R5, R3, R9   # 0x2b1c
        FFMA_ACC_F0      R3, R3, R7   # 0x2b20
        FFMA_F0          R7, R5, R3, R9   # 0x2b22
        FFMA_ACC_F0      R3, R3, R7   # 0x2b26
        FFMA_F0          R7, R5, R3, R9   # 0x2b28
        FFMA_ACC_F0      R3, R7, R3   # 0x2b2c
        ADDI             R7, R3, -1   # 0x2b2e
        FSUB             R8, R3, R7, R0   # 0x2b32
        C_FMUL           R8, R0   # 0x2b36
        FFMA_ACC_F0      R9, R5, R3   # 0x2b38
        MOVI48           R13, 1065353216   # 0x2b3a
        FFMA_F0          R2, R2, R8, R9   # 0x2b40
        ANDI             R8, R3, 1   # 0x2b44
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2b48
        SEL              R8, 1, R7, R3, R0   # 0x2b4c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2b50
        SEL              R8, 2, R8, R3, R0   # 0x2b54
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2b58
        MOV_P            R8, 2, R7, R0, R0   # 0x2b5c
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2b60
        SEL              R7, 2, R8, R3, R0   # 0x2b64
        ADDI             R2, R3, 1   # 0x2b68
        FSUB             R3, R2, R3, R0   # 0x2b6c
        C_FMUL           R3, R0   # 0x2b70
        SEL              R8, 1, R2, R7, R0   # 0x2b72
        FFMA_F0          R3, R5, R3, R9   # 0x2b76
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x2b7a
        SEL              R8, 1, R8, R7, R0   # 0x2b7e
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x2b82
        MOV_P            R8, 1, R2, R0, R0   # 0x2b86
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x2b8a
        MOV_P            R7, 1, R8, R0, R0   # 0x2b8e
        SHRI             R2, R6, 23   # 0x2b92
        MOVI             R0, 24   # 0x2b96
        SEL              R3, 0, R0, R11, R0   # 0x2b9a
        SUB              R2, R3, R2, R0   # 0x2b9e
        SHRI             R3, R7, 23   # 0x2ba2
        C_ADD            R2, R3   # 0x2ba6
        MOVI48           R3, 4294967170   # 0x2ba8
        C_SUB            R3, R2   # 0x2bae
        SETP_LT_NP       P0, R0, R0, R3   # 0x2bb0
        ST_PRED_LOCAL    1, 192   # 0x2bb4
        MOV_P            R3, 0, R0, R0, R0   # 0x2bb8
        FFMA_F0          R6, R5, R7, R13   # 0x2bbc
        MOVI48           R0, 8388607   # 0x2bc0
        C_AND            R7, R0   # 0x2bc6
        ADDI             R5, R3, -1   # 0x2bc8
        MOVI             R0, 1   # 0x2bcc
        SHL              R8, R0, R5, R0   # 0x2bd0
        SHL              R9, R0, R3, R0   # 0x2bd4
        MOVI48           R0, 8388608   # 0x2bd8
        OR               R10, R7, R0, R0   # 0x2bde
        SHR              R5, R10, R3, R0   # 0x2be2
        ADDI             R3, R9, -1   # 0x2be6
        C_AND            R3, R10   # 0x2bea
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2bec
        ST_PRED_LOCAL    1, 196   # 0x2bf0
        SETP_EQ_NP       P0, R0, R3, R8   # 0x2bf4
        ST_PRED_LOCAL    1, 200   # 0x2bf8
        SHLI             R3, R2, 23   # 0x2bfc
        C_OR             R3, R7   # 0x2c00
        ANDI             R7, R5, 1   # 0x2c02
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2c06
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x2c0a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x2c0e
        PAND             P0, 2, 0   # 0x2c12
        POR              P0, 1, 0   # 0x2c14
        LD_PRED_LOCAL    2, 196   # 0x2c16
        PAND             P0, 1, 0   # 0x2c1a
        C_ADD            R3, R13   # 0x2c1c
        LD_PRED_LOCAL    2, 192   # 0x2c1e
        POR              P0, 1, 0   # 0x2c22
        ADDI_P           R5, 0, R5, 1   # 0x2c24
        LD_PRED_LOCAL    1, 192   # 0x2c28
        MOV_P            R5, 0, R11, R0, R0   # 0x2c2c
        MOVI48           R0, 4294967169   # 0x2c30
        SETP_LT_NP       P0, R0, R0, R2   # 0x2c36
        LD_LOCAL         R6, 32   # 0x2c3a
        MOV_P            R5, 0, R3, R0, R0   # 0x2c3e
        MOVI             R0, 127   # 0x2c42
        SETP_LT_NP       P0, R0, R0, R2   # 0x2c46
        MOVI48           R0, 2139095040   # 0x2c4a
        MOV_P            R5, 0, R0, R0, R0   # 0x2c50
        SETP_EQ_NP       P0, R0, R4, R0   # 0x2c54
        MOV_P            R5, 0, R11, R0, R0   # 0x2c58
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x2c5c
        MOV_P            R5, 0, R0, R0, R0   # 0x2c60
        SETP_LT_U_NP     P0, R0, R0, R4   # 0x2c64
        MOVI48           R0, 2147483648   # 0x2c68
        C_AND            R1, R0   # 0x2c6e
        C_OR             R1, R5   # 0x2c70
        MOVI48           R0, 2147483647   # 0x2c72
        MOV_P            R1, 0, R0, R0, R0   # 0x2c78
        C_FMUL           R12, R1   # 0x2c7c
        ST_LOCAL         R12, 24   # 0x2c7e
        MOVI48           R12, 1065353216   # 0x2c82
        C_FMUL           R6, R1   # 0x2c88
        LD_LOCAL         R0, 28   # 0x2c8a
        C_FMUL           R1, R0   # 0x2c8e
        ST_LOCAL         R1, 28   # 0x2c90
        LD_LOCAL         R2, 96   # 0x2c94
        LD_LOCAL         R3, 100   # 0x2c98
        LD_LOCAL         R4, 104   # 0x2c9c
        LD_LOCAL         R0, 52   # 0x2ca0
        C_BRA            L2cfe   # 0x2ca4
L2ca6:  MOVI48           R0, 953267991   # 0x2ca6
        LD_LOCAL         R2, 56   # 0x2cac
        FFMA_ACC_F0      R2, R6, R0   # 0x2cb0
        ST_LOCAL         R2, 12   # 0x2cb2
        LD_LOCAL         R2, 48   # 0x2cb6
        LD_LOCAL         R3, 68   # 0x2cba
        FFMA_ACC_F0      R2, R3, R0   # 0x2cbe
        ST_LOCAL         R2, 16   # 0x2cc0
        LD_LOCAL         R2, 44   # 0x2cc4
        FFMA_F0          R0, R5, R0, R2   # 0x2cc8
        ST_LOCAL         R0, 20   # 0x2ccc
        MOVI48           R0, 3221225472   # 0x2cd0
        C_FMUL           R13, R0   # 0x2cd6
        LD_LOCAL         R0, 24   # 0x2cd8
        FFMA_ACC_F0      R0, R9, R13   # 0x2cdc
        ST_LOCAL         R0, 24   # 0x2cde
        LD_LOCAL         R6, 32   # 0x2ce2
        FFMA_ACC_F0      R6, R8, R13   # 0x2ce6
        FFMA_ACC_F0      R4, R7, R13   # 0x2ce8
        ST_LOCAL         R4, 28   # 0x2cea
        MOVI             R11, 0   # 0x2cee
        LD_LOCAL         R2, 96   # 0x2cf2
        LD_LOCAL         R3, 100   # 0x2cf6
        LD_LOCAL         R4, 104   # 0x2cfa
L2cfe:  LD_LOCAL         R1, 108   # 0x2cfe
        LD_LOCAL         R13, 64   # 0x2d02
        BRA              L3724   # 0x2d06
L2d0a:  ST_LOCAL         R2, 84   # 0x2d0a
        ST_LOCAL         R3, 80   # 0x2d0e
        LD_LOCAL         R2, 96   # 0x2d12
        LD_LOCAL         R3, 100   # 0x2d16
        LD_LOCAL         R4, 104   # 0x2d1a
        LD_LOCAL         R6, 32   # 0x2d1e
        LD_LOCAL         R1, 108   # 0x2d22
        BRA              L3724   # 0x2d26
L2d2a:  SETP_LT_F_NPI    P0, R0, R13, 0   # 0x2d2a
        MOVI48           R0, 1055100474   # 0x2d2e
        MOVI48           R2, 1074790400   # 0x2d34
        SEL              R0, 0, R0, R2, R0   # 0x2d3a
        ST_LOCAL         R0, 12   # 0x2d3e
        FMUL             R2, R4, R5, R0   # 0x2d42
        LD_LOCAL         R12, 32   # 0x2d46
        LD_LOCAL         R11, 68   # 0x2d4a
        FFMA_ACC_F0      R2, R12, R11   # 0x2d4e
        LD_LOCAL         R0, 24   # 0x2d50
        FFMA_F0          R1, R0, R6, R2   # 0x2d54
        MOVI48           R3, 3221225472   # 0x2d58
        ST_LOCAL         R13, 16   # 0x2d5e
        FMUL             R3, R13, R3, R0   # 0x2d62
        FFMA_F0          R2, R9, R3, R0   # 0x2d66
        ST_LOCAL         R2, 136   # 0x2d6a
        FFMA_F0          R2, R8, R3, R12   # 0x2d6e
        ST_LOCAL         R2, 140   # 0x2d72
        FFMA_F0          R2, R7, R3, R4   # 0x2d76
        ST_LOCAL         R2, 144   # 0x2d7a
        FMUL             R3, R1, R1, R0   # 0x2d7e
        MOVI48           R2, 1065353216   # 0x2d82
        FSUB             R3, R2, R3, R0   # 0x2d88
        LD_LOCAL         R0, 12   # 0x2d8c
        C_FMUL           R3, R0   # 0x2d90
        FSUB             R3, R2, R3, R0   # 0x2d92
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x2d96
        C_MOV            R2, R4   # 0x2d9a
        MOVI             R4, 24   # 0x2d9c
        ST_LOCAL         R3, 40   # 0x2da0
        BRA_PRED         0, L3416   # 0x2da4
        ST_LOCAL         R6, 116   # 0x2da8
        ST_LOCAL         R5, 112   # 0x2dac
        LD_LOCAL         R0, 64   # 0x2db0
        LD_LOCAL         R0, 52   # 0x2db4
        ST_LOCAL         R0, 52   # 0x2db8
        ST_LOCAL         R1, 12   # 0x2dbc
        MOVI48           R0, 1266679808   # 0x2dc0
        FMUL             R0, R3, R0, R0   # 0x2dc6
        MOVI48           R5, 8388608   # 0x2dca
        C_MOV            R11, R3   # 0x2dd0
        SETP_LT_U_NP     P0, R0, R11, R5   # 0x2dd2
        SEL              R0, 0, R0, R11, R0   # 0x2dd6
        SEL              R3, 0, R4, R14, R0   # 0x2dda
        MOVI             R12, 24   # 0x2dde
        SHRI             R4, R0, 23   # 0x2de2
        SUB              R3, R4, R3, R0   # 0x2de6
        MOVI48           R4, 8388607   # 0x2dea
        C_AND            R0, R4   # 0x2df0
        ADDI             R3, R3, -127   # 0x2df2
        ANDI             R4, R3, 1   # 0x2df6
        SHLI             R4, R4, 23   # 0x2dfa
        C_OR             R0, R4   # 0x2dfe
        MOVI48           R1, 1065353216   # 0x2e00
        C_ADD            R0, R1   # 0x2e06
        RSQRT_F32        R4, R0, R0, R0   # 0x2e08
        FMUL             R5, R0, R4, R0   # 0x2e0c
        MOVI48           R6, 1056964608   # 0x2e10
        C_FMUL           R4, R6   # 0x2e16
        MOVI48           R1, 1056964608   # 0x2e18
        FNEG_F0          R6, R5, R0, R0   # 0x2e1e
        FFMA_F0          R6, R6, R4, R1   # 0x2e22
        FFMA_ACC_F0      R5, R5, R6   # 0x2e26
        C_MOV            R13, R7   # 0x2e28
        FNEG_F0          R7, R5, R0, R0   # 0x2e2a
        FFMA_ACC_F0      R0, R7, R5   # 0x2e2e
        FFMA_ACC_F0      R4, R4, R6   # 0x2e30
        FFMA_F0          R0, R0, R4, R5   # 0x2e32
        ANDI             R3, R3, 1022   # 0x2e36
        SHLI             R3, R3, 22   # 0x2e3a
        C_ADD            R0, R3   # 0x2e3e
        SETP_EQ_NP       P0, R0, R11, R10   # 0x2e40
        MOV_P            R0, 0, R11, R0, R0   # 0x2e44
        MOVI48           R6, 2147483647   # 0x2e48
        AND              R3, R11, R6, R0   # 0x2e4e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2e52
        MOV_P            R0, 0, R11, R0, R0   # 0x2e56
        SETP_LT_NPI      P0, R0, R11, 0   # 0x2e5a
        SEL              R4, 0, R6, R0, R0   # 0x2e5e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2e62
        MOV_P            R0, 0, R4, R0, R0   # 0x2e66
        LD_LOCAL         R1, 16   # 0x2e6a
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2e6e
        MOVI48           R1, 1059760811   # 0x2e72
        MOVI48           R4, 1069547520   # 0x2e78
        SEL              R1, 0, R1, R4, R0   # 0x2e7e
        POR              P1, 0, 0   # 0x2e82
        ST_PRED_LOCAL    2, 188   # 0x2e84
        SETP_LT_U_NP     P0, R0, R10, R3   # 0x2e88
        MOV_P            R0, 0, R6, R0, R0   # 0x2e8c
        C_FMUL           R2, R1   # 0x2e90
        LD_LOCAL         R4, 32   # 0x2e92
        C_FMUL           R4, R1   # 0x2e96
        LD_LOCAL         R5, 24   # 0x2e98
        C_FMUL           R5, R1   # 0x2e9c
        LD_LOCAL         R3, 12   # 0x2e9e
        C_FMUL           R1, R3   # 0x2ea2
        C_FADD           R1, R0   # 0x2ea4
        FNEG_F0          R0, R1, R0, R0   # 0x2ea6
        MOV_P            R0, 1, R1, R0, R0   # 0x2eaa
        FMUL             R1, R9, R0, R0   # 0x2eae
        FSUB             R5, R5, R1, R0   # 0x2eb2
        ST_LOCAL         R5, 16   # 0x2eb6
        FMUL             R1, R8, R0, R0   # 0x2eba
        FSUB             R3, R4, R1, R0   # 0x2ebe
        C_FMUL           R0, R13   # 0x2ec2
        FSUB             R4, R2, R0, R0   # 0x2ec4
        FMUL             R0, R4, R4, R0   # 0x2ec8
        FFMA_ACC_F0      R0, R3, R3   # 0x2ecc
        FFMA_F0          R5, R5, R5, R0   # 0x2ece
        MOVI48           R11, 1266679808   # 0x2ed2
        FMUL             R0, R5, R11, R0   # 0x2ed8
        MOVI48           R13, 8388608   # 0x2edc
        SETP_LT_U_NP     P0, R0, R5, R13   # 0x2ee2
        SEL              R0, 0, R0, R5, R0   # 0x2ee6
        SEL              R6, 0, R12, R14, R0   # 0x2eea
        SHRI             R7, R0, 23   # 0x2eee
        SUB              R6, R7, R6, R0   # 0x2ef2
        MOVI48           R12, 8388607   # 0x2ef6
        C_AND            R0, R12   # 0x2efc
        ADDI             R6, R6, -127   # 0x2efe
        ANDI             R7, R6, 1   # 0x2f02
        SHLI             R7, R7, 23   # 0x2f06
        C_OR             R0, R7   # 0x2f0a
        MOVI48           R1, 1065353216   # 0x2f0c
        C_ADD            R0, R1   # 0x2f12
        RSQRT_F32        R7, R0, R0, R0   # 0x2f14
        FMUL             R8, R0, R7, R0   # 0x2f18
        MOVI48           R1, 1056964608   # 0x2f1c
        C_FMUL           R7, R1   # 0x2f22
        FNEG_F0          R9, R8, R0, R0   # 0x2f24
        FFMA_F0          R9, R9, R7, R1   # 0x2f28
        FFMA_ACC_F0      R8, R8, R9   # 0x2f2c
        MOVI48           R2, 2139095040   # 0x2f2e
        FNEG_F0          R10, R8, R0, R0   # 0x2f34
        FFMA_ACC_F0      R0, R10, R8   # 0x2f38
        FFMA_ACC_F0      R7, R7, R9   # 0x2f3a
        FFMA_F0          R0, R0, R7, R8   # 0x2f3c
        ANDI             R6, R6, 1022   # 0x2f40
        SHLI             R6, R6, 22   # 0x2f44
        C_ADD            R0, R6   # 0x2f48
        SETP_EQ_NP       P0, R0, R5, R2   # 0x2f4a
        MOV_P            R0, 0, R5, R0, R0   # 0x2f4e
        MOVI48           R1, 2147483647   # 0x2f52
        AND              R6, R5, R1, R0   # 0x2f58
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2f5c
        MOV_P            R0, 0, R5, R0, R0   # 0x2f60
        SETP_LT_NPI      P0, R0, R5, 0   # 0x2f64
        SEL              R5, 0, R1, R0, R0   # 0x2f68
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2f6c
        MOV_P            R0, 0, R5, R0, R0   # 0x2f70
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x2f74
        MOV_P            R0, 0, R1, R0, R0   # 0x2f78
        AND              R5, R0, R1, R0   # 0x2f7c
        FMUL             R6, R5, R11, R0   # 0x2f80
        SETP_LT_U_NP     P1, R0, R5, R13   # 0x2f84
        SEL              R8, 1, R6, R5, R0   # 0x2f88
        AND              R6, R8, R12, R0   # 0x2f8c
        MOVI48           R1, 1065353216   # 0x2f90
        OR               R7, R6, R1, R0   # 0x2f96
        RCP_F32          R9, R7, R0, R0   # 0x2f9a
        FNEG_F0          R6, R7, R0, R0   # 0x2f9e
        FFMA_F0          R10, R6, R9, R1   # 0x2fa2
        FFMA_ACC_F0      R9, R9, R10   # 0x2fa6
        FFMA_F0          R10, R6, R9, R1   # 0x2fa8
        FFMA_ACC_F0      R9, R9, R10   # 0x2fac
        FFMA_F0          R10, R6, R9, R1   # 0x2fae
        FFMA_F0          R10, R10, R9, R9   # 0x2fb2
        ADDI             R9, R10, -1   # 0x2fb6
        FSUB             R11, R10, R9, R0   # 0x2fba
        MOVI48           R1, 1056964608   # 0x2fbe
        C_FMUL           R11, R1   # 0x2fc4
        MOVI48           R1, 1065353216   # 0x2fc6
        FFMA_F0          R12, R6, R10, R1   # 0x2fcc
        FFMA_F0          R7, R7, R11, R12   # 0x2fd0
        ANDI             R11, R10, 1   # 0x2fd4
        SETP_NE_NPI      P2, R0, R11, 0   # 0x2fd8
        SEL              R11, 2, R9, R10, R0   # 0x2fdc
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x2fe0
        SEL              R11, 0, R11, R10, R0   # 0x2fe4
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x2fe8
        MOV_P            R11, 0, R9, R0, R0   # 0x2fec
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x2ff0
        SEL              R9, 0, R11, R10, R0   # 0x2ff4
        ADDI             R7, R10, 1   # 0x2ff8
        FSUB             R10, R7, R10, R0   # 0x2ffc
        SEL              R11, 2, R7, R9, R0   # 0x3000
        MOVI48           R1, 1056964608   # 0x3004
        C_FMUL           R10, R1   # 0x300a
        FFMA_F0          R10, R6, R10, R12   # 0x300c
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x3010
        SEL              R11, 0, R11, R9, R0   # 0x3014
        SETP_LT_F_NP     P0, R0, R14, R10   # 0x3018
        MOV_P            R11, 0, R7, R0, R0   # 0x301c
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x3020
        MOV_P            R9, 0, R11, R0, R0   # 0x3024
        SHRI             R7, R8, 23   # 0x3028
        MOVI             R11, 24   # 0x302c
        SEL              R8, 1, R11, R14, R0   # 0x3030
        SUB              R7, R8, R7, R0   # 0x3034
        SHRI             R8, R9, 23   # 0x3038
        ADD              R10, R8, R7, R0   # 0x303c
        MOVI48           R1, 4294967170   # 0x3040
        SUB              R7, R1, R10, R0   # 0x3046
        SETP_LT_NP       P0, R0, R11, R7   # 0x304a
        ST_PRED_LOCAL    1, 196   # 0x304e
        MOVI             R1, 24   # 0x3052
        MOV_P            R7, 0, R1, R0, R0   # 0x3056
        ADDI             R8, R7, -1   # 0x305a
        MOVI             R1, 1   # 0x305e
        SHL              R11, R1, R8, R0   # 0x3062
        SHL              R12, R1, R7, R0   # 0x3066
        MOVI48           R1, 8388607   # 0x306a
        AND              R13, R9, R1, R0   # 0x3070
        MOVI48           R1, 8388608   # 0x3074
        OR               R14, R13, R1, R0   # 0x307a
        SHR              R8, R14, R7, R0   # 0x307e
        ADDI             R7, R12, -1   # 0x3082
        C_AND            R7, R14   # 0x3086
        MOVI             R14, 0   # 0x3088
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x308c
        ST_PRED_LOCAL    1, 200   # 0x3090
        MOVI48           R12, 1065353216   # 0x3094
        SETP_EQ_NP       P0, R0, R7, R11   # 0x309a
        ST_PRED_LOCAL    1, 204   # 0x309e
        SHLI             R7, R10, 23   # 0x30a2
        C_OR             R7, R13   # 0x30a6
        FFMA_F0          R6, R6, R9, R12   # 0x30a8
        ANDI             R9, R8, 1   # 0x30ac
        SETP_NE_NPI      P0, R0, R9, 0   # 0x30b0
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x30b4
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x30b8
        PAND             P0, 2, 0   # 0x30bc
        POR              P0, 1, 0   # 0x30be
        LD_PRED_LOCAL    2, 200   # 0x30c0
        PAND             P0, 1, 0   # 0x30c4
        ADD              R6, R7, R12, R0   # 0x30c6
        LD_PRED_LOCAL    2, 196   # 0x30ca
        POR              P0, 1, 0   # 0x30ce
        ADDI_P           R8, 0, R8, 1   # 0x30d0
        LD_PRED_LOCAL    1, 196   # 0x30d4
        MOV_P            R8, 0, R14, R0, R0   # 0x30d8
        MOVI48           R1, 4294967169   # 0x30dc
        SETP_LT_NP       P0, R0, R1, R10   # 0x30e2
        MOV_P            R8, 0, R6, R0, R0   # 0x30e6
        MOVI             R1, 127   # 0x30ea
        SETP_LT_NP       P0, R0, R1, R10   # 0x30ee
        MOV_P            R8, 0, R2, R0, R0   # 0x30f2
        SETP_EQ_NP       P0, R0, R5, R2   # 0x30f6
        MOV_P            R8, 0, R14, R0, R0   # 0x30fa
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x30fe
        MOV_P            R8, 0, R2, R0, R0   # 0x3102
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x3106
        MOVI48           R1, 2147483648   # 0x310a
        C_AND            R0, R1   # 0x3110
        C_OR             R0, R8   # 0x3112
        MOVI48           R1, 2147483647   # 0x3114
        MOV_P            R0, 0, R1, R0, R0   # 0x311a
        C_FMUL           R3, R0   # 0x311e
        C_FMUL           R4, R0   # 0x3120
        ST_LOCAL         R4, 24   # 0x3122
        LD_LOCAL         R1, 88   # 0x3126
        FMUL             R5, R1, R4, R0   # 0x312a
        C_MOV            R4, R3   # 0x312e
        LD_LOCAL         R1, 92   # 0x3130
        FFMA_ACC_F0      R5, R3, R1   # 0x3134
        LD_LOCAL         R1, 16   # 0x3136
        C_FMUL           R0, R1   # 0x313a
        LD_LOCAL         R1, 72   # 0x313c
        FFMA_F0          R3, R0, R1, R5   # 0x3140
        LD_LOCAL         R1, 12   # 0x3144
        FNEG_F0          R2, R1, R0, R0   # 0x3148
        LD_PRED_LOCAL    1, 192   # 0x314c
        MOV_P            R3, 0, R2, R0, R0   # 0x3150
        LD_LOCAL         R1, 132   # 0x3154
        SHLI             R2, R1, 13   # 0x3158
        C_XOR            R2, R1   # 0x315c
        SHRI             R5, R2, 17   # 0x315e
        C_XOR            R2, R5   # 0x3162
        SHLI             R5, R2, 5   # 0x3164
        XOR              R1, R5, R2, R0   # 0x3168
        ST_LOCAL         R1, 132   # 0x316c
        SHRI             R2, R1, 8   # 0x3170
        CVT_F32_U32      R2, R2, R0, R0   # 0x3174
        MOVI48           R1, 864026624   # 0x3178
        C_FMUL           R2, R1   # 0x317e
        FSUB             R3, R12, R3, R0   # 0x3180
        FMUL             R5, R3, R3, R0   # 0x3184
        MOVI48           R1, 1064682127   # 0x3188
        FMUL             R6, R5, R1, R0   # 0x318e
        C_FMUL           R5, R6   # 0x3192
        C_FMUL           R5, R3   # 0x3194
        MOVI48           R1, 1025758986   # 0x3196
        C_FADD           R5, R1   # 0x319c
        MOVI48           R1, 1056964608   # 0x319e
        FMUL             R6, R5, R1, R0   # 0x31a4
        MOVI48           R1, 1048576000   # 0x31a8
        C_FADD           R6, R1   # 0x31ae
        SETP_LT_F_NP     P0, R0, R2, R6   # 0x31b0
        BRA_PRED         4, L3466   # 0x31b4
        MOVI48           R0, 953267991   # 0x31b8
        LD_LOCAL         R1, 56   # 0x31be
        LD_LOCAL         R2, 116   # 0x31c2
        FFMA_ACC_F0      R1, R2, R0   # 0x31c6
        ST_LOCAL         R1, 12   # 0x31c8
        LD_LOCAL         R1, 48   # 0x31cc
        LD_LOCAL         R2, 68   # 0x31d0
        FFMA_ACC_F0      R1, R2, R0   # 0x31d4
        ST_LOCAL         R1, 16   # 0x31d6
        LD_LOCAL         R1, 44   # 0x31da
        LD_LOCAL         R2, 112   # 0x31de
        FFMA_F0          R0, R2, R0, R1   # 0x31e2
        ST_LOCAL         R0, 20   # 0x31e6
        FABS_F0          R1, R6, R0, R0   # 0x31ea
        MOVI48           R8, 1266679808   # 0x31ee
        C_FMUL           R1, R8   # 0x31f4
        MOVI48           R0, 2147483647   # 0x31f6
        C_AND            R0, R6   # 0x31fc
        MOVI48           R9, 2147483647   # 0x31fe
        MOVI48           R2, 8388608   # 0x3204
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x320a
        ST_PRED_LOCAL    1, 192   # 0x320e
        MOVI48           R11, 8388608   # 0x3212
        SEL              R7, 0, R1, R0, R0   # 0x3218
        MOVI48           R1, 8388607   # 0x321c
        C_AND            R1, R7   # 0x3222
        MOVI48           R13, 8388607   # 0x3224
        OR               R2, R1, R12, R0   # 0x322a
        RCP_F32          R1, R2, R0, R0   # 0x322e
        FNEG_F0          R4, R2, R0, R0   # 0x3232
        FFMA_F0          R3, R4, R1, R12   # 0x3236
        FFMA_ACC_F0      R1, R1, R3   # 0x323a
        FABS_F0          R3, R5, R0, R0   # 0x323c
        C_FMUL           R3, R8   # 0x3240
        FFMA_F0          R8, R4, R1, R12   # 0x3242
        FFMA_F0          R10, R1, R8, R1   # 0x3246
        AND              R1, R5, R9, R0   # 0x324a
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x324e
        SEL              R9, 1, R3, R1, R0   # 0x3252
        AND              R3, R9, R13, R0   # 0x3256
        OR               R8, R3, R12, R0   # 0x325a
        FMUL             R3, R8, R10, R0   # 0x325e
        FFMA_F0          R11, R4, R3, R8   # 0x3262
        FFMA_ACC_F0      R3, R11, R10   # 0x3266
        ADDI             R10, R3, -1   # 0x3268
        FSUB             R11, R3, R10, R0   # 0x326c
        MOVI48           R12, 1056964608   # 0x3270
        C_FMUL           R11, R12   # 0x3276
        FFMA_F0          R12, R4, R3, R8   # 0x3278
        FFMA_F0          R2, R2, R11, R12   # 0x327c
        ANDI             R11, R3, 1   # 0x3280
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3284
        SEL              R11, 2, R10, R3, R0   # 0x3288
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x328c
        SEL              R11, 0, R11, R3, R0   # 0x3290
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3294
        MOV_P            R11, 0, R10, R0, R0   # 0x3298
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x329c
        SEL              R2, 0, R11, R3, R0   # 0x32a0
        ADDI             R10, R3, 1   # 0x32a4
        FSUB             R3, R10, R3, R0   # 0x32a8
        MOVI48           R11, 1056964608   # 0x32ac
        C_FMUL           R3, R11   # 0x32b2
        SEL              R11, 2, R10, R2, R0   # 0x32b4
        FFMA_F0          R3, R4, R3, R12   # 0x32b8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x32bc
        SEL              R11, 0, R11, R2, R0   # 0x32c0
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x32c4
        MOV_P            R11, 0, R10, R0, R0   # 0x32c8
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x32cc
        MOVI48           R12, 1065353216   # 0x32d0
        MOV_P            R2, 0, R11, R0, R0   # 0x32d6
        SHRI             R3, R7, 23   # 0x32da
        MOVI             R10, 24   # 0x32de
        LD_PRED_LOCAL    1, 192   # 0x32e2
        SEL              R7, 0, R10, R14, R0   # 0x32e6
        SUB              R3, R7, R3, R0   # 0x32ea
        SHRI             R7, R9, 23   # 0x32ee
        SEL              R9, 1, R10, R14, R0   # 0x32f2
        C_SUB            R7, R9   # 0x32f6
        C_ADD            R3, R7   # 0x32f8
        SHRI             R7, R2, 23   # 0x32fa
        C_ADD            R3, R7   # 0x32fe
        MOVI             R11, 1   # 0x3300
        SUB              R7, R11, R3, R0   # 0x3304
        SETP_LT_NP       P0, R0, R10, R7   # 0x3308
        ST_PRED_LOCAL    1, 192   # 0x330c
        MOV_P            R7, 0, R10, R0, R0   # 0x3310
        FFMA_F0          R4, R4, R2, R8   # 0x3314
        MOVI48           R8, 8388607   # 0x3318
        C_AND            R8, R2   # 0x331e
        ADDI             R2, R7, -1   # 0x3320
        SHL              R2, R11, R2, R0   # 0x3324
        SHL              R9, R11, R7, R0   # 0x3328
        ADDI             R9, R9, -1   # 0x332c
        MOVI48           R10, 8388608   # 0x3330
        C_OR             R10, R8   # 0x3336
        C_AND            R9, R10   # 0x3338
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x333a
        ST_PRED_LOCAL    1, 196   # 0x333e
        SETP_EQ_NP       P0, R0, R9, R2   # 0x3342
        ST_PRED_LOCAL    1, 200   # 0x3346
        SHR              R2, R10, R7, R0   # 0x334a
        ANDI             R7, R2, 1   # 0x334e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x3352
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x3356
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x335a
        PAND             P0, 2, 0   # 0x335e
        POR              P0, 1, 0   # 0x3360
        LD_PRED_LOCAL    2, 196   # 0x3362
        PAND             P0, 1, 0   # 0x3366
        ADDI             R3, R3, -127   # 0x3368
        SHLI             R4, R3, 23   # 0x336c
        C_OR             R4, R8   # 0x3370
        LD_PRED_LOCAL    2, 192   # 0x3372
        POR              P0, 1, 0   # 0x3376
        C_ADD            R4, R12   # 0x3378
        ADDI_P           R2, 0, R2, 1   # 0x337a
        LD_PRED_LOCAL    1, 192   # 0x337e
        MOV_P            R2, 0, R14, R0, R0   # 0x3382
        MOVI48           R7, 4294967169   # 0x3386
        SETP_LT_NP       P0, R0, R7, R3   # 0x338c
        MOV_P            R2, 0, R4, R0, R0   # 0x3390
        MOVI             R4, 127   # 0x3394
        SETP_LT_NP       P0, R0, R4, R3   # 0x3398
        MOVI48           R8, 2139095040   # 0x339c
        MOV_P            R2, 0, R8, R0, R0   # 0x33a2
        SETP_EQ_NP       P0, R0, R0, R8   # 0x33a6
        MOV_P            R2, 0, R14, R0, R0   # 0x33aa
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x33ae
        MOV_P            R2, 1, R14, R0, R0   # 0x33b2
        XOR              R3, R5, R6, R0   # 0x33b6
        MOVI48           R4, 2147483648   # 0x33ba
        C_AND            R3, R4   # 0x33c0
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x33c2
        MOV_P            R2, 1, R8, R0, R0   # 0x33c6
        SETP_EQ_NP       P1, R0, R1, R8   # 0x33ca
        MOV_P            R2, 1, R8, R0, R0   # 0x33ce
        OR               R7, R2, R3, R0   # 0x33d2
        MOVI48           R2, 2147483647   # 0x33d6
        SEL              R2, 0, R2, R7, R0   # 0x33dc
        MOV_P            R7, 1, R2, R0, R0   # 0x33e0
        OR               R2, R1, R0, R0   # 0x33e4
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x33e8
        SETP_LT_U_NP     P1, R0, R8, R0   # 0x33ec
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x33f0
        MOVI48           R0, 2147483647   # 0x33f4
        MOV_P            R7, 2, R0, R0, R0   # 0x33fa
        MOV_P            R7, 1, R0, R0, R0   # 0x33fe
        MOV_P            R7, 0, R0, R0, R0   # 0x3402
        LD_LOCAL         R5, 136   # 0x3406
        LD_LOCAL         R6, 140   # 0x340a
        LD_LOCAL         R8, 144   # 0x340e
        BRA              L36d2   # 0x3412
L3416:  MOVI48           R0, 953267991   # 0x3416
        LD_LOCAL         R1, 56   # 0x341c
        FFMA_ACC_F0      R1, R6, R0   # 0x3420
        ST_LOCAL         R1, 12   # 0x3422
        LD_LOCAL         R1, 48   # 0x3426
        FFMA_ACC_F0      R1, R11, R0   # 0x342a
        ST_LOCAL         R1, 16   # 0x342c
        LD_LOCAL         R1, 44   # 0x3430
        FFMA_F0          R0, R5, R0, R1   # 0x3434
        ST_LOCAL         R0, 20   # 0x3438
        MOVI             R11, 4   # 0x343c
        LD_LOCAL         R2, 96   # 0x3440
        LD_LOCAL         R3, 100   # 0x3444
        LD_LOCAL         R4, 104   # 0x3448
        MOVI48           R12, 1065353216   # 0x344c
        LD_LOCAL         R1, 108   # 0x3452
        LD_LOCAL         R5, 136   # 0x3456
        LD_LOCAL         R6, 140   # 0x345a
        LD_LOCAL         R8, 144   # 0x345e
        BRA              L3708   # 0x3462
L3466:  MOVI48           R1, 3100751639   # 0x3466
        LD_LOCAL         R2, 56   # 0x346c
        LD_LOCAL         R3, 116   # 0x3470
        FFMA_ACC_F0      R2, R3, R1   # 0x3474
        ST_LOCAL         R2, 12   # 0x3476
        LD_LOCAL         R2, 48   # 0x347a
        LD_LOCAL         R3, 68   # 0x347e
        FFMA_ACC_F0      R2, R3, R1   # 0x3482
        ST_LOCAL         R2, 16   # 0x3484
        LD_LOCAL         R2, 44   # 0x3488
        LD_LOCAL         R3, 112   # 0x348c
        FFMA_F0          R1, R3, R1, R2   # 0x3490
        ST_LOCAL         R1, 20   # 0x3494
        FSUB             R6, R12, R6, R0   # 0x3498
        ST_LOCAL         R6, 32   # 0x349c
        FABS_F0          R2, R6, R0, R0   # 0x34a0
        MOVI48           R1, 1266679808   # 0x34a4
        C_FMUL           R2, R1   # 0x34aa
        MOVI48           R3, 2147483647   # 0x34ac
        C_AND            R6, R3   # 0x34b2
        MOVI48           R7, 2147483647   # 0x34b4
        MOVI48           R3, 8388608   # 0x34ba
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x34c0
        ST_PRED_LOCAL    1, 192   # 0x34c4
        MOVI48           R13, 8388608   # 0x34c8
        SEL              R10, 0, R2, R6, R0   # 0x34ce
        MOVI48           R2, 8388607   # 0x34d2
        C_AND            R2, R10   # 0x34d8
        MOVI48           R14, 8388607   # 0x34da
        C_OR             R2, R12   # 0x34e0
        RCP_F32          R3, R2, R0, R0   # 0x34e2
        FNEG_F0          R9, R2, R0, R0   # 0x34e6
        FFMA_F0          R8, R9, R3, R12   # 0x34ea
        FFMA_ACC_F0      R3, R3, R8   # 0x34ee
        FSUB             R8, R12, R5, R0   # 0x34f0
        FABS_F0          R11, R8, R0, R0   # 0x34f4
        C_FMUL           R11, R1   # 0x34f8
        FFMA_F0          R5, R9, R3, R12   # 0x34fa
        FFMA_ACC_F0      R3, R3, R5   # 0x34fe
        AND              R5, R8, R7, R0   # 0x3500
        MOVI48           R1, 1065353216   # 0x3504
        SETP_LT_U_NP     P1, R0, R5, R13   # 0x350a
        SEL              R12, 1, R11, R5, R0   # 0x350e
        AND              R11, R12, R14, R0   # 0x3512
        C_OR             R11, R1   # 0x3516
        FMUL             R13, R11, R3, R0   # 0x3518
        FFMA_F0          R14, R9, R13, R11   # 0x351c
        FFMA_F0          R3, R14, R3, R13   # 0x3520
        ADDI             R13, R3, -1   # 0x3524
        FSUB             R14, R3, R13, R0   # 0x3528
        ST_LOCAL         R4, 28   # 0x352c
        MOVI48           R4, 1056964608   # 0x3530
        C_FMUL           R14, R4   # 0x3536
        FFMA_F0          R1, R9, R3, R11   # 0x3538
        FFMA_F0          R2, R2, R14, R1   # 0x353c
        ANDI             R14, R3, 1   # 0x3540
        SETP_NE_NPI      P2, R0, R14, 0   # 0x3544
        SEL              R14, 2, R13, R3, R0   # 0x3548
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x354c
        SEL              R7, 0, R14, R3, R0   # 0x3550
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3554
        MOV_P            R7, 0, R13, R0, R0   # 0x3558
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x355c
        SEL              R2, 0, R7, R3, R0   # 0x3560
        ADDI             R7, R3, 1   # 0x3564
        FSUB             R3, R7, R3, R0   # 0x3568
        C_FMUL           R3, R4   # 0x356c
        SEL              R13, 2, R7, R2, R0   # 0x356e
        FFMA_F0          R3, R9, R3, R1   # 0x3572
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3576
        MOVI             R14, 0   # 0x357a
        SEL              R13, 0, R13, R2, R0   # 0x357e
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x3582
        MOV_P            R13, 0, R7, R0, R0   # 0x3586
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x358a
        MOV_P            R2, 0, R13, R0, R0   # 0x358e
        SHRI             R1, R10, 23   # 0x3592
        MOVI             R10, 24   # 0x3596
        LD_PRED_LOCAL    1, 192   # 0x359a
        SEL              R3, 0, R10, R14, R0   # 0x359e
        SUB              R1, R3, R1, R0   # 0x35a2
        SHRI             R3, R12, 23   # 0x35a6
        SEL              R7, 1, R10, R14, R0   # 0x35aa
        C_SUB            R3, R7   # 0x35ae
        C_ADD            R1, R3   # 0x35b0
        SHRI             R3, R2, 23   # 0x35b2
        C_ADD            R1, R3   # 0x35b6
        MOVI             R4, 1   # 0x35b8
        SUB              R3, R4, R1, R0   # 0x35bc
        SETP_LT_NP       P0, R0, R10, R3   # 0x35c0
        ST_PRED_LOCAL    1, 192   # 0x35c4
        MOV_P            R3, 0, R10, R0, R0   # 0x35c8
        FFMA_F0          R7, R9, R2, R11   # 0x35cc
        MOVI48           R9, 8388607   # 0x35d0
        C_AND            R9, R2   # 0x35d6
        ADDI             R2, R3, -1   # 0x35d8
        SHL              R2, R4, R2, R0   # 0x35dc
        SHL              R10, R4, R3, R0   # 0x35e0
        ADDI             R10, R10, -1   # 0x35e4
        MOVI48           R4, 8388608   # 0x35e8
        OR               R11, R9, R4, R0   # 0x35ee
        C_AND            R10, R11   # 0x35f2
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x35f4
        ST_PRED_LOCAL    1, 196   # 0x35f8
        MOVI48           R12, 1065353216   # 0x35fc
        SETP_EQ_NP       P0, R0, R10, R2   # 0x3602
        ST_PRED_LOCAL    1, 200   # 0x3606
        SHR              R2, R11, R3, R0   # 0x360a
        ANDI             R3, R2, 1   # 0x360e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3612
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x3616
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x361a
        PAND             P0, 2, 0   # 0x361e
        POR              P0, 1, 0   # 0x3620
        LD_PRED_LOCAL    2, 196   # 0x3622
        PAND             P0, 1, 0   # 0x3626
        ADDI             R1, R1, -127   # 0x3628
        SHLI             R3, R1, 23   # 0x362c
        C_OR             R3, R9   # 0x3630
        LD_PRED_LOCAL    2, 192   # 0x3632
        POR              P0, 1, 0   # 0x3636
        C_ADD            R3, R12   # 0x3638
        ADDI_P           R2, 0, R2, 1   # 0x363a
        LD_PRED_LOCAL    1, 192   # 0x363e
        MOV_P            R2, 0, R14, R0, R0   # 0x3642
        MOVI48           R4, 4294967169   # 0x3646
        SETP_LT_NP       P0, R0, R4, R1   # 0x364c
        MOV_P            R2, 0, R3, R0, R0   # 0x3650
        MOVI             R3, 127   # 0x3654
        SETP_LT_NP       P0, R0, R3, R1   # 0x3658
        MOVI48           R9, 2139095040   # 0x365c
        MOV_P            R2, 0, R9, R0, R0   # 0x3662
        SETP_EQ_NP       P0, R0, R6, R9   # 0x3666
        MOV_P            R2, 0, R14, R0, R0   # 0x366a
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x366e
        MOV_P            R2, 1, R14, R0, R0   # 0x3672
        LD_LOCAL         R1, 32   # 0x3676
        C_XOR            R1, R8   # 0x367a
        MOVI48           R3, 2147483648   # 0x367c
        C_AND            R1, R3   # 0x3682
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3684
        MOV_P            R2, 1, R9, R0, R0   # 0x3688
        SETP_EQ_NP       P1, R0, R5, R9   # 0x368c
        MOV_P            R2, 1, R9, R0, R0   # 0x3690
        OR               R7, R2, R1, R0   # 0x3694
        MOVI48           R1, 2147483647   # 0x3698
        SEL              R1, 0, R1, R7, R0   # 0x369e
        MOV_P            R7, 1, R1, R0, R0   # 0x36a2
        OR               R1, R5, R6, R0   # 0x36a6
        SETP_LT_U_NP     P0, R0, R9, R5   # 0x36aa
        SETP_LT_U_NP     P1, R0, R9, R6   # 0x36ae
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x36b2
        MOVI48           R1, 2147483647   # 0x36b6
        MOV_P            R7, 2, R1, R0, R0   # 0x36bc
        MOV_P            R7, 1, R1, R0, R0   # 0x36c0
        MOV_P            R7, 0, R1, R0, R0   # 0x36c4
        LD_LOCAL         R8, 24   # 0x36c8
        LD_LOCAL         R6, 28   # 0x36cc
        C_MOV            R5, R0   # 0x36d0
L36d2:  LD_LOCAL         R0, 128   # 0x36d2
        C_FMUL           R0, R7   # 0x36d6
        ST_LOCAL         R0, 128   # 0x36d8
        LD_LOCAL         R0, 124   # 0x36dc
        C_FMUL           R0, R7   # 0x36e0
        ST_LOCAL         R0, 124   # 0x36e2
        LD_LOCAL         R0, 120   # 0x36e6
        C_FMUL           R0, R7   # 0x36ea
        ST_LOCAL         R0, 120   # 0x36ec
        MOVI             R11, 0   # 0x36f0
        LD_LOCAL         R2, 96   # 0x36f4
        LD_LOCAL         R3, 100   # 0x36f8
        LD_LOCAL         R4, 104   # 0x36fc
        LD_LOCAL         R0, 52   # 0x3700
        LD_LOCAL         R1, 108   # 0x3704
L3708:  LD_LOCAL         R13, 64   # 0x3708
        LD_LOCAL         R0, 40   # 0x370c
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x3710
        BRA_PRED         0, L371c   # 0x3714
        MOVI             R11, 0   # 0x3718
L371c:  ST_LOCAL         R8, 28   # 0x371c
        ST_LOCAL         R5, 24   # 0x3720
L3724:  LD_LOCAL         R0, 52   # 0x3724
        ST_LOCAL         R0, 52   # 0x3728
        C_FADD           R4, R13   # 0x372c
        LD_LOCAL         R0, 36   # 0x372e
        C_FADD           R3, R0   # 0x3732
        C_FADD           R2, R1   # 0x3734
        ORI              R0, R11, 4   # 0x3736
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x373a
        BRA_PRED         4, L3754   # 0x373e
        LD_LOCAL         R0, 76   # 0x3742
        C_ADDI           R0, 1   # 0x3746
        ST_LOCAL         R0, 76   # 0x3748
        SETP_NE_NPI      P0, R0, R0, 8   # 0x374c
        BRA_PRED         0, L088c   # 0x3750
L3754:  MOVI             R0, 2   # 0x3754
        LD_GLOBAL        R0, R0, 36   # 0x3758
        MOVI             R1, 12   # 0x375c
        LD_LOCAL         R11, 156   # 0x3760
        MAD_ACC          R0, R11, R1   # 0x3764
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3766
        C_FADD           R4, R1   # 0x376a
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x376c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3770
        C_FADD           R3, R1   # 0x3774
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x3776
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x377a
        C_FADD           R2, R1   # 0x377e
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3780
        LD_LOCAL         R0, 168   # 0x3784
        C_ADD            R11, R0   # 0x3788
        LD_LOCAL         R2, 172   # 0x378a
        SETP_LT_NP       P0, R0, R11, R2   # 0x378e
        MOVI             R4, 1   # 0x3792
        MOVI48           R5, 2147483647   # 0x3796
        MOVI48           R6, 8388608   # 0x379c
        MOVI48           R7, 8388607   # 0x37a2
        MOVI48           R13, 864026624   # 0x37a8
        BRA_PRED         0, L00a6   # 0x37ae
L37b2:  LD_LOCAL         R0, 188   # 0x37b2
        SETP_LT_NPI      P0, R0, R0, 2   # 0x37b6
        BRA_PRED         0, L6ff8   # 0x37ba
        MOVI             R4, 1   # 0x37be
        LD_LOCAL         R0, 176   # 0x37c2
        CVT_F32_S32      R0, R0, R0, R0   # 0x37c6
        ST_LOCAL         R0, 152   # 0x37ca
        LD_LOCAL         R0, 164   # 0x37ce
        CVT_F32_S32      R0, R0, R0, R0   # 0x37d2
        ST_LOCAL         R0, 156   # 0x37d6
        MOVI48           R6, 8388608   # 0x37da
        MOVI48           R5, 8388607   # 0x37e0
        MOVI48           R11, 864026624   # 0x37e6
        MOVI             R0, 1   # 0x37ec
        ST_LOCAL         R0, 180   # 0x37f0
        LD_LOCAL         R1, 184   # 0x37f4
L37f8:  SETP_LE_NP       P0, R0, R2, R1   # 0x37f8
        MOVI             R0, 0   # 0x37fc
        ST_LOCAL         R0, 44   # 0x3800
        BRA_PRED         0, L6fcc   # 0x3804
        MOVI             R0, 6271   # 0x3808
        LD_LOCAL         R1, 180   # 0x380c
        C_MUL_LO         R0, R1   # 0x3810
        C_ADDI           R0, 1   # 0x3812
        ST_LOCAL         R0, 176   # 0x3814
        LD_LOCAL         R13, 184   # 0x3818
        MOVI             R0, 0   # 0x381c
        ST_LOCAL         R0, 44   # 0x3820
L3824:  LD_LOCAL         R9, 164   # 0x3824
        SRAI             R0, R9, 31   # 0x3828
        XOR              R1, R9, R0, R0   # 0x382c
        SUB              R0, R1, R0, R0   # 0x3830
        SRAI             R1, R13, 31   # 0x3834
        XOR              R2, R13, R1, R0   # 0x3838
        SUB              R1, R2, R1, R0   # 0x383c
        RCP_U32          R2, R0, R0, R0   # 0x3840
        MUL_LO           R3, R2, R0, R0   # 0x3844
        C_NEG            R3, R3   # 0x3848
        MUL_HI_U         R3, R2, R3, R0   # 0x384a
        C_ADD            R2, R3   # 0x384e
        MUL_HI_U         R3, R1, R2, R0   # 0x3850
        MUL_LO           R2, R3, R0, R0   # 0x3854
        C_SUB            R1, R2   # 0x3858
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x385a
        ADDI             R2, R3, 1   # 0x385e
        MOV_P            R3, 0, R2, R0, R0   # 0x3862
        SUB              R2, R1, R0, R0   # 0x3866
        MOV_P            R1, 0, R2, R0, R0   # 0x386a
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x386e
        ADDI             R0, R3, 1   # 0x3872
        MOV_P            R3, 0, R0, R0, R0   # 0x3876
        XOR              R0, R13, R9, R0   # 0x387a
        SETP_LT_NPI      P0, R0, R0, 0   # 0x387e
        C_NEG            R0, R3   # 0x3882
        MOV_P            R3, 0, R0, R0, R0   # 0x3884
        MOVI             R0, 9781   # 0x3888
        LD_LOCAL         R1, 176   # 0x388c
        MADLO            R0, R13, R0, R1   # 0x3890
        SHRI             R1, R0, 16   # 0x3894
        C_XOR            R0, R1   # 0x3898
        XORI             R0, R0, 61   # 0x389a
        MULI             R0, R0, 9   # 0x389e
        SHRI             R1, R0, 4   # 0x38a2
        C_XOR            R0, R1   # 0x38a6
        MOVI48           R1, 668265261   # 0x38a8
        C_MUL_LO         R0, R1   # 0x38ae
        SHRI             R1, R0, 15   # 0x38b0
        C_XOR            R0, R1   # 0x38b4
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x38b6
        SEL              R0, 0, R0, R4, R0   # 0x38ba
        LD_LOCAL         R4, 152   # 0x38be
        FABS_F0          R1, R4, R0, R0   # 0x38c2
        MOVI48           R2, 1266679808   # 0x38c6
        C_FMUL           R1, R2   # 0x38cc
        MOVI48           R2, 2147483647   # 0x38ce
        C_AND            R4, R2   # 0x38d4
        ST_LOCAL         R4, 12   # 0x38d6
        MOVI48           R12, 2147483647   # 0x38da
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x38e0
        ST_PRED_LOCAL    1, 192   # 0x38e4
        SEL              R1, 0, R1, R4, R0   # 0x38e8
        ST_LOCAL         R1, 36   # 0x38ec
        C_AND            R1, R5   # 0x38f0
        MOVI48           R2, 1065353216   # 0x38f2
        MOVI48           R10, 8388608   # 0x38f8
        OR               R14, R1, R2, R0   # 0x38fe
        RCP_F32          R1, R14, R0, R0   # 0x3902
        FNEG_F0          R8, R14, R0, R0   # 0x3906
        MOVI48           R4, 1065353216   # 0x390a
        FFMA_F0          R2, R8, R1, R4   # 0x3910
        FFMA_ACC_F0      R1, R1, R2   # 0x3914
        SHLI             R2, R0, 13   # 0x3916
        C_XOR            R0, R2   # 0x391a
        FFMA_F0          R2, R8, R1, R4   # 0x391c
        FFMA_ACC_F0      R1, R1, R2   # 0x3920
        SHRI             R2, R0, 17   # 0x3922
        C_XOR            R0, R2   # 0x3926
        SHLI             R2, R0, 5   # 0x3928
        C_XOR            R0, R2   # 0x392c
        SHLI             R2, R0, 13   # 0x392e
        C_XOR            R2, R0   # 0x3932
        SHRI             R4, R2, 17   # 0x3934
        C_XOR            R2, R4   # 0x3938
        SHLI             R4, R2, 5   # 0x393a
        C_XOR            R2, R4   # 0x393e
        ST_LOCAL         R2, 140   # 0x3940
        SHRI             R2, R2, 8   # 0x3944
        CVT_F32_U32      R2, R2, R0, R0   # 0x3948
        C_FMUL           R2, R11   # 0x394c
        CVT_F32_S32      R4, R3, R0, R0   # 0x394e
        C_FADD           R4, R2   # 0x3952
        ST_LOCAL         R4, 24   # 0x3954
        FABS_F0          R2, R4, R0, R0   # 0x3958
        MOVI48           R6, 1266679808   # 0x395c
        C_FMUL           R2, R6   # 0x3962
        AND              R6, R4, R12, R0   # 0x3964
        MOVI48           R7, 2147483647   # 0x3968
        ST_LOCAL         R6, 20   # 0x396e
        SETP_LT_U_NP     P0, R0, R6, R10   # 0x3972
        ST_PRED_LOCAL    1, 204   # 0x3976
        SEL              R2, 0, R2, R6, R0   # 0x397a
        ST_LOCAL         R2, 52   # 0x397e
        C_AND            R2, R5   # 0x3982
        MOVI48           R4, 1065353216   # 0x3984
        OR               R12, R2, R4, R0   # 0x398a
        FMUL             R2, R12, R1, R0   # 0x398e
        FFMA_F0          R4, R8, R2, R12   # 0x3992
        FFMA_F0          R6, R4, R1, R2   # 0x3996
        LD_LOCAL         R1, 156   # 0x399a
        FABS_F0          R2, R1, R0, R0   # 0x399e
        MOVI48           R4, 1266679808   # 0x39a2
        C_FMUL           R2, R4   # 0x39a8
        C_AND            R1, R7   # 0x39aa
        ST_LOCAL         R1, 16   # 0x39ac
        SETP_LT_U_NP     P0, R0, R1, R10   # 0x39b0
        ST_PRED_LOCAL    1, 196   # 0x39b4
        SEL              R1, 0, R2, R1, R0   # 0x39b8
        ST_LOCAL         R1, 40   # 0x39bc
        AND              R2, R1, R5, R0   # 0x39c0
        MOVI48           R1, 1065353216   # 0x39c4
        C_OR             R2, R1   # 0x39ca
        RCP_F32          R4, R2, R0, R0   # 0x39cc
        FNEG_F0          R7, R2, R0, R0   # 0x39d0
        FFMA_F0          R5, R7, R4, R1   # 0x39d4
        FFMA_ACC_F0      R4, R4, R5   # 0x39d8
        FFMA_F0          R5, R7, R4, R1   # 0x39da
        FFMA_ACC_F0      R4, R4, R5   # 0x39de
        C_SHRI           R0, 8   # 0x39e0
        CVT_F32_U32      R0, R0, R0, R0   # 0x39e2
        C_FMUL           R0, R11   # 0x39e6
        C_MUL_LO         R3, R9   # 0x39e8
        ST_LOCAL         R13, 160   # 0x39ea
        SUB              R3, R13, R3, R0   # 0x39ee
        CVT_F32_S32      R3, R3, R0, R0   # 0x39f2
        C_FADD           R3, R0   # 0x39f6
        ST_LOCAL         R3, 32   # 0x39f8
        FABS_F0          R0, R3, R0, R0   # 0x39fc
        MOVI48           R1, 1266679808   # 0x3a00
        C_FMUL           R0, R1   # 0x3a06
        MOVI48           R1, 2147483647   # 0x3a08
        C_AND            R1, R3   # 0x3a0e
        ST_LOCAL         R1, 28   # 0x3a10
        SETP_LT_U_NP     P0, R0, R1, R10   # 0x3a14
        ST_PRED_LOCAL    1, 200   # 0x3a18
        SEL              R1, 0, R0, R1, R0   # 0x3a1c
        ST_LOCAL         R1, 48   # 0x3a20
        MOVI48           R0, 8388607   # 0x3a24
        C_AND            R0, R1   # 0x3a2a
        MOVI48           R1, 1065353216   # 0x3a2c
        OR               R10, R0, R1, R0   # 0x3a32
        FMUL             R0, R10, R4, R0   # 0x3a36
        FFMA_F0          R3, R7, R0, R10   # 0x3a3a
        FFMA_ACC_F0      R0, R3, R4   # 0x3a3e
        ADDI             R3, R6, -1   # 0x3a40
        FSUB             R1, R6, R3, R0   # 0x3a44
        MOVI48           R5, 1056964608   # 0x3a48
        C_FMUL           R1, R5   # 0x3a4e
        FFMA_F0          R4, R8, R6, R12   # 0x3a50
        FFMA_F0          R1, R14, R1, R4   # 0x3a54
        ANDI             R14, R6, 1   # 0x3a58
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3a5c
        SEL              R14, 1, R3, R6, R0   # 0x3a60
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3a64
        SEL              R13, 0, R14, R6, R0   # 0x3a68
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3a6c
        MOV_P            R13, 0, R3, R0, R0   # 0x3a70
        ADDI             R1, R0, -1   # 0x3a74
        FSUB             R14, R0, R1, R0   # 0x3a78
        C_FMUL           R14, R5   # 0x3a7c
        FFMA_F0          R3, R7, R0, R10   # 0x3a7e
        FFMA_F0          R2, R2, R14, R3   # 0x3a82
        ANDI             R14, R0, 1   # 0x3a86
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3a8a
        SEL              R14, 0, R1, R0, R0   # 0x3a8e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3a92
        SEL              R11, 2, R14, R0, R0   # 0x3a96
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3a9a
        MOV_P            R11, 2, R1, R0, R0   # 0x3a9e
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3aa2
        SEL              R2, 2, R13, R6, R0   # 0x3aa6
        ADDI             R1, R6, 1   # 0x3aaa
        FSUB             R6, R1, R6, R0   # 0x3aae
        SEL              R13, 1, R1, R2, R0   # 0x3ab2
        C_FMUL           R6, R5   # 0x3ab6
        FFMA_F0          R6, R8, R6, R4   # 0x3ab8
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x3abc
        SEL              R13, 1, R13, R2, R0   # 0x3ac0
        MOVI             R14, 0   # 0x3ac4
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x3ac8
        MOV_P            R13, 1, R1, R0, R0   # 0x3acc
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3ad0
        SEL              R14, 1, R11, R0, R0   # 0x3ad4
        ADDI             R1, R0, 1   # 0x3ad8
        FSUB             R0, R1, R0, R0   # 0x3adc
        SEL              R6, 0, R1, R14, R0   # 0x3ae0
        C_FMUL           R0, R5   # 0x3ae4
        FFMA_F0          R0, R7, R0, R3   # 0x3ae6
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3aea
        SEL              R6, 0, R6, R14, R0   # 0x3aee
        MOVI             R11, 0   # 0x3af2
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x3af6
        MOV_P            R6, 0, R1, R0, R0   # 0x3afa
        SETP_LT_F_NP     P0, R0, R11, R4   # 0x3afe
        MOV_P            R2, 0, R13, R0, R0   # 0x3b02
        MOVI48           R13, 8388608   # 0x3b06
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x3b0c
        MOV_P            R14, 0, R6, R0, R0   # 0x3b10
        LD_LOCAL         R0, 36   # 0x3b14
        SHRI             R0, R0, 23   # 0x3b18
        MOVI             R5, 24   # 0x3b1c
        LD_PRED_LOCAL    1, 192   # 0x3b20
        SEL              R1, 0, R5, R11, R0   # 0x3b24
        SUB              R0, R1, R0, R0   # 0x3b28
        LD_LOCAL         R1, 52   # 0x3b2c
        SHRI             R1, R1, 23   # 0x3b30
        LD_PRED_LOCAL    1, 204   # 0x3b34
        SEL              R3, 0, R5, R11, R0   # 0x3b38
        MOVI             R9, 0   # 0x3b3c
        C_SUB            R1, R3   # 0x3b40
        C_ADD            R0, R1   # 0x3b42
        SHRI             R1, R2, 23   # 0x3b44
        C_ADD            R0, R1   # 0x3b48
        FFMA_F0          R1, R8, R2, R12   # 0x3b4a
        MOVI             R6, 1   # 0x3b4e
        SUB              R3, R6, R0, R0   # 0x3b52
        SETP_LT_NP       P0, R0, R5, R3   # 0x3b56
        ST_PRED_LOCAL    1, 192   # 0x3b5a
        MOV_P            R3, 0, R5, R0, R0   # 0x3b5e
        ADDI             R4, R3, -1   # 0x3b62
        SHL              R4, R6, R4, R0   # 0x3b66
        C_SHL            R6, R3   # 0x3b6a
        ADDI             R6, R6, -1   # 0x3b6c
        MOVI48           R8, 8388607   # 0x3b70
        C_AND            R2, R8   # 0x3b76
        OR               R8, R2, R13, R0   # 0x3b78
        C_AND            R6, R8   # 0x3b7c
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x3b7e
        ST_PRED_LOCAL    1, 204   # 0x3b82
        SETP_EQ_NP       P2, R0, R6, R4   # 0x3b86
        SHR              R6, R8, R3, R0   # 0x3b8a
        ANDI             R3, R6, 1   # 0x3b8e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3b92
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3b96
        PAND             P0, 1, 0   # 0x3b9a
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x3b9c
        POR              P0, 1, 0   # 0x3ba0
        PAND             P0, 2, 0   # 0x3ba2
        ADDI             R12, R0, -127   # 0x3ba4
        SHLI             R0, R12, 23   # 0x3ba8
        C_OR             R0, R2   # 0x3bac
        LD_PRED_LOCAL    2, 200   # 0x3bae
        POR              P0, 1, 0   # 0x3bb2
        ADDI_P           R6, 0, R6, 1   # 0x3bb4
        LD_PRED_LOCAL    1, 192   # 0x3bb8
        MOV_P            R6, 0, R9, R0, R0   # 0x3bbc
        MOVI48           R11, 1065353216   # 0x3bc0
        C_ADD            R0, R11   # 0x3bc6
        MOVI48           R1, 4294967169   # 0x3bc8
        SETP_LT_NP       P0, R0, R1, R12   # 0x3bce
        MOVI48           R13, 4294967169   # 0x3bd2
        MOV_P            R6, 0, R0, R0, R0   # 0x3bd8
        LD_LOCAL         R0, 40   # 0x3bdc
        SHRI             R0, R0, 23   # 0x3be0
        MOVI             R4, 24   # 0x3be4
        LD_PRED_LOCAL    1, 196   # 0x3be8
        SEL              R1, 0, R4, R9, R0   # 0x3bec
        SUB              R0, R1, R0, R0   # 0x3bf0
        LD_LOCAL         R1, 48   # 0x3bf4
        SHRI             R1, R1, 23   # 0x3bf8
        LD_PRED_LOCAL    1, 200   # 0x3bfc
        SEL              R2, 0, R4, R9, R0   # 0x3c00
        C_SUB            R1, R2   # 0x3c04
        C_ADD            R0, R1   # 0x3c06
        SHRI             R1, R14, 23   # 0x3c08
        C_ADD            R1, R0   # 0x3c0c
        FFMA_F0          R2, R7, R14, R10   # 0x3c0e
        MOVI             R5, 1   # 0x3c12
        SUB              R0, R5, R1, R0   # 0x3c16
        SETP_LT_NP       P0, R0, R4, R0   # 0x3c1a
        ST_PRED_LOCAL    1, 192   # 0x3c1e
        MOV_P            R0, 0, R4, R0, R0   # 0x3c22
        ADDI             R3, R0, -1   # 0x3c26
        SHL              R3, R5, R3, R0   # 0x3c2a
        SHL              R4, R5, R0, R0   # 0x3c2e
        ADDI             R4, R4, -1   # 0x3c32
        MOVI48           R7, 8388607   # 0x3c36
        C_AND            R7, R14   # 0x3c3c
        MOVI48           R14, 1266679808   # 0x3c3e
        MOVI48           R5, 8388608   # 0x3c44
        OR               R8, R7, R5, R0   # 0x3c4a
        C_AND            R4, R8   # 0x3c4e
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3c50
        ST_PRED_LOCAL    1, 196   # 0x3c54
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3c58
        SHR              R0, R8, R0, R0   # 0x3c5c
        ANDI             R3, R0, 1   # 0x3c60
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3c64
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3c68
        PAND             P0, 1, 0   # 0x3c6c
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x3c6e
        POR              P0, 1, 0   # 0x3c72
        PAND             P0, 2, 0   # 0x3c74
        ADDI             R1, R1, -127   # 0x3c76
        SHLI             R2, R1, 23   # 0x3c7a
        C_OR             R2, R7   # 0x3c7e
        LD_PRED_LOCAL    2, 192   # 0x3c80
        POR              P0, 1, 0   # 0x3c84
        ADDI_P           R0, 0, R0, 1   # 0x3c86
        LD_PRED_LOCAL    1, 192   # 0x3c8a
        MOV_P            R0, 0, R9, R0, R0   # 0x3c8e
        C_ADD            R2, R11   # 0x3c92
        SETP_LT_NP       P0, R0, R13, R1   # 0x3c94
        MOV_P            R0, 0, R2, R0, R0   # 0x3c98
        LD_LOCAL         R2, 152   # 0x3c9c
        LD_LOCAL         R3, 24   # 0x3ca0
        C_XOR            R2, R3   # 0x3ca4
        MOVI             R3, 127   # 0x3ca6
        SETP_LT_NP       P0, R0, R3, R12   # 0x3caa
        MOVI             R5, 127   # 0x3cae
        MOVI48           R12, 2139095040   # 0x3cb2
        MOV_P            R6, 0, R12, R0, R0   # 0x3cb8
        LD_LOCAL         R7, 12   # 0x3cbc
        SETP_EQ_NP       P0, R0, R7, R12   # 0x3cc0
        MOV_P            R6, 0, R9, R0, R0   # 0x3cc4
        LD_LOCAL         R4, 20   # 0x3cc8
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3ccc
        MOV_P            R6, 1, R9, R0, R0   # 0x3cd0
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3cd4
        MOV_P            R6, 1, R12, R0, R0   # 0x3cd8
        MOVI48           R3, 2147483648   # 0x3cdc
        C_AND            R2, R3   # 0x3ce2
        MOVI48           R8, 2147483648   # 0x3ce4
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3cea
        C_MOV            R3, R4   # 0x3cee
        MOV_P            R6, 1, R12, R0, R0   # 0x3cf0
        OR               R4, R6, R2, R0   # 0x3cf4
        MOVI48           R2, 2147483647   # 0x3cf8
        SEL              R2, 0, R2, R4, R0   # 0x3cfe
        MOV_P            R4, 1, R2, R0, R0   # 0x3d02
        LD_LOCAL         R2, 156   # 0x3d06
        LD_LOCAL         R6, 32   # 0x3d0a
        C_XOR            R2, R6   # 0x3d0e
        SETP_LT_NP       P0, R0, R5, R1   # 0x3d10
        MOV_P            R0, 0, R12, R0, R0   # 0x3d14
        LD_LOCAL         R5, 16   # 0x3d18
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3d1c
        MOV_P            R0, 0, R9, R0, R0   # 0x3d20
        LD_LOCAL         R6, 28   # 0x3d24
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3d28
        MOV_P            R0, 1, R9, R0, R0   # 0x3d2c
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3d30
        MOV_P            R0, 1, R12, R0, R0   # 0x3d34
        AND              R1, R2, R8, R0   # 0x3d38
        SETP_EQ_NP       P1, R0, R6, R12   # 0x3d3c
        MOV_P            R0, 1, R12, R0, R0   # 0x3d40
        OR               R11, R0, R1, R0   # 0x3d44
        MOVI48           R1, 2147483647   # 0x3d48
        SEL              R0, 0, R1, R11, R0   # 0x3d4e
        MOV_P            R11, 1, R0, R0, R0   # 0x3d52
        OR               R0, R3, R7, R0   # 0x3d56
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3d5a
        MOV_P            R4, 0, R1, R0, R0   # 0x3d5e
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x3d62
        MOV_P            R4, 0, R1, R0, R0   # 0x3d66
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3d6a
        MOV_P            R4, 0, R1, R0, R0   # 0x3d6e
        OR               R0, R6, R5, R0   # 0x3d72
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3d76
        MOV_P            R11, 0, R1, R0, R0   # 0x3d7a
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3d7e
        MOV_P            R11, 0, R1, R0, R0   # 0x3d82
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3d86
        MOV_P            R11, 0, R1, R0, R0   # 0x3d8a
        MOVI48           R7, 2147483647   # 0x3d8e
        C_FADD           R11, R11   # 0x3d94
        MOVI48           R0, 3212836864   # 0x3d96
        C_FADD           R11, R0   # 0x3d9c
        C_FADD           R4, R4   # 0x3d9e
        MOVI48           R2, 1065353216   # 0x3da0
        FSUB             R13, R2, R4, R0   # 0x3da6
        MOVI48           R0, 1056964608   # 0x3daa
        C_FMUL           R13, R0   # 0x3db0
        C_FMUL           R11, R0   # 0x3db2
        MOVI48           R10, 1056964608   # 0x3db4
        FMUL             R0, R11, R11, R0   # 0x3dba
        FFMA_F0          R1, R13, R13, R0   # 0x3dbe
        C_FADD           R1, R2   # 0x3dc2
        FMUL             R0, R1, R14, R0   # 0x3dc4
        MOVI48           R8, 8388608   # 0x3dc8
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x3dce
        SEL              R0, 0, R0, R1, R0   # 0x3dd2
        MOVI             R2, 24   # 0x3dd6
        SEL              R2, 0, R2, R9, R0   # 0x3dda
        SHRI             R3, R0, 23   # 0x3dde
        SUB              R2, R3, R2, R0   # 0x3de2
        MOVI48           R3, 8388607   # 0x3de6
        C_AND            R0, R3   # 0x3dec
        ADDI             R2, R2, -127   # 0x3dee
        ANDI             R3, R2, 1   # 0x3df2
        SHLI             R3, R3, 23   # 0x3df6
        C_OR             R0, R3   # 0x3dfa
        MOVI48           R9, 1065353216   # 0x3dfc
        C_ADD            R0, R9   # 0x3e02
        RSQRT_F32        R3, R0, R0, R0   # 0x3e04
        FMUL             R4, R0, R3, R0   # 0x3e08
        C_FMUL           R3, R10   # 0x3e0c
        FNEG_F0          R5, R4, R0, R0   # 0x3e0e
        FFMA_F0          R5, R5, R3, R10   # 0x3e12
        FFMA_ACC_F0      R4, R4, R5   # 0x3e16
        FNEG_F0          R6, R4, R0, R0   # 0x3e18
        FFMA_ACC_F0      R0, R6, R4   # 0x3e1c
        FFMA_ACC_F0      R3, R3, R5   # 0x3e1e
        FFMA_F0          R0, R0, R3, R4   # 0x3e20
        ANDI             R2, R2, 1022   # 0x3e24
        SHLI             R2, R2, 22   # 0x3e28
        C_ADD            R0, R2   # 0x3e2c
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3e2e
        MOV_P            R0, 0, R1, R0, R0   # 0x3e32
        AND              R2, R1, R7, R0   # 0x3e36
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3e3a
        MOV_P            R0, 0, R1, R0, R0   # 0x3e3e
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3e42
        SEL              R1, 0, R7, R0, R0   # 0x3e46
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3e4a
        MOV_P            R0, 0, R1, R0, R0   # 0x3e4e
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3e52
        MOV_P            R0, 0, R7, R0, R0   # 0x3e56
        AND              R1, R0, R7, R0   # 0x3e5a
        FMUL             R2, R1, R14, R0   # 0x3e5e
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x3e62
        SEL              R3, 0, R2, R1, R0   # 0x3e66
        MOVI48           R2, 8388607   # 0x3e6a
        C_AND            R2, R3   # 0x3e70
        OR               R4, R2, R9, R0   # 0x3e72
        RCP_F32          R5, R4, R0, R0   # 0x3e76
        FNEG_F0          R2, R4, R0, R0   # 0x3e7a
        MOVI48           R8, 1065353216   # 0x3e7e
        FFMA_F0          R6, R2, R5, R8   # 0x3e84
        FFMA_ACC_F0      R5, R5, R6   # 0x3e88
        FFMA_F0          R6, R2, R5, R8   # 0x3e8a
        FFMA_ACC_F0      R5, R5, R6   # 0x3e8e
        FFMA_F0          R6, R2, R5, R8   # 0x3e90
        FFMA_ACC_F0      R5, R6, R5   # 0x3e94
        ADDI             R6, R5, -1   # 0x3e96
        FSUB             R7, R5, R6, R0   # 0x3e9a
        C_FMUL           R7, R10   # 0x3e9e
        FFMA_ACC_F0      R8, R2, R5   # 0x3ea0
        FFMA_F0          R4, R4, R7, R8   # 0x3ea2
        ANDI             R7, R5, 1   # 0x3ea6
        SETP_NE_NPI      P1, R0, R7, 0   # 0x3eaa
        SEL              R7, 1, R6, R5, R0   # 0x3eae
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x3eb2
        SEL              R7, 2, R7, R5, R0   # 0x3eb6
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3eba
        MOV_P            R7, 2, R6, R0, R0   # 0x3ebe
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x3ec2
        SEL              R4, 2, R7, R5, R0   # 0x3ec6
        ADDI             R6, R5, 1   # 0x3eca
        FSUB             R5, R6, R5, R0   # 0x3ece
        C_FMUL           R5, R10   # 0x3ed2
        SEL              R7, 1, R6, R4, R0   # 0x3ed4
        FFMA_F0          R5, R2, R5, R8   # 0x3ed8
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3edc
        SEL              R7, 1, R7, R4, R0   # 0x3ee0
        MOVI             R9, 0   # 0x3ee4
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x3ee8
        MOV_P            R7, 1, R6, R0, R0   # 0x3eec
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x3ef0
        MOV_P            R4, 1, R7, R0, R0   # 0x3ef4
        SHRI             R3, R3, 23   # 0x3ef8
        MOVI             R6, 24   # 0x3efc
        SEL              R5, 0, R6, R9, R0   # 0x3f00
        MOVI             R14, 0   # 0x3f04
        SUB              R3, R5, R3, R0   # 0x3f08
        SHRI             R5, R4, 23   # 0x3f0c
        C_ADD            R5, R3   # 0x3f10
        MOVI48           R3, 4294967170   # 0x3f12
        C_SUB            R3, R5   # 0x3f18
        SETP_LT_NP       P0, R0, R6, R3   # 0x3f1a
        ST_PRED_LOCAL    1, 192   # 0x3f1e
        MOVI             R6, 24   # 0x3f22
        MOV_P            R3, 0, R6, R0, R0   # 0x3f26
        ADDI             R6, R3, -1   # 0x3f2a
        MOVI             R7, 1   # 0x3f2e
        SHL              R6, R7, R6, R0   # 0x3f32
        C_SHL            R7, R3   # 0x3f36
        MOVI48           R8, 8388607   # 0x3f38
        C_AND            R8, R4   # 0x3f3e
        MOVI48           R9, 8388608   # 0x3f40
        C_OR             R9, R8   # 0x3f46
        SHR              R3, R9, R3, R0   # 0x3f48
        ADDI             R7, R7, -1   # 0x3f4c
        C_AND            R7, R9   # 0x3f50
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x3f52
        ST_PRED_LOCAL    1, 196   # 0x3f56
        SETP_EQ_NP       P2, R0, R7, R6   # 0x3f5a
        SHLI             R6, R5, 23   # 0x3f5e
        C_OR             R6, R8   # 0x3f62
        MOVI48           R7, 1065353216   # 0x3f64
        ST_LOCAL         R7, 128   # 0x3f6a
        FFMA_F0          R2, R2, R4, R7   # 0x3f6e
        ANDI             R4, R3, 1   # 0x3f72
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3f76
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3f7a
        PAND             P0, 1, 0   # 0x3f7e
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x3f80
        POR              P0, 1, 0   # 0x3f84
        PAND             P0, 2, 0   # 0x3f86
        MOVI48           R2, 1065353216   # 0x3f88
        C_ADD            R2, R6   # 0x3f8e
        LD_PRED_LOCAL    2, 192   # 0x3f90
        POR              P0, 1, 0   # 0x3f94
        ADDI_P           R3, 0, R3, 1   # 0x3f96
        LD_PRED_LOCAL    1, 192   # 0x3f9a
        MOV_P            R3, 0, R14, R0, R0   # 0x3f9e
        MOVI48           R4, 4294967169   # 0x3fa2
        SETP_LT_NP       P0, R0, R4, R5   # 0x3fa8
        MOV_P            R3, 0, R2, R0, R0   # 0x3fac
        MOVI             R2, 127   # 0x3fb0
        SETP_LT_NP       P0, R0, R2, R5   # 0x3fb4
        MOVI             R10, 0   # 0x3fb8
        MOVI48           R5, 8388607   # 0x3fbc
        MOV_P            R3, 0, R12, R0, R0   # 0x3fc2
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3fc6
        MOV_P            R3, 0, R14, R0, R0   # 0x3fca
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x3fce
        MOV_P            R3, 0, R12, R0, R0   # 0x3fd2
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x3fd6
        MOVI48           R1, 2147483647   # 0x3fda
        MOVI48           R2, 2147483648   # 0x3fe0
        C_AND            R0, R2   # 0x3fe6
        C_OR             R0, R3   # 0x3fe8
        MOV_P            R0, 0, R1, R0, R0   # 0x3fea
        MOVI48           R2, 1080452710   # 0x3fee
        ST_LOCAL         R2, 12   # 0x3ff4
        C_FMUL           R13, R0   # 0x3ff8
        ST_LOCAL         R13, 24   # 0x3ffa
        MOVI48           R13, 8388608   # 0x3ffe
        C_FMUL           R11, R0   # 0x4004
        ST_LOCAL         R11, 28   # 0x4006
        FNEG_F0          R0, R0, R0, R0   # 0x400a
        ST_LOCAL         R0, 32   # 0x400e
        MOVI             R2, 0   # 0x4012
        MOVI             R3, 0   # 0x4016
        MOVI             R4, 0   # 0x401a
        MOVI             R0, 0   # 0x401e
        ST_LOCAL         R0, 16   # 0x4022
        ST_LOCAL         R0, 20   # 0x4026
        MOVI48           R0, 1065353216   # 0x402a
        ST_LOCAL         R0, 132   # 0x4030
        ST_LOCAL         R0, 136   # 0x4034
        MOVI             R0, 0   # 0x4038
        ST_LOCAL         R0, 96   # 0x403c
L4040:  ST_LOCAL         R4, 112   # 0x4040
        ST_LOCAL         R3, 108   # 0x4044
        ST_LOCAL         R2, 104   # 0x4048
        LD_LOCAL         R0, 24   # 0x404c
        ST_LOCAL         R0, 24   # 0x4050
        FABS_F0          R2, R0, R0, R0   # 0x4054
        MOVI48           R4, 1266679808   # 0x4058
        C_FMUL           R2, R4   # 0x405e
        C_AND            R1, R0   # 0x4060
        ST_LOCAL         R1, 76   # 0x4062
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x4066
        ST_PRED_LOCAL    1, 196   # 0x406a
        ST_LOCAL         R2, 120   # 0x406e
        SEL              R0, 0, R2, R1, R0   # 0x4072
        ST_LOCAL         R0, 40   # 0x4076
        C_AND            R0, R5   # 0x407a
        MOVI48           R6, 1065353216   # 0x407c
        C_OR             R0, R6   # 0x4082
        MOVI48           R9, 2147483647   # 0x4084
        RCP_F32          R1, R0, R0, R0   # 0x408a
        FNEG_F0          R3, R0, R0, R0   # 0x408e
        FFMA_F0          R2, R3, R1, R6   # 0x4092
        FFMA_ACC_F0      R1, R1, R2   # 0x4096
        FFMA_F0          R2, R3, R1, R6   # 0x4098
        FFMA_ACC_F0      R1, R1, R2   # 0x409c
        FFMA_F0          R2, R3, R1, R6   # 0x409e
        FFMA_ACC_F0      R1, R2, R1   # 0x40a2
        ADDI             R2, R1, -1   # 0x40a4
        MOVI48           R11, 8388607   # 0x40a8
        FSUB             R5, R1, R2, R0   # 0x40ae
        MOVI48           R8, 1056964608   # 0x40b2
        C_FMUL           R5, R8   # 0x40b8
        MOVI48           R7, 1056964608   # 0x40ba
        FFMA_ACC_F0      R6, R3, R1   # 0x40c0
        FFMA_F0          R0, R0, R5, R6   # 0x40c2
        ANDI             R5, R1, 1   # 0x40c6
        SETP_NE_NPI      P0, R0, R5, 0   # 0x40ca
        SEL              R5, 0, R2, R1, R0   # 0x40ce
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x40d2
        SEL              R5, 1, R5, R1, R0   # 0x40d6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x40da
        MOV_P            R5, 1, R2, R0, R0   # 0x40de
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x40e2
        SEL              R5, 1, R5, R1, R0   # 0x40e6
        ADDI             R0, R1, 1   # 0x40ea
        FSUB             R1, R0, R1, R0   # 0x40ee
        SEL              R2, 0, R0, R5, R0   # 0x40f2
        C_FMUL           R1, R7   # 0x40f6
        MOVI48           R12, 1056964608   # 0x40f8
        FFMA_F0          R1, R3, R1, R6   # 0x40fe
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x4102
        MOVI48           R8, 8388608   # 0x4106
        SEL              R13, 0, R2, R5, R0   # 0x410c
        SETP_LT_F_NP     P0, R0, R10, R1   # 0x4110
        MOV_P            R13, 0, R0, R0, R0   # 0x4114
        LD_LOCAL         R0, 28   # 0x4118
        ST_LOCAL         R0, 28   # 0x411c
        FABS_F0          R1, R0, R0, R0   # 0x4120
        C_FMUL           R1, R4   # 0x4124
        AND              R2, R0, R9, R0   # 0x4126
        ST_LOCAL         R2, 80   # 0x412a
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x412e
        ST_PRED_LOCAL    1, 192   # 0x4132
        MOVI48           R14, 8388608   # 0x4136
        ST_LOCAL         R1, 124   # 0x413c
        SEL              R0, 0, R1, R2, R0   # 0x4140
        ST_LOCAL         R0, 36   # 0x4144
        C_AND            R0, R11   # 0x4148
        MOVI48           R7, 8388607   # 0x414a
        MOVI48           R2, 1065353216   # 0x4150
        C_OR             R0, R2   # 0x4156
        RCP_F32          R1, R0, R0, R0   # 0x4158
        FNEG_F0          R11, R0, R0, R0   # 0x415c
        FFMA_F0          R8, R11, R1, R2   # 0x4160
        FFMA_ACC_F0      R1, R1, R8   # 0x4164
        FFMA_F0          R8, R11, R1, R2   # 0x4166
        FFMA_ACC_F0      R1, R1, R8   # 0x416a
        FFMA_F0          R8, R11, R1, R2   # 0x416c
        FFMA_F0          R9, R8, R1, R1   # 0x4170
        ADDI             R8, R9, -1   # 0x4174
        FSUB             R1, R9, R8, R0   # 0x4178
        C_FMUL           R1, R12   # 0x417c
        FFMA_F0          R10, R11, R9, R2   # 0x417e
        C_MOV            R12, R11   # 0x4182
        ST_LOCAL         R12, 48   # 0x4184
        FFMA_F0          R0, R0, R1, R10   # 0x4188
        ANDI             R1, R9, 1   # 0x418c
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4190
        SEL              R1, 1, R8, R9, R0   # 0x4194
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4198
        SEL              R2, 0, R1, R9, R0   # 0x419c
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x41a0
        MOV_P            R2, 0, R8, R0, R0   # 0x41a4
        LD_LOCAL         R0, 32   # 0x41a8
        ST_LOCAL         R0, 32   # 0x41ac
        FABS_F0          R1, R0, R0, R0   # 0x41b0
        C_FMUL           R1, R4   # 0x41b4
        MOVI48           R4, 2147483647   # 0x41b6
        C_AND            R4, R0   # 0x41bc
        ST_LOCAL         R4, 72   # 0x41be
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x41c2
        ST_PRED_LOCAL    1, 200   # 0x41c6
        ST_LOCAL         R1, 116   # 0x41ca
        SEL              R0, 0, R1, R4, R0   # 0x41ce
        ST_LOCAL         R0, 52   # 0x41d2
        C_AND            R0, R7   # 0x41d6
        MOVI48           R4, 1065353216   # 0x41d8
        OR               R8, R0, R4, R0   # 0x41de
        RCP_F32          R0, R8, R0, R0   # 0x41e2
        FNEG_F0          R11, R8, R0, R0   # 0x41e6
        FFMA_F0          R14, R11, R0, R4   # 0x41ea
        FFMA_ACC_F0      R0, R0, R14   # 0x41ee
        FFMA_F0          R14, R11, R0, R4   # 0x41f0
        FFMA_ACC_F0      R0, R0, R14   # 0x41f4
        FFMA_F0          R14, R11, R0, R4   # 0x41f6
        FFMA_ACC_F0      R0, R14, R0   # 0x41fa
        ADDI             R1, R0, -1   # 0x41fc
        FSUB             R7, R0, R1, R0   # 0x4200
        MOVI48           R14, 1056964608   # 0x4204
        C_FMUL           R7, R14   # 0x420a
        FFMA_F0          R14, R11, R0, R4   # 0x420c
        FFMA_F0          R7, R8, R7, R14   # 0x4210
        ANDI             R8, R0, 1   # 0x4214
        SETP_NE_NPI      P0, R0, R8, 0   # 0x4218
        SEL              R8, 0, R1, R0, R0   # 0x421c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x4220
        SEL              R4, 2, R8, R0, R0   # 0x4224
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x4228
        MOV_P            R4, 2, R1, R0, R0   # 0x422c
        MOVI             R1, 0   # 0x4230
        SETP_LT_F_NP     P2, R0, R1, R6   # 0x4234
        MOV_P            R5, 2, R13, R0, R0   # 0x4238
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x423c
        SEL              R6, 2, R2, R9, R0   # 0x4240
        ADDI             R1, R9, 1   # 0x4244
        FSUB             R2, R1, R9, R0   # 0x4248
        SEL              R7, 1, R1, R6, R0   # 0x424c
        MOVI48           R9, 1056964608   # 0x4250
        C_FMUL           R2, R9   # 0x4256
        FFMA_F0          R2, R12, R2, R10   # 0x4258
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x425c
        SEL              R7, 1, R7, R6, R0   # 0x4260
        MOVI             R8, 0   # 0x4264
        SETP_LT_F_NP     P1, R0, R8, R2   # 0x4268
        MOV_P            R7, 1, R1, R0, R0   # 0x426c
        SETP_LT_F_NPI    P1, R0, R14, 0   # 0x4270
        SEL              R13, 1, R4, R0, R0   # 0x4274
        ADDI             R1, R0, 1   # 0x4278
        FSUB             R0, R1, R0, R0   # 0x427c
        C_FMUL           R0, R9   # 0x4280
        SEL              R2, 0, R1, R13, R0   # 0x4282
        FFMA_F0          R0, R11, R0, R14   # 0x4286
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x428a
        SEL              R2, 0, R2, R13, R0   # 0x428e
        MOVI             R4, 0   # 0x4292
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x4296
        MOV_P            R2, 0, R1, R0, R0   # 0x429a
        MOVI             R0, 0   # 0x429e
        SETP_LT_F_NP     P0, R0, R0, R14   # 0x42a2
        MOV_P            R13, 0, R2, R0, R0   # 0x42a6
        MOVI             R0, 0   # 0x42aa
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x42ae
        MOV_P            R6, 0, R7, R0, R0   # 0x42b2
        LD_LOCAL         R0, 40   # 0x42b6
        SHRI             R0, R0, 23   # 0x42ba
        MOVI             R14, 24   # 0x42be
        LD_PRED_LOCAL    1, 196   # 0x42c2
        SEL              R1, 0, R14, R4, R0   # 0x42c6
        SUB              R0, R1, R0, R0   # 0x42ca
        SHRI             R1, R5, 23   # 0x42ce
        ADD              R10, R1, R0, R0   # 0x42d2
        MOVI48           R0, 4294967170   # 0x42d6
        C_SUB            R0, R10   # 0x42dc
        SETP_LT_NP       P0, R0, R14, R0   # 0x42de
        ST_PRED_LOCAL    1, 196   # 0x42e2
        MOV_P            R0, 0, R14, R0, R0   # 0x42e6
        MOVI             R9, 1   # 0x42ea
        SHL              R1, R9, R0, R0   # 0x42ee
        ADDI             R1, R1, -1   # 0x42f2
        MOVI48           R12, 1065353216   # 0x42f6
        FFMA_F0          R2, R3, R5, R12   # 0x42fc
        MOVI48           R8, 8388607   # 0x4300
        C_AND            R5, R8   # 0x4306
        MOVI48           R3, 8388608   # 0x4308
        C_OR             R3, R5   # 0x430e
        C_AND            R1, R3   # 0x4310
        C_SHR            R3, R0   # 0x4312
        ADDI             R0, R0, -1   # 0x4314
        SHL              R0, R9, R0, R0   # 0x4318
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x431c
        ST_PRED_LOCAL    1, 204   # 0x4320
        SETP_EQ_NP       P1, R0, R1, R0   # 0x4324
        SHLI             R0, R10, 23   # 0x4328
        C_OR             R0, R5   # 0x432c
        ANDI             R1, R3, 1   # 0x432e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4332
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4336
        PAND             P0, 2, 0   # 0x433a
        MOVI             R1, 0   # 0x433c
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x4340
        POR              P0, 2, 0   # 0x4344
        PAND             P0, 1, 0   # 0x4346
        LD_PRED_LOCAL    2, 200   # 0x4348
        POR              P0, 1, 0   # 0x434c
        ADDI_P           R3, 0, R3, 1   # 0x434e
        LD_PRED_LOCAL    1, 196   # 0x4352
        MOV_P            R3, 0, R4, R0, R0   # 0x4356
        C_ADD            R0, R12   # 0x435a
        MOVI48           R2, 1065353216   # 0x435c
        MOVI48           R1, 4294967169   # 0x4362
        SETP_LT_NP       P0, R0, R1, R10   # 0x4368
        MOV_P            R3, 0, R0, R0, R0   # 0x436c
        LD_LOCAL         R0, 52   # 0x4370
        SHRI             R0, R0, 23   # 0x4374
        LD_PRED_LOCAL    1, 200   # 0x4378
        SEL              R1, 0, R14, R4, R0   # 0x437c
        SUB              R0, R1, R0, R0   # 0x4380
        SHRI             R1, R13, 23   # 0x4384
        ADD              R12, R1, R0, R0   # 0x4388
        MOVI48           R0, 4294967170   # 0x438c
        C_SUB            R0, R12   # 0x4392
        SETP_LT_NP       P0, R0, R14, R0   # 0x4394
        ST_PRED_LOCAL    1, 196   # 0x4398
        MOV_P            R0, 0, R14, R0, R0   # 0x439c
        SHL              R1, R9, R0, R0   # 0x43a0
        ADDI             R1, R1, -1   # 0x43a4
        FFMA_ACC_F0      R2, R11, R13   # 0x43a8
        AND              R7, R13, R8, R0   # 0x43aa
        MOVI48           R13, 8388608   # 0x43ae
        OR               R5, R7, R13, R0   # 0x43b4
        C_AND            R1, R5   # 0x43b8
        C_SHR            R5, R0   # 0x43ba
        ADDI             R0, R0, -1   # 0x43bc
        SHL              R0, R9, R0, R0   # 0x43c0
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x43c4
        ST_PRED_LOCAL    1, 200   # 0x43c8
        SETP_EQ_NP       P2, R0, R1, R0   # 0x43cc
        SHLI             R0, R12, 23   # 0x43d0
        C_OR             R0, R7   # 0x43d4
        ANDI             R1, R5, 1   # 0x43d6
        SETP_NE_NPI      P0, R0, R1, 0   # 0x43da
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x43de
        PAND             P0, 1, 0   # 0x43e2
        MOVI             R1, 0   # 0x43e4
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x43e8
        POR              P0, 1, 0   # 0x43ec
        PAND             P0, 2, 0   # 0x43ee
        LD_PRED_LOCAL    2, 196   # 0x43f0
        POR              P0, 1, 0   # 0x43f4
        ADDI_P           R5, 0, R5, 1   # 0x43f6
        LD_PRED_LOCAL    1, 196   # 0x43fa
        MOV_P            R5, 0, R4, R0, R0   # 0x43fe
        MOVI48           R7, 1065353216   # 0x4402
        C_ADD            R0, R7   # 0x4408
        MOVI48           R11, 4294967169   # 0x440a
        SETP_LT_NP       P0, R0, R11, R12   # 0x4410
        MOV_P            R5, 0, R0, R0, R0   # 0x4414
        LD_LOCAL         R0, 36   # 0x4418
        SHRI             R0, R0, 23   # 0x441c
        LD_PRED_LOCAL    1, 192   # 0x4420
        SEL              R1, 0, R14, R4, R0   # 0x4424
        SUB              R0, R1, R0, R0   # 0x4428
        SHRI             R1, R6, 23   # 0x442c
        C_ADD            R0, R1   # 0x4430
        MOVI48           R1, 4294967170   # 0x4432
        C_SUB            R1, R0   # 0x4438
        SETP_LT_NP       P0, R0, R14, R1   # 0x443a
        ST_PRED_LOCAL    1, 192   # 0x443e
        MOV_P            R1, 0, R14, R0, R0   # 0x4442
        LD_LOCAL         R2, 48   # 0x4446
        FFMA_F0          R2, R2, R6, R7   # 0x444a
        MOVI48           R14, 1065353216   # 0x444e
        MOVI48           R7, 8388607   # 0x4454
        C_AND            R6, R7   # 0x445a
        ADDI             R7, R1, -1   # 0x445c
        SHL              R7, R9, R7, R0   # 0x4460
        SHL              R8, R9, R1, R0   # 0x4464
        OR               R9, R6, R13, R0   # 0x4468
        SHR              R1, R9, R1, R0   # 0x446c
        ADDI             R8, R8, -1   # 0x4470
        C_AND            R8, R9   # 0x4474
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x4476
        ST_PRED_LOCAL    1, 196   # 0x447a
        SETP_EQ_NP       P0, R0, R8, R7   # 0x447e
        ST_PRED_LOCAL    1, 200   # 0x4482
        SHLI             R7, R0, 23   # 0x4486
        C_OR             R6, R7   # 0x448a
        ANDI             R7, R1, 1   # 0x448c
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4490
        MOVI             R7, 0   # 0x4494
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x4498
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x449c
        PAND             P0, 2, 0   # 0x44a0
        POR              P0, 1, 0   # 0x44a2
        LD_PRED_LOCAL    2, 196   # 0x44a4
        PAND             P0, 1, 0   # 0x44a8
        ADD              R2, R6, R14, R0   # 0x44aa
        LD_PRED_LOCAL    2, 192   # 0x44ae
        POR              P0, 1, 0   # 0x44b2
        ADDI_P           R1, 0, R1, 1   # 0x44b4
        LD_PRED_LOCAL    1, 192   # 0x44b8
        MOV_P            R1, 0, R4, R0, R0   # 0x44bc
        SETP_LT_NP       P0, R0, R11, R0   # 0x44c0
        MOV_P            R1, 0, R2, R0, R0   # 0x44c4
        MOVI             R6, 127   # 0x44c8
        SETP_LT_NP       P0, R0, R6, R10   # 0x44cc
        MOVI             R10, 0   # 0x44d0
        SETP_LT_NP       P1, R0, R6, R12   # 0x44d4
        SETP_LT_NP       P2, R0, R6, R0   # 0x44d8
        MOVI48           R2, 2139095040   # 0x44dc
        MOV_P            R1, 2, R2, R0, R0   # 0x44e2
        MOV_P            R5, 1, R2, R0, R0   # 0x44e6
        LD_LOCAL         R8, 72   # 0x44ea
        SETP_EQ_NP       P1, R0, R8, R2   # 0x44ee
        MOV_P            R5, 1, R4, R0, R0   # 0x44f2
        LD_LOCAL         R7, 80   # 0x44f6
        SETP_EQ_NP       P1, R0, R7, R2   # 0x44fa
        MOV_P            R1, 1, R4, R0, R0   # 0x44fe
        MOV_P            R3, 0, R2, R0, R0   # 0x4502
        LD_LOCAL         R6, 76   # 0x4506
        SETP_EQ_NP       P0, R0, R6, R2   # 0x450a
        MOV_P            R3, 0, R4, R0, R0   # 0x450e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4512
        MOV_P            R3, 0, R2, R0, R0   # 0x4516
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x451a
        MOV_P            R1, 0, R2, R0, R0   # 0x451e
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x4522
        MOV_P            R5, 0, R2, R0, R0   # 0x4526
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x452a
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x452e
        C_MOV            R0, R8   # 0x4532
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x4534
        MOVI48           R6, 2147483648   # 0x4538
        LD_LOCAL         R0, 24   # 0x453e
        C_AND            R0, R6   # 0x4542
        LD_LOCAL         R2, 28   # 0x4544
        C_AND            R2, R6   # 0x4548
        LD_LOCAL         R7, 32   # 0x454a
        C_AND            R6, R7   # 0x454e
        C_OR             R5, R6   # 0x4550
        MOVI48           R6, 2147483647   # 0x4552
        MOV_P            R5, 2, R6, R0, R0   # 0x4558
        ST_LOCAL         R5, 48   # 0x455c
        C_OR             R1, R2   # 0x4560
        C_OR             R0, R3   # 0x4562
        MOV_P            R0, 1, R6, R0, R0   # 0x4564
        MOVI48           R2, 2147483647   # 0x4568
        ST_LOCAL         R0, 56   # 0x456e
        MOV_P            R1, 0, R2, R0, R0   # 0x4572
        ST_LOCAL         R1, 52   # 0x4576
        MOVI48           R0, 4294967295   # 0x457a
        ST_LOCAL         R0, 40   # 0x4580
        MOVI48           R0, 1900671690   # 0x4584
        ST_LOCAL         R0, 36   # 0x458a
        MOVI48           R2, 1900671690   # 0x458e
        MOVI             R13, 0   # 0x4594
        MOVI             R6, 2   # 0x4598
L459c:  LD_GLOBAL        R0, R6, 28   # 0x459c
        MULI             R8, R4, 24   # 0x45a0
        ADDI             R5, R8, 2816   # 0x45a4
        LD_GLOBAL_IDX    R5, R0, R5, 0, 0   # 0x45a8
        LD_LOCAL         R1, 20   # 0x45ac
        FSUB             R9, R5, R1, R0   # 0x45b0
        ADDI             R5, R8, 2828   # 0x45b4
        LD_GLOBAL_IDX    R5, R0, R5, 0, 0   # 0x45b8
        FSUB             R5, R5, R1, R0   # 0x45bc
        LD_LOCAL         R1, 52   # 0x45c0
        C_FMUL           R5, R1   # 0x45c4
        C_FMUL           R9, R1   # 0x45c6
        SETP_LT_F_NP     P0, R0, R9, R5   # 0x45c8
        ST_PRED_LOCAL    1, 192   # 0x45cc
        SEL              R7, 0, R5, R9, R0   # 0x45d0
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x45d4
        SEL              R12, 1, R7, R2, R0   # 0x45d8
        ADDI             R7, R8, 2820   # 0x45dc
        LD_GLOBAL_IDX    R7, R0, R7, 0, 0   # 0x45e0
        LD_LOCAL         R1, 16   # 0x45e4
        FSUB             R7, R7, R1, R0   # 0x45e8
        ADDI             R14, R8, 2832   # 0x45ec
        LD_GLOBAL_IDX    R14, R0, R14, 0, 0   # 0x45f0
        FSUB             R14, R14, R1, R0   # 0x45f4
        LD_LOCAL         R1, 56   # 0x45f8
        C_FMUL           R14, R1   # 0x45fc
        C_FMUL           R7, R1   # 0x45fe
        SETP_LT_F_NP     P1, R0, R7, R14   # 0x4600
        SEL              R11, 1, R14, R7, R0   # 0x4604
        SETP_LT_F_NP     P2, R0, R11, R12   # 0x4608
        MOV_P            R12, 2, R11, R0, R0   # 0x460c
        ADDI             R3, R8, 2836   # 0x4610
        LD_GLOBAL_IDX    R3, R0, R3, 0, 0   # 0x4614
        ADDI             R8, R8, 2824   # 0x4618
        LD_GLOBAL_IDX    R0, R0, R8, 0, 0   # 0x461c
        LD_LOCAL         R1, 12   # 0x4620
        FSUB             R0, R0, R1, R0   # 0x4624
        FSUB             R3, R3, R1, R0   # 0x4628
        LD_LOCAL         R1, 48   # 0x462c
        C_FMUL           R3, R1   # 0x4630
        C_FMUL           R0, R1   # 0x4632
        SETP_LT_F_NP     P2, R0, R0, R3   # 0x4634
        SEL              R8, 2, R3, R0, R0   # 0x4638
        SETP_LT_F_NP     P0, R0, R8, R12   # 0x463c
        MOV_P            R12, 0, R8, R0, R0   # 0x4640
        MOV_P            R14, 1, R7, R0, R0   # 0x4644
        LD_PRED_LOCAL    1, 192   # 0x4648
        MOV_P            R5, 0, R9, R0, R0   # 0x464c
        C_FMAX           R5, R10   # 0x4650
        SETP_LT_F_NP     P0, R0, R5, R14   # 0x4652
        MOV_P            R5, 0, R14, R0, R0   # 0x4656
        MOV_P            R3, 2, R0, R0, R0   # 0x465a
        SETP_LT_F_NP     P0, R0, R5, R3   # 0x465e
        MOV_P            R5, 0, R3, R0, R0   # 0x4662
        SETP_LE_F_NP     P0, R0, R5, R12   # 0x4666
        LD_LOCAL         R0, 44   # 0x466a
        C_ADDI           R0, 1   # 0x466e
        ST_LOCAL         R0, 44   # 0x4670
        BRA_PRED         4, L4946   # 0x4674
        MOVI             R0, 32   # 0x4678
        C_SUB            R0, R4   # 0x467c
        MOVI48           R7, 321332815   # 0x467e
        SHL              R3, R7, R0, R0   # 0x4684
        MOVI48           R9, 642665631   # 0x4688
        SHR              R5, R9, R4, R0   # 0x468e
        C_OR             R3, R5   # 0x4692
        ADDI             R8, R4, -32   # 0x4694
        SHR              R5, R7, R8, R0   # 0x4698
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x469c
        MOV_P            R5, 0, R3, R0, R0   # 0x46a0
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x46a4
        MOV_P            R5, 0, R9, R0, R0   # 0x46a8
        LD_GLOBAL        R3, R6, 28   # 0x46ac
        SHLI             R9, R4, 3   # 0x46b0
        ADDI48           R7, R9, 4328   # 0x46b4
        LD_GLOBAL_IDX    R12, R3, R7, 0, 0   # 0x46ba
        C_ANDI           R5, 1   # 0x46be
        SETP_NE_NPI      P0, R0, R5, 0   # 0x46c0
        BRA_PRED         0, L4878   # 0x46c4
        MOVI48           R7, 1826150832   # 0x46c8
        SHL              R0, R7, R0, R0   # 0x46ce
        MOVI48           R11, 3652301664   # 0x46d2
        SHR              R3, R11, R4, R0   # 0x46d8
        C_OR             R0, R3   # 0x46dc
        SHR              R3, R7, R8, R0   # 0x46de
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x46e2
        MOV_P            R3, 0, R0, R0, R0   # 0x46e6
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x46ea
        MOV_P            R3, 0, R11, R0, R0   # 0x46ee
        LD_GLOBAL        R0, R6, 28   # 0x46f2
        ADDI48           R7, R9, 4332   # 0x46f6
        LD_GLOBAL_IDX    R0, R0, R7, 0, 0   # 0x46fc
        C_ANDI           R3, 1   # 0x4700
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4702
        BRA_PRED         4, L493e   # 0x4706
        ADD              R14, R0, R12, R0   # 0x470a
L470e:  MULI             R0, R12, 40   # 0x470e
        LD_GLOBAL        R3, R6, 28   # 0x4712
        LD_GLOBAL_IDX    R7, R3, R0, 0, 4   # 0x4716
        LD_LOCAL         R1, 16   # 0x471a
        FSUB             R7, R1, R7, R0   # 0x471e
        LD_GLOBAL_IDX    R8, R3, R0, 0, 0   # 0x4722
        LD_LOCAL         R1, 20   # 0x4726
        FSUB             R8, R1, R8, R0   # 0x472a
        LD_LOCAL         R1, 28   # 0x472e
        FMUL             R9, R1, R8, R0   # 0x4732
        LD_LOCAL         R1, 24   # 0x4736
        FFMA_ACC_F0      R9, R7, R1   # 0x473a
        LD_GLOBAL_IDX    R11, R3, R0, 0, 8   # 0x473c
        LD_LOCAL         R1, 12   # 0x4740
        FSUB             R11, R1, R11, R0   # 0x4744
        LD_LOCAL         R1, 32   # 0x4748
        FFMA_ACC_F0      R9, R11, R1   # 0x474c
        C_FMUL           R8, R8   # 0x474e
        FFMA_F0          R7, R7, R7, R8   # 0x4750
        FFMA_ACC_F0      R7, R11, R11   # 0x4754
        LD_GLOBAL_IDX    R0, R3, R0, 0, 12   # 0x4756
        FNEG_F0          R3, R0, R0, R0   # 0x475a
        FFMA_F0          R0, R0, R3, R7   # 0x475e
        FNEG_F0          R0, R0, R0, R0   # 0x4762
        FFMA_ACC_F0      R0, R9, R9   # 0x4766
        SETP_LT_F_NP     P0, R0, R10, R0   # 0x4768
        BRA_PRED         4, L486a   # 0x476c
        MOVI48           R3, 8388608   # 0x4770
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x4776
        MOVI             R3, 24   # 0x477a
        SEL              R3, 0, R3, R10, R0   # 0x477e
        MOVI48           R6, 1266679808   # 0x4782
        FMUL             R7, R0, R6, R0   # 0x4788
        SEL              R7, 0, R7, R0, R0   # 0x478c
        MOVI48           R6, 8388607   # 0x4790
        AND              R8, R7, R6, R0   # 0x4796
        SHRI             R7, R7, 23   # 0x479a
        SUB              R3, R7, R3, R0   # 0x479e
        ADDI             R3, R3, -127   # 0x47a2
        ANDI             R7, R3, 1   # 0x47a6
        SHLI             R7, R7, 23   # 0x47aa
        C_OR             R7, R8   # 0x47ae
        MOVI48           R6, 1065353216   # 0x47b0
        C_ADD            R7, R6   # 0x47b6
        RSQRT_F32        R8, R7, R0, R0   # 0x47b8
        FMUL             R11, R7, R8, R0   # 0x47bc
        MOVI48           R10, 1056964608   # 0x47c0
        C_FMUL           R8, R10   # 0x47c6
        FNEG_F0          R6, R11, R0, R0   # 0x47c8
        FFMA_F0          R6, R6, R8, R10   # 0x47cc
        FFMA_ACC_F0      R11, R11, R6   # 0x47d0
        FNEG_F0          R10, R11, R0, R0   # 0x47d2
        FFMA_ACC_F0      R7, R10, R11   # 0x47d6
        FFMA_F0          R6, R8, R6, R8   # 0x47d8
        FFMA_F0          R6, R7, R6, R11   # 0x47dc
        ANDI             R3, R3, 1022   # 0x47e0
        SHLI             R3, R3, 22   # 0x47e4
        C_ADD            R3, R6   # 0x47e8
        MOVI48           R10, 2139095040   # 0x47ea
        SETP_EQ_NP       P0, R0, R0, R10   # 0x47f0
        MOV_P            R3, 0, R0, R0, R0   # 0x47f4
        MOVI48           R8, 2147483647   # 0x47f8
        AND              R6, R0, R8, R0   # 0x47fe
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4802
        MOV_P            R3, 0, R0, R0, R0   # 0x4806
        SETP_LT_NPI      P0, R0, R0, 0   # 0x480a
        SEL              R0, 0, R8, R3, R0   # 0x480e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x4812
        MOV_P            R3, 0, R0, R0, R0   # 0x4816
        SETP_LT_U_NP     P0, R0, R10, R6   # 0x481a
        MOVI             R10, 0   # 0x481e
        MOV_P            R3, 0, R8, R0, R0   # 0x4822
        FNEG_F0          R0, R9, R0, R0   # 0x4826
        FSUB             R6, R3, R9, R0   # 0x482a
        FSUB             R0, R0, R3, R0   # 0x482e
        MOVI48           R7, 953267991   # 0x4832
        SETP_LE_F_NP     P0, R0, R0, R7   # 0x4838
        MOV_P            R0, 0, R6, R0, R0   # 0x483c
        MOVI             R6, 2   # 0x4840
        SETP_LT_F_NP     P0, R0, R7, R0   # 0x4844
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x4848
        PAND             P0, 0, 1   # 0x484c
        LD_LOCAL         R1, 40   # 0x484e
        MOV_P            R1, 0, R12, R0, R0   # 0x4852
        ST_LOCAL         R1, 40   # 0x4856
        MOV_P            R2, 0, R0, R0, R0   # 0x485a
        LD_LOCAL         R1, 36   # 0x485e
        MOV_P            R1, 0, R0, R0, R0   # 0x4862
        ST_LOCAL         R1, 36   # 0x4866
L486a:  C_ADDI           R12, 1   # 0x486a
        SETP_LT_NP       P0, R0, R12, R14   # 0x486c
        BRA_PRED         4, L493e   # 0x4870
        BRA              L470e   # 0x4874
L4878:  LD_GLOBAL        R14, R6, 28   # 0x4878
        MULI             R0, R12, 24   # 0x487c
        ADDI             R3, R0, 2832   # 0x4880
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x4884
        ADDI             R6, R0, 2820   # 0x4888
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x488c
        C_FADD           R6, R3   # 0x4890
        ADDI             R9, R4, 1   # 0x4892
        MULI             R4, R9, 24   # 0x4896
        ADDI             R3, R4, 2832   # 0x489a
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x489e
        ADDI             R7, R4, 2820   # 0x48a2
        LD_GLOBAL_IDX    R7, R14, R7, 0, 0   # 0x48a6
        C_FADD           R7, R3   # 0x48aa
        ADDI             R3, R4, 2828   # 0x48ac
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x48b0
        ADDI             R8, R4, 2816   # 0x48b4
        LD_GLOBAL_IDX    R8, R14, R8, 0, 0   # 0x48b8
        C_FADD           R8, R3   # 0x48bc
        ADDI             R3, R0, 2828   # 0x48be
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x48c2
        ADDI             R10, R0, 2816   # 0x48c6
        LD_GLOBAL_IDX    R10, R14, R10, 0, 0   # 0x48ca
        C_FADD           R10, R3   # 0x48ce
        LD_LOCAL         R1, 28   # 0x48d0
        C_FMUL           R10, R1   # 0x48d4
        C_FMUL           R8, R1   # 0x48d6
        LD_LOCAL         R1, 24   # 0x48d8
        FFMA_F0          R3, R1, R7, R8   # 0x48dc
        FFMA_F0          R6, R1, R6, R10   # 0x48e0
        ADDI             R7, R0, 2836   # 0x48e4
        LD_GLOBAL_IDX    R7, R14, R7, 0, 0   # 0x48e8
        ADDI             R0, R0, 2824   # 0x48ec
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x48f0
        C_FADD           R0, R7   # 0x48f4
        LD_LOCAL         R1, 32   # 0x48f6
        FFMA_F0          R0, R1, R0, R6   # 0x48fa
        ADDI             R6, R4, 2836   # 0x48fe
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x4902
        ADDI             R4, R4, 2824   # 0x4906
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x490a
        C_FADD           R4, R6   # 0x490e
        FFMA_F0          R8, R1, R4, R3   # 0x4910
        MOVI             R3, 23   # 0x4914
        SETP_LT_NP       P0, R0, R3, R13   # 0x4918
        SETP_LT_F_NP     P1, R0, R0, R8   # 0x491c
        SEL              R4, 1, R12, R9, R0   # 0x4920
        BRA_PRED         0, L4936   # 0x4924
        SETP_LT_F_NP     P0, R0, R0, R8   # 0x4928
        MOV_P            R12, 0, R9, R0, R0   # 0x492c
        ST_GLOBAL_IDX    R12, R15, R13, 1, 96   # 0x4930
        C_ADDI           R13, 1   # 0x4934
L4936:  MOVI             R10, 0   # 0x4936
        MOVI             R6, 2   # 0x493a
L493e:  SETP_NE_NPI      P0, R0, R5, 0   # 0x493e
        BRA_PRED         0, L4956   # 0x4942
L4946:  SETP_EQ_NPI      P0, R0, R13, 0   # 0x4946
        BRA_PRED         0, L495a   # 0x494a
        ADDI             R13, R13, -1   # 0x494e
        LD_GLOBAL_IDX    R4, R15, R13, 1, 96   # 0x4952
L4956:  BRA              L459c   # 0x4956
L495a:  LD_LOCAL         R0, 28   # 0x495a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x495e
        BRA_PRED         4, L4b64   # 0x4962
        MOVI48           R0, 3212836864   # 0x4966
        LD_LOCAL         R1, 20   # 0x496c
        FSUB             R12, R0, R1, R0   # 0x4970
        MOVI48           R0, 8388608   # 0x4974
        LD_LOCAL         R14, 80   # 0x497a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x497e
        ST_PRED_LOCAL    1, 192   # 0x4982
        MOVI48           R8, 8388608   # 0x4986
        LD_LOCAL         R0, 124   # 0x498c
        SEL              R1, 0, R0, R14, R0   # 0x4990
        MOVI48           R0, 8388607   # 0x4994
        C_AND            R0, R1   # 0x499a
        MOVI48           R10, 8388607   # 0x499c
        MOVI48           R13, 1065353216   # 0x49a2
        C_OR             R0, R13   # 0x49a8
        RCP_F32          R2, R0, R0, R0   # 0x49aa
        FNEG_F0          R5, R0, R0, R0   # 0x49ae
        FFMA_F0          R3, R5, R2, R13   # 0x49b2
        FFMA_ACC_F0      R2, R2, R3   # 0x49b6
        FABS_F0          R3, R12, R0, R0   # 0x49b8
        MOVI48           R4, 1266679808   # 0x49bc
        C_FMUL           R3, R4   # 0x49c2
        FFMA_F0          R6, R5, R2, R13   # 0x49c4
        FFMA_F0          R7, R2, R6, R2   # 0x49c8
        MOVI48           R2, 2147483647   # 0x49cc
        C_AND            R2, R12   # 0x49d2
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x49d4
        SEL              R9, 1, R3, R2, R0   # 0x49d8
        AND              R3, R9, R10, R0   # 0x49dc
        OR               R6, R3, R13, R0   # 0x49e0
        FMUL             R3, R6, R7, R0   # 0x49e4
        FFMA_F0          R8, R5, R3, R6   # 0x49e8
        FFMA_ACC_F0      R3, R8, R7   # 0x49ec
        ADDI             R7, R3, -1   # 0x49ee
        FSUB             R8, R3, R7, R0   # 0x49f2
        MOVI48           R4, 1056964608   # 0x49f6
        C_FMUL           R8, R4   # 0x49fc
        FFMA_F0          R10, R5, R3, R6   # 0x49fe
        FFMA_F0          R0, R0, R8, R10   # 0x4a02
        ANDI             R8, R3, 1   # 0x4a06
        SETP_NE_NPI      P2, R0, R8, 0   # 0x4a0a
        SEL              R8, 2, R7, R3, R0   # 0x4a0e
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4a12
        SEL              R8, 0, R8, R3, R0   # 0x4a16
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4a1a
        MOV_P            R8, 0, R7, R0, R0   # 0x4a1e
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4a22
        SEL              R0, 0, R8, R3, R0   # 0x4a26
        ADDI             R7, R3, 1   # 0x4a2a
        FSUB             R3, R7, R3, R0   # 0x4a2e
        C_FMUL           R3, R4   # 0x4a32
        SEL              R8, 2, R7, R0, R0   # 0x4a34
        FFMA_F0          R3, R5, R3, R10   # 0x4a38
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4a3c
        SEL              R8, 0, R8, R0, R0   # 0x4a40
        MOVI             R4, 0   # 0x4a44
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x4a48
        MOV_P            R8, 0, R7, R0, R0   # 0x4a4c
        SETP_LT_F_NP     P0, R0, R4, R10   # 0x4a50
        MOV_P            R0, 0, R8, R0, R0   # 0x4a54
        SHRI             R3, R1, 23   # 0x4a58
        MOVI             R1, 0   # 0x4a5c
        MOVI             R4, 24   # 0x4a60
        LD_PRED_LOCAL    1, 192   # 0x4a64
        SEL              R7, 0, R4, R1, R0   # 0x4a68
        SUB              R3, R7, R3, R0   # 0x4a6c
        SHRI             R7, R9, 23   # 0x4a70
        SEL              R8, 1, R4, R1, R0   # 0x4a74
        C_SUB            R7, R8   # 0x4a78
        C_ADD            R3, R7   # 0x4a7a
        SHRI             R7, R0, 23   # 0x4a7c
        C_ADD            R3, R7   # 0x4a80
        MOVI             R9, 1   # 0x4a82
        SUB              R7, R9, R3, R0   # 0x4a86
        SETP_LT_NP       P0, R0, R4, R7   # 0x4a8a
        ST_PRED_LOCAL    1, 192   # 0x4a8e
        MOV_P            R7, 0, R4, R0, R0   # 0x4a92
        FFMA_F0          R5, R5, R0, R6   # 0x4a96
        MOVI48           R4, 8388607   # 0x4a9a
        AND              R6, R0, R4, R0   # 0x4aa0
        ADDI             R0, R7, -1   # 0x4aa4
        SHL              R0, R9, R0, R0   # 0x4aa8
        SHL              R8, R9, R7, R0   # 0x4aac
        ADDI             R8, R8, -1   # 0x4ab0
        MOVI48           R4, 8388608   # 0x4ab4
        OR               R9, R6, R4, R0   # 0x4aba
        C_AND            R8, R9   # 0x4abe
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x4ac0
        ST_PRED_LOCAL    1, 196   # 0x4ac4
        MOVI             R4, 0   # 0x4ac8
        SETP_EQ_NP       P0, R0, R8, R0   # 0x4acc
        ST_PRED_LOCAL    1, 200   # 0x4ad0
        SHR              R0, R9, R7, R0   # 0x4ad4
        ANDI             R7, R0, 1   # 0x4ad8
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4adc
        SETP_LT_F_NP     P1, R0, R4, R5   # 0x4ae0
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x4ae4
        PAND             P0, 2, 0   # 0x4ae8
        POR              P0, 1, 0   # 0x4aea
        LD_PRED_LOCAL    2, 196   # 0x4aec
        PAND             P0, 1, 0   # 0x4af0
        ADDI             R3, R3, -127   # 0x4af2
        SHLI             R5, R3, 23   # 0x4af6
        C_OR             R5, R6   # 0x4afa
        LD_PRED_LOCAL    2, 192   # 0x4afc
        POR              P0, 1, 0   # 0x4b00
        C_ADD            R5, R13   # 0x4b02
        ADDI_P           R0, 0, R0, 1   # 0x4b04
        LD_PRED_LOCAL    1, 192   # 0x4b08
        MOV_P            R0, 0, R1, R0, R0   # 0x4b0c
        MOVI48           R4, 4294967169   # 0x4b10
        SETP_LT_NP       P0, R0, R4, R3   # 0x4b16
        MOV_P            R0, 0, R5, R0, R0   # 0x4b1a
        LD_LOCAL         R4, 28   # 0x4b1e
        C_XOR            R4, R12   # 0x4b22
        MOVI48           R5, 2147483648   # 0x4b24
        C_AND            R4, R5   # 0x4b2a
        MOVI             R5, 127   # 0x4b2c
        SETP_LT_NP       P0, R0, R5, R3   # 0x4b30
        MOVI48           R5, 2139095040   # 0x4b34
        MOV_P            R0, 0, R5, R0, R0   # 0x4b3a
        SETP_EQ_NP       P0, R0, R14, R5   # 0x4b3e
        MOV_P            R0, 0, R1, R0, R0   # 0x4b42
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4b46
        MOV_P            R0, 1, R1, R0, R0   # 0x4b4a
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4b4e
        MOV_P            R0, 1, R5, R0, R0   # 0x4b52
        SETP_EQ_NP       P1, R0, R2, R5   # 0x4b56
        MOV_P            R0, 1, R5, R0, R0   # 0x4b5a
        C_OR             R4, R0   # 0x4b5e
        BRA              L4d56   # 0x4b60
L4b64:  MOVI48           R0, 8388608   # 0x4b64
        LD_LOCAL         R14, 80   # 0x4b6a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4b6e
        ST_PRED_LOCAL    1, 192   # 0x4b72
        MOVI48           R8, 8388608   # 0x4b76
        LD_LOCAL         R0, 124   # 0x4b7c
        SEL              R1, 0, R0, R14, R0   # 0x4b80
        MOVI48           R0, 8388607   # 0x4b84
        C_AND            R0, R1   # 0x4b8a
        MOVI48           R10, 8388607   # 0x4b8c
        MOVI48           R13, 1065353216   # 0x4b92
        C_OR             R0, R13   # 0x4b98
        RCP_F32          R2, R0, R0, R0   # 0x4b9a
        FNEG_F0          R5, R0, R0, R0   # 0x4b9e
        FFMA_F0          R3, R5, R2, R13   # 0x4ba2
        FFMA_ACC_F0      R2, R2, R3   # 0x4ba6
        LD_LOCAL         R3, 20   # 0x4ba8
        FSUB             R12, R13, R3, R0   # 0x4bac
        FABS_F0          R3, R12, R0, R0   # 0x4bb0
        MOVI48           R4, 1266679808   # 0x4bb4
        C_FMUL           R3, R4   # 0x4bba
        FFMA_F0          R6, R5, R2, R13   # 0x4bbc
        FFMA_F0          R7, R2, R6, R2   # 0x4bc0
        MOVI48           R2, 2147483647   # 0x4bc4
        C_AND            R2, R12   # 0x4bca
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x4bcc
        SEL              R9, 1, R3, R2, R0   # 0x4bd0
        AND              R3, R9, R10, R0   # 0x4bd4
        OR               R6, R3, R13, R0   # 0x4bd8
        FMUL             R3, R6, R7, R0   # 0x4bdc
        FFMA_F0          R8, R5, R3, R6   # 0x4be0
        FFMA_ACC_F0      R3, R8, R7   # 0x4be4
        ADDI             R7, R3, -1   # 0x4be6
        FSUB             R8, R3, R7, R0   # 0x4bea
        MOVI48           R4, 1056964608   # 0x4bee
        C_FMUL           R8, R4   # 0x4bf4
        FFMA_F0          R10, R5, R3, R6   # 0x4bf6
        FFMA_F0          R0, R0, R8, R10   # 0x4bfa
        ANDI             R8, R3, 1   # 0x4bfe
        SETP_NE_NPI      P2, R0, R8, 0   # 0x4c02
        SEL              R8, 2, R7, R3, R0   # 0x4c06
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4c0a
        SEL              R8, 0, R8, R3, R0   # 0x4c0e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4c12
        MOV_P            R8, 0, R7, R0, R0   # 0x4c16
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4c1a
        SEL              R0, 0, R8, R3, R0   # 0x4c1e
        ADDI             R7, R3, 1   # 0x4c22
        FSUB             R3, R7, R3, R0   # 0x4c26
        C_FMUL           R3, R4   # 0x4c2a
        SEL              R8, 2, R7, R0, R0   # 0x4c2c
        FFMA_F0          R3, R5, R3, R10   # 0x4c30
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4c34
        SEL              R8, 0, R8, R0, R0   # 0x4c38
        MOVI             R11, 0   # 0x4c3c
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x4c40
        MOV_P            R8, 0, R7, R0, R0   # 0x4c44
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4c48
        MOV_P            R0, 0, R8, R0, R0   # 0x4c4c
        SHRI             R1, R1, 23   # 0x4c50
        MOVI             R4, 24   # 0x4c54
        LD_PRED_LOCAL    1, 192   # 0x4c58
        SEL              R3, 0, R4, R11, R0   # 0x4c5c
        SUB              R1, R3, R1, R0   # 0x4c60
        SHRI             R3, R9, 23   # 0x4c64
        SEL              R7, 1, R4, R11, R0   # 0x4c68
        C_SUB            R3, R7   # 0x4c6c
        C_ADD            R1, R3   # 0x4c6e
        SHRI             R3, R0, 23   # 0x4c70
        C_ADD            R3, R1   # 0x4c74
        MOVI             R1, 1   # 0x4c76
        SUB              R7, R1, R3, R0   # 0x4c7a
        SETP_LT_NP       P0, R0, R4, R7   # 0x4c7e
        ST_PRED_LOCAL    1, 192   # 0x4c82
        MOV_P            R7, 0, R4, R0, R0   # 0x4c86
        FFMA_F0          R5, R5, R0, R6   # 0x4c8a
        MOVI48           R4, 8388607   # 0x4c8e
        AND              R6, R0, R4, R0   # 0x4c94
        ADDI             R0, R7, -1   # 0x4c98
        SHL              R0, R1, R0, R0   # 0x4c9c
        SHL              R8, R1, R7, R0   # 0x4ca0
        ADDI             R8, R8, -1   # 0x4ca4
        MOVI48           R4, 8388608   # 0x4ca8
        OR               R9, R6, R4, R0   # 0x4cae
        C_AND            R8, R9   # 0x4cb2
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x4cb4
        ST_PRED_LOCAL    1, 196   # 0x4cb8
        MOVI             R10, 0   # 0x4cbc
        SETP_EQ_NP       P0, R0, R8, R0   # 0x4cc0
        ST_PRED_LOCAL    1, 200   # 0x4cc4
        SHR              R0, R9, R7, R0   # 0x4cc8
        ANDI             R7, R0, 1   # 0x4ccc
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4cd0
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x4cd4
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x4cd8
        PAND             P0, 2, 0   # 0x4cdc
        POR              P0, 1, 0   # 0x4cde
        LD_PRED_LOCAL    2, 196   # 0x4ce0
        PAND             P0, 1, 0   # 0x4ce4
        ADDI             R3, R3, -127   # 0x4ce6
        SHLI             R5, R3, 23   # 0x4cea
        C_OR             R5, R6   # 0x4cee
        LD_PRED_LOCAL    2, 192   # 0x4cf0
        POR              P0, 1, 0   # 0x4cf4
        C_ADD            R5, R13   # 0x4cf6
        ADDI_P           R0, 0, R0, 1   # 0x4cf8
        LD_PRED_LOCAL    1, 192   # 0x4cfc
        MOV_P            R0, 0, R10, R0, R0   # 0x4d00
        MOVI48           R4, 4294967169   # 0x4d04
        SETP_LT_NP       P0, R0, R4, R3   # 0x4d0a
        MOV_P            R0, 0, R5, R0, R0   # 0x4d0e
        MOVI             R4, 127   # 0x4d12
        SETP_LT_NP       P0, R0, R4, R3   # 0x4d16
        MOVI48           R5, 2139095040   # 0x4d1a
        MOV_P            R0, 0, R5, R0, R0   # 0x4d20
        SETP_EQ_NP       P0, R0, R14, R5   # 0x4d24
        MOV_P            R0, 0, R10, R0, R0   # 0x4d28
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4d2c
        MOV_P            R0, 1, R10, R0, R0   # 0x4d30
        LD_LOCAL         R3, 28   # 0x4d34
        C_XOR            R3, R12   # 0x4d38
        MOVI48           R4, 2147483648   # 0x4d3a
        C_AND            R3, R4   # 0x4d40
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4d42
        MOV_P            R0, 1, R5, R0, R0   # 0x4d46
        SETP_EQ_NP       P1, R0, R2, R5   # 0x4d4a
        MOV_P            R0, 1, R5, R0, R0   # 0x4d4e
        OR               R4, R0, R3, R0   # 0x4d52
L4d56:  MOVI48           R0, 2147483647   # 0x4d56
        SEL              R0, 0, R0, R4, R0   # 0x4d5c
        MOV_P            R4, 1, R0, R0, R0   # 0x4d60
        OR               R0, R2, R14, R0   # 0x4d64
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x4d68
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x4d6c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x4d70
        MOVI48           R0, 2147483647   # 0x4d74
        MOV_P            R4, 2, R0, R0, R0   # 0x4d7a
        MOV_P            R4, 1, R0, R0, R0   # 0x4d7e
        MOV_P            R4, 0, R0, R0, R0   # 0x4d82
        MOVI48           R2, 4294967295   # 0x4d86
        LD_LOCAL         R0, 36   # 0x4d8c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x4d90
        BRA_PRED         4, L4d9e   # 0x4d94
        ST_LOCAL         R4, 36   # 0x4d98
        C_MOV            R2, R1   # 0x4d9c
L4d9e:  ST_LOCAL         R2, 48   # 0x4d9e
        LD_LOCAL         R0, 24   # 0x4da2
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4da6
        BRA_PRED         4, L4fda   # 0x4daa
        MOVI48           R0, 3212836864   # 0x4dae
        LD_LOCAL         R1, 16   # 0x4db4
        FSUB             R12, R0, R1, R0   # 0x4db8
        MOVI48           R0, 8388608   # 0x4dbc
        LD_LOCAL         R14, 76   # 0x4dc2
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4dc6
        ST_PRED_LOCAL    1, 192   # 0x4dca
        MOVI48           R8, 8388608   # 0x4dce
        LD_LOCAL         R0, 120   # 0x4dd4
        SEL              R5, 0, R0, R14, R0   # 0x4dd8
        MOVI48           R0, 8388607   # 0x4ddc
        C_AND            R0, R5   # 0x4de2
        MOVI48           R10, 8388607   # 0x4de4
        C_OR             R0, R13   # 0x4dea
        RCP_F32          R2, R0, R0, R0   # 0x4dec
        FNEG_F0          R4, R0, R0, R0   # 0x4df0
        FFMA_F0          R3, R4, R2, R13   # 0x4df4
        FFMA_ACC_F0      R2, R2, R3   # 0x4df8
        FABS_F0          R3, R12, R0, R0   # 0x4dfa
        MOVI48           R1, 1266679808   # 0x4dfe
        C_FMUL           R3, R1   # 0x4e04
        FFMA_F0          R6, R4, R2, R13   # 0x4e06
        FFMA_F0          R7, R2, R6, R2   # 0x4e0a
        MOVI48           R1, 2147483647   # 0x4e0e
        AND              R2, R12, R1, R0   # 0x4e14
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x4e18
        SEL              R9, 1, R3, R2, R0   # 0x4e1c
        AND              R3, R9, R10, R0   # 0x4e20
        OR               R6, R3, R13, R0   # 0x4e24
        FMUL             R3, R6, R7, R0   # 0x4e28
        FFMA_F0          R8, R4, R3, R6   # 0x4e2c
        FFMA_ACC_F0      R3, R8, R7   # 0x4e30
        ADDI             R7, R3, -1   # 0x4e32
        FSUB             R8, R3, R7, R0   # 0x4e36
        MOVI48           R1, 1056964608   # 0x4e3a
        C_FMUL           R8, R1   # 0x4e40
        FFMA_F0          R10, R4, R3, R6   # 0x4e42
        FFMA_F0          R0, R0, R8, R10   # 0x4e46
        ANDI             R8, R3, 1   # 0x4e4a
        SETP_NE_NPI      P2, R0, R8, 0   # 0x4e4e
        SEL              R8, 2, R7, R3, R0   # 0x4e52
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4e56
        SEL              R8, 0, R8, R3, R0   # 0x4e5a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4e5e
        MOV_P            R8, 0, R7, R0, R0   # 0x4e62
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4e66
        SEL              R0, 0, R8, R3, R0   # 0x4e6a
        ADDI             R7, R3, 1   # 0x4e6e
        FSUB             R3, R7, R3, R0   # 0x4e72
        C_FMUL           R3, R1   # 0x4e76
        SEL              R8, 2, R7, R0, R0   # 0x4e78
        FFMA_F0          R3, R4, R3, R10   # 0x4e7c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4e80
        SEL              R8, 0, R8, R0, R0   # 0x4e84
        MOVI             R1, 0   # 0x4e88
        SETP_LT_F_NP     P0, R0, R1, R3   # 0x4e8c
        MOV_P            R8, 0, R7, R0, R0   # 0x4e90
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x4e94
        MOVI             R10, 0   # 0x4e98
        MOV_P            R0, 0, R8, R0, R0   # 0x4e9c
        SHRI             R3, R5, 23   # 0x4ea0
        MOVI             R1, 24   # 0x4ea4
        LD_PRED_LOCAL    1, 192   # 0x4ea8
        SEL              R5, 0, R1, R10, R0   # 0x4eac
        SUB              R3, R5, R3, R0   # 0x4eb0
        SHRI             R5, R9, 23   # 0x4eb4
        SEL              R7, 1, R1, R10, R0   # 0x4eb8
        C_SUB            R5, R7   # 0x4ebc
        C_ADD            R3, R5   # 0x4ebe
        SHRI             R5, R0, 23   # 0x4ec0
        C_ADD            R3, R5   # 0x4ec4
        MOVI             R8, 1   # 0x4ec6
        SUB              R5, R8, R3, R0   # 0x4eca
        SETP_LT_NP       P0, R0, R1, R5   # 0x4ece
        ST_PRED_LOCAL    1, 192   # 0x4ed2
        MOV_P            R5, 0, R1, R0, R0   # 0x4ed6
        FFMA_F0          R4, R4, R0, R6   # 0x4eda
        MOVI48           R1, 8388607   # 0x4ede
        AND              R6, R0, R1, R0   # 0x4ee4
        ADDI             R0, R5, -1   # 0x4ee8
        SHL              R0, R8, R0, R0   # 0x4eec
        SHL              R7, R8, R5, R0   # 0x4ef0
        ADDI             R7, R7, -1   # 0x4ef4
        MOVI48           R1, 8388608   # 0x4ef8
        OR               R8, R6, R1, R0   # 0x4efe
        C_AND            R7, R8   # 0x4f02
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x4f04
        ST_PRED_LOCAL    1, 196   # 0x4f08
        SETP_EQ_NP       P0, R0, R7, R0   # 0x4f0c
        ST_PRED_LOCAL    1, 200   # 0x4f10
        SHR              R0, R8, R5, R0   # 0x4f14
        ANDI             R5, R0, 1   # 0x4f18
        SETP_NE_NPI      P0, R0, R5, 0   # 0x4f1c
        SETP_LT_F_NP     P1, R0, R10, R4   # 0x4f20
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4f24
        PAND             P0, 2, 0   # 0x4f28
        POR              P0, 1, 0   # 0x4f2a
        LD_PRED_LOCAL    2, 196   # 0x4f2c
        PAND             P0, 1, 0   # 0x4f30
        ADDI             R3, R3, -127   # 0x4f32
        SHLI             R4, R3, 23   # 0x4f36
        C_OR             R4, R6   # 0x4f3a
        LD_PRED_LOCAL    2, 192   # 0x4f3c
        POR              P0, 1, 0   # 0x4f40
        C_ADD            R4, R13   # 0x4f42
        ADDI_P           R0, 0, R0, 1   # 0x4f44
        LD_PRED_LOCAL    1, 192   # 0x4f48
        MOV_P            R0, 0, R10, R0, R0   # 0x4f4c
        MOVI48           R1, 4294967169   # 0x4f50
        SETP_LT_NP       P0, R0, R1, R3   # 0x4f56
        MOV_P            R0, 0, R4, R0, R0   # 0x4f5a
        MOVI             R1, 127   # 0x4f5e
        SETP_LT_NP       P0, R0, R1, R3   # 0x4f62
        MOVI48           R5, 2139095040   # 0x4f66
        MOV_P            R0, 0, R5, R0, R0   # 0x4f6c
        SETP_EQ_NP       P0, R0, R14, R5   # 0x4f70
        MOV_P            R0, 0, R10, R0, R0   # 0x4f74
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4f78
        MOV_P            R0, 1, R10, R0, R0   # 0x4f7c
        LD_LOCAL         R1, 24   # 0x4f80
        C_XOR            R1, R12   # 0x4f84
        MOVI48           R3, 2147483648   # 0x4f86
        C_AND            R1, R3   # 0x4f8c
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4f8e
        MOV_P            R0, 1, R5, R0, R0   # 0x4f92
        SETP_EQ_NP       P1, R0, R2, R5   # 0x4f96
        MOV_P            R0, 1, R5, R0, R0   # 0x4f9a
        OR               R4, R0, R1, R0   # 0x4f9e
        MOVI48           R0, 2147483647   # 0x4fa2
        SEL              R0, 0, R0, R4, R0   # 0x4fa8
        MOV_P            R4, 1, R0, R0, R0   # 0x4fac
        OR               R0, R2, R14, R0   # 0x4fb0
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x4fb4
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x4fb8
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x4fbc
        MOVI48           R0, 2147483647   # 0x4fc0
        MOV_P            R4, 2, R0, R0, R0   # 0x4fc6
        MOV_P            R4, 1, R0, R0, R0   # 0x4fca
        MOV_P            R4, 0, R0, R0, R0   # 0x4fce
        MOVI             R0, 2   # 0x4fd2
        BRA              L51fa   # 0x4fd6
L4fda:  MOVI48           R0, 8388608   # 0x4fda
        LD_LOCAL         R14, 76   # 0x4fe0
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4fe4
        ST_PRED_LOCAL    1, 192   # 0x4fe8
        MOVI48           R8, 8388608   # 0x4fec
        LD_LOCAL         R0, 120   # 0x4ff2
        SEL              R5, 0, R0, R14, R0   # 0x4ff6
        MOVI48           R0, 8388607   # 0x4ffa
        C_AND            R0, R5   # 0x5000
        MOVI48           R10, 8388607   # 0x5002
        C_OR             R0, R13   # 0x5008
        RCP_F32          R1, R0, R0, R0   # 0x500a
        FNEG_F0          R4, R0, R0, R0   # 0x500e
        FFMA_F0          R2, R4, R1, R13   # 0x5012
        FFMA_ACC_F0      R1, R1, R2   # 0x5016
        LD_LOCAL         R2, 16   # 0x5018
        FSUB             R12, R13, R2, R0   # 0x501c
        FABS_F0          R3, R12, R0, R0   # 0x5020
        MOVI48           R2, 1266679808   # 0x5024
        C_FMUL           R3, R2   # 0x502a
        FFMA_F0          R6, R4, R1, R13   # 0x502c
        FFMA_F0          R7, R1, R6, R1   # 0x5030
        MOVI48           R1, 2147483647   # 0x5034
        C_AND            R1, R12   # 0x503a
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x503c
        SEL              R9, 1, R3, R1, R0   # 0x5040
        AND              R3, R9, R10, R0   # 0x5044
        OR               R6, R3, R13, R0   # 0x5048
        FMUL             R3, R6, R7, R0   # 0x504c
        FFMA_F0          R8, R4, R3, R6   # 0x5050
        FFMA_ACC_F0      R3, R8, R7   # 0x5054
        ADDI             R7, R3, -1   # 0x5056
        FSUB             R8, R3, R7, R0   # 0x505a
        MOVI48           R2, 1056964608   # 0x505e
        C_FMUL           R8, R2   # 0x5064
        FFMA_F0          R10, R4, R3, R6   # 0x5066
        FFMA_F0          R0, R0, R8, R10   # 0x506a
        ANDI             R8, R3, 1   # 0x506e
        SETP_NE_NPI      P2, R0, R8, 0   # 0x5072
        SEL              R8, 2, R7, R3, R0   # 0x5076
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x507a
        SEL              R8, 0, R8, R3, R0   # 0x507e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5082
        MOV_P            R8, 0, R7, R0, R0   # 0x5086
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x508a
        SEL              R0, 0, R8, R3, R0   # 0x508e
        ADDI             R7, R3, 1   # 0x5092
        FSUB             R3, R7, R3, R0   # 0x5096
        C_FMUL           R3, R2   # 0x509a
        SEL              R8, 2, R7, R0, R0   # 0x509c
        FFMA_F0          R3, R4, R3, R10   # 0x50a0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x50a4
        SEL              R8, 0, R8, R0, R0   # 0x50a8
        MOVI             R2, 0   # 0x50ac
        SETP_LT_F_NP     P0, R0, R2, R3   # 0x50b0
        MOV_P            R8, 0, R7, R0, R0   # 0x50b4
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x50b8
        MOVI             R10, 0   # 0x50bc
        MOV_P            R0, 0, R8, R0, R0   # 0x50c0
        SHRI             R3, R5, 23   # 0x50c4
        MOVI             R2, 24   # 0x50c8
        LD_PRED_LOCAL    1, 192   # 0x50cc
        SEL              R5, 0, R2, R10, R0   # 0x50d0
        SUB              R3, R5, R3, R0   # 0x50d4
        SHRI             R5, R9, 23   # 0x50d8
        SEL              R7, 1, R2, R10, R0   # 0x50dc
        C_SUB            R5, R7   # 0x50e0
        C_ADD            R3, R5   # 0x50e2
        SHRI             R5, R0, 23   # 0x50e4
        C_ADD            R3, R5   # 0x50e8
        MOVI             R8, 1   # 0x50ea
        SUB              R5, R8, R3, R0   # 0x50ee
        SETP_LT_NP       P0, R0, R2, R5   # 0x50f2
        ST_PRED_LOCAL    1, 192   # 0x50f6
        MOV_P            R5, 0, R2, R0, R0   # 0x50fa
        FFMA_F0          R4, R4, R0, R6   # 0x50fe
        MOVI48           R2, 8388607   # 0x5102
        AND              R6, R0, R2, R0   # 0x5108
        ADDI             R0, R5, -1   # 0x510c
        SHL              R0, R8, R0, R0   # 0x5110
        SHL              R7, R8, R5, R0   # 0x5114
        ADDI             R7, R7, -1   # 0x5118
        MOVI48           R2, 8388608   # 0x511c
        OR               R8, R6, R2, R0   # 0x5122
        C_AND            R7, R8   # 0x5126
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x5128
        ST_PRED_LOCAL    1, 196   # 0x512c
        SETP_EQ_NP       P0, R0, R7, R0   # 0x5130
        ST_PRED_LOCAL    1, 200   # 0x5134
        SHR              R0, R8, R5, R0   # 0x5138
        ANDI             R5, R0, 1   # 0x513c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5140
        SETP_LT_F_NP     P1, R0, R10, R4   # 0x5144
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5148
        PAND             P0, 2, 0   # 0x514c
        POR              P0, 1, 0   # 0x514e
        LD_PRED_LOCAL    2, 196   # 0x5150
        PAND             P0, 1, 0   # 0x5154
        ADDI             R3, R3, -127   # 0x5156
        SHLI             R4, R3, 23   # 0x515a
        C_OR             R4, R6   # 0x515e
        LD_PRED_LOCAL    2, 192   # 0x5160
        POR              P0, 1, 0   # 0x5164
        C_ADD            R4, R13   # 0x5166
        ADDI_P           R0, 0, R0, 1   # 0x5168
        LD_PRED_LOCAL    1, 192   # 0x516c
        MOV_P            R0, 0, R10, R0, R0   # 0x5170
        MOVI48           R2, 4294967169   # 0x5174
        SETP_LT_NP       P0, R0, R2, R3   # 0x517a
        MOV_P            R0, 0, R4, R0, R0   # 0x517e
        MOVI             R2, 127   # 0x5182
        SETP_LT_NP       P0, R0, R2, R3   # 0x5186
        MOVI48           R5, 2139095040   # 0x518a
        MOV_P            R0, 0, R5, R0, R0   # 0x5190
        SETP_EQ_NP       P0, R0, R14, R5   # 0x5194
        MOV_P            R0, 0, R10, R0, R0   # 0x5198
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x519c
        MOV_P            R0, 1, R10, R0, R0   # 0x51a0
        LD_LOCAL         R2, 24   # 0x51a4
        C_XOR            R2, R12   # 0x51a8
        MOVI48           R3, 2147483648   # 0x51aa
        C_AND            R2, R3   # 0x51b0
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x51b2
        MOV_P            R0, 1, R5, R0, R0   # 0x51b6
        SETP_EQ_NP       P1, R0, R1, R5   # 0x51ba
        MOV_P            R0, 1, R5, R0, R0   # 0x51be
        OR               R4, R0, R2, R0   # 0x51c2
        MOVI48           R0, 2147483647   # 0x51c6
        SEL              R0, 0, R0, R4, R0   # 0x51cc
        MOV_P            R4, 1, R0, R0, R0   # 0x51d0
        OR               R0, R1, R14, R0   # 0x51d4
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x51d8
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x51dc
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x51e0
        MOVI48           R0, 2147483647   # 0x51e4
        MOV_P            R4, 2, R0, R0, R0   # 0x51ea
        MOV_P            R4, 1, R0, R0, R0   # 0x51ee
        MOV_P            R4, 0, R0, R0, R0   # 0x51f2
        MOVI             R0, 3   # 0x51f6
L51fa:  LD_LOCAL         R1, 36   # 0x51fa
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x51fe
        BRA_PRED         4, L520e   # 0x5202
        ST_LOCAL         R4, 36   # 0x5206
        ST_LOCAL         R0, 48   # 0x520a
L520e:  LD_LOCAL         R0, 32   # 0x520e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5212
        BRA_PRED         4, L5446   # 0x5216
        MOVI48           R0, 3212836864   # 0x521a
        LD_LOCAL         R1, 12   # 0x5220
        FSUB             R12, R0, R1, R0   # 0x5224
        MOVI48           R0, 8388608   # 0x5228
        LD_LOCAL         R14, 72   # 0x522e
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x5232
        ST_PRED_LOCAL    1, 192   # 0x5236
        MOVI48           R8, 8388608   # 0x523a
        LD_LOCAL         R0, 116   # 0x5240
        SEL              R5, 0, R0, R14, R0   # 0x5244
        MOVI48           R0, 8388607   # 0x5248
        C_AND            R0, R5   # 0x524e
        MOVI48           R10, 8388607   # 0x5250
        C_OR             R0, R13   # 0x5256
        RCP_F32          R2, R0, R0, R0   # 0x5258
        FNEG_F0          R4, R0, R0, R0   # 0x525c
        FFMA_F0          R3, R4, R2, R13   # 0x5260
        FFMA_ACC_F0      R2, R2, R3   # 0x5264
        FABS_F0          R3, R12, R0, R0   # 0x5266
        MOVI48           R1, 1266679808   # 0x526a
        C_FMUL           R3, R1   # 0x5270
        FFMA_F0          R6, R4, R2, R13   # 0x5272
        FFMA_F0          R7, R2, R6, R2   # 0x5276
        MOVI48           R1, 2147483647   # 0x527a
        AND              R2, R12, R1, R0   # 0x5280
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x5284
        SEL              R9, 1, R3, R2, R0   # 0x5288
        AND              R3, R9, R10, R0   # 0x528c
        OR               R6, R3, R13, R0   # 0x5290
        FMUL             R3, R6, R7, R0   # 0x5294
        FFMA_F0          R8, R4, R3, R6   # 0x5298
        FFMA_ACC_F0      R3, R8, R7   # 0x529c
        ADDI             R7, R3, -1   # 0x529e
        FSUB             R8, R3, R7, R0   # 0x52a2
        MOVI48           R1, 1056964608   # 0x52a6
        C_FMUL           R8, R1   # 0x52ac
        FFMA_F0          R10, R4, R3, R6   # 0x52ae
        FFMA_F0          R0, R0, R8, R10   # 0x52b2
        ANDI             R8, R3, 1   # 0x52b6
        SETP_NE_NPI      P2, R0, R8, 0   # 0x52ba
        SEL              R8, 2, R7, R3, R0   # 0x52be
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x52c2
        SEL              R8, 0, R8, R3, R0   # 0x52c6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x52ca
        MOV_P            R8, 0, R7, R0, R0   # 0x52ce
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x52d2
        SEL              R0, 0, R8, R3, R0   # 0x52d6
        ADDI             R7, R3, 1   # 0x52da
        FSUB             R3, R7, R3, R0   # 0x52de
        C_FMUL           R3, R1   # 0x52e2
        SEL              R8, 2, R7, R0, R0   # 0x52e4
        FFMA_F0          R3, R4, R3, R10   # 0x52e8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x52ec
        SEL              R8, 0, R8, R0, R0   # 0x52f0
        MOVI             R1, 0   # 0x52f4
        SETP_LT_F_NP     P0, R0, R1, R3   # 0x52f8
        MOV_P            R8, 0, R7, R0, R0   # 0x52fc
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x5300
        MOVI             R10, 0   # 0x5304
        MOV_P            R0, 0, R8, R0, R0   # 0x5308
        SHRI             R3, R5, 23   # 0x530c
        MOVI             R1, 24   # 0x5310
        LD_PRED_LOCAL    1, 192   # 0x5314
        SEL              R5, 0, R1, R10, R0   # 0x5318
        SUB              R3, R5, R3, R0   # 0x531c
        SHRI             R5, R9, 23   # 0x5320
        SEL              R7, 1, R1, R10, R0   # 0x5324
        C_SUB            R5, R7   # 0x5328
        C_ADD            R3, R5   # 0x532a
        SHRI             R5, R0, 23   # 0x532c
        C_ADD            R3, R5   # 0x5330
        MOVI             R8, 1   # 0x5332
        SUB              R5, R8, R3, R0   # 0x5336
        SETP_LT_NP       P0, R0, R1, R5   # 0x533a
        ST_PRED_LOCAL    1, 192   # 0x533e
        MOV_P            R5, 0, R1, R0, R0   # 0x5342
        FFMA_F0          R4, R4, R0, R6   # 0x5346
        MOVI48           R1, 8388607   # 0x534a
        AND              R6, R0, R1, R0   # 0x5350
        ADDI             R0, R5, -1   # 0x5354
        SHL              R0, R8, R0, R0   # 0x5358
        SHL              R7, R8, R5, R0   # 0x535c
        ADDI             R7, R7, -1   # 0x5360
        MOVI48           R1, 8388608   # 0x5364
        OR               R8, R6, R1, R0   # 0x536a
        C_AND            R7, R8   # 0x536e
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x5370
        ST_PRED_LOCAL    1, 196   # 0x5374
        SETP_EQ_NP       P0, R0, R7, R0   # 0x5378
        ST_PRED_LOCAL    1, 200   # 0x537c
        SHR              R0, R8, R5, R0   # 0x5380
        ANDI             R5, R0, 1   # 0x5384
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5388
        SETP_LT_F_NP     P1, R0, R10, R4   # 0x538c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5390
        PAND             P0, 2, 0   # 0x5394
        POR              P0, 1, 0   # 0x5396
        LD_PRED_LOCAL    2, 196   # 0x5398
        PAND             P0, 1, 0   # 0x539c
        ADDI             R3, R3, -127   # 0x539e
        SHLI             R4, R3, 23   # 0x53a2
        C_OR             R4, R6   # 0x53a6
        LD_PRED_LOCAL    2, 192   # 0x53a8
        POR              P0, 1, 0   # 0x53ac
        C_ADD            R4, R13   # 0x53ae
        ADDI_P           R0, 0, R0, 1   # 0x53b0
        LD_PRED_LOCAL    1, 192   # 0x53b4
        MOV_P            R0, 0, R10, R0, R0   # 0x53b8
        MOVI48           R1, 4294967169   # 0x53bc
        SETP_LT_NP       P0, R0, R1, R3   # 0x53c2
        MOV_P            R0, 0, R4, R0, R0   # 0x53c6
        MOVI             R1, 127   # 0x53ca
        SETP_LT_NP       P0, R0, R1, R3   # 0x53ce
        MOVI48           R4, 2139095040   # 0x53d2
        MOV_P            R0, 0, R4, R0, R0   # 0x53d8
        SETP_EQ_NP       P0, R0, R14, R4   # 0x53dc
        MOV_P            R0, 0, R10, R0, R0   # 0x53e0
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x53e4
        MOV_P            R0, 1, R10, R0, R0   # 0x53e8
        LD_LOCAL         R8, 32   # 0x53ec
        XOR              R1, R12, R8, R0   # 0x53f0
        MOVI48           R3, 2147483648   # 0x53f4
        C_AND            R1, R3   # 0x53fa
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x53fc
        MOV_P            R0, 1, R4, R0, R0   # 0x5400
        SETP_EQ_NP       P1, R0, R2, R4   # 0x5404
        MOV_P            R0, 1, R4, R0, R0   # 0x5408
        C_OR             R1, R0   # 0x540c
        MOVI48           R0, 2147483647   # 0x540e
        SEL              R0, 0, R0, R1, R0   # 0x5414
        MOV_P            R1, 1, R0, R0, R0   # 0x5418
        OR               R0, R2, R14, R0   # 0x541c
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x5420
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x5424
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5428
        MOVI48           R0, 2147483647   # 0x542c
        MOV_P            R1, 2, R0, R0, R0   # 0x5432
        MOV_P            R1, 1, R0, R0, R0   # 0x5436
        MOV_P            R1, 0, R0, R0, R0   # 0x543a
        MOVI             R0, 4   # 0x543e
        BRA              L566e   # 0x5442
L5446:  MOVI48           R0, 1082130432   # 0x5446
        LD_LOCAL         R1, 12   # 0x544c
        FSUB             R12, R0, R1, R0   # 0x5450
        MOVI48           R0, 8388608   # 0x5454
        LD_LOCAL         R14, 72   # 0x545a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x545e
        ST_PRED_LOCAL    1, 192   # 0x5462
        MOVI48           R8, 8388608   # 0x5466
        LD_LOCAL         R0, 116   # 0x546c
        SEL              R5, 0, R0, R14, R0   # 0x5470
        MOVI48           R0, 8388607   # 0x5474
        C_AND            R0, R5   # 0x547a
        MOVI48           R10, 8388607   # 0x547c
        C_OR             R0, R13   # 0x5482
        RCP_F32          R2, R0, R0, R0   # 0x5484
        FNEG_F0          R4, R0, R0, R0   # 0x5488
        FFMA_F0          R3, R4, R2, R13   # 0x548c
        FFMA_ACC_F0      R2, R2, R3   # 0x5490
        FABS_F0          R3, R12, R0, R0   # 0x5492
        MOVI48           R1, 1266679808   # 0x5496
        C_FMUL           R3, R1   # 0x549c
        FFMA_F0          R6, R4, R2, R13   # 0x549e
        FFMA_F0          R7, R2, R6, R2   # 0x54a2
        MOVI48           R1, 2147483647   # 0x54a6
        AND              R2, R12, R1, R0   # 0x54ac
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x54b0
        SEL              R9, 1, R3, R2, R0   # 0x54b4
        AND              R3, R9, R10, R0   # 0x54b8
        OR               R6, R3, R13, R0   # 0x54bc
        FMUL             R3, R6, R7, R0   # 0x54c0
        FFMA_F0          R8, R4, R3, R6   # 0x54c4
        FFMA_ACC_F0      R3, R8, R7   # 0x54c8
        ADDI             R7, R3, -1   # 0x54ca
        FSUB             R8, R3, R7, R0   # 0x54ce
        MOVI48           R1, 1056964608   # 0x54d2
        C_FMUL           R8, R1   # 0x54d8
        FFMA_F0          R10, R4, R3, R6   # 0x54da
        FFMA_F0          R0, R0, R8, R10   # 0x54de
        ANDI             R8, R3, 1   # 0x54e2
        SETP_NE_NPI      P2, R0, R8, 0   # 0x54e6
        SEL              R8, 2, R7, R3, R0   # 0x54ea
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x54ee
        SEL              R8, 0, R8, R3, R0   # 0x54f2
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x54f6
        MOV_P            R8, 0, R7, R0, R0   # 0x54fa
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x54fe
        SEL              R0, 0, R8, R3, R0   # 0x5502
        ADDI             R7, R3, 1   # 0x5506
        FSUB             R3, R7, R3, R0   # 0x550a
        C_FMUL           R3, R1   # 0x550e
        SEL              R8, 2, R7, R0, R0   # 0x5510
        FFMA_F0          R3, R4, R3, R10   # 0x5514
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5518
        SEL              R8, 0, R8, R0, R0   # 0x551c
        MOVI             R1, 0   # 0x5520
        SETP_LT_F_NP     P0, R0, R1, R3   # 0x5524
        MOV_P            R8, 0, R7, R0, R0   # 0x5528
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x552c
        MOVI             R10, 0   # 0x5530
        MOV_P            R0, 0, R8, R0, R0   # 0x5534
        SHRI             R3, R5, 23   # 0x5538
        MOVI             R1, 24   # 0x553c
        LD_PRED_LOCAL    1, 192   # 0x5540
        SEL              R5, 0, R1, R10, R0   # 0x5544
        SUB              R3, R5, R3, R0   # 0x5548
        SHRI             R5, R9, 23   # 0x554c
        SEL              R7, 1, R1, R10, R0   # 0x5550
        C_SUB            R5, R7   # 0x5554
        C_ADD            R3, R5   # 0x5556
        SHRI             R5, R0, 23   # 0x5558
        C_ADD            R3, R5   # 0x555c
        MOVI             R8, 1   # 0x555e
        SUB              R5, R8, R3, R0   # 0x5562
        SETP_LT_NP       P0, R0, R1, R5   # 0x5566
        ST_PRED_LOCAL    1, 192   # 0x556a
        MOV_P            R5, 0, R1, R0, R0   # 0x556e
        FFMA_F0          R4, R4, R0, R6   # 0x5572
        MOVI48           R1, 8388607   # 0x5576
        AND              R6, R0, R1, R0   # 0x557c
        ADDI             R0, R5, -1   # 0x5580
        SHL              R0, R8, R0, R0   # 0x5584
        SHL              R7, R8, R5, R0   # 0x5588
        ADDI             R7, R7, -1   # 0x558c
        MOVI48           R1, 8388608   # 0x5590
        OR               R8, R6, R1, R0   # 0x5596
        C_AND            R7, R8   # 0x559a
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x559c
        ST_PRED_LOCAL    1, 196   # 0x55a0
        SETP_EQ_NP       P0, R0, R7, R0   # 0x55a4
        ST_PRED_LOCAL    1, 200   # 0x55a8
        SHR              R0, R8, R5, R0   # 0x55ac
        ANDI             R5, R0, 1   # 0x55b0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x55b4
        SETP_LT_F_NP     P1, R0, R10, R4   # 0x55b8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x55bc
        PAND             P0, 2, 0   # 0x55c0
        POR              P0, 1, 0   # 0x55c2
        LD_PRED_LOCAL    2, 196   # 0x55c4
        PAND             P0, 1, 0   # 0x55c8
        ADDI             R3, R3, -127   # 0x55ca
        SHLI             R4, R3, 23   # 0x55ce
        C_OR             R4, R6   # 0x55d2
        LD_PRED_LOCAL    2, 192   # 0x55d4
        POR              P0, 1, 0   # 0x55d8
        C_ADD            R4, R13   # 0x55da
        ADDI_P           R0, 0, R0, 1   # 0x55dc
        LD_PRED_LOCAL    1, 192   # 0x55e0
        MOV_P            R0, 0, R10, R0, R0   # 0x55e4
        MOVI48           R1, 4294967169   # 0x55e8
        SETP_LT_NP       P0, R0, R1, R3   # 0x55ee
        MOV_P            R0, 0, R4, R0, R0   # 0x55f2
        MOVI             R1, 127   # 0x55f6
        SETP_LT_NP       P0, R0, R1, R3   # 0x55fa
        MOVI48           R4, 2139095040   # 0x55fe
        MOV_P            R0, 0, R4, R0, R0   # 0x5604
        SETP_EQ_NP       P0, R0, R14, R4   # 0x5608
        MOV_P            R0, 0, R10, R0, R0   # 0x560c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5610
        MOV_P            R0, 1, R10, R0, R0   # 0x5614
        LD_LOCAL         R8, 32   # 0x5618
        XOR              R1, R12, R8, R0   # 0x561c
        MOVI48           R3, 2147483648   # 0x5620
        C_AND            R1, R3   # 0x5626
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5628
        MOV_P            R0, 1, R4, R0, R0   # 0x562c
        SETP_EQ_NP       P1, R0, R2, R4   # 0x5630
        MOV_P            R0, 1, R4, R0, R0   # 0x5634
        C_OR             R1, R0   # 0x5638
        MOVI48           R0, 2147483647   # 0x563a
        SEL              R0, 0, R0, R1, R0   # 0x5640
        MOV_P            R1, 1, R0, R0, R0   # 0x5644
        OR               R0, R2, R14, R0   # 0x5648
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x564c
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x5650
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5654
        MOVI48           R0, 2147483647   # 0x5658
        MOV_P            R1, 2, R0, R0, R0   # 0x565e
        MOV_P            R1, 1, R0, R0, R0   # 0x5662
        MOV_P            R1, 0, R0, R0, R0   # 0x5666
        MOVI             R0, 5   # 0x566a
L566e:  LD_LOCAL         R2, 36   # 0x566e
        SETP_LT_F_NP     P0, R0, R1, R2   # 0x5672
        LD_LOCAL         R14, 48   # 0x5676
        BRA_PRED         4, L5684   # 0x567a
        ST_LOCAL         R1, 36   # 0x567e
        C_MOV            R14, R0   # 0x5682
L5684:  MOVI             R1, 2   # 0x5684
        SETP_LT_NP       P0, R0, R1, R14   # 0x5688
        LD_LOCAL         R3, 64   # 0x568c
        LD_LOCAL         R5, 68   # 0x5690
        LD_LOCAL         R12, 100   # 0x5694
        LD_LOCAL         R6, 84   # 0x5698
        LD_LOCAL         R7, 88   # 0x569c
        LD_LOCAL         R9, 92   # 0x56a0
        LD_LOCAL         R2, 28   # 0x56a4
        BRA_PRED         0, L56d0   # 0x56a8
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x56ac
        LD_LOCAL         R11, 24   # 0x56b0
        BRA_PRED         0, L5708   # 0x56b4
        SETP_EQ_NPI      P0, R0, R14, 1   # 0x56b8
        BRA_PRED         0, L573e   # 0x56bc
        SETP_EQ_NPI      P0, R0, R14, 2   # 0x56c0
        BRA_PRED         4, L5780   # 0x56c4
        MOVI48           R3, 1065353216   # 0x56c8
        C_BRA            L5726   # 0x56ce
L56d0:  SETP_EQ_NPI      P0, R0, R14, 3   # 0x56d0
        LD_LOCAL         R11, 24   # 0x56d4
        BRA_PRED         0, L5720   # 0x56d8
        SETP_EQ_NPI      P0, R0, R14, 4   # 0x56dc
        BRA_PRED         0, L5760   # 0x56e0
        SETP_EQ_NPI      P0, R0, R14, 5   # 0x56e4
        BRA_PRED         4, L5780   # 0x56e8
        MOVI48           R5, 3212836864   # 0x56ec
        MOVI             R6, 0   # 0x56f2
        MOVI             R7, 0   # 0x56f6
        MOVI             R9, 0   # 0x56fa
        MOVI             R12, 0   # 0x56fe
        MOVI             R3, 0   # 0x5702
        C_BRA            L5780   # 0x5706
L5708:  MOVI             R3, 0   # 0x5708
        MOVI48           R12, 1065353216   # 0x570c
        MOVI48           R7, 1048576000   # 0x5712
        MOVI48           R6, 1061158912   # 0x5718
        C_BRA            L5754   # 0x571e
L5720:  MOVI48           R3, 3212836864   # 0x5720
L5726:  MOVI             R12, 0   # 0x5726
        MOVI48           R6, 1061158912   # 0x572a
        MOVI48           R7, 1061158912   # 0x5730
        MOVI48           R9, 1061158912   # 0x5736
        C_BRA            L575a   # 0x573c
L573e:  MOVI             R3, 0   # 0x573e
        MOVI48           R12, 3212836864   # 0x5742
        MOVI48           R7, 1061158912   # 0x5748
        MOVI48           R6, 1048576000   # 0x574e
L5754:  MOVI48           R9, 1048576000   # 0x5754
L575a:  MOVI             R5, 0   # 0x575a
        C_BRA            L5780   # 0x575e
L5760:  MOVI48           R5, 1065353216   # 0x5760
        MOVI             R12, 0   # 0x5766
        MOVI48           R6, 1061158912   # 0x576a
        MOVI48           R7, 1061158912   # 0x5770
        MOVI48           R9, 1061158912   # 0x5776
        MOVI             R3, 0   # 0x577c
L5780:  LD_LOCAL         R0, 12   # 0x5780
        LD_LOCAL         R4, 36   # 0x5784
        FFMA_F0          R13, R8, R4, R0   # 0x5788
        LD_LOCAL         R0, 16   # 0x578c
        FFMA_F0          R11, R11, R4, R0   # 0x5790
        LD_LOCAL         R0, 20   # 0x5794
        FFMA_F0          R4, R2, R4, R0   # 0x5798
        MOVI48           R0, 4294967295   # 0x579c
        SETP_LT_NP       P0, R0, R0, R14   # 0x57a2
        ST_LOCAL         R4, 52   # 0x57a6
        ST_LOCAL         R11, 56   # 0x57aa
        ST_LOCAL         R13, 48   # 0x57ae
        BRA_PRED         4, L57d0   # 0x57b2
        MOVI             R2, 0   # 0x57b6
        MOVI             R4, 0   # 0x57ba
        MOVI             R1, 0   # 0x57be
        MOVI             R11, 0   # 0x57c2
        MOVI48           R13, 8388608   # 0x57c6
        BRA              L5a8c   # 0x57cc
L57d0:  LD_GLOBAL        R14, R1, 28   # 0x57d0
        LD_LOCAL         R1, 40   # 0x57d4
        MULI             R2, R1, 40   # 0x57d8
        LD_GLOBAL_IDX    R0, R14, R2, 0, 8   # 0x57dc
        FSUB             R3, R13, R0, R0   # 0x57e0
        ST_LOCAL         R3, 68   # 0x57e4
        LD_GLOBAL_IDX    R0, R14, R2, 0, 4   # 0x57e8
        FSUB             R5, R11, R0, R0   # 0x57ec
        ST_LOCAL         R5, 64   # 0x57f0
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x57f4
        FSUB             R0, R4, R0, R0   # 0x57f8
        ST_LOCAL         R0, 36   # 0x57fc
        FMUL             R0, R0, R0, R0   # 0x5800
        FFMA_ACC_F0      R0, R5, R5   # 0x5804
        FFMA_ACC_F0      R0, R3, R3   # 0x5806
        MOVI48           R11, 1266679808   # 0x5808
        FMUL             R4, R0, R11, R0   # 0x580e
        MOVI48           R10, 8388608   # 0x5812
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x5818
        SEL              R4, 0, R4, R0, R0   # 0x581c
        MOVI             R5, 24   # 0x5820
        MOVI             R3, 0   # 0x5824
        SEL              R5, 0, R5, R3, R0   # 0x5828
        SHRI             R6, R4, 23   # 0x582c
        SUB              R5, R6, R5, R0   # 0x5830
        MOVI48           R3, 8388607   # 0x5834
        C_AND            R4, R3   # 0x583a
        MOVI48           R12, 8388607   # 0x583c
        ADDI             R5, R5, -127   # 0x5842
        ANDI             R6, R5, 1   # 0x5846
        SHLI             R6, R6, 23   # 0x584a
        C_OR             R4, R6   # 0x584e
        MOVI48           R13, 1065353216   # 0x5850
        C_ADD            R4, R13   # 0x5856
        RSQRT_F32        R6, R4, R0, R0   # 0x5858
        FMUL             R7, R4, R6, R0   # 0x585c
        MOVI48           R3, 1056964608   # 0x5860
        C_FMUL           R6, R3   # 0x5866
        FNEG_F0          R8, R7, R0, R0   # 0x5868
        FFMA_F0          R8, R8, R6, R3   # 0x586c
        FFMA_ACC_F0      R7, R7, R8   # 0x5870
        FNEG_F0          R9, R7, R0, R0   # 0x5872
        FFMA_ACC_F0      R4, R9, R7   # 0x5876
        FFMA_ACC_F0      R6, R6, R8   # 0x5878
        FFMA_F0          R4, R4, R6, R7   # 0x587a
        ANDI             R5, R5, 1022   # 0x587e
        SHLI             R5, R5, 22   # 0x5882
        C_ADD            R4, R5   # 0x5886
        MOVI48           R8, 2139095040   # 0x5888
        SETP_EQ_NP       P0, R0, R0, R8   # 0x588e
        MOV_P            R4, 0, R0, R0, R0   # 0x5892
        MOVI48           R7, 2147483647   # 0x5896
        AND              R5, R0, R7, R0   # 0x589c
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x58a0
        MOV_P            R4, 0, R0, R0, R0   # 0x58a4
        SETP_LT_NPI      P0, R0, R0, 0   # 0x58a8
        SEL              R0, 0, R7, R4, R0   # 0x58ac
        SETP_NE_NPI      P0, R0, R5, 0   # 0x58b0
        MOV_P            R4, 0, R0, R0, R0   # 0x58b4
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x58b8
        MOV_P            R4, 0, R7, R0, R0   # 0x58bc
        AND              R5, R4, R7, R0   # 0x58c0
        FMUL             R0, R5, R11, R0   # 0x58c4
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x58c8
        SEL              R9, 0, R0, R5, R0   # 0x58cc
        AND              R0, R9, R12, R0   # 0x58d0
        C_OR             R0, R13   # 0x58d4
        RCP_F32          R7, R0, R0, R0   # 0x58d6
        FNEG_F0          R6, R0, R0, R0   # 0x58da
        FFMA_F0          R8, R6, R7, R13   # 0x58de
        FFMA_ACC_F0      R7, R7, R8   # 0x58e2
        FFMA_F0          R8, R6, R7, R13   # 0x58e4
        FFMA_ACC_F0      R7, R7, R8   # 0x58e8
        FFMA_F0          R8, R6, R7, R13   # 0x58ea
        FFMA_ACC_F0      R7, R8, R7   # 0x58ee
        ADDI             R8, R7, -1   # 0x58f0
        FSUB             R10, R7, R8, R0   # 0x58f4
        C_FMUL           R10, R3   # 0x58f8
        FFMA_F0          R11, R6, R7, R13   # 0x58fa
        FFMA_F0          R0, R0, R10, R11   # 0x58fe
        ANDI             R10, R7, 1   # 0x5902
        SETP_NE_NPI      P1, R0, R10, 0   # 0x5906
        SEL              R10, 1, R8, R7, R0   # 0x590a
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x590e
        SEL              R10, 2, R10, R7, R0   # 0x5912
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5916
        MOV_P            R10, 2, R8, R0, R0   # 0x591a
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x591e
        SEL              R8, 2, R10, R7, R0   # 0x5922
        ADDI             R0, R7, 1   # 0x5926
        FSUB             R7, R0, R7, R0   # 0x592a
        C_FMUL           R7, R3   # 0x592e
        SEL              R10, 1, R0, R8, R0   # 0x5930
        FFMA_F0          R7, R6, R7, R11   # 0x5934
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5938
        SEL              R10, 1, R10, R8, R0   # 0x593c
        MOVI             R3, 0   # 0x5940
        SETP_LT_F_NP     P1, R0, R3, R7   # 0x5944
        MOV_P            R10, 1, R0, R0, R0   # 0x5948
        MOVI             R0, 0   # 0x594c
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x5950
        MOV_P            R8, 1, R10, R0, R0   # 0x5954
        SHRI             R0, R9, 23   # 0x5958
        MOVI             R9, 24   # 0x595c
        SEL              R7, 0, R9, R3, R0   # 0x5960
        SUB              R0, R7, R0, R0   # 0x5964
        SHRI             R7, R8, 23   # 0x5968
        C_ADD            R0, R7   # 0x596c
        MOVI48           R3, 4294967170   # 0x596e
        SUB              R7, R3, R0, R0   # 0x5974
        SETP_LT_NP       P0, R0, R9, R7   # 0x5978
        ST_PRED_LOCAL    1, 192   # 0x597c
        MOVI             R3, 24   # 0x5980
        MOV_P            R7, 0, R3, R0, R0   # 0x5984
        FFMA_F0          R9, R6, R8, R13   # 0x5988
        MOVI48           R3, 8388607   # 0x598c
        C_AND            R8, R3   # 0x5992
        ADDI             R6, R7, -1   # 0x5994
        MOVI             R3, 1   # 0x5998
        SHL              R10, R3, R6, R0   # 0x599c
        SHL              R11, R3, R7, R0   # 0x59a0
        MOVI48           R3, 8388608   # 0x59a4
        OR               R12, R8, R3, R0   # 0x59aa
        SHR              R6, R12, R7, R0   # 0x59ae
        ADDI             R7, R11, -1   # 0x59b2
        C_AND            R7, R12   # 0x59b6
        SETP_LT_U_NP     P0, R0, R10, R7   # 0x59b8
        ST_PRED_LOCAL    1, 196   # 0x59bc
        SETP_EQ_NP       P0, R0, R7, R10   # 0x59c0
        ST_PRED_LOCAL    1, 200   # 0x59c4
        MOVI             R10, 0   # 0x59c8
        SHLI             R7, R0, 23   # 0x59cc
        C_OR             R7, R8   # 0x59d0
        ANDI             R8, R6, 1   # 0x59d2
        SETP_NE_NPI      P0, R0, R8, 0   # 0x59d6
        SETP_LT_F_NP     P1, R0, R10, R9   # 0x59da
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x59de
        PAND             P0, 2, 0   # 0x59e2
        POR              P0, 1, 0   # 0x59e4
        LD_PRED_LOCAL    2, 196   # 0x59e6
        PAND             P0, 1, 0   # 0x59ea
        C_ADD            R7, R13   # 0x59ec
        LD_LOCAL         R3, 24   # 0x59ee
        MOVI48           R3, 4294967169   # 0x59f2
        LD_PRED_LOCAL    2, 192   # 0x59f8
        POR              P0, 1, 0   # 0x59fc
        ADDI_P           R6, 0, R6, 1   # 0x59fe
        LD_PRED_LOCAL    1, 192   # 0x5a02
        MOV_P            R6, 0, R10, R0, R0   # 0x5a06
        SETP_LT_NP       P0, R0, R3, R0   # 0x5a0a
        LD_LOCAL         R8, 32   # 0x5a0e
        MOV_P            R6, 0, R7, R0, R0   # 0x5a12
        MOVI             R3, 127   # 0x5a16
        SETP_LT_NP       P0, R0, R3, R0   # 0x5a1a
        MOVI48           R3, 2139095040   # 0x5a1e
        MOV_P            R6, 0, R3, R0, R0   # 0x5a24
        SETP_EQ_NP       P0, R0, R5, R3   # 0x5a28
        MOV_P            R6, 0, R10, R0, R0   # 0x5a2c
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x5a30
        MOV_P            R6, 0, R3, R0, R0   # 0x5a34
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x5a38
        LD_LOCAL         R5, 68   # 0x5a3c
        LD_LOCAL         R3, 64   # 0x5a40
        MOVI48           R0, 2147483648   # 0x5a44
        C_AND            R0, R4   # 0x5a4a
        OR               R12, R6, R0, R0   # 0x5a4c
        MOVI48           R0, 2147483647   # 0x5a50
        MOV_P            R12, 0, R0, R0, R0   # 0x5a56
        C_SHLI           R1, 2   # 0x5a5a
        ADDI             R0, R1, 2560   # 0x5a5c
        MOVI48           R13, 8388608   # 0x5a60
        LD_GLOBAL_IDX    R11, R14, R2, 0, 36   # 0x5a66
        LD_GLOBAL_IDX    R1, R14, R2, 0, 32   # 0x5a6a
        LD_GLOBAL_IDX    R4, R14, R2, 0, 28   # 0x5a6e
        LD_GLOBAL_IDX    R9, R14, R2, 0, 24   # 0x5a72
        LD_GLOBAL_IDX    R7, R14, R2, 0, 20   # 0x5a76
        LD_GLOBAL_IDX    R6, R14, R2, 0, 16   # 0x5a7a
        LD_GLOBAL_IDX    R2, R14, R0, 0, 0   # 0x5a7e
        C_FMUL           R5, R12   # 0x5a82
        C_FMUL           R3, R12   # 0x5a84
        LD_LOCAL         R0, 36   # 0x5a86
        C_FMUL           R12, R0   # 0x5a8a
L5a8c:  LD_LOCAL         R0, 132   # 0x5a8c
        C_FMUL           R1, R0   # 0x5a90
        ST_LOCAL         R1, 40   # 0x5a92
        LD_LOCAL         R0, 136   # 0x5a96
        FMUL             R14, R0, R4, R0   # 0x5a9a
        LD_LOCAL         R0, 128   # 0x5a9e
        C_FMUL           R11, R0   # 0x5aa2
        ST_LOCAL         R11, 36   # 0x5aa4
        SETP_LT_F_NP     P0, R0, R10, R4   # 0x5aa8
        MOVI             R11, 2   # 0x5aac
        ST_LOCAL         R12, 100   # 0x5ab0
        ST_LOCAL         R3, 64   # 0x5ab4
        ST_LOCAL         R5, 68   # 0x5ab8
        BRA_PRED         4, L5adc   # 0x5abc
        MOVI48           R1, 2147483647   # 0x5ac0
        MOVI48           R5, 8388607   # 0x5ac6
        LD_LOCAL         R2, 104   # 0x5acc
        LD_LOCAL         R3, 108   # 0x5ad0
        LD_LOCAL         R4, 112   # 0x5ad4
        BRA              L6f42   # 0x5ad8
L5adc:  LD_LOCAL         R0, 28   # 0x5adc
        FMUL             R0, R0, R12, R0   # 0x5ae0
        LD_LOCAL         R1, 24   # 0x5ae4
        FFMA_ACC_F0      R0, R3, R1   # 0x5ae8
        FFMA_F0          R1, R5, R8, R0   # 0x5aea
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x5aee
        FNEG_F0          R13, R5, R0, R0   # 0x5af2
        MOV_P            R13, 0, R5, R0, R0   # 0x5af6
        FNEG_F0          R4, R3, R0, R0   # 0x5afa
        MOV_P            R4, 0, R3, R0, R0   # 0x5afe
        FNEG_F0          R0, R12, R0, R0   # 0x5b02
        MOV_P            R0, 0, R12, R0, R0   # 0x5b06
        ST_LOCAL         R0, 76   # 0x5b0a
        LD_LOCAL         R0, 96   # 0x5b0e
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x5b12
        MOVI48           R8, 3212836864   # 0x5b16
        ST_LOCAL         R4, 72   # 0x5b1c
        BRA_PRED         0, L5d88   # 0x5b20
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x5b24
        SEL              R4, 0, R7, R9, R0   # 0x5b28
        SETP_LT_F_NP     P0, R0, R9, R6   # 0x5b2c
        SEL              R0, 0, R6, R4, R0   # 0x5b30
        SETP_LT_F_NP     P0, R0, R7, R6   # 0x5b34
        MOV_P            R4, 0, R0, R0, R0   # 0x5b38
        LD_LOCAL         R3, 140   # 0x5b3c
        SHLI             R0, R3, 13   # 0x5b40
        C_XOR            R0, R3   # 0x5b44
        SHRI             R5, R0, 17   # 0x5b46
        C_XOR            R0, R5   # 0x5b4a
        SHLI             R5, R0, 5   # 0x5b4c
        C_XOR            R0, R5   # 0x5b50
        ST_LOCAL         R0, 140   # 0x5b52
        SHRI             R0, R0, 8   # 0x5b56
        CVT_F32_U32      R5, R0, R0, R0   # 0x5b5a
        MOVI48           R0, 864026624   # 0x5b5e
        C_FMUL           R5, R0   # 0x5b64
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5b66
        MOVI48           R3, 1056964608   # 0x5b6a
        BRA_PRED         0, L5d68   # 0x5b70
        FABS_F0          R0, R4, R0, R0   # 0x5b74
        MOVI48           R8, 1266679808   # 0x5b78
        C_FMUL           R0, R8   # 0x5b7e
        MOVI48           R8, 2147483647   # 0x5b80
        ST_LOCAL         R6, 84   # 0x5b86
        AND              R6, R4, R8, R0   # 0x5b8a
        ST_LOCAL         R7, 88   # 0x5b8e
        MOVI48           R7, 8388608   # 0x5b92
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x5b98
        SEL              R10, 0, R0, R6, R0   # 0x5b9c
        MOVI48           R0, 8388607   # 0x5ba0
        C_AND            R0, R10   # 0x5ba6
        MOVI48           R11, 1065353216   # 0x5ba8
        C_OR             R0, R11   # 0x5bae
        RCP_F32          R7, R0, R0, R0   # 0x5bb0
        ST_LOCAL         R9, 92   # 0x5bb4
        FNEG_F0          R9, R0, R0, R0   # 0x5bb8
        FFMA_F0          R8, R9, R7, R11   # 0x5bbc
        FFMA_ACC_F0      R7, R7, R8   # 0x5bc0
        FFMA_F0          R8, R9, R7, R11   # 0x5bc2
        FFMA_ACC_F0      R7, R7, R8   # 0x5bc6
        FFMA_F0          R8, R9, R7, R11   # 0x5bc8
        MOVI48           R12, 1065353216   # 0x5bcc
        FFMA_ACC_F0      R7, R8, R7   # 0x5bd2
        ADDI             R8, R7, -1   # 0x5bd4
        FSUB             R11, R7, R8, R0   # 0x5bd8
        C_FMUL           R11, R3   # 0x5bdc
        FFMA_ACC_F0      R12, R9, R7   # 0x5bde
        FFMA_F0          R0, R0, R11, R12   # 0x5be0
        ANDI             R11, R7, 1   # 0x5be4
        SETP_NE_NPI      P1, R0, R11, 0   # 0x5be8
        SEL              R11, 1, R8, R7, R0   # 0x5bec
        ST_LOCAL         R14, 116   # 0x5bf0
        MOVI             R14, 1   # 0x5bf4
        ST_LOCAL         R13, 80   # 0x5bf8
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5bfc
        SEL              R11, 2, R11, R7, R0   # 0x5c00
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5c04
        MOV_P            R11, 2, R8, R0, R0   # 0x5c08
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5c0c
        SEL              R8, 2, R11, R7, R0   # 0x5c10
        ADDI             R0, R7, 1   # 0x5c14
        FSUB             R7, R0, R7, R0   # 0x5c18
        C_FMUL           R7, R3   # 0x5c1c
        SEL              R11, 1, R0, R8, R0   # 0x5c1e
        FFMA_F0          R7, R9, R7, R12   # 0x5c22
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5c26
        SEL              R11, 1, R11, R8, R0   # 0x5c2a
        MOVI             R3, 0   # 0x5c2e
        SETP_LT_F_NP     P1, R0, R3, R7   # 0x5c32
        MOV_P            R11, 1, R0, R0, R0   # 0x5c36
        MOVI             R0, 0   # 0x5c3a
        SETP_LT_F_NP     P1, R0, R0, R12   # 0x5c3e
        MOV_P            R8, 1, R11, R0, R0   # 0x5c42
        SHRI             R0, R10, 23   # 0x5c46
        MOVI             R11, 0   # 0x5c4a
        MOVI             R3, 24   # 0x5c4e
        SEL              R7, 0, R3, R11, R0   # 0x5c52
        SUB              R0, R7, R0, R0   # 0x5c56
        SHRI             R7, R8, 23   # 0x5c5a
        C_ADD            R0, R7   # 0x5c5e
        MOVI48           R7, 4294967170   # 0x5c60
        C_SUB            R7, R0   # 0x5c66
        SETP_LT_NP       P0, R0, R3, R7   # 0x5c68
        ST_PRED_LOCAL    1, 192   # 0x5c6c
        MOV_P            R7, 0, R3, R0, R0   # 0x5c70
        MOVI48           R3, 1065353216   # 0x5c74
        FFMA_F0          R10, R9, R8, R3   # 0x5c7a
        MOVI48           R3, 8388607   # 0x5c7e
        C_AND            R8, R3   # 0x5c84
        ADDI             R9, R7, -1   # 0x5c86
        SHL              R12, R14, R9, R0   # 0x5c8a
        SHL              R13, R14, R7, R0   # 0x5c8e
        MOVI48           R3, 8388608   # 0x5c92
        OR               R14, R8, R3, R0   # 0x5c98
        SHR              R9, R14, R7, R0   # 0x5c9c
        ADDI             R7, R13, -1   # 0x5ca0
        C_AND            R7, R14   # 0x5ca4
        LD_LOCAL         R14, 116   # 0x5ca6
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x5caa
        ST_PRED_LOCAL    1, 196   # 0x5cae
        LD_LOCAL         R13, 80   # 0x5cb2
        LD_LOCAL         R3, 24   # 0x5cb6
        MOVI48           R3, 4294967169   # 0x5cba
        SETP_EQ_NP       P0, R0, R7, R12   # 0x5cc0
        ST_PRED_LOCAL    1, 200   # 0x5cc4
        LD_LOCAL         R12, 100   # 0x5cc8
        SHLI             R7, R0, 23   # 0x5ccc
        C_OR             R7, R8   # 0x5cd0
        ANDI             R8, R9, 1   # 0x5cd2
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5cd6
        MOVI             R8, 0   # 0x5cda
        SETP_LT_F_NP     P1, R0, R8, R10   # 0x5cde
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x5ce2
        MOVI             R10, 0   # 0x5ce6
        PAND             P0, 2, 0   # 0x5cea
        POR              P0, 1, 0   # 0x5cec
        LD_PRED_LOCAL    2, 196   # 0x5cee
        PAND             P0, 1, 0   # 0x5cf2
        MOVI48           R8, 1065353216   # 0x5cf4
        C_ADD            R7, R8   # 0x5cfa
        LD_PRED_LOCAL    2, 192   # 0x5cfc
        POR              P0, 1, 0   # 0x5d00
        ADDI_P           R9, 0, R9, 1   # 0x5d02
        LD_PRED_LOCAL    1, 192   # 0x5d06
        MOV_P            R9, 0, R11, R0, R0   # 0x5d0a
        SETP_LT_NP       P0, R0, R3, R0   # 0x5d0e
        MOVI48           R8, 3212836864   # 0x5d12
        MOV_P            R9, 0, R7, R0, R0   # 0x5d18
        LD_LOCAL         R7, 88   # 0x5d1c
        MOVI             R3, 127   # 0x5d20
        SETP_LT_NP       P0, R0, R3, R0   # 0x5d24
        MOVI48           R3, 2139095040   # 0x5d28
        MOV_P            R9, 0, R3, R0, R0   # 0x5d2e
        SETP_EQ_NP       P0, R0, R6, R3   # 0x5d32
        MOV_P            R9, 0, R11, R0, R0   # 0x5d36
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x5d3a
        MOV_P            R9, 0, R3, R0, R0   # 0x5d3e
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x5d42
        LD_LOCAL         R6, 84   # 0x5d46
        MOVI48           R0, 2147483648   # 0x5d4a
        C_AND            R0, R4   # 0x5d50
        C_OR             R0, R9   # 0x5d52
        LD_LOCAL         R9, 92   # 0x5d54
        MOVI48           R3, 2147483647   # 0x5d58
        MOV_P            R0, 0, R3, R0, R0   # 0x5d5e
        C_FMUL           R6, R0   # 0x5d62
        C_FMUL           R7, R0   # 0x5d64
        C_FMUL           R9, R0   # 0x5d66
L5d68:  LD_LOCAL         R3, 48   # 0x5d68
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5d6c
        LD_LOCAL         R4, 72   # 0x5d70
        BRA_PRED         4, L5d8c   # 0x5d74
        MOVI48           R1, 2147483647   # 0x5d78
        MOVI48           R5, 8388607   # 0x5d7e
        BRA              L6522   # 0x5d84
L5d88:  LD_LOCAL         R3, 48   # 0x5d88
L5d8c:  LD_LOCAL         R0, 128   # 0x5d8c
        C_FMUL           R0, R9   # 0x5d90
        ST_LOCAL         R0, 128   # 0x5d92
        LD_LOCAL         R0, 132   # 0x5d96
        C_FMUL           R0, R7   # 0x5d9a
        ST_LOCAL         R0, 132   # 0x5d9c
        LD_LOCAL         R0, 136   # 0x5da0
        C_FMUL           R0, R6   # 0x5da4
        ST_LOCAL         R0, 136   # 0x5da6
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x5daa
        MOVI48           R5, 8388607   # 0x5dae
        BRA_PRED         0, L64c2   # 0x5db4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x5db8
        LD_LOCAL         R4, 76   # 0x5dbc
        LD_LOCAL         R3, 24   # 0x5dc0
        BRA_PRED         0, L6538   # 0x5dc4
        ST_LOCAL         R13, 80   # 0x5dc8
        ST_LOCAL         R14, 116   # 0x5dcc
        ST_LOCAL         R9, 92   # 0x5dd0
        ST_LOCAL         R7, 88   # 0x5dd4
        ST_LOCAL         R6, 84   # 0x5dd8
        MOVI48           R3, 1065353216   # 0x5ddc
        MOVI48           R5, 864026624   # 0x5de2
        LD_LOCAL         R6, 140   # 0x5de8
L5dec:  SHLI             R0, R6, 13   # 0x5dec
        C_XOR            R0, R6   # 0x5df0
        SHRI             R1, R0, 17   # 0x5df2
        C_XOR            R0, R1   # 0x5df6
        SHLI             R1, R0, 5   # 0x5df8
        C_XOR            R1, R0   # 0x5dfc
        SHLI             R0, R1, 13   # 0x5dfe
        C_XOR            R0, R1   # 0x5e02
        SHRI             R2, R0, 17   # 0x5e04
        C_XOR            R0, R2   # 0x5e08
        SHLI             R2, R0, 5   # 0x5e0a
        XOR              R6, R2, R0, R0   # 0x5e0e
        C_SHRI           R1, 8   # 0x5e12
        SHRI             R0, R6, 8   # 0x5e14
        CVT_F32_U32      R0, R0, R0, R0   # 0x5e18
        CVT_F32_U32      R1, R1, R0, R0   # 0x5e1c
        C_FMUL           R0, R5   # 0x5e20
        C_FMUL           R1, R5   # 0x5e22
        C_FADD           R0, R0   # 0x5e24
        C_FADD           R1, R1   # 0x5e26
        C_FADD           R0, R8   # 0x5e28
        C_FADD           R1, R8   # 0x5e2a
        FMUL             R2, R0, R0, R0   # 0x5e2c
        FFMA_ACC_F0      R2, R1, R1   # 0x5e30
        SETP_LE_F_NP     P0, R0, R3, R2   # 0x5e32
        BRA_PRED         0, L5dec   # 0x5e36
        ST_LOCAL         R6, 140   # 0x5e3a
        FSUB             R7, R3, R2, R0   # 0x5e3e
        MOVI48           R2, 1266679808   # 0x5e42
        FMUL             R2, R7, R2, R0   # 0x5e48
        MOVI48           R3, 8388608   # 0x5e4c
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x5e52
        SEL              R2, 0, R2, R7, R0   # 0x5e56
        MOVI             R11, 0   # 0x5e5a
        MOVI             R13, 24   # 0x5e5e
        SEL              R4, 0, R13, R11, R0   # 0x5e62
        MOVI48           R14, 1065353216   # 0x5e66
        SHRI             R5, R2, 23   # 0x5e6c
        SUB              R4, R5, R4, R0   # 0x5e70
        MOVI48           R3, 8388607   # 0x5e74
        C_AND            R2, R3   # 0x5e7a
        ADDI             R6, R4, -127   # 0x5e7c
        ANDI             R4, R6, 1   # 0x5e80
        SHLI             R4, R4, 23   # 0x5e84
        C_OR             R2, R4   # 0x5e88
        C_ADD            R2, R14   # 0x5e8a
        RSQRT_F32        R4, R2, R0, R0   # 0x5e8c
        FMUL             R5, R2, R4, R0   # 0x5e90
        MOVI48           R3, 1056964608   # 0x5e94
        C_FMUL           R4, R3   # 0x5e9a
        FNEG_F0          R8, R5, R0, R0   # 0x5e9c
        FFMA_F0          R8, R8, R4, R3   # 0x5ea0
        FFMA_ACC_F0      R5, R5, R8   # 0x5ea4
        FNEG_F0          R9, R5, R0, R0   # 0x5ea6
        FFMA_ACC_F0      R2, R9, R5   # 0x5eaa
        FFMA_ACC_F0      R4, R4, R8   # 0x5eac
        FFMA_F0          R2, R2, R4, R5   # 0x5eae
        ST_LOCAL         R2, 20   # 0x5eb2
        FABS_F0          R2, R12, R0, R0   # 0x5eb6
        MOVI48           R3, 1036831949   # 0x5eba
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x5ec0
        SEL              R4, 0, R10, R14, R0   # 0x5ec4
        SEL              R5, 0, R14, R10, R0   # 0x5ec8
        LD_LOCAL         R3, 76   # 0x5ecc
        FMUL             R2, R5, R3, R0   # 0x5ed0
        LD_LOCAL         R9, 72   # 0x5ed4
        FMUL             R8, R4, R9, R0   # 0x5ed8
        FSUB             R12, R8, R2, R0   # 0x5edc
        ST_LOCAL         R12, 16   # 0x5ee0
        LD_LOCAL         R2, 80   # 0x5ee4
        C_FMUL           R4, R2   # 0x5ee8
        FMUL             R8, R3, R10, R0   # 0x5eea
        FSUB             R4, R8, R4, R0   # 0x5eee
        C_FMUL           R5, R2   # 0x5ef2
        FMUL             R8, R9, R10, R0   # 0x5ef4
        FSUB             R2, R5, R8, R0   # 0x5ef8
        ST_LOCAL         R2, 12   # 0x5efc
        FMUL             R8, R2, R2, R0   # 0x5f00
        FFMA_ACC_F0      R8, R4, R4   # 0x5f04
        FFMA_ACC_F0      R8, R12, R12   # 0x5f06
        MOVI48           R2, 1266679808   # 0x5f08
        FMUL             R10, R8, R2, R0   # 0x5f0e
        MOVI48           R2, 8388608   # 0x5f12
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x5f18
        SEL              R10, 0, R10, R8, R0   # 0x5f1c
        SEL              R12, 0, R13, R11, R0   # 0x5f20
        SHRI             R13, R10, 23   # 0x5f24
        SUB              R12, R13, R12, R0   # 0x5f28
        MOVI48           R2, 8388607   # 0x5f2c
        AND              R13, R10, R2, R0   # 0x5f32
        ADDI             R10, R12, -127   # 0x5f36
        ANDI             R12, R10, 1   # 0x5f3a
        SHLI             R12, R12, 23   # 0x5f3e
        C_OR             R12, R13   # 0x5f42
        C_ADD            R12, R14   # 0x5f44
        RSQRT_F32        R13, R12, R0, R0   # 0x5f46
        FMUL             R14, R12, R13, R0   # 0x5f4a
        MOVI48           R2, 1056964608   # 0x5f4e
        C_FMUL           R13, R2   # 0x5f54
        FNEG_F0          R5, R14, R0, R0   # 0x5f56
        FFMA_F0          R5, R5, R13, R2   # 0x5f5a
        FFMA_ACC_F0      R14, R14, R5   # 0x5f5e
        FNEG_F0          R3, R14, R0, R0   # 0x5f60
        FFMA_F0          R3, R3, R14, R12   # 0x5f64
        FFMA_F0          R5, R13, R5, R13   # 0x5f68
        FFMA_F0          R3, R3, R5, R14   # 0x5f6c
        ANDI             R5, R6, 1022   # 0x5f70
        SHLI             R5, R5, 22   # 0x5f74
        LD_LOCAL         R2, 20   # 0x5f78
        ADD              R6, R2, R5, R0   # 0x5f7c
        MOVI48           R2, 2139095040   # 0x5f80
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5f86
        MOV_P            R6, 0, R7, R0, R0   # 0x5f8a
        MOVI48           R9, 2147483647   # 0x5f8e
        AND              R12, R7, R9, R0   # 0x5f94
        ST_LOCAL         R12, 24   # 0x5f98
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x5f9c
        MOV_P            R6, 0, R7, R0, R0   # 0x5fa0
        SETP_LT_NPI      P0, R0, R7, 0   # 0x5fa4
        SEL              R5, 0, R9, R6, R0   # 0x5fa8
        SETP_NE_NPI      P0, R0, R12, 0   # 0x5fac
        MOV_P            R6, 0, R5, R0, R0   # 0x5fb0
        ANDI             R5, R10, 1022   # 0x5fb4
        SHLI             R5, R5, 22   # 0x5fb8
        ADD              R7, R3, R5, R0   # 0x5fbc
        SETP_EQ_NP       P0, R0, R8, R2   # 0x5fc0
        MOV_P            R7, 0, R8, R0, R0   # 0x5fc4
        AND              R3, R8, R9, R0   # 0x5fc8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x5fcc
        MOV_P            R7, 0, R8, R0, R0   # 0x5fd0
        SETP_LT_NPI      P0, R0, R8, 0   # 0x5fd4
        SEL              R5, 0, R9, R7, R0   # 0x5fd8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5fdc
        MOV_P            R7, 0, R5, R0, R0   # 0x5fe0
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x5fe4
        MOV_P            R7, 0, R9, R0, R0   # 0x5fe8
        AND              R8, R7, R9, R0   # 0x5fec
        MOVI48           R2, 1266679808   # 0x5ff0
        FMUL             R3, R8, R2, R0   # 0x5ff6
        MOVI48           R2, 8388608   # 0x5ffa
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x6000
        SEL              R12, 0, R3, R8, R0   # 0x6004
        MOVI48           R2, 8388607   # 0x6008
        AND              R3, R12, R2, R0   # 0x600e
        MOVI48           R2, 1065353216   # 0x6012
        C_OR             R3, R2   # 0x6018
        RCP_F32          R5, R3, R0, R0   # 0x601a
        FNEG_F0          R10, R3, R0, R0   # 0x601e
        FFMA_F0          R13, R10, R5, R2   # 0x6022
        FFMA_ACC_F0      R5, R5, R13   # 0x6026
        FFMA_F0          R13, R10, R5, R2   # 0x6028
        FFMA_ACC_F0      R5, R5, R13   # 0x602c
        FFMA_F0          R13, R10, R5, R2   # 0x602e
        FFMA_ACC_F0      R5, R13, R5   # 0x6032
        ADDI             R13, R5, -1   # 0x6034
        FSUB             R14, R5, R13, R0   # 0x6038
        MOVI48           R9, 1056964608   # 0x603c
        C_FMUL           R14, R9   # 0x6042
        FFMA_ACC_F0      R2, R10, R5   # 0x6044
        FFMA_F0          R3, R3, R14, R2   # 0x6046
        ANDI             R14, R5, 1   # 0x604a
        SETP_NE_NPI      P1, R0, R14, 0   # 0x604e
        SEL              R14, 1, R13, R5, R0   # 0x6052
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x6056
        SEL              R9, 2, R14, R5, R0   # 0x605a
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x605e
        MOV_P            R9, 2, R13, R0, R0   # 0x6062
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x6066
        SEL              R3, 2, R9, R5, R0   # 0x606a
        ADDI             R9, R5, 1   # 0x606e
        FSUB             R5, R9, R5, R0   # 0x6072
        SEL              R13, 1, R9, R3, R0   # 0x6076
        MOVI48           R14, 1056964608   # 0x607a
        C_FMUL           R5, R14   # 0x6080
        FFMA_F0          R5, R10, R5, R2   # 0x6082
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x6086
        SEL              R13, 1, R13, R3, R0   # 0x608a
        MOVI             R14, 0   # 0x608e
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x6092
        MOV_P            R13, 1, R9, R0, R0   # 0x6096
        MOVI             R5, 0   # 0x609a
        SETP_LT_F_NP     P1, R0, R5, R2   # 0x609e
        MOV_P            R3, 1, R13, R0, R0   # 0x60a2
        SHRI             R2, R12, 23   # 0x60a6
        MOVI             R9, 24   # 0x60aa
        SEL              R5, 0, R9, R11, R0   # 0x60ae
        SUB              R2, R5, R2, R0   # 0x60b2
        SHRI             R5, R3, 23   # 0x60b6
        ADD              R12, R5, R2, R0   # 0x60ba
        MOVI48           R2, 4294967170   # 0x60be
        C_SUB            R2, R12   # 0x60c4
        SETP_LT_NP       P0, R0, R9, R2   # 0x60c6
        ST_PRED_LOCAL    1, 192   # 0x60ca
        MOV_P            R2, 0, R9, R0, R0   # 0x60ce
        MOVI             R13, 1   # 0x60d2
        SHL              R5, R13, R2, R0   # 0x60d6
        ADDI             R5, R5, -1   # 0x60da
        MOVI48           R14, 1065353216   # 0x60de
        FFMA_F0          R9, R10, R3, R14   # 0x60e4
        MOVI48           R10, 8388607   # 0x60e8
        C_AND            R3, R10   # 0x60ee
        MOVI48           R10, 8388608   # 0x60f0
        C_OR             R10, R3   # 0x60f6
        C_AND            R5, R10   # 0x60f8
        C_SHR            R10, R2   # 0x60fa
        ADDI             R2, R2, -1   # 0x60fc
        SHL              R2, R13, R2, R0   # 0x6100
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x6104
        ST_PRED_LOCAL    1, 196   # 0x6108
        SETP_EQ_NP       P2, R0, R5, R2   # 0x610c
        SHLI             R2, R12, 23   # 0x6110
        C_OR             R2, R3   # 0x6114
        ANDI             R3, R10, 1   # 0x6116
        SETP_NE_NPI      P0, R0, R3, 0   # 0x611a
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x611e
        PAND             P0, 1, 0   # 0x6122
        MOVI             R3, 0   # 0x6124
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x6128
        POR              P0, 1, 0   # 0x612c
        PAND             P0, 2, 0   # 0x612e
        LD_PRED_LOCAL    2, 192   # 0x6130
        POR              P0, 1, 0   # 0x6134
        ADDI_P           R10, 0, R10, 1   # 0x6136
        LD_PRED_LOCAL    1, 192   # 0x613a
        MOV_P            R10, 0, R11, R0, R0   # 0x613e
        C_ADD            R2, R14   # 0x6142
        MOVI48           R3, 4294967169   # 0x6144
        SETP_LT_NP       P0, R0, R3, R12   # 0x614a
        MOV_P            R10, 0, R2, R0, R0   # 0x614e
        MOVI             R2, 127   # 0x6152
        SETP_LT_NP       P0, R0, R2, R12   # 0x6156
        MOVI48           R3, 2139095040   # 0x615a
        MOV_P            R10, 0, R3, R0, R0   # 0x6160
        SETP_EQ_NP       P0, R0, R8, R3   # 0x6164
        MOV_P            R10, 0, R11, R0, R0   # 0x6168
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x616c
        MOV_P            R10, 0, R3, R0, R0   # 0x6170
        MOVI48           R2, 2147483648   # 0x6174
        C_AND            R2, R7   # 0x617a
        C_OR             R2, R10   # 0x617c
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x617e
        MOVI48           R14, 2147483647   # 0x6182
        MOV_P            R2, 0, R14, R0, R0   # 0x6188
        LD_LOCAL         R13, 16   # 0x618c
        C_FMUL           R13, R2   # 0x6190
        C_FMUL           R4, R2   # 0x6192
        LD_LOCAL         R3, 12   # 0x6194
        C_FMUL           R2, R3   # 0x6198
        LD_LOCAL         R10, 72   # 0x619a
        FMUL             R3, R10, R2, R0   # 0x619e
        LD_LOCAL         R7, 76   # 0x61a2
        FMUL             R5, R7, R4, R0   # 0x61a6
        FSUB             R3, R5, R3, R0   # 0x61aa
        FMUL             R5, R7, R13, R0   # 0x61ae
        C_MOV            R9, R7   # 0x61b2
        LD_LOCAL         R8, 80   # 0x61b4
        FMUL             R7, R8, R2, R0   # 0x61b8
        FSUB             R5, R7, R5, R0   # 0x61bc
        FMUL             R7, R8, R4, R0   # 0x61c0
        C_MOV            R12, R8   # 0x61c4
        FMUL             R8, R10, R13, R0   # 0x61c6
        FSUB             R7, R8, R7, R0   # 0x61ca
        C_FMUL           R13, R1   # 0x61ce
        C_FMUL           R4, R1   # 0x61d0
        C_FMUL           R2, R1   # 0x61d2
        FFMA_F0          R1, R7, R0, R2   # 0x61d4
        FFMA_F0          R2, R5, R0, R4   # 0x61d8
        FFMA_F0          R0, R3, R0, R13   # 0x61dc
        MOVI48           R3, 953267991   # 0x61e0
        LD_LOCAL         R4, 48   # 0x61e6
        FFMA_ACC_F0      R4, R12, R3   # 0x61ea
        ST_LOCAL         R4, 12   # 0x61ec
        LD_LOCAL         R4, 56   # 0x61f0
        FFMA_ACC_F0      R4, R10, R3   # 0x61f4
        ST_LOCAL         R4, 16   # 0x61f6
        LD_LOCAL         R4, 52   # 0x61fa
        FFMA_F0          R3, R9, R3, R4   # 0x61fe
        ST_LOCAL         R3, 20   # 0x6202
        LD_LOCAL         R3, 24   # 0x6206
        MOVI48           R4, 2139095040   # 0x620a
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x6210
        MOV_P            R6, 0, R14, R0, R0   # 0x6214
        FFMA_F0          R12, R12, R6, R0   # 0x6218
        FFMA_F0          R14, R10, R6, R2   # 0x621c
        FFMA_F0          R0, R9, R6, R1   # 0x6220
        ST_LOCAL         R0, 28   # 0x6224
        FMUL             R0, R0, R0, R0   # 0x6228
        FFMA_ACC_F0      R0, R14, R14   # 0x622c
        FFMA_ACC_F0      R0, R12, R12   # 0x622e
        MOVI48           R2, 1266679808   # 0x6230
        FMUL             R2, R0, R2, R0   # 0x6236
        MOVI48           R9, 8388608   # 0x623a
        SETP_LT_U_NP     P0, R0, R0, R9   # 0x6240
        SEL              R2, 0, R2, R0, R0   # 0x6244
        MOVI             R1, 24   # 0x6248
        SEL              R3, 0, R1, R11, R0   # 0x624c
        SHRI             R4, R2, 23   # 0x6250
        SUB              R3, R4, R3, R0   # 0x6254
        MOVI48           R8, 8388607   # 0x6258
        C_AND            R2, R8   # 0x625e
        ADDI             R3, R3, -127   # 0x6260
        ANDI             R4, R3, 1   # 0x6264
        SHLI             R4, R4, 23   # 0x6268
        C_OR             R2, R4   # 0x626c
        MOVI48           R1, 1065353216   # 0x626e
        C_ADD            R2, R1   # 0x6274
        RSQRT_F32        R4, R2, R0, R0   # 0x6276
        FMUL             R5, R2, R4, R0   # 0x627a
        MOVI48           R1, 1056964608   # 0x627e
        C_FMUL           R4, R1   # 0x6284
        FNEG_F0          R6, R5, R0, R0   # 0x6286
        FFMA_F0          R6, R6, R4, R1   # 0x628a
        MOVI48           R10, 1056964608   # 0x628e
        FFMA_ACC_F0      R5, R5, R6   # 0x6294
        FNEG_F0          R7, R5, R0, R0   # 0x6296
        FFMA_ACC_F0      R2, R7, R5   # 0x629a
        FFMA_ACC_F0      R4, R4, R6   # 0x629c
        FFMA_F0          R2, R2, R4, R5   # 0x629e
        ANDI             R3, R3, 1022   # 0x62a2
        SHLI             R3, R3, 22   # 0x62a6
        C_ADD            R2, R3   # 0x62aa
        MOVI48           R1, 2139095040   # 0x62ac
        SETP_EQ_NP       P0, R0, R0, R1   # 0x62b2
        MOV_P            R2, 0, R0, R0, R0   # 0x62b6
        MOVI48           R5, 2147483647   # 0x62ba
        AND              R3, R0, R5, R0   # 0x62c0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x62c4
        MOV_P            R2, 0, R0, R0, R0   # 0x62c8
        SETP_LT_NPI      P0, R0, R0, 0   # 0x62cc
        SEL              R0, 0, R5, R2, R0   # 0x62d0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x62d4
        MOV_P            R2, 0, R0, R0, R0   # 0x62d8
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x62dc
        MOV_P            R2, 0, R5, R0, R0   # 0x62e0
        AND              R3, R2, R5, R0   # 0x62e4
        MOVI48           R0, 1266679808   # 0x62e8
        FMUL             R0, R3, R0, R0   # 0x62ee
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x62f2
        SEL              R5, 0, R0, R3, R0   # 0x62f6
        AND              R0, R5, R8, R0   # 0x62fa
        MOVI48           R1, 1065353216   # 0x62fe
        C_OR             R0, R1   # 0x6304
        RCP_F32          R6, R0, R0, R0   # 0x6306
        FNEG_F0          R4, R0, R0, R0   # 0x630a
        FFMA_F0          R7, R4, R6, R1   # 0x630e
        FFMA_ACC_F0      R6, R6, R7   # 0x6312
        FFMA_F0          R7, R4, R6, R1   # 0x6314
        FFMA_ACC_F0      R6, R6, R7   # 0x6318
        FFMA_F0          R7, R4, R6, R1   # 0x631a
        FFMA_ACC_F0      R6, R7, R6   # 0x631e
        ADDI             R7, R6, -1   # 0x6320
        FSUB             R8, R6, R7, R0   # 0x6324
        C_FMUL           R8, R10   # 0x6328
        MOVI48           R13, 1056964608   # 0x632a
        FFMA_F0          R9, R4, R6, R1   # 0x6330
        FFMA_F0          R0, R0, R8, R9   # 0x6334
        ANDI             R8, R6, 1   # 0x6338
        SETP_NE_NPI      P1, R0, R8, 0   # 0x633c
        SEL              R8, 1, R7, R6, R0   # 0x6340
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x6344
        SEL              R8, 2, R8, R6, R0   # 0x6348
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x634c
        MOV_P            R8, 2, R7, R0, R0   # 0x6350
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x6354
        SEL              R7, 2, R8, R6, R0   # 0x6358
        ADDI             R0, R6, 1   # 0x635c
        FSUB             R6, R0, R6, R0   # 0x6360
        C_FMUL           R6, R13   # 0x6364
        SEL              R8, 1, R0, R7, R0   # 0x6366
        FFMA_F0          R6, R4, R6, R9   # 0x636a
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x636e
        SEL              R8, 1, R8, R7, R0   # 0x6372
        MOVI             R10, 0   # 0x6376
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x637a
        MOV_P            R8, 1, R0, R0, R0   # 0x637e
        MOVI             R0, 0   # 0x6382
        SETP_LT_F_NP     P1, R0, R0, R9   # 0x6386
        MOV_P            R7, 1, R8, R0, R0   # 0x638a
        SHRI             R0, R5, 23   # 0x638e
        MOVI             R6, 24   # 0x6392
        SEL              R5, 0, R6, R11, R0   # 0x6396
        SUB              R0, R5, R0, R0   # 0x639a
        SHRI             R5, R7, 23   # 0x639e
        C_ADD            R0, R5   # 0x63a2
        MOVI48           R5, 4294967170   # 0x63a4
        C_SUB            R5, R0   # 0x63aa
        SETP_LT_NP       P0, R0, R6, R5   # 0x63ac
        ST_PRED_LOCAL    1, 192   # 0x63b0
        MOVI             R6, 24   # 0x63b4
        MOV_P            R5, 0, R6, R0, R0   # 0x63b8
        FFMA_F0          R6, R4, R7, R1   # 0x63bc
        MOVI48           R4, 8388607   # 0x63c0
        C_AND            R7, R4   # 0x63c6
        ADDI             R4, R5, -1   # 0x63c8
        MOVI             R9, 1   # 0x63cc
        SHL              R8, R9, R4, R0   # 0x63d0
        C_SHL            R9, R5   # 0x63d4
        MOVI48           R4, 8388608   # 0x63d6
        OR               R10, R7, R4, R0   # 0x63dc
        SHR              R4, R10, R5, R0   # 0x63e0
        ADDI             R5, R9, -1   # 0x63e4
        C_AND            R5, R10   # 0x63e8
        MOVI             R10, 0   # 0x63ea
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x63ee
        ST_PRED_LOCAL    1, 196   # 0x63f2
        SETP_EQ_NP       P0, R0, R5, R8   # 0x63f6
        ST_PRED_LOCAL    1, 200   # 0x63fa
        SHLI             R5, R0, 23   # 0x63fe
        C_OR             R5, R7   # 0x6402
        ANDI             R7, R4, 1   # 0x6404
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6408
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x640c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6410
        PAND             P0, 2, 0   # 0x6414
        POR              P0, 1, 0   # 0x6416
        LD_PRED_LOCAL    2, 196   # 0x6418
        PAND             P0, 1, 0   # 0x641c
        C_ADD            R5, R1   # 0x641e
        LD_PRED_LOCAL    2, 192   # 0x6420
        POR              P0, 1, 0   # 0x6424
        ADDI_P           R4, 0, R4, 1   # 0x6426
        LD_PRED_LOCAL    1, 192   # 0x642a
        MOV_P            R4, 0, R11, R0, R0   # 0x642e
        MOVI48           R1, 4294967169   # 0x6432
        SETP_LT_NP       P0, R0, R1, R0   # 0x6438
        MOV_P            R4, 0, R5, R0, R0   # 0x643c
        MOVI48           R5, 8388607   # 0x6440
        MOVI             R1, 127   # 0x6446
        SETP_LT_NP       P0, R0, R1, R0   # 0x644a
        MOVI48           R1, 2139095040   # 0x644e
        MOV_P            R4, 0, R1, R0, R0   # 0x6454
        SETP_EQ_NP       P0, R0, R3, R1   # 0x6458
        MOV_P            R4, 0, R11, R0, R0   # 0x645c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6460
        MOV_P            R4, 0, R1, R0, R0   # 0x6464
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x6468
        MOVI48           R0, 2147483648   # 0x646c
        C_AND            R0, R2   # 0x6472
        C_OR             R0, R4   # 0x6474
        MOVI48           R1, 2147483647   # 0x6476
        MOV_P            R0, 0, R1, R0, R0   # 0x647c
        C_FMUL           R12, R0   # 0x6480
        ST_LOCAL         R12, 32   # 0x6482
        C_FMUL           R14, R0   # 0x6486
        ST_LOCAL         R14, 24   # 0x6488
        MOVI48           R13, 8388608   # 0x648c
        LD_LOCAL         R1, 28   # 0x6492
        C_FMUL           R0, R1   # 0x6496
        ST_LOCAL         R0, 28   # 0x6498
        MOVI48           R1, 2147483647   # 0x649c
        LD_LOCAL         R2, 104   # 0x64a2
        LD_LOCAL         R3, 108   # 0x64a6
        LD_LOCAL         R4, 112   # 0x64aa
        LD_LOCAL         R6, 84   # 0x64ae
        LD_LOCAL         R7, 88   # 0x64b2
        LD_LOCAL         R9, 92   # 0x64b6
        LD_LOCAL         R14, 116   # 0x64ba
        BRA              L6f42   # 0x64be
L64c2:  MOVI48           R0, 953267991   # 0x64c2
        FFMA_F0          R2, R13, R0, R3   # 0x64c8
        ST_LOCAL         R2, 12   # 0x64cc
        LD_LOCAL         R2, 56   # 0x64d0
        FFMA_ACC_F0      R2, R4, R0   # 0x64d4
        ST_LOCAL         R2, 16   # 0x64d6
        LD_LOCAL         R2, 52   # 0x64da
        LD_LOCAL         R3, 76   # 0x64de
        FFMA_F0          R0, R3, R0, R2   # 0x64e2
        ST_LOCAL         R0, 20   # 0x64e6
        MOVI48           R0, 3221225472   # 0x64ea
        C_FMUL           R1, R0   # 0x64f0
        LD_LOCAL         R0, 68   # 0x64f2
        LD_LOCAL         R2, 32   # 0x64f6
        FFMA_ACC_F0      R2, R0, R1   # 0x64fa
        ST_LOCAL         R2, 32   # 0x64fc
        LD_LOCAL         R0, 64   # 0x6500
        LD_LOCAL         R2, 24   # 0x6504
        FFMA_ACC_F0      R2, R0, R1   # 0x6508
        ST_LOCAL         R2, 24   # 0x650a
        LD_LOCAL         R0, 28   # 0x650e
        FFMA_ACC_F0      R0, R12, R1   # 0x6512
        ST_LOCAL         R0, 28   # 0x6514
        MOVI             R11, 0   # 0x6518
        MOVI48           R1, 2147483647   # 0x651c
L6522:  LD_LOCAL         R2, 104   # 0x6522
        LD_LOCAL         R3, 108   # 0x6526
        LD_LOCAL         R4, 112   # 0x652a
        MOVI48           R13, 8388608   # 0x652e
        BRA              L6f42   # 0x6534
L6538:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6538
        MOVI48           R0, 1055100474   # 0x653c
        MOVI48           R2, 1074790400   # 0x6542
        SEL              R0, 0, R0, R2, R0   # 0x6548
        ST_LOCAL         R0, 16   # 0x654c
        LD_LOCAL         R11, 28   # 0x6550
        FMUL             R0, R11, R4, R0   # 0x6554
        LD_LOCAL         R2, 72   # 0x6558
        FFMA_ACC_F0      R0, R3, R2   # 0x655c
        C_MOV            R2, R3   # 0x655e
        LD_LOCAL         R5, 32   # 0x6560
        FFMA_F0          R8, R5, R13, R0   # 0x6564
        MOVI48           R3, 3221225472   # 0x6568
        ST_LOCAL         R1, 20   # 0x656e
        FMUL             R3, R1, R3, R0   # 0x6572
        LD_LOCAL         R0, 68   # 0x6576
        FFMA_F0          R0, R0, R3, R5   # 0x657a
        ST_LOCAL         R0, 124   # 0x657e
        LD_LOCAL         R0, 64   # 0x6582
        FFMA_F0          R0, R0, R3, R2   # 0x6586
        ST_LOCAL         R0, 144   # 0x658a
        FFMA_F0          R0, R12, R3, R11   # 0x658e
        ST_LOCAL         R0, 148   # 0x6592
        ST_LOCAL         R8, 12   # 0x6596
        FMUL             R3, R8, R8, R0   # 0x659a
        MOVI48           R0, 1065353216   # 0x659e
        FSUB             R3, R0, R3, R0   # 0x65a4
        LD_LOCAL         R1, 16   # 0x65a8
        C_FMUL           R3, R1   # 0x65ac
        FSUB             R3, R0, R3, R0   # 0x65ae
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x65b2
        ST_LOCAL         R3, 120   # 0x65b6
        BRA_PRED         0, L6c28   # 0x65ba
        ST_LOCAL         R13, 80   # 0x65be
        ST_LOCAL         R14, 116   # 0x65c2
        ST_LOCAL         R9, 92   # 0x65c6
        ST_LOCAL         R7, 88   # 0x65ca
        ST_LOCAL         R6, 84   # 0x65ce
        MOVI48           R0, 8388608   # 0x65d2
        MOVI48           R14, 1266679808   # 0x65d8
        FMUL             R2, R3, R14, R0   # 0x65de
        C_MOV            R9, R3   # 0x65e2
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x65e4
        SEL              R2, 0, R2, R9, R0   # 0x65e8
        MOVI             R0, 24   # 0x65ec
        SEL              R3, 0, R0, R10, R0   # 0x65f0
        SHRI             R4, R2, 23   # 0x65f4
        SUB              R3, R4, R3, R0   # 0x65f8
        MOVI48           R0, 8388607   # 0x65fc
        C_AND            R2, R0   # 0x6602
        ADDI             R3, R3, -127   # 0x6604
        ANDI             R4, R3, 1   # 0x6608
        SHLI             R4, R4, 23   # 0x660c
        C_OR             R2, R4   # 0x6610
        MOVI48           R8, 1065353216   # 0x6612
        C_ADD            R2, R8   # 0x6618
        RSQRT_F32        R4, R2, R0, R0   # 0x661a
        FMUL             R5, R2, R4, R0   # 0x661e
        MOVI48           R0, 1056964608   # 0x6622
        C_FMUL           R4, R0   # 0x6628
        FNEG_F0          R6, R5, R0, R0   # 0x662a
        FFMA_F0          R6, R6, R4, R0   # 0x662e
        FFMA_ACC_F0      R5, R5, R6   # 0x6632
        FNEG_F0          R7, R5, R0, R0   # 0x6634
        FFMA_ACC_F0      R2, R7, R5   # 0x6638
        FFMA_ACC_F0      R4, R4, R6   # 0x663a
        FFMA_F0          R2, R2, R4, R5   # 0x663c
        ANDI             R3, R3, 1022   # 0x6640
        SHLI             R3, R3, 22   # 0x6644
        C_ADD            R2, R3   # 0x6648
        MOVI48           R13, 2139095040   # 0x664a
        SETP_EQ_NP       P0, R0, R9, R13   # 0x6650
        MOV_P            R2, 0, R9, R0, R0   # 0x6654
        MOVI48           R6, 2147483647   # 0x6658
        AND              R3, R9, R6, R0   # 0x665e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6662
        MOV_P            R2, 0, R9, R0, R0   # 0x6666
        SETP_LT_NPI      P0, R0, R9, 0   # 0x666a
        SEL              R4, 0, R6, R2, R0   # 0x666e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6672
        MOV_P            R2, 0, R4, R0, R0   # 0x6676
        LD_LOCAL         R0, 20   # 0x667a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x667e
        MOVI48           R1, 1059760811   # 0x6682
        MOVI48           R4, 1069547520   # 0x6688
        SEL              R1, 0, R1, R4, R0   # 0x668e
        POR              P1, 0, 0   # 0x6692
        ST_PRED_LOCAL    2, 188   # 0x6694
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x6698
        MOV_P            R2, 0, R6, R0, R0   # 0x669c
        LD_LOCAL         R3, 28   # 0x66a0
        C_FMUL           R3, R1   # 0x66a4
        LD_LOCAL         R5, 24   # 0x66a6
        C_FMUL           R5, R1   # 0x66aa
        LD_LOCAL         R4, 32   # 0x66ac
        C_FMUL           R4, R1   # 0x66b0
        LD_LOCAL         R0, 12   # 0x66b2
        C_FMUL           R1, R0   # 0x66b6
        C_FADD           R1, R2   # 0x66b8
        FNEG_F0          R2, R1, R0, R0   # 0x66ba
        MOV_P            R2, 1, R1, R0, R0   # 0x66be
        LD_LOCAL         R0, 68   # 0x66c2
        FMUL             R1, R0, R2, R0   # 0x66c6
        FSUB             R4, R4, R1, R0   # 0x66ca
        ST_LOCAL         R4, 16   # 0x66ce
        LD_LOCAL         R0, 64   # 0x66d2
        FMUL             R1, R0, R2, R0   # 0x66d6
        FSUB             R1, R5, R1, R0   # 0x66da
        ST_LOCAL         R1, 24   # 0x66de
        MOVI48           R5, 2147483647   # 0x66e2
        C_FMUL           R2, R12   # 0x66e8
        FSUB             R0, R3, R2, R0   # 0x66ea
        FMUL             R3, R0, R0, R0   # 0x66ee
        FFMA_ACC_F0      R3, R1, R1   # 0x66f2
        FFMA_F0          R6, R4, R4, R3   # 0x66f4
        FMUL             R3, R6, R14, R0   # 0x66f8
        MOVI48           R11, 8388608   # 0x66fc
        SETP_LT_U_NP     P0, R0, R6, R11   # 0x6702
        SEL              R3, 0, R3, R6, R0   # 0x6706
        MOVI             R1, 24   # 0x670a
        SEL              R4, 0, R1, R10, R0   # 0x670e
        SHRI             R7, R3, 23   # 0x6712
        SUB              R4, R7, R4, R0   # 0x6716
        MOVI48           R1, 8388607   # 0x671a
        C_AND            R3, R1   # 0x6720
        ADDI             R4, R4, -127   # 0x6722
        ANDI             R7, R4, 1   # 0x6726
        SHLI             R7, R7, 23   # 0x672a
        C_OR             R3, R7   # 0x672e
        C_ADD            R3, R8   # 0x6730
        RSQRT_F32        R7, R3, R0, R0   # 0x6732
        FMUL             R8, R3, R7, R0   # 0x6736
        MOVI48           R2, 1056964608   # 0x673a
        C_FMUL           R7, R2   # 0x6740
        FNEG_F0          R9, R8, R0, R0   # 0x6742
        FFMA_F0          R9, R9, R7, R2   # 0x6746
        FFMA_ACC_F0      R8, R8, R9   # 0x674a
        MOVI             R2, 0   # 0x674c
        FNEG_F0          R10, R8, R0, R0   # 0x6750
        FFMA_ACC_F0      R3, R10, R8   # 0x6754
        FFMA_ACC_F0      R7, R7, R9   # 0x6756
        FFMA_F0          R3, R3, R7, R8   # 0x6758
        ANDI             R4, R4, 1022   # 0x675c
        SHLI             R4, R4, 22   # 0x6760
        C_ADD            R4, R3   # 0x6764
        SETP_EQ_NP       P0, R0, R6, R13   # 0x6766
        MOV_P            R4, 0, R6, R0, R0   # 0x676a
        AND              R3, R6, R5, R0   # 0x676e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6772
        MOV_P            R4, 0, R6, R0, R0   # 0x6776
        SETP_LT_NPI      P0, R0, R6, 0   # 0x677a
        SEL              R6, 0, R5, R4, R0   # 0x677e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6782
        MOV_P            R4, 0, R6, R0, R0   # 0x6786
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x678a
        MOV_P            R4, 0, R5, R0, R0   # 0x678e
        AND              R6, R4, R5, R0   # 0x6792
        FMUL             R3, R6, R14, R0   # 0x6796
        SETP_LT_U_NP     P1, R0, R6, R11   # 0x679a
        SEL              R8, 1, R3, R6, R0   # 0x679e
        AND              R3, R8, R1, R0   # 0x67a2
        MOVI48           R13, 1065353216   # 0x67a6
        C_OR             R3, R13   # 0x67ac
        RCP_F32          R9, R3, R0, R0   # 0x67ae
        FNEG_F0          R7, R3, R0, R0   # 0x67b2
        FFMA_F0          R10, R7, R9, R13   # 0x67b6
        FFMA_ACC_F0      R9, R9, R10   # 0x67ba
        FFMA_F0          R10, R7, R9, R13   # 0x67bc
        FFMA_ACC_F0      R9, R9, R10   # 0x67c0
        FFMA_F0          R10, R7, R9, R13   # 0x67c2
        FFMA_F0          R10, R10, R9, R9   # 0x67c6
        ADDI             R9, R10, -1   # 0x67ca
        FSUB             R11, R10, R9, R0   # 0x67ce
        MOVI48           R1, 1056964608   # 0x67d2
        C_FMUL           R11, R1   # 0x67d8
        C_MOV            R5, R12   # 0x67da
        FFMA_F0          R12, R7, R10, R13   # 0x67dc
        FFMA_F0          R3, R3, R11, R12   # 0x67e0
        ANDI             R11, R10, 1   # 0x67e4
        SETP_NE_NPI      P2, R0, R11, 0   # 0x67e8
        SEL              R11, 2, R9, R10, R0   # 0x67ec
        MOVI48           R14, 8388608   # 0x67f0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x67f6
        SEL              R11, 0, R11, R10, R0   # 0x67fa
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x67fe
        MOV_P            R11, 0, R9, R0, R0   # 0x6802
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6806
        SEL              R9, 0, R11, R10, R0   # 0x680a
        ADDI             R3, R10, 1   # 0x680e
        FSUB             R10, R3, R10, R0   # 0x6812
        SEL              R11, 2, R3, R9, R0   # 0x6816
        C_FMUL           R10, R1   # 0x681a
        FFMA_F0          R10, R7, R10, R12   # 0x681c
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x6820
        SEL              R11, 0, R11, R9, R0   # 0x6824
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x6828
        MOV_P            R11, 0, R3, R0, R0   # 0x682c
        SETP_LT_F_NP     P0, R0, R2, R12   # 0x6830
        MOV_P            R9, 0, R11, R0, R0   # 0x6834
        SHRI             R3, R8, 23   # 0x6838
        MOVI             R1, 24   # 0x683c
        SEL              R8, 1, R1, R2, R0   # 0x6840
        SUB              R3, R8, R3, R0   # 0x6844
        SHRI             R8, R9, 23   # 0x6848
        ADD              R10, R8, R3, R0   # 0x684c
        MOVI48           R3, 4294967170   # 0x6850
        C_SUB            R3, R10   # 0x6856
        SETP_LT_NP       P0, R0, R1, R3   # 0x6858
        ST_PRED_LOCAL    1, 196   # 0x685c
        MOV_P            R3, 0, R1, R0, R0   # 0x6860
        ADDI             R8, R3, -1   # 0x6864
        MOVI             R12, 1   # 0x6868
        SHL              R11, R12, R8, R0   # 0x686c
        C_SHL            R12, R3   # 0x6870
        MOVI48           R1, 8388607   # 0x6872
        AND              R13, R9, R1, R0   # 0x6878
        C_OR             R14, R13   # 0x687c
        SHR              R8, R14, R3, R0   # 0x687e
        ADDI             R3, R12, -1   # 0x6882
        C_AND            R3, R14   # 0x6886
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x6888
        ST_PRED_LOCAL    1, 200   # 0x688c
        SETP_EQ_NP       P0, R0, R3, R11   # 0x6890
        ST_PRED_LOCAL    1, 204   # 0x6894
        SHLI             R3, R10, 23   # 0x6898
        C_OR             R3, R13   # 0x689c
        MOVI48           R1, 1065353216   # 0x689e
        FFMA_F0          R7, R7, R9, R1   # 0x68a4
        ANDI             R9, R8, 1   # 0x68a8
        SETP_NE_NPI      P0, R0, R9, 0   # 0x68ac
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x68b0
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x68b4
        PAND             P0, 2, 0   # 0x68b8
        POR              P0, 1, 0   # 0x68ba
        LD_PRED_LOCAL    2, 200   # 0x68bc
        PAND             P0, 1, 0   # 0x68c0
        C_ADD            R3, R1   # 0x68c2
        MOVI48           R9, 1065353216   # 0x68c4
        LD_PRED_LOCAL    2, 196   # 0x68ca
        POR              P0, 1, 0   # 0x68ce
        ADDI_P           R8, 0, R8, 1   # 0x68d0
        LD_PRED_LOCAL    1, 196   # 0x68d4
        MOV_P            R8, 0, R2, R0, R0   # 0x68d8
        MOVI48           R1, 4294967169   # 0x68dc
        SETP_LT_NP       P0, R0, R1, R10   # 0x68e2
        MOV_P            R8, 0, R3, R0, R0   # 0x68e6
        MOVI             R3, 127   # 0x68ea
        SETP_LT_NP       P0, R0, R3, R10   # 0x68ee
        MOVI48           R7, 2139095040   # 0x68f2
        MOV_P            R8, 0, R7, R0, R0   # 0x68f8
        SETP_EQ_NP       P0, R0, R6, R7   # 0x68fc
        MOV_P            R8, 0, R2, R0, R0   # 0x6900
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x6904
        MOV_P            R8, 0, R7, R0, R0   # 0x6908
        SETP_LT_U_NP     P0, R0, R7, R6   # 0x690c
        MOVI48           R2, 2147483648   # 0x6910
        AND              R3, R4, R2, R0   # 0x6916
        MOVI48           R2, 2147483647   # 0x691a
        OR               R4, R8, R3, R0   # 0x6920
        MOV_P            R4, 0, R2, R0, R0   # 0x6924
        LD_LOCAL         R1, 24   # 0x6928
        C_FMUL           R1, R4   # 0x692c
        C_FMUL           R0, R4   # 0x692e
        ST_LOCAL         R0, 28   # 0x6930
        FMUL             R3, R5, R0, R0   # 0x6934
        ST_LOCAL         R1, 24   # 0x6938
        LD_LOCAL         R0, 64   # 0x693c
        FFMA_ACC_F0      R3, R1, R0   # 0x6940
        LD_LOCAL         R0, 16   # 0x6942
        C_FMUL           R4, R0   # 0x6946
        LD_LOCAL         R0, 68   # 0x6948
        FFMA_ACC_F0      R3, R4, R0   # 0x694c
        LD_LOCAL         R0, 12   # 0x694e
        FNEG_F0          R0, R0, R0, R0   # 0x6952
        LD_PRED_LOCAL    1, 192   # 0x6956
        MOV_P            R3, 0, R0, R0, R0   # 0x695a
        LD_LOCAL         R5, 140   # 0x695e
        SHLI             R0, R5, 13   # 0x6962
        C_XOR            R0, R5   # 0x6966
        SHRI             R5, R0, 17   # 0x6968
        C_XOR            R0, R5   # 0x696c
        SHLI             R5, R0, 5   # 0x696e
        C_XOR            R0, R5   # 0x6972
        ST_LOCAL         R0, 140   # 0x6974
        SHRI             R0, R0, 8   # 0x6978
        CVT_F32_U32      R0, R0, R0, R0   # 0x697c
        MOVI48           R5, 864026624   # 0x6980
        C_FMUL           R0, R5   # 0x6986
        FSUB             R3, R9, R3, R0   # 0x6988
        FMUL             R5, R3, R3, R0   # 0x698c
        MOVI48           R6, 1064682127   # 0x6990
        FMUL             R6, R5, R6, R0   # 0x6996
        C_FMUL           R5, R6   # 0x699a
        C_FMUL           R5, R3   # 0x699c
        MOVI48           R3, 1025758986   # 0x699e
        C_FADD           R5, R3   # 0x69a4
        MOVI48           R1, 1056964608   # 0x69a6
        FMUL             R6, R5, R1, R0   # 0x69ac
        MOVI48           R3, 1048576000   # 0x69b0
        C_FADD           R6, R3   # 0x69b6
        SETP_LT_F_NP     P0, R0, R0, R6   # 0x69b8
        BRA_PRED         4, L6c7e   # 0x69bc
        MOVI48           R0, 953267991   # 0x69c0
        LD_LOCAL         R1, 48   # 0x69c6
        LD_LOCAL         R2, 80   # 0x69ca
        FFMA_ACC_F0      R1, R2, R0   # 0x69ce
        ST_LOCAL         R1, 12   # 0x69d0
        LD_LOCAL         R1, 56   # 0x69d4
        LD_LOCAL         R2, 72   # 0x69d8
        FFMA_ACC_F0      R1, R2, R0   # 0x69dc
        ST_LOCAL         R1, 16   # 0x69de
        LD_LOCAL         R1, 52   # 0x69e2
        LD_LOCAL         R2, 76   # 0x69e6
        FFMA_F0          R0, R2, R0, R1   # 0x69ea
        ST_LOCAL         R0, 20   # 0x69ee
        FABS_F0          R0, R6, R0, R0   # 0x69f2
        MOVI48           R8, 1266679808   # 0x69f6
        C_FMUL           R0, R8   # 0x69fc
        MOVI48           R1, 2147483647   # 0x69fe
        C_AND            R1, R6   # 0x6a04
        MOVI48           R2, 8388608   # 0x6a06
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x6a0c
        ST_PRED_LOCAL    1, 192   # 0x6a10
        MOVI48           R9, 8388608   # 0x6a14
        SEL              R4, 0, R0, R1, R0   # 0x6a1a
        MOVI48           R0, 8388607   # 0x6a1e
        C_AND            R0, R4   # 0x6a24
        MOVI48           R12, 8388607   # 0x6a26
        MOVI48           R11, 1065353216   # 0x6a2c
        C_OR             R0, R11   # 0x6a32
        RCP_F32          R2, R0, R0, R0   # 0x6a34
        FNEG_F0          R3, R0, R0, R0   # 0x6a38
        FFMA_F0          R7, R3, R2, R11   # 0x6a3c
        FFMA_ACC_F0      R2, R2, R7   # 0x6a40
        FABS_F0          R7, R5, R0, R0   # 0x6a42
        C_FMUL           R7, R8   # 0x6a46
        FFMA_F0          R8, R3, R2, R11   # 0x6a48
        FFMA_F0          R8, R2, R8, R2   # 0x6a4c
        MOVI48           R2, 2147483647   # 0x6a50
        C_AND            R2, R5   # 0x6a56
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x6a58
        SEL              R10, 1, R7, R2, R0   # 0x6a5c
        AND              R7, R10, R12, R0   # 0x6a60
        OR               R9, R7, R11, R0   # 0x6a64
        FMUL             R7, R9, R8, R0   # 0x6a68
        FFMA_F0          R11, R3, R7, R9   # 0x6a6c
        FFMA_ACC_F0      R7, R11, R8   # 0x6a70
        ADDI             R8, R7, -1   # 0x6a72
        FSUB             R11, R7, R8, R0   # 0x6a76
        MOVI48           R14, 1056964608   # 0x6a7a
        C_FMUL           R11, R14   # 0x6a80
        FFMA_F0          R12, R3, R7, R9   # 0x6a82
        FFMA_F0          R0, R0, R11, R12   # 0x6a86
        ANDI             R11, R7, 1   # 0x6a8a
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6a8e
        SEL              R11, 2, R8, R7, R0   # 0x6a92
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x6a96
        SEL              R11, 0, R11, R7, R0   # 0x6a9a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6a9e
        MOV_P            R11, 0, R8, R0, R0   # 0x6aa2
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6aa6
        SEL              R0, 0, R11, R7, R0   # 0x6aaa
        ADDI             R8, R7, 1   # 0x6aae
        FSUB             R7, R8, R7, R0   # 0x6ab2
        C_FMUL           R7, R14   # 0x6ab6
        SEL              R11, 2, R8, R0, R0   # 0x6ab8
        FFMA_F0          R7, R3, R7, R12   # 0x6abc
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6ac0
        SEL              R11, 0, R11, R0, R0   # 0x6ac4
        MOVI             R13, 0   # 0x6ac8
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x6acc
        MOV_P            R11, 0, R8, R0, R0   # 0x6ad0
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6ad4
        MOV_P            R0, 0, R11, R0, R0   # 0x6ad8
        SHRI             R4, R4, 23   # 0x6adc
        MOVI             R11, 24   # 0x6ae0
        LD_PRED_LOCAL    1, 192   # 0x6ae4
        SEL              R7, 0, R11, R13, R0   # 0x6ae8
        SUB              R4, R7, R4, R0   # 0x6aec
        SHRI             R7, R10, 23   # 0x6af0
        SEL              R8, 1, R11, R13, R0   # 0x6af4
        C_SUB            R7, R8   # 0x6af8
        C_ADD            R4, R7   # 0x6afa
        SHRI             R7, R0, 23   # 0x6afc
        C_ADD            R4, R7   # 0x6b00
        MOVI             R10, 1   # 0x6b02
        SUB              R7, R10, R4, R0   # 0x6b06
        SETP_LT_NP       P0, R0, R11, R7   # 0x6b0a
        ST_PRED_LOCAL    1, 192   # 0x6b0e
        MOV_P            R7, 0, R11, R0, R0   # 0x6b12
        FFMA_F0          R3, R3, R0, R9   # 0x6b16
        MOVI48           R8, 8388607   # 0x6b1a
        C_AND            R8, R0   # 0x6b20
        ADDI             R0, R7, -1   # 0x6b22
        SHL              R0, R10, R0, R0   # 0x6b26
        SHL              R9, R10, R7, R0   # 0x6b2a
        ADDI             R9, R9, -1   # 0x6b2e
        MOVI48           R10, 8388608   # 0x6b32
        C_OR             R10, R8   # 0x6b38
        C_AND            R9, R10   # 0x6b3a
        SETP_LT_U_NP     P0, R0, R0, R9   # 0x6b3c
        ST_PRED_LOCAL    1, 196   # 0x6b40
        SETP_EQ_NP       P0, R0, R9, R0   # 0x6b44
        ST_PRED_LOCAL    1, 200   # 0x6b48
        SHR              R0, R10, R7, R0   # 0x6b4c
        ANDI             R7, R0, 1   # 0x6b50
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6b54
        SETP_LT_F_NP     P1, R0, R13, R3   # 0x6b58
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x6b5c
        PAND             P0, 2, 0   # 0x6b60
        POR              P0, 1, 0   # 0x6b62
        LD_PRED_LOCAL    2, 196   # 0x6b64
        PAND             P0, 1, 0   # 0x6b68
        ADDI             R3, R4, -127   # 0x6b6a
        SHLI             R4, R3, 23   # 0x6b6e
        C_OR             R4, R8   # 0x6b72
        LD_PRED_LOCAL    2, 192   # 0x6b74
        POR              P0, 1, 0   # 0x6b78
        MOVI48           R7, 1065353216   # 0x6b7a
        C_ADD            R4, R7   # 0x6b80
        ADDI_P           R0, 0, R0, 1   # 0x6b82
        LD_PRED_LOCAL    1, 192   # 0x6b86
        MOV_P            R0, 0, R13, R0, R0   # 0x6b8a
        MOVI48           R7, 4294967169   # 0x6b8e
        SETP_LT_NP       P0, R0, R7, R3   # 0x6b94
        MOV_P            R0, 0, R4, R0, R0   # 0x6b98
        MOVI             R4, 127   # 0x6b9c
        SETP_LT_NP       P0, R0, R4, R3   # 0x6ba0
        MOVI48           R7, 2139095040   # 0x6ba4
        MOV_P            R0, 0, R7, R0, R0   # 0x6baa
        SETP_EQ_NP       P0, R0, R1, R7   # 0x6bae
        MOV_P            R0, 0, R13, R0, R0   # 0x6bb2
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6bb6
        MOV_P            R0, 1, R13, R0, R0   # 0x6bba
        XOR              R3, R5, R6, R0   # 0x6bbe
        MOVI48           R4, 2147483648   # 0x6bc2
        C_AND            R3, R4   # 0x6bc8
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x6bca
        MOV_P            R0, 1, R7, R0, R0   # 0x6bce
        SETP_EQ_NP       P1, R0, R2, R7   # 0x6bd2
        MOV_P            R0, 1, R7, R0, R0   # 0x6bd6
        OR               R6, R0, R3, R0   # 0x6bda
        MOVI48           R0, 2147483647   # 0x6bde
        SEL              R0, 0, R0, R6, R0   # 0x6be4
        MOV_P            R6, 1, R0, R0, R0   # 0x6be8
        OR               R0, R2, R1, R0   # 0x6bec
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x6bf0
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x6bf4
        MOVI48           R1, 2147483647   # 0x6bf8
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6bfe
        MOV_P            R6, 2, R1, R0, R0   # 0x6c02
        MOV_P            R6, 1, R1, R0, R0   # 0x6c06
        MOV_P            R6, 0, R1, R0, R0   # 0x6c0a
        MOVI48           R13, 8388608   # 0x6c0e
        MOVI             R10, 0   # 0x6c14
        LD_LOCAL         R5, 124   # 0x6c18
        LD_LOCAL         R8, 144   # 0x6c1c
        LD_LOCAL         R12, 148   # 0x6c20
        BRA              L6ee2   # 0x6c24
L6c28:  MOVI48           R0, 953267991   # 0x6c28
        LD_LOCAL         R1, 48   # 0x6c2e
        FFMA_ACC_F0      R1, R13, R0   # 0x6c32
        ST_LOCAL         R1, 12   # 0x6c34
        LD_LOCAL         R1, 56   # 0x6c38
        LD_LOCAL         R2, 72   # 0x6c3c
        FFMA_ACC_F0      R1, R2, R0   # 0x6c40
        ST_LOCAL         R1, 16   # 0x6c42
        LD_LOCAL         R1, 52   # 0x6c46
        FFMA_F0          R0, R4, R0, R1   # 0x6c4a
        ST_LOCAL         R0, 20   # 0x6c4e
        MOVI             R11, 4   # 0x6c52
        MOVI48           R1, 2147483647   # 0x6c56
        LD_LOCAL         R2, 104   # 0x6c5c
        LD_LOCAL         R3, 108   # 0x6c60
        LD_LOCAL         R4, 112   # 0x6c64
        MOVI48           R13, 8388608   # 0x6c68
        LD_LOCAL         R5, 124   # 0x6c6e
        LD_LOCAL         R8, 144   # 0x6c72
        LD_LOCAL         R12, 148   # 0x6c76
        BRA              L6f20   # 0x6c7a
L6c7e:  MOVI48           R0, 3100751639   # 0x6c7e
        LD_LOCAL         R1, 48   # 0x6c84
        LD_LOCAL         R3, 80   # 0x6c88
        FFMA_ACC_F0      R1, R3, R0   # 0x6c8c
        ST_LOCAL         R1, 12   # 0x6c8e
        LD_LOCAL         R1, 56   # 0x6c92
        LD_LOCAL         R3, 72   # 0x6c96
        FFMA_ACC_F0      R1, R3, R0   # 0x6c9a
        ST_LOCAL         R1, 16   # 0x6c9c
        LD_LOCAL         R1, 52   # 0x6ca0
        LD_LOCAL         R3, 76   # 0x6ca4
        FFMA_F0          R0, R3, R0, R1   # 0x6ca8
        ST_LOCAL         R0, 20   # 0x6cac
        FSUB             R3, R9, R6, R0   # 0x6cb0
        ST_LOCAL         R3, 32   # 0x6cb4
        FABS_F0          R0, R3, R0, R0   # 0x6cb8
        MOVI48           R1, 1266679808   # 0x6cbc
        C_FMUL           R0, R1   # 0x6cc2
        C_AND            R3, R2   # 0x6cc4
        MOVI48           R6, 8388608   # 0x6cc6
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x6ccc
        ST_PRED_LOCAL    1, 192   # 0x6cd0
        MOVI48           R12, 8388608   # 0x6cd4
        SEL              R11, 0, R0, R3, R0   # 0x6cda
        MOVI48           R0, 8388607   # 0x6cde
        C_AND            R0, R11   # 0x6ce4
        MOVI48           R14, 8388607   # 0x6ce6
        C_OR             R0, R9   # 0x6cec
        RCP_F32          R7, R0, R0, R0   # 0x6cee
        FNEG_F0          R10, R0, R0, R0   # 0x6cf2
        FFMA_F0          R8, R10, R7, R9   # 0x6cf6
        FFMA_ACC_F0      R7, R7, R8   # 0x6cfa
        FSUB             R6, R9, R5, R0   # 0x6cfc
        ST_LOCAL         R6, 48   # 0x6d00
        FABS_F0          R8, R6, R0, R0   # 0x6d04
        C_FMUL           R8, R1   # 0x6d08
        FFMA_F0          R5, R10, R7, R9   # 0x6d0a
        FFMA_ACC_F0      R7, R7, R5   # 0x6d0e
        AND              R5, R6, R2, R0   # 0x6d10
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x6d14
        SEL              R13, 1, R8, R5, R0   # 0x6d18
        AND              R8, R13, R14, R0   # 0x6d1c
        OR               R12, R8, R9, R0   # 0x6d20
        FMUL             R8, R12, R7, R0   # 0x6d24
        FFMA_F0          R14, R10, R8, R12   # 0x6d28
        FFMA_F0          R7, R14, R7, R8   # 0x6d2c
        ADDI             R8, R7, -1   # 0x6d30
        FSUB             R14, R7, R8, R0   # 0x6d34
        MOVI48           R2, 1056964608   # 0x6d38
        C_FMUL           R14, R2   # 0x6d3e
        FFMA_F0          R1, R10, R7, R12   # 0x6d40
        FFMA_F0          R0, R0, R14, R1   # 0x6d44
        ANDI             R14, R7, 1   # 0x6d48
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6d4c
        SEL              R14, 2, R8, R7, R0   # 0x6d50
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x6d54
        SEL              R6, 0, R14, R7, R0   # 0x6d58
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6d5c
        MOV_P            R6, 0, R8, R0, R0   # 0x6d60
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6d64
        SEL              R0, 0, R6, R7, R0   # 0x6d68
        ADDI             R6, R7, 1   # 0x6d6c
        FSUB             R7, R6, R7, R0   # 0x6d70
        C_FMUL           R7, R2   # 0x6d74
        SEL              R8, 2, R6, R0, R0   # 0x6d76
        FFMA_F0          R7, R10, R7, R1   # 0x6d7a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6d7e
        SEL              R8, 0, R8, R0, R0   # 0x6d82
        MOVI             R14, 0   # 0x6d86
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x6d8a
        MOV_P            R8, 0, R6, R0, R0   # 0x6d8e
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x6d92
        MOV_P            R0, 0, R8, R0, R0   # 0x6d96
        SHRI             R1, R11, 23   # 0x6d9a
        MOVI             R8, 24   # 0x6d9e
        LD_PRED_LOCAL    1, 192   # 0x6da2
        SEL              R6, 0, R8, R14, R0   # 0x6da6
        SUB              R1, R6, R1, R0   # 0x6daa
        SHRI             R6, R13, 23   # 0x6dae
        SEL              R7, 1, R8, R14, R0   # 0x6db2
        C_SUB            R6, R7   # 0x6db6
        C_ADD            R1, R6   # 0x6db8
        SHRI             R6, R0, 23   # 0x6dba
        C_ADD            R1, R6   # 0x6dbe
        MOVI             R2, 1   # 0x6dc0
        SUB              R6, R2, R1, R0   # 0x6dc4
        SETP_LT_NP       P0, R0, R8, R6   # 0x6dc8
        ST_PRED_LOCAL    1, 192   # 0x6dcc
        MOV_P            R6, 0, R8, R0, R0   # 0x6dd0
        FFMA_F0          R7, R10, R0, R12   # 0x6dd4
        MOVI48           R8, 8388607   # 0x6dd8
        C_AND            R8, R0   # 0x6dde
        ADDI             R0, R6, -1   # 0x6de0
        SHL              R0, R2, R0, R0   # 0x6de4
        SHL              R10, R2, R6, R0   # 0x6de8
        ADDI             R10, R10, -1   # 0x6dec
        MOVI48           R2, 8388608   # 0x6df0
        OR               R11, R8, R2, R0   # 0x6df6
        C_AND            R10, R11   # 0x6dfa
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x6dfc
        ST_PRED_LOCAL    1, 196   # 0x6e00
        SETP_EQ_NP       P0, R0, R10, R0   # 0x6e04
        ST_PRED_LOCAL    1, 200   # 0x6e08
        SHR              R0, R11, R6, R0   # 0x6e0c
        ANDI             R6, R0, 1   # 0x6e10
        SETP_NE_NPI      P0, R0, R6, 0   # 0x6e14
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x6e18
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6e1c
        PAND             P0, 2, 0   # 0x6e20
        POR              P0, 1, 0   # 0x6e22
        LD_PRED_LOCAL    2, 196   # 0x6e24
        PAND             P0, 1, 0   # 0x6e28
        ADDI             R1, R1, -127   # 0x6e2a
        SHLI             R6, R1, 23   # 0x6e2e
        C_OR             R6, R8   # 0x6e32
        LD_PRED_LOCAL    2, 192   # 0x6e34
        POR              P0, 1, 0   # 0x6e38
        C_ADD            R6, R9   # 0x6e3a
        ADDI_P           R0, 0, R0, 1   # 0x6e3c
        LD_PRED_LOCAL    1, 192   # 0x6e40
        MOV_P            R0, 0, R14, R0, R0   # 0x6e44
        MOVI48           R2, 4294967169   # 0x6e48
        SETP_LT_NP       P0, R0, R2, R1   # 0x6e4e
        MOV_P            R0, 0, R6, R0, R0   # 0x6e52
        MOVI             R2, 127   # 0x6e56
        SETP_LT_NP       P0, R0, R2, R1   # 0x6e5a
        MOVI48           R7, 2139095040   # 0x6e5e
        MOV_P            R0, 0, R7, R0, R0   # 0x6e64
        SETP_EQ_NP       P0, R0, R3, R7   # 0x6e68
        MOV_P            R0, 0, R14, R0, R0   # 0x6e6c
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x6e70
        MOV_P            R0, 1, R14, R0, R0   # 0x6e74
        LD_LOCAL         R1, 32   # 0x6e78
        LD_LOCAL         R2, 48   # 0x6e7c
        C_XOR            R1, R2   # 0x6e80
        MOVI48           R2, 2147483648   # 0x6e82
        C_AND            R1, R2   # 0x6e88
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x6e8a
        MOV_P            R0, 1, R7, R0, R0   # 0x6e8e
        SETP_EQ_NP       P1, R0, R5, R7   # 0x6e92
        MOV_P            R0, 1, R7, R0, R0   # 0x6e96
        OR               R6, R0, R1, R0   # 0x6e9a
        MOVI48           R0, 2147483647   # 0x6e9e
        SEL              R0, 0, R0, R6, R0   # 0x6ea4
        MOV_P            R6, 1, R0, R0, R0   # 0x6ea8
        OR               R0, R5, R3, R0   # 0x6eac
        SETP_LT_U_NP     P0, R0, R7, R5   # 0x6eb0
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x6eb4
        MOVI48           R1, 2147483647   # 0x6eb8
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6ebe
        MOV_P            R6, 2, R1, R0, R0   # 0x6ec2
        MOV_P            R6, 1, R1, R0, R0   # 0x6ec6
        MOV_P            R6, 0, R1, R0, R0   # 0x6eca
        LD_LOCAL         R12, 28   # 0x6ece
        LD_LOCAL         R8, 24   # 0x6ed2
        C_MOV            R5, R4   # 0x6ed6
        MOVI48           R13, 8388608   # 0x6ed8
        MOVI             R10, 0   # 0x6ede
L6ee2:  LD_LOCAL         R0, 136   # 0x6ee2
        C_FMUL           R0, R6   # 0x6ee6
        ST_LOCAL         R0, 136   # 0x6ee8
        LD_LOCAL         R0, 132   # 0x6eec
        C_FMUL           R0, R6   # 0x6ef0
        ST_LOCAL         R0, 132   # 0x6ef2
        LD_LOCAL         R0, 128   # 0x6ef6
        C_FMUL           R0, R6   # 0x6efa
        ST_LOCAL         R0, 128   # 0x6efc
        MOVI             R11, 0   # 0x6f00
        LD_LOCAL         R2, 104   # 0x6f04
        LD_LOCAL         R3, 108   # 0x6f08
        LD_LOCAL         R4, 112   # 0x6f0c
        LD_LOCAL         R6, 84   # 0x6f10
        LD_LOCAL         R7, 88   # 0x6f14
        LD_LOCAL         R9, 92   # 0x6f18
        LD_LOCAL         R14, 116   # 0x6f1c
L6f20:  LD_LOCAL         R0, 120   # 0x6f20
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6f24
        BRA_PRED         0, L6f30   # 0x6f28
        MOVI             R11, 0   # 0x6f2c
L6f30:  ST_LOCAL         R12, 28   # 0x6f30
        ST_LOCAL         R8, 24   # 0x6f34
        ST_LOCAL         R5, 32   # 0x6f38
        MOVI48           R5, 8388607   # 0x6f3c
L6f42:  ST_LOCAL         R9, 92   # 0x6f42
        ST_LOCAL         R7, 88   # 0x6f46
        ST_LOCAL         R6, 84   # 0x6f4a
        C_FADD           R4, R14   # 0x6f4e
        LD_LOCAL         R0, 40   # 0x6f50
        C_FADD           R3, R0   # 0x6f54
        LD_LOCAL         R0, 36   # 0x6f56
        C_FADD           R2, R0   # 0x6f5a
        ORI              R0, R11, 4   # 0x6f5c
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x6f60
        BRA_PRED         4, L6f7a   # 0x6f64
        LD_LOCAL         R0, 96   # 0x6f68
        C_ADDI           R0, 1   # 0x6f6c
        ST_LOCAL         R0, 96   # 0x6f6e
        SETP_NE_NPI      P0, R0, R0, 8   # 0x6f72
        BRA_PRED         0, L4040   # 0x6f76
L6f7a:  MOVI48           R6, 8388608   # 0x6f7a
        MOVI             R0, 2   # 0x6f80
        LD_GLOBAL        R0, R0, 36   # 0x6f84
        MOVI             R1, 12   # 0x6f88
        LD_LOCAL         R13, 160   # 0x6f8c
        MAD_ACC          R0, R13, R1   # 0x6f90
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x6f92
        C_FADD           R4, R1   # 0x6f96
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x6f98
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x6f9c
        C_FADD           R3, R1   # 0x6fa0
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x6fa2
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x6fa6
        C_FADD           R2, R1   # 0x6faa
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x6fac
        LD_LOCAL         R0, 168   # 0x6fb0
        C_ADD            R13, R0   # 0x6fb4
        LD_LOCAL         R2, 172   # 0x6fb6
        SETP_LT_NP       P0, R0, R13, R2   # 0x6fba
        MOVI             R4, 1   # 0x6fbe
        MOVI48           R11, 864026624   # 0x6fc2
        BRA_PRED         0, L3824   # 0x6fc8
L6fcc:  LD_LOCAL         R0, 60   # 0x6fcc
        LD_LOCAL         R1, 44   # 0x6fd0
        C_ADD            R0, R1   # 0x6fd4
        ST_LOCAL         R0, 60   # 0x6fd6
        LD_LOCAL         R1, 180   # 0x6fda
        C_ADDI           R1, 1   # 0x6fde
        LD_LOCAL         R0, 188   # 0x6fe0
        ST_LOCAL         R1, 180   # 0x6fe4
        SETP_NE_NP       P0, R0, R1, R0   # 0x6fe8
        LD_LOCAL         R1, 184   # 0x6fec
        BRA_PRED         4, L6ffc   # 0x6ff0
        BRA              L37f8   # 0x6ff4
L6ff8:  LD_LOCAL         R1, 184   # 0x6ff8
L6ffc:  C_SHLI           R1, 2   # 0x6ffc
        MOVI             R0, 2   # 0x6ffe
        LD_GLOBAL        R0, R0, 44   # 0x7002
        C_ADD            R0, R1   # 0x7006
        LD_LOCAL         R1, 60   # 0x7008
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x700c
        C_EXIT           0   # 0x7010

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
        BRA_PRED         0, L3856   # 0x0046
        SETP_LE_NP       P0, R0, R2, R1   # 0x004a
        BRA_PRED         0, L3856   # 0x004e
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
        MOVI             R5, 1   # 0x0078
        MOVI48           R10, 8388608   # 0x007c
        MOVI48           R12, 8388607   # 0x0082
        MOVI48           R8, 1065353216   # 0x0088
        LD_LOCAL         R13, 184   # 0x008e
        MOVI             R0, 0   # 0x0092
        ST_LOCAL         R0, 60   # 0x0096
L009a:  SRAI             R0, R13, 31   # 0x009a
        XOR              R1, R13, R0, R0   # 0x009e
        SUB              R0, R1, R0, R0   # 0x00a2
        LD_LOCAL         R3, 160   # 0x00a6
        RCP_U32          R1, R3, R0, R0   # 0x00aa
        MUL_LO           R2, R1, R3, R0   # 0x00ae
        C_NEG            R2, R2   # 0x00b2
        MUL_HI_U         R2, R1, R2, R0   # 0x00b4
        C_ADD            R1, R2   # 0x00b8
        MUL_HI_U         R4, R0, R1, R0   # 0x00ba
        MUL_LO           R1, R4, R3, R0   # 0x00be
        C_SUB            R0, R1   # 0x00c2
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00c4
        ADDI             R1, R4, 1   # 0x00c8
        MOV_P            R4, 0, R1, R0, R0   # 0x00cc
        SUB              R1, R0, R3, R0   # 0x00d0
        MOV_P            R0, 0, R1, R0, R0   # 0x00d4
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00d8
        ADDI             R0, R4, 1   # 0x00dc
        MOV_P            R4, 0, R0, R0, R0   # 0x00e0
        LD_LOCAL         R9, 164   # 0x00e4
        XOR              R0, R13, R9, R0   # 0x00e8
        SETP_LT_NPI      P0, R0, R0, 0   # 0x00ec
        C_NEG            R0, R4   # 0x00f0
        MOV_P            R4, 0, R0, R0, R0   # 0x00f2
        MOVI             R0, 9781   # 0x00f6
        C_MUL_LO         R0, R13   # 0x00fa
        C_ADDI           R0, 1   # 0x00fc
        SHRI             R1, R0, 16   # 0x00fe
        C_XOR            R0, R1   # 0x0102
        XORI             R0, R0, 61   # 0x0104
        MULI             R0, R0, 9   # 0x0108
        SHRI             R1, R0, 4   # 0x010c
        C_XOR            R0, R1   # 0x0110
        MOVI48           R1, 668265261   # 0x0112
        C_MUL_LO         R0, R1   # 0x0118
        SHRI             R1, R0, 15   # 0x011a
        C_XOR            R0, R1   # 0x011e
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0120
        SEL              R0, 0, R0, R5, R0   # 0x0124
        LD_LOCAL         R3, 148   # 0x0128
        FABS_F0          R1, R3, R0, R0   # 0x012c
        MOVI48           R5, 1266679808   # 0x0130
        C_FMUL           R1, R5   # 0x0136
        MOVI48           R2, 2147483647   # 0x0138
        C_AND            R3, R2   # 0x013e
        ST_LOCAL         R3, 12   # 0x0140
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x0144
        ST_PRED_LOCAL    1, 192   # 0x0148
        SEL              R1, 0, R1, R3, R0   # 0x014c
        ST_LOCAL         R1, 32   # 0x0150
        C_AND            R1, R12   # 0x0154
        OR               R14, R1, R8, R0   # 0x0156
        RCP_F32          R1, R14, R0, R0   # 0x015a
        FNEG_F0          R7, R14, R0, R0   # 0x015e
        FFMA_F0          R2, R7, R1, R8   # 0x0162
        FFMA_ACC_F0      R1, R1, R2   # 0x0166
        SHLI             R2, R0, 13   # 0x0168
        C_XOR            R0, R2   # 0x016c
        FFMA_F0          R2, R7, R1, R8   # 0x016e
        FFMA_ACC_F0      R1, R1, R2   # 0x0172
        SHRI             R2, R0, 17   # 0x0174
        C_XOR            R0, R2   # 0x0178
        SHLI             R2, R0, 5   # 0x017a
        C_XOR            R0, R2   # 0x017e
        SHLI             R2, R0, 13   # 0x0180
        C_XOR            R2, R0   # 0x0184
        SHRI             R3, R2, 17   # 0x0186
        C_XOR            R2, R3   # 0x018a
        SHLI             R3, R2, 5   # 0x018c
        C_XOR            R2, R3   # 0x0190
        ST_LOCAL         R2, 92   # 0x0192
        SHRI             R2, R2, 8   # 0x0196
        CVT_F32_U32      R2, R2, R0, R0   # 0x019a
        MOVI48           R11, 864026624   # 0x019e
        C_FMUL           R2, R11   # 0x01a4
        CVT_F32_S32      R3, R4, R0, R0   # 0x01a6
        C_FADD           R3, R2   # 0x01aa
        ST_LOCAL         R3, 24   # 0x01ac
        FABS_F0          R2, R3, R0, R0   # 0x01b0
        C_FMUL           R2, R5   # 0x01b4
        MOVI48           R6, 2147483647   # 0x01b6
        AND              R5, R3, R6, R0   # 0x01bc
        ST_LOCAL         R5, 20   # 0x01c0
        MOVI48           R3, 8388608   # 0x01c4
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x01ca
        ST_PRED_LOCAL    1, 204   # 0x01ce
        SEL              R2, 0, R2, R5, R0   # 0x01d2
        ST_LOCAL         R2, 44   # 0x01d6
        C_AND            R2, R12   # 0x01da
        MOVI48           R10, 1266679808   # 0x01dc
        OR               R12, R2, R8, R0   # 0x01e2
        FMUL             R2, R12, R1, R0   # 0x01e6
        FFMA_F0          R3, R7, R2, R12   # 0x01ea
        FFMA_F0          R5, R3, R1, R2   # 0x01ee
        LD_LOCAL         R1, 152   # 0x01f2
        FABS_F0          R2, R1, R0, R0   # 0x01f6
        C_FMUL           R2, R10   # 0x01fa
        C_AND            R6, R1   # 0x01fc
        ST_LOCAL         R6, 16   # 0x01fe
        MOVI48           R1, 8388608   # 0x0202
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x0208
        ST_PRED_LOCAL    1, 196   # 0x020c
        SEL              R2, 0, R2, R6, R0   # 0x0210
        ST_LOCAL         R2, 36   # 0x0214
        MOVI48           R1, 8388607   # 0x0218
        C_AND            R2, R1   # 0x021e
        C_OR             R2, R8   # 0x0220
        RCP_F32          R3, R2, R0, R0   # 0x0222
        FNEG_F0          R8, R2, R0, R0   # 0x0226
        MOVI48           R1, 1065353216   # 0x022a
        FFMA_F0          R6, R8, R3, R1   # 0x0230
        FFMA_ACC_F0      R3, R3, R6   # 0x0234
        FFMA_F0          R6, R8, R3, R1   # 0x0236
        FFMA_ACC_F0      R3, R3, R6   # 0x023a
        C_SHRI           R0, 8   # 0x023c
        CVT_F32_U32      R0, R0, R0, R0   # 0x023e
        C_FMUL           R0, R11   # 0x0242
        C_MUL_LO         R4, R9   # 0x0244
        ST_LOCAL         R13, 156   # 0x0246
        SUB              R4, R13, R4, R0   # 0x024a
        CVT_F32_S32      R4, R4, R0, R0   # 0x024e
        C_FADD           R4, R0   # 0x0252
        ST_LOCAL         R4, 28   # 0x0254
        FABS_F0          R0, R4, R0, R0   # 0x0258
        C_FMUL           R0, R10   # 0x025c
        MOVI48           R1, 2147483647   # 0x025e
        AND              R9, R4, R1, R0   # 0x0264
        MOVI48           R1, 8388608   # 0x0268
        SETP_LT_U_NP     P0, R0, R9, R1   # 0x026e
        ST_PRED_LOCAL    1, 200   # 0x0272
        SEL              R1, 0, R0, R9, R0   # 0x0276
        ST_LOCAL         R1, 40   # 0x027a
        MOVI48           R0, 8388607   # 0x027e
        C_AND            R0, R1   # 0x0284
        MOVI48           R1, 1065353216   # 0x0286
        OR               R11, R0, R1, R0   # 0x028c
        FMUL             R0, R11, R3, R0   # 0x0290
        FFMA_F0          R4, R8, R0, R11   # 0x0294
        FFMA_ACC_F0      R0, R4, R3   # 0x0298
        ADDI             R3, R5, -1   # 0x029a
        FSUB             R1, R5, R3, R0   # 0x029e
        MOVI48           R6, 1056964608   # 0x02a2
        C_FMUL           R1, R6   # 0x02a8
        FFMA_F0          R4, R7, R5, R12   # 0x02aa
        FFMA_F0          R1, R14, R1, R4   # 0x02ae
        ANDI             R14, R5, 1   # 0x02b2
        SETP_NE_NPI      P1, R0, R14, 0   # 0x02b6
        SEL              R14, 1, R3, R5, R0   # 0x02ba
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x02be
        SEL              R13, 0, R14, R5, R0   # 0x02c2
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x02c6
        MOV_P            R13, 0, R3, R0, R0   # 0x02ca
        ADDI             R1, R0, -1   # 0x02ce
        FSUB             R14, R0, R1, R0   # 0x02d2
        C_FMUL           R14, R6   # 0x02d6
        FFMA_F0          R3, R8, R0, R11   # 0x02d8
        FFMA_F0          R2, R2, R14, R3   # 0x02dc
        ANDI             R14, R0, 1   # 0x02e0
        SETP_NE_NPI      P0, R0, R14, 0   # 0x02e4
        SEL              R14, 0, R1, R0, R0   # 0x02e8
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x02ec
        SEL              R10, 2, R14, R0, R0   # 0x02f0
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x02f4
        MOV_P            R10, 2, R1, R0, R0   # 0x02f8
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x02fc
        SEL              R2, 2, R13, R5, R0   # 0x0300
        ADDI             R1, R5, 1   # 0x0304
        FSUB             R5, R1, R5, R0   # 0x0308
        SEL              R13, 1, R1, R2, R0   # 0x030c
        C_FMUL           R5, R6   # 0x0310
        FFMA_F0          R5, R7, R5, R4   # 0x0312
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0316
        SEL              R13, 1, R13, R2, R0   # 0x031a
        MOVI             R14, 0   # 0x031e
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x0322
        MOV_P            R13, 1, R1, R0, R0   # 0x0326
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x032a
        SEL              R14, 1, R10, R0, R0   # 0x032e
        ADDI             R1, R0, 1   # 0x0332
        FSUB             R0, R1, R0, R0   # 0x0336
        SEL              R5, 0, R1, R14, R0   # 0x033a
        C_FMUL           R0, R6   # 0x033e
        FFMA_F0          R0, R8, R0, R3   # 0x0340
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x0344
        SEL              R5, 0, R5, R14, R0   # 0x0348
        MOVI             R10, 0   # 0x034c
        SETP_LT_F_NP     P0, R0, R10, R0   # 0x0350
        MOV_P            R5, 0, R1, R0, R0   # 0x0354
        MOVI             R0, 0   # 0x0358
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x035c
        MOV_P            R2, 0, R13, R0, R0   # 0x0360
        MOVI             R0, 0   # 0x0364
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x0368
        MOV_P            R14, 0, R5, R0, R0   # 0x036c
        LD_LOCAL         R0, 32   # 0x0370
        SHRI             R0, R0, 23   # 0x0374
        MOVI             R1, 0   # 0x0378
        MOVI             R6, 24   # 0x037c
        LD_PRED_LOCAL    1, 192   # 0x0380
        SEL              R1, 0, R6, R1, R0   # 0x0384
        SUB              R0, R1, R0, R0   # 0x0388
        LD_LOCAL         R1, 44   # 0x038c
        SHRI             R1, R1, 23   # 0x0390
        MOVI             R3, 0   # 0x0394
        LD_PRED_LOCAL    1, 204   # 0x0398
        SEL              R3, 0, R6, R3, R0   # 0x039c
        C_SUB            R1, R3   # 0x03a0
        C_ADD            R0, R1   # 0x03a2
        SHRI             R1, R2, 23   # 0x03a4
        C_ADD            R0, R1   # 0x03a8
        FFMA_F0          R1, R7, R2, R12   # 0x03aa
        MOVI             R5, 1   # 0x03ae
        SUB              R3, R5, R0, R0   # 0x03b2
        SETP_LT_NP       P0, R0, R6, R3   # 0x03b6
        ST_PRED_LOCAL    1, 192   # 0x03ba
        MOV_P            R3, 0, R6, R0, R0   # 0x03be
        ADDI             R4, R3, -1   # 0x03c2
        SHL              R4, R5, R4, R0   # 0x03c6
        C_SHL            R5, R3   # 0x03ca
        ADDI             R5, R5, -1   # 0x03cc
        MOVI48           R7, 8388607   # 0x03d0
        C_AND            R2, R7   # 0x03d6
        MOVI48           R7, 8388608   # 0x03d8
        C_OR             R7, R2   # 0x03de
        C_AND            R5, R7   # 0x03e0
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x03e2
        ST_PRED_LOCAL    1, 204   # 0x03e6
        SETP_EQ_NP       P2, R0, R5, R4   # 0x03ea
        C_SHR            R7, R3   # 0x03ee
        ANDI             R3, R7, 1   # 0x03f0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x03f4
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x03f8
        PAND             P0, 1, 0   # 0x03fc
        MOVI             R3, 0   # 0x03fe
        SETP_LT_F_NP     P1, R0, R3, R1   # 0x0402
        POR              P0, 1, 0   # 0x0406
        PAND             P0, 2, 0   # 0x0408
        ADDI             R12, R0, -127   # 0x040a
        SHLI             R0, R12, 23   # 0x040e
        C_OR             R0, R2   # 0x0412
        LD_PRED_LOCAL    2, 200   # 0x0414
        POR              P0, 1, 0   # 0x0418
        ADDI_P           R7, 0, R7, 1   # 0x041a
        MOVI             R1, 0   # 0x041e
        LD_PRED_LOCAL    1, 192   # 0x0422
        MOV_P            R7, 0, R1, R0, R0   # 0x0426
        MOVI48           R1, 1065353216   # 0x042a
        C_ADD            R0, R1   # 0x0430
        MOVI48           R1, 4294967169   # 0x0432
        SETP_LT_NP       P0, R0, R1, R12   # 0x0438
        MOVI48           R6, 4294967169   # 0x043c
        MOV_P            R7, 0, R0, R0, R0   # 0x0442
        LD_LOCAL         R0, 36   # 0x0446
        SHRI             R0, R0, 23   # 0x044a
        MOVI             R1, 0   # 0x044e
        MOVI             R5, 24   # 0x0452
        LD_PRED_LOCAL    1, 196   # 0x0456
        SEL              R1, 0, R5, R1, R0   # 0x045a
        SUB              R0, R1, R0, R0   # 0x045e
        LD_LOCAL         R1, 40   # 0x0462
        SHRI             R1, R1, 23   # 0x0466
        MOVI             R2, 0   # 0x046a
        LD_PRED_LOCAL    1, 200   # 0x046e
        SEL              R2, 0, R5, R2, R0   # 0x0472
        C_SUB            R1, R2   # 0x0476
        C_ADD            R0, R1   # 0x0478
        SHRI             R1, R14, 23   # 0x047a
        C_ADD            R1, R0   # 0x047e
        FFMA_F0          R2, R8, R14, R11   # 0x0480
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
        C_AND            R5, R14   # 0x04ac
        MOVI48           R8, 8388608   # 0x04ae
        C_OR             R8, R5   # 0x04b4
        C_AND            R4, R8   # 0x04b6
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x04b8
        ST_PRED_LOCAL    1, 196   # 0x04bc
        SETP_EQ_NP       P2, R0, R4, R3   # 0x04c0
        SHR              R0, R8, R0, R0   # 0x04c4
        ANDI             R3, R0, 1   # 0x04c8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x04cc
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x04d0
        PAND             P0, 1, 0   # 0x04d4
        MOVI             R3, 0   # 0x04d6
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x04da
        POR              P0, 1, 0   # 0x04de
        PAND             P0, 2, 0   # 0x04e0
        ADDI             R1, R1, -127   # 0x04e2
        SHLI             R2, R1, 23   # 0x04e6
        C_OR             R2, R5   # 0x04ea
        LD_PRED_LOCAL    2, 192   # 0x04ec
        POR              P0, 1, 0   # 0x04f0
        ADDI_P           R0, 0, R0, 1   # 0x04f2
        LD_PRED_LOCAL    1, 192   # 0x04f6
        MOV_P            R0, 0, R3, R0, R0   # 0x04fa
        MOVI48           R3, 1065353216   # 0x04fe
        C_ADD            R2, R3   # 0x0504
        SETP_LT_NP       P0, R0, R6, R1   # 0x0506
        MOV_P            R0, 0, R2, R0, R0   # 0x050a
        LD_LOCAL         R2, 148   # 0x050e
        LD_LOCAL         R3, 24   # 0x0512
        C_XOR            R2, R3   # 0x0516
        MOVI             R3, 127   # 0x0518
        SETP_LT_NP       P0, R0, R3, R12   # 0x051c
        MOVI             R6, 127   # 0x0520
        MOVI48           R12, 8388607   # 0x0524
        MOVI48           R8, 1266679808   # 0x052a
        MOVI48           R11, 2139095040   # 0x0530
        MOV_P            R7, 0, R11, R0, R0   # 0x0536
        LD_LOCAL         R4, 12   # 0x053a
        SETP_EQ_NP       P0, R0, R4, R11   # 0x053e
        MOVI             R3, 0   # 0x0542
        MOV_P            R7, 0, R3, R0, R0   # 0x0546
        LD_LOCAL         R5, 20   # 0x054a
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x054e
        MOVI             R3, 0   # 0x0552
        MOV_P            R7, 1, R3, R0, R0   # 0x0556
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x055a
        MOV_P            R7, 1, R11, R0, R0   # 0x055e
        MOVI48           R3, 2147483648   # 0x0562
        C_AND            R2, R3   # 0x0568
        MOVI48           R10, 2147483648   # 0x056a
        SETP_EQ_NP       P1, R0, R5, R11   # 0x0570
        C_MOV            R3, R5   # 0x0574
        MOV_P            R7, 1, R11, R0, R0   # 0x0576
        OR               R5, R7, R2, R0   # 0x057a
        MOVI48           R2, 2147483647   # 0x057e
        SEL              R2, 0, R2, R5, R0   # 0x0584
        MOV_P            R5, 1, R2, R0, R0   # 0x0588
        LD_LOCAL         R2, 152   # 0x058c
        LD_LOCAL         R7, 28   # 0x0590
        C_XOR            R2, R7   # 0x0594
        SETP_LT_NP       P0, R0, R6, R1   # 0x0596
        MOV_P            R0, 0, R11, R0, R0   # 0x059a
        LD_LOCAL         R6, 16   # 0x059e
        SETP_EQ_NP       P0, R0, R6, R11   # 0x05a2
        MOVI             R1, 0   # 0x05a6
        MOV_P            R0, 0, R1, R0, R0   # 0x05aa
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x05ae
        MOVI             R1, 0   # 0x05b2
        MOV_P            R0, 1, R1, R0, R0   # 0x05b6
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x05ba
        MOV_P            R0, 1, R11, R0, R0   # 0x05be
        AND              R1, R2, R10, R0   # 0x05c2
        SETP_EQ_NP       P1, R0, R9, R11   # 0x05c6
        MOV_P            R0, 1, R11, R0, R0   # 0x05ca
        OR               R10, R0, R1, R0   # 0x05ce
        MOVI48           R1, 2147483647   # 0x05d2
        SEL              R0, 0, R1, R10, R0   # 0x05d8
        MOV_P            R10, 1, R0, R0, R0   # 0x05dc
        OR               R0, R3, R4, R0   # 0x05e0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x05e4
        MOV_P            R5, 0, R1, R0, R0   # 0x05e8
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x05ec
        MOV_P            R5, 0, R1, R0, R0   # 0x05f0
        OR               R0, R9, R6, R0   # 0x05f4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x05f8
        MOV_P            R10, 0, R1, R0, R0   # 0x05fc
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x0600
        MOV_P            R5, 0, R1, R0, R0   # 0x0604
        SETP_LT_U_NP     P0, R0, R11, R6   # 0x0608
        MOV_P            R10, 0, R1, R0, R0   # 0x060c
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x0610
        MOV_P            R10, 0, R1, R0, R0   # 0x0614
        C_FADD           R10, R10   # 0x0618
        MOVI48           R0, 3212836864   # 0x061a
        C_FADD           R10, R0   # 0x0620
        C_FADD           R5, R5   # 0x0622
        MOVI48           R0, 1065353216   # 0x0624
        FSUB             R13, R0, R5, R0   # 0x062a
        MOVI48           R0, 1056964608   # 0x062e
        C_FMUL           R13, R0   # 0x0634
        C_FMUL           R10, R0   # 0x0636
        MOVI48           R6, 1056964608   # 0x0638
        FMUL             R0, R10, R10, R0   # 0x063e
        FFMA_F0          R1, R13, R13, R0   # 0x0642
        MOVI48           R0, 1065353216   # 0x0646
        C_FADD           R1, R0   # 0x064c
        FMUL             R0, R1, R8, R0   # 0x064e
        MOVI48           R7, 8388608   # 0x0652
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x0658
        SEL              R0, 0, R0, R1, R0   # 0x065c
        MOVI             R2, 0   # 0x0660
        MOVI             R3, 24   # 0x0664
        SEL              R2, 0, R3, R2, R0   # 0x0668
        SHRI             R3, R0, 23   # 0x066c
        SUB              R2, R3, R2, R0   # 0x0670
        C_AND            R0, R12   # 0x0674
        ADDI             R2, R2, -127   # 0x0676
        ANDI             R3, R2, 1   # 0x067a
        SHLI             R3, R3, 23   # 0x067e
        C_OR             R0, R3   # 0x0682
        MOVI48           R3, 1065353216   # 0x0684
        C_ADD            R0, R3   # 0x068a
        RSQRT_F32        R3, R0, R0, R0   # 0x068c
        FMUL             R4, R0, R3, R0   # 0x0690
        C_FMUL           R3, R6   # 0x0694
        FNEG_F0          R5, R4, R0, R0   # 0x0696
        FFMA_F0          R5, R5, R3, R6   # 0x069a
        MOVI48           R14, 1056964608   # 0x069e
        FFMA_ACC_F0      R4, R4, R5   # 0x06a4
        FNEG_F0          R6, R4, R0, R0   # 0x06a6
        FFMA_ACC_F0      R0, R6, R4   # 0x06aa
        FFMA_ACC_F0      R3, R3, R5   # 0x06ac
        FFMA_F0          R0, R0, R3, R4   # 0x06ae
        ANDI             R2, R2, 1022   # 0x06b2
        SHLI             R2, R2, 22   # 0x06b6
        C_ADD            R0, R2   # 0x06ba
        SETP_EQ_NP       P0, R0, R1, R11   # 0x06bc
        MOV_P            R0, 0, R1, R0, R0   # 0x06c0
        MOVI48           R4, 2147483647   # 0x06c4
        AND              R2, R1, R4, R0   # 0x06ca
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x06ce
        MOV_P            R0, 0, R1, R0, R0   # 0x06d2
        SETP_LT_NPI      P0, R0, R1, 0   # 0x06d6
        SEL              R1, 0, R4, R0, R0   # 0x06da
        SETP_NE_NPI      P0, R0, R2, 0   # 0x06de
        MOV_P            R0, 0, R1, R0, R0   # 0x06e2
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x06e6
        MOV_P            R0, 0, R4, R0, R0   # 0x06ea
        AND              R1, R0, R4, R0   # 0x06ee
        FMUL             R2, R1, R8, R0   # 0x06f2
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x06f6
        SEL              R3, 0, R2, R1, R0   # 0x06fa
        AND              R2, R3, R12, R0   # 0x06fe
        MOVI48           R4, 1065353216   # 0x0702
        C_OR             R4, R2   # 0x0708
        RCP_F32          R5, R4, R0, R0   # 0x070a
        FNEG_F0          R2, R4, R0, R0   # 0x070e
        MOVI48           R6, 1065353216   # 0x0712
        FFMA_ACC_F0      R6, R2, R5   # 0x0718
        FFMA_ACC_F0      R5, R5, R6   # 0x071a
        MOVI48           R6, 1065353216   # 0x071c
        FFMA_ACC_F0      R6, R2, R5   # 0x0722
        FFMA_ACC_F0      R5, R5, R6   # 0x0724
        MOVI48           R6, 1065353216   # 0x0726
        FFMA_ACC_F0      R6, R2, R5   # 0x072c
        FFMA_ACC_F0      R5, R6, R5   # 0x072e
        ADDI             R6, R5, -1   # 0x0730
        FSUB             R7, R5, R6, R0   # 0x0734
        C_FMUL           R7, R14   # 0x0738
        MOVI48           R8, 1065353216   # 0x073a
        FFMA_ACC_F0      R8, R2, R5   # 0x0740
        FFMA_F0          R4, R4, R7, R8   # 0x0742
        ANDI             R7, R5, 1   # 0x0746
        SETP_NE_NPI      P1, R0, R7, 0   # 0x074a
        SEL              R7, 1, R6, R5, R0   # 0x074e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0752
        SEL              R7, 2, R7, R5, R0   # 0x0756
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x075a
        MOV_P            R7, 2, R6, R0, R0   # 0x075e
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x0762
        SEL              R4, 2, R7, R5, R0   # 0x0766
        ADDI             R6, R5, 1   # 0x076a
        FSUB             R5, R6, R5, R0   # 0x076e
        C_FMUL           R5, R14   # 0x0772
        SEL              R7, 1, R6, R4, R0   # 0x0774
        FFMA_F0          R5, R2, R5, R8   # 0x0778
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x077c
        SEL              R7, 1, R7, R4, R0   # 0x0780
        MOVI             R9, 0   # 0x0784
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x0788
        MOV_P            R7, 1, R6, R0, R0   # 0x078c
        MOVI             R5, 0   # 0x0790
        SETP_LT_F_NP     P1, R0, R5, R8   # 0x0794
        MOV_P            R4, 1, R7, R0, R0   # 0x0798
        SHRI             R3, R3, 23   # 0x079c
        MOVI             R5, 0   # 0x07a0
        MOVI             R6, 24   # 0x07a4
        SEL              R5, 0, R6, R5, R0   # 0x07a8
        SUB              R3, R5, R3, R0   # 0x07ac
        SHRI             R5, R4, 23   # 0x07b0
        C_ADD            R5, R3   # 0x07b4
        MOVI48           R3, 4294967170   # 0x07b6
        C_SUB            R3, R5   # 0x07bc
        SETP_LT_NP       P0, R0, R6, R3   # 0x07be
        ST_PRED_LOCAL    1, 192   # 0x07c2
        MOVI             R6, 24   # 0x07c6
        MOV_P            R3, 0, R6, R0, R0   # 0x07ca
        ADDI             R6, R3, -1   # 0x07ce
        MOVI             R7, 1   # 0x07d2
        SHL              R6, R7, R6, R0   # 0x07d6
        C_SHL            R7, R3   # 0x07da
        AND              R8, R4, R12, R0   # 0x07dc
        MOVI48           R9, 8388608   # 0x07e0
        C_OR             R9, R8   # 0x07e6
        SHR              R3, R9, R3, R0   # 0x07e8
        ADDI             R7, R7, -1   # 0x07ec
        C_AND            R7, R9   # 0x07f0
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x07f2
        ST_PRED_LOCAL    1, 196   # 0x07f6
        SETP_EQ_NP       P2, R0, R7, R6   # 0x07fa
        MOVI             R7, 0   # 0x07fe
        SHLI             R6, R5, 23   # 0x0802
        C_OR             R6, R8   # 0x0806
        MOVI48           R8, 1065353216   # 0x0808
        FFMA_F0          R2, R2, R4, R8   # 0x080e
        ANDI             R4, R3, 1   # 0x0812
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0816
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x081a
        PAND             P0, 1, 0   # 0x081e
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x0820
        POR              P0, 1, 0   # 0x0824
        PAND             P0, 2, 0   # 0x0826
        ADD              R2, R6, R8, R0   # 0x0828
        LD_PRED_LOCAL    2, 192   # 0x082c
        POR              P0, 1, 0   # 0x0830
        ADDI_P           R3, 0, R3, 1   # 0x0832
        LD_PRED_LOCAL    1, 192   # 0x0836
        MOV_P            R3, 0, R7, R0, R0   # 0x083a
        MOVI48           R4, 4294967169   # 0x083e
        SETP_LT_NP       P0, R0, R4, R5   # 0x0844
        MOV_P            R3, 0, R2, R0, R0   # 0x0848
        MOVI             R2, 127   # 0x084c
        SETP_LT_NP       P0, R0, R2, R5   # 0x0850
        MOV_P            R3, 0, R11, R0, R0   # 0x0854
        SETP_EQ_NP       P0, R0, R1, R11   # 0x0858
        MOV_P            R3, 0, R7, R0, R0   # 0x085c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x0860
        MOV_P            R3, 0, R11, R0, R0   # 0x0864
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x0868
        MOVI48           R1, 2147483648   # 0x086c
        C_AND            R0, R1   # 0x0872
        C_OR             R0, R3   # 0x0874
        MOVI48           R1, 2147483647   # 0x0876
        MOV_P            R0, 0, R1, R0, R0   # 0x087c
        MOVI48           R1, 1080452710   # 0x0880
        ST_LOCAL         R1, 12   # 0x0886
        C_FMUL           R13, R0   # 0x088a
        ST_LOCAL         R13, 32   # 0x088c
        C_FMUL           R10, R0   # 0x0890
        ST_LOCAL         R10, 24   # 0x0892
        MOVI48           R10, 8388608   # 0x0896
        FNEG_F0          R0, R0, R0, R0   # 0x089c
        ST_LOCAL         R0, 28   # 0x08a0
        MOVI             R2, 0   # 0x08a4
        MOVI             R3, 0   # 0x08a8
        MOVI             R4, 0   # 0x08ac
        MOVI             R0, 0   # 0x08b0
        ST_LOCAL         R0, 16   # 0x08b4
        ST_LOCAL         R0, 20   # 0x08b8
        MOVI48           R0, 1065353216   # 0x08bc
        ST_LOCAL         R0, 128   # 0x08c2
        ST_LOCAL         R0, 132   # 0x08c6
        ST_LOCAL         R0, 136   # 0x08ca
        MOVI             R0, 0   # 0x08ce
        ST_LOCAL         R0, 88   # 0x08d2
L08d6:  ST_LOCAL         R4, 108   # 0x08d6
        ST_LOCAL         R3, 104   # 0x08da
        ST_LOCAL         R2, 100   # 0x08de
        LD_LOCAL         R0, 32   # 0x08e2
        ST_LOCAL         R0, 32   # 0x08e6
        FABS_F0          R1, R0, R0, R0   # 0x08ea
        MOVI48           R2, 1266679808   # 0x08ee
        C_FMUL           R1, R2   # 0x08f4
        MOVI48           R3, 2147483647   # 0x08f6
        AND              R4, R0, R3, R0   # 0x08fc
        MOVI48           R14, 2147483647   # 0x0900
        ST_LOCAL         R4, 72   # 0x0906
        SETP_LT_U_NP     P0, R0, R4, R10   # 0x090a
        ST_PRED_LOCAL    1, 196   # 0x090e
        ST_LOCAL         R1, 116   # 0x0912
        SEL              R0, 0, R1, R4, R0   # 0x0916
        ST_LOCAL         R0, 40   # 0x091a
        C_AND            R0, R12   # 0x091e
        C_OR             R0, R8   # 0x0920
        RCP_F32          R1, R0, R0, R0   # 0x0922
        FNEG_F0          R3, R0, R0, R0   # 0x0926
        FFMA_F0          R4, R3, R1, R8   # 0x092a
        FFMA_ACC_F0      R1, R1, R4   # 0x092e
        FFMA_F0          R4, R3, R1, R8   # 0x0930
        FFMA_ACC_F0      R1, R1, R4   # 0x0934
        FFMA_F0          R4, R3, R1, R8   # 0x0936
        FFMA_ACC_F0      R1, R4, R1   # 0x093a
        ADDI             R6, R1, -1   # 0x093c
        MOVI48           R13, 1065353216   # 0x0940
        FSUB             R8, R1, R6, R0   # 0x0946
        MOVI48           R4, 1056964608   # 0x094a
        C_FMUL           R8, R4   # 0x0950
        FFMA_F0          R5, R3, R1, R13   # 0x0952
        ST_LOCAL         R3, 44   # 0x0956
        FFMA_F0          R0, R0, R8, R5   # 0x095a
        ANDI             R8, R1, 1   # 0x095e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x0962
        SEL              R8, 0, R6, R1, R0   # 0x0966
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x096a
        SEL              R8, 1, R8, R1, R0   # 0x096e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0972
        MOV_P            R8, 1, R6, R0, R0   # 0x0976
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x097a
        SEL              R9, 1, R8, R1, R0   # 0x097e
        ADDI             R0, R1, 1   # 0x0982
        FSUB             R1, R0, R1, R0   # 0x0986
        SEL              R6, 0, R0, R9, R0   # 0x098a
        C_FMUL           R1, R4   # 0x098e
        MOVI48           R4, 8388607   # 0x0990
        MOVI48           R12, 1056964608   # 0x0996
        FFMA_F0          R1, R3, R1, R5   # 0x099c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x09a0
        SEL              R11, 0, R6, R9, R0   # 0x09a4
        SETP_LT_F_NP     P0, R0, R7, R1   # 0x09a8
        MOV_P            R11, 0, R0, R0, R0   # 0x09ac
        LD_LOCAL         R0, 24   # 0x09b0
        ST_LOCAL         R0, 24   # 0x09b4
        FABS_F0          R1, R0, R0, R0   # 0x09b8
        C_FMUL           R1, R2   # 0x09bc
        AND              R2, R0, R14, R0   # 0x09be
        ST_LOCAL         R2, 76   # 0x09c2
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x09c6
        ST_PRED_LOCAL    1, 192   # 0x09ca
        ST_LOCAL         R1, 120   # 0x09ce
        SEL              R0, 0, R1, R2, R0   # 0x09d2
        ST_LOCAL         R0, 36   # 0x09d6
        C_AND            R0, R4   # 0x09da
        C_OR             R0, R13   # 0x09dc
        RCP_F32          R1, R0, R0, R0   # 0x09de
        FNEG_F0          R3, R0, R0, R0   # 0x09e2
        FFMA_F0          R6, R3, R1, R13   # 0x09e6
        FFMA_ACC_F0      R1, R1, R6   # 0x09ea
        FFMA_F0          R6, R3, R1, R13   # 0x09ec
        FFMA_ACC_F0      R1, R1, R6   # 0x09f0
        FFMA_F0          R6, R3, R1, R13   # 0x09f2
        FFMA_F0          R6, R6, R1, R1   # 0x09f6
        ADDI             R1, R6, -1   # 0x09fa
        FSUB             R8, R6, R1, R0   # 0x09fe
        C_FMUL           R8, R12   # 0x0a02
        MOVI48           R2, 1266679808   # 0x0a04
        MOVI48           R14, 8388607   # 0x0a0a
        FFMA_F0          R12, R3, R6, R13   # 0x0a10
        ST_LOCAL         R3, 48   # 0x0a14
        FFMA_F0          R8, R0, R8, R12   # 0x0a18
        ANDI             R0, R6, 1   # 0x0a1c
        SETP_NE_NPI      P1, R0, R0, 0   # 0x0a20
        SEL              R0, 1, R1, R6, R0   # 0x0a24
        MOVI48           R7, 8388608   # 0x0a28
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x0a2e
        SEL              R4, 0, R0, R6, R0   # 0x0a32
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x0a36
        MOV_P            R4, 0, R1, R0, R0   # 0x0a3a
        LD_LOCAL         R1, 28   # 0x0a3e
        ST_LOCAL         R1, 28   # 0x0a42
        FABS_F0          R0, R1, R0, R0   # 0x0a46
        C_FMUL           R0, R2   # 0x0a4a
        MOVI48           R2, 2147483647   # 0x0a4c
        C_AND            R2, R1   # 0x0a52
        ST_LOCAL         R2, 68   # 0x0a54
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x0a58
        ST_PRED_LOCAL    1, 200   # 0x0a5c
        ST_LOCAL         R0, 112   # 0x0a60
        SEL              R0, 0, R0, R2, R0   # 0x0a64
        ST_LOCAL         R0, 124   # 0x0a68
        AND              R1, R0, R14, R0   # 0x0a6c
        OR               R10, R1, R13, R0   # 0x0a70
        RCP_F32          R1, R10, R0, R0   # 0x0a74
        FNEG_F0          R14, R10, R0, R0   # 0x0a78
        FFMA_F0          R8, R14, R1, R13   # 0x0a7c
        FFMA_ACC_F0      R1, R1, R8   # 0x0a80
        FFMA_F0          R8, R14, R1, R13   # 0x0a82
        FFMA_ACC_F0      R1, R1, R8   # 0x0a86
        FFMA_F0          R8, R14, R1, R13   # 0x0a88
        FFMA_F0          R8, R8, R1, R1   # 0x0a8c
        ADDI             R0, R8, -1   # 0x0a90
        FSUB             R2, R8, R0, R0   # 0x0a94
        MOVI48           R1, 1056964608   # 0x0a98
        C_FMUL           R2, R1   # 0x0a9e
        FFMA_F0          R1, R14, R8, R13   # 0x0aa0
        FFMA_F0          R2, R10, R2, R1   # 0x0aa4
        ANDI             R10, R8, 1   # 0x0aa8
        SETP_NE_NPI      P0, R0, R10, 0   # 0x0aac
        SEL              R10, 0, R0, R8, R0   # 0x0ab0
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0ab4
        SEL              R7, 2, R10, R8, R0   # 0x0ab8
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x0abc
        MOV_P            R7, 2, R0, R0, R0   # 0x0ac0
        MOVI             R0, 0   # 0x0ac4
        SETP_LT_F_NP     P2, R0, R0, R5   # 0x0ac8
        MOV_P            R9, 2, R11, R0, R0   # 0x0acc
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x0ad0
        SEL              R11, 2, R4, R6, R0   # 0x0ad4
        ADDI             R0, R6, 1   # 0x0ad8
        FSUB             R2, R0, R6, R0   # 0x0adc
        SEL              R4, 1, R0, R11, R0   # 0x0ae0
        MOVI48           R6, 1056964608   # 0x0ae4
        C_FMUL           R2, R6   # 0x0aea
        FFMA_F0          R2, R3, R2, R12   # 0x0aec
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0af0
        SEL              R4, 1, R4, R11, R0   # 0x0af4
        MOVI             R3, 0   # 0x0af8
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x0afc
        MOV_P            R4, 1, R0, R0, R0   # 0x0b00
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x0b04
        SEL              R0, 1, R7, R8, R0   # 0x0b08
        ADDI             R2, R8, 1   # 0x0b0c
        FSUB             R5, R2, R8, R0   # 0x0b10
        C_FMUL           R5, R6   # 0x0b14
        SEL              R6, 0, R2, R0, R0   # 0x0b16
        FFMA_F0          R5, R14, R5, R1   # 0x0b1a
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x0b1e
        SEL              R6, 0, R6, R0, R0   # 0x0b22
        SETP_LT_F_NP     P0, R0, R3, R5   # 0x0b26
        MOV_P            R6, 0, R2, R0, R0   # 0x0b2a
        MOVI             R2, 0   # 0x0b2e
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x0b32
        MOV_P            R0, 0, R6, R0, R0   # 0x0b36
        MOVI             R1, 0   # 0x0b3a
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x0b3e
        MOV_P            R11, 0, R4, R0, R0   # 0x0b42
        LD_LOCAL         R1, 40   # 0x0b46
        SHRI             R1, R1, 23   # 0x0b4a
        MOVI             R12, 0   # 0x0b4e
        MOVI             R3, 24   # 0x0b52
        LD_PRED_LOCAL    1, 196   # 0x0b56
        SEL              R2, 0, R3, R12, R0   # 0x0b5a
        SUB              R1, R2, R1, R0   # 0x0b5e
        SHRI             R2, R9, 23   # 0x0b62
        C_ADD            R1, R2   # 0x0b66
        MOVI48           R2, 4294967170   # 0x0b68
        C_SUB            R2, R1   # 0x0b6e
        SETP_LT_NP       P0, R0, R3, R2   # 0x0b70
        ST_PRED_LOCAL    1, 196   # 0x0b74
        MOV_P            R2, 0, R3, R0, R0   # 0x0b78
        MOVI             R10, 1   # 0x0b7c
        SHL              R4, R10, R2, R0   # 0x0b80
        ADDI             R4, R4, -1   # 0x0b84
        LD_LOCAL         R5, 44   # 0x0b88
        FFMA_F0          R5, R5, R9, R13   # 0x0b8c
        MOVI48           R6, 8388607   # 0x0b90
        C_AND            R6, R9   # 0x0b96
        MOVI48           R9, 8388608   # 0x0b98
        OR               R7, R6, R9, R0   # 0x0b9e
        C_AND            R4, R7   # 0x0ba2
        C_SHR            R7, R2   # 0x0ba4
        ADDI             R2, R2, -1   # 0x0ba6
        SHL              R2, R10, R2, R0   # 0x0baa
        SETP_LT_U_NP     P0, R0, R2, R4   # 0x0bae
        ST_PRED_LOCAL    1, 204   # 0x0bb2
        SETP_EQ_NP       P1, R0, R4, R2   # 0x0bb6
        SHLI             R2, R1, 23   # 0x0bba
        C_OR             R2, R6   # 0x0bbe
        ANDI             R4, R7, 1   # 0x0bc0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0bc4
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x0bc8
        PAND             P0, 2, 0   # 0x0bcc
        MOVI             R4, 0   # 0x0bce
        SETP_LT_F_NP     P2, R0, R4, R5   # 0x0bd2
        POR              P0, 2, 0   # 0x0bd6
        PAND             P0, 1, 0   # 0x0bd8
        LD_PRED_LOCAL    2, 200   # 0x0bda
        POR              P0, 1, 0   # 0x0bde
        ADDI_P           R7, 0, R7, 1   # 0x0be0
        LD_PRED_LOCAL    1, 196   # 0x0be4
        MOV_P            R7, 0, R12, R0, R0   # 0x0be8
        C_ADD            R2, R13   # 0x0bec
        MOVI48           R4, 4294967169   # 0x0bee
        SETP_LT_NP       P0, R0, R4, R1   # 0x0bf4
        MOV_P            R7, 0, R2, R0, R0   # 0x0bf8
        LD_LOCAL         R2, 124   # 0x0bfc
        SHRI             R2, R2, 23   # 0x0c00
        LD_PRED_LOCAL    1, 200   # 0x0c04
        SEL              R4, 0, R3, R12, R0   # 0x0c08
        SUB              R2, R4, R2, R0   # 0x0c0c
        SHRI             R4, R0, 23   # 0x0c10
        ADD              R5, R4, R2, R0   # 0x0c14
        MOVI48           R2, 4294967170   # 0x0c18
        C_SUB            R2, R5   # 0x0c1e
        SETP_LT_NP       P0, R0, R3, R2   # 0x0c20
        ST_PRED_LOCAL    1, 196   # 0x0c24
        MOV_P            R2, 0, R3, R0, R0   # 0x0c28
        SHL              R4, R10, R2, R0   # 0x0c2c
        ADDI             R4, R4, -1   # 0x0c30
        FFMA_F0          R6, R14, R0, R13   # 0x0c34
        LD_LOCAL         R14, 32   # 0x0c38
        MOVI48           R8, 8388607   # 0x0c3c
        C_AND            R0, R8   # 0x0c42
        OR               R8, R0, R9, R0   # 0x0c44
        AND              R9, R8, R4, R0   # 0x0c48
        SHR              R4, R8, R2, R0   # 0x0c4c
        ADDI             R2, R2, -1   # 0x0c50
        SHL              R2, R10, R2, R0   # 0x0c54
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x0c58
        ST_PRED_LOCAL    1, 200   # 0x0c5c
        SETP_EQ_NP       P2, R0, R9, R2   # 0x0c60
        SHLI             R2, R5, 23   # 0x0c64
        C_OR             R0, R2   # 0x0c68
        ANDI             R2, R4, 1   # 0x0c6a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0c6e
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x0c72
        PAND             P0, 1, 0   # 0x0c76
        MOVI             R2, 0   # 0x0c78
        SETP_LT_F_NP     P1, R0, R2, R6   # 0x0c7c
        POR              P0, 1, 0   # 0x0c80
        PAND             P0, 2, 0   # 0x0c82
        LD_PRED_LOCAL    2, 196   # 0x0c84
        POR              P0, 1, 0   # 0x0c88
        ADDI_P           R4, 0, R4, 1   # 0x0c8a
        LD_PRED_LOCAL    1, 196   # 0x0c8e
        MOV_P            R4, 0, R12, R0, R0   # 0x0c92
        C_ADD            R0, R13   # 0x0c96
        MOVI48           R2, 4294967169   # 0x0c98
        SETP_LT_NP       P0, R0, R2, R5   # 0x0c9e
        MOV_P            R4, 0, R0, R0, R0   # 0x0ca2
        LD_LOCAL         R0, 36   # 0x0ca6
        SHRI             R0, R0, 23   # 0x0caa
        LD_PRED_LOCAL    1, 192   # 0x0cae
        SEL              R2, 0, R3, R12, R0   # 0x0cb2
        SUB              R0, R2, R0, R0   # 0x0cb6
        SHRI             R2, R11, 23   # 0x0cba
        ADD              R6, R2, R0, R0   # 0x0cbe
        MOVI48           R0, 4294967170   # 0x0cc2
        C_SUB            R0, R6   # 0x0cc8
        SETP_LT_NP       P0, R0, R3, R0   # 0x0cca
        ST_PRED_LOCAL    1, 192   # 0x0cce
        MOV_P            R0, 0, R3, R0, R0   # 0x0cd2
        LD_LOCAL         R2, 48   # 0x0cd6
        FFMA_F0          R2, R2, R11, R13   # 0x0cda
        MOVI48           R3, 8388607   # 0x0cde
        AND              R8, R11, R3, R0   # 0x0ce4
        ADDI             R9, R0, -1   # 0x0ce8
        SHL              R9, R10, R9, R0   # 0x0cec
        C_SHL            R10, R0   # 0x0cf0
        MOVI48           R3, 8388608   # 0x0cf2
        OR               R11, R8, R3, R0   # 0x0cf8
        SHR              R0, R11, R0, R0   # 0x0cfc
        ADDI             R10, R10, -1   # 0x0d00
        C_AND            R10, R11   # 0x0d04
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x0d06
        ST_PRED_LOCAL    1, 196   # 0x0d0a
        SETP_EQ_NP       P0, R0, R10, R9   # 0x0d0e
        ST_PRED_LOCAL    1, 200   # 0x0d12
        SHLI             R9, R6, 23   # 0x0d16
        C_OR             R8, R9   # 0x0d1a
        ANDI             R9, R0, 1   # 0x0d1c
        SETP_NE_NPI      P0, R0, R9, 0   # 0x0d20
        MOVI             R3, 0   # 0x0d24
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x0d28
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0d2c
        PAND             P0, 2, 0   # 0x0d30
        POR              P0, 1, 0   # 0x0d32
        LD_PRED_LOCAL    2, 196   # 0x0d34
        PAND             P0, 1, 0   # 0x0d38
        ADD              R2, R8, R13, R0   # 0x0d3a
        LD_PRED_LOCAL    2, 192   # 0x0d3e
        POR              P0, 1, 0   # 0x0d42
        ADDI_P           R0, 0, R0, 1   # 0x0d44
        LD_PRED_LOCAL    1, 192   # 0x0d48
        MOV_P            R0, 0, R12, R0, R0   # 0x0d4c
        MOVI48           R3, 4294967169   # 0x0d50
        SETP_LT_NP       P0, R0, R3, R6   # 0x0d56
        MOV_P            R0, 0, R2, R0, R0   # 0x0d5a
        MOVI             R2, 127   # 0x0d5e
        SETP_LT_NP       P0, R0, R2, R1   # 0x0d62
        SETP_LT_NP       P1, R0, R2, R5   # 0x0d66
        SETP_LT_NP       P2, R0, R2, R6   # 0x0d6a
        MOVI48           R2, 2139095040   # 0x0d6e
        MOV_P            R0, 2, R2, R0, R0   # 0x0d74
        MOV_P            R4, 1, R2, R0, R0   # 0x0d78
        LD_LOCAL         R6, 68   # 0x0d7c
        SETP_EQ_NP       P1, R0, R6, R2   # 0x0d80
        MOV_P            R4, 1, R12, R0, R0   # 0x0d84
        LD_LOCAL         R5, 76   # 0x0d88
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0d8c
        MOV_P            R0, 1, R12, R0, R0   # 0x0d90
        MOV_P            R7, 0, R2, R0, R0   # 0x0d94
        LD_LOCAL         R3, 72   # 0x0d98
        SETP_EQ_NP       P0, R0, R3, R2   # 0x0d9c
        MOV_P            R7, 0, R12, R0, R0   # 0x0da0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0da4
        MOV_P            R7, 0, R2, R0, R0   # 0x0da8
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0dac
        MOV_P            R0, 0, R2, R0, R0   # 0x0db0
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0db4
        MOV_P            R4, 0, R2, R0, R0   # 0x0db8
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0dbc
        SETP_LT_U_NP     P1, R0, R2, R3   # 0x0dc0
        C_MOV            R1, R6   # 0x0dc4
        SETP_LT_U_NP     P2, R0, R2, R1   # 0x0dc6
        MOVI48           R3, 2147483648   # 0x0dca
        AND              R1, R14, R3, R0   # 0x0dd0
        LD_LOCAL         R2, 24   # 0x0dd4
        C_AND            R2, R3   # 0x0dd8
        LD_LOCAL         R5, 28   # 0x0dda
        C_AND            R5, R3   # 0x0dde
        OR               R3, R4, R5, R0   # 0x0de0
        MOVI48           R4, 2147483647   # 0x0de4
        MOV_P            R3, 2, R4, R0, R0   # 0x0dea
        ST_LOCAL         R3, 44   # 0x0dee
        C_OR             R0, R2   # 0x0df2
        C_OR             R1, R7   # 0x0df4
        MOVI             R5, 0   # 0x0df6
        MOV_P            R1, 1, R4, R0, R0   # 0x0dfa
        MOVI48           R2, 2147483647   # 0x0dfe
        MOV_P            R0, 0, R2, R0, R0   # 0x0e04
        ST_LOCAL         R0, 48   # 0x0e08
        MOVI48           R0, 4294967295   # 0x0e0c
        ST_LOCAL         R0, 40   # 0x0e12
        MOVI48           R0, 1900671690   # 0x0e16
        ST_LOCAL         R0, 36   # 0x0e1c
        MOVI             R11, 0   # 0x0e20
        MOVI             R7, 2   # 0x0e24
L0e28:  LD_GLOBAL        R8, R7, 28   # 0x0e28
        MULI             R10, R12, 24   # 0x0e2c
        ADDI             R0, R10, 2816   # 0x0e30
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0e34
        LD_LOCAL         R2, 20   # 0x0e38
        FSUB             R4, R0, R2, R0   # 0x0e3c
        ADDI             R0, R10, 2828   # 0x0e40
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0e44
        FSUB             R0, R0, R2, R0   # 0x0e48
        LD_LOCAL         R2, 48   # 0x0e4c
        C_FMUL           R0, R2   # 0x0e50
        C_FMUL           R4, R2   # 0x0e52
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x0e54
        ST_PRED_LOCAL    1, 192   # 0x0e58
        SEL              R2, 0, R0, R4, R0   # 0x0e5c
        LD_LOCAL         R3, 36   # 0x0e60
        SETP_LT_F_NP     P1, R0, R2, R3   # 0x0e64
        SEL              R6, 1, R2, R3, R0   # 0x0e68
        ADDI             R2, R10, 2820   # 0x0e6c
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x0e70
        LD_LOCAL         R3, 16   # 0x0e74
        FSUB             R2, R2, R3, R0   # 0x0e78
        ADDI             R9, R10, 2832   # 0x0e7c
        LD_GLOBAL_IDX    R9, R8, R9, 0, 0   # 0x0e80
        FSUB             R9, R9, R3, R0   # 0x0e84
        C_FMUL           R9, R1   # 0x0e88
        C_FMUL           R2, R1   # 0x0e8a
        SETP_LT_F_NP     P1, R0, R2, R9   # 0x0e8c
        SEL              R13, 1, R9, R2, R0   # 0x0e90
        SETP_LT_F_NP     P2, R0, R13, R6   # 0x0e94
        MOV_P            R6, 2, R13, R0, R0   # 0x0e98
        ADDI             R3, R10, 2836   # 0x0e9c
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x0ea0
        ADDI             R10, R10, 2824   # 0x0ea4
        LD_GLOBAL_IDX    R8, R8, R10, 0, 0   # 0x0ea8
        LD_LOCAL         R10, 12   # 0x0eac
        FSUB             R8, R8, R10, R0   # 0x0eb0
        FSUB             R3, R3, R10, R0   # 0x0eb4
        LD_LOCAL         R10, 44   # 0x0eb8
        C_FMUL           R3, R10   # 0x0ebc
        C_FMUL           R8, R10   # 0x0ebe
        SETP_LT_F_NP     P2, R0, R8, R3   # 0x0ec0
        SEL              R10, 2, R3, R8, R0   # 0x0ec4
        SETP_LT_F_NP     P0, R0, R10, R6   # 0x0ec8
        MOV_P            R6, 0, R10, R0, R0   # 0x0ecc
        MOV_P            R9, 1, R2, R0, R0   # 0x0ed0
        LD_PRED_LOCAL    1, 192   # 0x0ed4
        MOV_P            R0, 0, R4, R0, R0   # 0x0ed8
        C_FMAX           R0, R5   # 0x0edc
        SETP_LT_F_NP     P0, R0, R0, R9   # 0x0ede
        MOV_P            R0, 0, R9, R0, R0   # 0x0ee2
        MOV_P            R3, 2, R8, R0, R0   # 0x0ee6
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x0eea
        MOV_P            R0, 0, R3, R0, R0   # 0x0eee
        SETP_LE_F_NP     P0, R0, R0, R6   # 0x0ef2
        LD_LOCAL         R0, 60   # 0x0ef6
        C_ADDI           R0, 1   # 0x0efa
        ST_LOCAL         R0, 60   # 0x0efc
        BRA_PRED         4, L11d4   # 0x0f00
        MOVI             R0, 32   # 0x0f04
        C_SUB            R0, R12   # 0x0f08
        MOVI48           R4, 321332815   # 0x0f0a
        SHL              R2, R4, R0, R0   # 0x0f10
        MOVI48           R8, 642665631   # 0x0f14
        SHR              R3, R8, R12, R0   # 0x0f1a
        C_OR             R2, R3   # 0x0f1e
        ADDI             R6, R12, -32   # 0x0f20
        SHR              R3, R4, R6, R0   # 0x0f24
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0f28
        MOV_P            R3, 0, R2, R0, R0   # 0x0f2c
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0f30
        MOV_P            R3, 0, R8, R0, R0   # 0x0f34
        LD_GLOBAL        R2, R7, 28   # 0x0f38
        SHLI             R8, R12, 3   # 0x0f3c
        ADDI48           R4, R8, 4328   # 0x0f40
        LD_GLOBAL_IDX    R9, R2, R4, 0, 0   # 0x0f46
        ANDI             R4, R3, 1   # 0x0f4a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f4e
        BRA_PRED         0, L110a   # 0x0f52
        MOVI48           R3, 1826150832   # 0x0f56
        SHL              R0, R3, R0, R0   # 0x0f5c
        MOVI48           R10, 3652301664   # 0x0f60
        SHR              R2, R10, R12, R0   # 0x0f66
        C_OR             R0, R2   # 0x0f6a
        SHR              R2, R3, R6, R0   # 0x0f6c
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x0f70
        MOV_P            R2, 0, R0, R0, R0   # 0x0f74
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x0f78
        MOV_P            R2, 0, R10, R0, R0   # 0x0f7c
        LD_GLOBAL        R0, R7, 28   # 0x0f80
        ADDI48           R3, R8, 4332   # 0x0f84
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x0f8a
        C_ANDI           R2, 1   # 0x0f8e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0f90
        BRA_PRED         4, L11cc   # 0x0f94
        C_ADD            R0, R9   # 0x0f98
L0f9a:  MULI             R2, R9, 40   # 0x0f9a
        LD_GLOBAL        R3, R7, 28   # 0x0f9e
        LD_GLOBAL_IDX    R6, R3, R2, 0, 4   # 0x0fa2
        LD_LOCAL         R8, 16   # 0x0fa6
        FSUB             R8, R8, R6, R0   # 0x0faa
        LD_GLOBAL_IDX    R6, R3, R2, 0, 0   # 0x0fae
        LD_LOCAL         R10, 20   # 0x0fb2
        FSUB             R10, R10, R6, R0   # 0x0fb6
        LD_LOCAL         R6, 24   # 0x0fba
        FMUL             R6, R6, R10, R0   # 0x0fbe
        FFMA_ACC_F0      R6, R8, R14   # 0x0fc2
        LD_GLOBAL_IDX    R13, R3, R2, 0, 8   # 0x0fc4
        LD_LOCAL         R14, 12   # 0x0fc8
        FSUB             R13, R14, R13, R0   # 0x0fcc
        LD_LOCAL         R14, 28   # 0x0fd0
        FFMA_ACC_F0      R6, R13, R14   # 0x0fd4
        C_FMUL           R10, R10   # 0x0fd6
        FFMA_F0          R8, R8, R8, R10   # 0x0fd8
        FFMA_ACC_F0      R8, R13, R13   # 0x0fdc
        LD_GLOBAL_IDX    R2, R3, R2, 0, 12   # 0x0fde
        FNEG_F0          R3, R2, R0, R0   # 0x0fe2
        FFMA_F0          R2, R2, R3, R8   # 0x0fe6
        FNEG_F0          R2, R2, R0, R0   # 0x0fea
        FFMA_F0          R8, R6, R6, R2   # 0x0fee
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x0ff2
        BRA_PRED         4, L10d6   # 0x0ff6
        MOVI48           R2, 8388608   # 0x0ffa
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x1000
        MOVI             R2, 24   # 0x1004
        SEL              R2, 0, R2, R5, R0   # 0x1008
        MOVI48           R3, 1266679808   # 0x100c
        FMUL             R3, R8, R3, R0   # 0x1012
        SEL              R3, 0, R3, R8, R0   # 0x1016
        MOVI48           R5, 8388607   # 0x101a
        AND              R10, R3, R5, R0   # 0x1020
        SHRI             R3, R3, 23   # 0x1024
        SUB              R2, R3, R2, R0   # 0x1028
        ADDI             R2, R2, -127   # 0x102c
        ANDI             R3, R2, 1   # 0x1030
        SHLI             R3, R3, 23   # 0x1034
        C_OR             R3, R10   # 0x1038
        MOVI48           R5, 1065353216   # 0x103a
        C_ADD            R3, R5   # 0x1040
        RSQRT_F32        R10, R3, R0, R0   # 0x1042
        FMUL             R13, R3, R10, R0   # 0x1046
        MOVI48           R5, 1056964608   # 0x104a
        C_FMUL           R10, R5   # 0x1050
        FNEG_F0          R7, R13, R0, R0   # 0x1052
        FFMA_F0          R7, R7, R10, R5   # 0x1056
        FFMA_ACC_F0      R13, R13, R7   # 0x105a
        FNEG_F0          R5, R13, R0, R0   # 0x105c
        FFMA_ACC_F0      R3, R5, R13   # 0x1060
        FFMA_F0          R5, R10, R7, R10   # 0x1062
        FFMA_F0          R3, R3, R5, R13   # 0x1066
        ANDI             R2, R2, 1022   # 0x106a
        SHLI             R2, R2, 22   # 0x106e
        C_ADD            R2, R3   # 0x1072
        MOVI48           R13, 2139095040   # 0x1074
        SETP_EQ_NP       P0, R0, R8, R13   # 0x107a
        MOV_P            R2, 0, R8, R0, R0   # 0x107e
        MOVI48           R10, 2147483647   # 0x1082
        AND              R3, R8, R10, R0   # 0x1088
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x108c
        MOV_P            R2, 0, R8, R0, R0   # 0x1090
        SETP_LT_NPI      P0, R0, R8, 0   # 0x1094
        SEL              R5, 0, R10, R2, R0   # 0x1098
        SETP_NE_NPI      P0, R0, R3, 0   # 0x109c
        MOV_P            R2, 0, R5, R0, R0   # 0x10a0
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x10a4
        MOV_P            R2, 0, R10, R0, R0   # 0x10a8
        FNEG_F0          R3, R6, R0, R0   # 0x10ac
        FSUB             R5, R2, R6, R0   # 0x10b0
        FSUB             R6, R3, R2, R0   # 0x10b4
        MOVI48           R3, 953267991   # 0x10b8
        SETP_LE_F_NP     P0, R0, R6, R3   # 0x10be
        MOV_P            R6, 0, R5, R0, R0   # 0x10c2
        SETP_LT_F_NP     P0, R0, R3, R6   # 0x10c6
        BRA_PRED         0, L10dc   # 0x10ca
        MOVI             R5, 0   # 0x10ce
        MOVI             R7, 2   # 0x10d2
L10d6:  LD_LOCAL         R14, 32   # 0x10d6
        C_BRA            L10fc   # 0x10da
L10dc:  LD_LOCAL         R2, 36   # 0x10dc
        SETP_LT_F_NP     P0, R0, R6, R2   # 0x10e0
        MOVI             R5, 0   # 0x10e4
        MOVI             R7, 2   # 0x10e8
        LD_LOCAL         R14, 32   # 0x10ec
        BRA_PRED         4, L10fc   # 0x10f0
        ST_LOCAL         R6, 36   # 0x10f4
        ST_LOCAL         R9, 40   # 0x10f8
L10fc:  C_ADDI           R9, 1   # 0x10fc
        SETP_LT_NP       P0, R0, R9, R0   # 0x10fe
        BRA_PRED         4, L11cc   # 0x1102
        BRA              L0f9a   # 0x1106
L110a:  LD_GLOBAL        R6, R7, 28   # 0x110a
        MULI             R8, R9, 24   # 0x110e
        ADDI             R0, R8, 2832   # 0x1112
        LD_GLOBAL_IDX    R0, R6, R0, 0, 0   # 0x1116
        ADDI             R2, R8, 2820   # 0x111a
        LD_GLOBAL_IDX    R2, R6, R2, 0, 0   # 0x111e
        C_FADD           R2, R0   # 0x1122
        ADDI             R0, R12, 1   # 0x1124
        MULI             R12, R0, 24   # 0x1128
        ADDI             R3, R12, 2832   # 0x112c
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1130
        ADDI             R5, R12, 2820   # 0x1134
        LD_GLOBAL_IDX    R5, R6, R5, 0, 0   # 0x1138
        C_FADD           R5, R3   # 0x113c
        ADDI             R3, R12, 2828   # 0x113e
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1142
        ADDI             R7, R12, 2816   # 0x1146
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x114a
        C_FADD           R7, R3   # 0x114e
        ADDI             R3, R8, 2828   # 0x1150
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1154
        ADDI             R10, R8, 2816   # 0x1158
        LD_GLOBAL_IDX    R10, R6, R10, 0, 0   # 0x115c
        C_FADD           R10, R3   # 0x1160
        LD_LOCAL         R3, 24   # 0x1162
        C_FMUL           R10, R3   # 0x1166
        C_FMUL           R7, R3   # 0x1168
        FFMA_F0          R3, R14, R5, R7   # 0x116a
        FFMA_F0          R2, R14, R2, R10   # 0x116e
        ADDI             R5, R8, 2836   # 0x1172
        LD_GLOBAL_IDX    R5, R6, R5, 0, 0   # 0x1176
        ADDI             R7, R8, 2824   # 0x117a
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x117e
        C_FADD           R7, R5   # 0x1182
        LD_LOCAL         R10, 28   # 0x1184
        FFMA_F0          R8, R10, R7, R2   # 0x1188
        ADDI             R2, R12, 2836   # 0x118c
        LD_GLOBAL_IDX    R2, R6, R2, 0, 0   # 0x1190
        ADDI             R5, R12, 2824   # 0x1194
        LD_GLOBAL_IDX    R5, R6, R5, 0, 0   # 0x1198
        C_FADD           R5, R2   # 0x119c
        FFMA_F0          R6, R10, R5, R3   # 0x119e
        MOVI             R2, 23   # 0x11a2
        SETP_LT_NP       P0, R0, R2, R11   # 0x11a6
        SETP_LT_F_NP     P1, R0, R8, R6   # 0x11aa
        SEL              R12, 1, R9, R0, R0   # 0x11ae
        BRA_PRED         0, L11c4   # 0x11b2
        SETP_LT_F_NP     P0, R0, R8, R6   # 0x11b6
        MOV_P            R9, 0, R0, R0, R0   # 0x11ba
        ST_GLOBAL_IDX    R9, R15, R11, 1, 0   # 0x11be
        C_ADDI           R11, 1   # 0x11c2
L11c4:  MOVI             R5, 0   # 0x11c4
        MOVI             R7, 2   # 0x11c8
L11cc:  SETP_NE_NPI      P0, R0, R4, 0   # 0x11cc
        BRA_PRED         0, L11e4   # 0x11d0
L11d4:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x11d4
        BRA_PRED         0, L11e8   # 0x11d8
        ADDI             R11, R11, -1   # 0x11dc
        LD_GLOBAL_IDX    R12, R15, R11, 1, 0   # 0x11e0
L11e4:  BRA              L0e28   # 0x11e4
L11e8:  LD_LOCAL         R14, 24   # 0x11e8
        SETP_LT_F_NPI    P0, R0, R14, 0   # 0x11ec
        BRA_PRED         4, L13de   # 0x11f0
        MOVI48           R0, 3212836864   # 0x11f4
        LD_LOCAL         R1, 20   # 0x11fa
        FSUB             R12, R0, R1, R0   # 0x11fe
        MOVI48           R0, 8388608   # 0x1202
        LD_LOCAL         R13, 76   # 0x1208
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x120c
        ST_PRED_LOCAL    1, 192   # 0x1210
        MOVI48           R9, 8388608   # 0x1214
        LD_LOCAL         R0, 120   # 0x121a
        SEL              R1, 0, R0, R13, R0   # 0x121e
        MOVI48           R0, 8388607   # 0x1222
        C_AND            R0, R1   # 0x1228
        MOVI48           R10, 8388607   # 0x122a
        MOVI48           R8, 1065353216   # 0x1230
        OR               R2, R0, R8, R0   # 0x1236
        RCP_F32          R0, R2, R0, R0   # 0x123a
        FNEG_F0          R5, R2, R0, R0   # 0x123e
        FFMA_F0          R3, R5, R0, R8   # 0x1242
        FFMA_ACC_F0      R0, R0, R3   # 0x1246
        FABS_F0          R3, R12, R0, R0   # 0x1248
        MOVI48           R4, 1266679808   # 0x124c
        C_FMUL           R3, R4   # 0x1252
        FFMA_F0          R6, R5, R0, R8   # 0x1254
        FFMA_F0          R7, R0, R6, R0   # 0x1258
        MOVI48           R0, 2147483647   # 0x125c
        C_AND            R0, R12   # 0x1262
        SETP_LT_U_NP     P1, R0, R0, R9   # 0x1264
        SEL              R9, 1, R3, R0, R0   # 0x1268
        AND              R3, R9, R10, R0   # 0x126c
        OR               R6, R3, R8, R0   # 0x1270
        FMUL             R3, R6, R7, R0   # 0x1274
        FFMA_F0          R8, R5, R3, R6   # 0x1278
        FFMA_ACC_F0      R3, R8, R7   # 0x127c
        ADDI             R7, R3, -1   # 0x127e
        FSUB             R8, R3, R7, R0   # 0x1282
        MOVI48           R4, 1056964608   # 0x1286
        C_FMUL           R8, R4   # 0x128c
        FFMA_F0          R10, R5, R3, R6   # 0x128e
        FFMA_F0          R2, R2, R8, R10   # 0x1292
        ANDI             R8, R3, 1   # 0x1296
        SETP_NE_NPI      P2, R0, R8, 0   # 0x129a
        SEL              R8, 2, R7, R3, R0   # 0x129e
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x12a2
        SEL              R8, 0, R8, R3, R0   # 0x12a6
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x12aa
        MOV_P            R8, 0, R7, R0, R0   # 0x12ae
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x12b2
        SEL              R2, 0, R8, R3, R0   # 0x12b6
        ADDI             R7, R3, 1   # 0x12ba
        FSUB             R3, R7, R3, R0   # 0x12be
        C_FMUL           R3, R4   # 0x12c2
        SEL              R8, 2, R7, R2, R0   # 0x12c4
        FFMA_F0          R3, R5, R3, R10   # 0x12c8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x12cc
        SEL              R8, 0, R8, R2, R0   # 0x12d0
        MOVI             R11, 0   # 0x12d4
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x12d8
        MOV_P            R8, 0, R7, R0, R0   # 0x12dc
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x12e0
        MOV_P            R2, 0, R8, R0, R0   # 0x12e4
        SHRI             R3, R1, 23   # 0x12e8
        MOVI             R1, 0   # 0x12ec
        MOVI             R4, 24   # 0x12f0
        LD_PRED_LOCAL    1, 192   # 0x12f4
        SEL              R7, 0, R4, R1, R0   # 0x12f8
        SUB              R3, R7, R3, R0   # 0x12fc
        SHRI             R7, R9, 23   # 0x1300
        SEL              R8, 1, R4, R1, R0   # 0x1304
        C_SUB            R7, R8   # 0x1308
        C_ADD            R3, R7   # 0x130a
        SHRI             R7, R2, 23   # 0x130c
        C_ADD            R3, R7   # 0x1310
        MOVI             R9, 1   # 0x1312
        SUB              R7, R9, R3, R0   # 0x1316
        SETP_LT_NP       P0, R0, R4, R7   # 0x131a
        ST_PRED_LOCAL    1, 192   # 0x131e
        MOV_P            R7, 0, R4, R0, R0   # 0x1322
        FFMA_ACC_F0      R6, R5, R2   # 0x1326
        MOVI48           R4, 8388607   # 0x1328
        C_AND            R2, R4   # 0x132e
        ADDI             R5, R7, -1   # 0x1330
        SHL              R5, R9, R5, R0   # 0x1334
        SHL              R8, R9, R7, R0   # 0x1338
        ADDI             R8, R8, -1   # 0x133c
        MOVI48           R4, 8388608   # 0x1340
        OR               R9, R2, R4, R0   # 0x1346
        C_AND            R8, R9   # 0x134a
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x134c
        ST_PRED_LOCAL    1, 196   # 0x1350
        SETP_EQ_NP       P0, R0, R8, R5   # 0x1354
        ST_PRED_LOCAL    1, 200   # 0x1358
        MOVI48           R8, 1065353216   # 0x135c
        SHR              R5, R9, R7, R0   # 0x1362
        ANDI             R7, R5, 1   # 0x1366
        SETP_NE_NPI      P0, R0, R7, 0   # 0x136a
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x136e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1372
        PAND             P0, 2, 0   # 0x1376
        POR              P0, 1, 0   # 0x1378
        LD_PRED_LOCAL    2, 196   # 0x137a
        PAND             P0, 1, 0   # 0x137e
        ADDI             R3, R3, -127   # 0x1380
        SHLI             R6, R3, 23   # 0x1384
        C_OR             R2, R6   # 0x1388
        LD_PRED_LOCAL    2, 192   # 0x138a
        POR              P0, 1, 0   # 0x138e
        C_ADD            R2, R8   # 0x1390
        ADDI_P           R5, 0, R5, 1   # 0x1392
        LD_PRED_LOCAL    1, 192   # 0x1396
        MOV_P            R5, 0, R1, R0, R0   # 0x139a
        MOVI48           R4, 4294967169   # 0x139e
        SETP_LT_NP       P0, R0, R4, R3   # 0x13a4
        MOV_P            R5, 0, R2, R0, R0   # 0x13a8
        XOR              R2, R12, R14, R0   # 0x13ac
        MOVI48           R4, 2147483648   # 0x13b0
        C_AND            R2, R4   # 0x13b6
        MOVI             R4, 127   # 0x13b8
        SETP_LT_NP       P0, R0, R4, R3   # 0x13bc
        MOVI48           R6, 2139095040   # 0x13c0
        MOV_P            R5, 0, R6, R0, R0   # 0x13c6
        SETP_EQ_NP       P0, R0, R13, R6   # 0x13ca
        MOV_P            R5, 0, R1, R0, R0   # 0x13ce
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x13d2
        MOV_P            R5, 1, R1, R0, R0   # 0x13d6
        BRA              L15ba   # 0x13da
L13de:  MOVI48           R0, 8388608   # 0x13de
        LD_LOCAL         R13, 76   # 0x13e4
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x13e8
        ST_PRED_LOCAL    1, 192   # 0x13ec
        MOVI48           R9, 8388608   # 0x13f0
        LD_LOCAL         R0, 120   # 0x13f6
        SEL              R1, 0, R0, R13, R0   # 0x13fa
        MOVI48           R0, 8388607   # 0x13fe
        C_AND            R0, R1   # 0x1404
        MOVI48           R10, 8388607   # 0x1406
        MOVI48           R8, 1065353216   # 0x140c
        OR               R2, R0, R8, R0   # 0x1412
        RCP_F32          R0, R2, R0, R0   # 0x1416
        FNEG_F0          R5, R2, R0, R0   # 0x141a
        FFMA_F0          R3, R5, R0, R8   # 0x141e
        FFMA_ACC_F0      R0, R0, R3   # 0x1422
        LD_LOCAL         R3, 20   # 0x1424
        FSUB             R12, R8, R3, R0   # 0x1428
        FABS_F0          R3, R12, R0, R0   # 0x142c
        MOVI48           R4, 1266679808   # 0x1430
        C_FMUL           R3, R4   # 0x1436
        FFMA_F0          R6, R5, R0, R8   # 0x1438
        FFMA_F0          R7, R0, R6, R0   # 0x143c
        MOVI48           R0, 2147483647   # 0x1440
        C_AND            R0, R12   # 0x1446
        SETP_LT_U_NP     P1, R0, R0, R9   # 0x1448
        SEL              R9, 1, R3, R0, R0   # 0x144c
        AND              R3, R9, R10, R0   # 0x1450
        OR               R6, R3, R8, R0   # 0x1454
        FMUL             R3, R6, R7, R0   # 0x1458
        FFMA_F0          R8, R5, R3, R6   # 0x145c
        FFMA_ACC_F0      R3, R8, R7   # 0x1460
        ADDI             R7, R3, -1   # 0x1462
        FSUB             R8, R3, R7, R0   # 0x1466
        MOVI48           R4, 1056964608   # 0x146a
        C_FMUL           R8, R4   # 0x1470
        FFMA_F0          R10, R5, R3, R6   # 0x1472
        FFMA_F0          R2, R2, R8, R10   # 0x1476
        ANDI             R8, R3, 1   # 0x147a
        SETP_NE_NPI      P2, R0, R8, 0   # 0x147e
        SEL              R8, 2, R7, R3, R0   # 0x1482
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1486
        SEL              R8, 0, R8, R3, R0   # 0x148a
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x148e
        MOV_P            R8, 0, R7, R0, R0   # 0x1492
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1496
        SEL              R2, 0, R8, R3, R0   # 0x149a
        ADDI             R7, R3, 1   # 0x149e
        FSUB             R3, R7, R3, R0   # 0x14a2
        C_FMUL           R3, R4   # 0x14a6
        SEL              R8, 2, R7, R2, R0   # 0x14a8
        FFMA_F0          R3, R5, R3, R10   # 0x14ac
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x14b0
        SEL              R8, 0, R8, R2, R0   # 0x14b4
        MOVI             R11, 0   # 0x14b8
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x14bc
        MOV_P            R8, 0, R7, R0, R0   # 0x14c0
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x14c4
        MOV_P            R2, 0, R8, R0, R0   # 0x14c8
        SHRI             R1, R1, 23   # 0x14cc
        MOVI             R4, 24   # 0x14d0
        LD_PRED_LOCAL    1, 192   # 0x14d4
        SEL              R3, 0, R4, R11, R0   # 0x14d8
        SUB              R1, R3, R1, R0   # 0x14dc
        SHRI             R3, R9, 23   # 0x14e0
        SEL              R7, 1, R4, R11, R0   # 0x14e4
        C_SUB            R3, R7   # 0x14e8
        C_ADD            R1, R3   # 0x14ea
        SHRI             R3, R2, 23   # 0x14ec
        C_ADD            R3, R1   # 0x14f0
        MOVI             R1, 1   # 0x14f2
        SUB              R7, R1, R3, R0   # 0x14f6
        SETP_LT_NP       P0, R0, R4, R7   # 0x14fa
        ST_PRED_LOCAL    1, 192   # 0x14fe
        MOV_P            R7, 0, R4, R0, R0   # 0x1502
        FFMA_ACC_F0      R6, R5, R2   # 0x1506
        MOVI48           R4, 8388607   # 0x1508
        C_AND            R2, R4   # 0x150e
        ADDI             R5, R7, -1   # 0x1510
        SHL              R5, R1, R5, R0   # 0x1514
        SHL              R8, R1, R7, R0   # 0x1518
        ADDI             R8, R8, -1   # 0x151c
        MOVI48           R4, 8388608   # 0x1520
        OR               R9, R2, R4, R0   # 0x1526
        C_AND            R8, R9   # 0x152a
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x152c
        ST_PRED_LOCAL    1, 196   # 0x1530
        SETP_EQ_NP       P0, R0, R8, R5   # 0x1534
        ST_PRED_LOCAL    1, 200   # 0x1538
        MOVI48           R8, 1065353216   # 0x153c
        SHR              R5, R9, R7, R0   # 0x1542
        ANDI             R7, R5, 1   # 0x1546
        SETP_NE_NPI      P0, R0, R7, 0   # 0x154a
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x154e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1552
        PAND             P0, 2, 0   # 0x1556
        POR              P0, 1, 0   # 0x1558
        LD_PRED_LOCAL    2, 196   # 0x155a
        PAND             P0, 1, 0   # 0x155e
        ADDI             R3, R3, -127   # 0x1560
        SHLI             R6, R3, 23   # 0x1564
        C_OR             R2, R6   # 0x1568
        LD_PRED_LOCAL    2, 192   # 0x156a
        POR              P0, 1, 0   # 0x156e
        C_ADD            R2, R8   # 0x1570
        ADDI_P           R5, 0, R5, 1   # 0x1572
        LD_PRED_LOCAL    1, 192   # 0x1576
        MOV_P            R5, 0, R11, R0, R0   # 0x157a
        MOVI48           R4, 4294967169   # 0x157e
        SETP_LT_NP       P0, R0, R4, R3   # 0x1584
        MOV_P            R5, 0, R2, R0, R0   # 0x1588
        MOVI             R2, 127   # 0x158c
        SETP_LT_NP       P0, R0, R2, R3   # 0x1590
        MOVI48           R6, 2139095040   # 0x1594
        MOV_P            R5, 0, R6, R0, R0   # 0x159a
        SETP_EQ_NP       P0, R0, R13, R6   # 0x159e
        MOV_P            R5, 0, R11, R0, R0   # 0x15a2
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x15a6
        MOV_P            R5, 1, R11, R0, R0   # 0x15aa
        XOR              R2, R12, R14, R0   # 0x15ae
        MOVI48           R3, 2147483648   # 0x15b2
        C_AND            R2, R3   # 0x15b8
L15ba:  SETP_EQ_NPI      P1, R0, R13, 0   # 0x15ba
        MOV_P            R5, 1, R6, R0, R0   # 0x15be
        SETP_EQ_NP       P1, R0, R0, R6   # 0x15c2
        MOV_P            R5, 1, R6, R0, R0   # 0x15c6
        OR               R4, R5, R2, R0   # 0x15ca
        MOVI48           R2, 2147483647   # 0x15ce
        SEL              R2, 0, R2, R4, R0   # 0x15d4
        MOV_P            R4, 1, R2, R0, R0   # 0x15d8
        OR               R2, R0, R13, R0   # 0x15dc
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x15e0
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x15e4
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x15e8
        MOVI48           R0, 2147483647   # 0x15ec
        MOV_P            R4, 2, R0, R0, R0   # 0x15f2
        MOV_P            R4, 1, R0, R0, R0   # 0x15f6
        MOV_P            R4, 0, R0, R0, R0   # 0x15fa
        MOVI48           R2, 4294967295   # 0x15fe
        LD_LOCAL         R0, 36   # 0x1604
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x1608
        BRA_PRED         4, L1616   # 0x160c
        ST_LOCAL         R4, 36   # 0x1610
        C_MOV            R2, R1   # 0x1614
L1616:  ST_LOCAL         R2, 44   # 0x1616
        LD_LOCAL         R14, 32   # 0x161a
        SETP_LT_F_NPI    P0, R0, R14, 0   # 0x161e
        BRA_PRED         4, L1854   # 0x1622
        MOVI48           R0, 3212836864   # 0x1626
        LD_LOCAL         R1, 16   # 0x162c
        FSUB             R12, R0, R1, R0   # 0x1630
        MOVI48           R0, 8388608   # 0x1634
        LD_LOCAL         R13, 72   # 0x163a
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x163e
        ST_PRED_LOCAL    1, 192   # 0x1642
        MOVI48           R9, 8388608   # 0x1646
        LD_LOCAL         R0, 116   # 0x164c
        SEL              R5, 0, R0, R13, R0   # 0x1650
        MOVI48           R0, 8388607   # 0x1654
        AND              R1, R5, R0, R0   # 0x165a
        MOVI48           R10, 8388607   # 0x165e
        OR               R2, R1, R8, R0   # 0x1664
        RCP_F32          R1, R2, R0, R0   # 0x1668
        FNEG_F0          R4, R2, R0, R0   # 0x166c
        FFMA_F0          R3, R4, R1, R8   # 0x1670
        FFMA_ACC_F0      R1, R1, R3   # 0x1674
        FABS_F0          R3, R12, R0, R0   # 0x1676
        MOVI48           R0, 1266679808   # 0x167a
        C_FMUL           R3, R0   # 0x1680
        FFMA_F0          R6, R4, R1, R8   # 0x1682
        FFMA_F0          R7, R1, R6, R1   # 0x1686
        MOVI48           R0, 2147483647   # 0x168a
        AND              R1, R12, R0, R0   # 0x1690
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x1694
        SEL              R9, 1, R3, R1, R0   # 0x1698
        AND              R3, R9, R10, R0   # 0x169c
        OR               R6, R3, R8, R0   # 0x16a0
        FMUL             R3, R6, R7, R0   # 0x16a4
        FFMA_F0          R8, R4, R3, R6   # 0x16a8
        FFMA_ACC_F0      R3, R8, R7   # 0x16ac
        ADDI             R7, R3, -1   # 0x16ae
        FSUB             R8, R3, R7, R0   # 0x16b2
        MOVI48           R0, 1056964608   # 0x16b6
        C_FMUL           R8, R0   # 0x16bc
        FFMA_F0          R10, R4, R3, R6   # 0x16be
        FFMA_F0          R2, R2, R8, R10   # 0x16c2
        ANDI             R8, R3, 1   # 0x16c6
        SETP_NE_NPI      P2, R0, R8, 0   # 0x16ca
        SEL              R8, 2, R7, R3, R0   # 0x16ce
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x16d2
        SEL              R8, 0, R8, R3, R0   # 0x16d6
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x16da
        MOV_P            R8, 0, R7, R0, R0   # 0x16de
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x16e2
        SEL              R2, 0, R8, R3, R0   # 0x16e6
        ADDI             R7, R3, 1   # 0x16ea
        FSUB             R3, R7, R3, R0   # 0x16ee
        C_FMUL           R3, R0   # 0x16f2
        SEL              R8, 2, R7, R2, R0   # 0x16f4
        FFMA_F0          R3, R4, R3, R10   # 0x16f8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x16fc
        SEL              R8, 0, R8, R2, R0   # 0x1700
        MOVI             R11, 0   # 0x1704
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1708
        MOV_P            R8, 0, R7, R0, R0   # 0x170c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1710
        MOV_P            R2, 0, R8, R0, R0   # 0x1714
        SHRI             R3, R5, 23   # 0x1718
        MOVI             R0, 24   # 0x171c
        LD_PRED_LOCAL    1, 192   # 0x1720
        SEL              R5, 0, R0, R11, R0   # 0x1724
        SUB              R3, R5, R3, R0   # 0x1728
        SHRI             R5, R9, 23   # 0x172c
        SEL              R7, 1, R0, R11, R0   # 0x1730
        C_SUB            R5, R7   # 0x1734
        C_ADD            R3, R5   # 0x1736
        SHRI             R5, R2, 23   # 0x1738
        C_ADD            R3, R5   # 0x173c
        MOVI             R8, 1   # 0x173e
        SUB              R5, R8, R3, R0   # 0x1742
        SETP_LT_NP       P0, R0, R0, R5   # 0x1746
        ST_PRED_LOCAL    1, 192   # 0x174a
        MOV_P            R5, 0, R0, R0, R0   # 0x174e
        FFMA_ACC_F0      R6, R4, R2   # 0x1752
        MOVI48           R0, 8388607   # 0x1754
        C_AND            R2, R0   # 0x175a
        ADDI             R4, R5, -1   # 0x175c
        SHL              R4, R8, R4, R0   # 0x1760
        SHL              R7, R8, R5, R0   # 0x1764
        ADDI             R7, R7, -1   # 0x1768
        MOVI48           R0, 8388608   # 0x176c
        OR               R8, R2, R0, R0   # 0x1772
        C_AND            R7, R8   # 0x1776
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1778
        ST_PRED_LOCAL    1, 196   # 0x177c
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1780
        ST_PRED_LOCAL    1, 200   # 0x1784
        MOVI             R7, 0   # 0x1788
        SHR              R4, R8, R5, R0   # 0x178c
        MOVI48           R8, 1065353216   # 0x1790
        ANDI             R5, R4, 1   # 0x1796
        SETP_NE_NPI      P0, R0, R5, 0   # 0x179a
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x179e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x17a2
        PAND             P0, 2, 0   # 0x17a6
        POR              P0, 1, 0   # 0x17a8
        LD_PRED_LOCAL    2, 196   # 0x17aa
        PAND             P0, 1, 0   # 0x17ae
        ADDI             R3, R3, -127   # 0x17b0
        SHLI             R5, R3, 23   # 0x17b4
        C_OR             R2, R5   # 0x17b8
        LD_PRED_LOCAL    2, 192   # 0x17ba
        POR              P0, 1, 0   # 0x17be
        C_ADD            R2, R8   # 0x17c0
        ADDI_P           R4, 0, R4, 1   # 0x17c2
        LD_PRED_LOCAL    1, 192   # 0x17c6
        MOV_P            R4, 0, R7, R0, R0   # 0x17ca
        MOVI48           R0, 4294967169   # 0x17ce
        SETP_LT_NP       P0, R0, R0, R3   # 0x17d4
        MOV_P            R4, 0, R2, R0, R0   # 0x17d8
        MOVI             R0, 127   # 0x17dc
        SETP_LT_NP       P0, R0, R0, R3   # 0x17e0
        MOVI48           R3, 2139095040   # 0x17e4
        MOV_P            R4, 0, R3, R0, R0   # 0x17ea
        SETP_EQ_NP       P0, R0, R13, R3   # 0x17ee
        MOV_P            R4, 0, R7, R0, R0   # 0x17f2
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x17f6
        MOV_P            R4, 1, R7, R0, R0   # 0x17fa
        XOR              R0, R12, R14, R0   # 0x17fe
        MOVI48           R2, 2147483648   # 0x1802
        C_AND            R0, R2   # 0x1808
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x180a
        MOV_P            R4, 1, R3, R0, R0   # 0x180e
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1812
        MOV_P            R4, 1, R3, R0, R0   # 0x1816
        C_OR             R4, R0   # 0x181a
        MOVI48           R0, 2147483647   # 0x181c
        SEL              R0, 0, R0, R4, R0   # 0x1822
        MOV_P            R4, 1, R0, R0, R0   # 0x1826
        OR               R0, R1, R13, R0   # 0x182a
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x182e
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1832
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x1836
        MOVI48           R0, 2147483647   # 0x183a
        MOV_P            R4, 2, R0, R0, R0   # 0x1840
        MOV_P            R4, 1, R0, R0, R0   # 0x1844
        MOV_P            R4, 0, R0, R0, R0   # 0x1848
        MOVI             R0, 2   # 0x184c
        BRA              L1a74   # 0x1850
L1854:  MOVI48           R0, 8388608   # 0x1854
        LD_LOCAL         R13, 72   # 0x185a
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x185e
        ST_PRED_LOCAL    1, 192   # 0x1862
        MOVI48           R9, 8388608   # 0x1866
        LD_LOCAL         R0, 116   # 0x186c
        SEL              R5, 0, R0, R13, R0   # 0x1870
        MOVI48           R0, 8388607   # 0x1874
        C_AND            R0, R5   # 0x187a
        MOVI48           R10, 8388607   # 0x187c
        OR               R2, R0, R8, R0   # 0x1882
        RCP_F32          R0, R2, R0, R0   # 0x1886
        FNEG_F0          R4, R2, R0, R0   # 0x188a
        FFMA_F0          R1, R4, R0, R8   # 0x188e
        FFMA_ACC_F0      R0, R0, R1   # 0x1892
        LD_LOCAL         R1, 16   # 0x1894
        FSUB             R12, R8, R1, R0   # 0x1898
        FABS_F0          R3, R12, R0, R0   # 0x189c
        MOVI48           R1, 1266679808   # 0x18a0
        C_FMUL           R3, R1   # 0x18a6
        FFMA_F0          R6, R4, R0, R8   # 0x18a8
        FFMA_F0          R7, R0, R6, R0   # 0x18ac
        MOVI48           R0, 2147483647   # 0x18b0
        C_AND            R0, R12   # 0x18b6
        SETP_LT_U_NP     P1, R0, R0, R9   # 0x18b8
        SEL              R9, 1, R3, R0, R0   # 0x18bc
        AND              R3, R9, R10, R0   # 0x18c0
        OR               R6, R3, R8, R0   # 0x18c4
        FMUL             R3, R6, R7, R0   # 0x18c8
        FFMA_F0          R8, R4, R3, R6   # 0x18cc
        FFMA_ACC_F0      R3, R8, R7   # 0x18d0
        ADDI             R7, R3, -1   # 0x18d2
        FSUB             R8, R3, R7, R0   # 0x18d6
        MOVI48           R1, 1056964608   # 0x18da
        C_FMUL           R8, R1   # 0x18e0
        FFMA_F0          R10, R4, R3, R6   # 0x18e2
        FFMA_F0          R2, R2, R8, R10   # 0x18e6
        ANDI             R8, R3, 1   # 0x18ea
        SETP_NE_NPI      P2, R0, R8, 0   # 0x18ee
        SEL              R8, 2, R7, R3, R0   # 0x18f2
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x18f6
        SEL              R8, 0, R8, R3, R0   # 0x18fa
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x18fe
        MOV_P            R8, 0, R7, R0, R0   # 0x1902
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1906
        SEL              R2, 0, R8, R3, R0   # 0x190a
        ADDI             R7, R3, 1   # 0x190e
        FSUB             R3, R7, R3, R0   # 0x1912
        C_FMUL           R3, R1   # 0x1916
        SEL              R8, 2, R7, R2, R0   # 0x1918
        FFMA_F0          R3, R4, R3, R10   # 0x191c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1920
        SEL              R8, 0, R8, R2, R0   # 0x1924
        MOVI             R11, 0   # 0x1928
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x192c
        MOV_P            R8, 0, R7, R0, R0   # 0x1930
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1934
        MOV_P            R2, 0, R8, R0, R0   # 0x1938
        SHRI             R3, R5, 23   # 0x193c
        MOVI             R1, 24   # 0x1940
        LD_PRED_LOCAL    1, 192   # 0x1944
        SEL              R5, 0, R1, R11, R0   # 0x1948
        SUB              R3, R5, R3, R0   # 0x194c
        SHRI             R5, R9, 23   # 0x1950
        SEL              R7, 1, R1, R11, R0   # 0x1954
        C_SUB            R5, R7   # 0x1958
        C_ADD            R3, R5   # 0x195a
        SHRI             R5, R2, 23   # 0x195c
        C_ADD            R3, R5   # 0x1960
        MOVI             R8, 1   # 0x1962
        SUB              R5, R8, R3, R0   # 0x1966
        SETP_LT_NP       P0, R0, R1, R5   # 0x196a
        ST_PRED_LOCAL    1, 192   # 0x196e
        MOV_P            R5, 0, R1, R0, R0   # 0x1972
        FFMA_ACC_F0      R6, R4, R2   # 0x1976
        MOVI48           R1, 8388607   # 0x1978
        C_AND            R2, R1   # 0x197e
        ADDI             R4, R5, -1   # 0x1980
        SHL              R4, R8, R4, R0   # 0x1984
        SHL              R7, R8, R5, R0   # 0x1988
        ADDI             R7, R7, -1   # 0x198c
        MOVI48           R1, 8388608   # 0x1990
        OR               R8, R2, R1, R0   # 0x1996
        C_AND            R7, R8   # 0x199a
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x199c
        ST_PRED_LOCAL    1, 196   # 0x19a0
        SETP_EQ_NP       P0, R0, R7, R4   # 0x19a4
        ST_PRED_LOCAL    1, 200   # 0x19a8
        MOVI             R7, 0   # 0x19ac
        SHR              R4, R8, R5, R0   # 0x19b0
        MOVI48           R8, 1065353216   # 0x19b4
        ANDI             R5, R4, 1   # 0x19ba
        SETP_NE_NPI      P0, R0, R5, 0   # 0x19be
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x19c2
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x19c6
        PAND             P0, 2, 0   # 0x19ca
        POR              P0, 1, 0   # 0x19cc
        LD_PRED_LOCAL    2, 196   # 0x19ce
        PAND             P0, 1, 0   # 0x19d2
        ADDI             R3, R3, -127   # 0x19d4
        SHLI             R5, R3, 23   # 0x19d8
        C_OR             R2, R5   # 0x19dc
        LD_PRED_LOCAL    2, 192   # 0x19de
        POR              P0, 1, 0   # 0x19e2
        C_ADD            R2, R8   # 0x19e4
        ADDI_P           R4, 0, R4, 1   # 0x19e6
        LD_PRED_LOCAL    1, 192   # 0x19ea
        MOV_P            R4, 0, R7, R0, R0   # 0x19ee
        MOVI48           R1, 4294967169   # 0x19f2
        SETP_LT_NP       P0, R0, R1, R3   # 0x19f8
        MOV_P            R4, 0, R2, R0, R0   # 0x19fc
        MOVI             R1, 127   # 0x1a00
        SETP_LT_NP       P0, R0, R1, R3   # 0x1a04
        MOVI48           R3, 2139095040   # 0x1a08
        MOV_P            R4, 0, R3, R0, R0   # 0x1a0e
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1a12
        MOV_P            R4, 0, R7, R0, R0   # 0x1a16
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1a1a
        MOV_P            R4, 1, R7, R0, R0   # 0x1a1e
        XOR              R1, R12, R14, R0   # 0x1a22
        MOVI48           R2, 2147483648   # 0x1a26
        C_AND            R1, R2   # 0x1a2c
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1a2e
        MOV_P            R4, 1, R3, R0, R0   # 0x1a32
        SETP_EQ_NP       P1, R0, R0, R3   # 0x1a36
        MOV_P            R4, 1, R3, R0, R0   # 0x1a3a
        C_OR             R4, R1   # 0x1a3e
        MOVI48           R1, 2147483647   # 0x1a40
        SEL              R1, 0, R1, R4, R0   # 0x1a46
        MOV_P            R4, 1, R1, R0, R0   # 0x1a4a
        OR               R1, R0, R13, R0   # 0x1a4e
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x1a52
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1a56
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1a5a
        MOVI48           R0, 2147483647   # 0x1a5e
        MOV_P            R4, 2, R0, R0, R0   # 0x1a64
        MOV_P            R4, 1, R0, R0, R0   # 0x1a68
        MOV_P            R4, 0, R0, R0, R0   # 0x1a6c
        MOVI             R0, 3   # 0x1a70
L1a74:  LD_LOCAL         R1, 36   # 0x1a74
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1a78
        BRA_PRED         4, L1a88   # 0x1a7c
        ST_LOCAL         R4, 36   # 0x1a80
        ST_LOCAL         R0, 44   # 0x1a84
L1a88:  LD_LOCAL         R14, 28   # 0x1a88
        SETP_LT_F_NPI    P0, R0, R14, 0   # 0x1a8c
        BRA_PRED         4, L1cc2   # 0x1a90
        MOVI48           R0, 3212836864   # 0x1a94
        LD_LOCAL         R1, 12   # 0x1a9a
        FSUB             R12, R0, R1, R0   # 0x1a9e
        MOVI48           R0, 8388608   # 0x1aa2
        LD_LOCAL         R13, 68   # 0x1aa8
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x1aac
        ST_PRED_LOCAL    1, 192   # 0x1ab0
        MOVI48           R9, 8388608   # 0x1ab4
        LD_LOCAL         R0, 112   # 0x1aba
        SEL              R5, 0, R0, R13, R0   # 0x1abe
        MOVI48           R0, 8388607   # 0x1ac2
        AND              R1, R5, R0, R0   # 0x1ac8
        MOVI48           R10, 8388607   # 0x1acc
        OR               R2, R1, R8, R0   # 0x1ad2
        RCP_F32          R1, R2, R0, R0   # 0x1ad6
        FNEG_F0          R4, R2, R0, R0   # 0x1ada
        FFMA_F0          R3, R4, R1, R8   # 0x1ade
        FFMA_ACC_F0      R1, R1, R3   # 0x1ae2
        FABS_F0          R3, R12, R0, R0   # 0x1ae4
        MOVI48           R0, 1266679808   # 0x1ae8
        C_FMUL           R3, R0   # 0x1aee
        FFMA_F0          R6, R4, R1, R8   # 0x1af0
        FFMA_F0          R7, R1, R6, R1   # 0x1af4
        MOVI48           R0, 2147483647   # 0x1af8
        AND              R1, R12, R0, R0   # 0x1afe
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x1b02
        SEL              R9, 1, R3, R1, R0   # 0x1b06
        AND              R3, R9, R10, R0   # 0x1b0a
        OR               R6, R3, R8, R0   # 0x1b0e
        FMUL             R3, R6, R7, R0   # 0x1b12
        FFMA_F0          R8, R4, R3, R6   # 0x1b16
        FFMA_ACC_F0      R3, R8, R7   # 0x1b1a
        ADDI             R7, R3, -1   # 0x1b1c
        FSUB             R8, R3, R7, R0   # 0x1b20
        MOVI48           R0, 1056964608   # 0x1b24
        C_FMUL           R8, R0   # 0x1b2a
        FFMA_F0          R10, R4, R3, R6   # 0x1b2c
        FFMA_F0          R2, R2, R8, R10   # 0x1b30
        ANDI             R8, R3, 1   # 0x1b34
        SETP_NE_NPI      P2, R0, R8, 0   # 0x1b38
        SEL              R8, 2, R7, R3, R0   # 0x1b3c
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1b40
        SEL              R8, 0, R8, R3, R0   # 0x1b44
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1b48
        MOV_P            R8, 0, R7, R0, R0   # 0x1b4c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1b50
        SEL              R2, 0, R8, R3, R0   # 0x1b54
        ADDI             R7, R3, 1   # 0x1b58
        FSUB             R3, R7, R3, R0   # 0x1b5c
        C_FMUL           R3, R0   # 0x1b60
        SEL              R8, 2, R7, R2, R0   # 0x1b62
        FFMA_F0          R3, R4, R3, R10   # 0x1b66
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1b6a
        SEL              R8, 0, R8, R2, R0   # 0x1b6e
        MOVI             R11, 0   # 0x1b72
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1b76
        MOV_P            R8, 0, R7, R0, R0   # 0x1b7a
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1b7e
        MOV_P            R2, 0, R8, R0, R0   # 0x1b82
        SHRI             R3, R5, 23   # 0x1b86
        MOVI             R0, 24   # 0x1b8a
        LD_PRED_LOCAL    1, 192   # 0x1b8e
        SEL              R5, 0, R0, R11, R0   # 0x1b92
        SUB              R3, R5, R3, R0   # 0x1b96
        SHRI             R5, R9, 23   # 0x1b9a
        SEL              R7, 1, R0, R11, R0   # 0x1b9e
        C_SUB            R5, R7   # 0x1ba2
        C_ADD            R3, R5   # 0x1ba4
        SHRI             R5, R2, 23   # 0x1ba6
        C_ADD            R3, R5   # 0x1baa
        MOVI             R8, 1   # 0x1bac
        SUB              R5, R8, R3, R0   # 0x1bb0
        SETP_LT_NP       P0, R0, R0, R5   # 0x1bb4
        ST_PRED_LOCAL    1, 192   # 0x1bb8
        MOV_P            R5, 0, R0, R0, R0   # 0x1bbc
        FFMA_ACC_F0      R6, R4, R2   # 0x1bc0
        MOVI48           R0, 8388607   # 0x1bc2
        C_AND            R2, R0   # 0x1bc8
        ADDI             R4, R5, -1   # 0x1bca
        SHL              R4, R8, R4, R0   # 0x1bce
        SHL              R7, R8, R5, R0   # 0x1bd2
        ADDI             R7, R7, -1   # 0x1bd6
        MOVI48           R0, 8388608   # 0x1bda
        OR               R8, R2, R0, R0   # 0x1be0
        C_AND            R7, R8   # 0x1be4
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1be6
        ST_PRED_LOCAL    1, 196   # 0x1bea
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1bee
        ST_PRED_LOCAL    1, 200   # 0x1bf2
        MOVI             R7, 0   # 0x1bf6
        SHR              R4, R8, R5, R0   # 0x1bfa
        MOVI48           R0, 1065353216   # 0x1bfe
        ANDI             R5, R4, 1   # 0x1c04
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1c08
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x1c0c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1c10
        PAND             P0, 2, 0   # 0x1c14
        POR              P0, 1, 0   # 0x1c16
        LD_PRED_LOCAL    2, 196   # 0x1c18
        PAND             P0, 1, 0   # 0x1c1c
        ADDI             R3, R3, -127   # 0x1c1e
        SHLI             R5, R3, 23   # 0x1c22
        C_OR             R2, R5   # 0x1c26
        LD_PRED_LOCAL    2, 192   # 0x1c28
        POR              P0, 1, 0   # 0x1c2c
        C_ADD            R2, R0   # 0x1c2e
        ADDI_P           R4, 0, R4, 1   # 0x1c30
        LD_PRED_LOCAL    1, 192   # 0x1c34
        MOV_P            R4, 0, R7, R0, R0   # 0x1c38
        MOVI48           R0, 4294967169   # 0x1c3c
        SETP_LT_NP       P0, R0, R0, R3   # 0x1c42
        MOV_P            R4, 0, R2, R0, R0   # 0x1c46
        MOVI             R0, 127   # 0x1c4a
        SETP_LT_NP       P0, R0, R0, R3   # 0x1c4e
        MOVI48           R3, 2139095040   # 0x1c52
        MOV_P            R4, 0, R3, R0, R0   # 0x1c58
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1c5c
        MOV_P            R4, 0, R7, R0, R0   # 0x1c60
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1c64
        MOV_P            R4, 1, R7, R0, R0   # 0x1c68
        XOR              R0, R12, R14, R0   # 0x1c6c
        MOVI48           R2, 2147483648   # 0x1c70
        C_AND            R0, R2   # 0x1c76
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1c78
        MOV_P            R4, 1, R3, R0, R0   # 0x1c7c
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1c80
        MOV_P            R4, 1, R3, R0, R0   # 0x1c84
        C_OR             R0, R4   # 0x1c88
        MOVI48           R2, 2147483647   # 0x1c8a
        SEL              R2, 0, R2, R0, R0   # 0x1c90
        MOV_P            R0, 1, R2, R0, R0   # 0x1c94
        OR               R2, R1, R13, R0   # 0x1c98
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1c9c
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1ca0
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1ca4
        MOVI48           R1, 2147483647   # 0x1ca8
        MOV_P            R0, 2, R1, R0, R0   # 0x1cae
        MOV_P            R0, 1, R1, R0, R0   # 0x1cb2
        MOV_P            R0, 0, R1, R0, R0   # 0x1cb6
        MOVI             R1, 4   # 0x1cba
        BRA              L1eec   # 0x1cbe
L1cc2:  MOVI48           R0, 1082130432   # 0x1cc2
        LD_LOCAL         R1, 12   # 0x1cc8
        FSUB             R12, R0, R1, R0   # 0x1ccc
        MOVI48           R0, 8388608   # 0x1cd0
        LD_LOCAL         R13, 68   # 0x1cd6
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x1cda
        ST_PRED_LOCAL    1, 192   # 0x1cde
        MOVI48           R9, 8388608   # 0x1ce2
        LD_LOCAL         R0, 112   # 0x1ce8
        SEL              R5, 0, R0, R13, R0   # 0x1cec
        MOVI48           R0, 8388607   # 0x1cf0
        AND              R1, R5, R0, R0   # 0x1cf6
        MOVI48           R10, 8388607   # 0x1cfa
        OR               R2, R1, R8, R0   # 0x1d00
        RCP_F32          R1, R2, R0, R0   # 0x1d04
        FNEG_F0          R4, R2, R0, R0   # 0x1d08
        FFMA_F0          R3, R4, R1, R8   # 0x1d0c
        FFMA_ACC_F0      R1, R1, R3   # 0x1d10
        FABS_F0          R3, R12, R0, R0   # 0x1d12
        MOVI48           R0, 1266679808   # 0x1d16
        C_FMUL           R3, R0   # 0x1d1c
        FFMA_F0          R6, R4, R1, R8   # 0x1d1e
        FFMA_F0          R7, R1, R6, R1   # 0x1d22
        MOVI48           R0, 2147483647   # 0x1d26
        AND              R1, R12, R0, R0   # 0x1d2c
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x1d30
        SEL              R9, 1, R3, R1, R0   # 0x1d34
        AND              R3, R9, R10, R0   # 0x1d38
        OR               R6, R3, R8, R0   # 0x1d3c
        FMUL             R3, R6, R7, R0   # 0x1d40
        FFMA_F0          R8, R4, R3, R6   # 0x1d44
        FFMA_ACC_F0      R3, R8, R7   # 0x1d48
        ADDI             R7, R3, -1   # 0x1d4a
        FSUB             R8, R3, R7, R0   # 0x1d4e
        MOVI48           R0, 1056964608   # 0x1d52
        C_FMUL           R8, R0   # 0x1d58
        FFMA_F0          R10, R4, R3, R6   # 0x1d5a
        FFMA_F0          R2, R2, R8, R10   # 0x1d5e
        ANDI             R8, R3, 1   # 0x1d62
        SETP_NE_NPI      P2, R0, R8, 0   # 0x1d66
        SEL              R8, 2, R7, R3, R0   # 0x1d6a
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1d6e
        SEL              R8, 0, R8, R3, R0   # 0x1d72
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1d76
        MOV_P            R8, 0, R7, R0, R0   # 0x1d7a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1d7e
        SEL              R2, 0, R8, R3, R0   # 0x1d82
        ADDI             R7, R3, 1   # 0x1d86
        FSUB             R3, R7, R3, R0   # 0x1d8a
        C_FMUL           R3, R0   # 0x1d8e
        SEL              R8, 2, R7, R2, R0   # 0x1d90
        FFMA_F0          R3, R4, R3, R10   # 0x1d94
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1d98
        SEL              R8, 0, R8, R2, R0   # 0x1d9c
        MOVI             R11, 0   # 0x1da0
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x1da4
        MOV_P            R8, 0, R7, R0, R0   # 0x1da8
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1dac
        MOV_P            R2, 0, R8, R0, R0   # 0x1db0
        SHRI             R3, R5, 23   # 0x1db4
        MOVI             R0, 24   # 0x1db8
        LD_PRED_LOCAL    1, 192   # 0x1dbc
        SEL              R5, 0, R0, R11, R0   # 0x1dc0
        SUB              R3, R5, R3, R0   # 0x1dc4
        SHRI             R5, R9, 23   # 0x1dc8
        SEL              R7, 1, R0, R11, R0   # 0x1dcc
        C_SUB            R5, R7   # 0x1dd0
        C_ADD            R3, R5   # 0x1dd2
        SHRI             R5, R2, 23   # 0x1dd4
        C_ADD            R3, R5   # 0x1dd8
        MOVI             R8, 1   # 0x1dda
        SUB              R5, R8, R3, R0   # 0x1dde
        SETP_LT_NP       P0, R0, R0, R5   # 0x1de2
        ST_PRED_LOCAL    1, 192   # 0x1de6
        MOV_P            R5, 0, R0, R0, R0   # 0x1dea
        FFMA_ACC_F0      R6, R4, R2   # 0x1dee
        MOVI48           R0, 8388607   # 0x1df0
        C_AND            R2, R0   # 0x1df6
        ADDI             R4, R5, -1   # 0x1df8
        SHL              R4, R8, R4, R0   # 0x1dfc
        SHL              R7, R8, R5, R0   # 0x1e00
        ADDI             R7, R7, -1   # 0x1e04
        MOVI48           R0, 8388608   # 0x1e08
        OR               R8, R2, R0, R0   # 0x1e0e
        C_AND            R7, R8   # 0x1e12
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1e14
        ST_PRED_LOCAL    1, 196   # 0x1e18
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1e1c
        ST_PRED_LOCAL    1, 200   # 0x1e20
        MOVI             R7, 0   # 0x1e24
        SHR              R4, R8, R5, R0   # 0x1e28
        MOVI48           R0, 1065353216   # 0x1e2c
        ANDI             R5, R4, 1   # 0x1e32
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1e36
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x1e3a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1e3e
        PAND             P0, 2, 0   # 0x1e42
        POR              P0, 1, 0   # 0x1e44
        LD_PRED_LOCAL    2, 196   # 0x1e46
        PAND             P0, 1, 0   # 0x1e4a
        ADDI             R3, R3, -127   # 0x1e4c
        SHLI             R5, R3, 23   # 0x1e50
        C_OR             R2, R5   # 0x1e54
        LD_PRED_LOCAL    2, 192   # 0x1e56
        POR              P0, 1, 0   # 0x1e5a
        C_ADD            R2, R0   # 0x1e5c
        ADDI_P           R4, 0, R4, 1   # 0x1e5e
        LD_PRED_LOCAL    1, 192   # 0x1e62
        MOV_P            R4, 0, R7, R0, R0   # 0x1e66
        MOVI48           R0, 4294967169   # 0x1e6a
        SETP_LT_NP       P0, R0, R0, R3   # 0x1e70
        MOV_P            R4, 0, R2, R0, R0   # 0x1e74
        MOVI             R0, 127   # 0x1e78
        SETP_LT_NP       P0, R0, R0, R3   # 0x1e7c
        MOVI48           R3, 2139095040   # 0x1e80
        MOV_P            R4, 0, R3, R0, R0   # 0x1e86
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1e8a
        MOV_P            R4, 0, R7, R0, R0   # 0x1e8e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e92
        MOV_P            R4, 1, R7, R0, R0   # 0x1e96
        XOR              R0, R12, R14, R0   # 0x1e9a
        MOVI48           R2, 2147483648   # 0x1e9e
        C_AND            R0, R2   # 0x1ea4
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1ea6
        MOV_P            R4, 1, R3, R0, R0   # 0x1eaa
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1eae
        MOV_P            R4, 1, R3, R0, R0   # 0x1eb2
        C_OR             R0, R4   # 0x1eb6
        MOVI48           R2, 2147483647   # 0x1eb8
        SEL              R2, 0, R2, R0, R0   # 0x1ebe
        MOV_P            R0, 1, R2, R0, R0   # 0x1ec2
        OR               R2, R1, R13, R0   # 0x1ec6
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1eca
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1ece
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1ed2
        MOVI48           R1, 2147483647   # 0x1ed6
        MOV_P            R0, 2, R1, R0, R0   # 0x1edc
        MOV_P            R0, 1, R1, R0, R0   # 0x1ee0
        MOV_P            R0, 0, R1, R0, R0   # 0x1ee4
        MOVI             R1, 5   # 0x1ee8
L1eec:  LD_LOCAL         R2, 36   # 0x1eec
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1ef0
        C_MOV            R9, R14   # 0x1ef4
        LD_LOCAL         R5, 44   # 0x1ef6
        BRA_PRED         4, L1f04   # 0x1efa
        ST_LOCAL         R0, 36   # 0x1efe
        C_MOV            R5, R1   # 0x1f02
L1f04:  MOVI             R0, 2   # 0x1f04
        SETP_LT_NP       P0, R0, R0, R5   # 0x1f08
        LD_LOCAL         R14, 92   # 0x1f0c
        LD_LOCAL         R3, 52   # 0x1f10
        LD_LOCAL         R4, 56   # 0x1f14
        LD_LOCAL         R10, 96   # 0x1f18
        LD_LOCAL         R11, 80   # 0x1f1c
        LD_LOCAL         R13, 84   # 0x1f20
        LD_LOCAL         R6, 64   # 0x1f24
        BRA_PRED         0, L1f4c   # 0x1f28
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1f2c
        BRA_PRED         0, L1f80   # 0x1f30
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x1f34
        BRA_PRED         0, L1fb6   # 0x1f38
        SETP_EQ_NPI      P0, R0, R5, 2   # 0x1f3c
        BRA_PRED         4, L1ff8   # 0x1f40
        MOVI48           R3, 1065353216   # 0x1f44
        C_BRA            L1f9e   # 0x1f4a
L1f4c:  SETP_EQ_NPI      P0, R0, R5, 3   # 0x1f4c
        BRA_PRED         0, L1f98   # 0x1f50
        SETP_EQ_NPI      P0, R0, R5, 4   # 0x1f54
        BRA_PRED         0, L1fd8   # 0x1f58
        SETP_EQ_NPI      P0, R0, R5, 5   # 0x1f5c
        BRA_PRED         4, L1ff8   # 0x1f60
        MOVI48           R4, 3212836864   # 0x1f64
        MOVI             R11, 0   # 0x1f6a
        MOVI             R13, 0   # 0x1f6e
        MOVI             R6, 0   # 0x1f72
        MOVI             R10, 0   # 0x1f76
        MOVI             R3, 0   # 0x1f7a
        C_BRA            L1ff8   # 0x1f7e
L1f80:  MOVI             R3, 0   # 0x1f80
        MOVI48           R10, 1065353216   # 0x1f84
        MOVI48           R13, 1048576000   # 0x1f8a
        MOVI48           R11, 1061158912   # 0x1f90
        C_BRA            L1fcc   # 0x1f96
L1f98:  MOVI48           R3, 3212836864   # 0x1f98
L1f9e:  MOVI             R10, 0   # 0x1f9e
        MOVI48           R11, 1061158912   # 0x1fa2
        MOVI48           R13, 1061158912   # 0x1fa8
        MOVI48           R6, 1061158912   # 0x1fae
        C_BRA            L1fd2   # 0x1fb4
L1fb6:  MOVI             R3, 0   # 0x1fb6
        MOVI48           R10, 3212836864   # 0x1fba
        MOVI48           R13, 1061158912   # 0x1fc0
        MOVI48           R11, 1048576000   # 0x1fc6
L1fcc:  MOVI48           R6, 1048576000   # 0x1fcc
L1fd2:  MOVI             R4, 0   # 0x1fd2
        C_BRA            L1ff8   # 0x1fd6
L1fd8:  MOVI48           R4, 1065353216   # 0x1fd8
        MOVI             R10, 0   # 0x1fde
        MOVI48           R11, 1061158912   # 0x1fe2
        MOVI48           R13, 1061158912   # 0x1fe8
        MOVI48           R6, 1061158912   # 0x1fee
        MOVI             R3, 0   # 0x1ff4
L1ff8:  LD_LOCAL         R0, 12   # 0x1ff8
        LD_LOCAL         R2, 36   # 0x1ffc
        FFMA_F0          R12, R9, R2, R0   # 0x2000
        LD_LOCAL         R0, 16   # 0x2004
        LD_LOCAL         R1, 32   # 0x2008
        FFMA_F0          R8, R1, R2, R0   # 0x200c
        LD_LOCAL         R0, 20   # 0x2010
        LD_LOCAL         R1, 24   # 0x2014
        FFMA_F0          R2, R1, R2, R0   # 0x2018
        MOVI48           R0, 4294967295   # 0x201c
        SETP_LT_NP       P0, R0, R0, R5   # 0x2022
        ST_LOCAL         R2, 44   # 0x2026
        ST_LOCAL         R8, 48   # 0x202a
        ST_LOCAL         R12, 68   # 0x202e
        BRA_PRED         4, L204e   # 0x2032
        MOVI             R0, 0   # 0x2036
        ST_LOCAL         R0, 40   # 0x203a
        MOVI             R2, 0   # 0x203e
        MOVI             R12, 0   # 0x2042
        MOVI             R8, 0   # 0x2046
        BRA              L231c   # 0x204a
L204e:  MOVI             R0, 2   # 0x204e
        LD_GLOBAL        R1, R0, 28   # 0x2052
        LD_LOCAL         R0, 40   # 0x2056
        ST_LOCAL         R0, 40   # 0x205a
        MULI             R5, R0, 40   # 0x205e
        LD_GLOBAL_IDX    R0, R1, R5, 0, 8   # 0x2062
        FSUB             R4, R12, R0, R0   # 0x2066
        ST_LOCAL         R4, 56   # 0x206a
        LD_GLOBAL_IDX    R0, R1, R5, 0, 4   # 0x206e
        FSUB             R3, R8, R0, R0   # 0x2072
        ST_LOCAL         R3, 52   # 0x2076
        LD_GLOBAL_IDX    R0, R1, R5, 0, 0   # 0x207a
        FSUB             R0, R2, R0, R0   # 0x207e
        ST_LOCAL         R0, 36   # 0x2082
        FMUL             R0, R0, R0, R0   # 0x2086
        FFMA_ACC_F0      R0, R3, R3   # 0x208a
        FFMA_F0          R6, R4, R4, R0   # 0x208c
        MOVI48           R10, 1266679808   # 0x2090
        FMUL             R0, R6, R10, R0   # 0x2096
        MOVI48           R2, 8388608   # 0x209a
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x20a0
        MOVI48           R12, 8388608   # 0x20a4
        SEL              R0, 0, R0, R6, R0   # 0x20aa
        MOVI             R2, 24   # 0x20ae
        SEL              R2, 0, R2, R7, R0   # 0x20b2
        SHRI             R3, R0, 23   # 0x20b6
        SUB              R2, R3, R2, R0   # 0x20ba
        MOVI48           R11, 8388607   # 0x20be
        C_AND            R0, R11   # 0x20c4
        ADDI             R2, R2, -127   # 0x20c6
        ANDI             R3, R2, 1   # 0x20ca
        SHLI             R3, R3, 23   # 0x20ce
        C_OR             R0, R3   # 0x20d2
        MOVI48           R3, 1065353216   # 0x20d4
        C_ADD            R0, R3   # 0x20da
        RSQRT_F32        R3, R0, R0, R0   # 0x20dc
        FMUL             R7, R0, R3, R0   # 0x20e0
        MOVI48           R13, 1056964608   # 0x20e4
        C_FMUL           R3, R13   # 0x20ea
        MOVI48           R4, 1065353216   # 0x20ec
        FNEG_F0          R8, R7, R0, R0   # 0x20f2
        FFMA_F0          R8, R8, R3, R13   # 0x20f6
        FFMA_ACC_F0      R7, R7, R8   # 0x20fa
        FNEG_F0          R9, R7, R0, R0   # 0x20fc
        FFMA_ACC_F0      R0, R9, R7   # 0x2100
        FFMA_ACC_F0      R3, R3, R8   # 0x2102
        FFMA_F0          R0, R0, R3, R7   # 0x2104
        ANDI             R2, R2, 1022   # 0x2108
        SHLI             R2, R2, 22   # 0x210c
        C_ADD            R0, R2   # 0x2110
        MOVI48           R14, 2139095040   # 0x2112
        SETP_EQ_NP       P0, R0, R6, R14   # 0x2118
        MOV_P            R0, 0, R6, R0, R0   # 0x211c
        MOVI48           R7, 2147483647   # 0x2120
        AND              R2, R6, R7, R0   # 0x2126
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x212a
        MOV_P            R0, 0, R6, R0, R0   # 0x212e
        SETP_LT_NPI      P0, R0, R6, 0   # 0x2132
        SEL              R3, 0, R7, R0, R0   # 0x2136
        SETP_NE_NPI      P0, R0, R2, 0   # 0x213a
        MOV_P            R0, 0, R3, R0, R0   # 0x213e
        SETP_LT_U_NP     P0, R0, R14, R2   # 0x2142
        MOV_P            R0, 0, R7, R0, R0   # 0x2146
        C_AND            R7, R0   # 0x214a
        FMUL             R2, R7, R10, R0   # 0x214c
        SETP_LT_U_NP     P0, R0, R7, R12   # 0x2150
        SEL              R9, 0, R2, R7, R0   # 0x2154
        AND              R2, R9, R11, R0   # 0x2158
        C_OR             R2, R4   # 0x215c
        RCP_F32          R3, R2, R0, R0   # 0x215e
        FNEG_F0          R6, R2, R0, R0   # 0x2162
        FFMA_F0          R8, R6, R3, R4   # 0x2166
        FFMA_ACC_F0      R3, R3, R8   # 0x216a
        FFMA_F0          R8, R6, R3, R4   # 0x216c
        FFMA_ACC_F0      R3, R3, R8   # 0x2170
        FFMA_F0          R8, R6, R3, R4   # 0x2172
        FFMA_ACC_F0      R3, R8, R3   # 0x2176
        ADDI             R8, R3, -1   # 0x2178
        FSUB             R10, R3, R8, R0   # 0x217c
        C_FMUL           R10, R13   # 0x2180
        FFMA_F0          R11, R6, R3, R4   # 0x2182
        FFMA_F0          R2, R2, R10, R11   # 0x2186
        ANDI             R10, R3, 1   # 0x218a
        SETP_NE_NPI      P1, R0, R10, 0   # 0x218e
        SEL              R10, 1, R8, R3, R0   # 0x2192
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2196
        SEL              R10, 2, R10, R3, R0   # 0x219a
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x219e
        MOV_P            R10, 2, R8, R0, R0   # 0x21a2
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x21a6
        SEL              R2, 2, R10, R3, R0   # 0x21aa
        ADDI             R8, R3, 1   # 0x21ae
        FSUB             R3, R8, R3, R0   # 0x21b2
        C_FMUL           R3, R13   # 0x21b6
        SEL              R10, 1, R8, R2, R0   # 0x21b8
        FFMA_F0          R3, R6, R3, R11   # 0x21bc
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x21c0
        SEL              R10, 1, R10, R2, R0   # 0x21c4
        MOVI             R12, 0   # 0x21c8
        SETP_LT_F_NP     P1, R0, R12, R3   # 0x21cc
        MOV_P            R10, 1, R8, R0, R0   # 0x21d0
        MOVI             R3, 0   # 0x21d4
        SETP_LT_F_NP     P1, R0, R3, R11   # 0x21d8
        MOV_P            R2, 1, R10, R0, R0   # 0x21dc
        SHRI             R3, R9, 23   # 0x21e0
        MOVI             R8, 0   # 0x21e4
        MOVI             R9, 24   # 0x21e8
        SEL              R8, 0, R9, R8, R0   # 0x21ec
        SUB              R3, R8, R3, R0   # 0x21f0
        SHRI             R8, R2, 23   # 0x21f4
        C_ADD            R8, R3   # 0x21f8
        MOVI48           R3, 4294967170   # 0x21fa
        C_SUB            R3, R8   # 0x2200
        SETP_LT_NP       P0, R0, R9, R3   # 0x2202
        ST_PRED_LOCAL    1, 192   # 0x2206
        MOVI             R9, 24   # 0x220a
        MOV_P            R3, 0, R9, R0, R0   # 0x220e
        FFMA_F0          R9, R6, R2, R4   # 0x2212
        MOVI48           R6, 8388607   # 0x2216
        C_AND            R2, R6   # 0x221c
        ADDI             R6, R3, -1   # 0x221e
        MOVI             R11, 1   # 0x2222
        SHL              R10, R11, R6, R0   # 0x2226
        C_SHL            R11, R3   # 0x222a
        MOVI48           R6, 8388608   # 0x222c
        OR               R12, R2, R6, R0   # 0x2232
        SHR              R6, R12, R3, R0   # 0x2236
        ADDI             R3, R11, -1   # 0x223a
        C_AND            R3, R12   # 0x223e
        SETP_LT_U_NP     P0, R0, R10, R3   # 0x2240
        ST_PRED_LOCAL    1, 196   # 0x2244
        SETP_EQ_NP       P0, R0, R3, R10   # 0x2248
        ST_PRED_LOCAL    1, 200   # 0x224c
        SHLI             R3, R8, 23   # 0x2250
        C_OR             R2, R3   # 0x2254
        ANDI             R3, R6, 1   # 0x2256
        SETP_NE_NPI      P0, R0, R3, 0   # 0x225a
        MOVI             R3, 0   # 0x225e
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x2262
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x2266
        LD_LOCAL         R9, 28   # 0x226a
        PAND             P0, 2, 0   # 0x226e
        POR              P0, 1, 0   # 0x2270
        LD_PRED_LOCAL    2, 196   # 0x2272
        PAND             P0, 1, 0   # 0x2276
        C_ADD            R2, R4   # 0x2278
        LD_LOCAL         R4, 56   # 0x227a
        LD_PRED_LOCAL    2, 192   # 0x227e
        POR              P0, 1, 0   # 0x2282
        ADDI_P           R6, 0, R6, 1   # 0x2284
        MOVI             R3, 0   # 0x2288
        LD_PRED_LOCAL    1, 192   # 0x228c
        MOV_P            R6, 0, R3, R0, R0   # 0x2290
        MOVI48           R3, 4294967169   # 0x2294
        SETP_LT_NP       P0, R0, R3, R8   # 0x229a
        LD_LOCAL         R3, 52   # 0x229e
        MOV_P            R6, 0, R2, R0, R0   # 0x22a2
        MOVI             R2, 127   # 0x22a6
        SETP_LT_NP       P0, R0, R2, R8   # 0x22aa
        MOV_P            R6, 0, R14, R0, R0   # 0x22ae
        SETP_EQ_NP       P0, R0, R7, R14   # 0x22b2
        MOVI             R2, 0   # 0x22b6
        MOV_P            R6, 0, R2, R0, R0   # 0x22ba
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x22be
        MOV_P            R6, 0, R14, R0, R0   # 0x22c2
        SETP_LT_U_NP     P0, R0, R14, R7   # 0x22c6
        LD_LOCAL         R14, 92   # 0x22ca
        MOVI             R8, 0   # 0x22ce
        MOVI48           R2, 2147483648   # 0x22d2
        C_AND            R0, R2   # 0x22d8
        OR               R10, R6, R0, R0   # 0x22da
        MOVI48           R0, 2147483647   # 0x22de
        MOV_P            R10, 0, R0, R0, R0   # 0x22e4
        LD_LOCAL         R0, 40   # 0x22e8
        C_SHLI           R0, 2   # 0x22ec
        ADDI             R7, R0, 2560   # 0x22ee
        LD_GLOBAL_IDX    R12, R1, R5, 0, 36   # 0x22f2
        LD_GLOBAL_IDX    R2, R1, R5, 0, 32   # 0x22f6
        LD_GLOBAL_IDX    R0, R1, R5, 0, 28   # 0x22fa
        LD_GLOBAL_IDX    R6, R1, R5, 0, 24   # 0x22fe
        LD_GLOBAL_IDX    R13, R1, R5, 0, 20   # 0x2302
        LD_GLOBAL_IDX    R11, R1, R5, 0, 16   # 0x2306
        LD_GLOBAL_IDX    R1, R1, R7, 0, 0   # 0x230a
        ST_LOCAL         R1, 40   # 0x230e
        C_FMUL           R4, R10   # 0x2312
        C_FMUL           R3, R10   # 0x2314
        LD_LOCAL         R1, 36   # 0x2316
        C_FMUL           R10, R1   # 0x231a
L231c:  LD_LOCAL         R1, 132   # 0x231c
        C_FMUL           R2, R1   # 0x2320
        LD_LOCAL         R1, 136   # 0x2322
        FMUL             R7, R1, R0, R0   # 0x2326
        LD_LOCAL         R1, 128   # 0x232a
        C_FMUL           R12, R1   # 0x232e
        MOVI             R5, 0   # 0x2330
        SETP_LT_F_NP     P0, R0, R8, R0   # 0x2334
        ST_LOCAL         R3, 52   # 0x2338
        ST_LOCAL         R4, 56   # 0x233c
        ST_LOCAL         R10, 96   # 0x2340
        C_MOV            R1, R12   # 0x2344
        ST_LOCAL         R2, 36   # 0x2346
        BRA_PRED         4, L2374   # 0x234a
        MOVI48           R10, 8388608   # 0x234e
        LD_LOCAL         R2, 100   # 0x2354
        LD_LOCAL         R3, 104   # 0x2358
        LD_LOCAL         R4, 108   # 0x235c
        MOVI48           R12, 8388607   # 0x2360
        MOVI48           R8, 1065353216   # 0x2366
        MOVI             R9, 2   # 0x236c
        BRA              L37d8   # 0x2370
L2374:  ST_LOCAL         R1, 116   # 0x2374
        LD_LOCAL         R0, 24   # 0x2378
        FMUL             R0, R0, R10, R0   # 0x237c
        LD_LOCAL         R1, 32   # 0x2380
        FFMA_ACC_F0      R0, R3, R1   # 0x2384
        FFMA_F0          R1, R4, R9, R0   # 0x2386
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x238a
        FNEG_F0          R0, R4, R0, R0   # 0x238e
        MOV_P            R0, 0, R4, R0, R0   # 0x2392
        ST_LOCAL         R0, 112   # 0x2396
        FNEG_F0          R0, R3, R0, R0   # 0x239a
        MOV_P            R0, 0, R3, R0, R0   # 0x239e
        ST_LOCAL         R0, 76   # 0x23a2
        FNEG_F0          R0, R10, R0, R0   # 0x23a6
        MOV_P            R0, 0, R10, R0, R0   # 0x23aa
        ST_LOCAL         R0, 72   # 0x23ae
        LD_LOCAL         R0, 88   # 0x23b2
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x23b6
        MOVI48           R8, 1065353216   # 0x23ba
        BRA_PRED         0, L2614   # 0x23c0
        SETP_LT_F_NP     P0, R0, R6, R13   # 0x23c4
        SEL              R4, 0, R13, R6, R0   # 0x23c8
        SETP_LT_F_NP     P0, R0, R6, R11   # 0x23cc
        SEL              R0, 0, R11, R4, R0   # 0x23d0
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x23d4
        MOV_P            R4, 0, R0, R0, R0   # 0x23d8
        SHLI             R0, R14, 13   # 0x23dc
        C_XOR            R0, R14   # 0x23e0
        SHRI             R2, R0, 17   # 0x23e2
        C_XOR            R0, R2   # 0x23e6
        SHLI             R2, R0, 5   # 0x23e8
        XOR              R14, R2, R0, R0   # 0x23ec
        SHRI             R0, R14, 8   # 0x23f0
        CVT_F32_U32      R9, R0, R0, R0   # 0x23f4
        MOVI48           R0, 864026624   # 0x23f8
        C_FMUL           R9, R0   # 0x23fe
        MOVI             R12, 2   # 0x2400
        SETP_LE_F_NP     P0, R0, R4, R9   # 0x2404
        ST_LOCAL         R14, 92   # 0x2408
        BRA_PRED         0, L2600   # 0x240c
        FABS_F0          R2, R4, R0, R0   # 0x2410
        MOVI48           R0, 1266679808   # 0x2414
        C_FMUL           R2, R0   # 0x241a
        MOVI48           R0, 2147483647   # 0x241c
        C_AND            R0, R4   # 0x2422
        MOVI48           R5, 8388608   # 0x2424
        SETP_LT_U_NP     P0, R0, R0, R5   # 0x242a
        ST_LOCAL         R11, 80   # 0x242e
        SEL              R11, 0, R2, R0, R0   # 0x2432
        MOVI48           R2, 8388607   # 0x2436
        C_AND            R2, R11   # 0x243c
        C_OR             R2, R8   # 0x243e
        RCP_F32          R3, R2, R0, R0   # 0x2440
        ST_LOCAL         R6, 64   # 0x2444
        FNEG_F0          R6, R2, R0, R0   # 0x2448
        FFMA_ACC_F0      R8, R6, R3   # 0x244c
        FFMA_ACC_F0      R3, R3, R8   # 0x244e
        MOVI48           R8, 1065353216   # 0x2450
        FFMA_ACC_F0      R8, R6, R3   # 0x2456
        FFMA_ACC_F0      R3, R3, R8   # 0x2458
        MOVI48           R8, 1065353216   # 0x245a
        FFMA_ACC_F0      R8, R6, R3   # 0x2460
        FFMA_ACC_F0      R3, R8, R3   # 0x2462
        ADDI             R8, R3, -1   # 0x2464
        FSUB             R10, R3, R8, R0   # 0x2468
        MOVI48           R14, 1056964608   # 0x246c
        C_FMUL           R10, R14   # 0x2472
        MOVI48           R12, 1065353216   # 0x2474
        FFMA_ACC_F0      R12, R6, R3   # 0x247a
        FFMA_F0          R2, R2, R10, R12   # 0x247c
        ANDI             R10, R3, 1   # 0x2480
        SETP_NE_NPI      P1, R0, R10, 0   # 0x2484
        SEL              R10, 1, R8, R3, R0   # 0x2488
        ST_LOCAL         R13, 84   # 0x248c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2490
        SEL              R10, 2, R10, R3, R0   # 0x2494
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2498
        MOV_P            R10, 2, R8, R0, R0   # 0x249c
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x24a0
        SEL              R2, 2, R10, R3, R0   # 0x24a4
        ADDI             R8, R3, 1   # 0x24a8
        FSUB             R3, R8, R3, R0   # 0x24ac
        C_FMUL           R3, R14   # 0x24b0
        SEL              R10, 1, R8, R2, R0   # 0x24b2
        FFMA_F0          R3, R6, R3, R12   # 0x24b6
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x24ba
        SEL              R10, 1, R10, R2, R0   # 0x24be
        MOVI             R13, 0   # 0x24c2
        SETP_LT_F_NP     P1, R0, R13, R3   # 0x24c6
        MOV_P            R10, 1, R8, R0, R0   # 0x24ca
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x24ce
        MOV_P            R2, 1, R10, R0, R0   # 0x24d2
        SHRI             R3, R11, 23   # 0x24d6
        MOVI             R8, 0   # 0x24da
        MOVI             R11, 24   # 0x24de
        SEL              R8, 0, R11, R8, R0   # 0x24e2
        SUB              R3, R8, R3, R0   # 0x24e6
        SHRI             R8, R2, 23   # 0x24ea
        C_ADD            R8, R3   # 0x24ee
        MOVI48           R3, 4294967170   # 0x24f0
        C_SUB            R3, R8   # 0x24f6
        SETP_LT_NP       P0, R0, R11, R3   # 0x24f8
        ST_PRED_LOCAL    1, 192   # 0x24fc
        MOV_P            R3, 0, R11, R0, R0   # 0x2500
        LD_LOCAL         R11, 80   # 0x2504
        MOVI48           R10, 1065353216   # 0x2508
        FFMA_ACC_F0      R10, R6, R2   # 0x250e
        MOVI48           R6, 8388607   # 0x2510
        C_AND            R2, R6   # 0x2516
        ADDI             R6, R3, -1   # 0x2518
        C_MOV            R14, R7   # 0x251c
        MOVI             R7, 1   # 0x251e
        SHL              R12, R7, R6, R0   # 0x2522
        SHL              R13, R7, R3, R0   # 0x2526
        C_MOV            R7, R14   # 0x252a
        OR               R14, R2, R5, R0   # 0x252c
        SHR              R6, R14, R3, R0   # 0x2530
        ADDI             R3, R13, -1   # 0x2534
        C_AND            R3, R14   # 0x2538
        LD_LOCAL         R14, 92   # 0x253a
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x253e
        ST_PRED_LOCAL    1, 196   # 0x2542
        LD_LOCAL         R13, 84   # 0x2546
        SETP_EQ_NP       P0, R0, R3, R12   # 0x254a
        ST_PRED_LOCAL    1, 200   # 0x254e
        SHLI             R3, R8, 23   # 0x2552
        C_OR             R2, R3   # 0x2556
        ANDI             R3, R6, 1   # 0x2558
        SETP_NE_NPI      P0, R0, R3, 0   # 0x255c
        MOVI             R5, 0   # 0x2560
        MOVI             R3, 0   # 0x2564
        SETP_LT_F_NP     P1, R0, R3, R10   # 0x2568
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x256c
        LD_LOCAL         R10, 96   # 0x2570
        PAND             P0, 2, 0   # 0x2574
        POR              P0, 1, 0   # 0x2576
        LD_PRED_LOCAL    2, 196   # 0x2578
        PAND             P0, 1, 0   # 0x257c
        MOVI48           R3, 1065353216   # 0x257e
        C_ADD            R2, R3   # 0x2584
        LD_PRED_LOCAL    2, 192   # 0x2586
        POR              P0, 1, 0   # 0x258a
        ADDI_P           R6, 0, R6, 1   # 0x258c
        MOVI             R3, 0   # 0x2590
        LD_PRED_LOCAL    1, 192   # 0x2594
        MOV_P            R6, 0, R3, R0, R0   # 0x2598
        MOVI48           R3, 4294967169   # 0x259c
        SETP_LT_NP       P0, R0, R3, R8   # 0x25a2
        MOV_P            R6, 0, R2, R0, R0   # 0x25a6
        MOVI             R2, 127   # 0x25aa
        SETP_LT_NP       P0, R0, R2, R8   # 0x25ae
        MOVI48           R8, 1065353216   # 0x25b2
        MOVI48           R3, 2139095040   # 0x25b8
        MOV_P            R6, 0, R3, R0, R0   # 0x25be
        SETP_EQ_NP       P0, R0, R0, R3   # 0x25c2
        MOVI             R12, 0   # 0x25c6
        MOVI             R2, 0   # 0x25ca
        MOV_P            R6, 0, R2, R0, R0   # 0x25ce
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x25d2
        MOV_P            R6, 0, R3, R0, R0   # 0x25d6
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x25da
        LD_LOCAL         R3, 52   # 0x25de
        MOVI48           R0, 2147483648   # 0x25e2
        C_AND            R0, R4   # 0x25e8
        C_OR             R0, R6   # 0x25ea
        LD_LOCAL         R6, 64   # 0x25ec
        MOVI48           R2, 2147483647   # 0x25f0
        MOV_P            R0, 0, R2, R0, R0   # 0x25f6
        C_FMUL           R11, R0   # 0x25fa
        C_FMUL           R13, R0   # 0x25fc
        C_FMUL           R6, R0   # 0x25fe
L2600:  SETP_LE_F_NP     P0, R0, R4, R9   # 0x2600
        LD_LOCAL         R4, 56   # 0x2604
        LD_LOCAL         R9, 28   # 0x2608
        LD_LOCAL         R2, 36   # 0x260c
        BRA_PRED         0, L2dc4   # 0x2610
L2614:  LD_LOCAL         R0, 128   # 0x2614
        ST_LOCAL         R6, 64   # 0x2618
        C_FMUL           R0, R6   # 0x261c
        ST_LOCAL         R0, 128   # 0x261e
        LD_LOCAL         R0, 132   # 0x2622
        C_FMUL           R0, R13   # 0x2626
        ST_LOCAL         R0, 132   # 0x2628
        LD_LOCAL         R0, 136   # 0x262c
        C_FMUL           R0, R11   # 0x2630
        ST_LOCAL         R0, 136   # 0x2632
        LD_LOCAL         R12, 40   # 0x2636
        SETP_EQ_NPI      P0, R0, R12, 1   # 0x263a
        MOVI48           R6, 3212836864   # 0x263e
        BRA_PRED         0, L2d44   # 0x2644
        SETP_NE_NPI      P0, R0, R12, 0   # 0x2648
        MOVI48           R12, 8388607   # 0x264c
        ST_LOCAL         R7, 120   # 0x2652
        BRA_PRED         0, L2de6   # 0x2656
        ST_LOCAL         R13, 84   # 0x265a
        ST_LOCAL         R11, 80   # 0x265e
        MOVI48           R4, 864026624   # 0x2662
        MOVI             R5, 24   # 0x2668
L266c:  SHLI             R0, R14, 13   # 0x266c
        C_XOR            R0, R14   # 0x2670
        SHRI             R1, R0, 17   # 0x2672
        C_XOR            R0, R1   # 0x2676
        SHLI             R1, R0, 5   # 0x2678
        C_XOR            R0, R1   # 0x267c
        SHLI             R1, R0, 13   # 0x267e
        C_XOR            R1, R0   # 0x2682
        SHRI             R2, R1, 17   # 0x2684
        C_XOR            R1, R2   # 0x2688
        SHLI             R2, R1, 5   # 0x268a
        XOR              R14, R2, R1, R0   # 0x268e
        C_SHRI           R0, 8   # 0x2692
        SHRI             R1, R14, 8   # 0x2694
        CVT_F32_U32      R1, R1, R0, R0   # 0x2698
        CVT_F32_U32      R2, R0, R0, R0   # 0x269c
        C_FMUL           R1, R4   # 0x26a0
        C_FMUL           R2, R4   # 0x26a2
        C_FADD           R1, R1   # 0x26a4
        C_FADD           R2, R2   # 0x26a6
        C_FADD           R1, R6   # 0x26a8
        C_FADD           R2, R6   # 0x26aa
        FMUL             R0, R1, R1, R0   # 0x26ac
        FFMA_ACC_F0      R0, R2, R2   # 0x26b0
        SETP_LE_F_NP     P0, R0, R8, R0   # 0x26b2
        BRA_PRED         0, L266c   # 0x26b6
        ST_LOCAL         R14, 92   # 0x26ba
        FSUB             R11, R8, R0, R0   # 0x26be
        MOVI48           R13, 1266679808   # 0x26c2
        FMUL             R3, R11, R13, R0   # 0x26c8
        MOVI48           R4, 8388608   # 0x26cc
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x26d2
        SEL              R3, 0, R3, R11, R0   # 0x26d6
        MOVI             R4, 0   # 0x26da
        SEL              R4, 0, R5, R4, R0   # 0x26de
        MOVI             R14, 24   # 0x26e2
        SHRI             R5, R3, 23   # 0x26e6
        SUB              R4, R5, R4, R0   # 0x26ea
        C_AND            R3, R12   # 0x26ee
        ADDI             R6, R4, -127   # 0x26f0
        ANDI             R4, R6, 1   # 0x26f4
        SHLI             R4, R4, 23   # 0x26f8
        C_OR             R3, R4   # 0x26fc
        C_ADD            R3, R8   # 0x26fe
        RSQRT_F32        R4, R3, R0, R0   # 0x2700
        FMUL             R5, R3, R4, R0   # 0x2704
        MOVI48           R7, 1056964608   # 0x2708
        C_FMUL           R4, R7   # 0x270e
        FNEG_F0          R8, R5, R0, R0   # 0x2710
        FFMA_F0          R8, R8, R4, R7   # 0x2714
        FFMA_ACC_F0      R5, R5, R8   # 0x2718
        FNEG_F0          R9, R5, R0, R0   # 0x271a
        FFMA_ACC_F0      R3, R9, R5   # 0x271e
        FFMA_ACC_F0      R4, R4, R8   # 0x2720
        FFMA_F0          R8, R3, R4, R5   # 0x2722
        FABS_F0          R3, R10, R0, R0   # 0x2726
        MOVI48           R4, 1036831949   # 0x272a
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x2730
        MOVI48           R3, 1065353216   # 0x2734
        MOVI             R7, 0   # 0x273a
        SEL              R4, 0, R7, R3, R0   # 0x273e
        SEL              R5, 0, R3, R7, R0   # 0x2742
        LD_LOCAL         R10, 72   # 0x2746
        FMUL             R3, R5, R10, R0   # 0x274a
        LD_LOCAL         R0, 76   # 0x274e
        FMUL             R9, R4, R0, R0   # 0x2752
        FSUB             R3, R9, R3, R0   # 0x2756
        LD_LOCAL         R12, 112   # 0x275a
        C_FMUL           R4, R12   # 0x275e
        FMUL             R9, R10, R7, R0   # 0x2760
        FSUB             R4, R9, R4, R0   # 0x2764
        C_FMUL           R5, R12   # 0x2768
        FMUL             R9, R0, R7, R0   # 0x276a
        FSUB             R0, R5, R9, R0   # 0x276e
        ST_LOCAL         R0, 12   # 0x2772
        FMUL             R9, R0, R0, R0   # 0x2776
        FFMA_ACC_F0      R9, R4, R4   # 0x277a
        FFMA_ACC_F0      R9, R3, R3   # 0x277c
        FMUL             R10, R9, R13, R0   # 0x277e
        MOVI48           R0, 8388608   # 0x2782
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x2788
        SEL              R10, 0, R10, R9, R0   # 0x278c
        MOVI             R0, 0   # 0x2790
        SEL              R12, 0, R14, R0, R0   # 0x2794
        SHRI             R13, R10, 23   # 0x2798
        SUB              R12, R13, R12, R0   # 0x279c
        MOVI48           R5, 8388607   # 0x27a0
        AND              R13, R10, R5, R0   # 0x27a6
        ADDI             R10, R12, -127   # 0x27aa
        ANDI             R12, R10, 1   # 0x27ae
        SHLI             R12, R12, 23   # 0x27b2
        C_OR             R12, R13   # 0x27b6
        MOVI48           R5, 1065353216   # 0x27b8
        C_ADD            R12, R5   # 0x27be
        RSQRT_F32        R13, R12, R0, R0   # 0x27c0
        FMUL             R14, R12, R13, R0   # 0x27c4
        MOVI48           R0, 1056964608   # 0x27c8
        C_FMUL           R13, R0   # 0x27ce
        FNEG_F0          R5, R14, R0, R0   # 0x27d0
        FFMA_F0          R5, R5, R13, R0   # 0x27d4
        FFMA_ACC_F0      R14, R14, R5   # 0x27d8
        FNEG_F0          R7, R14, R0, R0   # 0x27da
        FFMA_F0          R7, R7, R14, R12   # 0x27de
        FFMA_F0          R5, R13, R5, R13   # 0x27e2
        FFMA_F0          R5, R7, R5, R14   # 0x27e6
        ANDI             R6, R6, 1022   # 0x27ea
        SHLI             R6, R6, 22   # 0x27ee
        C_ADD            R8, R6   # 0x27f2
        MOVI48           R12, 2139095040   # 0x27f4
        SETP_EQ_NP       P0, R0, R11, R12   # 0x27fa
        MOV_P            R8, 0, R11, R0, R0   # 0x27fe
        MOVI48           R6, 2147483647   # 0x2802
        AND              R13, R11, R6, R0   # 0x2808
        ST_LOCAL         R13, 24   # 0x280c
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x2810
        MOV_P            R8, 0, R11, R0, R0   # 0x2814
        SETP_LT_NPI      P0, R0, R11, 0   # 0x2818
        SEL              R0, 0, R6, R8, R0   # 0x281c
        SETP_NE_NPI      P0, R0, R13, 0   # 0x2820
        MOV_P            R8, 0, R0, R0, R0   # 0x2824
        ANDI             R0, R10, 1022   # 0x2828
        SHLI             R0, R0, 22   # 0x282c
        C_ADD            R0, R5   # 0x2830
        SETP_EQ_NP       P0, R0, R9, R12   # 0x2832
        MOV_P            R0, 0, R9, R0, R0   # 0x2836
        AND              R5, R9, R6, R0   # 0x283a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x283e
        MOV_P            R0, 0, R9, R0, R0   # 0x2842
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2846
        SEL              R7, 0, R6, R0, R0   # 0x284a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x284e
        MOV_P            R0, 0, R7, R0, R0   # 0x2852
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x2856
        MOV_P            R0, 0, R6, R0, R0   # 0x285a
        AND              R9, R0, R6, R0   # 0x285e
        MOVI48           R5, 1266679808   # 0x2862
        FMUL             R5, R9, R5, R0   # 0x2868
        MOVI48           R6, 8388608   # 0x286c
        SETP_LT_U_NP     P0, R0, R9, R6   # 0x2872
        SEL              R12, 0, R5, R9, R0   # 0x2876
        MOVI48           R5, 8388607   # 0x287a
        C_AND            R5, R12   # 0x2880
        MOVI48           R6, 1065353216   # 0x2882
        C_OR             R5, R6   # 0x2888
        RCP_F32          R7, R5, R0, R0   # 0x288a
        FNEG_F0          R10, R5, R0, R0   # 0x288e
        FFMA_F0          R13, R10, R7, R6   # 0x2892
        FFMA_ACC_F0      R7, R7, R13   # 0x2896
        FFMA_F0          R13, R10, R7, R6   # 0x2898
        FFMA_ACC_F0      R7, R7, R13   # 0x289c
        FFMA_F0          R13, R10, R7, R6   # 0x289e
        FFMA_ACC_F0      R7, R13, R7   # 0x28a2
        ADDI             R13, R7, -1   # 0x28a4
        FSUB             R14, R7, R13, R0   # 0x28a8
        MOVI48           R6, 1056964608   # 0x28ac
        C_FMUL           R14, R6   # 0x28b2
        MOVI48           R6, 1065353216   # 0x28b4
        FFMA_F0          R11, R10, R7, R6   # 0x28ba
        FFMA_F0          R5, R5, R14, R11   # 0x28be
        ANDI             R14, R7, 1   # 0x28c2
        SETP_NE_NPI      P1, R0, R14, 0   # 0x28c6
        SEL              R14, 1, R13, R7, R0   # 0x28ca
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x28ce
        SEL              R6, 2, R14, R7, R0   # 0x28d2
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x28d6
        MOV_P            R6, 2, R13, R0, R0   # 0x28da
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x28de
        SEL              R5, 2, R6, R7, R0   # 0x28e2
        ADDI             R6, R7, 1   # 0x28e6
        FSUB             R7, R6, R7, R0   # 0x28ea
        SEL              R13, 1, R6, R5, R0   # 0x28ee
        MOVI48           R14, 1056964608   # 0x28f2
        C_FMUL           R7, R14   # 0x28f8
        FFMA_F0          R7, R10, R7, R11   # 0x28fa
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x28fe
        SEL              R13, 1, R13, R5, R0   # 0x2902
        MOVI             R14, 0   # 0x2906
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x290a
        MOV_P            R13, 1, R6, R0, R0   # 0x290e
        MOVI             R6, 0   # 0x2912
        SETP_LT_F_NP     P1, R0, R6, R11   # 0x2916
        MOV_P            R5, 1, R13, R0, R0   # 0x291a
        SHRI             R6, R12, 23   # 0x291e
        MOVI             R11, 24   # 0x2922
        MOVI             R7, 0   # 0x2926
        SEL              R7, 0, R11, R7, R0   # 0x292a
        SUB              R6, R7, R6, R0   # 0x292e
        SHRI             R7, R5, 23   # 0x2932
        ADD              R12, R7, R6, R0   # 0x2936
        MOVI48           R6, 4294967170   # 0x293a
        C_SUB            R6, R12   # 0x2940
        SETP_LT_NP       P0, R0, R11, R6   # 0x2942
        ST_PRED_LOCAL    1, 192   # 0x2946
        MOV_P            R6, 0, R11, R0, R0   # 0x294a
        MOVI             R13, 1   # 0x294e
        SHL              R7, R13, R6, R0   # 0x2952
        ADDI             R7, R7, -1   # 0x2956
        MOVI48           R11, 1065353216   # 0x295a
        FFMA_ACC_F0      R11, R10, R5   # 0x2960
        MOVI48           R10, 8388607   # 0x2962
        C_AND            R5, R10   # 0x2968
        MOVI48           R10, 8388608   # 0x296a
        C_OR             R10, R5   # 0x2970
        C_AND            R7, R10   # 0x2972
        C_SHR            R10, R6   # 0x2974
        ADDI             R6, R6, -1   # 0x2976
        SHL              R6, R13, R6, R0   # 0x297a
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x297e
        ST_PRED_LOCAL    1, 196   # 0x2982
        SETP_EQ_NP       P2, R0, R7, R6   # 0x2986
        SHLI             R6, R12, 23   # 0x298a
        C_OR             R5, R6   # 0x298e
        ANDI             R6, R10, 1   # 0x2990
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2994
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x2998
        PAND             P0, 1, 0   # 0x299c
        MOVI             R6, 0   # 0x299e
        SETP_LT_F_NP     P1, R0, R6, R11   # 0x29a2
        POR              P0, 1, 0   # 0x29a6
        PAND             P0, 2, 0   # 0x29a8
        LD_PRED_LOCAL    2, 192   # 0x29aa
        POR              P0, 1, 0   # 0x29ae
        ADDI_P           R10, 0, R10, 1   # 0x29b0
        MOVI             R7, 0   # 0x29b4
        LD_PRED_LOCAL    1, 192   # 0x29b8
        MOV_P            R10, 0, R7, R0, R0   # 0x29bc
        MOVI48           R6, 1065353216   # 0x29c0
        C_ADD            R5, R6   # 0x29c6
        MOVI48           R6, 4294967169   # 0x29c8
        SETP_LT_NP       P0, R0, R6, R12   # 0x29ce
        MOV_P            R10, 0, R5, R0, R0   # 0x29d2
        MOVI             R5, 127   # 0x29d6
        SETP_LT_NP       P0, R0, R5, R12   # 0x29da
        MOVI48           R12, 8388607   # 0x29de
        MOVI48           R6, 2139095040   # 0x29e4
        MOV_P            R10, 0, R6, R0, R0   # 0x29ea
        SETP_EQ_NP       P0, R0, R9, R6   # 0x29ee
        MOV_P            R10, 0, R7, R0, R0   # 0x29f2
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x29f6
        MOV_P            R10, 0, R6, R0, R0   # 0x29fa
        MOVI48           R5, 2147483648   # 0x29fe
        C_AND            R0, R5   # 0x2a04
        C_OR             R0, R10   # 0x2a06
        SETP_LT_U_NP     P0, R0, R6, R9   # 0x2a08
        MOVI48           R13, 2147483647   # 0x2a0c
        MOV_P            R0, 0, R13, R0, R0   # 0x2a12
        C_FMUL           R3, R0   # 0x2a16
        C_FMUL           R4, R0   # 0x2a18
        LD_LOCAL         R5, 12   # 0x2a1a
        C_FMUL           R0, R5   # 0x2a1e
        LD_LOCAL         R11, 76   # 0x2a20
        FMUL             R5, R11, R0, R0   # 0x2a24
        LD_LOCAL         R7, 72   # 0x2a28
        FMUL             R6, R7, R4, R0   # 0x2a2c
        FSUB             R5, R6, R5, R0   # 0x2a30
        FMUL             R6, R7, R3, R0   # 0x2a34
        C_MOV            R10, R7   # 0x2a38
        LD_LOCAL         R9, 112   # 0x2a3a
        FMUL             R7, R9, R0, R0   # 0x2a3e
        FSUB             R6, R7, R6, R0   # 0x2a42
        FMUL             R7, R9, R4, R0   # 0x2a46
        C_MOV            R14, R9   # 0x2a4a
        FMUL             R9, R11, R3, R0   # 0x2a4c
        FSUB             R7, R9, R7, R0   # 0x2a50
        C_FMUL           R3, R2   # 0x2a54
        C_FMUL           R4, R2   # 0x2a56
        C_FMUL           R0, R2   # 0x2a58
        FFMA_ACC_F0      R0, R7, R1   # 0x2a5a
        FFMA_F0          R2, R6, R1, R4   # 0x2a5c
        FFMA_F0          R1, R5, R1, R3   # 0x2a60
        MOVI48           R3, 953267991   # 0x2a64
        LD_LOCAL         R4, 68   # 0x2a6a
        FFMA_ACC_F0      R4, R14, R3   # 0x2a6e
        ST_LOCAL         R4, 12   # 0x2a70
        LD_LOCAL         R4, 48   # 0x2a74
        FFMA_ACC_F0      R4, R11, R3   # 0x2a78
        ST_LOCAL         R4, 16   # 0x2a7a
        LD_LOCAL         R4, 44   # 0x2a7e
        FFMA_F0          R3, R10, R3, R4   # 0x2a82
        ST_LOCAL         R3, 20   # 0x2a86
        LD_LOCAL         R3, 24   # 0x2a8a
        MOVI48           R4, 2139095040   # 0x2a8e
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2a94
        MOV_P            R8, 0, R13, R0, R0   # 0x2a98
        FFMA_ACC_F0      R1, R14, R8   # 0x2a9c
        FFMA_F0          R11, R11, R8, R2   # 0x2a9e
        FFMA_ACC_F0      R0, R10, R8   # 0x2aa2
        ST_LOCAL         R0, 24   # 0x2aa4
        FMUL             R0, R0, R0, R0   # 0x2aa8
        FFMA_ACC_F0      R0, R11, R11   # 0x2aac
        FFMA_F0          R4, R1, R1, R0   # 0x2aae
        MOVI48           R9, 1266679808   # 0x2ab2
        FMUL             R0, R4, R9, R0   # 0x2ab8
        MOVI48           R8, 8388608   # 0x2abc
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x2ac2
        SEL              R0, 0, R0, R4, R0   # 0x2ac6
        MOVI             R2, 0   # 0x2aca
        MOVI             R3, 24   # 0x2ace
        SEL              R2, 0, R3, R2, R0   # 0x2ad2
        SHRI             R3, R0, 23   # 0x2ad6
        SUB              R2, R3, R2, R0   # 0x2ada
        C_AND            R0, R12   # 0x2ade
        ADDI             R2, R2, -127   # 0x2ae0
        ANDI             R3, R2, 1   # 0x2ae4
        SHLI             R3, R3, 23   # 0x2ae8
        C_OR             R0, R3   # 0x2aec
        MOVI48           R3, 1065353216   # 0x2aee
        C_ADD            R0, R3   # 0x2af4
        RSQRT_F32        R3, R0, R0, R0   # 0x2af6
        FMUL             R5, R0, R3, R0   # 0x2afa
        MOVI48           R7, 1056964608   # 0x2afe
        C_FMUL           R3, R7   # 0x2b04
        FNEG_F0          R6, R5, R0, R0   # 0x2b06
        FFMA_F0          R6, R6, R3, R7   # 0x2b0a
        MOVI48           R14, 1056964608   # 0x2b0e
        FFMA_ACC_F0      R5, R5, R6   # 0x2b14
        FNEG_F0          R7, R5, R0, R0   # 0x2b16
        FFMA_ACC_F0      R0, R7, R5   # 0x2b1a
        FFMA_ACC_F0      R3, R3, R6   # 0x2b1c
        FFMA_F0          R0, R0, R3, R5   # 0x2b1e
        ANDI             R2, R2, 1022   # 0x2b22
        SHLI             R2, R2, 22   # 0x2b26
        C_ADD            R0, R2   # 0x2b2a
        MOVI48           R6, 2139095040   # 0x2b2c
        SETP_EQ_NP       P0, R0, R4, R6   # 0x2b32
        MOV_P            R0, 0, R4, R0, R0   # 0x2b36
        MOVI48           R5, 2147483647   # 0x2b3a
        AND              R2, R4, R5, R0   # 0x2b40
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2b44
        MOV_P            R0, 0, R4, R0, R0   # 0x2b48
        SETP_LT_NPI      P0, R0, R4, 0   # 0x2b4c
        SEL              R3, 0, R5, R0, R0   # 0x2b50
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2b54
        MOV_P            R0, 0, R3, R0, R0   # 0x2b58
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x2b5c
        MOV_P            R0, 0, R5, R0, R0   # 0x2b60
        AND              R4, R0, R5, R0   # 0x2b64
        FMUL             R2, R4, R9, R0   # 0x2b68
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x2b6c
        SEL              R6, 0, R2, R4, R0   # 0x2b70
        AND              R2, R6, R12, R0   # 0x2b74
        MOVI48           R3, 1065353216   # 0x2b78
        C_OR             R2, R3   # 0x2b7e
        RCP_F32          R3, R2, R0, R0   # 0x2b80
        FNEG_F0          R5, R2, R0, R0   # 0x2b84
        MOVI48           R7, 1065353216   # 0x2b88
        FFMA_ACC_F0      R7, R5, R3   # 0x2b8e
        FFMA_ACC_F0      R3, R3, R7   # 0x2b90
        MOVI48           R7, 1065353216   # 0x2b92
        FFMA_ACC_F0      R7, R5, R3   # 0x2b98
        FFMA_ACC_F0      R3, R3, R7   # 0x2b9a
        MOVI48           R7, 1065353216   # 0x2b9c
        FFMA_ACC_F0      R7, R5, R3   # 0x2ba2
        FFMA_ACC_F0      R3, R7, R3   # 0x2ba4
        ADDI             R7, R3, -1   # 0x2ba6
        FSUB             R8, R3, R7, R0   # 0x2baa
        C_FMUL           R8, R14   # 0x2bae
        MOVI48           R9, 1065353216   # 0x2bb0
        FFMA_ACC_F0      R9, R5, R3   # 0x2bb6
        FFMA_F0          R2, R2, R8, R9   # 0x2bb8
        ANDI             R8, R3, 1   # 0x2bbc
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2bc0
        SEL              R8, 1, R7, R3, R0   # 0x2bc4
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2bc8
        SEL              R8, 2, R8, R3, R0   # 0x2bcc
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2bd0
        MOV_P            R8, 2, R7, R0, R0   # 0x2bd4
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2bd8
        SEL              R2, 2, R8, R3, R0   # 0x2bdc
        ADDI             R7, R3, 1   # 0x2be0
        FSUB             R3, R7, R3, R0   # 0x2be4
        C_FMUL           R3, R14   # 0x2be8
        SEL              R8, 1, R7, R2, R0   # 0x2bea
        FFMA_F0          R3, R5, R3, R9   # 0x2bee
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x2bf2
        SEL              R8, 1, R8, R2, R0   # 0x2bf6
        MOVI             R10, 0   # 0x2bfa
        SETP_LT_F_NP     P1, R0, R10, R3   # 0x2bfe
        MOV_P            R8, 1, R7, R0, R0   # 0x2c02
        MOVI             R3, 0   # 0x2c06
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x2c0a
        MOV_P            R2, 1, R8, R0, R0   # 0x2c0e
        SHRI             R3, R6, 23   # 0x2c12
        MOVI             R7, 24   # 0x2c16
        MOVI             R6, 0   # 0x2c1a
        SEL              R6, 0, R7, R6, R0   # 0x2c1e
        SUB              R3, R6, R3, R0   # 0x2c22
        SHRI             R6, R2, 23   # 0x2c26
        C_ADD            R6, R3   # 0x2c2a
        MOVI48           R3, 4294967170   # 0x2c2c
        C_SUB            R3, R6   # 0x2c32
        SETP_LT_NP       P0, R0, R7, R3   # 0x2c34
        ST_PRED_LOCAL    1, 192   # 0x2c38
        MOVI             R7, 24   # 0x2c3c
        MOV_P            R3, 0, R7, R0, R0   # 0x2c40
        MOVI48           R7, 1065353216   # 0x2c44
        FFMA_ACC_F0      R7, R5, R2   # 0x2c4a
        C_AND            R2, R12   # 0x2c4c
        ADDI             R5, R3, -1   # 0x2c4e
        MOVI             R9, 1   # 0x2c52
        SHL              R8, R9, R5, R0   # 0x2c56
        C_SHL            R9, R3   # 0x2c5a
        MOVI48           R5, 8388608   # 0x2c5c
        OR               R10, R2, R5, R0   # 0x2c62
        SHR              R5, R10, R3, R0   # 0x2c66
        ADDI             R3, R9, -1   # 0x2c6a
        C_AND            R3, R10   # 0x2c6e
        MOVI48           R10, 8388608   # 0x2c70
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2c76
        ST_PRED_LOCAL    1, 196   # 0x2c7a
        MOVI             R9, 0   # 0x2c7e
        SETP_EQ_NP       P0, R0, R3, R8   # 0x2c82
        ST_PRED_LOCAL    1, 200   # 0x2c86
        MOVI48           R8, 1065353216   # 0x2c8a
        SHLI             R3, R6, 23   # 0x2c90
        C_OR             R2, R3   # 0x2c94
        ANDI             R3, R5, 1   # 0x2c96
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2c9a
        MOVI             R3, 0   # 0x2c9e
        SETP_LT_F_NP     P1, R0, R3, R7   # 0x2ca2
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2ca6
        PAND             P0, 2, 0   # 0x2caa
        POR              P0, 1, 0   # 0x2cac
        LD_PRED_LOCAL    2, 196   # 0x2cae
        PAND             P0, 1, 0   # 0x2cb2
        C_ADD            R2, R8   # 0x2cb4
        LD_PRED_LOCAL    2, 192   # 0x2cb6
        POR              P0, 1, 0   # 0x2cba
        ADDI_P           R5, 0, R5, 1   # 0x2cbc
        LD_PRED_LOCAL    1, 192   # 0x2cc0
        MOV_P            R5, 0, R9, R0, R0   # 0x2cc4
        MOVI48           R3, 4294967169   # 0x2cc8
        SETP_LT_NP       P0, R0, R3, R6   # 0x2cce
        MOV_P            R5, 0, R2, R0, R0   # 0x2cd2
        MOVI             R2, 127   # 0x2cd6
        SETP_LT_NP       P0, R0, R2, R6   # 0x2cda
        MOVI48           R3, 2139095040   # 0x2cde
        MOV_P            R5, 0, R3, R0, R0   # 0x2ce4
        SETP_EQ_NP       P0, R0, R4, R3   # 0x2ce8
        MOV_P            R5, 0, R9, R0, R0   # 0x2cec
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x2cf0
        MOV_P            R5, 0, R3, R0, R0   # 0x2cf4
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x2cf8
        MOVI48           R2, 2147483648   # 0x2cfc
        C_AND            R0, R2   # 0x2d02
        C_OR             R0, R5   # 0x2d04
        MOV_P            R0, 0, R13, R0, R0   # 0x2d06
        C_FMUL           R1, R0   # 0x2d0a
        ST_LOCAL         R1, 28   # 0x2d0c
        C_FMUL           R11, R0   # 0x2d10
        ST_LOCAL         R11, 32   # 0x2d12
        LD_LOCAL         R1, 24   # 0x2d16
        C_FMUL           R0, R1   # 0x2d1a
        ST_LOCAL         R0, 24   # 0x2d1c
        LD_LOCAL         R2, 100   # 0x2d20
        LD_LOCAL         R3, 104   # 0x2d24
        LD_LOCAL         R4, 108   # 0x2d28
        LD_LOCAL         R11, 80   # 0x2d2c
        LD_LOCAL         R13, 84   # 0x2d30
        LD_LOCAL         R6, 64   # 0x2d34
        LD_LOCAL         R1, 116   # 0x2d38
        LD_LOCAL         R7, 120   # 0x2d3c
        BRA              L37d8   # 0x2d40
L2d44:  ST_LOCAL         R14, 92   # 0x2d44
        MOVI48           R0, 953267991   # 0x2d48
        LD_LOCAL         R2, 68   # 0x2d4e
        LD_LOCAL         R5, 112   # 0x2d52
        FFMA_ACC_F0      R2, R5, R0   # 0x2d56
        ST_LOCAL         R2, 12   # 0x2d58
        LD_LOCAL         R2, 48   # 0x2d5c
        LD_LOCAL         R5, 76   # 0x2d60
        FFMA_ACC_F0      R2, R5, R0   # 0x2d64
        ST_LOCAL         R2, 16   # 0x2d66
        LD_LOCAL         R2, 44   # 0x2d6a
        LD_LOCAL         R5, 72   # 0x2d6e
        FFMA_F0          R0, R5, R0, R2   # 0x2d72
        ST_LOCAL         R0, 20   # 0x2d76
        MOVI48           R0, 3221225472   # 0x2d7a
        C_FMUL           R1, R0   # 0x2d80
        FFMA_ACC_F0      R9, R4, R1   # 0x2d82
        ST_LOCAL         R9, 28   # 0x2d84
        LD_LOCAL         R0, 32   # 0x2d88
        FFMA_ACC_F0      R0, R3, R1   # 0x2d8c
        ST_LOCAL         R0, 32   # 0x2d8e
        LD_LOCAL         R0, 24   # 0x2d92
        FFMA_ACC_F0      R0, R10, R1   # 0x2d96
        ST_LOCAL         R0, 24   # 0x2d98
        MOVI             R9, 0   # 0x2d9c
        MOVI48           R10, 8388608   # 0x2da0
        LD_LOCAL         R2, 100   # 0x2da6
        LD_LOCAL         R3, 104   # 0x2daa
        LD_LOCAL         R4, 108   # 0x2dae
        LD_LOCAL         R6, 64   # 0x2db2
        LD_LOCAL         R1, 116   # 0x2db6
        MOVI48           R12, 8388607   # 0x2dba
        BRA              L37d8   # 0x2dc0
L2dc4:  MOVI48           R10, 8388608   # 0x2dc4
        LD_LOCAL         R2, 100   # 0x2dca
        LD_LOCAL         R3, 104   # 0x2dce
        LD_LOCAL         R4, 108   # 0x2dd2
        LD_LOCAL         R1, 116   # 0x2dd6
        C_MOV            R9, R12   # 0x2dda
        MOVI48           R12, 8388607   # 0x2ddc
        BRA              L37d8   # 0x2de2
L2de6:  ST_LOCAL         R14, 92   # 0x2de6
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2dea
        MOVI48           R0, 1055100474   # 0x2dee
        MOVI48           R2, 1074790400   # 0x2df4
        SEL              R0, 0, R0, R2, R0   # 0x2dfa
        ST_LOCAL         R0, 16   # 0x2dfe
        LD_LOCAL         R6, 24   # 0x2e02
        LD_LOCAL         R0, 72   # 0x2e06
        FMUL             R2, R6, R0, R0   # 0x2e0a
        LD_LOCAL         R7, 32   # 0x2e0e
        LD_LOCAL         R14, 76   # 0x2e12
        FFMA_ACC_F0      R2, R7, R14   # 0x2e16
        LD_LOCAL         R12, 112   # 0x2e18
        FFMA_F0          R0, R9, R12, R2   # 0x2e1c
        MOVI48           R3, 3221225472   # 0x2e20
        ST_LOCAL         R1, 20   # 0x2e26
        FMUL             R3, R1, R3, R0   # 0x2e2a
        FFMA_F0          R2, R4, R3, R9   # 0x2e2e
        ST_LOCAL         R2, 140   # 0x2e32
        LD_LOCAL         R2, 52   # 0x2e36
        FFMA_F0          R2, R2, R3, R7   # 0x2e3a
        ST_LOCAL         R2, 144   # 0x2e3e
        FFMA_F0          R2, R10, R3, R6   # 0x2e42
        ST_LOCAL         R2, 40   # 0x2e46
        ST_LOCAL         R0, 12   # 0x2e4a
        FMUL             R3, R0, R0, R0   # 0x2e4e
        FSUB             R3, R8, R3, R0   # 0x2e52
        LD_LOCAL         R0, 16   # 0x2e56
        C_FMUL           R3, R0   # 0x2e5a
        FSUB             R3, R8, R3, R0   # 0x2e5c
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x2e60
        C_MOV            R2, R4   # 0x2e64
        MOVI             R4, 24   # 0x2e66
        ST_LOCAL         R3, 124   # 0x2e6a
        BRA_PRED         0, L34b6   # 0x2e6e
        LD_LOCAL         R1, 120   # 0x2e72
        ST_LOCAL         R13, 84   # 0x2e76
        ST_LOCAL         R11, 80   # 0x2e7a
        MOVI48           R1, 1266679808   # 0x2e7e
        FMUL             R0, R3, R1, R0   # 0x2e84
        MOVI48           R1, 8388608   # 0x2e88
        C_MOV            R14, R3   # 0x2e8e
        SETP_LT_U_NP     P0, R0, R14, R1   # 0x2e90
        SEL              R0, 0, R0, R14, R0   # 0x2e94
        SEL              R3, 0, R4, R5, R0   # 0x2e98
        SHRI             R4, R0, 23   # 0x2e9c
        SUB              R3, R4, R3, R0   # 0x2ea0
        MOVI48           R4, 8388607   # 0x2ea4
        C_AND            R0, R4   # 0x2eaa
        ADDI             R3, R3, -127   # 0x2eac
        ANDI             R4, R3, 1   # 0x2eb0
        SHLI             R4, R4, 23   # 0x2eb4
        C_OR             R0, R4   # 0x2eb8
        C_ADD            R0, R8   # 0x2eba
        RSQRT_F32        R4, R0, R0, R0   # 0x2ebc
        FMUL             R5, R0, R4, R0   # 0x2ec0
        C_MOV            R9, R7   # 0x2ec4
        C_MOV            R13, R6   # 0x2ec6
        MOVI48           R7, 1056964608   # 0x2ec8
        C_FMUL           R4, R7   # 0x2ece
        FNEG_F0          R6, R5, R0, R0   # 0x2ed0
        FFMA_F0          R6, R6, R4, R7   # 0x2ed4
        FFMA_ACC_F0      R5, R5, R6   # 0x2ed8
        FNEG_F0          R7, R5, R0, R0   # 0x2eda
        FFMA_ACC_F0      R0, R7, R5   # 0x2ede
        FFMA_ACC_F0      R4, R4, R6   # 0x2ee0
        FFMA_F0          R0, R0, R4, R5   # 0x2ee2
        ANDI             R3, R3, 1022   # 0x2ee6
        SHLI             R3, R3, 22   # 0x2eea
        C_ADD            R0, R3   # 0x2eee
        MOVI48           R12, 2139095040   # 0x2ef0
        SETP_EQ_NP       P0, R0, R14, R12   # 0x2ef6
        MOV_P            R0, 0, R14, R0, R0   # 0x2efa
        MOVI48           R11, 2147483647   # 0x2efe
        AND              R3, R14, R11, R0   # 0x2f04
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2f08
        MOV_P            R0, 0, R14, R0, R0   # 0x2f0c
        SETP_LT_NPI      P0, R0, R14, 0   # 0x2f10
        SEL              R4, 0, R11, R0, R0   # 0x2f14
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2f18
        MOV_P            R0, 0, R4, R0, R0   # 0x2f1c
        LD_LOCAL         R1, 20   # 0x2f20
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2f24
        MOVI48           R1, 1059760811   # 0x2f28
        MOVI48           R4, 1069547520   # 0x2f2e
        SEL              R1, 0, R1, R4, R0   # 0x2f34
        POR              P1, 0, 0   # 0x2f38
        ST_PRED_LOCAL    2, 188   # 0x2f3a
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x2f3e
        MOV_P            R0, 0, R11, R0, R0   # 0x2f42
        C_FMUL           R13, R1   # 0x2f46
        C_FMUL           R9, R1   # 0x2f48
        LD_LOCAL         R4, 28   # 0x2f4a
        C_FMUL           R4, R1   # 0x2f4e
        LD_LOCAL         R3, 12   # 0x2f50
        C_FMUL           R1, R3   # 0x2f54
        C_FADD           R1, R0   # 0x2f56
        FNEG_F0          R0, R1, R0, R0   # 0x2f58
        MOV_P            R0, 1, R1, R0, R0   # 0x2f5c
        FMUL             R1, R2, R0, R0   # 0x2f60
        FSUB             R4, R4, R1, R0   # 0x2f64
        ST_LOCAL         R4, 16   # 0x2f68
        LD_LOCAL         R1, 52   # 0x2f6c
        FMUL             R1, R1, R0, R0   # 0x2f70
        FSUB             R3, R9, R1, R0   # 0x2f74
        C_FMUL           R0, R10   # 0x2f78
        FSUB             R2, R13, R0, R0   # 0x2f7a
        FMUL             R0, R2, R2, R0   # 0x2f7e
        FFMA_ACC_F0      R0, R3, R3   # 0x2f82
        FFMA_F0          R4, R4, R4, R0   # 0x2f84
        MOVI48           R13, 1266679808   # 0x2f88
        FMUL             R0, R4, R13, R0   # 0x2f8e
        MOVI48           R1, 8388608   # 0x2f92
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x2f98
        SEL              R0, 0, R0, R4, R0   # 0x2f9c
        MOVI             R5, 24   # 0x2fa0
        MOVI             R6, 0   # 0x2fa4
        SEL              R6, 0, R5, R6, R0   # 0x2fa8
        SHRI             R7, R0, 23   # 0x2fac
        SUB              R6, R7, R6, R0   # 0x2fb0
        MOVI48           R14, 8388607   # 0x2fb4
        C_AND            R0, R14   # 0x2fba
        ADDI             R6, R6, -127   # 0x2fbc
        ANDI             R7, R6, 1   # 0x2fc0
        SHLI             R7, R7, 23   # 0x2fc4
        C_OR             R0, R7   # 0x2fc8
        C_ADD            R0, R8   # 0x2fca
        RSQRT_F32        R7, R0, R0, R0   # 0x2fcc
        FMUL             R8, R0, R7, R0   # 0x2fd0
        MOVI48           R5, 1056964608   # 0x2fd4
        C_FMUL           R7, R5   # 0x2fda
        FNEG_F0          R9, R8, R0, R0   # 0x2fdc
        FFMA_F0          R9, R9, R7, R5   # 0x2fe0
        FFMA_ACC_F0      R8, R8, R9   # 0x2fe4
        FNEG_F0          R10, R8, R0, R0   # 0x2fe6
        FFMA_ACC_F0      R0, R10, R8   # 0x2fea
        FFMA_ACC_F0      R7, R7, R9   # 0x2fec
        FFMA_F0          R0, R0, R7, R8   # 0x2fee
        ANDI             R6, R6, 1022   # 0x2ff2
        SHLI             R6, R6, 22   # 0x2ff6
        C_ADD            R0, R6   # 0x2ffa
        SETP_EQ_NP       P0, R0, R4, R12   # 0x2ffc
        MOV_P            R0, 0, R4, R0, R0   # 0x3000
        AND              R6, R4, R11, R0   # 0x3004
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x3008
        MOV_P            R0, 0, R4, R0, R0   # 0x300c
        SETP_LT_NPI      P0, R0, R4, 0   # 0x3010
        SEL              R4, 0, R11, R0, R0   # 0x3014
        SETP_NE_NPI      P0, R0, R6, 0   # 0x3018
        MOV_P            R0, 0, R4, R0, R0   # 0x301c
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3020
        MOV_P            R0, 0, R11, R0, R0   # 0x3024
        AND              R4, R0, R11, R0   # 0x3028
        FMUL             R6, R4, R13, R0   # 0x302c
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x3030
        SEL              R8, 1, R6, R4, R0   # 0x3034
        AND              R6, R8, R14, R0   # 0x3038
        MOVI48           R1, 1065353216   # 0x303c
        OR               R7, R6, R1, R0   # 0x3042
        RCP_F32          R9, R7, R0, R0   # 0x3046
        FNEG_F0          R6, R7, R0, R0   # 0x304a
        FFMA_F0          R10, R6, R9, R1   # 0x304e
        FFMA_ACC_F0      R9, R9, R10   # 0x3052
        FFMA_F0          R10, R6, R9, R1   # 0x3054
        FFMA_ACC_F0      R9, R9, R10   # 0x3058
        FFMA_F0          R10, R6, R9, R1   # 0x305a
        FFMA_F0          R10, R10, R9, R9   # 0x305e
        ADDI             R9, R10, -1   # 0x3062
        FSUB             R11, R10, R9, R0   # 0x3066
        C_FMUL           R11, R5   # 0x306a
        FFMA_F0          R12, R6, R10, R1   # 0x306c
        FFMA_F0          R7, R7, R11, R12   # 0x3070
        ANDI             R11, R10, 1   # 0x3074
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3078
        SEL              R11, 2, R9, R10, R0   # 0x307c
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x3080
        SEL              R11, 0, R11, R10, R0   # 0x3084
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x3088
        MOV_P            R11, 0, R9, R0, R0   # 0x308c
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3090
        SEL              R9, 0, R11, R10, R0   # 0x3094
        ADDI             R7, R10, 1   # 0x3098
        FSUB             R10, R7, R10, R0   # 0x309c
        SEL              R11, 2, R7, R9, R0   # 0x30a0
        C_FMUL           R10, R5   # 0x30a4
        FFMA_F0          R10, R6, R10, R12   # 0x30a6
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x30aa
        SEL              R11, 0, R11, R9, R0   # 0x30ae
        MOVI             R1, 0   # 0x30b2
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x30b6
        MOV_P            R11, 0, R7, R0, R0   # 0x30ba
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x30be
        MOV_P            R9, 0, R11, R0, R0   # 0x30c2
        SHRI             R7, R8, 23   # 0x30c6
        MOVI             R11, 24   # 0x30ca
        SEL              R8, 1, R11, R1, R0   # 0x30ce
        MOVI             R5, 0   # 0x30d2
        SUB              R7, R8, R7, R0   # 0x30d6
        SHRI             R8, R9, 23   # 0x30da
        ADD              R10, R8, R7, R0   # 0x30de
        MOVI48           R1, 4294967170   # 0x30e2
        SUB              R7, R1, R10, R0   # 0x30e8
        SETP_LT_NP       P0, R0, R11, R7   # 0x30ec
        ST_PRED_LOCAL    1, 196   # 0x30f0
        MOVI             R1, 24   # 0x30f4
        MOV_P            R7, 0, R1, R0, R0   # 0x30f8
        ADDI             R8, R7, -1   # 0x30fc
        MOVI             R1, 1   # 0x3100
        SHL              R11, R1, R8, R0   # 0x3104
        SHL              R12, R1, R7, R0   # 0x3108
        AND              R13, R9, R14, R0   # 0x310c
        MOVI48           R1, 8388608   # 0x3110
        OR               R14, R13, R1, R0   # 0x3116
        SHR              R8, R14, R7, R0   # 0x311a
        ADDI             R7, R12, -1   # 0x311e
        C_AND            R7, R14   # 0x3122
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x3124
        ST_PRED_LOCAL    1, 200   # 0x3128
        MOVI48           R12, 2147483647   # 0x312c
        SETP_EQ_NP       P0, R0, R7, R11   # 0x3132
        ST_PRED_LOCAL    1, 204   # 0x3136
        SHLI             R7, R10, 23   # 0x313a
        C_OR             R7, R13   # 0x313e
        MOVI48           R1, 1065353216   # 0x3140
        FFMA_F0          R6, R6, R9, R1   # 0x3146
        ANDI             R9, R8, 1   # 0x314a
        SETP_NE_NPI      P0, R0, R9, 0   # 0x314e
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x3152
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x3156
        PAND             P0, 2, 0   # 0x315a
        POR              P0, 1, 0   # 0x315c
        LD_PRED_LOCAL    2, 200   # 0x315e
        PAND             P0, 1, 0   # 0x3162
        ADD              R6, R7, R1, R0   # 0x3164
        MOVI48           R9, 1065353216   # 0x3168
        LD_PRED_LOCAL    2, 196   # 0x316e
        POR              P0, 1, 0   # 0x3172
        ADDI_P           R8, 0, R8, 1   # 0x3174
        LD_PRED_LOCAL    1, 196   # 0x3178
        MOV_P            R8, 0, R5, R0, R0   # 0x317c
        MOVI48           R1, 4294967169   # 0x3180
        SETP_LT_NP       P0, R0, R1, R10   # 0x3186
        MOV_P            R8, 0, R6, R0, R0   # 0x318a
        MOVI             R1, 127   # 0x318e
        SETP_LT_NP       P0, R0, R1, R10   # 0x3192
        MOVI48           R1, 2139095040   # 0x3196
        MOV_P            R8, 0, R1, R0, R0   # 0x319c
        SETP_EQ_NP       P0, R0, R4, R1   # 0x31a0
        MOV_P            R8, 0, R5, R0, R0   # 0x31a4
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x31a8
        MOV_P            R8, 0, R1, R0, R0   # 0x31ac
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x31b0
        MOVI48           R1, 2147483648   # 0x31b4
        C_AND            R0, R1   # 0x31ba
        OR               R4, R8, R0, R0   # 0x31bc
        MOV_P            R4, 0, R12, R0, R0   # 0x31c0
        C_FMUL           R3, R4   # 0x31c4
        C_FMUL           R2, R4   # 0x31c6
        ST_LOCAL         R2, 28   # 0x31c8
        LD_LOCAL         R0, 96   # 0x31cc
        FMUL             R0, R0, R2, R0   # 0x31d0
        ST_LOCAL         R3, 24   # 0x31d4
        LD_LOCAL         R1, 52   # 0x31d8
        FFMA_ACC_F0      R0, R3, R1   # 0x31dc
        LD_LOCAL         R1, 16   # 0x31de
        C_FMUL           R4, R1   # 0x31e2
        LD_LOCAL         R1, 56   # 0x31e4
        FFMA_ACC_F0      R0, R4, R1   # 0x31e8
        LD_LOCAL         R1, 12   # 0x31ea
        FNEG_F0          R2, R1, R0, R0   # 0x31ee
        LD_PRED_LOCAL    1, 192   # 0x31f2
        MOV_P            R0, 0, R2, R0, R0   # 0x31f6
        LD_LOCAL         R1, 92   # 0x31fa
        SHLI             R2, R1, 13   # 0x31fe
        C_XOR            R2, R1   # 0x3202
        SHRI             R3, R2, 17   # 0x3204
        C_XOR            R2, R3   # 0x3208
        SHLI             R3, R2, 5   # 0x320a
        XOR              R1, R3, R2, R0   # 0x320e
        ST_LOCAL         R1, 92   # 0x3212
        SHRI             R2, R1, 8   # 0x3216
        CVT_F32_U32      R2, R2, R0, R0   # 0x321a
        MOVI48           R1, 864026624   # 0x321e
        C_FMUL           R2, R1   # 0x3224
        MOVI48           R1, 1056964608   # 0x3226
        FSUB             R0, R9, R0, R0   # 0x322c
        FMUL             R6, R0, R0, R0   # 0x3230
        MOVI48           R3, 1064682127   # 0x3234
        FMUL             R3, R6, R3, R0   # 0x323a
        C_FMUL           R6, R3   # 0x323e
        C_FMUL           R6, R0   # 0x3240
        MOVI48           R0, 1025758986   # 0x3242
        C_FADD           R6, R0   # 0x3248
        FMUL             R8, R6, R1, R0   # 0x324a
        MOVI48           R0, 1048576000   # 0x324e
        C_FADD           R8, R0   # 0x3254
        SETP_LT_F_NP     P0, R0, R2, R8   # 0x3256
        BRA_PRED         4, L350a   # 0x325a
        MOVI48           R0, 953267991   # 0x325e
        LD_LOCAL         R1, 68   # 0x3264
        LD_LOCAL         R2, 112   # 0x3268
        FFMA_ACC_F0      R1, R2, R0   # 0x326c
        ST_LOCAL         R1, 12   # 0x326e
        LD_LOCAL         R1, 48   # 0x3272
        LD_LOCAL         R2, 76   # 0x3276
        FFMA_ACC_F0      R1, R2, R0   # 0x327a
        ST_LOCAL         R1, 16   # 0x327c
        LD_LOCAL         R1, 44   # 0x3280
        LD_LOCAL         R2, 72   # 0x3284
        FFMA_F0          R0, R2, R0, R1   # 0x3288
        ST_LOCAL         R0, 20   # 0x328c
        FABS_F0          R0, R8, R0, R0   # 0x3290
        MOVI48           R7, 1266679808   # 0x3294
        C_FMUL           R0, R7   # 0x329a
        MOVI48           R13, 1056964608   # 0x329c
        AND              R1, R8, R12, R0   # 0x32a2
        MOVI48           R2, 8388608   # 0x32a6
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x32ac
        ST_PRED_LOCAL    1, 192   # 0x32b0
        MOVI48           R9, 8388608   # 0x32b4
        SEL              R5, 0, R0, R1, R0   # 0x32ba
        MOVI48           R0, 8388607   # 0x32be
        C_AND            R0, R5   # 0x32c4
        MOVI48           R11, 8388607   # 0x32c6
        MOVI48           R14, 1065353216   # 0x32cc
        OR               R2, R0, R14, R0   # 0x32d2
        RCP_F32          R0, R2, R0, R0   # 0x32d6
        FNEG_F0          R4, R2, R0, R0   # 0x32da
        FFMA_F0          R3, R4, R0, R14   # 0x32de
        FFMA_ACC_F0      R0, R0, R3   # 0x32e2
        FABS_F0          R3, R6, R0, R0   # 0x32e4
        C_FMUL           R3, R7   # 0x32e8
        FFMA_F0          R7, R4, R0, R14   # 0x32ea
        FFMA_F0          R10, R0, R7, R0   # 0x32ee
        AND              R0, R6, R12, R0   # 0x32f2
        SETP_LT_U_NP     P1, R0, R0, R9   # 0x32f6
        SEL              R9, 1, R3, R0, R0   # 0x32fa
        AND              R3, R9, R11, R0   # 0x32fe
        OR               R7, R3, R14, R0   # 0x3302
        FMUL             R3, R7, R10, R0   # 0x3306
        FFMA_F0          R11, R4, R3, R7   # 0x330a
        FFMA_ACC_F0      R3, R11, R10   # 0x330e
        ADDI             R10, R3, -1   # 0x3310
        FSUB             R11, R3, R10, R0   # 0x3314
        C_FMUL           R11, R13   # 0x3318
        FFMA_F0          R12, R4, R3, R7   # 0x331a
        FFMA_F0          R2, R2, R11, R12   # 0x331e
        ANDI             R11, R3, 1   # 0x3322
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3326
        SEL              R11, 2, R10, R3, R0   # 0x332a
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x332e
        SEL              R11, 0, R11, R3, R0   # 0x3332
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3336
        MOV_P            R11, 0, R10, R0, R0   # 0x333a
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x333e
        SEL              R2, 0, R11, R3, R0   # 0x3342
        ADDI             R10, R3, 1   # 0x3346
        FSUB             R3, R10, R3, R0   # 0x334a
        MOVI48           R11, 1056964608   # 0x334e
        C_FMUL           R3, R11   # 0x3354
        SEL              R11, 2, R10, R2, R0   # 0x3356
        FFMA_F0          R3, R4, R3, R12   # 0x335a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x335e
        SEL              R11, 0, R11, R2, R0   # 0x3362
        MOVI             R13, 0   # 0x3366
        SETP_LT_F_NP     P0, R0, R13, R3   # 0x336a
        MOV_P            R11, 0, R10, R0, R0   # 0x336e
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x3372
        MOV_P            R2, 0, R11, R0, R0   # 0x3376
        SHRI             R3, R5, 23   # 0x337a
        MOVI             R10, 24   # 0x337e
        LD_PRED_LOCAL    1, 192   # 0x3382
        SEL              R5, 0, R10, R13, R0   # 0x3386
        SUB              R3, R5, R3, R0   # 0x338a
        SHRI             R5, R9, 23   # 0x338e
        SEL              R9, 1, R10, R13, R0   # 0x3392
        C_SUB            R5, R9   # 0x3396
        C_ADD            R3, R5   # 0x3398
        SHRI             R5, R2, 23   # 0x339a
        C_ADD            R3, R5   # 0x339e
        MOVI             R11, 1   # 0x33a0
        SUB              R5, R11, R3, R0   # 0x33a4
        SETP_LT_NP       P0, R0, R10, R5   # 0x33a8
        ST_PRED_LOCAL    1, 192   # 0x33ac
        MOV_P            R5, 0, R10, R0, R0   # 0x33b0
        FFMA_ACC_F0      R7, R4, R2   # 0x33b4
        MOVI48           R4, 8388607   # 0x33b6
        C_AND            R2, R4   # 0x33bc
        ADDI             R4, R5, -1   # 0x33be
        SHL              R4, R11, R4, R0   # 0x33c2
        SHL              R9, R11, R5, R0   # 0x33c6
        ADDI             R9, R9, -1   # 0x33ca
        MOVI48           R10, 8388608   # 0x33ce
        C_OR             R10, R2   # 0x33d4
        C_AND            R9, R10   # 0x33d6
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x33d8
        ST_PRED_LOCAL    1, 196   # 0x33dc
        SETP_EQ_NP       P0, R0, R9, R4   # 0x33e0
        ST_PRED_LOCAL    1, 200   # 0x33e4
        SHR              R4, R10, R5, R0   # 0x33e8
        ANDI             R5, R4, 1   # 0x33ec
        SETP_NE_NPI      P0, R0, R5, 0   # 0x33f0
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x33f4
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x33f8
        PAND             P0, 2, 0   # 0x33fc
        POR              P0, 1, 0   # 0x33fe
        LD_PRED_LOCAL    2, 196   # 0x3400
        PAND             P0, 1, 0   # 0x3404
        ADDI             R3, R3, -127   # 0x3406
        SHLI             R5, R3, 23   # 0x340a
        C_OR             R2, R5   # 0x340e
        LD_PRED_LOCAL    2, 192   # 0x3410
        POR              P0, 1, 0   # 0x3414
        C_ADD            R2, R14   # 0x3416
        ADDI_P           R4, 0, R4, 1   # 0x3418
        LD_PRED_LOCAL    1, 192   # 0x341c
        MOV_P            R4, 0, R13, R0, R0   # 0x3420
        MOVI48           R5, 4294967169   # 0x3424
        SETP_LT_NP       P0, R0, R5, R3   # 0x342a
        MOV_P            R4, 0, R2, R0, R0   # 0x342e
        MOVI             R2, 127   # 0x3432
        SETP_LT_NP       P0, R0, R2, R3   # 0x3436
        MOVI48           R5, 2139095040   # 0x343a
        MOV_P            R4, 0, R5, R0, R0   # 0x3440
        SETP_EQ_NP       P0, R0, R1, R5   # 0x3444
        MOV_P            R4, 0, R13, R0, R0   # 0x3448
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x344c
        MOV_P            R4, 1, R13, R0, R0   # 0x3450
        XOR              R2, R6, R8, R0   # 0x3454
        MOVI48           R3, 2147483648   # 0x3458
        C_AND            R2, R3   # 0x345e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3460
        MOV_P            R4, 1, R5, R0, R0   # 0x3464
        SETP_EQ_NP       P1, R0, R0, R5   # 0x3468
        MOV_P            R4, 1, R5, R0, R0   # 0x346c
        OR               R8, R4, R2, R0   # 0x3470
        MOVI48           R2, 2147483647   # 0x3474
        SEL              R2, 0, R2, R8, R0   # 0x347a
        MOV_P            R8, 1, R2, R0, R0   # 0x347e
        OR               R2, R0, R1, R0   # 0x3482
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x3486
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x348a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x348e
        MOVI48           R0, 2147483647   # 0x3492
        MOV_P            R8, 2, R0, R0, R0   # 0x3498
        MOV_P            R8, 1, R0, R0, R0   # 0x349c
        MOV_P            R8, 0, R0, R0, R0   # 0x34a0
        MOVI48           R12, 8388607   # 0x34a4
        LD_LOCAL         R5, 140   # 0x34aa
        LD_LOCAL         R10, 144   # 0x34ae
        BRA              L376a   # 0x34b2
L34b6:  MOVI48           R0, 953267991   # 0x34b6
        LD_LOCAL         R1, 68   # 0x34bc
        FFMA_ACC_F0      R1, R12, R0   # 0x34c0
        ST_LOCAL         R1, 12   # 0x34c2
        LD_LOCAL         R1, 48   # 0x34c6
        FFMA_ACC_F0      R1, R14, R0   # 0x34ca
        ST_LOCAL         R1, 16   # 0x34cc
        LD_LOCAL         R1, 44   # 0x34d0
        LD_LOCAL         R2, 72   # 0x34d4
        FFMA_F0          R0, R2, R0, R1   # 0x34d8
        ST_LOCAL         R0, 20   # 0x34dc
        MOVI             R9, 4   # 0x34e0
        LD_LOCAL         R2, 100   # 0x34e4
        LD_LOCAL         R3, 104   # 0x34e8
        LD_LOCAL         R4, 108   # 0x34ec
        LD_LOCAL         R6, 64   # 0x34f0
        LD_LOCAL         R1, 116   # 0x34f4
        MOVI48           R12, 8388607   # 0x34f8
        LD_LOCAL         R5, 140   # 0x34fe
        LD_LOCAL         R10, 144   # 0x3502
        BRA              L37ae   # 0x3506
L350a:  MOVI48           R0, 3100751639   # 0x350a
        LD_LOCAL         R2, 68   # 0x3510
        LD_LOCAL         R3, 112   # 0x3514
        FFMA_ACC_F0      R2, R3, R0   # 0x3518
        ST_LOCAL         R2, 12   # 0x351a
        LD_LOCAL         R2, 48   # 0x351e
        LD_LOCAL         R3, 76   # 0x3522
        FFMA_ACC_F0      R2, R3, R0   # 0x3526
        ST_LOCAL         R2, 16   # 0x3528
        LD_LOCAL         R2, 44   # 0x352c
        LD_LOCAL         R3, 72   # 0x3530
        FFMA_F0          R0, R3, R0, R2   # 0x3534
        ST_LOCAL         R0, 20   # 0x3538
        MOVI48           R5, 1065353216   # 0x353c
        FSUB             R3, R5, R8, R0   # 0x3542
        ST_LOCAL         R3, 32   # 0x3546
        FABS_F0          R2, R3, R0, R0   # 0x354a
        MOVI48           R0, 1266679808   # 0x354e
        C_FMUL           R2, R0   # 0x3554
        AND              R7, R3, R12, R0   # 0x3556
        MOVI48           R3, 8388608   # 0x355a
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x3560
        ST_PRED_LOCAL    1, 192   # 0x3564
        MOVI48           R13, 8388608   # 0x3568
        SEL              R10, 0, R2, R7, R0   # 0x356e
        MOVI48           R2, 8388607   # 0x3572
        C_AND            R2, R10   # 0x3578
        MOVI48           R14, 8388607   # 0x357a
        C_OR             R2, R5   # 0x3580
        RCP_F32          R3, R2, R0, R0   # 0x3582
        FNEG_F0          R9, R2, R0, R0   # 0x3586
        FFMA_F0          R8, R9, R3, R5   # 0x358a
        FFMA_ACC_F0      R3, R3, R8   # 0x358e
        FSUB             R8, R5, R6, R0   # 0x3590
        FABS_F0          R11, R8, R0, R0   # 0x3594
        C_FMUL           R11, R0   # 0x3598
        FFMA_F0          R6, R9, R3, R5   # 0x359a
        FFMA_ACC_F0      R3, R3, R6   # 0x359e
        AND              R6, R8, R12, R0   # 0x35a0
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x35a4
        SEL              R12, 1, R11, R6, R0   # 0x35a8
        AND              R11, R12, R14, R0   # 0x35ac
        C_OR             R11, R5   # 0x35b0
        FMUL             R13, R11, R3, R0   # 0x35b2
        FFMA_F0          R14, R9, R13, R11   # 0x35b6
        FFMA_F0          R3, R14, R3, R13   # 0x35ba
        ADDI             R13, R3, -1   # 0x35be
        FSUB             R14, R3, R13, R0   # 0x35c2
        C_FMUL           R14, R1   # 0x35c6
        FFMA_F0          R0, R9, R3, R11   # 0x35c8
        FFMA_F0          R2, R2, R14, R0   # 0x35cc
        ANDI             R14, R3, 1   # 0x35d0
        SETP_NE_NPI      P2, R0, R14, 0   # 0x35d4
        SEL              R14, 2, R13, R3, R0   # 0x35d8
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x35dc
        SEL              R1, 0, R14, R3, R0   # 0x35e0
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x35e4
        MOV_P            R1, 0, R13, R0, R0   # 0x35e8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x35ec
        SEL              R1, 0, R1, R3, R0   # 0x35f0
        ADDI             R2, R3, 1   # 0x35f4
        FSUB             R3, R2, R3, R0   # 0x35f8
        MOVI48           R13, 1056964608   # 0x35fc
        C_FMUL           R3, R13   # 0x3602
        SEL              R13, 2, R2, R1, R0   # 0x3604
        FFMA_F0          R3, R9, R3, R0   # 0x3608
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x360c
        SEL              R13, 0, R13, R1, R0   # 0x3610
        MOVI             R14, 0   # 0x3614
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x3618
        MOV_P            R13, 0, R2, R0, R0   # 0x361c
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x3620
        MOV_P            R1, 0, R13, R0, R0   # 0x3624
        SHRI             R0, R10, 23   # 0x3628
        MOVI             R10, 24   # 0x362c
        LD_PRED_LOCAL    1, 192   # 0x3630
        SEL              R2, 0, R10, R14, R0   # 0x3634
        SUB              R0, R2, R0, R0   # 0x3638
        SHRI             R2, R12, 23   # 0x363c
        SEL              R3, 1, R10, R14, R0   # 0x3640
        C_SUB            R2, R3   # 0x3644
        C_ADD            R0, R2   # 0x3646
        SHRI             R2, R1, 23   # 0x3648
        C_ADD            R0, R2   # 0x364c
        MOVI             R12, 1   # 0x364e
        SUB              R2, R12, R0, R0   # 0x3652
        SETP_LT_NP       P0, R0, R10, R2   # 0x3656
        ST_PRED_LOCAL    1, 192   # 0x365a
        MOV_P            R2, 0, R10, R0, R0   # 0x365e
        FFMA_F0          R3, R9, R1, R11   # 0x3662
        MOVI48           R9, 8388607   # 0x3666
        C_AND            R1, R9   # 0x366c
        ADDI             R9, R2, -1   # 0x366e
        SHL              R9, R12, R9, R0   # 0x3672
        SHL              R10, R12, R2, R0   # 0x3676
        ADDI             R10, R10, -1   # 0x367a
        MOVI48           R11, 8388608   # 0x367e
        C_OR             R11, R1   # 0x3684
        C_AND            R10, R11   # 0x3686
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x3688
        ST_PRED_LOCAL    1, 196   # 0x368c
        SETP_EQ_NP       P0, R0, R10, R9   # 0x3690
        ST_PRED_LOCAL    1, 200   # 0x3694
        SHR              R9, R11, R2, R0   # 0x3698
        ANDI             R2, R9, 1   # 0x369c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x36a0
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x36a4
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x36a8
        PAND             P0, 2, 0   # 0x36ac
        POR              P0, 1, 0   # 0x36ae
        LD_PRED_LOCAL    2, 196   # 0x36b0
        PAND             P0, 1, 0   # 0x36b4
        ADDI             R0, R0, -127   # 0x36b6
        SHLI             R2, R0, 23   # 0x36ba
        C_OR             R1, R2   # 0x36be
        LD_PRED_LOCAL    2, 192   # 0x36c0
        POR              P0, 1, 0   # 0x36c4
        C_ADD            R1, R5   # 0x36c6
        ADDI_P           R9, 0, R9, 1   # 0x36c8
        LD_PRED_LOCAL    1, 192   # 0x36cc
        MOV_P            R9, 0, R14, R0, R0   # 0x36d0
        MOVI48           R2, 4294967169   # 0x36d4
        SETP_LT_NP       P0, R0, R2, R0   # 0x36da
        MOV_P            R9, 0, R1, R0, R0   # 0x36de
        MOVI             R1, 127   # 0x36e2
        SETP_LT_NP       P0, R0, R1, R0   # 0x36e6
        MOVI48           R2, 2139095040   # 0x36ea
        MOV_P            R9, 0, R2, R0, R0   # 0x36f0
        SETP_EQ_NP       P0, R0, R7, R2   # 0x36f4
        MOV_P            R9, 0, R14, R0, R0   # 0x36f8
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x36fc
        MOV_P            R9, 1, R14, R0, R0   # 0x3700
        LD_LOCAL         R0, 32   # 0x3704
        C_XOR            R0, R8   # 0x3708
        MOVI48           R1, 2147483648   # 0x370a
        C_AND            R0, R1   # 0x3710
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3712
        MOV_P            R9, 1, R2, R0, R0   # 0x3716
        SETP_EQ_NP       P1, R0, R6, R2   # 0x371a
        MOV_P            R9, 1, R2, R0, R0   # 0x371e
        OR               R8, R9, R0, R0   # 0x3722
        MOVI48           R0, 2147483647   # 0x3726
        SEL              R0, 0, R0, R8, R0   # 0x372c
        MOV_P            R8, 1, R0, R0, R0   # 0x3730
        OR               R0, R6, R7, R0   # 0x3734
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x3738
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x373c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3740
        MOVI48           R0, 2147483647   # 0x3744
        MOV_P            R8, 2, R0, R0, R0   # 0x374a
        MOV_P            R8, 1, R0, R0, R0   # 0x374e
        MOV_P            R8, 0, R0, R0, R0   # 0x3752
        LD_LOCAL         R0, 28   # 0x3756
        ST_LOCAL         R0, 40   # 0x375a
        LD_LOCAL         R10, 24   # 0x375e
        C_MOV            R5, R4   # 0x3762
        MOVI48           R12, 8388607   # 0x3764
L376a:  LD_LOCAL         R0, 136   # 0x376a
        C_FMUL           R0, R8   # 0x376e
        ST_LOCAL         R0, 136   # 0x3770
        LD_LOCAL         R0, 132   # 0x3774
        C_FMUL           R0, R8   # 0x3778
        ST_LOCAL         R0, 132   # 0x377a
        LD_LOCAL         R0, 128   # 0x377e
        C_FMUL           R0, R8   # 0x3782
        ST_LOCAL         R0, 128   # 0x3784
        MOVI             R9, 0   # 0x3788
        MOVI48           R8, 1065353216   # 0x378c
        LD_LOCAL         R2, 100   # 0x3792
        LD_LOCAL         R3, 104   # 0x3796
        LD_LOCAL         R4, 108   # 0x379a
        LD_LOCAL         R11, 80   # 0x379e
        LD_LOCAL         R13, 84   # 0x37a2
        LD_LOCAL         R6, 64   # 0x37a6
        LD_LOCAL         R1, 116   # 0x37aa
L37ae:  LD_LOCAL         R7, 120   # 0x37ae
        LD_LOCAL         R0, 124   # 0x37b2
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x37b6
        BRA_PRED         0, L37c2   # 0x37ba
        MOVI             R9, 0   # 0x37be
L37c2:  LD_LOCAL         R0, 40   # 0x37c2
        ST_LOCAL         R0, 24   # 0x37c6
        ST_LOCAL         R10, 32   # 0x37ca
        ST_LOCAL         R5, 28   # 0x37ce
        MOVI48           R10, 8388608   # 0x37d2
L37d8:  ST_LOCAL         R6, 64   # 0x37d8
        ST_LOCAL         R13, 84   # 0x37dc
        ST_LOCAL         R11, 80   # 0x37e0
        C_FADD           R4, R7   # 0x37e4
        LD_LOCAL         R0, 36   # 0x37e6
        C_FADD           R3, R0   # 0x37ea
        C_FADD           R2, R1   # 0x37ec
        ORI              R0, R9, 4   # 0x37ee
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x37f2
        MOVI             R7, 0   # 0x37f6
        BRA_PRED         4, L3810   # 0x37fa
        LD_LOCAL         R0, 88   # 0x37fe
        C_ADDI           R0, 1   # 0x3802
        ST_LOCAL         R0, 88   # 0x3804
        SETP_NE_NPI      P0, R0, R0, 8   # 0x3808
        BRA_PRED         0, L08d6   # 0x380c
L3810:  MOVI             R0, 2   # 0x3810
        LD_GLOBAL        R0, R0, 36   # 0x3814
        MOVI             R1, 12   # 0x3818
        LD_LOCAL         R13, 156   # 0x381c
        MAD_ACC          R0, R13, R1   # 0x3820
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3822
        C_FADD           R4, R1   # 0x3826
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x3828
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x382c
        C_FADD           R3, R1   # 0x3830
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x3832
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3836
        C_FADD           R2, R1   # 0x383a
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x383c
        LD_LOCAL         R0, 168   # 0x3840
        C_ADD            R13, R0   # 0x3844
        LD_LOCAL         R2, 172   # 0x3846
        SETP_LT_NP       P0, R0, R13, R2   # 0x384a
        MOVI             R5, 1   # 0x384e
        BRA_PRED         0, L009a   # 0x3852
L3856:  LD_LOCAL         R0, 188   # 0x3856
        SETP_LT_NPI      P0, R0, R0, 2   # 0x385a
        BRA_PRED         0, L702a   # 0x385e
        MOVI             R4, 1   # 0x3862
        LD_LOCAL         R0, 176   # 0x3866
        CVT_F32_S32      R0, R0, R0, R0   # 0x386a
        ST_LOCAL         R0, 152   # 0x386e
        LD_LOCAL         R0, 164   # 0x3872
        CVT_F32_S32      R0, R0, R0, R0   # 0x3876
        ST_LOCAL         R0, 156   # 0x387a
        MOVI48           R5, 8388607   # 0x387e
        MOVI48           R8, 1065353216   # 0x3884
        MOVI48           R10, 864026624   # 0x388a
        MOVI             R0, 1   # 0x3890
        ST_LOCAL         R0, 180   # 0x3894
        LD_LOCAL         R1, 184   # 0x3898
L389c:  SETP_LE_NP       P0, R0, R2, R1   # 0x389c
        MOVI             R0, 0   # 0x38a0
        ST_LOCAL         R0, 40   # 0x38a4
        BRA_PRED         0, L6ffe   # 0x38a8
        MOVI             R0, 6271   # 0x38ac
        LD_LOCAL         R1, 180   # 0x38b0
        C_MUL_LO         R0, R1   # 0x38b4
        C_ADDI           R0, 1   # 0x38b6
        ST_LOCAL         R0, 176   # 0x38b8
        LD_LOCAL         R11, 184   # 0x38bc
        MOVI             R0, 0   # 0x38c0
        ST_LOCAL         R0, 40   # 0x38c4
L38c8:  LD_LOCAL         R6, 164   # 0x38c8
        SRAI             R0, R6, 31   # 0x38cc
        XOR              R1, R6, R0, R0   # 0x38d0
        SUB              R0, R1, R0, R0   # 0x38d4
        SRAI             R1, R11, 31   # 0x38d8
        XOR              R2, R11, R1, R0   # 0x38dc
        SUB              R1, R2, R1, R0   # 0x38e0
        RCP_U32          R2, R0, R0, R0   # 0x38e4
        MUL_LO           R3, R2, R0, R0   # 0x38e8
        C_NEG            R3, R3   # 0x38ec
        MUL_HI_U         R3, R2, R3, R0   # 0x38ee
        C_ADD            R2, R3   # 0x38f2
        MUL_HI_U         R2, R1, R2, R0   # 0x38f4
        MUL_LO           R3, R2, R0, R0   # 0x38f8
        C_SUB            R1, R3   # 0x38fc
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x38fe
        ADDI             R3, R2, 1   # 0x3902
        MOV_P            R2, 0, R3, R0, R0   # 0x3906
        SUB              R3, R1, R0, R0   # 0x390a
        MOV_P            R1, 0, R3, R0, R0   # 0x390e
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3912
        ADDI             R0, R2, 1   # 0x3916
        MOV_P            R2, 0, R0, R0, R0   # 0x391a
        XOR              R0, R11, R6, R0   # 0x391e
        SETP_LT_NPI      P0, R0, R0, 0   # 0x3922
        C_NEG            R0, R2   # 0x3926
        MOV_P            R2, 0, R0, R0, R0   # 0x3928
        MOVI             R0, 9781   # 0x392c
        LD_LOCAL         R1, 176   # 0x3930
        MADLO            R0, R11, R0, R1   # 0x3934
        SHRI             R1, R0, 16   # 0x3938
        C_XOR            R0, R1   # 0x393c
        XORI             R0, R0, 61   # 0x393e
        MULI             R0, R0, 9   # 0x3942
        SHRI             R1, R0, 4   # 0x3946
        C_XOR            R0, R1   # 0x394a
        MOVI48           R1, 668265261   # 0x394c
        C_MUL_LO         R0, R1   # 0x3952
        SHRI             R1, R0, 15   # 0x3954
        C_XOR            R0, R1   # 0x3958
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x395a
        SEL              R0, 0, R0, R4, R0   # 0x395e
        LD_LOCAL         R4, 152   # 0x3962
        FABS_F0          R1, R4, R0, R0   # 0x3966
        MOVI48           R3, 1266679808   # 0x396a
        C_FMUL           R1, R3   # 0x3970
        MOVI48           R3, 2147483647   # 0x3972
        C_AND            R4, R3   # 0x3978
        ST_LOCAL         R4, 12   # 0x397a
        MOVI48           R9, 2147483647   # 0x397e
        MOVI48           R13, 8388608   # 0x3984
        SETP_LT_U_NP     P0, R0, R4, R13   # 0x398a
        ST_PRED_LOCAL    1, 192   # 0x398e
        SEL              R1, 0, R1, R4, R0   # 0x3992
        ST_LOCAL         R1, 32   # 0x3996
        C_AND            R1, R5   # 0x399a
        OR               R14, R1, R8, R0   # 0x399c
        RCP_F32          R1, R14, R0, R0   # 0x39a0
        FNEG_F0          R7, R14, R0, R0   # 0x39a4
        MOVI48           R4, 1065353216   # 0x39a8
        FFMA_F0          R3, R7, R1, R4   # 0x39ae
        FFMA_ACC_F0      R1, R1, R3   # 0x39b2
        SHLI             R3, R0, 13   # 0x39b4
        C_XOR            R0, R3   # 0x39b8
        FFMA_F0          R3, R7, R1, R4   # 0x39ba
        FFMA_ACC_F0      R1, R1, R3   # 0x39be
        SHRI             R3, R0, 17   # 0x39c0
        C_XOR            R0, R3   # 0x39c4
        SHLI             R3, R0, 5   # 0x39c6
        C_XOR            R0, R3   # 0x39ca
        SHLI             R3, R0, 13   # 0x39cc
        C_XOR            R3, R0   # 0x39d0
        SHRI             R4, R3, 17   # 0x39d2
        C_XOR            R3, R4   # 0x39d6
        SHLI             R4, R3, 5   # 0x39d8
        C_XOR            R3, R4   # 0x39dc
        ST_LOCAL         R3, 136   # 0x39de
        SHRI             R3, R3, 8   # 0x39e2
        CVT_F32_U32      R3, R3, R0, R0   # 0x39e6
        C_FMUL           R3, R10   # 0x39ea
        CVT_F32_S32      R10, R2, R0, R0   # 0x39ec
        C_FADD           R10, R3   # 0x39f0
        ST_LOCAL         R10, 24   # 0x39f2
        FABS_F0          R3, R10, R0, R0   # 0x39f6
        MOVI48           R4, 1266679808   # 0x39fa
        C_FMUL           R3, R4   # 0x3a00
        AND              R12, R10, R9, R0   # 0x3a02
        ST_LOCAL         R12, 20   # 0x3a06
        SETP_LT_U_NP     P0, R0, R12, R13   # 0x3a0a
        ST_PRED_LOCAL    1, 204   # 0x3a0e
        SEL              R3, 0, R3, R12, R0   # 0x3a12
        ST_LOCAL         R3, 48   # 0x3a16
        C_AND            R3, R5   # 0x3a1a
        OR               R12, R3, R8, R0   # 0x3a1c
        FMUL             R3, R12, R1, R0   # 0x3a20
        FFMA_F0          R4, R7, R3, R12   # 0x3a24
        FFMA_F0          R1, R4, R1, R3   # 0x3a28
        LD_LOCAL         R10, 156   # 0x3a2c
        FABS_F0          R3, R10, R0, R0   # 0x3a30
        MOVI48           R4, 1266679808   # 0x3a34
        C_FMUL           R3, R4   # 0x3a3a
        C_AND            R9, R10   # 0x3a3c
        ST_LOCAL         R9, 16   # 0x3a3e
        MOVI48           R10, 2147483647   # 0x3a42
        SETP_LT_U_NP     P0, R0, R9, R13   # 0x3a48
        ST_PRED_LOCAL    1, 196   # 0x3a4c
        SEL              R3, 0, R3, R9, R0   # 0x3a50
        ST_LOCAL         R3, 36   # 0x3a54
        C_AND            R3, R5   # 0x3a58
        OR               R5, R3, R8, R0   # 0x3a5a
        RCP_F32          R3, R5, R0, R0   # 0x3a5e
        FNEG_F0          R8, R5, R0, R0   # 0x3a62
        MOVI48           R9, 1065353216   # 0x3a66
        FFMA_F0          R4, R8, R3, R9   # 0x3a6c
        FFMA_ACC_F0      R3, R3, R4   # 0x3a70
        FFMA_F0          R4, R8, R3, R9   # 0x3a72
        FFMA_ACC_F0      R3, R3, R4   # 0x3a76
        C_SHRI           R0, 8   # 0x3a78
        CVT_F32_U32      R0, R0, R0, R0   # 0x3a7a
        MOVI48           R4, 864026624   # 0x3a7e
        C_FMUL           R0, R4   # 0x3a84
        C_MUL_LO         R2, R6   # 0x3a86
        ST_LOCAL         R11, 160   # 0x3a88
        SUB              R2, R11, R2, R0   # 0x3a8c
        CVT_F32_S32      R4, R2, R0, R0   # 0x3a90
        C_FADD           R4, R0   # 0x3a94
        ST_LOCAL         R4, 28   # 0x3a96
        FABS_F0          R0, R4, R0, R0   # 0x3a9a
        MOVI48           R2, 1266679808   # 0x3a9e
        C_FMUL           R0, R2   # 0x3aa4
        AND              R9, R4, R10, R0   # 0x3aa6
        SETP_LT_U_NP     P0, R0, R9, R13   # 0x3aaa
        ST_PRED_LOCAL    1, 200   # 0x3aae
        SEL              R2, 0, R0, R9, R0   # 0x3ab2
        ST_LOCAL         R2, 44   # 0x3ab6
        MOVI48           R0, 8388607   # 0x3aba
        C_AND            R0, R2   # 0x3ac0
        MOVI48           R2, 1065353216   # 0x3ac2
        OR               R11, R0, R2, R0   # 0x3ac8
        FMUL             R0, R11, R3, R0   # 0x3acc
        FFMA_F0          R2, R8, R0, R11   # 0x3ad0
        FFMA_ACC_F0      R0, R2, R3   # 0x3ad4
        ADDI             R2, R1, -1   # 0x3ad6
        FSUB             R3, R1, R2, R0   # 0x3ada
        MOVI48           R6, 1056964608   # 0x3ade
        C_FMUL           R3, R6   # 0x3ae4
        FFMA_F0          R4, R7, R1, R12   # 0x3ae6
        FFMA_F0          R3, R14, R3, R4   # 0x3aea
        ANDI             R14, R1, 1   # 0x3aee
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3af2
        SEL              R14, 1, R2, R1, R0   # 0x3af6
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3afa
        SEL              R13, 0, R14, R1, R0   # 0x3afe
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3b02
        MOV_P            R13, 0, R2, R0, R0   # 0x3b06
        ADDI             R2, R0, -1   # 0x3b0a
        FSUB             R14, R0, R2, R0   # 0x3b0e
        C_FMUL           R14, R6   # 0x3b12
        FFMA_F0          R3, R8, R0, R11   # 0x3b14
        FFMA_F0          R5, R5, R14, R3   # 0x3b18
        ANDI             R14, R0, 1   # 0x3b1c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3b20
        SEL              R14, 0, R2, R0, R0   # 0x3b24
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x3b28
        SEL              R10, 2, R14, R0, R0   # 0x3b2c
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x3b30
        MOV_P            R10, 2, R2, R0, R0   # 0x3b34
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3b38
        SEL              R2, 2, R13, R1, R0   # 0x3b3c
        ADDI             R5, R1, 1   # 0x3b40
        FSUB             R1, R5, R1, R0   # 0x3b44
        SEL              R13, 1, R5, R2, R0   # 0x3b48
        C_FMUL           R1, R6   # 0x3b4c
        FFMA_F0          R1, R7, R1, R4   # 0x3b4e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3b52
        SEL              R13, 1, R13, R2, R0   # 0x3b56
        MOVI             R14, 0   # 0x3b5a
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x3b5e
        MOV_P            R13, 1, R5, R0, R0   # 0x3b62
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3b66
        SEL              R14, 1, R10, R0, R0   # 0x3b6a
        ADDI             R1, R0, 1   # 0x3b6e
        FSUB             R0, R1, R0, R0   # 0x3b72
        SEL              R5, 0, R1, R14, R0   # 0x3b76
        C_FMUL           R0, R6   # 0x3b7a
        FFMA_F0          R0, R8, R0, R3   # 0x3b7c
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3b80
        SEL              R5, 0, R5, R14, R0   # 0x3b84
        MOVI             R10, 0   # 0x3b88
        SETP_LT_F_NP     P0, R0, R10, R0   # 0x3b8c
        MOV_P            R5, 0, R1, R0, R0   # 0x3b90
        SETP_LT_F_NP     P0, R0, R10, R4   # 0x3b94
        MOV_P            R2, 0, R13, R0, R0   # 0x3b98
        SETP_LT_F_NP     P0, R0, R10, R3   # 0x3b9c
        MOV_P            R14, 0, R5, R0, R0   # 0x3ba0
        LD_LOCAL         R0, 32   # 0x3ba4
        SHRI             R0, R0, 23   # 0x3ba8
        MOVI             R6, 24   # 0x3bac
        LD_PRED_LOCAL    1, 192   # 0x3bb0
        SEL              R1, 0, R6, R10, R0   # 0x3bb4
        SUB              R0, R1, R0, R0   # 0x3bb8
        LD_LOCAL         R1, 48   # 0x3bbc
        SHRI             R1, R1, 23   # 0x3bc0
        LD_PRED_LOCAL    1, 204   # 0x3bc4
        SEL              R3, 0, R6, R10, R0   # 0x3bc8
        MOVI             R13, 0   # 0x3bcc
        C_SUB            R1, R3   # 0x3bd0
        C_ADD            R0, R1   # 0x3bd2
        SHRI             R1, R2, 23   # 0x3bd4
        C_ADD            R0, R1   # 0x3bd8
        FFMA_F0          R1, R7, R2, R12   # 0x3bda
        MOVI             R5, 1   # 0x3bde
        SUB              R3, R5, R0, R0   # 0x3be2
        SETP_LT_NP       P0, R0, R6, R3   # 0x3be6
        ST_PRED_LOCAL    1, 192   # 0x3bea
        MOV_P            R3, 0, R6, R0, R0   # 0x3bee
        ADDI             R4, R3, -1   # 0x3bf2
        SHL              R4, R5, R4, R0   # 0x3bf6
        C_SHL            R5, R3   # 0x3bfa
        ADDI             R5, R5, -1   # 0x3bfc
        MOVI48           R7, 8388607   # 0x3c00
        C_AND            R2, R7   # 0x3c06
        MOVI48           R6, 8388608   # 0x3c08
        OR               R7, R2, R6, R0   # 0x3c0e
        C_AND            R5, R7   # 0x3c12
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3c14
        ST_PRED_LOCAL    1, 204   # 0x3c18
        SETP_EQ_NP       P2, R0, R5, R4   # 0x3c1c
        C_SHR            R7, R3   # 0x3c20
        ANDI             R3, R7, 1   # 0x3c22
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3c26
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3c2a
        PAND             P0, 1, 0   # 0x3c2e
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x3c30
        POR              P0, 1, 0   # 0x3c34
        PAND             P0, 2, 0   # 0x3c36
        ADDI             R12, R0, -127   # 0x3c38
        SHLI             R0, R12, 23   # 0x3c3c
        C_OR             R0, R2   # 0x3c40
        LD_PRED_LOCAL    2, 200   # 0x3c42
        POR              P0, 1, 0   # 0x3c46
        ADDI_P           R7, 0, R7, 1   # 0x3c48
        LD_PRED_LOCAL    1, 192   # 0x3c4c
        MOV_P            R7, 0, R13, R0, R0   # 0x3c50
        MOVI48           R1, 1065353216   # 0x3c54
        C_ADD            R0, R1   # 0x3c5a
        MOVI48           R1, 4294967169   # 0x3c5c
        SETP_LT_NP       P0, R0, R1, R12   # 0x3c62
        MOV_P            R7, 0, R0, R0, R0   # 0x3c66
        LD_LOCAL         R0, 36   # 0x3c6a
        SHRI             R0, R0, 23   # 0x3c6e
        MOVI             R4, 24   # 0x3c72
        LD_PRED_LOCAL    1, 196   # 0x3c76
        SEL              R1, 0, R4, R13, R0   # 0x3c7a
        SUB              R0, R1, R0, R0   # 0x3c7e
        LD_LOCAL         R1, 44   # 0x3c82
        SHRI             R1, R1, 23   # 0x3c86
        LD_PRED_LOCAL    1, 200   # 0x3c8a
        SEL              R2, 0, R4, R13, R0   # 0x3c8e
        C_SUB            R1, R2   # 0x3c92
        C_ADD            R0, R1   # 0x3c94
        SHRI             R1, R14, 23   # 0x3c96
        C_ADD            R1, R0   # 0x3c9a
        FFMA_F0          R2, R8, R14, R11   # 0x3c9c
        MOVI             R5, 1   # 0x3ca0
        SUB              R0, R5, R1, R0   # 0x3ca4
        SETP_LT_NP       P0, R0, R4, R0   # 0x3ca8
        ST_PRED_LOCAL    1, 192   # 0x3cac
        MOV_P            R0, 0, R4, R0, R0   # 0x3cb0
        ADDI             R3, R0, -1   # 0x3cb4
        SHL              R3, R5, R3, R0   # 0x3cb8
        SHL              R4, R5, R0, R0   # 0x3cbc
        ADDI             R4, R4, -1   # 0x3cc0
        MOVI48           R5, 8388607   # 0x3cc4
        C_AND            R5, R14   # 0x3cca
        OR               R8, R5, R6, R0   # 0x3ccc
        C_AND            R4, R8   # 0x3cd0
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3cd2
        ST_PRED_LOCAL    1, 196   # 0x3cd6
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3cda
        SHR              R0, R8, R0, R0   # 0x3cde
        ANDI             R3, R0, 1   # 0x3ce2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3ce6
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3cea
        PAND             P0, 1, 0   # 0x3cee
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x3cf0
        POR              P0, 1, 0   # 0x3cf4
        PAND             P0, 2, 0   # 0x3cf6
        ADDI             R1, R1, -127   # 0x3cf8
        SHLI             R2, R1, 23   # 0x3cfc
        C_OR             R2, R5   # 0x3d00
        LD_PRED_LOCAL    2, 192   # 0x3d02
        POR              P0, 1, 0   # 0x3d06
        ADDI_P           R0, 0, R0, 1   # 0x3d08
        LD_PRED_LOCAL    1, 192   # 0x3d0c
        MOV_P            R0, 0, R13, R0, R0   # 0x3d10
        MOVI48           R3, 1065353216   # 0x3d14
        C_ADD            R2, R3   # 0x3d1a
        MOVI48           R3, 4294967169   # 0x3d1c
        SETP_LT_NP       P0, R0, R3, R1   # 0x3d22
        MOV_P            R0, 0, R2, R0, R0   # 0x3d26
        LD_LOCAL         R2, 152   # 0x3d2a
        LD_LOCAL         R3, 24   # 0x3d2e
        C_XOR            R2, R3   # 0x3d32
        MOVI             R3, 127   # 0x3d34
        SETP_LT_NP       P0, R0, R3, R12   # 0x3d38
        MOVI             R6, 127   # 0x3d3c
        MOVI48           R12, 2139095040   # 0x3d40
        MOV_P            R7, 0, R12, R0, R0   # 0x3d46
        LD_LOCAL         R5, 12   # 0x3d4a
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3d4e
        MOV_P            R7, 0, R13, R0, R0   # 0x3d52
        LD_LOCAL         R4, 20   # 0x3d56
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3d5a
        MOV_P            R7, 1, R13, R0, R0   # 0x3d5e
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3d62
        MOV_P            R7, 1, R12, R0, R0   # 0x3d66
        MOVI48           R3, 2147483648   # 0x3d6a
        C_AND            R2, R3   # 0x3d70
        MOVI48           R8, 2147483648   # 0x3d72
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3d78
        C_MOV            R3, R4   # 0x3d7c
        MOV_P            R7, 1, R12, R0, R0   # 0x3d7e
        OR               R4, R7, R2, R0   # 0x3d82
        MOVI48           R2, 2147483647   # 0x3d86
        SEL              R2, 0, R2, R4, R0   # 0x3d8c
        MOV_P            R4, 1, R2, R0, R0   # 0x3d90
        LD_LOCAL         R2, 156   # 0x3d94
        LD_LOCAL         R7, 28   # 0x3d98
        C_XOR            R2, R7   # 0x3d9c
        SETP_LT_NP       P0, R0, R6, R1   # 0x3d9e
        MOV_P            R0, 0, R12, R0, R0   # 0x3da2
        LD_LOCAL         R6, 16   # 0x3da6
        SETP_EQ_NP       P0, R0, R6, R12   # 0x3daa
        MOV_P            R0, 0, R13, R0, R0   # 0x3dae
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x3db2
        MOV_P            R0, 1, R13, R0, R0   # 0x3db6
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3dba
        MOV_P            R0, 1, R12, R0, R0   # 0x3dbe
        AND              R1, R2, R8, R0   # 0x3dc2
        SETP_EQ_NP       P1, R0, R9, R12   # 0x3dc6
        MOV_P            R0, 1, R12, R0, R0   # 0x3dca
        OR               R11, R0, R1, R0   # 0x3dce
        MOVI48           R1, 2147483647   # 0x3dd2
        SEL              R0, 0, R1, R11, R0   # 0x3dd8
        MOV_P            R11, 1, R0, R0, R0   # 0x3ddc
        OR               R0, R3, R5, R0   # 0x3de0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3de4
        MOV_P            R4, 0, R1, R0, R0   # 0x3de8
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3dec
        MOV_P            R4, 0, R1, R0, R0   # 0x3df0
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3df4
        MOV_P            R4, 0, R1, R0, R0   # 0x3df8
        OR               R0, R9, R6, R0   # 0x3dfc
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e00
        MOV_P            R11, 0, R1, R0, R0   # 0x3e04
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3e08
        MOV_P            R11, 0, R1, R0, R0   # 0x3e0c
        SETP_LT_U_NP     P0, R0, R12, R9   # 0x3e10
        MOV_P            R11, 0, R1, R0, R0   # 0x3e14
        C_FADD           R11, R11   # 0x3e18
        MOVI48           R0, 3212836864   # 0x3e1a
        C_FADD           R11, R0   # 0x3e20
        C_FADD           R4, R4   # 0x3e22
        MOVI48           R2, 1065353216   # 0x3e24
        FSUB             R14, R2, R4, R0   # 0x3e2a
        MOVI48           R0, 1056964608   # 0x3e2e
        C_FMUL           R14, R0   # 0x3e34
        C_FMUL           R11, R0   # 0x3e36
        MOVI48           R10, 1056964608   # 0x3e38
        FMUL             R0, R11, R11, R0   # 0x3e3e
        FFMA_F0          R1, R14, R14, R0   # 0x3e42
        C_FADD           R1, R2   # 0x3e46
        MOVI48           R7, 1266679808   # 0x3e48
        FMUL             R0, R1, R7, R0   # 0x3e4e
        MOVI48           R2, 8388608   # 0x3e52
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x3e58
        SEL              R0, 0, R0, R1, R0   # 0x3e5c
        MOVI             R2, 24   # 0x3e60
        SEL              R2, 0, R2, R13, R0   # 0x3e64
        SHRI             R3, R0, 23   # 0x3e68
        SUB              R2, R3, R2, R0   # 0x3e6c
        MOVI48           R3, 8388607   # 0x3e70
        C_AND            R0, R3   # 0x3e76
        ADDI             R2, R2, -127   # 0x3e78
        ANDI             R3, R2, 1   # 0x3e7c
        SHLI             R3, R3, 23   # 0x3e80
        C_OR             R0, R3   # 0x3e84
        MOVI48           R3, 1065353216   # 0x3e86
        C_ADD            R0, R3   # 0x3e8c
        RSQRT_F32        R3, R0, R0, R0   # 0x3e8e
        FMUL             R4, R0, R3, R0   # 0x3e92
        C_FMUL           R3, R10   # 0x3e96
        FNEG_F0          R5, R4, R0, R0   # 0x3e98
        FFMA_F0          R5, R5, R3, R10   # 0x3e9c
        FFMA_ACC_F0      R4, R4, R5   # 0x3ea0
        FNEG_F0          R6, R4, R0, R0   # 0x3ea2
        FFMA_ACC_F0      R0, R6, R4   # 0x3ea6
        FFMA_ACC_F0      R3, R3, R5   # 0x3ea8
        FFMA_F0          R0, R0, R3, R4   # 0x3eaa
        ANDI             R2, R2, 1022   # 0x3eae
        SHLI             R2, R2, 22   # 0x3eb2
        C_ADD            R0, R2   # 0x3eb6
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3eb8
        MOV_P            R0, 0, R1, R0, R0   # 0x3ebc
        MOVI48           R4, 2147483647   # 0x3ec0
        AND              R2, R1, R4, R0   # 0x3ec6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3eca
        MOV_P            R0, 0, R1, R0, R0   # 0x3ece
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3ed2
        SEL              R1, 0, R4, R0, R0   # 0x3ed6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3eda
        MOV_P            R0, 0, R1, R0, R0   # 0x3ede
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3ee2
        MOV_P            R0, 0, R4, R0, R0   # 0x3ee6
        AND              R1, R0, R4, R0   # 0x3eea
        FMUL             R2, R1, R7, R0   # 0x3eee
        MOVI48           R3, 8388608   # 0x3ef2
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3ef8
        SEL              R3, 0, R2, R1, R0   # 0x3efc
        MOVI48           R2, 8388607   # 0x3f00
        C_AND            R2, R3   # 0x3f06
        MOVI48           R4, 1065353216   # 0x3f08
        C_OR             R4, R2   # 0x3f0e
        RCP_F32          R5, R4, R0, R0   # 0x3f10
        FNEG_F0          R2, R4, R0, R0   # 0x3f14
        MOVI48           R8, 1065353216   # 0x3f18
        FFMA_F0          R6, R2, R5, R8   # 0x3f1e
        FFMA_ACC_F0      R5, R5, R6   # 0x3f22
        FFMA_F0          R6, R2, R5, R8   # 0x3f24
        FFMA_ACC_F0      R5, R5, R6   # 0x3f28
        FFMA_F0          R6, R2, R5, R8   # 0x3f2a
        FFMA_ACC_F0      R5, R6, R5   # 0x3f2e
        ADDI             R6, R5, -1   # 0x3f30
        FSUB             R7, R5, R6, R0   # 0x3f34
        C_FMUL           R7, R10   # 0x3f38
        FFMA_ACC_F0      R8, R2, R5   # 0x3f3a
        FFMA_F0          R4, R4, R7, R8   # 0x3f3c
        ANDI             R7, R5, 1   # 0x3f40
        SETP_NE_NPI      P1, R0, R7, 0   # 0x3f44
        SEL              R7, 1, R6, R5, R0   # 0x3f48
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x3f4c
        SEL              R7, 2, R7, R5, R0   # 0x3f50
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3f54
        MOV_P            R7, 2, R6, R0, R0   # 0x3f58
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x3f5c
        SEL              R4, 2, R7, R5, R0   # 0x3f60
        ADDI             R6, R5, 1   # 0x3f64
        FSUB             R5, R6, R5, R0   # 0x3f68
        C_FMUL           R5, R10   # 0x3f6c
        SEL              R7, 1, R6, R4, R0   # 0x3f6e
        FFMA_F0          R5, R2, R5, R8   # 0x3f72
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3f76
        SEL              R7, 1, R7, R4, R0   # 0x3f7a
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x3f7e
        MOV_P            R7, 1, R6, R0, R0   # 0x3f82
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x3f86
        MOV_P            R4, 1, R7, R0, R0   # 0x3f8a
        SHRI             R3, R3, 23   # 0x3f8e
        MOVI             R6, 24   # 0x3f92
        SEL              R5, 0, R6, R13, R0   # 0x3f96
        SUB              R3, R5, R3, R0   # 0x3f9a
        SHRI             R5, R4, 23   # 0x3f9e
        C_ADD            R5, R3   # 0x3fa2
        MOVI48           R3, 4294967170   # 0x3fa4
        C_SUB            R3, R5   # 0x3faa
        SETP_LT_NP       P0, R0, R6, R3   # 0x3fac
        ST_PRED_LOCAL    1, 192   # 0x3fb0
        MOVI             R6, 24   # 0x3fb4
        MOV_P            R3, 0, R6, R0, R0   # 0x3fb8
        ADDI             R6, R3, -1   # 0x3fbc
        MOVI             R7, 1   # 0x3fc0
        SHL              R6, R7, R6, R0   # 0x3fc4
        C_SHL            R7, R3   # 0x3fc8
        MOVI48           R8, 8388607   # 0x3fca
        C_AND            R8, R4   # 0x3fd0
        MOVI48           R9, 8388608   # 0x3fd2
        C_OR             R9, R8   # 0x3fd8
        SHR              R3, R9, R3, R0   # 0x3fda
        ADDI             R7, R7, -1   # 0x3fde
        C_AND            R7, R9   # 0x3fe2
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x3fe4
        ST_PRED_LOCAL    1, 196   # 0x3fe8
        SETP_EQ_NP       P2, R0, R7, R6   # 0x3fec
        SHLI             R6, R5, 23   # 0x3ff0
        C_OR             R6, R8   # 0x3ff4
        MOVI48           R8, 1065353216   # 0x3ff6
        MOVI48           R7, 1065353216   # 0x3ffc
        ST_LOCAL         R7, 124   # 0x4002
        FFMA_F0          R2, R2, R4, R7   # 0x4006
        ANDI             R4, R3, 1   # 0x400a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x400e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4012
        PAND             P0, 1, 0   # 0x4016
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x4018
        POR              P0, 1, 0   # 0x401c
        PAND             P0, 2, 0   # 0x401e
        ADD              R2, R6, R8, R0   # 0x4020
        LD_PRED_LOCAL    2, 192   # 0x4024
        POR              P0, 1, 0   # 0x4028
        ADDI_P           R3, 0, R3, 1   # 0x402a
        LD_PRED_LOCAL    1, 192   # 0x402e
        MOV_P            R3, 0, R13, R0, R0   # 0x4032
        MOVI48           R4, 4294967169   # 0x4036
        SETP_LT_NP       P0, R0, R4, R5   # 0x403c
        MOV_P            R3, 0, R2, R0, R0   # 0x4040
        MOVI             R2, 127   # 0x4044
        SETP_LT_NP       P0, R0, R2, R5   # 0x4048
        MOVI48           R5, 8388607   # 0x404c
        MOV_P            R3, 0, R12, R0, R0   # 0x4052
        SETP_EQ_NP       P0, R0, R1, R12   # 0x4056
        MOV_P            R3, 0, R13, R0, R0   # 0x405a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x405e
        MOV_P            R3, 0, R12, R0, R0   # 0x4062
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x4066
        MOVI48           R1, 2147483648   # 0x406a
        C_AND            R0, R1   # 0x4070
        OR               R1, R3, R0, R0   # 0x4072
        MOVI48           R0, 2147483647   # 0x4076
        MOV_P            R1, 0, R0, R0, R0   # 0x407c
        MOVI48           R0, 1080452710   # 0x4080
        ST_LOCAL         R0, 12   # 0x4086
        C_FMUL           R14, R1   # 0x408a
        C_FMUL           R11, R1   # 0x408c
        ST_LOCAL         R11, 24   # 0x408e
        FNEG_F0          R0, R1, R0, R0   # 0x4092
        ST_LOCAL         R0, 28   # 0x4096
        MOVI48           R1, 2147483647   # 0x409a
        MOVI             R2, 0   # 0x40a0
        MOVI             R3, 0   # 0x40a4
        MOVI             R4, 0   # 0x40a8
        MOVI             R0, 0   # 0x40ac
        ST_LOCAL         R0, 16   # 0x40b0
        ST_LOCAL         R0, 20   # 0x40b4
        MOVI48           R0, 1065353216   # 0x40b8
        ST_LOCAL         R0, 128   # 0x40be
        ST_LOCAL         R0, 132   # 0x40c2
        MOVI             R0, 0   # 0x40c6
        ST_LOCAL         R0, 88   # 0x40ca
L40ce:  ST_LOCAL         R14, 32   # 0x40ce
        ST_LOCAL         R4, 108   # 0x40d2
        ST_LOCAL         R3, 104   # 0x40d6
        ST_LOCAL         R2, 100   # 0x40da
        FABS_F0          R2, R14, R0, R0   # 0x40de
        MOVI48           R0, 1266679808   # 0x40e2
        C_FMUL           R2, R0   # 0x40e8
        AND              R3, R14, R1, R0   # 0x40ea
        ST_LOCAL         R3, 68   # 0x40ee
        MOVI48           R12, 2147483647   # 0x40f2
        MOVI48           R1, 8388608   # 0x40f8
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x40fe
        ST_PRED_LOCAL    1, 196   # 0x4102
        ST_LOCAL         R2, 116   # 0x4106
        SEL              R1, 0, R2, R3, R0   # 0x410a
        ST_LOCAL         R1, 48   # 0x410e
        C_AND            R1, R5   # 0x4112
        C_OR             R1, R8   # 0x4114
        RCP_F32          R2, R1, R0, R0   # 0x4116
        MOVI48           R4, 8388608   # 0x411a
        FNEG_F0          R13, R1, R0, R0   # 0x4120
        FFMA_F0          R3, R13, R2, R8   # 0x4124
        FFMA_ACC_F0      R2, R2, R3   # 0x4128
        FFMA_F0          R3, R13, R2, R8   # 0x412a
        FFMA_ACC_F0      R2, R2, R3   # 0x412e
        FFMA_F0          R3, R13, R2, R8   # 0x4130
        FFMA_ACC_F0      R2, R3, R2   # 0x4134
        ADDI             R3, R2, -1   # 0x4136
        FSUB             R6, R2, R3, R0   # 0x413a
        MOVI48           R5, 1056964608   # 0x413e
        C_FMUL           R6, R5   # 0x4144
        MOVI48           R11, 8388607   # 0x4146
        FFMA_F0          R7, R13, R2, R8   # 0x414c
        FFMA_F0          R1, R1, R6, R7   # 0x4150
        ANDI             R6, R2, 1   # 0x4154
        SETP_NE_NPI      P0, R0, R6, 0   # 0x4158
        SEL              R6, 0, R3, R2, R0   # 0x415c
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4160
        SEL              R6, 1, R6, R2, R0   # 0x4164
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x4168
        MOV_P            R6, 1, R3, R0, R0   # 0x416c
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x4170
        SEL              R6, 1, R6, R2, R0   # 0x4174
        ADDI             R1, R2, 1   # 0x4178
        FSUB             R2, R1, R2, R0   # 0x417c
        SEL              R3, 0, R1, R6, R0   # 0x4180
        C_FMUL           R2, R5   # 0x4184
        MOVI48           R8, 1056964608   # 0x4186
        FFMA_F0          R2, R13, R2, R7   # 0x418c
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x4190
        SEL              R10, 0, R3, R6, R0   # 0x4194
        MOVI             R3, 0   # 0x4198
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x419c
        MOV_P            R10, 0, R1, R0, R0   # 0x41a0
        LD_LOCAL         R1, 24   # 0x41a4
        ST_LOCAL         R1, 24   # 0x41a8
        FABS_F0          R2, R1, R0, R0   # 0x41ac
        C_FMUL           R2, R0   # 0x41b0
        AND              R3, R1, R12, R0   # 0x41b2
        ST_LOCAL         R3, 72   # 0x41b6
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x41ba
        ST_PRED_LOCAL    1, 192   # 0x41be
        MOVI48           R5, 1065353216   # 0x41c2
        ST_LOCAL         R2, 120   # 0x41c8
        SEL              R1, 0, R2, R3, R0   # 0x41cc
        ST_LOCAL         R1, 44   # 0x41d0
        C_AND            R1, R11   # 0x41d4
        MOVI48           R14, 8388607   # 0x41d6
        C_OR             R1, R5   # 0x41dc
        RCP_F32          R2, R1, R0, R0   # 0x41de
        FNEG_F0          R4, R1, R0, R0   # 0x41e2
        FFMA_F0          R3, R4, R2, R5   # 0x41e6
        FFMA_ACC_F0      R2, R2, R3   # 0x41ea
        FFMA_F0          R3, R4, R2, R5   # 0x41ec
        FFMA_ACC_F0      R2, R2, R3   # 0x41f0
        FFMA_F0          R3, R4, R2, R5   # 0x41f2
        ST_LOCAL         R4, 36   # 0x41f6
        FFMA_F0          R12, R3, R2, R2   # 0x41fa
        ADDI             R9, R12, -1   # 0x41fe
        FSUB             R2, R12, R9, R0   # 0x4202
        C_FMUL           R2, R8   # 0x4206
        FFMA_F0          R3, R4, R12, R5   # 0x4208
        FFMA_F0          R1, R1, R2, R3   # 0x420c
        ANDI             R2, R12, 1   # 0x4210
        SETP_NE_NPI      P1, R0, R2, 0   # 0x4214
        SEL              R2, 1, R9, R12, R0   # 0x4218
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x421c
        SEL              R2, 0, R2, R12, R0   # 0x4220
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x4224
        MOV_P            R2, 0, R9, R0, R0   # 0x4228
        LD_LOCAL         R1, 28   # 0x422c
        ST_LOCAL         R1, 28   # 0x4230
        FABS_F0          R4, R1, R0, R0   # 0x4234
        C_FMUL           R4, R0   # 0x4238
        MOVI48           R0, 2147483647   # 0x423a
        C_AND            R0, R1   # 0x4240
        ST_LOCAL         R0, 64   # 0x4242
        MOVI48           R1, 8388608   # 0x4246
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x424c
        ST_PRED_LOCAL    1, 200   # 0x4250
        ST_LOCAL         R4, 112   # 0x4254
        SEL              R0, 0, R4, R0, R0   # 0x4258
        ST_LOCAL         R0, 52   # 0x425c
        AND              R1, R0, R14, R0   # 0x4260
        OR               R9, R1, R5, R0   # 0x4264
        RCP_F32          R1, R9, R0, R0   # 0x4268
        FNEG_F0          R11, R9, R0, R0   # 0x426c
        FFMA_F0          R14, R11, R1, R5   # 0x4270
        FFMA_ACC_F0      R1, R1, R14   # 0x4274
        FFMA_F0          R14, R11, R1, R5   # 0x4276
        FFMA_ACC_F0      R1, R1, R14   # 0x427a
        FFMA_F0          R14, R11, R1, R5   # 0x427c
        FFMA_F0          R14, R14, R1, R1   # 0x4280
        ADDI             R0, R14, -1   # 0x4284
        MOVI48           R1, 1065353216   # 0x4288
        FSUB             R8, R14, R0, R0   # 0x428e
        MOVI48           R4, 1056964608   # 0x4292
        C_FMUL           R8, R4   # 0x4298
        FFMA_ACC_F0      R1, R11, R14   # 0x429a
        FFMA_F0          R8, R9, R8, R1   # 0x429c
        ANDI             R9, R14, 1   # 0x42a0
        SETP_NE_NPI      P0, R0, R9, 0   # 0x42a4
        SEL              R9, 0, R0, R14, R0   # 0x42a8
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x42ac
        SEL              R4, 2, R9, R14, R0   # 0x42b0
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x42b4
        MOV_P            R4, 2, R0, R0, R0   # 0x42b8
        MOVI             R0, 0   # 0x42bc
        SETP_LT_F_NP     P2, R0, R0, R7   # 0x42c0
        MOV_P            R6, 2, R10, R0, R0   # 0x42c4
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x42c8
        SEL              R10, 2, R2, R12, R0   # 0x42cc
        ADDI             R0, R12, 1   # 0x42d0
        FSUB             R2, R0, R12, R0   # 0x42d4
        SEL              R5, 1, R0, R10, R0   # 0x42d8
        MOVI48           R9, 1056964608   # 0x42dc
        C_FMUL           R2, R9   # 0x42e2
        LD_LOCAL         R7, 36   # 0x42e4
        FFMA_F0          R2, R7, R2, R3   # 0x42e8
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x42ec
        SEL              R8, 1, R5, R10, R0   # 0x42f0
        MOVI             R5, 0   # 0x42f4
        SETP_LT_F_NP     P1, R0, R5, R2   # 0x42f8
        MOV_P            R8, 1, R0, R0, R0   # 0x42fc
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x4300
        SEL              R5, 1, R4, R14, R0   # 0x4304
        ADDI             R0, R14, 1   # 0x4308
        FSUB             R2, R0, R14, R0   # 0x430c
        C_FMUL           R2, R9   # 0x4310
        SEL              R4, 0, R0, R5, R0   # 0x4312
        FFMA_F0          R2, R11, R2, R1   # 0x4316
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x431a
        SEL              R4, 0, R4, R5, R0   # 0x431e
        MOVI             R7, 0   # 0x4322
        SETP_LT_F_NP     P0, R0, R7, R2   # 0x4326
        MOV_P            R4, 0, R0, R0, R0   # 0x432a
        SETP_LT_F_NP     P0, R0, R7, R1   # 0x432e
        MOV_P            R5, 0, R4, R0, R0   # 0x4332
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x4336
        MOV_P            R10, 0, R8, R0, R0   # 0x433a
        LD_LOCAL         R0, 48   # 0x433e
        SHRI             R0, R0, 23   # 0x4342
        MOVI             R4, 0   # 0x4346
        MOVI             R12, 24   # 0x434a
        LD_PRED_LOCAL    1, 196   # 0x434e
        SEL              R1, 0, R12, R4, R0   # 0x4352
        SUB              R0, R1, R0, R0   # 0x4356
        SHRI             R1, R6, 23   # 0x435a
        C_ADD            R1, R0   # 0x435e
        MOVI48           R0, 4294967170   # 0x4360
        C_SUB            R0, R1   # 0x4366
        SETP_LT_NP       P0, R0, R12, R0   # 0x4368
        ST_PRED_LOCAL    1, 196   # 0x436c
        MOV_P            R0, 0, R12, R0, R0   # 0x4370
        MOVI             R7, 1   # 0x4374
        SHL              R2, R7, R0, R0   # 0x4378
        ADDI             R2, R2, -1   # 0x437c
        MOVI48           R3, 1065353216   # 0x4380
        FFMA_F0          R8, R13, R6, R3   # 0x4386
        MOVI48           R3, 8388607   # 0x438a
        C_AND            R6, R3   # 0x4390
        MOVI48           R14, 8388608   # 0x4392
        OR               R3, R6, R14, R0   # 0x4398
        C_AND            R2, R3   # 0x439c
        C_SHR            R3, R0   # 0x439e
        ADDI             R0, R0, -1   # 0x43a0
        SHL              R0, R7, R0, R0   # 0x43a4
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x43a8
        ST_PRED_LOCAL    1, 204   # 0x43ac
        SETP_EQ_NP       P1, R0, R2, R0   # 0x43b0
        SHLI             R0, R1, 23   # 0x43b4
        C_OR             R0, R6   # 0x43b8
        ANDI             R2, R3, 1   # 0x43ba
        SETP_NE_NPI      P0, R0, R2, 0   # 0x43be
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x43c2
        PAND             P0, 2, 0   # 0x43c6
        MOVI             R2, 0   # 0x43c8
        SETP_LT_F_NP     P2, R0, R2, R8   # 0x43cc
        POR              P0, 2, 0   # 0x43d0
        PAND             P0, 1, 0   # 0x43d2
        LD_PRED_LOCAL    2, 200   # 0x43d4
        POR              P0, 1, 0   # 0x43d8
        ADDI_P           R3, 0, R3, 1   # 0x43da
        LD_PRED_LOCAL    1, 196   # 0x43de
        MOV_P            R3, 0, R4, R0, R0   # 0x43e2
        MOVI48           R6, 1065353216   # 0x43e6
        C_ADD            R0, R6   # 0x43ec
        MOVI48           R2, 4294967169   # 0x43ee
        SETP_LT_NP       P0, R0, R2, R1   # 0x43f4
        MOV_P            R3, 0, R0, R0, R0   # 0x43f8
        LD_LOCAL         R0, 52   # 0x43fc
        SHRI             R0, R0, 23   # 0x4400
        LD_PRED_LOCAL    1, 200   # 0x4404
        SEL              R2, 0, R12, R4, R0   # 0x4408
        SUB              R0, R2, R0, R0   # 0x440c
        SHRI             R2, R5, 23   # 0x4410
        ADD              R13, R2, R0, R0   # 0x4414
        MOVI48           R0, 4294967170   # 0x4418
        C_SUB            R0, R13   # 0x441e
        SETP_LT_NP       P0, R0, R12, R0   # 0x4420
        ST_PRED_LOCAL    1, 196   # 0x4424
        MOV_P            R0, 0, R12, R0, R0   # 0x4428
        SHL              R2, R7, R0, R0   # 0x442c
        ADDI             R2, R2, -1   # 0x4430
        FFMA_F0          R8, R11, R5, R6   # 0x4434
        MOVI48           R11, 8388607   # 0x4438
        C_AND            R5, R11   # 0x443e
        OR               R6, R5, R14, R0   # 0x4440
        C_AND            R2, R6   # 0x4444
        C_SHR            R6, R0   # 0x4446
        ADDI             R0, R0, -1   # 0x4448
        SHL              R0, R7, R0, R0   # 0x444c
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x4450
        ST_PRED_LOCAL    1, 200   # 0x4454
        SETP_EQ_NP       P2, R0, R2, R0   # 0x4458
        SHLI             R0, R13, 23   # 0x445c
        C_OR             R0, R5   # 0x4460
        ANDI             R2, R6, 1   # 0x4462
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4466
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x446a
        PAND             P0, 1, 0   # 0x446e
        MOVI             R2, 0   # 0x4470
        SETP_LT_F_NP     P1, R0, R2, R8   # 0x4474
        POR              P0, 1, 0   # 0x4478
        PAND             P0, 2, 0   # 0x447a
        LD_PRED_LOCAL    2, 196   # 0x447c
        POR              P0, 1, 0   # 0x4480
        ADDI_P           R6, 0, R6, 1   # 0x4482
        LD_PRED_LOCAL    1, 196   # 0x4486
        MOV_P            R6, 0, R4, R0, R0   # 0x448a
        MOVI48           R8, 1065353216   # 0x448e
        C_ADD            R0, R8   # 0x4494
        MOVI48           R2, 4294967169   # 0x4496
        SETP_LT_NP       P0, R0, R2, R13   # 0x449c
        MOV_P            R6, 0, R0, R0, R0   # 0x44a0
        LD_LOCAL         R0, 44   # 0x44a4
        SHRI             R0, R0, 23   # 0x44a8
        LD_PRED_LOCAL    1, 192   # 0x44ac
        SEL              R2, 0, R12, R4, R0   # 0x44b0
        SUB              R0, R2, R0, R0   # 0x44b4
        SHRI             R2, R10, 23   # 0x44b8
        ADD              R5, R2, R0, R0   # 0x44bc
        MOVI48           R0, 4294967170   # 0x44c0
        C_SUB            R0, R5   # 0x44c6
        SETP_LT_NP       P0, R0, R12, R0   # 0x44c8
        ST_PRED_LOCAL    1, 192   # 0x44cc
        MOV_P            R0, 0, R12, R0, R0   # 0x44d0
        LD_LOCAL         R2, 36   # 0x44d4
        FFMA_ACC_F0      R8, R2, R10   # 0x44d8
        MOVI48           R14, 1065353216   # 0x44da
        AND              R9, R10, R11, R0   # 0x44e0
        ADDI             R2, R0, -1   # 0x44e4
        SHL              R10, R7, R2, R0   # 0x44e8
        SHL              R11, R7, R0, R0   # 0x44ec
        MOVI48           R2, 8388608   # 0x44f0
        OR               R12, R9, R2, R0   # 0x44f6
        SHR              R2, R12, R0, R0   # 0x44fa
        ADDI             R0, R11, -1   # 0x44fe
        C_AND            R0, R12   # 0x4502
        SETP_LT_U_NP     P0, R0, R10, R0   # 0x4504
        ST_PRED_LOCAL    1, 196   # 0x4508
        SETP_EQ_NP       P0, R0, R0, R10   # 0x450c
        ST_PRED_LOCAL    1, 200   # 0x4510
        LD_LOCAL         R10, 32   # 0x4514
        SHLI             R0, R5, 23   # 0x4518
        C_OR             R0, R9   # 0x451c
        ANDI             R9, R2, 1   # 0x451e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x4522
        MOVI             R7, 0   # 0x4526
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x452a
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x452e
        PAND             P0, 2, 0   # 0x4532
        POR              P0, 1, 0   # 0x4534
        LD_PRED_LOCAL    2, 196   # 0x4536
        PAND             P0, 1, 0   # 0x453a
        C_ADD            R0, R14   # 0x453c
        LD_PRED_LOCAL    2, 192   # 0x453e
        POR              P0, 1, 0   # 0x4542
        ADDI_P           R2, 0, R2, 1   # 0x4544
        LD_PRED_LOCAL    1, 192   # 0x4548
        MOV_P            R2, 0, R4, R0, R0   # 0x454c
        MOVI48           R7, 4294967169   # 0x4550
        SETP_LT_NP       P0, R0, R7, R5   # 0x4556
        MOV_P            R2, 0, R0, R0, R0   # 0x455a
        MOVI             R7, 127   # 0x455e
        SETP_LT_NP       P0, R0, R7, R1   # 0x4562
        SETP_LT_NP       P1, R0, R7, R13   # 0x4566
        SETP_LT_NP       P2, R0, R7, R5   # 0x456a
        MOVI48           R1, 2139095040   # 0x456e
        MOV_P            R2, 2, R1, R0, R0   # 0x4574
        MOV_P            R6, 1, R1, R0, R0   # 0x4578
        LD_LOCAL         R8, 64   # 0x457c
        SETP_EQ_NP       P1, R0, R8, R1   # 0x4580
        MOV_P            R6, 1, R4, R0, R0   # 0x4584
        LD_LOCAL         R7, 72   # 0x4588
        SETP_EQ_NP       P1, R0, R7, R1   # 0x458c
        MOV_P            R2, 1, R4, R0, R0   # 0x4590
        MOV_P            R3, 0, R1, R0, R0   # 0x4594
        LD_LOCAL         R5, 68   # 0x4598
        SETP_EQ_NP       P0, R0, R5, R1   # 0x459c
        MOV_P            R3, 0, R4, R0, R0   # 0x45a0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x45a4
        MOV_P            R3, 0, R1, R0, R0   # 0x45a8
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x45ac
        MOV_P            R2, 0, R1, R0, R0   # 0x45b0
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x45b4
        MOV_P            R6, 0, R1, R0, R0   # 0x45b8
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x45bc
        SETP_LT_U_NP     P1, R0, R1, R5   # 0x45c0
        C_MOV            R0, R8   # 0x45c4
        SETP_LT_U_NP     P2, R0, R1, R0   # 0x45c6
        MOVI48           R5, 2147483648   # 0x45ca
        AND              R0, R10, R5, R0   # 0x45d0
        LD_LOCAL         R1, 24   # 0x45d4
        C_AND            R1, R5   # 0x45d8
        LD_LOCAL         R7, 28   # 0x45da
        C_AND            R5, R7   # 0x45de
        C_OR             R5, R6   # 0x45e0
        MOVI48           R6, 2147483647   # 0x45e2
        MOV_P            R5, 2, R6, R0, R0   # 0x45e8
        ST_LOCAL         R5, 48   # 0x45ec
        C_OR             R2, R1   # 0x45f0
        OR               R1, R3, R0, R0   # 0x45f2
        MOVI             R3, 0   # 0x45f6
        MOV_P            R1, 1, R6, R0, R0   # 0x45fa
        MOVI48           R0, 2147483647   # 0x45fe
        MOV_P            R2, 0, R0, R0, R0   # 0x4604
        ST_LOCAL         R2, 52   # 0x4608
        MOVI48           R0, 4294967295   # 0x460c
        ST_LOCAL         R0, 44   # 0x4612
        MOVI48           R0, 1900671690   # 0x4616
        ST_LOCAL         R0, 36   # 0x461c
        MOVI             R11, 0   # 0x4620
        MOVI             R6, 2   # 0x4624
L4628:  LD_GLOBAL        R13, R6, 28   # 0x4628
        MULI             R9, R4, 24   # 0x462c
        ADDI             R0, R9, 2816   # 0x4630
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4634
        LD_LOCAL         R2, 20   # 0x4638
        FSUB             R5, R0, R2, R0   # 0x463c
        ADDI             R0, R9, 2828   # 0x4640
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4644
        FSUB             R2, R0, R2, R0   # 0x4648
        LD_LOCAL         R0, 52   # 0x464c
        C_FMUL           R2, R0   # 0x4650
        C_FMUL           R5, R0   # 0x4652
        SETP_LT_F_NP     P0, R0, R5, R2   # 0x4654
        ST_PRED_LOCAL    1, 192   # 0x4658
        SEL              R0, 0, R2, R5, R0   # 0x465c
        LD_LOCAL         R7, 36   # 0x4660
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x4664
        SEL              R12, 1, R0, R7, R0   # 0x4668
        ADDI             R0, R9, 2820   # 0x466c
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4670
        LD_LOCAL         R7, 16   # 0x4674
        FSUB             R0, R0, R7, R0   # 0x4678
        ADDI             R8, R9, 2832   # 0x467c
        LD_GLOBAL_IDX    R8, R13, R8, 0, 0   # 0x4680
        FSUB             R14, R8, R7, R0   # 0x4684
        C_FMUL           R14, R1   # 0x4688
        C_FMUL           R0, R1   # 0x468a
        SETP_LT_F_NP     P1, R0, R0, R14   # 0x468c
        SEL              R8, 1, R14, R0, R0   # 0x4690
        SETP_LT_F_NP     P2, R0, R8, R12   # 0x4694
        MOV_P            R12, 2, R8, R0, R0   # 0x4698
        ADDI             R7, R9, 2836   # 0x469c
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x46a0
        ADDI             R8, R9, 2824   # 0x46a4
        LD_GLOBAL_IDX    R8, R13, R8, 0, 0   # 0x46a8
        LD_LOCAL         R9, 12   # 0x46ac
        FSUB             R8, R8, R9, R0   # 0x46b0
        FSUB             R7, R7, R9, R0   # 0x46b4
        LD_LOCAL         R9, 48   # 0x46b8
        C_FMUL           R7, R9   # 0x46bc
        C_FMUL           R8, R9   # 0x46be
        SETP_LT_F_NP     P2, R0, R8, R7   # 0x46c0
        SEL              R9, 2, R7, R8, R0   # 0x46c4
        SETP_LT_F_NP     P0, R0, R9, R12   # 0x46c8
        MOV_P            R12, 0, R9, R0, R0   # 0x46cc
        MOV_P            R14, 1, R0, R0, R0   # 0x46d0
        LD_PRED_LOCAL    1, 192   # 0x46d4
        MOV_P            R2, 0, R5, R0, R0   # 0x46d8
        C_FMAX           R2, R3   # 0x46dc
        SETP_LT_F_NP     P0, R0, R2, R14   # 0x46de
        MOV_P            R2, 0, R14, R0, R0   # 0x46e2
        MOV_P            R7, 2, R8, R0, R0   # 0x46e6
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x46ea
        MOV_P            R2, 0, R7, R0, R0   # 0x46ee
        SETP_LE_F_NP     P0, R0, R2, R12   # 0x46f2
        LD_LOCAL         R0, 40   # 0x46f6
        C_ADDI           R0, 1   # 0x46fa
        ST_LOCAL         R0, 40   # 0x46fc
        BRA_PRED         4, L49e0   # 0x4700
        MOVI             R0, 32   # 0x4704
        SUB              R5, R0, R4, R0   # 0x4708
        MOVI48           R7, 321332815   # 0x470c
        SHL              R0, R7, R5, R0   # 0x4712
        MOVI48           R8, 642665631   # 0x4716
        SHR              R2, R8, R4, R0   # 0x471c
        C_OR             R0, R2   # 0x4720
        ADDI             R9, R4, -32   # 0x4722
        SHR              R2, R7, R9, R0   # 0x4726
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x472a
        MOV_P            R2, 0, R0, R0, R0   # 0x472e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4732
        MOV_P            R2, 0, R8, R0, R0   # 0x4736
        LD_GLOBAL        R0, R6, 28   # 0x473a
        SHLI             R12, R4, 3   # 0x473e
        ADDI48           R7, R12, 4328   # 0x4742
        LD_GLOBAL_IDX    R13, R0, R7, 0, 0   # 0x4748
        C_ANDI           R2, 1   # 0x474c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x474e
        BRA_PRED         0, L4908   # 0x4752
        MOVI48           R7, 1826150832   # 0x4756
        SHL              R0, R7, R5, R0   # 0x475c
        MOVI48           R8, 3652301664   # 0x4760
        SHR              R5, R8, R4, R0   # 0x4766
        C_OR             R0, R5   # 0x476a
        C_SHR            R7, R9   # 0x476c
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x476e
        MOV_P            R7, 0, R0, R0, R0   # 0x4772
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4776
        MOV_P            R7, 0, R8, R0, R0   # 0x477a
        LD_GLOBAL        R0, R6, 28   # 0x477e
        ADDI48           R5, R12, 4332   # 0x4782
        LD_GLOBAL_IDX    R5, R0, R5, 0, 0   # 0x4788
        ANDI             R0, R7, 1   # 0x478c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x4790
        BRA_PRED         4, L49ca   # 0x4794
        C_ADD            R5, R13   # 0x4798
L479a:  MULI             R0, R13, 40   # 0x479a
        LD_GLOBAL        R7, R6, 28   # 0x479e
        LD_GLOBAL_IDX    R8, R7, R0, 0, 4   # 0x47a2
        LD_LOCAL         R9, 16   # 0x47a6
        FSUB             R8, R9, R8, R0   # 0x47aa
        LD_GLOBAL_IDX    R9, R7, R0, 0, 0   # 0x47ae
        LD_LOCAL         R10, 20   # 0x47b2
        FSUB             R9, R10, R9, R0   # 0x47b6
        LD_LOCAL         R10, 24   # 0x47ba
        FMUL             R12, R10, R9, R0   # 0x47be
        LD_LOCAL         R10, 32   # 0x47c2
        FFMA_ACC_F0      R12, R8, R10   # 0x47c6
        LD_GLOBAL_IDX    R14, R7, R0, 0, 8   # 0x47c8
        LD_LOCAL         R10, 12   # 0x47cc
        FSUB             R14, R10, R14, R0   # 0x47d0
        LD_LOCAL         R10, 28   # 0x47d4
        FFMA_ACC_F0      R12, R14, R10   # 0x47d8
        C_FMUL           R9, R9   # 0x47da
        FFMA_F0          R8, R8, R8, R9   # 0x47dc
        FFMA_ACC_F0      R8, R14, R14   # 0x47e0
        LD_GLOBAL_IDX    R0, R7, R0, 0, 12   # 0x47e2
        FNEG_F0          R7, R0, R0, R0   # 0x47e6
        FFMA_F0          R0, R0, R7, R8   # 0x47ea
        FNEG_F0          R0, R0, R0, R0   # 0x47ee
        FFMA_F0          R14, R12, R12, R0   # 0x47f2
        SETP_LT_F_NP     P0, R0, R3, R14   # 0x47f6
        BRA_PRED         4, L48fa   # 0x47fa
        MOVI48           R0, 8388608   # 0x47fe
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4804
        MOVI             R0, 24   # 0x4808
        SEL              R0, 0, R0, R3, R0   # 0x480c
        MOVI48           R3, 1266679808   # 0x4810
        FMUL             R7, R14, R3, R0   # 0x4816
        SEL              R7, 0, R7, R14, R0   # 0x481a
        MOVI48           R3, 8388607   # 0x481e
        AND              R8, R7, R3, R0   # 0x4824
        SHRI             R7, R7, 23   # 0x4828
        SUB              R0, R7, R0, R0   # 0x482c
        ADDI             R0, R0, -127   # 0x4830
        ANDI             R7, R0, 1   # 0x4834
        SHLI             R7, R7, 23   # 0x4838
        C_OR             R7, R8   # 0x483c
        MOVI48           R3, 1065353216   # 0x483e
        C_ADD            R7, R3   # 0x4844
        RSQRT_F32        R8, R7, R0, R0   # 0x4846
        FMUL             R9, R7, R8, R0   # 0x484a
        MOVI48           R6, 1056964608   # 0x484e
        C_FMUL           R8, R6   # 0x4854
        FNEG_F0          R3, R9, R0, R0   # 0x4856
        FFMA_F0          R3, R3, R8, R6   # 0x485a
        FFMA_ACC_F0      R9, R9, R3   # 0x485e
        FNEG_F0          R6, R9, R0, R0   # 0x4860
        FFMA_F0          R6, R6, R9, R7   # 0x4864
        FFMA_F0          R3, R8, R3, R8   # 0x4868
        FFMA_F0          R3, R6, R3, R9   # 0x486c
        ANDI             R0, R0, 1022   # 0x4870
        SHLI             R0, R0, 22   # 0x4874
        C_ADD            R0, R3   # 0x4878
        MOVI48           R9, 2139095040   # 0x487a
        SETP_EQ_NP       P0, R0, R14, R9   # 0x4880
        MOV_P            R0, 0, R14, R0, R0   # 0x4884
        MOVI48           R8, 2147483647   # 0x4888
        AND              R3, R14, R8, R0   # 0x488e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4892
        MOV_P            R0, 0, R14, R0, R0   # 0x4896
        SETP_LT_NPI      P0, R0, R14, 0   # 0x489a
        SEL              R6, 0, R8, R0, R0   # 0x489e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x48a2
        MOV_P            R0, 0, R6, R0, R0   # 0x48a6
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x48aa
        MOV_P            R0, 0, R8, R0, R0   # 0x48ae
        FNEG_F0          R3, R12, R0, R0   # 0x48b2
        FSUB             R6, R0, R12, R0   # 0x48b6
        FSUB             R9, R3, R0, R0   # 0x48ba
        MOVI48           R3, 953267991   # 0x48be
        SETP_LE_F_NP     P0, R0, R9, R3   # 0x48c4
        MOV_P            R9, 0, R6, R0, R0   # 0x48c8
        SETP_LT_F_NP     P0, R0, R3, R9   # 0x48cc
        BRA_PRED         0, L48de   # 0x48d0
        MOVI             R3, 0   # 0x48d4
        MOVI             R6, 2   # 0x48d8
        C_BRA            L48fa   # 0x48dc
L48de:  LD_LOCAL         R0, 36   # 0x48de
        SETP_LT_F_NP     P0, R0, R9, R0   # 0x48e2
        MOVI             R3, 0   # 0x48e6
        MOVI             R6, 2   # 0x48ea
        BRA_PRED         4, L48fa   # 0x48ee
        ST_LOCAL         R9, 36   # 0x48f2
        ST_LOCAL         R13, 44   # 0x48f6
L48fa:  C_ADDI           R13, 1   # 0x48fa
        SETP_LT_NP       P0, R0, R13, R5   # 0x48fc
        BRA_PRED         4, L49d4   # 0x4900
        BRA              L479a   # 0x4904
L4908:  LD_GLOBAL        R12, R6, 28   # 0x4908
        MULI             R14, R13, 24   # 0x490c
        ADDI             R0, R14, 2832   # 0x4910
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4914
        ADDI             R3, R14, 2820   # 0x4918
        LD_GLOBAL_IDX    R3, R12, R3, 0, 0   # 0x491c
        C_FADD           R3, R0   # 0x4920
        ADDI             R5, R4, 1   # 0x4922
        MULI             R4, R5, 24   # 0x4926
        ADDI             R0, R4, 2832   # 0x492a
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x492e
        ADDI             R6, R4, 2820   # 0x4932
        LD_GLOBAL_IDX    R6, R12, R6, 0, 0   # 0x4936
        C_FADD           R6, R0   # 0x493a
        ADDI             R0, R4, 2828   # 0x493c
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4940
        ADDI             R7, R4, 2816   # 0x4944
        LD_GLOBAL_IDX    R7, R12, R7, 0, 0   # 0x4948
        C_FADD           R7, R0   # 0x494c
        ADDI             R0, R14, 2828   # 0x494e
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4952
        ADDI             R8, R14, 2816   # 0x4956
        LD_GLOBAL_IDX    R8, R12, R8, 0, 0   # 0x495a
        C_FADD           R8, R0   # 0x495e
        LD_LOCAL         R0, 24   # 0x4960
        C_FMUL           R8, R0   # 0x4964
        C_FMUL           R7, R0   # 0x4966
        FFMA_F0          R0, R10, R6, R7   # 0x4968
        FFMA_F0          R3, R10, R3, R8   # 0x496c
        ADDI             R6, R14, 2836   # 0x4970
        LD_GLOBAL_IDX    R6, R12, R6, 0, 0   # 0x4974
        ADDI             R7, R14, 2824   # 0x4978
        LD_GLOBAL_IDX    R7, R12, R7, 0, 0   # 0x497c
        C_FADD           R7, R6   # 0x4980
        LD_LOCAL         R6, 28   # 0x4982
        FFMA_F0          R9, R6, R7, R3   # 0x4986
        ADDI             R3, R4, 2836   # 0x498a
        LD_GLOBAL_IDX    R3, R12, R3, 0, 0   # 0x498e
        ADDI             R4, R4, 2824   # 0x4992
        LD_GLOBAL_IDX    R4, R12, R4, 0, 0   # 0x4996
        C_FADD           R4, R3   # 0x499a
        FFMA_F0          R12, R6, R4, R0   # 0x499c
        MOVI             R0, 23   # 0x49a0
        SETP_LT_NP       P0, R0, R0, R11   # 0x49a4
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x49a8
        SEL              R4, 1, R13, R5, R0   # 0x49ac
        BRA_PRED         0, L49c2   # 0x49b0
        SETP_LT_F_NP     P0, R0, R9, R12   # 0x49b4
        MOV_P            R13, 0, R5, R0, R0   # 0x49b8
        ST_GLOBAL_IDX    R13, R15, R11, 1, 96   # 0x49bc
        C_ADDI           R11, 1   # 0x49c0
L49c2:  MOVI             R3, 0   # 0x49c2
        MOVI             R6, 2   # 0x49c6
L49ca:  SETP_NE_NPI      P0, R0, R2, 0   # 0x49ca
        BRA_PRED         0, L49f0   # 0x49ce
        C_BRA            L49e0   # 0x49d2
L49d4:  LD_LOCAL         R10, 32   # 0x49d4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x49d8
        BRA_PRED         0, L49f0   # 0x49dc
L49e0:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x49e0
        BRA_PRED         0, L49f4   # 0x49e4
        ADDI             R11, R11, -1   # 0x49e8
        LD_GLOBAL_IDX    R4, R15, R11, 1, 96   # 0x49ec
L49f0:  BRA              L4628   # 0x49f0
L49f4:  LD_LOCAL         R13, 24   # 0x49f4
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x49f8
        BRA_PRED         4, L4be8   # 0x49fc
        MOVI48           R0, 3212836864   # 0x4a00
        LD_LOCAL         R1, 20   # 0x4a06
        FSUB             R12, R0, R1, R0   # 0x4a0a
        MOVI48           R0, 8388608   # 0x4a0e
        LD_LOCAL         R14, 72   # 0x4a14
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4a18
        ST_PRED_LOCAL    1, 192   # 0x4a1c
        MOVI48           R9, 8388608   # 0x4a20
        LD_LOCAL         R0, 120   # 0x4a26
        SEL              R1, 0, R0, R14, R0   # 0x4a2a
        MOVI48           R0, 8388607   # 0x4a2e
        C_AND            R0, R1   # 0x4a34
        MOVI48           R11, 8388607   # 0x4a36
        MOVI48           R8, 1065353216   # 0x4a3c
        C_OR             R0, R8   # 0x4a42
        RCP_F32          R2, R0, R0, R0   # 0x4a44
        FNEG_F0          R5, R0, R0, R0   # 0x4a48
        FFMA_F0          R3, R5, R2, R8   # 0x4a4c
        FFMA_ACC_F0      R2, R2, R3   # 0x4a50
        FABS_F0          R3, R12, R0, R0   # 0x4a52
        MOVI48           R4, 1266679808   # 0x4a56
        C_FMUL           R3, R4   # 0x4a5c
        FFMA_F0          R6, R5, R2, R8   # 0x4a5e
        FFMA_F0          R7, R2, R6, R2   # 0x4a62
        MOVI48           R2, 2147483647   # 0x4a66
        C_AND            R2, R12   # 0x4a6c
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x4a6e
        SEL              R10, 1, R3, R2, R0   # 0x4a72
        AND              R3, R10, R11, R0   # 0x4a76
        OR               R6, R3, R8, R0   # 0x4a7a
        FMUL             R3, R6, R7, R0   # 0x4a7e
        FFMA_F0          R8, R5, R3, R6   # 0x4a82
        FFMA_ACC_F0      R3, R8, R7   # 0x4a86
        ADDI             R7, R3, -1   # 0x4a88
        FSUB             R8, R3, R7, R0   # 0x4a8c
        MOVI48           R4, 1056964608   # 0x4a90
        C_FMUL           R8, R4   # 0x4a96
        FFMA_F0          R9, R5, R3, R6   # 0x4a98
        FFMA_F0          R0, R0, R8, R9   # 0x4a9c
        ANDI             R8, R3, 1   # 0x4aa0
        SETP_NE_NPI      P2, R0, R8, 0   # 0x4aa4
        SEL              R8, 2, R7, R3, R0   # 0x4aa8
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4aac
        SEL              R8, 0, R8, R3, R0   # 0x4ab0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4ab4
        MOV_P            R8, 0, R7, R0, R0   # 0x4ab8
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4abc
        SEL              R0, 0, R8, R3, R0   # 0x4ac0
        ADDI             R7, R3, 1   # 0x4ac4
        FSUB             R3, R7, R3, R0   # 0x4ac8
        C_FMUL           R3, R4   # 0x4acc
        SEL              R8, 2, R7, R0, R0   # 0x4ace
        FFMA_F0          R3, R5, R3, R9   # 0x4ad2
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4ad6
        SEL              R8, 0, R8, R0, R0   # 0x4ada
        MOVI             R11, 0   # 0x4ade
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x4ae2
        MOV_P            R8, 0, R7, R0, R0   # 0x4ae6
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x4aea
        MOV_P            R0, 0, R8, R0, R0   # 0x4aee
        SHRI             R3, R1, 23   # 0x4af2
        MOVI             R1, 0   # 0x4af6
        MOVI             R4, 24   # 0x4afa
        LD_PRED_LOCAL    1, 192   # 0x4afe
        SEL              R7, 0, R4, R1, R0   # 0x4b02
        SUB              R3, R7, R3, R0   # 0x4b06
        SHRI             R7, R10, 23   # 0x4b0a
        SEL              R8, 1, R4, R1, R0   # 0x4b0e
        C_SUB            R7, R8   # 0x4b12
        C_ADD            R3, R7   # 0x4b14
        SHRI             R7, R0, 23   # 0x4b16
        C_ADD            R3, R7   # 0x4b1a
        MOVI             R9, 1   # 0x4b1c
        SUB              R7, R9, R3, R0   # 0x4b20
        SETP_LT_NP       P0, R0, R4, R7   # 0x4b24
        ST_PRED_LOCAL    1, 192   # 0x4b28
        MOV_P            R7, 0, R4, R0, R0   # 0x4b2c
        FFMA_ACC_F0      R6, R5, R0   # 0x4b30
        MOVI48           R4, 8388607   # 0x4b32
        C_AND            R0, R4   # 0x4b38
        ADDI             R5, R7, -1   # 0x4b3a
        SHL              R5, R9, R5, R0   # 0x4b3e
        SHL              R8, R9, R7, R0   # 0x4b42
        ADDI             R8, R8, -1   # 0x4b46
        MOVI48           R4, 8388608   # 0x4b4a
        OR               R9, R0, R4, R0   # 0x4b50
        C_AND            R8, R9   # 0x4b54
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4b56
        ST_PRED_LOCAL    1, 196   # 0x4b5a
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4b5e
        ST_PRED_LOCAL    1, 200   # 0x4b62
        MOVI48           R8, 1065353216   # 0x4b66
        SHR              R5, R9, R7, R0   # 0x4b6c
        ANDI             R7, R5, 1   # 0x4b70
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4b74
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x4b78
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4b7c
        PAND             P0, 2, 0   # 0x4b80
        POR              P0, 1, 0   # 0x4b82
        LD_PRED_LOCAL    2, 196   # 0x4b84
        PAND             P0, 1, 0   # 0x4b88
        ADDI             R3, R3, -127   # 0x4b8a
        SHLI             R6, R3, 23   # 0x4b8e
        C_OR             R0, R6   # 0x4b92
        LD_PRED_LOCAL    2, 192   # 0x4b94
        POR              P0, 1, 0   # 0x4b98
        C_ADD            R0, R8   # 0x4b9a
        ADDI_P           R5, 0, R5, 1   # 0x4b9c
        LD_PRED_LOCAL    1, 192   # 0x4ba0
        MOV_P            R5, 0, R1, R0, R0   # 0x4ba4
        MOVI48           R4, 4294967169   # 0x4ba8
        SETP_LT_NP       P0, R0, R4, R3   # 0x4bae
        MOV_P            R5, 0, R0, R0, R0   # 0x4bb2
        XOR              R0, R12, R13, R0   # 0x4bb6
        MOVI48           R4, 2147483648   # 0x4bba
        C_AND            R0, R4   # 0x4bc0
        MOVI             R4, 127   # 0x4bc2
        SETP_LT_NP       P0, R0, R4, R3   # 0x4bc6
        MOVI48           R6, 2139095040   # 0x4bca
        MOV_P            R5, 0, R6, R0, R0   # 0x4bd0
        SETP_EQ_NP       P0, R0, R14, R6   # 0x4bd4
        MOV_P            R5, 0, R1, R0, R0   # 0x4bd8
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4bdc
        MOV_P            R5, 1, R1, R0, R0   # 0x4be0
        BRA              L4dc2   # 0x4be4
L4be8:  MOVI48           R0, 8388608   # 0x4be8
        LD_LOCAL         R14, 72   # 0x4bee
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4bf2
        ST_PRED_LOCAL    1, 192   # 0x4bf6
        MOVI48           R9, 8388608   # 0x4bfa
        LD_LOCAL         R0, 120   # 0x4c00
        SEL              R1, 0, R0, R14, R0   # 0x4c04
        MOVI48           R0, 8388607   # 0x4c08
        C_AND            R0, R1   # 0x4c0e
        MOVI48           R11, 8388607   # 0x4c10
        MOVI48           R8, 1065353216   # 0x4c16
        C_OR             R0, R8   # 0x4c1c
        RCP_F32          R2, R0, R0, R0   # 0x4c1e
        FNEG_F0          R5, R0, R0, R0   # 0x4c22
        FFMA_F0          R3, R5, R2, R8   # 0x4c26
        FFMA_ACC_F0      R2, R2, R3   # 0x4c2a
        LD_LOCAL         R3, 20   # 0x4c2c
        FSUB             R12, R8, R3, R0   # 0x4c30
        FABS_F0          R3, R12, R0, R0   # 0x4c34
        MOVI48           R4, 1266679808   # 0x4c38
        C_FMUL           R3, R4   # 0x4c3e
        FFMA_F0          R6, R5, R2, R8   # 0x4c40
        FFMA_F0          R7, R2, R6, R2   # 0x4c44
        MOVI48           R2, 2147483647   # 0x4c48
        C_AND            R2, R12   # 0x4c4e
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x4c50
        SEL              R10, 1, R3, R2, R0   # 0x4c54
        AND              R3, R10, R11, R0   # 0x4c58
        OR               R6, R3, R8, R0   # 0x4c5c
        FMUL             R3, R6, R7, R0   # 0x4c60
        FFMA_F0          R8, R5, R3, R6   # 0x4c64
        FFMA_ACC_F0      R3, R8, R7   # 0x4c68
        ADDI             R7, R3, -1   # 0x4c6a
        FSUB             R8, R3, R7, R0   # 0x4c6e
        MOVI48           R4, 1056964608   # 0x4c72
        C_FMUL           R8, R4   # 0x4c78
        FFMA_F0          R9, R5, R3, R6   # 0x4c7a
        FFMA_F0          R0, R0, R8, R9   # 0x4c7e
        ANDI             R8, R3, 1   # 0x4c82
        SETP_NE_NPI      P2, R0, R8, 0   # 0x4c86
        SEL              R8, 2, R7, R3, R0   # 0x4c8a
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4c8e
        SEL              R8, 0, R8, R3, R0   # 0x4c92
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4c96
        MOV_P            R8, 0, R7, R0, R0   # 0x4c9a
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4c9e
        SEL              R0, 0, R8, R3, R0   # 0x4ca2
        ADDI             R7, R3, 1   # 0x4ca6
        FSUB             R3, R7, R3, R0   # 0x4caa
        C_FMUL           R3, R4   # 0x4cae
        SEL              R8, 2, R7, R0, R0   # 0x4cb0
        FFMA_F0          R3, R5, R3, R9   # 0x4cb4
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4cb8
        SEL              R8, 0, R8, R0, R0   # 0x4cbc
        MOVI             R11, 0   # 0x4cc0
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x4cc4
        MOV_P            R8, 0, R7, R0, R0   # 0x4cc8
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x4ccc
        MOV_P            R0, 0, R8, R0, R0   # 0x4cd0
        SHRI             R1, R1, 23   # 0x4cd4
        MOVI             R4, 24   # 0x4cd8
        LD_PRED_LOCAL    1, 192   # 0x4cdc
        SEL              R3, 0, R4, R11, R0   # 0x4ce0
        SUB              R1, R3, R1, R0   # 0x4ce4
        SHRI             R3, R10, 23   # 0x4ce8
        SEL              R7, 1, R4, R11, R0   # 0x4cec
        C_SUB            R3, R7   # 0x4cf0
        C_ADD            R1, R3   # 0x4cf2
        SHRI             R3, R0, 23   # 0x4cf4
        C_ADD            R3, R1   # 0x4cf8
        MOVI             R1, 1   # 0x4cfa
        SUB              R7, R1, R3, R0   # 0x4cfe
        SETP_LT_NP       P0, R0, R4, R7   # 0x4d02
        ST_PRED_LOCAL    1, 192   # 0x4d06
        MOV_P            R7, 0, R4, R0, R0   # 0x4d0a
        FFMA_ACC_F0      R6, R5, R0   # 0x4d0e
        MOVI48           R4, 8388607   # 0x4d10
        C_AND            R0, R4   # 0x4d16
        ADDI             R5, R7, -1   # 0x4d18
        SHL              R5, R1, R5, R0   # 0x4d1c
        SHL              R8, R1, R7, R0   # 0x4d20
        ADDI             R8, R8, -1   # 0x4d24
        MOVI48           R4, 8388608   # 0x4d28
        OR               R9, R0, R4, R0   # 0x4d2e
        C_AND            R8, R9   # 0x4d32
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4d34
        ST_PRED_LOCAL    1, 196   # 0x4d38
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4d3c
        ST_PRED_LOCAL    1, 200   # 0x4d40
        MOVI48           R8, 1065353216   # 0x4d44
        SHR              R5, R9, R7, R0   # 0x4d4a
        ANDI             R7, R5, 1   # 0x4d4e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4d52
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x4d56
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4d5a
        PAND             P0, 2, 0   # 0x4d5e
        POR              P0, 1, 0   # 0x4d60
        LD_PRED_LOCAL    2, 196   # 0x4d62
        PAND             P0, 1, 0   # 0x4d66
        ADDI             R3, R3, -127   # 0x4d68
        SHLI             R6, R3, 23   # 0x4d6c
        C_OR             R0, R6   # 0x4d70
        LD_PRED_LOCAL    2, 192   # 0x4d72
        POR              P0, 1, 0   # 0x4d76
        C_ADD            R0, R8   # 0x4d78
        ADDI_P           R5, 0, R5, 1   # 0x4d7a
        LD_PRED_LOCAL    1, 192   # 0x4d7e
        MOV_P            R5, 0, R11, R0, R0   # 0x4d82
        MOVI48           R4, 4294967169   # 0x4d86
        SETP_LT_NP       P0, R0, R4, R3   # 0x4d8c
        MOV_P            R5, 0, R0, R0, R0   # 0x4d90
        MOVI             R0, 127   # 0x4d94
        SETP_LT_NP       P0, R0, R0, R3   # 0x4d98
        MOVI48           R6, 2139095040   # 0x4d9c
        MOV_P            R5, 0, R6, R0, R0   # 0x4da2
        SETP_EQ_NP       P0, R0, R14, R6   # 0x4da6
        MOV_P            R5, 0, R11, R0, R0   # 0x4daa
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4dae
        MOV_P            R5, 1, R11, R0, R0   # 0x4db2
        XOR              R0, R12, R13, R0   # 0x4db6
        MOVI48           R3, 2147483648   # 0x4dba
        C_AND            R0, R3   # 0x4dc0
L4dc2:  SETP_EQ_NPI      P1, R0, R14, 0   # 0x4dc2
        MOV_P            R5, 1, R6, R0, R0   # 0x4dc6
        SETP_EQ_NP       P1, R0, R2, R6   # 0x4dca
        MOV_P            R5, 1, R6, R0, R0   # 0x4dce
        OR               R4, R5, R0, R0   # 0x4dd2
        MOVI48           R0, 2147483647   # 0x4dd6
        SEL              R0, 0, R0, R4, R0   # 0x4ddc
        MOV_P            R4, 1, R0, R0, R0   # 0x4de0
        OR               R0, R2, R14, R0   # 0x4de4
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x4de8
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x4dec
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x4df0
        MOVI48           R0, 2147483647   # 0x4df4
        MOV_P            R4, 2, R0, R0, R0   # 0x4dfa
        MOV_P            R4, 1, R0, R0, R0   # 0x4dfe
        MOV_P            R4, 0, R0, R0, R0   # 0x4e02
        MOVI48           R2, 4294967295   # 0x4e06
        LD_LOCAL         R0, 36   # 0x4e0c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x4e10
        BRA_PRED         4, L4e1e   # 0x4e14
        ST_LOCAL         R4, 36   # 0x4e18
        C_MOV            R2, R1   # 0x4e1c
L4e1e:  ST_LOCAL         R2, 48   # 0x4e1e
        LD_LOCAL         R13, 32   # 0x4e22
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x4e26
        BRA_PRED         4, L5054   # 0x4e2a
        MOVI48           R0, 3212836864   # 0x4e2e
        LD_LOCAL         R1, 16   # 0x4e34
        FSUB             R12, R0, R1, R0   # 0x4e38
        MOVI48           R0, 8388608   # 0x4e3c
        LD_LOCAL         R14, 68   # 0x4e42
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4e46
        ST_PRED_LOCAL    1, 192   # 0x4e4a
        MOVI48           R9, 8388608   # 0x4e4e
        LD_LOCAL         R0, 116   # 0x4e54
        SEL              R5, 0, R0, R14, R0   # 0x4e58
        MOVI48           R0, 8388607   # 0x4e5c
        C_AND            R0, R5   # 0x4e62
        MOVI48           R11, 8388607   # 0x4e64
        C_OR             R0, R8   # 0x4e6a
        RCP_F32          R2, R0, R0, R0   # 0x4e6c
        FNEG_F0          R4, R0, R0, R0   # 0x4e70
        FFMA_F0          R3, R4, R2, R8   # 0x4e74
        FFMA_ACC_F0      R2, R2, R3   # 0x4e78
        FABS_F0          R3, R12, R0, R0   # 0x4e7a
        MOVI48           R1, 1266679808   # 0x4e7e
        C_FMUL           R3, R1   # 0x4e84
        FFMA_F0          R6, R4, R2, R8   # 0x4e86
        FFMA_F0          R7, R2, R6, R2   # 0x4e8a
        MOVI48           R1, 2147483647   # 0x4e8e
        AND              R2, R12, R1, R0   # 0x4e94
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x4e98
        SEL              R10, 1, R3, R2, R0   # 0x4e9c
        AND              R3, R10, R11, R0   # 0x4ea0
        OR               R6, R3, R8, R0   # 0x4ea4
        FMUL             R3, R6, R7, R0   # 0x4ea8
        FFMA_F0          R8, R4, R3, R6   # 0x4eac
        FFMA_ACC_F0      R3, R8, R7   # 0x4eb0
        ADDI             R7, R3, -1   # 0x4eb2
        FSUB             R8, R3, R7, R0   # 0x4eb6
        MOVI48           R1, 1056964608   # 0x4eba
        C_FMUL           R8, R1   # 0x4ec0
        FFMA_F0          R9, R4, R3, R6   # 0x4ec2
        FFMA_F0          R0, R0, R8, R9   # 0x4ec6
        ANDI             R8, R3, 1   # 0x4eca
        SETP_NE_NPI      P2, R0, R8, 0   # 0x4ece
        SEL              R8, 2, R7, R3, R0   # 0x4ed2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4ed6
        SEL              R8, 0, R8, R3, R0   # 0x4eda
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4ede
        MOV_P            R8, 0, R7, R0, R0   # 0x4ee2
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4ee6
        SEL              R0, 0, R8, R3, R0   # 0x4eea
        ADDI             R7, R3, 1   # 0x4eee
        FSUB             R3, R7, R3, R0   # 0x4ef2
        C_FMUL           R3, R1   # 0x4ef6
        SEL              R8, 2, R7, R0, R0   # 0x4ef8
        FFMA_F0          R3, R4, R3, R9   # 0x4efc
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4f00
        SEL              R8, 0, R8, R0, R0   # 0x4f04
        MOVI             R11, 0   # 0x4f08
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x4f0c
        MOV_P            R8, 0, R7, R0, R0   # 0x4f10
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x4f14
        MOV_P            R0, 0, R8, R0, R0   # 0x4f18
        SHRI             R3, R5, 23   # 0x4f1c
        MOVI             R1, 24   # 0x4f20
        LD_PRED_LOCAL    1, 192   # 0x4f24
        SEL              R5, 0, R1, R11, R0   # 0x4f28
        SUB              R3, R5, R3, R0   # 0x4f2c
        SHRI             R5, R10, 23   # 0x4f30
        SEL              R7, 1, R1, R11, R0   # 0x4f34
        C_SUB            R5, R7   # 0x4f38
        C_ADD            R3, R5   # 0x4f3a
        SHRI             R5, R0, 23   # 0x4f3c
        C_ADD            R3, R5   # 0x4f40
        MOVI             R8, 1   # 0x4f42
        SUB              R5, R8, R3, R0   # 0x4f46
        SETP_LT_NP       P0, R0, R1, R5   # 0x4f4a
        ST_PRED_LOCAL    1, 192   # 0x4f4e
        MOV_P            R5, 0, R1, R0, R0   # 0x4f52
        FFMA_ACC_F0      R6, R4, R0   # 0x4f56
        MOVI48           R1, 8388607   # 0x4f58
        C_AND            R0, R1   # 0x4f5e
        ADDI             R4, R5, -1   # 0x4f60
        SHL              R4, R8, R4, R0   # 0x4f64
        SHL              R7, R8, R5, R0   # 0x4f68
        ADDI             R7, R7, -1   # 0x4f6c
        MOVI48           R1, 8388608   # 0x4f70
        OR               R8, R0, R1, R0   # 0x4f76
        C_AND            R7, R8   # 0x4f7a
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x4f7c
        ST_PRED_LOCAL    1, 196   # 0x4f80
        SETP_EQ_NP       P0, R0, R7, R4   # 0x4f84
        ST_PRED_LOCAL    1, 200   # 0x4f88
        SHR              R4, R8, R5, R0   # 0x4f8c
        MOVI48           R8, 1065353216   # 0x4f90
        ANDI             R5, R4, 1   # 0x4f96
        SETP_NE_NPI      P0, R0, R5, 0   # 0x4f9a
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x4f9e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4fa2
        PAND             P0, 2, 0   # 0x4fa6
        POR              P0, 1, 0   # 0x4fa8
        LD_PRED_LOCAL    2, 196   # 0x4faa
        PAND             P0, 1, 0   # 0x4fae
        ADDI             R3, R3, -127   # 0x4fb0
        SHLI             R5, R3, 23   # 0x4fb4
        C_OR             R0, R5   # 0x4fb8
        LD_PRED_LOCAL    2, 192   # 0x4fba
        POR              P0, 1, 0   # 0x4fbe
        C_ADD            R0, R8   # 0x4fc0
        ADDI_P           R4, 0, R4, 1   # 0x4fc2
        LD_PRED_LOCAL    1, 192   # 0x4fc6
        MOV_P            R4, 0, R11, R0, R0   # 0x4fca
        MOVI48           R1, 4294967169   # 0x4fce
        SETP_LT_NP       P0, R0, R1, R3   # 0x4fd4
        MOV_P            R4, 0, R0, R0, R0   # 0x4fd8
        MOVI             R0, 127   # 0x4fdc
        SETP_LT_NP       P0, R0, R0, R3   # 0x4fe0
        MOVI48           R3, 2139095040   # 0x4fe4
        MOV_P            R4, 0, R3, R0, R0   # 0x4fea
        SETP_EQ_NP       P0, R0, R14, R3   # 0x4fee
        MOV_P            R4, 0, R11, R0, R0   # 0x4ff2
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4ff6
        MOV_P            R4, 1, R11, R0, R0   # 0x4ffa
        XOR              R0, R12, R13, R0   # 0x4ffe
        MOVI48           R1, 2147483648   # 0x5002
        C_AND            R0, R1   # 0x5008
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x500a
        MOV_P            R4, 1, R3, R0, R0   # 0x500e
        SETP_EQ_NP       P1, R0, R2, R3   # 0x5012
        MOV_P            R4, 1, R3, R0, R0   # 0x5016
        C_OR             R4, R0   # 0x501a
        MOVI48           R0, 2147483647   # 0x501c
        SEL              R0, 0, R0, R4, R0   # 0x5022
        MOV_P            R4, 1, R0, R0, R0   # 0x5026
        OR               R0, R2, R14, R0   # 0x502a
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x502e
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x5032
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5036
        MOVI48           R0, 2147483647   # 0x503a
        MOV_P            R4, 2, R0, R0, R0   # 0x5040
        MOV_P            R4, 1, R0, R0, R0   # 0x5044
        MOV_P            R4, 0, R0, R0, R0   # 0x5048
        MOVI             R1, 2   # 0x504c
        BRA              L526e   # 0x5050
L5054:  MOVI48           R0, 8388608   # 0x5054
        LD_LOCAL         R14, 68   # 0x505a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x505e
        ST_PRED_LOCAL    1, 192   # 0x5062
        MOVI48           R9, 8388608   # 0x5066
        LD_LOCAL         R0, 116   # 0x506c
        SEL              R5, 0, R0, R14, R0   # 0x5070
        MOVI48           R0, 8388607   # 0x5074
        C_AND            R0, R5   # 0x507a
        MOVI48           R11, 8388607   # 0x507c
        C_OR             R0, R8   # 0x5082
        RCP_F32          R1, R0, R0, R0   # 0x5084
        FNEG_F0          R4, R0, R0, R0   # 0x5088
        FFMA_F0          R2, R4, R1, R8   # 0x508c
        FFMA_ACC_F0      R1, R1, R2   # 0x5090
        LD_LOCAL         R2, 16   # 0x5092
        FSUB             R12, R8, R2, R0   # 0x5096
        FABS_F0          R3, R12, R0, R0   # 0x509a
        MOVI48           R2, 1266679808   # 0x509e
        C_FMUL           R3, R2   # 0x50a4
        FFMA_F0          R6, R4, R1, R8   # 0x50a6
        FFMA_F0          R7, R1, R6, R1   # 0x50aa
        MOVI48           R1, 2147483647   # 0x50ae
        C_AND            R1, R12   # 0x50b4
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x50b6
        SEL              R10, 1, R3, R1, R0   # 0x50ba
        AND              R3, R10, R11, R0   # 0x50be
        OR               R6, R3, R8, R0   # 0x50c2
        FMUL             R3, R6, R7, R0   # 0x50c6
        FFMA_F0          R8, R4, R3, R6   # 0x50ca
        FFMA_ACC_F0      R3, R8, R7   # 0x50ce
        ADDI             R7, R3, -1   # 0x50d0
        FSUB             R8, R3, R7, R0   # 0x50d4
        MOVI48           R2, 1056964608   # 0x50d8
        C_FMUL           R8, R2   # 0x50de
        FFMA_F0          R9, R4, R3, R6   # 0x50e0
        FFMA_F0          R0, R0, R8, R9   # 0x50e4
        ANDI             R8, R3, 1   # 0x50e8
        SETP_NE_NPI      P2, R0, R8, 0   # 0x50ec
        SEL              R8, 2, R7, R3, R0   # 0x50f0
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x50f4
        SEL              R8, 0, R8, R3, R0   # 0x50f8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x50fc
        MOV_P            R8, 0, R7, R0, R0   # 0x5100
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x5104
        SEL              R0, 0, R8, R3, R0   # 0x5108
        ADDI             R7, R3, 1   # 0x510c
        FSUB             R3, R7, R3, R0   # 0x5110
        C_FMUL           R3, R2   # 0x5114
        SEL              R8, 2, R7, R0, R0   # 0x5116
        FFMA_F0          R3, R4, R3, R9   # 0x511a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x511e
        SEL              R8, 0, R8, R0, R0   # 0x5122
        MOVI             R11, 0   # 0x5126
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x512a
        MOV_P            R8, 0, R7, R0, R0   # 0x512e
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x5132
        MOV_P            R0, 0, R8, R0, R0   # 0x5136
        SHRI             R3, R5, 23   # 0x513a
        MOVI             R2, 24   # 0x513e
        LD_PRED_LOCAL    1, 192   # 0x5142
        SEL              R5, 0, R2, R11, R0   # 0x5146
        SUB              R3, R5, R3, R0   # 0x514a
        SHRI             R5, R10, 23   # 0x514e
        SEL              R7, 1, R2, R11, R0   # 0x5152
        C_SUB            R5, R7   # 0x5156
        C_ADD            R3, R5   # 0x5158
        SHRI             R5, R0, 23   # 0x515a
        C_ADD            R3, R5   # 0x515e
        MOVI             R8, 1   # 0x5160
        SUB              R5, R8, R3, R0   # 0x5164
        SETP_LT_NP       P0, R0, R2, R5   # 0x5168
        ST_PRED_LOCAL    1, 192   # 0x516c
        MOV_P            R5, 0, R2, R0, R0   # 0x5170
        FFMA_ACC_F0      R6, R4, R0   # 0x5174
        MOVI48           R2, 8388607   # 0x5176
        C_AND            R0, R2   # 0x517c
        ADDI             R4, R5, -1   # 0x517e
        SHL              R4, R8, R4, R0   # 0x5182
        SHL              R7, R8, R5, R0   # 0x5186
        ADDI             R7, R7, -1   # 0x518a
        MOVI48           R2, 8388608   # 0x518e
        OR               R8, R0, R2, R0   # 0x5194
        C_AND            R7, R8   # 0x5198
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x519a
        ST_PRED_LOCAL    1, 196   # 0x519e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x51a2
        ST_PRED_LOCAL    1, 200   # 0x51a6
        SHR              R4, R8, R5, R0   # 0x51aa
        MOVI48           R8, 1065353216   # 0x51ae
        ANDI             R5, R4, 1   # 0x51b4
        SETP_NE_NPI      P0, R0, R5, 0   # 0x51b8
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x51bc
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x51c0
        PAND             P0, 2, 0   # 0x51c4
        POR              P0, 1, 0   # 0x51c6
        LD_PRED_LOCAL    2, 196   # 0x51c8
        PAND             P0, 1, 0   # 0x51cc
        ADDI             R3, R3, -127   # 0x51ce
        SHLI             R5, R3, 23   # 0x51d2
        C_OR             R0, R5   # 0x51d6
        LD_PRED_LOCAL    2, 192   # 0x51d8
        POR              P0, 1, 0   # 0x51dc
        C_ADD            R0, R8   # 0x51de
        ADDI_P           R4, 0, R4, 1   # 0x51e0
        LD_PRED_LOCAL    1, 192   # 0x51e4
        MOV_P            R4, 0, R11, R0, R0   # 0x51e8
        MOVI48           R2, 4294967169   # 0x51ec
        SETP_LT_NP       P0, R0, R2, R3   # 0x51f2
        MOV_P            R4, 0, R0, R0, R0   # 0x51f6
        MOVI             R0, 127   # 0x51fa
        SETP_LT_NP       P0, R0, R0, R3   # 0x51fe
        MOVI48           R3, 2139095040   # 0x5202
        MOV_P            R4, 0, R3, R0, R0   # 0x5208
        SETP_EQ_NP       P0, R0, R14, R3   # 0x520c
        MOV_P            R4, 0, R11, R0, R0   # 0x5210
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5214
        MOV_P            R4, 1, R11, R0, R0   # 0x5218
        XOR              R0, R12, R13, R0   # 0x521c
        MOVI48           R2, 2147483648   # 0x5220
        C_AND            R0, R2   # 0x5226
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5228
        MOV_P            R4, 1, R3, R0, R0   # 0x522c
        SETP_EQ_NP       P1, R0, R1, R3   # 0x5230
        MOV_P            R4, 1, R3, R0, R0   # 0x5234
        C_OR             R4, R0   # 0x5238
        MOVI48           R0, 2147483647   # 0x523a
        SEL              R0, 0, R0, R4, R0   # 0x5240
        MOV_P            R4, 1, R0, R0, R0   # 0x5244
        OR               R0, R1, R14, R0   # 0x5248
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x524c
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x5250
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5254
        MOVI48           R0, 2147483647   # 0x5258
        MOV_P            R4, 2, R0, R0, R0   # 0x525e
        MOV_P            R4, 1, R0, R0, R0   # 0x5262
        MOV_P            R4, 0, R0, R0, R0   # 0x5266
        MOVI             R1, 3   # 0x526a
L526e:  LD_LOCAL         R0, 36   # 0x526e
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x5272
        BRA_PRED         4, L5282   # 0x5276
        ST_LOCAL         R4, 36   # 0x527a
        ST_LOCAL         R1, 48   # 0x527e
L5282:  LD_LOCAL         R0, 28   # 0x5282
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5286
        BRA_PRED         4, L54ba   # 0x528a
        MOVI48           R0, 3212836864   # 0x528e
        LD_LOCAL         R1, 12   # 0x5294
        FSUB             R13, R0, R1, R0   # 0x5298
        MOVI48           R0, 8388608   # 0x529c
        LD_LOCAL         R14, 64   # 0x52a2
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x52a6
        ST_PRED_LOCAL    1, 192   # 0x52aa
        MOVI48           R9, 8388608   # 0x52ae
        LD_LOCAL         R0, 112   # 0x52b4
        SEL              R5, 0, R0, R14, R0   # 0x52b8
        MOVI48           R0, 8388607   # 0x52bc
        C_AND            R0, R5   # 0x52c2
        MOVI48           R11, 8388607   # 0x52c4
        C_OR             R0, R8   # 0x52ca
        RCP_F32          R2, R0, R0, R0   # 0x52cc
        FNEG_F0          R4, R0, R0, R0   # 0x52d0
        FFMA_F0          R3, R4, R2, R8   # 0x52d4
        FFMA_ACC_F0      R2, R2, R3   # 0x52d8
        FABS_F0          R3, R13, R0, R0   # 0x52da
        MOVI48           R1, 1266679808   # 0x52de
        C_FMUL           R3, R1   # 0x52e4
        FFMA_F0          R6, R4, R2, R8   # 0x52e6
        FFMA_F0          R7, R2, R6, R2   # 0x52ea
        MOVI48           R1, 2147483647   # 0x52ee
        AND              R2, R13, R1, R0   # 0x52f4
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x52f8
        SEL              R10, 1, R3, R2, R0   # 0x52fc
        AND              R3, R10, R11, R0   # 0x5300
        OR               R6, R3, R8, R0   # 0x5304
        FMUL             R3, R6, R7, R0   # 0x5308
        FFMA_F0          R8, R4, R3, R6   # 0x530c
        FFMA_ACC_F0      R3, R8, R7   # 0x5310
        ADDI             R7, R3, -1   # 0x5312
        FSUB             R8, R3, R7, R0   # 0x5316
        MOVI48           R1, 1056964608   # 0x531a
        C_FMUL           R8, R1   # 0x5320
        FFMA_F0          R9, R4, R3, R6   # 0x5322
        FFMA_F0          R0, R0, R8, R9   # 0x5326
        ANDI             R8, R3, 1   # 0x532a
        SETP_NE_NPI      P2, R0, R8, 0   # 0x532e
        SEL              R8, 2, R7, R3, R0   # 0x5332
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5336
        SEL              R8, 0, R8, R3, R0   # 0x533a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x533e
        MOV_P            R8, 0, R7, R0, R0   # 0x5342
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x5346
        SEL              R0, 0, R8, R3, R0   # 0x534a
        ADDI             R7, R3, 1   # 0x534e
        FSUB             R3, R7, R3, R0   # 0x5352
        C_FMUL           R3, R1   # 0x5356
        SEL              R8, 2, R7, R0, R0   # 0x5358
        FFMA_F0          R3, R4, R3, R9   # 0x535c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5360
        SEL              R8, 0, R8, R0, R0   # 0x5364
        MOVI             R11, 0   # 0x5368
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x536c
        MOV_P            R8, 0, R7, R0, R0   # 0x5370
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x5374
        MOV_P            R0, 0, R8, R0, R0   # 0x5378
        SHRI             R3, R5, 23   # 0x537c
        MOVI             R12, 24   # 0x5380
        LD_PRED_LOCAL    1, 192   # 0x5384
        SEL              R5, 0, R12, R11, R0   # 0x5388
        SUB              R3, R5, R3, R0   # 0x538c
        SHRI             R5, R10, 23   # 0x5390
        SEL              R7, 1, R12, R11, R0   # 0x5394
        C_SUB            R5, R7   # 0x5398
        C_ADD            R3, R5   # 0x539a
        SHRI             R5, R0, 23   # 0x539c
        C_ADD            R3, R5   # 0x53a0
        MOVI             R1, 1   # 0x53a2
        SUB              R5, R1, R3, R0   # 0x53a6
        SETP_LT_NP       P0, R0, R12, R5   # 0x53aa
        ST_PRED_LOCAL    1, 192   # 0x53ae
        MOV_P            R5, 0, R12, R0, R0   # 0x53b2
        FFMA_ACC_F0      R6, R4, R0   # 0x53b6
        MOVI48           R4, 8388607   # 0x53b8
        C_AND            R0, R4   # 0x53be
        ADDI             R4, R5, -1   # 0x53c0
        SHL              R4, R1, R4, R0   # 0x53c4
        SHL              R7, R1, R5, R0   # 0x53c8
        ADDI             R7, R7, -1   # 0x53cc
        MOVI48           R1, 8388608   # 0x53d0
        OR               R8, R0, R1, R0   # 0x53d6
        C_AND            R7, R8   # 0x53da
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x53dc
        ST_PRED_LOCAL    1, 196   # 0x53e0
        SETP_EQ_NP       P0, R0, R7, R4   # 0x53e4
        ST_PRED_LOCAL    1, 200   # 0x53e8
        SHR              R4, R8, R5, R0   # 0x53ec
        MOVI48           R8, 1065353216   # 0x53f0
        ANDI             R5, R4, 1   # 0x53f6
        SETP_NE_NPI      P0, R0, R5, 0   # 0x53fa
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x53fe
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5402
        PAND             P0, 2, 0   # 0x5406
        POR              P0, 1, 0   # 0x5408
        LD_PRED_LOCAL    2, 196   # 0x540a
        PAND             P0, 1, 0   # 0x540e
        ADDI             R3, R3, -127   # 0x5410
        SHLI             R5, R3, 23   # 0x5414
        C_OR             R0, R5   # 0x5418
        LD_PRED_LOCAL    2, 192   # 0x541a
        POR              P0, 1, 0   # 0x541e
        C_ADD            R0, R8   # 0x5420
        ADDI_P           R4, 0, R4, 1   # 0x5422
        LD_PRED_LOCAL    1, 192   # 0x5426
        MOV_P            R4, 0, R11, R0, R0   # 0x542a
        MOVI48           R1, 4294967169   # 0x542e
        SETP_LT_NP       P0, R0, R1, R3   # 0x5434
        MOV_P            R4, 0, R0, R0, R0   # 0x5438
        MOVI             R0, 127   # 0x543c
        SETP_LT_NP       P0, R0, R0, R3   # 0x5440
        MOVI48           R3, 2139095040   # 0x5444
        MOV_P            R4, 0, R3, R0, R0   # 0x544a
        SETP_EQ_NP       P0, R0, R14, R3   # 0x544e
        MOV_P            R4, 0, R11, R0, R0   # 0x5452
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5456
        MOV_P            R4, 1, R11, R0, R0   # 0x545a
        LD_LOCAL         R6, 28   # 0x545e
        XOR              R0, R13, R6, R0   # 0x5462
        MOVI48           R1, 2147483648   # 0x5466
        C_AND            R0, R1   # 0x546c
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x546e
        MOV_P            R4, 1, R3, R0, R0   # 0x5472
        SETP_EQ_NP       P1, R0, R2, R3   # 0x5476
        MOV_P            R4, 1, R3, R0, R0   # 0x547a
        OR               R1, R4, R0, R0   # 0x547e
        MOVI48           R0, 2147483647   # 0x5482
        SEL              R0, 0, R0, R1, R0   # 0x5488
        MOV_P            R1, 1, R0, R0, R0   # 0x548c
        OR               R0, R2, R14, R0   # 0x5490
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x5494
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x5498
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x549c
        MOVI48           R0, 2147483647   # 0x54a0
        MOV_P            R1, 2, R0, R0, R0   # 0x54a6
        MOV_P            R1, 1, R0, R0, R0   # 0x54aa
        MOV_P            R1, 0, R0, R0, R0   # 0x54ae
        MOVI             R2, 4   # 0x54b2
        BRA              L56e2   # 0x54b6
L54ba:  MOVI48           R0, 1082130432   # 0x54ba
        LD_LOCAL         R1, 12   # 0x54c0
        FSUB             R13, R0, R1, R0   # 0x54c4
        MOVI48           R0, 8388608   # 0x54c8
        LD_LOCAL         R14, 64   # 0x54ce
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x54d2
        ST_PRED_LOCAL    1, 192   # 0x54d6
        MOVI48           R9, 8388608   # 0x54da
        LD_LOCAL         R0, 112   # 0x54e0
        SEL              R5, 0, R0, R14, R0   # 0x54e4
        MOVI48           R0, 8388607   # 0x54e8
        C_AND            R0, R5   # 0x54ee
        MOVI48           R11, 8388607   # 0x54f0
        C_OR             R0, R8   # 0x54f6
        RCP_F32          R2, R0, R0, R0   # 0x54f8
        FNEG_F0          R4, R0, R0, R0   # 0x54fc
        FFMA_F0          R3, R4, R2, R8   # 0x5500
        FFMA_ACC_F0      R2, R2, R3   # 0x5504
        FABS_F0          R3, R13, R0, R0   # 0x5506
        MOVI48           R1, 1266679808   # 0x550a
        C_FMUL           R3, R1   # 0x5510
        FFMA_F0          R6, R4, R2, R8   # 0x5512
        FFMA_F0          R7, R2, R6, R2   # 0x5516
        MOVI48           R1, 2147483647   # 0x551a
        AND              R2, R13, R1, R0   # 0x5520
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x5524
        SEL              R10, 1, R3, R2, R0   # 0x5528
        AND              R3, R10, R11, R0   # 0x552c
        OR               R6, R3, R8, R0   # 0x5530
        FMUL             R3, R6, R7, R0   # 0x5534
        FFMA_F0          R8, R4, R3, R6   # 0x5538
        FFMA_ACC_F0      R3, R8, R7   # 0x553c
        ADDI             R7, R3, -1   # 0x553e
        FSUB             R8, R3, R7, R0   # 0x5542
        MOVI48           R1, 1056964608   # 0x5546
        C_FMUL           R8, R1   # 0x554c
        FFMA_F0          R9, R4, R3, R6   # 0x554e
        FFMA_F0          R0, R0, R8, R9   # 0x5552
        ANDI             R8, R3, 1   # 0x5556
        SETP_NE_NPI      P2, R0, R8, 0   # 0x555a
        SEL              R8, 2, R7, R3, R0   # 0x555e
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5562
        SEL              R8, 0, R8, R3, R0   # 0x5566
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x556a
        MOV_P            R8, 0, R7, R0, R0   # 0x556e
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x5572
        SEL              R0, 0, R8, R3, R0   # 0x5576
        ADDI             R7, R3, 1   # 0x557a
        FSUB             R3, R7, R3, R0   # 0x557e
        C_FMUL           R3, R1   # 0x5582
        SEL              R8, 2, R7, R0, R0   # 0x5584
        FFMA_F0          R3, R4, R3, R9   # 0x5588
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x558c
        SEL              R8, 0, R8, R0, R0   # 0x5590
        MOVI             R11, 0   # 0x5594
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x5598
        MOV_P            R8, 0, R7, R0, R0   # 0x559c
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x55a0
        MOV_P            R0, 0, R8, R0, R0   # 0x55a4
        SHRI             R3, R5, 23   # 0x55a8
        MOVI             R12, 24   # 0x55ac
        LD_PRED_LOCAL    1, 192   # 0x55b0
        SEL              R5, 0, R12, R11, R0   # 0x55b4
        SUB              R3, R5, R3, R0   # 0x55b8
        SHRI             R5, R10, 23   # 0x55bc
        SEL              R7, 1, R12, R11, R0   # 0x55c0
        C_SUB            R5, R7   # 0x55c4
        C_ADD            R3, R5   # 0x55c6
        SHRI             R5, R0, 23   # 0x55c8
        C_ADD            R3, R5   # 0x55cc
        MOVI             R1, 1   # 0x55ce
        SUB              R5, R1, R3, R0   # 0x55d2
        SETP_LT_NP       P0, R0, R12, R5   # 0x55d6
        ST_PRED_LOCAL    1, 192   # 0x55da
        MOV_P            R5, 0, R12, R0, R0   # 0x55de
        FFMA_ACC_F0      R6, R4, R0   # 0x55e2
        MOVI48           R4, 8388607   # 0x55e4
        C_AND            R0, R4   # 0x55ea
        ADDI             R4, R5, -1   # 0x55ec
        SHL              R4, R1, R4, R0   # 0x55f0
        SHL              R7, R1, R5, R0   # 0x55f4
        ADDI             R7, R7, -1   # 0x55f8
        MOVI48           R1, 8388608   # 0x55fc
        OR               R8, R0, R1, R0   # 0x5602
        C_AND            R7, R8   # 0x5606
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x5608
        ST_PRED_LOCAL    1, 196   # 0x560c
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5610
        ST_PRED_LOCAL    1, 200   # 0x5614
        SHR              R4, R8, R5, R0   # 0x5618
        MOVI48           R8, 1065353216   # 0x561c
        ANDI             R5, R4, 1   # 0x5622
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5626
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x562a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x562e
        PAND             P0, 2, 0   # 0x5632
        POR              P0, 1, 0   # 0x5634
        LD_PRED_LOCAL    2, 196   # 0x5636
        PAND             P0, 1, 0   # 0x563a
        ADDI             R3, R3, -127   # 0x563c
        SHLI             R5, R3, 23   # 0x5640
        C_OR             R0, R5   # 0x5644
        LD_PRED_LOCAL    2, 192   # 0x5646
        POR              P0, 1, 0   # 0x564a
        C_ADD            R0, R8   # 0x564c
        ADDI_P           R4, 0, R4, 1   # 0x564e
        LD_PRED_LOCAL    1, 192   # 0x5652
        MOV_P            R4, 0, R11, R0, R0   # 0x5656
        MOVI48           R1, 4294967169   # 0x565a
        SETP_LT_NP       P0, R0, R1, R3   # 0x5660
        MOV_P            R4, 0, R0, R0, R0   # 0x5664
        MOVI             R0, 127   # 0x5668
        SETP_LT_NP       P0, R0, R0, R3   # 0x566c
        MOVI48           R3, 2139095040   # 0x5670
        MOV_P            R4, 0, R3, R0, R0   # 0x5676
        SETP_EQ_NP       P0, R0, R14, R3   # 0x567a
        MOV_P            R4, 0, R11, R0, R0   # 0x567e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5682
        MOV_P            R4, 1, R11, R0, R0   # 0x5686
        LD_LOCAL         R6, 28   # 0x568a
        XOR              R0, R13, R6, R0   # 0x568e
        MOVI48           R1, 2147483648   # 0x5692
        C_AND            R0, R1   # 0x5698
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x569a
        MOV_P            R4, 1, R3, R0, R0   # 0x569e
        SETP_EQ_NP       P1, R0, R2, R3   # 0x56a2
        MOV_P            R4, 1, R3, R0, R0   # 0x56a6
        OR               R1, R4, R0, R0   # 0x56aa
        MOVI48           R0, 2147483647   # 0x56ae
        SEL              R0, 0, R0, R1, R0   # 0x56b4
        MOV_P            R1, 1, R0, R0, R0   # 0x56b8
        OR               R0, R2, R14, R0   # 0x56bc
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x56c0
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x56c4
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x56c8
        MOVI48           R0, 2147483647   # 0x56cc
        MOV_P            R1, 2, R0, R0, R0   # 0x56d2
        MOV_P            R1, 1, R0, R0, R0   # 0x56d6
        MOV_P            R1, 0, R0, R0, R0   # 0x56da
        MOVI             R2, 5   # 0x56de
L56e2:  LD_LOCAL         R0, 36   # 0x56e2
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x56e6
        LD_LOCAL         R13, 48   # 0x56ea
        BRA_PRED         4, L56f8   # 0x56ee
        ST_LOCAL         R1, 36   # 0x56f2
        C_MOV            R13, R2   # 0x56f6
L56f8:  MOVI             R1, 2   # 0x56f8
        SETP_LT_NP       P0, R0, R1, R13   # 0x56fc
        LD_LOCAL         R9, 76   # 0x5700
        LD_LOCAL         R10, 80   # 0x5704
        LD_LOCAL         R7, 84   # 0x5708
        LD_LOCAL         R3, 92   # 0x570c
        LD_LOCAL         R4, 56   # 0x5710
        BRA_PRED         0, L573c   # 0x5714
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x5718
        LD_LOCAL         R2, 96   # 0x571c
        BRA_PRED         0, L5774   # 0x5720
        SETP_EQ_NPI      P0, R0, R13, 1   # 0x5724
        BRA_PRED         0, L57aa   # 0x5728
        SETP_EQ_NPI      P0, R0, R13, 2   # 0x572c
        BRA_PRED         4, L57ec   # 0x5730
        MOVI48           R9, 1065353216   # 0x5734
        C_BRA            L5792   # 0x573a
L573c:  SETP_EQ_NPI      P0, R0, R13, 3   # 0x573c
        LD_LOCAL         R2, 96   # 0x5740
        BRA_PRED         0, L578c   # 0x5744
        SETP_EQ_NPI      P0, R0, R13, 4   # 0x5748
        BRA_PRED         0, L57cc   # 0x574c
        SETP_EQ_NPI      P0, R0, R13, 5   # 0x5750
        BRA_PRED         4, L57ec   # 0x5754
        MOVI48           R10, 3212836864   # 0x5758
        MOVI             R3, 0   # 0x575e
        MOVI             R4, 0   # 0x5762
        MOVI             R2, 0   # 0x5766
        MOVI             R7, 0   # 0x576a
        MOVI             R9, 0   # 0x576e
        C_BRA            L57ec   # 0x5772
L5774:  MOVI             R9, 0   # 0x5774
        MOVI48           R7, 1065353216   # 0x5778
        MOVI48           R4, 1048576000   # 0x577e
        MOVI48           R3, 1061158912   # 0x5784
        C_BRA            L57c0   # 0x578a
L578c:  MOVI48           R9, 3212836864   # 0x578c
L5792:  MOVI             R7, 0   # 0x5792
        MOVI48           R3, 1061158912   # 0x5796
        MOVI48           R4, 1061158912   # 0x579c
        MOVI48           R2, 1061158912   # 0x57a2
        C_BRA            L57c6   # 0x57a8
L57aa:  MOVI             R9, 0   # 0x57aa
        MOVI48           R7, 3212836864   # 0x57ae
        MOVI48           R4, 1061158912   # 0x57b4
        MOVI48           R3, 1048576000   # 0x57ba
L57c0:  MOVI48           R2, 1048576000   # 0x57c0
L57c6:  MOVI             R10, 0   # 0x57c6
        C_BRA            L57ec   # 0x57ca
L57cc:  MOVI48           R10, 1065353216   # 0x57cc
        MOVI             R7, 0   # 0x57d2
        MOVI48           R3, 1061158912   # 0x57d6
        MOVI48           R4, 1061158912   # 0x57dc
        MOVI48           R2, 1061158912   # 0x57e2
        MOVI             R9, 0   # 0x57e8
L57ec:  ST_LOCAL         R4, 56   # 0x57ec
        LD_LOCAL         R0, 12   # 0x57f0
        LD_LOCAL         R5, 36   # 0x57f4
        FFMA_F0          R14, R6, R5, R0   # 0x57f8
        LD_LOCAL         R0, 16   # 0x57fc
        LD_LOCAL         R4, 32   # 0x5800
        FFMA_F0          R11, R4, R5, R0   # 0x5804
        LD_LOCAL         R0, 20   # 0x5808
        LD_LOCAL         R4, 24   # 0x580c
        FFMA_F0          R5, R4, R5, R0   # 0x5810
        MOVI48           R0, 4294967295   # 0x5814
        SETP_LT_NP       P0, R0, R0, R13   # 0x581a
        ST_LOCAL         R5, 52   # 0x581e
        ST_LOCAL         R11, 64   # 0x5822
        ST_LOCAL         R14, 48   # 0x5826
        BRA_PRED         4, L584a   # 0x582a
        MOVI             R0, 0   # 0x582e
        ST_LOCAL         R0, 68   # 0x5832
        MOVI             R5, 0   # 0x5836
        MOVI             R1, 0   # 0x583a
        MOVI             R11, 0   # 0x583e
        MOVI             R14, 0   # 0x5842
        BRA              L5b10   # 0x5846
L584a:  LD_GLOBAL        R13, R1, 28   # 0x584a
        LD_LOCAL         R0, 44   # 0x584e
        ST_LOCAL         R0, 44   # 0x5852
        MULI             R3, R0, 40   # 0x5856
        LD_GLOBAL_IDX    R0, R13, R3, 0, 8   # 0x585a
        FSUB             R1, R14, R0, R0   # 0x585e
        ST_LOCAL         R1, 80   # 0x5862
        LD_GLOBAL_IDX    R0, R13, R3, 0, 4   # 0x5866
        FSUB             R2, R11, R0, R0   # 0x586a
        ST_LOCAL         R2, 76   # 0x586e
        LD_GLOBAL_IDX    R0, R13, R3, 0, 0   # 0x5872
        FSUB             R0, R5, R0, R0   # 0x5876
        ST_LOCAL         R0, 36   # 0x587a
        FMUL             R0, R0, R0, R0   # 0x587e
        FFMA_ACC_F0      R0, R2, R2   # 0x5882
        FFMA_F0          R5, R1, R1, R0   # 0x5884
        MOVI48           R2, 1266679808   # 0x5888
        FMUL             R0, R5, R2, R0   # 0x588e
        MOVI48           R10, 8388608   # 0x5892
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x5898
        SEL              R0, 0, R0, R5, R0   # 0x589c
        MOVI             R14, 0   # 0x58a0
        SEL              R4, 0, R12, R14, R0   # 0x58a4
        SHRI             R6, R0, 23   # 0x58a8
        SUB              R4, R6, R4, R0   # 0x58ac
        MOVI48           R1, 8388607   # 0x58b0
        C_AND            R0, R1   # 0x58b6
        MOVI48           R11, 8388607   # 0x58b8
        ADDI             R4, R4, -127   # 0x58be
        ANDI             R6, R4, 1   # 0x58c2
        SHLI             R6, R6, 23   # 0x58c6
        C_OR             R0, R6   # 0x58ca
        C_ADD            R0, R8   # 0x58cc
        RSQRT_F32        R6, R0, R0, R0   # 0x58ce
        FMUL             R7, R0, R6, R0   # 0x58d2
        MOVI48           R9, 1056964608   # 0x58d6
        C_FMUL           R6, R9   # 0x58dc
        MOVI48           R1, 1065353216   # 0x58de
        FNEG_F0          R8, R7, R0, R0   # 0x58e4
        FFMA_F0          R8, R8, R6, R9   # 0x58e8
        MOVI48           R12, 1056964608   # 0x58ec
        FFMA_ACC_F0      R7, R7, R8   # 0x58f2
        FNEG_F0          R9, R7, R0, R0   # 0x58f4
        FFMA_ACC_F0      R0, R9, R7   # 0x58f8
        FFMA_ACC_F0      R6, R6, R8   # 0x58fa
        FFMA_F0          R0, R0, R6, R7   # 0x58fc
        ANDI             R4, R4, 1022   # 0x5900
        SHLI             R4, R4, 22   # 0x5904
        C_ADD            R4, R0   # 0x5908
        MOVI48           R8, 2139095040   # 0x590a
        SETP_EQ_NP       P0, R0, R5, R8   # 0x5910
        MOV_P            R4, 0, R5, R0, R0   # 0x5914
        MOVI48           R7, 2147483647   # 0x5918
        AND              R0, R5, R7, R0   # 0x591e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x5922
        MOV_P            R4, 0, R5, R0, R0   # 0x5926
        SETP_LT_NPI      P0, R0, R5, 0   # 0x592a
        SEL              R5, 0, R7, R4, R0   # 0x592e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x5932
        MOV_P            R4, 0, R5, R0, R0   # 0x5936
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x593a
        MOV_P            R4, 0, R7, R0, R0   # 0x593e
        AND              R5, R4, R7, R0   # 0x5942
        FMUL             R0, R5, R2, R0   # 0x5946
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x594a
        SEL              R10, 0, R0, R5, R0   # 0x594e
        AND              R0, R10, R11, R0   # 0x5952
        C_OR             R0, R1   # 0x5956
        RCP_F32          R7, R0, R0, R0   # 0x5958
        FNEG_F0          R6, R0, R0, R0   # 0x595c
        FFMA_F0          R8, R6, R7, R1   # 0x5960
        FFMA_ACC_F0      R7, R7, R8   # 0x5964
        FFMA_F0          R8, R6, R7, R1   # 0x5966
        FFMA_ACC_F0      R7, R7, R8   # 0x596a
        FFMA_F0          R8, R6, R7, R1   # 0x596c
        FFMA_ACC_F0      R7, R8, R7   # 0x5970
        ADDI             R8, R7, -1   # 0x5972
        FSUB             R9, R7, R8, R0   # 0x5976
        C_FMUL           R9, R12   # 0x597a
        MOVI             R2, 24   # 0x597c
        FFMA_F0          R11, R6, R7, R1   # 0x5980
        FFMA_F0          R0, R0, R9, R11   # 0x5984
        ANDI             R9, R7, 1   # 0x5988
        SETP_NE_NPI      P1, R0, R9, 0   # 0x598c
        SEL              R9, 1, R8, R7, R0   # 0x5990
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5994
        SEL              R9, 2, R9, R7, R0   # 0x5998
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x599c
        MOV_P            R9, 2, R8, R0, R0   # 0x59a0
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x59a4
        SEL              R0, 2, R9, R7, R0   # 0x59a8
        ADDI             R8, R7, 1   # 0x59ac
        FSUB             R7, R8, R7, R0   # 0x59b0
        MOVI48           R9, 1056964608   # 0x59b4
        C_FMUL           R7, R9   # 0x59ba
        SEL              R9, 1, R8, R0, R0   # 0x59bc
        FFMA_F0          R7, R6, R7, R11   # 0x59c0
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x59c4
        SEL              R9, 1, R9, R0, R0   # 0x59c8
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x59cc
        MOV_P            R9, 1, R8, R0, R0   # 0x59d0
        SETP_LT_F_NP     P1, R0, R14, R11   # 0x59d4
        MOV_P            R0, 1, R9, R0, R0   # 0x59d8
        SHRI             R7, R10, 23   # 0x59dc
        SEL              R8, 0, R2, R14, R0   # 0x59e0
        SUB              R7, R8, R7, R0   # 0x59e4
        SHRI             R8, R0, 23   # 0x59e8
        ADD              R10, R8, R7, R0   # 0x59ec
        MOVI48           R7, 4294967170   # 0x59f0
        C_SUB            R7, R10   # 0x59f6
        SETP_LT_NP       P0, R0, R2, R7   # 0x59f8
        ST_PRED_LOCAL    1, 192   # 0x59fc
        MOV_P            R7, 0, R2, R0, R0   # 0x5a00
        FFMA_F0          R8, R6, R0, R1   # 0x5a04
        MOVI48           R1, 8388607   # 0x5a08
        C_AND            R0, R1   # 0x5a0e
        ADDI             R6, R7, -1   # 0x5a10
        MOVI             R1, 1   # 0x5a14
        SHL              R9, R1, R6, R0   # 0x5a18
        SHL              R11, R1, R7, R0   # 0x5a1c
        MOVI48           R1, 8388608   # 0x5a20
        OR               R12, R0, R1, R0   # 0x5a26
        SHR              R6, R12, R7, R0   # 0x5a2a
        ADDI             R7, R11, -1   # 0x5a2e
        C_AND            R7, R12   # 0x5a32
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x5a34
        ST_PRED_LOCAL    1, 196   # 0x5a38
        SETP_EQ_NP       P0, R0, R7, R9   # 0x5a3c
        ST_PRED_LOCAL    1, 200   # 0x5a40
        LD_LOCAL         R9, 76   # 0x5a44
        SHLI             R7, R10, 23   # 0x5a48
        C_OR             R0, R7   # 0x5a4c
        ANDI             R7, R6, 1   # 0x5a4e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5a52
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x5a56
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5a5a
        MOVI48           R8, 1065353216   # 0x5a5e
        PAND             P0, 2, 0   # 0x5a64
        POR              P0, 1, 0   # 0x5a66
        LD_PRED_LOCAL    2, 196   # 0x5a68
        PAND             P0, 1, 0   # 0x5a6c
        C_ADD            R0, R8   # 0x5a6e
        LD_PRED_LOCAL    2, 192   # 0x5a70
        POR              P0, 1, 0   # 0x5a74
        ADDI_P           R6, 0, R6, 1   # 0x5a76
        LD_PRED_LOCAL    1, 192   # 0x5a7a
        MOV_P            R6, 0, R14, R0, R0   # 0x5a7e
        MOVI48           R2, 4294967169   # 0x5a82
        SETP_LT_NP       P0, R0, R2, R10   # 0x5a88
        MOV_P            R6, 0, R0, R0, R0   # 0x5a8c
        MOVI             R0, 127   # 0x5a90
        SETP_LT_NP       P0, R0, R0, R10   # 0x5a94
        LD_LOCAL         R10, 80   # 0x5a98
        MOVI48           R1, 2139095040   # 0x5a9c
        MOV_P            R6, 0, R1, R0, R0   # 0x5aa2
        SETP_EQ_NP       P0, R0, R5, R1   # 0x5aa6
        MOV_P            R6, 0, R14, R0, R0   # 0x5aaa
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x5aae
        MOV_P            R6, 0, R1, R0, R0   # 0x5ab2
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x5ab6
        MOVI48           R0, 2147483648   # 0x5aba
        C_AND            R0, R4   # 0x5ac0
        LD_LOCAL         R4, 24   # 0x5ac2
        OR               R7, R6, R0, R0   # 0x5ac6
        LD_LOCAL         R6, 28   # 0x5aca
        MOVI48           R0, 2147483647   # 0x5ace
        MOV_P            R7, 0, R0, R0, R0   # 0x5ad4
        LD_LOCAL         R0, 44   # 0x5ad8
        C_SHLI           R0, 2   # 0x5adc
        ADDI             R0, R0, 2560   # 0x5ade
        LD_GLOBAL_IDX    R11, R13, R3, 0, 36   # 0x5ae2
        LD_GLOBAL_IDX    R1, R13, R3, 0, 32   # 0x5ae6
        LD_GLOBAL_IDX    R5, R13, R3, 0, 28   # 0x5aea
        LD_GLOBAL_IDX    R2, R13, R3, 0, 24   # 0x5aee
        LD_GLOBAL_IDX    R12, R13, R3, 0, 20   # 0x5af2
        ST_LOCAL         R12, 56   # 0x5af6
        LD_GLOBAL_IDX    R3, R13, R3, 0, 16   # 0x5afa
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x5afe
        ST_LOCAL         R0, 68   # 0x5b02
        C_FMUL           R10, R7   # 0x5b06
        C_FMUL           R9, R7   # 0x5b08
        LD_LOCAL         R0, 36   # 0x5b0a
        C_FMUL           R7, R0   # 0x5b0e
L5b10:  LD_LOCAL         R0, 128   # 0x5b10
        C_FMUL           R1, R0   # 0x5b14
        ST_LOCAL         R1, 44   # 0x5b16
        LD_LOCAL         R0, 132   # 0x5b1a
        FMUL             R12, R0, R5, R0   # 0x5b1e
        LD_LOCAL         R0, 124   # 0x5b22
        C_FMUL           R11, R0   # 0x5b26
        ST_LOCAL         R11, 36   # 0x5b28
        SETP_LT_F_NP     P0, R0, R14, R5   # 0x5b2c
        MOVI             R11, 2   # 0x5b30
        ST_LOCAL         R9, 76   # 0x5b34
        ST_LOCAL         R10, 80   # 0x5b38
        ST_LOCAL         R7, 84   # 0x5b3c
        BRA_PRED         4, L5b5c   # 0x5b40
        ST_LOCAL         R2, 96   # 0x5b44
        ST_LOCAL         R3, 92   # 0x5b48
        MOVI48           R1, 2147483647   # 0x5b4c
        MOVI48           R5, 8388607   # 0x5b52
        BRA              L6596   # 0x5b58
L5b5c:  FMUL             R0, R4, R7, R0   # 0x5b5c
        LD_LOCAL         R1, 32   # 0x5b60
        FFMA_ACC_F0      R0, R9, R1   # 0x5b64
        FFMA_F0          R1, R10, R6, R0   # 0x5b66
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x5b6a
        FNEG_F0          R11, R10, R0, R0   # 0x5b6e
        MOV_P            R11, 0, R10, R0, R0   # 0x5b72
        FNEG_F0          R5, R9, R0, R0   # 0x5b76
        MOV_P            R5, 0, R9, R0, R0   # 0x5b7a
        FNEG_F0          R14, R7, R0, R0   # 0x5b7e
        MOV_P            R14, 0, R7, R0, R0   # 0x5b82
        LD_LOCAL         R0, 88   # 0x5b86
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x5b8a
        ST_LOCAL         R5, 72   # 0x5b8e
        ST_LOCAL         R11, 112   # 0x5b92
        BRA_PRED         0, L5ddc   # 0x5b96
        LD_LOCAL         R13, 56   # 0x5b9a
        SETP_LT_F_NP     P0, R0, R2, R13   # 0x5b9e
        C_MOV            R4, R2   # 0x5ba2
        SEL              R2, 0, R13, R4, R0   # 0x5ba4
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x5ba8
        SEL              R0, 0, R3, R2, R0   # 0x5bac
        SETP_LT_F_NP     P0, R0, R13, R3   # 0x5bb0
        MOV_P            R2, 0, R0, R0, R0   # 0x5bb4
        ST_LOCAL         R3, 92   # 0x5bb8
        LD_LOCAL         R3, 136   # 0x5bbc
        SHLI             R0, R3, 13   # 0x5bc0
        C_XOR            R0, R3   # 0x5bc4
        SHRI             R5, R0, 17   # 0x5bc6
        C_XOR            R0, R5   # 0x5bca
        SHLI             R5, R0, 5   # 0x5bcc
        C_XOR            R0, R5   # 0x5bd0
        ST_LOCAL         R0, 136   # 0x5bd2
        SHRI             R0, R0, 8   # 0x5bd6
        CVT_F32_U32      R6, R0, R0, R0   # 0x5bda
        MOVI48           R0, 864026624   # 0x5bde
        C_FMUL           R6, R0   # 0x5be4
        MOVI             R11, 2   # 0x5be6
        SETP_LE_F_NP     P0, R0, R2, R6   # 0x5bea
        BRA_PRED         0, L5de8   # 0x5bee
        FABS_F0          R0, R2, R0, R0   # 0x5bf2
        MOVI48           R3, 1266679808   # 0x5bf6
        C_FMUL           R0, R3   # 0x5bfc
        MOVI48           R3, 2147483647   # 0x5bfe
        AND              R5, R2, R3, R0   # 0x5c04
        ST_LOCAL         R13, 56   # 0x5c08
        MOVI48           R3, 8388608   # 0x5c0c
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x5c12
        SEL              R11, 0, R0, R5, R0   # 0x5c16
        MOVI48           R0, 8388607   # 0x5c1a
        C_AND            R0, R11   # 0x5c20
        C_OR             R0, R8   # 0x5c22
        RCP_F32          R7, R0, R0, R0   # 0x5c24
        FNEG_F0          R10, R0, R0, R0   # 0x5c28
        MOVI48           R3, 1065353216   # 0x5c2c
        FFMA_F0          R8, R10, R7, R3   # 0x5c32
        FFMA_ACC_F0      R7, R7, R8   # 0x5c36
        FFMA_F0          R8, R10, R7, R3   # 0x5c38
        FFMA_ACC_F0      R7, R7, R8   # 0x5c3c
        FFMA_F0          R8, R10, R7, R3   # 0x5c3e
        FFMA_ACC_F0      R7, R8, R7   # 0x5c42
        ADDI             R8, R7, -1   # 0x5c44
        FSUB             R9, R7, R8, R0   # 0x5c48
        ST_LOCAL         R14, 120   # 0x5c4c
        MOVI48           R14, 1056964608   # 0x5c50
        C_FMUL           R9, R14   # 0x5c56
        ST_LOCAL         R12, 116   # 0x5c58
        FFMA_F0          R12, R10, R7, R3   # 0x5c5c
        FFMA_F0          R0, R0, R9, R12   # 0x5c60
        ANDI             R9, R7, 1   # 0x5c64
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5c68
        SEL              R9, 1, R8, R7, R0   # 0x5c6c
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5c70
        SEL              R9, 2, R9, R7, R0   # 0x5c74
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5c78
        MOV_P            R9, 2, R8, R0, R0   # 0x5c7c
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5c80
        SEL              R0, 2, R9, R7, R0   # 0x5c84
        ADDI             R8, R7, 1   # 0x5c88
        FSUB             R7, R8, R7, R0   # 0x5c8c
        C_FMUL           R7, R14   # 0x5c90
        SEL              R9, 1, R8, R0, R0   # 0x5c92
        FFMA_F0          R7, R10, R7, R12   # 0x5c96
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5c9a
        SEL              R9, 1, R9, R0, R0   # 0x5c9e
        MOVI             R13, 0   # 0x5ca2
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x5ca6
        MOV_P            R9, 1, R8, R0, R0   # 0x5caa
        MOVI             R7, 0   # 0x5cae
        SETP_LT_F_NP     P1, R0, R7, R12   # 0x5cb2
        MOV_P            R0, 1, R9, R0, R0   # 0x5cb6
        SHRI             R7, R11, 23   # 0x5cba
        MOVI             R11, 0   # 0x5cbe
        MOVI             R9, 24   # 0x5cc2
        SEL              R8, 0, R9, R11, R0   # 0x5cc6
        SUB              R7, R8, R7, R0   # 0x5cca
        SHRI             R8, R0, 23   # 0x5cce
        ADD              R12, R8, R7, R0   # 0x5cd2
        MOVI48           R7, 4294967170   # 0x5cd6
        C_SUB            R7, R12   # 0x5cdc
        SETP_LT_NP       P0, R0, R9, R7   # 0x5cde
        ST_PRED_LOCAL    1, 192   # 0x5ce2
        MOV_P            R7, 0, R9, R0, R0   # 0x5ce6
        FFMA_F0          R8, R10, R0, R3   # 0x5cea
        MOVI48           R3, 8388607   # 0x5cee
        C_AND            R0, R3   # 0x5cf4
        ADDI             R9, R7, -1   # 0x5cf6
        MOVI             R3, 1   # 0x5cfa
        SHL              R9, R3, R9, R0   # 0x5cfe
        SHL              R13, R3, R7, R0   # 0x5d02
        MOVI48           R3, 8388608   # 0x5d06
        OR               R14, R0, R3, R0   # 0x5d0c
        SHR              R10, R14, R7, R0   # 0x5d10
        ADDI             R7, R13, -1   # 0x5d14
        C_AND            R7, R14   # 0x5d18
        LD_LOCAL         R14, 120   # 0x5d1a
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x5d1e
        ST_PRED_LOCAL    1, 196   # 0x5d22
        SETP_EQ_NP       P0, R0, R7, R9   # 0x5d26
        ST_PRED_LOCAL    1, 200   # 0x5d2a
        LD_LOCAL         R9, 76   # 0x5d2e
        SHLI             R7, R12, 23   # 0x5d32
        C_OR             R0, R7   # 0x5d36
        ANDI             R7, R10, 1   # 0x5d38
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5d3c
        MOVI             R3, 0   # 0x5d40
        SETP_LT_F_NP     P1, R0, R3, R8   # 0x5d44
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5d48
        MOVI48           R8, 1065353216   # 0x5d4c
        PAND             P0, 2, 0   # 0x5d52
        POR              P0, 1, 0   # 0x5d54
        LD_PRED_LOCAL    2, 196   # 0x5d56
        PAND             P0, 1, 0   # 0x5d5a
        C_ADD            R0, R8   # 0x5d5c
        LD_PRED_LOCAL    2, 192   # 0x5d5e
        POR              P0, 1, 0   # 0x5d62
        ADDI_P           R10, 0, R10, 1   # 0x5d64
        LD_PRED_LOCAL    1, 192   # 0x5d68
        MOV_P            R10, 0, R11, R0, R0   # 0x5d6c
        MOVI48           R3, 4294967169   # 0x5d70
        SETP_LT_NP       P0, R0, R3, R12   # 0x5d76
        LD_LOCAL         R7, 56   # 0x5d7a
        MOV_P            R10, 0, R0, R0, R0   # 0x5d7e
        MOVI             R0, 127   # 0x5d82
        SETP_LT_NP       P0, R0, R0, R12   # 0x5d86
        LD_LOCAL         R12, 116   # 0x5d8a
        LD_LOCAL         R0, 84   # 0x5d8e
        MOVI48           R3, 2139095040   # 0x5d92
        MOV_P            R10, 0, R3, R0, R0   # 0x5d98
        SETP_EQ_NP       P0, R0, R5, R3   # 0x5d9c
        MOV_P            R10, 0, R11, R0, R0   # 0x5da0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x5da4
        MOV_P            R10, 0, R3, R0, R0   # 0x5da8
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x5dac
        MOVI48           R0, 2147483648   # 0x5db0
        C_AND            R0, R2   # 0x5db6
        C_OR             R0, R10   # 0x5db8
        LD_LOCAL         R10, 80   # 0x5dba
        MOVI48           R3, 2147483647   # 0x5dbe
        MOV_P            R0, 0, R3, R0, R0   # 0x5dc4
        LD_LOCAL         R3, 92   # 0x5dc8
        C_FMUL           R3, R0   # 0x5dcc
        C_FMUL           R7, R0   # 0x5dce
        ST_LOCAL         R7, 56   # 0x5dd0
        C_FMUL           R4, R0   # 0x5dd4
        ST_LOCAL         R4, 96   # 0x5dd6
        C_BRA            L5df0   # 0x5dda
L5ddc:  MOVI48           R5, 8388607   # 0x5ddc
        LD_LOCAL         R13, 48   # 0x5de2
        C_BRA            L5e0e   # 0x5de6
L5de8:  ST_LOCAL         R4, 96   # 0x5de8
        LD_LOCAL         R3, 92   # 0x5dec
L5df0:  LD_LOCAL         R13, 48   # 0x5df0
        SETP_LE_F_NP     P0, R0, R2, R6   # 0x5df4
        MOVI48           R5, 8388607   # 0x5df8
        LD_LOCAL         R2, 96   # 0x5dfe
        LD_LOCAL         R4, 24   # 0x5e02
        LD_LOCAL         R6, 28   # 0x5e06
        BRA_PRED         0, L658c   # 0x5e0a
L5e0e:  LD_LOCAL         R0, 124   # 0x5e0e
        C_FMUL           R0, R2   # 0x5e12
        ST_LOCAL         R0, 124   # 0x5e14
        LD_LOCAL         R0, 128   # 0x5e18
        LD_LOCAL         R7, 56   # 0x5e1c
        C_FMUL           R0, R7   # 0x5e20
        ST_LOCAL         R0, 128   # 0x5e22
        LD_LOCAL         R0, 132   # 0x5e26
        C_FMUL           R0, R3   # 0x5e2a
        ST_LOCAL         R0, 132   # 0x5e2c
        LD_LOCAL         R7, 68   # 0x5e30
        SETP_EQ_NPI      P0, R0, R7, 1   # 0x5e34
        ST_LOCAL         R3, 92   # 0x5e38
        ST_LOCAL         R2, 96   # 0x5e3c
        BRA_PRED         0, L652a   # 0x5e40
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5e44
        BRA_PRED         0, L65ae   # 0x5e48
        ST_LOCAL         R12, 116   # 0x5e4c
        LD_LOCAL         R0, 56   # 0x5e50
        ST_LOCAL         R0, 56   # 0x5e54
        MOVI48           R3, 864026624   # 0x5e58
        MOVI48           R5, 3212836864   # 0x5e5e
        LD_LOCAL         R6, 136   # 0x5e64
L5e68:  SHLI             R0, R6, 13   # 0x5e68
        C_XOR            R0, R6   # 0x5e6c
        SHRI             R1, R0, 17   # 0x5e6e
        C_XOR            R0, R1   # 0x5e72
        SHLI             R1, R0, 5   # 0x5e74
        C_XOR            R1, R0   # 0x5e78
        SHLI             R0, R1, 13   # 0x5e7a
        C_XOR            R0, R1   # 0x5e7e
        SHRI             R2, R0, 17   # 0x5e80
        C_XOR            R0, R2   # 0x5e84
        SHLI             R2, R0, 5   # 0x5e86
        XOR              R6, R2, R0, R0   # 0x5e8a
        C_SHRI           R1, 8   # 0x5e8e
        SHRI             R0, R6, 8   # 0x5e90
        CVT_F32_U32      R0, R0, R0, R0   # 0x5e94
        CVT_F32_U32      R1, R1, R0, R0   # 0x5e98
        C_FMUL           R0, R3   # 0x5e9c
        C_FMUL           R1, R3   # 0x5e9e
        C_FADD           R0, R0   # 0x5ea0
        C_FADD           R1, R1   # 0x5ea2
        C_FADD           R0, R5   # 0x5ea4
        C_FADD           R1, R5   # 0x5ea6
        FMUL             R2, R0, R0, R0   # 0x5ea8
        FFMA_ACC_F0      R2, R1, R1   # 0x5eac
        SETP_LE_F_NP     P0, R0, R8, R2   # 0x5eae
        BRA_PRED         0, L5e68   # 0x5eb2
        ST_LOCAL         R6, 136   # 0x5eb6
        FSUB             R5, R8, R2, R0   # 0x5eba
        MOVI48           R10, 1266679808   # 0x5ebe
        FMUL             R2, R5, R10, R0   # 0x5ec4
        MOVI48           R12, 8388608   # 0x5ec8
        SETP_LT_U_NP     P0, R0, R5, R12   # 0x5ece
        SEL              R2, 0, R2, R5, R0   # 0x5ed2
        MOVI             R3, 0   # 0x5ed6
        MOVI             R13, 24   # 0x5eda
        SEL              R4, 0, R13, R3, R0   # 0x5ede
        SHRI             R6, R2, 23   # 0x5ee2
        SUB              R4, R6, R4, R0   # 0x5ee6
        MOVI48           R3, 8388607   # 0x5eea
        C_AND            R2, R3   # 0x5ef0
        ADDI             R11, R4, -127   # 0x5ef2
        ANDI             R4, R11, 1   # 0x5ef6
        SHLI             R4, R4, 23   # 0x5efa
        C_OR             R2, R4   # 0x5efe
        C_ADD            R2, R8   # 0x5f00
        RSQRT_F32        R4, R2, R0, R0   # 0x5f02
        FMUL             R6, R2, R4, R0   # 0x5f06
        MOVI48           R3, 1056964608   # 0x5f0a
        C_FMUL           R4, R3   # 0x5f10
        FNEG_F0          R8, R6, R0, R0   # 0x5f12
        FFMA_F0          R8, R8, R4, R3   # 0x5f16
        FFMA_ACC_F0      R6, R6, R8   # 0x5f1a
        FNEG_F0          R9, R6, R0, R0   # 0x5f1c
        FFMA_ACC_F0      R2, R9, R6   # 0x5f20
        FFMA_ACC_F0      R4, R4, R8   # 0x5f22
        FFMA_F0          R2, R2, R4, R6   # 0x5f24
        ST_LOCAL         R2, 20   # 0x5f28
        LD_LOCAL         R2, 84   # 0x5f2c
        FABS_F0          R2, R2, R0, R0   # 0x5f30
        MOVI48           R3, 1036831949   # 0x5f34
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x5f3a
        MOVI48           R2, 1065353216   # 0x5f3e
        MOVI             R7, 0   # 0x5f44
        SEL              R4, 0, R7, R2, R0   # 0x5f48
        SEL              R6, 0, R2, R7, R0   # 0x5f4c
        FMUL             R2, R6, R14, R0   # 0x5f50
        LD_LOCAL         R9, 72   # 0x5f54
        FMUL             R8, R4, R9, R0   # 0x5f58
        FSUB             R3, R8, R2, R0   # 0x5f5c
        ST_LOCAL         R3, 16   # 0x5f60
        LD_LOCAL         R2, 112   # 0x5f64
        C_FMUL           R4, R2   # 0x5f68
        FMUL             R8, R14, R7, R0   # 0x5f6a
        FSUB             R4, R8, R4, R0   # 0x5f6e
        C_FMUL           R6, R2   # 0x5f72
        FMUL             R8, R9, R7, R0   # 0x5f74
        FSUB             R2, R6, R8, R0   # 0x5f78
        ST_LOCAL         R2, 12   # 0x5f7c
        FMUL             R8, R2, R2, R0   # 0x5f80
        FFMA_ACC_F0      R8, R4, R4   # 0x5f84
        FFMA_ACC_F0      R8, R3, R3   # 0x5f86
        FMUL             R10, R8, R10, R0   # 0x5f88
        SETP_LT_U_NP     P0, R0, R8, R12   # 0x5f8c
        SEL              R10, 0, R10, R8, R0   # 0x5f90
        MOVI             R2, 0   # 0x5f94
        SEL              R12, 0, R13, R2, R0   # 0x5f98
        SHRI             R13, R10, 23   # 0x5f9c
        SUB              R12, R13, R12, R0   # 0x5fa0
        MOVI48           R2, 8388607   # 0x5fa4
        C_AND            R10, R2   # 0x5faa
        ADDI             R12, R12, -127   # 0x5fac
        ANDI             R13, R12, 1   # 0x5fb0
        SHLI             R13, R13, 23   # 0x5fb4
        C_OR             R10, R13   # 0x5fb8
        MOVI48           R2, 1065353216   # 0x5fba
        C_ADD            R10, R2   # 0x5fc0
        RSQRT_F32        R13, R10, R0, R0   # 0x5fc2
        ST_LOCAL         R14, 120   # 0x5fc6
        FMUL             R14, R10, R13, R0   # 0x5fca
        MOVI48           R2, 1056964608   # 0x5fce
        C_FMUL           R13, R2   # 0x5fd4
        FNEG_F0          R6, R14, R0, R0   # 0x5fd6
        FFMA_F0          R6, R6, R13, R2   # 0x5fda
        FFMA_ACC_F0      R14, R14, R6   # 0x5fde
        FNEG_F0          R3, R14, R0, R0   # 0x5fe0
        FFMA_F0          R3, R3, R14, R10   # 0x5fe4
        FFMA_F0          R6, R13, R6, R13   # 0x5fe8
        FFMA_F0          R3, R3, R6, R14   # 0x5fec
        ANDI             R6, R11, 1022   # 0x5ff0
        SHLI             R6, R6, 22   # 0x5ff4
        LD_LOCAL         R2, 20   # 0x5ff8
        ADD              R10, R2, R6, R0   # 0x5ffc
        MOVI48           R2, 2139095040   # 0x6000
        SETP_EQ_NP       P0, R0, R5, R2   # 0x6006
        MOV_P            R10, 0, R5, R0, R0   # 0x600a
        MOVI48           R9, 2147483647   # 0x600e
        AND              R7, R5, R9, R0   # 0x6014
        ST_LOCAL         R7, 24   # 0x6018
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x601c
        MOV_P            R10, 0, R5, R0, R0   # 0x6020
        SETP_LT_NPI      P0, R0, R5, 0   # 0x6024
        SEL              R5, 0, R9, R10, R0   # 0x6028
        SETP_NE_NPI      P0, R0, R7, 0   # 0x602c
        MOV_P            R10, 0, R5, R0, R0   # 0x6030
        ANDI             R5, R12, 1022   # 0x6034
        SHLI             R5, R5, 22   # 0x6038
        C_ADD            R5, R3   # 0x603c
        SETP_EQ_NP       P0, R0, R8, R2   # 0x603e
        MOV_P            R5, 0, R8, R0, R0   # 0x6042
        AND              R3, R8, R9, R0   # 0x6046
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x604a
        MOV_P            R5, 0, R8, R0, R0   # 0x604e
        SETP_LT_NPI      P0, R0, R8, 0   # 0x6052
        SEL              R6, 0, R9, R5, R0   # 0x6056
        SETP_NE_NPI      P0, R0, R3, 0   # 0x605a
        MOV_P            R5, 0, R6, R0, R0   # 0x605e
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x6062
        MOV_P            R5, 0, R9, R0, R0   # 0x6066
        AND              R7, R5, R9, R0   # 0x606a
        MOVI48           R2, 1266679808   # 0x606e
        FMUL             R3, R7, R2, R0   # 0x6074
        MOVI48           R2, 8388608   # 0x6078
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x607e
        SEL              R12, 0, R3, R7, R0   # 0x6082
        MOVI48           R2, 8388607   # 0x6086
        AND              R3, R12, R2, R0   # 0x608c
        MOVI48           R2, 1065353216   # 0x6090
        C_OR             R3, R2   # 0x6096
        RCP_F32          R6, R3, R0, R0   # 0x6098
        FNEG_F0          R8, R3, R0, R0   # 0x609c
        FFMA_F0          R13, R8, R6, R2   # 0x60a0
        FFMA_ACC_F0      R6, R6, R13   # 0x60a4
        FFMA_F0          R13, R8, R6, R2   # 0x60a6
        FFMA_ACC_F0      R6, R6, R13   # 0x60aa
        FFMA_F0          R13, R8, R6, R2   # 0x60ac
        FFMA_ACC_F0      R6, R13, R6   # 0x60b0
        ADDI             R13, R6, -1   # 0x60b2
        FSUB             R14, R6, R13, R0   # 0x60b6
        MOVI48           R11, 1056964608   # 0x60ba
        C_FMUL           R14, R11   # 0x60c0
        FFMA_ACC_F0      R2, R8, R6   # 0x60c2
        FFMA_F0          R3, R3, R14, R2   # 0x60c4
        ANDI             R14, R6, 1   # 0x60c8
        SETP_NE_NPI      P1, R0, R14, 0   # 0x60cc
        SEL              R14, 1, R13, R6, R0   # 0x60d0
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x60d4
        SEL              R9, 2, R14, R6, R0   # 0x60d8
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x60dc
        MOV_P            R9, 2, R13, R0, R0   # 0x60e0
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x60e4
        SEL              R3, 2, R9, R6, R0   # 0x60e8
        ADDI             R9, R6, 1   # 0x60ec
        FSUB             R6, R9, R6, R0   # 0x60f0
        SEL              R13, 1, R9, R3, R0   # 0x60f4
        C_FMUL           R6, R11   # 0x60f8
        FFMA_F0          R6, R8, R6, R2   # 0x60fa
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x60fe
        SEL              R13, 1, R13, R3, R0   # 0x6102
        MOVI             R14, 0   # 0x6106
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x610a
        MOV_P            R13, 1, R9, R0, R0   # 0x610e
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x6112
        MOV_P            R3, 1, R13, R0, R0   # 0x6116
        SHRI             R2, R12, 23   # 0x611a
        MOVI             R9, 24   # 0x611e
        MOVI             R6, 0   # 0x6122
        SEL              R6, 0, R9, R6, R0   # 0x6126
        SUB              R2, R6, R2, R0   # 0x612a
        SHRI             R6, R3, 23   # 0x612e
        ADD              R12, R6, R2, R0   # 0x6132
        MOVI48           R2, 4294967170   # 0x6136
        C_SUB            R2, R12   # 0x613c
        SETP_LT_NP       P0, R0, R9, R2   # 0x613e
        ST_PRED_LOCAL    1, 192   # 0x6142
        MOV_P            R2, 0, R9, R0, R0   # 0x6146
        MOVI             R13, 1   # 0x614a
        SHL              R6, R13, R2, R0   # 0x614e
        ADDI             R6, R6, -1   # 0x6152
        MOVI48           R9, 1065353216   # 0x6156
        FFMA_ACC_F0      R9, R8, R3   # 0x615c
        MOVI48           R8, 8388607   # 0x615e
        C_AND            R3, R8   # 0x6164
        MOVI48           R8, 8388608   # 0x6166
        C_OR             R8, R3   # 0x616c
        C_AND            R6, R8   # 0x616e
        C_SHR            R8, R2   # 0x6170
        ADDI             R2, R2, -1   # 0x6172
        SHL              R2, R13, R2, R0   # 0x6176
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x617a
        ST_PRED_LOCAL    1, 196   # 0x617e
        SETP_EQ_NP       P2, R0, R6, R2   # 0x6182
        SHLI             R2, R12, 23   # 0x6186
        C_OR             R2, R3   # 0x618a
        ANDI             R3, R8, 1   # 0x618c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6190
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x6194
        PAND             P0, 1, 0   # 0x6198
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x619a
        POR              P0, 1, 0   # 0x619e
        PAND             P0, 2, 0   # 0x61a0
        LD_PRED_LOCAL    2, 192   # 0x61a2
        POR              P0, 1, 0   # 0x61a6
        ADDI_P           R8, 0, R8, 1   # 0x61a8
        MOVI             R6, 0   # 0x61ac
        LD_PRED_LOCAL    1, 192   # 0x61b0
        MOV_P            R8, 0, R6, R0, R0   # 0x61b4
        MOVI48           R3, 1065353216   # 0x61b8
        C_ADD            R2, R3   # 0x61be
        MOVI48           R3, 4294967169   # 0x61c0
        SETP_LT_NP       P0, R0, R3, R12   # 0x61c6
        MOV_P            R8, 0, R2, R0, R0   # 0x61ca
        MOVI             R2, 127   # 0x61ce
        SETP_LT_NP       P0, R0, R2, R12   # 0x61d2
        MOVI48           R3, 2139095040   # 0x61d6
        MOV_P            R8, 0, R3, R0, R0   # 0x61dc
        SETP_EQ_NP       P0, R0, R7, R3   # 0x61e0
        MOV_P            R8, 0, R6, R0, R0   # 0x61e4
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x61e8
        MOV_P            R8, 0, R3, R0, R0   # 0x61ec
        MOVI48           R2, 2147483648   # 0x61f0
        C_AND            R2, R5   # 0x61f6
        C_OR             R2, R8   # 0x61f8
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x61fa
        MOVI48           R13, 2139095040   # 0x61fe
        MOVI48           R14, 2147483647   # 0x6204
        MOV_P            R2, 0, R14, R0, R0   # 0x620a
        LD_LOCAL         R12, 16   # 0x620e
        C_FMUL           R12, R2   # 0x6212
        C_FMUL           R4, R2   # 0x6214
        LD_LOCAL         R3, 12   # 0x6216
        C_FMUL           R2, R3   # 0x621a
        LD_LOCAL         R8, 72   # 0x621c
        FMUL             R3, R8, R2, R0   # 0x6220
        LD_LOCAL         R11, 120   # 0x6224
        FMUL             R5, R11, R4, R0   # 0x6228
        FSUB             R3, R5, R3, R0   # 0x622c
        FMUL             R5, R11, R12, R0   # 0x6230
        LD_LOCAL         R7, 112   # 0x6234
        FMUL             R6, R7, R2, R0   # 0x6238
        FSUB             R5, R6, R5, R0   # 0x623c
        FMUL             R6, R7, R4, R0   # 0x6240
        C_MOV            R9, R7   # 0x6244
        FMUL             R7, R8, R12, R0   # 0x6246
        FSUB             R6, R7, R6, R0   # 0x624a
        C_FMUL           R12, R1   # 0x624e
        C_FMUL           R4, R1   # 0x6250
        C_FMUL           R2, R1   # 0x6252
        FFMA_F0          R1, R6, R0, R2   # 0x6254
        FFMA_F0          R2, R5, R0, R4   # 0x6258
        FFMA_F0          R0, R3, R0, R12   # 0x625c
        MOVI48           R3, 953267991   # 0x6260
        LD_LOCAL         R4, 48   # 0x6266
        FFMA_ACC_F0      R4, R9, R3   # 0x626a
        ST_LOCAL         R4, 12   # 0x626c
        LD_LOCAL         R4, 64   # 0x6270
        FFMA_ACC_F0      R4, R8, R3   # 0x6274
        ST_LOCAL         R4, 16   # 0x6276
        LD_LOCAL         R4, 52   # 0x627a
        FFMA_F0          R3, R11, R3, R4   # 0x627e
        ST_LOCAL         R3, 20   # 0x6282
        LD_LOCAL         R3, 24   # 0x6286
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x628a
        MOV_P            R10, 0, R14, R0, R0   # 0x628e
        FFMA_F0          R12, R9, R10, R0   # 0x6292
        FFMA_F0          R14, R8, R10, R2   # 0x6296
        FFMA_F0          R0, R11, R10, R1   # 0x629a
        ST_LOCAL         R0, 24   # 0x629e
        MOVI             R11, 0   # 0x62a2
        FMUL             R0, R0, R0, R0   # 0x62a6
        FFMA_ACC_F0      R0, R14, R14   # 0x62aa
        FFMA_F0          R3, R12, R12, R0   # 0x62ac
        MOVI48           R0, 1266679808   # 0x62b0
        FMUL             R0, R3, R0, R0   # 0x62b6
        MOVI48           R9, 8388608   # 0x62ba
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x62c0
        SEL              R0, 0, R0, R3, R0   # 0x62c4
        MOVI             R1, 24   # 0x62c8
        SEL              R2, 0, R1, R11, R0   # 0x62cc
        SHRI             R4, R0, 23   # 0x62d0
        SUB              R2, R4, R2, R0   # 0x62d4
        MOVI48           R8, 8388607   # 0x62d8
        C_AND            R0, R8   # 0x62de
        ADDI             R2, R2, -127   # 0x62e0
        ANDI             R4, R2, 1   # 0x62e4
        SHLI             R4, R4, 23   # 0x62e8
        C_OR             R0, R4   # 0x62ec
        MOVI48           R4, 1065353216   # 0x62ee
        C_ADD            R0, R4   # 0x62f4
        RSQRT_F32        R4, R0, R0, R0   # 0x62f6
        FMUL             R5, R0, R4, R0   # 0x62fa
        MOVI48           R1, 1056964608   # 0x62fe
        C_FMUL           R4, R1   # 0x6304
        FNEG_F0          R6, R5, R0, R0   # 0x6306
        FFMA_F0          R6, R6, R4, R1   # 0x630a
        FFMA_ACC_F0      R5, R5, R6   # 0x630e
        FNEG_F0          R7, R5, R0, R0   # 0x6310
        FFMA_ACC_F0      R0, R7, R5   # 0x6314
        FFMA_ACC_F0      R4, R4, R6   # 0x6316
        FFMA_F0          R0, R0, R4, R5   # 0x6318
        ANDI             R2, R2, 1022   # 0x631c
        SHLI             R2, R2, 22   # 0x6320
        C_ADD            R2, R0   # 0x6324
        SETP_EQ_NP       P0, R0, R3, R13   # 0x6326
        MOV_P            R2, 0, R3, R0, R0   # 0x632a
        MOVI48           R5, 2147483647   # 0x632e
        AND              R0, R3, R5, R0   # 0x6334
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x6338
        MOV_P            R2, 0, R3, R0, R0   # 0x633c
        SETP_LT_NPI      P0, R0, R3, 0   # 0x6340
        SEL              R3, 0, R5, R2, R0   # 0x6344
        SETP_NE_NPI      P0, R0, R0, 0   # 0x6348
        MOV_P            R2, 0, R3, R0, R0   # 0x634c
        SETP_LT_U_NP     P0, R0, R13, R0   # 0x6350
        MOV_P            R2, 0, R5, R0, R0   # 0x6354
        AND              R3, R2, R5, R0   # 0x6358
        MOVI48           R0, 1266679808   # 0x635c
        FMUL             R0, R3, R0, R0   # 0x6362
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x6366
        SEL              R5, 0, R0, R3, R0   # 0x636a
        AND              R0, R5, R8, R0   # 0x636e
        MOVI48           R4, 1065353216   # 0x6372
        C_OR             R0, R4   # 0x6378
        RCP_F32          R6, R0, R0, R0   # 0x637a
        FNEG_F0          R4, R0, R0, R0   # 0x637e
        MOVI48           R7, 1065353216   # 0x6382
        FFMA_ACC_F0      R7, R4, R6   # 0x6388
        FFMA_ACC_F0      R6, R6, R7   # 0x638a
        MOVI48           R7, 1065353216   # 0x638c
        FFMA_ACC_F0      R7, R4, R6   # 0x6392
        FFMA_ACC_F0      R6, R6, R7   # 0x6394
        MOVI48           R7, 1065353216   # 0x6396
        FFMA_ACC_F0      R7, R4, R6   # 0x639c
        FFMA_ACC_F0      R6, R7, R6   # 0x639e
        ADDI             R7, R6, -1   # 0x63a0
        FSUB             R8, R6, R7, R0   # 0x63a4
        C_FMUL           R8, R1   # 0x63a8
        MOVI48           R9, 1065353216   # 0x63aa
        FFMA_ACC_F0      R9, R4, R6   # 0x63b0
        FFMA_F0          R0, R0, R8, R9   # 0x63b2
        ANDI             R8, R6, 1   # 0x63b6
        SETP_NE_NPI      P1, R0, R8, 0   # 0x63ba
        SEL              R8, 1, R7, R6, R0   # 0x63be
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x63c2
        SEL              R8, 2, R8, R6, R0   # 0x63c6
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x63ca
        MOV_P            R8, 2, R7, R0, R0   # 0x63ce
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x63d2
        SEL              R0, 2, R8, R6, R0   # 0x63d6
        ADDI             R7, R6, 1   # 0x63da
        FSUB             R6, R7, R6, R0   # 0x63de
        C_FMUL           R6, R1   # 0x63e2
        SEL              R8, 1, R7, R0, R0   # 0x63e4
        FFMA_F0          R6, R4, R6, R9   # 0x63e8
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x63ec
        SEL              R8, 1, R8, R0, R0   # 0x63f0
        MOVI             R1, 0   # 0x63f4
        SETP_LT_F_NP     P1, R0, R1, R6   # 0x63f8
        MOV_P            R8, 1, R7, R0, R0   # 0x63fc
        SETP_LT_F_NP     P1, R0, R1, R9   # 0x6400
        MOV_P            R0, 1, R8, R0, R0   # 0x6404
        SHRI             R5, R5, 23   # 0x6408
        MOVI             R7, 24   # 0x640c
        SEL              R6, 0, R7, R11, R0   # 0x6410
        SUB              R5, R6, R5, R0   # 0x6414
        SHRI             R6, R0, 23   # 0x6418
        C_ADD            R5, R6   # 0x641c
        MOVI48           R6, 4294967170   # 0x641e
        C_SUB            R6, R5   # 0x6424
        SETP_LT_NP       P0, R0, R7, R6   # 0x6426
        ST_PRED_LOCAL    1, 192   # 0x642a
        MOVI             R7, 24   # 0x642e
        MOV_P            R6, 0, R7, R0, R0   # 0x6432
        MOVI48           R7, 1065353216   # 0x6436
        FFMA_ACC_F0      R7, R4, R0   # 0x643c
        MOVI48           R4, 8388607   # 0x643e
        C_AND            R0, R4   # 0x6444
        ADDI             R4, R6, -1   # 0x6446
        MOVI             R9, 1   # 0x644a
        SHL              R8, R9, R4, R0   # 0x644e
        C_SHL            R9, R6   # 0x6452
        MOVI48           R4, 8388608   # 0x6454
        OR               R10, R0, R4, R0   # 0x645a
        SHR              R4, R10, R6, R0   # 0x645e
        ADDI             R6, R9, -1   # 0x6462
        C_AND            R6, R10   # 0x6466
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x6468
        ST_PRED_LOCAL    1, 196   # 0x646c
        SETP_EQ_NP       P0, R0, R6, R8   # 0x6470
        ST_PRED_LOCAL    1, 200   # 0x6474
        MOVI48           R8, 1065353216   # 0x6478
        SHLI             R6, R5, 23   # 0x647e
        C_OR             R0, R6   # 0x6482
        ANDI             R6, R4, 1   # 0x6484
        SETP_NE_NPI      P0, R0, R6, 0   # 0x6488
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x648c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6490
        PAND             P0, 2, 0   # 0x6494
        POR              P0, 1, 0   # 0x6496
        LD_PRED_LOCAL    2, 196   # 0x6498
        PAND             P0, 1, 0   # 0x649c
        C_ADD            R0, R8   # 0x649e
        LD_PRED_LOCAL    2, 192   # 0x64a0
        POR              P0, 1, 0   # 0x64a4
        ADDI_P           R4, 0, R4, 1   # 0x64a6
        LD_PRED_LOCAL    1, 192   # 0x64aa
        MOV_P            R4, 0, R11, R0, R0   # 0x64ae
        MOVI48           R1, 4294967169   # 0x64b2
        SETP_LT_NP       P0, R0, R1, R5   # 0x64b8
        MOV_P            R4, 0, R0, R0, R0   # 0x64bc
        MOVI             R0, 127   # 0x64c0
        SETP_LT_NP       P0, R0, R0, R5   # 0x64c4
        MOVI48           R5, 8388607   # 0x64c8
        MOV_P            R4, 0, R13, R0, R0   # 0x64ce
        SETP_EQ_NP       P0, R0, R3, R13   # 0x64d2
        MOV_P            R4, 0, R11, R0, R0   # 0x64d6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x64da
        MOV_P            R4, 0, R13, R0, R0   # 0x64de
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x64e2
        MOVI48           R0, 2147483648   # 0x64e6
        C_AND            R0, R2   # 0x64ec
        C_OR             R0, R4   # 0x64ee
        MOVI48           R1, 2147483647   # 0x64f0
        MOV_P            R0, 0, R1, R0, R0   # 0x64f6
        C_FMUL           R12, R0   # 0x64fa
        ST_LOCAL         R12, 28   # 0x64fc
        C_FMUL           R14, R0   # 0x6500
        LD_LOCAL         R1, 24   # 0x6502
        C_FMUL           R0, R1   # 0x6506
        ST_LOCAL         R0, 24   # 0x6508
        MOVI48           R1, 2147483647   # 0x650c
        LD_LOCAL         R2, 100   # 0x6512
        LD_LOCAL         R3, 104   # 0x6516
        LD_LOCAL         R4, 108   # 0x651a
        LD_LOCAL         R9, 56   # 0x651e
        LD_LOCAL         R12, 116   # 0x6522
        BRA              L6f82   # 0x6526
L652a:  MOVI48           R0, 953267991   # 0x652a
        LD_LOCAL         R2, 112   # 0x6530
        FFMA_F0          R2, R2, R0, R13   # 0x6534
        ST_LOCAL         R2, 12   # 0x6538
        LD_LOCAL         R2, 64   # 0x653c
        LD_LOCAL         R3, 72   # 0x6540
        FFMA_ACC_F0      R2, R3, R0   # 0x6544
        ST_LOCAL         R2, 16   # 0x6546
        LD_LOCAL         R2, 52   # 0x654a
        FFMA_F0          R0, R14, R0, R2   # 0x654e
        ST_LOCAL         R0, 20   # 0x6552
        MOVI48           R0, 3221225472   # 0x6556
        C_FMUL           R1, R0   # 0x655c
        FFMA_ACC_F0      R6, R10, R1   # 0x655e
        ST_LOCAL         R6, 28   # 0x6560
        LD_LOCAL         R14, 32   # 0x6564
        FFMA_ACC_F0      R14, R9, R1   # 0x6568
        LD_LOCAL         R0, 84   # 0x656a
        FFMA_ACC_F0      R4, R0, R1   # 0x656e
        ST_LOCAL         R4, 24   # 0x6570
        MOVI             R11, 0   # 0x6574
        MOVI48           R1, 2147483647   # 0x6578
        LD_LOCAL         R2, 100   # 0x657e
        LD_LOCAL         R3, 104   # 0x6582
        LD_LOCAL         R4, 108   # 0x6586
        C_BRA            L65a6   # 0x658a
L658c:  ST_LOCAL         R3, 92   # 0x658c
        MOVI48           R1, 2147483647   # 0x6590
L6596:  LD_LOCAL         R2, 100   # 0x6596
        LD_LOCAL         R3, 104   # 0x659a
        LD_LOCAL         R4, 108   # 0x659e
        LD_LOCAL         R14, 32   # 0x65a2
L65a6:  LD_LOCAL         R9, 56   # 0x65a6
        BRA              L6f82   # 0x65aa
L65ae:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x65ae
        MOVI48           R0, 1055100474   # 0x65b2
        MOVI48           R2, 1074790400   # 0x65b8
        SEL              R0, 0, R0, R2, R0   # 0x65be
        ST_LOCAL         R0, 16   # 0x65c2
        FMUL             R0, R4, R14, R0   # 0x65c6
        C_MOV            R2, R1   # 0x65ca
        LD_LOCAL         R1, 32   # 0x65cc
        LD_LOCAL         R5, 72   # 0x65d0
        FFMA_ACC_F0      R0, R1, R5   # 0x65d4
        LD_LOCAL         R11, 112   # 0x65d6
        FFMA_F0          R7, R6, R11, R0   # 0x65da
        MOVI48           R3, 3221225472   # 0x65de
        ST_LOCAL         R2, 20   # 0x65e4
        FMUL             R3, R2, R3, R0   # 0x65e8
        FFMA_F0          R0, R10, R3, R6   # 0x65ec
        ST_LOCAL         R0, 68   # 0x65f0
        FFMA_F0          R0, R9, R3, R1   # 0x65f4
        ST_LOCAL         R0, 144   # 0x65f8
        LD_LOCAL         R0, 84   # 0x65fc
        FFMA_F0          R0, R0, R3, R4   # 0x6600
        ST_LOCAL         R0, 148   # 0x6604
        ST_LOCAL         R7, 12   # 0x6608
        FMUL             R3, R7, R7, R0   # 0x660c
        FSUB             R3, R8, R3, R0   # 0x6610
        LD_LOCAL         R0, 16   # 0x6614
        C_FMUL           R3, R0   # 0x6618
        FSUB             R0, R8, R3, R0   # 0x661a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x661e
        ST_LOCAL         R0, 140   # 0x6622
        BRA_PRED         0, L6c78   # 0x6626
        LD_LOCAL         R2, 68   # 0x662a
        ST_LOCAL         R14, 120   # 0x662e
        ST_LOCAL         R12, 116   # 0x6632
        LD_LOCAL         R2, 56   # 0x6636
        ST_LOCAL         R2, 56   # 0x663a
        MOVI48           R2, 1266679808   # 0x663e
        FMUL             R2, R0, R2, R0   # 0x6644
        C_MOV            R11, R0   # 0x6648
        MOVI48           R0, 8388608   # 0x664a
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x6650
        SEL              R2, 0, R2, R11, R0   # 0x6654
        MOVI             R0, 24   # 0x6658
        MOVI             R1, 0   # 0x665c
        SEL              R3, 0, R0, R1, R0   # 0x6660
        C_MOV            R0, R4   # 0x6664
        SHRI             R4, R2, 23   # 0x6666
        SUB              R3, R4, R3, R0   # 0x666a
        MOVI48           R4, 8388607   # 0x666e
        C_AND            R2, R4   # 0x6674
        ADDI             R3, R3, -127   # 0x6676
        ANDI             R4, R3, 1   # 0x667a
        SHLI             R4, R4, 23   # 0x667e
        C_OR             R2, R4   # 0x6682
        C_ADD            R2, R8   # 0x6684
        RSQRT_F32        R4, R2, R0, R0   # 0x6686
        FMUL             R5, R2, R4, R0   # 0x668a
        MOVI48           R14, 1056964608   # 0x668e
        C_FMUL           R4, R14   # 0x6694
        C_MOV            R13, R6   # 0x6696
        FNEG_F0          R6, R5, R0, R0   # 0x6698
        FFMA_F0          R6, R6, R4, R14   # 0x669c
        FFMA_ACC_F0      R5, R5, R6   # 0x66a0
        FNEG_F0          R7, R5, R0, R0   # 0x66a2
        FFMA_ACC_F0      R2, R7, R5   # 0x66a6
        FFMA_ACC_F0      R4, R4, R6   # 0x66a8
        FFMA_F0          R2, R2, R4, R5   # 0x66aa
        ANDI             R3, R3, 1022   # 0x66ae
        SHLI             R3, R3, 22   # 0x66b2
        C_ADD            R2, R3   # 0x66b6
        MOVI48           R12, 2139095040   # 0x66b8
        SETP_EQ_NP       P0, R0, R11, R12   # 0x66be
        MOV_P            R2, 0, R11, R0, R0   # 0x66c2
        MOVI48           R6, 2147483647   # 0x66c6
        AND              R3, R11, R6, R0   # 0x66cc
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x66d0
        MOV_P            R2, 0, R11, R0, R0   # 0x66d4
        SETP_LT_NPI      P0, R0, R11, 0   # 0x66d8
        SEL              R4, 0, R6, R2, R0   # 0x66dc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x66e0
        MOV_P            R2, 0, R4, R0, R0   # 0x66e4
        LD_LOCAL         R1, 20   # 0x66e8
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x66ec
        MOVI48           R1, 1059760811   # 0x66f0
        MOVI48           R4, 1069547520   # 0x66f6
        SEL              R1, 0, R1, R4, R0   # 0x66fc
        POR              P1, 0, 0   # 0x6700
        ST_PRED_LOCAL    2, 188   # 0x6702
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x6706
        MOV_P            R2, 0, R6, R0, R0   # 0x670a
        C_FMUL           R0, R1   # 0x670e
        LD_LOCAL         R4, 32   # 0x6710
        C_FMUL           R4, R1   # 0x6714
        C_FMUL           R13, R1   # 0x6716
        LD_LOCAL         R3, 12   # 0x6718
        C_FMUL           R1, R3   # 0x671c
        C_FADD           R1, R2   # 0x671e
        FNEG_F0          R2, R1, R0, R0   # 0x6720
        MOV_P            R2, 1, R1, R0, R0   # 0x6724
        FMUL             R1, R10, R2, R0   # 0x6728
        FSUB             R3, R13, R1, R0   # 0x672c
        ST_LOCAL         R3, 16   # 0x6730
        FMUL             R1, R9, R2, R0   # 0x6734
        FSUB             R4, R4, R1, R0   # 0x6738
        LD_LOCAL         R1, 84   # 0x673c
        C_FMUL           R2, R1   # 0x6740
        FSUB             R0, R0, R2, R0   # 0x6742
        FMUL             R2, R0, R0, R0   # 0x6746
        FFMA_ACC_F0      R2, R4, R4   # 0x674a
        FFMA_F0          R5, R3, R3, R2   # 0x674c
        MOVI48           R1, 1266679808   # 0x6750
        FMUL             R2, R5, R1, R0   # 0x6756
        MOVI48           R1, 8388608   # 0x675a
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x6760
        SEL              R2, 0, R2, R5, R0   # 0x6764
        MOVI             R1, 24   # 0x6768
        MOVI             R3, 0   # 0x676c
        SEL              R3, 0, R1, R3, R0   # 0x6770
        SHRI             R7, R2, 23   # 0x6774
        SUB              R3, R7, R3, R0   # 0x6778
        MOVI48           R11, 8388607   # 0x677c
        C_AND            R2, R11   # 0x6782
        ADDI             R3, R3, -127   # 0x6784
        ANDI             R7, R3, 1   # 0x6788
        SHLI             R7, R7, 23   # 0x678c
        C_OR             R2, R7   # 0x6790
        C_ADD            R2, R8   # 0x6792
        RSQRT_F32        R7, R2, R0, R0   # 0x6794
        MOVI48           R1, 1065353216   # 0x6798
        FMUL             R8, R2, R7, R0   # 0x679e
        C_FMUL           R7, R14   # 0x67a2
        FNEG_F0          R9, R8, R0, R0   # 0x67a4
        FFMA_F0          R9, R9, R7, R14   # 0x67a8
        FFMA_ACC_F0      R8, R8, R9   # 0x67ac
        FNEG_F0          R10, R8, R0, R0   # 0x67ae
        FFMA_ACC_F0      R2, R10, R8   # 0x67b2
        FFMA_ACC_F0      R7, R7, R9   # 0x67b4
        FFMA_F0          R2, R2, R7, R8   # 0x67b6
        ANDI             R3, R3, 1022   # 0x67ba
        SHLI             R3, R3, 22   # 0x67be
        C_ADD            R2, R3   # 0x67c2
        SETP_EQ_NP       P0, R0, R5, R12   # 0x67c4
        MOV_P            R2, 0, R5, R0, R0   # 0x67c8
        AND              R3, R5, R6, R0   # 0x67cc
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x67d0
        MOV_P            R2, 0, R5, R0, R0   # 0x67d4
        SETP_LT_NPI      P0, R0, R5, 0   # 0x67d8
        SEL              R5, 0, R6, R2, R0   # 0x67dc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x67e0
        MOV_P            R2, 0, R5, R0, R0   # 0x67e4
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x67e8
        MOV_P            R2, 0, R6, R0, R0   # 0x67ec
        AND              R5, R2, R6, R0   # 0x67f0
        MOVI48           R3, 1266679808   # 0x67f4
        FMUL             R3, R5, R3, R0   # 0x67fa
        MOVI48           R6, 8388608   # 0x67fe
        SETP_LT_U_NP     P1, R0, R5, R6   # 0x6804
        SEL              R8, 1, R3, R5, R0   # 0x6808
        AND              R3, R8, R11, R0   # 0x680c
        C_OR             R3, R1   # 0x6810
        RCP_F32          R9, R3, R0, R0   # 0x6812
        FNEG_F0          R7, R3, R0, R0   # 0x6816
        FFMA_F0          R10, R7, R9, R1   # 0x681a
        FFMA_ACC_F0      R9, R9, R10   # 0x681e
        FFMA_F0          R10, R7, R9, R1   # 0x6820
        FFMA_ACC_F0      R9, R9, R10   # 0x6824
        FFMA_F0          R10, R7, R9, R1   # 0x6826
        FFMA_F0          R10, R10, R9, R9   # 0x682a
        ADDI             R9, R10, -1   # 0x682e
        FSUB             R11, R10, R9, R0   # 0x6832
        C_FMUL           R11, R14   # 0x6836
        FFMA_F0          R12, R7, R10, R1   # 0x6838
        FFMA_F0          R3, R3, R11, R12   # 0x683c
        ANDI             R11, R10, 1   # 0x6840
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6844
        SEL              R11, 2, R9, R10, R0   # 0x6848
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x684c
        SEL              R11, 0, R11, R10, R0   # 0x6850
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x6854
        MOV_P            R11, 0, R9, R0, R0   # 0x6858
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x685c
        SEL              R9, 0, R11, R10, R0   # 0x6860
        ADDI             R3, R10, 1   # 0x6864
        FSUB             R10, R3, R10, R0   # 0x6868
        SEL              R11, 2, R3, R9, R0   # 0x686c
        C_FMUL           R10, R14   # 0x6870
        FFMA_F0          R10, R7, R10, R12   # 0x6872
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x6876
        SEL              R11, 0, R11, R9, R0   # 0x687a
        MOVI             R6, 0   # 0x687e
        SETP_LT_F_NP     P0, R0, R6, R10   # 0x6882
        MOV_P            R11, 0, R3, R0, R0   # 0x6886
        SETP_LT_F_NP     P0, R0, R6, R12   # 0x688a
        MOV_P            R9, 0, R11, R0, R0   # 0x688e
        SHRI             R3, R8, 23   # 0x6892
        MOVI             R11, 24   # 0x6896
        SEL              R8, 1, R11, R6, R0   # 0x689a
        SUB              R3, R8, R3, R0   # 0x689e
        SHRI             R8, R9, 23   # 0x68a2
        ADD              R10, R8, R3, R0   # 0x68a6
        MOVI48           R3, 4294967170   # 0x68aa
        C_SUB            R3, R10   # 0x68b0
        SETP_LT_NP       P0, R0, R11, R3   # 0x68b2
        ST_PRED_LOCAL    1, 196   # 0x68b6
        MOVI             R8, 24   # 0x68ba
        MOV_P            R3, 0, R8, R0, R0   # 0x68be
        ADDI             R8, R3, -1   # 0x68c2
        MOVI             R12, 1   # 0x68c6
        SHL              R11, R12, R8, R0   # 0x68ca
        C_SHL            R12, R3   # 0x68ce
        MOVI48           R8, 8388607   # 0x68d0
        AND              R13, R9, R8, R0   # 0x68d6
        MOVI48           R8, 8388608   # 0x68da
        OR               R14, R13, R8, R0   # 0x68e0
        SHR              R8, R14, R3, R0   # 0x68e4
        ADDI             R3, R12, -1   # 0x68e8
        C_AND            R3, R14   # 0x68ec
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x68ee
        ST_PRED_LOCAL    1, 200   # 0x68f2
        MOVI48           R12, 2147483647   # 0x68f6
        SETP_EQ_NP       P0, R0, R3, R11   # 0x68fc
        ST_PRED_LOCAL    1, 204   # 0x6900
        SHLI             R3, R10, 23   # 0x6904
        C_OR             R3, R13   # 0x6908
        FFMA_F0          R7, R7, R9, R1   # 0x690a
        ANDI             R9, R8, 1   # 0x690e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6912
        SETP_LT_F_NP     P1, R0, R6, R7   # 0x6916
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x691a
        PAND             P0, 2, 0   # 0x691e
        POR              P0, 1, 0   # 0x6920
        LD_PRED_LOCAL    2, 200   # 0x6922
        PAND             P0, 1, 0   # 0x6926
        C_ADD            R3, R1   # 0x6928
        LD_PRED_LOCAL    2, 196   # 0x692a
        POR              P0, 1, 0   # 0x692e
        ADDI_P           R8, 0, R8, 1   # 0x6930
        LD_PRED_LOCAL    1, 196   # 0x6934
        MOV_P            R8, 0, R6, R0, R0   # 0x6938
        MOVI48           R1, 4294967169   # 0x693c
        SETP_LT_NP       P0, R0, R1, R10   # 0x6942
        MOV_P            R8, 0, R3, R0, R0   # 0x6946
        MOVI             R1, 127   # 0x694a
        SETP_LT_NP       P0, R0, R1, R10   # 0x694e
        MOVI48           R1, 2139095040   # 0x6952
        MOV_P            R8, 0, R1, R0, R0   # 0x6958
        SETP_EQ_NP       P0, R0, R5, R1   # 0x695c
        MOV_P            R8, 0, R6, R0, R0   # 0x6960
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x6964
        MOV_P            R8, 0, R1, R0, R0   # 0x6968
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x696c
        MOVI48           R1, 2147483648   # 0x6970
        C_AND            R2, R1   # 0x6976
        C_OR             R2, R8   # 0x6978
        MOVI48           R8, 1065353216   # 0x697a
        MOV_P            R2, 0, R12, R0, R0   # 0x6980
        C_FMUL           R4, R2   # 0x6984
        C_FMUL           R0, R2   # 0x6986
        ST_LOCAL         R0, 28   # 0x6988
        LD_LOCAL         R1, 84   # 0x698c
        FMUL             R3, R1, R0, R0   # 0x6990
        ST_LOCAL         R4, 24   # 0x6994
        LD_LOCAL         R0, 76   # 0x6998
        FFMA_ACC_F0      R3, R4, R0   # 0x699c
        LD_LOCAL         R0, 16   # 0x699e
        C_FMUL           R2, R0   # 0x69a2
        LD_LOCAL         R0, 80   # 0x69a4
        FFMA_ACC_F0      R3, R2, R0   # 0x69a8
        LD_LOCAL         R0, 12   # 0x69aa
        FNEG_F0          R0, R0, R0, R0   # 0x69ae
        LD_PRED_LOCAL    1, 192   # 0x69b2
        MOV_P            R3, 0, R0, R0, R0   # 0x69b6
        LD_LOCAL         R1, 136   # 0x69ba
        SHLI             R0, R1, 13   # 0x69be
        C_XOR            R0, R1   # 0x69c2
        SHRI             R5, R0, 17   # 0x69c4
        C_XOR            R0, R5   # 0x69c8
        SHLI             R5, R0, 5   # 0x69ca
        C_XOR            R0, R5   # 0x69ce
        ST_LOCAL         R0, 136   # 0x69d0
        SHRI             R0, R0, 8   # 0x69d4
        CVT_F32_U32      R0, R0, R0, R0   # 0x69d8
        MOVI48           R1, 864026624   # 0x69dc
        C_FMUL           R0, R1   # 0x69e2
        FSUB             R3, R8, R3, R0   # 0x69e4
        FMUL             R6, R3, R3, R0   # 0x69e8
        MOVI48           R1, 1064682127   # 0x69ec
        FMUL             R5, R6, R1, R0   # 0x69f2
        C_FMUL           R6, R5   # 0x69f6
        MOVI48           R5, 1056964608   # 0x69f8
        C_FMUL           R6, R3   # 0x69fe
        MOVI48           R1, 1025758986   # 0x6a00
        C_FADD           R6, R1   # 0x6a06
        FMUL             R9, R6, R5, R0   # 0x6a08
        MOVI48           R1, 1048576000   # 0x6a0c
        C_FADD           R9, R1   # 0x6a12
        SETP_LT_F_NP     P0, R0, R0, R9   # 0x6a14
        BRA_PRED         4, L6cc8   # 0x6a18
        MOVI48           R0, 953267991   # 0x6a1c
        LD_LOCAL         R1, 48   # 0x6a22
        LD_LOCAL         R2, 112   # 0x6a26
        FFMA_ACC_F0      R1, R2, R0   # 0x6a2a
        ST_LOCAL         R1, 12   # 0x6a2c
        LD_LOCAL         R1, 64   # 0x6a30
        LD_LOCAL         R2, 72   # 0x6a34
        FFMA_ACC_F0      R1, R2, R0   # 0x6a38
        ST_LOCAL         R1, 16   # 0x6a3a
        LD_LOCAL         R1, 52   # 0x6a3e
        LD_LOCAL         R2, 120   # 0x6a42
        FFMA_F0          R0, R2, R0, R1   # 0x6a46
        ST_LOCAL         R0, 20   # 0x6a4a
        FABS_F0          R0, R9, R0, R0   # 0x6a4e
        MOVI48           R7, 1266679808   # 0x6a52
        C_FMUL           R0, R7   # 0x6a58
        MOVI48           R1, 2147483647   # 0x6a5a
        C_AND            R1, R9   # 0x6a60
        MOVI48           R2, 8388608   # 0x6a62
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x6a68
        ST_PRED_LOCAL    1, 192   # 0x6a6c
        MOVI48           R10, 8388608   # 0x6a70
        SEL              R4, 0, R0, R1, R0   # 0x6a76
        MOVI48           R0, 8388607   # 0x6a7a
        C_AND            R0, R4   # 0x6a80
        MOVI48           R12, 8388607   # 0x6a82
        C_OR             R0, R8   # 0x6a88
        RCP_F32          R2, R0, R0, R0   # 0x6a8a
        FNEG_F0          R3, R0, R0, R0   # 0x6a8e
        MOVI48           R14, 1056964608   # 0x6a92
        FFMA_F0          R5, R3, R2, R8   # 0x6a98
        FFMA_ACC_F0      R2, R2, R5   # 0x6a9c
        FABS_F0          R5, R6, R0, R0   # 0x6a9e
        C_FMUL           R5, R7   # 0x6aa2
        FFMA_F0          R7, R3, R2, R8   # 0x6aa4
        FFMA_F0          R7, R2, R7, R2   # 0x6aa8
        MOVI48           R2, 2147483647   # 0x6aac
        C_AND            R2, R6   # 0x6ab2
        MOVI48           R11, 1065353216   # 0x6ab4
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x6aba
        SEL              R10, 1, R5, R2, R0   # 0x6abe
        AND              R5, R10, R12, R0   # 0x6ac2
        C_OR             R5, R11   # 0x6ac6
        FMUL             R8, R5, R7, R0   # 0x6ac8
        FFMA_F0          R11, R3, R8, R5   # 0x6acc
        FFMA_F0          R7, R11, R7, R8   # 0x6ad0
        ADDI             R8, R7, -1   # 0x6ad4
        FSUB             R11, R7, R8, R0   # 0x6ad8
        C_FMUL           R11, R14   # 0x6adc
        FFMA_F0          R12, R3, R7, R5   # 0x6ade
        FFMA_F0          R0, R0, R11, R12   # 0x6ae2
        ANDI             R11, R7, 1   # 0x6ae6
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6aea
        SEL              R11, 2, R8, R7, R0   # 0x6aee
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x6af2
        SEL              R11, 0, R11, R7, R0   # 0x6af6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6afa
        MOV_P            R11, 0, R8, R0, R0   # 0x6afe
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6b02
        SEL              R0, 0, R11, R7, R0   # 0x6b06
        ADDI             R8, R7, 1   # 0x6b0a
        FSUB             R7, R8, R7, R0   # 0x6b0e
        C_FMUL           R7, R14   # 0x6b12
        SEL              R11, 2, R8, R0, R0   # 0x6b14
        FFMA_F0          R7, R3, R7, R12   # 0x6b18
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6b1c
        SEL              R11, 0, R11, R0, R0   # 0x6b20
        MOVI             R13, 0   # 0x6b24
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x6b28
        MOV_P            R11, 0, R8, R0, R0   # 0x6b2c
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6b30
        MOV_P            R0, 0, R11, R0, R0   # 0x6b34
        SHRI             R4, R4, 23   # 0x6b38
        MOVI             R11, 24   # 0x6b3c
        LD_PRED_LOCAL    1, 192   # 0x6b40
        SEL              R7, 0, R11, R13, R0   # 0x6b44
        SUB              R4, R7, R4, R0   # 0x6b48
        SHRI             R7, R10, 23   # 0x6b4c
        SEL              R8, 1, R11, R13, R0   # 0x6b50
        C_SUB            R7, R8   # 0x6b54
        C_ADD            R4, R7   # 0x6b56
        SHRI             R7, R0, 23   # 0x6b58
        C_ADD            R4, R7   # 0x6b5c
        MOVI             R10, 1   # 0x6b5e
        SUB              R7, R10, R4, R0   # 0x6b62
        SETP_LT_NP       P0, R0, R11, R7   # 0x6b66
        ST_PRED_LOCAL    1, 192   # 0x6b6a
        MOV_P            R7, 0, R11, R0, R0   # 0x6b6e
        FFMA_ACC_F0      R5, R3, R0   # 0x6b72
        MOVI48           R3, 8388607   # 0x6b74
        C_AND            R0, R3   # 0x6b7a
        ADDI             R3, R7, -1   # 0x6b7c
        SHL              R3, R10, R3, R0   # 0x6b80
        SHL              R8, R10, R7, R0   # 0x6b84
        ADDI             R8, R8, -1   # 0x6b88
        MOVI48           R10, 8388608   # 0x6b8c
        C_OR             R10, R0   # 0x6b92
        C_AND            R8, R10   # 0x6b94
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x6b96
        ST_PRED_LOCAL    1, 196   # 0x6b9a
        SETP_EQ_NP       P0, R0, R8, R3   # 0x6b9e
        ST_PRED_LOCAL    1, 200   # 0x6ba2
        MOVI48           R8, 1065353216   # 0x6ba6
        SHR              R3, R10, R7, R0   # 0x6bac
        ANDI             R7, R3, 1   # 0x6bb0
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6bb4
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x6bb8
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x6bbc
        PAND             P0, 2, 0   # 0x6bc0
        POR              P0, 1, 0   # 0x6bc2
        LD_PRED_LOCAL    2, 196   # 0x6bc4
        PAND             P0, 1, 0   # 0x6bc8
        ADDI             R4, R4, -127   # 0x6bca
        SHLI             R5, R4, 23   # 0x6bce
        C_OR             R0, R5   # 0x6bd2
        LD_PRED_LOCAL    2, 192   # 0x6bd4
        POR              P0, 1, 0   # 0x6bd8
        C_ADD            R0, R8   # 0x6bda
        ADDI_P           R3, 0, R3, 1   # 0x6bdc
        LD_PRED_LOCAL    1, 192   # 0x6be0
        MOV_P            R3, 0, R13, R0, R0   # 0x6be4
        MOVI48           R5, 4294967169   # 0x6be8
        SETP_LT_NP       P0, R0, R5, R4   # 0x6bee
        MOV_P            R3, 0, R0, R0, R0   # 0x6bf2
        MOVI             R0, 127   # 0x6bf6
        SETP_LT_NP       P0, R0, R0, R4   # 0x6bfa
        MOVI48           R7, 2139095040   # 0x6bfe
        MOV_P            R3, 0, R7, R0, R0   # 0x6c04
        SETP_EQ_NP       P0, R0, R1, R7   # 0x6c08
        MOV_P            R3, 0, R13, R0, R0   # 0x6c0c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6c10
        MOV_P            R3, 1, R13, R0, R0   # 0x6c14
        XOR              R0, R6, R9, R0   # 0x6c18
        MOVI48           R4, 2147483648   # 0x6c1c
        C_AND            R0, R4   # 0x6c22
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x6c24
        MOV_P            R3, 1, R7, R0, R0   # 0x6c28
        SETP_EQ_NP       P1, R0, R2, R7   # 0x6c2c
        MOV_P            R3, 1, R7, R0, R0   # 0x6c30
        OR               R5, R3, R0, R0   # 0x6c34
        MOVI48           R0, 2147483647   # 0x6c38
        SEL              R0, 0, R0, R5, R0   # 0x6c3e
        MOV_P            R5, 1, R0, R0, R0   # 0x6c42
        OR               R0, R2, R1, R0   # 0x6c46
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x6c4a
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x6c4e
        MOVI48           R1, 2147483647   # 0x6c52
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6c58
        MOV_P            R5, 2, R1, R0, R0   # 0x6c5c
        MOV_P            R5, 1, R1, R0, R0   # 0x6c60
        MOV_P            R5, 0, R1, R0, R0   # 0x6c64
        LD_LOCAL         R0, 68   # 0x6c68
        LD_LOCAL         R14, 144   # 0x6c6c
        LD_LOCAL         R6, 148   # 0x6c70
        BRA              L6f2a   # 0x6c74
L6c78:  MOVI48           R0, 953267991   # 0x6c78
        FFMA_F0          R1, R11, R0, R13   # 0x6c7e
        ST_LOCAL         R1, 12   # 0x6c82
        LD_LOCAL         R1, 64   # 0x6c86
        FFMA_ACC_F0      R1, R5, R0   # 0x6c8a
        ST_LOCAL         R1, 16   # 0x6c8c
        LD_LOCAL         R1, 52   # 0x6c90
        FFMA_F0          R0, R14, R0, R1   # 0x6c94
        ST_LOCAL         R0, 20   # 0x6c98
        MOVI             R11, 4   # 0x6c9c
        MOVI48           R1, 2147483647   # 0x6ca0
        LD_LOCAL         R2, 100   # 0x6ca6
        LD_LOCAL         R3, 104   # 0x6caa
        LD_LOCAL         R4, 108   # 0x6cae
        MOVI48           R5, 8388607   # 0x6cb2
        LD_LOCAL         R14, 144   # 0x6cb8
        LD_LOCAL         R6, 148   # 0x6cbc
        LD_LOCAL         R9, 56   # 0x6cc0
        BRA              L6f66   # 0x6cc4
L6cc8:  MOVI48           R0, 3100751639   # 0x6cc8
        LD_LOCAL         R1, 48   # 0x6cce
        LD_LOCAL         R3, 112   # 0x6cd2
        FFMA_ACC_F0      R1, R3, R0   # 0x6cd6
        ST_LOCAL         R1, 12   # 0x6cd8
        LD_LOCAL         R1, 64   # 0x6cdc
        LD_LOCAL         R3, 72   # 0x6ce0
        FFMA_ACC_F0      R1, R3, R0   # 0x6ce4
        ST_LOCAL         R1, 16   # 0x6ce6
        LD_LOCAL         R1, 52   # 0x6cea
        LD_LOCAL         R3, 120   # 0x6cee
        FFMA_F0          R0, R3, R0, R1   # 0x6cf2
        ST_LOCAL         R0, 20   # 0x6cf6
        FSUB             R1, R8, R9, R0   # 0x6cfa
        ST_LOCAL         R1, 32   # 0x6cfe
        FABS_F0          R0, R1, R0, R0   # 0x6d02
        MOVI48           R4, 1266679808   # 0x6d06
        C_FMUL           R0, R4   # 0x6d0c
        AND              R3, R1, R12, R0   # 0x6d0e
        MOVI48           R1, 8388608   # 0x6d12
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x6d18
        ST_PRED_LOCAL    1, 192   # 0x6d1c
        MOVI48           R13, 8388608   # 0x6d20
        SEL              R11, 0, R0, R3, R0   # 0x6d26
        MOVI48           R0, 8388607   # 0x6d2a
        C_AND            R0, R11   # 0x6d30
        MOVI48           R14, 8388607   # 0x6d32
        C_OR             R0, R8   # 0x6d38
        RCP_F32          R7, R0, R0, R0   # 0x6d3a
        FNEG_F0          R10, R0, R0, R0   # 0x6d3e
        MOVI48           R1, 1065353216   # 0x6d42
        FFMA_F0          R8, R10, R7, R1   # 0x6d48
        FFMA_ACC_F0      R7, R7, R8   # 0x6d4c
        FSUB             R9, R1, R6, R0   # 0x6d4e
        FABS_F0          R8, R9, R0, R0   # 0x6d52
        C_FMUL           R8, R4   # 0x6d56
        FFMA_F0          R6, R10, R7, R1   # 0x6d58
        FFMA_ACC_F0      R7, R7, R6   # 0x6d5c
        AND              R6, R9, R12, R0   # 0x6d5e
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x6d62
        SEL              R13, 1, R8, R6, R0   # 0x6d66
        AND              R8, R13, R14, R0   # 0x6d6a
        OR               R12, R8, R1, R0   # 0x6d6e
        FMUL             R8, R12, R7, R0   # 0x6d72
        FFMA_F0          R14, R10, R8, R12   # 0x6d76
        FFMA_F0          R7, R14, R7, R8   # 0x6d7a
        ADDI             R8, R7, -1   # 0x6d7e
        FSUB             R14, R7, R8, R0   # 0x6d82
        C_FMUL           R14, R5   # 0x6d86
        FFMA_F0          R1, R10, R7, R12   # 0x6d88
        FFMA_F0          R0, R0, R14, R1   # 0x6d8c
        ANDI             R14, R7, 1   # 0x6d90
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6d94
        SEL              R14, 2, R8, R7, R0   # 0x6d98
        MOVI48           R4, 1056964608   # 0x6d9c
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x6da2
        SEL              R5, 0, R14, R7, R0   # 0x6da6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6daa
        MOV_P            R5, 0, R8, R0, R0   # 0x6dae
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6db2
        SEL              R0, 0, R5, R7, R0   # 0x6db6
        ADDI             R5, R7, 1   # 0x6dba
        FSUB             R7, R5, R7, R0   # 0x6dbe
        C_FMUL           R7, R4   # 0x6dc2
        SEL              R8, 2, R5, R0, R0   # 0x6dc4
        FFMA_F0          R7, R10, R7, R1   # 0x6dc8
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x6dcc
        SEL              R8, 0, R8, R0, R0   # 0x6dd0
        MOVI             R14, 0   # 0x6dd4
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x6dd8
        MOV_P            R8, 0, R5, R0, R0   # 0x6ddc
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x6de0
        MOV_P            R0, 0, R8, R0, R0   # 0x6de4
        SHRI             R1, R11, 23   # 0x6de8
        MOVI             R4, 24   # 0x6dec
        LD_PRED_LOCAL    1, 192   # 0x6df0
        SEL              R5, 0, R4, R14, R0   # 0x6df4
        SUB              R1, R5, R1, R0   # 0x6df8
        SHRI             R5, R13, 23   # 0x6dfc
        SEL              R7, 1, R4, R14, R0   # 0x6e00
        C_SUB            R5, R7   # 0x6e04
        C_ADD            R1, R5   # 0x6e06
        SHRI             R5, R0, 23   # 0x6e08
        C_ADD            R1, R5   # 0x6e0c
        MOVI             R11, 1   # 0x6e0e
        SUB              R5, R11, R1, R0   # 0x6e12
        SETP_LT_NP       P0, R0, R4, R5   # 0x6e16
        ST_PRED_LOCAL    1, 192   # 0x6e1a
        MOV_P            R5, 0, R4, R0, R0   # 0x6e1e
        FFMA_F0          R7, R10, R0, R12   # 0x6e22
        MOVI48           R4, 8388607   # 0x6e26
        C_AND            R0, R4   # 0x6e2c
        ADDI             R8, R5, -1   # 0x6e2e
        SHL              R8, R11, R8, R0   # 0x6e32
        SHL              R10, R11, R5, R0   # 0x6e36
        ADDI             R10, R10, -1   # 0x6e3a
        MOVI48           R4, 8388608   # 0x6e3e
        OR               R11, R0, R4, R0   # 0x6e44
        C_AND            R10, R11   # 0x6e48
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x6e4a
        ST_PRED_LOCAL    1, 196   # 0x6e4e
        SETP_EQ_NP       P0, R0, R10, R8   # 0x6e52
        ST_PRED_LOCAL    1, 200   # 0x6e56
        MOVI48           R8, 1065353216   # 0x6e5a
        SHR              R10, R11, R5, R0   # 0x6e60
        ANDI             R5, R10, 1   # 0x6e64
        SETP_NE_NPI      P0, R0, R5, 0   # 0x6e68
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x6e6c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6e70
        PAND             P0, 2, 0   # 0x6e74
        POR              P0, 1, 0   # 0x6e76
        LD_PRED_LOCAL    2, 196   # 0x6e78
        PAND             P0, 1, 0   # 0x6e7c
        ADDI             R1, R1, -127   # 0x6e7e
        SHLI             R5, R1, 23   # 0x6e82
        C_OR             R0, R5   # 0x6e86
        LD_PRED_LOCAL    2, 192   # 0x6e88
        POR              P0, 1, 0   # 0x6e8c
        C_ADD            R0, R8   # 0x6e8e
        ADDI_P           R10, 0, R10, 1   # 0x6e90
        LD_PRED_LOCAL    1, 192   # 0x6e94
        MOV_P            R10, 0, R14, R0, R0   # 0x6e98
        MOVI48           R4, 4294967169   # 0x6e9c
        SETP_LT_NP       P0, R0, R4, R1   # 0x6ea2
        MOV_P            R10, 0, R0, R0, R0   # 0x6ea6
        MOVI             R0, 127   # 0x6eaa
        SETP_LT_NP       P0, R0, R0, R1   # 0x6eae
        MOVI48           R4, 2139095040   # 0x6eb2
        MOV_P            R10, 0, R4, R0, R0   # 0x6eb8
        SETP_EQ_NP       P0, R0, R3, R4   # 0x6ebc
        MOV_P            R10, 0, R14, R0, R0   # 0x6ec0
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x6ec4
        MOV_P            R10, 1, R14, R0, R0   # 0x6ec8
        LD_LOCAL         R0, 32   # 0x6ecc
        C_XOR            R0, R9   # 0x6ed0
        MOVI48           R1, 2147483648   # 0x6ed2
        C_AND            R0, R1   # 0x6ed8
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x6eda
        MOV_P            R10, 1, R4, R0, R0   # 0x6ede
        SETP_EQ_NP       P1, R0, R6, R4   # 0x6ee2
        MOV_P            R10, 1, R4, R0, R0   # 0x6ee6
        OR               R5, R10, R0, R0   # 0x6eea
        MOVI48           R0, 2147483647   # 0x6eee
        SEL              R0, 0, R0, R5, R0   # 0x6ef4
        MOV_P            R5, 1, R0, R0, R0   # 0x6ef8
        OR               R0, R6, R3, R0   # 0x6efc
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x6f00
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x6f04
        MOVI48           R1, 2147483647   # 0x6f08
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6f0e
        MOV_P            R5, 2, R1, R0, R0   # 0x6f12
        MOV_P            R5, 1, R1, R0, R0   # 0x6f16
        MOV_P            R5, 0, R1, R0, R0   # 0x6f1a
        LD_LOCAL         R6, 28   # 0x6f1e
        LD_LOCAL         R14, 24   # 0x6f22
        ST_LOCAL         R2, 68   # 0x6f26
L6f2a:  LD_LOCAL         R0, 132   # 0x6f2a
        C_FMUL           R0, R5   # 0x6f2e
        ST_LOCAL         R0, 132   # 0x6f30
        LD_LOCAL         R0, 128   # 0x6f34
        C_FMUL           R0, R5   # 0x6f38
        ST_LOCAL         R0, 128   # 0x6f3a
        LD_LOCAL         R0, 124   # 0x6f3e
        C_FMUL           R0, R5   # 0x6f42
        ST_LOCAL         R0, 124   # 0x6f44
        MOVI             R11, 0   # 0x6f48
        MOVI48           R5, 8388607   # 0x6f4c
        LD_LOCAL         R2, 100   # 0x6f52
        LD_LOCAL         R3, 104   # 0x6f56
        LD_LOCAL         R4, 108   # 0x6f5a
        LD_LOCAL         R9, 56   # 0x6f5e
        LD_LOCAL         R12, 116   # 0x6f62
L6f66:  LD_LOCAL         R0, 140   # 0x6f66
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6f6a
        BRA_PRED         0, L6f76   # 0x6f6e
        MOVI             R11, 0   # 0x6f72
L6f76:  ST_LOCAL         R6, 24   # 0x6f76
        LD_LOCAL         R0, 68   # 0x6f7a
        ST_LOCAL         R0, 28   # 0x6f7e
L6f82:  ST_LOCAL         R9, 56   # 0x6f82
        C_FADD           R4, R12   # 0x6f86
        LD_LOCAL         R0, 44   # 0x6f88
        C_FADD           R3, R0   # 0x6f8c
        LD_LOCAL         R0, 36   # 0x6f8e
        C_FADD           R2, R0   # 0x6f92
        ORI              R0, R11, 4   # 0x6f94
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x6f98
        BRA_PRED         4, L6fb2   # 0x6f9c
        LD_LOCAL         R0, 88   # 0x6fa0
        C_ADDI           R0, 1   # 0x6fa4
        ST_LOCAL         R0, 88   # 0x6fa6
        SETP_NE_NPI      P0, R0, R0, 8   # 0x6faa
        BRA_PRED         0, L40ce   # 0x6fae
L6fb2:  MOVI             R0, 2   # 0x6fb2
        LD_GLOBAL        R0, R0, 36   # 0x6fb6
        MOVI             R1, 12   # 0x6fba
        LD_LOCAL         R11, 160   # 0x6fbe
        MAD_ACC          R0, R11, R1   # 0x6fc2
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x6fc4
        C_FADD           R4, R1   # 0x6fc8
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x6fca
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x6fce
        C_FADD           R3, R1   # 0x6fd2
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x6fd4
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x6fd8
        C_FADD           R2, R1   # 0x6fdc
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x6fde
        LD_LOCAL         R0, 168   # 0x6fe2
        C_ADD            R11, R0   # 0x6fe6
        LD_LOCAL         R2, 172   # 0x6fe8
        SETP_LT_NP       P0, R0, R11, R2   # 0x6fec
        MOVI             R4, 1   # 0x6ff0
        MOVI48           R10, 864026624   # 0x6ff4
        BRA_PRED         0, L38c8   # 0x6ffa
L6ffe:  LD_LOCAL         R0, 60   # 0x6ffe
        LD_LOCAL         R1, 40   # 0x7002
        C_ADD            R0, R1   # 0x7006
        ST_LOCAL         R0, 60   # 0x7008
        LD_LOCAL         R1, 180   # 0x700c
        C_ADDI           R1, 1   # 0x7010
        LD_LOCAL         R0, 188   # 0x7012
        ST_LOCAL         R1, 180   # 0x7016
        SETP_NE_NP       P0, R0, R1, R0   # 0x701a
        LD_LOCAL         R1, 184   # 0x701e
        BRA_PRED         4, L702e   # 0x7022
        BRA              L389c   # 0x7026
L702a:  LD_LOCAL         R1, 184   # 0x702a
L702e:  C_SHLI           R1, 2   # 0x702e
        MOVI             R0, 2   # 0x7030
        LD_GLOBAL        R0, R0, 44   # 0x7034
        C_ADD            R0, R1   # 0x7038
        LD_LOCAL         R1, 60   # 0x703a
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x703e
        C_EXIT           0   # 0x7042

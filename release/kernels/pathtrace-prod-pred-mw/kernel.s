# pathtrace-prod-pred-mw: test/pathtrace/kernel-prod.cu with -DPT_PRED, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x0.
        MOVI             R15, 2   # 0x0000
        LD_GLOBAL        R15, R15, 24   # 0x0004
        SRD              R14, 3   # 0x0008
        C_ADD            R15, R14   # 0x000a
        PMOV_IMM         P3, 1   # 0x000c
        MOVI             R0, 0   # 0x0012
        ST_LOCAL         R0, 84   # 0x0016
        SRD              R2, 0   # 0x001a
        MOVI             R0, 2   # 0x001c
        LD_GLOBAL_P      R3, 3, R0, 52   # 0x0020
        SHFL_IDX         R3, 7, R3, 0   # 0x0024
        LD_GLOBAL_P      R4, 3, R0, 48   # 0x0028
        SHFL_IDX         R4, 7, R4, 0   # 0x002c
        LD_GLOBAL_P      R1, 3, R0, 0   # 0x0030
        SHFL_IDX         R1, 7, R1, 0   # 0x0034
        ST_LOCAL         R1, 196   # 0x0038
        LD_GLOBAL_P      R0, 3, R0, 56   # 0x003c
        SHFL_IDX         R0, 7, R0, 0   # 0x0040
        ST_LOCAL         R0, 220   # 0x0044
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0048
        ST_LOCAL         R2, 224   # 0x004c
        ST_LOCAL         R4, 188   # 0x0050
        ST_LOCAL         R3, 208   # 0x0054
        BRA_PRED         0, L3860   # 0x0058
        SRAI_P           R0, 3, R3, 31   # 0x005c
        SHRI_P           R0, 3, R0, 30   # 0x0060
        ADD_P            R0, 3, R3, R0, R0   # 0x0064
        SHFL_IDX         R0, 7, R0, 0   # 0x0068
        SRAI_P           R1, 3, R4, 31   # 0x006c
        SHRI_P           R1, 3, R1, 29   # 0x0070
        ADD_P            R1, 3, R4, R1, R0   # 0x0074
        SHFL_IDX         R1, 7, R1, 0   # 0x0078
        C_SRAI           R1, 3   # 0x007c
        C_SRAI           R0, 2   # 0x007e
        ST_LOCAL         R1, 180   # 0x0080
        C_MUL_LO         R0, R1   # 0x0084
        SRAI             R7, R2, 5   # 0x0086
        ST_LOCAL         R0, 184   # 0x008a
        SETP_LE_NP       P0, R0, R0, R7   # 0x008e
        BRA_PRED         0, L3860   # 0x0092
        LD_LOCAL         R0, 196   # 0x0096
        SRAI             R0, R0, 5   # 0x009a
        ST_LOCAL         R0, 192   # 0x009e
        LD_LOCAL         R0, 208   # 0x00a2
        CVT_F32_S32      R0, R0, R0, R0   # 0x00a6
        ST_LOCAL         R0, 164   # 0x00aa
        CVT_F32_S32      R0, R4, R0, R0   # 0x00ae
        ST_LOCAL         R0, 168   # 0x00b2
        LD_LOCAL         R0, 224   # 0x00b6
        ANDI             R1, R0, 7   # 0x00ba
        ST_LOCAL         R1, 200   # 0x00be
        SHRI             R0, R0, 3   # 0x00c2
        C_ANDI           R0, 3   # 0x00c6
        ST_LOCAL         R0, 204   # 0x00c8
        MOVI48           R13, 1266679808   # 0x00cc
        MOVI48           R12, 2147483647   # 0x00d2
        MOVI48           R6, 8388608   # 0x00d8
        MOVI             R8, 1   # 0x00de
        MOVI             R0, 0   # 0x00e2
        ST_LOCAL         R0, 84   # 0x00e6
L00ea:  LD_LOCAL         R5, 180   # 0x00ea
        SRAI             R0, R5, 31   # 0x00ee
        XOR              R1, R5, R0, R0   # 0x00f2
        SUB              R0, R1, R0, R0   # 0x00f6
        SRAI             R1, R7, 31   # 0x00fa
        XOR              R2, R7, R1, R0   # 0x00fe
        C_SUB            R2, R1   # 0x0102
        RCP_U32          R1, R0, R0, R0   # 0x0104
        MUL_LO           R3, R1, R0, R0   # 0x0108
        C_NEG            R3, R3   # 0x010c
        MUL_HI_U         R3, R1, R3, R0   # 0x010e
        C_ADD            R1, R3   # 0x0112
        MUL_HI_U         R1, R2, R1, R0   # 0x0114
        MUL_LO           R3, R1, R0, R0   # 0x0118
        C_SUB            R2, R3   # 0x011c
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x011e
        ADDI             R3, R1, 1   # 0x0122
        MOV_P            R1, 0, R3, R0, R0   # 0x0126
        SUB              R3, R2, R0, R0   # 0x012a
        MOV_P            R2, 0, R3, R0, R0   # 0x012e
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x0132
        ADDI             R0, R1, 1   # 0x0136
        MOV_P            R1, 0, R0, R0, R0   # 0x013a
        XOR              R0, R7, R5, R0   # 0x013e
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0142
        C_NEG            R0, R1   # 0x0146
        MOV_P            R1, 0, R0, R0, R0   # 0x0148
        LD_LOCAL         R2, 164   # 0x014c
        FABS_F0          R0, R2, R0, R0   # 0x0150
        C_FMUL           R0, R13   # 0x0154
        AND              R3, R2, R12, R0   # 0x0156
        ST_LOCAL         R3, 12   # 0x015a
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x015e
        ST_PRED_LOCAL    1, 228   # 0x0162
        SEL              R2, 0, R0, R3, R0   # 0x0166
        ST_LOCAL         R2, 36   # 0x016a
        MOVI48           R0, 8388607   # 0x016e
        C_AND            R0, R2   # 0x0174
        MOVI48           R3, 1065353216   # 0x0176
        OR               R14, R0, R3, R0   # 0x017c
        RCP_F32          R0, R14, R0, R0   # 0x0180
        FNEG_F0          R6, R14, R0, R0   # 0x0184
        FFMA_F0          R2, R6, R0, R3   # 0x0188
        FFMA_ACC_F0      R0, R0, R2   # 0x018c
        FFMA_F0          R2, R6, R0, R3   # 0x018e
        MOVI48           R11, 1065353216   # 0x0192
        FFMA_ACC_F0      R0, R0, R2   # 0x0198
        SHLI             R2, R1, 2   # 0x019a
        LD_LOCAL         R3, 204   # 0x019e
        C_OR             R2, R3   # 0x01a2
        C_MUL_LO         R1, R5   # 0x01a4
        ST_LOCAL         R7, 172   # 0x01a6
        SUB              R1, R7, R1, R0   # 0x01aa
        C_SHLI           R1, 3   # 0x01ae
        LD_LOCAL         R3, 200   # 0x01b0
        C_OR             R3, R1   # 0x01b4
        MADLO            R4, R2, R4, R3   # 0x01b6
        MOVI             R1, 9781   # 0x01ba
        ST_LOCAL         R4, 176   # 0x01be
        C_MUL_LO         R1, R4   # 0x01c2
        C_ADDI           R1, 1   # 0x01c4
        SHRI             R4, R1, 16   # 0x01c6
        C_XOR            R1, R4   # 0x01ca
        XORI             R1, R1, 61   # 0x01cc
        MULI             R1, R1, 9   # 0x01d0
        SHRI             R4, R1, 4   # 0x01d4
        C_XOR            R1, R4   # 0x01d8
        MOVI48           R4, 668265261   # 0x01da
        C_MUL_LO         R1, R4   # 0x01e0
        SHRI             R4, R1, 15   # 0x01e2
        C_XOR            R1, R4   # 0x01e6
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x01e8
        SEL              R1, 0, R1, R8, R0   # 0x01ec
        SHLI             R4, R1, 13   # 0x01f0
        C_XOR            R1, R4   # 0x01f4
        SHRI             R4, R1, 17   # 0x01f6
        C_XOR            R1, R4   # 0x01fa
        SHLI             R4, R1, 5   # 0x01fc
        XOR              R9, R4, R1, R0   # 0x0200
        SHLI             R1, R9, 13   # 0x0204
        C_XOR            R1, R9   # 0x0208
        SHRI             R4, R1, 17   # 0x020a
        C_XOR            R1, R4   # 0x020e
        SHLI             R4, R1, 5   # 0x0210
        C_XOR            R4, R1   # 0x0214
        CVT_F32_S32      R1, R2, R0, R0   # 0x0216
        ST_LOCAL         R4, 160   # 0x021a
        SHRI             R2, R4, 8   # 0x021e
        CVT_F32_U32      R2, R2, R0, R0   # 0x0222
        MOVI48           R10, 864026624   # 0x0226
        C_FMUL           R2, R10   # 0x022c
        C_FADD           R2, R1   # 0x022e
        ST_LOCAL         R2, 24   # 0x0230
        FABS_F0          R1, R2, R0, R0   # 0x0234
        C_FMUL           R1, R13   # 0x0238
        AND              R4, R2, R12, R0   # 0x023a
        ST_LOCAL         R4, 20   # 0x023e
        MOVI48           R8, 8388608   # 0x0242
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x0248
        ST_PRED_LOCAL    1, 240   # 0x024c
        SEL              R1, 0, R1, R4, R0   # 0x0250
        ST_LOCAL         R1, 48   # 0x0254
        MOVI48           R4, 8388607   # 0x0258
        C_AND            R1, R4   # 0x025e
        MOVI48           R7, 2147483647   # 0x0260
        OR               R12, R1, R11, R0   # 0x0266
        FMUL             R1, R12, R0, R0   # 0x026a
        FFMA_F0          R2, R6, R1, R12   # 0x026e
        FFMA_F0          R5, R2, R0, R1   # 0x0272
        LD_LOCAL         R1, 168   # 0x0276
        FABS_F0          R0, R1, R0, R0   # 0x027a
        C_FMUL           R0, R13   # 0x027e
        C_AND            R1, R7   # 0x0280
        ST_LOCAL         R1, 16   # 0x0282
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x0286
        ST_PRED_LOCAL    1, 232   # 0x028a
        SEL              R0, 0, R0, R1, R0   # 0x028e
        ST_LOCAL         R0, 40   # 0x0292
        C_AND            R0, R4   # 0x0296
        MOVI48           R1, 1065353216   # 0x0298
        OR               R2, R0, R1, R0   # 0x029e
        RCP_F32          R0, R2, R0, R0   # 0x02a2
        FNEG_F0          R8, R2, R0, R0   # 0x02a6
        FFMA_F0          R4, R8, R0, R1   # 0x02aa
        FFMA_ACC_F0      R0, R0, R4   # 0x02ae
        FFMA_F0          R4, R8, R0, R1   # 0x02b0
        FFMA_ACC_F0      R0, R0, R4   # 0x02b4
        C_SHRI           R9, 8   # 0x02b6
        CVT_F32_U32      R4, R9, R0, R0   # 0x02b8
        C_FMUL           R4, R10   # 0x02bc
        CVT_F32_S32      R1, R3, R0, R0   # 0x02be
        C_FADD           R1, R4   # 0x02c2
        ST_LOCAL         R1, 32   # 0x02c4
        FABS_F0          R3, R1, R0, R0   # 0x02c8
        C_FMUL           R3, R13   # 0x02cc
        C_AND            R1, R7   # 0x02ce
        ST_LOCAL         R1, 28   # 0x02d0
        MOVI48           R4, 8388608   # 0x02d4
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x02da
        ST_PRED_LOCAL    1, 236   # 0x02de
        SEL              R1, 0, R3, R1, R0   # 0x02e2
        ST_LOCAL         R1, 44   # 0x02e6
        MOVI48           R3, 8388607   # 0x02ea
        C_AND            R3, R1   # 0x02f0
        MOVI             R7, 0   # 0x02f2
        OR               R10, R3, R11, R0   # 0x02f6
        FMUL             R3, R10, R0, R0   # 0x02fa
        FFMA_F0          R4, R8, R3, R10   # 0x02fe
        FFMA_F0          R0, R4, R0, R3   # 0x0302
        ADDI             R3, R5, -1   # 0x0306
        FSUB             R1, R5, R3, R0   # 0x030a
        MOVI48           R9, 1056964608   # 0x030e
        C_FMUL           R1, R9   # 0x0314
        FFMA_F0          R4, R6, R5, R12   # 0x0316
        FFMA_F0          R1, R14, R1, R4   # 0x031a
        ANDI             R14, R5, 1   # 0x031e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x0322
        SEL              R14, 1, R3, R5, R0   # 0x0326
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x032a
        SEL              R13, 0, R14, R5, R0   # 0x032e
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x0332
        MOV_P            R13, 0, R3, R0, R0   # 0x0336
        ADDI             R1, R0, -1   # 0x033a
        FSUB             R14, R0, R1, R0   # 0x033e
        C_FMUL           R14, R9   # 0x0342
        FFMA_F0          R3, R8, R0, R10   # 0x0344
        FFMA_F0          R2, R2, R14, R3   # 0x0348
        ANDI             R14, R0, 1   # 0x034c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x0350
        SEL              R14, 0, R1, R0, R0   # 0x0354
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0358
        SEL              R11, 2, R14, R0, R0   # 0x035c
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x0360
        MOV_P            R11, 2, R1, R0, R0   # 0x0364
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0368
        SEL              R2, 2, R13, R5, R0   # 0x036c
        ADDI             R1, R5, 1   # 0x0370
        FSUB             R5, R1, R5, R0   # 0x0374
        SEL              R13, 1, R1, R2, R0   # 0x0378
        C_FMUL           R5, R9   # 0x037c
        FFMA_F0          R5, R6, R5, R4   # 0x037e
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0382
        SEL              R13, 1, R13, R2, R0   # 0x0386
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x038a
        MOV_P            R13, 1, R1, R0, R0   # 0x038e
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x0392
        SEL              R14, 1, R11, R0, R0   # 0x0396
        ADDI             R1, R0, 1   # 0x039a
        FSUB             R0, R1, R0, R0   # 0x039e
        SEL              R5, 0, R1, R14, R0   # 0x03a2
        C_FMUL           R0, R9   # 0x03a6
        FFMA_F0          R0, R8, R0, R3   # 0x03a8
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x03ac
        SEL              R5, 0, R5, R14, R0   # 0x03b0
        SETP_LT_F_NP     P0, R0, R7, R0   # 0x03b4
        MOV_P            R5, 0, R1, R0, R0   # 0x03b8
        SETP_LT_F_NP     P0, R0, R7, R4   # 0x03bc
        MOV_P            R2, 0, R13, R0, R0   # 0x03c0
        MOVI48           R13, 1266679808   # 0x03c4
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x03ca
        MOV_P            R14, 0, R5, R0, R0   # 0x03ce
        LD_LOCAL         R0, 36   # 0x03d2
        SHRI             R0, R0, 23   # 0x03d6
        MOVI             R9, 24   # 0x03da
        LD_PRED_LOCAL    1, 228   # 0x03de
        SEL              R1, 0, R9, R7, R0   # 0x03e2
        SUB              R0, R1, R0, R0   # 0x03e6
        LD_LOCAL         R1, 48   # 0x03ea
        SHRI             R1, R1, 23   # 0x03ee
        LD_PRED_LOCAL    1, 240   # 0x03f2
        SEL              R3, 0, R9, R7, R0   # 0x03f6
        C_SUB            R1, R3   # 0x03fa
        C_ADD            R0, R1   # 0x03fc
        SHRI             R1, R2, 23   # 0x03fe
        C_ADD            R0, R1   # 0x0402
        FFMA_F0          R1, R6, R2, R12   # 0x0404
        MOVI             R5, 1   # 0x0408
        SUB              R3, R5, R0, R0   # 0x040c
        SETP_LT_NP       P0, R0, R9, R3   # 0x0410
        ST_PRED_LOCAL    1, 228   # 0x0414
        MOV_P            R3, 0, R9, R0, R0   # 0x0418
        ADDI             R4, R3, -1   # 0x041c
        SHL              R4, R5, R4, R0   # 0x0420
        C_SHL            R5, R3   # 0x0424
        ADDI             R5, R5, -1   # 0x0426
        MOVI48           R6, 8388607   # 0x042a
        C_AND            R2, R6   # 0x0430
        MOVI48           R6, 8388608   # 0x0432
        C_OR             R6, R2   # 0x0438
        C_AND            R5, R6   # 0x043a
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x043c
        ST_PRED_LOCAL    1, 240   # 0x0440
        MOVI48           R11, 8388608   # 0x0444
        SETP_EQ_NP       P2, R0, R5, R4   # 0x044a
        C_SHR            R6, R3   # 0x044e
        ANDI             R3, R6, 1   # 0x0450
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0454
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0458
        PAND             P0, 1, 0   # 0x045c
        SETP_LT_F_NP     P1, R0, R7, R1   # 0x045e
        POR              P0, 1, 0   # 0x0462
        PAND             P0, 2, 0   # 0x0464
        ADDI             R12, R0, -127   # 0x0466
        SHLI             R0, R12, 23   # 0x046a
        C_OR             R0, R2   # 0x046e
        LD_PRED_LOCAL    2, 236   # 0x0470
        POR              P0, 1, 0   # 0x0474
        ADDI_P           R6, 0, R6, 1   # 0x0476
        LD_PRED_LOCAL    1, 228   # 0x047a
        MOV_P            R6, 0, R7, R0, R0   # 0x047e
        MOVI48           R9, 1065353216   # 0x0482
        C_ADD            R0, R9   # 0x0488
        MOVI48           R1, 4294967169   # 0x048a
        SETP_LT_NP       P0, R0, R1, R12   # 0x0490
        MOV_P            R6, 0, R0, R0, R0   # 0x0494
        LD_LOCAL         R0, 40   # 0x0498
        SHRI             R0, R0, 23   # 0x049c
        MOVI             R4, 24   # 0x04a0
        LD_PRED_LOCAL    1, 232   # 0x04a4
        SEL              R1, 0, R4, R7, R0   # 0x04a8
        SUB              R0, R1, R0, R0   # 0x04ac
        LD_LOCAL         R1, 44   # 0x04b0
        SHRI             R1, R1, 23   # 0x04b4
        LD_PRED_LOCAL    1, 236   # 0x04b8
        SEL              R2, 0, R4, R7, R0   # 0x04bc
        C_SUB            R1, R2   # 0x04c0
        C_ADD            R0, R1   # 0x04c2
        SHRI             R1, R14, 23   # 0x04c4
        C_ADD            R1, R0   # 0x04c8
        FFMA_F0          R2, R8, R14, R10   # 0x04ca
        MOVI             R5, 1   # 0x04ce
        SUB              R0, R5, R1, R0   # 0x04d2
        SETP_LT_NP       P0, R0, R4, R0   # 0x04d6
        ST_PRED_LOCAL    1, 228   # 0x04da
        MOV_P            R0, 0, R4, R0, R0   # 0x04de
        ADDI             R3, R0, -1   # 0x04e2
        SHL              R3, R5, R3, R0   # 0x04e6
        SHL              R4, R5, R0, R0   # 0x04ea
        ADDI             R4, R4, -1   # 0x04ee
        MOVI48           R5, 8388607   # 0x04f2
        C_AND            R5, R14   # 0x04f8
        OR               R8, R5, R11, R0   # 0x04fa
        C_AND            R4, R8   # 0x04fe
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0500
        ST_PRED_LOCAL    1, 232   # 0x0504
        MOVI             R10, 0   # 0x0508
        SETP_EQ_NP       P2, R0, R4, R3   # 0x050c
        SHR              R0, R8, R0, R0   # 0x0510
        ANDI             R3, R0, 1   # 0x0514
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0518
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x051c
        PAND             P0, 1, 0   # 0x0520
        SETP_LT_F_NP     P1, R0, R10, R2   # 0x0522
        POR              P0, 1, 0   # 0x0526
        PAND             P0, 2, 0   # 0x0528
        ADDI             R1, R1, -127   # 0x052a
        SHLI             R2, R1, 23   # 0x052e
        C_OR             R2, R5   # 0x0532
        LD_PRED_LOCAL    2, 228   # 0x0534
        POR              P0, 1, 0   # 0x0538
        ADDI_P           R0, 0, R0, 1   # 0x053a
        LD_PRED_LOCAL    1, 228   # 0x053e
        MOV_P            R0, 0, R10, R0, R0   # 0x0542
        C_ADD            R2, R9   # 0x0546
        MOVI48           R3, 4294967169   # 0x0548
        SETP_LT_NP       P0, R0, R3, R1   # 0x054e
        MOV_P            R0, 0, R2, R0, R0   # 0x0552
        LD_LOCAL         R2, 164   # 0x0556
        LD_LOCAL         R3, 24   # 0x055a
        C_XOR            R2, R3   # 0x055e
        MOVI             R3, 127   # 0x0560
        SETP_LT_NP       P0, R0, R3, R12   # 0x0564
        MOVI             R7, 127   # 0x0568
        MOVI48           R12, 2147483647   # 0x056c
        MOVI48           R14, 2139095040   # 0x0572
        MOV_P            R6, 0, R14, R0, R0   # 0x0578
        LD_LOCAL         R5, 12   # 0x057c
        SETP_EQ_NP       P0, R0, R5, R14   # 0x0580
        MOV_P            R6, 0, R10, R0, R0   # 0x0584
        LD_LOCAL         R4, 20   # 0x0588
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x058c
        MOV_P            R6, 1, R10, R0, R0   # 0x0590
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x0594
        MOV_P            R6, 1, R14, R0, R0   # 0x0598
        MOVI48           R3, 2147483648   # 0x059c
        C_AND            R2, R3   # 0x05a2
        MOVI48           R8, 2147483648   # 0x05a4
        SETP_EQ_NP       P1, R0, R4, R14   # 0x05aa
        C_MOV            R3, R4   # 0x05ae
        MOV_P            R6, 1, R14, R0, R0   # 0x05b0
        OR               R4, R6, R2, R0   # 0x05b4
        SEL              R2, 0, R12, R4, R0   # 0x05b8
        MOV_P            R4, 1, R2, R0, R0   # 0x05bc
        LD_LOCAL         R2, 168   # 0x05c0
        LD_LOCAL         R6, 32   # 0x05c4
        C_XOR            R2, R6   # 0x05c8
        SETP_LT_NP       P0, R0, R7, R1   # 0x05ca
        MOV_P            R0, 0, R14, R0, R0   # 0x05ce
        LD_LOCAL         R6, 16   # 0x05d2
        SETP_EQ_NP       P0, R0, R6, R14   # 0x05d6
        MOV_P            R0, 0, R10, R0, R0   # 0x05da
        LD_LOCAL         R7, 28   # 0x05de
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x05e2
        MOV_P            R0, 1, R10, R0, R0   # 0x05e6
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x05ea
        MOV_P            R0, 1, R14, R0, R0   # 0x05ee
        AND              R1, R2, R8, R0   # 0x05f2
        SETP_EQ_NP       P1, R0, R7, R14   # 0x05f6
        MOV_P            R0, 1, R14, R0, R0   # 0x05fa
        OR               R11, R0, R1, R0   # 0x05fe
        SEL              R0, 0, R12, R11, R0   # 0x0602
        MOV_P            R11, 1, R0, R0, R0   # 0x0606
        OR               R0, R3, R5, R0   # 0x060a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x060e
        MOV_P            R4, 0, R12, R0, R0   # 0x0612
        OR               R0, R7, R6, R0   # 0x0616
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x061a
        MOV_P            R11, 0, R12, R0, R0   # 0x061e
        SETP_LT_U_NP     P0, R0, R14, R5   # 0x0622
        MOV_P            R4, 0, R12, R0, R0   # 0x0626
        SETP_LT_U_NP     P0, R0, R14, R6   # 0x062a
        MOV_P            R11, 0, R12, R0, R0   # 0x062e
        SETP_LT_U_NP     P0, R0, R14, R3   # 0x0632
        MOV_P            R4, 0, R12, R0, R0   # 0x0636
        SETP_LT_U_NP     P0, R0, R14, R7   # 0x063a
        MOV_P            R11, 0, R12, R0, R0   # 0x063e
        C_FADD           R11, R11   # 0x0642
        MOVI48           R0, 3212836864   # 0x0644
        C_FADD           R11, R0   # 0x064a
        C_FADD           R4, R4   # 0x064c
        MOVI48           R1, 1065353216   # 0x064e
        FSUB             R2, R1, R4, R0   # 0x0654
        MOVI48           R0, 1056964608   # 0x0658
        C_FMUL           R2, R0   # 0x065e
        ST_LOCAL         R2, 40   # 0x0660
        C_FMUL           R11, R0   # 0x0664
        MOVI48           R6, 1056964608   # 0x0666
        FMUL             R0, R11, R11, R0   # 0x066c
        FFMA_ACC_F0      R0, R2, R2   # 0x0670
        C_FADD           R0, R1   # 0x0672
        MOVI48           R4, 1065353216   # 0x0674
        FMUL             R1, R0, R13, R0   # 0x067a
        MOVI48           R8, 8388608   # 0x067e
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x0684
        SEL              R1, 0, R1, R0, R0   # 0x0688
        MOVI             R2, 24   # 0x068c
        SEL              R2, 0, R2, R10, R0   # 0x0690
        SHRI             R3, R1, 23   # 0x0694
        SUB              R2, R3, R2, R0   # 0x0698
        MOVI48           R7, 8388607   # 0x069c
        C_AND            R1, R7   # 0x06a2
        ADDI             R2, R2, -127   # 0x06a4
        ANDI             R3, R2, 1   # 0x06a8
        SHLI             R3, R3, 23   # 0x06ac
        C_OR             R1, R3   # 0x06b0
        C_ADD            R1, R4   # 0x06b2
        RSQRT_F32        R3, R1, R0, R0   # 0x06b4
        FMUL             R4, R1, R3, R0   # 0x06b8
        C_FMUL           R3, R6   # 0x06bc
        FNEG_F0          R5, R4, R0, R0   # 0x06be
        FFMA_F0          R5, R5, R3, R6   # 0x06c2
        MOVI48           R9, 1056964608   # 0x06c6
        FFMA_ACC_F0      R4, R4, R5   # 0x06cc
        FNEG_F0          R6, R4, R0, R0   # 0x06ce
        FFMA_ACC_F0      R1, R6, R4   # 0x06d2
        FFMA_ACC_F0      R3, R3, R5   # 0x06d4
        FFMA_F0          R1, R1, R3, R4   # 0x06d6
        ANDI             R2, R2, 1022   # 0x06da
        SHLI             R2, R2, 22   # 0x06de
        C_ADD            R1, R2   # 0x06e2
        SETP_EQ_NP       P0, R0, R0, R14   # 0x06e4
        MOV_P            R1, 0, R0, R0, R0   # 0x06e8
        AND              R2, R0, R12, R0   # 0x06ec
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x06f0
        MOV_P            R1, 0, R0, R0, R0   # 0x06f4
        SETP_LT_NPI      P0, R0, R0, 0   # 0x06f8
        SEL              R0, 0, R12, R1, R0   # 0x06fc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0700
        MOV_P            R1, 0, R0, R0, R0   # 0x0704
        SETP_LT_U_NP     P0, R0, R14, R2   # 0x0708
        MOV_P            R1, 0, R12, R0, R0   # 0x070c
        AND              R2, R1, R12, R0   # 0x0710
        FMUL             R0, R2, R13, R0   # 0x0714
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x0718
        SEL              R3, 0, R0, R2, R0   # 0x071c
        AND              R0, R3, R7, R0   # 0x0720
        MOVI48           R8, 1065353216   # 0x0724
        OR               R4, R0, R8, R0   # 0x072a
        RCP_F32          R5, R4, R0, R0   # 0x072e
        FNEG_F0          R0, R4, R0, R0   # 0x0732
        FFMA_F0          R6, R0, R5, R8   # 0x0736
        FFMA_ACC_F0      R5, R5, R6   # 0x073a
        FFMA_F0          R6, R0, R5, R8   # 0x073c
        FFMA_ACC_F0      R5, R5, R6   # 0x0740
        FFMA_F0          R6, R0, R5, R8   # 0x0742
        FFMA_ACC_F0      R5, R6, R5   # 0x0746
        ADDI             R6, R5, -1   # 0x0748
        FSUB             R7, R5, R6, R0   # 0x074c
        C_FMUL           R7, R9   # 0x0750
        FFMA_ACC_F0      R8, R0, R5   # 0x0752
        FFMA_F0          R4, R4, R7, R8   # 0x0754
        ANDI             R7, R5, 1   # 0x0758
        SETP_NE_NPI      P1, R0, R7, 0   # 0x075c
        SEL              R7, 1, R6, R5, R0   # 0x0760
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0764
        SEL              R7, 2, R7, R5, R0   # 0x0768
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x076c
        MOV_P            R7, 2, R6, R0, R0   # 0x0770
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x0774
        SEL              R4, 2, R7, R5, R0   # 0x0778
        ADDI             R6, R5, 1   # 0x077c
        FSUB             R5, R6, R5, R0   # 0x0780
        MOVI48           R7, 1056964608   # 0x0784
        C_FMUL           R5, R7   # 0x078a
        SEL              R7, 1, R6, R4, R0   # 0x078c
        FFMA_F0          R5, R0, R5, R8   # 0x0790
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0794
        SEL              R7, 1, R7, R4, R0   # 0x0798
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x079c
        MOV_P            R7, 1, R6, R0, R0   # 0x07a0
        SETP_LT_F_NP     P1, R0, R10, R8   # 0x07a4
        MOV_P            R4, 1, R7, R0, R0   # 0x07a8
        SHRI             R3, R3, 23   # 0x07ac
        MOVI             R6, 24   # 0x07b0
        SEL              R5, 0, R6, R10, R0   # 0x07b4
        SUB              R3, R5, R3, R0   # 0x07b8
        SHRI             R5, R4, 23   # 0x07bc
        C_ADD            R5, R3   # 0x07c0
        MOVI48           R3, 4294967170   # 0x07c2
        C_SUB            R3, R5   # 0x07c8
        SETP_LT_NP       P0, R0, R6, R3   # 0x07ca
        ST_PRED_LOCAL    1, 228   # 0x07ce
        MOVI             R6, 24   # 0x07d2
        MOV_P            R3, 0, R6, R0, R0   # 0x07d6
        ADDI             R6, R3, -1   # 0x07da
        MOVI             R7, 1   # 0x07de
        SHL              R6, R7, R6, R0   # 0x07e2
        C_SHL            R7, R3   # 0x07e6
        MOVI48           R8, 8388607   # 0x07e8
        C_AND            R8, R4   # 0x07ee
        MOVI48           R9, 8388608   # 0x07f0
        C_OR             R9, R8   # 0x07f6
        SHR              R3, R9, R3, R0   # 0x07f8
        ADDI             R7, R7, -1   # 0x07fc
        C_AND            R7, R9   # 0x0800
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0802
        ST_PRED_LOCAL    1, 232   # 0x0806
        SETP_EQ_NP       P2, R0, R7, R6   # 0x080a
        SHLI             R6, R5, 23   # 0x080e
        C_OR             R6, R8   # 0x0812
        MOVI48           R7, 1065353216   # 0x0814
        FFMA_F0          R0, R0, R4, R7   # 0x081a
        ANDI             R4, R3, 1   # 0x081e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0822
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0826
        PAND             P0, 1, 0   # 0x082a
        SETP_LT_F_NP     P1, R0, R10, R0   # 0x082c
        POR              P0, 1, 0   # 0x0830
        PAND             P0, 2, 0   # 0x0832
        ADD              R0, R6, R7, R0   # 0x0834
        LD_PRED_LOCAL    2, 228   # 0x0838
        POR              P0, 1, 0   # 0x083c
        ADDI_P           R3, 0, R3, 1   # 0x083e
        LD_PRED_LOCAL    1, 228   # 0x0842
        MOV_P            R3, 0, R10, R0, R0   # 0x0846
        MOVI48           R4, 4294967169   # 0x084a
        SETP_LT_NP       P0, R0, R4, R5   # 0x0850
        MOV_P            R3, 0, R0, R0, R0   # 0x0854
        MOVI             R0, 127   # 0x0858
        SETP_LT_NP       P0, R0, R0, R5   # 0x085c
        MOV_P            R3, 0, R14, R0, R0   # 0x0860
        SETP_EQ_NP       P0, R0, R2, R14   # 0x0864
        MOV_P            R3, 0, R10, R0, R0   # 0x0868
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x086c
        MOV_P            R3, 0, R14, R0, R0   # 0x0870
        SETP_LT_U_NP     P0, R0, R14, R2   # 0x0874
        MOVI48           R6, 8388608   # 0x0878
        MOVI48           R0, 2147483648   # 0x087e
        C_AND            R0, R1   # 0x0884
        C_OR             R0, R3   # 0x0886
        MOV_P            R0, 0, R12, R0, R0   # 0x0888
        MOVI48           R1, 1080452710   # 0x088c
        ST_LOCAL         R1, 24   # 0x0892
        LD_LOCAL         R1, 40   # 0x0896
        C_FMUL           R1, R0   # 0x089a
        ST_LOCAL         R1, 40   # 0x089c
        C_FMUL           R11, R0   # 0x08a0
        ST_LOCAL         R11, 16   # 0x08a2
        FNEG_F0          R11, R0, R0, R0   # 0x08a6
        MOVI             R3, 0   # 0x08aa
        MOVI             R4, 0   # 0x08ae
        MOVI             R5, 0   # 0x08b2
        MOVI             R0, 0   # 0x08b6
        ST_LOCAL         R0, 28   # 0x08ba
        ST_LOCAL         R0, 32   # 0x08be
        MOVI48           R0, 1065353216   # 0x08c2
        ST_LOCAL         R0, 148   # 0x08c8
        ST_LOCAL         R0, 152   # 0x08cc
        ST_LOCAL         R0, 156   # 0x08d0
        MOVI             R0, 0   # 0x08d4
        ST_LOCAL         R0, 116   # 0x08d8
L08dc:  ST_LOCAL         R11, 20   # 0x08dc
        ST_LOCAL         R5, 132   # 0x08e0
        ST_LOCAL         R4, 128   # 0x08e4
        ST_LOCAL         R3, 124   # 0x08e8
        FABS_F0          R1, R11, R0, R0   # 0x08ec
        C_FMUL           R1, R13   # 0x08f0
        AND              R2, R11, R12, R0   # 0x08f2
        ST_LOCAL         R2, 92   # 0x08f6
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x08fa
        ST_PRED_LOCAL    1, 232   # 0x08fe
        ST_LOCAL         R1, 136   # 0x0902
        SEL              R1, 0, R1, R2, R0   # 0x0906
        ST_LOCAL         R1, 44   # 0x090a
        MOVI48           R0, 8388607   # 0x090e
        C_AND            R0, R1   # 0x0914
        MOVI48           R3, 1065353216   # 0x0916
        C_OR             R0, R3   # 0x091c
        RCP_F32          R1, R0, R0, R0   # 0x091e
        FNEG_F0          R4, R0, R0, R0   # 0x0922
        FFMA_F0          R2, R4, R1, R3   # 0x0926
        FFMA_ACC_F0      R1, R1, R2   # 0x092a
        FFMA_F0          R2, R4, R1, R3   # 0x092c
        FFMA_ACC_F0      R1, R1, R2   # 0x0930
        FFMA_F0          R2, R4, R1, R3   # 0x0932
        FFMA_ACC_F0      R1, R2, R1   # 0x0936
        ADDI             R2, R1, -1   # 0x0938
        MOVI48           R11, 8388608   # 0x093c
        FSUB             R6, R1, R2, R0   # 0x0942
        MOVI48           R5, 1056964608   # 0x0946
        C_FMUL           R6, R5   # 0x094c
        MOVI48           R8, 1056964608   # 0x094e
        FFMA_F0          R5, R4, R1, R3   # 0x0954
        FFMA_F0          R0, R0, R6, R5   # 0x0958
        ANDI             R6, R1, 1   # 0x095c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0960
        SEL              R6, 0, R2, R1, R0   # 0x0964
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0968
        SEL              R6, 1, R6, R1, R0   # 0x096c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0970
        MOV_P            R6, 1, R2, R0, R0   # 0x0974
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x0978
        SEL              R9, 1, R6, R1, R0   # 0x097c
        ADDI             R2, R1, 1   # 0x0980
        FSUB             R0, R2, R1, R0   # 0x0984
        SEL              R1, 0, R2, R9, R0   # 0x0988
        C_FMUL           R0, R8   # 0x098c
        MOVI48           R14, 1056964608   # 0x098e
        FFMA_F0          R6, R4, R0, R5   # 0x0994
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x0998
        SEL              R3, 0, R1, R9, R0   # 0x099c
        SETP_LT_F_NP     P0, R0, R10, R6   # 0x09a0
        MOV_P            R3, 0, R2, R0, R0   # 0x09a4
        LD_LOCAL         R1, 16   # 0x09a8
        ST_LOCAL         R1, 16   # 0x09ac
        FABS_F0          R0, R1, R0, R0   # 0x09b0
        C_FMUL           R0, R13   # 0x09b4
        AND              R2, R1, R12, R0   # 0x09b6
        ST_LOCAL         R2, 100   # 0x09ba
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x09be
        ST_PRED_LOCAL    1, 228   # 0x09c2
        ST_LOCAL         R0, 144   # 0x09c6
        SEL              R0, 0, R0, R2, R0   # 0x09ca
        ST_LOCAL         R0, 36   # 0x09ce
        MOVI48           R2, 8388607   # 0x09d2
        AND              R1, R0, R2, R0   # 0x09d8
        MOVI48           R0, 1065353216   # 0x09dc
        OR               R6, R1, R0, R0   # 0x09e2
        RCP_F32          R7, R6, R0, R0   # 0x09e6
        FNEG_F0          R1, R6, R0, R0   # 0x09ea
        ST_LOCAL         R1, 12   # 0x09ee
        FFMA_F0          R8, R1, R7, R0   # 0x09f2
        FFMA_ACC_F0      R7, R7, R8   # 0x09f6
        FFMA_F0          R8, R1, R7, R0   # 0x09f8
        FFMA_ACC_F0      R7, R7, R8   # 0x09fc
        FFMA_F0          R8, R1, R7, R0   # 0x09fe
        FFMA_F0          R8, R8, R7, R7   # 0x0a02
        ADDI             R11, R8, -1   # 0x0a06
        FSUB             R10, R8, R11, R0   # 0x0a0a
        C_FMUL           R10, R14   # 0x0a0e
        FFMA_F0          R7, R1, R8, R0   # 0x0a10
        FFMA_F0          R6, R6, R10, R7   # 0x0a14
        ANDI             R10, R8, 1   # 0x0a18
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0a1c
        SEL              R10, 1, R11, R8, R0   # 0x0a20
        MOVI48           R0, 2147483647   # 0x0a24
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x0a2a
        SEL              R10, 0, R10, R8, R0   # 0x0a2e
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x0a32
        MOV_P            R10, 0, R11, R0, R0   # 0x0a36
        LD_LOCAL         R6, 40   # 0x0a3a
        ST_LOCAL         R6, 40   # 0x0a3e
        FABS_F0          R1, R6, R0, R0   # 0x0a42
        C_FMUL           R1, R13   # 0x0a46
        AND              R11, R6, R0, R0   # 0x0a48
        ST_LOCAL         R11, 96   # 0x0a4c
        MOVI48           R0, 8388608   # 0x0a50
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x0a56
        ST_PRED_LOCAL    1, 236   # 0x0a5a
        ST_LOCAL         R1, 140   # 0x0a5e
        SEL              R12, 0, R1, R11, R0   # 0x0a62
        AND              R6, R12, R2, R0   # 0x0a66
        MOVI48           R0, 1065353216   # 0x0a6a
        OR               R14, R6, R0, R0   # 0x0a70
        RCP_F32          R11, R14, R0, R0   # 0x0a74
        FNEG_F0          R6, R14, R0, R0   # 0x0a78
        FFMA_F0          R13, R6, R11, R0   # 0x0a7c
        FFMA_ACC_F0      R11, R11, R13   # 0x0a80
        FFMA_F0          R13, R6, R11, R0   # 0x0a82
        FFMA_ACC_F0      R11, R11, R13   # 0x0a86
        FFMA_F0          R13, R6, R11, R0   # 0x0a88
        MOVI48           R2, 1065353216   # 0x0a8c
        FFMA_F0          R13, R13, R11, R11   # 0x0a92
        ADDI             R1, R13, -1   # 0x0a96
        FSUB             R0, R13, R1, R0   # 0x0a9a
        MOVI48           R11, 1056964608   # 0x0a9e
        C_FMUL           R0, R11   # 0x0aa4
        FFMA_F0          R11, R6, R13, R2   # 0x0aa6
        FFMA_F0          R0, R14, R0, R11   # 0x0aaa
        ANDI             R14, R13, 1   # 0x0aae
        SETP_NE_NPI      P0, R0, R14, 0   # 0x0ab2
        SEL              R14, 0, R1, R13, R0   # 0x0ab6
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0aba
        SEL              R2, 2, R14, R13, R0   # 0x0abe
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0ac2
        MOV_P            R2, 2, R1, R0, R0   # 0x0ac6
        MOVI             R14, 0   # 0x0aca
        SETP_LT_F_NP     P2, R0, R14, R5   # 0x0ace
        MOV_P            R9, 2, R3, R0, R0   # 0x0ad2
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x0ad6
        SEL              R10, 2, R10, R8, R0   # 0x0ada
        ADDI             R0, R8, 1   # 0x0ade
        FSUB             R1, R0, R8, R0   # 0x0ae2
        SEL              R3, 1, R0, R10, R0   # 0x0ae6
        MOVI48           R8, 1056964608   # 0x0aea
        C_FMUL           R1, R8   # 0x0af0
        LD_LOCAL         R5, 12   # 0x0af2
        FFMA_F0          R1, R5, R1, R7   # 0x0af6
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0afa
        SEL              R3, 1, R3, R10, R0   # 0x0afe
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x0b02
        MOV_P            R3, 1, R0, R0, R0   # 0x0b06
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0b0a
        SEL              R14, 1, R2, R13, R0   # 0x0b0e
        ADDI             R0, R13, 1   # 0x0b12
        FSUB             R1, R0, R13, R0   # 0x0b16
        MOVI48           R13, 1266679808   # 0x0b1a
        C_FMUL           R1, R8   # 0x0b20
        SEL              R2, 0, R0, R14, R0   # 0x0b22
        FFMA_F0          R1, R6, R1, R11   # 0x0b26
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0b2a
        SEL              R2, 0, R2, R14, R0   # 0x0b2e
        MOVI             R5, 0   # 0x0b32
        SETP_LT_F_NP     P0, R0, R5, R1   # 0x0b36
        MOV_P            R2, 0, R0, R0, R0   # 0x0b3a
        SETP_LT_F_NP     P0, R0, R5, R11   # 0x0b3e
        MOV_P            R14, 0, R2, R0, R0   # 0x0b42
        SETP_LT_F_NP     P0, R0, R5, R7   # 0x0b46
        MOV_P            R10, 0, R3, R0, R0   # 0x0b4a
        LD_LOCAL         R0, 44   # 0x0b4e
        SHRI             R0, R0, 23   # 0x0b52
        MOVI             R7, 24   # 0x0b56
        LD_PRED_LOCAL    1, 232   # 0x0b5a
        SEL              R1, 0, R7, R5, R0   # 0x0b5e
        SUB              R0, R1, R0, R0   # 0x0b62
        SHRI             R1, R9, 23   # 0x0b66
        ADD              R8, R1, R0, R0   # 0x0b6a
        MOVI48           R0, 4294967170   # 0x0b6e
        C_SUB            R0, R8   # 0x0b74
        SETP_LT_NP       P0, R0, R7, R0   # 0x0b76
        ST_PRED_LOCAL    1, 232   # 0x0b7a
        MOV_P            R0, 0, R7, R0, R0   # 0x0b7e
        MOVI             R1, 1   # 0x0b82
        C_SHL            R1, R0   # 0x0b86
        MOVI             R11, 1   # 0x0b88
        ADDI             R1, R1, -1   # 0x0b8c
        MOVI48           R2, 1065353216   # 0x0b90
        FFMA_ACC_F0      R2, R4, R9   # 0x0b96
        MOVI48           R3, 8388607   # 0x0b98
        AND              R4, R9, R3, R0   # 0x0b9e
        MOVI48           R3, 8388608   # 0x0ba2
        C_OR             R3, R4   # 0x0ba8
        C_AND            R1, R3   # 0x0baa
        C_SHR            R3, R0   # 0x0bac
        ADDI             R0, R0, -1   # 0x0bae
        SHL              R0, R11, R0, R0   # 0x0bb2
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0bb6
        ST_PRED_LOCAL    1, 240   # 0x0bba
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0bbe
        SHLI             R0, R8, 23   # 0x0bc2
        C_OR             R0, R4   # 0x0bc6
        ANDI             R1, R3, 1   # 0x0bc8
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0bcc
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0bd0
        PAND             P0, 2, 0   # 0x0bd4
        MOVI             R1, 0   # 0x0bd6
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x0bda
        POR              P0, 2, 0   # 0x0bde
        PAND             P0, 1, 0   # 0x0be0
        LD_PRED_LOCAL    2, 236   # 0x0be2
        POR              P0, 1, 0   # 0x0be6
        ADDI_P           R3, 0, R3, 1   # 0x0be8
        LD_PRED_LOCAL    1, 232   # 0x0bec
        MOV_P            R3, 0, R5, R0, R0   # 0x0bf0
        MOVI48           R2, 1065353216   # 0x0bf4
        C_ADD            R0, R2   # 0x0bfa
        MOVI48           R1, 4294967169   # 0x0bfc
        SETP_LT_NP       P0, R0, R1, R8   # 0x0c02
        MOV_P            R3, 0, R0, R0, R0   # 0x0c06
        SHRI             R0, R12, 23   # 0x0c0a
        LD_PRED_LOCAL    1, 236   # 0x0c0e
        SEL              R1, 0, R7, R5, R0   # 0x0c12
        SUB              R0, R1, R0, R0   # 0x0c16
        SHRI             R1, R14, 23   # 0x0c1a
        ADD              R9, R1, R0, R0   # 0x0c1e
        MOVI48           R0, 4294967170   # 0x0c22
        C_SUB            R0, R9   # 0x0c28
        SETP_LT_NP       P0, R0, R7, R0   # 0x0c2a
        ST_PRED_LOCAL    1, 232   # 0x0c2e
        MOV_P            R0, 0, R7, R0, R0   # 0x0c32
        SHL              R1, R11, R0, R0   # 0x0c36
        ADDI             R1, R1, -1   # 0x0c3a
        FFMA_ACC_F0      R2, R6, R14   # 0x0c3e
        MOVI48           R4, 8388607   # 0x0c40
        C_AND            R4, R14   # 0x0c46
        MOVI48           R14, 8388607   # 0x0c48
        MOVI48           R6, 8388608   # 0x0c4e
        C_OR             R6, R4   # 0x0c54
        C_AND            R1, R6   # 0x0c56
        C_SHR            R6, R0   # 0x0c58
        ADDI             R0, R0, -1   # 0x0c5a
        SHL              R0, R11, R0, R0   # 0x0c5e
        MOVI             R12, 1   # 0x0c62
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0c66
        ST_PRED_LOCAL    1, 236   # 0x0c6a
        SETP_EQ_NP       P2, R0, R1, R0   # 0x0c6e
        SHLI             R0, R9, 23   # 0x0c72
        C_OR             R0, R4   # 0x0c76
        ANDI             R1, R6, 1   # 0x0c78
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0c7c
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0c80
        PAND             P0, 1, 0   # 0x0c84
        MOVI             R1, 0   # 0x0c86
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x0c8a
        POR              P0, 1, 0   # 0x0c8e
        PAND             P0, 2, 0   # 0x0c90
        LD_PRED_LOCAL    2, 232   # 0x0c92
        POR              P0, 1, 0   # 0x0c96
        ADDI_P           R6, 0, R6, 1   # 0x0c98
        LD_PRED_LOCAL    1, 232   # 0x0c9c
        MOV_P            R6, 0, R5, R0, R0   # 0x0ca0
        MOVI48           R4, 1065353216   # 0x0ca4
        C_ADD            R0, R4   # 0x0caa
        MOVI48           R1, 4294967169   # 0x0cac
        SETP_LT_NP       P0, R0, R1, R9   # 0x0cb2
        MOV_P            R6, 0, R0, R0, R0   # 0x0cb6
        LD_LOCAL         R0, 36   # 0x0cba
        SHRI             R0, R0, 23   # 0x0cbe
        LD_PRED_LOCAL    1, 228   # 0x0cc2
        SEL              R1, 0, R7, R5, R0   # 0x0cc6
        SUB              R0, R1, R0, R0   # 0x0cca
        SHRI             R1, R10, 23   # 0x0cce
        ADD              R2, R1, R0, R0   # 0x0cd2
        MOVI48           R0, 4294967170   # 0x0cd6
        SUB              R1, R0, R2, R0   # 0x0cdc
        SETP_LT_NP       P0, R0, R7, R1   # 0x0ce0
        ST_PRED_LOCAL    1, 228   # 0x0ce4
        MOV_P            R1, 0, R7, R0, R0   # 0x0ce8
        LD_LOCAL         R0, 12   # 0x0cec
        FFMA_ACC_F0      R4, R0, R10   # 0x0cf0
        C_AND            R10, R14   # 0x0cf2
        SHL              R0, R12, R1, R0   # 0x0cf4
        MOVI             R14, 1   # 0x0cf8
        ADDI             R0, R0, -1   # 0x0cfc
        MOVI48           R7, 8388608   # 0x0d00
        OR               R11, R10, R7, R0   # 0x0d06
        AND              R12, R11, R0, R0   # 0x0d0a
        SHR              R0, R11, R1, R0   # 0x0d0e
        ADDI             R1, R1, -1   # 0x0d12
        MOVI             R7, 1   # 0x0d16
        ST_LOCAL         R7, 44   # 0x0d1a
        SHL              R1, R14, R1, R0   # 0x0d1e
        SETP_LT_U_NP     P0, R0, R1, R12   # 0x0d22
        ST_PRED_LOCAL    1, 232   # 0x0d26
        MOVI48           R11, 8388608   # 0x0d2a
        SETP_EQ_NP       P0, R0, R12, R1   # 0x0d30
        ST_PRED_LOCAL    1, 236   # 0x0d34
        MOVI48           R12, 2147483647   # 0x0d38
        SHLI             R1, R2, 23   # 0x0d3e
        C_OR             R1, R10   # 0x0d42
        ANDI             R10, R0, 1   # 0x0d44
        SETP_NE_NPI      P0, R0, R10, 0   # 0x0d48
        MOVI             R7, 0   # 0x0d4c
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x0d50
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0d54
        PAND             P0, 2, 0   # 0x0d58
        POR              P0, 1, 0   # 0x0d5a
        LD_PRED_LOCAL    2, 232   # 0x0d5c
        PAND             P0, 1, 0   # 0x0d60
        MOVI48           R4, 1065353216   # 0x0d62
        C_ADD            R1, R4   # 0x0d68
        LD_PRED_LOCAL    2, 228   # 0x0d6a
        POR              P0, 1, 0   # 0x0d6e
        ADDI_P           R0, 0, R0, 1   # 0x0d70
        LD_PRED_LOCAL    1, 228   # 0x0d74
        MOV_P            R0, 0, R5, R0, R0   # 0x0d78
        MOVI48           R4, 4294967169   # 0x0d7c
        SETP_LT_NP       P0, R0, R4, R2   # 0x0d82
        MOV_P            R0, 0, R1, R0, R0   # 0x0d86
        MOVI             R4, 127   # 0x0d8a
        SETP_LT_NP       P0, R0, R4, R8   # 0x0d8e
        SETP_LT_NP       P1, R0, R4, R9   # 0x0d92
        LD_LOCAL         R9, 40   # 0x0d96
        SETP_LT_NP       P2, R0, R4, R2   # 0x0d9a
        MOVI48           R2, 2139095040   # 0x0d9e
        MOV_P            R0, 2, R2, R0, R0   # 0x0da4
        MOV_P            R6, 1, R2, R0, R0   # 0x0da8
        LD_LOCAL         R8, 96   # 0x0dac
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0db0
        MOV_P            R6, 1, R5, R0, R0   # 0x0db4
        LD_LOCAL         R7, 100   # 0x0db8
        SETP_EQ_NP       P1, R0, R7, R2   # 0x0dbc
        MOV_P            R0, 1, R5, R0, R0   # 0x0dc0
        MOV_P            R3, 0, R2, R0, R0   # 0x0dc4
        LD_LOCAL         R4, 92   # 0x0dc8
        SETP_EQ_NP       P0, R0, R4, R2   # 0x0dcc
        MOV_P            R3, 0, R5, R0, R0   # 0x0dd0
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0dd4
        MOV_P            R3, 0, R2, R0, R0   # 0x0dd8
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0ddc
        MOV_P            R0, 0, R2, R0, R0   # 0x0de0
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x0de4
        C_MOV            R1, R8   # 0x0de8
        MOV_P            R6, 0, R2, R0, R0   # 0x0dea
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x0dee
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x0df2
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x0df6
        MOVI48           R4, 2147483648   # 0x0dfa
        LD_LOCAL         R1, 20   # 0x0e00
        C_AND            R1, R4   # 0x0e04
        LD_LOCAL         R2, 16   # 0x0e06
        C_AND            R2, R4   # 0x0e0a
        C_AND            R4, R9   # 0x0e0c
        C_OR             R4, R6   # 0x0e0e
        C_OR             R2, R0   # 0x0e10
        C_OR             R3, R1   # 0x0e12
        MOV_P            R3, 2, R12, R0, R0   # 0x0e14
        MOV_P            R2, 1, R12, R0, R0   # 0x0e18
        MOV_P            R4, 0, R12, R0, R0   # 0x0e1c
        MOVI48           R1, 4294967295   # 0x0e20
        MOVI48           R0, 4294967295   # 0x0e26
        ST_LOCAL         R0, 36   # 0x0e2c
        C_ST_GLOBAL      R1, R15   # 0x0e30
        MOVI48           R0, 1900671690   # 0x0e32
        ST_LOCAL         R0, 12   # 0x0e38
        LD_LOCAL         R0, 24   # 0x0e3c
        FNEG_F0          R0, R0, R0, R0   # 0x0e40
        ST_LOCAL         R3, 64   # 0x0e44
        C_FMUL           R0, R3   # 0x0e48
        ST_LOCAL         R0, 68   # 0x0e4a
        LD_LOCAL         R0, 28   # 0x0e4e
        FNEG_F0          R0, R0, R0, R0   # 0x0e52
        ST_LOCAL         R4, 56   # 0x0e56
        C_FMUL           R0, R4   # 0x0e5a
        ST_LOCAL         R0, 72   # 0x0e5c
        LD_LOCAL         R0, 32   # 0x0e60
        FNEG_F0          R0, R0, R0, R0   # 0x0e64
        ST_LOCAL         R2, 60   # 0x0e68
        C_FMUL           R0, R2   # 0x0e6c
        ST_LOCAL         R0, 76   # 0x0e6e
        LD_LOCAL         R14, 84   # 0x0e72
L0e76:  MOVI             R0, 32   # 0x0e76
        C_SUB            R0, R5   # 0x0e7a
        MOVI48           R1, 321332815   # 0x0e7c
        SHL              R0, R1, R0, R0   # 0x0e82
        MOVI48           R3, 642665631   # 0x0e86
        SHR              R2, R3, R5, R0   # 0x0e8c
        C_OR             R0, R2   # 0x0e90
        ADDI             R2, R5, -32   # 0x0e92
        SHR              R2, R1, R2, R0   # 0x0e96
        SETP_LT_U_NPI    P0, R0, R5, 32   # 0x0e9a
        MOV_P            R2, 0, R0, R0, R0   # 0x0e9e
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0ea2
        MOV_P            R2, 0, R3, R0, R0   # 0x0ea6
        ANDI             R0, R2, 1   # 0x0eaa
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0eae
        BRA_PRED         4, L105a   # 0x0eb2
        MOVI             R0, 2   # 0x0eb6
        LD_GLOBAL        R4, R0, 28   # 0x0eba
        SHLI             R0, R5, 3   # 0x0ebe
        ADDI             R0, R0, 2816   # 0x0ec2
        LD_GLOBAL_IDX    R7, R4, R0, 0, 0   # 0x0ec6
        ADDI             R0, R5, 1   # 0x0eca
        ST_LOCAL         R0, 48   # 0x0ece
        MULI             R9, R0, 24   # 0x0ed2
        ADDI             R0, R9, 3328   # 0x0ed6
        LD_GLOBAL_IDX    R0, R4, R0, 0, 0   # 0x0eda
        ADDI             R2, R9, 3340   # 0x0ede
        LD_GLOBAL_IDX    R2, R4, R2, 0, 0   # 0x0ee2
        MULI             R12, R7, 24   # 0x0ee6
        ADDI             R8, R12, 3328   # 0x0eea
        LD_GLOBAL_IDX    R8, R4, R8, 0, 0   # 0x0eee
        ADDI             R10, R12, 3340   # 0x0ef2
        LD_GLOBAL_IDX    R10, R4, R10, 0, 0   # 0x0ef6
        LD_LOCAL         R1, 64   # 0x0efa
        LD_LOCAL         R3, 68   # 0x0efe
        FFMA_F0          R5, R10, R1, R3   # 0x0f02
        ST_LOCAL         R5, 52   # 0x0f06
        FFMA_F0          R8, R8, R1, R3   # 0x0f0a
        FFMA_F0          R11, R2, R1, R3   # 0x0f0e
        FFMA_ACC_F0      R3, R0, R1   # 0x0f12
        ADDI             R2, R12, 3320   # 0x0f14
        LD_GLOBAL_IDX    R13, R4, R2, 0, 0   # 0x0f18
        ADDI             R2, R9, 3320   # 0x0f1c
        LD_GLOBAL_IDX    R2, R4, R2, 0, 0   # 0x0f20
        ST_LOCAL         R14, 84   # 0x0f24
        ADDI             R14, R9, 3332   # 0x0f28
        LD_GLOBAL_IDX    R0, R4, R14, 0, 0   # 0x0f2c
        ADDI             R14, R12, 3332   # 0x0f30
        LD_GLOBAL_IDX    R14, R4, R14, 0, 0   # 0x0f34
        LD_LOCAL         R1, 60   # 0x0f38
        LD_LOCAL         R5, 76   # 0x0f3c
        FFMA_F0          R14, R14, R1, R5   # 0x0f40
        FFMA_F0          R10, R0, R1, R5   # 0x0f44
        FFMA_F0          R2, R2, R1, R5   # 0x0f48
        FFMA_F0          R13, R13, R1, R5   # 0x0f4c
        ADDI             R1, R9, 3336   # 0x0f50
        ADDI             R9, R9, 3324   # 0x0f54
        LD_GLOBAL_IDX    R5, R4, R9, 0, 0   # 0x0f58
        LD_GLOBAL_IDX    R1, R4, R1, 0, 0   # 0x0f5c
        ADDI             R9, R12, 3324   # 0x0f60
        LD_GLOBAL_IDX    R9, R4, R9, 0, 0   # 0x0f64
        ADDI             R12, R12, 3336   # 0x0f68
        LD_GLOBAL_IDX    R4, R4, R12, 0, 0   # 0x0f6c
        LD_LOCAL         R6, 56   # 0x0f70
        LD_LOCAL         R0, 72   # 0x0f74
        FFMA_F0          R12, R4, R6, R0   # 0x0f78
        FFMA_F0          R4, R9, R6, R0   # 0x0f7c
        FFMA_F0          R1, R1, R6, R0   # 0x0f80
        FFMA_F0          R5, R5, R6, R0   # 0x0f84
        FMAX             R9, R5, R1, R0   # 0x0f88
        C_FMIN           R5, R1   # 0x0f8c
        FMAX             R1, R2, R10, R0   # 0x0f8e
        C_FMIN           R2, R10   # 0x0f92
        FMAX             R6, R4, R12, R0   # 0x0f94
        FMAX             R0, R13, R14, R0   # 0x0f98
        C_FMIN           R0, R6   # 0x0f9c
        C_FMAX           R2, R5   # 0x0f9e
        C_FMIN           R1, R9   # 0x0fa0
        FMIN             R5, R3, R11, R0   # 0x0fa2
        C_FMAX           R3, R11   # 0x0fa6
        LD_LOCAL         R10, 52   # 0x0fa8
        FMAX             R6, R8, R10, R0   # 0x0fac
        LD_LOCAL         R9, 12   # 0x0fb0
        C_FMIN           R6, R9   # 0x0fb4
        C_FMIN           R3, R9   # 0x0fb6
        C_FMIN           R3, R1   # 0x0fb8
        MOVI             R9, 0   # 0x0fba
        C_FMAX           R5, R9   # 0x0fbe
        C_FMAX           R5, R2   # 0x0fc0
        C_FMIN           R6, R0   # 0x0fc2
        C_FMIN           R4, R12   # 0x0fc4
        MOVI48           R12, 2147483647   # 0x0fc6
        C_FMIN           R13, R14   # 0x0fcc
        LD_LOCAL         R14, 84   # 0x0fce
        C_FMAX           R13, R4   # 0x0fd2
        C_FMIN           R8, R10   # 0x0fd4
        MOVI48           R11, 8388608   # 0x0fd6
        C_FMAX           R8, R9   # 0x0fdc
        C_FMAX           R8, R13   # 0x0fde
        MOVI48           R13, 1266679808   # 0x0fe0
        SETP_LE_F_NP     P1, R0, R8, R6   # 0x0fe6
        SETP_LT_F_NP     P0, R0, R8, R5   # 0x0fea
        SETP_LE_F_NP     P2, R0, R5, R3   # 0x0fee
        MOVI             R0, 0   # 0x0ff2
        ADDI_P           R0, 2, R0, 1   # 0x0ff6
        MOVI             R1, 0   # 0x0ffa
        ADDI_P           R1, 1, R1, 1   # 0x0ffe
        AND              R2, R1, R0, R0   # 0x1002
        SEL              R3, 0, R2, R9, R0   # 0x1006
        LD_LOCAL         R9, 40   # 0x100a
        XORI             R4, R0, 1   # 0x100e
        C_OR             R3, R4   # 0x1012
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1014
        LD_LOCAL         R4, 48   # 0x1018
        SEL              R3, 0, R4, R7, R0   # 0x101c
        MOV_P            R7, 1, R4, R0, R0   # 0x1020
        LD_LOCAL         R4, 44   # 0x1024
        ST_GLOBAL_IDX    R3, R15, R4, 1, 0   # 0x1028
        C_OR             R0, R1   # 0x102c
        XORI             R1, R0, 1   # 0x102e
        SUB              R1, R2, R1, R0   # 0x1032
        C_ADD            R4, R1   # 0x1036
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1038
        ST_LOCAL         R4, 44   # 0x103c
        LD_GLOBAL_IDX    R0, R15, R4, 1, 0   # 0x1040
        MOV_P            R7, 0, R0, R0, R0   # 0x1044
        C_ADDI           R14, 1   # 0x1048
        SETP_NE_NPI      P0, R0, R7, -1   # 0x104a
        C_MOV            R5, R7   # 0x104e
        BRA_PRED         0, L0e76   # 0x1050
        MOVI48           R5, 4294967295   # 0x1054
L105a:  SETP_EQ_NPI      P0, R0, R5, -1   # 0x105a
        BRA_PRED         0, L125a   # 0x105e
        MOVI             R10, 0   # 0x1062
L1066:  MOVI             R0, 32   # 0x1066
        C_SUB            R0, R5   # 0x106a
        MOVI48           R3, 321332815   # 0x106c
        SHL              R1, R3, R0, R0   # 0x1072
        MOVI48           R6, 642665631   # 0x1076
        SHR              R2, R6, R5, R0   # 0x107c
        C_OR             R1, R2   # 0x1080
        ADDI             R2, R5, -32   # 0x1082
        C_SHR            R3, R2   # 0x1086
        SETP_LT_U_NPI    P0, R0, R5, 32   # 0x1088
        MOV_P            R3, 0, R1, R0, R0   # 0x108c
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1090
        MOV_P            R3, 0, R6, R0, R0   # 0x1094
        ANDI             R1, R3, 1   # 0x1098
        SETP_NE_NPI      P0, R0, R1, 0   # 0x109c
        BRA_PRED         0, L1260   # 0x10a0
        MOVI48           R3, 1826150832   # 0x10a4
        SHL              R0, R3, R0, R0   # 0x10aa
        MOVI48           R4, 3652301664   # 0x10ae
        SHR              R1, R4, R5, R0   # 0x10b4
        C_OR             R0, R1   # 0x10b8
        SHR              R1, R3, R2, R0   # 0x10ba
        SETP_LT_U_NPI    P0, R0, R5, 32   # 0x10be
        MOV_P            R1, 0, R0, R0, R0   # 0x10c2
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x10c6
        MOV_P            R1, 0, R4, R0, R0   # 0x10ca
        MOVI             R0, 2   # 0x10ce
        LD_GLOBAL        R2, R0, 28   # 0x10d2
        C_SHLI           R5, 3   # 0x10d6
        ADDI             R0, R5, 2820   # 0x10d8
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x10dc
        ADDI             R3, R5, 2816   # 0x10e0
        LD_GLOBAL_IDX    R6, R2, R3, 0, 0   # 0x10e4
        C_ANDI           R1, 1   # 0x10e8
        SETP_NE_NPI      P0, R0, R1, 0   # 0x10ea
        BRA_PRED         4, L1240   # 0x10ee
        ADD              R7, R6, R0, R0   # 0x10f2
L10f6:  MULI             R1, R6, 40   # 0x10f6
        MOVI             R0, 2   # 0x10fa
        LD_GLOBAL        R2, R0, 28   # 0x10fe
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x1102
        LD_LOCAL         R3, 28   # 0x1106
        FSUB             R3, R3, R0, R0   # 0x110a
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x110e
        LD_LOCAL         R4, 32   # 0x1112
        FSUB             R4, R4, R0, R0   # 0x1116
        LD_LOCAL         R0, 16   # 0x111a
        FMUL             R0, R0, R4, R0   # 0x111e
        FFMA_ACC_F0      R0, R3, R9   # 0x1122
        LD_GLOBAL_IDX    R5, R2, R1, 0, 8   # 0x1124
        LD_LOCAL         R8, 24   # 0x1128
        FSUB             R5, R8, R5, R0   # 0x112c
        LD_LOCAL         R8, 20   # 0x1130
        FFMA_ACC_F0      R0, R5, R8   # 0x1134
        C_FMUL           R4, R4   # 0x1136
        FFMA_F0          R3, R3, R3, R4   # 0x1138
        FFMA_ACC_F0      R3, R5, R5   # 0x113c
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x113e
        FNEG_F0          R2, R1, R0, R0   # 0x1142
        FFMA_F0          R1, R1, R2, R3   # 0x1146
        FNEG_F0          R1, R1, R0, R0   # 0x114a
        FFMA_F0          R2, R0, R0, R1   # 0x114e
        SETP_LT_F_NP     P0, R0, R10, R2   # 0x1152
        BRA_PRED         4, L1236   # 0x1156
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x115a
        MOVI             R1, 24   # 0x115e
        SEL              R1, 0, R1, R10, R0   # 0x1162
        FMUL             R3, R2, R13, R0   # 0x1166
        SEL              R3, 0, R3, R2, R0   # 0x116a
        MOVI48           R4, 8388607   # 0x116e
        C_AND            R4, R3   # 0x1174
        SHRI             R3, R3, 23   # 0x1176
        SUB              R1, R3, R1, R0   # 0x117a
        ADDI             R1, R1, -127   # 0x117e
        ANDI             R3, R1, 1   # 0x1182
        SHLI             R3, R3, 23   # 0x1186
        C_OR             R3, R4   # 0x118a
        MOVI48           R4, 1065353216   # 0x118c
        C_ADD            R3, R4   # 0x1192
        RSQRT_F32        R4, R3, R0, R0   # 0x1194
        FMUL             R5, R3, R4, R0   # 0x1198
        MOVI48           R9, 1056964608   # 0x119c
        C_FMUL           R4, R9   # 0x11a2
        FNEG_F0          R8, R5, R0, R0   # 0x11a4
        FFMA_F0          R8, R8, R4, R9   # 0x11a8
        FFMA_ACC_F0      R5, R5, R8   # 0x11ac
        FNEG_F0          R9, R5, R0, R0   # 0x11ae
        FFMA_ACC_F0      R3, R9, R5   # 0x11b2
        LD_LOCAL         R9, 40   # 0x11b4
        FFMA_ACC_F0      R4, R4, R8   # 0x11b8
        FFMA_F0          R3, R3, R4, R5   # 0x11ba
        ANDI             R1, R1, 1022   # 0x11be
        SHLI             R1, R1, 22   # 0x11c2
        C_ADD            R1, R3   # 0x11c6
        MOVI48           R5, 2139095040   # 0x11c8
        SETP_EQ_NP       P0, R0, R2, R5   # 0x11ce
        MOV_P            R1, 0, R2, R0, R0   # 0x11d2
        AND              R3, R2, R12, R0   # 0x11d6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x11da
        MOV_P            R1, 0, R2, R0, R0   # 0x11de
        SETP_LT_NPI      P0, R0, R2, 0   # 0x11e2
        SEL              R2, 0, R12, R1, R0   # 0x11e6
        SETP_NE_NPI      P0, R0, R3, 0   # 0x11ea
        MOV_P            R1, 0, R2, R0, R0   # 0x11ee
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x11f2
        MOV_P            R1, 0, R12, R0, R0   # 0x11f6
        FNEG_F0          R2, R0, R0, R0   # 0x11fa
        FSUB             R0, R1, R0, R0   # 0x11fe
        FSUB             R1, R2, R1, R0   # 0x1202
        MOVI48           R3, 953267991   # 0x1206
        SETP_LE_F_NP     P0, R0, R1, R3   # 0x120c
        MOV_P            R1, 0, R0, R0, R0   # 0x1210
        SETP_LT_F_NP     P0, R0, R3, R1   # 0x1214
        LD_LOCAL         R2, 12   # 0x1218
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x121c
        PAND             P0, 0, 1   # 0x1220
        LD_LOCAL         R0, 36   # 0x1222
        MOV_P            R0, 0, R6, R0, R0   # 0x1226
        ST_LOCAL         R0, 36   # 0x122a
        MOV_P            R2, 0, R1, R0, R0   # 0x122e
        ST_LOCAL         R2, 12   # 0x1232
L1236:  C_ADDI           R6, 1   # 0x1236
        SETP_LT_NP       P0, R0, R6, R7   # 0x1238
        BRA_PRED         0, L10f6   # 0x123c
L1240:  C_ADDI           R14, 1   # 0x1240
        LD_LOCAL         R0, 44   # 0x1242
        ADDI             R0, R0, -1   # 0x1246
        ST_LOCAL         R0, 44   # 0x124a
        LD_GLOBAL_IDX    R5, R15, R0, 1, 0   # 0x124e
        SETP_EQ_NPI      P0, R0, R5, -1   # 0x1252
        BRA_PRED         4, L1066   # 0x1256
L125a:  MOVI48           R5, 4294967295   # 0x125a
L1260:  SETP_NE_NPI      P0, R0, R5, -1   # 0x1260
        BRA_PRED         0, L0e76   # 0x1264
        LD_LOCAL         R0, 16   # 0x1268
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x126c
        BRA_PRED         4, L145a   # 0x1270
        MOVI48           R0, 3212836864   # 0x1274
        LD_LOCAL         R1, 32   # 0x127a
        FSUB             R4, R0, R1, R0   # 0x127e
        ST_LOCAL         R4, 44   # 0x1282
        LD_LOCAL         R1, 100   # 0x1286
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x128a
        ST_PRED_LOCAL    1, 228   # 0x128e
        LD_LOCAL         R0, 144   # 0x1292
        SEL              R2, 0, R0, R1, R0   # 0x1296
        MOVI48           R0, 8388607   # 0x129a
        C_AND            R0, R2   # 0x12a0
        MOVI48           R9, 8388607   # 0x12a2
        MOVI48           R8, 1065353216   # 0x12a8
        OR               R1, R0, R8, R0   # 0x12ae
        RCP_F32          R3, R1, R0, R0   # 0x12b2
        FNEG_F0          R0, R1, R0, R0   # 0x12b6
        FFMA_F0          R5, R0, R3, R8   # 0x12ba
        FFMA_ACC_F0      R3, R3, R5   # 0x12be
        FABS_F0          R5, R4, R0, R0   # 0x12c0
        C_FMUL           R5, R13   # 0x12c4
        FFMA_F0          R6, R0, R3, R8   # 0x12c6
        FFMA_F0          R7, R3, R6, R3   # 0x12ca
        AND              R3, R4, R12, R0   # 0x12ce
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x12d2
        SEL              R6, 1, R5, R3, R0   # 0x12d6
        AND              R5, R6, R9, R0   # 0x12da
        C_OR             R5, R8   # 0x12de
        FMUL             R8, R5, R7, R0   # 0x12e0
        FFMA_F0          R9, R0, R8, R5   # 0x12e4
        FFMA_F0          R7, R9, R7, R8   # 0x12e8
        ADDI             R8, R7, -1   # 0x12ec
        FSUB             R9, R7, R8, R0   # 0x12f0
        MOVI48           R4, 1056964608   # 0x12f4
        C_FMUL           R9, R4   # 0x12fa
        FFMA_F0          R10, R0, R7, R5   # 0x12fc
        FFMA_F0          R1, R1, R9, R10   # 0x1300
        ANDI             R9, R7, 1   # 0x1304
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1308
        SEL              R9, 2, R8, R7, R0   # 0x130c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1310
        SEL              R9, 0, R9, R7, R0   # 0x1314
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1318
        MOV_P            R9, 0, R8, R0, R0   # 0x131c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1320
        SEL              R1, 0, R9, R7, R0   # 0x1324
        ADDI             R8, R7, 1   # 0x1328
        FSUB             R7, R8, R7, R0   # 0x132c
        C_FMUL           R7, R4   # 0x1330
        SEL              R9, 2, R8, R1, R0   # 0x1332
        FFMA_F0          R7, R0, R7, R10   # 0x1336
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x133a
        SEL              R9, 0, R9, R1, R0   # 0x133e
        MOVI             R11, 0   # 0x1342
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1346
        MOV_P            R9, 0, R8, R0, R0   # 0x134a
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x134e
        MOVI48           R11, 8388608   # 0x1352
        MOV_P            R1, 0, R9, R0, R0   # 0x1358
        SHRI             R7, R2, 23   # 0x135c
        MOVI             R2, 0   # 0x1360
        MOVI             R4, 24   # 0x1364
        LD_PRED_LOCAL    1, 228   # 0x1368
        SEL              R8, 0, R4, R2, R0   # 0x136c
        SUB              R7, R8, R7, R0   # 0x1370
        SHRI             R6, R6, 23   # 0x1374
        SEL              R8, 1, R4, R2, R0   # 0x1378
        C_SUB            R6, R8   # 0x137c
        C_ADD            R6, R7   # 0x137e
        SHRI             R7, R1, 23   # 0x1380
        C_ADD            R6, R7   # 0x1384
        MOVI             R9, 1   # 0x1386
        SUB              R7, R9, R6, R0   # 0x138a
        SETP_LT_NP       P0, R0, R4, R7   # 0x138e
        ST_PRED_LOCAL    1, 228   # 0x1392
        MOV_P            R7, 0, R4, R0, R0   # 0x1396
        FFMA_ACC_F0      R5, R0, R1   # 0x139a
        MOVI48           R0, 8388607   # 0x139c
        C_AND            R1, R0   # 0x13a2
        ADDI             R0, R7, -1   # 0x13a4
        SHL              R0, R9, R0, R0   # 0x13a8
        SHL              R8, R9, R7, R0   # 0x13ac
        ADDI             R8, R8, -1   # 0x13b0
        OR               R9, R1, R11, R0   # 0x13b4
        C_AND            R8, R9   # 0x13b8
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x13ba
        ST_PRED_LOCAL    1, 232   # 0x13be
        MOVI             R10, 0   # 0x13c2
        SETP_EQ_NP       P0, R0, R8, R0   # 0x13c6
        ST_PRED_LOCAL    1, 236   # 0x13ca
        SHR              R0, R9, R7, R0   # 0x13ce
        ANDI             R7, R0, 1   # 0x13d2
        SETP_NE_NPI      P0, R0, R7, 0   # 0x13d6
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x13da
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x13de
        PAND             P0, 2, 0   # 0x13e2
        POR              P0, 1, 0   # 0x13e4
        LD_PRED_LOCAL    2, 232   # 0x13e6
        PAND             P0, 1, 0   # 0x13ea
        ADDI             R5, R6, -127   # 0x13ec
        SHLI             R6, R5, 23   # 0x13f0
        C_OR             R1, R6   # 0x13f4
        LD_PRED_LOCAL    2, 228   # 0x13f6
        POR              P0, 1, 0   # 0x13fa
        MOVI48           R4, 1065353216   # 0x13fc
        C_ADD            R1, R4   # 0x1402
        ADDI_P           R0, 0, R0, 1   # 0x1404
        LD_PRED_LOCAL    1, 228   # 0x1408
        MOV_P            R0, 0, R2, R0, R0   # 0x140c
        MOVI48           R4, 4294967169   # 0x1410
        SETP_LT_NP       P0, R0, R4, R5   # 0x1416
        MOV_P            R0, 0, R1, R0, R0   # 0x141a
        LD_LOCAL         R1, 16   # 0x141e
        LD_LOCAL         R4, 44   # 0x1422
        C_XOR            R1, R4   # 0x1426
        MOVI48           R4, 2147483648   # 0x1428
        C_AND            R1, R4   # 0x142e
        MOVI             R4, 127   # 0x1430
        SETP_LT_NP       P0, R0, R4, R5   # 0x1434
        MOVI48           R5, 2139095040   # 0x1438
        MOV_P            R0, 0, R5, R0, R0   # 0x143e
        LD_LOCAL         R6, 100   # 0x1442
        SETP_EQ_NP       P0, R0, R6, R5   # 0x1446
        MOV_P            R0, 0, R2, R0, R0   # 0x144a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x144e
        MOV_P            R0, 1, R2, R0, R0   # 0x1452
        BRA              L1632   # 0x1456
L145a:  LD_LOCAL         R1, 100   # 0x145a
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x145e
        ST_PRED_LOCAL    1, 228   # 0x1462
        LD_LOCAL         R0, 144   # 0x1466
        SEL              R2, 0, R0, R1, R0   # 0x146a
        MOVI48           R0, 8388607   # 0x146e
        C_AND            R0, R2   # 0x1474
        MOVI48           R9, 8388607   # 0x1476
        MOVI48           R8, 1065353216   # 0x147c
        OR               R1, R0, R8, R0   # 0x1482
        RCP_F32          R3, R1, R0, R0   # 0x1486
        FNEG_F0          R0, R1, R0, R0   # 0x148a
        FFMA_F0          R4, R0, R3, R8   # 0x148e
        FFMA_ACC_F0      R3, R3, R4   # 0x1492
        LD_LOCAL         R4, 32   # 0x1494
        FSUB             R4, R8, R4, R0   # 0x1498
        ST_LOCAL         R4, 44   # 0x149c
        FABS_F0          R5, R4, R0, R0   # 0x14a0
        C_FMUL           R5, R13   # 0x14a4
        FFMA_F0          R6, R0, R3, R8   # 0x14a6
        FFMA_F0          R7, R3, R6, R3   # 0x14aa
        AND              R3, R4, R12, R0   # 0x14ae
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x14b2
        SEL              R6, 1, R5, R3, R0   # 0x14b6
        AND              R5, R6, R9, R0   # 0x14ba
        C_OR             R5, R8   # 0x14be
        FMUL             R8, R5, R7, R0   # 0x14c0
        FFMA_F0          R9, R0, R8, R5   # 0x14c4
        FFMA_F0          R7, R9, R7, R8   # 0x14c8
        ADDI             R8, R7, -1   # 0x14cc
        FSUB             R9, R7, R8, R0   # 0x14d0
        MOVI48           R4, 1056964608   # 0x14d4
        C_FMUL           R9, R4   # 0x14da
        FFMA_F0          R10, R0, R7, R5   # 0x14dc
        FFMA_F0          R1, R1, R9, R10   # 0x14e0
        ANDI             R9, R7, 1   # 0x14e4
        SETP_NE_NPI      P2, R0, R9, 0   # 0x14e8
        SEL              R9, 2, R8, R7, R0   # 0x14ec
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x14f0
        SEL              R9, 0, R9, R7, R0   # 0x14f4
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x14f8
        MOV_P            R9, 0, R8, R0, R0   # 0x14fc
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1500
        SEL              R1, 0, R9, R7, R0   # 0x1504
        ADDI             R8, R7, 1   # 0x1508
        FSUB             R7, R8, R7, R0   # 0x150c
        C_FMUL           R7, R4   # 0x1510
        SEL              R9, 2, R8, R1, R0   # 0x1512
        FFMA_F0          R7, R0, R7, R10   # 0x1516
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x151a
        SEL              R9, 0, R9, R1, R0   # 0x151e
        MOVI             R11, 0   # 0x1522
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1526
        MOV_P            R9, 0, R8, R0, R0   # 0x152a
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x152e
        MOV_P            R1, 0, R9, R0, R0   # 0x1532
        SHRI             R2, R2, 23   # 0x1536
        MOVI             R4, 24   # 0x153a
        LD_PRED_LOCAL    1, 228   # 0x153e
        SEL              R7, 0, R4, R11, R0   # 0x1542
        SUB              R2, R7, R2, R0   # 0x1546
        SHRI             R6, R6, 23   # 0x154a
        SEL              R7, 1, R4, R11, R0   # 0x154e
        MOVI48           R11, 8388608   # 0x1552
        C_SUB            R6, R7   # 0x1558
        C_ADD            R2, R6   # 0x155a
        SHRI             R6, R1, 23   # 0x155c
        C_ADD            R6, R2   # 0x1560
        MOVI             R2, 1   # 0x1562
        SUB              R7, R2, R6, R0   # 0x1566
        SETP_LT_NP       P0, R0, R4, R7   # 0x156a
        ST_PRED_LOCAL    1, 228   # 0x156e
        MOV_P            R7, 0, R4, R0, R0   # 0x1572
        FFMA_ACC_F0      R5, R0, R1   # 0x1576
        MOVI48           R0, 8388607   # 0x1578
        C_AND            R1, R0   # 0x157e
        ADDI             R0, R7, -1   # 0x1580
        SHL              R0, R2, R0, R0   # 0x1584
        SHL              R8, R2, R7, R0   # 0x1588
        ADDI             R8, R8, -1   # 0x158c
        OR               R9, R1, R11, R0   # 0x1590
        C_AND            R8, R9   # 0x1594
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x1596
        ST_PRED_LOCAL    1, 232   # 0x159a
        MOVI             R10, 0   # 0x159e
        SETP_EQ_NP       P0, R0, R8, R0   # 0x15a2
        ST_PRED_LOCAL    1, 236   # 0x15a6
        SHR              R0, R9, R7, R0   # 0x15aa
        ANDI             R7, R0, 1   # 0x15ae
        SETP_NE_NPI      P0, R0, R7, 0   # 0x15b2
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x15b6
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x15ba
        PAND             P0, 2, 0   # 0x15be
        POR              P0, 1, 0   # 0x15c0
        LD_PRED_LOCAL    2, 232   # 0x15c2
        PAND             P0, 1, 0   # 0x15c6
        ADDI             R5, R6, -127   # 0x15c8
        SHLI             R6, R5, 23   # 0x15cc
        C_OR             R1, R6   # 0x15d0
        LD_PRED_LOCAL    2, 228   # 0x15d2
        POR              P0, 1, 0   # 0x15d6
        MOVI48           R4, 1065353216   # 0x15d8
        C_ADD            R1, R4   # 0x15de
        ADDI_P           R0, 0, R0, 1   # 0x15e0
        LD_PRED_LOCAL    1, 228   # 0x15e4
        MOV_P            R0, 0, R10, R0, R0   # 0x15e8
        MOVI48           R4, 4294967169   # 0x15ec
        SETP_LT_NP       P0, R0, R4, R5   # 0x15f2
        MOV_P            R0, 0, R1, R0, R0   # 0x15f6
        MOVI             R1, 127   # 0x15fa
        SETP_LT_NP       P0, R0, R1, R5   # 0x15fe
        MOVI48           R5, 2139095040   # 0x1602
        MOV_P            R0, 0, R5, R0, R0   # 0x1608
        LD_LOCAL         R6, 100   # 0x160c
        SETP_EQ_NP       P0, R0, R6, R5   # 0x1610
        MOV_P            R0, 0, R10, R0, R0   # 0x1614
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1618
        MOV_P            R0, 1, R10, R0, R0   # 0x161c
        LD_LOCAL         R1, 16   # 0x1620
        LD_LOCAL         R4, 44   # 0x1624
        C_XOR            R1, R4   # 0x1628
        MOVI48           R4, 2147483648   # 0x162a
        C_AND            R1, R4   # 0x1630
L1632:  SETP_EQ_NPI      P1, R0, R6, 0   # 0x1632
        MOV_P            R0, 1, R5, R0, R0   # 0x1636
        SETP_EQ_NP       P1, R0, R3, R5   # 0x163a
        MOV_P            R0, 1, R5, R0, R0   # 0x163e
        C_OR             R0, R1   # 0x1642
        SEL              R1, 0, R12, R0, R0   # 0x1644
        MOV_P            R0, 1, R1, R0, R0   # 0x1648
        OR               R1, R3, R6, R0   # 0x164c
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x1650
        SETP_LT_U_NP     P1, R0, R5, R6   # 0x1654
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1658
        MOV_P            R0, 2, R12, R0, R0   # 0x165c
        MOV_P            R0, 1, R12, R0, R0   # 0x1660
        MOV_P            R0, 0, R12, R0, R0   # 0x1664
        MOVI48           R3, 4294967295   # 0x1668
        LD_LOCAL         R1, 12   # 0x166e
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1672
        BRA_PRED         4, L1680   # 0x1676
        ST_LOCAL         R0, 12   # 0x167a
        C_MOV            R3, R2   # 0x167e
L1680:  ST_LOCAL         R3, 44   # 0x1680
        LD_LOCAL         R0, 40   # 0x1684
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1688
        BRA_PRED         4, L18ac   # 0x168c
        MOVI48           R0, 3212836864   # 0x1690
        LD_LOCAL         R1, 28   # 0x1696
        FSUB             R2, R0, R1, R0   # 0x169a
        ST_LOCAL         R2, 48   # 0x169e
        LD_LOCAL         R1, 96   # 0x16a2
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x16a6
        ST_PRED_LOCAL    1, 228   # 0x16aa
        LD_LOCAL         R0, 140   # 0x16ae
        SEL              R4, 0, R0, R1, R0   # 0x16b2
        MOVI48           R0, 8388607   # 0x16b6
        C_AND            R0, R4   # 0x16bc
        MOVI48           R9, 8388607   # 0x16be
        MOVI48           R8, 1065353216   # 0x16c4
        OR               R1, R0, R8, R0   # 0x16ca
        RCP_F32          R3, R1, R0, R0   # 0x16ce
        FNEG_F0          R0, R1, R0, R0   # 0x16d2
        FFMA_F0          R5, R0, R3, R8   # 0x16d6
        FFMA_ACC_F0      R3, R3, R5   # 0x16da
        FABS_F0          R5, R2, R0, R0   # 0x16dc
        C_FMUL           R5, R13   # 0x16e0
        FFMA_F0          R6, R0, R3, R8   # 0x16e2
        FFMA_F0          R7, R3, R6, R3   # 0x16e6
        AND              R3, R2, R12, R0   # 0x16ea
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x16ee
        SEL              R6, 1, R5, R3, R0   # 0x16f2
        AND              R5, R6, R9, R0   # 0x16f6
        C_OR             R5, R8   # 0x16fa
        FMUL             R8, R5, R7, R0   # 0x16fc
        FFMA_F0          R9, R0, R8, R5   # 0x1700
        FFMA_F0          R7, R9, R7, R8   # 0x1704
        ADDI             R8, R7, -1   # 0x1708
        FSUB             R9, R7, R8, R0   # 0x170c
        MOVI48           R2, 1056964608   # 0x1710
        C_FMUL           R9, R2   # 0x1716
        FFMA_F0          R10, R0, R7, R5   # 0x1718
        FFMA_F0          R1, R1, R9, R10   # 0x171c
        ANDI             R9, R7, 1   # 0x1720
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1724
        SEL              R9, 2, R8, R7, R0   # 0x1728
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x172c
        SEL              R9, 0, R9, R7, R0   # 0x1730
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1734
        MOV_P            R9, 0, R8, R0, R0   # 0x1738
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x173c
        SEL              R1, 0, R9, R7, R0   # 0x1740
        ADDI             R8, R7, 1   # 0x1744
        FSUB             R7, R8, R7, R0   # 0x1748
        C_FMUL           R7, R2   # 0x174c
        SEL              R9, 2, R8, R1, R0   # 0x174e
        FFMA_F0          R7, R0, R7, R10   # 0x1752
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1756
        SEL              R9, 0, R9, R1, R0   # 0x175a
        MOVI             R11, 0   # 0x175e
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1762
        MOV_P            R9, 0, R8, R0, R0   # 0x1766
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x176a
        MOVI48           R11, 8388608   # 0x176e
        MOVI             R10, 0   # 0x1774
        MOV_P            R1, 0, R9, R0, R0   # 0x1778
        SHRI             R4, R4, 23   # 0x177c
        MOVI             R2, 24   # 0x1780
        LD_PRED_LOCAL    1, 228   # 0x1784
        SEL              R7, 0, R2, R10, R0   # 0x1788
        SUB              R4, R7, R4, R0   # 0x178c
        SHRI             R6, R6, 23   # 0x1790
        SEL              R7, 1, R2, R10, R0   # 0x1794
        C_SUB            R6, R7   # 0x1798
        C_ADD            R4, R6   # 0x179a
        SHRI             R6, R1, 23   # 0x179c
        C_ADD            R4, R6   # 0x17a0
        MOVI             R8, 1   # 0x17a2
        SUB              R6, R8, R4, R0   # 0x17a6
        SETP_LT_NP       P0, R0, R2, R6   # 0x17aa
        ST_PRED_LOCAL    1, 228   # 0x17ae
        MOV_P            R6, 0, R2, R0, R0   # 0x17b2
        FFMA_ACC_F0      R5, R0, R1   # 0x17b6
        MOVI48           R0, 8388607   # 0x17b8
        C_AND            R1, R0   # 0x17be
        ADDI             R0, R6, -1   # 0x17c0
        SHL              R0, R8, R0, R0   # 0x17c4
        SHL              R7, R8, R6, R0   # 0x17c8
        ADDI             R7, R7, -1   # 0x17cc
        OR               R8, R1, R11, R0   # 0x17d0
        C_AND            R7, R8   # 0x17d4
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x17d6
        ST_PRED_LOCAL    1, 232   # 0x17da
        SETP_EQ_NP       P0, R0, R7, R0   # 0x17de
        ST_PRED_LOCAL    1, 236   # 0x17e2
        SHR              R0, R8, R6, R0   # 0x17e6
        ANDI             R6, R0, 1   # 0x17ea
        SETP_NE_NPI      P0, R0, R6, 0   # 0x17ee
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x17f2
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x17f6
        PAND             P0, 2, 0   # 0x17fa
        POR              P0, 1, 0   # 0x17fc
        LD_PRED_LOCAL    2, 232   # 0x17fe
        PAND             P0, 1, 0   # 0x1802
        ADDI             R4, R4, -127   # 0x1804
        SHLI             R5, R4, 23   # 0x1808
        C_OR             R1, R5   # 0x180c
        LD_PRED_LOCAL    2, 228   # 0x180e
        POR              P0, 1, 0   # 0x1812
        MOVI48           R2, 1065353216   # 0x1814
        C_ADD            R1, R2   # 0x181a
        ADDI_P           R0, 0, R0, 1   # 0x181c
        LD_PRED_LOCAL    1, 228   # 0x1820
        MOV_P            R0, 0, R10, R0, R0   # 0x1824
        MOVI48           R2, 4294967169   # 0x1828
        SETP_LT_NP       P0, R0, R2, R4   # 0x182e
        MOV_P            R0, 0, R1, R0, R0   # 0x1832
        MOVI             R1, 127   # 0x1836
        SETP_LT_NP       P0, R0, R1, R4   # 0x183a
        MOVI48           R4, 2139095040   # 0x183e
        MOV_P            R0, 0, R4, R0, R0   # 0x1844
        LD_LOCAL         R5, 96   # 0x1848
        SETP_EQ_NP       P0, R0, R5, R4   # 0x184c
        MOV_P            R0, 0, R10, R0, R0   # 0x1850
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1854
        MOV_P            R0, 1, R10, R0, R0   # 0x1858
        LD_LOCAL         R1, 40   # 0x185c
        LD_LOCAL         R2, 48   # 0x1860
        C_XOR            R1, R2   # 0x1864
        MOVI48           R2, 2147483648   # 0x1866
        C_AND            R1, R2   # 0x186c
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x186e
        MOV_P            R0, 1, R4, R0, R0   # 0x1872
        SETP_EQ_NP       P1, R0, R3, R4   # 0x1876
        MOV_P            R0, 1, R4, R0, R0   # 0x187a
        C_OR             R0, R1   # 0x187e
        SEL              R1, 0, R12, R0, R0   # 0x1880
        MOV_P            R0, 1, R1, R0, R0   # 0x1884
        OR               R1, R3, R5, R0   # 0x1888
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x188c
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x1890
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1894
        MOV_P            R0, 2, R12, R0, R0   # 0x1898
        MOV_P            R0, 1, R12, R0, R0   # 0x189c
        MOV_P            R0, 0, R12, R0, R0   # 0x18a0
        MOVI             R2, 2   # 0x18a4
        BRA              L1abe   # 0x18a8
L18ac:  LD_LOCAL         R1, 96   # 0x18ac
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x18b0
        ST_PRED_LOCAL    1, 228   # 0x18b4
        LD_LOCAL         R0, 140   # 0x18b8
        SEL              R4, 0, R0, R1, R0   # 0x18bc
        MOVI48           R0, 8388607   # 0x18c0
        C_AND            R0, R4   # 0x18c6
        MOVI48           R9, 8388607   # 0x18c8
        MOVI48           R8, 1065353216   # 0x18ce
        OR               R1, R0, R8, R0   # 0x18d4
        RCP_F32          R2, R1, R0, R0   # 0x18d8
        FNEG_F0          R0, R1, R0, R0   # 0x18dc
        FFMA_F0          R3, R0, R2, R8   # 0x18e0
        FFMA_ACC_F0      R2, R2, R3   # 0x18e4
        LD_LOCAL         R3, 28   # 0x18e6
        FSUB             R3, R8, R3, R0   # 0x18ea
        ST_LOCAL         R3, 48   # 0x18ee
        FABS_F0          R5, R3, R0, R0   # 0x18f2
        C_FMUL           R5, R13   # 0x18f6
        FFMA_F0          R6, R0, R2, R8   # 0x18f8
        FFMA_F0          R7, R2, R6, R2   # 0x18fc
        AND              R2, R3, R12, R0   # 0x1900
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1904
        SEL              R6, 1, R5, R2, R0   # 0x1908
        AND              R5, R6, R9, R0   # 0x190c
        C_OR             R5, R8   # 0x1910
        FMUL             R8, R5, R7, R0   # 0x1912
        FFMA_F0          R9, R0, R8, R5   # 0x1916
        FFMA_F0          R7, R9, R7, R8   # 0x191a
        ADDI             R8, R7, -1   # 0x191e
        FSUB             R9, R7, R8, R0   # 0x1922
        MOVI48           R3, 1056964608   # 0x1926
        C_FMUL           R9, R3   # 0x192c
        FFMA_F0          R10, R0, R7, R5   # 0x192e
        FFMA_F0          R1, R1, R9, R10   # 0x1932
        ANDI             R9, R7, 1   # 0x1936
        SETP_NE_NPI      P2, R0, R9, 0   # 0x193a
        SEL              R9, 2, R8, R7, R0   # 0x193e
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1942
        SEL              R9, 0, R9, R7, R0   # 0x1946
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x194a
        MOV_P            R9, 0, R8, R0, R0   # 0x194e
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1952
        SEL              R1, 0, R9, R7, R0   # 0x1956
        ADDI             R8, R7, 1   # 0x195a
        FSUB             R7, R8, R7, R0   # 0x195e
        C_FMUL           R7, R3   # 0x1962
        SEL              R9, 2, R8, R1, R0   # 0x1964
        FFMA_F0          R7, R0, R7, R10   # 0x1968
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x196c
        SEL              R9, 0, R9, R1, R0   # 0x1970
        MOVI             R11, 0   # 0x1974
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1978
        MOV_P            R9, 0, R8, R0, R0   # 0x197c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1980
        MOVI48           R11, 8388608   # 0x1984
        MOVI             R10, 0   # 0x198a
        MOV_P            R1, 0, R9, R0, R0   # 0x198e
        SHRI             R4, R4, 23   # 0x1992
        MOVI             R3, 24   # 0x1996
        LD_PRED_LOCAL    1, 228   # 0x199a
        SEL              R7, 0, R3, R10, R0   # 0x199e
        SUB              R4, R7, R4, R0   # 0x19a2
        SHRI             R6, R6, 23   # 0x19a6
        SEL              R7, 1, R3, R10, R0   # 0x19aa
        C_SUB            R6, R7   # 0x19ae
        C_ADD            R4, R6   # 0x19b0
        SHRI             R6, R1, 23   # 0x19b2
        C_ADD            R4, R6   # 0x19b6
        MOVI             R8, 1   # 0x19b8
        SUB              R6, R8, R4, R0   # 0x19bc
        SETP_LT_NP       P0, R0, R3, R6   # 0x19c0
        ST_PRED_LOCAL    1, 228   # 0x19c4
        MOV_P            R6, 0, R3, R0, R0   # 0x19c8
        FFMA_ACC_F0      R5, R0, R1   # 0x19cc
        MOVI48           R0, 8388607   # 0x19ce
        C_AND            R1, R0   # 0x19d4
        ADDI             R0, R6, -1   # 0x19d6
        SHL              R0, R8, R0, R0   # 0x19da
        SHL              R7, R8, R6, R0   # 0x19de
        ADDI             R7, R7, -1   # 0x19e2
        OR               R8, R1, R11, R0   # 0x19e6
        C_AND            R7, R8   # 0x19ea
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x19ec
        ST_PRED_LOCAL    1, 232   # 0x19f0
        SETP_EQ_NP       P0, R0, R7, R0   # 0x19f4
        ST_PRED_LOCAL    1, 236   # 0x19f8
        SHR              R0, R8, R6, R0   # 0x19fc
        ANDI             R6, R0, 1   # 0x1a00
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1a04
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1a08
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1a0c
        PAND             P0, 2, 0   # 0x1a10
        POR              P0, 1, 0   # 0x1a12
        LD_PRED_LOCAL    2, 232   # 0x1a14
        PAND             P0, 1, 0   # 0x1a18
        ADDI             R4, R4, -127   # 0x1a1a
        SHLI             R5, R4, 23   # 0x1a1e
        C_OR             R1, R5   # 0x1a22
        LD_PRED_LOCAL    2, 228   # 0x1a24
        POR              P0, 1, 0   # 0x1a28
        MOVI48           R3, 1065353216   # 0x1a2a
        C_ADD            R1, R3   # 0x1a30
        ADDI_P           R0, 0, R0, 1   # 0x1a32
        LD_PRED_LOCAL    1, 228   # 0x1a36
        MOV_P            R0, 0, R10, R0, R0   # 0x1a3a
        MOVI48           R3, 4294967169   # 0x1a3e
        SETP_LT_NP       P0, R0, R3, R4   # 0x1a44
        MOV_P            R0, 0, R1, R0, R0   # 0x1a48
        MOVI             R1, 127   # 0x1a4c
        SETP_LT_NP       P0, R0, R1, R4   # 0x1a50
        MOVI48           R4, 2139095040   # 0x1a54
        MOV_P            R0, 0, R4, R0, R0   # 0x1a5a
        LD_LOCAL         R5, 96   # 0x1a5e
        SETP_EQ_NP       P0, R0, R5, R4   # 0x1a62
        MOV_P            R0, 0, R10, R0, R0   # 0x1a66
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1a6a
        MOV_P            R0, 1, R10, R0, R0   # 0x1a6e
        LD_LOCAL         R1, 40   # 0x1a72
        LD_LOCAL         R3, 48   # 0x1a76
        C_XOR            R1, R3   # 0x1a7a
        MOVI48           R3, 2147483648   # 0x1a7c
        C_AND            R1, R3   # 0x1a82
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x1a84
        MOV_P            R0, 1, R4, R0, R0   # 0x1a88
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1a8c
        MOV_P            R0, 1, R4, R0, R0   # 0x1a90
        C_OR             R0, R1   # 0x1a94
        SEL              R1, 0, R12, R0, R0   # 0x1a96
        MOV_P            R0, 1, R1, R0, R0   # 0x1a9a
        OR               R1, R2, R5, R0   # 0x1a9e
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x1aa2
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x1aa6
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1aaa
        MOV_P            R0, 2, R12, R0, R0   # 0x1aae
        MOV_P            R0, 1, R12, R0, R0   # 0x1ab2
        MOV_P            R0, 0, R12, R0, R0   # 0x1ab6
        MOVI             R2, 3   # 0x1aba
L1abe:  LD_LOCAL         R1, 12   # 0x1abe
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1ac2
        BRA_PRED         4, L1ad2   # 0x1ac6
        ST_LOCAL         R0, 12   # 0x1aca
        ST_LOCAL         R2, 44   # 0x1ace
L1ad2:  LD_LOCAL         R0, 20   # 0x1ad2
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1ad6
        BRA_PRED         4, L1cfa   # 0x1ada
        MOVI48           R0, 3212836864   # 0x1ade
        LD_LOCAL         R1, 24   # 0x1ae4
        FSUB             R2, R0, R1, R0   # 0x1ae8
        ST_LOCAL         R2, 48   # 0x1aec
        LD_LOCAL         R1, 92   # 0x1af0
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1af4
        ST_PRED_LOCAL    1, 228   # 0x1af8
        LD_LOCAL         R0, 136   # 0x1afc
        SEL              R4, 0, R0, R1, R0   # 0x1b00
        MOVI48           R0, 8388607   # 0x1b04
        C_AND            R0, R4   # 0x1b0a
        MOVI48           R9, 8388607   # 0x1b0c
        MOVI48           R8, 1065353216   # 0x1b12
        OR               R1, R0, R8, R0   # 0x1b18
        RCP_F32          R3, R1, R0, R0   # 0x1b1c
        FNEG_F0          R0, R1, R0, R0   # 0x1b20
        FFMA_F0          R5, R0, R3, R8   # 0x1b24
        FFMA_ACC_F0      R3, R3, R5   # 0x1b28
        FABS_F0          R5, R2, R0, R0   # 0x1b2a
        C_FMUL           R5, R13   # 0x1b2e
        FFMA_F0          R6, R0, R3, R8   # 0x1b30
        FFMA_F0          R7, R3, R6, R3   # 0x1b34
        AND              R3, R2, R12, R0   # 0x1b38
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1b3c
        SEL              R6, 1, R5, R3, R0   # 0x1b40
        AND              R5, R6, R9, R0   # 0x1b44
        C_OR             R5, R8   # 0x1b48
        FMUL             R8, R5, R7, R0   # 0x1b4a
        FFMA_F0          R9, R0, R8, R5   # 0x1b4e
        FFMA_F0          R7, R9, R7, R8   # 0x1b52
        ADDI             R8, R7, -1   # 0x1b56
        FSUB             R9, R7, R8, R0   # 0x1b5a
        MOVI48           R2, 1056964608   # 0x1b5e
        C_FMUL           R9, R2   # 0x1b64
        FFMA_F0          R10, R0, R7, R5   # 0x1b66
        FFMA_F0          R1, R1, R9, R10   # 0x1b6a
        ANDI             R9, R7, 1   # 0x1b6e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1b72
        SEL              R9, 2, R8, R7, R0   # 0x1b76
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1b7a
        SEL              R9, 0, R9, R7, R0   # 0x1b7e
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1b82
        MOV_P            R9, 0, R8, R0, R0   # 0x1b86
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1b8a
        SEL              R1, 0, R9, R7, R0   # 0x1b8e
        ADDI             R8, R7, 1   # 0x1b92
        FSUB             R7, R8, R7, R0   # 0x1b96
        C_FMUL           R7, R2   # 0x1b9a
        SEL              R9, 2, R8, R1, R0   # 0x1b9c
        FFMA_F0          R7, R0, R7, R10   # 0x1ba0
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1ba4
        SEL              R9, 0, R9, R1, R0   # 0x1ba8
        MOVI             R11, 0   # 0x1bac
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1bb0
        MOV_P            R9, 0, R8, R0, R0   # 0x1bb4
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1bb8
        MOVI48           R11, 8388608   # 0x1bbc
        MOVI             R10, 0   # 0x1bc2
        MOV_P            R1, 0, R9, R0, R0   # 0x1bc6
        SHRI             R4, R4, 23   # 0x1bca
        MOVI             R2, 24   # 0x1bce
        LD_PRED_LOCAL    1, 228   # 0x1bd2
        SEL              R7, 0, R2, R10, R0   # 0x1bd6
        SUB              R4, R7, R4, R0   # 0x1bda
        SHRI             R6, R6, 23   # 0x1bde
        SEL              R7, 1, R2, R10, R0   # 0x1be2
        C_SUB            R6, R7   # 0x1be6
        C_ADD            R4, R6   # 0x1be8
        SHRI             R6, R1, 23   # 0x1bea
        C_ADD            R4, R6   # 0x1bee
        MOVI             R8, 1   # 0x1bf0
        SUB              R6, R8, R4, R0   # 0x1bf4
        SETP_LT_NP       P0, R0, R2, R6   # 0x1bf8
        ST_PRED_LOCAL    1, 228   # 0x1bfc
        MOV_P            R6, 0, R2, R0, R0   # 0x1c00
        FFMA_ACC_F0      R5, R0, R1   # 0x1c04
        MOVI48           R0, 8388607   # 0x1c06
        C_AND            R1, R0   # 0x1c0c
        ADDI             R0, R6, -1   # 0x1c0e
        SHL              R0, R8, R0, R0   # 0x1c12
        SHL              R7, R8, R6, R0   # 0x1c16
        ADDI             R7, R7, -1   # 0x1c1a
        OR               R8, R1, R11, R0   # 0x1c1e
        C_AND            R7, R8   # 0x1c22
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1c24
        ST_PRED_LOCAL    1, 232   # 0x1c28
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1c2c
        ST_PRED_LOCAL    1, 236   # 0x1c30
        SHR              R0, R8, R6, R0   # 0x1c34
        ANDI             R6, R0, 1   # 0x1c38
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1c3c
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1c40
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1c44
        PAND             P0, 2, 0   # 0x1c48
        POR              P0, 1, 0   # 0x1c4a
        LD_PRED_LOCAL    2, 232   # 0x1c4c
        PAND             P0, 1, 0   # 0x1c50
        ADDI             R4, R4, -127   # 0x1c52
        SHLI             R5, R4, 23   # 0x1c56
        C_OR             R1, R5   # 0x1c5a
        LD_PRED_LOCAL    2, 228   # 0x1c5c
        POR              P0, 1, 0   # 0x1c60
        MOVI48           R2, 1065353216   # 0x1c62
        C_ADD            R1, R2   # 0x1c68
        ADDI_P           R0, 0, R0, 1   # 0x1c6a
        LD_PRED_LOCAL    1, 228   # 0x1c6e
        MOV_P            R0, 0, R10, R0, R0   # 0x1c72
        MOVI48           R2, 4294967169   # 0x1c76
        SETP_LT_NP       P0, R0, R2, R4   # 0x1c7c
        MOV_P            R0, 0, R1, R0, R0   # 0x1c80
        MOVI             R1, 127   # 0x1c84
        SETP_LT_NP       P0, R0, R1, R4   # 0x1c88
        MOVI48           R4, 2139095040   # 0x1c8c
        MOV_P            R0, 0, R4, R0, R0   # 0x1c92
        LD_LOCAL         R6, 92   # 0x1c96
        SETP_EQ_NP       P0, R0, R6, R4   # 0x1c9a
        MOV_P            R0, 0, R10, R0, R0   # 0x1c9e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1ca2
        MOV_P            R0, 1, R10, R0, R0   # 0x1ca6
        LD_LOCAL         R5, 20   # 0x1caa
        LD_LOCAL         R1, 48   # 0x1cae
        C_XOR            R1, R5   # 0x1cb2
        MOVI48           R2, 2147483648   # 0x1cb4
        C_AND            R1, R2   # 0x1cba
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1cbc
        MOV_P            R0, 1, R4, R0, R0   # 0x1cc0
        SETP_EQ_NP       P1, R0, R3, R4   # 0x1cc4
        MOV_P            R0, 1, R4, R0, R0   # 0x1cc8
        C_OR             R0, R1   # 0x1ccc
        SEL              R1, 0, R12, R0, R0   # 0x1cce
        MOV_P            R0, 1, R1, R0, R0   # 0x1cd2
        OR               R1, R3, R6, R0   # 0x1cd6
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x1cda
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x1cde
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1ce2
        MOV_P            R0, 2, R12, R0, R0   # 0x1ce6
        MOV_P            R0, 1, R12, R0, R0   # 0x1cea
        MOV_P            R0, 0, R12, R0, R0   # 0x1cee
        MOVI             R2, 4   # 0x1cf2
        BRA              L1f12   # 0x1cf6
L1cfa:  MOVI48           R0, 1082130432   # 0x1cfa
        LD_LOCAL         R1, 24   # 0x1d00
        FSUB             R2, R0, R1, R0   # 0x1d04
        ST_LOCAL         R2, 48   # 0x1d08
        LD_LOCAL         R1, 92   # 0x1d0c
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1d10
        ST_PRED_LOCAL    1, 228   # 0x1d14
        LD_LOCAL         R0, 136   # 0x1d18
        SEL              R4, 0, R0, R1, R0   # 0x1d1c
        MOVI48           R0, 8388607   # 0x1d20
        C_AND            R0, R4   # 0x1d26
        MOVI48           R9, 8388607   # 0x1d28
        MOVI48           R8, 1065353216   # 0x1d2e
        OR               R1, R0, R8, R0   # 0x1d34
        RCP_F32          R3, R1, R0, R0   # 0x1d38
        FNEG_F0          R0, R1, R0, R0   # 0x1d3c
        FFMA_F0          R5, R0, R3, R8   # 0x1d40
        FFMA_ACC_F0      R3, R3, R5   # 0x1d44
        FABS_F0          R5, R2, R0, R0   # 0x1d46
        C_FMUL           R5, R13   # 0x1d4a
        FFMA_F0          R6, R0, R3, R8   # 0x1d4c
        FFMA_F0          R7, R3, R6, R3   # 0x1d50
        AND              R3, R2, R12, R0   # 0x1d54
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1d58
        SEL              R6, 1, R5, R3, R0   # 0x1d5c
        AND              R5, R6, R9, R0   # 0x1d60
        C_OR             R5, R8   # 0x1d64
        FMUL             R8, R5, R7, R0   # 0x1d66
        FFMA_F0          R9, R0, R8, R5   # 0x1d6a
        FFMA_F0          R7, R9, R7, R8   # 0x1d6e
        ADDI             R8, R7, -1   # 0x1d72
        FSUB             R9, R7, R8, R0   # 0x1d76
        MOVI48           R2, 1056964608   # 0x1d7a
        C_FMUL           R9, R2   # 0x1d80
        FFMA_F0          R10, R0, R7, R5   # 0x1d82
        FFMA_F0          R1, R1, R9, R10   # 0x1d86
        ANDI             R9, R7, 1   # 0x1d8a
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1d8e
        SEL              R9, 2, R8, R7, R0   # 0x1d92
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1d96
        SEL              R9, 0, R9, R7, R0   # 0x1d9a
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1d9e
        MOV_P            R9, 0, R8, R0, R0   # 0x1da2
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1da6
        SEL              R1, 0, R9, R7, R0   # 0x1daa
        ADDI             R8, R7, 1   # 0x1dae
        FSUB             R7, R8, R7, R0   # 0x1db2
        C_FMUL           R7, R2   # 0x1db6
        SEL              R9, 2, R8, R1, R0   # 0x1db8
        FFMA_F0          R7, R0, R7, R10   # 0x1dbc
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1dc0
        SEL              R9, 0, R9, R1, R0   # 0x1dc4
        MOVI             R11, 0   # 0x1dc8
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1dcc
        MOV_P            R9, 0, R8, R0, R0   # 0x1dd0
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1dd4
        MOVI48           R11, 8388608   # 0x1dd8
        MOVI             R10, 0   # 0x1dde
        MOV_P            R1, 0, R9, R0, R0   # 0x1de2
        SHRI             R4, R4, 23   # 0x1de6
        MOVI             R2, 24   # 0x1dea
        LD_PRED_LOCAL    1, 228   # 0x1dee
        SEL              R7, 0, R2, R10, R0   # 0x1df2
        SUB              R4, R7, R4, R0   # 0x1df6
        SHRI             R6, R6, 23   # 0x1dfa
        SEL              R7, 1, R2, R10, R0   # 0x1dfe
        C_SUB            R6, R7   # 0x1e02
        C_ADD            R4, R6   # 0x1e04
        SHRI             R6, R1, 23   # 0x1e06
        C_ADD            R4, R6   # 0x1e0a
        MOVI             R8, 1   # 0x1e0c
        SUB              R6, R8, R4, R0   # 0x1e10
        SETP_LT_NP       P0, R0, R2, R6   # 0x1e14
        ST_PRED_LOCAL    1, 228   # 0x1e18
        MOV_P            R6, 0, R2, R0, R0   # 0x1e1c
        FFMA_ACC_F0      R5, R0, R1   # 0x1e20
        MOVI48           R0, 8388607   # 0x1e22
        C_AND            R1, R0   # 0x1e28
        ADDI             R0, R6, -1   # 0x1e2a
        SHL              R0, R8, R0, R0   # 0x1e2e
        SHL              R7, R8, R6, R0   # 0x1e32
        ADDI             R7, R7, -1   # 0x1e36
        OR               R8, R1, R11, R0   # 0x1e3a
        C_AND            R7, R8   # 0x1e3e
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1e40
        ST_PRED_LOCAL    1, 232   # 0x1e44
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1e48
        ST_PRED_LOCAL    1, 236   # 0x1e4c
        SHR              R0, R8, R6, R0   # 0x1e50
        ANDI             R6, R0, 1   # 0x1e54
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1e58
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1e5c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1e60
        PAND             P0, 2, 0   # 0x1e64
        POR              P0, 1, 0   # 0x1e66
        LD_PRED_LOCAL    2, 232   # 0x1e68
        PAND             P0, 1, 0   # 0x1e6c
        ADDI             R4, R4, -127   # 0x1e6e
        SHLI             R5, R4, 23   # 0x1e72
        C_OR             R1, R5   # 0x1e76
        LD_PRED_LOCAL    2, 228   # 0x1e78
        POR              P0, 1, 0   # 0x1e7c
        MOVI48           R2, 1065353216   # 0x1e7e
        C_ADD            R1, R2   # 0x1e84
        ADDI_P           R0, 0, R0, 1   # 0x1e86
        LD_PRED_LOCAL    1, 228   # 0x1e8a
        MOV_P            R0, 0, R10, R0, R0   # 0x1e8e
        MOVI48           R2, 4294967169   # 0x1e92
        SETP_LT_NP       P0, R0, R2, R4   # 0x1e98
        MOV_P            R0, 0, R1, R0, R0   # 0x1e9c
        MOVI             R1, 127   # 0x1ea0
        SETP_LT_NP       P0, R0, R1, R4   # 0x1ea4
        MOVI48           R4, 2139095040   # 0x1ea8
        MOV_P            R0, 0, R4, R0, R0   # 0x1eae
        LD_LOCAL         R6, 92   # 0x1eb2
        SETP_EQ_NP       P0, R0, R6, R4   # 0x1eb6
        MOV_P            R0, 0, R10, R0, R0   # 0x1eba
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1ebe
        MOV_P            R0, 1, R10, R0, R0   # 0x1ec2
        LD_LOCAL         R5, 20   # 0x1ec6
        LD_LOCAL         R1, 48   # 0x1eca
        C_XOR            R1, R5   # 0x1ece
        MOVI48           R2, 2147483648   # 0x1ed0
        C_AND            R1, R2   # 0x1ed6
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1ed8
        MOV_P            R0, 1, R4, R0, R0   # 0x1edc
        SETP_EQ_NP       P1, R0, R3, R4   # 0x1ee0
        MOV_P            R0, 1, R4, R0, R0   # 0x1ee4
        C_OR             R0, R1   # 0x1ee8
        SEL              R1, 0, R12, R0, R0   # 0x1eea
        MOV_P            R0, 1, R1, R0, R0   # 0x1eee
        OR               R1, R3, R6, R0   # 0x1ef2
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x1ef6
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x1efa
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1efe
        MOV_P            R0, 2, R12, R0, R0   # 0x1f02
        MOV_P            R0, 1, R12, R0, R0   # 0x1f06
        MOV_P            R0, 0, R12, R0, R0   # 0x1f0a
        MOVI             R2, 5   # 0x1f0e
L1f12:  LD_LOCAL         R1, 12   # 0x1f12
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1f16
        C_MOV            R1, R5   # 0x1f1a
        LD_LOCAL         R3, 44   # 0x1f1c
        BRA_PRED         4, L1f2a   # 0x1f20
        ST_LOCAL         R0, 12   # 0x1f24
        C_MOV            R3, R2   # 0x1f28
L1f2a:  MOVI             R0, 2   # 0x1f2a
        SETP_LT_NP       P0, R0, R0, R3   # 0x1f2e
        LD_LOCAL         R4, 104   # 0x1f32
        LD_LOCAL         R5, 108   # 0x1f36
        LD_LOCAL         R6, 120   # 0x1f3a
        LD_LOCAL         R11, 80   # 0x1f3e
        LD_LOCAL         R8, 88   # 0x1f42
        LD_LOCAL         R9, 112   # 0x1f46
        BRA_PRED         0, L1f74   # 0x1f4a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f4e
        LD_LOCAL         R2, 16   # 0x1f52
        BRA_PRED         0, L1fae   # 0x1f56
        SETP_EQ_NPI      P0, R0, R3, 1   # 0x1f5a
        BRA_PRED         0, L1fe8   # 0x1f5e
        C_MOV            R7, R3   # 0x1f62
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1f64
        BRA_PRED         4, L202e   # 0x1f68
        MOVI48           R4, 1065353216   # 0x1f6c
        C_BRA            L1fd0   # 0x1f72
L1f74:  SETP_EQ_NPI      P0, R0, R3, 3   # 0x1f74
        LD_LOCAL         R2, 16   # 0x1f78
        BRA_PRED         0, L1fc8   # 0x1f7c
        SETP_EQ_NPI      P0, R0, R3, 4   # 0x1f80
        BRA_PRED         0, L200c   # 0x1f84
        C_MOV            R7, R3   # 0x1f88
        SETP_EQ_NPI      P0, R0, R3, 5   # 0x1f8a
        BRA_PRED         4, L202e   # 0x1f8e
        MOVI48           R5, 3212836864   # 0x1f92
        MOVI             R11, 0   # 0x1f98
        MOVI             R8, 0   # 0x1f9c
        MOVI             R9, 0   # 0x1fa0
        MOVI             R6, 0   # 0x1fa4
        MOVI             R4, 0   # 0x1fa8
        C_BRA            L202e   # 0x1fac
L1fae:  C_MOV            R7, R3   # 0x1fae
        MOVI             R4, 0   # 0x1fb0
        MOVI48           R6, 1065353216   # 0x1fb4
        MOVI48           R8, 1048576000   # 0x1fba
        MOVI48           R11, 1061158912   # 0x1fc0
        C_BRA            L2000   # 0x1fc6
L1fc8:  C_MOV            R7, R3   # 0x1fc8
        MOVI48           R4, 3212836864   # 0x1fca
L1fd0:  MOVI             R6, 0   # 0x1fd0
        MOVI48           R11, 1061158912   # 0x1fd4
        MOVI48           R8, 1061158912   # 0x1fda
        MOVI48           R9, 1061158912   # 0x1fe0
        C_BRA            L2006   # 0x1fe6
L1fe8:  C_MOV            R7, R3   # 0x1fe8
        MOVI             R4, 0   # 0x1fea
        MOVI48           R6, 3212836864   # 0x1fee
        MOVI48           R8, 1061158912   # 0x1ff4
        MOVI48           R11, 1048576000   # 0x1ffa
L2000:  MOVI48           R9, 1048576000   # 0x2000
L2006:  MOVI             R5, 0   # 0x2006
        C_BRA            L202e   # 0x200a
L200c:  C_MOV            R7, R3   # 0x200c
        MOVI48           R5, 1065353216   # 0x200e
        MOVI             R6, 0   # 0x2014
        MOVI48           R11, 1061158912   # 0x2018
        MOVI48           R8, 1061158912   # 0x201e
        MOVI48           R9, 1061158912   # 0x2024
        MOVI             R4, 0   # 0x202a
L202e:  ST_LOCAL         R11, 80   # 0x202e
        ST_LOCAL         R8, 88   # 0x2032
        LD_LOCAL         R0, 24   # 0x2036
        LD_LOCAL         R3, 12   # 0x203a
        FFMA_F0          R8, R1, R3, R0   # 0x203e
        LD_LOCAL         R0, 28   # 0x2042
        LD_LOCAL         R1, 40   # 0x2046
        FFMA_F0          R11, R1, R3, R0   # 0x204a
        LD_LOCAL         R0, 32   # 0x204e
        FFMA_F0          R3, R2, R3, R0   # 0x2052
        MOVI48           R0, 4294967295   # 0x2056
        SETP_LT_NP       P0, R0, R0, R7   # 0x205c
        ST_LOCAL         R3, 44   # 0x2060
        ST_LOCAL         R11, 48   # 0x2064
        ST_LOCAL         R8, 52   # 0x2068
        BRA_PRED         4, L2084   # 0x206c
        MOVI             R0, 0   # 0x2070
        ST_LOCAL         R0, 36   # 0x2074
        MOVI             R3, 0   # 0x2078
        MOVI             R11, 0   # 0x207c
        BRA              L234c   # 0x2080
L2084:  MOVI             R0, 2   # 0x2084
        LD_GLOBAL        R1, R0, 28   # 0x2088
        LD_LOCAL         R0, 36   # 0x208c
        ST_LOCAL         R0, 36   # 0x2090
        MULI             R4, R0, 40   # 0x2094
        ST_LOCAL         R4, 56   # 0x2098
        LD_GLOBAL_IDX    R0, R1, R4, 0, 8   # 0x209c
        FSUB             R5, R8, R0, R0   # 0x20a0
        ST_LOCAL         R5, 108   # 0x20a4
        LD_GLOBAL_IDX    R0, R1, R4, 0, 4   # 0x20a8
        FSUB             R2, R11, R0, R0   # 0x20ac
        ST_LOCAL         R2, 104   # 0x20b0
        LD_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x20b4
        FSUB             R0, R3, R0, R0   # 0x20b8
        ST_LOCAL         R0, 12   # 0x20bc
        FMUL             R0, R0, R0, R0   # 0x20c0
        FFMA_ACC_F0      R0, R2, R2   # 0x20c4
        FFMA_ACC_F0      R0, R5, R5   # 0x20c6
        FMUL             R4, R0, R13, R0   # 0x20c8
        MOVI48           R11, 8388608   # 0x20cc
        SETP_LT_U_NP     P0, R0, R0, R11   # 0x20d2
        SEL              R4, 0, R4, R0, R0   # 0x20d6
        MOVI             R2, 24   # 0x20da
        SEL              R5, 0, R2, R10, R0   # 0x20de
        SHRI             R6, R4, 23   # 0x20e2
        SUB              R5, R6, R5, R0   # 0x20e6
        MOVI48           R2, 8388607   # 0x20ea
        C_AND            R4, R2   # 0x20f0
        MOVI48           R10, 8388607   # 0x20f2
        ADDI             R5, R5, -127   # 0x20f8
        ANDI             R6, R5, 1   # 0x20fc
        SHLI             R6, R6, 23   # 0x2100
        C_OR             R4, R6   # 0x2104
        MOVI48           R2, 1065353216   # 0x2106
        C_ADD            R4, R2   # 0x210c
        RSQRT_F32        R6, R4, R0, R0   # 0x210e
        FMUL             R7, R4, R6, R0   # 0x2112
        MOVI48           R3, 1056964608   # 0x2116
        C_FMUL           R6, R3   # 0x211c
        FNEG_F0          R8, R7, R0, R0   # 0x211e
        FFMA_F0          R8, R8, R6, R3   # 0x2122
        FFMA_ACC_F0      R7, R7, R8   # 0x2126
        FNEG_F0          R9, R7, R0, R0   # 0x2128
        FFMA_ACC_F0      R4, R9, R7   # 0x212c
        FFMA_ACC_F0      R6, R6, R8   # 0x212e
        FFMA_F0          R4, R4, R6, R7   # 0x2130
        ANDI             R5, R5, 1022   # 0x2134
        SHLI             R5, R5, 22   # 0x2138
        C_ADD            R4, R5   # 0x213c
        MOVI48           R3, 2139095040   # 0x213e
        SETP_EQ_NP       P0, R0, R0, R3   # 0x2144
        MOV_P            R4, 0, R0, R0, R0   # 0x2148
        AND              R5, R0, R12, R0   # 0x214c
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x2150
        MOV_P            R4, 0, R0, R0, R0   # 0x2154
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2158
        SEL              R0, 0, R12, R4, R0   # 0x215c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x2160
        MOV_P            R4, 0, R0, R0, R0   # 0x2164
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x2168
        MOV_P            R4, 0, R12, R0, R0   # 0x216c
        AND              R5, R4, R12, R0   # 0x2170
        FMUL             R0, R5, R13, R0   # 0x2174
        SETP_LT_U_NP     P0, R0, R5, R11   # 0x2178
        SEL              R6, 0, R0, R5, R0   # 0x217c
        AND              R0, R6, R10, R0   # 0x2180
        OR               R7, R0, R2, R0   # 0x2184
        RCP_F32          R8, R7, R0, R0   # 0x2188
        FNEG_F0          R0, R7, R0, R0   # 0x218c
        FFMA_F0          R9, R0, R8, R2   # 0x2190
        FFMA_ACC_F0      R8, R8, R9   # 0x2194
        FFMA_F0          R9, R0, R8, R2   # 0x2196
        FFMA_ACC_F0      R8, R8, R9   # 0x219a
        FFMA_F0          R9, R0, R8, R2   # 0x219c
        FFMA_ACC_F0      R8, R9, R8   # 0x21a0
        ADDI             R9, R8, -1   # 0x21a2
        MOVI             R13, 0   # 0x21a6
        FSUB             R10, R8, R9, R0   # 0x21aa
        MOVI48           R3, 1056964608   # 0x21ae
        C_FMUL           R10, R3   # 0x21b4
        FFMA_F0          R11, R0, R8, R2   # 0x21b6
        FFMA_F0          R7, R7, R10, R11   # 0x21ba
        ANDI             R10, R8, 1   # 0x21be
        SETP_NE_NPI      P1, R0, R10, 0   # 0x21c2
        SEL              R10, 1, R9, R8, R0   # 0x21c6
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x21ca
        SEL              R10, 2, R10, R8, R0   # 0x21ce
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x21d2
        MOV_P            R10, 2, R9, R0, R0   # 0x21d6
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x21da
        SEL              R7, 2, R10, R8, R0   # 0x21de
        ADDI             R9, R8, 1   # 0x21e2
        FSUB             R8, R9, R8, R0   # 0x21e6
        C_FMUL           R8, R3   # 0x21ea
        SEL              R10, 1, R9, R7, R0   # 0x21ec
        FFMA_F0          R8, R0, R8, R11   # 0x21f0
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x21f4
        SEL              R10, 1, R10, R7, R0   # 0x21f8
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x21fc
        MOV_P            R10, 1, R9, R0, R0   # 0x2200
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x2204
        MOV_P            R7, 1, R10, R0, R0   # 0x2208
        SHRI             R6, R6, 23   # 0x220c
        MOVI             R3, 24   # 0x2210
        SEL              R8, 0, R3, R13, R0   # 0x2214
        MOVI48           R13, 1266679808   # 0x2218
        SUB              R6, R8, R6, R0   # 0x221e
        SHRI             R8, R7, 23   # 0x2222
        C_ADD            R6, R8   # 0x2226
        MOVI48           R8, 4294967170   # 0x2228
        C_SUB            R8, R6   # 0x222e
        SETP_LT_NP       P0, R0, R3, R8   # 0x2230
        ST_PRED_LOCAL    1, 228   # 0x2234
        MOV_P            R8, 0, R3, R0, R0   # 0x2238
        FFMA_F0          R9, R0, R7, R2   # 0x223c
        MOVI48           R0, 8388607   # 0x2240
        C_AND            R7, R0   # 0x2246
        ADDI             R0, R8, -1   # 0x2248
        MOVI             R11, 1   # 0x224c
        SHL              R10, R11, R0, R0   # 0x2250
        C_SHL            R11, R8   # 0x2254
        MOVI48           R0, 8388608   # 0x2256
        OR               R12, R7, R0, R0   # 0x225c
        SHR              R0, R12, R8, R0   # 0x2260
        ADDI             R8, R11, -1   # 0x2264
        C_AND            R8, R12   # 0x2268
        MOVI48           R12, 2147483647   # 0x226a
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x2270
        ST_PRED_LOCAL    1, 232   # 0x2274
        LD_LOCAL         R3, 20   # 0x2278
        SETP_EQ_NP       P0, R0, R8, R10   # 0x227c
        ST_PRED_LOCAL    1, 236   # 0x2280
        MOVI             R3, 0   # 0x2284
        SHLI             R8, R6, 23   # 0x2288
        C_OR             R7, R8   # 0x228c
        ANDI             R8, R0, 1   # 0x228e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x2292
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x2296
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x229a
        PAND             P0, 2, 0   # 0x229e
        POR              P0, 1, 0   # 0x22a0
        LD_PRED_LOCAL    2, 232   # 0x22a2
        PAND             P0, 1, 0   # 0x22a6
        C_ADD            R7, R2   # 0x22a8
        LD_PRED_LOCAL    2, 228   # 0x22aa
        POR              P0, 1, 0   # 0x22ae
        ADDI_P           R0, 0, R0, 1   # 0x22b0
        LD_PRED_LOCAL    1, 228   # 0x22b4
        MOV_P            R0, 0, R3, R0, R0   # 0x22b8
        MOVI48           R2, 4294967169   # 0x22bc
        SETP_LT_NP       P0, R0, R2, R6   # 0x22c2
        MOV_P            R0, 0, R7, R0, R0   # 0x22c6
        MOVI             R2, 127   # 0x22ca
        SETP_LT_NP       P0, R0, R2, R6   # 0x22ce
        MOVI48           R2, 2139095040   # 0x22d2
        MOV_P            R0, 0, R2, R0, R0   # 0x22d8
        SETP_EQ_NP       P0, R0, R5, R2   # 0x22dc
        MOV_P            R0, 0, R3, R0, R0   # 0x22e0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x22e4
        MOV_P            R0, 0, R2, R0, R0   # 0x22e8
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x22ec
        LD_LOCAL         R5, 108   # 0x22f0
        MOVI48           R2, 2147483648   # 0x22f4
        C_AND            R4, R2   # 0x22fa
        LD_LOCAL         R2, 16   # 0x22fc
        OR               R6, R0, R4, R0   # 0x2300
        MOV_P            R6, 0, R12, R0, R0   # 0x2304
        LD_LOCAL         R0, 36   # 0x2308
        C_SHLI           R0, 2   # 0x230c
        ADDI             R4, R0, 2560   # 0x230e
        LD_LOCAL         R8, 56   # 0x2312
        LD_GLOBAL_IDX    R11, R1, R8, 0, 36   # 0x2316
        LD_GLOBAL_IDX    R10, R1, R8, 0, 32   # 0x231a
        LD_GLOBAL_IDX    R0, R1, R8, 0, 28   # 0x231e
        LD_GLOBAL_IDX    R9, R1, R8, 0, 24   # 0x2322
        LD_GLOBAL_IDX    R7, R1, R8, 0, 20   # 0x2326
        ST_LOCAL         R7, 88   # 0x232a
        LD_GLOBAL_IDX    R7, R1, R8, 0, 16   # 0x232e
        ST_LOCAL         R7, 80   # 0x2332
        LD_GLOBAL_IDX    R1, R1, R4, 0, 0   # 0x2336
        ST_LOCAL         R1, 36   # 0x233a
        LD_LOCAL         R4, 104   # 0x233e
        C_FMUL           R5, R6   # 0x2342
        C_FMUL           R4, R6   # 0x2344
        LD_LOCAL         R1, 12   # 0x2346
        C_FMUL           R6, R1   # 0x234a
L234c:  LD_LOCAL         R1, 152   # 0x234c
        C_FMUL           R10, R1   # 0x2350
        ST_LOCAL         R10, 12   # 0x2352
        LD_LOCAL         R1, 156   # 0x2356
        FMUL             R10, R1, R0, R0   # 0x235a
        LD_LOCAL         R1, 148   # 0x235e
        C_FMUL           R11, R1   # 0x2362
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x2364
        MOVI             R7, 2   # 0x2368
        ST_LOCAL         R4, 104   # 0x236c
        ST_LOCAL         R5, 108   # 0x2370
        ST_LOCAL         R6, 120   # 0x2374
        C_MOV            R1, R11   # 0x2378
        ST_LOCAL         R14, 84   # 0x237a
        BRA_PRED         0, L2622   # 0x237e
        ST_LOCAL         R1, 56   # 0x2382
        FMUL             R0, R2, R6, R0   # 0x2386
        LD_LOCAL         R1, 40   # 0x238a
        FFMA_ACC_F0      R0, R4, R1   # 0x238e
        LD_LOCAL         R1, 20   # 0x2390
        FFMA_F0          R2, R5, R1, R0   # 0x2394
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x2398
        FNEG_F0          R3, R5, R0, R0   # 0x239c
        MOV_P            R3, 0, R5, R0, R0   # 0x23a0
        FNEG_F0          R1, R4, R0, R0   # 0x23a4
        MOV_P            R1, 0, R4, R0, R0   # 0x23a8
        FNEG_F0          R8, R6, R0, R0   # 0x23ac
        MOV_P            R8, 0, R6, R0, R0   # 0x23b0
        LD_LOCAL         R0, 116   # 0x23b4
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x23b8
        ST_LOCAL         R1, 60   # 0x23bc
        ST_LOCAL         R3, 64   # 0x23c0
        BRA_PRED         0, L2640   # 0x23c4
        LD_LOCAL         R3, 88   # 0x23c8
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x23cc
        SEL              R4, 0, R3, R9, R0   # 0x23d0
        LD_LOCAL         R11, 80   # 0x23d4
        SETP_LT_F_NP     P0, R0, R9, R11   # 0x23d8
        SEL              R0, 0, R11, R4, R0   # 0x23dc
        SETP_LT_F_NP     P0, R0, R3, R11   # 0x23e0
        MOV_P            R4, 0, R0, R0, R0   # 0x23e4
        LD_LOCAL         R1, 160   # 0x23e8
        SHLI             R0, R1, 13   # 0x23ec
        C_XOR            R0, R1   # 0x23f0
        SHRI             R5, R0, 17   # 0x23f2
        C_XOR            R0, R5   # 0x23f6
        SHLI             R5, R0, 5   # 0x23f8
        C_XOR            R0, R5   # 0x23fc
        ST_LOCAL         R0, 160   # 0x23fe
        SHRI             R0, R0, 8   # 0x2402
        CVT_F32_U32      R5, R0, R0, R0   # 0x2406
        MOVI48           R0, 864026624   # 0x240a
        C_FMUL           R5, R0   # 0x2410
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x2412
        BRA_PRED         0, L2606   # 0x2416
        FABS_F0          R0, R4, R0, R0   # 0x241a
        C_FMUL           R0, R13   # 0x241e
        AND              R6, R4, R12, R0   # 0x2420
        ST_LOCAL         R11, 80   # 0x2424
        MOVI48           R1, 8388608   # 0x2428
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x242e
        SEL              R7, 0, R0, R6, R0   # 0x2432
        MOVI48           R0, 8388607   # 0x2436
        C_AND            R0, R7   # 0x243c
        MOVI48           R1, 1065353216   # 0x243e
        ST_LOCAL         R3, 88   # 0x2444
        ST_LOCAL         R8, 72   # 0x2448
        OR               R8, R0, R1, R0   # 0x244c
        ST_LOCAL         R9, 112   # 0x2450
        RCP_F32          R9, R8, R0, R0   # 0x2454
        FNEG_F0          R0, R8, R0, R0   # 0x2458
        ST_LOCAL         R10, 68   # 0x245c
        FFMA_F0          R10, R0, R9, R1   # 0x2460
        FFMA_ACC_F0      R9, R9, R10   # 0x2464
        FFMA_F0          R10, R0, R9, R1   # 0x2466
        FFMA_ACC_F0      R9, R9, R10   # 0x246a
        FFMA_F0          R10, R0, R9, R1   # 0x246c
        FFMA_ACC_F0      R9, R10, R9   # 0x2470
        ADDI             R10, R9, -1   # 0x2472
        FSUB             R11, R9, R10, R0   # 0x2476
        MOVI48           R3, 1056964608   # 0x247a
        C_FMUL           R11, R3   # 0x2480
        FFMA_F0          R12, R0, R9, R1   # 0x2482
        FFMA_F0          R8, R8, R11, R12   # 0x2486
        ANDI             R11, R9, 1   # 0x248a
        SETP_NE_NPI      P1, R0, R11, 0   # 0x248e
        SEL              R11, 1, R10, R9, R0   # 0x2492
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x2496
        SEL              R11, 2, R11, R9, R0   # 0x249a
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x249e
        MOV_P            R11, 2, R10, R0, R0   # 0x24a2
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x24a6
        SEL              R8, 2, R11, R9, R0   # 0x24aa
        ADDI             R10, R9, 1   # 0x24ae
        FSUB             R9, R10, R9, R0   # 0x24b2
        C_FMUL           R9, R3   # 0x24b6
        SEL              R11, 1, R10, R8, R0   # 0x24b8
        FFMA_F0          R9, R0, R9, R12   # 0x24bc
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x24c0
        SEL              R11, 1, R11, R8, R0   # 0x24c4
        MOVI             R13, 0   # 0x24c8
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x24cc
        MOV_P            R11, 1, R10, R0, R0   # 0x24d0
        MOVI             R9, 0   # 0x24d4
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x24d8
        MOV_P            R8, 1, R11, R0, R0   # 0x24dc
        SHRI             R7, R7, 23   # 0x24e0
        MOVI             R3, 0   # 0x24e4
        MOVI             R11, 24   # 0x24e8
        SEL              R9, 0, R11, R3, R0   # 0x24ec
        SUB              R7, R9, R7, R0   # 0x24f0
        SHRI             R9, R8, 23   # 0x24f4
        C_ADD            R7, R9   # 0x24f8
        MOVI48           R9, 4294967170   # 0x24fa
        C_SUB            R9, R7   # 0x2500
        SETP_LT_NP       P0, R0, R11, R9   # 0x2502
        ST_PRED_LOCAL    1, 228   # 0x2506
        MOV_P            R9, 0, R11, R0, R0   # 0x250a
        FFMA_F0          R10, R0, R8, R1   # 0x250e
        MOVI48           R0, 8388607   # 0x2512
        C_AND            R8, R0   # 0x2518
        ADDI             R0, R9, -1   # 0x251a
        MOVI             R12, 1   # 0x251e
        SHL              R11, R12, R0, R0   # 0x2522
        C_SHL            R12, R9   # 0x2526
        MOVI48           R0, 8388608   # 0x2528
        OR               R13, R8, R0, R0   # 0x252e
        SHR              R0, R13, R9, R0   # 0x2532
        ADDI             R9, R12, -1   # 0x2536
        C_AND            R9, R13   # 0x253a
        MOVI48           R13, 1266679808   # 0x253c
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x2542
        ST_PRED_LOCAL    1, 232   # 0x2546
        MOVI48           R12, 2147483647   # 0x254a
        SETP_EQ_NP       P0, R0, R9, R11   # 0x2550
        ST_PRED_LOCAL    1, 236   # 0x2554
        LD_LOCAL         R3, 20   # 0x2558
        SHLI             R9, R7, 23   # 0x255c
        C_OR             R8, R9   # 0x2560
        ANDI             R9, R0, 1   # 0x2562
        SETP_NE_NPI      P0, R0, R9, 0   # 0x2566
        MOVI             R9, 0   # 0x256a
        SETP_LT_F_NP     P1, R0, R9, R10   # 0x256e
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x2572
        LD_LOCAL         R10, 68   # 0x2576
        PAND             P0, 2, 0   # 0x257a
        POR              P0, 1, 0   # 0x257c
        LD_PRED_LOCAL    2, 232   # 0x257e
        PAND             P0, 1, 0   # 0x2582
        C_ADD            R8, R1   # 0x2584
        LD_PRED_LOCAL    2, 228   # 0x2586
        POR              P0, 1, 0   # 0x258a
        ADDI_P           R0, 0, R0, 1   # 0x258c
        MOVI             R11, 0   # 0x2590
        LD_PRED_LOCAL    1, 228   # 0x2594
        MOV_P            R0, 0, R11, R0, R0   # 0x2598
        MOVI48           R1, 4294967169   # 0x259c
        SETP_LT_NP       P0, R0, R1, R7   # 0x25a2
        LD_LOCAL         R9, 112   # 0x25a6
        MOV_P            R0, 0, R8, R0, R0   # 0x25aa
        LD_LOCAL         R8, 72   # 0x25ae
        LD_LOCAL         R3, 88   # 0x25b2
        MOVI             R1, 127   # 0x25b6
        SETP_LT_NP       P0, R0, R1, R7   # 0x25ba
        MOVI48           R1, 2139095040   # 0x25be
        MOV_P            R0, 0, R1, R0, R0   # 0x25c4
        SETP_EQ_NP       P0, R0, R6, R1   # 0x25c8
        MOV_P            R0, 0, R11, R0, R0   # 0x25cc
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x25d0
        MOVI             R7, 0   # 0x25d4
        LD_LOCAL         R11, 80   # 0x25d8
        MOV_P            R0, 0, R1, R0, R0   # 0x25dc
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x25e0
        MOVI48           R1, 2147483648   # 0x25e4
        AND              R6, R4, R1, R0   # 0x25ea
        C_OR             R0, R6   # 0x25ee
        LD_LOCAL         R6, 120   # 0x25f0
        MOV_P            R0, 0, R12, R0, R0   # 0x25f4
        C_FMUL           R11, R0   # 0x25f8
        ST_LOCAL         R11, 80   # 0x25fa
        C_FMUL           R3, R0   # 0x25fe
        ST_LOCAL         R3, 88   # 0x2600
        C_FMUL           R9, R0   # 0x2604
L2606:  LD_LOCAL         R1, 56   # 0x2606
        LD_LOCAL         R3, 44   # 0x260a
        LD_LOCAL         R11, 48   # 0x260e
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x2612
        LD_LOCAL         R4, 104   # 0x2616
        LD_LOCAL         R5, 108   # 0x261a
        BRA_PRED         4, L2648   # 0x261e
L2622:  LD_LOCAL         R3, 124   # 0x2622
        LD_LOCAL         R4, 128   # 0x2626
        LD_LOCAL         R5, 132   # 0x262a
        MOVI48           R6, 8388608   # 0x262e
        LD_LOCAL         R0, 12   # 0x2634
        LD_LOCAL         R11, 20   # 0x2638
        BRA              L37d6   # 0x263c
L2640:  LD_LOCAL         R3, 44   # 0x2640
        LD_LOCAL         R11, 48   # 0x2644
L2648:  LD_LOCAL         R0, 148   # 0x2648
        C_FMUL           R0, R9   # 0x264c
        ST_LOCAL         R0, 148   # 0x264e
        LD_LOCAL         R0, 152   # 0x2652
        LD_LOCAL         R1, 88   # 0x2656
        C_FMUL           R0, R1   # 0x265a
        ST_LOCAL         R0, 152   # 0x265c
        LD_LOCAL         R0, 156   # 0x2660
        LD_LOCAL         R1, 80   # 0x2664
        C_FMUL           R0, R1   # 0x2668
        ST_LOCAL         R0, 156   # 0x266a
        LD_LOCAL         R1, 36   # 0x266e
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x2672
        BRA_PRED         0, L2d80   # 0x2676
        SETP_NE_NPI      P0, R0, R1, 0   # 0x267a
        ST_LOCAL         R9, 112   # 0x267e
        BRA_PRED         0, L2de8   # 0x2682
        C_MOV            R14, R8   # 0x2686
        ST_LOCAL         R10, 68   # 0x2688
        LD_LOCAL         R0, 88   # 0x268c
        ST_LOCAL         R0, 88   # 0x2690
        LD_LOCAL         R0, 80   # 0x2694
        ST_LOCAL         R0, 80   # 0x2698
        MOVI48           R1, 1065353216   # 0x269c
        MOVI48           R5, 864026624   # 0x26a2
        MOVI             R9, 24   # 0x26a8
        MOVI48           R6, 3212836864   # 0x26ac
        LD_LOCAL         R7, 160   # 0x26b2
        MOVI48           R8, 8388608   # 0x26b6
L26bc:  SHLI             R0, R7, 13   # 0x26bc
        C_XOR            R0, R7   # 0x26c0
        SHRI             R2, R0, 17   # 0x26c2
        C_XOR            R0, R2   # 0x26c6
        SHLI             R2, R0, 5   # 0x26c8
        C_XOR            R2, R0   # 0x26cc
        SHLI             R0, R2, 13   # 0x26ce
        C_XOR            R0, R2   # 0x26d2
        SHRI             R3, R0, 17   # 0x26d4
        C_XOR            R0, R3   # 0x26d8
        SHLI             R3, R0, 5   # 0x26da
        XOR              R7, R3, R0, R0   # 0x26de
        C_SHRI           R2, 8   # 0x26e2
        SHRI             R0, R7, 8   # 0x26e4
        CVT_F32_U32      R0, R0, R0, R0   # 0x26e8
        CVT_F32_U32      R2, R2, R0, R0   # 0x26ec
        C_FMUL           R0, R5   # 0x26f0
        C_FMUL           R2, R5   # 0x26f2
        C_FADD           R0, R0   # 0x26f4
        C_FADD           R2, R2   # 0x26f6
        C_FADD           R0, R6   # 0x26f8
        C_FADD           R2, R6   # 0x26fa
        FMUL             R3, R0, R0, R0   # 0x26fc
        FFMA_ACC_F0      R3, R2, R2   # 0x2700
        SETP_LE_F_NP     P0, R0, R1, R3   # 0x2702
        BRA_PRED         0, L26bc   # 0x2706
        ST_LOCAL         R7, 160   # 0x270a
        FSUB             R7, R1, R3, R0   # 0x270e
        FMUL             R3, R7, R13, R0   # 0x2712
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x2716
        SEL              R3, 0, R3, R7, R0   # 0x271a
        MOVI             R4, 0   # 0x271e
        SEL              R4, 0, R9, R4, R0   # 0x2722
        SHRI             R5, R3, 23   # 0x2726
        SUB              R4, R5, R4, R0   # 0x272a
        MOVI48           R5, 8388607   # 0x272e
        C_AND            R3, R5   # 0x2734
        ADDI             R6, R4, -127   # 0x2736
        ANDI             R4, R6, 1   # 0x273a
        SHLI             R4, R4, 23   # 0x273e
        C_OR             R3, R4   # 0x2742
        C_ADD            R3, R1   # 0x2744
        RSQRT_F32        R4, R3, R0, R0   # 0x2746
        FMUL             R5, R3, R4, R0   # 0x274a
        MOVI             R12, 24   # 0x274e
        MOVI48           R9, 1056964608   # 0x2752
        C_FMUL           R4, R9   # 0x2758
        FNEG_F0          R8, R5, R0, R0   # 0x275a
        FFMA_F0          R8, R8, R4, R9   # 0x275e
        FFMA_ACC_F0      R5, R5, R8   # 0x2762
        FNEG_F0          R9, R5, R0, R0   # 0x2764
        FFMA_ACC_F0      R3, R9, R5   # 0x2768
        FFMA_ACC_F0      R4, R4, R8   # 0x276a
        FFMA_F0          R9, R3, R4, R5   # 0x276c
        LD_LOCAL         R3, 120   # 0x2770
        FABS_F0          R3, R3, R0, R0   # 0x2774
        MOVI48           R4, 1036831949   # 0x2778
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x277e
        MOVI             R10, 0   # 0x2782
        SEL              R4, 0, R10, R1, R0   # 0x2786
        SEL              R5, 0, R1, R10, R0   # 0x278a
        ST_LOCAL         R14, 72   # 0x278e
        FMUL             R3, R5, R14, R0   # 0x2792
        LD_LOCAL         R11, 60   # 0x2796
        FMUL             R8, R4, R11, R0   # 0x279a
        FSUB             R3, R8, R3, R0   # 0x279e
        ST_LOCAL         R3, 20   # 0x27a2
        LD_LOCAL         R1, 64   # 0x27a6
        C_FMUL           R4, R1   # 0x27aa
        FMUL             R8, R14, R10, R0   # 0x27ac
        FSUB             R4, R8, R4, R0   # 0x27b0
        C_FMUL           R5, R1   # 0x27b4
        FMUL             R8, R11, R10, R0   # 0x27b6
        FSUB             R1, R5, R8, R0   # 0x27ba
        ST_LOCAL         R1, 16   # 0x27be
        FMUL             R8, R1, R1, R0   # 0x27c2
        FFMA_ACC_F0      R8, R4, R4   # 0x27c6
        FFMA_ACC_F0      R8, R3, R3   # 0x27c8
        FMUL             R10, R8, R13, R0   # 0x27ca
        MOVI48           R1, 8388608   # 0x27ce
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x27d4
        SEL              R10, 0, R10, R8, R0   # 0x27d8
        MOVI             R1, 0   # 0x27dc
        SEL              R11, 0, R12, R1, R0   # 0x27e0
        MOVI48           R1, 1065353216   # 0x27e4
        SHRI             R12, R10, 23   # 0x27ea
        SUB              R11, R12, R11, R0   # 0x27ee
        MOVI48           R3, 8388607   # 0x27f2
        AND              R12, R10, R3, R0   # 0x27f8
        ADDI             R10, R11, -127   # 0x27fc
        ANDI             R11, R10, 1   # 0x2800
        SHLI             R11, R11, 23   # 0x2804
        C_OR             R11, R12   # 0x2808
        C_ADD            R11, R1   # 0x280a
        RSQRT_F32        R12, R11, R0, R0   # 0x280c
        MOVI48           R14, 1266679808   # 0x2810
        FMUL             R13, R11, R12, R0   # 0x2816
        MOVI48           R1, 1056964608   # 0x281a
        C_FMUL           R12, R1   # 0x2820
        FNEG_F0          R5, R13, R0, R0   # 0x2822
        FFMA_F0          R5, R5, R12, R1   # 0x2826
        FFMA_ACC_F0      R13, R13, R5   # 0x282a
        FNEG_F0          R1, R13, R0, R0   # 0x282c
        FFMA_F0          R1, R1, R13, R11   # 0x2830
        FFMA_F0          R5, R12, R5, R12   # 0x2834
        FFMA_F0          R1, R1, R5, R13   # 0x2838
        ANDI             R5, R6, 1022   # 0x283c
        SHLI             R5, R5, 22   # 0x2840
        ADD              R6, R9, R5, R0   # 0x2844
        MOVI48           R11, 2139095040   # 0x2848
        SETP_EQ_NP       P0, R0, R7, R11   # 0x284e
        MOV_P            R6, 0, R7, R0, R0   # 0x2852
        MOVI48           R9, 2147483647   # 0x2856
        AND              R12, R7, R9, R0   # 0x285c
        ST_LOCAL         R12, 36   # 0x2860
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x2864
        MOV_P            R6, 0, R7, R0, R0   # 0x2868
        SETP_LT_NPI      P0, R0, R7, 0   # 0x286c
        SEL              R5, 0, R9, R6, R0   # 0x2870
        SETP_NE_NPI      P0, R0, R12, 0   # 0x2874
        MOV_P            R6, 0, R5, R0, R0   # 0x2878
        ST_LOCAL         R6, 40   # 0x287c
        ANDI             R5, R10, 1022   # 0x2880
        SHLI             R5, R5, 22   # 0x2884
        ADD              R7, R1, R5, R0   # 0x2888
        SETP_EQ_NP       P0, R0, R8, R11   # 0x288c
        MOV_P            R7, 0, R8, R0, R0   # 0x2890
        AND              R1, R8, R9, R0   # 0x2894
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2898
        MOV_P            R7, 0, R8, R0, R0   # 0x289c
        SETP_LT_NPI      P0, R0, R8, 0   # 0x28a0
        SEL              R5, 0, R9, R7, R0   # 0x28a4
        SETP_NE_NPI      P0, R0, R1, 0   # 0x28a8
        MOV_P            R7, 0, R5, R0, R0   # 0x28ac
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x28b0
        MOV_P            R7, 0, R9, R0, R0   # 0x28b4
        AND              R8, R7, R9, R0   # 0x28b8
        FMUL             R1, R8, R14, R0   # 0x28bc
        MOVI48           R5, 8388608   # 0x28c0
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x28c6
        SEL              R11, 0, R1, R8, R0   # 0x28ca
        AND              R1, R11, R3, R0   # 0x28ce
        MOVI48           R9, 1065353216   # 0x28d2
        C_OR             R1, R9   # 0x28d8
        RCP_F32          R5, R1, R0, R0   # 0x28da
        FNEG_F0          R10, R1, R0, R0   # 0x28de
        FFMA_F0          R12, R10, R5, R9   # 0x28e2
        FFMA_ACC_F0      R5, R5, R12   # 0x28e6
        FFMA_F0          R12, R10, R5, R9   # 0x28e8
        FFMA_ACC_F0      R5, R5, R12   # 0x28ec
        FFMA_F0          R12, R10, R5, R9   # 0x28ee
        MOVI48           R6, 1065353216   # 0x28f2
        FFMA_ACC_F0      R5, R12, R5   # 0x28f8
        ADDI             R12, R5, -1   # 0x28fa
        FSUB             R13, R5, R12, R0   # 0x28fe
        MOVI48           R3, 1056964608   # 0x2902
        C_FMUL           R13, R3   # 0x2908
        FFMA_F0          R14, R10, R5, R6   # 0x290a
        FFMA_F0          R1, R1, R13, R14   # 0x290e
        ANDI             R13, R5, 1   # 0x2912
        SETP_NE_NPI      P1, R0, R13, 0   # 0x2916
        SEL              R13, 1, R12, R5, R0   # 0x291a
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x291e
        SEL              R9, 2, R13, R5, R0   # 0x2922
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x2926
        MOV_P            R9, 2, R12, R0, R0   # 0x292a
        SETP_LT_F_NPI    P2, R0, R14, 0   # 0x292e
        SEL              R1, 2, R9, R5, R0   # 0x2932
        ADDI             R9, R5, 1   # 0x2936
        FSUB             R5, R9, R5, R0   # 0x293a
        SEL              R12, 1, R9, R1, R0   # 0x293e
        C_FMUL           R5, R3   # 0x2942
        FFMA_F0          R5, R10, R5, R14   # 0x2944
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2948
        SEL              R12, 1, R12, R1, R0   # 0x294c
        MOVI             R13, 0   # 0x2950
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x2954
        MOV_P            R12, 1, R9, R0, R0   # 0x2958
        MOVI             R5, 0   # 0x295c
        SETP_LT_F_NP     P1, R0, R5, R14   # 0x2960
        MOV_P            R1, 1, R12, R0, R0   # 0x2964
        SHRI             R5, R11, 23   # 0x2968
        MOVI             R12, 24   # 0x296c
        MOVI             R6, 0   # 0x2970
        SEL              R9, 0, R12, R6, R0   # 0x2974
        SUB              R5, R9, R5, R0   # 0x2978
        SHRI             R9, R1, 23   # 0x297c
        ADD              R11, R9, R5, R0   # 0x2980
        MOVI48           R5, 4294967170   # 0x2984
        C_SUB            R5, R11   # 0x298a
        SETP_LT_NP       P0, R0, R12, R5   # 0x298c
        ST_PRED_LOCAL    1, 228   # 0x2990
        MOV_P            R5, 0, R12, R0, R0   # 0x2994
        MOVI             R6, 1   # 0x2998
        SHL              R9, R6, R5, R0   # 0x299c
        ADDI             R9, R9, -1   # 0x29a0
        MOVI48           R14, 1065353216   # 0x29a4
        FFMA_F0          R12, R10, R1, R14   # 0x29aa
        MOVI48           R3, 8388607   # 0x29ae
        C_AND            R1, R3   # 0x29b4
        MOVI48           R10, 8388608   # 0x29b6
        C_OR             R10, R1   # 0x29bc
        C_AND            R9, R10   # 0x29be
        C_SHR            R10, R5   # 0x29c0
        ADDI             R5, R5, -1   # 0x29c2
        SHL              R5, R6, R5, R0   # 0x29c6
        SETP_LT_U_NP     P0, R0, R5, R9   # 0x29ca
        ST_PRED_LOCAL    1, 232   # 0x29ce
        MOVI48           R13, 1266679808   # 0x29d2
        SETP_EQ_NP       P2, R0, R9, R5   # 0x29d8
        SHLI             R5, R11, 23   # 0x29dc
        C_OR             R1, R5   # 0x29e0
        ANDI             R5, R10, 1   # 0x29e2
        SETP_NE_NPI      P0, R0, R5, 0   # 0x29e6
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x29ea
        PAND             P0, 1, 0   # 0x29ee
        MOVI             R5, 0   # 0x29f0
        SETP_LT_F_NP     P1, R0, R5, R12   # 0x29f4
        MOVI48           R12, 2147483647   # 0x29f8
        POR              P0, 1, 0   # 0x29fe
        PAND             P0, 2, 0   # 0x2a00
        LD_PRED_LOCAL    2, 228   # 0x2a02
        POR              P0, 1, 0   # 0x2a06
        ADDI_P           R10, 0, R10, 1   # 0x2a08
        MOVI             R9, 0   # 0x2a0c
        LD_PRED_LOCAL    1, 228   # 0x2a10
        MOV_P            R10, 0, R9, R0, R0   # 0x2a14
        C_ADD            R1, R14   # 0x2a18
        MOVI48           R5, 4294967169   # 0x2a1a
        SETP_LT_NP       P0, R0, R5, R11   # 0x2a20
        MOV_P            R10, 0, R1, R0, R0   # 0x2a24
        MOVI             R1, 127   # 0x2a28
        SETP_LT_NP       P0, R0, R1, R11   # 0x2a2c
        MOVI48           R5, 2139095040   # 0x2a30
        MOV_P            R10, 0, R5, R0, R0   # 0x2a36
        SETP_EQ_NP       P0, R0, R8, R5   # 0x2a3a
        MOV_P            R10, 0, R9, R0, R0   # 0x2a3e
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x2a42
        MOV_P            R10, 0, R5, R0, R0   # 0x2a46
        MOVI48           R1, 2147483648   # 0x2a4a
        C_AND            R1, R7   # 0x2a50
        C_OR             R1, R10   # 0x2a52
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x2a54
        MOV_P            R1, 0, R12, R0, R0   # 0x2a58
        LD_LOCAL         R14, 20   # 0x2a5c
        C_FMUL           R14, R1   # 0x2a60
        C_FMUL           R4, R1   # 0x2a62
        LD_LOCAL         R3, 16   # 0x2a64
        C_FMUL           R1, R3   # 0x2a68
        LD_LOCAL         R6, 60   # 0x2a6a
        FMUL             R5, R6, R1, R0   # 0x2a6e
        LD_LOCAL         R8, 72   # 0x2a72
        FMUL             R7, R8, R4, R0   # 0x2a76
        FSUB             R3, R7, R5, R0   # 0x2a7a
        FMUL             R7, R8, R14, R0   # 0x2a7e
        C_MOV            R10, R8   # 0x2a82
        LD_LOCAL         R5, 64   # 0x2a84
        FMUL             R8, R5, R1, R0   # 0x2a88
        FSUB             R7, R8, R7, R0   # 0x2a8c
        FMUL             R8, R5, R4, R0   # 0x2a90
        FMUL             R9, R6, R14, R0   # 0x2a94
        FSUB             R8, R9, R8, R0   # 0x2a98
        C_FMUL           R14, R2   # 0x2a9c
        C_FMUL           R4, R2   # 0x2a9e
        C_FMUL           R1, R2   # 0x2aa0
        FFMA_ACC_F0      R1, R8, R0   # 0x2aa2
        FFMA_F0          R2, R7, R0, R4   # 0x2aa4
        FFMA_F0          R0, R3, R0, R14   # 0x2aa8
        MOVI48           R3, 953267991   # 0x2aac
        LD_LOCAL         R4, 52   # 0x2ab2
        FFMA_ACC_F0      R4, R5, R3   # 0x2ab6
        ST_LOCAL         R4, 24   # 0x2ab8
        LD_LOCAL         R4, 48   # 0x2abc
        FFMA_ACC_F0      R4, R6, R3   # 0x2ac0
        ST_LOCAL         R4, 28   # 0x2ac2
        LD_LOCAL         R4, 44   # 0x2ac6
        FFMA_F0          R3, R10, R3, R4   # 0x2aca
        ST_LOCAL         R3, 32   # 0x2ace
        LD_LOCAL         R3, 36   # 0x2ad2
        MOVI48           R4, 2139095040   # 0x2ad6
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2adc
        LD_LOCAL         R3, 40   # 0x2ae0
        MOV_P            R3, 0, R12, R0, R0   # 0x2ae4
        FFMA_F0          R11, R5, R3, R0   # 0x2ae8
        FFMA_F0          R14, R6, R3, R2   # 0x2aec
        FFMA_F0          R0, R10, R3, R1   # 0x2af0
        ST_LOCAL         R0, 16   # 0x2af4
        FMUL             R0, R0, R0, R0   # 0x2af8
        FFMA_ACC_F0      R0, R14, R14   # 0x2afc
        FFMA_ACC_F0      R0, R11, R11   # 0x2afe
        FMUL             R2, R0, R13, R0   # 0x2b00
        MOVI48           R9, 8388608   # 0x2b04
        SETP_LT_U_NP     P0, R0, R0, R9   # 0x2b0a
        SEL              R2, 0, R2, R0, R0   # 0x2b0e
        MOVI             R1, 0   # 0x2b12
        MOVI             R3, 24   # 0x2b16
        SEL              R3, 0, R3, R1, R0   # 0x2b1a
        SHRI             R4, R2, 23   # 0x2b1e
        SUB              R3, R4, R3, R0   # 0x2b22
        MOVI48           R8, 8388607   # 0x2b26
        C_AND            R2, R8   # 0x2b2c
        ADDI             R3, R3, -127   # 0x2b2e
        ANDI             R4, R3, 1   # 0x2b32
        SHLI             R4, R4, 23   # 0x2b36
        C_OR             R2, R4   # 0x2b3a
        MOVI48           R1, 1065353216   # 0x2b3c
        C_ADD            R2, R1   # 0x2b42
        RSQRT_F32        R4, R2, R0, R0   # 0x2b44
        FMUL             R5, R2, R4, R0   # 0x2b48
        MOVI48           R1, 1056964608   # 0x2b4c
        C_FMUL           R4, R1   # 0x2b52
        FNEG_F0          R6, R5, R0, R0   # 0x2b54
        FFMA_F0          R6, R6, R4, R1   # 0x2b58
        MOVI48           R10, 1056964608   # 0x2b5c
        FFMA_ACC_F0      R5, R5, R6   # 0x2b62
        FNEG_F0          R7, R5, R0, R0   # 0x2b64
        FFMA_ACC_F0      R2, R7, R5   # 0x2b68
        FFMA_ACC_F0      R4, R4, R6   # 0x2b6a
        FFMA_F0          R2, R2, R4, R5   # 0x2b6c
        ANDI             R3, R3, 1022   # 0x2b70
        SHLI             R3, R3, 22   # 0x2b74
        C_ADD            R2, R3   # 0x2b78
        MOVI48           R1, 2139095040   # 0x2b7a
        SETP_EQ_NP       P0, R0, R0, R1   # 0x2b80
        MOV_P            R2, 0, R0, R0, R0   # 0x2b84
        AND              R3, R0, R12, R0   # 0x2b88
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2b8c
        MOV_P            R2, 0, R0, R0, R0   # 0x2b90
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b94
        SEL              R0, 0, R12, R2, R0   # 0x2b98
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2b9c
        MOV_P            R2, 0, R0, R0, R0   # 0x2ba0
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2ba4
        MOV_P            R2, 0, R12, R0, R0   # 0x2ba8
        AND              R3, R2, R12, R0   # 0x2bac
        FMUL             R0, R3, R13, R0   # 0x2bb0
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x2bb4
        SEL              R4, 0, R0, R3, R0   # 0x2bb8
        AND              R0, R4, R8, R0   # 0x2bbc
        MOVI48           R1, 1065353216   # 0x2bc0
        OR               R5, R0, R1, R0   # 0x2bc6
        RCP_F32          R6, R5, R0, R0   # 0x2bca
        FNEG_F0          R0, R5, R0, R0   # 0x2bce
        FFMA_F0          R7, R0, R6, R1   # 0x2bd2
        FFMA_ACC_F0      R6, R6, R7   # 0x2bd6
        FFMA_F0          R7, R0, R6, R1   # 0x2bd8
        FFMA_ACC_F0      R6, R6, R7   # 0x2bdc
        FFMA_F0          R7, R0, R6, R1   # 0x2bde
        FFMA_ACC_F0      R6, R7, R6   # 0x2be2
        ADDI             R7, R6, -1   # 0x2be4
        FSUB             R8, R6, R7, R0   # 0x2be8
        C_FMUL           R8, R10   # 0x2bec
        FFMA_F0          R9, R0, R6, R1   # 0x2bee
        FFMA_F0          R5, R5, R8, R9   # 0x2bf2
        ANDI             R8, R6, 1   # 0x2bf6
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2bfa
        SEL              R8, 1, R7, R6, R0   # 0x2bfe
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x2c02
        SEL              R8, 2, R8, R6, R0   # 0x2c06
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x2c0a
        MOV_P            R8, 2, R7, R0, R0   # 0x2c0e
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2c12
        SEL              R5, 2, R8, R6, R0   # 0x2c16
        ADDI             R7, R6, 1   # 0x2c1a
        FSUB             R6, R7, R6, R0   # 0x2c1e
        MOVI48           R8, 1056964608   # 0x2c22
        C_FMUL           R6, R8   # 0x2c28
        SEL              R8, 1, R7, R5, R0   # 0x2c2a
        FFMA_F0          R6, R0, R6, R9   # 0x2c2e
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2c32
        SEL              R8, 1, R8, R5, R0   # 0x2c36
        MOVI             R10, 0   # 0x2c3a
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x2c3e
        MOV_P            R8, 1, R7, R0, R0   # 0x2c42
        MOVI             R6, 0   # 0x2c46
        SETP_LT_F_NP     P1, R0, R6, R9   # 0x2c4a
        MOV_P            R5, 1, R8, R0, R0   # 0x2c4e
        SHRI             R4, R4, 23   # 0x2c52
        MOVI             R7, 24   # 0x2c56
        MOVI             R6, 0   # 0x2c5a
        SEL              R6, 0, R7, R6, R0   # 0x2c5e
        SUB              R4, R6, R4, R0   # 0x2c62
        SHRI             R6, R5, 23   # 0x2c66
        C_ADD            R4, R6   # 0x2c6a
        MOVI48           R6, 4294967170   # 0x2c6c
        C_SUB            R6, R4   # 0x2c72
        SETP_LT_NP       P0, R0, R7, R6   # 0x2c74
        ST_PRED_LOCAL    1, 228   # 0x2c78
        MOVI             R7, 24   # 0x2c7c
        MOV_P            R6, 0, R7, R0, R0   # 0x2c80
        FFMA_F0          R7, R0, R5, R1   # 0x2c84
        MOVI48           R0, 8388607   # 0x2c88
        C_AND            R5, R0   # 0x2c8e
        ADDI             R0, R6, -1   # 0x2c90
        MOVI             R9, 1   # 0x2c94
        SHL              R8, R9, R0, R0   # 0x2c98
        C_SHL            R9, R6   # 0x2c9c
        MOVI48           R0, 8388608   # 0x2c9e
        OR               R10, R5, R0, R0   # 0x2ca4
        SHR              R0, R10, R6, R0   # 0x2ca8
        ADDI             R6, R9, -1   # 0x2cac
        C_AND            R6, R10   # 0x2cb0
        MOVI             R10, 0   # 0x2cb2
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x2cb6
        ST_PRED_LOCAL    1, 232   # 0x2cba
        SETP_EQ_NP       P0, R0, R6, R8   # 0x2cbe
        ST_PRED_LOCAL    1, 236   # 0x2cc2
        SHLI             R6, R4, 23   # 0x2cc6
        C_OR             R5, R6   # 0x2cca
        ANDI             R6, R0, 1   # 0x2ccc
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2cd0
        SETP_LT_F_NP     P1, R0, R10, R7   # 0x2cd4
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2cd8
        MOVI             R7, 0   # 0x2cdc
        PAND             P0, 2, 0   # 0x2ce0
        POR              P0, 1, 0   # 0x2ce2
        LD_PRED_LOCAL    2, 232   # 0x2ce4
        PAND             P0, 1, 0   # 0x2ce8
        C_ADD            R5, R1   # 0x2cea
        LD_PRED_LOCAL    2, 228   # 0x2cec
        POR              P0, 1, 0   # 0x2cf0
        ADDI_P           R0, 0, R0, 1   # 0x2cf2
        LD_PRED_LOCAL    1, 228   # 0x2cf6
        MOV_P            R0, 0, R7, R0, R0   # 0x2cfa
        MOVI48           R1, 4294967169   # 0x2cfe
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d04
        MOV_P            R0, 0, R5, R0, R0   # 0x2d08
        MOVI             R1, 127   # 0x2d0c
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d10
        MOVI48           R1, 2139095040   # 0x2d14
        MOV_P            R0, 0, R1, R0, R0   # 0x2d1a
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2d1e
        MOV_P            R0, 0, R7, R0, R0   # 0x2d22
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2d26
        MOV_P            R0, 0, R1, R0, R0   # 0x2d2a
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2d2e
        MOVI48           R1, 2147483648   # 0x2d32
        C_AND            R2, R1   # 0x2d38
        C_OR             R0, R2   # 0x2d3a
        MOV_P            R0, 0, R12, R0, R0   # 0x2d3c
        C_FMUL           R11, R0   # 0x2d40
        C_FMUL           R14, R0   # 0x2d42
        ST_LOCAL         R14, 40   # 0x2d44
        MOVI48           R6, 8388608   # 0x2d48
        LD_LOCAL         R1, 16   # 0x2d4e
        C_FMUL           R0, R1   # 0x2d52
        ST_LOCAL         R0, 16   # 0x2d54
        LD_LOCAL         R3, 124   # 0x2d58
        LD_LOCAL         R4, 128   # 0x2d5c
        LD_LOCAL         R5, 132   # 0x2d60
        LD_LOCAL         R0, 80   # 0x2d64
        LD_LOCAL         R0, 88   # 0x2d68
        LD_LOCAL         R9, 112   # 0x2d6c
        LD_LOCAL         R1, 56   # 0x2d70
        LD_LOCAL         R0, 12   # 0x2d74
        LD_LOCAL         R10, 68   # 0x2d78
        BRA              L37d6   # 0x2d7c
L2d80:  MOVI48           R0, 953267991   # 0x2d80
        LD_LOCAL         R1, 52   # 0x2d86
        LD_LOCAL         R14, 64   # 0x2d8a
        FFMA_ACC_F0      R1, R14, R0   # 0x2d8e
        ST_LOCAL         R1, 24   # 0x2d90
        LD_LOCAL         R1, 60   # 0x2d94
        FFMA_F0          R1, R1, R0, R11   # 0x2d98
        ST_LOCAL         R1, 28   # 0x2d9c
        LD_LOCAL         R1, 56   # 0x2da0
        FFMA_F0          R0, R8, R0, R3   # 0x2da4
        ST_LOCAL         R0, 32   # 0x2da8
        MOVI48           R0, 3221225472   # 0x2dac
        C_FMUL           R2, R0   # 0x2db2
        LD_LOCAL         R11, 20   # 0x2db4
        FFMA_ACC_F0      R11, R5, R2   # 0x2db8
        LD_LOCAL         R0, 40   # 0x2dba
        FFMA_ACC_F0      R0, R4, R2   # 0x2dbe
        ST_LOCAL         R0, 40   # 0x2dc0
        LD_LOCAL         R0, 16   # 0x2dc4
        FFMA_ACC_F0      R0, R6, R2   # 0x2dc8
        ST_LOCAL         R0, 16   # 0x2dca
        MOVI             R7, 0   # 0x2dce
        LD_LOCAL         R3, 124   # 0x2dd2
        LD_LOCAL         R4, 128   # 0x2dd6
        LD_LOCAL         R5, 132   # 0x2dda
        MOVI48           R6, 8388608   # 0x2dde
        BRA              L37d2   # 0x2de4
L2de8:  SETP_LT_F_NPI    P0, R0, R2, 0   # 0x2de8
        MOVI48           R0, 1055100474   # 0x2dec
        MOVI48           R1, 1074790400   # 0x2df2
        SEL              R0, 0, R0, R1, R0   # 0x2df8
        ST_LOCAL         R0, 28   # 0x2dfc
        LD_LOCAL         R7, 20   # 0x2e00
        LD_LOCAL         R11, 16   # 0x2e04
        FMUL             R1, R11, R8, R0   # 0x2e08
        LD_LOCAL         R0, 40   # 0x2e0c
        LD_LOCAL         R3, 60   # 0x2e10
        FFMA_ACC_F0      R1, R0, R3   # 0x2e14
        LD_LOCAL         R9, 64   # 0x2e16
        FFMA_F0          R14, R7, R9, R1   # 0x2e1a
        MOVI48           R1, 3221225472   # 0x2e1e
        FMUL             R1, R2, R1, R0   # 0x2e24
        FFMA_ACC_F0      R7, R5, R1   # 0x2e28
        ST_LOCAL         R7, 76   # 0x2e2a
        FFMA_F0          R7, R4, R1, R0   # 0x2e2e
        ST_LOCAL         R7, 92   # 0x2e32
        FFMA_F0          R1, R6, R1, R11   # 0x2e36
        ST_LOCAL         R1, 96   # 0x2e3a
        ST_LOCAL         R14, 24   # 0x2e3e
        FMUL             R1, R14, R14, R0   # 0x2e42
        MOVI48           R7, 1065353216   # 0x2e46
        FSUB             R1, R7, R1, R0   # 0x2e4c
        LD_LOCAL         R0, 28   # 0x2e50
        C_FMUL           R1, R0   # 0x2e54
        FSUB             R1, R7, R1, R0   # 0x2e56
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2e5a
        MOVI             R11, 24   # 0x2e5e
        C_MOV            R14, R5   # 0x2e62
        ST_LOCAL         R1, 36   # 0x2e64
        BRA_PRED         0, L34b6   # 0x2e68
        ST_LOCAL         R8, 72   # 0x2e6c
        ST_LOCAL         R10, 68   # 0x2e70
        LD_LOCAL         R0, 88   # 0x2e74
        ST_LOCAL         R0, 88   # 0x2e78
        LD_LOCAL         R0, 80   # 0x2e7c
        ST_LOCAL         R0, 80   # 0x2e80
        FMUL             R0, R1, R13, R0   # 0x2e84
        MOVI48           R5, 8388608   # 0x2e88
        C_MOV            R3, R1   # 0x2e8e
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x2e90
        SEL              R0, 0, R0, R3, R0   # 0x2e94
        MOVI             R10, 0   # 0x2e98
        SEL              R1, 0, R11, R10, R0   # 0x2e9c
        C_MOV            R9, R4   # 0x2ea0
        SHRI             R4, R0, 23   # 0x2ea2
        SUB              R1, R4, R1, R0   # 0x2ea6
        MOVI48           R4, 8388607   # 0x2eaa
        C_AND            R0, R4   # 0x2eb0
        ADDI             R1, R1, -127   # 0x2eb2
        ANDI             R4, R1, 1   # 0x2eb6
        SHLI             R4, R4, 23   # 0x2eba
        C_OR             R0, R4   # 0x2ebe
        C_ADD            R0, R7   # 0x2ec0
        RSQRT_F32        R4, R0, R0, R0   # 0x2ec2
        C_MOV            R5, R6   # 0x2ec6
        FMUL             R6, R0, R4, R0   # 0x2ec8
        MOVI48           R8, 1056964608   # 0x2ecc
        C_FMUL           R4, R8   # 0x2ed2
        FNEG_F0          R7, R6, R0, R0   # 0x2ed4
        FFMA_F0          R7, R7, R4, R8   # 0x2ed8
        FFMA_ACC_F0      R6, R6, R7   # 0x2edc
        FNEG_F0          R8, R6, R0, R0   # 0x2ede
        FFMA_ACC_F0      R0, R8, R6   # 0x2ee2
        FFMA_ACC_F0      R4, R4, R7   # 0x2ee4
        FFMA_F0          R0, R0, R4, R6   # 0x2ee6
        ANDI             R1, R1, 1022   # 0x2eea
        SHLI             R1, R1, 22   # 0x2eee
        C_ADD            R0, R1   # 0x2ef2
        MOVI48           R1, 2139095040   # 0x2ef4
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2efa
        MOVI48           R7, 2139095040   # 0x2efe
        MOV_P            R0, 0, R3, R0, R0   # 0x2f04
        AND              R1, R3, R12, R0   # 0x2f08
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2f0c
        MOV_P            R0, 0, R3, R0, R0   # 0x2f10
        SETP_LT_NPI      P0, R0, R3, 0   # 0x2f14
        SEL              R4, 0, R12, R0, R0   # 0x2f18
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2f1c
        MOV_P            R0, 0, R4, R0, R0   # 0x2f20
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x2f24
        MOVI48           R2, 1059760811   # 0x2f28
        MOVI48           R4, 1069547520   # 0x2f2e
        SEL              R2, 0, R2, R4, R0   # 0x2f34
        POR              P1, 0, 0   # 0x2f38
        ST_PRED_LOCAL    2, 224   # 0x2f3a
        SETP_LT_U_NP     P0, R0, R7, R1   # 0x2f3e
        MOV_P            R0, 0, R12, R0, R0   # 0x2f42
        LD_LOCAL         R4, 16   # 0x2f46
        C_FMUL           R4, R2   # 0x2f4a
        LD_LOCAL         R3, 40   # 0x2f4c
        C_FMUL           R3, R2   # 0x2f50
        LD_LOCAL         R6, 20   # 0x2f52
        C_FMUL           R6, R2   # 0x2f56
        LD_LOCAL         R1, 24   # 0x2f58
        C_FMUL           R2, R1   # 0x2f5c
        C_FADD           R2, R0   # 0x2f5e
        FNEG_F0          R1, R2, R0, R0   # 0x2f60
        MOV_P            R1, 1, R2, R0, R0   # 0x2f64
        FMUL             R0, R14, R1, R0   # 0x2f68
        FSUB             R2, R6, R0, R0   # 0x2f6c
        ST_LOCAL         R2, 16   # 0x2f70
        FMUL             R0, R9, R1, R0   # 0x2f74
        FSUB             R3, R3, R0, R0   # 0x2f78
        MOVI48           R6, 8388607   # 0x2f7c
        C_FMUL           R1, R5   # 0x2f82
        FSUB             R0, R4, R1, R0   # 0x2f84
        FMUL             R1, R0, R0, R0   # 0x2f88
        FFMA_ACC_F0      R1, R3, R3   # 0x2f8c
        FFMA_F0          R7, R2, R2, R1   # 0x2f8e
        FMUL             R1, R7, R13, R0   # 0x2f92
        MOVI48           R2, 8388608   # 0x2f96
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x2f9c
        SEL              R1, 0, R1, R7, R0   # 0x2fa0
        SEL              R4, 0, R11, R10, R0   # 0x2fa4
        SHRI             R8, R1, 23   # 0x2fa8
        SUB              R4, R8, R4, R0   # 0x2fac
        C_AND            R1, R6   # 0x2fb0
        ADDI             R4, R4, -127   # 0x2fb2
        ANDI             R8, R4, 1   # 0x2fb6
        SHLI             R8, R8, 23   # 0x2fba
        C_OR             R1, R8   # 0x2fbe
        MOVI48           R2, 1065353216   # 0x2fc0
        C_ADD            R1, R2   # 0x2fc6
        RSQRT_F32        R8, R1, R0, R0   # 0x2fc8
        FMUL             R9, R1, R8, R0   # 0x2fcc
        MOVI48           R2, 1056964608   # 0x2fd0
        C_FMUL           R8, R2   # 0x2fd6
        MOVI             R6, 0   # 0x2fd8
        FNEG_F0          R10, R9, R0, R0   # 0x2fdc
        FFMA_F0          R10, R10, R8, R2   # 0x2fe0
        MOVI48           R5, 1056964608   # 0x2fe4
        FFMA_ACC_F0      R9, R9, R10   # 0x2fea
        MOVI48           R2, 8388608   # 0x2fec
        FNEG_F0          R11, R9, R0, R0   # 0x2ff2
        FFMA_ACC_F0      R1, R11, R9   # 0x2ff6
        FFMA_ACC_F0      R8, R8, R10   # 0x2ff8
        FFMA_F0          R1, R1, R8, R9   # 0x2ffa
        ANDI             R4, R4, 1022   # 0x2ffe
        SHLI             R4, R4, 22   # 0x3002
        C_ADD            R4, R1   # 0x3006
        MOVI48           R9, 2139095040   # 0x3008
        SETP_EQ_NP       P0, R0, R7, R9   # 0x300e
        MOV_P            R4, 0, R7, R0, R0   # 0x3012
        AND              R1, R7, R12, R0   # 0x3016
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x301a
        MOV_P            R4, 0, R7, R0, R0   # 0x301e
        SETP_LT_NPI      P0, R0, R7, 0   # 0x3022
        SEL              R7, 0, R12, R4, R0   # 0x3026
        SETP_NE_NPI      P0, R0, R1, 0   # 0x302a
        MOV_P            R4, 0, R7, R0, R0   # 0x302e
        SETP_LT_U_NP     P0, R0, R9, R1   # 0x3032
        MOV_P            R4, 0, R12, R0, R0   # 0x3036
        AND              R7, R4, R12, R0   # 0x303a
        FMUL             R1, R7, R13, R0   # 0x303e
        SETP_LT_U_NP     P1, R0, R7, R2   # 0x3042
        SEL              R9, 1, R1, R7, R0   # 0x3046
        MOVI48           R1, 8388607   # 0x304a
        C_AND            R1, R9   # 0x3050
        MOVI48           R2, 1065353216   # 0x3052
        C_OR             R1, R2   # 0x3058
        RCP_F32          R10, R1, R0, R0   # 0x305a
        FNEG_F0          R8, R1, R0, R0   # 0x305e
        FFMA_F0          R11, R8, R10, R2   # 0x3062
        FFMA_ACC_F0      R10, R10, R11   # 0x3066
        FFMA_F0          R11, R8, R10, R2   # 0x3068
        FFMA_ACC_F0      R10, R10, R11   # 0x306c
        FFMA_F0          R11, R8, R10, R2   # 0x306e
        FFMA_F0          R11, R11, R10, R10   # 0x3072
        ADDI             R10, R11, -1   # 0x3076
        FSUB             R12, R11, R10, R0   # 0x307a
        C_FMUL           R12, R5   # 0x307e
        FFMA_F0          R13, R8, R11, R2   # 0x3080
        FFMA_F0          R1, R1, R12, R13   # 0x3084
        ANDI             R12, R11, 1   # 0x3088
        SETP_NE_NPI      P2, R0, R12, 0   # 0x308c
        SEL              R12, 2, R10, R11, R0   # 0x3090
        MOVI             R2, 24   # 0x3094
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3098
        SEL              R12, 0, R12, R11, R0   # 0x309c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x30a0
        MOV_P            R12, 0, R10, R0, R0   # 0x30a4
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x30a8
        SEL              R10, 0, R12, R11, R0   # 0x30ac
        ADDI             R1, R11, 1   # 0x30b0
        FSUB             R11, R1, R11, R0   # 0x30b4
        SEL              R12, 2, R1, R10, R0   # 0x30b8
        C_FMUL           R11, R5   # 0x30bc
        FFMA_F0          R11, R8, R11, R13   # 0x30be
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x30c2
        SEL              R12, 0, R12, R10, R0   # 0x30c6
        SETP_LT_F_NP     P0, R0, R6, R11   # 0x30ca
        MOV_P            R12, 0, R1, R0, R0   # 0x30ce
        SETP_LT_F_NP     P0, R0, R6, R13   # 0x30d2
        MOV_P            R10, 0, R12, R0, R0   # 0x30d6
        SHRI             R1, R9, 23   # 0x30da
        SEL              R9, 1, R2, R6, R0   # 0x30de
        SUB              R1, R9, R1, R0   # 0x30e2
        SHRI             R9, R10, 23   # 0x30e6
        ADD              R11, R9, R1, R0   # 0x30ea
        MOVI48           R1, 4294967170   # 0x30ee
        C_SUB            R1, R11   # 0x30f4
        SETP_LT_NP       P0, R0, R2, R1   # 0x30f6
        ST_PRED_LOCAL    1, 232   # 0x30fa
        MOV_P            R1, 0, R2, R0, R0   # 0x30fe
        ADDI             R9, R1, -1   # 0x3102
        MOVI             R2, 1   # 0x3106
        SHL              R12, R2, R9, R0   # 0x310a
        SHL              R13, R2, R1, R0   # 0x310e
        MOVI48           R2, 8388607   # 0x3112
        AND              R14, R10, R2, R0   # 0x3118
        MOVI48           R2, 8388608   # 0x311c
        OR               R5, R14, R2, R0   # 0x3122
        SHR              R9, R5, R1, R0   # 0x3126
        ADDI             R1, R13, -1   # 0x312a
        MOVI48           R13, 1056964608   # 0x312e
        C_AND            R1, R5   # 0x3134
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x3136
        ST_PRED_LOCAL    1, 236   # 0x313a
        SETP_EQ_NP       P0, R0, R1, R12   # 0x313e
        ST_PRED_LOCAL    1, 240   # 0x3142
        MOVI48           R12, 2147483647   # 0x3146
        SHLI             R1, R11, 23   # 0x314c
        C_OR             R1, R14   # 0x3150
        MOVI48           R2, 1065353216   # 0x3152
        FFMA_F0          R5, R8, R10, R2   # 0x3158
        ANDI             R8, R9, 1   # 0x315c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x3160
        SETP_LT_F_NP     P1, R0, R6, R5   # 0x3164
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x3168
        PAND             P0, 2, 0   # 0x316c
        POR              P0, 1, 0   # 0x316e
        LD_PRED_LOCAL    2, 236   # 0x3170
        PAND             P0, 1, 0   # 0x3174
        C_ADD            R1, R2   # 0x3176
        LD_PRED_LOCAL    2, 232   # 0x3178
        POR              P0, 1, 0   # 0x317c
        ADDI_P           R9, 0, R9, 1   # 0x317e
        LD_PRED_LOCAL    1, 232   # 0x3182
        MOV_P            R9, 0, R6, R0, R0   # 0x3186
        MOVI48           R2, 4294967169   # 0x318a
        SETP_LT_NP       P0, R0, R2, R11   # 0x3190
        MOV_P            R9, 0, R1, R0, R0   # 0x3194
        MOVI             R1, 127   # 0x3198
        SETP_LT_NP       P0, R0, R1, R11   # 0x319c
        MOVI48           R2, 2139095040   # 0x31a0
        MOV_P            R9, 0, R2, R0, R0   # 0x31a6
        SETP_EQ_NP       P0, R0, R7, R2   # 0x31aa
        MOV_P            R9, 0, R6, R0, R0   # 0x31ae
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x31b2
        MOV_P            R9, 0, R2, R0, R0   # 0x31b6
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x31ba
        MOVI48           R7, 1065353216   # 0x31be
        MOVI48           R1, 2147483648   # 0x31c4
        C_AND            R1, R4   # 0x31ca
        OR               R4, R9, R1, R0   # 0x31cc
        MOV_P            R4, 0, R12, R0, R0   # 0x31d0
        C_FMUL           R3, R4   # 0x31d4
        C_FMUL           R0, R4   # 0x31d6
        ST_LOCAL         R0, 40   # 0x31d8
        LD_LOCAL         R1, 120   # 0x31dc
        FMUL             R1, R1, R0, R0   # 0x31e0
        ST_LOCAL         R3, 20   # 0x31e4
        LD_LOCAL         R0, 104   # 0x31e8
        FFMA_ACC_F0      R1, R3, R0   # 0x31ec
        LD_LOCAL         R0, 16   # 0x31ee
        C_FMUL           R4, R0   # 0x31f2
        LD_LOCAL         R0, 108   # 0x31f4
        FFMA_ACC_F0      R1, R4, R0   # 0x31f8
        LD_LOCAL         R0, 24   # 0x31fa
        FNEG_F0          R3, R0, R0, R0   # 0x31fe
        LD_PRED_LOCAL    1, 228   # 0x3202
        MOV_P            R1, 0, R3, R0, R0   # 0x3206
        LD_LOCAL         R5, 160   # 0x320a
        SHLI             R3, R5, 13   # 0x320e
        C_XOR            R3, R5   # 0x3212
        SHRI             R5, R3, 17   # 0x3214
        C_XOR            R3, R5   # 0x3218
        SHLI             R5, R3, 5   # 0x321a
        C_XOR            R3, R5   # 0x321e
        ST_LOCAL         R3, 160   # 0x3220
        SHRI             R3, R3, 8   # 0x3224
        CVT_F32_U32      R5, R3, R0, R0   # 0x3228
        MOVI48           R3, 864026624   # 0x322c
        C_FMUL           R5, R3   # 0x3232
        FSUB             R1, R7, R1, R0   # 0x3234
        FMUL             R3, R1, R1, R0   # 0x3238
        MOVI48           R6, 1064682127   # 0x323c
        FMUL             R6, R3, R6, R0   # 0x3242
        C_FMUL           R3, R6   # 0x3246
        C_FMUL           R3, R1   # 0x3248
        MOVI48           R1, 1025758986   # 0x324a
        C_FADD           R3, R1   # 0x3250
        FMUL             R6, R3, R13, R0   # 0x3252
        MOVI48           R1, 1048576000   # 0x3256
        C_FADD           R6, R1   # 0x325c
        SETP_LT_F_NP     P0, R0, R5, R6   # 0x325e
        BRA_PRED         4, L350a   # 0x3262
        MOVI48           R0, 953267991   # 0x3266
        LD_LOCAL         R1, 52   # 0x326c
        LD_LOCAL         R2, 64   # 0x3270
        FFMA_ACC_F0      R1, R2, R0   # 0x3274
        ST_LOCAL         R1, 24   # 0x3276
        LD_LOCAL         R1, 48   # 0x327a
        LD_LOCAL         R2, 60   # 0x327e
        FFMA_ACC_F0      R1, R2, R0   # 0x3282
        ST_LOCAL         R1, 28   # 0x3284
        LD_LOCAL         R1, 44   # 0x3288
        LD_LOCAL         R2, 72   # 0x328c
        FFMA_F0          R0, R2, R0, R1   # 0x3290
        ST_LOCAL         R0, 32   # 0x3294
        FABS_F0          R1, R6, R0, R0   # 0x3298
        MOVI48           R8, 1266679808   # 0x329c
        C_FMUL           R1, R8   # 0x32a2
        MOVI48           R5, 8388607   # 0x32a4
        AND              R0, R6, R12, R0   # 0x32aa
        MOVI48           R2, 8388608   # 0x32ae
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x32b4
        ST_PRED_LOCAL    1, 228   # 0x32b8
        MOVI48           R11, 8388608   # 0x32bc
        SEL              R4, 0, R1, R0, R0   # 0x32c2
        AND              R1, R4, R5, R0   # 0x32c6
        MOVI48           R14, 8388607   # 0x32ca
        OR               R5, R1, R7, R0   # 0x32d0
        RCP_F32          R1, R5, R0, R0   # 0x32d4
        FNEG_F0          R2, R5, R0, R0   # 0x32d8
        MOVI48           R10, 1065353216   # 0x32dc
        FFMA_F0          R7, R2, R1, R10   # 0x32e2
        FFMA_ACC_F0      R1, R1, R7   # 0x32e6
        FABS_F0          R7, R3, R0, R0   # 0x32e8
        C_FMUL           R7, R8   # 0x32ec
        FFMA_F0          R8, R2, R1, R10   # 0x32ee
        FFMA_F0          R9, R1, R8, R1   # 0x32f2
        AND              R1, R3, R12, R0   # 0x32f6
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x32fa
        SEL              R8, 1, R7, R1, R0   # 0x32fe
        AND              R7, R8, R14, R0   # 0x3302
        C_OR             R7, R10   # 0x3306
        FMUL             R10, R7, R9, R0   # 0x3308
        FFMA_F0          R11, R2, R10, R7   # 0x330c
        FFMA_F0          R9, R11, R9, R10   # 0x3310
        ADDI             R10, R9, -1   # 0x3314
        FSUB             R11, R9, R10, R0   # 0x3318
        C_FMUL           R11, R13   # 0x331c
        FFMA_F0          R12, R2, R9, R7   # 0x331e
        FFMA_F0          R5, R5, R11, R12   # 0x3322
        ANDI             R11, R9, 1   # 0x3326
        SETP_NE_NPI      P2, R0, R11, 0   # 0x332a
        SEL              R11, 2, R10, R9, R0   # 0x332e
        MOVI48           R14, 1056964608   # 0x3332
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3338
        SEL              R11, 0, R11, R9, R0   # 0x333c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x3340
        MOV_P            R11, 0, R10, R0, R0   # 0x3344
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3348
        SEL              R5, 0, R11, R9, R0   # 0x334c
        ADDI             R10, R9, 1   # 0x3350
        FSUB             R9, R10, R9, R0   # 0x3354
        C_FMUL           R9, R14   # 0x3358
        SEL              R11, 2, R10, R5, R0   # 0x335a
        FFMA_F0          R9, R2, R9, R12   # 0x335e
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x3362
        SEL              R11, 0, R11, R5, R0   # 0x3366
        MOVI             R13, 0   # 0x336a
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x336e
        MOV_P            R11, 0, R10, R0, R0   # 0x3372
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x3376
        MOVI48           R12, 2147483647   # 0x337a
        MOV_P            R5, 0, R11, R0, R0   # 0x3380
        SHRI             R4, R4, 23   # 0x3384
        MOVI             R10, 24   # 0x3388
        LD_PRED_LOCAL    1, 228   # 0x338c
        SEL              R9, 0, R10, R13, R0   # 0x3390
        SUB              R4, R9, R4, R0   # 0x3394
        SHRI             R8, R8, 23   # 0x3398
        SEL              R9, 1, R10, R13, R0   # 0x339c
        C_SUB            R8, R9   # 0x33a0
        C_ADD            R4, R8   # 0x33a2
        SHRI             R8, R5, 23   # 0x33a4
        C_ADD            R4, R8   # 0x33a8
        MOVI             R11, 1   # 0x33aa
        SUB              R8, R11, R4, R0   # 0x33ae
        SETP_LT_NP       P0, R0, R10, R8   # 0x33b2
        ST_PRED_LOCAL    1, 228   # 0x33b6
        MOV_P            R8, 0, R10, R0, R0   # 0x33ba
        FFMA_ACC_F0      R7, R2, R5   # 0x33be
        MOVI48           R2, 8388607   # 0x33c0
        C_AND            R5, R2   # 0x33c6
        ADDI             R2, R8, -1   # 0x33c8
        SHL              R2, R11, R2, R0   # 0x33cc
        SHL              R9, R11, R8, R0   # 0x33d0
        ADDI             R9, R9, -1   # 0x33d4
        MOVI48           R10, 8388608   # 0x33d8
        C_OR             R10, R5   # 0x33de
        C_AND            R9, R10   # 0x33e0
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x33e2
        ST_PRED_LOCAL    1, 232   # 0x33e6
        SETP_EQ_NP       P0, R0, R9, R2   # 0x33ea
        ST_PRED_LOCAL    1, 236   # 0x33ee
        SHR              R2, R10, R8, R0   # 0x33f2
        ANDI             R8, R2, 1   # 0x33f6
        SETP_NE_NPI      P0, R0, R8, 0   # 0x33fa
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x33fe
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3402
        PAND             P0, 2, 0   # 0x3406
        POR              P0, 1, 0   # 0x3408
        LD_PRED_LOCAL    2, 232   # 0x340a
        PAND             P0, 1, 0   # 0x340e
        ADDI             R4, R4, -127   # 0x3410
        SHLI             R7, R4, 23   # 0x3414
        C_OR             R5, R7   # 0x3418
        LD_PRED_LOCAL    2, 228   # 0x341a
        POR              P0, 1, 0   # 0x341e
        MOVI48           R7, 1065353216   # 0x3420
        C_ADD            R5, R7   # 0x3426
        ADDI_P           R2, 0, R2, 1   # 0x3428
        LD_PRED_LOCAL    1, 228   # 0x342c
        MOV_P            R2, 0, R13, R0, R0   # 0x3430
        MOVI48           R7, 4294967169   # 0x3434
        SETP_LT_NP       P0, R0, R7, R4   # 0x343a
        MOV_P            R2, 0, R5, R0, R0   # 0x343e
        MOVI             R5, 127   # 0x3442
        SETP_LT_NP       P0, R0, R5, R4   # 0x3446
        MOVI48           R5, 2139095040   # 0x344a
        MOV_P            R2, 0, R5, R0, R0   # 0x3450
        SETP_EQ_NP       P0, R0, R0, R5   # 0x3454
        MOV_P            R2, 0, R13, R0, R0   # 0x3458
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x345c
        MOV_P            R2, 1, R13, R0, R0   # 0x3460
        C_XOR            R3, R6   # 0x3464
        MOVI48           R4, 2147483648   # 0x3466
        C_AND            R3, R4   # 0x346c
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x346e
        MOV_P            R2, 1, R5, R0, R0   # 0x3472
        SETP_EQ_NP       P1, R0, R1, R5   # 0x3476
        MOV_P            R2, 1, R5, R0, R0   # 0x347a
        OR               R6, R2, R3, R0   # 0x347e
        SEL              R2, 0, R12, R6, R0   # 0x3482
        MOV_P            R6, 1, R2, R0, R0   # 0x3486
        OR               R2, R1, R0, R0   # 0x348a
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x348e
        SETP_LT_U_NP     P1, R0, R5, R0   # 0x3492
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x3496
        MOV_P            R6, 2, R12, R0, R0   # 0x349a
        MOV_P            R6, 1, R12, R0, R0   # 0x349e
        MOV_P            R6, 0, R12, R0, R0   # 0x34a2
        LD_LOCAL         R11, 76   # 0x34a6
        LD_LOCAL         R2, 92   # 0x34aa
        LD_LOCAL         R8, 96   # 0x34ae
        BRA              L376c   # 0x34b2
L34b6:  MOVI48           R0, 953267991   # 0x34b6
        LD_LOCAL         R1, 52   # 0x34bc
        FFMA_ACC_F0      R1, R9, R0   # 0x34c0
        ST_LOCAL         R1, 24   # 0x34c2
        LD_LOCAL         R1, 48   # 0x34c6
        FFMA_ACC_F0      R1, R3, R0   # 0x34ca
        ST_LOCAL         R1, 28   # 0x34cc
        LD_LOCAL         R1, 44   # 0x34d0
        FFMA_F0          R0, R8, R0, R1   # 0x34d4
        ST_LOCAL         R0, 32   # 0x34d8
        MOVI             R7, 4   # 0x34dc
        LD_LOCAL         R3, 124   # 0x34e0
        LD_LOCAL         R4, 128   # 0x34e4
        LD_LOCAL         R5, 132   # 0x34e8
        LD_LOCAL         R9, 112   # 0x34ec
        MOVI48           R6, 8388608   # 0x34f0
        LD_LOCAL         R1, 56   # 0x34f6
        LD_LOCAL         R11, 76   # 0x34fa
        LD_LOCAL         R2, 92   # 0x34fe
        LD_LOCAL         R8, 96   # 0x3502
        BRA              L37ba   # 0x3506
L350a:  MOVI48           R1, 3100751639   # 0x350a
        LD_LOCAL         R5, 52   # 0x3510
        MOVI48           R2, 1065353216   # 0x3514
        LD_LOCAL         R7, 64   # 0x351a
        FFMA_ACC_F0      R5, R7, R1   # 0x351e
        ST_LOCAL         R5, 24   # 0x3520
        LD_LOCAL         R5, 48   # 0x3524
        LD_LOCAL         R7, 60   # 0x3528
        FFMA_ACC_F0      R5, R7, R1   # 0x352c
        ST_LOCAL         R5, 28   # 0x352e
        LD_LOCAL         R5, 44   # 0x3532
        LD_LOCAL         R7, 72   # 0x3536
        FFMA_F0          R1, R7, R1, R5   # 0x353a
        ST_LOCAL         R1, 32   # 0x353e
        FSUB             R0, R2, R6, R0   # 0x3542
        ST_LOCAL         R0, 16   # 0x3546
        FABS_F0          R6, R0, R0, R0   # 0x354a
        MOVI48           R5, 1266679808   # 0x354e
        C_FMUL           R6, R5   # 0x3554
        AND              R1, R0, R12, R0   # 0x3556
        MOVI48           R0, 8388608   # 0x355a
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x3560
        ST_PRED_LOCAL    1, 228   # 0x3564
        MOVI48           R13, 8388608   # 0x3568
        SEL              R8, 0, R6, R1, R0   # 0x356e
        MOVI48           R0, 8388607   # 0x3572
        AND              R6, R8, R0, R0   # 0x3578
        OR               R11, R6, R2, R0   # 0x357c
        RCP_F32          R6, R11, R0, R0   # 0x3580
        FNEG_F0          R7, R11, R0, R0   # 0x3584
        FFMA_F0          R9, R7, R6, R2   # 0x3588
        FFMA_F0          R9, R6, R9, R6   # 0x358c
        FSUB             R6, R2, R3, R0   # 0x3590
        FABS_F0          R10, R6, R0, R0   # 0x3594
        C_FMUL           R10, R5   # 0x3598
        FFMA_F0          R3, R7, R9, R2   # 0x359a
        MOVI48           R5, 8388607   # 0x359e
        MOVI48           R0, 2147483647   # 0x35a4
        FFMA_F0          R12, R9, R3, R9   # 0x35aa
        AND              R3, R6, R0, R0   # 0x35ae
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x35b2
        SEL              R10, 1, R10, R3, R0   # 0x35b6
        AND              R9, R10, R5, R0   # 0x35ba
        C_OR             R9, R2   # 0x35be
        MOVI48           R0, 1056964608   # 0x35c0
        FMUL             R13, R9, R12, R0   # 0x35c6
        FFMA_F0          R14, R7, R13, R9   # 0x35ca
        FFMA_F0          R12, R14, R12, R13   # 0x35ce
        ADDI             R13, R12, -1   # 0x35d2
        FSUB             R14, R12, R13, R0   # 0x35d6
        C_FMUL           R14, R0   # 0x35da
        FFMA_F0          R0, R7, R12, R9   # 0x35dc
        FFMA_F0          R11, R11, R14, R0   # 0x35e0
        ANDI             R14, R12, 1   # 0x35e4
        SETP_NE_NPI      P2, R0, R14, 0   # 0x35e8
        SEL              R14, 2, R13, R12, R0   # 0x35ec
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x35f0
        SEL              R5, 0, R14, R12, R0   # 0x35f4
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x35f8
        MOV_P            R5, 0, R13, R0, R0   # 0x35fc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x3600
        SEL              R5, 0, R5, R12, R0   # 0x3604
        ADDI             R11, R12, 1   # 0x3608
        FSUB             R12, R11, R12, R0   # 0x360c
        MOVI48           R13, 1056964608   # 0x3610
        C_FMUL           R12, R13   # 0x3616
        SEL              R13, 2, R11, R5, R0   # 0x3618
        FFMA_F0          R12, R7, R12, R0   # 0x361c
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x3620
        SEL              R13, 0, R13, R5, R0   # 0x3624
        MOVI             R14, 0   # 0x3628
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x362c
        MOV_P            R13, 0, R11, R0, R0   # 0x3630
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x3634
        MOV_P            R5, 0, R13, R0, R0   # 0x3638
        SHRI             R0, R8, 23   # 0x363c
        MOVI             R11, 24   # 0x3640
        LD_PRED_LOCAL    1, 228   # 0x3644
        SEL              R8, 0, R11, R14, R0   # 0x3648
        SUB              R0, R8, R0, R0   # 0x364c
        SHRI             R8, R10, 23   # 0x3650
        SEL              R10, 1, R11, R14, R0   # 0x3654
        C_SUB            R8, R10   # 0x3658
        C_ADD            R0, R8   # 0x365a
        SHRI             R8, R5, 23   # 0x365c
        C_ADD            R0, R8   # 0x3660
        MOVI             R12, 1   # 0x3662
        SUB              R8, R12, R0, R0   # 0x3666
        SETP_LT_NP       P0, R0, R11, R8   # 0x366a
        ST_PRED_LOCAL    1, 228   # 0x366e
        MOV_P            R8, 0, R11, R0, R0   # 0x3672
        FFMA_ACC_F0      R9, R7, R5   # 0x3676
        MOVI48           R7, 8388607   # 0x3678
        C_AND            R5, R7   # 0x367e
        ADDI             R7, R8, -1   # 0x3680
        SHL              R7, R12, R7, R0   # 0x3684
        SHL              R10, R12, R8, R0   # 0x3688
        ADDI             R10, R10, -1   # 0x368c
        MOVI48           R11, 8388608   # 0x3690
        C_OR             R11, R5   # 0x3696
        C_AND            R10, R11   # 0x3698
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x369a
        ST_PRED_LOCAL    1, 232   # 0x369e
        MOVI48           R12, 2147483647   # 0x36a2
        SETP_EQ_NP       P0, R0, R10, R7   # 0x36a8
        ST_PRED_LOCAL    1, 236   # 0x36ac
        SHR              R7, R11, R8, R0   # 0x36b0
        ANDI             R8, R7, 1   # 0x36b4
        SETP_NE_NPI      P0, R0, R8, 0   # 0x36b8
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x36bc
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x36c0
        PAND             P0, 2, 0   # 0x36c4
        POR              P0, 1, 0   # 0x36c6
        LD_PRED_LOCAL    2, 232   # 0x36c8
        PAND             P0, 1, 0   # 0x36cc
        ADDI             R0, R0, -127   # 0x36ce
        SHLI             R8, R0, 23   # 0x36d2
        C_OR             R5, R8   # 0x36d6
        LD_PRED_LOCAL    2, 228   # 0x36d8
        POR              P0, 1, 0   # 0x36dc
        C_ADD            R5, R2   # 0x36de
        ADDI_P           R7, 0, R7, 1   # 0x36e0
        LD_PRED_LOCAL    1, 228   # 0x36e4
        MOV_P            R7, 0, R14, R0, R0   # 0x36e8
        MOVI48           R2, 4294967169   # 0x36ec
        SETP_LT_NP       P0, R0, R2, R0   # 0x36f2
        MOV_P            R7, 0, R5, R0, R0   # 0x36f6
        MOVI             R2, 127   # 0x36fa
        SETP_LT_NP       P0, R0, R2, R0   # 0x36fe
        MOVI48           R8, 2139095040   # 0x3702
        MOV_P            R7, 0, R8, R0, R0   # 0x3708
        SETP_EQ_NP       P0, R0, R1, R8   # 0x370c
        MOV_P            R7, 0, R14, R0, R0   # 0x3710
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x3714
        MOV_P            R7, 1, R14, R0, R0   # 0x3718
        LD_LOCAL         R0, 16   # 0x371c
        C_XOR            R0, R6   # 0x3720
        MOVI48           R2, 2147483648   # 0x3722
        C_AND            R0, R2   # 0x3728
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x372a
        MOV_P            R7, 1, R8, R0, R0   # 0x372e
        SETP_EQ_NP       P1, R0, R3, R8   # 0x3732
        MOV_P            R7, 1, R8, R0, R0   # 0x3736
        OR               R6, R7, R0, R0   # 0x373a
        SEL              R0, 0, R12, R6, R0   # 0x373e
        MOV_P            R6, 1, R0, R0, R0   # 0x3742
        OR               R0, R3, R1, R0   # 0x3746
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x374a
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x374e
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3752
        MOV_P            R6, 2, R12, R0, R0   # 0x3756
        MOV_P            R6, 1, R12, R0, R0   # 0x375a
        MOV_P            R6, 0, R12, R0, R0   # 0x375e
        LD_LOCAL         R8, 40   # 0x3762
        LD_LOCAL         R2, 20   # 0x3766
        C_MOV            R11, R4   # 0x376a
L376c:  LD_LOCAL         R0, 156   # 0x376c
        C_FMUL           R0, R6   # 0x3770
        ST_LOCAL         R0, 156   # 0x3772
        LD_LOCAL         R0, 152   # 0x3776
        C_FMUL           R0, R6   # 0x377a
        ST_LOCAL         R0, 152   # 0x377c
        LD_LOCAL         R0, 148   # 0x3780
        C_FMUL           R0, R6   # 0x3784
        ST_LOCAL         R0, 148   # 0x3786
        MOVI             R7, 0   # 0x378a
        MOVI48           R13, 1266679808   # 0x378e
        MOVI48           R6, 8388608   # 0x3794
        LD_LOCAL         R3, 124   # 0x379a
        LD_LOCAL         R4, 128   # 0x379e
        LD_LOCAL         R5, 132   # 0x37a2
        LD_LOCAL         R0, 80   # 0x37a6
        LD_LOCAL         R0, 88   # 0x37aa
        LD_LOCAL         R9, 112   # 0x37ae
        LD_LOCAL         R1, 56   # 0x37b2
        LD_LOCAL         R10, 68   # 0x37b6
L37ba:  LD_LOCAL         R0, 36   # 0x37ba
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x37be
        BRA_PRED         0, L37ca   # 0x37c2
        MOVI             R7, 0   # 0x37c6
L37ca:  ST_LOCAL         R8, 16   # 0x37ca
        ST_LOCAL         R2, 40   # 0x37ce
L37d2:  LD_LOCAL         R0, 12   # 0x37d2
L37d6:  ST_LOCAL         R9, 112   # 0x37d6
        LD_LOCAL         R2, 88   # 0x37da
        ST_LOCAL         R2, 88   # 0x37de
        LD_LOCAL         R2, 80   # 0x37e2
        ST_LOCAL         R2, 80   # 0x37e6
        C_FADD           R5, R10   # 0x37ea
        C_FADD           R4, R0   # 0x37ec
        C_FADD           R3, R1   # 0x37ee
        ORI              R0, R7, 4   # 0x37f0
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x37f4
        MOVI             R10, 0   # 0x37f8
        BRA_PRED         4, L3812   # 0x37fc
        LD_LOCAL         R0, 116   # 0x3800
        C_ADDI           R0, 1   # 0x3804
        ST_LOCAL         R0, 116   # 0x3806
        SETP_NE_NPI      P0, R0, R0, 8   # 0x380a
        BRA_PRED         0, L08dc   # 0x380e
L3812:  MOVI             R0, 2   # 0x3812
        LD_GLOBAL        R0, R0, 36   # 0x3816
        MOVI             R1, 12   # 0x381a
        LD_LOCAL         R2, 176   # 0x381e
        MAD_ACC          R0, R2, R1   # 0x3822
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3824
        C_FADD           R5, R1   # 0x3828
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x382a
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x382e
        C_FADD           R4, R1   # 0x3832
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x3834
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3838
        C_FADD           R3, R1   # 0x383c
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x383e
        LD_LOCAL         R7, 172   # 0x3842
        LD_LOCAL         R0, 192   # 0x3846
        C_ADD            R7, R0   # 0x384a
        LD_LOCAL         R0, 184   # 0x384c
        SETP_LT_NP       P0, R0, R7, R0   # 0x3850
        LD_LOCAL         R4, 188   # 0x3854
        MOVI             R8, 1   # 0x3858
        BRA_PRED         0, L00ea   # 0x385c
L3860:  LD_LOCAL         R0, 220   # 0x3860
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3864
        BRA_PRED         0, L7104   # 0x3868
        LD_LOCAL         R2, 224   # 0x386c
        SRAI             R0, R2, 5   # 0x3870
        ST_LOCAL         R0, 216   # 0x3874
        LD_LOCAL         R0, 196   # 0x3878
        C_SRAI           R0, 5   # 0x387c
        ST_LOCAL         R0, 196   # 0x387e
        LD_LOCAL         R1, 208   # 0x3882
        SRAI             R0, R1, 31   # 0x3886
        SHRI             R0, R0, 30   # 0x388a
        C_ADD            R0, R1   # 0x388e
        CVT_F32_S32      R1, R1, R0, R0   # 0x3890
        ST_LOCAL         R1, 168   # 0x3894
        SRAI             R1, R4, 31   # 0x3898
        SHRI             R1, R1, 29   # 0x389c
        ADD              R3, R4, R1, R0   # 0x38a0
        CVT_F32_S32      R1, R4, R0, R0   # 0x38a4
        ST_LOCAL         R1, 172   # 0x38a8
        ANDI             R1, R2, 7   # 0x38ac
        ST_LOCAL         R1, 204   # 0x38b0
        SHRI             R1, R2, 3   # 0x38b4
        C_ANDI           R1, 3   # 0x38b8
        ST_LOCAL         R1, 208   # 0x38ba
        C_SRAI           R3, 3   # 0x38be
        C_SRAI           R0, 2   # 0x38c0
        ST_LOCAL         R3, 200   # 0x38c2
        C_MUL_LO         R0, R3   # 0x38c6
        ST_LOCAL         R0, 184   # 0x38c8
        MOVI48           R13, 1266679808   # 0x38cc
        MOVI48           R9, 2147483647   # 0x38d2
        MOVI48           R14, 8388607   # 0x38d8
        MOVI             R0, 1   # 0x38de
        ST_LOCAL         R0, 212   # 0x38e2
        LD_LOCAL         R2, 84   # 0x38e6
L38ea:  ST_LOCAL         R2, 84   # 0x38ea
        LD_LOCAL         R0, 216   # 0x38ee
        LD_LOCAL         R1, 184   # 0x38f2
        SETP_LE_NP       P0, R0, R1, R0   # 0x38f6
        MOVI             R0, 0   # 0x38fa
        ST_LOCAL         R0, 48   # 0x38fe
        BRA_PRED         0, L70e0   # 0x3902
        MOVI             R0, 6271   # 0x3906
        LD_LOCAL         R1, 212   # 0x390a
        C_MUL_LO         R0, R1   # 0x390e
        C_ADDI           R0, 1   # 0x3910
        ST_LOCAL         R0, 192   # 0x3912
        LD_LOCAL         R7, 216   # 0x3916
        MOVI             R0, 0   # 0x391a
        ST_LOCAL         R0, 48   # 0x391e
L3922:  LD_LOCAL         R5, 200   # 0x3922
        SRAI             R0, R5, 31   # 0x3926
        XOR              R1, R5, R0, R0   # 0x392a
        SUB              R0, R1, R0, R0   # 0x392e
        SRAI             R1, R7, 31   # 0x3932
        XOR              R2, R7, R1, R0   # 0x3936
        C_SUB            R2, R1   # 0x393a
        RCP_U32          R1, R0, R0, R0   # 0x393c
        MUL_LO           R3, R1, R0, R0   # 0x3940
        C_NEG            R3, R3   # 0x3944
        MUL_HI_U         R3, R1, R3, R0   # 0x3946
        C_ADD            R1, R3   # 0x394a
        MUL_HI_U         R1, R2, R1, R0   # 0x394c
        MUL_LO           R3, R1, R0, R0   # 0x3950
        C_SUB            R2, R3   # 0x3954
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x3956
        ADDI             R3, R1, 1   # 0x395a
        MOV_P            R1, 0, R3, R0, R0   # 0x395e
        SUB              R3, R2, R0, R0   # 0x3962
        MOV_P            R2, 0, R3, R0, R0   # 0x3966
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x396a
        ADDI             R0, R1, 1   # 0x396e
        MOV_P            R1, 0, R0, R0, R0   # 0x3972
        XOR              R0, R7, R5, R0   # 0x3976
        SETP_LT_NPI      P0, R0, R0, 0   # 0x397a
        C_NEG            R0, R1   # 0x397e
        MOV_P            R1, 0, R0, R0, R0   # 0x3980
        LD_LOCAL         R2, 168   # 0x3984
        FABS_F0          R0, R2, R0, R0   # 0x3988
        C_FMUL           R0, R13   # 0x398c
        AND              R3, R2, R9, R0   # 0x398e
        ST_LOCAL         R3, 12   # 0x3992
        MOVI48           R2, 8388608   # 0x3996
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x399c
        ST_PRED_LOCAL    1, 228   # 0x39a0
        SEL              R0, 0, R0, R3, R0   # 0x39a4
        ST_LOCAL         R0, 36   # 0x39a8
        C_AND            R0, R14   # 0x39ac
        MOVI48           R2, 1065353216   # 0x39ae
        OR               R14, R0, R2, R0   # 0x39b4
        RCP_F32          R0, R14, R0, R0   # 0x39b8
        FNEG_F0          R6, R14, R0, R0   # 0x39bc
        MOVI48           R3, 1065353216   # 0x39c0
        FFMA_F0          R2, R6, R0, R3   # 0x39c6
        FFMA_ACC_F0      R0, R0, R2   # 0x39ca
        FFMA_F0          R2, R6, R0, R3   # 0x39cc
        FFMA_ACC_F0      R0, R0, R2   # 0x39d0
        SHLI             R2, R1, 2   # 0x39d2
        LD_LOCAL         R3, 208   # 0x39d6
        C_OR             R2, R3   # 0x39da
        C_MUL_LO         R1, R5   # 0x39dc
        ST_LOCAL         R7, 176   # 0x39de
        SUB              R1, R7, R1, R0   # 0x39e2
        C_SHLI           R1, 3   # 0x39e6
        LD_LOCAL         R3, 204   # 0x39e8
        C_OR             R3, R1   # 0x39ec
        MADLO            R5, R2, R4, R3   # 0x39ee
        MOVI             R1, 9781   # 0x39f2
        LD_LOCAL         R4, 192   # 0x39f6
        ST_LOCAL         R5, 180   # 0x39fa
        MADLO            R1, R5, R1, R4   # 0x39fe
        SHRI             R4, R1, 16   # 0x3a02
        C_XOR            R1, R4   # 0x3a06
        XORI             R1, R1, 61   # 0x3a08
        MULI             R1, R1, 9   # 0x3a0c
        SHRI             R4, R1, 4   # 0x3a10
        C_XOR            R1, R4   # 0x3a14
        MOVI48           R4, 668265261   # 0x3a16
        C_MUL_LO         R1, R4   # 0x3a1c
        SHRI             R4, R1, 15   # 0x3a1e
        C_XOR            R1, R4   # 0x3a22
        MOVI             R5, 1   # 0x3a24
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x3a28
        SEL              R1, 0, R1, R5, R0   # 0x3a2c
        SHLI             R4, R1, 13   # 0x3a30
        C_XOR            R1, R4   # 0x3a34
        SHRI             R4, R1, 17   # 0x3a36
        C_XOR            R1, R4   # 0x3a3a
        SHLI             R4, R1, 5   # 0x3a3c
        XOR              R9, R4, R1, R0   # 0x3a40
        SHLI             R1, R9, 13   # 0x3a44
        C_XOR            R1, R9   # 0x3a48
        SHRI             R4, R1, 17   # 0x3a4a
        C_XOR            R1, R4   # 0x3a4e
        SHLI             R4, R1, 5   # 0x3a50
        C_XOR            R4, R1   # 0x3a54
        CVT_F32_S32      R1, R2, R0, R0   # 0x3a56
        ST_LOCAL         R4, 164   # 0x3a5a
        SHRI             R2, R4, 8   # 0x3a5e
        CVT_F32_U32      R4, R2, R0, R0   # 0x3a62
        MOVI48           R10, 864026624   # 0x3a66
        C_FMUL           R4, R10   # 0x3a6c
        C_FADD           R4, R1   # 0x3a6e
        ST_LOCAL         R4, 24   # 0x3a70
        FABS_F0          R1, R4, R0, R0   # 0x3a74
        C_FMUL           R1, R13   # 0x3a78
        MOVI48           R2, 2147483647   # 0x3a7a
        C_AND            R4, R2   # 0x3a80
        ST_LOCAL         R4, 20   # 0x3a82
        MOVI48           R7, 8388608   # 0x3a86
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x3a8c
        ST_PRED_LOCAL    1, 240   # 0x3a90
        SEL              R1, 0, R1, R4, R0   # 0x3a94
        ST_LOCAL         R1, 52   # 0x3a98
        MOVI48           R8, 8388607   # 0x3a9c
        C_AND            R1, R8   # 0x3aa2
        MOVI48           R4, 1065353216   # 0x3aa4
        OR               R12, R1, R4, R0   # 0x3aaa
        FMUL             R1, R12, R0, R0   # 0x3aae
        FFMA_F0          R2, R6, R1, R12   # 0x3ab2
        FFMA_F0          R5, R2, R0, R1   # 0x3ab6
        LD_LOCAL         R2, 172   # 0x3aba
        FABS_F0          R0, R2, R0, R0   # 0x3abe
        C_FMUL           R0, R13   # 0x3ac2
        MOVI48           R1, 2147483647   # 0x3ac4
        C_AND            R1, R2   # 0x3aca
        ST_LOCAL         R1, 16   # 0x3acc
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x3ad0
        ST_PRED_LOCAL    1, 232   # 0x3ad4
        MOVI48           R11, 8388608   # 0x3ad8
        SEL              R0, 0, R0, R1, R0   # 0x3ade
        ST_LOCAL         R0, 40   # 0x3ae2
        C_AND            R0, R8   # 0x3ae6
        OR               R2, R0, R4, R0   # 0x3ae8
        MOVI48           R7, 1065353216   # 0x3aec
        RCP_F32          R0, R2, R0, R0   # 0x3af2
        FNEG_F0          R8, R2, R0, R0   # 0x3af6
        MOVI48           R1, 1065353216   # 0x3afa
        FFMA_F0          R4, R8, R0, R1   # 0x3b00
        FFMA_ACC_F0      R0, R0, R4   # 0x3b04
        FFMA_F0          R4, R8, R0, R1   # 0x3b06
        FFMA_ACC_F0      R0, R0, R4   # 0x3b0a
        C_SHRI           R9, 8   # 0x3b0c
        CVT_F32_U32      R4, R9, R0, R0   # 0x3b0e
        C_FMUL           R4, R10   # 0x3b12
        CVT_F32_S32      R9, R3, R0, R0   # 0x3b14
        C_FADD           R9, R4   # 0x3b18
        ST_LOCAL         R9, 32   # 0x3b1a
        FABS_F0          R3, R9, R0, R0   # 0x3b1e
        C_FMUL           R3, R13   # 0x3b22
        MOVI48           R1, 2147483647   # 0x3b24
        C_AND            R1, R9   # 0x3b2a
        ST_LOCAL         R1, 28   # 0x3b2c
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x3b30
        ST_PRED_LOCAL    1, 236   # 0x3b34
        SEL              R1, 0, R3, R1, R0   # 0x3b38
        ST_LOCAL         R1, 44   # 0x3b3c
        MOVI48           R3, 8388607   # 0x3b40
        C_AND            R3, R1   # 0x3b46
        OR               R10, R3, R7, R0   # 0x3b48
        FMUL             R3, R10, R0, R0   # 0x3b4c
        FFMA_F0          R4, R8, R3, R10   # 0x3b50
        FFMA_F0          R0, R4, R0, R3   # 0x3b54
        ADDI             R3, R5, -1   # 0x3b58
        FSUB             R1, R5, R3, R0   # 0x3b5c
        MOVI48           R9, 1056964608   # 0x3b60
        C_FMUL           R1, R9   # 0x3b66
        FFMA_F0          R4, R6, R5, R12   # 0x3b68
        FFMA_F0          R1, R14, R1, R4   # 0x3b6c
        ANDI             R14, R5, 1   # 0x3b70
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3b74
        SEL              R14, 1, R3, R5, R0   # 0x3b78
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3b7c
        SEL              R13, 0, R14, R5, R0   # 0x3b80
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3b84
        MOV_P            R13, 0, R3, R0, R0   # 0x3b88
        ADDI             R1, R0, -1   # 0x3b8c
        FSUB             R14, R0, R1, R0   # 0x3b90
        C_FMUL           R14, R9   # 0x3b94
        FFMA_F0          R3, R8, R0, R10   # 0x3b96
        FFMA_F0          R2, R2, R14, R3   # 0x3b9a
        ANDI             R14, R0, 1   # 0x3b9e
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3ba2
        SEL              R14, 0, R1, R0, R0   # 0x3ba6
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3baa
        SEL              R11, 2, R14, R0, R0   # 0x3bae
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3bb2
        MOV_P            R11, 2, R1, R0, R0   # 0x3bb6
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3bba
        SEL              R2, 2, R13, R5, R0   # 0x3bbe
        ADDI             R1, R5, 1   # 0x3bc2
        FSUB             R5, R1, R5, R0   # 0x3bc6
        SEL              R13, 1, R1, R2, R0   # 0x3bca
        C_FMUL           R5, R9   # 0x3bce
        FFMA_F0          R5, R6, R5, R4   # 0x3bd0
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3bd4
        SEL              R13, 1, R13, R2, R0   # 0x3bd8
        MOVI             R7, 0   # 0x3bdc
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x3be0
        MOV_P            R13, 1, R1, R0, R0   # 0x3be4
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3be8
        SEL              R14, 1, R11, R0, R0   # 0x3bec
        ADDI             R1, R0, 1   # 0x3bf0
        FSUB             R0, R1, R0, R0   # 0x3bf4
        SEL              R5, 0, R1, R14, R0   # 0x3bf8
        C_FMUL           R0, R9   # 0x3bfc
        FFMA_F0          R0, R8, R0, R3   # 0x3bfe
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3c02
        SEL              R5, 0, R5, R14, R0   # 0x3c06
        SETP_LT_F_NP     P0, R0, R7, R0   # 0x3c0a
        MOV_P            R5, 0, R1, R0, R0   # 0x3c0e
        SETP_LT_F_NP     P0, R0, R7, R4   # 0x3c12
        MOV_P            R2, 0, R13, R0, R0   # 0x3c16
        MOVI48           R13, 1266679808   # 0x3c1a
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x3c20
        MOV_P            R14, 0, R5, R0, R0   # 0x3c24
        LD_LOCAL         R0, 36   # 0x3c28
        SHRI             R0, R0, 23   # 0x3c2c
        MOVI             R11, 24   # 0x3c30
        LD_PRED_LOCAL    1, 228   # 0x3c34
        SEL              R1, 0, R11, R7, R0   # 0x3c38
        SUB              R0, R1, R0, R0   # 0x3c3c
        LD_LOCAL         R1, 52   # 0x3c40
        SHRI             R1, R1, 23   # 0x3c44
        LD_PRED_LOCAL    1, 240   # 0x3c48
        SEL              R3, 0, R11, R7, R0   # 0x3c4c
        MOVI             R9, 0   # 0x3c50
        C_SUB            R1, R3   # 0x3c54
        C_ADD            R0, R1   # 0x3c56
        SHRI             R1, R2, 23   # 0x3c58
        C_ADD            R0, R1   # 0x3c5c
        FFMA_F0          R1, R6, R2, R12   # 0x3c5e
        MOVI             R5, 1   # 0x3c62
        SUB              R3, R5, R0, R0   # 0x3c66
        SETP_LT_NP       P0, R0, R11, R3   # 0x3c6a
        ST_PRED_LOCAL    1, 228   # 0x3c6e
        MOV_P            R3, 0, R11, R0, R0   # 0x3c72
        ADDI             R4, R3, -1   # 0x3c76
        SHL              R4, R5, R4, R0   # 0x3c7a
        C_SHL            R5, R3   # 0x3c7e
        ADDI             R5, R5, -1   # 0x3c80
        MOVI48           R6, 8388607   # 0x3c84
        C_AND            R2, R6   # 0x3c8a
        MOVI48           R6, 8388608   # 0x3c8c
        C_OR             R6, R2   # 0x3c92
        C_AND            R5, R6   # 0x3c94
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3c96
        ST_PRED_LOCAL    1, 240   # 0x3c9a
        MOVI48           R7, 8388607   # 0x3c9e
        SETP_EQ_NP       P2, R0, R5, R4   # 0x3ca4
        C_SHR            R6, R3   # 0x3ca8
        ANDI             R3, R6, 1   # 0x3caa
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3cae
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3cb2
        PAND             P0, 1, 0   # 0x3cb6
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x3cb8
        POR              P0, 1, 0   # 0x3cbc
        PAND             P0, 2, 0   # 0x3cbe
        ADDI             R12, R0, -127   # 0x3cc0
        SHLI             R0, R12, 23   # 0x3cc4
        C_OR             R0, R2   # 0x3cc8
        LD_PRED_LOCAL    2, 236   # 0x3cca
        POR              P0, 1, 0   # 0x3cce
        ADDI_P           R6, 0, R6, 1   # 0x3cd0
        LD_PRED_LOCAL    1, 228   # 0x3cd4
        MOV_P            R6, 0, R9, R0, R0   # 0x3cd8
        MOVI48           R11, 1065353216   # 0x3cdc
        C_ADD            R0, R11   # 0x3ce2
        MOVI48           R1, 4294967169   # 0x3ce4
        SETP_LT_NP       P0, R0, R1, R12   # 0x3cea
        MOV_P            R6, 0, R0, R0, R0   # 0x3cee
        LD_LOCAL         R0, 40   # 0x3cf2
        SHRI             R0, R0, 23   # 0x3cf6
        MOVI             R5, 24   # 0x3cfa
        LD_PRED_LOCAL    1, 232   # 0x3cfe
        SEL              R1, 0, R5, R9, R0   # 0x3d02
        SUB              R0, R1, R0, R0   # 0x3d06
        LD_LOCAL         R1, 44   # 0x3d0a
        SHRI             R1, R1, 23   # 0x3d0e
        LD_PRED_LOCAL    1, 236   # 0x3d12
        SEL              R2, 0, R5, R9, R0   # 0x3d16
        C_SUB            R1, R2   # 0x3d1a
        C_ADD            R0, R1   # 0x3d1c
        SHRI             R1, R14, 23   # 0x3d1e
        C_ADD            R1, R0   # 0x3d22
        FFMA_F0          R2, R8, R14, R10   # 0x3d24
        MOVI             R4, 1   # 0x3d28
        SUB              R0, R4, R1, R0   # 0x3d2c
        SETP_LT_NP       P0, R0, R5, R0   # 0x3d30
        ST_PRED_LOCAL    1, 228   # 0x3d34
        MOV_P            R0, 0, R5, R0, R0   # 0x3d38
        ADDI             R3, R0, -1   # 0x3d3c
        SHL              R3, R4, R3, R0   # 0x3d40
        C_SHL            R4, R0   # 0x3d44
        ADDI             R4, R4, -1   # 0x3d46
        AND              R5, R14, R7, R0   # 0x3d4a
        MOVI48           R14, 8388607   # 0x3d4e
        MOVI48           R7, 2147483647   # 0x3d54
        MOVI48           R8, 8388608   # 0x3d5a
        C_OR             R8, R5   # 0x3d60
        C_AND            R4, R8   # 0x3d62
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3d64
        ST_PRED_LOCAL    1, 232   # 0x3d68
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3d6c
        SHR              R0, R8, R0, R0   # 0x3d70
        ANDI             R3, R0, 1   # 0x3d74
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3d78
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3d7c
        PAND             P0, 1, 0   # 0x3d80
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x3d82
        POR              P0, 1, 0   # 0x3d86
        PAND             P0, 2, 0   # 0x3d88
        ADDI             R1, R1, -127   # 0x3d8a
        SHLI             R2, R1, 23   # 0x3d8e
        C_OR             R2, R5   # 0x3d92
        LD_PRED_LOCAL    2, 228   # 0x3d94
        POR              P0, 1, 0   # 0x3d98
        ADDI_P           R0, 0, R0, 1   # 0x3d9a
        LD_PRED_LOCAL    1, 228   # 0x3d9e
        MOV_P            R0, 0, R9, R0, R0   # 0x3da2
        C_ADD            R2, R11   # 0x3da6
        MOVI48           R3, 4294967169   # 0x3da8
        SETP_LT_NP       P0, R0, R3, R1   # 0x3dae
        MOV_P            R0, 0, R2, R0, R0   # 0x3db2
        LD_LOCAL         R2, 168   # 0x3db6
        LD_LOCAL         R3, 24   # 0x3dba
        C_XOR            R2, R3   # 0x3dbe
        MOVI             R3, 127   # 0x3dc0
        SETP_LT_NP       P0, R0, R3, R12   # 0x3dc4
        MOVI             R8, 127   # 0x3dc8
        MOVI48           R12, 2139095040   # 0x3dcc
        MOV_P            R6, 0, R12, R0, R0   # 0x3dd2
        LD_LOCAL         R5, 12   # 0x3dd6
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3dda
        MOV_P            R6, 0, R9, R0, R0   # 0x3dde
        LD_LOCAL         R4, 20   # 0x3de2
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3de6
        MOV_P            R6, 1, R9, R0, R0   # 0x3dea
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3dee
        MOV_P            R6, 1, R12, R0, R0   # 0x3df2
        MOVI48           R3, 2147483648   # 0x3df6
        C_AND            R2, R3   # 0x3dfc
        MOVI48           R10, 2147483648   # 0x3dfe
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3e04
        C_MOV            R3, R4   # 0x3e08
        MOV_P            R6, 1, R12, R0, R0   # 0x3e0a
        OR               R4, R6, R2, R0   # 0x3e0e
        SEL              R2, 0, R7, R4, R0   # 0x3e12
        MOV_P            R4, 1, R2, R0, R0   # 0x3e16
        LD_LOCAL         R2, 172   # 0x3e1a
        LD_LOCAL         R6, 32   # 0x3e1e
        C_XOR            R2, R6   # 0x3e22
        SETP_LT_NP       P0, R0, R8, R1   # 0x3e24
        MOV_P            R0, 0, R12, R0, R0   # 0x3e28
        LD_LOCAL         R6, 16   # 0x3e2c
        SETP_EQ_NP       P0, R0, R6, R12   # 0x3e30
        MOV_P            R0, 0, R9, R0, R0   # 0x3e34
        LD_LOCAL         R8, 28   # 0x3e38
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x3e3c
        MOV_P            R0, 1, R9, R0, R0   # 0x3e40
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3e44
        MOV_P            R0, 1, R12, R0, R0   # 0x3e48
        AND              R1, R2, R10, R0   # 0x3e4c
        SETP_EQ_NP       P1, R0, R8, R12   # 0x3e50
        MOV_P            R0, 1, R12, R0, R0   # 0x3e54
        OR               R10, R0, R1, R0   # 0x3e58
        SEL              R0, 0, R7, R10, R0   # 0x3e5c
        MOV_P            R10, 1, R0, R0, R0   # 0x3e60
        OR               R0, R3, R5, R0   # 0x3e64
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e68
        MOV_P            R4, 0, R7, R0, R0   # 0x3e6c
        OR               R0, R8, R6, R0   # 0x3e70
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e74
        MOV_P            R10, 0, R7, R0, R0   # 0x3e78
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3e7c
        MOV_P            R4, 0, R7, R0, R0   # 0x3e80
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3e84
        MOV_P            R10, 0, R7, R0, R0   # 0x3e88
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3e8c
        MOV_P            R4, 0, R7, R0, R0   # 0x3e90
        SETP_LT_U_NP     P0, R0, R12, R8   # 0x3e94
        MOV_P            R10, 0, R7, R0, R0   # 0x3e98
        C_FADD           R10, R10   # 0x3e9c
        MOVI48           R0, 3212836864   # 0x3e9e
        C_FADD           R10, R0   # 0x3ea4
        C_FADD           R4, R4   # 0x3ea6
        MOVI48           R2, 1065353216   # 0x3ea8
        FSUB             R11, R2, R4, R0   # 0x3eae
        MOVI48           R0, 1056964608   # 0x3eb2
        C_FMUL           R11, R0   # 0x3eb8
        C_FMUL           R10, R0   # 0x3eba
        MOVI48           R6, 1056964608   # 0x3ebc
        FMUL             R0, R10, R10, R0   # 0x3ec2
        FFMA_F0          R1, R11, R11, R0   # 0x3ec6
        C_FADD           R1, R2   # 0x3eca
        FMUL             R0, R1, R13, R0   # 0x3ecc
        MOVI48           R8, 8388608   # 0x3ed0
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x3ed6
        SEL              R0, 0, R0, R1, R0   # 0x3eda
        MOVI             R2, 24   # 0x3ede
        SEL              R2, 0, R2, R9, R0   # 0x3ee2
        SHRI             R3, R0, 23   # 0x3ee6
        SUB              R2, R3, R2, R0   # 0x3eea
        C_AND            R0, R14   # 0x3eee
        ADDI             R2, R2, -127   # 0x3ef0
        ANDI             R3, R2, 1   # 0x3ef4
        SHLI             R3, R3, 23   # 0x3ef8
        C_OR             R0, R3   # 0x3efc
        MOVI48           R9, 1065353216   # 0x3efe
        C_ADD            R0, R9   # 0x3f04
        RSQRT_F32        R3, R0, R0, R0   # 0x3f06
        FMUL             R4, R0, R3, R0   # 0x3f0a
        C_FMUL           R3, R6   # 0x3f0e
        FNEG_F0          R5, R4, R0, R0   # 0x3f10
        FFMA_F0          R5, R5, R3, R6   # 0x3f14
        FFMA_ACC_F0      R4, R4, R5   # 0x3f18
        FNEG_F0          R6, R4, R0, R0   # 0x3f1a
        FFMA_ACC_F0      R0, R6, R4   # 0x3f1e
        FFMA_ACC_F0      R3, R3, R5   # 0x3f20
        FFMA_F0          R0, R0, R3, R4   # 0x3f22
        ANDI             R2, R2, 1022   # 0x3f26
        SHLI             R2, R2, 22   # 0x3f2a
        C_ADD            R0, R2   # 0x3f2e
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3f30
        MOV_P            R0, 0, R1, R0, R0   # 0x3f34
        AND              R2, R1, R7, R0   # 0x3f38
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3f3c
        MOV_P            R0, 0, R1, R0, R0   # 0x3f40
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3f44
        SEL              R1, 0, R7, R0, R0   # 0x3f48
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3f4c
        MOV_P            R0, 0, R1, R0, R0   # 0x3f50
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3f54
        MOV_P            R0, 0, R7, R0, R0   # 0x3f58
        AND              R1, R0, R7, R0   # 0x3f5c
        FMUL             R2, R1, R13, R0   # 0x3f60
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x3f64
        SEL              R3, 0, R2, R1, R0   # 0x3f68
        AND              R2, R3, R14, R0   # 0x3f6c
        OR               R4, R2, R9, R0   # 0x3f70
        RCP_F32          R5, R4, R0, R0   # 0x3f74
        FNEG_F0          R2, R4, R0, R0   # 0x3f78
        MOVI48           R8, 1065353216   # 0x3f7c
        FFMA_F0          R6, R2, R5, R8   # 0x3f82
        FFMA_ACC_F0      R5, R5, R6   # 0x3f86
        FFMA_F0          R6, R2, R5, R8   # 0x3f88
        FFMA_ACC_F0      R5, R5, R6   # 0x3f8c
        FFMA_F0          R6, R2, R5, R8   # 0x3f8e
        FFMA_ACC_F0      R5, R6, R5   # 0x3f92
        ADDI             R6, R5, -1   # 0x3f94
        FSUB             R7, R5, R6, R0   # 0x3f98
        MOVI48           R9, 1056964608   # 0x3f9c
        C_FMUL           R7, R9   # 0x3fa2
        FFMA_ACC_F0      R8, R2, R5   # 0x3fa4
        FFMA_F0          R4, R4, R7, R8   # 0x3fa6
        ANDI             R7, R5, 1   # 0x3faa
        SETP_NE_NPI      P1, R0, R7, 0   # 0x3fae
        SEL              R7, 1, R6, R5, R0   # 0x3fb2
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x3fb6
        SEL              R7, 2, R7, R5, R0   # 0x3fba
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3fbe
        MOV_P            R7, 2, R6, R0, R0   # 0x3fc2
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x3fc6
        SEL              R4, 2, R7, R5, R0   # 0x3fca
        ADDI             R6, R5, 1   # 0x3fce
        FSUB             R5, R6, R5, R0   # 0x3fd2
        MOVI48           R7, 1056964608   # 0x3fd6
        C_FMUL           R5, R7   # 0x3fdc
        SEL              R7, 1, R6, R4, R0   # 0x3fde
        FFMA_F0          R5, R2, R5, R8   # 0x3fe2
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3fe6
        SEL              R7, 1, R7, R4, R0   # 0x3fea
        MOVI             R9, 0   # 0x3fee
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x3ff2
        MOV_P            R7, 1, R6, R0, R0   # 0x3ff6
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x3ffa
        MOV_P            R4, 1, R7, R0, R0   # 0x3ffe
        SHRI             R3, R3, 23   # 0x4002
        MOVI             R6, 24   # 0x4006
        SEL              R5, 0, R6, R9, R0   # 0x400a
        SUB              R3, R5, R3, R0   # 0x400e
        SHRI             R5, R4, 23   # 0x4012
        C_ADD            R5, R3   # 0x4016
        MOVI48           R3, 4294967170   # 0x4018
        C_SUB            R3, R5   # 0x401e
        SETP_LT_NP       P0, R0, R6, R3   # 0x4020
        ST_PRED_LOCAL    1, 228   # 0x4024
        MOVI             R6, 24   # 0x4028
        MOV_P            R3, 0, R6, R0, R0   # 0x402c
        ADDI             R6, R3, -1   # 0x4030
        MOVI             R7, 1   # 0x4034
        SHL              R6, R7, R6, R0   # 0x4038
        C_SHL            R7, R3   # 0x403c
        AND              R8, R4, R14, R0   # 0x403e
        MOVI48           R9, 8388608   # 0x4042
        C_OR             R9, R8   # 0x4048
        SHR              R3, R9, R3, R0   # 0x404a
        ADDI             R7, R7, -1   # 0x404e
        C_AND            R7, R9   # 0x4052
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x4054
        ST_PRED_LOCAL    1, 232   # 0x4058
        MOVI48           R9, 2147483647   # 0x405c
        SETP_EQ_NP       P2, R0, R7, R6   # 0x4062
        SHLI             R6, R5, 23   # 0x4066
        C_OR             R6, R8   # 0x406a
        MOVI48           R7, 1065353216   # 0x406c
        ST_LOCAL         R7, 152   # 0x4072
        FFMA_F0          R2, R2, R4, R7   # 0x4076
        ANDI             R4, R3, 1   # 0x407a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x407e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4082
        PAND             P0, 1, 0   # 0x4086
        MOVI             R4, 0   # 0x4088
        SETP_LT_F_NP     P1, R0, R4, R2   # 0x408c
        POR              P0, 1, 0   # 0x4090
        PAND             P0, 2, 0   # 0x4092
        MOVI48           R2, 1065353216   # 0x4094
        C_ADD            R2, R6   # 0x409a
        LD_PRED_LOCAL    2, 228   # 0x409c
        POR              P0, 1, 0   # 0x40a0
        ADDI_P           R3, 0, R3, 1   # 0x40a2
        LD_PRED_LOCAL    1, 228   # 0x40a6
        MOV_P            R3, 0, R4, R0, R0   # 0x40aa
        MOVI             R6, 0   # 0x40ae
        MOVI48           R4, 4294967169   # 0x40b2
        SETP_LT_NP       P0, R0, R4, R5   # 0x40b8
        MOV_P            R3, 0, R2, R0, R0   # 0x40bc
        MOVI             R2, 127   # 0x40c0
        SETP_LT_NP       P0, R0, R2, R5   # 0x40c4
        MOV_P            R3, 0, R12, R0, R0   # 0x40c8
        SETP_EQ_NP       P0, R0, R1, R12   # 0x40cc
        MOV_P            R3, 0, R6, R0, R0   # 0x40d0
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x40d4
        MOV_P            R3, 0, R12, R0, R0   # 0x40d8
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x40dc
        MOVI48           R1, 2147483648   # 0x40e0
        C_AND            R0, R1   # 0x40e6
        C_OR             R0, R3   # 0x40e8
        MOV_P            R0, 0, R9, R0, R0   # 0x40ea
        MOVI48           R1, 1080452710   # 0x40ee
        ST_LOCAL         R1, 28   # 0x40f4
        C_FMUL           R11, R0   # 0x40f8
        ST_LOCAL         R11, 20   # 0x40fa
        C_FMUL           R10, R0   # 0x40fe
        ST_LOCAL         R10, 16   # 0x4100
        FNEG_F0          R2, R0, R0, R0   # 0x4104
        MOVI             R3, 0   # 0x4108
        MOVI             R4, 0   # 0x410c
        MOVI             R5, 0   # 0x4110
        MOVI             R0, 0   # 0x4114
        ST_LOCAL         R0, 32   # 0x4118
        ST_LOCAL         R0, 36   # 0x411c
        MOVI48           R0, 1065353216   # 0x4120
        ST_LOCAL         R0, 156   # 0x4126
        ST_LOCAL         R0, 160   # 0x412a
        MOVI             R0, 0   # 0x412e
        ST_LOCAL         R0, 120   # 0x4132
L4136:  ST_LOCAL         R2, 24   # 0x4136
        ST_LOCAL         R5, 136   # 0x413a
        ST_LOCAL         R4, 132   # 0x413e
        ST_LOCAL         R3, 128   # 0x4142
        FABS_F0          R3, R2, R0, R0   # 0x4146
        C_FMUL           R3, R13   # 0x414a
        C_AND            R2, R9   # 0x414c
        ST_LOCAL         R2, 104   # 0x414e
        MOVI48           R1, 8388608   # 0x4152
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x4158
        ST_PRED_LOCAL    1, 232   # 0x415c
        ST_LOCAL         R3, 140   # 0x4160
        SEL              R0, 0, R3, R2, R0   # 0x4164
        ST_LOCAL         R0, 44   # 0x4168
        MOVI48           R10, 8388607   # 0x416c
        C_AND            R0, R10   # 0x4172
        MOVI48           R6, 1065353216   # 0x4174
        C_OR             R0, R6   # 0x417a
        RCP_F32          R2, R0, R0, R0   # 0x417c
        FNEG_F0          R5, R0, R0, R0   # 0x4180
        FFMA_F0          R3, R5, R2, R6   # 0x4184
        FFMA_ACC_F0      R2, R2, R3   # 0x4188
        FFMA_F0          R3, R5, R2, R6   # 0x418a
        FFMA_ACC_F0      R2, R2, R3   # 0x418e
        FFMA_F0          R3, R5, R2, R6   # 0x4190
        FFMA_ACC_F0      R2, R3, R2   # 0x4194
        ADDI             R3, R2, -1   # 0x4196
        FSUB             R4, R2, R3, R0   # 0x419a
        MOVI48           R7, 1056964608   # 0x419e
        C_FMUL           R4, R7   # 0x41a4
        MOVI48           R8, 1056964608   # 0x41a6
        FFMA_F0          R7, R5, R2, R6   # 0x41ac
        MOVI48           R12, 1065353216   # 0x41b0
        FFMA_F0          R0, R0, R4, R7   # 0x41b6
        ANDI             R4, R2, 1   # 0x41ba
        SETP_NE_NPI      P0, R0, R4, 0   # 0x41be
        SEL              R4, 0, R3, R2, R0   # 0x41c2
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x41c6
        SEL              R4, 1, R4, R2, R0   # 0x41ca
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x41ce
        MOV_P            R4, 1, R3, R0, R0   # 0x41d2
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x41d6
        SEL              R6, 1, R4, R2, R0   # 0x41da
        ADDI             R0, R2, 1   # 0x41de
        FSUB             R2, R0, R2, R0   # 0x41e2
        SEL              R3, 0, R0, R6, R0   # 0x41e6
        C_FMUL           R2, R8   # 0x41ea
        MOVI48           R14, 1056964608   # 0x41ec
        FFMA_F0          R4, R5, R2, R7   # 0x41f2
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x41f6
        SEL              R2, 0, R3, R6, R0   # 0x41fa
        MOVI             R3, 0   # 0x41fe
        SETP_LT_F_NP     P0, R0, R3, R4   # 0x4202
        MOV_P            R2, 0, R0, R0, R0   # 0x4206
        LD_LOCAL         R0, 16   # 0x420a
        ST_LOCAL         R0, 16   # 0x420e
        FABS_F0          R3, R0, R0, R0   # 0x4212
        C_FMUL           R3, R13   # 0x4216
        AND              R4, R0, R9, R0   # 0x4218
        ST_LOCAL         R4, 112   # 0x421c
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x4220
        ST_PRED_LOCAL    1, 228   # 0x4224
        ST_LOCAL         R3, 148   # 0x4228
        SEL              R0, 0, R3, R4, R0   # 0x422c
        ST_LOCAL         R0, 40   # 0x4230
        C_AND            R0, R10   # 0x4234
        MOVI48           R4, 2147483647   # 0x4236
        OR               R9, R0, R12, R0   # 0x423c
        RCP_F32          R3, R9, R0, R0   # 0x4240
        FNEG_F0          R0, R9, R0, R0   # 0x4244
        ST_LOCAL         R0, 12   # 0x4248
        FFMA_F0          R8, R0, R3, R12   # 0x424c
        FFMA_ACC_F0      R3, R3, R8   # 0x4250
        FFMA_F0          R8, R0, R3, R12   # 0x4252
        FFMA_ACC_F0      R3, R3, R8   # 0x4256
        FFMA_F0          R8, R0, R3, R12   # 0x4258
        FFMA_ACC_F0      R3, R8, R3   # 0x425c
        ADDI             R10, R3, -1   # 0x425e
        FSUB             R11, R3, R10, R0   # 0x4262
        C_FMUL           R11, R14   # 0x4266
        FFMA_F0          R8, R0, R3, R12   # 0x4268
        FFMA_F0          R9, R9, R11, R8   # 0x426c
        ANDI             R11, R3, 1   # 0x4270
        SETP_NE_NPI      P1, R0, R11, 0   # 0x4274
        SEL              R11, 1, R10, R3, R0   # 0x4278
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x427c
        SEL              R12, 0, R11, R3, R0   # 0x4280
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4284
        MOV_P            R12, 0, R10, R0, R0   # 0x4288
        LD_LOCAL         R9, 20   # 0x428c
        ST_LOCAL         R9, 20   # 0x4290
        FABS_F0          R0, R9, R0, R0   # 0x4294
        C_FMUL           R0, R13   # 0x4298
        C_AND            R4, R9   # 0x429a
        ST_LOCAL         R4, 108   # 0x429c
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x42a0
        ST_PRED_LOCAL    1, 236   # 0x42a4
        ST_LOCAL         R0, 144   # 0x42a8
        SEL              R1, 0, R0, R4, R0   # 0x42ac
        ST_LOCAL         R1, 52   # 0x42b0
        MOVI48           R0, 8388607   # 0x42b4
        AND              R9, R1, R0, R0   # 0x42ba
        MOVI48           R4, 1065353216   # 0x42be
        OR               R14, R9, R4, R0   # 0x42c4
        RCP_F32          R9, R14, R0, R0   # 0x42c8
        FNEG_F0          R10, R14, R0, R0   # 0x42cc
        FFMA_F0          R13, R10, R9, R4   # 0x42d0
        FFMA_ACC_F0      R9, R9, R13   # 0x42d4
        FFMA_F0          R13, R10, R9, R4   # 0x42d6
        FFMA_ACC_F0      R9, R9, R13   # 0x42da
        FFMA_F0          R13, R10, R9, R4   # 0x42dc
        FFMA_F0          R13, R13, R9, R9   # 0x42e0
        ADDI             R1, R13, -1   # 0x42e4
        FSUB             R0, R13, R1, R0   # 0x42e8
        MOVI48           R9, 1056964608   # 0x42ec
        C_FMUL           R0, R9   # 0x42f2
        FFMA_F0          R9, R10, R13, R4   # 0x42f4
        FFMA_F0          R0, R14, R0, R9   # 0x42f8
        ANDI             R14, R13, 1   # 0x42fc
        SETP_NE_NPI      P0, R0, R14, 0   # 0x4300
        SEL              R14, 0, R1, R13, R0   # 0x4304
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x4308
        SEL              R11, 2, R14, R13, R0   # 0x430c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4310
        MOV_P            R11, 2, R1, R0, R0   # 0x4314
        MOVI             R14, 0   # 0x4318
        SETP_LT_F_NP     P2, R0, R14, R7   # 0x431c
        MOV_P            R6, 2, R2, R0, R0   # 0x4320
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x4324
        SEL              R7, 2, R12, R3, R0   # 0x4328
        ADDI             R0, R3, 1   # 0x432c
        FSUB             R1, R0, R3, R0   # 0x4330
        SEL              R2, 1, R0, R7, R0   # 0x4334
        MOVI48           R4, 1056964608   # 0x4338
        C_FMUL           R1, R4   # 0x433e
        LD_LOCAL         R3, 12   # 0x4340
        FFMA_F0          R1, R3, R1, R8   # 0x4344
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4348
        SEL              R2, 1, R2, R7, R0   # 0x434c
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x4350
        MOV_P            R2, 1, R0, R0, R0   # 0x4354
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x4358
        SEL              R12, 1, R11, R13, R0   # 0x435c
        ADDI             R0, R13, 1   # 0x4360
        FSUB             R1, R0, R13, R0   # 0x4364
        MOVI48           R13, 1266679808   # 0x4368
        C_FMUL           R1, R4   # 0x436e
        SEL              R3, 0, R0, R12, R0   # 0x4370
        FFMA_F0          R1, R10, R1, R9   # 0x4374
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x4378
        SEL              R3, 0, R3, R12, R0   # 0x437c
        MOVI             R4, 0   # 0x4380
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x4384
        MOV_P            R3, 0, R0, R0, R0   # 0x4388
        SETP_LT_F_NP     P0, R0, R4, R9   # 0x438c
        MOV_P            R12, 0, R3, R0, R0   # 0x4390
        SETP_LT_F_NP     P0, R0, R4, R8   # 0x4394
        MOV_P            R7, 0, R2, R0, R0   # 0x4398
        LD_LOCAL         R0, 44   # 0x439c
        SHRI             R0, R0, 23   # 0x43a0
        MOVI             R9, 0   # 0x43a4
        MOVI             R4, 24   # 0x43a8
        LD_PRED_LOCAL    1, 232   # 0x43ac
        SEL              R1, 0, R4, R9, R0   # 0x43b0
        SUB              R0, R1, R0, R0   # 0x43b4
        SHRI             R1, R6, 23   # 0x43b8
        ADD              R8, R1, R0, R0   # 0x43bc
        MOVI48           R0, 4294967170   # 0x43c0
        C_SUB            R0, R8   # 0x43c6
        SETP_LT_NP       P0, R0, R4, R0   # 0x43c8
        ST_PRED_LOCAL    1, 232   # 0x43cc
        MOV_P            R0, 0, R4, R0, R0   # 0x43d0
        MOVI             R14, 1   # 0x43d4
        SHL              R2, R14, R0, R0   # 0x43d8
        ADDI             R2, R2, -1   # 0x43dc
        MOVI48           R1, 1065353216   # 0x43e0
        FFMA_F0          R3, R5, R6, R1   # 0x43e6
        MOVI48           R1, 8388607   # 0x43ea
        AND              R5, R6, R1, R0   # 0x43f0
        MOVI48           R1, 8388608   # 0x43f4
        OR               R6, R5, R1, R0   # 0x43fa
        C_AND            R2, R6   # 0x43fe
        C_SHR            R6, R0   # 0x4400
        ADDI             R0, R0, -1   # 0x4402
        SHL              R0, R14, R0, R0   # 0x4406
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x440a
        ST_PRED_LOCAL    1, 240   # 0x440e
        SETP_EQ_NP       P1, R0, R2, R0   # 0x4412
        SHLI             R0, R8, 23   # 0x4416
        C_OR             R0, R5   # 0x441a
        ANDI             R2, R6, 1   # 0x441c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4420
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4424
        PAND             P0, 2, 0   # 0x4428
        MOVI             R1, 0   # 0x442a
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x442e
        POR              P0, 2, 0   # 0x4432
        PAND             P0, 1, 0   # 0x4434
        LD_PRED_LOCAL    2, 236   # 0x4436
        POR              P0, 1, 0   # 0x443a
        ADDI_P           R6, 0, R6, 1   # 0x443c
        LD_PRED_LOCAL    1, 232   # 0x4440
        MOV_P            R6, 0, R9, R0, R0   # 0x4444
        MOVI48           R1, 1065353216   # 0x4448
        C_ADD            R0, R1   # 0x444e
        MOVI48           R2, 4294967169   # 0x4450
        SETP_LT_NP       P0, R0, R2, R8   # 0x4456
        MOV_P            R6, 0, R0, R0, R0   # 0x445a
        LD_LOCAL         R0, 52   # 0x445e
        SHRI             R0, R0, 23   # 0x4462
        LD_PRED_LOCAL    1, 236   # 0x4466
        SEL              R2, 0, R4, R9, R0   # 0x446a
        SUB              R0, R2, R0, R0   # 0x446e
        SHRI             R2, R12, 23   # 0x4472
        ADD              R11, R2, R0, R0   # 0x4476
        MOVI48           R0, 4294967170   # 0x447a
        C_SUB            R0, R11   # 0x4480
        SETP_LT_NP       P0, R0, R4, R0   # 0x4482
        ST_PRED_LOCAL    1, 232   # 0x4486
        MOV_P            R0, 0, R4, R0, R0   # 0x448a
        SHL              R2, R14, R0, R0   # 0x448e
        ADDI             R2, R2, -1   # 0x4492
        FFMA_F0          R3, R10, R12, R1   # 0x4496
        MOVI48           R1, 8388607   # 0x449a
        AND              R10, R12, R1, R0   # 0x44a0
        MOVI48           R1, 8388608   # 0x44a4
        OR               R5, R10, R1, R0   # 0x44aa
        C_AND            R2, R5   # 0x44ae
        C_SHR            R5, R0   # 0x44b0
        ADDI             R0, R0, -1   # 0x44b2
        SHL              R0, R14, R0, R0   # 0x44b6
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x44ba
        ST_PRED_LOCAL    1, 236   # 0x44be
        SETP_EQ_NP       P2, R0, R2, R0   # 0x44c2
        SHLI             R0, R11, 23   # 0x44c6
        C_OR             R0, R10   # 0x44ca
        ANDI             R2, R5, 1   # 0x44cc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x44d0
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x44d4
        PAND             P0, 1, 0   # 0x44d8
        MOVI             R2, 0   # 0x44da
        SETP_LT_F_NP     P1, R0, R2, R3   # 0x44de
        POR              P0, 1, 0   # 0x44e2
        PAND             P0, 2, 0   # 0x44e4
        LD_PRED_LOCAL    2, 232   # 0x44e6
        POR              P0, 1, 0   # 0x44ea
        ADDI_P           R5, 0, R5, 1   # 0x44ec
        LD_PRED_LOCAL    1, 232   # 0x44f0
        MOV_P            R5, 0, R9, R0, R0   # 0x44f4
        MOVI48           R10, 1065353216   # 0x44f8
        C_ADD            R0, R10   # 0x44fe
        MOVI48           R2, 4294967169   # 0x4500
        SETP_LT_NP       P0, R0, R2, R11   # 0x4506
        MOV_P            R5, 0, R0, R0, R0   # 0x450a
        LD_LOCAL         R0, 40   # 0x450e
        SHRI             R0, R0, 23   # 0x4512
        LD_PRED_LOCAL    1, 228   # 0x4516
        SEL              R2, 0, R4, R9, R0   # 0x451a
        SUB              R0, R2, R0, R0   # 0x451e
        SHRI             R2, R7, 23   # 0x4522
        C_ADD            R2, R0   # 0x4526
        MOVI48           R0, 4294967170   # 0x4528
        SUB              R3, R0, R2, R0   # 0x452e
        SETP_LT_NP       P0, R0, R4, R3   # 0x4532
        ST_PRED_LOCAL    1, 228   # 0x4536
        MOV_P            R3, 0, R4, R0, R0   # 0x453a
        LD_LOCAL         R0, 12   # 0x453e
        FFMA_F0          R4, R0, R7, R10   # 0x4542
        MOVI48           R0, 8388607   # 0x4546
        C_AND            R7, R0   # 0x454c
        SHL              R0, R14, R3, R0   # 0x454e
        ADDI             R0, R0, -1   # 0x4552
        OR               R10, R7, R1, R0   # 0x4556
        AND              R12, R10, R0, R0   # 0x455a
        SHR              R0, R10, R3, R0   # 0x455e
        ADDI             R3, R3, -1   # 0x4562
        MOVI             R1, 1   # 0x4566
        ST_LOCAL         R1, 44   # 0x456a
        SHL              R3, R14, R3, R0   # 0x456e
        SETP_LT_U_NP     P0, R0, R3, R12   # 0x4572
        ST_PRED_LOCAL    1, 232   # 0x4576
        MOVI48           R1, 1065353216   # 0x457a
        SETP_EQ_NP       P0, R0, R12, R3   # 0x4580
        ST_PRED_LOCAL    1, 236   # 0x4584
        SHLI             R3, R2, 23   # 0x4588
        C_OR             R3, R7   # 0x458c
        ANDI             R7, R0, 1   # 0x458e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4592
        MOVI             R7, 0   # 0x4596
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x459a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x459e
        PAND             P0, 2, 0   # 0x45a2
        POR              P0, 1, 0   # 0x45a4
        LD_PRED_LOCAL    2, 232   # 0x45a6
        PAND             P0, 1, 0   # 0x45aa
        C_ADD            R3, R1   # 0x45ac
        LD_PRED_LOCAL    2, 228   # 0x45ae
        POR              P0, 1, 0   # 0x45b2
        ADDI_P           R0, 0, R0, 1   # 0x45b4
        LD_PRED_LOCAL    1, 228   # 0x45b8
        MOV_P            R0, 0, R9, R0, R0   # 0x45bc
        MOVI48           R1, 4294967169   # 0x45c0
        SETP_LT_NP       P0, R0, R1, R2   # 0x45c6
        MOV_P            R0, 0, R3, R0, R0   # 0x45ca
        MOVI             R1, 127   # 0x45ce
        SETP_LT_NP       P0, R0, R1, R8   # 0x45d2
        SETP_LT_NP       P1, R0, R1, R11   # 0x45d6
        MOVI48           R11, 8388607   # 0x45da
        SETP_LT_NP       P2, R0, R1, R2   # 0x45e0
        MOVI48           R1, 2139095040   # 0x45e4
        MOV_P            R0, 2, R1, R0, R0   # 0x45ea
        MOV_P            R5, 1, R1, R0, R0   # 0x45ee
        LD_LOCAL         R7, 108   # 0x45f2
        SETP_EQ_NP       P1, R0, R7, R1   # 0x45f6
        MOV_P            R5, 1, R9, R0, R0   # 0x45fa
        LD_LOCAL         R4, 112   # 0x45fe
        SETP_EQ_NP       P1, R0, R4, R1   # 0x4602
        MOV_P            R0, 1, R9, R0, R0   # 0x4606
        MOV_P            R6, 0, R1, R0, R0   # 0x460a
        LD_LOCAL         R3, 104   # 0x460e
        SETP_EQ_NP       P0, R0, R3, R1   # 0x4612
        MOV_P            R6, 0, R9, R0, R0   # 0x4616
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x461a
        MOV_P            R6, 0, R1, R0, R0   # 0x461e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4622
        MOV_P            R0, 0, R1, R0, R0   # 0x4626
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x462a
        C_MOV            R2, R7   # 0x462e
        MOV_P            R5, 0, R1, R0, R0   # 0x4630
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x4634
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x4638
        SETP_LT_U_NP     P2, R0, R1, R3   # 0x463c
        MOVI48           R1, 2147483648   # 0x4640
        LD_LOCAL         R2, 24   # 0x4646
        C_AND            R2, R1   # 0x464a
        LD_LOCAL         R3, 16   # 0x464c
        C_AND            R3, R1   # 0x4650
        LD_LOCAL         R4, 20   # 0x4652
        C_AND            R4, R1   # 0x4656
        C_OR             R4, R5   # 0x4658
        C_OR             R3, R0   # 0x465a
        C_OR             R2, R6   # 0x465c
        MOVI48           R0, 2147483647   # 0x465e
        MOV_P            R2, 2, R0, R0, R0   # 0x4664
        MOV_P            R3, 1, R0, R0, R0   # 0x4668
        MOV_P            R4, 0, R0, R0, R0   # 0x466c
        MOVI48           R1, 4294967295   # 0x4670
        MOVI48           R0, 4294967295   # 0x4676
        ST_LOCAL         R0, 40   # 0x467c
        ST_GLOBAL        R1, R15, 100   # 0x4680
        MOVI48           R0, 1900671690   # 0x4684
        ST_LOCAL         R0, 12   # 0x468a
        LD_LOCAL         R0, 28   # 0x468e
        FNEG_F0          R0, R0, R0, R0   # 0x4692
        ST_LOCAL         R2, 68   # 0x4696
        C_FMUL           R0, R2   # 0x469a
        ST_LOCAL         R0, 72   # 0x469c
        LD_LOCAL         R0, 32   # 0x46a0
        FNEG_F0          R0, R0, R0, R0   # 0x46a4
        ST_LOCAL         R4, 60   # 0x46a8
        C_FMUL           R0, R4   # 0x46ac
        ST_LOCAL         R0, 76   # 0x46ae
        LD_LOCAL         R0, 36   # 0x46b2
        FNEG_F0          R0, R0, R0, R0   # 0x46b6
        ST_LOCAL         R3, 64   # 0x46ba
        C_FMUL           R0, R3   # 0x46be
        ST_LOCAL         R0, 80   # 0x46c0
L46c4:  MOVI             R0, 32   # 0x46c4
        C_SUB            R0, R9   # 0x46c8
        MOVI48           R1, 321332815   # 0x46ca
        SHL              R0, R1, R0, R0   # 0x46d0
        MOVI48           R4, 642665631   # 0x46d4
        SHR              R2, R4, R9, R0   # 0x46da
        C_OR             R0, R2   # 0x46de
        ADDI             R2, R9, -32   # 0x46e0
        SHR              R2, R1, R2, R0   # 0x46e4
        SETP_LT_U_NPI    P0, R0, R9, 32   # 0x46e8
        MOV_P            R2, 0, R0, R0, R0   # 0x46ec
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x46f0
        MOV_P            R2, 0, R4, R0, R0   # 0x46f4
        ANDI             R0, R2, 1   # 0x46f8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x46fc
        BRA_PRED         4, L48a0   # 0x4700
        MOVI             R0, 2   # 0x4704
        LD_GLOBAL        R8, R0, 28   # 0x4708
        SHLI             R0, R9, 3   # 0x470c
        ADDI             R0, R0, 2816   # 0x4710
        LD_GLOBAL_IDX    R12, R8, R0, 0, 0   # 0x4714
        ADDI             R0, R9, 1   # 0x4718
        ST_LOCAL         R0, 52   # 0x471c
        MULI             R0, R0, 24   # 0x4720
        ADDI             R2, R0, 3328   # 0x4724
        LD_GLOBAL_IDX    R3, R8, R2, 0, 0   # 0x4728
        ADDI             R2, R0, 3340   # 0x472c
        LD_GLOBAL_IDX    R5, R8, R2, 0, 0   # 0x4730
        MULI             R11, R12, 24   # 0x4734
        ADDI             R2, R11, 3328   # 0x4738
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x473c
        ADDI             R7, R11, 3340   # 0x4740
        LD_GLOBAL_IDX    R7, R8, R7, 0, 0   # 0x4744
        LD_LOCAL         R1, 68   # 0x4748
        LD_LOCAL         R4, 72   # 0x474c
        FFMA_F0          R6, R7, R1, R4   # 0x4750
        ST_LOCAL         R6, 56   # 0x4754
        FFMA_F0          R2, R2, R1, R4   # 0x4758
        FFMA_F0          R13, R5, R1, R4   # 0x475c
        FFMA_F0          R14, R3, R1, R4   # 0x4760
        ADDI             R3, R11, 3320   # 0x4764
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x4768
        ADDI             R5, R0, 3320   # 0x476c
        LD_GLOBAL_IDX    R5, R8, R5, 0, 0   # 0x4770
        ADDI             R10, R0, 3332   # 0x4774
        LD_GLOBAL_IDX    R4, R8, R10, 0, 0   # 0x4778
        ADDI             R10, R11, 3332   # 0x477c
        LD_GLOBAL_IDX    R10, R8, R10, 0, 0   # 0x4780
        LD_LOCAL         R1, 64   # 0x4784
        LD_LOCAL         R6, 80   # 0x4788
        FFMA_F0          R10, R10, R1, R6   # 0x478c
        FFMA_F0          R4, R4, R1, R6   # 0x4790
        FFMA_F0          R5, R5, R1, R6   # 0x4794
        FFMA_F0          R3, R3, R1, R6   # 0x4798
        ADDI             R6, R0, 3336   # 0x479c
        ADDI             R0, R0, 3324   # 0x47a0
        LD_GLOBAL_IDX    R9, R8, R0, 0, 0   # 0x47a4
        LD_GLOBAL_IDX    R6, R8, R6, 0, 0   # 0x47a8
        ADDI             R0, R11, 3324   # 0x47ac
        LD_GLOBAL_IDX    R1, R8, R0, 0, 0   # 0x47b0
        ADDI             R11, R11, 3336   # 0x47b4
        LD_GLOBAL_IDX    R8, R8, R11, 0, 0   # 0x47b8
        LD_LOCAL         R7, 60   # 0x47bc
        LD_LOCAL         R0, 76   # 0x47c0
        FFMA_F0          R11, R8, R7, R0   # 0x47c4
        FFMA_F0          R8, R1, R7, R0   # 0x47c8
        FFMA_F0          R6, R6, R7, R0   # 0x47cc
        FFMA_F0          R1, R9, R7, R0   # 0x47d0
        FMAX             R7, R1, R6, R0   # 0x47d4
        C_FMIN           R1, R6   # 0x47d8
        FMAX             R0, R5, R4, R0   # 0x47da
        C_FMIN           R5, R4   # 0x47de
        FMAX             R6, R8, R11, R0   # 0x47e0
        FMAX             R4, R3, R10, R0   # 0x47e4
        C_FMIN           R4, R6   # 0x47e8
        C_FMAX           R5, R1   # 0x47ea
        C_FMIN           R0, R7   # 0x47ec
        FMIN             R1, R14, R13, R0   # 0x47ee
        C_FMAX           R14, R13   # 0x47f2
        LD_LOCAL         R9, 56   # 0x47f4
        FMAX             R6, R2, R9, R0   # 0x47f8
        LD_LOCAL         R7, 12   # 0x47fc
        C_FMIN           R6, R7   # 0x4800
        C_FMIN           R14, R7   # 0x4802
        C_FMIN           R14, R0   # 0x4804
        MOVI             R7, 0   # 0x4806
        C_FMAX           R1, R7   # 0x480a
        C_FMAX           R1, R5   # 0x480c
        C_FMIN           R6, R4   # 0x480e
        C_FMIN           R8, R11   # 0x4810
        MOVI48           R11, 8388607   # 0x4812
        C_FMIN           R3, R10   # 0x4818
        C_FMAX           R3, R8   # 0x481a
        C_FMIN           R2, R9   # 0x481c
        C_FMAX           R2, R7   # 0x481e
        C_FMAX           R2, R3   # 0x4820
        SETP_LE_F_NP     P1, R0, R2, R6   # 0x4822
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4826
        SETP_LE_F_NP     P2, R0, R1, R14   # 0x482a
        MOVI             R0, 0   # 0x482e
        ADDI_P           R0, 2, R0, 1   # 0x4832
        MOVI             R1, 0   # 0x4836
        ADDI_P           R1, 1, R1, 1   # 0x483a
        AND              R2, R1, R0, R0   # 0x483e
        SEL              R3, 0, R2, R7, R0   # 0x4842
        XORI             R4, R0, 1   # 0x4846
        C_OR             R3, R4   # 0x484a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x484c
        LD_LOCAL         R4, 52   # 0x4850
        SEL              R3, 0, R4, R12, R0   # 0x4854
        MOV_P            R12, 1, R4, R0, R0   # 0x4858
        MOVI48           R13, 1266679808   # 0x485c
        LD_LOCAL         R4, 44   # 0x4862
        ST_GLOBAL_IDX    R3, R15, R4, 1, 100   # 0x4866
        C_OR             R0, R1   # 0x486a
        XORI             R1, R0, 1   # 0x486c
        SUB              R1, R2, R1, R0   # 0x4870
        C_ADD            R4, R1   # 0x4874
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x4876
        ST_LOCAL         R4, 44   # 0x487a
        LD_GLOBAL_IDX    R0, R15, R4, 1, 100   # 0x487e
        MOV_P            R12, 0, R0, R0, R0   # 0x4882
        LD_LOCAL         R0, 48   # 0x4886
        C_ADDI           R0, 1   # 0x488a
        ST_LOCAL         R0, 48   # 0x488c
        SETP_NE_NPI      P0, R0, R12, -1   # 0x4890
        C_MOV            R9, R12   # 0x4894
        BRA_PRED         0, L46c4   # 0x4896
        MOVI48           R9, 4294967295   # 0x489a
L48a0:  SETP_EQ_NPI      P0, R0, R9, -1   # 0x48a0
        BRA_PRED         4, L48be   # 0x48a4
        MOVI48           R9, 4294967295   # 0x48a8
        MOVI48           R14, 8388608   # 0x48ae
        MOVI48           R10, 1065353216   # 0x48b4
        BRA              L4ad0   # 0x48ba
L48be:  MOVI48           R8, 2147483647   # 0x48be
        MOVI48           R14, 8388608   # 0x48c4
        MOVI48           R10, 1065353216   # 0x48ca
        MOVI             R7, 0   # 0x48d0
L48d4:  MOVI             R0, 32   # 0x48d4
        C_SUB            R0, R9   # 0x48d8
        MOVI48           R3, 321332815   # 0x48da
        SHL              R1, R3, R0, R0   # 0x48e0
        MOVI48           R5, 642665631   # 0x48e4
        SHR              R2, R5, R9, R0   # 0x48ea
        C_OR             R1, R2   # 0x48ee
        ADDI             R2, R9, -32   # 0x48f0
        C_SHR            R3, R2   # 0x48f4
        SETP_LT_U_NPI    P0, R0, R9, 32   # 0x48f6
        MOV_P            R3, 0, R1, R0, R0   # 0x48fa
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x48fe
        MOV_P            R3, 0, R5, R0, R0   # 0x4902
        ANDI             R1, R3, 1   # 0x4906
        SETP_NE_NPI      P0, R0, R1, 0   # 0x490a
        BRA_PRED         0, L4ad0   # 0x490e
        MOVI48           R3, 1826150832   # 0x4912
        SHL              R0, R3, R0, R0   # 0x4918
        MOVI48           R4, 3652301664   # 0x491c
        SHR              R1, R4, R9, R0   # 0x4922
        C_OR             R0, R1   # 0x4926
        SHR              R1, R3, R2, R0   # 0x4928
        SETP_LT_U_NPI    P0, R0, R9, 32   # 0x492c
        MOV_P            R1, 0, R0, R0, R0   # 0x4930
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x4934
        MOV_P            R1, 0, R4, R0, R0   # 0x4938
        MOVI             R0, 2   # 0x493c
        LD_GLOBAL        R2, R0, 28   # 0x4940
        C_SHLI           R9, 3   # 0x4944
        ADDI             R0, R9, 2820   # 0x4946
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x494a
        ADDI             R3, R9, 2816   # 0x494e
        LD_GLOBAL_IDX    R9, R2, R3, 0, 0   # 0x4952
        C_ANDI           R1, 1   # 0x4956
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4958
        BRA_PRED         4, L4aa8   # 0x495c
        ADD              R12, R9, R0, R0   # 0x4960
L4964:  MULI             R0, R9, 40   # 0x4964
        MOVI             R1, 2   # 0x4968
        LD_GLOBAL        R1, R1, 28   # 0x496c
        LD_GLOBAL_IDX    R2, R1, R0, 0, 4   # 0x4970
        LD_LOCAL         R3, 32   # 0x4974
        FSUB             R3, R3, R2, R0   # 0x4978
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x497c
        LD_LOCAL         R4, 36   # 0x4980
        FSUB             R4, R4, R2, R0   # 0x4984
        LD_LOCAL         R2, 16   # 0x4988
        FMUL             R2, R2, R4, R0   # 0x498c
        LD_LOCAL         R5, 20   # 0x4990
        FFMA_ACC_F0      R2, R3, R5   # 0x4994
        LD_GLOBAL_IDX    R5, R1, R0, 0, 8   # 0x4996
        LD_LOCAL         R6, 28   # 0x499a
        FSUB             R5, R6, R5, R0   # 0x499e
        LD_LOCAL         R6, 24   # 0x49a2
        FFMA_ACC_F0      R2, R5, R6   # 0x49a6
        C_FMUL           R4, R4   # 0x49a8
        FFMA_F0          R3, R3, R3, R4   # 0x49aa
        FFMA_ACC_F0      R3, R5, R5   # 0x49ae
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x49b0
        FNEG_F0          R1, R0, R0, R0   # 0x49b4
        FFMA_F0          R0, R0, R1, R3   # 0x49b8
        FNEG_F0          R0, R0, R0, R0   # 0x49bc
        FFMA_F0          R3, R2, R2, R0   # 0x49c0
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x49c4
        BRA_PRED         4, L4a9e   # 0x49c8
        SETP_LT_U_NP     P0, R0, R3, R14   # 0x49cc
        MOVI             R0, 24   # 0x49d0
        SEL              R0, 0, R0, R7, R0   # 0x49d4
        FMUL             R1, R3, R13, R0   # 0x49d8
        SEL              R1, 0, R1, R3, R0   # 0x49dc
        AND              R4, R1, R11, R0   # 0x49e0
        SHRI             R1, R1, 23   # 0x49e4
        SUB              R0, R1, R0, R0   # 0x49e8
        ADDI             R0, R0, -127   # 0x49ec
        ANDI             R1, R0, 1   # 0x49f0
        SHLI             R1, R1, 23   # 0x49f4
        C_OR             R1, R4   # 0x49f8
        C_ADD            R1, R10   # 0x49fa
        RSQRT_F32        R4, R1, R0, R0   # 0x49fc
        FMUL             R5, R1, R4, R0   # 0x4a00
        MOVI48           R7, 1056964608   # 0x4a04
        C_FMUL           R4, R7   # 0x4a0a
        FNEG_F0          R6, R5, R0, R0   # 0x4a0c
        FFMA_F0          R6, R6, R4, R7   # 0x4a10
        FFMA_ACC_F0      R5, R5, R6   # 0x4a14
        FNEG_F0          R7, R5, R0, R0   # 0x4a16
        FFMA_ACC_F0      R1, R7, R5   # 0x4a1a
        MOVI             R7, 0   # 0x4a1c
        FFMA_ACC_F0      R4, R4, R6   # 0x4a20
        FFMA_F0          R1, R1, R4, R5   # 0x4a22
        ANDI             R0, R0, 1022   # 0x4a26
        SHLI             R0, R0, 22   # 0x4a2a
        C_ADD            R0, R1   # 0x4a2e
        MOVI48           R5, 2139095040   # 0x4a30
        SETP_EQ_NP       P0, R0, R3, R5   # 0x4a36
        MOV_P            R0, 0, R3, R0, R0   # 0x4a3a
        AND              R1, R3, R8, R0   # 0x4a3e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4a42
        MOV_P            R0, 0, R3, R0, R0   # 0x4a46
        SETP_LT_NPI      P0, R0, R3, 0   # 0x4a4a
        SEL              R3, 0, R8, R0, R0   # 0x4a4e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4a52
        MOV_P            R0, 0, R3, R0, R0   # 0x4a56
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x4a5a
        MOV_P            R0, 0, R8, R0, R0   # 0x4a5e
        FNEG_F0          R1, R2, R0, R0   # 0x4a62
        FSUB             R2, R0, R2, R0   # 0x4a66
        FSUB             R0, R1, R0, R0   # 0x4a6a
        MOVI48           R3, 953267991   # 0x4a6e
        SETP_LE_F_NP     P0, R0, R0, R3   # 0x4a74
        MOV_P            R0, 0, R2, R0, R0   # 0x4a78
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x4a7c
        LD_LOCAL         R2, 12   # 0x4a80
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x4a84
        PAND             P0, 0, 1   # 0x4a88
        LD_LOCAL         R1, 40   # 0x4a8a
        MOV_P            R1, 0, R9, R0, R0   # 0x4a8e
        ST_LOCAL         R1, 40   # 0x4a92
        MOV_P            R2, 0, R0, R0, R0   # 0x4a96
        ST_LOCAL         R2, 12   # 0x4a9a
L4a9e:  C_ADDI           R9, 1   # 0x4a9e
        SETP_LT_NP       P0, R0, R9, R12   # 0x4aa0
        BRA_PRED         0, L4964   # 0x4aa4
L4aa8:  LD_LOCAL         R0, 48   # 0x4aa8
        C_ADDI           R0, 1   # 0x4aac
        ST_LOCAL         R0, 48   # 0x4aae
        LD_LOCAL         R0, 44   # 0x4ab2
        ADDI             R0, R0, -1   # 0x4ab6
        ST_LOCAL         R0, 44   # 0x4aba
        LD_GLOBAL_IDX    R9, R15, R0, 1, 100   # 0x4abe
        SETP_EQ_NPI      P0, R0, R9, -1   # 0x4ac2
        BRA_PRED         4, L48d4   # 0x4ac6
        MOVI48           R9, 4294967295   # 0x4aca
L4ad0:  SETP_NE_NPI      P0, R0, R9, -1   # 0x4ad0
        BRA_PRED         0, L46c4   # 0x4ad4
        LD_LOCAL         R0, 16   # 0x4ad8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4adc
        BRA_PRED         4, L4cc2   # 0x4ae0
        MOVI48           R0, 3212836864   # 0x4ae4
        LD_LOCAL         R1, 36   # 0x4aea
        FSUB             R4, R0, R1, R0   # 0x4aee
        ST_LOCAL         R4, 44   # 0x4af2
        LD_LOCAL         R12, 112   # 0x4af6
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x4afa
        ST_PRED_LOCAL    1, 228   # 0x4afe
        LD_LOCAL         R0, 148   # 0x4b02
        SEL              R0, 0, R0, R12, R0   # 0x4b06
        AND              R1, R0, R11, R0   # 0x4b0a
        OR               R6, R1, R10, R0   # 0x4b0e
        RCP_F32          R1, R6, R0, R0   # 0x4b12
        FNEG_F0          R2, R6, R0, R0   # 0x4b16
        FFMA_F0          R3, R2, R1, R10   # 0x4b1a
        FFMA_ACC_F0      R1, R1, R3   # 0x4b1e
        FABS_F0          R3, R4, R0, R0   # 0x4b20
        C_FMUL           R3, R13   # 0x4b24
        FFMA_F0          R5, R2, R1, R10   # 0x4b26
        FFMA_F0          R7, R1, R5, R1   # 0x4b2a
        MOVI48           R1, 2147483647   # 0x4b2e
        C_AND            R1, R4   # 0x4b34
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x4b36
        SEL              R5, 1, R3, R1, R0   # 0x4b3a
        AND              R3, R5, R11, R0   # 0x4b3e
        C_OR             R3, R10   # 0x4b42
        FMUL             R8, R3, R7, R0   # 0x4b44
        FFMA_F0          R9, R2, R8, R3   # 0x4b48
        FFMA_F0          R7, R9, R7, R8   # 0x4b4c
        ADDI             R8, R7, -1   # 0x4b50
        FSUB             R9, R7, R8, R0   # 0x4b54
        MOVI48           R4, 1056964608   # 0x4b58
        C_FMUL           R9, R4   # 0x4b5e
        FFMA_F0          R10, R2, R7, R3   # 0x4b60
        FFMA_F0          R6, R6, R9, R10   # 0x4b64
        ANDI             R9, R7, 1   # 0x4b68
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4b6c
        SEL              R9, 2, R8, R7, R0   # 0x4b70
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4b74
        SEL              R9, 0, R9, R7, R0   # 0x4b78
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4b7c
        MOV_P            R9, 0, R8, R0, R0   # 0x4b80
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4b84
        SEL              R6, 0, R9, R7, R0   # 0x4b88
        ADDI             R8, R7, 1   # 0x4b8c
        FSUB             R7, R8, R7, R0   # 0x4b90
        C_FMUL           R7, R4   # 0x4b94
        SEL              R9, 2, R8, R6, R0   # 0x4b96
        FFMA_F0          R7, R2, R7, R10   # 0x4b9a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4b9e
        SEL              R9, 0, R9, R6, R0   # 0x4ba2
        MOVI             R11, 0   # 0x4ba6
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4baa
        MOV_P            R9, 0, R8, R0, R0   # 0x4bae
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4bb2
        MOV_P            R6, 0, R9, R0, R0   # 0x4bb6
        SHRI             R7, R0, 23   # 0x4bba
        MOVI             R0, 0   # 0x4bbe
        MOVI             R4, 24   # 0x4bc2
        LD_PRED_LOCAL    1, 228   # 0x4bc6
        SEL              R8, 0, R4, R0, R0   # 0x4bca
        SUB              R7, R8, R7, R0   # 0x4bce
        SHRI             R5, R5, 23   # 0x4bd2
        SEL              R8, 1, R4, R0, R0   # 0x4bd6
        C_SUB            R5, R8   # 0x4bda
        C_ADD            R5, R7   # 0x4bdc
        SHRI             R7, R6, 23   # 0x4bde
        C_ADD            R5, R7   # 0x4be2
        MOVI             R9, 1   # 0x4be4
        SUB              R7, R9, R5, R0   # 0x4be8
        SETP_LT_NP       P0, R0, R4, R7   # 0x4bec
        ST_PRED_LOCAL    1, 228   # 0x4bf0
        MOV_P            R7, 0, R4, R0, R0   # 0x4bf4
        FFMA_ACC_F0      R3, R2, R6   # 0x4bf8
        MOVI48           R2, 8388607   # 0x4bfa
        C_AND            R6, R2   # 0x4c00
        ADDI             R2, R7, -1   # 0x4c02
        SHL              R2, R9, R2, R0   # 0x4c06
        SHL              R8, R9, R7, R0   # 0x4c0a
        ADDI             R8, R8, -1   # 0x4c0e
        OR               R9, R6, R14, R0   # 0x4c12
        C_AND            R8, R9   # 0x4c16
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x4c18
        ST_PRED_LOCAL    1, 232   # 0x4c1c
        MOVI48           R10, 1065353216   # 0x4c20
        SETP_EQ_NP       P0, R0, R8, R2   # 0x4c26
        ST_PRED_LOCAL    1, 236   # 0x4c2a
        SHR              R2, R9, R7, R0   # 0x4c2e
        ANDI             R7, R2, 1   # 0x4c32
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4c36
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x4c3a
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4c3e
        PAND             P0, 2, 0   # 0x4c42
        POR              P0, 1, 0   # 0x4c44
        LD_PRED_LOCAL    2, 232   # 0x4c46
        PAND             P0, 1, 0   # 0x4c4a
        ADDI             R3, R5, -127   # 0x4c4c
        SHLI             R5, R3, 23   # 0x4c50
        C_OR             R5, R6   # 0x4c54
        LD_PRED_LOCAL    2, 228   # 0x4c56
        POR              P0, 1, 0   # 0x4c5a
        C_ADD            R5, R10   # 0x4c5c
        ADDI_P           R2, 0, R2, 1   # 0x4c5e
        LD_PRED_LOCAL    1, 228   # 0x4c62
        MOV_P            R2, 0, R0, R0, R0   # 0x4c66
        MOVI48           R4, 4294967169   # 0x4c6a
        SETP_LT_NP       P0, R0, R4, R3   # 0x4c70
        MOV_P            R2, 0, R5, R0, R0   # 0x4c74
        LD_LOCAL         R4, 16   # 0x4c78
        LD_LOCAL         R5, 44   # 0x4c7c
        C_XOR            R4, R5   # 0x4c80
        MOVI48           R5, 2147483648   # 0x4c82
        C_AND            R4, R5   # 0x4c88
        MOVI             R5, 127   # 0x4c8a
        SETP_LT_NP       P0, R0, R5, R3   # 0x4c8e
        MOVI48           R5, 2139095040   # 0x4c92
        MOV_P            R2, 0, R5, R0, R0   # 0x4c98
        SETP_EQ_NP       P0, R0, R12, R5   # 0x4c9c
        MOV_P            R2, 0, R0, R0, R0   # 0x4ca0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4ca4
        MOV_P            R2, 1, R0, R0, R0   # 0x4ca8
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4cac
        MOV_P            R2, 1, R5, R0, R0   # 0x4cb0
        SETP_EQ_NP       P1, R0, R1, R5   # 0x4cb4
        MOV_P            R2, 1, R5, R0, R0   # 0x4cb8
        C_OR             R2, R4   # 0x4cbc
        BRA              L4e92   # 0x4cbe
L4cc2:  LD_LOCAL         R12, 112   # 0x4cc2
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x4cc6
        ST_PRED_LOCAL    1, 228   # 0x4cca
        LD_LOCAL         R0, 148   # 0x4cce
        SEL              R0, 0, R0, R12, R0   # 0x4cd2
        AND              R1, R0, R11, R0   # 0x4cd6
        OR               R6, R1, R10, R0   # 0x4cda
        RCP_F32          R1, R6, R0, R0   # 0x4cde
        FNEG_F0          R2, R6, R0, R0   # 0x4ce2
        FFMA_F0          R3, R2, R1, R10   # 0x4ce6
        FFMA_ACC_F0      R1, R1, R3   # 0x4cea
        LD_LOCAL         R3, 36   # 0x4cec
        FSUB             R4, R10, R3, R0   # 0x4cf0
        ST_LOCAL         R4, 44   # 0x4cf4
        FABS_F0          R3, R4, R0, R0   # 0x4cf8
        C_FMUL           R3, R13   # 0x4cfc
        FFMA_F0          R5, R2, R1, R10   # 0x4cfe
        FFMA_F0          R7, R1, R5, R1   # 0x4d02
        MOVI48           R1, 2147483647   # 0x4d06
        C_AND            R1, R4   # 0x4d0c
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x4d0e
        SEL              R5, 1, R3, R1, R0   # 0x4d12
        AND              R3, R5, R11, R0   # 0x4d16
        C_OR             R3, R10   # 0x4d1a
        FMUL             R8, R3, R7, R0   # 0x4d1c
        FFMA_F0          R9, R2, R8, R3   # 0x4d20
        FFMA_F0          R7, R9, R7, R8   # 0x4d24
        ADDI             R8, R7, -1   # 0x4d28
        FSUB             R9, R7, R8, R0   # 0x4d2c
        MOVI48           R4, 1056964608   # 0x4d30
        C_FMUL           R9, R4   # 0x4d36
        FFMA_F0          R10, R2, R7, R3   # 0x4d38
        FFMA_F0          R6, R6, R9, R10   # 0x4d3c
        ANDI             R9, R7, 1   # 0x4d40
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4d44
        SEL              R9, 2, R8, R7, R0   # 0x4d48
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4d4c
        SEL              R9, 0, R9, R7, R0   # 0x4d50
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4d54
        MOV_P            R9, 0, R8, R0, R0   # 0x4d58
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4d5c
        SEL              R6, 0, R9, R7, R0   # 0x4d60
        ADDI             R8, R7, 1   # 0x4d64
        FSUB             R7, R8, R7, R0   # 0x4d68
        C_FMUL           R7, R4   # 0x4d6c
        SEL              R9, 2, R8, R6, R0   # 0x4d6e
        FFMA_F0          R7, R2, R7, R10   # 0x4d72
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4d76
        SEL              R9, 0, R9, R6, R0   # 0x4d7a
        MOVI             R11, 0   # 0x4d7e
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4d82
        MOV_P            R9, 0, R8, R0, R0   # 0x4d86
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4d8a
        MOV_P            R6, 0, R9, R0, R0   # 0x4d8e
        SHRI             R0, R0, 23   # 0x4d92
        MOVI             R4, 24   # 0x4d96
        LD_PRED_LOCAL    1, 228   # 0x4d9a
        SEL              R7, 0, R4, R11, R0   # 0x4d9e
        SUB              R0, R7, R0, R0   # 0x4da2
        SHRI             R5, R5, 23   # 0x4da6
        SEL              R7, 1, R4, R11, R0   # 0x4daa
        C_SUB            R5, R7   # 0x4dae
        C_ADD            R0, R5   # 0x4db0
        SHRI             R5, R6, 23   # 0x4db2
        C_ADD            R5, R0   # 0x4db6
        MOVI             R0, 1   # 0x4db8
        SUB              R7, R0, R5, R0   # 0x4dbc
        SETP_LT_NP       P0, R0, R4, R7   # 0x4dc0
        ST_PRED_LOCAL    1, 228   # 0x4dc4
        MOV_P            R7, 0, R4, R0, R0   # 0x4dc8
        FFMA_ACC_F0      R3, R2, R6   # 0x4dcc
        MOVI48           R2, 8388607   # 0x4dce
        C_AND            R6, R2   # 0x4dd4
        ADDI             R2, R7, -1   # 0x4dd6
        SHL              R2, R0, R2, R0   # 0x4dda
        SHL              R8, R0, R7, R0   # 0x4dde
        ADDI             R8, R8, -1   # 0x4de2
        OR               R9, R6, R14, R0   # 0x4de6
        C_AND            R8, R9   # 0x4dea
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x4dec
        ST_PRED_LOCAL    1, 232   # 0x4df0
        MOVI48           R10, 1065353216   # 0x4df4
        SETP_EQ_NP       P0, R0, R8, R2   # 0x4dfa
        ST_PRED_LOCAL    1, 236   # 0x4dfe
        SHR              R2, R9, R7, R0   # 0x4e02
        ANDI             R7, R2, 1   # 0x4e06
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4e0a
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x4e0e
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4e12
        PAND             P0, 2, 0   # 0x4e16
        POR              P0, 1, 0   # 0x4e18
        LD_PRED_LOCAL    2, 232   # 0x4e1a
        PAND             P0, 1, 0   # 0x4e1e
        ADDI             R3, R5, -127   # 0x4e20
        SHLI             R5, R3, 23   # 0x4e24
        C_OR             R5, R6   # 0x4e28
        LD_PRED_LOCAL    2, 228   # 0x4e2a
        POR              P0, 1, 0   # 0x4e2e
        C_ADD            R5, R10   # 0x4e30
        ADDI_P           R2, 0, R2, 1   # 0x4e32
        LD_PRED_LOCAL    1, 228   # 0x4e36
        MOV_P            R2, 0, R11, R0, R0   # 0x4e3a
        MOVI48           R4, 4294967169   # 0x4e3e
        SETP_LT_NP       P0, R0, R4, R3   # 0x4e44
        MOV_P            R2, 0, R5, R0, R0   # 0x4e48
        MOVI             R4, 127   # 0x4e4c
        SETP_LT_NP       P0, R0, R4, R3   # 0x4e50
        MOVI48           R5, 2139095040   # 0x4e54
        MOV_P            R2, 0, R5, R0, R0   # 0x4e5a
        SETP_EQ_NP       P0, R0, R12, R5   # 0x4e5e
        MOV_P            R2, 0, R11, R0, R0   # 0x4e62
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4e66
        MOV_P            R2, 1, R11, R0, R0   # 0x4e6a
        LD_LOCAL         R3, 16   # 0x4e6e
        LD_LOCAL         R4, 44   # 0x4e72
        C_XOR            R3, R4   # 0x4e76
        MOVI48           R4, 2147483648   # 0x4e78
        C_AND            R3, R4   # 0x4e7e
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4e80
        MOV_P            R2, 1, R5, R0, R0   # 0x4e84
        SETP_EQ_NP       P1, R0, R1, R5   # 0x4e88
        MOV_P            R2, 1, R5, R0, R0   # 0x4e8c
        C_OR             R2, R3   # 0x4e90
L4e92:  MOVI48           R3, 2147483647   # 0x4e92
        SEL              R3, 0, R3, R2, R0   # 0x4e98
        MOV_P            R2, 1, R3, R0, R0   # 0x4e9c
        OR               R3, R1, R12, R0   # 0x4ea0
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x4ea4
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x4ea8
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x4eac
        MOVI48           R1, 2147483647   # 0x4eb0
        MOV_P            R2, 2, R1, R0, R0   # 0x4eb6
        MOV_P            R2, 1, R1, R0, R0   # 0x4eba
        MOV_P            R2, 0, R1, R0, R0   # 0x4ebe
        MOVI48           R3, 4294967295   # 0x4ec2
        LD_LOCAL         R1, 12   # 0x4ec8
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4ecc
        BRA_PRED         4, L4eda   # 0x4ed0
        ST_LOCAL         R2, 12   # 0x4ed4
        C_MOV            R3, R0   # 0x4ed8
L4eda:  ST_LOCAL         R3, 44   # 0x4eda
        LD_LOCAL         R0, 20   # 0x4ede
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4ee2
        BRA_PRED         4, L5102   # 0x4ee6
        MOVI48           R0, 3212836864   # 0x4eea
        LD_LOCAL         R1, 32   # 0x4ef0
        FSUB             R8, R0, R1, R0   # 0x4ef4
        ST_LOCAL         R8, 52   # 0x4ef8
        LD_LOCAL         R12, 108   # 0x4efc
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x4f00
        ST_PRED_LOCAL    1, 228   # 0x4f04
        LD_LOCAL         R0, 144   # 0x4f08
        SEL              R3, 0, R0, R12, R0   # 0x4f0c
        MOVI48           R0, 8388607   # 0x4f10
        AND              R1, R3, R0, R0   # 0x4f16
        OR               R6, R1, R10, R0   # 0x4f1a
        RCP_F32          R1, R6, R0, R0   # 0x4f1e
        FNEG_F0          R2, R6, R0, R0   # 0x4f22
        FFMA_F0          R4, R2, R1, R10   # 0x4f26
        FFMA_ACC_F0      R1, R1, R4   # 0x4f2a
        FABS_F0          R4, R8, R0, R0   # 0x4f2c
        C_FMUL           R4, R13   # 0x4f30
        FFMA_F0          R5, R2, R1, R10   # 0x4f32
        FFMA_F0          R7, R1, R5, R1   # 0x4f36
        MOVI48           R1, 2147483647   # 0x4f3a
        C_AND            R1, R8   # 0x4f40
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x4f42
        SEL              R5, 1, R4, R1, R0   # 0x4f46
        AND              R4, R5, R0, R0   # 0x4f4a
        C_OR             R4, R10   # 0x4f4e
        FMUL             R8, R4, R7, R0   # 0x4f50
        FFMA_F0          R9, R2, R8, R4   # 0x4f54
        FFMA_F0          R7, R9, R7, R8   # 0x4f58
        ADDI             R8, R7, -1   # 0x4f5c
        FSUB             R9, R7, R8, R0   # 0x4f60
        MOVI48           R0, 1056964608   # 0x4f64
        C_FMUL           R9, R0   # 0x4f6a
        FFMA_F0          R10, R2, R7, R4   # 0x4f6c
        FFMA_F0          R6, R6, R9, R10   # 0x4f70
        ANDI             R9, R7, 1   # 0x4f74
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4f78
        SEL              R9, 2, R8, R7, R0   # 0x4f7c
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4f80
        SEL              R9, 0, R9, R7, R0   # 0x4f84
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4f88
        MOV_P            R9, 0, R8, R0, R0   # 0x4f8c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4f90
        SEL              R6, 0, R9, R7, R0   # 0x4f94
        ADDI             R8, R7, 1   # 0x4f98
        FSUB             R7, R8, R7, R0   # 0x4f9c
        C_FMUL           R7, R0   # 0x4fa0
        SEL              R9, 2, R8, R6, R0   # 0x4fa2
        FFMA_F0          R7, R2, R7, R10   # 0x4fa6
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4faa
        SEL              R9, 0, R9, R6, R0   # 0x4fae
        MOVI             R11, 0   # 0x4fb2
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4fb6
        MOV_P            R9, 0, R8, R0, R0   # 0x4fba
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4fbe
        MOVI48           R10, 1065353216   # 0x4fc2
        MOV_P            R6, 0, R9, R0, R0   # 0x4fc8
        SHRI             R3, R3, 23   # 0x4fcc
        MOVI             R0, 24   # 0x4fd0
        LD_PRED_LOCAL    1, 228   # 0x4fd4
        SEL              R7, 0, R0, R11, R0   # 0x4fd8
        SUB              R3, R7, R3, R0   # 0x4fdc
        SHRI             R5, R5, 23   # 0x4fe0
        SEL              R7, 1, R0, R11, R0   # 0x4fe4
        MOVI48           R11, 8388607   # 0x4fe8
        C_SUB            R5, R7   # 0x4fee
        C_ADD            R3, R5   # 0x4ff0
        SHRI             R5, R6, 23   # 0x4ff2
        C_ADD            R3, R5   # 0x4ff6
        MOVI             R8, 1   # 0x4ff8
        SUB              R5, R8, R3, R0   # 0x4ffc
        SETP_LT_NP       P0, R0, R0, R5   # 0x5000
        ST_PRED_LOCAL    1, 228   # 0x5004
        MOV_P            R5, 0, R0, R0, R0   # 0x5008
        FFMA_ACC_F0      R4, R2, R6   # 0x500c
        C_AND            R6, R11   # 0x500e
        ADDI             R2, R5, -1   # 0x5010
        SHL              R2, R8, R2, R0   # 0x5014
        SHL              R7, R8, R5, R0   # 0x5018
        ADDI             R7, R7, -1   # 0x501c
        OR               R8, R6, R14, R0   # 0x5020
        C_AND            R7, R8   # 0x5024
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x5026
        ST_PRED_LOCAL    1, 232   # 0x502a
        SETP_EQ_NP       P0, R0, R7, R2   # 0x502e
        ST_PRED_LOCAL    1, 236   # 0x5032
        MOVI             R7, 0   # 0x5036
        SHR              R2, R8, R5, R0   # 0x503a
        ANDI             R5, R2, 1   # 0x503e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5042
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5046
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x504a
        PAND             P0, 2, 0   # 0x504e
        POR              P0, 1, 0   # 0x5050
        LD_PRED_LOCAL    2, 232   # 0x5052
        PAND             P0, 1, 0   # 0x5056
        ADDI             R3, R3, -127   # 0x5058
        SHLI             R4, R3, 23   # 0x505c
        C_OR             R4, R6   # 0x5060
        LD_PRED_LOCAL    2, 228   # 0x5062
        POR              P0, 1, 0   # 0x5066
        C_ADD            R4, R10   # 0x5068
        ADDI_P           R2, 0, R2, 1   # 0x506a
        LD_PRED_LOCAL    1, 228   # 0x506e
        MOV_P            R2, 0, R7, R0, R0   # 0x5072
        MOVI48           R0, 4294967169   # 0x5076
        SETP_LT_NP       P0, R0, R0, R3   # 0x507c
        MOV_P            R2, 0, R4, R0, R0   # 0x5080
        MOVI             R0, 127   # 0x5084
        SETP_LT_NP       P0, R0, R0, R3   # 0x5088
        MOVI48           R4, 2139095040   # 0x508c
        MOV_P            R2, 0, R4, R0, R0   # 0x5092
        SETP_EQ_NP       P0, R0, R12, R4   # 0x5096
        MOV_P            R2, 0, R7, R0, R0   # 0x509a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x509e
        MOV_P            R2, 1, R7, R0, R0   # 0x50a2
        LD_LOCAL         R0, 20   # 0x50a6
        LD_LOCAL         R3, 52   # 0x50aa
        C_XOR            R0, R3   # 0x50ae
        MOVI48           R3, 2147483648   # 0x50b0
        C_AND            R0, R3   # 0x50b6
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x50b8
        MOV_P            R2, 1, R4, R0, R0   # 0x50bc
        SETP_EQ_NP       P1, R0, R1, R4   # 0x50c0
        MOV_P            R2, 1, R4, R0, R0   # 0x50c4
        C_OR             R2, R0   # 0x50c8
        MOVI48           R0, 2147483647   # 0x50ca
        SEL              R0, 0, R0, R2, R0   # 0x50d0
        MOV_P            R2, 1, R0, R0, R0   # 0x50d4
        OR               R0, R1, R12, R0   # 0x50d8
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x50dc
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x50e0
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x50e4
        MOVI48           R0, 2147483647   # 0x50e8
        MOV_P            R2, 2, R0, R0, R0   # 0x50ee
        MOV_P            R2, 1, R0, R0, R0   # 0x50f2
        MOV_P            R2, 0, R0, R0, R0   # 0x50f6
        MOVI             R0, 2   # 0x50fa
        BRA              L5310   # 0x50fe
L5102:  LD_LOCAL         R12, 108   # 0x5102
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x5106
        ST_PRED_LOCAL    1, 228   # 0x510a
        LD_LOCAL         R0, 144   # 0x510e
        SEL              R3, 0, R0, R12, R0   # 0x5112
        MOVI48           R8, 8388607   # 0x5116
        AND              R0, R3, R8, R0   # 0x511c
        OR               R6, R0, R10, R0   # 0x5120
        RCP_F32          R0, R6, R0, R0   # 0x5124
        FNEG_F0          R2, R6, R0, R0   # 0x5128
        FFMA_F0          R1, R2, R0, R10   # 0x512c
        FFMA_ACC_F0      R0, R0, R1   # 0x5130
        LD_LOCAL         R1, 32   # 0x5132
        FSUB             R1, R10, R1, R0   # 0x5136
        ST_LOCAL         R1, 52   # 0x513a
        FABS_F0          R4, R1, R0, R0   # 0x513e
        C_FMUL           R4, R13   # 0x5142
        FFMA_F0          R5, R2, R0, R10   # 0x5144
        FFMA_F0          R7, R0, R5, R0   # 0x5148
        MOVI48           R0, 2147483647   # 0x514c
        C_AND            R0, R1   # 0x5152
        SETP_LT_U_NP     P1, R0, R0, R14   # 0x5154
        SEL              R5, 1, R4, R0, R0   # 0x5158
        AND              R4, R5, R8, R0   # 0x515c
        C_OR             R4, R10   # 0x5160
        FMUL             R8, R4, R7, R0   # 0x5162
        FFMA_F0          R9, R2, R8, R4   # 0x5166
        FFMA_F0          R7, R9, R7, R8   # 0x516a
        ADDI             R8, R7, -1   # 0x516e
        FSUB             R9, R7, R8, R0   # 0x5172
        MOVI48           R1, 1056964608   # 0x5176
        C_FMUL           R9, R1   # 0x517c
        FFMA_F0          R10, R2, R7, R4   # 0x517e
        FFMA_F0          R6, R6, R9, R10   # 0x5182
        ANDI             R9, R7, 1   # 0x5186
        SETP_NE_NPI      P2, R0, R9, 0   # 0x518a
        SEL              R9, 2, R8, R7, R0   # 0x518e
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x5192
        SEL              R9, 0, R9, R7, R0   # 0x5196
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x519a
        MOV_P            R9, 0, R8, R0, R0   # 0x519e
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x51a2
        SEL              R6, 0, R9, R7, R0   # 0x51a6
        ADDI             R8, R7, 1   # 0x51aa
        FSUB             R7, R8, R7, R0   # 0x51ae
        C_FMUL           R7, R1   # 0x51b2
        SEL              R9, 2, R8, R6, R0   # 0x51b4
        FFMA_F0          R7, R2, R7, R10   # 0x51b8
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x51bc
        SEL              R9, 0, R9, R6, R0   # 0x51c0
        MOVI             R11, 0   # 0x51c4
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x51c8
        MOV_P            R9, 0, R8, R0, R0   # 0x51cc
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x51d0
        MOVI48           R10, 1065353216   # 0x51d4
        MOV_P            R6, 0, R9, R0, R0   # 0x51da
        SHRI             R3, R3, 23   # 0x51de
        MOVI             R1, 24   # 0x51e2
        LD_PRED_LOCAL    1, 228   # 0x51e6
        SEL              R7, 0, R1, R11, R0   # 0x51ea
        SUB              R3, R7, R3, R0   # 0x51ee
        SHRI             R5, R5, 23   # 0x51f2
        SEL              R7, 1, R1, R11, R0   # 0x51f6
        MOVI48           R11, 8388607   # 0x51fa
        C_SUB            R5, R7   # 0x5200
        C_ADD            R3, R5   # 0x5202
        SHRI             R5, R6, 23   # 0x5204
        C_ADD            R3, R5   # 0x5208
        MOVI             R8, 1   # 0x520a
        SUB              R5, R8, R3, R0   # 0x520e
        SETP_LT_NP       P0, R0, R1, R5   # 0x5212
        ST_PRED_LOCAL    1, 228   # 0x5216
        MOV_P            R5, 0, R1, R0, R0   # 0x521a
        FFMA_ACC_F0      R4, R2, R6   # 0x521e
        C_AND            R6, R11   # 0x5220
        ADDI             R2, R5, -1   # 0x5222
        SHL              R2, R8, R2, R0   # 0x5226
        SHL              R7, R8, R5, R0   # 0x522a
        ADDI             R7, R7, -1   # 0x522e
        OR               R8, R6, R14, R0   # 0x5232
        C_AND            R7, R8   # 0x5236
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x5238
        ST_PRED_LOCAL    1, 232   # 0x523c
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5240
        ST_PRED_LOCAL    1, 236   # 0x5244
        MOVI             R7, 0   # 0x5248
        SHR              R2, R8, R5, R0   # 0x524c
        ANDI             R5, R2, 1   # 0x5250
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5254
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5258
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x525c
        PAND             P0, 2, 0   # 0x5260
        POR              P0, 1, 0   # 0x5262
        LD_PRED_LOCAL    2, 232   # 0x5264
        PAND             P0, 1, 0   # 0x5268
        ADDI             R3, R3, -127   # 0x526a
        SHLI             R4, R3, 23   # 0x526e
        C_OR             R4, R6   # 0x5272
        LD_PRED_LOCAL    2, 228   # 0x5274
        POR              P0, 1, 0   # 0x5278
        C_ADD            R4, R10   # 0x527a
        ADDI_P           R2, 0, R2, 1   # 0x527c
        LD_PRED_LOCAL    1, 228   # 0x5280
        MOV_P            R2, 0, R7, R0, R0   # 0x5284
        MOVI48           R1, 4294967169   # 0x5288
        SETP_LT_NP       P0, R0, R1, R3   # 0x528e
        MOV_P            R2, 0, R4, R0, R0   # 0x5292
        MOVI             R1, 127   # 0x5296
        SETP_LT_NP       P0, R0, R1, R3   # 0x529a
        MOVI48           R4, 2139095040   # 0x529e
        MOV_P            R2, 0, R4, R0, R0   # 0x52a4
        SETP_EQ_NP       P0, R0, R12, R4   # 0x52a8
        MOV_P            R2, 0, R7, R0, R0   # 0x52ac
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x52b0
        MOV_P            R2, 1, R7, R0, R0   # 0x52b4
        LD_LOCAL         R1, 20   # 0x52b8
        LD_LOCAL         R3, 52   # 0x52bc
        C_XOR            R1, R3   # 0x52c0
        MOVI48           R3, 2147483648   # 0x52c2
        C_AND            R1, R3   # 0x52c8
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x52ca
        MOV_P            R2, 1, R4, R0, R0   # 0x52ce
        SETP_EQ_NP       P1, R0, R0, R4   # 0x52d2
        MOV_P            R2, 1, R4, R0, R0   # 0x52d6
        C_OR             R2, R1   # 0x52da
        MOVI48           R1, 2147483647   # 0x52dc
        SEL              R1, 0, R1, R2, R0   # 0x52e2
        MOV_P            R2, 1, R1, R0, R0   # 0x52e6
        OR               R1, R0, R12, R0   # 0x52ea
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x52ee
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x52f2
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x52f6
        MOVI48           R0, 2147483647   # 0x52fa
        MOV_P            R2, 2, R0, R0, R0   # 0x5300
        MOV_P            R2, 1, R0, R0, R0   # 0x5304
        MOV_P            R2, 0, R0, R0, R0   # 0x5308
        MOVI             R0, 3   # 0x530c
L5310:  LD_LOCAL         R1, 12   # 0x5310
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x5314
        BRA_PRED         4, L5324   # 0x5318
        ST_LOCAL         R2, 12   # 0x531c
        ST_LOCAL         R0, 44   # 0x5320
L5324:  LD_LOCAL         R0, 24   # 0x5324
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5328
        BRA_PRED         4, L5544   # 0x532c
        MOVI48           R0, 3212836864   # 0x5330
        LD_LOCAL         R1, 28   # 0x5336
        FSUB             R5, R0, R1, R0   # 0x533a
        LD_LOCAL         R12, 104   # 0x533e
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x5342
        ST_PRED_LOCAL    1, 228   # 0x5346
        LD_LOCAL         R0, 140   # 0x534a
        SEL              R3, 0, R0, R12, R0   # 0x534e
        AND              R1, R3, R11, R0   # 0x5352
        OR               R6, R1, R10, R0   # 0x5356
        RCP_F32          R1, R6, R0, R0   # 0x535a
        FNEG_F0          R2, R6, R0, R0   # 0x535e
        FFMA_F0          R4, R2, R1, R10   # 0x5362
        FFMA_ACC_F0      R1, R1, R4   # 0x5366
        C_MOV            R0, R5   # 0x5368
        ST_LOCAL         R0, 52   # 0x536a
        FABS_F0          R4, R0, R0, R0   # 0x536e
        C_FMUL           R4, R13   # 0x5372
        FFMA_F0          R5, R2, R1, R10   # 0x5374
        FFMA_F0          R7, R1, R5, R1   # 0x5378
        MOVI48           R1, 2147483647   # 0x537c
        C_AND            R1, R0   # 0x5382
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x5384
        SEL              R5, 1, R4, R1, R0   # 0x5388
        AND              R4, R5, R11, R0   # 0x538c
        C_OR             R4, R10   # 0x5390
        FMUL             R8, R4, R7, R0   # 0x5392
        FFMA_F0          R9, R2, R8, R4   # 0x5396
        FFMA_F0          R7, R9, R7, R8   # 0x539a
        ADDI             R8, R7, -1   # 0x539e
        FSUB             R9, R7, R8, R0   # 0x53a2
        MOVI48           R0, 1056964608   # 0x53a6
        C_FMUL           R9, R0   # 0x53ac
        FFMA_F0          R10, R2, R7, R4   # 0x53ae
        FFMA_F0          R6, R6, R9, R10   # 0x53b2
        ANDI             R9, R7, 1   # 0x53b6
        SETP_NE_NPI      P2, R0, R9, 0   # 0x53ba
        SEL              R9, 2, R8, R7, R0   # 0x53be
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x53c2
        SEL              R9, 0, R9, R7, R0   # 0x53c6
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x53ca
        MOV_P            R9, 0, R8, R0, R0   # 0x53ce
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x53d2
        SEL              R6, 0, R9, R7, R0   # 0x53d6
        ADDI             R8, R7, 1   # 0x53da
        FSUB             R7, R8, R7, R0   # 0x53de
        C_FMUL           R7, R0   # 0x53e2
        SEL              R9, 2, R8, R6, R0   # 0x53e4
        FFMA_F0          R7, R2, R7, R10   # 0x53e8
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x53ec
        SEL              R9, 0, R9, R6, R0   # 0x53f0
        MOVI             R11, 0   # 0x53f4
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x53f8
        MOV_P            R9, 0, R8, R0, R0   # 0x53fc
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x5400
        MOVI48           R10, 1065353216   # 0x5404
        MOV_P            R6, 0, R9, R0, R0   # 0x540a
        SHRI             R3, R3, 23   # 0x540e
        MOVI             R0, 24   # 0x5412
        LD_PRED_LOCAL    1, 228   # 0x5416
        SEL              R7, 0, R0, R11, R0   # 0x541a
        SUB              R3, R7, R3, R0   # 0x541e
        SHRI             R5, R5, 23   # 0x5422
        SEL              R7, 1, R0, R11, R0   # 0x5426
        C_SUB            R5, R7   # 0x542a
        C_ADD            R3, R5   # 0x542c
        SHRI             R5, R6, 23   # 0x542e
        C_ADD            R3, R5   # 0x5432
        MOVI             R8, 1   # 0x5434
        SUB              R5, R8, R3, R0   # 0x5438
        SETP_LT_NP       P0, R0, R0, R5   # 0x543c
        ST_PRED_LOCAL    1, 228   # 0x5440
        MOV_P            R5, 0, R0, R0, R0   # 0x5444
        FFMA_ACC_F0      R4, R2, R6   # 0x5448
        MOVI48           R0, 8388607   # 0x544a
        C_AND            R6, R0   # 0x5450
        ADDI             R2, R5, -1   # 0x5452
        SHL              R2, R8, R2, R0   # 0x5456
        SHL              R7, R8, R5, R0   # 0x545a
        ADDI             R7, R7, -1   # 0x545e
        OR               R8, R6, R14, R0   # 0x5462
        C_AND            R7, R8   # 0x5466
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x5468
        ST_PRED_LOCAL    1, 232   # 0x546c
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5470
        ST_PRED_LOCAL    1, 236   # 0x5474
        MOVI             R7, 0   # 0x5478
        SHR              R2, R8, R5, R0   # 0x547c
        ANDI             R5, R2, 1   # 0x5480
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5484
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5488
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x548c
        PAND             P0, 2, 0   # 0x5490
        POR              P0, 1, 0   # 0x5492
        LD_PRED_LOCAL    2, 232   # 0x5494
        PAND             P0, 1, 0   # 0x5498
        ADDI             R3, R3, -127   # 0x549a
        SHLI             R4, R3, 23   # 0x549e
        C_OR             R4, R6   # 0x54a2
        LD_PRED_LOCAL    2, 228   # 0x54a4
        POR              P0, 1, 0   # 0x54a8
        C_ADD            R4, R10   # 0x54aa
        ADDI_P           R2, 0, R2, 1   # 0x54ac
        LD_PRED_LOCAL    1, 228   # 0x54b0
        MOV_P            R2, 0, R7, R0, R0   # 0x54b4
        MOVI48           R0, 4294967169   # 0x54b8
        SETP_LT_NP       P0, R0, R0, R3   # 0x54be
        MOV_P            R2, 0, R4, R0, R0   # 0x54c2
        MOVI             R0, 127   # 0x54c6
        SETP_LT_NP       P0, R0, R0, R3   # 0x54ca
        MOVI48           R9, 2139095040   # 0x54ce
        MOV_P            R2, 0, R9, R0, R0   # 0x54d4
        SETP_EQ_NP       P0, R0, R12, R9   # 0x54d8
        MOV_P            R2, 0, R7, R0, R0   # 0x54dc
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x54e0
        MOV_P            R2, 1, R7, R0, R0   # 0x54e4
        LD_LOCAL         R0, 24   # 0x54e8
        LD_LOCAL         R3, 52   # 0x54ec
        C_XOR            R0, R3   # 0x54f0
        MOVI48           R3, 2147483648   # 0x54f2
        C_AND            R0, R3   # 0x54f8
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x54fa
        MOV_P            R2, 1, R9, R0, R0   # 0x54fe
        SETP_EQ_NP       P1, R0, R1, R9   # 0x5502
        MOV_P            R2, 1, R9, R0, R0   # 0x5506
        C_OR             R0, R2   # 0x550a
        MOVI48           R2, 2147483647   # 0x550c
        SEL              R2, 0, R2, R0, R0   # 0x5512
        MOV_P            R0, 1, R2, R0, R0   # 0x5516
        OR               R2, R1, R12, R0   # 0x551a
        SETP_LT_U_NP     P0, R0, R9, R1   # 0x551e
        SETP_LT_U_NP     P1, R0, R9, R12   # 0x5522
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x5526
        MOVI48           R1, 2147483647   # 0x552a
        MOV_P            R0, 2, R1, R0, R0   # 0x5530
        MOV_P            R0, 1, R1, R0, R0   # 0x5534
        MOV_P            R0, 0, R1, R0, R0   # 0x5538
        MOVI             R1, 4   # 0x553c
        BRA              L5754   # 0x5540
L5544:  MOVI48           R0, 1082130432   # 0x5544
        LD_LOCAL         R1, 28   # 0x554a
        FSUB             R5, R0, R1, R0   # 0x554e
        LD_LOCAL         R12, 104   # 0x5552
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x5556
        ST_PRED_LOCAL    1, 228   # 0x555a
        LD_LOCAL         R0, 140   # 0x555e
        SEL              R3, 0, R0, R12, R0   # 0x5562
        AND              R1, R3, R11, R0   # 0x5566
        OR               R6, R1, R10, R0   # 0x556a
        RCP_F32          R1, R6, R0, R0   # 0x556e
        FNEG_F0          R2, R6, R0, R0   # 0x5572
        FFMA_F0          R4, R2, R1, R10   # 0x5576
        FFMA_ACC_F0      R1, R1, R4   # 0x557a
        C_MOV            R0, R5   # 0x557c
        ST_LOCAL         R0, 52   # 0x557e
        FABS_F0          R4, R0, R0, R0   # 0x5582
        C_FMUL           R4, R13   # 0x5586
        FFMA_F0          R5, R2, R1, R10   # 0x5588
        FFMA_F0          R7, R1, R5, R1   # 0x558c
        MOVI48           R1, 2147483647   # 0x5590
        C_AND            R1, R0   # 0x5596
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x5598
        SEL              R5, 1, R4, R1, R0   # 0x559c
        AND              R4, R5, R11, R0   # 0x55a0
        C_OR             R4, R10   # 0x55a4
        FMUL             R8, R4, R7, R0   # 0x55a6
        FFMA_F0          R9, R2, R8, R4   # 0x55aa
        FFMA_F0          R7, R9, R7, R8   # 0x55ae
        ADDI             R8, R7, -1   # 0x55b2
        FSUB             R9, R7, R8, R0   # 0x55b6
        MOVI48           R0, 1056964608   # 0x55ba
        C_FMUL           R9, R0   # 0x55c0
        FFMA_F0          R10, R2, R7, R4   # 0x55c2
        FFMA_F0          R6, R6, R9, R10   # 0x55c6
        ANDI             R9, R7, 1   # 0x55ca
        SETP_NE_NPI      P2, R0, R9, 0   # 0x55ce
        SEL              R9, 2, R8, R7, R0   # 0x55d2
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x55d6
        SEL              R9, 0, R9, R7, R0   # 0x55da
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x55de
        MOV_P            R9, 0, R8, R0, R0   # 0x55e2
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x55e6
        SEL              R6, 0, R9, R7, R0   # 0x55ea
        ADDI             R8, R7, 1   # 0x55ee
        FSUB             R7, R8, R7, R0   # 0x55f2
        C_FMUL           R7, R0   # 0x55f6
        SEL              R9, 2, R8, R6, R0   # 0x55f8
        FFMA_F0          R7, R2, R7, R10   # 0x55fc
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5600
        SEL              R9, 0, R9, R6, R0   # 0x5604
        MOVI             R11, 0   # 0x5608
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x560c
        MOV_P            R9, 0, R8, R0, R0   # 0x5610
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x5614
        MOVI48           R10, 1065353216   # 0x5618
        MOV_P            R6, 0, R9, R0, R0   # 0x561e
        SHRI             R3, R3, 23   # 0x5622
        MOVI             R0, 24   # 0x5626
        LD_PRED_LOCAL    1, 228   # 0x562a
        SEL              R7, 0, R0, R11, R0   # 0x562e
        SUB              R3, R7, R3, R0   # 0x5632
        SHRI             R5, R5, 23   # 0x5636
        SEL              R7, 1, R0, R11, R0   # 0x563a
        C_SUB            R5, R7   # 0x563e
        C_ADD            R3, R5   # 0x5640
        SHRI             R5, R6, 23   # 0x5642
        C_ADD            R3, R5   # 0x5646
        MOVI             R8, 1   # 0x5648
        SUB              R5, R8, R3, R0   # 0x564c
        SETP_LT_NP       P0, R0, R0, R5   # 0x5650
        ST_PRED_LOCAL    1, 228   # 0x5654
        MOV_P            R5, 0, R0, R0, R0   # 0x5658
        FFMA_ACC_F0      R4, R2, R6   # 0x565c
        MOVI48           R0, 8388607   # 0x565e
        C_AND            R6, R0   # 0x5664
        ADDI             R2, R5, -1   # 0x5666
        SHL              R2, R8, R2, R0   # 0x566a
        SHL              R7, R8, R5, R0   # 0x566e
        ADDI             R7, R7, -1   # 0x5672
        OR               R8, R6, R14, R0   # 0x5676
        C_AND            R7, R8   # 0x567a
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x567c
        ST_PRED_LOCAL    1, 232   # 0x5680
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5684
        ST_PRED_LOCAL    1, 236   # 0x5688
        MOVI             R7, 0   # 0x568c
        SHR              R2, R8, R5, R0   # 0x5690
        ANDI             R5, R2, 1   # 0x5694
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5698
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x569c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x56a0
        PAND             P0, 2, 0   # 0x56a4
        POR              P0, 1, 0   # 0x56a6
        LD_PRED_LOCAL    2, 232   # 0x56a8
        PAND             P0, 1, 0   # 0x56ac
        ADDI             R3, R3, -127   # 0x56ae
        SHLI             R4, R3, 23   # 0x56b2
        C_OR             R4, R6   # 0x56b6
        LD_PRED_LOCAL    2, 228   # 0x56b8
        POR              P0, 1, 0   # 0x56bc
        C_ADD            R4, R10   # 0x56be
        ADDI_P           R2, 0, R2, 1   # 0x56c0
        LD_PRED_LOCAL    1, 228   # 0x56c4
        MOV_P            R2, 0, R7, R0, R0   # 0x56c8
        MOVI48           R0, 4294967169   # 0x56cc
        SETP_LT_NP       P0, R0, R0, R3   # 0x56d2
        MOV_P            R2, 0, R4, R0, R0   # 0x56d6
        MOVI             R0, 127   # 0x56da
        SETP_LT_NP       P0, R0, R0, R3   # 0x56de
        MOVI48           R9, 2139095040   # 0x56e2
        MOV_P            R2, 0, R9, R0, R0   # 0x56e8
        SETP_EQ_NP       P0, R0, R12, R9   # 0x56ec
        MOV_P            R2, 0, R7, R0, R0   # 0x56f0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x56f4
        MOV_P            R2, 1, R7, R0, R0   # 0x56f8
        LD_LOCAL         R0, 24   # 0x56fc
        LD_LOCAL         R3, 52   # 0x5700
        C_XOR            R0, R3   # 0x5704
        MOVI48           R3, 2147483648   # 0x5706
        C_AND            R0, R3   # 0x570c
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x570e
        MOV_P            R2, 1, R9, R0, R0   # 0x5712
        SETP_EQ_NP       P1, R0, R1, R9   # 0x5716
        MOV_P            R2, 1, R9, R0, R0   # 0x571a
        C_OR             R0, R2   # 0x571e
        MOVI48           R2, 2147483647   # 0x5720
        SEL              R2, 0, R2, R0, R0   # 0x5726
        MOV_P            R0, 1, R2, R0, R0   # 0x572a
        OR               R2, R1, R12, R0   # 0x572e
        SETP_LT_U_NP     P0, R0, R9, R1   # 0x5732
        SETP_LT_U_NP     P1, R0, R9, R12   # 0x5736
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x573a
        MOVI48           R1, 2147483647   # 0x573e
        MOV_P            R0, 2, R1, R0, R0   # 0x5744
        MOV_P            R0, 1, R1, R0, R0   # 0x5748
        MOV_P            R0, 0, R1, R0, R0   # 0x574c
        MOVI             R1, 5   # 0x5750
L5754:  LD_LOCAL         R2, 12   # 0x5754
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x5758
        LD_LOCAL         R6, 44   # 0x575c
        BRA_PRED         4, L576a   # 0x5760
        ST_LOCAL         R0, 12   # 0x5764
        C_MOV            R6, R1   # 0x5768
L576a:  MOVI             R0, 2   # 0x576a
        SETP_LT_NP       P0, R0, R0, R6   # 0x576e
        LD_LOCAL         R4, 96   # 0x5772
        LD_LOCAL         R5, 100   # 0x5776
        LD_LOCAL         R11, 124   # 0x577a
        LD_LOCAL         R10, 92   # 0x577e
        LD_LOCAL         R12, 88   # 0x5782
        LD_LOCAL         R8, 116   # 0x5786
        LD_LOCAL         R3, 20   # 0x578a
        BRA_PRED         0, L57bc   # 0x578e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x5792
        LD_LOCAL         R0, 16   # 0x5796
        LD_LOCAL         R2, 24   # 0x579a
        BRA_PRED         0, L57fa   # 0x579e
        SETP_EQ_NPI      P0, R0, R6, 1   # 0x57a2
        BRA_PRED         0, L5834   # 0x57a6
        C_MOV            R1, R6   # 0x57aa
        SETP_EQ_NPI      P0, R0, R6, 2   # 0x57ac
        BRA_PRED         4, L587a   # 0x57b0
        MOVI48           R4, 1065353216   # 0x57b4
        C_BRA            L581c   # 0x57ba
L57bc:  SETP_EQ_NPI      P0, R0, R6, 3   # 0x57bc
        LD_LOCAL         R0, 16   # 0x57c0
        LD_LOCAL         R2, 24   # 0x57c4
        BRA_PRED         0, L5814   # 0x57c8
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x57cc
        BRA_PRED         0, L5858   # 0x57d0
        C_MOV            R1, R6   # 0x57d4
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x57d6
        BRA_PRED         4, L587a   # 0x57da
        MOVI48           R5, 3212836864   # 0x57de
        MOVI             R10, 0   # 0x57e4
        MOVI             R12, 0   # 0x57e8
        MOVI             R8, 0   # 0x57ec
        MOVI             R11, 0   # 0x57f0
        MOVI             R4, 0   # 0x57f4
        C_BRA            L587a   # 0x57f8
L57fa:  C_MOV            R1, R6   # 0x57fa
        MOVI             R4, 0   # 0x57fc
        MOVI48           R11, 1065353216   # 0x5800
        MOVI48           R12, 1048576000   # 0x5806
        MOVI48           R10, 1061158912   # 0x580c
        C_BRA            L584c   # 0x5812
L5814:  C_MOV            R1, R6   # 0x5814
        MOVI48           R4, 3212836864   # 0x5816
L581c:  MOVI             R11, 0   # 0x581c
        MOVI48           R10, 1061158912   # 0x5820
        MOVI48           R12, 1061158912   # 0x5826
        MOVI48           R8, 1061158912   # 0x582c
        C_BRA            L5852   # 0x5832
L5834:  C_MOV            R1, R6   # 0x5834
        MOVI             R4, 0   # 0x5836
        MOVI48           R11, 3212836864   # 0x583a
        MOVI48           R12, 1061158912   # 0x5840
        MOVI48           R10, 1048576000   # 0x5846
L584c:  MOVI48           R8, 1048576000   # 0x584c
L5852:  MOVI             R5, 0   # 0x5852
        C_BRA            L587a   # 0x5856
L5858:  C_MOV            R1, R6   # 0x5858
        MOVI48           R5, 1065353216   # 0x585a
        MOVI             R11, 0   # 0x5860
        MOVI48           R10, 1061158912   # 0x5864
        MOVI48           R12, 1061158912   # 0x586a
        MOVI48           R8, 1061158912   # 0x5870
        MOVI             R4, 0   # 0x5876
L587a:  ST_LOCAL         R12, 88   # 0x587a
        ST_LOCAL         R10, 92   # 0x587e
        LD_LOCAL         R0, 28   # 0x5882
        LD_LOCAL         R12, 12   # 0x5886
        FFMA_F0          R6, R2, R12, R0   # 0x588a
        LD_LOCAL         R0, 32   # 0x588e
        FFMA_F0          R10, R3, R12, R0   # 0x5892
        LD_LOCAL         R0, 36   # 0x5896
        LD_LOCAL         R2, 16   # 0x589a
        FFMA_F0          R12, R2, R12, R0   # 0x589e
        MOVI48           R0, 4294967295   # 0x58a2
        SETP_LT_NP       P0, R0, R0, R1   # 0x58a8
        ST_LOCAL         R12, 44   # 0x58ac
        ST_LOCAL         R10, 52   # 0x58b0
        ST_LOCAL         R6, 56   # 0x58b4
        BRA_PRED         4, L58d0   # 0x58b8
        MOVI             R1, 0   # 0x58bc
        MOVI             R2, 0   # 0x58c0
        MOVI             R12, 0   # 0x58c4
        MOVI             R10, 0   # 0x58c8
        BRA              L5b96   # 0x58cc
L58d0:  MOVI             R0, 2   # 0x58d0
        LD_GLOBAL        R0, R0, 28   # 0x58d4
        LD_LOCAL         R1, 40   # 0x58d8
        ST_LOCAL         R1, 40   # 0x58dc
        MULI             R1, R1, 40   # 0x58e0
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x58e4
        FSUB             R3, R6, R2, R0   # 0x58e8
        ST_LOCAL         R3, 100   # 0x58ec
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x58f0
        FSUB             R4, R10, R2, R0   # 0x58f4
        ST_LOCAL         R4, 96   # 0x58f8
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x58fc
        FSUB             R2, R12, R2, R0   # 0x5900
        ST_LOCAL         R2, 12   # 0x5904
        FMUL             R2, R2, R2, R0   # 0x5908
        FFMA_ACC_F0      R2, R4, R4   # 0x590c
        FFMA_ACC_F0      R2, R3, R3   # 0x590e
        FMUL             R3, R2, R13, R0   # 0x5910
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x5914
        SEL              R3, 0, R3, R2, R0   # 0x5918
        MOVI             R4, 24   # 0x591c
        SEL              R5, 0, R4, R7, R0   # 0x5920
        SHRI             R6, R3, 23   # 0x5924
        SUB              R5, R6, R5, R0   # 0x5928
        MOVI48           R11, 8388607   # 0x592c
        C_AND            R3, R11   # 0x5932
        ADDI             R5, R5, -127   # 0x5934
        ANDI             R6, R5, 1   # 0x5938
        SHLI             R6, R6, 23   # 0x593c
        C_OR             R3, R6   # 0x5940
        MOVI48           R10, 1065353216   # 0x5942
        C_ADD            R3, R10   # 0x5948
        RSQRT_F32        R6, R3, R0, R0   # 0x594a
        FMUL             R7, R3, R6, R0   # 0x594e
        MOVI48           R4, 1056964608   # 0x5952
        C_FMUL           R6, R4   # 0x5958
        FNEG_F0          R8, R7, R0, R0   # 0x595a
        FFMA_F0          R8, R8, R6, R4   # 0x595e
        FFMA_ACC_F0      R7, R7, R8   # 0x5962
        MOVI48           R12, 2139095040   # 0x5964
        FNEG_F0          R9, R7, R0, R0   # 0x596a
        FFMA_ACC_F0      R3, R9, R7   # 0x596e
        FFMA_ACC_F0      R6, R6, R8   # 0x5970
        FFMA_F0          R3, R3, R6, R7   # 0x5972
        ANDI             R5, R5, 1022   # 0x5976
        SHLI             R5, R5, 22   # 0x597a
        C_ADD            R5, R3   # 0x597e
        SETP_EQ_NP       P0, R0, R2, R12   # 0x5980
        MOV_P            R5, 0, R2, R0, R0   # 0x5984
        MOVI48           R7, 2147483647   # 0x5988
        AND              R3, R2, R7, R0   # 0x598e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x5992
        MOV_P            R5, 0, R2, R0, R0   # 0x5996
        SETP_LT_NPI      P0, R0, R2, 0   # 0x599a
        SEL              R2, 0, R7, R5, R0   # 0x599e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x59a2
        MOV_P            R5, 0, R2, R0, R0   # 0x59a6
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x59aa
        MOV_P            R5, 0, R7, R0, R0   # 0x59ae
        AND              R6, R5, R7, R0   # 0x59b2
        FMUL             R2, R6, R13, R0   # 0x59b6
        MOVI48           R3, 8388608   # 0x59ba
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x59c0
        SEL              R3, 0, R2, R6, R0   # 0x59c4
        AND              R2, R3, R11, R0   # 0x59c8
        OR               R7, R2, R10, R0   # 0x59cc
        RCP_F32          R8, R7, R0, R0   # 0x59d0
        FNEG_F0          R2, R7, R0, R0   # 0x59d4
        FFMA_F0          R9, R2, R8, R10   # 0x59d8
        FFMA_ACC_F0      R8, R8, R9   # 0x59dc
        FFMA_F0          R9, R2, R8, R10   # 0x59de
        FFMA_ACC_F0      R8, R8, R9   # 0x59e2
        FFMA_F0          R9, R2, R8, R10   # 0x59e4
        FFMA_ACC_F0      R8, R9, R8   # 0x59e8
        ADDI             R9, R8, -1   # 0x59ea
        MOVI48           R14, 1065353216   # 0x59ee
        FSUB             R10, R8, R9, R0   # 0x59f4
        C_FMUL           R10, R4   # 0x59f8
        FFMA_F0          R11, R2, R8, R14   # 0x59fa
        FFMA_F0          R7, R7, R10, R11   # 0x59fe
        ANDI             R10, R8, 1   # 0x5a02
        SETP_NE_NPI      P1, R0, R10, 0   # 0x5a06
        SEL              R10, 1, R9, R8, R0   # 0x5a0a
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x5a0e
        SEL              R10, 2, R10, R8, R0   # 0x5a12
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x5a16
        MOV_P            R10, 2, R9, R0, R0   # 0x5a1a
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x5a1e
        SEL              R7, 2, R10, R8, R0   # 0x5a22
        ADDI             R9, R8, 1   # 0x5a26
        FSUB             R8, R9, R8, R0   # 0x5a2a
        C_FMUL           R8, R4   # 0x5a2e
        SEL              R10, 1, R9, R7, R0   # 0x5a30
        FFMA_F0          R8, R2, R8, R11   # 0x5a34
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5a38
        SEL              R10, 1, R10, R7, R0   # 0x5a3c
        MOVI             R4, 0   # 0x5a40
        SETP_LT_F_NP     P1, R0, R4, R8   # 0x5a44
        MOV_P            R10, 1, R9, R0, R0   # 0x5a48
        SETP_LT_F_NP     P1, R0, R4, R11   # 0x5a4c
        MOV_P            R7, 1, R10, R0, R0   # 0x5a50
        SHRI             R3, R3, 23   # 0x5a54
        MOVI             R9, 24   # 0x5a58
        SEL              R8, 0, R9, R4, R0   # 0x5a5c
        SUB              R3, R8, R3, R0   # 0x5a60
        SHRI             R8, R7, 23   # 0x5a64
        C_ADD            R3, R8   # 0x5a68
        MOVI48           R4, 4294967170   # 0x5a6a
        SUB              R8, R4, R3, R0   # 0x5a70
        SETP_LT_NP       P0, R0, R9, R8   # 0x5a74
        ST_PRED_LOCAL    1, 228   # 0x5a78
        MOVI             R4, 24   # 0x5a7c
        MOV_P            R8, 0, R4, R0, R0   # 0x5a80
        FFMA_F0          R9, R2, R7, R14   # 0x5a84
        MOVI48           R2, 8388607   # 0x5a88
        C_AND            R7, R2   # 0x5a8e
        ADDI             R2, R8, -1   # 0x5a90
        MOVI             R4, 1   # 0x5a94
        SHL              R10, R4, R2, R0   # 0x5a98
        SHL              R11, R4, R8, R0   # 0x5a9c
        MOVI48           R2, 8388608   # 0x5aa0
        OR               R12, R7, R2, R0   # 0x5aa6
        SHR              R2, R12, R8, R0   # 0x5aaa
        ADDI             R8, R11, -1   # 0x5aae
        C_AND            R8, R12   # 0x5ab2
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x5ab4
        ST_PRED_LOCAL    1, 232   # 0x5ab8
        SETP_EQ_NP       P0, R0, R8, R10   # 0x5abc
        ST_PRED_LOCAL    1, 236   # 0x5ac0
        SHLI             R8, R3, 23   # 0x5ac4
        C_OR             R7, R8   # 0x5ac8
        ANDI             R8, R2, 1   # 0x5aca
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5ace
        MOVI             R4, 0   # 0x5ad2
        SETP_LT_F_NP     P1, R0, R4, R9   # 0x5ad6
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x5ada
        MOVI48           R9, 2139095040   # 0x5ade
        PAND             P0, 2, 0   # 0x5ae4
        POR              P0, 1, 0   # 0x5ae6
        LD_PRED_LOCAL    2, 232   # 0x5ae8
        PAND             P0, 1, 0   # 0x5aec
        C_ADD            R7, R14   # 0x5aee
        LD_PRED_LOCAL    2, 228   # 0x5af0
        POR              P0, 1, 0   # 0x5af4
        ADDI_P           R2, 0, R2, 1   # 0x5af6
        LD_PRED_LOCAL    1, 228   # 0x5afa
        MOV_P            R2, 0, R4, R0, R0   # 0x5afe
        MOVI48           R4, 4294967169   # 0x5b02
        SETP_LT_NP       P0, R0, R4, R3   # 0x5b08
        MOVI             R4, 127   # 0x5b0c
        MOV_P            R2, 0, R7, R0, R0   # 0x5b10
        MOVI             R7, 0   # 0x5b14
        SETP_LT_NP       P0, R0, R4, R3   # 0x5b18
        MOVI48           R4, 2147483648   # 0x5b1c
        MOV_P            R2, 0, R9, R0, R0   # 0x5b22
        SETP_EQ_NP       P0, R0, R6, R9   # 0x5b26
        MOV_P            R2, 0, R7, R0, R0   # 0x5b2a
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x5b2e
        MOV_P            R2, 0, R9, R0, R0   # 0x5b32
        SETP_LT_U_NP     P0, R0, R9, R6   # 0x5b36
        AND              R3, R5, R4, R0   # 0x5b3a
        LD_LOCAL         R5, 100   # 0x5b3e
        LD_LOCAL         R4, 96   # 0x5b42
        OR               R11, R2, R3, R0   # 0x5b46
        MOVI48           R2, 2147483647   # 0x5b4a
        MOV_P            R11, 0, R2, R0, R0   # 0x5b50
        MOVI48           R14, 8388608   # 0x5b54
        LD_LOCAL         R2, 40   # 0x5b5a
        C_SHLI           R2, 2   # 0x5b5e
        ADDI             R3, R2, 2560   # 0x5b60
        LD_GLOBAL_IDX    R10, R0, R1, 0, 36   # 0x5b64
        LD_GLOBAL_IDX    R12, R0, R1, 0, 32   # 0x5b68
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x5b6c
        LD_GLOBAL_IDX    R8, R0, R1, 0, 24   # 0x5b70
        LD_GLOBAL_IDX    R6, R0, R1, 0, 20   # 0x5b74
        ST_LOCAL         R6, 88   # 0x5b78
        LD_GLOBAL_IDX    R1, R0, R1, 0, 16   # 0x5b7c
        ST_LOCAL         R1, 92   # 0x5b80
        LD_GLOBAL_IDX    R1, R0, R3, 0, 0   # 0x5b84
        LD_LOCAL         R3, 20   # 0x5b88
        C_FMUL           R5, R11   # 0x5b8c
        C_FMUL           R4, R11   # 0x5b8e
        LD_LOCAL         R0, 12   # 0x5b90
        C_FMUL           R11, R0   # 0x5b94
L5b96:  LD_LOCAL         R0, 156   # 0x5b96
        C_FMUL           R12, R0   # 0x5b9a
        ST_LOCAL         R12, 40   # 0x5b9c
        LD_LOCAL         R0, 160   # 0x5ba0
        FMUL             R12, R0, R2, R0   # 0x5ba4
        LD_LOCAL         R0, 152   # 0x5ba8
        C_FMUL           R10, R0   # 0x5bac
        ST_LOCAL         R10, 12   # 0x5bae
        SETP_LT_F_NP     P0, R0, R7, R2   # 0x5bb2
        MOVI             R10, 2   # 0x5bb6
        ST_LOCAL         R4, 96   # 0x5bba
        ST_LOCAL         R5, 100   # 0x5bbe
        ST_LOCAL         R11, 124   # 0x5bc2
        BRA_PRED         4, L5bee   # 0x5bc6
        MOVI48           R9, 2147483647   # 0x5bca
        LD_LOCAL         R3, 128   # 0x5bd0
        LD_LOCAL         R4, 132   # 0x5bd4
        LD_LOCAL         R5, 136   # 0x5bd8
        LD_LOCAL         R2, 24   # 0x5bdc
        MOVI48           R14, 8388607   # 0x5be0
        LD_LOCAL         R0, 40   # 0x5be6
        BRA              L705a   # 0x5bea
L5bee:  ST_LOCAL         R1, 68   # 0x5bee
        LD_LOCAL         R0, 16   # 0x5bf2
        FMUL             R0, R0, R11, R0   # 0x5bf6
        FFMA_ACC_F0      R0, R4, R3   # 0x5bfa
        LD_LOCAL         R2, 24   # 0x5bfc
        FFMA_ACC_F0      R0, R5, R2   # 0x5c00
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5c02
        FNEG_F0          R2, R5, R0, R0   # 0x5c06
        MOV_P            R2, 0, R5, R0, R0   # 0x5c0a
        ST_LOCAL         R2, 64   # 0x5c0e
        FNEG_F0          R2, R4, R0, R0   # 0x5c12
        MOV_P            R2, 0, R4, R0, R0   # 0x5c16
        ST_LOCAL         R2, 60   # 0x5c1a
        FNEG_F0          R6, R11, R0, R0   # 0x5c1e
        MOV_P            R6, 0, R11, R0, R0   # 0x5c22
        LD_LOCAL         R2, 120   # 0x5c26
        SETP_LT_U_NPI    P0, R0, R2, 3   # 0x5c2a
        BRA_PRED         0, L5e82   # 0x5c2e
        LD_LOCAL         R10, 88   # 0x5c32
        SETP_LT_F_NP     P0, R0, R8, R10   # 0x5c36
        SEL              R4, 0, R10, R8, R0   # 0x5c3a
        LD_LOCAL         R1, 92   # 0x5c3e
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x5c42
        SEL              R2, 0, R1, R4, R0   # 0x5c46
        SETP_LT_F_NP     P0, R0, R10, R1   # 0x5c4a
        MOV_P            R4, 0, R2, R0, R0   # 0x5c4e
        LD_LOCAL         R3, 164   # 0x5c52
        SHLI             R2, R3, 13   # 0x5c56
        C_XOR            R2, R3   # 0x5c5a
        SHRI             R3, R2, 17   # 0x5c5c
        C_XOR            R2, R3   # 0x5c60
        SHLI             R3, R2, 5   # 0x5c62
        C_XOR            R2, R3   # 0x5c66
        ST_LOCAL         R2, 164   # 0x5c68
        SHRI             R2, R2, 8   # 0x5c6c
        CVT_F32_U32      R5, R2, R0, R0   # 0x5c70
        MOVI48           R2, 864026624   # 0x5c74
        C_FMUL           R5, R2   # 0x5c7a
        MOVI             R2, 2   # 0x5c7c
        ST_LOCAL         R2, 80   # 0x5c80
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5c84
        BRA_PRED         0, L5e8a   # 0x5c88
        FABS_F0          R2, R4, R0, R0   # 0x5c8c
        C_FMUL           R2, R13   # 0x5c90
        MOVI48           R3, 2147483647   # 0x5c92
        AND              R7, R4, R3, R0   # 0x5c98
        SETP_LT_U_NP     P0, R0, R7, R14   # 0x5c9c
        SEL              R3, 0, R2, R7, R0   # 0x5ca0
        MOVI48           R2, 8388607   # 0x5ca4
        C_AND            R2, R3   # 0x5caa
        ST_LOCAL         R1, 92   # 0x5cac
        ST_LOCAL         R6, 72   # 0x5cb0
        MOVI48           R6, 1065353216   # 0x5cb4
        ST_LOCAL         R10, 88   # 0x5cba
        C_MOV            R13, R8   # 0x5cbe
        OR               R8, R2, R6, R0   # 0x5cc0
        RCP_F32          R9, R8, R0, R0   # 0x5cc4
        FNEG_F0          R2, R8, R0, R0   # 0x5cc8
        FFMA_F0          R10, R2, R9, R6   # 0x5ccc
        FFMA_ACC_F0      R9, R9, R10   # 0x5cd0
        FFMA_F0          R10, R2, R9, R6   # 0x5cd2
        FFMA_ACC_F0      R9, R9, R10   # 0x5cd6
        FFMA_F0          R10, R2, R9, R6   # 0x5cd8
        FFMA_ACC_F0      R9, R10, R9   # 0x5cdc
        ADDI             R10, R9, -1   # 0x5cde
        FSUB             R11, R9, R10, R0   # 0x5ce2
        MOVI48           R14, 1056964608   # 0x5ce6
        C_FMUL           R11, R14   # 0x5cec
        ST_LOCAL         R13, 116   # 0x5cee
        ST_LOCAL         R12, 76   # 0x5cf2
        FFMA_F0          R12, R2, R9, R6   # 0x5cf6
        FFMA_F0          R8, R8, R11, R12   # 0x5cfa
        ANDI             R11, R9, 1   # 0x5cfe
        SETP_NE_NPI      P1, R0, R11, 0   # 0x5d02
        SEL              R11, 1, R10, R9, R0   # 0x5d06
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5d0a
        SEL              R11, 2, R11, R9, R0   # 0x5d0e
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x5d12
        MOV_P            R11, 2, R10, R0, R0   # 0x5d16
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5d1a
        SEL              R8, 2, R11, R9, R0   # 0x5d1e
        ADDI             R10, R9, 1   # 0x5d22
        FSUB             R9, R10, R9, R0   # 0x5d26
        C_FMUL           R9, R14   # 0x5d2a
        SEL              R11, 1, R10, R8, R0   # 0x5d2c
        FFMA_F0          R9, R2, R9, R12   # 0x5d30
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x5d34
        SEL              R11, 1, R11, R8, R0   # 0x5d38
        MOVI             R13, 0   # 0x5d3c
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x5d40
        MOV_P            R11, 1, R10, R0, R0   # 0x5d44
        MOVI             R9, 0   # 0x5d48
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x5d4c
        MOV_P            R8, 1, R11, R0, R0   # 0x5d50
        SHRI             R3, R3, 23   # 0x5d54
        MOVI             R1, 0   # 0x5d58
        MOVI             R12, 24   # 0x5d5c
        SEL              R9, 0, R12, R1, R0   # 0x5d60
        SUB              R3, R9, R3, R0   # 0x5d64
        SHRI             R9, R8, 23   # 0x5d68
        C_ADD            R3, R9   # 0x5d6c
        MOVI48           R9, 4294967170   # 0x5d6e
        C_SUB            R9, R3   # 0x5d74
        SETP_LT_NP       P0, R0, R12, R9   # 0x5d76
        ST_PRED_LOCAL    1, 228   # 0x5d7a
        MOV_P            R9, 0, R12, R0, R0   # 0x5d7e
        FFMA_F0          R11, R2, R8, R6   # 0x5d82
        MOVI48           R2, 8388607   # 0x5d86
        C_AND            R8, R2   # 0x5d8c
        ADDI             R2, R9, -1   # 0x5d8e
        MOVI             R13, 1   # 0x5d92
        SHL              R12, R13, R2, R0   # 0x5d96
        C_SHL            R13, R9   # 0x5d9a
        MOVI48           R2, 8388608   # 0x5d9c
        OR               R14, R8, R2, R0   # 0x5da2
        SHR              R2, R14, R9, R0   # 0x5da6
        ADDI             R9, R13, -1   # 0x5daa
        C_AND            R9, R14   # 0x5dae
        SETP_LT_U_NP     P0, R0, R12, R9   # 0x5db0
        ST_PRED_LOCAL    1, 232   # 0x5db4
        MOVI48           R13, 1266679808   # 0x5db8
        SETP_EQ_NP       P0, R0, R9, R12   # 0x5dbe
        ST_PRED_LOCAL    1, 236   # 0x5dc2
        LD_LOCAL         R12, 76   # 0x5dc6
        LD_LOCAL         R14, 116   # 0x5dca
        SHLI             R9, R3, 23   # 0x5dce
        C_OR             R8, R9   # 0x5dd2
        ANDI             R9, R2, 1   # 0x5dd4
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5dd8
        MOVI             R9, 0   # 0x5ddc
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x5de0
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x5de4
        LD_LOCAL         R11, 124   # 0x5de8
        PAND             P0, 2, 0   # 0x5dec
        POR              P0, 1, 0   # 0x5dee
        LD_PRED_LOCAL    2, 232   # 0x5df0
        PAND             P0, 1, 0   # 0x5df4
        C_ADD            R8, R6   # 0x5df6
        LD_PRED_LOCAL    2, 228   # 0x5df8
        POR              P0, 1, 0   # 0x5dfc
        ADDI_P           R2, 0, R2, 1   # 0x5dfe
        LD_PRED_LOCAL    1, 228   # 0x5e02
        MOV_P            R2, 0, R1, R0, R0   # 0x5e06
        MOVI48           R6, 4294967169   # 0x5e0a
        SETP_LT_NP       P0, R0, R6, R3   # 0x5e10
        MOVI48           R9, 2139095040   # 0x5e14
        MOV_P            R2, 0, R8, R0, R0   # 0x5e1a
        C_MOV            R8, R14   # 0x5e1e
        MOVI48           R14, 8388607   # 0x5e20
        LD_LOCAL         R10, 88   # 0x5e26
        MOVI             R6, 127   # 0x5e2a
        SETP_LT_NP       P0, R0, R6, R3   # 0x5e2e
        LD_LOCAL         R6, 72   # 0x5e32
        LD_LOCAL         R1, 92   # 0x5e36
        MOV_P            R2, 0, R9, R0, R0   # 0x5e3a
        SETP_EQ_NP       P0, R0, R7, R9   # 0x5e3e
        MOVI             R3, 0   # 0x5e42
        ST_LOCAL         R3, 80   # 0x5e46
        MOV_P            R2, 0, R3, R0, R0   # 0x5e4a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x5e4e
        MOV_P            R2, 0, R9, R0, R0   # 0x5e52
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x5e56
        MOVI             R7, 0   # 0x5e5a
        MOVI48           R3, 2147483648   # 0x5e5e
        C_AND            R3, R4   # 0x5e64
        C_OR             R2, R3   # 0x5e66
        MOVI48           R3, 2147483647   # 0x5e68
        MOV_P            R2, 0, R3, R0, R0   # 0x5e6e
        C_FMUL           R1, R2   # 0x5e72
        ST_LOCAL         R1, 92   # 0x5e74
        C_FMUL           R10, R2   # 0x5e78
        ST_LOCAL         R10, 88   # 0x5e7a
        C_FMUL           R8, R2   # 0x5e7e
        C_BRA            L5e90   # 0x5e80
L5e82:  MOVI48           R14, 8388607   # 0x5e82
        C_BRA            L5ea4   # 0x5e88
L5e8a:  MOVI48           R14, 8388607   # 0x5e8a
L5e90:  SETP_LE_F_NP     P0, R0, R4, R5   # 0x5e90
        LD_LOCAL         R4, 96   # 0x5e94
        LD_LOCAL         R5, 100   # 0x5e98
        LD_LOCAL         R3, 20   # 0x5e9c
        BRA_PRED         0, L6638   # 0x5ea0
L5ea4:  LD_LOCAL         R2, 152   # 0x5ea4
        C_FMUL           R2, R8   # 0x5ea8
        ST_LOCAL         R2, 152   # 0x5eaa
        LD_LOCAL         R2, 156   # 0x5eae
        LD_LOCAL         R1, 88   # 0x5eb2
        C_FMUL           R2, R1   # 0x5eb6
        ST_LOCAL         R2, 156   # 0x5eb8
        LD_LOCAL         R2, 160   # 0x5ebc
        LD_LOCAL         R10, 92   # 0x5ec0
        C_FMUL           R2, R10   # 0x5ec4
        ST_LOCAL         R2, 160   # 0x5ec6
        LD_LOCAL         R1, 68   # 0x5eca
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x5ece
        BRA_PRED         0, L65ce   # 0x5ed2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x5ed6
        ST_LOCAL         R8, 116   # 0x5eda
        BRA_PRED         0, L665a   # 0x5ede
        ST_LOCAL         R6, 72   # 0x5ee2
        ST_LOCAL         R12, 76   # 0x5ee6
        LD_LOCAL         R0, 88   # 0x5eea
        ST_LOCAL         R0, 88   # 0x5eee
        ST_LOCAL         R10, 92   # 0x5ef2
        MOVI48           R4, 1065353216   # 0x5ef6
        MOVI48           R5, 864026624   # 0x5efc
        MOVI48           R6, 3212836864   # 0x5f02
        LD_LOCAL         R7, 164   # 0x5f08
L5f0c:  SHLI             R0, R7, 13   # 0x5f0c
        C_XOR            R0, R7   # 0x5f10
        SHRI             R1, R0, 17   # 0x5f12
        C_XOR            R0, R1   # 0x5f16
        SHLI             R1, R0, 5   # 0x5f18
        C_XOR            R1, R0   # 0x5f1c
        SHLI             R0, R1, 13   # 0x5f1e
        C_XOR            R0, R1   # 0x5f22
        SHRI             R2, R0, 17   # 0x5f24
        C_XOR            R0, R2   # 0x5f28
        SHLI             R2, R0, 5   # 0x5f2a
        XOR              R7, R2, R0, R0   # 0x5f2e
        C_SHRI           R1, 8   # 0x5f32
        SHRI             R0, R7, 8   # 0x5f34
        CVT_F32_U32      R0, R0, R0, R0   # 0x5f38
        CVT_F32_U32      R1, R1, R0, R0   # 0x5f3c
        C_FMUL           R0, R5   # 0x5f40
        C_FMUL           R1, R5   # 0x5f42
        C_FADD           R0, R0   # 0x5f44
        C_FADD           R1, R1   # 0x5f46
        C_FADD           R0, R6   # 0x5f48
        C_FADD           R1, R6   # 0x5f4a
        FMUL             R2, R0, R0, R0   # 0x5f4c
        FFMA_ACC_F0      R2, R1, R1   # 0x5f50
        SETP_LE_F_NP     P0, R0, R4, R2   # 0x5f52
        BRA_PRED         0, L5f0c   # 0x5f56
        ST_LOCAL         R7, 164   # 0x5f5a
        FSUB             R8, R4, R2, R0   # 0x5f5e
        FMUL             R2, R8, R13, R0   # 0x5f62
        MOVI48           R3, 8388608   # 0x5f66
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x5f6c
        SEL              R2, 0, R2, R8, R0   # 0x5f70
        MOVI48           R6, 1065353216   # 0x5f74
        MOVI             R3, 0   # 0x5f7a
        MOVI             R4, 24   # 0x5f7e
        SEL              R3, 0, R4, R3, R0   # 0x5f82
        MOVI             R10, 0   # 0x5f86
        SHRI             R4, R2, 23   # 0x5f8a
        SUB              R3, R4, R3, R0   # 0x5f8e
        C_AND            R2, R14   # 0x5f92
        ADDI             R5, R3, -127   # 0x5f94
        ANDI             R3, R5, 1   # 0x5f98
        SHLI             R3, R3, 23   # 0x5f9c
        C_OR             R2, R3   # 0x5fa0
        C_ADD            R2, R6   # 0x5fa2
        RSQRT_F32        R3, R2, R0, R0   # 0x5fa4
        FMUL             R4, R2, R3, R0   # 0x5fa8
        MOVI48           R9, 1056964608   # 0x5fac
        C_FMUL           R3, R9   # 0x5fb2
        FNEG_F0          R7, R4, R0, R0   # 0x5fb4
        FFMA_F0          R7, R7, R3, R9   # 0x5fb8
        FFMA_ACC_F0      R4, R4, R7   # 0x5fbc
        FNEG_F0          R9, R4, R0, R0   # 0x5fbe
        FFMA_ACC_F0      R2, R9, R4   # 0x5fc2
        FFMA_ACC_F0      R3, R3, R7   # 0x5fc4
        FFMA_F0          R2, R2, R3, R4   # 0x5fc6
        ST_LOCAL         R2, 28   # 0x5fca
        FABS_F0          R2, R11, R0, R0   # 0x5fce
        MOVI48           R3, 1036831949   # 0x5fd2
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x5fd8
        MOVI             R7, 0   # 0x5fdc
        SEL              R3, 0, R7, R6, R0   # 0x5fe0
        SEL              R4, 0, R6, R7, R0   # 0x5fe4
        LD_LOCAL         R11, 72   # 0x5fe8
        FMUL             R2, R4, R11, R0   # 0x5fec
        LD_LOCAL         R12, 60   # 0x5ff0
        FMUL             R9, R3, R12, R0   # 0x5ff4
        FSUB             R14, R9, R2, R0   # 0x5ff8
        ST_LOCAL         R14, 24   # 0x5ffc
        LD_LOCAL         R2, 64   # 0x6000
        C_FMUL           R3, R2   # 0x6004
        FMUL             R9, R11, R7, R0   # 0x6006
        FSUB             R3, R9, R3, R0   # 0x600a
        ST_LOCAL         R3, 20   # 0x600e
        C_FMUL           R4, R2   # 0x6012
        FMUL             R9, R12, R7, R0   # 0x6014
        FSUB             R2, R4, R9, R0   # 0x6018
        ST_LOCAL         R2, 16   # 0x601c
        FMUL             R9, R2, R2, R0   # 0x6020
        FFMA_ACC_F0      R9, R3, R3   # 0x6024
        FFMA_ACC_F0      R9, R14, R14   # 0x6026
        FMUL             R11, R9, R13, R0   # 0x6028
        MOVI48           R3, 8388608   # 0x602c
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x6032
        SEL              R11, 0, R11, R9, R0   # 0x6036
        MOVI             R2, 24   # 0x603a
        SEL              R12, 0, R2, R10, R0   # 0x603e
        MOVI48           R2, 1266679808   # 0x6042
        SHRI             R13, R11, 23   # 0x6048
        SUB              R12, R13, R12, R0   # 0x604c
        MOVI48           R4, 8388607   # 0x6050
        AND              R13, R11, R4, R0   # 0x6056
        ADDI             R11, R12, -127   # 0x605a
        ANDI             R12, R11, 1   # 0x605e
        SHLI             R12, R12, 23   # 0x6062
        C_OR             R12, R13   # 0x6066
        C_ADD            R12, R6   # 0x6068
        RSQRT_F32        R13, R12, R0, R0   # 0x606a
        FMUL             R14, R12, R13, R0   # 0x606e
        MOVI48           R6, 1056964608   # 0x6072
        C_FMUL           R13, R6   # 0x6078
        FNEG_F0          R4, R14, R0, R0   # 0x607a
        FFMA_F0          R4, R4, R13, R6   # 0x607e
        MOVI48           R10, 1056964608   # 0x6082
        FFMA_ACC_F0      R14, R14, R4   # 0x6088
        FNEG_F0          R6, R14, R0, R0   # 0x608a
        FFMA_F0          R6, R6, R14, R12   # 0x608e
        FFMA_F0          R4, R13, R4, R13   # 0x6092
        FFMA_F0          R4, R6, R4, R14   # 0x6096
        ANDI             R5, R5, 1022   # 0x609a
        SHLI             R5, R5, 22   # 0x609e
        LD_LOCAL         R6, 28   # 0x60a2
        C_ADD            R5, R6   # 0x60a6
        MOVI48           R7, 2139095040   # 0x60a8
        SETP_EQ_NP       P0, R0, R8, R7   # 0x60ae
        MOV_P            R5, 0, R8, R0, R0   # 0x60b2
        MOVI48           R12, 2147483647   # 0x60b6
        AND              R13, R8, R12, R0   # 0x60bc
        ST_LOCAL         R13, 68   # 0x60c0
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x60c4
        MOV_P            R5, 0, R8, R0, R0   # 0x60c8
        SETP_LT_NPI      P0, R0, R8, 0   # 0x60cc
        SEL              R6, 0, R12, R5, R0   # 0x60d0
        SETP_NE_NPI      P0, R0, R13, 0   # 0x60d4
        MOV_P            R5, 0, R6, R0, R0   # 0x60d8
        ANDI             R6, R11, 1022   # 0x60dc
        SHLI             R6, R6, 22   # 0x60e0
        ADD              R8, R4, R6, R0   # 0x60e4
        SETP_EQ_NP       P0, R0, R9, R7   # 0x60e8
        MOV_P            R8, 0, R9, R0, R0   # 0x60ec
        AND              R4, R9, R12, R0   # 0x60f0
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x60f4
        MOV_P            R8, 0, R9, R0, R0   # 0x60f8
        SETP_LT_NPI      P0, R0, R9, 0   # 0x60fc
        SEL              R6, 0, R12, R8, R0   # 0x6100
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6104
        MOV_P            R8, 0, R6, R0, R0   # 0x6108
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x610c
        MOV_P            R8, 0, R12, R0, R0   # 0x6110
        AND              R9, R8, R12, R0   # 0x6114
        FMUL             R4, R9, R2, R0   # 0x6118
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x611c
        SEL              R12, 0, R4, R9, R0   # 0x6120
        MOVI48           R2, 8388607   # 0x6124
        AND              R4, R12, R2, R0   # 0x612a
        MOVI48           R2, 1065353216   # 0x612e
        C_OR             R4, R2   # 0x6134
        RCP_F32          R6, R4, R0, R0   # 0x6136
        FNEG_F0          R11, R4, R0, R0   # 0x613a
        FFMA_F0          R13, R11, R6, R2   # 0x613e
        FFMA_ACC_F0      R6, R6, R13   # 0x6142
        FFMA_F0          R13, R11, R6, R2   # 0x6144
        FFMA_ACC_F0      R6, R6, R13   # 0x6148
        FFMA_F0          R13, R11, R6, R2   # 0x614a
        FFMA_ACC_F0      R6, R13, R6   # 0x614e
        ADDI             R13, R6, -1   # 0x6150
        FSUB             R14, R6, R13, R0   # 0x6154
        C_FMUL           R14, R10   # 0x6158
        FFMA_ACC_F0      R2, R11, R6   # 0x615a
        FFMA_F0          R4, R4, R14, R2   # 0x615c
        ANDI             R14, R6, 1   # 0x6160
        SETP_NE_NPI      P1, R0, R14, 0   # 0x6164
        SEL              R14, 1, R13, R6, R0   # 0x6168
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x616c
        SEL              R7, 2, R14, R6, R0   # 0x6170
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x6174
        MOV_P            R7, 2, R13, R0, R0   # 0x6178
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x617c
        SEL              R4, 2, R7, R6, R0   # 0x6180
        ADDI             R7, R6, 1   # 0x6184
        FSUB             R6, R7, R6, R0   # 0x6188
        SEL              R13, 1, R7, R4, R0   # 0x618c
        C_FMUL           R6, R10   # 0x6190
        FFMA_F0          R6, R11, R6, R2   # 0x6192
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6196
        SEL              R13, 1, R13, R4, R0   # 0x619a
        MOVI             R14, 0   # 0x619e
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x61a2
        MOV_P            R13, 1, R7, R0, R0   # 0x61a6
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x61aa
        MOV_P            R4, 1, R13, R0, R0   # 0x61ae
        SHRI             R2, R12, 23   # 0x61b2
        MOVI             R7, 24   # 0x61b6
        MOVI             R3, 0   # 0x61ba
        SEL              R6, 0, R7, R3, R0   # 0x61be
        SUB              R2, R6, R2, R0   # 0x61c2
        SHRI             R6, R4, 23   # 0x61c6
        ADD              R12, R6, R2, R0   # 0x61ca
        MOVI48           R2, 4294967170   # 0x61ce
        C_SUB            R2, R12   # 0x61d4
        SETP_LT_NP       P0, R0, R7, R2   # 0x61d6
        ST_PRED_LOCAL    1, 228   # 0x61da
        MOV_P            R2, 0, R7, R0, R0   # 0x61de
        MOVI             R3, 1   # 0x61e2
        SHL              R6, R3, R2, R0   # 0x61e6
        ADDI             R6, R6, -1   # 0x61ea
        MOVI48           R10, 1065353216   # 0x61ee
        FFMA_F0          R7, R11, R4, R10   # 0x61f4
        MOVI48           R11, 8388607   # 0x61f8
        C_AND            R4, R11   # 0x61fe
        MOVI48           R11, 8388608   # 0x6200
        C_OR             R11, R4   # 0x6206
        C_AND            R6, R11   # 0x6208
        C_SHR            R11, R2   # 0x620a
        ADDI             R2, R2, -1   # 0x620c
        SHL              R2, R3, R2, R0   # 0x6210
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x6214
        ST_PRED_LOCAL    1, 232   # 0x6218
        MOVI48           R13, 1266679808   # 0x621c
        SETP_EQ_NP       P2, R0, R6, R2   # 0x6222
        SHLI             R2, R12, 23   # 0x6226
        C_OR             R2, R4   # 0x622a
        ANDI             R4, R11, 1   # 0x622c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6230
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x6234
        PAND             P0, 1, 0   # 0x6238
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x623a
        POR              P0, 1, 0   # 0x623e
        PAND             P0, 2, 0   # 0x6240
        LD_PRED_LOCAL    2, 228   # 0x6242
        POR              P0, 1, 0   # 0x6246
        ADDI_P           R11, 0, R11, 1   # 0x6248
        MOVI             R6, 0   # 0x624c
        LD_PRED_LOCAL    1, 228   # 0x6250
        MOV_P            R11, 0, R6, R0, R0   # 0x6254
        C_ADD            R2, R10   # 0x6258
        MOVI48           R3, 4294967169   # 0x625a
        SETP_LT_NP       P0, R0, R3, R12   # 0x6260
        MOV_P            R11, 0, R2, R0, R0   # 0x6264
        MOVI             R2, 127   # 0x6268
        SETP_LT_NP       P0, R0, R2, R12   # 0x626c
        MOVI48           R4, 2139095040   # 0x6270
        MOV_P            R11, 0, R4, R0, R0   # 0x6276
        SETP_EQ_NP       P0, R0, R9, R4   # 0x627a
        MOV_P            R11, 0, R6, R0, R0   # 0x627e
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x6282
        MOV_P            R11, 0, R4, R0, R0   # 0x6286
        MOVI48           R2, 2147483648   # 0x628a
        C_AND            R2, R8   # 0x6290
        C_OR             R2, R11   # 0x6292
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x6294
        MOVI48           R12, 2147483647   # 0x6298
        MOV_P            R2, 0, R12, R0, R0   # 0x629e
        LD_LOCAL         R3, 24   # 0x62a2
        C_FMUL           R3, R2   # 0x62a6
        LD_LOCAL         R14, 20   # 0x62a8
        C_FMUL           R14, R2   # 0x62ac
        LD_LOCAL         R4, 16   # 0x62ae
        C_FMUL           R2, R4   # 0x62b2
        LD_LOCAL         R11, 60   # 0x62b4
        FMUL             R4, R11, R2, R0   # 0x62b8
        LD_LOCAL         R7, 72   # 0x62bc
        FMUL             R6, R7, R14, R0   # 0x62c0
        FSUB             R4, R6, R4, R0   # 0x62c4
        FMUL             R6, R7, R3, R0   # 0x62c8
        C_MOV            R9, R7   # 0x62cc
        LD_LOCAL         R10, 64   # 0x62ce
        FMUL             R7, R10, R2, R0   # 0x62d2
        FSUB             R6, R7, R6, R0   # 0x62d6
        FMUL             R7, R10, R14, R0   # 0x62da
        FMUL             R8, R11, R3, R0   # 0x62de
        FSUB             R7, R8, R7, R0   # 0x62e2
        C_FMUL           R3, R1   # 0x62e6
        C_FMUL           R14, R1   # 0x62e8
        C_FMUL           R2, R1   # 0x62ea
        FFMA_F0          R1, R7, R0, R2   # 0x62ec
        FFMA_F0          R2, R6, R0, R14   # 0x62f0
        FFMA_F0          R0, R4, R0, R3   # 0x62f4
        MOVI48           R3, 953267991   # 0x62f8
        LD_LOCAL         R4, 56   # 0x62fe
        FFMA_ACC_F0      R4, R10, R3   # 0x6302
        ST_LOCAL         R4, 28   # 0x6304
        LD_LOCAL         R4, 52   # 0x6308
        FFMA_ACC_F0      R4, R11, R3   # 0x630c
        ST_LOCAL         R4, 32   # 0x630e
        LD_LOCAL         R4, 44   # 0x6312
        FFMA_F0          R3, R9, R3, R4   # 0x6316
        ST_LOCAL         R3, 36   # 0x631a
        LD_LOCAL         R3, 68   # 0x631e
        MOVI48           R4, 2139095040   # 0x6322
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x6328
        MOV_P            R5, 0, R12, R0, R0   # 0x632c
        FFMA_F0          R3, R10, R5, R0   # 0x6330
        ST_LOCAL         R3, 24   # 0x6334
        MOVI             R10, 0   # 0x6338
        FFMA_F0          R0, R11, R5, R2   # 0x633c
        FFMA_ACC_F0      R1, R9, R5   # 0x6340
        ST_LOCAL         R1, 16   # 0x6342
        FMUL             R1, R1, R1, R0   # 0x6346
        FFMA_ACC_F0      R1, R0, R0   # 0x634a
        FFMA_F0          R2, R3, R3, R1   # 0x634c
        FMUL             R1, R2, R13, R0   # 0x6350
        MOVI48           R8, 8388608   # 0x6354
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x635a
        SEL              R1, 0, R1, R2, R0   # 0x635e
        MOVI             R3, 24   # 0x6362
        SEL              R3, 0, R3, R10, R0   # 0x6366
        SHRI             R4, R1, 23   # 0x636a
        SUB              R3, R4, R3, R0   # 0x636e
        MOVI48           R4, 8388607   # 0x6372
        C_AND            R1, R4   # 0x6378
        ADDI             R3, R3, -127   # 0x637a
        ANDI             R4, R3, 1   # 0x637e
        SHLI             R4, R4, 23   # 0x6382
        C_OR             R1, R4   # 0x6386
        MOVI48           R4, 1065353216   # 0x6388
        C_ADD            R1, R4   # 0x638e
        RSQRT_F32        R4, R1, R0, R0   # 0x6390
        FMUL             R5, R1, R4, R0   # 0x6394
        MOVI48           R7, 1056964608   # 0x6398
        C_FMUL           R4, R7   # 0x639e
        FNEG_F0          R6, R5, R0, R0   # 0x63a0
        FFMA_F0          R6, R6, R4, R7   # 0x63a4
        MOVI48           R14, 1056964608   # 0x63a8
        FFMA_ACC_F0      R5, R5, R6   # 0x63ae
        FNEG_F0          R7, R5, R0, R0   # 0x63b0
        FFMA_ACC_F0      R1, R7, R5   # 0x63b4
        FFMA_ACC_F0      R4, R4, R6   # 0x63b6
        FFMA_F0          R1, R1, R4, R5   # 0x63b8
        ANDI             R3, R3, 1022   # 0x63bc
        SHLI             R3, R3, 22   # 0x63c0
        C_ADD            R1, R3   # 0x63c4
        MOVI48           R6, 2139095040   # 0x63c6
        SETP_EQ_NP       P0, R0, R2, R6   # 0x63cc
        MOV_P            R1, 0, R2, R0, R0   # 0x63d0
        MOVI48           R5, 2147483647   # 0x63d4
        AND              R3, R2, R5, R0   # 0x63da
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x63de
        MOV_P            R1, 0, R2, R0, R0   # 0x63e2
        SETP_LT_NPI      P0, R0, R2, 0   # 0x63e6
        SEL              R2, 0, R5, R1, R0   # 0x63ea
        SETP_NE_NPI      P0, R0, R3, 0   # 0x63ee
        MOV_P            R1, 0, R2, R0, R0   # 0x63f2
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x63f6
        MOV_P            R1, 0, R5, R0, R0   # 0x63fa
        AND              R4, R1, R5, R0   # 0x63fe
        FMUL             R2, R4, R13, R0   # 0x6402
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x6406
        SEL              R3, 0, R2, R4, R0   # 0x640a
        MOVI48           R2, 8388607   # 0x640e
        C_AND            R2, R3   # 0x6414
        MOVI48           R9, 1065353216   # 0x6416
        OR               R5, R2, R9, R0   # 0x641c
        RCP_F32          R6, R5, R0, R0   # 0x6420
        FNEG_F0          R2, R5, R0, R0   # 0x6424
        FFMA_F0          R7, R2, R6, R9   # 0x6428
        FFMA_ACC_F0      R6, R6, R7   # 0x642c
        FFMA_F0          R7, R2, R6, R9   # 0x642e
        FFMA_ACC_F0      R6, R6, R7   # 0x6432
        FFMA_F0          R7, R2, R6, R9   # 0x6434
        FFMA_ACC_F0      R6, R7, R6   # 0x6438
        ADDI             R7, R6, -1   # 0x643a
        FSUB             R8, R6, R7, R0   # 0x643e
        C_FMUL           R8, R14   # 0x6442
        FFMA_ACC_F0      R9, R2, R6   # 0x6444
        MOVI48           R12, 1065353216   # 0x6446
        FFMA_F0          R5, R5, R8, R9   # 0x644c
        ANDI             R8, R6, 1   # 0x6450
        SETP_NE_NPI      P1, R0, R8, 0   # 0x6454
        SEL              R8, 1, R7, R6, R0   # 0x6458
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x645c
        SEL              R8, 2, R8, R6, R0   # 0x6460
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x6464
        MOV_P            R8, 2, R7, R0, R0   # 0x6468
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x646c
        SEL              R5, 2, R8, R6, R0   # 0x6470
        ADDI             R7, R6, 1   # 0x6474
        FSUB             R6, R7, R6, R0   # 0x6478
        C_FMUL           R6, R14   # 0x647c
        SEL              R8, 1, R7, R5, R0   # 0x647e
        FFMA_F0          R6, R2, R6, R9   # 0x6482
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6486
        SEL              R8, 1, R8, R5, R0   # 0x648a
        MOVI             R11, 0   # 0x648e
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x6492
        MOV_P            R8, 1, R7, R0, R0   # 0x6496
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x649a
        MOV_P            R5, 1, R8, R0, R0   # 0x649e
        SHRI             R3, R3, 23   # 0x64a2
        MOVI             R7, 24   # 0x64a6
        SEL              R6, 0, R7, R10, R0   # 0x64aa
        SUB              R3, R6, R3, R0   # 0x64ae
        SHRI             R6, R5, 23   # 0x64b2
        C_ADD            R3, R6   # 0x64b6
        MOVI48           R6, 4294967170   # 0x64b8
        C_SUB            R6, R3   # 0x64be
        SETP_LT_NP       P0, R0, R7, R6   # 0x64c0
        ST_PRED_LOCAL    1, 228   # 0x64c4
        MOVI             R7, 24   # 0x64c8
        MOV_P            R6, 0, R7, R0, R0   # 0x64cc
        FFMA_F0          R7, R2, R5, R12   # 0x64d0
        MOVI48           R2, 8388607   # 0x64d4
        C_AND            R5, R2   # 0x64da
        ADDI             R2, R6, -1   # 0x64dc
        MOVI             R9, 1   # 0x64e0
        SHL              R8, R9, R2, R0   # 0x64e4
        C_SHL            R9, R6   # 0x64e8
        MOVI48           R2, 8388608   # 0x64ea
        OR               R11, R5, R2, R0   # 0x64f0
        SHR              R2, R11, R6, R0   # 0x64f4
        ADDI             R6, R9, -1   # 0x64f8
        C_AND            R6, R11   # 0x64fc
        MOVI48           R14, 8388607   # 0x64fe
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x6504
        ST_PRED_LOCAL    1, 232   # 0x6508
        MOVI48           R9, 2147483647   # 0x650c
        SETP_EQ_NP       P0, R0, R6, R8   # 0x6512
        ST_PRED_LOCAL    1, 236   # 0x6516
        SHLI             R6, R3, 23   # 0x651a
        C_OR             R5, R6   # 0x651e
        ANDI             R6, R2, 1   # 0x6520
        SETP_NE_NPI      P0, R0, R6, 0   # 0x6524
        MOVI             R6, 0   # 0x6528
        SETP_LT_F_NP     P1, R0, R6, R7   # 0x652c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6530
        PAND             P0, 2, 0   # 0x6534
        POR              P0, 1, 0   # 0x6536
        LD_PRED_LOCAL    2, 232   # 0x6538
        PAND             P0, 1, 0   # 0x653c
        C_ADD            R5, R12   # 0x653e
        LD_PRED_LOCAL    2, 228   # 0x6540
        POR              P0, 1, 0   # 0x6544
        ADDI_P           R2, 0, R2, 1   # 0x6546
        LD_PRED_LOCAL    1, 228   # 0x654a
        MOV_P            R2, 0, R10, R0, R0   # 0x654e
        MOVI48           R6, 4294967169   # 0x6552
        SETP_LT_NP       P0, R0, R6, R3   # 0x6558
        MOV_P            R2, 0, R5, R0, R0   # 0x655c
        MOVI             R5, 127   # 0x6560
        SETP_LT_NP       P0, R0, R5, R3   # 0x6564
        MOVI48           R5, 2139095040   # 0x6568
        MOV_P            R2, 0, R5, R0, R0   # 0x656e
        SETP_EQ_NP       P0, R0, R4, R5   # 0x6572
        MOV_P            R2, 0, R10, R0, R0   # 0x6576
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x657a
        MOV_P            R2, 0, R5, R0, R0   # 0x657e
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x6582
        MOVI48           R3, 2147483648   # 0x6586
        C_AND            R1, R3   # 0x658c
        C_OR             R1, R2   # 0x658e
        LD_LOCAL         R2, 24   # 0x6590
        MOV_P            R1, 0, R9, R0, R0   # 0x6594
        C_FMUL           R2, R1   # 0x6598
        C_FMUL           R0, R1   # 0x659a
        ST_LOCAL         R0, 20   # 0x659c
        LD_LOCAL         R0, 16   # 0x65a0
        C_FMUL           R1, R0   # 0x65a4
        ST_LOCAL         R1, 16   # 0x65a6
        LD_LOCAL         R3, 128   # 0x65aa
        LD_LOCAL         R4, 132   # 0x65ae
        LD_LOCAL         R5, 136   # 0x65b2
        LD_LOCAL         R0, 92   # 0x65b6
        LD_LOCAL         R0, 88   # 0x65ba
        LD_LOCAL         R8, 116   # 0x65be
        LD_LOCAL         R0, 40   # 0x65c2
        LD_LOCAL         R12, 76   # 0x65c6
        BRA              L705a   # 0x65ca
L65ce:  MOVI48           R1, 953267991   # 0x65ce
        LD_LOCAL         R2, 56   # 0x65d4
        LD_LOCAL         R7, 64   # 0x65d8
        FFMA_ACC_F0      R2, R7, R1   # 0x65dc
        ST_LOCAL         R2, 28   # 0x65de
        LD_LOCAL         R2, 52   # 0x65e2
        LD_LOCAL         R7, 60   # 0x65e6
        FFMA_ACC_F0      R2, R7, R1   # 0x65ea
        ST_LOCAL         R2, 32   # 0x65ec
        LD_LOCAL         R2, 44   # 0x65f0
        FFMA_F0          R1, R6, R1, R2   # 0x65f4
        ST_LOCAL         R1, 36   # 0x65f8
        MOVI48           R1, 3221225472   # 0x65fc
        C_FMUL           R0, R1   # 0x6602
        LD_LOCAL         R2, 24   # 0x6604
        FFMA_ACC_F0      R2, R5, R0   # 0x6608
        FFMA_ACC_F0      R3, R4, R0   # 0x660a
        ST_LOCAL         R3, 20   # 0x660c
        LD_LOCAL         R1, 16   # 0x6610
        FFMA_ACC_F0      R1, R11, R0   # 0x6614
        ST_LOCAL         R1, 16   # 0x6616
        MOVI             R10, 0   # 0x661a
        LD_LOCAL         R3, 128   # 0x661e
        LD_LOCAL         R4, 132   # 0x6622
        LD_LOCAL         R5, 136   # 0x6626
        LD_LOCAL         R0, 40   # 0x662a
        MOVI48           R9, 2147483647   # 0x662e
        BRA              L705a   # 0x6634
L6638:  LD_LOCAL         R3, 128   # 0x6638
        LD_LOCAL         R4, 132   # 0x663c
        LD_LOCAL         R5, 136   # 0x6640
        LD_LOCAL         R2, 24   # 0x6644
        LD_LOCAL         R0, 40   # 0x6648
        MOVI48           R9, 2147483647   # 0x664c
        LD_LOCAL         R10, 80   # 0x6652
        BRA              L705a   # 0x6656
L665a:  SETP_LT_F_NPI    P0, R0, R0, 0   # 0x665a
        MOVI48           R1, 1055100474   # 0x665e
        MOVI48           R2, 1074790400   # 0x6664
        SEL              R1, 0, R1, R2, R0   # 0x666a
        ST_LOCAL         R1, 32   # 0x666e
        C_MOV            R2, R0   # 0x6672
        LD_LOCAL         R0, 16   # 0x6674
        FMUL             R1, R0, R6, R0   # 0x6678
        LD_LOCAL         R8, 60   # 0x667c
        FFMA_ACC_F0      R1, R3, R8   # 0x6680
        LD_LOCAL         R8, 24   # 0x6682
        LD_LOCAL         R10, 64   # 0x6686
        FFMA_F0          R14, R8, R10, R1   # 0x668a
        MOVI48           R1, 3221225472   # 0x668e
        ST_LOCAL         R2, 36   # 0x6694
        FMUL             R1, R2, R1, R0   # 0x6698
        FFMA_ACC_F0      R8, R5, R1   # 0x669c
        ST_LOCAL         R8, 68   # 0x669e
        FFMA_F0          R8, R4, R1, R3   # 0x66a2
        ST_LOCAL         R8, 80   # 0x66a6
        FFMA_F0          R1, R11, R1, R0   # 0x66aa
        ST_LOCAL         R1, 104   # 0x66ae
        C_MOV            R1, R4   # 0x66b2
        ST_LOCAL         R14, 28   # 0x66b4
        FMUL             R4, R14, R14, R0   # 0x66b8
        MOVI48           R8, 1065353216   # 0x66bc
        FSUB             R4, R8, R4, R0   # 0x66c2
        LD_LOCAL         R0, 32   # 0x66c6
        C_FMUL           R4, R0   # 0x66ca
        FSUB             R8, R8, R4, R0   # 0x66cc
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x66d0
        C_MOV            R14, R5   # 0x66d4
        MOVI             R5, 24   # 0x66d6
        BRA_PRED         0, L6d36   # 0x66da
        ST_LOCAL         R6, 72   # 0x66de
        ST_LOCAL         R12, 76   # 0x66e2
        C_MOV            R10, R1   # 0x66e6
        LD_LOCAL         R1, 116   # 0x66e8
        LD_LOCAL         R1, 88   # 0x66ec
        ST_LOCAL         R1, 88   # 0x66f0
        LD_LOCAL         R1, 92   # 0x66f4
        ST_LOCAL         R1, 92   # 0x66f8
        FMUL             R3, R8, R13, R0   # 0x66fc
        MOVI48           R1, 8388608   # 0x6700
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x6706
        SEL              R3, 0, R3, R8, R0   # 0x670a
        SEL              R4, 0, R5, R7, R0   # 0x670e
        SHRI             R5, R3, 23   # 0x6712
        SUB              R4, R5, R4, R0   # 0x6716
        MOVI48           R0, 8388607   # 0x671a
        C_AND            R3, R0   # 0x6720
        ADDI             R4, R4, -127   # 0x6722
        ANDI             R5, R4, 1   # 0x6726
        SHLI             R5, R5, 23   # 0x672a
        C_OR             R3, R5   # 0x672e
        MOVI48           R12, 1065353216   # 0x6730
        C_ADD            R3, R12   # 0x6736
        RSQRT_F32        R5, R3, R0, R0   # 0x6738
        FMUL             R6, R3, R5, R0   # 0x673c
        MOVI48           R1, 1056964608   # 0x6740
        C_FMUL           R5, R1   # 0x6746
        FNEG_F0          R7, R6, R0, R0   # 0x6748
        FFMA_F0          R7, R7, R5, R1   # 0x674c
        FFMA_ACC_F0      R6, R6, R7   # 0x6750
        C_MOV            R2, R8   # 0x6752
        FNEG_F0          R8, R6, R0, R0   # 0x6754
        FFMA_ACC_F0      R3, R8, R6   # 0x6758
        FFMA_ACC_F0      R5, R5, R7   # 0x675a
        FFMA_F0          R3, R3, R5, R6   # 0x675c
        ANDI             R4, R4, 1022   # 0x6760
        SHLI             R4, R4, 22   # 0x6764
        C_ADD            R3, R4   # 0x6768
        SETP_EQ_NP       P0, R0, R2, R9   # 0x676a
        MOV_P            R3, 0, R2, R0, R0   # 0x676e
        MOVI48           R1, 2147483647   # 0x6772
        AND              R4, R2, R1, R0   # 0x6778
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x677c
        MOV_P            R3, 0, R2, R0, R0   # 0x6780
        ST_LOCAL         R2, 108   # 0x6784
        SETP_LT_NPI      P0, R0, R2, 0   # 0x6788
        SEL              R5, 0, R1, R3, R0   # 0x678c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6790
        MOV_P            R3, 0, R5, R0, R0   # 0x6794
        LD_LOCAL         R0, 36   # 0x6798
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x679c
        MOVI48           R0, 1059760811   # 0x67a0
        MOVI48           R5, 1069547520   # 0x67a6
        SEL              R0, 0, R0, R5, R0   # 0x67ac
        POR              P1, 0, 0   # 0x67b0
        ST_PRED_LOCAL    2, 224   # 0x67b2
        SETP_LT_U_NP     P0, R0, R9, R4   # 0x67b6
        MOV_P            R3, 0, R1, R0, R0   # 0x67ba
        LD_LOCAL         R4, 16   # 0x67be
        C_FMUL           R4, R0   # 0x67c2
        LD_LOCAL         R5, 20   # 0x67c4
        C_FMUL           R5, R0   # 0x67c8
        LD_LOCAL         R6, 24   # 0x67ca
        C_FMUL           R6, R0   # 0x67ce
        LD_LOCAL         R2, 28   # 0x67d0
        C_FMUL           R0, R2   # 0x67d4
        C_FADD           R0, R3   # 0x67d6
        FNEG_F0          R3, R0, R0, R0   # 0x67d8
        MOV_P            R3, 1, R0, R0, R0   # 0x67dc
        FMUL             R0, R14, R3, R0   # 0x67e0
        FSUB             R2, R6, R0, R0   # 0x67e4
        ST_LOCAL         R2, 16   # 0x67e8
        FMUL             R0, R10, R3, R0   # 0x67ec
        FSUB             R0, R5, R0, R0   # 0x67f0
        C_FMUL           R3, R11   # 0x67f4
        FSUB             R3, R4, R3, R0   # 0x67f6
        ST_LOCAL         R3, 20   # 0x67fa
        FMUL             R4, R3, R3, R0   # 0x67fe
        FFMA_ACC_F0      R4, R0, R0   # 0x6802
        FFMA_F0          R7, R2, R2, R4   # 0x6804
        FMUL             R4, R7, R13, R0   # 0x6808
        MOVI48           R2, 8388608   # 0x680c
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x6812
        SEL              R4, 0, R4, R7, R0   # 0x6816
        MOVI             R3, 24   # 0x681a
        MOVI             R5, 0   # 0x681e
        SEL              R6, 0, R3, R5, R0   # 0x6822
        SHRI             R8, R4, 23   # 0x6826
        SUB              R6, R8, R6, R0   # 0x682a
        MOVI48           R3, 8388607   # 0x682e
        C_AND            R4, R3   # 0x6834
        ADDI             R6, R6, -127   # 0x6836
        ANDI             R8, R6, 1   # 0x683a
        SHLI             R8, R8, 23   # 0x683e
        C_OR             R4, R8   # 0x6842
        C_ADD            R4, R12   # 0x6844
        RSQRT_F32        R8, R4, R0, R0   # 0x6846
        MOVI48           R5, 2139095040   # 0x684a
        FMUL             R9, R4, R8, R0   # 0x6850
        MOVI48           R12, 1056964608   # 0x6854
        C_FMUL           R8, R12   # 0x685a
        MOVI48           R3, 1065353216   # 0x685c
        FNEG_F0          R10, R9, R0, R0   # 0x6862
        FFMA_F0          R10, R10, R8, R12   # 0x6866
        FFMA_ACC_F0      R9, R9, R10   # 0x686a
        MOVI48           R12, 8388607   # 0x686c
        FNEG_F0          R11, R9, R0, R0   # 0x6872
        FFMA_ACC_F0      R4, R11, R9   # 0x6876
        FFMA_ACC_F0      R8, R8, R10   # 0x6878
        FFMA_F0          R4, R4, R8, R9   # 0x687a
        ANDI             R6, R6, 1022   # 0x687e
        SHLI             R6, R6, 22   # 0x6882
        C_ADD            R4, R6   # 0x6886
        SETP_EQ_NP       P0, R0, R7, R5   # 0x6888
        MOV_P            R4, 0, R7, R0, R0   # 0x688c
        AND              R6, R7, R1, R0   # 0x6890
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x6894
        MOV_P            R4, 0, R7, R0, R0   # 0x6898
        SETP_LT_NPI      P0, R0, R7, 0   # 0x689c
        SEL              R7, 0, R1, R4, R0   # 0x68a0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x68a4
        MOV_P            R4, 0, R7, R0, R0   # 0x68a8
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x68ac
        MOV_P            R4, 0, R1, R0, R0   # 0x68b0
        AND              R7, R4, R1, R0   # 0x68b4
        FMUL             R6, R7, R13, R0   # 0x68b8
        SETP_LT_U_NP     P1, R0, R7, R2   # 0x68bc
        SEL              R9, 1, R6, R7, R0   # 0x68c0
        AND              R6, R9, R12, R0   # 0x68c4
        C_OR             R6, R3   # 0x68c8
        RCP_F32          R10, R6, R0, R0   # 0x68ca
        FNEG_F0          R8, R6, R0, R0   # 0x68ce
        FFMA_F0          R11, R8, R10, R3   # 0x68d2
        FFMA_ACC_F0      R10, R10, R11   # 0x68d6
        FFMA_F0          R11, R8, R10, R3   # 0x68d8
        FFMA_ACC_F0      R10, R10, R11   # 0x68dc
        FFMA_F0          R11, R8, R10, R3   # 0x68de
        FFMA_F0          R11, R11, R10, R10   # 0x68e2
        ADDI             R10, R11, -1   # 0x68e6
        FSUB             R12, R11, R10, R0   # 0x68ea
        MOVI48           R1, 1056964608   # 0x68ee
        C_FMUL           R12, R1   # 0x68f4
        FFMA_F0          R13, R8, R11, R3   # 0x68f6
        FFMA_F0          R6, R6, R12, R13   # 0x68fa
        ANDI             R12, R11, 1   # 0x68fe
        SETP_NE_NPI      P2, R0, R12, 0   # 0x6902
        SEL              R12, 2, R10, R11, R0   # 0x6906
        MOVI             R2, 1   # 0x690a
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x690e
        SEL              R12, 0, R12, R11, R0   # 0x6912
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x6916
        MOV_P            R12, 0, R10, R0, R0   # 0x691a
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x691e
        SEL              R10, 0, R12, R11, R0   # 0x6922
        ADDI             R6, R11, 1   # 0x6926
        FSUB             R11, R6, R11, R0   # 0x692a
        SEL              R12, 2, R6, R10, R0   # 0x692e
        C_FMUL           R11, R1   # 0x6932
        FFMA_F0          R11, R8, R11, R13   # 0x6934
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6938
        SEL              R12, 0, R12, R10, R0   # 0x693c
        MOVI             R1, 0   # 0x6940
        SETP_LT_F_NP     P0, R0, R1, R11   # 0x6944
        MOV_P            R12, 0, R6, R0, R0   # 0x6948
        SETP_LT_F_NP     P0, R0, R1, R13   # 0x694c
        MOV_P            R10, 0, R12, R0, R0   # 0x6950
        SHRI             R6, R9, 23   # 0x6954
        MOVI             R12, 24   # 0x6958
        SEL              R9, 1, R12, R1, R0   # 0x695c
        MOVI             R5, 0   # 0x6960
        SUB              R6, R9, R6, R0   # 0x6964
        SHRI             R9, R10, 23   # 0x6968
        ADD              R11, R9, R6, R0   # 0x696c
        MOVI48           R1, 4294967170   # 0x6970
        SUB              R6, R1, R11, R0   # 0x6976
        SETP_LT_NP       P0, R0, R12, R6   # 0x697a
        ST_PRED_LOCAL    1, 232   # 0x697e
        MOVI             R1, 24   # 0x6982
        MOV_P            R6, 0, R1, R0, R0   # 0x6986
        ADDI             R9, R6, -1   # 0x698a
        SHL              R12, R2, R9, R0   # 0x698e
        SHL              R13, R2, R6, R0   # 0x6992
        MOVI48           R1, 8388607   # 0x6996
        AND              R14, R10, R1, R0   # 0x699c
        MOVI48           R1, 8388608   # 0x69a0
        C_OR             R1, R14   # 0x69a6
        SHR              R9, R1, R6, R0   # 0x69a8
        ADDI             R6, R13, -1   # 0x69ac
        C_AND            R1, R6   # 0x69b0
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x69b2
        ST_PRED_LOCAL    1, 236   # 0x69b6
        SETP_EQ_NP       P0, R0, R1, R12   # 0x69ba
        ST_PRED_LOCAL    1, 240   # 0x69be
        SHLI             R1, R11, 23   # 0x69c2
        C_OR             R1, R14   # 0x69c6
        FFMA_F0          R6, R8, R10, R3   # 0x69c8
        LD_LOCAL         R3, 20   # 0x69cc
        MOVI48           R10, 1065353216   # 0x69d0
        ANDI             R8, R9, 1   # 0x69d6
        SETP_NE_NPI      P0, R0, R8, 0   # 0x69da
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x69de
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x69e2
        PAND             P0, 2, 0   # 0x69e6
        POR              P0, 1, 0   # 0x69e8
        LD_PRED_LOCAL    2, 236   # 0x69ea
        PAND             P0, 1, 0   # 0x69ee
        C_ADD            R1, R10   # 0x69f0
        LD_PRED_LOCAL    2, 232   # 0x69f2
        POR              P0, 1, 0   # 0x69f6
        ADDI_P           R9, 0, R9, 1   # 0x69f8
        LD_PRED_LOCAL    1, 232   # 0x69fc
        MOV_P            R9, 0, R5, R0, R0   # 0x6a00
        MOVI48           R2, 4294967169   # 0x6a04
        SETP_LT_NP       P0, R0, R2, R11   # 0x6a0a
        MOV_P            R9, 0, R1, R0, R0   # 0x6a0e
        MOVI             R1, 127   # 0x6a12
        SETP_LT_NP       P0, R0, R1, R11   # 0x6a16
        MOVI48           R2, 2139095040   # 0x6a1a
        MOV_P            R9, 0, R2, R0, R0   # 0x6a20
        SETP_EQ_NP       P0, R0, R7, R2   # 0x6a24
        MOV_P            R9, 0, R5, R0, R0   # 0x6a28
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x6a2c
        MOV_P            R9, 0, R2, R0, R0   # 0x6a30
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x6a34
        MOVI48           R1, 2147483648   # 0x6a38
        C_AND            R1, R4   # 0x6a3e
        OR               R4, R9, R1, R0   # 0x6a40
        MOVI48           R8, 2147483647   # 0x6a44
        MOV_P            R4, 0, R8, R0, R0   # 0x6a4a
        C_FMUL           R0, R4   # 0x6a4e
        C_FMUL           R3, R4   # 0x6a50
        LD_LOCAL         R1, 124   # 0x6a52
        FMUL             R1, R1, R3, R0   # 0x6a56
        ST_LOCAL         R0, 20   # 0x6a5a
        LD_LOCAL         R2, 96   # 0x6a5e
        FFMA_ACC_F0      R1, R0, R2   # 0x6a62
        LD_LOCAL         R0, 16   # 0x6a64
        C_FMUL           R4, R0   # 0x6a68
        LD_LOCAL         R0, 100   # 0x6a6a
        FFMA_ACC_F0      R1, R4, R0   # 0x6a6e
        LD_LOCAL         R0, 28   # 0x6a70
        FNEG_F0          R2, R0, R0, R0   # 0x6a74
        LD_PRED_LOCAL    1, 228   # 0x6a78
        MOV_P            R1, 0, R2, R0, R0   # 0x6a7c
        LD_LOCAL         R0, 164   # 0x6a80
        SHLI             R2, R0, 13   # 0x6a84
        C_XOR            R2, R0   # 0x6a88
        SHRI             R5, R2, 17   # 0x6a8a
        C_XOR            R2, R5   # 0x6a8e
        SHLI             R5, R2, 5   # 0x6a90
        XOR              R0, R5, R2, R0   # 0x6a94
        ST_LOCAL         R0, 164   # 0x6a98
        SHRI             R2, R0, 8   # 0x6a9c
        CVT_F32_U32      R2, R2, R0, R0   # 0x6aa0
        MOVI48           R0, 864026624   # 0x6aa4
        C_FMUL           R2, R0   # 0x6aaa
        MOVI48           R0, 1056964608   # 0x6aac
        FSUB             R1, R10, R1, R0   # 0x6ab2
        FMUL             R5, R1, R1, R0   # 0x6ab6
        MOVI48           R6, 1064682127   # 0x6aba
        FMUL             R6, R5, R6, R0   # 0x6ac0
        C_FMUL           R5, R6   # 0x6ac4
        C_FMUL           R5, R1   # 0x6ac6
        MOVI48           R1, 1025758986   # 0x6ac8
        C_FADD           R5, R1   # 0x6ace
        FMUL             R7, R5, R0, R0   # 0x6ad0
        MOVI48           R1, 1048576000   # 0x6ad4
        C_FADD           R7, R1   # 0x6ada
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x6adc
        BRA_PRED         4, L6d94   # 0x6ae0
        MOVI48           R0, 953267991   # 0x6ae4
        LD_LOCAL         R1, 56   # 0x6aea
        LD_LOCAL         R2, 64   # 0x6aee
        FFMA_ACC_F0      R1, R2, R0   # 0x6af2
        ST_LOCAL         R1, 28   # 0x6af4
        LD_LOCAL         R1, 52   # 0x6af8
        LD_LOCAL         R2, 60   # 0x6afc
        FFMA_ACC_F0      R1, R2, R0   # 0x6b00
        ST_LOCAL         R1, 32   # 0x6b02
        LD_LOCAL         R1, 44   # 0x6b06
        LD_LOCAL         R2, 72   # 0x6b0a
        FFMA_F0          R0, R2, R0, R1   # 0x6b0e
        ST_LOCAL         R0, 36   # 0x6b12
        FABS_F0          R1, R7, R0, R0   # 0x6b16
        MOVI48           R9, 1266679808   # 0x6b1a
        C_FMUL           R1, R9   # 0x6b20
        MOVI48           R13, 1056964608   # 0x6b22
        AND              R0, R7, R8, R0   # 0x6b28
        MOVI48           R2, 8388608   # 0x6b2c
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x6b32
        ST_PRED_LOCAL    1, 228   # 0x6b36
        MOVI48           R12, 8388608   # 0x6b3a
        SEL              R4, 0, R1, R0, R0   # 0x6b40
        MOVI48           R1, 8388607   # 0x6b44
        C_AND            R1, R4   # 0x6b4a
        MOVI48           R14, 8388607   # 0x6b4c
        C_OR             R1, R10   # 0x6b52
        RCP_F32          R3, R1, R0, R0   # 0x6b54
        FNEG_F0          R2, R1, R0, R0   # 0x6b58
        FFMA_F0          R6, R2, R3, R10   # 0x6b5c
        FFMA_ACC_F0      R3, R3, R6   # 0x6b60
        FABS_F0          R6, R5, R0, R0   # 0x6b62
        C_FMUL           R6, R9   # 0x6b66
        FFMA_F0          R8, R2, R3, R10   # 0x6b68
        MOVI48           R11, 2147483647   # 0x6b6c
        FFMA_F0          R9, R3, R8, R3   # 0x6b72
        AND              R3, R5, R11, R0   # 0x6b76
        SETP_LT_U_NP     P1, R0, R3, R12   # 0x6b7a
        SEL              R8, 1, R6, R3, R0   # 0x6b7e
        AND              R6, R8, R14, R0   # 0x6b82
        C_OR             R6, R10   # 0x6b86
        FMUL             R10, R6, R9, R0   # 0x6b88
        FFMA_F0          R11, R2, R10, R6   # 0x6b8c
        FFMA_F0          R9, R11, R9, R10   # 0x6b90
        ADDI             R10, R9, -1   # 0x6b94
        FSUB             R11, R9, R10, R0   # 0x6b98
        C_FMUL           R11, R13   # 0x6b9c
        MOVI48           R14, 1056964608   # 0x6b9e
        FFMA_F0          R12, R2, R9, R6   # 0x6ba4
        FFMA_F0          R1, R1, R11, R12   # 0x6ba8
        ANDI             R11, R9, 1   # 0x6bac
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6bb0
        SEL              R11, 2, R10, R9, R0   # 0x6bb4
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x6bb8
        SEL              R11, 0, R11, R9, R0   # 0x6bbc
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6bc0
        MOV_P            R11, 0, R10, R0, R0   # 0x6bc4
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6bc8
        SEL              R1, 0, R11, R9, R0   # 0x6bcc
        ADDI             R10, R9, 1   # 0x6bd0
        FSUB             R9, R10, R9, R0   # 0x6bd4
        C_FMUL           R9, R14   # 0x6bd8
        SEL              R11, 2, R10, R1, R0   # 0x6bda
        FFMA_F0          R9, R2, R9, R12   # 0x6bde
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6be2
        SEL              R11, 0, R11, R1, R0   # 0x6be6
        MOVI             R13, 0   # 0x6bea
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x6bee
        MOV_P            R11, 0, R10, R0, R0   # 0x6bf2
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6bf6
        MOV_P            R1, 0, R11, R0, R0   # 0x6bfa
        SHRI             R4, R4, 23   # 0x6bfe
        MOVI             R10, 24   # 0x6c02
        LD_PRED_LOCAL    1, 228   # 0x6c06
        SEL              R9, 0, R10, R13, R0   # 0x6c0a
        SUB              R4, R9, R4, R0   # 0x6c0e
        SHRI             R8, R8, 23   # 0x6c12
        SEL              R9, 1, R10, R13, R0   # 0x6c16
        C_SUB            R8, R9   # 0x6c1a
        C_ADD            R4, R8   # 0x6c1c
        SHRI             R8, R1, 23   # 0x6c1e
        C_ADD            R4, R8   # 0x6c22
        MOVI             R11, 1   # 0x6c24
        SUB              R8, R11, R4, R0   # 0x6c28
        SETP_LT_NP       P0, R0, R10, R8   # 0x6c2c
        ST_PRED_LOCAL    1, 228   # 0x6c30
        MOV_P            R8, 0, R10, R0, R0   # 0x6c34
        FFMA_ACC_F0      R6, R2, R1   # 0x6c38
        MOVI48           R2, 8388607   # 0x6c3a
        C_AND            R1, R2   # 0x6c40
        ADDI             R2, R8, -1   # 0x6c42
        SHL              R2, R11, R2, R0   # 0x6c46
        SHL              R9, R11, R8, R0   # 0x6c4a
        ADDI             R9, R9, -1   # 0x6c4e
        MOVI48           R10, 8388608   # 0x6c52
        C_OR             R10, R1   # 0x6c58
        C_AND            R9, R10   # 0x6c5a
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x6c5c
        ST_PRED_LOCAL    1, 232   # 0x6c60
        SETP_EQ_NP       P0, R0, R9, R2   # 0x6c64
        ST_PRED_LOCAL    1, 236   # 0x6c68
        MOVI48           R9, 2147483647   # 0x6c6c
        SHR              R2, R10, R8, R0   # 0x6c72
        ANDI             R8, R2, 1   # 0x6c76
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6c7a
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x6c7e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6c82
        PAND             P0, 2, 0   # 0x6c86
        POR              P0, 1, 0   # 0x6c88
        LD_PRED_LOCAL    2, 232   # 0x6c8a
        PAND             P0, 1, 0   # 0x6c8e
        ADDI             R4, R4, -127   # 0x6c90
        SHLI             R6, R4, 23   # 0x6c94
        C_OR             R1, R6   # 0x6c98
        LD_PRED_LOCAL    2, 228   # 0x6c9a
        POR              P0, 1, 0   # 0x6c9e
        MOVI48           R6, 1065353216   # 0x6ca0
        C_ADD            R1, R6   # 0x6ca6
        ADDI_P           R2, 0, R2, 1   # 0x6ca8
        LD_PRED_LOCAL    1, 228   # 0x6cac
        MOV_P            R2, 0, R13, R0, R0   # 0x6cb0
        MOVI48           R6, 4294967169   # 0x6cb4
        SETP_LT_NP       P0, R0, R6, R4   # 0x6cba
        MOV_P            R2, 0, R1, R0, R0   # 0x6cbe
        MOVI             R1, 127   # 0x6cc2
        SETP_LT_NP       P0, R0, R1, R4   # 0x6cc6
        MOVI48           R6, 2139095040   # 0x6cca
        MOV_P            R2, 0, R6, R0, R0   # 0x6cd0
        SETP_EQ_NP       P0, R0, R0, R6   # 0x6cd4
        MOV_P            R2, 0, R13, R0, R0   # 0x6cd8
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x6cdc
        MOV_P            R2, 1, R13, R0, R0   # 0x6ce0
        XOR              R1, R5, R7, R0   # 0x6ce4
        MOVI48           R4, 2147483648   # 0x6ce8
        C_AND            R1, R4   # 0x6cee
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x6cf0
        MOV_P            R2, 1, R6, R0, R0   # 0x6cf4
        SETP_EQ_NP       P1, R0, R3, R6   # 0x6cf8
        MOV_P            R2, 1, R6, R0, R0   # 0x6cfc
        C_OR             R2, R1   # 0x6d00
        SEL              R1, 0, R9, R2, R0   # 0x6d02
        MOV_P            R2, 1, R1, R0, R0   # 0x6d06
        OR               R1, R3, R0, R0   # 0x6d0a
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x6d0e
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x6d12
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x6d16
        MOV_P            R2, 2, R9, R0, R0   # 0x6d1a
        MOV_P            R2, 1, R9, R0, R0   # 0x6d1e
        MOV_P            R2, 0, R9, R0, R0   # 0x6d22
        LD_LOCAL         R1, 68   # 0x6d26
        LD_LOCAL         R6, 80   # 0x6d2a
        LD_LOCAL         R7, 104   # 0x6d2e
        BRA              L6fee   # 0x6d32
L6d36:  MOVI48           R0, 953267991   # 0x6d36
        LD_LOCAL         R1, 56   # 0x6d3c
        FFMA_ACC_F0      R1, R10, R0   # 0x6d40
        ST_LOCAL         R1, 28   # 0x6d42
        LD_LOCAL         R1, 52   # 0x6d46
        LD_LOCAL         R2, 60   # 0x6d4a
        FFMA_ACC_F0      R1, R2, R0   # 0x6d4e
        ST_LOCAL         R1, 32   # 0x6d50
        LD_LOCAL         R1, 44   # 0x6d54
        FFMA_F0          R0, R6, R0, R1   # 0x6d58
        ST_LOCAL         R0, 36   # 0x6d5c
        MOVI             R10, 4   # 0x6d60
        LD_LOCAL         R3, 128   # 0x6d64
        LD_LOCAL         R4, 132   # 0x6d68
        LD_LOCAL         R5, 136   # 0x6d6c
        MOVI48           R14, 8388607   # 0x6d70
        MOVI48           R9, 2147483647   # 0x6d76
        LD_LOCAL         R1, 68   # 0x6d7c
        LD_LOCAL         R6, 80   # 0x6d80
        LD_LOCAL         R7, 104   # 0x6d84
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6d88
        BRA_PRED         4, L7044   # 0x6d8c
        BRA              L7048   # 0x6d90
L6d94:  MOVI48           R1, 3100751639   # 0x6d94
        LD_LOCAL         R2, 56   # 0x6d9a
        LD_LOCAL         R6, 64   # 0x6d9e
        FFMA_ACC_F0      R2, R6, R1   # 0x6da2
        ST_LOCAL         R2, 28   # 0x6da4
        LD_LOCAL         R2, 52   # 0x6da8
        LD_LOCAL         R6, 60   # 0x6dac
        FFMA_ACC_F0      R2, R6, R1   # 0x6db0
        ST_LOCAL         R2, 32   # 0x6db2
        LD_LOCAL         R2, 44   # 0x6db6
        LD_LOCAL         R6, 72   # 0x6dba
        FFMA_F0          R1, R6, R1, R2   # 0x6dbe
        ST_LOCAL         R1, 36   # 0x6dc2
        FSUB             R1, R10, R7, R0   # 0x6dc6
        ST_LOCAL         R1, 16   # 0x6dca
        FABS_F0          R2, R1, R0, R0   # 0x6dce
        MOVI48           R12, 1266679808   # 0x6dd2
        C_FMUL           R2, R12   # 0x6dd8
        C_AND            R1, R8   # 0x6dda
        MOVI48           R6, 8388608   # 0x6ddc
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x6de2
        ST_PRED_LOCAL    1, 228   # 0x6de6
        MOVI48           R14, 8388608   # 0x6dea
        SEL              R8, 0, R2, R1, R0   # 0x6df0
        MOVI48           R2, 8388607   # 0x6df4
        C_AND            R2, R8   # 0x6dfa
        OR               R11, R2, R10, R0   # 0x6dfc
        RCP_F32          R7, R11, R0, R0   # 0x6e00
        FNEG_F0          R2, R11, R0, R0   # 0x6e04
        MOVI48           R6, 2147483647   # 0x6e08
        FFMA_F0          R9, R2, R7, R10   # 0x6e0e
        FFMA_F0          R9, R7, R9, R7   # 0x6e12
        FSUB             R7, R10, R5, R0   # 0x6e16
        MOVI48           R13, 1065353216   # 0x6e1a
        FABS_F0          R10, R7, R0, R0   # 0x6e20
        C_FMUL           R10, R12   # 0x6e24
        FFMA_F0          R5, R2, R9, R13   # 0x6e26
        FFMA_F0          R12, R9, R5, R9   # 0x6e2a
        AND              R5, R7, R6, R0   # 0x6e2e
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x6e32
        SEL              R10, 1, R10, R5, R0   # 0x6e36
        MOVI48           R6, 8388607   # 0x6e3a
        AND              R9, R10, R6, R0   # 0x6e40
        C_OR             R9, R13   # 0x6e44
        FMUL             R13, R9, R12, R0   # 0x6e46
        FFMA_F0          R14, R2, R13, R9   # 0x6e4a
        FFMA_F0          R12, R14, R12, R13   # 0x6e4e
        ADDI             R13, R12, -1   # 0x6e52
        FSUB             R14, R12, R13, R0   # 0x6e56
        C_FMUL           R14, R0   # 0x6e5a
        FFMA_F0          R0, R2, R12, R9   # 0x6e5c
        FFMA_F0          R11, R11, R14, R0   # 0x6e60
        ANDI             R14, R12, 1   # 0x6e64
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6e68
        SEL              R14, 2, R13, R12, R0   # 0x6e6c
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6e70
        SEL              R6, 0, R14, R12, R0   # 0x6e74
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x6e78
        MOV_P            R6, 0, R13, R0, R0   # 0x6e7c
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6e80
        SEL              R6, 0, R6, R12, R0   # 0x6e84
        ADDI             R11, R12, 1   # 0x6e88
        FSUB             R12, R11, R12, R0   # 0x6e8c
        MOVI48           R13, 1056964608   # 0x6e90
        C_FMUL           R12, R13   # 0x6e96
        SEL              R13, 2, R11, R6, R0   # 0x6e98
        FFMA_F0          R12, R2, R12, R0   # 0x6e9c
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x6ea0
        SEL              R13, 0, R13, R6, R0   # 0x6ea4
        MOVI             R14, 0   # 0x6ea8
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x6eac
        MOV_P            R13, 0, R11, R0, R0   # 0x6eb0
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x6eb4
        MOV_P            R6, 0, R13, R0, R0   # 0x6eb8
        SHRI             R0, R8, 23   # 0x6ebc
        MOVI             R11, 24   # 0x6ec0
        LD_PRED_LOCAL    1, 228   # 0x6ec4
        SEL              R8, 0, R11, R14, R0   # 0x6ec8
        SUB              R0, R8, R0, R0   # 0x6ecc
        SHRI             R8, R10, 23   # 0x6ed0
        SEL              R10, 1, R11, R14, R0   # 0x6ed4
        C_SUB            R8, R10   # 0x6ed8
        C_ADD            R0, R8   # 0x6eda
        SHRI             R8, R6, 23   # 0x6edc
        C_ADD            R0, R8   # 0x6ee0
        MOVI             R12, 1   # 0x6ee2
        SUB              R8, R12, R0, R0   # 0x6ee6
        SETP_LT_NP       P0, R0, R11, R8   # 0x6eea
        ST_PRED_LOCAL    1, 228   # 0x6eee
        MOV_P            R8, 0, R11, R0, R0   # 0x6ef2
        FFMA_ACC_F0      R9, R2, R6   # 0x6ef6
        MOVI48           R2, 8388607   # 0x6ef8
        C_AND            R6, R2   # 0x6efe
        ADDI             R2, R8, -1   # 0x6f00
        SHL              R2, R12, R2, R0   # 0x6f04
        SHL              R10, R12, R8, R0   # 0x6f08
        ADDI             R10, R10, -1   # 0x6f0c
        MOVI48           R11, 8388608   # 0x6f10
        C_OR             R11, R6   # 0x6f16
        C_AND            R10, R11   # 0x6f18
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x6f1a
        ST_PRED_LOCAL    1, 232   # 0x6f1e
        SETP_EQ_NP       P0, R0, R10, R2   # 0x6f22
        ST_PRED_LOCAL    1, 236   # 0x6f26
        SHR              R2, R11, R8, R0   # 0x6f2a
        ANDI             R8, R2, 1   # 0x6f2e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6f32
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x6f36
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x6f3a
        MOVI48           R9, 2147483647   # 0x6f3e
        PAND             P0, 2, 0   # 0x6f44
        POR              P0, 1, 0   # 0x6f46
        LD_PRED_LOCAL    2, 232   # 0x6f48
        PAND             P0, 1, 0   # 0x6f4c
        ADDI             R0, R0, -127   # 0x6f4e
        SHLI             R8, R0, 23   # 0x6f52
        C_OR             R6, R8   # 0x6f56
        LD_PRED_LOCAL    2, 228   # 0x6f58
        POR              P0, 1, 0   # 0x6f5c
        MOVI48           R8, 1065353216   # 0x6f5e
        C_ADD            R6, R8   # 0x6f64
        ADDI_P           R2, 0, R2, 1   # 0x6f66
        LD_PRED_LOCAL    1, 228   # 0x6f6a
        MOV_P            R2, 0, R14, R0, R0   # 0x6f6e
        MOVI48           R8, 4294967169   # 0x6f72
        SETP_LT_NP       P0, R0, R8, R0   # 0x6f78
        MOV_P            R2, 0, R6, R0, R0   # 0x6f7c
        MOVI             R6, 127   # 0x6f80
        SETP_LT_NP       P0, R0, R6, R0   # 0x6f84
        MOVI48           R8, 2139095040   # 0x6f88
        MOV_P            R2, 0, R8, R0, R0   # 0x6f8e
        SETP_EQ_NP       P0, R0, R1, R8   # 0x6f92
        MOV_P            R2, 0, R14, R0, R0   # 0x6f96
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x6f9a
        MOV_P            R2, 1, R14, R0, R0   # 0x6f9e
        LD_LOCAL         R0, 16   # 0x6fa2
        C_XOR            R0, R7   # 0x6fa6
        MOVI48           R6, 2147483648   # 0x6fa8
        C_AND            R0, R6   # 0x6fae
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x6fb0
        MOV_P            R2, 1, R8, R0, R0   # 0x6fb4
        SETP_EQ_NP       P1, R0, R5, R8   # 0x6fb8
        MOV_P            R2, 1, R8, R0, R0   # 0x6fbc
        C_OR             R2, R0   # 0x6fc0
        SEL              R0, 0, R9, R2, R0   # 0x6fc2
        MOV_P            R2, 1, R0, R0, R0   # 0x6fc6
        OR               R0, R5, R1, R0   # 0x6fca
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x6fce
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x6fd2
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6fd6
        MOV_P            R2, 2, R9, R0, R0   # 0x6fda
        MOV_P            R2, 1, R9, R0, R0   # 0x6fde
        MOV_P            R2, 0, R9, R0, R0   # 0x6fe2
        C_MOV            R7, R3   # 0x6fe6
        LD_LOCAL         R6, 20   # 0x6fe8
        C_MOV            R1, R4   # 0x6fec
L6fee:  LD_LOCAL         R0, 160   # 0x6fee
        C_FMUL           R0, R2   # 0x6ff2
        ST_LOCAL         R0, 160   # 0x6ff4
        LD_LOCAL         R0, 156   # 0x6ff8
        C_FMUL           R0, R2   # 0x6ffc
        ST_LOCAL         R0, 156   # 0x6ffe
        LD_LOCAL         R0, 152   # 0x7002
        C_FMUL           R0, R2   # 0x7006
        ST_LOCAL         R0, 152   # 0x7008
        MOVI             R10, 0   # 0x700c
        MOVI48           R13, 1266679808   # 0x7010
        MOVI48           R14, 8388607   # 0x7016
        LD_LOCAL         R3, 128   # 0x701c
        LD_LOCAL         R4, 132   # 0x7020
        LD_LOCAL         R5, 136   # 0x7024
        LD_LOCAL         R0, 92   # 0x7028
        LD_LOCAL         R0, 88   # 0x702c
        LD_LOCAL         R0, 116   # 0x7030
        LD_LOCAL         R12, 76   # 0x7034
        LD_LOCAL         R8, 108   # 0x7038
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x703c
        BRA_PRED         0, L7048   # 0x7040
L7044:  MOVI             R10, 0   # 0x7044
L7048:  ST_LOCAL         R7, 16   # 0x7048
        ST_LOCAL         R6, 20   # 0x704c
        C_MOV            R2, R1   # 0x7050
        LD_LOCAL         R0, 40   # 0x7052
        LD_LOCAL         R8, 116   # 0x7056
L705a:  ST_LOCAL         R8, 116   # 0x705a
        LD_LOCAL         R1, 88   # 0x705e
        ST_LOCAL         R1, 88   # 0x7062
        LD_LOCAL         R1, 92   # 0x7066
        ST_LOCAL         R1, 92   # 0x706a
        C_FADD           R5, R12   # 0x706e
        C_FADD           R4, R0   # 0x7070
        LD_LOCAL         R0, 12   # 0x7072
        C_FADD           R3, R0   # 0x7076
        ORI              R0, R10, 4   # 0x7078
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x707c
        BRA_PRED         4, L7096   # 0x7080
        LD_LOCAL         R0, 120   # 0x7084
        C_ADDI           R0, 1   # 0x7088
        ST_LOCAL         R0, 120   # 0x708a
        SETP_NE_NPI      P0, R0, R0, 8   # 0x708e
        BRA_PRED         0, L4136   # 0x7092
L7096:  MOVI             R0, 2   # 0x7096
        LD_GLOBAL        R0, R0, 36   # 0x709a
        MOVI             R1, 12   # 0x709e
        LD_LOCAL         R2, 180   # 0x70a2
        MAD_ACC          R0, R2, R1   # 0x70a6
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x70a8
        C_FADD           R5, R1   # 0x70ac
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x70ae
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x70b2
        C_FADD           R4, R1   # 0x70b6
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x70b8
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x70bc
        C_FADD           R3, R1   # 0x70c0
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x70c2
        LD_LOCAL         R0, 196   # 0x70c6
        LD_LOCAL         R7, 176   # 0x70ca
        C_ADD            R7, R0   # 0x70ce
        LD_LOCAL         R0, 184   # 0x70d0
        SETP_LT_NP       P0, R0, R7, R0   # 0x70d4
        LD_LOCAL         R4, 188   # 0x70d8
        BRA_PRED         0, L3922   # 0x70dc
L70e0:  LD_LOCAL         R2, 84   # 0x70e0
        LD_LOCAL         R0, 48   # 0x70e4
        C_ADD            R2, R0   # 0x70e8
        LD_LOCAL         R1, 212   # 0x70ea
        C_ADDI           R1, 1   # 0x70ee
        LD_LOCAL         R0, 220   # 0x70f0
        ST_LOCAL         R1, 212   # 0x70f4
        SETP_NE_NP       P0, R0, R1, R0   # 0x70f8
        BRA_PRED         4, L7108   # 0x70fc
        BRA              L38ea   # 0x7100
L7104:  LD_LOCAL         R2, 84   # 0x7104
L7108:  LD_LOCAL         R1, 224   # 0x7108
        C_SHLI           R1, 2   # 0x710c
        MOVI             R0, 2   # 0x710e
        LD_GLOBAL        R0, R0, 44   # 0x7112
        C_ADD            R0, R1   # 0x7116
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x7118
        C_EXIT           0   # 0x711c

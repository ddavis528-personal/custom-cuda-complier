# pathtrace-prod-mw: test/pathtrace/kernel-prod.cu, compiled; ccv-as source, reassembled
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
        BRA_PRED         0, L385e   # 0x0058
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
        BRA_PRED         0, L385e   # 0x0092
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
        MOVI48           R14, 1266679808   # 0x00cc
        MOVI48           R11, 2147483647   # 0x00d2
        MOVI48           R13, 8388608   # 0x00d8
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
        C_FMUL           R0, R14   # 0x0154
        AND              R3, R2, R11, R0   # 0x0156
        ST_LOCAL         R3, 12   # 0x015a
        SETP_LT_U_NP     P0, R0, R3, R13   # 0x015e
        ST_PRED_LOCAL    1, 228   # 0x0162
        SEL              R2, 0, R0, R3, R0   # 0x0166
        ST_LOCAL         R2, 32   # 0x016a
        MOVI48           R0, 8388607   # 0x016e
        C_AND            R0, R2   # 0x0174
        MOVI48           R3, 1065353216   # 0x0176
        OR               R14, R0, R3, R0   # 0x017c
        RCP_F32          R0, R14, R0, R0   # 0x0180
        FNEG_F0          R6, R14, R0, R0   # 0x0184
        FFMA_F0          R2, R6, R0, R3   # 0x0188
        FFMA_ACC_F0      R0, R0, R2   # 0x018c
        FFMA_F0          R2, R6, R0, R3   # 0x018e
        MOVI48           R12, 1065353216   # 0x0192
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
        CVT_F32_U32      R7, R2, R0, R0   # 0x0222
        MOVI48           R10, 864026624   # 0x0226
        C_FMUL           R7, R10   # 0x022c
        C_FADD           R7, R1   # 0x022e
        FABS_F0          R1, R7, R0, R0   # 0x0230
        MOVI48           R2, 1266679808   # 0x0234
        C_FMUL           R1, R2   # 0x023a
        AND              R4, R7, R11, R0   # 0x023c
        ST_LOCAL         R4, 20   # 0x0240
        SETP_LT_U_NP     P0, R0, R4, R13   # 0x0244
        ST_PRED_LOCAL    1, 240   # 0x0248
        SEL              R1, 0, R1, R4, R0   # 0x024c
        ST_LOCAL         R1, 44   # 0x0250
        MOVI48           R4, 8388607   # 0x0254
        C_AND            R1, R4   # 0x025a
        C_OR             R12, R1   # 0x025c
        FMUL             R1, R12, R0, R0   # 0x025e
        FFMA_F0          R2, R6, R1, R12   # 0x0262
        FFMA_F0          R5, R2, R0, R1   # 0x0266
        LD_LOCAL         R2, 168   # 0x026a
        FABS_F0          R0, R2, R0, R0   # 0x026e
        MOVI48           R1, 1266679808   # 0x0272
        C_FMUL           R0, R1   # 0x0278
        AND              R1, R2, R11, R0   # 0x027a
        ST_LOCAL         R1, 16   # 0x027e
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x0282
        ST_PRED_LOCAL    1, 232   # 0x0286
        SEL              R0, 0, R0, R1, R0   # 0x028a
        ST_LOCAL         R0, 36   # 0x028e
        C_AND            R0, R4   # 0x0292
        MOVI48           R1, 1065353216   # 0x0294
        OR               R2, R0, R1, R0   # 0x029a
        RCP_F32          R0, R2, R0, R0   # 0x029e
        FNEG_F0          R8, R2, R0, R0   # 0x02a2
        FFMA_F0          R4, R8, R0, R1   # 0x02a6
        FFMA_ACC_F0      R0, R0, R4   # 0x02aa
        FFMA_F0          R4, R8, R0, R1   # 0x02ac
        FFMA_ACC_F0      R0, R0, R4   # 0x02b0
        C_SHRI           R9, 8   # 0x02b2
        CVT_F32_U32      R4, R9, R0, R0   # 0x02b4
        C_FMUL           R4, R10   # 0x02b8
        CVT_F32_S32      R9, R3, R0, R0   # 0x02ba
        C_FADD           R9, R4   # 0x02be
        ST_LOCAL         R9, 28   # 0x02c0
        FABS_F0          R3, R9, R0, R0   # 0x02c4
        MOVI48           R1, 1266679808   # 0x02c8
        C_FMUL           R3, R1   # 0x02ce
        AND              R1, R9, R11, R0   # 0x02d0
        ST_LOCAL         R1, 24   # 0x02d4
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x02d8
        ST_PRED_LOCAL    1, 236   # 0x02dc
        SEL              R1, 0, R3, R1, R0   # 0x02e0
        ST_LOCAL         R1, 40   # 0x02e4
        MOVI48           R3, 8388607   # 0x02e8
        C_AND            R3, R1   # 0x02ee
        MOVI48           R1, 1065353216   # 0x02f0
        OR               R10, R3, R1, R0   # 0x02f6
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
        MOVI             R14, 0   # 0x038a
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x038e
        MOV_P            R13, 1, R1, R0, R0   # 0x0392
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x0396
        SEL              R14, 1, R11, R0, R0   # 0x039a
        ADDI             R1, R0, 1   # 0x039e
        FSUB             R0, R1, R0, R0   # 0x03a2
        SEL              R5, 0, R1, R14, R0   # 0x03a6
        C_FMUL           R0, R9   # 0x03aa
        FFMA_F0          R0, R8, R0, R3   # 0x03ac
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x03b0
        SEL              R5, 0, R5, R14, R0   # 0x03b4
        MOVI             R11, 0   # 0x03b8
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x03bc
        MOV_P            R5, 0, R1, R0, R0   # 0x03c0
        MOVI             R0, 0   # 0x03c4
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x03c8
        MOV_P            R2, 0, R13, R0, R0   # 0x03cc
        MOVI             R4, 0   # 0x03d0
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x03d4
        MOV_P            R14, 0, R5, R0, R0   # 0x03d8
        LD_LOCAL         R0, 32   # 0x03dc
        SHRI             R0, R0, 23   # 0x03e0
        MOVI             R11, 24   # 0x03e4
        LD_PRED_LOCAL    1, 228   # 0x03e8
        SEL              R1, 0, R11, R4, R0   # 0x03ec
        SUB              R0, R1, R0, R0   # 0x03f0
        LD_LOCAL         R1, 44   # 0x03f4
        SHRI             R1, R1, 23   # 0x03f8
        LD_PRED_LOCAL    1, 240   # 0x03fc
        SEL              R3, 0, R11, R4, R0   # 0x0400
        MOVI             R9, 0   # 0x0404
        C_SUB            R1, R3   # 0x0408
        C_ADD            R0, R1   # 0x040a
        SHRI             R1, R2, 23   # 0x040c
        C_ADD            R0, R1   # 0x0410
        FFMA_F0          R1, R6, R2, R12   # 0x0412
        MOVI             R5, 1   # 0x0416
        SUB              R3, R5, R0, R0   # 0x041a
        SETP_LT_NP       P0, R0, R11, R3   # 0x041e
        ST_PRED_LOCAL    1, 228   # 0x0422
        MOV_P            R3, 0, R11, R0, R0   # 0x0426
        ADDI             R4, R3, -1   # 0x042a
        SHL              R4, R5, R4, R0   # 0x042e
        C_SHL            R5, R3   # 0x0432
        ADDI             R5, R5, -1   # 0x0434
        MOVI48           R6, 8388607   # 0x0438
        C_AND            R2, R6   # 0x043e
        MOVI48           R13, 8388608   # 0x0440
        OR               R6, R2, R13, R0   # 0x0446
        C_AND            R5, R6   # 0x044a
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x044c
        ST_PRED_LOCAL    1, 240   # 0x0450
        MOVI48           R11, 2147483647   # 0x0454
        SETP_EQ_NP       P2, R0, R5, R4   # 0x045a
        C_SHR            R6, R3   # 0x045e
        ANDI             R3, R6, 1   # 0x0460
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0464
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0468
        PAND             P0, 1, 0   # 0x046c
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x046e
        POR              P0, 1, 0   # 0x0472
        PAND             P0, 2, 0   # 0x0474
        ADDI             R12, R0, -127   # 0x0476
        SHLI             R0, R12, 23   # 0x047a
        C_OR             R0, R2   # 0x047e
        LD_PRED_LOCAL    2, 236   # 0x0480
        POR              P0, 1, 0   # 0x0484
        ADDI_P           R6, 0, R6, 1   # 0x0486
        LD_PRED_LOCAL    1, 228   # 0x048a
        MOV_P            R6, 0, R9, R0, R0   # 0x048e
        MOVI48           R1, 1065353216   # 0x0492
        C_ADD            R0, R1   # 0x0498
        MOVI48           R1, 4294967169   # 0x049a
        SETP_LT_NP       P0, R0, R1, R12   # 0x04a0
        MOV_P            R6, 0, R0, R0, R0   # 0x04a4
        LD_LOCAL         R0, 36   # 0x04a8
        SHRI             R0, R0, 23   # 0x04ac
        MOVI             R5, 24   # 0x04b0
        LD_PRED_LOCAL    1, 232   # 0x04b4
        SEL              R1, 0, R5, R9, R0   # 0x04b8
        SUB              R0, R1, R0, R0   # 0x04bc
        LD_LOCAL         R1, 40   # 0x04c0
        SHRI             R1, R1, 23   # 0x04c4
        LD_PRED_LOCAL    1, 236   # 0x04c8
        SEL              R2, 0, R5, R9, R0   # 0x04cc
        C_SUB            R1, R2   # 0x04d0
        C_ADD            R0, R1   # 0x04d2
        SHRI             R1, R14, 23   # 0x04d4
        C_ADD            R1, R0   # 0x04d8
        FFMA_F0          R2, R8, R14, R10   # 0x04da
        MOVI             R4, 1   # 0x04de
        SUB              R0, R4, R1, R0   # 0x04e2
        SETP_LT_NP       P0, R0, R5, R0   # 0x04e6
        ST_PRED_LOCAL    1, 228   # 0x04ea
        MOV_P            R0, 0, R5, R0, R0   # 0x04ee
        ADDI             R3, R0, -1   # 0x04f2
        SHL              R3, R4, R3, R0   # 0x04f6
        C_SHL            R4, R0   # 0x04fa
        ADDI             R4, R4, -1   # 0x04fc
        MOVI48           R5, 8388607   # 0x0500
        C_AND            R5, R14   # 0x0506
        MOVI48           R14, 1266679808   # 0x0508
        OR               R8, R5, R13, R0   # 0x050e
        C_AND            R4, R8   # 0x0512
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0514
        ST_PRED_LOCAL    1, 232   # 0x0518
        SETP_EQ_NP       P2, R0, R4, R3   # 0x051c
        SHR              R0, R8, R0, R0   # 0x0520
        ANDI             R3, R0, 1   # 0x0524
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0528
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x052c
        PAND             P0, 1, 0   # 0x0530
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x0532
        POR              P0, 1, 0   # 0x0536
        PAND             P0, 2, 0   # 0x0538
        ADDI             R1, R1, -127   # 0x053a
        SHLI             R2, R1, 23   # 0x053e
        C_OR             R2, R5   # 0x0542
        LD_PRED_LOCAL    2, 228   # 0x0544
        POR              P0, 1, 0   # 0x0548
        ADDI_P           R0, 0, R0, 1   # 0x054a
        LD_PRED_LOCAL    1, 228   # 0x054e
        MOV_P            R0, 0, R9, R0, R0   # 0x0552
        MOVI48           R3, 1065353216   # 0x0556
        C_ADD            R2, R3   # 0x055c
        MOVI48           R3, 4294967169   # 0x055e
        SETP_LT_NP       P0, R0, R3, R1   # 0x0564
        MOV_P            R0, 0, R2, R0, R0   # 0x0568
        LD_LOCAL         R2, 164   # 0x056c
        C_XOR            R2, R7   # 0x0570
        MOVI             R3, 127   # 0x0572
        SETP_LT_NP       P0, R0, R3, R12   # 0x0576
        MOVI             R7, 127   # 0x057a
        MOVI48           R12, 2139095040   # 0x057e
        MOV_P            R6, 0, R12, R0, R0   # 0x0584
        LD_LOCAL         R5, 12   # 0x0588
        SETP_EQ_NP       P0, R0, R5, R12   # 0x058c
        MOV_P            R6, 0, R9, R0, R0   # 0x0590
        LD_LOCAL         R4, 20   # 0x0594
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x0598
        MOV_P            R6, 1, R9, R0, R0   # 0x059c
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x05a0
        MOV_P            R6, 1, R12, R0, R0   # 0x05a4
        MOVI48           R3, 2147483648   # 0x05a8
        C_AND            R2, R3   # 0x05ae
        MOVI48           R8, 2147483648   # 0x05b0
        SETP_EQ_NP       P1, R0, R4, R12   # 0x05b6
        C_MOV            R3, R4   # 0x05ba
        MOV_P            R6, 1, R12, R0, R0   # 0x05bc
        OR               R4, R6, R2, R0   # 0x05c0
        SEL              R2, 0, R11, R4, R0   # 0x05c4
        MOV_P            R4, 1, R2, R0, R0   # 0x05c8
        LD_LOCAL         R2, 168   # 0x05cc
        LD_LOCAL         R6, 28   # 0x05d0
        C_XOR            R2, R6   # 0x05d4
        SETP_LT_NP       P0, R0, R7, R1   # 0x05d6
        MOV_P            R0, 0, R12, R0, R0   # 0x05da
        LD_LOCAL         R6, 16   # 0x05de
        SETP_EQ_NP       P0, R0, R6, R12   # 0x05e2
        MOV_P            R0, 0, R9, R0, R0   # 0x05e6
        LD_LOCAL         R7, 24   # 0x05ea
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x05ee
        MOV_P            R0, 1, R9, R0, R0   # 0x05f2
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x05f6
        MOV_P            R0, 1, R12, R0, R0   # 0x05fa
        AND              R1, R2, R8, R0   # 0x05fe
        SETP_EQ_NP       P1, R0, R7, R12   # 0x0602
        MOV_P            R0, 1, R12, R0, R0   # 0x0606
        OR               R10, R0, R1, R0   # 0x060a
        SEL              R0, 0, R11, R10, R0   # 0x060e
        MOV_P            R10, 1, R0, R0, R0   # 0x0612
        OR               R0, R3, R5, R0   # 0x0616
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x061a
        MOV_P            R4, 0, R11, R0, R0   # 0x061e
        OR               R0, R7, R6, R0   # 0x0622
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0626
        MOV_P            R10, 0, R11, R0, R0   # 0x062a
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x062e
        MOV_P            R4, 0, R11, R0, R0   # 0x0632
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x0636
        MOV_P            R10, 0, R11, R0, R0   # 0x063a
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x063e
        MOV_P            R4, 0, R11, R0, R0   # 0x0642
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x0646
        MOV_P            R10, 0, R11, R0, R0   # 0x064a
        C_FADD           R10, R10   # 0x064e
        MOVI48           R0, 3212836864   # 0x0650
        C_FADD           R10, R0   # 0x0656
        C_FADD           R4, R4   # 0x0658
        MOVI48           R1, 1065353216   # 0x065a
        FSUB             R2, R1, R4, R0   # 0x0660
        MOVI48           R0, 1056964608   # 0x0664
        C_FMUL           R2, R0   # 0x066a
        ST_LOCAL         R2, 40   # 0x066c
        C_FMUL           R10, R0   # 0x0670
        MOVI48           R13, 1056964608   # 0x0672
        FMUL             R0, R10, R10, R0   # 0x0678
        FFMA_ACC_F0      R0, R2, R2   # 0x067c
        C_FADD           R0, R1   # 0x067e
        MOVI48           R4, 1065353216   # 0x0680
        FMUL             R1, R0, R14, R0   # 0x0686
        MOVI48           R8, 8388608   # 0x068a
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x0690
        SEL              R1, 0, R1, R0, R0   # 0x0694
        MOVI             R2, 24   # 0x0698
        SEL              R2, 0, R2, R9, R0   # 0x069c
        SHRI             R3, R1, 23   # 0x06a0
        SUB              R2, R3, R2, R0   # 0x06a4
        MOVI48           R7, 8388607   # 0x06a8
        C_AND            R1, R7   # 0x06ae
        ADDI             R2, R2, -127   # 0x06b0
        ANDI             R3, R2, 1   # 0x06b4
        SHLI             R3, R3, 23   # 0x06b8
        C_OR             R1, R3   # 0x06bc
        C_ADD            R1, R4   # 0x06be
        RSQRT_F32        R3, R1, R0, R0   # 0x06c0
        FMUL             R4, R1, R3, R0   # 0x06c4
        C_FMUL           R3, R13   # 0x06c8
        FNEG_F0          R5, R4, R0, R0   # 0x06ca
        FFMA_F0          R5, R5, R3, R13   # 0x06ce
        FFMA_ACC_F0      R4, R4, R5   # 0x06d2
        FNEG_F0          R6, R4, R0, R0   # 0x06d4
        FFMA_ACC_F0      R1, R6, R4   # 0x06d8
        FFMA_ACC_F0      R3, R3, R5   # 0x06da
        FFMA_F0          R1, R1, R3, R4   # 0x06dc
        ANDI             R2, R2, 1022   # 0x06e0
        SHLI             R2, R2, 22   # 0x06e4
        C_ADD            R1, R2   # 0x06e8
        SETP_EQ_NP       P0, R0, R0, R12   # 0x06ea
        MOV_P            R1, 0, R0, R0, R0   # 0x06ee
        AND              R2, R0, R11, R0   # 0x06f2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x06f6
        MOV_P            R1, 0, R0, R0, R0   # 0x06fa
        SETP_LT_NPI      P0, R0, R0, 0   # 0x06fe
        SEL              R0, 0, R11, R1, R0   # 0x0702
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0706
        MOV_P            R1, 0, R0, R0, R0   # 0x070a
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x070e
        MOV_P            R1, 0, R11, R0, R0   # 0x0712
        AND              R2, R1, R11, R0   # 0x0716
        FMUL             R0, R2, R14, R0   # 0x071a
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x071e
        SEL              R3, 0, R0, R2, R0   # 0x0722
        AND              R0, R3, R7, R0   # 0x0726
        MOVI48           R8, 1065353216   # 0x072a
        OR               R4, R0, R8, R0   # 0x0730
        RCP_F32          R5, R4, R0, R0   # 0x0734
        FNEG_F0          R0, R4, R0, R0   # 0x0738
        FFMA_F0          R6, R0, R5, R8   # 0x073c
        FFMA_ACC_F0      R5, R5, R6   # 0x0740
        FFMA_F0          R6, R0, R5, R8   # 0x0742
        FFMA_ACC_F0      R5, R5, R6   # 0x0746
        FFMA_F0          R6, R0, R5, R8   # 0x0748
        FFMA_ACC_F0      R5, R6, R5   # 0x074c
        ADDI             R6, R5, -1   # 0x074e
        FSUB             R7, R5, R6, R0   # 0x0752
        C_FMUL           R7, R13   # 0x0756
        FFMA_ACC_F0      R8, R0, R5   # 0x0758
        FFMA_F0          R4, R4, R7, R8   # 0x075a
        ANDI             R7, R5, 1   # 0x075e
        SETP_NE_NPI      P1, R0, R7, 0   # 0x0762
        SEL              R7, 1, R6, R5, R0   # 0x0766
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x076a
        SEL              R7, 2, R7, R5, R0   # 0x076e
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0772
        MOV_P            R7, 2, R6, R0, R0   # 0x0776
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x077a
        SEL              R4, 2, R7, R5, R0   # 0x077e
        ADDI             R6, R5, 1   # 0x0782
        FSUB             R5, R6, R5, R0   # 0x0786
        C_FMUL           R5, R13   # 0x078a
        SEL              R7, 1, R6, R4, R0   # 0x078c
        FFMA_F0          R5, R0, R5, R8   # 0x0790
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0794
        SEL              R7, 1, R7, R4, R0   # 0x0798
        MOVI             R9, 0   # 0x079c
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x07a0
        MOV_P            R7, 1, R6, R0, R0   # 0x07a4
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x07a8
        MOV_P            R4, 1, R7, R0, R0   # 0x07ac
        SHRI             R3, R3, 23   # 0x07b0
        MOVI             R6, 24   # 0x07b4
        SEL              R5, 0, R6, R9, R0   # 0x07b8
        MOVI             R13, 0   # 0x07bc
        SUB              R3, R5, R3, R0   # 0x07c0
        SHRI             R5, R4, 23   # 0x07c4
        C_ADD            R5, R3   # 0x07c8
        MOVI48           R3, 4294967170   # 0x07ca
        C_SUB            R3, R5   # 0x07d0
        SETP_LT_NP       P0, R0, R6, R3   # 0x07d2
        ST_PRED_LOCAL    1, 228   # 0x07d6
        MOVI             R6, 24   # 0x07da
        MOV_P            R3, 0, R6, R0, R0   # 0x07de
        ADDI             R6, R3, -1   # 0x07e2
        MOVI             R7, 1   # 0x07e6
        SHL              R6, R7, R6, R0   # 0x07ea
        C_SHL            R7, R3   # 0x07ee
        MOVI48           R8, 8388607   # 0x07f0
        C_AND            R8, R4   # 0x07f6
        MOVI48           R9, 8388608   # 0x07f8
        C_OR             R9, R8   # 0x07fe
        SHR              R3, R9, R3, R0   # 0x0800
        ADDI             R7, R7, -1   # 0x0804
        C_AND            R7, R9   # 0x0808
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x080a
        ST_PRED_LOCAL    1, 232   # 0x080e
        SETP_EQ_NP       P2, R0, R7, R6   # 0x0812
        SHLI             R6, R5, 23   # 0x0816
        C_OR             R6, R8   # 0x081a
        MOVI48           R7, 1065353216   # 0x081c
        FFMA_F0          R0, R0, R4, R7   # 0x0822
        ANDI             R4, R3, 1   # 0x0826
        SETP_NE_NPI      P0, R0, R4, 0   # 0x082a
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x082e
        PAND             P0, 1, 0   # 0x0832
        SETP_LT_F_NP     P1, R0, R13, R0   # 0x0834
        POR              P0, 1, 0   # 0x0838
        PAND             P0, 2, 0   # 0x083a
        ADD              R0, R6, R7, R0   # 0x083c
        LD_PRED_LOCAL    2, 228   # 0x0840
        POR              P0, 1, 0   # 0x0844
        ADDI_P           R3, 0, R3, 1   # 0x0846
        LD_PRED_LOCAL    1, 228   # 0x084a
        MOV_P            R3, 0, R13, R0, R0   # 0x084e
        MOVI48           R4, 4294967169   # 0x0852
        SETP_LT_NP       P0, R0, R4, R5   # 0x0858
        MOV_P            R3, 0, R0, R0, R0   # 0x085c
        MOVI             R0, 127   # 0x0860
        SETP_LT_NP       P0, R0, R0, R5   # 0x0864
        MOV_P            R3, 0, R12, R0, R0   # 0x0868
        SETP_EQ_NP       P0, R0, R2, R12   # 0x086c
        MOV_P            R3, 0, R13, R0, R0   # 0x0870
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0874
        MOV_P            R3, 0, R12, R0, R0   # 0x0878
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x087c
        MOVI48           R0, 2147483648   # 0x0880
        C_AND            R0, R1   # 0x0886
        C_OR             R0, R3   # 0x0888
        MOV_P            R0, 0, R11, R0, R0   # 0x088a
        MOVI48           R1, 1080452710   # 0x088e
        ST_LOCAL         R1, 24   # 0x0894
        LD_LOCAL         R1, 40   # 0x0898
        C_FMUL           R1, R0   # 0x089c
        ST_LOCAL         R1, 40   # 0x089e
        C_FMUL           R10, R0   # 0x08a2
        ST_LOCAL         R10, 16   # 0x08a4
        FNEG_F0          R4, R0, R0, R0   # 0x08a8
        MOVI             R0, 0   # 0x08ac
        ST_LOCAL         R0, 124   # 0x08b0
        ST_LOCAL         R0, 128   # 0x08b4
        ST_LOCAL         R0, 132   # 0x08b8
        ST_LOCAL         R0, 28   # 0x08bc
        ST_LOCAL         R0, 32   # 0x08c0
        MOVI48           R0, 1065353216   # 0x08c4
        ST_LOCAL         R0, 148   # 0x08ca
        ST_LOCAL         R0, 152   # 0x08ce
        ST_LOCAL         R0, 156   # 0x08d2
        MOVI             R0, 0   # 0x08d6
        ST_LOCAL         R0, 116   # 0x08da
L08de:  ST_LOCAL         R4, 20   # 0x08de
        FABS_F0          R1, R4, R0, R0   # 0x08e2
        C_FMUL           R1, R14   # 0x08e6
        AND              R2, R4, R11, R0   # 0x08e8
        ST_LOCAL         R2, 80   # 0x08ec
        MOVI48           R0, 8388608   # 0x08f0
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x08f6
        ST_PRED_LOCAL    1, 232   # 0x08fa
        MOVI48           R8, 8388608   # 0x08fe
        ST_LOCAL         R1, 136   # 0x0904
        SEL              R1, 0, R1, R2, R0   # 0x0908
        ST_LOCAL         R1, 44   # 0x090c
        MOVI48           R0, 8388607   # 0x0910
        C_AND            R0, R1   # 0x0916
        MOVI48           R3, 1065353216   # 0x0918
        C_OR             R0, R3   # 0x091e
        RCP_F32          R1, R0, R0, R0   # 0x0920
        FNEG_F0          R4, R0, R0, R0   # 0x0924
        FFMA_F0          R2, R4, R1, R3   # 0x0928
        FFMA_ACC_F0      R1, R1, R2   # 0x092c
        FFMA_F0          R2, R4, R1, R3   # 0x092e
        FFMA_ACC_F0      R1, R1, R2   # 0x0932
        FFMA_F0          R2, R4, R1, R3   # 0x0934
        FFMA_ACC_F0      R1, R2, R1   # 0x0938
        ADDI             R2, R1, -1   # 0x093a
        FSUB             R5, R1, R2, R0   # 0x093e
        MOVI48           R6, 1056964608   # 0x0942
        C_FMUL           R5, R6   # 0x0948
        MOVI48           R9, 1056964608   # 0x094a
        FFMA_F0          R6, R4, R1, R3   # 0x0950
        FFMA_F0          R0, R0, R5, R6   # 0x0954
        ANDI             R5, R1, 1   # 0x0958
        SETP_NE_NPI      P0, R0, R5, 0   # 0x095c
        SEL              R5, 0, R2, R1, R0   # 0x0960
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0964
        SEL              R5, 1, R5, R1, R0   # 0x0968
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x096c
        MOV_P            R5, 1, R2, R0, R0   # 0x0970
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x0974
        SEL              R5, 1, R5, R1, R0   # 0x0978
        ADDI             R2, R1, 1   # 0x097c
        FSUB             R0, R2, R1, R0   # 0x0980
        SEL              R1, 0, R2, R5, R0   # 0x0984
        C_FMUL           R0, R9   # 0x0988
        MOVI48           R12, 1056964608   # 0x098a
        FFMA_F0          R7, R4, R0, R6   # 0x0990
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x0994
        SEL              R3, 0, R1, R5, R0   # 0x0998
        MOVI             R0, 0   # 0x099c
        SETP_LT_F_NP     P0, R0, R0, R7   # 0x09a0
        MOV_P            R3, 0, R2, R0, R0   # 0x09a4
        LD_LOCAL         R1, 16   # 0x09a8
        ST_LOCAL         R1, 16   # 0x09ac
        FABS_F0          R0, R1, R0, R0   # 0x09b0
        C_FMUL           R0, R14   # 0x09b4
        AND              R2, R1, R11, R0   # 0x09b6
        ST_LOCAL         R2, 92   # 0x09ba
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x09be
        ST_PRED_LOCAL    1, 228   # 0x09c2
        MOVI48           R14, 1266679808   # 0x09c6
        ST_LOCAL         R0, 144   # 0x09cc
        SEL              R0, 0, R0, R2, R0   # 0x09d0
        ST_LOCAL         R0, 36   # 0x09d4
        MOVI48           R13, 8388607   # 0x09d8
        AND              R1, R0, R13, R0   # 0x09de
        MOVI48           R2, 1065353216   # 0x09e2
        OR               R9, R1, R2, R0   # 0x09e8
        RCP_F32          R7, R9, R0, R0   # 0x09ec
        FNEG_F0          R1, R9, R0, R0   # 0x09f0
        ST_LOCAL         R1, 12   # 0x09f4
        FFMA_F0          R8, R1, R7, R2   # 0x09f8
        FFMA_ACC_F0      R7, R7, R8   # 0x09fc
        FFMA_F0          R8, R1, R7, R2   # 0x09fe
        FFMA_ACC_F0      R7, R7, R8   # 0x0a02
        FFMA_F0          R8, R1, R7, R2   # 0x0a04
        FFMA_F0          R8, R8, R7, R7   # 0x0a08
        ADDI             R10, R8, -1   # 0x0a0c
        MOVI48           R0, 2147483647   # 0x0a10
        FSUB             R11, R8, R10, R0   # 0x0a16
        C_FMUL           R11, R12   # 0x0a1a
        FFMA_F0          R7, R1, R8, R2   # 0x0a1c
        FFMA_F0          R11, R9, R11, R7   # 0x0a20
        ANDI             R9, R8, 1   # 0x0a24
        SETP_NE_NPI      P1, R0, R9, 0   # 0x0a28
        SEL              R9, 1, R10, R8, R0   # 0x0a2c
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x0a30
        SEL              R9, 0, R9, R8, R0   # 0x0a34
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x0a38
        MOV_P            R9, 0, R10, R0, R0   # 0x0a3c
        LD_LOCAL         R10, 40   # 0x0a40
        ST_LOCAL         R10, 40   # 0x0a44
        FABS_F0          R1, R10, R0, R0   # 0x0a48
        C_FMUL           R1, R14   # 0x0a4c
        C_AND            R0, R10   # 0x0a4e
        ST_LOCAL         R0, 88   # 0x0a50
        MOVI48           R10, 8388608   # 0x0a54
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x0a5a
        ST_PRED_LOCAL    1, 236   # 0x0a5e
        ST_LOCAL         R1, 140   # 0x0a62
        SEL              R0, 0, R1, R0, R0   # 0x0a66
        ST_LOCAL         R0, 48   # 0x0a6a
        AND              R10, R0, R13, R0   # 0x0a6e
        OR               R14, R10, R2, R0   # 0x0a72
        RCP_F32          R11, R14, R0, R0   # 0x0a76
        FNEG_F0          R10, R14, R0, R0   # 0x0a7a
        MOVI             R12, 0   # 0x0a7e
        FFMA_F0          R13, R10, R11, R2   # 0x0a82
        FFMA_ACC_F0      R11, R11, R13   # 0x0a86
        FFMA_F0          R13, R10, R11, R2   # 0x0a88
        FFMA_ACC_F0      R11, R11, R13   # 0x0a8c
        FFMA_F0          R13, R10, R11, R2   # 0x0a8e
        FFMA_F0          R13, R13, R11, R11   # 0x0a92
        ADDI             R1, R13, -1   # 0x0a96
        FSUB             R0, R13, R1, R0   # 0x0a9a
        MOVI48           R11, 1056964608   # 0x0a9e
        C_FMUL           R0, R11   # 0x0aa4
        FFMA_F0          R11, R10, R13, R2   # 0x0aa6
        FFMA_F0          R0, R14, R0, R11   # 0x0aaa
        ANDI             R14, R13, 1   # 0x0aae
        SETP_NE_NPI      P0, R0, R14, 0   # 0x0ab2
        SEL              R14, 0, R1, R13, R0   # 0x0ab6
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0aba
        SEL              R2, 2, R14, R13, R0   # 0x0abe
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0ac2
        MOV_P            R2, 2, R1, R0, R0   # 0x0ac6
        SETP_LT_F_NP     P2, R0, R12, R6   # 0x0aca
        MOV_P            R5, 2, R3, R0, R0   # 0x0ace
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x0ad2
        SEL              R9, 2, R9, R8, R0   # 0x0ad6
        ADDI             R0, R8, 1   # 0x0ada
        FSUB             R1, R0, R8, R0   # 0x0ade
        SEL              R3, 1, R0, R9, R0   # 0x0ae2
        MOVI48           R8, 1056964608   # 0x0ae6
        C_FMUL           R1, R8   # 0x0aec
        LD_LOCAL         R6, 12   # 0x0aee
        FFMA_F0          R1, R6, R1, R7   # 0x0af2
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0af6
        SEL              R3, 1, R3, R9, R0   # 0x0afa
        SETP_LT_F_NP     P1, R0, R12, R1   # 0x0afe
        MOV_P            R3, 1, R0, R0, R0   # 0x0b02
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0b06
        SEL              R14, 1, R2, R13, R0   # 0x0b0a
        ADDI             R0, R13, 1   # 0x0b0e
        FSUB             R1, R0, R13, R0   # 0x0b12
        MOVI             R13, 0   # 0x0b16
        C_FMUL           R1, R8   # 0x0b1a
        SEL              R2, 0, R0, R14, R0   # 0x0b1c
        FFMA_F0          R1, R10, R1, R11   # 0x0b20
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0b24
        SEL              R2, 0, R2, R14, R0   # 0x0b28
        SETP_LT_F_NP     P0, R0, R13, R1   # 0x0b2c
        MOV_P            R2, 0, R0, R0, R0   # 0x0b30
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x0b34
        MOV_P            R14, 0, R2, R0, R0   # 0x0b38
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x0b3c
        MOV_P            R9, 0, R3, R0, R0   # 0x0b40
        LD_LOCAL         R0, 44   # 0x0b44
        SHRI             R0, R0, 23   # 0x0b48
        MOVI             R6, 0   # 0x0b4c
        MOVI             R7, 24   # 0x0b50
        LD_PRED_LOCAL    1, 232   # 0x0b54
        SEL              R1, 0, R7, R6, R0   # 0x0b58
        SUB              R0, R1, R0, R0   # 0x0b5c
        SHRI             R1, R5, 23   # 0x0b60
        ADD              R11, R1, R0, R0   # 0x0b64
        MOVI48           R0, 4294967170   # 0x0b68
        C_SUB            R0, R11   # 0x0b6e
        SETP_LT_NP       P0, R0, R7, R0   # 0x0b70
        ST_PRED_LOCAL    1, 232   # 0x0b74
        MOV_P            R0, 0, R7, R0, R0   # 0x0b78
        MOVI             R12, 1   # 0x0b7c
        SHL              R1, R12, R0, R0   # 0x0b80
        ADDI             R1, R1, -1   # 0x0b84
        MOVI48           R8, 1065353216   # 0x0b88
        FFMA_F0          R2, R4, R5, R8   # 0x0b8e
        MOVI48           R3, 8388607   # 0x0b92
        AND              R4, R5, R3, R0   # 0x0b98
        MOVI48           R3, 8388608   # 0x0b9c
        C_OR             R3, R4   # 0x0ba2
        C_AND            R1, R3   # 0x0ba4
        C_SHR            R3, R0   # 0x0ba6
        ADDI             R0, R0, -1   # 0x0ba8
        SHL              R0, R12, R0, R0   # 0x0bac
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0bb0
        ST_PRED_LOCAL    1, 240   # 0x0bb4
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0bb8
        SHLI             R0, R11, 23   # 0x0bbc
        C_OR             R0, R4   # 0x0bc0
        ANDI             R1, R3, 1   # 0x0bc2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0bc6
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0bca
        PAND             P0, 2, 0   # 0x0bce
        SETP_LT_F_NP     P2, R0, R13, R2   # 0x0bd0
        POR              P0, 2, 0   # 0x0bd4
        PAND             P0, 1, 0   # 0x0bd6
        LD_PRED_LOCAL    2, 236   # 0x0bd8
        POR              P0, 1, 0   # 0x0bdc
        ADDI_P           R3, 0, R3, 1   # 0x0bde
        LD_PRED_LOCAL    1, 232   # 0x0be2
        MOV_P            R3, 0, R6, R0, R0   # 0x0be6
        C_ADD            R0, R8   # 0x0bea
        MOVI48           R2, 1065353216   # 0x0bec
        MOVI48           R1, 4294967169   # 0x0bf2
        SETP_LT_NP       P0, R0, R1, R11   # 0x0bf8
        MOV_P            R3, 0, R0, R0, R0   # 0x0bfc
        LD_LOCAL         R0, 48   # 0x0c00
        SHRI             R0, R0, 23   # 0x0c04
        LD_PRED_LOCAL    1, 236   # 0x0c08
        SEL              R1, 0, R7, R6, R0   # 0x0c0c
        SUB              R0, R1, R0, R0   # 0x0c10
        SHRI             R1, R14, 23   # 0x0c14
        ADD              R8, R1, R0, R0   # 0x0c18
        MOVI48           R0, 4294967170   # 0x0c1c
        C_SUB            R0, R8   # 0x0c22
        SETP_LT_NP       P0, R0, R7, R0   # 0x0c24
        ST_PRED_LOCAL    1, 232   # 0x0c28
        MOV_P            R0, 0, R7, R0, R0   # 0x0c2c
        SHL              R1, R12, R0, R0   # 0x0c30
        ADDI             R1, R1, -1   # 0x0c34
        FFMA_ACC_F0      R2, R10, R14   # 0x0c38
        MOVI48           R4, 8388607   # 0x0c3a
        C_AND            R4, R14   # 0x0c40
        MOVI48           R5, 8388608   # 0x0c42
        C_OR             R5, R4   # 0x0c48
        C_AND            R1, R5   # 0x0c4a
        C_SHR            R5, R0   # 0x0c4c
        ADDI             R0, R0, -1   # 0x0c4e
        SHL              R0, R12, R0, R0   # 0x0c52
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0c56
        ST_PRED_LOCAL    1, 236   # 0x0c5a
        SETP_EQ_NP       P2, R0, R1, R0   # 0x0c5e
        SHLI             R0, R8, 23   # 0x0c62
        C_OR             R0, R4   # 0x0c66
        ANDI             R1, R5, 1   # 0x0c68
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0c6c
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0c70
        PAND             P0, 1, 0   # 0x0c74
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x0c76
        POR              P0, 1, 0   # 0x0c7a
        PAND             P0, 2, 0   # 0x0c7c
        LD_PRED_LOCAL    2, 232   # 0x0c7e
        POR              P0, 1, 0   # 0x0c82
        ADDI_P           R5, 0, R5, 1   # 0x0c84
        LD_PRED_LOCAL    1, 232   # 0x0c88
        MOV_P            R5, 0, R6, R0, R0   # 0x0c8c
        MOVI48           R4, 1065353216   # 0x0c90
        C_ADD            R0, R4   # 0x0c96
        MOVI48           R1, 4294967169   # 0x0c98
        SETP_LT_NP       P0, R0, R1, R8   # 0x0c9e
        MOV_P            R5, 0, R0, R0, R0   # 0x0ca2
        LD_LOCAL         R0, 36   # 0x0ca6
        SHRI             R0, R0, 23   # 0x0caa
        LD_PRED_LOCAL    1, 228   # 0x0cae
        SEL              R1, 0, R7, R6, R0   # 0x0cb2
        SUB              R0, R1, R0, R0   # 0x0cb6
        SHRI             R1, R9, 23   # 0x0cba
        ADD              R2, R1, R0, R0   # 0x0cbe
        MOVI48           R0, 4294967170   # 0x0cc2
        SUB              R1, R0, R2, R0   # 0x0cc8
        SETP_LT_NP       P0, R0, R7, R1   # 0x0ccc
        ST_PRED_LOCAL    1, 228   # 0x0cd0
        MOVI             R14, 24   # 0x0cd4
        MOV_P            R1, 0, R7, R0, R0   # 0x0cd8
        MOVI             R7, 1   # 0x0cdc
        LD_LOCAL         R0, 12   # 0x0ce0
        FFMA_ACC_F0      R4, R0, R9   # 0x0ce4
        MOVI48           R0, 8388607   # 0x0ce6
        C_AND            R9, R0   # 0x0cec
        SHL              R0, R7, R1, R0   # 0x0cee
        ADDI             R0, R0, -1   # 0x0cf2
        MOVI48           R10, 8388608   # 0x0cf6
        C_OR             R10, R9   # 0x0cfc
        AND              R12, R10, R0, R0   # 0x0cfe
        SHR              R0, R10, R1, R0   # 0x0d02
        ADDI             R1, R1, -1   # 0x0d06
        SHL              R1, R7, R1, R0   # 0x0d0a
        SETP_LT_U_NP     P0, R0, R1, R12   # 0x0d0e
        ST_PRED_LOCAL    1, 232   # 0x0d12
        LD_LOCAL         R10, 40   # 0x0d16
        SETP_EQ_NP       P0, R0, R12, R1   # 0x0d1a
        ST_PRED_LOCAL    1, 236   # 0x0d1e
        SHLI             R1, R2, 23   # 0x0d22
        C_OR             R1, R9   # 0x0d26
        ANDI             R9, R0, 1   # 0x0d28
        SETP_NE_NPI      P0, R0, R9, 0   # 0x0d2c
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x0d30
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0d34
        PAND             P0, 2, 0   # 0x0d38
        POR              P0, 1, 0   # 0x0d3a
        LD_PRED_LOCAL    2, 232   # 0x0d3c
        PAND             P0, 1, 0   # 0x0d40
        MOVI48           R4, 1065353216   # 0x0d42
        C_ADD            R1, R4   # 0x0d48
        LD_PRED_LOCAL    2, 228   # 0x0d4a
        POR              P0, 1, 0   # 0x0d4e
        ADDI_P           R0, 0, R0, 1   # 0x0d50
        LD_PRED_LOCAL    1, 228   # 0x0d54
        MOV_P            R0, 0, R6, R0, R0   # 0x0d58
        MOVI48           R4, 4294967169   # 0x0d5c
        SETP_LT_NP       P0, R0, R4, R2   # 0x0d62
        MOV_P            R0, 0, R1, R0, R0   # 0x0d66
        MOVI             R4, 127   # 0x0d6a
        SETP_LT_NP       P0, R0, R4, R11   # 0x0d6e
        MOVI48           R13, 2147483647   # 0x0d72
        SETP_LT_NP       P1, R0, R4, R8   # 0x0d78
        SETP_LT_NP       P2, R0, R4, R2   # 0x0d7c
        MOVI48           R2, 2139095040   # 0x0d80
        MOV_P            R0, 2, R2, R0, R0   # 0x0d86
        MOV_P            R5, 1, R2, R0, R0   # 0x0d8a
        LD_LOCAL         R9, 88   # 0x0d8e
        SETP_EQ_NP       P1, R0, R9, R2   # 0x0d92
        MOV_P            R5, 1, R6, R0, R0   # 0x0d96
        LD_LOCAL         R8, 92   # 0x0d9a
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0d9e
        MOV_P            R0, 1, R6, R0, R0   # 0x0da2
        MOV_P            R3, 0, R2, R0, R0   # 0x0da6
        LD_LOCAL         R4, 80   # 0x0daa
        SETP_EQ_NP       P0, R0, R4, R2   # 0x0dae
        MOV_P            R3, 0, R6, R0, R0   # 0x0db2
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0db6
        MOV_P            R3, 0, R2, R0, R0   # 0x0dba
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x0dbe
        MOV_P            R0, 0, R2, R0, R0   # 0x0dc2
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x0dc6
        C_MOV            R1, R9   # 0x0dca
        MOV_P            R5, 0, R2, R0, R0   # 0x0dcc
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x0dd0
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x0dd4
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x0dd8
        MOVI48           R4, 2147483648   # 0x0ddc
        LD_LOCAL         R1, 20   # 0x0de2
        C_AND            R1, R4   # 0x0de6
        LD_LOCAL         R2, 16   # 0x0de8
        C_AND            R2, R4   # 0x0dec
        C_AND            R4, R10   # 0x0dee
        C_OR             R4, R5   # 0x0df0
        C_OR             R2, R0   # 0x0df2
        C_OR             R3, R1   # 0x0df4
        MOV_P            R3, 2, R13, R0, R0   # 0x0df6
        MOV_P            R2, 1, R13, R0, R0   # 0x0dfa
        MOV_P            R4, 0, R13, R0, R0   # 0x0dfe
        MOVI48           R1, 4294967295   # 0x0e02
        MOVI48           R0, 4294967295   # 0x0e08
        ST_LOCAL         R0, 36   # 0x0e0e
        C_ST_GLOBAL      R1, R15   # 0x0e12
        MOVI48           R0, 1900671690   # 0x0e14
        ST_LOCAL         R0, 12   # 0x0e1a
        LD_LOCAL         R0, 24   # 0x0e1e
        FNEG_F0          R0, R0, R0, R0   # 0x0e22
        ST_LOCAL         R3, 64   # 0x0e26
        C_FMUL           R0, R3   # 0x0e2a
        ST_LOCAL         R0, 68   # 0x0e2c
        LD_LOCAL         R0, 28   # 0x0e30
        FNEG_F0          R0, R0, R0, R0   # 0x0e34
        ST_LOCAL         R4, 56   # 0x0e38
        C_FMUL           R0, R4   # 0x0e3c
        ST_LOCAL         R0, 72   # 0x0e3e
        LD_LOCAL         R0, 32   # 0x0e42
        FNEG_F0          R0, R0, R0, R0   # 0x0e46
        ST_LOCAL         R2, 60   # 0x0e4a
        C_FMUL           R0, R2   # 0x0e4e
        ST_LOCAL         R0, 76   # 0x0e50
        LD_LOCAL         R12, 84   # 0x0e54
L0e58:  MOVI             R0, 32   # 0x0e58
        C_SUB            R0, R6   # 0x0e5c
        MOVI48           R2, 321332815   # 0x0e5e
        SHL              R0, R2, R0, R0   # 0x0e64
        MOVI48           R3, 642665631   # 0x0e68
        SHR              R1, R3, R6, R0   # 0x0e6e
        C_OR             R0, R1   # 0x0e72
        ADDI             R1, R6, -32   # 0x0e74
        SHR              R1, R2, R1, R0   # 0x0e78
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x0e7c
        MOV_P            R1, 0, R0, R0, R0   # 0x0e80
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0e84
        MOV_P            R1, 0, R3, R0, R0   # 0x0e88
        ANDI             R0, R1, 1   # 0x0e8c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0e90
        BRA_PRED         4, L1042   # 0x0e94
        MOVI             R0, 2   # 0x0e98
        LD_GLOBAL        R2, R0, 28   # 0x0e9c
        SHLI             R0, R6, 3   # 0x0ea0
        ADDI             R0, R0, 2816   # 0x0ea4
        LD_GLOBAL_IDX    R11, R2, R0, 0, 0   # 0x0ea8
        ADDI             R3, R6, 1   # 0x0eac
        ST_LOCAL         R3, 44   # 0x0eb0
        MULI             R4, R11, 24   # 0x0eb4
        ADDI             R0, R4, 3328   # 0x0eb8
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x0ebc
        ADDI             R1, R4, 3340   # 0x0ec0
        LD_GLOBAL_IDX    R1, R2, R1, 0, 0   # 0x0ec4
        MULI             R9, R3, 24   # 0x0ec8
        ADDI             R6, R9, 3328   # 0x0ecc
        LD_GLOBAL_IDX    R6, R2, R6, 0, 0   # 0x0ed0
        ADDI             R10, R9, 3340   # 0x0ed4
        LD_GLOBAL_IDX    R10, R2, R10, 0, 0   # 0x0ed8
        LD_LOCAL         R5, 64   # 0x0edc
        ST_LOCAL         R7, 48   # 0x0ee0
        LD_LOCAL         R7, 68   # 0x0ee4
        FFMA_F0          R3, R10, R5, R7   # 0x0ee8
        ST_LOCAL         R3, 52   # 0x0eec
        FFMA_F0          R6, R6, R5, R7   # 0x0ef0
        FFMA_F0          R3, R1, R5, R7   # 0x0ef4
        FFMA_F0          R8, R0, R5, R7   # 0x0ef8
        ADDI             R10, R9, 3320   # 0x0efc
        LD_GLOBAL_IDX    R13, R2, R10, 0, 0   # 0x0f00
        ADDI             R10, R4, 3320   # 0x0f04
        LD_GLOBAL_IDX    R10, R2, R10, 0, 0   # 0x0f08
        ST_LOCAL         R12, 84   # 0x0f0c
        ADDI             R14, R4, 3332   # 0x0f10
        LD_GLOBAL_IDX    R12, R2, R14, 0, 0   # 0x0f14
        ADDI             R14, R9, 3332   # 0x0f18
        LD_GLOBAL_IDX    R14, R2, R14, 0, 0   # 0x0f1c
        LD_LOCAL         R1, 60   # 0x0f20
        LD_LOCAL         R0, 76   # 0x0f24
        FFMA_F0          R14, R14, R1, R0   # 0x0f28
        FFMA_F0          R12, R12, R1, R0   # 0x0f2c
        FFMA_F0          R10, R10, R1, R0   # 0x0f30
        FFMA_F0          R13, R13, R1, R0   # 0x0f34
        ADDI             R5, R4, 3336   # 0x0f38
        ADDI             R4, R4, 3324   # 0x0f3c
        LD_GLOBAL_IDX    R7, R2, R4, 0, 0   # 0x0f40
        LD_GLOBAL_IDX    R5, R2, R5, 0, 0   # 0x0f44
        ADDI             R4, R9, 3324   # 0x0f48
        LD_GLOBAL_IDX    R1, R2, R4, 0, 0   # 0x0f4c
        ADDI             R4, R9, 3336   # 0x0f50
        LD_GLOBAL_IDX    R2, R2, R4, 0, 0   # 0x0f54
        LD_LOCAL         R9, 56   # 0x0f58
        LD_LOCAL         R0, 72   # 0x0f5c
        FFMA_F0          R4, R2, R9, R0   # 0x0f60
        FFMA_F0          R2, R1, R9, R0   # 0x0f64
        FFMA_F0          R1, R5, R9, R0   # 0x0f68
        FFMA_F0          R5, R7, R9, R0   # 0x0f6c
        FMAX             R7, R5, R1, R0   # 0x0f70
        C_FMIN           R5, R1   # 0x0f74
        FMAX             R1, R10, R12, R0   # 0x0f76
        C_FMIN           R10, R12   # 0x0f7a
        FMAX             R9, R2, R4, R0   # 0x0f7c
        FMAX             R12, R13, R14, R0   # 0x0f80
        C_FMIN           R12, R9   # 0x0f84
        C_FMAX           R10, R5   # 0x0f86
        C_FMIN           R1, R7   # 0x0f88
        FMIN             R5, R8, R3, R0   # 0x0f8a
        C_FMAX           R8, R3   # 0x0f8e
        LD_LOCAL         R0, 52   # 0x0f90
        FMAX             R3, R6, R0, R0   # 0x0f94
        LD_LOCAL         R7, 12   # 0x0f98
        C_FMIN           R3, R7   # 0x0f9c
        C_FMIN           R8, R7   # 0x0f9e
        C_FMIN           R8, R1   # 0x0fa0
        MOVI             R1, 0   # 0x0fa2
        C_FMAX           R5, R1   # 0x0fa6
        C_FMAX           R5, R10   # 0x0fa8
        LD_LOCAL         R10, 40   # 0x0faa
        C_FMIN           R3, R12   # 0x0fae
        C_FMIN           R2, R4   # 0x0fb0
        C_FMIN           R13, R14   # 0x0fb2
        LD_LOCAL         R12, 84   # 0x0fb4
        C_FMAX           R13, R2   # 0x0fb8
        C_FMIN           R6, R0   # 0x0fba
        C_FMAX           R6, R1   # 0x0fbc
        C_FMAX           R6, R13   # 0x0fbe
        SETP_LE_F_NP     P1, R0, R6, R3   # 0x0fc0
        SETP_LT_F_NP     P0, R0, R5, R6   # 0x0fc4
        ST_PRED_LOCAL    1, 232   # 0x0fc8
        SETP_LE_F_NP     P0, R0, R5, R8   # 0x0fcc
        ST_PRED_LOCAL    1, 228   # 0x0fd0
        PAND             P2, 1, 0   # 0x0fd4
        MOVI             R2, 24   # 0x0fd6
        LD_LOCAL         R4, 48   # 0x0fda
        SEL              R0, 2, R4, R2, R0   # 0x0fde
        LD_LOCAL         R3, 44   # 0x0fe2
        LD_PRED_LOCAL    1, 232   # 0x0fe6
        SEL              R1, 0, R3, R11, R0   # 0x0fea
        ST_GLOBAL_IDX    R1, R15, R0, 1, 0   # 0x0fee
        SEL              R0, 0, R11, R3, R0   # 0x0ff2
        MOV_P            R11, 1, R3, R0, R0   # 0x0ff6
        MOVI48           R13, 2147483647   # 0x0ffa
        LD_PRED_LOCAL    1, 228   # 0x1000
        POR              P1, 1, 0   # 0x1004
        ADDI             R3, R4, -1   # 0x1006
        SEL              R1, 1, R2, R3, R0   # 0x100a
        MOVI             R14, 24   # 0x100e
        MOV_P            R1, 2, R2, R0, R0   # 0x1012
        LD_GLOBAL_IDX    R6, R15, R1, 1, 0   # 0x1016
        MOV_P            R6, 1, R11, R0, R0   # 0x101a
        MOV_P            R3, 1, R4, R0, R0   # 0x101e
        ADDI             R1, R4, 1   # 0x1022
        MOV_P            R3, 2, R1, R0, R0   # 0x1026
        MOV_P            R6, 2, R0, R0, R0   # 0x102a
        C_ADDI           R12, 1   # 0x102e
        SETP_NE_NPI      P0, R0, R6, -1   # 0x1030
        C_MOV            R7, R3   # 0x1034
        BRA_PRED         0, L0e58   # 0x1036
        MOVI48           R6, 4294967295   # 0x103a
        C_BRA            L1044   # 0x1040
L1042:  C_MOV            R3, R7   # 0x1042
L1044:  SETP_EQ_NPI      P0, R0, R6, -1   # 0x1044
        MOVI             R11, 0   # 0x1048
        BRA_PRED         0, L1242   # 0x104c
L1050:  MOVI             R0, 32   # 0x1050
        C_SUB            R0, R6   # 0x1054
        MOVI48           R4, 321332815   # 0x1056
        SHL              R1, R4, R0, R0   # 0x105c
        MOVI48           R7, 642665631   # 0x1060
        SHR              R2, R7, R6, R0   # 0x1066
        C_OR             R2, R1   # 0x106a
        ADDI             R1, R6, -32   # 0x106c
        C_SHR            R4, R1   # 0x1070
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x1072
        MOV_P            R4, 0, R2, R0, R0   # 0x1076
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x107a
        MOV_P            R4, 0, R7, R0, R0   # 0x107e
        ANDI             R2, R4, 1   # 0x1082
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1086
        BRA_PRED         0, L1248   # 0x108a
        MOVI48           R4, 1826150832   # 0x108e
        SHL              R0, R4, R0, R0   # 0x1094
        MOVI48           R5, 3652301664   # 0x1098
        SHR              R2, R5, R6, R0   # 0x109e
        C_OR             R0, R2   # 0x10a2
        SHR              R1, R4, R1, R0   # 0x10a4
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x10a8
        MOV_P            R1, 0, R0, R0, R0   # 0x10ac
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x10b0
        MOV_P            R1, 0, R5, R0, R0   # 0x10b4
        MOVI             R0, 2   # 0x10b8
        LD_GLOBAL        R2, R0, 28   # 0x10bc
        C_SHLI           R6, 3   # 0x10c0
        ADDI             R0, R6, 2820   # 0x10c2
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x10c6
        ADDI             R4, R6, 2816   # 0x10ca
        LD_GLOBAL_IDX    R6, R2, R4, 0, 0   # 0x10ce
        C_ANDI           R1, 1   # 0x10d2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x10d4
        BRA_PRED         4, L1230   # 0x10d8
        ADD              R7, R6, R0, R0   # 0x10dc
L10e0:  MULI             R1, R6, 40   # 0x10e0
        MOVI             R0, 2   # 0x10e4
        LD_GLOBAL        R2, R0, 28   # 0x10e8
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x10ec
        LD_LOCAL         R4, 28   # 0x10f0
        FSUB             R4, R4, R0, R0   # 0x10f4
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x10f8
        LD_LOCAL         R5, 32   # 0x10fc
        FSUB             R5, R5, R0, R0   # 0x1100
        LD_LOCAL         R0, 16   # 0x1104
        FMUL             R0, R0, R5, R0   # 0x1108
        FFMA_ACC_F0      R0, R4, R10   # 0x110c
        LD_GLOBAL_IDX    R8, R2, R1, 0, 8   # 0x110e
        LD_LOCAL         R9, 24   # 0x1112
        FSUB             R8, R9, R8, R0   # 0x1116
        LD_LOCAL         R9, 20   # 0x111a
        FFMA_ACC_F0      R0, R8, R9   # 0x111e
        C_FMUL           R5, R5   # 0x1120
        FFMA_F0          R4, R4, R4, R5   # 0x1122
        FFMA_ACC_F0      R4, R8, R8   # 0x1126
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x1128
        FNEG_F0          R2, R1, R0, R0   # 0x112c
        FFMA_F0          R1, R1, R2, R4   # 0x1130
        FNEG_F0          R1, R1, R0, R0   # 0x1134
        FFMA_ACC_F0      R1, R0, R0   # 0x1138
        SETP_LT_F_NP     P0, R0, R11, R1   # 0x113a
        BRA_PRED         4, L1226   # 0x113e
        MOVI48           R2, 8388608   # 0x1142
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x1148
        SEL              R2, 0, R14, R11, R0   # 0x114c
        MOVI48           R4, 1266679808   # 0x1150
        FMUL             R4, R1, R4, R0   # 0x1156
        SEL              R4, 0, R4, R1, R0   # 0x115a
        MOVI48           R5, 8388607   # 0x115e
        C_AND            R5, R4   # 0x1164
        SHRI             R4, R4, 23   # 0x1166
        SUB              R2, R4, R2, R0   # 0x116a
        ADDI             R2, R2, -127   # 0x116e
        ANDI             R4, R2, 1   # 0x1172
        SHLI             R4, R4, 23   # 0x1176
        C_OR             R4, R5   # 0x117a
        MOVI48           R5, 1065353216   # 0x117c
        C_ADD            R4, R5   # 0x1182
        RSQRT_F32        R5, R4, R0, R0   # 0x1184
        FMUL             R8, R4, R5, R0   # 0x1188
        MOVI48           R10, 1056964608   # 0x118c
        C_FMUL           R5, R10   # 0x1192
        FNEG_F0          R9, R8, R0, R0   # 0x1194
        FFMA_F0          R9, R9, R5, R10   # 0x1198
        FFMA_ACC_F0      R8, R8, R9   # 0x119c
        FNEG_F0          R10, R8, R0, R0   # 0x119e
        FFMA_ACC_F0      R4, R10, R8   # 0x11a2
        LD_LOCAL         R10, 40   # 0x11a4
        FFMA_ACC_F0      R5, R5, R9   # 0x11a8
        FFMA_F0          R4, R4, R5, R8   # 0x11aa
        ANDI             R2, R2, 1022   # 0x11ae
        SHLI             R2, R2, 22   # 0x11b2
        C_ADD            R2, R4   # 0x11b6
        MOVI48           R8, 2139095040   # 0x11b8
        SETP_EQ_NP       P0, R0, R1, R8   # 0x11be
        MOV_P            R2, 0, R1, R0, R0   # 0x11c2
        AND              R4, R1, R13, R0   # 0x11c6
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x11ca
        MOV_P            R2, 0, R1, R0, R0   # 0x11ce
        SETP_LT_NPI      P0, R0, R1, 0   # 0x11d2
        SEL              R1, 0, R13, R2, R0   # 0x11d6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x11da
        MOV_P            R2, 0, R1, R0, R0   # 0x11de
        SETP_LT_U_NP     P0, R0, R8, R4   # 0x11e2
        MOV_P            R2, 0, R13, R0, R0   # 0x11e6
        FNEG_F0          R1, R0, R0, R0   # 0x11ea
        FSUB             R0, R2, R0, R0   # 0x11ee
        FSUB             R1, R1, R2, R0   # 0x11f2
        MOVI48           R4, 953267991   # 0x11f6
        SETP_LE_F_NP     P0, R0, R1, R4   # 0x11fc
        MOV_P            R1, 0, R0, R0, R0   # 0x1200
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1204
        LD_LOCAL         R2, 12   # 0x1208
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x120c
        PAND             P0, 0, 1   # 0x1210
        LD_LOCAL         R0, 36   # 0x1212
        MOV_P            R0, 0, R6, R0, R0   # 0x1216
        ST_LOCAL         R0, 36   # 0x121a
        MOV_P            R2, 0, R1, R0, R0   # 0x121e
        ST_LOCAL         R2, 12   # 0x1222
L1226:  C_ADDI           R6, 1   # 0x1226
        SETP_LT_NP       P0, R0, R6, R7   # 0x1228
        BRA_PRED         0, L10e0   # 0x122c
L1230:  C_ADDI           R12, 1   # 0x1230
        ADDI             R3, R3, -1   # 0x1232
        LD_GLOBAL_IDX    R6, R15, R3, 1, 0   # 0x1236
        SETP_EQ_NPI      P0, R0, R6, -1   # 0x123a
        BRA_PRED         4, L1050   # 0x123e
L1242:  MOVI48           R6, 4294967295   # 0x1242
L1248:  C_MOV            R7, R3   # 0x1248
        SETP_NE_NPI      P0, R0, R6, -1   # 0x124a
        BRA_PRED         0, L0e58   # 0x124e
        LD_LOCAL         R0, 16   # 0x1252
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1256
        BRA_PRED         4, L1454   # 0x125a
        MOVI48           R0, 3212836864   # 0x125e
        LD_LOCAL         R1, 32   # 0x1264
        FSUB             R8, R0, R1, R0   # 0x1268
        ST_LOCAL         R8, 44   # 0x126c
        MOVI48           R0, 8388608   # 0x1270
        LD_LOCAL         R14, 92   # 0x1276
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x127a
        ST_PRED_LOCAL    1, 228   # 0x127e
        MOVI48           R10, 8388608   # 0x1282
        LD_LOCAL         R0, 144   # 0x1288
        SEL              R1, 0, R0, R14, R0   # 0x128c
        MOVI48           R0, 8388607   # 0x1290
        C_AND            R0, R1   # 0x1296
        MOVI48           R11, 8388607   # 0x1298
        MOVI48           R9, 1065353216   # 0x129e
        OR               R5, R0, R9, R0   # 0x12a4
        RCP_F32          R2, R5, R0, R0   # 0x12a8
        FNEG_F0          R0, R5, R0, R0   # 0x12ac
        FFMA_F0          R4, R0, R2, R9   # 0x12b0
        FFMA_ACC_F0      R2, R2, R4   # 0x12b4
        FABS_F0          R4, R8, R0, R0   # 0x12b6
        MOVI48           R3, 1266679808   # 0x12ba
        C_FMUL           R4, R3   # 0x12c0
        FFMA_F0          R6, R0, R2, R9   # 0x12c2
        FFMA_F0          R7, R2, R6, R2   # 0x12c6
        AND              R2, R8, R13, R0   # 0x12ca
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x12ce
        SEL              R6, 1, R4, R2, R0   # 0x12d2
        AND              R4, R6, R11, R0   # 0x12d6
        C_OR             R4, R9   # 0x12da
        FMUL             R8, R4, R7, R0   # 0x12dc
        FFMA_F0          R9, R0, R8, R4   # 0x12e0
        FFMA_F0          R7, R9, R7, R8   # 0x12e4
        ADDI             R8, R7, -1   # 0x12e8
        FSUB             R9, R7, R8, R0   # 0x12ec
        MOVI48           R3, 1056964608   # 0x12f0
        C_FMUL           R9, R3   # 0x12f6
        FFMA_F0          R10, R0, R7, R4   # 0x12f8
        FFMA_F0          R5, R5, R9, R10   # 0x12fc
        ANDI             R9, R7, 1   # 0x1300
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1304
        SEL              R9, 2, R8, R7, R0   # 0x1308
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x130c
        SEL              R9, 0, R9, R7, R0   # 0x1310
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1314
        MOV_P            R9, 0, R8, R0, R0   # 0x1318
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x131c
        SEL              R5, 0, R9, R7, R0   # 0x1320
        ADDI             R8, R7, 1   # 0x1324
        FSUB             R7, R8, R7, R0   # 0x1328
        C_FMUL           R7, R3   # 0x132c
        SEL              R9, 2, R8, R5, R0   # 0x132e
        FFMA_F0          R7, R0, R7, R10   # 0x1332
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1336
        MOVI48           R11, 2147483647   # 0x133a
        SEL              R9, 0, R9, R5, R0   # 0x1340
        MOVI             R13, 0   # 0x1344
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1348
        MOV_P            R9, 0, R8, R0, R0   # 0x134c
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1350
        MOV_P            R5, 0, R9, R0, R0   # 0x1354
        SHRI             R7, R1, 23   # 0x1358
        MOVI             R1, 0   # 0x135c
        MOVI             R3, 24   # 0x1360
        LD_PRED_LOCAL    1, 228   # 0x1364
        SEL              R8, 0, R3, R1, R0   # 0x1368
        SUB              R7, R8, R7, R0   # 0x136c
        SHRI             R6, R6, 23   # 0x1370
        SEL              R8, 1, R3, R1, R0   # 0x1374
        C_SUB            R6, R8   # 0x1378
        C_ADD            R6, R7   # 0x137a
        SHRI             R7, R5, 23   # 0x137c
        C_ADD            R6, R7   # 0x1380
        MOVI             R9, 1   # 0x1382
        SUB              R7, R9, R6, R0   # 0x1386
        SETP_LT_NP       P0, R0, R3, R7   # 0x138a
        ST_PRED_LOCAL    1, 228   # 0x138e
        MOV_P            R7, 0, R3, R0, R0   # 0x1392
        FFMA_ACC_F0      R4, R0, R5   # 0x1396
        MOVI48           R0, 8388607   # 0x1398
        C_AND            R5, R0   # 0x139e
        ADDI             R0, R7, -1   # 0x13a0
        SHL              R0, R9, R0, R0   # 0x13a4
        SHL              R8, R9, R7, R0   # 0x13a8
        ADDI             R8, R8, -1   # 0x13ac
        MOVI48           R3, 8388608   # 0x13b0
        OR               R9, R5, R3, R0   # 0x13b6
        C_AND            R8, R9   # 0x13ba
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x13bc
        ST_PRED_LOCAL    1, 232   # 0x13c0
        SETP_EQ_NP       P0, R0, R8, R0   # 0x13c4
        ST_PRED_LOCAL    1, 236   # 0x13c8
        SHR              R0, R9, R7, R0   # 0x13cc
        ANDI             R7, R0, 1   # 0x13d0
        SETP_NE_NPI      P0, R0, R7, 0   # 0x13d4
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x13d8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x13dc
        PAND             P0, 2, 0   # 0x13e0
        POR              P0, 1, 0   # 0x13e2
        LD_PRED_LOCAL    2, 232   # 0x13e4
        PAND             P0, 1, 0   # 0x13e8
        ADDI             R4, R6, -127   # 0x13ea
        SHLI             R6, R4, 23   # 0x13ee
        C_OR             R5, R6   # 0x13f2
        LD_PRED_LOCAL    2, 228   # 0x13f4
        POR              P0, 1, 0   # 0x13f8
        MOVI48           R3, 1065353216   # 0x13fa
        C_ADD            R5, R3   # 0x1400
        ADDI_P           R0, 0, R0, 1   # 0x1402
        LD_PRED_LOCAL    1, 228   # 0x1406
        MOV_P            R0, 0, R1, R0, R0   # 0x140a
        MOVI48           R3, 4294967169   # 0x140e
        SETP_LT_NP       P0, R0, R3, R4   # 0x1414
        MOV_P            R0, 0, R5, R0, R0   # 0x1418
        LD_LOCAL         R3, 16   # 0x141c
        LD_LOCAL         R5, 44   # 0x1420
        C_XOR            R3, R5   # 0x1424
        MOVI48           R5, 2147483648   # 0x1426
        C_AND            R3, R5   # 0x142c
        MOVI             R5, 127   # 0x142e
        SETP_LT_NP       P0, R0, R5, R4   # 0x1432
        MOVI48           R5, 2139095040   # 0x1436
        MOV_P            R0, 0, R5, R0, R0   # 0x143c
        SETP_EQ_NP       P0, R0, R14, R5   # 0x1440
        MOV_P            R0, 0, R1, R0, R0   # 0x1444
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1448
        MOV_P            R0, 1, R1, R0, R0   # 0x144c
        BRA              L163c   # 0x1450
L1454:  MOVI48           R0, 8388608   # 0x1454
        LD_LOCAL         R14, 92   # 0x145a
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x145e
        ST_PRED_LOCAL    1, 228   # 0x1462
        MOVI48           R10, 8388608   # 0x1466
        LD_LOCAL         R0, 144   # 0x146c
        SEL              R1, 0, R0, R14, R0   # 0x1470
        MOVI48           R0, 8388607   # 0x1474
        C_AND            R0, R1   # 0x147a
        MOVI48           R11, 8388607   # 0x147c
        MOVI48           R9, 1065353216   # 0x1482
        OR               R5, R0, R9, R0   # 0x1488
        RCP_F32          R2, R5, R0, R0   # 0x148c
        FNEG_F0          R0, R5, R0, R0   # 0x1490
        FFMA_F0          R3, R0, R2, R9   # 0x1494
        FFMA_ACC_F0      R2, R2, R3   # 0x1498
        LD_LOCAL         R3, 32   # 0x149a
        FSUB             R8, R9, R3, R0   # 0x149e
        ST_LOCAL         R8, 44   # 0x14a2
        FABS_F0          R4, R8, R0, R0   # 0x14a6
        MOVI48           R3, 1266679808   # 0x14aa
        C_FMUL           R4, R3   # 0x14b0
        FFMA_F0          R6, R0, R2, R9   # 0x14b2
        FFMA_F0          R7, R2, R6, R2   # 0x14b6
        AND              R2, R8, R13, R0   # 0x14ba
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x14be
        SEL              R6, 1, R4, R2, R0   # 0x14c2
        AND              R4, R6, R11, R0   # 0x14c6
        C_OR             R4, R9   # 0x14ca
        FMUL             R8, R4, R7, R0   # 0x14cc
        FFMA_F0          R9, R0, R8, R4   # 0x14d0
        FFMA_F0          R7, R9, R7, R8   # 0x14d4
        ADDI             R8, R7, -1   # 0x14d8
        FSUB             R9, R7, R8, R0   # 0x14dc
        MOVI48           R3, 1056964608   # 0x14e0
        C_FMUL           R9, R3   # 0x14e6
        FFMA_F0          R10, R0, R7, R4   # 0x14e8
        FFMA_F0          R5, R5, R9, R10   # 0x14ec
        ANDI             R9, R7, 1   # 0x14f0
        SETP_NE_NPI      P2, R0, R9, 0   # 0x14f4
        SEL              R9, 2, R8, R7, R0   # 0x14f8
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x14fc
        SEL              R9, 0, R9, R7, R0   # 0x1500
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1504
        MOV_P            R9, 0, R8, R0, R0   # 0x1508
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x150c
        SEL              R5, 0, R9, R7, R0   # 0x1510
        ADDI             R8, R7, 1   # 0x1514
        FSUB             R7, R8, R7, R0   # 0x1518
        C_FMUL           R7, R3   # 0x151c
        SEL              R9, 2, R8, R5, R0   # 0x151e
        FFMA_F0          R7, R0, R7, R10   # 0x1522
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1526
        MOVI48           R11, 2147483647   # 0x152a
        SEL              R9, 0, R9, R5, R0   # 0x1530
        MOVI             R13, 0   # 0x1534
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1538
        MOV_P            R9, 0, R8, R0, R0   # 0x153c
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1540
        MOV_P            R5, 0, R9, R0, R0   # 0x1544
        SHRI             R1, R1, 23   # 0x1548
        MOVI             R3, 24   # 0x154c
        LD_PRED_LOCAL    1, 228   # 0x1550
        SEL              R7, 0, R3, R13, R0   # 0x1554
        SUB              R1, R7, R1, R0   # 0x1558
        SHRI             R6, R6, 23   # 0x155c
        SEL              R7, 1, R3, R13, R0   # 0x1560
        C_SUB            R6, R7   # 0x1564
        C_ADD            R1, R6   # 0x1566
        SHRI             R6, R5, 23   # 0x1568
        C_ADD            R6, R1   # 0x156c
        MOVI             R1, 1   # 0x156e
        SUB              R7, R1, R6, R0   # 0x1572
        SETP_LT_NP       P0, R0, R3, R7   # 0x1576
        ST_PRED_LOCAL    1, 228   # 0x157a
        MOV_P            R7, 0, R3, R0, R0   # 0x157e
        FFMA_ACC_F0      R4, R0, R5   # 0x1582
        MOVI48           R0, 8388607   # 0x1584
        C_AND            R5, R0   # 0x158a
        ADDI             R0, R7, -1   # 0x158c
        SHL              R0, R1, R0, R0   # 0x1590
        SHL              R8, R1, R7, R0   # 0x1594
        ADDI             R8, R8, -1   # 0x1598
        MOVI48           R3, 8388608   # 0x159c
        OR               R9, R5, R3, R0   # 0x15a2
        C_AND            R8, R9   # 0x15a6
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x15a8
        ST_PRED_LOCAL    1, 232   # 0x15ac
        SETP_EQ_NP       P0, R0, R8, R0   # 0x15b0
        ST_PRED_LOCAL    1, 236   # 0x15b4
        SHR              R0, R9, R7, R0   # 0x15b8
        ANDI             R7, R0, 1   # 0x15bc
        SETP_NE_NPI      P0, R0, R7, 0   # 0x15c0
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x15c4
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x15c8
        PAND             P0, 2, 0   # 0x15cc
        POR              P0, 1, 0   # 0x15ce
        LD_PRED_LOCAL    2, 232   # 0x15d0
        PAND             P0, 1, 0   # 0x15d4
        ADDI             R4, R6, -127   # 0x15d6
        SHLI             R6, R4, 23   # 0x15da
        C_OR             R5, R6   # 0x15de
        LD_PRED_LOCAL    2, 228   # 0x15e0
        POR              P0, 1, 0   # 0x15e4
        MOVI48           R3, 1065353216   # 0x15e6
        C_ADD            R5, R3   # 0x15ec
        ADDI_P           R0, 0, R0, 1   # 0x15ee
        LD_PRED_LOCAL    1, 228   # 0x15f2
        MOV_P            R0, 0, R13, R0, R0   # 0x15f6
        MOVI48           R3, 4294967169   # 0x15fa
        SETP_LT_NP       P0, R0, R3, R4   # 0x1600
        MOV_P            R0, 0, R5, R0, R0   # 0x1604
        MOVI             R3, 127   # 0x1608
        SETP_LT_NP       P0, R0, R3, R4   # 0x160c
        MOVI48           R5, 2139095040   # 0x1610
        MOV_P            R0, 0, R5, R0, R0   # 0x1616
        SETP_EQ_NP       P0, R0, R14, R5   # 0x161a
        MOV_P            R0, 0, R13, R0, R0   # 0x161e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1622
        MOV_P            R0, 1, R13, R0, R0   # 0x1626
        LD_LOCAL         R3, 16   # 0x162a
        LD_LOCAL         R4, 44   # 0x162e
        C_XOR            R3, R4   # 0x1632
        MOVI48           R4, 2147483648   # 0x1634
        C_AND            R3, R4   # 0x163a
L163c:  SETP_EQ_NPI      P1, R0, R14, 0   # 0x163c
        MOV_P            R0, 1, R5, R0, R0   # 0x1640
        SETP_EQ_NP       P1, R0, R2, R5   # 0x1644
        MOV_P            R0, 1, R5, R0, R0   # 0x1648
        C_OR             R0, R3   # 0x164c
        SEL              R3, 0, R11, R0, R0   # 0x164e
        MOV_P            R0, 1, R3, R0, R0   # 0x1652
        OR               R3, R2, R14, R0   # 0x1656
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x165a
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x165e
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1662
        MOV_P            R0, 2, R11, R0, R0   # 0x1666
        MOV_P            R0, 1, R11, R0, R0   # 0x166a
        MOV_P            R0, 0, R11, R0, R0   # 0x166e
        MOVI48           R3, 4294967295   # 0x1672
        LD_LOCAL         R2, 12   # 0x1678
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x167c
        BRA_PRED         4, L168a   # 0x1680
        ST_LOCAL         R0, 12   # 0x1684
        C_MOV            R3, R1   # 0x1688
L168a:  ST_LOCAL         R3, 44   # 0x168a
        LD_LOCAL         R0, 40   # 0x168e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1692
        BRA_PRED         4, L18c6   # 0x1696
        MOVI48           R0, 3212836864   # 0x169a
        LD_LOCAL         R1, 28   # 0x16a0
        FSUB             R8, R0, R1, R0   # 0x16a4
        ST_LOCAL         R8, 48   # 0x16a8
        MOVI48           R0, 8388608   # 0x16ac
        LD_LOCAL         R14, 88   # 0x16b2
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x16b6
        ST_PRED_LOCAL    1, 228   # 0x16ba
        MOVI48           R10, 8388608   # 0x16be
        LD_LOCAL         R0, 140   # 0x16c4
        SEL              R3, 0, R0, R14, R0   # 0x16c8
        MOVI48           R0, 8388607   # 0x16cc
        C_AND            R0, R3   # 0x16d2
        MOVI48           R13, 8388607   # 0x16d4
        MOVI48           R9, 1065353216   # 0x16da
        OR               R5, R0, R9, R0   # 0x16e0
        RCP_F32          R2, R5, R0, R0   # 0x16e4
        FNEG_F0          R0, R5, R0, R0   # 0x16e8
        FFMA_F0          R4, R0, R2, R9   # 0x16ec
        FFMA_ACC_F0      R2, R2, R4   # 0x16f0
        FABS_F0          R4, R8, R0, R0   # 0x16f2
        MOVI48           R1, 1266679808   # 0x16f6
        C_FMUL           R4, R1   # 0x16fc
        FFMA_F0          R6, R0, R2, R9   # 0x16fe
        FFMA_F0          R7, R2, R6, R2   # 0x1702
        AND              R2, R8, R11, R0   # 0x1706
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x170a
        SEL              R6, 1, R4, R2, R0   # 0x170e
        AND              R4, R6, R13, R0   # 0x1712
        C_OR             R4, R9   # 0x1716
        FMUL             R8, R4, R7, R0   # 0x1718
        FFMA_F0          R9, R0, R8, R4   # 0x171c
        FFMA_F0          R7, R9, R7, R8   # 0x1720
        ADDI             R8, R7, -1   # 0x1724
        FSUB             R9, R7, R8, R0   # 0x1728
        MOVI48           R1, 1056964608   # 0x172c
        C_FMUL           R9, R1   # 0x1732
        FFMA_F0          R10, R0, R7, R4   # 0x1734
        FFMA_F0          R5, R5, R9, R10   # 0x1738
        ANDI             R9, R7, 1   # 0x173c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1740
        SEL              R9, 2, R8, R7, R0   # 0x1744
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1748
        SEL              R9, 0, R9, R7, R0   # 0x174c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1750
        MOV_P            R9, 0, R8, R0, R0   # 0x1754
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1758
        SEL              R5, 0, R9, R7, R0   # 0x175c
        ADDI             R8, R7, 1   # 0x1760
        FSUB             R7, R8, R7, R0   # 0x1764
        C_FMUL           R7, R1   # 0x1768
        SEL              R9, 2, R8, R5, R0   # 0x176a
        FFMA_F0          R7, R0, R7, R10   # 0x176e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1772
        MOVI48           R11, 2147483647   # 0x1776
        SEL              R9, 0, R9, R5, R0   # 0x177c
        MOVI             R13, 0   # 0x1780
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1784
        MOV_P            R9, 0, R8, R0, R0   # 0x1788
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x178c
        MOV_P            R5, 0, R9, R0, R0   # 0x1790
        SHRI             R3, R3, 23   # 0x1794
        MOVI             R1, 24   # 0x1798
        LD_PRED_LOCAL    1, 228   # 0x179c
        SEL              R7, 0, R1, R13, R0   # 0x17a0
        SUB              R3, R7, R3, R0   # 0x17a4
        SHRI             R6, R6, 23   # 0x17a8
        SEL              R7, 1, R1, R13, R0   # 0x17ac
        C_SUB            R6, R7   # 0x17b0
        C_ADD            R3, R6   # 0x17b2
        SHRI             R6, R5, 23   # 0x17b4
        C_ADD            R3, R6   # 0x17b8
        MOVI             R8, 1   # 0x17ba
        SUB              R6, R8, R3, R0   # 0x17be
        SETP_LT_NP       P0, R0, R1, R6   # 0x17c2
        ST_PRED_LOCAL    1, 228   # 0x17c6
        MOV_P            R6, 0, R1, R0, R0   # 0x17ca
        FFMA_ACC_F0      R4, R0, R5   # 0x17ce
        MOVI48           R0, 8388607   # 0x17d0
        C_AND            R5, R0   # 0x17d6
        ADDI             R0, R6, -1   # 0x17d8
        SHL              R0, R8, R0, R0   # 0x17dc
        SHL              R7, R8, R6, R0   # 0x17e0
        ADDI             R7, R7, -1   # 0x17e4
        MOVI48           R1, 8388608   # 0x17e8
        OR               R8, R5, R1, R0   # 0x17ee
        C_AND            R7, R8   # 0x17f2
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x17f4
        ST_PRED_LOCAL    1, 232   # 0x17f8
        SETP_EQ_NP       P0, R0, R7, R0   # 0x17fc
        ST_PRED_LOCAL    1, 236   # 0x1800
        SHR              R0, R8, R6, R0   # 0x1804
        ANDI             R6, R0, 1   # 0x1808
        SETP_NE_NPI      P0, R0, R6, 0   # 0x180c
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1810
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1814
        PAND             P0, 2, 0   # 0x1818
        POR              P0, 1, 0   # 0x181a
        LD_PRED_LOCAL    2, 232   # 0x181c
        PAND             P0, 1, 0   # 0x1820
        ADDI             R3, R3, -127   # 0x1822
        SHLI             R4, R3, 23   # 0x1826
        C_OR             R4, R5   # 0x182a
        LD_PRED_LOCAL    2, 228   # 0x182c
        POR              P0, 1, 0   # 0x1830
        MOVI48           R1, 1065353216   # 0x1832
        C_ADD            R4, R1   # 0x1838
        ADDI_P           R0, 0, R0, 1   # 0x183a
        LD_PRED_LOCAL    1, 228   # 0x183e
        MOV_P            R0, 0, R13, R0, R0   # 0x1842
        MOVI48           R1, 4294967169   # 0x1846
        SETP_LT_NP       P0, R0, R1, R3   # 0x184c
        MOV_P            R0, 0, R4, R0, R0   # 0x1850
        MOVI             R1, 127   # 0x1854
        SETP_LT_NP       P0, R0, R1, R3   # 0x1858
        MOVI48           R4, 2139095040   # 0x185c
        MOV_P            R0, 0, R4, R0, R0   # 0x1862
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1866
        MOV_P            R0, 0, R13, R0, R0   # 0x186a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x186e
        MOV_P            R0, 1, R13, R0, R0   # 0x1872
        LD_LOCAL         R1, 40   # 0x1876
        LD_LOCAL         R3, 48   # 0x187a
        C_XOR            R1, R3   # 0x187e
        MOVI48           R3, 2147483648   # 0x1880
        C_AND            R1, R3   # 0x1886
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1888
        MOV_P            R0, 1, R4, R0, R0   # 0x188c
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1890
        MOV_P            R0, 1, R4, R0, R0   # 0x1894
        C_OR             R0, R1   # 0x1898
        SEL              R1, 0, R11, R0, R0   # 0x189a
        MOV_P            R0, 1, R1, R0, R0   # 0x189e
        OR               R1, R2, R14, R0   # 0x18a2
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x18a6
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x18aa
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x18ae
        MOV_P            R0, 2, R11, R0, R0   # 0x18b2
        MOV_P            R0, 1, R11, R0, R0   # 0x18b6
        MOV_P            R0, 0, R11, R0, R0   # 0x18ba
        MOVI             R1, 2   # 0x18be
        BRA              L1ae8   # 0x18c2
L18c6:  MOVI48           R0, 8388608   # 0x18c6
        LD_LOCAL         R14, 88   # 0x18cc
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x18d0
        ST_PRED_LOCAL    1, 228   # 0x18d4
        MOVI48           R10, 8388608   # 0x18d8
        LD_LOCAL         R0, 140   # 0x18de
        SEL              R3, 0, R0, R14, R0   # 0x18e2
        MOVI48           R0, 8388607   # 0x18e6
        C_AND            R0, R3   # 0x18ec
        MOVI48           R13, 8388607   # 0x18ee
        MOVI48           R9, 1065353216   # 0x18f4
        OR               R5, R0, R9, R0   # 0x18fa
        RCP_F32          R1, R5, R0, R0   # 0x18fe
        FNEG_F0          R0, R5, R0, R0   # 0x1902
        FFMA_F0          R2, R0, R1, R9   # 0x1906
        FFMA_ACC_F0      R1, R1, R2   # 0x190a
        LD_LOCAL         R2, 28   # 0x190c
        FSUB             R8, R9, R2, R0   # 0x1910
        ST_LOCAL         R8, 48   # 0x1914
        FABS_F0          R4, R8, R0, R0   # 0x1918
        MOVI48           R2, 1266679808   # 0x191c
        C_FMUL           R4, R2   # 0x1922
        FFMA_F0          R6, R0, R1, R9   # 0x1924
        FFMA_F0          R7, R1, R6, R1   # 0x1928
        AND              R1, R8, R11, R0   # 0x192c
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x1930
        SEL              R6, 1, R4, R1, R0   # 0x1934
        AND              R4, R6, R13, R0   # 0x1938
        C_OR             R4, R9   # 0x193c
        FMUL             R8, R4, R7, R0   # 0x193e
        FFMA_F0          R9, R0, R8, R4   # 0x1942
        FFMA_F0          R7, R9, R7, R8   # 0x1946
        ADDI             R8, R7, -1   # 0x194a
        FSUB             R9, R7, R8, R0   # 0x194e
        MOVI48           R2, 1056964608   # 0x1952
        C_FMUL           R9, R2   # 0x1958
        FFMA_F0          R10, R0, R7, R4   # 0x195a
        FFMA_F0          R5, R5, R9, R10   # 0x195e
        ANDI             R9, R7, 1   # 0x1962
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1966
        SEL              R9, 2, R8, R7, R0   # 0x196a
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x196e
        SEL              R9, 0, R9, R7, R0   # 0x1972
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1976
        MOV_P            R9, 0, R8, R0, R0   # 0x197a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x197e
        SEL              R5, 0, R9, R7, R0   # 0x1982
        ADDI             R8, R7, 1   # 0x1986
        FSUB             R7, R8, R7, R0   # 0x198a
        C_FMUL           R7, R2   # 0x198e
        SEL              R9, 2, R8, R5, R0   # 0x1990
        FFMA_F0          R7, R0, R7, R10   # 0x1994
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1998
        MOVI48           R11, 2147483647   # 0x199c
        SEL              R9, 0, R9, R5, R0   # 0x19a2
        MOVI             R13, 0   # 0x19a6
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x19aa
        MOV_P            R9, 0, R8, R0, R0   # 0x19ae
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x19b2
        MOV_P            R5, 0, R9, R0, R0   # 0x19b6
        SHRI             R3, R3, 23   # 0x19ba
        MOVI             R2, 24   # 0x19be
        LD_PRED_LOCAL    1, 228   # 0x19c2
        SEL              R7, 0, R2, R13, R0   # 0x19c6
        SUB              R3, R7, R3, R0   # 0x19ca
        SHRI             R6, R6, 23   # 0x19ce
        SEL              R7, 1, R2, R13, R0   # 0x19d2
        C_SUB            R6, R7   # 0x19d6
        C_ADD            R3, R6   # 0x19d8
        SHRI             R6, R5, 23   # 0x19da
        C_ADD            R3, R6   # 0x19de
        MOVI             R8, 1   # 0x19e0
        SUB              R6, R8, R3, R0   # 0x19e4
        SETP_LT_NP       P0, R0, R2, R6   # 0x19e8
        ST_PRED_LOCAL    1, 228   # 0x19ec
        MOV_P            R6, 0, R2, R0, R0   # 0x19f0
        FFMA_ACC_F0      R4, R0, R5   # 0x19f4
        MOVI48           R0, 8388607   # 0x19f6
        C_AND            R5, R0   # 0x19fc
        ADDI             R0, R6, -1   # 0x19fe
        SHL              R0, R8, R0, R0   # 0x1a02
        SHL              R7, R8, R6, R0   # 0x1a06
        ADDI             R7, R7, -1   # 0x1a0a
        MOVI48           R2, 8388608   # 0x1a0e
        OR               R8, R5, R2, R0   # 0x1a14
        C_AND            R7, R8   # 0x1a18
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1a1a
        ST_PRED_LOCAL    1, 232   # 0x1a1e
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1a22
        ST_PRED_LOCAL    1, 236   # 0x1a26
        SHR              R0, R8, R6, R0   # 0x1a2a
        ANDI             R6, R0, 1   # 0x1a2e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1a32
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1a36
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1a3a
        PAND             P0, 2, 0   # 0x1a3e
        POR              P0, 1, 0   # 0x1a40
        LD_PRED_LOCAL    2, 232   # 0x1a42
        PAND             P0, 1, 0   # 0x1a46
        ADDI             R3, R3, -127   # 0x1a48
        SHLI             R4, R3, 23   # 0x1a4c
        C_OR             R4, R5   # 0x1a50
        LD_PRED_LOCAL    2, 228   # 0x1a52
        POR              P0, 1, 0   # 0x1a56
        MOVI48           R2, 1065353216   # 0x1a58
        C_ADD            R4, R2   # 0x1a5e
        ADDI_P           R0, 0, R0, 1   # 0x1a60
        LD_PRED_LOCAL    1, 228   # 0x1a64
        MOV_P            R0, 0, R13, R0, R0   # 0x1a68
        MOVI48           R2, 4294967169   # 0x1a6c
        SETP_LT_NP       P0, R0, R2, R3   # 0x1a72
        MOV_P            R0, 0, R4, R0, R0   # 0x1a76
        MOVI             R2, 127   # 0x1a7a
        SETP_LT_NP       P0, R0, R2, R3   # 0x1a7e
        MOVI48           R4, 2139095040   # 0x1a82
        MOV_P            R0, 0, R4, R0, R0   # 0x1a88
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1a8c
        MOV_P            R0, 0, R13, R0, R0   # 0x1a90
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1a94
        MOV_P            R0, 1, R13, R0, R0   # 0x1a98
        LD_LOCAL         R2, 40   # 0x1a9c
        LD_LOCAL         R3, 48   # 0x1aa0
        C_XOR            R2, R3   # 0x1aa4
        MOVI48           R3, 2147483648   # 0x1aa6
        C_AND            R2, R3   # 0x1aac
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1aae
        MOV_P            R0, 1, R4, R0, R0   # 0x1ab2
        SETP_EQ_NP       P1, R0, R1, R4   # 0x1ab6
        MOV_P            R0, 1, R4, R0, R0   # 0x1aba
        C_OR             R0, R2   # 0x1abe
        SEL              R2, 0, R11, R0, R0   # 0x1ac0
        MOV_P            R0, 1, R2, R0, R0   # 0x1ac4
        OR               R2, R1, R14, R0   # 0x1ac8
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x1acc
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x1ad0
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1ad4
        MOV_P            R0, 2, R11, R0, R0   # 0x1ad8
        MOV_P            R0, 1, R11, R0, R0   # 0x1adc
        MOV_P            R0, 0, R11, R0, R0   # 0x1ae0
        MOVI             R1, 3   # 0x1ae4
L1ae8:  LD_LOCAL         R2, 12   # 0x1ae8
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1aec
        BRA_PRED         4, L1afc   # 0x1af0
        ST_LOCAL         R0, 12   # 0x1af4
        ST_LOCAL         R1, 44   # 0x1af8
L1afc:  LD_LOCAL         R0, 20   # 0x1afc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1b00
        LD_LOCAL         R0, 16   # 0x1b04
        BRA_PRED         4, L1d38   # 0x1b08
        MOVI48           R0, 3212836864   # 0x1b0c
        LD_LOCAL         R1, 24   # 0x1b12
        FSUB             R8, R0, R1, R0   # 0x1b16
        ST_LOCAL         R8, 48   # 0x1b1a
        MOVI48           R0, 8388608   # 0x1b1e
        LD_LOCAL         R14, 80   # 0x1b24
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1b28
        ST_PRED_LOCAL    1, 228   # 0x1b2c
        MOVI48           R10, 8388608   # 0x1b30
        LD_LOCAL         R0, 136   # 0x1b36
        SEL              R3, 0, R0, R14, R0   # 0x1b3a
        MOVI48           R0, 8388607   # 0x1b3e
        C_AND            R0, R3   # 0x1b44
        MOVI48           R13, 8388607   # 0x1b46
        MOVI48           R9, 1065353216   # 0x1b4c
        OR               R5, R0, R9, R0   # 0x1b52
        RCP_F32          R2, R5, R0, R0   # 0x1b56
        FNEG_F0          R0, R5, R0, R0   # 0x1b5a
        FFMA_F0          R4, R0, R2, R9   # 0x1b5e
        FFMA_ACC_F0      R2, R2, R4   # 0x1b62
        FABS_F0          R4, R8, R0, R0   # 0x1b64
        MOVI48           R1, 1266679808   # 0x1b68
        C_FMUL           R4, R1   # 0x1b6e
        FFMA_F0          R6, R0, R2, R9   # 0x1b70
        FFMA_F0          R7, R2, R6, R2   # 0x1b74
        AND              R2, R8, R11, R0   # 0x1b78
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x1b7c
        SEL              R6, 1, R4, R2, R0   # 0x1b80
        AND              R4, R6, R13, R0   # 0x1b84
        C_OR             R4, R9   # 0x1b88
        FMUL             R8, R4, R7, R0   # 0x1b8a
        FFMA_F0          R9, R0, R8, R4   # 0x1b8e
        FFMA_F0          R7, R9, R7, R8   # 0x1b92
        ADDI             R8, R7, -1   # 0x1b96
        FSUB             R9, R7, R8, R0   # 0x1b9a
        MOVI48           R1, 1056964608   # 0x1b9e
        C_FMUL           R9, R1   # 0x1ba4
        FFMA_F0          R10, R0, R7, R4   # 0x1ba6
        FFMA_F0          R5, R5, R9, R10   # 0x1baa
        ANDI             R9, R7, 1   # 0x1bae
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1bb2
        SEL              R9, 2, R8, R7, R0   # 0x1bb6
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1bba
        SEL              R9, 0, R9, R7, R0   # 0x1bbe
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1bc2
        MOV_P            R9, 0, R8, R0, R0   # 0x1bc6
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1bca
        SEL              R5, 0, R9, R7, R0   # 0x1bce
        ADDI             R8, R7, 1   # 0x1bd2
        FSUB             R7, R8, R7, R0   # 0x1bd6
        C_FMUL           R7, R1   # 0x1bda
        SEL              R9, 2, R8, R5, R0   # 0x1bdc
        FFMA_F0          R7, R0, R7, R10   # 0x1be0
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1be4
        MOVI48           R11, 2147483647   # 0x1be8
        SEL              R9, 0, R9, R5, R0   # 0x1bee
        MOVI             R13, 0   # 0x1bf2
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1bf6
        MOV_P            R9, 0, R8, R0, R0   # 0x1bfa
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1bfe
        MOV_P            R5, 0, R9, R0, R0   # 0x1c02
        SHRI             R3, R3, 23   # 0x1c06
        MOVI             R1, 24   # 0x1c0a
        LD_PRED_LOCAL    1, 228   # 0x1c0e
        SEL              R7, 0, R1, R13, R0   # 0x1c12
        SUB              R3, R7, R3, R0   # 0x1c16
        SHRI             R6, R6, 23   # 0x1c1a
        SEL              R7, 1, R1, R13, R0   # 0x1c1e
        C_SUB            R6, R7   # 0x1c22
        C_ADD            R3, R6   # 0x1c24
        SHRI             R6, R5, 23   # 0x1c26
        C_ADD            R3, R6   # 0x1c2a
        MOVI             R8, 1   # 0x1c2c
        SUB              R6, R8, R3, R0   # 0x1c30
        SETP_LT_NP       P0, R0, R1, R6   # 0x1c34
        ST_PRED_LOCAL    1, 228   # 0x1c38
        MOV_P            R6, 0, R1, R0, R0   # 0x1c3c
        FFMA_ACC_F0      R4, R0, R5   # 0x1c40
        MOVI48           R0, 8388607   # 0x1c42
        C_AND            R5, R0   # 0x1c48
        ADDI             R0, R6, -1   # 0x1c4a
        SHL              R0, R8, R0, R0   # 0x1c4e
        SHL              R7, R8, R6, R0   # 0x1c52
        ADDI             R7, R7, -1   # 0x1c56
        MOVI48           R1, 8388608   # 0x1c5a
        OR               R8, R5, R1, R0   # 0x1c60
        C_AND            R7, R8   # 0x1c64
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1c66
        ST_PRED_LOCAL    1, 232   # 0x1c6a
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1c6e
        ST_PRED_LOCAL    1, 236   # 0x1c72
        SHR              R0, R8, R6, R0   # 0x1c76
        ANDI             R6, R0, 1   # 0x1c7a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1c7e
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1c82
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1c86
        PAND             P0, 2, 0   # 0x1c8a
        POR              P0, 1, 0   # 0x1c8c
        LD_PRED_LOCAL    2, 232   # 0x1c8e
        PAND             P0, 1, 0   # 0x1c92
        ADDI             R3, R3, -127   # 0x1c94
        SHLI             R4, R3, 23   # 0x1c98
        C_OR             R4, R5   # 0x1c9c
        LD_PRED_LOCAL    2, 228   # 0x1c9e
        POR              P0, 1, 0   # 0x1ca2
        MOVI48           R1, 1065353216   # 0x1ca4
        C_ADD            R4, R1   # 0x1caa
        ADDI_P           R0, 0, R0, 1   # 0x1cac
        LD_PRED_LOCAL    1, 228   # 0x1cb0
        MOV_P            R0, 0, R13, R0, R0   # 0x1cb4
        MOVI48           R1, 4294967169   # 0x1cb8
        SETP_LT_NP       P0, R0, R1, R3   # 0x1cbe
        MOV_P            R0, 0, R4, R0, R0   # 0x1cc2
        MOVI             R1, 127   # 0x1cc6
        SETP_LT_NP       P0, R0, R1, R3   # 0x1cca
        MOVI48           R4, 2139095040   # 0x1cce
        MOV_P            R0, 0, R4, R0, R0   # 0x1cd4
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1cd8
        MOV_P            R0, 0, R13, R0, R0   # 0x1cdc
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1ce0
        MOV_P            R0, 1, R13, R0, R0   # 0x1ce4
        LD_LOCAL         R1, 20   # 0x1ce8
        LD_LOCAL         R3, 48   # 0x1cec
        C_XOR            R1, R3   # 0x1cf0
        MOVI48           R3, 2147483648   # 0x1cf2
        C_AND            R1, R3   # 0x1cf8
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1cfa
        MOV_P            R0, 1, R4, R0, R0   # 0x1cfe
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1d02
        MOV_P            R0, 1, R4, R0, R0   # 0x1d06
        C_OR             R0, R1   # 0x1d0a
        SEL              R1, 0, R11, R0, R0   # 0x1d0c
        MOV_P            R0, 1, R1, R0, R0   # 0x1d10
        OR               R1, R2, R14, R0   # 0x1d14
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x1d18
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x1d1c
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1d20
        MOV_P            R0, 2, R11, R0, R0   # 0x1d24
        MOV_P            R0, 1, R11, R0, R0   # 0x1d28
        MOV_P            R0, 0, R11, R0, R0   # 0x1d2c
        MOVI             R1, 4   # 0x1d30
        BRA              L1f60   # 0x1d34
L1d38:  MOVI48           R0, 1082130432   # 0x1d38
        LD_LOCAL         R1, 24   # 0x1d3e
        FSUB             R8, R0, R1, R0   # 0x1d42
        ST_LOCAL         R8, 48   # 0x1d46
        MOVI48           R0, 8388608   # 0x1d4a
        LD_LOCAL         R14, 80   # 0x1d50
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1d54
        ST_PRED_LOCAL    1, 228   # 0x1d58
        MOVI48           R10, 8388608   # 0x1d5c
        LD_LOCAL         R0, 136   # 0x1d62
        SEL              R3, 0, R0, R14, R0   # 0x1d66
        MOVI48           R0, 8388607   # 0x1d6a
        C_AND            R0, R3   # 0x1d70
        MOVI48           R13, 8388607   # 0x1d72
        MOVI48           R9, 1065353216   # 0x1d78
        OR               R5, R0, R9, R0   # 0x1d7e
        RCP_F32          R2, R5, R0, R0   # 0x1d82
        FNEG_F0          R0, R5, R0, R0   # 0x1d86
        FFMA_F0          R4, R0, R2, R9   # 0x1d8a
        FFMA_ACC_F0      R2, R2, R4   # 0x1d8e
        FABS_F0          R4, R8, R0, R0   # 0x1d90
        MOVI48           R1, 1266679808   # 0x1d94
        C_FMUL           R4, R1   # 0x1d9a
        FFMA_F0          R6, R0, R2, R9   # 0x1d9c
        FFMA_F0          R7, R2, R6, R2   # 0x1da0
        AND              R2, R8, R11, R0   # 0x1da4
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x1da8
        SEL              R6, 1, R4, R2, R0   # 0x1dac
        AND              R4, R6, R13, R0   # 0x1db0
        C_OR             R4, R9   # 0x1db4
        FMUL             R8, R4, R7, R0   # 0x1db6
        FFMA_F0          R9, R0, R8, R4   # 0x1dba
        FFMA_F0          R7, R9, R7, R8   # 0x1dbe
        ADDI             R8, R7, -1   # 0x1dc2
        FSUB             R9, R7, R8, R0   # 0x1dc6
        MOVI48           R1, 1056964608   # 0x1dca
        C_FMUL           R9, R1   # 0x1dd0
        FFMA_F0          R10, R0, R7, R4   # 0x1dd2
        FFMA_F0          R5, R5, R9, R10   # 0x1dd6
        ANDI             R9, R7, 1   # 0x1dda
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1dde
        SEL              R9, 2, R8, R7, R0   # 0x1de2
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1de6
        SEL              R9, 0, R9, R7, R0   # 0x1dea
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1dee
        MOV_P            R9, 0, R8, R0, R0   # 0x1df2
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1df6
        SEL              R5, 0, R9, R7, R0   # 0x1dfa
        ADDI             R8, R7, 1   # 0x1dfe
        FSUB             R7, R8, R7, R0   # 0x1e02
        C_FMUL           R7, R1   # 0x1e06
        SEL              R9, 2, R8, R5, R0   # 0x1e08
        FFMA_F0          R7, R0, R7, R10   # 0x1e0c
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1e10
        MOVI48           R11, 2147483647   # 0x1e14
        SEL              R9, 0, R9, R5, R0   # 0x1e1a
        MOVI             R13, 0   # 0x1e1e
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1e22
        MOV_P            R9, 0, R8, R0, R0   # 0x1e26
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1e2a
        MOV_P            R5, 0, R9, R0, R0   # 0x1e2e
        SHRI             R3, R3, 23   # 0x1e32
        MOVI             R1, 24   # 0x1e36
        LD_PRED_LOCAL    1, 228   # 0x1e3a
        SEL              R7, 0, R1, R13, R0   # 0x1e3e
        SUB              R3, R7, R3, R0   # 0x1e42
        SHRI             R6, R6, 23   # 0x1e46
        SEL              R7, 1, R1, R13, R0   # 0x1e4a
        C_SUB            R6, R7   # 0x1e4e
        C_ADD            R3, R6   # 0x1e50
        SHRI             R6, R5, 23   # 0x1e52
        C_ADD            R3, R6   # 0x1e56
        MOVI             R8, 1   # 0x1e58
        SUB              R6, R8, R3, R0   # 0x1e5c
        SETP_LT_NP       P0, R0, R1, R6   # 0x1e60
        ST_PRED_LOCAL    1, 228   # 0x1e64
        MOV_P            R6, 0, R1, R0, R0   # 0x1e68
        FFMA_ACC_F0      R4, R0, R5   # 0x1e6c
        MOVI48           R0, 8388607   # 0x1e6e
        C_AND            R5, R0   # 0x1e74
        ADDI             R0, R6, -1   # 0x1e76
        SHL              R0, R8, R0, R0   # 0x1e7a
        SHL              R7, R8, R6, R0   # 0x1e7e
        ADDI             R7, R7, -1   # 0x1e82
        MOVI48           R1, 8388608   # 0x1e86
        OR               R8, R5, R1, R0   # 0x1e8c
        C_AND            R7, R8   # 0x1e90
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1e92
        ST_PRED_LOCAL    1, 232   # 0x1e96
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1e9a
        ST_PRED_LOCAL    1, 236   # 0x1e9e
        SHR              R0, R8, R6, R0   # 0x1ea2
        ANDI             R6, R0, 1   # 0x1ea6
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1eaa
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1eae
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1eb2
        PAND             P0, 2, 0   # 0x1eb6
        POR              P0, 1, 0   # 0x1eb8
        LD_PRED_LOCAL    2, 232   # 0x1eba
        PAND             P0, 1, 0   # 0x1ebe
        ADDI             R3, R3, -127   # 0x1ec0
        SHLI             R4, R3, 23   # 0x1ec4
        C_OR             R4, R5   # 0x1ec8
        LD_PRED_LOCAL    2, 228   # 0x1eca
        POR              P0, 1, 0   # 0x1ece
        MOVI48           R1, 1065353216   # 0x1ed0
        C_ADD            R4, R1   # 0x1ed6
        ADDI_P           R0, 0, R0, 1   # 0x1ed8
        LD_PRED_LOCAL    1, 228   # 0x1edc
        MOV_P            R0, 0, R13, R0, R0   # 0x1ee0
        MOVI48           R1, 4294967169   # 0x1ee4
        SETP_LT_NP       P0, R0, R1, R3   # 0x1eea
        MOV_P            R0, 0, R4, R0, R0   # 0x1eee
        MOVI             R1, 127   # 0x1ef2
        SETP_LT_NP       P0, R0, R1, R3   # 0x1ef6
        MOVI48           R4, 2139095040   # 0x1efa
        MOV_P            R0, 0, R4, R0, R0   # 0x1f00
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1f04
        MOV_P            R0, 0, R13, R0, R0   # 0x1f08
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1f0c
        MOV_P            R0, 1, R13, R0, R0   # 0x1f10
        LD_LOCAL         R1, 20   # 0x1f14
        LD_LOCAL         R3, 48   # 0x1f18
        C_XOR            R1, R3   # 0x1f1c
        MOVI48           R3, 2147483648   # 0x1f1e
        C_AND            R1, R3   # 0x1f24
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1f26
        MOV_P            R0, 1, R4, R0, R0   # 0x1f2a
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1f2e
        MOV_P            R0, 1, R4, R0, R0   # 0x1f32
        C_OR             R0, R1   # 0x1f36
        SEL              R1, 0, R11, R0, R0   # 0x1f38
        MOV_P            R0, 1, R1, R0, R0   # 0x1f3c
        OR               R1, R2, R14, R0   # 0x1f40
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x1f44
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x1f48
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1f4c
        MOV_P            R0, 2, R11, R0, R0   # 0x1f50
        MOV_P            R0, 1, R11, R0, R0   # 0x1f54
        MOV_P            R0, 0, R11, R0, R0   # 0x1f58
        MOVI             R1, 5   # 0x1f5c
L1f60:  LD_LOCAL         R2, 12   # 0x1f60
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1f64
        LD_LOCAL         R2, 44   # 0x1f68
        BRA_PRED         4, L1f76   # 0x1f6c
        ST_LOCAL         R0, 12   # 0x1f70
        C_MOV            R2, R1   # 0x1f74
L1f76:  MOVI             R0, 2   # 0x1f76
        SETP_LT_NP       P0, R0, R0, R2   # 0x1f7a
        LD_LOCAL         R5, 96   # 0x1f7e
        LD_LOCAL         R6, 100   # 0x1f82
        LD_LOCAL         R4, 120   # 0x1f86
        LD_LOCAL         R9, 104   # 0x1f8a
        LD_LOCAL         R8, 108   # 0x1f8e
        LD_LOCAL         R10, 112   # 0x1f92
        BRA_PRED         0, L1fc0   # 0x1f96
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1f9a
        LD_LOCAL         R0, 20   # 0x1f9e
        BRA_PRED         0, L1ffa   # 0x1fa2
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x1fa6
        BRA_PRED         0, L2034   # 0x1faa
        C_MOV            R7, R2   # 0x1fae
        SETP_EQ_NPI      P0, R0, R2, 2   # 0x1fb0
        BRA_PRED         4, L207a   # 0x1fb4
        MOVI48           R5, 1065353216   # 0x1fb8
        C_BRA            L201c   # 0x1fbe
L1fc0:  SETP_EQ_NPI      P0, R0, R2, 3   # 0x1fc0
        LD_LOCAL         R0, 20   # 0x1fc4
        BRA_PRED         0, L2014   # 0x1fc8
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1fcc
        BRA_PRED         0, L2058   # 0x1fd0
        C_MOV            R7, R2   # 0x1fd4
        SETP_EQ_NPI      P0, R0, R2, 5   # 0x1fd6
        BRA_PRED         4, L207a   # 0x1fda
        MOVI48           R6, 3212836864   # 0x1fde
        MOVI             R9, 0   # 0x1fe4
        MOVI             R8, 0   # 0x1fe8
        MOVI             R10, 0   # 0x1fec
        MOVI             R4, 0   # 0x1ff0
        MOVI             R5, 0   # 0x1ff4
        C_BRA            L207a   # 0x1ff8
L1ffa:  C_MOV            R7, R2   # 0x1ffa
        MOVI             R5, 0   # 0x1ffc
        MOVI48           R4, 1065353216   # 0x2000
        MOVI48           R8, 1048576000   # 0x2006
        MOVI48           R9, 1061158912   # 0x200c
        C_BRA            L204c   # 0x2012
L2014:  C_MOV            R7, R2   # 0x2014
        MOVI48           R5, 3212836864   # 0x2016
L201c:  MOVI             R4, 0   # 0x201c
        MOVI48           R9, 1061158912   # 0x2020
        MOVI48           R8, 1061158912   # 0x2026
        MOVI48           R10, 1061158912   # 0x202c
        C_BRA            L2052   # 0x2032
L2034:  C_MOV            R7, R2   # 0x2034
        MOVI             R5, 0   # 0x2036
        MOVI48           R4, 3212836864   # 0x203a
        MOVI48           R8, 1061158912   # 0x2040
        MOVI48           R9, 1048576000   # 0x2046
L204c:  MOVI48           R10, 1048576000   # 0x204c
L2052:  MOVI             R6, 0   # 0x2052
        C_BRA            L207a   # 0x2056
L2058:  C_MOV            R7, R2   # 0x2058
        MOVI48           R6, 1065353216   # 0x205a
        MOVI             R4, 0   # 0x2060
        MOVI48           R9, 1061158912   # 0x2064
        MOVI48           R8, 1061158912   # 0x206a
        MOVI48           R10, 1061158912   # 0x2070
        MOVI             R5, 0   # 0x2076
L207a:  LD_LOCAL         R0, 24   # 0x207a
        LD_LOCAL         R2, 12   # 0x207e
        LD_LOCAL         R1, 20   # 0x2082
        FFMA_F0          R14, R1, R2, R0   # 0x2086
        LD_LOCAL         R0, 28   # 0x208a
        LD_LOCAL         R1, 40   # 0x208e
        FFMA_F0          R11, R1, R2, R0   # 0x2092
        LD_LOCAL         R0, 32   # 0x2096
        LD_LOCAL         R1, 16   # 0x209a
        FFMA_F0          R3, R1, R2, R0   # 0x209e
        MOVI48           R0, 4294967295   # 0x20a2
        SETP_LT_NP       P0, R0, R0, R7   # 0x20a8
        ST_LOCAL         R12, 84   # 0x20ac
        ST_LOCAL         R3, 44   # 0x20b0
        ST_LOCAL         R11, 48   # 0x20b4
        ST_LOCAL         R14, 52   # 0x20b8
        BRA_PRED         4, L20e8   # 0x20bc
        MOVI             R2, 0   # 0x20c0
        MOVI             R0, 0   # 0x20c4
        MOVI             R3, 0   # 0x20c8
        MOVI             R12, 0   # 0x20cc
        MOVI48           R11, 2147483647   # 0x20d0
        C_MOV            R7, R9   # 0x20d6
        C_MOV            R9, R10   # 0x20d8
        C_MOV            R10, R4   # 0x20da
        LD_LOCAL         R4, 20   # 0x20dc
        MOVI             R14, 0   # 0x20e0
        BRA              L23aa   # 0x20e4
L20e8:  MOVI             R0, 2   # 0x20e8
        LD_GLOBAL        R1, R0, 28   # 0x20ec
        LD_LOCAL         R0, 36   # 0x20f0
        ST_LOCAL         R0, 36   # 0x20f4
        MULI             R2, R0, 40   # 0x20f8
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x20fc
        FSUB             R4, R14, R0, R0   # 0x2100
        ST_LOCAL         R4, 100   # 0x2104
        LD_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x2108
        FSUB             R5, R11, R0, R0   # 0x210c
        ST_LOCAL         R5, 96   # 0x2110
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2114
        FSUB             R0, R3, R0, R0   # 0x2118
        ST_LOCAL         R0, 12   # 0x211c
        FMUL             R0, R0, R0, R0   # 0x2120
        FFMA_ACC_F0      R0, R5, R5   # 0x2124
        FFMA_ACC_F0      R0, R4, R4   # 0x2126
        MOVI48           R10, 1266679808   # 0x2128
        FMUL             R4, R0, R10, R0   # 0x212e
        MOVI48           R3, 8388608   # 0x2132
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x2138
        MOVI48           R11, 8388608   # 0x213c
        SEL              R4, 0, R4, R0, R0   # 0x2142
        MOVI             R3, 24   # 0x2146
        MOVI             R14, 0   # 0x214a
        SEL              R5, 0, R3, R14, R0   # 0x214e
        SHRI             R6, R4, 23   # 0x2152
        SUB              R5, R6, R5, R0   # 0x2156
        MOVI48           R3, 8388607   # 0x215a
        C_AND            R4, R3   # 0x2160
        MOVI48           R12, 8388607   # 0x2162
        ADDI             R5, R5, -127   # 0x2168
        ANDI             R6, R5, 1   # 0x216c
        SHLI             R6, R6, 23   # 0x2170
        C_OR             R4, R6   # 0x2174
        MOVI48           R3, 1065353216   # 0x2176
        C_ADD            R4, R3   # 0x217c
        RSQRT_F32        R6, R4, R0, R0   # 0x217e
        FMUL             R7, R4, R6, R0   # 0x2182
        MOVI48           R9, 1056964608   # 0x2186
        C_FMUL           R6, R9   # 0x218c
        FNEG_F0          R8, R7, R0, R0   # 0x218e
        FFMA_F0          R8, R8, R6, R9   # 0x2192
        FFMA_ACC_F0      R7, R7, R8   # 0x2196
        FNEG_F0          R9, R7, R0, R0   # 0x2198
        FFMA_ACC_F0      R4, R9, R7   # 0x219c
        FFMA_ACC_F0      R6, R6, R8   # 0x219e
        FFMA_F0          R4, R4, R6, R7   # 0x21a0
        ANDI             R5, R5, 1022   # 0x21a4
        SHLI             R5, R5, 22   # 0x21a8
        C_ADD            R4, R5   # 0x21ac
        MOVI48           R8, 2139095040   # 0x21ae
        SETP_EQ_NP       P0, R0, R0, R8   # 0x21b4
        MOV_P            R4, 0, R0, R0, R0   # 0x21b8
        MOVI48           R7, 2147483647   # 0x21bc
        AND              R5, R0, R7, R0   # 0x21c2
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x21c6
        MOV_P            R4, 0, R0, R0, R0   # 0x21ca
        SETP_LT_NPI      P0, R0, R0, 0   # 0x21ce
        SEL              R0, 0, R7, R4, R0   # 0x21d2
        SETP_NE_NPI      P0, R0, R5, 0   # 0x21d6
        MOV_P            R4, 0, R0, R0, R0   # 0x21da
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x21de
        MOV_P            R4, 0, R7, R0, R0   # 0x21e2
        AND              R5, R4, R7, R0   # 0x21e6
        FMUL             R0, R5, R10, R0   # 0x21ea
        SETP_LT_U_NP     P0, R0, R5, R11   # 0x21ee
        SEL              R6, 0, R0, R5, R0   # 0x21f2
        AND              R0, R6, R12, R0   # 0x21f6
        OR               R7, R0, R3, R0   # 0x21fa
        RCP_F32          R8, R7, R0, R0   # 0x21fe
        FNEG_F0          R0, R7, R0, R0   # 0x2202
        FFMA_F0          R9, R0, R8, R3   # 0x2206
        FFMA_ACC_F0      R8, R8, R9   # 0x220a
        FFMA_F0          R9, R0, R8, R3   # 0x220c
        FFMA_ACC_F0      R8, R8, R9   # 0x2210
        FFMA_F0          R9, R0, R8, R3   # 0x2212
        FFMA_ACC_F0      R8, R9, R8   # 0x2216
        ADDI             R9, R8, -1   # 0x2218
        FSUB             R10, R8, R9, R0   # 0x221c
        MOVI48           R11, 1056964608   # 0x2220
        C_FMUL           R10, R11   # 0x2226
        MOVI48           R13, 1056964608   # 0x2228
        FFMA_F0          R11, R0, R8, R3   # 0x222e
        FFMA_F0          R7, R7, R10, R11   # 0x2232
        ANDI             R10, R8, 1   # 0x2236
        SETP_NE_NPI      P1, R0, R10, 0   # 0x223a
        SEL              R10, 1, R9, R8, R0   # 0x223e
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2242
        SEL              R10, 2, R10, R8, R0   # 0x2246
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x224a
        MOV_P            R10, 2, R9, R0, R0   # 0x224e
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x2252
        SEL              R7, 2, R10, R8, R0   # 0x2256
        ADDI             R9, R8, 1   # 0x225a
        FSUB             R8, R9, R8, R0   # 0x225e
        C_FMUL           R8, R13   # 0x2262
        SEL              R10, 1, R9, R7, R0   # 0x2264
        FFMA_F0          R8, R0, R8, R11   # 0x2268
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x226c
        SEL              R10, 1, R10, R7, R0   # 0x2270
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x2274
        MOV_P            R10, 1, R9, R0, R0   # 0x2278
        SETP_LT_F_NP     P1, R0, R14, R11   # 0x227c
        MOV_P            R7, 1, R10, R0, R0   # 0x2280
        SHRI             R6, R6, 23   # 0x2284
        MOVI             R9, 24   # 0x2288
        SEL              R8, 0, R9, R14, R0   # 0x228c
        SUB              R6, R8, R6, R0   # 0x2290
        SHRI             R8, R7, 23   # 0x2294
        C_ADD            R6, R8   # 0x2298
        MOVI48           R8, 4294967170   # 0x229a
        C_SUB            R8, R6   # 0x22a0
        SETP_LT_NP       P0, R0, R9, R8   # 0x22a2
        ST_PRED_LOCAL    1, 228   # 0x22a6
        MOVI             R9, 24   # 0x22aa
        MOV_P            R8, 0, R9, R0, R0   # 0x22ae
        FFMA_F0          R9, R0, R7, R3   # 0x22b2
        MOVI48           R0, 8388607   # 0x22b6
        C_AND            R7, R0   # 0x22bc
        ADDI             R0, R8, -1   # 0x22be
        MOVI             R11, 1   # 0x22c2
        SHL              R10, R11, R0, R0   # 0x22c6
        C_SHL            R11, R8   # 0x22ca
        MOVI48           R0, 8388608   # 0x22cc
        OR               R12, R7, R0, R0   # 0x22d2
        SHR              R0, R12, R8, R0   # 0x22d6
        ADDI             R8, R11, -1   # 0x22da
        C_AND            R8, R12   # 0x22de
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x22e0
        ST_PRED_LOCAL    1, 232   # 0x22e4
        MOVI48           R11, 2147483647   # 0x22e8
        SETP_EQ_NP       P0, R0, R8, R10   # 0x22ee
        ST_PRED_LOCAL    1, 236   # 0x22f2
        SHLI             R8, R6, 23   # 0x22f6
        C_OR             R7, R8   # 0x22fa
        ANDI             R8, R0, 1   # 0x22fc
        SETP_NE_NPI      P0, R0, R8, 0   # 0x2300
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x2304
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x2308
        PAND             P0, 2, 0   # 0x230c
        POR              P0, 1, 0   # 0x230e
        LD_PRED_LOCAL    2, 232   # 0x2310
        PAND             P0, 1, 0   # 0x2314
        C_ADD            R7, R3   # 0x2316
        LD_PRED_LOCAL    2, 228   # 0x2318
        POR              P0, 1, 0   # 0x231c
        ADDI_P           R0, 0, R0, 1   # 0x231e
        LD_PRED_LOCAL    1, 228   # 0x2322
        MOV_P            R0, 0, R14, R0, R0   # 0x2326
        MOVI48           R3, 4294967169   # 0x232a
        SETP_LT_NP       P0, R0, R3, R6   # 0x2330
        MOV_P            R0, 0, R7, R0, R0   # 0x2334
        MOVI             R3, 127   # 0x2338
        SETP_LT_NP       P0, R0, R3, R6   # 0x233c
        MOVI48           R3, 2139095040   # 0x2340
        MOV_P            R0, 0, R3, R0, R0   # 0x2346
        SETP_EQ_NP       P0, R0, R5, R3   # 0x234a
        MOV_P            R0, 0, R14, R0, R0   # 0x234e
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x2352
        LD_LOCAL         R6, 100   # 0x2356
        MOV_P            R0, 0, R3, R0, R0   # 0x235a
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x235e
        LD_LOCAL         R5, 96   # 0x2362
        MOVI48           R3, 2147483648   # 0x2366
        C_AND            R4, R3   # 0x236c
        OR               R10, R0, R4, R0   # 0x236e
        MOV_P            R10, 0, R11, R0, R0   # 0x2372
        LD_LOCAL         R0, 36   # 0x2376
        C_SHLI           R0, 2   # 0x237a
        ADDI             R4, R0, 2560   # 0x237c
        LD_GLOBAL_IDX    R12, R1, R2, 0, 36   # 0x2380
        LD_GLOBAL_IDX    R3, R1, R2, 0, 32   # 0x2384
        LD_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x2388
        LD_GLOBAL_IDX    R9, R1, R2, 0, 24   # 0x238c
        LD_GLOBAL_IDX    R8, R1, R2, 0, 20   # 0x2390
        LD_GLOBAL_IDX    R7, R1, R2, 0, 16   # 0x2394
        LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x2398
        LD_LOCAL         R4, 20   # 0x239c
        C_FMUL           R6, R10   # 0x23a0
        C_FMUL           R5, R10   # 0x23a2
        LD_LOCAL         R1, 12   # 0x23a4
        C_FMUL           R10, R1   # 0x23a8
L23aa:  LD_LOCAL         R1, 152   # 0x23aa
        C_FMUL           R3, R1   # 0x23ae
        LD_LOCAL         R1, 156   # 0x23b0
        FMUL             R1, R1, R0, R0   # 0x23b4
        ST_LOCAL         R1, 12   # 0x23b8
        LD_LOCAL         R1, 148   # 0x23bc
        C_FMUL           R12, R1   # 0x23c0
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x23c2
        MOVI             R14, 2   # 0x23c6
        ST_LOCAL         R5, 96   # 0x23ca
        ST_LOCAL         R6, 100   # 0x23ce
        ST_LOCAL         R10, 120   # 0x23d2
        BRA_PRED         0, L2dc6   # 0x23d6
        LD_LOCAL         R0, 16   # 0x23da
        FMUL             R0, R0, R10, R0   # 0x23de
        LD_LOCAL         R1, 40   # 0x23e2
        FFMA_ACC_F0      R0, R5, R1   # 0x23e6
        FFMA_F0          R1, R6, R4, R0   # 0x23e8
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x23ec
        FNEG_F0          R0, R6, R0, R0   # 0x23f0
        MOV_P            R0, 0, R6, R0, R0   # 0x23f4
        ST_LOCAL         R0, 60   # 0x23f8
        FNEG_F0          R0, R5, R0, R0   # 0x23fc
        MOV_P            R0, 0, R5, R0, R0   # 0x2400
        ST_LOCAL         R0, 56   # 0x2404
        FNEG_F0          R0, R10, R0, R0   # 0x2408
        MOV_P            R0, 0, R10, R0, R0   # 0x240c
        ST_LOCAL         R0, 36   # 0x2410
        LD_LOCAL         R0, 116   # 0x2414
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x2418
        ST_LOCAL         R3, 64   # 0x241c
        BRA_PRED         0, L2656   # 0x2420
        SETP_LT_F_NP     P0, R0, R9, R8   # 0x2424
        SEL              R3, 0, R8, R9, R0   # 0x2428
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x242c
        SEL              R0, 0, R7, R3, R0   # 0x2430
        SETP_LT_F_NP     P0, R0, R8, R7   # 0x2434
        MOV_P            R3, 0, R0, R0, R0   # 0x2438
        LD_LOCAL         R4, 160   # 0x243c
        SHLI             R0, R4, 13   # 0x2440
        C_XOR            R0, R4   # 0x2444
        SHRI             R4, R0, 17   # 0x2446
        C_XOR            R0, R4   # 0x244a
        SHLI             R4, R0, 5   # 0x244c
        C_XOR            R0, R4   # 0x2450
        ST_LOCAL         R0, 160   # 0x2452
        SHRI             R0, R0, 8   # 0x2456
        CVT_F32_U32      R4, R0, R0, R0   # 0x245a
        MOVI48           R0, 864026624   # 0x245e
        C_FMUL           R4, R0   # 0x2464
        SETP_LE_F_NP     P0, R0, R3, R4   # 0x2466
        BRA_PRED         0, L2646   # 0x246a
        FABS_F0          R0, R3, R0, R0   # 0x246e
        MOVI48           R5, 1266679808   # 0x2472
        C_FMUL           R0, R5   # 0x2478
        AND              R6, R3, R11, R0   # 0x247a
        MOVI48           R5, 8388608   # 0x247e
        ST_LOCAL         R7, 104   # 0x2484
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x2488
        SEL              R7, 0, R0, R6, R0   # 0x248c
        MOVI48           R0, 8388607   # 0x2490
        C_AND            R0, R7   # 0x2496
        MOVI48           R5, 1065353216   # 0x2498
        ST_LOCAL         R8, 108   # 0x249e
        OR               R8, R0, R5, R0   # 0x24a2
        ST_LOCAL         R9, 112   # 0x24a6
        RCP_F32          R9, R8, R0, R0   # 0x24aa
        FNEG_F0          R0, R8, R0, R0   # 0x24ae
        FFMA_F0          R10, R0, R9, R5   # 0x24b2
        FFMA_ACC_F0      R9, R9, R10   # 0x24b6
        FFMA_F0          R10, R0, R9, R5   # 0x24b8
        FFMA_ACC_F0      R9, R9, R10   # 0x24bc
        FFMA_F0          R10, R0, R9, R5   # 0x24be
        FFMA_ACC_F0      R9, R10, R9   # 0x24c2
        ADDI             R10, R9, -1   # 0x24c4
        FSUB             R11, R9, R10, R0   # 0x24c8
        MOVI48           R14, 1056964608   # 0x24cc
        C_FMUL           R11, R14   # 0x24d2
        ST_LOCAL         R12, 68   # 0x24d4
        FFMA_F0          R12, R0, R9, R5   # 0x24d8
        FFMA_F0          R8, R8, R11, R12   # 0x24dc
        ANDI             R11, R9, 1   # 0x24e0
        SETP_NE_NPI      P1, R0, R11, 0   # 0x24e4
        SEL              R11, 1, R10, R9, R0   # 0x24e8
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x24ec
        SEL              R11, 2, R11, R9, R0   # 0x24f0
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x24f4
        MOV_P            R11, 2, R10, R0, R0   # 0x24f8
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x24fc
        SEL              R8, 2, R11, R9, R0   # 0x2500
        ADDI             R10, R9, 1   # 0x2504
        FSUB             R9, R10, R9, R0   # 0x2508
        C_FMUL           R9, R14   # 0x250c
        SEL              R11, 1, R10, R8, R0   # 0x250e
        FFMA_F0          R9, R0, R9, R12   # 0x2512
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x2516
        SEL              R11, 1, R11, R8, R0   # 0x251a
        MOVI             R13, 0   # 0x251e
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x2522
        MOV_P            R11, 1, R10, R0, R0   # 0x2526
        MOVI             R9, 0   # 0x252a
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x252e
        MOV_P            R8, 1, R11, R0, R0   # 0x2532
        SHRI             R7, R7, 23   # 0x2536
        MOVI             R14, 0   # 0x253a
        MOVI             R11, 24   # 0x253e
        SEL              R9, 0, R11, R14, R0   # 0x2542
        SUB              R7, R9, R7, R0   # 0x2546
        SHRI             R9, R8, 23   # 0x254a
        C_ADD            R7, R9   # 0x254e
        MOVI48           R9, 4294967170   # 0x2550
        C_SUB            R9, R7   # 0x2556
        SETP_LT_NP       P0, R0, R11, R9   # 0x2558
        ST_PRED_LOCAL    1, 228   # 0x255c
        MOV_P            R9, 0, R11, R0, R0   # 0x2560
        FFMA_F0          R10, R0, R8, R5   # 0x2564
        MOVI48           R0, 8388607   # 0x2568
        C_AND            R8, R0   # 0x256e
        ADDI             R0, R9, -1   # 0x2570
        MOVI             R12, 1   # 0x2574
        SHL              R11, R12, R0, R0   # 0x2578
        C_SHL            R12, R9   # 0x257c
        MOVI48           R0, 8388608   # 0x257e
        OR               R13, R8, R0, R0   # 0x2584
        SHR              R0, R13, R9, R0   # 0x2588
        ADDI             R9, R12, -1   # 0x258c
        C_AND            R9, R13   # 0x2590
        MOVI             R13, 0   # 0x2592
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x2596
        ST_PRED_LOCAL    1, 232   # 0x259a
        LD_LOCAL         R12, 68   # 0x259e
        SETP_EQ_NP       P0, R0, R9, R11   # 0x25a2
        ST_PRED_LOCAL    1, 236   # 0x25a6
        MOVI48           R11, 2147483647   # 0x25aa
        SHLI             R9, R7, 23   # 0x25b0
        C_OR             R8, R9   # 0x25b4
        ANDI             R9, R0, 1   # 0x25b6
        SETP_NE_NPI      P0, R0, R9, 0   # 0x25ba
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x25be
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x25c2
        LD_LOCAL         R10, 120   # 0x25c6
        PAND             P0, 2, 0   # 0x25ca
        POR              P0, 1, 0   # 0x25cc
        LD_PRED_LOCAL    2, 232   # 0x25ce
        PAND             P0, 1, 0   # 0x25d2
        C_ADD            R8, R5   # 0x25d4
        LD_PRED_LOCAL    2, 228   # 0x25d6
        POR              P0, 1, 0   # 0x25da
        ADDI_P           R0, 0, R0, 1   # 0x25dc
        LD_PRED_LOCAL    1, 228   # 0x25e0
        MOV_P            R0, 0, R14, R0, R0   # 0x25e4
        MOVI48           R5, 4294967169   # 0x25e8
        SETP_LT_NP       P0, R0, R5, R7   # 0x25ee
        LD_LOCAL         R9, 112   # 0x25f2
        MOV_P            R0, 0, R8, R0, R0   # 0x25f6
        LD_LOCAL         R8, 108   # 0x25fa
        MOVI             R5, 127   # 0x25fe
        SETP_LT_NP       P0, R0, R5, R7   # 0x2602
        MOVI48           R5, 2139095040   # 0x2606
        MOV_P            R0, 0, R5, R0, R0   # 0x260c
        SETP_EQ_NP       P0, R0, R6, R5   # 0x2610
        MOV_P            R0, 0, R14, R0, R0   # 0x2614
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2618
        LD_LOCAL         R7, 104   # 0x261c
        MOV_P            R0, 0, R5, R0, R0   # 0x2620
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x2624
        MOVI48           R5, 2147483648   # 0x2628
        AND              R6, R3, R5, R0   # 0x262e
        LD_LOCAL         R5, 96   # 0x2632
        C_OR             R0, R6   # 0x2636
        LD_LOCAL         R6, 100   # 0x2638
        MOV_P            R0, 0, R11, R0, R0   # 0x263c
        C_FMUL           R7, R0   # 0x2640
        C_FMUL           R8, R0   # 0x2642
        C_FMUL           R9, R0   # 0x2644
L2646:  SETP_LE_F_NP     P0, R0, R3, R4   # 0x2646
        LD_LOCAL         R4, 20   # 0x264a
        LD_LOCAL         R3, 64   # 0x264e
        BRA_PRED         0, L2dc6   # 0x2652
L2656:  LD_LOCAL         R0, 148   # 0x2656
        C_FMUL           R0, R9   # 0x265a
        ST_LOCAL         R0, 148   # 0x265c
        LD_LOCAL         R0, 152   # 0x2660
        C_FMUL           R0, R8   # 0x2664
        ST_LOCAL         R0, 152   # 0x2666
        LD_LOCAL         R0, 156   # 0x266a
        C_FMUL           R0, R7   # 0x266e
        ST_LOCAL         R0, 156   # 0x2670
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x2674
        BRA_PRED         0, L2d6c   # 0x2678
        ST_LOCAL         R12, 68   # 0x267c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2680
        LD_LOCAL         R12, 16   # 0x2684
        LD_LOCAL         R14, 36   # 0x2688
        ST_LOCAL         R7, 104   # 0x268c
        BRA_PRED         0, L2dda   # 0x2690
        ST_LOCAL         R9, 112   # 0x2694
        ST_LOCAL         R8, 108   # 0x2698
        MOVI48           R4, 1266679808   # 0x269c
        MOVI48           R5, 1065353216   # 0x26a2
        MOVI48           R6, 864026624   # 0x26a8
        MOVI48           R7, 3212836864   # 0x26ae
        LD_LOCAL         R8, 160   # 0x26b4
        LD_LOCAL         R11, 60   # 0x26b8
L26bc:  SHLI             R0, R8, 13   # 0x26bc
        C_XOR            R0, R8   # 0x26c0
        SHRI             R1, R0, 17   # 0x26c2
        C_XOR            R0, R1   # 0x26c6
        SHLI             R1, R0, 5   # 0x26c8
        C_XOR            R1, R0   # 0x26cc
        SHLI             R0, R1, 13   # 0x26ce
        C_XOR            R0, R1   # 0x26d2
        SHRI             R2, R0, 17   # 0x26d4
        C_XOR            R0, R2   # 0x26d8
        SHLI             R2, R0, 5   # 0x26da
        XOR              R8, R2, R0, R0   # 0x26de
        C_SHRI           R1, 8   # 0x26e2
        SHRI             R0, R8, 8   # 0x26e4
        CVT_F32_U32      R0, R0, R0, R0   # 0x26e8
        CVT_F32_U32      R1, R1, R0, R0   # 0x26ec
        C_FMUL           R0, R6   # 0x26f0
        C_FMUL           R1, R6   # 0x26f2
        C_FADD           R0, R0   # 0x26f4
        C_FADD           R1, R1   # 0x26f6
        C_FADD           R0, R7   # 0x26f8
        C_FADD           R1, R7   # 0x26fa
        FMUL             R2, R0, R0, R0   # 0x26fc
        FFMA_ACC_F0      R2, R1, R1   # 0x2700
        SETP_LE_F_NP     P0, R0, R5, R2   # 0x2702
        BRA_PRED         0, L26bc   # 0x2706
        ST_LOCAL         R8, 160   # 0x270a
        FSUB             R8, R5, R2, R0   # 0x270e
        FMUL             R2, R8, R4, R0   # 0x2712
        MOVI48           R3, 8388608   # 0x2716
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x271c
        SEL              R2, 0, R2, R8, R0   # 0x2720
        MOVI48           R12, 1266679808   # 0x2724
        MOVI             R14, 0   # 0x272a
        MOVI             R13, 24   # 0x272e
        SEL              R3, 0, R13, R14, R0   # 0x2732
        SHRI             R4, R2, 23   # 0x2736
        SUB              R3, R4, R3, R0   # 0x273a
        MOVI48           R4, 8388607   # 0x273e
        C_AND            R2, R4   # 0x2744
        ADDI             R6, R3, -127   # 0x2746
        ANDI             R3, R6, 1   # 0x274a
        SHLI             R3, R3, 23   # 0x274e
        C_OR             R2, R3   # 0x2752
        C_ADD            R2, R5   # 0x2754
        RSQRT_F32        R3, R2, R0, R0   # 0x2756
        FMUL             R4, R2, R3, R0   # 0x275a
        MOVI48           R9, 1056964608   # 0x275e
        C_FMUL           R3, R9   # 0x2764
        FNEG_F0          R7, R4, R0, R0   # 0x2766
        FFMA_F0          R7, R7, R3, R9   # 0x276a
        FFMA_ACC_F0      R4, R4, R7   # 0x276e
        FNEG_F0          R9, R4, R0, R0   # 0x2770
        FFMA_ACC_F0      R2, R9, R4   # 0x2774
        FFMA_ACC_F0      R3, R3, R7   # 0x2776
        FFMA_F0          R2, R2, R3, R4   # 0x2778
        ST_LOCAL         R2, 24   # 0x277c
        FABS_F0          R2, R10, R0, R0   # 0x2780
        MOVI48           R3, 1036831949   # 0x2784
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x278a
        MOVI             R7, 0   # 0x278e
        SEL              R3, 0, R7, R5, R0   # 0x2792
        SEL              R4, 0, R5, R7, R0   # 0x2796
        LD_LOCAL         R5, 36   # 0x279a
        FMUL             R2, R4, R5, R0   # 0x279e
        LD_LOCAL         R10, 56   # 0x27a2
        FMUL             R9, R3, R10, R0   # 0x27a6
        FSUB             R2, R9, R2, R0   # 0x27aa
        ST_LOCAL         R2, 20   # 0x27ae
        C_FMUL           R3, R11   # 0x27b2
        FMUL             R9, R5, R7, R0   # 0x27b4
        FSUB             R3, R9, R3, R0   # 0x27b8
        C_FMUL           R4, R11   # 0x27bc
        FMUL             R9, R10, R7, R0   # 0x27be
        FSUB             R4, R4, R9, R0   # 0x27c2
        ST_LOCAL         R4, 16   # 0x27c6
        FMUL             R9, R4, R4, R0   # 0x27ca
        FFMA_ACC_F0      R9, R3, R3   # 0x27ce
        FFMA_ACC_F0      R9, R2, R2   # 0x27d0
        FMUL             R10, R9, R12, R0   # 0x27d2
        MOVI48           R2, 1065353216   # 0x27d6
        MOVI48           R4, 8388608   # 0x27dc
        SETP_LT_U_NP     P0, R0, R9, R4   # 0x27e2
        SEL              R10, 0, R10, R9, R0   # 0x27e6
        SEL              R11, 0, R13, R14, R0   # 0x27ea
        SHRI             R12, R10, 23   # 0x27ee
        SUB              R11, R12, R11, R0   # 0x27f2
        MOVI48           R4, 8388607   # 0x27f6
        AND              R12, R10, R4, R0   # 0x27fc
        ADDI             R10, R11, -127   # 0x2800
        ANDI             R11, R10, 1   # 0x2804
        SHLI             R11, R11, 23   # 0x2808
        C_OR             R11, R12   # 0x280c
        C_ADD            R11, R2   # 0x280e
        RSQRT_F32        R12, R11, R0, R0   # 0x2810
        FMUL             R13, R11, R12, R0   # 0x2814
        MOVI48           R2, 1056964608   # 0x2818
        C_FMUL           R12, R2   # 0x281e
        FNEG_F0          R4, R13, R0, R0   # 0x2820
        FFMA_F0          R4, R4, R12, R2   # 0x2824
        FFMA_ACC_F0      R13, R13, R4   # 0x2828
        FNEG_F0          R5, R13, R0, R0   # 0x282a
        FFMA_F0          R5, R5, R13, R11   # 0x282e
        FFMA_F0          R4, R12, R4, R12   # 0x2832
        FFMA_F0          R4, R5, R4, R13   # 0x2836
        ANDI             R5, R6, 1022   # 0x283a
        SHLI             R5, R5, 22   # 0x283e
        LD_LOCAL         R2, 24   # 0x2842
        ADD              R6, R2, R5, R0   # 0x2846
        MOVI48           R7, 2139095040   # 0x284a
        SETP_EQ_NP       P0, R0, R8, R7   # 0x2850
        MOV_P            R6, 0, R8, R0, R0   # 0x2854
        MOVI48           R2, 2147483647   # 0x2858
        AND              R11, R8, R2, R0   # 0x285e
        ST_LOCAL         R11, 40   # 0x2862
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2866
        MOV_P            R6, 0, R8, R0, R0   # 0x286a
        SETP_LT_NPI      P0, R0, R8, 0   # 0x286e
        SEL              R5, 0, R2, R6, R0   # 0x2872
        SETP_NE_NPI      P0, R0, R11, 0   # 0x2876
        MOV_P            R6, 0, R5, R0, R0   # 0x287a
        ANDI             R5, R10, 1022   # 0x287e
        SHLI             R5, R5, 22   # 0x2882
        ADD              R8, R4, R5, R0   # 0x2886
        SETP_EQ_NP       P0, R0, R9, R7   # 0x288a
        MOV_P            R8, 0, R9, R0, R0   # 0x288e
        AND              R4, R9, R2, R0   # 0x2892
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x2896
        MOV_P            R8, 0, R9, R0, R0   # 0x289a
        SETP_LT_NPI      P0, R0, R9, 0   # 0x289e
        SEL              R5, 0, R2, R8, R0   # 0x28a2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x28a6
        MOV_P            R8, 0, R5, R0, R0   # 0x28aa
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x28ae
        MOV_P            R8, 0, R2, R0, R0   # 0x28b2
        AND              R9, R8, R2, R0   # 0x28b6
        MOVI48           R2, 1266679808   # 0x28ba
        FMUL             R4, R9, R2, R0   # 0x28c0
        MOVI48           R2, 8388608   # 0x28c4
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x28ca
        SEL              R11, 0, R4, R9, R0   # 0x28ce
        MOVI48           R2, 8388607   # 0x28d2
        AND              R4, R11, R2, R0   # 0x28d8
        MOVI48           R2, 1065353216   # 0x28dc
        C_OR             R4, R2   # 0x28e2
        RCP_F32          R5, R4, R0, R0   # 0x28e4
        FNEG_F0          R10, R4, R0, R0   # 0x28e8
        FFMA_F0          R12, R10, R5, R2   # 0x28ec
        FFMA_ACC_F0      R5, R5, R12   # 0x28f0
        FFMA_F0          R12, R10, R5, R2   # 0x28f2
        FFMA_ACC_F0      R5, R5, R12   # 0x28f6
        FFMA_F0          R12, R10, R5, R2   # 0x28f8
        FFMA_ACC_F0      R5, R12, R5   # 0x28fc
        ADDI             R12, R5, -1   # 0x28fe
        FSUB             R13, R5, R12, R0   # 0x2902
        MOVI48           R7, 1056964608   # 0x2906
        C_FMUL           R13, R7   # 0x290c
        FFMA_ACC_F0      R2, R10, R5   # 0x290e
        FFMA_F0          R4, R4, R13, R2   # 0x2910
        ANDI             R13, R5, 1   # 0x2914
        SETP_NE_NPI      P1, R0, R13, 0   # 0x2918
        SEL              R13, 1, R12, R5, R0   # 0x291c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x2920
        SEL              R7, 2, R13, R5, R0   # 0x2924
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x2928
        MOV_P            R7, 2, R12, R0, R0   # 0x292c
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2930
        SEL              R4, 2, R7, R5, R0   # 0x2934
        ADDI             R7, R5, 1   # 0x2938
        FSUB             R5, R7, R5, R0   # 0x293c
        SEL              R12, 1, R7, R4, R0   # 0x2940
        MOVI48           R13, 1056964608   # 0x2944
        C_FMUL           R5, R13   # 0x294a
        FFMA_F0          R5, R10, R5, R2   # 0x294c
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2950
        MOVI             R13, 0   # 0x2954
        SEL              R12, 1, R12, R4, R0   # 0x2958
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x295c
        MOV_P            R12, 1, R7, R0, R0   # 0x2960
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x2964
        MOV_P            R4, 1, R12, R0, R0   # 0x2968
        SHRI             R2, R11, 23   # 0x296c
        MOVI             R7, 24   # 0x2970
        SEL              R5, 0, R7, R14, R0   # 0x2974
        SUB              R2, R5, R2, R0   # 0x2978
        SHRI             R5, R4, 23   # 0x297c
        ADD              R11, R5, R2, R0   # 0x2980
        MOVI48           R2, 4294967170   # 0x2984
        C_SUB            R2, R11   # 0x298a
        SETP_LT_NP       P0, R0, R7, R2   # 0x298c
        ST_PRED_LOCAL    1, 228   # 0x2990
        MOV_P            R2, 0, R7, R0, R0   # 0x2994
        MOVI             R12, 1   # 0x2998
        SHL              R5, R12, R2, R0   # 0x299c
        ADDI             R5, R5, -1   # 0x29a0
        MOVI48           R13, 1065353216   # 0x29a4
        FFMA_F0          R7, R10, R4, R13   # 0x29aa
        MOVI48           R10, 8388607   # 0x29ae
        C_AND            R4, R10   # 0x29b4
        MOVI48           R10, 8388608   # 0x29b6
        C_OR             R10, R4   # 0x29bc
        C_AND            R5, R10   # 0x29be
        C_SHR            R10, R2   # 0x29c0
        ADDI             R2, R2, -1   # 0x29c2
        SHL              R2, R12, R2, R0   # 0x29c6
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x29ca
        ST_PRED_LOCAL    1, 232   # 0x29ce
        SETP_EQ_NP       P2, R0, R5, R2   # 0x29d2
        SHLI             R2, R11, 23   # 0x29d6
        C_OR             R2, R4   # 0x29da
        ANDI             R4, R10, 1   # 0x29dc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x29e0
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x29e4
        PAND             P0, 1, 0   # 0x29e8
        MOVI             R4, 0   # 0x29ea
        SETP_LT_F_NP     P1, R0, R4, R7   # 0x29ee
        POR              P0, 1, 0   # 0x29f2
        PAND             P0, 2, 0   # 0x29f4
        LD_PRED_LOCAL    2, 228   # 0x29f6
        POR              P0, 1, 0   # 0x29fa
        ADDI_P           R10, 0, R10, 1   # 0x29fc
        LD_PRED_LOCAL    1, 228   # 0x2a00
        MOV_P            R10, 0, R14, R0, R0   # 0x2a04
        C_ADD            R2, R13   # 0x2a08
        MOVI48           R4, 4294967169   # 0x2a0a
        SETP_LT_NP       P0, R0, R4, R11   # 0x2a10
        MOV_P            R10, 0, R2, R0, R0   # 0x2a14
        MOVI             R2, 127   # 0x2a18
        SETP_LT_NP       P0, R0, R2, R11   # 0x2a1c
        MOVI48           R11, 2147483647   # 0x2a20
        MOVI48           R4, 2139095040   # 0x2a26
        MOV_P            R10, 0, R4, R0, R0   # 0x2a2c
        SETP_EQ_NP       P0, R0, R9, R4   # 0x2a30
        MOV_P            R10, 0, R14, R0, R0   # 0x2a34
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2a38
        MOV_P            R10, 0, R4, R0, R0   # 0x2a3c
        MOVI48           R2, 2147483648   # 0x2a40
        C_AND            R2, R8   # 0x2a46
        C_OR             R2, R10   # 0x2a48
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x2a4a
        MOV_P            R2, 0, R11, R0, R0   # 0x2a4e
        LD_LOCAL         R12, 20   # 0x2a52
        C_FMUL           R12, R2   # 0x2a56
        C_FMUL           R3, R2   # 0x2a58
        LD_LOCAL         R4, 16   # 0x2a5a
        C_FMUL           R2, R4   # 0x2a5e
        LD_LOCAL         R10, 56   # 0x2a60
        FMUL             R4, R10, R2, R0   # 0x2a64
        LD_LOCAL         R7, 36   # 0x2a68
        FMUL             R5, R7, R3, R0   # 0x2a6c
        FSUB             R4, R5, R4, R0   # 0x2a70
        FMUL             R5, R7, R12, R0   # 0x2a74
        C_MOV            R9, R7   # 0x2a78
        LD_LOCAL         R8, 60   # 0x2a7a
        FMUL             R7, R8, R2, R0   # 0x2a7e
        FSUB             R5, R7, R5, R0   # 0x2a82
        FMUL             R7, R8, R3, R0   # 0x2a86
        C_MOV            R13, R8   # 0x2a8a
        FMUL             R8, R10, R12, R0   # 0x2a8c
        FSUB             R7, R8, R7, R0   # 0x2a90
        C_FMUL           R12, R1   # 0x2a94
        C_FMUL           R3, R1   # 0x2a96
        C_FMUL           R2, R1   # 0x2a98
        FFMA_F0          R1, R7, R0, R2   # 0x2a9a
        FFMA_F0          R2, R5, R0, R3   # 0x2a9e
        FFMA_F0          R0, R4, R0, R12   # 0x2aa2
        MOVI48           R3, 953267991   # 0x2aa6
        LD_LOCAL         R4, 52   # 0x2aac
        FFMA_ACC_F0      R4, R13, R3   # 0x2ab0
        ST_LOCAL         R4, 24   # 0x2ab2
        LD_LOCAL         R4, 48   # 0x2ab6
        FFMA_ACC_F0      R4, R10, R3   # 0x2aba
        ST_LOCAL         R4, 28   # 0x2abc
        LD_LOCAL         R4, 44   # 0x2ac0
        FFMA_F0          R3, R9, R3, R4   # 0x2ac4
        ST_LOCAL         R3, 32   # 0x2ac8
        LD_LOCAL         R3, 40   # 0x2acc
        MOVI48           R4, 2139095040   # 0x2ad0
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2ad6
        MOV_P            R6, 0, R11, R0, R0   # 0x2ada
        FFMA_F0          R3, R13, R6, R0   # 0x2ade
        ST_LOCAL         R3, 20   # 0x2ae2
        FFMA_F0          R12, R10, R6, R2   # 0x2ae6
        FFMA_F0          R0, R9, R6, R1   # 0x2aea
        ST_LOCAL         R0, 16   # 0x2aee
        FMUL             R0, R0, R0, R0   # 0x2af2
        FFMA_ACC_F0      R0, R12, R12   # 0x2af6
        FFMA_ACC_F0      R0, R3, R3   # 0x2af8
        MOVI48           R10, 1266679808   # 0x2afa
        FMUL             R2, R0, R10, R0   # 0x2b00
        MOVI48           R8, 8388608   # 0x2b04
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x2b0a
        SEL              R2, 0, R2, R0, R0   # 0x2b0e
        MOVI             R1, 24   # 0x2b12
        SEL              R3, 0, R1, R14, R0   # 0x2b16
        SHRI             R4, R2, 23   # 0x2b1a
        SUB              R3, R4, R3, R0   # 0x2b1e
        MOVI48           R9, 8388607   # 0x2b22
        C_AND            R2, R9   # 0x2b28
        ADDI             R3, R3, -127   # 0x2b2a
        ANDI             R4, R3, 1   # 0x2b2e
        SHLI             R4, R4, 23   # 0x2b32
        C_OR             R2, R4   # 0x2b36
        MOVI48           R1, 1065353216   # 0x2b38
        C_ADD            R2, R1   # 0x2b3e
        RSQRT_F32        R4, R2, R0, R0   # 0x2b40
        FMUL             R5, R2, R4, R0   # 0x2b44
        MOVI48           R1, 1056964608   # 0x2b48
        C_FMUL           R4, R1   # 0x2b4e
        FNEG_F0          R6, R5, R0, R0   # 0x2b50
        FFMA_F0          R6, R6, R4, R1   # 0x2b54
        MOVI48           R13, 1056964608   # 0x2b58
        FFMA_ACC_F0      R5, R5, R6   # 0x2b5e
        FNEG_F0          R7, R5, R0, R0   # 0x2b60
        FFMA_ACC_F0      R2, R7, R5   # 0x2b64
        FFMA_ACC_F0      R4, R4, R6   # 0x2b66
        FFMA_F0          R2, R2, R4, R5   # 0x2b68
        ANDI             R3, R3, 1022   # 0x2b6c
        SHLI             R3, R3, 22   # 0x2b70
        C_ADD            R2, R3   # 0x2b74
        MOVI48           R1, 2139095040   # 0x2b76
        SETP_EQ_NP       P0, R0, R0, R1   # 0x2b7c
        MOV_P            R2, 0, R0, R0, R0   # 0x2b80
        AND              R3, R0, R11, R0   # 0x2b84
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2b88
        MOV_P            R2, 0, R0, R0, R0   # 0x2b8c
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b90
        SEL              R0, 0, R11, R2, R0   # 0x2b94
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2b98
        MOV_P            R2, 0, R0, R0, R0   # 0x2b9c
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2ba0
        MOV_P            R2, 0, R11, R0, R0   # 0x2ba4
        AND              R3, R2, R11, R0   # 0x2ba8
        FMUL             R0, R3, R10, R0   # 0x2bac
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x2bb0
        SEL              R4, 0, R0, R3, R0   # 0x2bb4
        AND              R0, R4, R9, R0   # 0x2bb8
        MOVI48           R1, 1065353216   # 0x2bbc
        OR               R5, R0, R1, R0   # 0x2bc2
        RCP_F32          R6, R5, R0, R0   # 0x2bc6
        FNEG_F0          R0, R5, R0, R0   # 0x2bca
        FFMA_F0          R7, R0, R6, R1   # 0x2bce
        FFMA_ACC_F0      R6, R6, R7   # 0x2bd2
        FFMA_F0          R7, R0, R6, R1   # 0x2bd4
        FFMA_ACC_F0      R6, R6, R7   # 0x2bd8
        FFMA_F0          R7, R0, R6, R1   # 0x2bda
        FFMA_ACC_F0      R6, R7, R6   # 0x2bde
        ADDI             R7, R6, -1   # 0x2be0
        FSUB             R8, R6, R7, R0   # 0x2be4
        C_FMUL           R8, R13   # 0x2be8
        FFMA_F0          R9, R0, R6, R1   # 0x2bea
        FFMA_F0          R5, R5, R8, R9   # 0x2bee
        ANDI             R8, R6, 1   # 0x2bf2
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2bf6
        SEL              R8, 1, R7, R6, R0   # 0x2bfa
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x2bfe
        SEL              R8, 2, R8, R6, R0   # 0x2c02
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x2c06
        MOV_P            R8, 2, R7, R0, R0   # 0x2c0a
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2c0e
        SEL              R5, 2, R8, R6, R0   # 0x2c12
        ADDI             R7, R6, 1   # 0x2c16
        FSUB             R6, R7, R6, R0   # 0x2c1a
        C_FMUL           R6, R13   # 0x2c1e
        SEL              R8, 1, R7, R5, R0   # 0x2c20
        FFMA_F0          R6, R0, R6, R9   # 0x2c24
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2c28
        SEL              R8, 1, R8, R5, R0   # 0x2c2c
        MOVI             R10, 0   # 0x2c30
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x2c34
        MOV_P            R8, 1, R7, R0, R0   # 0x2c38
        SETP_LT_F_NP     P1, R0, R10, R9   # 0x2c3c
        MOVI             R1, 0   # 0x2c40
        MOV_P            R5, 1, R8, R0, R0   # 0x2c44
        SHRI             R4, R4, 23   # 0x2c48
        MOVI             R7, 24   # 0x2c4c
        SEL              R6, 0, R7, R14, R0   # 0x2c50
        SUB              R4, R6, R4, R0   # 0x2c54
        SHRI             R6, R5, 23   # 0x2c58
        C_ADD            R4, R6   # 0x2c5c
        MOVI48           R6, 4294967170   # 0x2c5e
        C_SUB            R6, R4   # 0x2c64
        SETP_LT_NP       P0, R0, R7, R6   # 0x2c66
        ST_PRED_LOCAL    1, 228   # 0x2c6a
        MOVI             R7, 24   # 0x2c6e
        MOV_P            R6, 0, R7, R0, R0   # 0x2c72
        MOVI48           R7, 1065353216   # 0x2c76
        FFMA_ACC_F0      R7, R0, R5   # 0x2c7c
        MOVI48           R13, 1065353216   # 0x2c7e
        MOVI48           R0, 8388607   # 0x2c84
        C_AND            R5, R0   # 0x2c8a
        ADDI             R0, R6, -1   # 0x2c8c
        MOVI             R9, 1   # 0x2c90
        SHL              R8, R9, R0, R0   # 0x2c94
        C_SHL            R9, R6   # 0x2c98
        MOVI48           R0, 8388608   # 0x2c9a
        OR               R10, R5, R0, R0   # 0x2ca0
        SHR              R0, R10, R6, R0   # 0x2ca4
        ADDI             R6, R9, -1   # 0x2ca8
        C_AND            R6, R10   # 0x2cac
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x2cae
        ST_PRED_LOCAL    1, 232   # 0x2cb2
        SETP_EQ_NP       P0, R0, R6, R8   # 0x2cb6
        ST_PRED_LOCAL    1, 236   # 0x2cba
        SHLI             R6, R4, 23   # 0x2cbe
        C_OR             R5, R6   # 0x2cc2
        ANDI             R6, R0, 1   # 0x2cc4
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2cc8
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x2ccc
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2cd0
        PAND             P0, 2, 0   # 0x2cd4
        POR              P0, 1, 0   # 0x2cd6
        LD_PRED_LOCAL    2, 232   # 0x2cd8
        PAND             P0, 1, 0   # 0x2cdc
        C_ADD            R5, R13   # 0x2cde
        LD_PRED_LOCAL    2, 228   # 0x2ce0
        POR              P0, 1, 0   # 0x2ce4
        ADDI_P           R0, 0, R0, 1   # 0x2ce6
        LD_PRED_LOCAL    1, 228   # 0x2cea
        MOV_P            R0, 0, R14, R0, R0   # 0x2cee
        MOVI48           R1, 4294967169   # 0x2cf2
        SETP_LT_NP       P0, R0, R1, R4   # 0x2cf8
        MOV_P            R0, 0, R5, R0, R0   # 0x2cfc
        MOVI             R1, 127   # 0x2d00
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d04
        MOVI48           R1, 2139095040   # 0x2d08
        MOV_P            R0, 0, R1, R0, R0   # 0x2d0e
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2d12
        MOV_P            R0, 0, R14, R0, R0   # 0x2d16
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2d1a
        LD_LOCAL         R4, 20   # 0x2d1e
        MOV_P            R0, 0, R1, R0, R0   # 0x2d22
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2d26
        MOVI48           R1, 2147483648   # 0x2d2a
        C_AND            R2, R1   # 0x2d30
        C_OR             R0, R2   # 0x2d32
        MOV_P            R0, 0, R11, R0, R0   # 0x2d34
        C_FMUL           R4, R0   # 0x2d38
        C_FMUL           R12, R0   # 0x2d3a
        ST_LOCAL         R12, 40   # 0x2d3c
        LD_LOCAL         R1, 16   # 0x2d40
        C_FMUL           R0, R1   # 0x2d44
        ST_LOCAL         R0, 16   # 0x2d46
        LD_LOCAL         R0, 124   # 0x2d4a
        LD_LOCAL         R1, 128   # 0x2d4e
        LD_LOCAL         R2, 132   # 0x2d52
        LD_LOCAL         R7, 104   # 0x2d56
        LD_LOCAL         R8, 108   # 0x2d5a
        LD_LOCAL         R9, 112   # 0x2d5e
        LD_LOCAL         R12, 68   # 0x2d62
        LD_LOCAL         R3, 64   # 0x2d66
        C_BRA            L2dd2   # 0x2d6a
L2d6c:  MOVI48           R0, 953267991   # 0x2d6c
        LD_LOCAL         R2, 52   # 0x2d72
        LD_LOCAL         R11, 60   # 0x2d76
        FFMA_ACC_F0      R2, R11, R0   # 0x2d7a
        ST_LOCAL         R2, 24   # 0x2d7c
        LD_LOCAL         R2, 48   # 0x2d80
        LD_LOCAL         R11, 56   # 0x2d84
        FFMA_ACC_F0      R2, R11, R0   # 0x2d88
        MOVI48           R11, 2147483647   # 0x2d8a
        ST_LOCAL         R2, 28   # 0x2d90
        LD_LOCAL         R2, 44   # 0x2d94
        LD_LOCAL         R14, 36   # 0x2d98
        FFMA_F0          R0, R14, R0, R2   # 0x2d9c
        ST_LOCAL         R0, 32   # 0x2da0
        MOVI48           R0, 3221225472   # 0x2da4
        C_FMUL           R1, R0   # 0x2daa
        FFMA_ACC_F0      R4, R6, R1   # 0x2dac
        LD_LOCAL         R0, 40   # 0x2dae
        FFMA_ACC_F0      R0, R5, R1   # 0x2db2
        ST_LOCAL         R0, 40   # 0x2db4
        LD_LOCAL         R0, 16   # 0x2db8
        FFMA_ACC_F0      R0, R10, R1   # 0x2dbc
        ST_LOCAL         R0, 16   # 0x2dbe
        MOVI             R14, 0   # 0x2dc2
L2dc6:  LD_LOCAL         R0, 124   # 0x2dc6
        LD_LOCAL         R1, 128   # 0x2dca
        LD_LOCAL         R2, 132   # 0x2dce
L2dd2:  LD_LOCAL         R5, 12   # 0x2dd2
        BRA              L37bc   # 0x2dd6
L2dda:  C_MOV            R7, R8   # 0x2dda
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2ddc
        MOVI48           R0, 1055100474   # 0x2de0
        MOVI48           R2, 1074790400   # 0x2de6
        SEL              R0, 0, R0, R2, R0   # 0x2dec
        FMUL             R2, R12, R14, R0   # 0x2df0
        LD_LOCAL         R13, 40   # 0x2df4
        LD_LOCAL         R11, 56   # 0x2df8
        FFMA_ACC_F0      R2, R13, R11   # 0x2dfc
        LD_LOCAL         R14, 60   # 0x2dfe
        FFMA_ACC_F0      R2, R4, R14   # 0x2e02
        MOVI48           R3, 3221225472   # 0x2e04
        FMUL             R3, R1, R3, R0   # 0x2e0a
        FFMA_F0          R8, R6, R3, R4   # 0x2e0e
        ST_LOCAL         R8, 72   # 0x2e12
        FFMA_F0          R8, R5, R3, R13   # 0x2e16
        ST_LOCAL         R8, 76   # 0x2e1a
        FFMA_F0          R3, R10, R3, R12   # 0x2e1e
        ST_LOCAL         R3, 80   # 0x2e22
        FMUL             R3, R2, R2, R0   # 0x2e26
        MOVI48           R8, 1065353216   # 0x2e2a
        FSUB             R3, R8, R3, R0   # 0x2e30
        C_FMUL           R3, R0   # 0x2e34
        FSUB             R8, R8, R3, R0   # 0x2e36
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x2e3a
        BRA_PRED         0, L3496   # 0x2e3e
        ST_LOCAL         R9, 112   # 0x2e42
        ST_LOCAL         R7, 108   # 0x2e46
        LD_LOCAL         R0, 104   # 0x2e4a
        MOVI48           R0, 1266679808   # 0x2e4e
        FMUL             R0, R8, R0, R0   # 0x2e54
        MOVI48           R3, 8388608   # 0x2e58
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2e5e
        SEL              R0, 0, R0, R8, R0   # 0x2e62
        MOVI             R3, 0   # 0x2e66
        MOVI             R7, 24   # 0x2e6a
        SEL              R3, 0, R7, R3, R0   # 0x2e6e
        C_MOV            R9, R8   # 0x2e72
        C_MOV            R8, R4   # 0x2e74
        SHRI             R4, R0, 23   # 0x2e76
        SUB              R3, R4, R3, R0   # 0x2e7a
        MOVI48           R4, 8388607   # 0x2e7e
        C_AND            R0, R4   # 0x2e84
        ADDI             R3, R3, -127   # 0x2e86
        ANDI             R4, R3, 1   # 0x2e8a
        SHLI             R4, R4, 23   # 0x2e8e
        C_OR             R0, R4   # 0x2e92
        MOVI48           R4, 1065353216   # 0x2e94
        C_ADD            R0, R4   # 0x2e9a
        RSQRT_F32        R4, R0, R0, R0   # 0x2e9c
        C_MOV            R11, R5   # 0x2ea0
        FMUL             R5, R0, R4, R0   # 0x2ea2
        MOVI48           R7, 1056964608   # 0x2ea6
        C_FMUL           R4, R7   # 0x2eac
        C_MOV            R10, R6   # 0x2eae
        FNEG_F0          R6, R5, R0, R0   # 0x2eb0
        FFMA_F0          R6, R6, R4, R7   # 0x2eb4
        FFMA_ACC_F0      R5, R5, R6   # 0x2eb8
        FNEG_F0          R7, R5, R0, R0   # 0x2eba
        FFMA_ACC_F0      R0, R7, R5   # 0x2ebe
        FFMA_ACC_F0      R4, R4, R6   # 0x2ec0
        FFMA_F0          R0, R0, R4, R5   # 0x2ec2
        ANDI             R3, R3, 1022   # 0x2ec6
        SHLI             R3, R3, 22   # 0x2eca
        C_ADD            R0, R3   # 0x2ece
        MOVI48           R14, 2139095040   # 0x2ed0
        SETP_EQ_NP       P0, R0, R9, R14   # 0x2ed6
        MOV_P            R0, 0, R9, R0, R0   # 0x2eda
        MOVI48           R12, 2147483647   # 0x2ede
        AND              R3, R9, R12, R0   # 0x2ee4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2ee8
        MOV_P            R0, 0, R9, R0, R0   # 0x2eec
        ST_LOCAL         R9, 88   # 0x2ef0
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2ef4
        SEL              R4, 0, R12, R0, R0   # 0x2ef8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2efc
        MOV_P            R0, 0, R4, R0, R0   # 0x2f00
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2f04
        MOVI48           R1, 1059760811   # 0x2f08
        MOVI48           R4, 1069547520   # 0x2f0e
        SEL              R1, 0, R1, R4, R0   # 0x2f14
        POR              P1, 0, 0   # 0x2f18
        ST_PRED_LOCAL    2, 224   # 0x2f1a
        SETP_LT_U_NP     P0, R0, R14, R3   # 0x2f1e
        MOV_P            R0, 0, R12, R0, R0   # 0x2f22
        LD_LOCAL         R5, 16   # 0x2f26
        C_FMUL           R5, R1   # 0x2f2a
        C_FMUL           R13, R1   # 0x2f2c
        C_FMUL           R8, R1   # 0x2f2e
        C_FMUL           R1, R2   # 0x2f30
        C_FADD           R1, R0   # 0x2f32
        FNEG_F0          R3, R1, R0, R0   # 0x2f34
        MOV_P            R3, 1, R1, R0, R0   # 0x2f38
        FMUL             R0, R10, R3, R0   # 0x2f3c
        FSUB             R1, R8, R0, R0   # 0x2f40
        ST_LOCAL         R1, 20   # 0x2f44
        FMUL             R0, R11, R3, R0   # 0x2f48
        FSUB             R0, R13, R0, R0   # 0x2f4c
        MOVI48           R4, 8388607   # 0x2f50
        LD_LOCAL         R10, 120   # 0x2f56
        C_FMUL           R3, R10   # 0x2f5a
        ST_LOCAL         R2, 16   # 0x2f5c
        FSUB             R2, R5, R3, R0   # 0x2f60
        FMUL             R3, R2, R2, R0   # 0x2f64
        FFMA_ACC_F0      R3, R0, R0   # 0x2f68
        FFMA_F0          R6, R1, R1, R3   # 0x2f6a
        MOVI48           R11, 1266679808   # 0x2f6e
        FMUL             R3, R6, R11, R0   # 0x2f74
        MOVI48           R1, 8388608   # 0x2f78
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x2f7e
        SEL              R3, 0, R3, R6, R0   # 0x2f82
        MOVI             R5, 0   # 0x2f86
        MOVI             R7, 24   # 0x2f8a
        SEL              R5, 0, R7, R5, R0   # 0x2f8e
        SHRI             R7, R3, 23   # 0x2f92
        SUB              R5, R7, R5, R0   # 0x2f96
        C_AND            R3, R4   # 0x2f9a
        MOVI48           R13, 8388607   # 0x2f9c
        ADDI             R5, R5, -127   # 0x2fa2
        ANDI             R7, R5, 1   # 0x2fa6
        SHLI             R7, R7, 23   # 0x2faa
        C_OR             R3, R7   # 0x2fae
        MOVI48           R4, 1065353216   # 0x2fb0
        C_ADD            R3, R4   # 0x2fb6
        RSQRT_F32        R7, R3, R0, R0   # 0x2fb8
        FMUL             R8, R3, R7, R0   # 0x2fbc
        MOVI48           R4, 1056964608   # 0x2fc0
        C_FMUL           R7, R4   # 0x2fc6
        FNEG_F0          R9, R8, R0, R0   # 0x2fc8
        FFMA_F0          R9, R9, R7, R4   # 0x2fcc
        FFMA_ACC_F0      R8, R8, R9   # 0x2fd0
        FNEG_F0          R10, R8, R0, R0   # 0x2fd2
        FFMA_ACC_F0      R3, R10, R8   # 0x2fd6
        FFMA_ACC_F0      R7, R7, R9   # 0x2fd8
        FFMA_F0          R3, R3, R7, R8   # 0x2fda
        ANDI             R5, R5, 1022   # 0x2fde
        SHLI             R5, R5, 22   # 0x2fe2
        C_ADD            R3, R5   # 0x2fe6
        SETP_EQ_NP       P0, R0, R6, R14   # 0x2fe8
        MOV_P            R3, 0, R6, R0, R0   # 0x2fec
        AND              R5, R6, R12, R0   # 0x2ff0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x2ff4
        MOV_P            R3, 0, R6, R0, R0   # 0x2ff8
        SETP_LT_NPI      P0, R0, R6, 0   # 0x2ffc
        SEL              R6, 0, R12, R3, R0   # 0x3000
        SETP_NE_NPI      P0, R0, R5, 0   # 0x3004
        MOV_P            R3, 0, R6, R0, R0   # 0x3008
        SETP_LT_U_NP     P0, R0, R14, R5   # 0x300c
        MOV_P            R3, 0, R12, R0, R0   # 0x3010
        AND              R6, R3, R12, R0   # 0x3014
        FMUL             R5, R6, R11, R0   # 0x3018
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x301c
        SEL              R8, 1, R5, R6, R0   # 0x3020
        AND              R5, R8, R13, R0   # 0x3024
        MOVI48           R1, 1065353216   # 0x3028
        C_OR             R5, R1   # 0x302e
        RCP_F32          R9, R5, R0, R0   # 0x3030
        FNEG_F0          R7, R5, R0, R0   # 0x3034
        FFMA_F0          R10, R7, R9, R1   # 0x3038
        FFMA_ACC_F0      R9, R9, R10   # 0x303c
        FFMA_F0          R10, R7, R9, R1   # 0x303e
        FFMA_ACC_F0      R9, R9, R10   # 0x3042
        FFMA_F0          R10, R7, R9, R1   # 0x3044
        FFMA_F0          R10, R10, R9, R9   # 0x3048
        ADDI             R9, R10, -1   # 0x304c
        FSUB             R11, R10, R9, R0   # 0x3050
        C_FMUL           R11, R4   # 0x3054
        MOVI48           R14, 1056964608   # 0x3056
        MOVI             R4, 24   # 0x305c
        FFMA_F0          R12, R7, R10, R1   # 0x3060
        FFMA_F0          R5, R5, R11, R12   # 0x3064
        ANDI             R11, R10, 1   # 0x3068
        SETP_NE_NPI      P2, R0, R11, 0   # 0x306c
        SEL              R11, 2, R9, R10, R0   # 0x3070
        MOVI             R1, 0   # 0x3074
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3078
        SEL              R11, 0, R11, R10, R0   # 0x307c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x3080
        MOV_P            R11, 0, R9, R0, R0   # 0x3084
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3088
        SEL              R9, 0, R11, R10, R0   # 0x308c
        ADDI             R5, R10, 1   # 0x3090
        FSUB             R10, R5, R10, R0   # 0x3094
        SEL              R11, 2, R5, R9, R0   # 0x3098
        C_FMUL           R10, R14   # 0x309c
        FFMA_F0          R10, R7, R10, R12   # 0x309e
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x30a2
        SEL              R11, 0, R11, R9, R0   # 0x30a6
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x30aa
        MOV_P            R11, 0, R5, R0, R0   # 0x30ae
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x30b2
        MOV_P            R9, 0, R11, R0, R0   # 0x30b6
        SHRI             R5, R8, 23   # 0x30ba
        SEL              R8, 1, R4, R1, R0   # 0x30be
        SUB              R5, R8, R5, R0   # 0x30c2
        SHRI             R8, R9, 23   # 0x30c6
        ADD              R10, R8, R5, R0   # 0x30ca
        MOVI48           R5, 4294967170   # 0x30ce
        C_SUB            R5, R10   # 0x30d4
        SETP_LT_NP       P0, R0, R4, R5   # 0x30d6
        ST_PRED_LOCAL    1, 232   # 0x30da
        MOV_P            R5, 0, R4, R0, R0   # 0x30de
        ADDI             R8, R5, -1   # 0x30e2
        MOVI             R4, 1   # 0x30e6
        SHL              R11, R4, R8, R0   # 0x30ea
        SHL              R12, R4, R5, R0   # 0x30ee
        MOVI48           R4, 8388607   # 0x30f2
        AND              R13, R9, R4, R0   # 0x30f8
        MOVI48           R4, 8388608   # 0x30fc
        OR               R14, R13, R4, R0   # 0x3102
        SHR              R8, R14, R5, R0   # 0x3106
        ADDI             R5, R12, -1   # 0x310a
        C_AND            R5, R14   # 0x310e
        SETP_LT_U_NP     P0, R0, R11, R5   # 0x3110
        ST_PRED_LOCAL    1, 236   # 0x3114
        SETP_EQ_NP       P0, R0, R5, R11   # 0x3118
        ST_PRED_LOCAL    1, 240   # 0x311c
        MOVI48           R11, 2147483647   # 0x3120
        SHLI             R5, R10, 23   # 0x3126
        C_OR             R5, R13   # 0x312a
        MOVI48           R12, 1056964608   # 0x312c
        MOVI48           R4, 1065353216   # 0x3132
        FFMA_F0          R7, R7, R9, R4   # 0x3138
        ANDI             R9, R8, 1   # 0x313c
        SETP_NE_NPI      P0, R0, R9, 0   # 0x3140
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x3144
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3148
        PAND             P0, 2, 0   # 0x314c
        POR              P0, 1, 0   # 0x314e
        LD_PRED_LOCAL    2, 236   # 0x3150
        PAND             P0, 1, 0   # 0x3154
        C_ADD            R5, R4   # 0x3156
        MOVI48           R9, 1065353216   # 0x3158
        LD_PRED_LOCAL    2, 232   # 0x315e
        POR              P0, 1, 0   # 0x3162
        ADDI_P           R8, 0, R8, 1   # 0x3164
        LD_PRED_LOCAL    1, 232   # 0x3168
        MOV_P            R8, 0, R1, R0, R0   # 0x316c
        MOVI48           R4, 4294967169   # 0x3170
        SETP_LT_NP       P0, R0, R4, R10   # 0x3176
        MOV_P            R8, 0, R5, R0, R0   # 0x317a
        MOVI             R4, 127   # 0x317e
        SETP_LT_NP       P0, R0, R4, R10   # 0x3182
        MOVI48           R4, 2139095040   # 0x3186
        MOV_P            R8, 0, R4, R0, R0   # 0x318c
        SETP_EQ_NP       P0, R0, R6, R4   # 0x3190
        MOV_P            R8, 0, R1, R0, R0   # 0x3194
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x3198
        MOV_P            R8, 0, R4, R0, R0   # 0x319c
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x31a0
        MOVI48           R1, 2147483648   # 0x31a4
        C_AND            R3, R1   # 0x31aa
        C_OR             R3, R8   # 0x31ac
        MOV_P            R3, 0, R11, R0, R0   # 0x31ae
        C_FMUL           R0, R3   # 0x31b2
        C_FMUL           R2, R3   # 0x31b4
        ST_LOCAL         R2, 92   # 0x31b6
        LD_LOCAL         R1, 120   # 0x31ba
        FMUL             R5, R1, R2, R0   # 0x31be
        ST_LOCAL         R0, 40   # 0x31c2
        LD_LOCAL         R1, 96   # 0x31c6
        FFMA_ACC_F0      R5, R0, R1   # 0x31ca
        LD_LOCAL         R0, 20   # 0x31cc
        C_FMUL           R3, R0   # 0x31d0
        LD_LOCAL         R0, 100   # 0x31d2
        FFMA_F0          R4, R3, R0, R5   # 0x31d6
        LD_LOCAL         R0, 16   # 0x31da
        FNEG_F0          R2, R0, R0, R0   # 0x31de
        LD_PRED_LOCAL    1, 228   # 0x31e2
        MOV_P            R4, 0, R2, R0, R0   # 0x31e6
        LD_LOCAL         R5, 160   # 0x31ea
        SHLI             R2, R5, 13   # 0x31ee
        C_XOR            R2, R5   # 0x31f2
        SHRI             R5, R2, 17   # 0x31f4
        C_XOR            R2, R5   # 0x31f8
        SHLI             R5, R2, 5   # 0x31fa
        C_XOR            R2, R5   # 0x31fe
        ST_LOCAL         R2, 160   # 0x3200
        SHRI             R2, R2, 8   # 0x3204
        CVT_F32_U32      R5, R2, R0, R0   # 0x3208
        MOVI48           R2, 864026624   # 0x320c
        C_FMUL           R5, R2   # 0x3212
        FSUB             R4, R9, R4, R0   # 0x3214
        FMUL             R2, R4, R4, R0   # 0x3218
        MOVI48           R6, 1064682127   # 0x321c
        FMUL             R6, R2, R6, R0   # 0x3222
        C_FMUL           R2, R6   # 0x3226
        C_FMUL           R2, R4   # 0x3228
        MOVI48           R4, 1025758986   # 0x322a
        C_FADD           R2, R4   # 0x3230
        FMUL             R4, R2, R12, R0   # 0x3232
        MOVI48           R6, 1048576000   # 0x3236
        C_FADD           R4, R6   # 0x323c
        SETP_LT_F_NP     P0, R0, R5, R4   # 0x323e
        BRA_PRED         4, L34f6   # 0x3242
        MOVI48           R0, 953267991   # 0x3246
        LD_LOCAL         R1, 52   # 0x324c
        LD_LOCAL         R3, 60   # 0x3250
        FFMA_ACC_F0      R1, R3, R0   # 0x3254
        ST_LOCAL         R1, 24   # 0x3256
        LD_LOCAL         R1, 48   # 0x325a
        LD_LOCAL         R3, 56   # 0x325e
        FFMA_ACC_F0      R1, R3, R0   # 0x3262
        ST_LOCAL         R1, 28   # 0x3264
        LD_LOCAL         R1, 44   # 0x3268
        LD_LOCAL         R3, 36   # 0x326c
        FFMA_F0          R0, R3, R0, R1   # 0x3270
        ST_LOCAL         R0, 32   # 0x3274
        FABS_F0          R1, R4, R0, R0   # 0x3278
        MOVI48           R7, 1266679808   # 0x327c
        C_FMUL           R1, R7   # 0x3282
        MOVI48           R6, 8388607   # 0x3284
        AND              R0, R4, R11, R0   # 0x328a
        MOVI48           R3, 8388608   # 0x328e
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x3294
        ST_PRED_LOCAL    1, 228   # 0x3298
        MOVI48           R13, 8388608   # 0x329c
        SEL              R5, 0, R1, R0, R0   # 0x32a2
        AND              R1, R5, R6, R0   # 0x32a6
        MOVI48           R14, 8388607   # 0x32aa
        MOVI48           R10, 1065353216   # 0x32b0
        OR               R8, R1, R10, R0   # 0x32b6
        RCP_F32          R1, R8, R0, R0   # 0x32ba
        FNEG_F0          R3, R8, R0, R0   # 0x32be
        FFMA_F0          R6, R3, R1, R10   # 0x32c2
        FFMA_ACC_F0      R1, R1, R6   # 0x32c6
        FABS_F0          R6, R2, R0, R0   # 0x32c8
        C_FMUL           R6, R7   # 0x32cc
        FFMA_F0          R7, R3, R1, R10   # 0x32ce
        FFMA_F0          R9, R1, R7, R1   # 0x32d2
        AND              R1, R2, R11, R0   # 0x32d6
        SETP_LT_U_NP     P1, R0, R1, R13   # 0x32da
        SEL              R7, 1, R6, R1, R0   # 0x32de
        AND              R6, R7, R14, R0   # 0x32e2
        C_OR             R6, R10   # 0x32e6
        FMUL             R10, R6, R9, R0   # 0x32e8
        FFMA_F0          R11, R3, R10, R6   # 0x32ec
        FFMA_F0          R9, R11, R9, R10   # 0x32f0
        ADDI             R10, R9, -1   # 0x32f4
        FSUB             R11, R9, R10, R0   # 0x32f8
        C_FMUL           R11, R12   # 0x32fc
        FFMA_F0          R12, R3, R9, R6   # 0x32fe
        FFMA_F0          R8, R8, R11, R12   # 0x3302
        ANDI             R11, R9, 1   # 0x3306
        SETP_NE_NPI      P2, R0, R11, 0   # 0x330a
        SEL              R11, 2, R10, R9, R0   # 0x330e
        MOVI48           R14, 1056964608   # 0x3312
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x3318
        SEL              R11, 0, R11, R9, R0   # 0x331c
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x3320
        MOV_P            R11, 0, R10, R0, R0   # 0x3324
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3328
        SEL              R8, 0, R11, R9, R0   # 0x332c
        ADDI             R10, R9, 1   # 0x3330
        FSUB             R9, R10, R9, R0   # 0x3334
        C_FMUL           R9, R14   # 0x3338
        SEL              R11, 2, R10, R8, R0   # 0x333a
        FFMA_F0          R9, R3, R9, R12   # 0x333e
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x3342
        SEL              R11, 0, R11, R8, R0   # 0x3346
        MOVI             R13, 0   # 0x334a
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x334e
        MOV_P            R11, 0, R10, R0, R0   # 0x3352
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x3356
        MOV_P            R8, 0, R11, R0, R0   # 0x335a
        SHRI             R5, R5, 23   # 0x335e
        MOVI             R10, 24   # 0x3362
        LD_PRED_LOCAL    1, 228   # 0x3366
        SEL              R9, 0, R10, R13, R0   # 0x336a
        SUB              R5, R9, R5, R0   # 0x336e
        SHRI             R7, R7, 23   # 0x3372
        SEL              R9, 1, R10, R13, R0   # 0x3376
        C_SUB            R7, R9   # 0x337a
        C_ADD            R5, R7   # 0x337c
        SHRI             R7, R8, 23   # 0x337e
        C_ADD            R5, R7   # 0x3382
        MOVI             R11, 1   # 0x3384
        SUB              R7, R11, R5, R0   # 0x3388
        SETP_LT_NP       P0, R0, R10, R7   # 0x338c
        ST_PRED_LOCAL    1, 228   # 0x3390
        MOV_P            R7, 0, R10, R0, R0   # 0x3394
        FFMA_ACC_F0      R6, R3, R8   # 0x3398
        MOVI48           R3, 8388607   # 0x339a
        C_AND            R8, R3   # 0x33a0
        ADDI             R3, R7, -1   # 0x33a2
        SHL              R3, R11, R3, R0   # 0x33a6
        SHL              R9, R11, R7, R0   # 0x33aa
        ADDI             R9, R9, -1   # 0x33ae
        MOVI48           R10, 8388608   # 0x33b2
        C_OR             R10, R8   # 0x33b8
        C_AND            R9, R10   # 0x33ba
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x33bc
        ST_PRED_LOCAL    1, 232   # 0x33c0
        MOVI48           R11, 2147483647   # 0x33c4
        SETP_EQ_NP       P0, R0, R9, R3   # 0x33ca
        ST_PRED_LOCAL    1, 236   # 0x33ce
        SHR              R3, R10, R7, R0   # 0x33d2
        ANDI             R7, R3, 1   # 0x33d6
        SETP_NE_NPI      P0, R0, R7, 0   # 0x33da
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x33de
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x33e2
        PAND             P0, 2, 0   # 0x33e6
        POR              P0, 1, 0   # 0x33e8
        LD_PRED_LOCAL    2, 232   # 0x33ea
        PAND             P0, 1, 0   # 0x33ee
        ADDI             R5, R5, -127   # 0x33f0
        SHLI             R6, R5, 23   # 0x33f4
        C_OR             R6, R8   # 0x33f8
        LD_PRED_LOCAL    2, 228   # 0x33fa
        POR              P0, 1, 0   # 0x33fe
        MOVI48           R7, 1065353216   # 0x3400
        C_ADD            R6, R7   # 0x3406
        ADDI_P           R3, 0, R3, 1   # 0x3408
        LD_PRED_LOCAL    1, 228   # 0x340c
        MOV_P            R3, 0, R13, R0, R0   # 0x3410
        MOVI48           R7, 4294967169   # 0x3414
        SETP_LT_NP       P0, R0, R7, R5   # 0x341a
        MOV_P            R3, 0, R6, R0, R0   # 0x341e
        MOVI             R6, 127   # 0x3422
        SETP_LT_NP       P0, R0, R6, R5   # 0x3426
        MOVI48           R6, 2139095040   # 0x342a
        MOV_P            R3, 0, R6, R0, R0   # 0x3430
        SETP_EQ_NP       P0, R0, R0, R6   # 0x3434
        MOV_P            R3, 0, R13, R0, R0   # 0x3438
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x343c
        MOV_P            R3, 1, R13, R0, R0   # 0x3440
        C_XOR            R2, R4   # 0x3444
        MOVI48           R4, 2147483648   # 0x3446
        C_AND            R2, R4   # 0x344c
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x344e
        MOV_P            R3, 1, R6, R0, R0   # 0x3452
        SETP_EQ_NP       P1, R0, R1, R6   # 0x3456
        MOV_P            R3, 1, R6, R0, R0   # 0x345a
        OR               R5, R3, R2, R0   # 0x345e
        SEL              R2, 0, R11, R5, R0   # 0x3462
        MOV_P            R5, 1, R2, R0, R0   # 0x3466
        OR               R2, R1, R0, R0   # 0x346a
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x346e
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x3472
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x3476
        MOV_P            R5, 2, R11, R0, R0   # 0x347a
        MOV_P            R5, 1, R11, R0, R0   # 0x347e
        MOV_P            R5, 0, R11, R0, R0   # 0x3482
        LD_LOCAL         R10, 72   # 0x3486
        LD_LOCAL         R4, 76   # 0x348a
        LD_LOCAL         R6, 80   # 0x348e
        BRA              L3756   # 0x3492
L3496:  MOVI48           R0, 953267991   # 0x3496
        LD_LOCAL         R1, 52   # 0x349c
        FFMA_ACC_F0      R1, R14, R0   # 0x34a0
        ST_LOCAL         R1, 24   # 0x34a2
        LD_LOCAL         R1, 48   # 0x34a6
        FFMA_ACC_F0      R1, R11, R0   # 0x34aa
        ST_LOCAL         R1, 28   # 0x34ac
        LD_LOCAL         R1, 44   # 0x34b0
        LD_LOCAL         R2, 36   # 0x34b4
        FFMA_F0          R0, R2, R0, R1   # 0x34b8
        ST_LOCAL         R0, 32   # 0x34bc
        MOVI             R14, 4   # 0x34c0
        LD_LOCAL         R1, 128   # 0x34c4
        LD_LOCAL         R2, 132   # 0x34c8
        LD_LOCAL         R12, 68   # 0x34cc
        LD_LOCAL         R3, 64   # 0x34d0
        LD_LOCAL         R5, 12   # 0x34d4
        MOVI48           R11, 2147483647   # 0x34d8
        LD_LOCAL         R10, 72   # 0x34de
        LD_LOCAL         R4, 76   # 0x34e2
        LD_LOCAL         R6, 80   # 0x34e6
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x34ea
        BRA_PRED         4, L37a4   # 0x34ee
        BRA              L37a8   # 0x34f2
L34f6:  MOVI48           R5, 3100751639   # 0x34f6
        LD_LOCAL         R0, 52   # 0x34fc
        LD_LOCAL         R6, 60   # 0x3500
        FFMA_ACC_F0      R0, R6, R5   # 0x3504
        ST_LOCAL         R0, 24   # 0x3506
        LD_LOCAL         R0, 48   # 0x350a
        LD_LOCAL         R6, 56   # 0x350e
        FFMA_ACC_F0      R0, R6, R5   # 0x3512
        ST_LOCAL         R0, 28   # 0x3514
        LD_LOCAL         R0, 44   # 0x3518
        LD_LOCAL         R6, 36   # 0x351c
        FFMA_ACC_F0      R0, R6, R5   # 0x3520
        ST_LOCAL         R0, 32   # 0x3522
        MOVI48           R1, 1065353216   # 0x3526
        FSUB             R0, R1, R4, R0   # 0x352c
        ST_LOCAL         R0, 16   # 0x3530
        FABS_F0          R6, R0, R0, R0   # 0x3534
        MOVI48           R5, 1266679808   # 0x3538
        C_FMUL           R6, R5   # 0x353e
        AND              R4, R0, R11, R0   # 0x3540
        MOVI48           R0, 8388608   # 0x3544
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x354a
        ST_PRED_LOCAL    1, 228   # 0x354e
        MOVI48           R13, 8388608   # 0x3552
        SEL              R8, 0, R6, R4, R0   # 0x3558
        MOVI48           R0, 8388607   # 0x355c
        AND              R6, R8, R0, R0   # 0x3562
        MOVI48           R14, 8388607   # 0x3566
        MOVI48           R0, 2147483647   # 0x356c
        OR               R11, R6, R1, R0   # 0x3572
        RCP_F32          R6, R11, R0, R0   # 0x3576
        FNEG_F0          R7, R11, R0, R0   # 0x357a
        FFMA_F0          R9, R7, R6, R1   # 0x357e
        FFMA_F0          R9, R6, R9, R6   # 0x3582
        FSUB             R6, R1, R2, R0   # 0x3586
        FABS_F0          R10, R6, R0, R0   # 0x358a
        C_FMUL           R10, R5   # 0x358e
        FFMA_F0          R2, R7, R9, R1   # 0x3590
        FFMA_F0          R12, R9, R2, R9   # 0x3594
        AND              R2, R6, R0, R0   # 0x3598
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x359c
        SEL              R10, 1, R10, R2, R0   # 0x35a0
        AND              R9, R10, R14, R0   # 0x35a4
        C_OR             R9, R1   # 0x35a8
        MOVI48           R0, 1056964608   # 0x35aa
        FMUL             R13, R9, R12, R0   # 0x35b0
        FFMA_F0          R14, R7, R13, R9   # 0x35b4
        FFMA_F0          R12, R14, R12, R13   # 0x35b8
        ADDI             R13, R12, -1   # 0x35bc
        FSUB             R14, R12, R13, R0   # 0x35c0
        C_FMUL           R14, R0   # 0x35c4
        FFMA_F0          R0, R7, R12, R9   # 0x35c6
        FFMA_F0          R11, R11, R14, R0   # 0x35ca
        ANDI             R14, R12, 1   # 0x35ce
        SETP_NE_NPI      P2, R0, R14, 0   # 0x35d2
        SEL              R14, 2, R13, R12, R0   # 0x35d6
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x35da
        SEL              R5, 0, R14, R12, R0   # 0x35de
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x35e2
        MOV_P            R5, 0, R13, R0, R0   # 0x35e6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x35ea
        SEL              R5, 0, R5, R12, R0   # 0x35ee
        ADDI             R11, R12, 1   # 0x35f2
        FSUB             R12, R11, R12, R0   # 0x35f6
        MOVI48           R13, 1056964608   # 0x35fa
        C_FMUL           R12, R13   # 0x3600
        SEL              R13, 2, R11, R5, R0   # 0x3602
        FFMA_F0          R12, R7, R12, R0   # 0x3606
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x360a
        SEL              R13, 0, R13, R5, R0   # 0x360e
        MOVI             R14, 0   # 0x3612
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x3616
        MOV_P            R13, 0, R11, R0, R0   # 0x361a
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x361e
        MOV_P            R5, 0, R13, R0, R0   # 0x3622
        SHRI             R0, R8, 23   # 0x3626
        MOVI             R11, 24   # 0x362a
        LD_PRED_LOCAL    1, 228   # 0x362e
        SEL              R8, 0, R11, R14, R0   # 0x3632
        SUB              R0, R8, R0, R0   # 0x3636
        SHRI             R8, R10, 23   # 0x363a
        SEL              R10, 1, R11, R14, R0   # 0x363e
        C_SUB            R8, R10   # 0x3642
        C_ADD            R0, R8   # 0x3644
        SHRI             R8, R5, 23   # 0x3646
        C_ADD            R0, R8   # 0x364a
        MOVI             R12, 1   # 0x364c
        SUB              R8, R12, R0, R0   # 0x3650
        SETP_LT_NP       P0, R0, R11, R8   # 0x3654
        ST_PRED_LOCAL    1, 228   # 0x3658
        MOV_P            R8, 0, R11, R0, R0   # 0x365c
        FFMA_ACC_F0      R9, R7, R5   # 0x3660
        MOVI48           R7, 8388607   # 0x3662
        C_AND            R5, R7   # 0x3668
        ADDI             R7, R8, -1   # 0x366a
        SHL              R7, R12, R7, R0   # 0x366e
        SHL              R10, R12, R8, R0   # 0x3672
        ADDI             R10, R10, -1   # 0x3676
        MOVI48           R11, 8388608   # 0x367a
        C_OR             R11, R5   # 0x3680
        C_AND            R10, R11   # 0x3682
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x3684
        ST_PRED_LOCAL    1, 232   # 0x3688
        SETP_EQ_NP       P0, R0, R10, R7   # 0x368c
        ST_PRED_LOCAL    1, 236   # 0x3690
        SHR              R7, R11, R8, R0   # 0x3694
        MOVI48           R11, 2147483647   # 0x3698
        ANDI             R8, R7, 1   # 0x369e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x36a2
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x36a6
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x36aa
        PAND             P0, 2, 0   # 0x36ae
        POR              P0, 1, 0   # 0x36b0
        LD_PRED_LOCAL    2, 232   # 0x36b2
        PAND             P0, 1, 0   # 0x36b6
        ADDI             R0, R0, -127   # 0x36b8
        SHLI             R8, R0, 23   # 0x36bc
        C_OR             R5, R8   # 0x36c0
        LD_PRED_LOCAL    2, 228   # 0x36c2
        POR              P0, 1, 0   # 0x36c6
        C_ADD            R5, R1   # 0x36c8
        ADDI_P           R7, 0, R7, 1   # 0x36ca
        LD_PRED_LOCAL    1, 228   # 0x36ce
        MOV_P            R7, 0, R14, R0, R0   # 0x36d2
        MOVI48           R1, 4294967169   # 0x36d6
        SETP_LT_NP       P0, R0, R1, R0   # 0x36dc
        MOV_P            R7, 0, R5, R0, R0   # 0x36e0
        MOVI             R1, 127   # 0x36e4
        SETP_LT_NP       P0, R0, R1, R0   # 0x36e8
        MOVI48           R8, 2139095040   # 0x36ec
        MOV_P            R7, 0, R8, R0, R0   # 0x36f2
        SETP_EQ_NP       P0, R0, R4, R8   # 0x36f6
        MOV_P            R7, 0, R14, R0, R0   # 0x36fa
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x36fe
        MOV_P            R7, 1, R14, R0, R0   # 0x3702
        LD_LOCAL         R0, 16   # 0x3706
        C_XOR            R0, R6   # 0x370a
        MOVI48           R1, 2147483648   # 0x370c
        C_AND            R0, R1   # 0x3712
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3714
        MOV_P            R7, 1, R8, R0, R0   # 0x3718
        SETP_EQ_NP       P1, R0, R2, R8   # 0x371c
        MOV_P            R7, 1, R8, R0, R0   # 0x3720
        OR               R5, R7, R0, R0   # 0x3724
        SEL              R0, 0, R11, R5, R0   # 0x3728
        MOV_P            R5, 1, R0, R0, R0   # 0x372c
        OR               R0, R2, R4, R0   # 0x3730
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x3734
        SETP_LT_U_NP     P1, R0, R8, R4   # 0x3738
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x373c
        MOV_P            R5, 2, R11, R0, R0   # 0x3740
        MOV_P            R5, 1, R11, R0, R0   # 0x3744
        MOV_P            R5, 0, R11, R0, R0   # 0x3748
        LD_LOCAL         R6, 92   # 0x374c
        LD_LOCAL         R4, 40   # 0x3750
        C_MOV            R10, R3   # 0x3754
L3756:  LD_LOCAL         R0, 156   # 0x3756
        C_FMUL           R0, R5   # 0x375a
        ST_LOCAL         R0, 156   # 0x375c
        LD_LOCAL         R0, 152   # 0x3760
        C_FMUL           R0, R5   # 0x3764
        ST_LOCAL         R0, 152   # 0x3766
        LD_LOCAL         R0, 148   # 0x376a
        C_FMUL           R0, R5   # 0x376e
        ST_LOCAL         R0, 148   # 0x3770
        MOVI             R14, 0   # 0x3774
        LD_LOCAL         R1, 128   # 0x3778
        LD_LOCAL         R2, 132   # 0x377c
        LD_LOCAL         R0, 104   # 0x3780
        LD_LOCAL         R7, 108   # 0x3784
        LD_LOCAL         R9, 112   # 0x3788
        LD_LOCAL         R12, 68   # 0x378c
        LD_LOCAL         R3, 64   # 0x3790
        LD_LOCAL         R5, 12   # 0x3794
        LD_LOCAL         R8, 88   # 0x3798
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x379c
        BRA_PRED         0, L37a8   # 0x37a0
L37a4:  MOVI             R14, 0   # 0x37a4
L37a8:  ST_LOCAL         R6, 16   # 0x37a8
        ST_LOCAL         R4, 40   # 0x37ac
        C_MOV            R4, R10   # 0x37b0
        LD_LOCAL         R0, 124   # 0x37b2
        C_MOV            R8, R7   # 0x37b6
        LD_LOCAL         R7, 104   # 0x37b8
L37bc:  ST_LOCAL         R9, 112   # 0x37bc
        ST_LOCAL         R8, 108   # 0x37c0
        ST_LOCAL         R7, 104   # 0x37c4
        C_FADD           R2, R5   # 0x37c8
        ST_LOCAL         R2, 132   # 0x37ca
        C_FADD           R1, R3   # 0x37ce
        ST_LOCAL         R1, 128   # 0x37d0
        C_FADD           R0, R12   # 0x37d4
        ST_LOCAL         R0, 124   # 0x37d6
        ORI              R0, R14, 4   # 0x37da
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x37de
        MOVI48           R14, 1266679808   # 0x37e2
        BRA_PRED         4, L37fe   # 0x37e8
        LD_LOCAL         R0, 116   # 0x37ec
        C_ADDI           R0, 1   # 0x37f0
        ST_LOCAL         R0, 116   # 0x37f2
        SETP_NE_NPI      P0, R0, R0, 8   # 0x37f6
        BRA_PRED         0, L08de   # 0x37fa
L37fe:  MOVI             R0, 2   # 0x37fe
        LD_GLOBAL        R0, R0, 36   # 0x3802
        MOVI             R1, 12   # 0x3806
        LD_LOCAL         R2, 176   # 0x380a
        MAD_ACC          R0, R2, R1   # 0x380e
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3810
        LD_LOCAL         R2, 132   # 0x3814
        C_FADD           R2, R1   # 0x3818
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x381a
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x381e
        LD_LOCAL         R2, 128   # 0x3822
        C_FADD           R2, R1   # 0x3826
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 4   # 0x3828
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x382c
        LD_LOCAL         R2, 124   # 0x3830
        C_FADD           R2, R1   # 0x3834
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3836
        LD_LOCAL         R7, 172   # 0x383a
        LD_LOCAL         R0, 192   # 0x383e
        C_ADD            R7, R0   # 0x3842
        LD_LOCAL         R0, 184   # 0x3844
        SETP_LT_NP       P0, R0, R7, R0   # 0x3848
        LD_LOCAL         R4, 188   # 0x384c
        MOVI48           R13, 8388608   # 0x3850
        MOVI             R8, 1   # 0x3856
        BRA_PRED         0, L00ea   # 0x385a
L385e:  LD_LOCAL         R0, 220   # 0x385e
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3862
        BRA_PRED         0, L7118   # 0x3866
        LD_LOCAL         R2, 224   # 0x386a
        SRAI             R0, R2, 5   # 0x386e
        ST_LOCAL         R0, 216   # 0x3872
        LD_LOCAL         R0, 196   # 0x3876
        C_SRAI           R0, 5   # 0x387a
        ST_LOCAL         R0, 196   # 0x387c
        LD_LOCAL         R1, 208   # 0x3880
        SRAI             R0, R1, 31   # 0x3884
        SHRI             R0, R0, 30   # 0x3888
        C_ADD            R0, R1   # 0x388c
        CVT_F32_S32      R1, R1, R0, R0   # 0x388e
        ST_LOCAL         R1, 168   # 0x3892
        SRAI             R1, R4, 31   # 0x3896
        SHRI             R1, R1, 29   # 0x389a
        ADD              R3, R4, R1, R0   # 0x389e
        CVT_F32_S32      R1, R4, R0, R0   # 0x38a2
        ST_LOCAL         R1, 172   # 0x38a6
        ANDI             R1, R2, 7   # 0x38aa
        ST_LOCAL         R1, 204   # 0x38ae
        SHRI             R1, R2, 3   # 0x38b2
        C_ANDI           R1, 3   # 0x38b6
        ST_LOCAL         R1, 208   # 0x38b8
        C_SRAI           R3, 3   # 0x38bc
        C_SRAI           R0, 2   # 0x38be
        ST_LOCAL         R3, 200   # 0x38c0
        C_MUL_LO         R0, R3   # 0x38c4
        ST_LOCAL         R0, 184   # 0x38c6
        MOVI48           R14, 2147483647   # 0x38ca
        MOVI48           R11, 8388607   # 0x38d0
        MOVI             R0, 1   # 0x38d6
        ST_LOCAL         R0, 212   # 0x38da
        LD_LOCAL         R2, 84   # 0x38de
L38e2:  ST_LOCAL         R2, 84   # 0x38e2
        LD_LOCAL         R0, 216   # 0x38e6
        LD_LOCAL         R1, 184   # 0x38ea
        SETP_LE_NP       P0, R0, R1, R0   # 0x38ee
        MOVI             R0, 0   # 0x38f2
        ST_LOCAL         R0, 44   # 0x38f6
        BRA_PRED         0, L70f4   # 0x38fa
        MOVI             R0, 6271   # 0x38fe
        LD_LOCAL         R1, 212   # 0x3902
        C_MUL_LO         R0, R1   # 0x3906
        C_ADDI           R0, 1   # 0x3908
        ST_LOCAL         R0, 192   # 0x390a
        LD_LOCAL         R7, 216   # 0x390e
        MOVI             R0, 0   # 0x3912
        ST_LOCAL         R0, 44   # 0x3916
L391a:  LD_LOCAL         R5, 200   # 0x391a
        SRAI             R0, R5, 31   # 0x391e
        XOR              R1, R5, R0, R0   # 0x3922
        SUB              R0, R1, R0, R0   # 0x3926
        SRAI             R1, R7, 31   # 0x392a
        XOR              R2, R7, R1, R0   # 0x392e
        C_SUB            R2, R1   # 0x3932
        RCP_U32          R1, R0, R0, R0   # 0x3934
        MUL_LO           R3, R1, R0, R0   # 0x3938
        C_NEG            R3, R3   # 0x393c
        MUL_HI_U         R3, R1, R3, R0   # 0x393e
        C_ADD            R1, R3   # 0x3942
        MUL_HI_U         R1, R2, R1, R0   # 0x3944
        MUL_LO           R3, R1, R0, R0   # 0x3948
        C_SUB            R2, R3   # 0x394c
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x394e
        ADDI             R3, R1, 1   # 0x3952
        MOV_P            R1, 0, R3, R0, R0   # 0x3956
        SUB              R3, R2, R0, R0   # 0x395a
        MOV_P            R2, 0, R3, R0, R0   # 0x395e
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x3962
        ADDI             R0, R1, 1   # 0x3966
        MOV_P            R1, 0, R0, R0, R0   # 0x396a
        XOR              R0, R7, R5, R0   # 0x396e
        SETP_LT_NPI      P0, R0, R0, 0   # 0x3972
        C_NEG            R0, R1   # 0x3976
        MOV_P            R1, 0, R0, R0, R0   # 0x3978
        LD_LOCAL         R2, 168   # 0x397c
        FABS_F0          R0, R2, R0, R0   # 0x3980
        MOVI48           R13, 1266679808   # 0x3984
        C_FMUL           R0, R13   # 0x398a
        AND              R3, R2, R14, R0   # 0x398c
        ST_LOCAL         R3, 12   # 0x3990
        MOVI48           R2, 8388608   # 0x3994
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x399a
        ST_PRED_LOCAL    1, 228   # 0x399e
        SEL              R0, 0, R0, R3, R0   # 0x39a2
        ST_LOCAL         R0, 32   # 0x39a6
        C_AND            R0, R11   # 0x39aa
        MOVI48           R2, 1065353216   # 0x39ac
        OR               R14, R0, R2, R0   # 0x39b2
        RCP_F32          R0, R14, R0, R0   # 0x39b6
        FNEG_F0          R6, R14, R0, R0   # 0x39ba
        MOVI48           R3, 1065353216   # 0x39be
        FFMA_F0          R2, R6, R0, R3   # 0x39c4
        FFMA_ACC_F0      R0, R0, R2   # 0x39c8
        FFMA_F0          R2, R6, R0, R3   # 0x39ca
        FFMA_ACC_F0      R0, R0, R2   # 0x39ce
        SHLI             R2, R1, 2   # 0x39d0
        LD_LOCAL         R3, 208   # 0x39d4
        C_OR             R2, R3   # 0x39d8
        C_MUL_LO         R1, R5   # 0x39da
        ST_LOCAL         R7, 176   # 0x39dc
        SUB              R1, R7, R1, R0   # 0x39e0
        C_SHLI           R1, 3   # 0x39e4
        LD_LOCAL         R3, 204   # 0x39e6
        C_OR             R3, R1   # 0x39ea
        MADLO            R5, R2, R4, R3   # 0x39ec
        MOVI             R1, 9781   # 0x39f0
        LD_LOCAL         R4, 192   # 0x39f4
        ST_LOCAL         R5, 180   # 0x39f8
        MADLO            R1, R5, R1, R4   # 0x39fc
        SHRI             R4, R1, 16   # 0x3a00
        C_XOR            R1, R4   # 0x3a04
        XORI             R1, R1, 61   # 0x3a06
        MULI             R1, R1, 9   # 0x3a0a
        SHRI             R4, R1, 4   # 0x3a0e
        C_XOR            R1, R4   # 0x3a12
        MOVI48           R4, 668265261   # 0x3a14
        C_MUL_LO         R1, R4   # 0x3a1a
        SHRI             R4, R1, 15   # 0x3a1c
        C_XOR            R1, R4   # 0x3a20
        MOVI             R5, 1   # 0x3a22
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x3a26
        SEL              R1, 0, R1, R5, R0   # 0x3a2a
        SHLI             R4, R1, 13   # 0x3a2e
        C_XOR            R1, R4   # 0x3a32
        SHRI             R4, R1, 17   # 0x3a34
        C_XOR            R1, R4   # 0x3a38
        SHLI             R4, R1, 5   # 0x3a3a
        XOR              R9, R4, R1, R0   # 0x3a3e
        SHLI             R1, R9, 13   # 0x3a42
        C_XOR            R1, R9   # 0x3a46
        SHRI             R4, R1, 17   # 0x3a48
        C_XOR            R1, R4   # 0x3a4c
        SHLI             R4, R1, 5   # 0x3a4e
        C_XOR            R4, R1   # 0x3a52
        CVT_F32_S32      R1, R2, R0, R0   # 0x3a54
        ST_LOCAL         R4, 164   # 0x3a58
        SHRI             R2, R4, 8   # 0x3a5c
        CVT_F32_U32      R7, R2, R0, R0   # 0x3a60
        MOVI48           R10, 864026624   # 0x3a64
        C_FMUL           R7, R10   # 0x3a6a
        C_FADD           R7, R1   # 0x3a6c
        FABS_F0          R1, R7, R0, R0   # 0x3a6e
        C_FMUL           R1, R13   # 0x3a72
        MOVI48           R2, 2147483647   # 0x3a74
        AND              R5, R7, R2, R0   # 0x3a7a
        ST_LOCAL         R5, 20   # 0x3a7e
        MOVI48           R4, 8388608   # 0x3a82
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x3a88
        ST_PRED_LOCAL    1, 240   # 0x3a8c
        SEL              R1, 0, R1, R5, R0   # 0x3a90
        ST_LOCAL         R1, 48   # 0x3a94
        C_AND            R1, R11   # 0x3a98
        MOVI48           R2, 1065353216   # 0x3a9a
        OR               R12, R1, R2, R0   # 0x3aa0
        FMUL             R1, R12, R0, R0   # 0x3aa4
        FFMA_F0          R2, R6, R1, R12   # 0x3aa8
        FFMA_F0          R5, R2, R0, R1   # 0x3aac
        LD_LOCAL         R2, 172   # 0x3ab0
        FABS_F0          R0, R2, R0, R0   # 0x3ab4
        C_FMUL           R0, R13   # 0x3ab8
        MOVI48           R1, 2147483647   # 0x3aba
        C_AND            R1, R2   # 0x3ac0
        ST_LOCAL         R1, 16   # 0x3ac2
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x3ac6
        ST_PRED_LOCAL    1, 232   # 0x3aca
        SEL              R0, 0, R0, R1, R0   # 0x3ace
        ST_LOCAL         R0, 36   # 0x3ad2
        C_AND            R0, R11   # 0x3ad6
        MOVI48           R1, 1065353216   # 0x3ad8
        OR               R2, R0, R1, R0   # 0x3ade
        RCP_F32          R0, R2, R0, R0   # 0x3ae2
        FNEG_F0          R8, R2, R0, R0   # 0x3ae6
        FFMA_F0          R4, R8, R0, R1   # 0x3aea
        FFMA_ACC_F0      R0, R0, R4   # 0x3aee
        FFMA_F0          R4, R8, R0, R1   # 0x3af0
        FFMA_ACC_F0      R0, R0, R4   # 0x3af4
        C_SHRI           R9, 8   # 0x3af6
        CVT_F32_U32      R4, R9, R0, R0   # 0x3af8
        C_FMUL           R4, R10   # 0x3afc
        CVT_F32_S32      R9, R3, R0, R0   # 0x3afe
        C_FADD           R9, R4   # 0x3b02
        ST_LOCAL         R9, 28   # 0x3b04
        FABS_F0          R3, R9, R0, R0   # 0x3b08
        C_FMUL           R3, R13   # 0x3b0c
        MOVI48           R1, 2147483647   # 0x3b0e
        C_AND            R1, R9   # 0x3b14
        ST_LOCAL         R1, 24   # 0x3b16
        MOVI48           R4, 8388608   # 0x3b1a
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x3b20
        ST_PRED_LOCAL    1, 236   # 0x3b24
        SEL              R1, 0, R3, R1, R0   # 0x3b28
        ST_LOCAL         R1, 40   # 0x3b2c
        AND              R3, R1, R11, R0   # 0x3b30
        MOVI48           R1, 1065353216   # 0x3b34
        OR               R10, R3, R1, R0   # 0x3b3a
        FMUL             R3, R10, R0, R0   # 0x3b3e
        FFMA_F0          R4, R8, R3, R10   # 0x3b42
        FFMA_F0          R0, R4, R0, R3   # 0x3b46
        ADDI             R3, R5, -1   # 0x3b4a
        FSUB             R1, R5, R3, R0   # 0x3b4e
        MOVI48           R9, 1056964608   # 0x3b52
        C_FMUL           R1, R9   # 0x3b58
        FFMA_F0          R4, R6, R5, R12   # 0x3b5a
        FFMA_F0          R1, R14, R1, R4   # 0x3b5e
        ANDI             R14, R5, 1   # 0x3b62
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3b66
        SEL              R14, 1, R3, R5, R0   # 0x3b6a
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3b6e
        SEL              R13, 0, R14, R5, R0   # 0x3b72
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3b76
        MOV_P            R13, 0, R3, R0, R0   # 0x3b7a
        ADDI             R1, R0, -1   # 0x3b7e
        FSUB             R14, R0, R1, R0   # 0x3b82
        C_FMUL           R14, R9   # 0x3b86
        FFMA_F0          R3, R8, R0, R10   # 0x3b88
        FFMA_F0          R2, R2, R14, R3   # 0x3b8c
        ANDI             R14, R0, 1   # 0x3b90
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3b94
        SEL              R14, 0, R1, R0, R0   # 0x3b98
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3b9c
        SEL              R11, 2, R14, R0, R0   # 0x3ba0
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3ba4
        MOV_P            R11, 2, R1, R0, R0   # 0x3ba8
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3bac
        SEL              R2, 2, R13, R5, R0   # 0x3bb0
        ADDI             R1, R5, 1   # 0x3bb4
        FSUB             R5, R1, R5, R0   # 0x3bb8
        SEL              R13, 1, R1, R2, R0   # 0x3bbc
        C_FMUL           R5, R9   # 0x3bc0
        FFMA_F0          R5, R6, R5, R4   # 0x3bc2
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3bc6
        SEL              R13, 1, R13, R2, R0   # 0x3bca
        MOVI             R14, 0   # 0x3bce
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x3bd2
        MOV_P            R13, 1, R1, R0, R0   # 0x3bd6
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3bda
        SEL              R14, 1, R11, R0, R0   # 0x3bde
        ADDI             R1, R0, 1   # 0x3be2
        FSUB             R0, R1, R0, R0   # 0x3be6
        SEL              R5, 0, R1, R14, R0   # 0x3bea
        C_FMUL           R0, R9   # 0x3bee
        FFMA_F0          R0, R8, R0, R3   # 0x3bf0
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3bf4
        SEL              R5, 0, R5, R14, R0   # 0x3bf8
        MOVI             R11, 0   # 0x3bfc
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x3c00
        MOV_P            R5, 0, R1, R0, R0   # 0x3c04
        SETP_LT_F_NP     P0, R0, R11, R4   # 0x3c08
        MOV_P            R2, 0, R13, R0, R0   # 0x3c0c
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x3c10
        MOV_P            R14, 0, R5, R0, R0   # 0x3c14
        LD_LOCAL         R0, 32   # 0x3c18
        SHRI             R0, R0, 23   # 0x3c1c
        MOVI             R13, 24   # 0x3c20
        LD_PRED_LOCAL    1, 228   # 0x3c24
        SEL              R1, 0, R13, R11, R0   # 0x3c28
        SUB              R0, R1, R0, R0   # 0x3c2c
        LD_LOCAL         R1, 48   # 0x3c30
        SHRI             R1, R1, 23   # 0x3c34
        LD_PRED_LOCAL    1, 240   # 0x3c38
        SEL              R3, 0, R13, R11, R0   # 0x3c3c
        MOVI             R9, 0   # 0x3c40
        C_SUB            R1, R3   # 0x3c44
        C_ADD            R0, R1   # 0x3c46
        SHRI             R1, R2, 23   # 0x3c48
        C_ADD            R0, R1   # 0x3c4c
        FFMA_F0          R1, R6, R2, R12   # 0x3c4e
        MOVI             R5, 1   # 0x3c52
        SUB              R3, R5, R0, R0   # 0x3c56
        SETP_LT_NP       P0, R0, R13, R3   # 0x3c5a
        ST_PRED_LOCAL    1, 228   # 0x3c5e
        MOV_P            R3, 0, R13, R0, R0   # 0x3c62
        ADDI             R4, R3, -1   # 0x3c66
        SHL              R4, R5, R4, R0   # 0x3c6a
        C_SHL            R5, R3   # 0x3c6e
        ADDI             R5, R5, -1   # 0x3c70
        MOVI48           R6, 8388607   # 0x3c74
        C_AND            R2, R6   # 0x3c7a
        MOVI48           R13, 8388608   # 0x3c7c
        OR               R6, R2, R13, R0   # 0x3c82
        C_AND            R5, R6   # 0x3c86
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3c88
        ST_PRED_LOCAL    1, 240   # 0x3c8c
        MOVI48           R11, 8388607   # 0x3c90
        SETP_EQ_NP       P2, R0, R5, R4   # 0x3c96
        C_SHR            R6, R3   # 0x3c9a
        ANDI             R3, R6, 1   # 0x3c9c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3ca0
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3ca4
        PAND             P0, 1, 0   # 0x3ca8
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x3caa
        POR              P0, 1, 0   # 0x3cae
        PAND             P0, 2, 0   # 0x3cb0
        ADDI             R12, R0, -127   # 0x3cb2
        SHLI             R0, R12, 23   # 0x3cb6
        C_OR             R0, R2   # 0x3cba
        LD_PRED_LOCAL    2, 236   # 0x3cbc
        POR              P0, 1, 0   # 0x3cc0
        ADDI_P           R6, 0, R6, 1   # 0x3cc2
        LD_PRED_LOCAL    1, 228   # 0x3cc6
        MOV_P            R6, 0, R9, R0, R0   # 0x3cca
        MOVI48           R1, 1065353216   # 0x3cce
        C_ADD            R0, R1   # 0x3cd4
        MOVI48           R1, 4294967169   # 0x3cd6
        SETP_LT_NP       P0, R0, R1, R12   # 0x3cdc
        MOV_P            R6, 0, R0, R0, R0   # 0x3ce0
        LD_LOCAL         R0, 36   # 0x3ce4
        SHRI             R0, R0, 23   # 0x3ce8
        MOVI             R5, 24   # 0x3cec
        LD_PRED_LOCAL    1, 232   # 0x3cf0
        SEL              R1, 0, R5, R9, R0   # 0x3cf4
        SUB              R0, R1, R0, R0   # 0x3cf8
        LD_LOCAL         R1, 40   # 0x3cfc
        SHRI             R1, R1, 23   # 0x3d00
        LD_PRED_LOCAL    1, 236   # 0x3d04
        SEL              R2, 0, R5, R9, R0   # 0x3d08
        C_SUB            R1, R2   # 0x3d0c
        C_ADD            R0, R1   # 0x3d0e
        SHRI             R1, R14, 23   # 0x3d10
        C_ADD            R1, R0   # 0x3d14
        FFMA_F0          R2, R8, R14, R10   # 0x3d16
        MOVI             R4, 1   # 0x3d1a
        SUB              R0, R4, R1, R0   # 0x3d1e
        SETP_LT_NP       P0, R0, R5, R0   # 0x3d22
        ST_PRED_LOCAL    1, 228   # 0x3d26
        MOV_P            R0, 0, R5, R0, R0   # 0x3d2a
        ADDI             R3, R0, -1   # 0x3d2e
        SHL              R3, R4, R3, R0   # 0x3d32
        C_SHL            R4, R0   # 0x3d36
        ADDI             R4, R4, -1   # 0x3d38
        AND              R5, R14, R11, R0   # 0x3d3c
        MOVI48           R14, 2147483647   # 0x3d40
        OR               R8, R5, R13, R0   # 0x3d46
        C_AND            R4, R8   # 0x3d4a
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3d4c
        ST_PRED_LOCAL    1, 232   # 0x3d50
        MOVI48           R10, 1065353216   # 0x3d54
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3d5a
        SHR              R0, R8, R0, R0   # 0x3d5e
        ANDI             R3, R0, 1   # 0x3d62
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3d66
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3d6a
        PAND             P0, 1, 0   # 0x3d6e
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x3d70
        POR              P0, 1, 0   # 0x3d74
        PAND             P0, 2, 0   # 0x3d76
        ADDI             R1, R1, -127   # 0x3d78
        SHLI             R2, R1, 23   # 0x3d7c
        C_OR             R2, R5   # 0x3d80
        LD_PRED_LOCAL    2, 228   # 0x3d82
        POR              P0, 1, 0   # 0x3d86
        ADDI_P           R0, 0, R0, 1   # 0x3d88
        LD_PRED_LOCAL    1, 228   # 0x3d8c
        MOV_P            R0, 0, R9, R0, R0   # 0x3d90
        C_ADD            R2, R10   # 0x3d94
        MOVI48           R3, 4294967169   # 0x3d96
        SETP_LT_NP       P0, R0, R3, R1   # 0x3d9c
        MOV_P            R0, 0, R2, R0, R0   # 0x3da0
        LD_LOCAL         R2, 168   # 0x3da4
        C_XOR            R2, R7   # 0x3da8
        MOVI             R3, 127   # 0x3daa
        SETP_LT_NP       P0, R0, R3, R12   # 0x3dae
        MOVI             R7, 127   # 0x3db2
        MOVI48           R12, 2139095040   # 0x3db6
        MOV_P            R6, 0, R12, R0, R0   # 0x3dbc
        LD_LOCAL         R5, 12   # 0x3dc0
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3dc4
        MOV_P            R6, 0, R9, R0, R0   # 0x3dc8
        LD_LOCAL         R4, 20   # 0x3dcc
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3dd0
        MOV_P            R6, 1, R9, R0, R0   # 0x3dd4
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3dd8
        MOV_P            R6, 1, R12, R0, R0   # 0x3ddc
        MOVI48           R3, 2147483648   # 0x3de0
        C_AND            R2, R3   # 0x3de6
        MOVI48           R8, 2147483648   # 0x3de8
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3dee
        C_MOV            R3, R4   # 0x3df2
        MOV_P            R6, 1, R12, R0, R0   # 0x3df4
        OR               R4, R6, R2, R0   # 0x3df8
        SEL              R2, 0, R14, R4, R0   # 0x3dfc
        MOV_P            R4, 1, R2, R0, R0   # 0x3e00
        LD_LOCAL         R2, 172   # 0x3e04
        LD_LOCAL         R6, 28   # 0x3e08
        C_XOR            R2, R6   # 0x3e0c
        SETP_LT_NP       P0, R0, R7, R1   # 0x3e0e
        MOV_P            R0, 0, R12, R0, R0   # 0x3e12
        LD_LOCAL         R6, 16   # 0x3e16
        SETP_EQ_NP       P0, R0, R6, R12   # 0x3e1a
        MOV_P            R0, 0, R9, R0, R0   # 0x3e1e
        LD_LOCAL         R7, 24   # 0x3e22
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3e26
        MOV_P            R0, 1, R9, R0, R0   # 0x3e2a
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3e2e
        MOV_P            R0, 1, R12, R0, R0   # 0x3e32
        AND              R1, R2, R8, R0   # 0x3e36
        SETP_EQ_NP       P1, R0, R7, R12   # 0x3e3a
        MOV_P            R0, 1, R12, R0, R0   # 0x3e3e
        OR               R11, R0, R1, R0   # 0x3e42
        SEL              R0, 0, R14, R11, R0   # 0x3e46
        MOV_P            R11, 1, R0, R0, R0   # 0x3e4a
        OR               R0, R3, R5, R0   # 0x3e4e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e52
        MOV_P            R4, 0, R14, R0, R0   # 0x3e56
        OR               R0, R7, R6, R0   # 0x3e5a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e5e
        MOV_P            R11, 0, R14, R0, R0   # 0x3e62
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3e66
        MOV_P            R4, 0, R14, R0, R0   # 0x3e6a
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3e6e
        MOV_P            R11, 0, R14, R0, R0   # 0x3e72
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3e76
        MOV_P            R4, 0, R14, R0, R0   # 0x3e7a
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x3e7e
        MOV_P            R11, 0, R14, R0, R0   # 0x3e82
        C_FADD           R11, R11   # 0x3e86
        MOVI48           R0, 3212836864   # 0x3e88
        C_FADD           R11, R0   # 0x3e8e
        C_FADD           R4, R4   # 0x3e90
        MOVI48           R2, 1065353216   # 0x3e92
        FSUB             R13, R2, R4, R0   # 0x3e98
        MOVI48           R0, 1056964608   # 0x3e9c
        C_FMUL           R13, R0   # 0x3ea2
        C_FMUL           R11, R0   # 0x3ea4
        MOVI48           R6, 1056964608   # 0x3ea6
        FMUL             R0, R11, R11, R0   # 0x3eac
        FFMA_F0          R1, R13, R13, R0   # 0x3eb0
        C_FADD           R1, R2   # 0x3eb4
        MOVI48           R8, 1266679808   # 0x3eb6
        FMUL             R0, R1, R8, R0   # 0x3ebc
        MOVI48           R2, 8388608   # 0x3ec0
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x3ec6
        SEL              R0, 0, R0, R1, R0   # 0x3eca
        MOVI             R2, 24   # 0x3ece
        SEL              R2, 0, R2, R9, R0   # 0x3ed2
        SHRI             R3, R0, 23   # 0x3ed6
        SUB              R2, R3, R2, R0   # 0x3eda
        MOVI48           R7, 8388607   # 0x3ede
        C_AND            R0, R7   # 0x3ee4
        ADDI             R2, R2, -127   # 0x3ee6
        ANDI             R3, R2, 1   # 0x3eea
        SHLI             R3, R3, 23   # 0x3eee
        C_OR             R0, R3   # 0x3ef2
        C_ADD            R0, R10   # 0x3ef4
        RSQRT_F32        R3, R0, R0, R0   # 0x3ef6
        FMUL             R4, R0, R3, R0   # 0x3efa
        C_FMUL           R3, R6   # 0x3efe
        FNEG_F0          R5, R4, R0, R0   # 0x3f00
        FFMA_F0          R5, R5, R3, R6   # 0x3f04
        MOVI48           R9, 1056964608   # 0x3f08
        FFMA_ACC_F0      R4, R4, R5   # 0x3f0e
        FNEG_F0          R6, R4, R0, R0   # 0x3f10
        FFMA_ACC_F0      R0, R6, R4   # 0x3f14
        FFMA_ACC_F0      R3, R3, R5   # 0x3f16
        FFMA_F0          R0, R0, R3, R4   # 0x3f18
        ANDI             R2, R2, 1022   # 0x3f1c
        SHLI             R2, R2, 22   # 0x3f20
        C_ADD            R0, R2   # 0x3f24
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3f26
        MOV_P            R0, 0, R1, R0, R0   # 0x3f2a
        AND              R2, R1, R14, R0   # 0x3f2e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3f32
        MOV_P            R0, 0, R1, R0, R0   # 0x3f36
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3f3a
        SEL              R1, 0, R14, R0, R0   # 0x3f3e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3f42
        MOV_P            R0, 0, R1, R0, R0   # 0x3f46
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3f4a
        MOV_P            R0, 0, R14, R0, R0   # 0x3f4e
        AND              R1, R0, R14, R0   # 0x3f52
        FMUL             R2, R1, R8, R0   # 0x3f56
        MOVI48           R3, 8388608   # 0x3f5a
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3f60
        SEL              R3, 0, R2, R1, R0   # 0x3f64
        AND              R2, R3, R7, R0   # 0x3f68
        OR               R4, R2, R10, R0   # 0x3f6c
        RCP_F32          R5, R4, R0, R0   # 0x3f70
        FNEG_F0          R2, R4, R0, R0   # 0x3f74
        MOVI48           R8, 1065353216   # 0x3f78
        FFMA_F0          R6, R2, R5, R8   # 0x3f7e
        FFMA_ACC_F0      R5, R5, R6   # 0x3f82
        FFMA_F0          R6, R2, R5, R8   # 0x3f84
        FFMA_ACC_F0      R5, R5, R6   # 0x3f88
        FFMA_F0          R6, R2, R5, R8   # 0x3f8a
        FFMA_ACC_F0      R5, R6, R5   # 0x3f8e
        ADDI             R6, R5, -1   # 0x3f90
        FSUB             R7, R5, R6, R0   # 0x3f94
        C_FMUL           R7, R9   # 0x3f98
        FFMA_ACC_F0      R8, R2, R5   # 0x3f9a
        FFMA_F0          R4, R4, R7, R8   # 0x3f9c
        ANDI             R7, R5, 1   # 0x3fa0
        SETP_NE_NPI      P1, R0, R7, 0   # 0x3fa4
        SEL              R7, 1, R6, R5, R0   # 0x3fa8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x3fac
        SEL              R7, 2, R7, R5, R0   # 0x3fb0
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3fb4
        MOV_P            R7, 2, R6, R0, R0   # 0x3fb8
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x3fbc
        SEL              R4, 2, R7, R5, R0   # 0x3fc0
        ADDI             R6, R5, 1   # 0x3fc4
        FSUB             R5, R6, R5, R0   # 0x3fc8
        MOVI48           R7, 1056964608   # 0x3fcc
        C_FMUL           R5, R7   # 0x3fd2
        SEL              R7, 1, R6, R4, R0   # 0x3fd4
        FFMA_F0          R5, R2, R5, R8   # 0x3fd8
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3fdc
        SEL              R7, 1, R7, R4, R0   # 0x3fe0
        MOVI             R9, 0   # 0x3fe4
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x3fe8
        MOV_P            R7, 1, R6, R0, R0   # 0x3fec
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x3ff0
        MOV_P            R4, 1, R7, R0, R0   # 0x3ff4
        SHRI             R3, R3, 23   # 0x3ff8
        MOVI             R6, 24   # 0x3ffc
        SEL              R5, 0, R6, R9, R0   # 0x4000
        SUB              R3, R5, R3, R0   # 0x4004
        SHRI             R5, R4, 23   # 0x4008
        C_ADD            R5, R3   # 0x400c
        MOVI48           R3, 4294967170   # 0x400e
        C_SUB            R3, R5   # 0x4014
        SETP_LT_NP       P0, R0, R6, R3   # 0x4016
        ST_PRED_LOCAL    1, 228   # 0x401a
        MOVI             R6, 24   # 0x401e
        MOV_P            R3, 0, R6, R0, R0   # 0x4022
        ADDI             R6, R3, -1   # 0x4026
        MOVI             R7, 1   # 0x402a
        SHL              R6, R7, R6, R0   # 0x402e
        C_SHL            R7, R3   # 0x4032
        MOVI48           R8, 8388607   # 0x4034
        C_AND            R8, R4   # 0x403a
        MOVI48           R9, 8388608   # 0x403c
        C_OR             R9, R8   # 0x4042
        SHR              R3, R9, R3, R0   # 0x4044
        ADDI             R7, R7, -1   # 0x4048
        C_AND            R7, R9   # 0x404c
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x404e
        ST_PRED_LOCAL    1, 232   # 0x4052
        SETP_EQ_NP       P2, R0, R7, R6   # 0x4056
        SHLI             R6, R5, 23   # 0x405a
        C_OR             R6, R8   # 0x405e
        MOVI             R8, 0   # 0x4060
        MOVI48           R7, 1065353216   # 0x4064
        ST_LOCAL         R7, 152   # 0x406a
        FFMA_F0          R2, R2, R4, R7   # 0x406e
        ANDI             R4, R3, 1   # 0x4072
        SETP_NE_NPI      P0, R0, R4, 0   # 0x4076
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x407a
        PAND             P0, 1, 0   # 0x407e
        MOVI             R4, 0   # 0x4080
        SETP_LT_F_NP     P1, R0, R4, R2   # 0x4084
        POR              P0, 1, 0   # 0x4088
        PAND             P0, 2, 0   # 0x408a
        ADD              R2, R6, R10, R0   # 0x408c
        LD_PRED_LOCAL    2, 228   # 0x4090
        POR              P0, 1, 0   # 0x4094
        ADDI_P           R3, 0, R3, 1   # 0x4096
        LD_PRED_LOCAL    1, 228   # 0x409a
        MOV_P            R3, 0, R4, R0, R0   # 0x409e
        MOVI             R6, 0   # 0x40a2
        MOVI48           R4, 4294967169   # 0x40a6
        SETP_LT_NP       P0, R0, R4, R5   # 0x40ac
        MOV_P            R3, 0, R2, R0, R0   # 0x40b0
        MOVI             R2, 127   # 0x40b4
        SETP_LT_NP       P0, R0, R2, R5   # 0x40b8
        MOV_P            R3, 0, R12, R0, R0   # 0x40bc
        SETP_EQ_NP       P0, R0, R1, R12   # 0x40c0
        MOV_P            R3, 0, R6, R0, R0   # 0x40c4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x40c8
        MOV_P            R3, 0, R12, R0, R0   # 0x40cc
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x40d0
        MOVI48           R1, 2147483648   # 0x40d4
        C_AND            R0, R1   # 0x40da
        C_OR             R0, R3   # 0x40dc
        MOV_P            R0, 0, R14, R0, R0   # 0x40de
        MOVI48           R1, 1080452710   # 0x40e2
        ST_LOCAL         R1, 28   # 0x40e8
        C_FMUL           R13, R0   # 0x40ec
        ST_LOCAL         R13, 16   # 0x40ee
        C_FMUL           R11, R0   # 0x40f2
        ST_LOCAL         R11, 24   # 0x40f4
        MOVI48           R11, 8388607   # 0x40f8
        FNEG_F0          R0, R0, R0, R0   # 0x40fe
        ST_LOCAL         R0, 20   # 0x4102
        MOVI             R3, 0   # 0x4106
        MOVI             R4, 0   # 0x410a
        MOVI             R5, 0   # 0x410e
        MOVI             R0, 0   # 0x4112
        ST_LOCAL         R0, 32   # 0x4116
        ST_LOCAL         R0, 36   # 0x411a
        MOVI48           R0, 1065353216   # 0x411e
        ST_LOCAL         R0, 156   # 0x4124
        ST_LOCAL         R0, 160   # 0x4128
        MOVI             R0, 0   # 0x412c
        ST_LOCAL         R0, 116   # 0x4130
L4134:  ST_LOCAL         R5, 132   # 0x4134
        ST_LOCAL         R4, 128   # 0x4138
        ST_LOCAL         R3, 124   # 0x413c
        LD_LOCAL         R0, 20   # 0x4140
        ST_LOCAL         R0, 20   # 0x4144
        FABS_F0          R1, R0, R0, R0   # 0x4148
        MOVI48           R13, 1266679808   # 0x414c
        C_FMUL           R1, R13   # 0x4152
        AND              R2, R0, R14, R0   # 0x4154
        ST_LOCAL         R2, 96   # 0x4158
        MOVI48           R9, 2147483647   # 0x415c
        MOVI48           R14, 8388608   # 0x4162
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x4168
        ST_PRED_LOCAL    1, 232   # 0x416c
        ST_LOCAL         R1, 136   # 0x4170
        SEL              R0, 0, R1, R2, R0   # 0x4174
        ST_LOCAL         R0, 48   # 0x4178
        C_AND            R0, R11   # 0x417c
        C_OR             R0, R10   # 0x417e
        RCP_F32          R1, R0, R0, R0   # 0x4180
        FNEG_F0          R4, R0, R0, R0   # 0x4184
        FFMA_F0          R2, R4, R1, R10   # 0x4188
        FFMA_ACC_F0      R1, R1, R2   # 0x418c
        FFMA_F0          R2, R4, R1, R10   # 0x418e
        FFMA_ACC_F0      R1, R1, R2   # 0x4192
        FFMA_F0          R2, R4, R1, R10   # 0x4194
        FFMA_ACC_F0      R1, R2, R1   # 0x4198
        ADDI             R3, R1, -1   # 0x419a
        FSUB             R6, R1, R3, R0   # 0x419e
        MOVI48           R2, 1056964608   # 0x41a2
        C_FMUL           R6, R2   # 0x41a8
        MOVI48           R5, 1056964608   # 0x41aa
        FFMA_F0          R2, R4, R1, R10   # 0x41b0
        FFMA_F0          R0, R0, R6, R2   # 0x41b4
        ANDI             R6, R1, 1   # 0x41b8
        SETP_NE_NPI      P0, R0, R6, 0   # 0x41bc
        SEL              R6, 0, R3, R1, R0   # 0x41c0
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x41c4
        SEL              R6, 1, R6, R1, R0   # 0x41c8
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x41cc
        MOV_P            R6, 1, R3, R0, R0   # 0x41d0
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x41d4
        SEL              R6, 1, R6, R1, R0   # 0x41d8
        ADDI             R0, R1, 1   # 0x41dc
        FSUB             R1, R0, R1, R0   # 0x41e0
        SEL              R3, 0, R0, R6, R0   # 0x41e4
        C_FMUL           R1, R5   # 0x41e8
        MOVI48           R12, 1056964608   # 0x41ea
        FFMA_F0          R1, R4, R1, R2   # 0x41f0
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x41f4
        SEL              R7, 0, R3, R6, R0   # 0x41f8
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x41fc
        MOV_P            R7, 0, R0, R0, R0   # 0x4200
        LD_LOCAL         R0, 24   # 0x4204
        ST_LOCAL         R0, 24   # 0x4208
        FABS_F0          R1, R0, R0, R0   # 0x420c
        C_FMUL           R1, R13   # 0x4210
        AND              R3, R0, R9, R0   # 0x4212
        MOVI48           R5, 2147483647   # 0x4216
        ST_LOCAL         R3, 104   # 0x421c
        SETP_LT_U_NP     P0, R0, R3, R14   # 0x4220
        ST_PRED_LOCAL    1, 228   # 0x4224
        ST_LOCAL         R1, 144   # 0x4228
        SEL              R0, 0, R1, R3, R0   # 0x422c
        ST_LOCAL         R0, 40   # 0x4230
        C_AND            R0, R11   # 0x4234
        OR               R8, R0, R10, R0   # 0x4236
        RCP_F32          R3, R8, R0, R0   # 0x423a
        FNEG_F0          R1, R8, R0, R0   # 0x423e
        ST_LOCAL         R1, 12   # 0x4242
        FFMA_F0          R9, R1, R3, R10   # 0x4246
        FFMA_ACC_F0      R3, R3, R9   # 0x424a
        FFMA_F0          R9, R1, R3, R10   # 0x424c
        FFMA_ACC_F0      R3, R3, R9   # 0x4250
        FFMA_F0          R9, R1, R3, R10   # 0x4252
        FFMA_ACC_F0      R3, R9, R3   # 0x4256
        MOVI48           R0, 1065353216   # 0x4258
        ADDI             R10, R3, -1   # 0x425e
        FSUB             R11, R3, R10, R0   # 0x4262
        C_FMUL           R11, R12   # 0x4266
        FFMA_F0          R9, R1, R3, R0   # 0x4268
        FFMA_F0          R8, R8, R11, R9   # 0x426c
        ANDI             R11, R3, 1   # 0x4270
        SETP_NE_NPI      P1, R0, R11, 0   # 0x4274
        SEL              R11, 1, R10, R3, R0   # 0x4278
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x427c
        SEL              R12, 0, R11, R3, R0   # 0x4280
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x4284
        MOV_P            R12, 0, R10, R0, R0   # 0x4288
        LD_LOCAL         R1, 16   # 0x428c
        ST_LOCAL         R1, 16   # 0x4290
        FABS_F0          R0, R1, R0, R0   # 0x4294
        C_FMUL           R0, R13   # 0x4298
        C_AND            R1, R5   # 0x429a
        ST_LOCAL         R1, 100   # 0x429c
        SETP_LT_U_NP     P0, R0, R1, R14   # 0x42a0
        ST_PRED_LOCAL    1, 236   # 0x42a4
        ST_LOCAL         R0, 140   # 0x42a8
        SEL              R10, 0, R0, R1, R0   # 0x42ac
        MOVI48           R0, 8388607   # 0x42b0
        AND              R8, R10, R0, R0   # 0x42b6
        MOVI48           R0, 1065353216   # 0x42ba
        OR               R14, R8, R0, R0   # 0x42c0
        RCP_F32          R11, R14, R0, R0   # 0x42c4
        FNEG_F0          R8, R14, R0, R0   # 0x42c8
        FFMA_F0          R13, R8, R11, R0   # 0x42cc
        FFMA_ACC_F0      R11, R11, R13   # 0x42d0
        FFMA_F0          R13, R8, R11, R0   # 0x42d2
        FFMA_ACC_F0      R11, R11, R13   # 0x42d6
        FFMA_F0          R13, R8, R11, R0   # 0x42d8
        MOVI48           R5, 1065353216   # 0x42dc
        FFMA_F0          R13, R13, R11, R11   # 0x42e2
        ADDI             R1, R13, -1   # 0x42e6
        FSUB             R0, R13, R1, R0   # 0x42ea
        MOVI48           R11, 1056964608   # 0x42ee
        C_FMUL           R0, R11   # 0x42f4
        FFMA_F0          R11, R8, R13, R5   # 0x42f6
        FFMA_F0          R0, R14, R0, R11   # 0x42fa
        ANDI             R14, R13, 1   # 0x42fe
        SETP_NE_NPI      P0, R0, R14, 0   # 0x4302
        SEL              R14, 0, R1, R13, R0   # 0x4306
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x430a
        SEL              R5, 2, R14, R13, R0   # 0x430e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4312
        MOV_P            R5, 2, R1, R0, R0   # 0x4316
        MOVI             R14, 0   # 0x431a
        SETP_LT_F_NP     P2, R0, R14, R2   # 0x431e
        MOV_P            R6, 2, R7, R0, R0   # 0x4322
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x4326
        SEL              R7, 2, R12, R3, R0   # 0x432a
        ADDI             R0, R3, 1   # 0x432e
        FSUB             R1, R0, R3, R0   # 0x4332
        SEL              R2, 1, R0, R7, R0   # 0x4336
        MOVI48           R12, 1056964608   # 0x433a
        C_FMUL           R1, R12   # 0x4340
        LD_LOCAL         R3, 12   # 0x4342
        FFMA_F0          R1, R3, R1, R9   # 0x4346
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x434a
        SEL              R3, 1, R2, R7, R0   # 0x434e
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x4352
        MOV_P            R3, 1, R0, R0, R0   # 0x4356
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x435a
        SEL              R2, 1, R5, R13, R0   # 0x435e
        ADDI             R0, R13, 1   # 0x4362
        FSUB             R1, R0, R13, R0   # 0x4366
        C_FMUL           R1, R12   # 0x436a
        SEL              R5, 0, R0, R2, R0   # 0x436c
        FFMA_F0          R1, R8, R1, R11   # 0x4370
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x4374
        SEL              R5, 0, R5, R2, R0   # 0x4378
        MOVI             R12, 0   # 0x437c
        SETP_LT_F_NP     P0, R0, R12, R1   # 0x4380
        MOV_P            R5, 0, R0, R0, R0   # 0x4384
        SETP_LT_F_NP     P0, R0, R12, R11   # 0x4388
        MOV_P            R2, 0, R5, R0, R0   # 0x438c
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x4390
        MOV_P            R7, 0, R3, R0, R0   # 0x4394
        LD_LOCAL         R0, 48   # 0x4398
        SHRI             R0, R0, 23   # 0x439c
        MOVI             R9, 24   # 0x43a0
        LD_PRED_LOCAL    1, 232   # 0x43a4
        SEL              R1, 0, R9, R12, R0   # 0x43a8
        SUB              R0, R1, R0, R0   # 0x43ac
        SHRI             R1, R6, 23   # 0x43b0
        ADD              R5, R1, R0, R0   # 0x43b4
        MOVI48           R0, 4294967170   # 0x43b8
        C_SUB            R0, R5   # 0x43be
        SETP_LT_NP       P0, R0, R9, R0   # 0x43c0
        ST_PRED_LOCAL    1, 232   # 0x43c4
        MOV_P            R0, 0, R9, R0, R0   # 0x43c8
        MOVI             R14, 1   # 0x43cc
        SHL              R1, R14, R0, R0   # 0x43d0
        ADDI             R1, R1, -1   # 0x43d4
        MOVI48           R3, 1065353216   # 0x43d8
        FFMA_ACC_F0      R3, R4, R6   # 0x43de
        MOVI48           R4, 8388607   # 0x43e0
        C_AND            R6, R4   # 0x43e6
        MOVI48           R4, 8388608   # 0x43e8
        C_OR             R4, R6   # 0x43ee
        C_AND            R1, R4   # 0x43f0
        C_SHR            R4, R0   # 0x43f2
        ADDI             R0, R0, -1   # 0x43f4
        SHL              R0, R14, R0, R0   # 0x43f8
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x43fc
        ST_PRED_LOCAL    1, 240   # 0x4400
        SETP_EQ_NP       P1, R0, R1, R0   # 0x4404
        SHLI             R0, R5, 23   # 0x4408
        C_OR             R0, R6   # 0x440c
        ANDI             R1, R4, 1   # 0x440e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4412
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4416
        PAND             P0, 2, 0   # 0x441a
        MOVI             R13, 0   # 0x441c
        SETP_LT_F_NP     P2, R0, R13, R3   # 0x4420
        POR              P0, 2, 0   # 0x4424
        PAND             P0, 1, 0   # 0x4426
        LD_PRED_LOCAL    2, 236   # 0x4428
        POR              P0, 1, 0   # 0x442c
        ADDI_P           R4, 0, R4, 1   # 0x442e
        LD_PRED_LOCAL    1, 232   # 0x4432
        MOV_P            R4, 0, R12, R0, R0   # 0x4436
        MOVI48           R3, 1065353216   # 0x443a
        C_ADD            R0, R3   # 0x4440
        MOVI48           R1, 4294967169   # 0x4442
        SETP_LT_NP       P0, R0, R1, R5   # 0x4448
        MOV_P            R4, 0, R0, R0, R0   # 0x444c
        SHRI             R0, R10, 23   # 0x4450
        LD_PRED_LOCAL    1, 236   # 0x4454
        SEL              R1, 0, R9, R12, R0   # 0x4458
        SUB              R0, R1, R0, R0   # 0x445c
        SHRI             R1, R2, 23   # 0x4460
        ADD              R6, R1, R0, R0   # 0x4464
        MOVI48           R0, 4294967170   # 0x4468
        C_SUB            R0, R6   # 0x446e
        SETP_LT_NP       P0, R0, R9, R0   # 0x4470
        ST_PRED_LOCAL    1, 232   # 0x4474
        MOV_P            R0, 0, R9, R0, R0   # 0x4478
        SHL              R1, R14, R0, R0   # 0x447c
        ADDI             R1, R1, -1   # 0x4480
        FFMA_ACC_F0      R3, R8, R2   # 0x4484
        MOVI48           R8, 8388607   # 0x4486
        C_AND            R8, R2   # 0x448c
        MOVI48           R11, 8388608   # 0x448e
        OR               R2, R8, R11, R0   # 0x4494
        C_AND            R1, R2   # 0x4498
        C_SHR            R2, R0   # 0x449a
        ADDI             R0, R0, -1   # 0x449c
        SHL              R0, R14, R0, R0   # 0x44a0
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x44a4
        ST_PRED_LOCAL    1, 236   # 0x44a8
        SETP_EQ_NP       P2, R0, R1, R0   # 0x44ac
        SHLI             R0, R6, 23   # 0x44b0
        C_OR             R0, R8   # 0x44b4
        ANDI             R1, R2, 1   # 0x44b6
        SETP_NE_NPI      P0, R0, R1, 0   # 0x44ba
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x44be
        PAND             P0, 1, 0   # 0x44c2
        SETP_LT_F_NP     P1, R0, R13, R3   # 0x44c4
        POR              P0, 1, 0   # 0x44c8
        PAND             P0, 2, 0   # 0x44ca
        LD_PRED_LOCAL    2, 232   # 0x44cc
        POR              P0, 1, 0   # 0x44d0
        ADDI_P           R2, 0, R2, 1   # 0x44d2
        LD_PRED_LOCAL    1, 232   # 0x44d6
        MOV_P            R2, 0, R12, R0, R0   # 0x44da
        MOVI48           R8, 1065353216   # 0x44de
        C_ADD            R0, R8   # 0x44e4
        MOVI48           R1, 4294967169   # 0x44e6
        SETP_LT_NP       P0, R0, R1, R6   # 0x44ec
        MOV_P            R2, 0, R0, R0, R0   # 0x44f0
        LD_LOCAL         R0, 40   # 0x44f4
        SHRI             R0, R0, 23   # 0x44f8
        LD_PRED_LOCAL    1, 228   # 0x44fc
        SEL              R1, 0, R9, R12, R0   # 0x4500
        SUB              R0, R1, R0, R0   # 0x4504
        SHRI             R1, R7, 23   # 0x4508
        C_ADD            R1, R0   # 0x450c
        MOVI48           R0, 4294967170   # 0x450e
        SUB              R3, R0, R1, R0   # 0x4514
        SETP_LT_NP       P0, R0, R9, R3   # 0x4518
        ST_PRED_LOCAL    1, 228   # 0x451c
        MOVI             R14, 24   # 0x4520
        MOV_P            R3, 0, R9, R0, R0   # 0x4524
        MOVI             R9, 1   # 0x4528
        LD_LOCAL         R0, 12   # 0x452c
        FFMA_ACC_F0      R8, R0, R7   # 0x4530
        MOVI48           R13, 1065353216   # 0x4532
        MOVI48           R0, 8388607   # 0x4538
        C_AND            R7, R0   # 0x453e
        SHL              R0, R9, R3, R0   # 0x4540
        ADDI             R0, R0, -1   # 0x4544
        OR               R10, R7, R11, R0   # 0x4548
        AND              R11, R10, R0, R0   # 0x454c
        SHR              R0, R10, R3, R0   # 0x4550
        ADDI             R3, R3, -1   # 0x4554
        SHL              R3, R9, R3, R0   # 0x4558
        SETP_LT_U_NP     P0, R0, R3, R11   # 0x455c
        ST_PRED_LOCAL    1, 232   # 0x4560
        SETP_EQ_NP       P0, R0, R11, R3   # 0x4564
        ST_PRED_LOCAL    1, 236   # 0x4568
        MOVI48           R11, 8388607   # 0x456c
        SHLI             R3, R1, 23   # 0x4572
        C_OR             R3, R7   # 0x4576
        ANDI             R7, R0, 1   # 0x4578
        SETP_NE_NPI      P0, R0, R7, 0   # 0x457c
        MOVI             R7, 0   # 0x4580
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x4584
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x4588
        PAND             P0, 2, 0   # 0x458c
        POR              P0, 1, 0   # 0x458e
        LD_PRED_LOCAL    2, 232   # 0x4590
        PAND             P0, 1, 0   # 0x4594
        C_ADD            R3, R13   # 0x4596
        LD_PRED_LOCAL    2, 228   # 0x4598
        POR              P0, 1, 0   # 0x459c
        ADDI_P           R0, 0, R0, 1   # 0x459e
        LD_PRED_LOCAL    1, 228   # 0x45a2
        MOV_P            R0, 0, R12, R0, R0   # 0x45a6
        MOVI48           R7, 4294967169   # 0x45aa
        SETP_LT_NP       P0, R0, R7, R1   # 0x45b0
        MOV_P            R0, 0, R3, R0, R0   # 0x45b4
        MOVI             R7, 127   # 0x45b8
        SETP_LT_NP       P0, R0, R7, R5   # 0x45bc
        SETP_LT_NP       P1, R0, R7, R6   # 0x45c0
        SETP_LT_NP       P2, R0, R7, R1   # 0x45c4
        MOVI48           R3, 2139095040   # 0x45c8
        MOV_P            R0, 2, R3, R0, R0   # 0x45ce
        MOV_P            R2, 1, R3, R0, R0   # 0x45d2
        LD_LOCAL         R7, 100   # 0x45d6
        SETP_EQ_NP       P1, R0, R7, R3   # 0x45da
        MOV_P            R2, 1, R12, R0, R0   # 0x45de
        LD_LOCAL         R6, 104   # 0x45e2
        SETP_EQ_NP       P1, R0, R6, R3   # 0x45e6
        MOV_P            R0, 1, R12, R0, R0   # 0x45ea
        MOV_P            R4, 0, R3, R0, R0   # 0x45ee
        LD_LOCAL         R5, 96   # 0x45f2
        SETP_EQ_NP       P0, R0, R5, R3   # 0x45f6
        MOV_P            R4, 0, R12, R0, R0   # 0x45fa
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x45fe
        MOV_P            R4, 0, R3, R0, R0   # 0x4602
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4606
        MOV_P            R0, 0, R3, R0, R0   # 0x460a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x460e
        C_MOV            R1, R7   # 0x4612
        MOV_P            R2, 0, R3, R0, R0   # 0x4614
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x4618
        SETP_LT_U_NP     P1, R0, R3, R6   # 0x461c
        SETP_LT_U_NP     P2, R0, R3, R5   # 0x4620
        MOVI48           R5, 2147483648   # 0x4624
        LD_LOCAL         R1, 20   # 0x462a
        C_AND            R1, R5   # 0x462e
        LD_LOCAL         R3, 24   # 0x4630
        C_AND            R3, R5   # 0x4634
        LD_LOCAL         R6, 16   # 0x4636
        C_AND            R5, R6   # 0x463a
        C_OR             R2, R5   # 0x463c
        C_OR             R3, R0   # 0x463e
        C_OR             R4, R1   # 0x4640
        MOVI48           R0, 2147483647   # 0x4642
        MOV_P            R4, 2, R0, R0, R0   # 0x4648
        MOV_P            R3, 1, R0, R0, R0   # 0x464c
        MOV_P            R2, 0, R0, R0, R0   # 0x4650
        MOVI48           R1, 4294967295   # 0x4654
        MOVI48           R0, 4294967295   # 0x465a
        ST_LOCAL         R0, 40   # 0x4660
        ST_GLOBAL        R1, R15, 100   # 0x4664
        MOVI48           R0, 1900671690   # 0x4668
        ST_LOCAL         R0, 12   # 0x466e
        LD_LOCAL         R0, 28   # 0x4672
        FNEG_F0          R0, R0, R0, R0   # 0x4676
        ST_LOCAL         R4, 68   # 0x467a
        C_FMUL           R0, R4   # 0x467e
        ST_LOCAL         R0, 72   # 0x4680
        LD_LOCAL         R0, 32   # 0x4684
        FNEG_F0          R0, R0, R0, R0   # 0x4688
        ST_LOCAL         R2, 60   # 0x468c
        C_FMUL           R0, R2   # 0x4690
        ST_LOCAL         R0, 76   # 0x4692
        LD_LOCAL         R0, 36   # 0x4696
        FNEG_F0          R0, R0, R0, R0   # 0x469a
        ST_LOCAL         R3, 64   # 0x469e
        C_FMUL           R0, R3   # 0x46a2
        ST_LOCAL         R0, 80   # 0x46a4
L46a8:  MOVI             R0, 32   # 0x46a8
        SUB              R1, R0, R12, R0   # 0x46ac
        MOVI48           R0, 321332815   # 0x46b0
        SHL              R1, R0, R1, R0   # 0x46b6
        MOVI48           R4, 642665631   # 0x46ba
        SHR              R2, R4, R12, R0   # 0x46c0
        C_OR             R1, R2   # 0x46c4
        ADDI             R2, R12, -32   # 0x46c6
        SHR              R2, R0, R2, R0   # 0x46ca
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x46ce
        MOV_P            R2, 0, R1, R0, R0   # 0x46d2
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x46d6
        MOV_P            R2, 0, R4, R0, R0   # 0x46da
        ANDI             R1, R2, 1   # 0x46de
        SETP_NE_NPI      P0, R0, R1, 0   # 0x46e2
        BRA_PRED         4, L489a   # 0x46e6
        MOVI             R0, 2   # 0x46ea
        LD_GLOBAL        R5, R0, 28   # 0x46ee
        SHLI             R1, R12, 3   # 0x46f2
        ADDI             R1, R1, 2816   # 0x46f6
        LD_GLOBAL_IDX    R13, R5, R1, 0, 0   # 0x46fa
        ADDI             R0, R12, 1   # 0x46fe
        ST_LOCAL         R0, 48   # 0x4702
        MULI             R8, R13, 24   # 0x4706
        ADDI             R1, R8, 3328   # 0x470a
        LD_GLOBAL_IDX    R3, R5, R1, 0, 0   # 0x470e
        ADDI             R1, R8, 3340   # 0x4712
        LD_GLOBAL_IDX    R1, R5, R1, 0, 0   # 0x4716
        MULI             R0, R0, 24   # 0x471a
        ADDI             R6, R0, 3328   # 0x471e
        LD_GLOBAL_IDX    R6, R5, R6, 0, 0   # 0x4722
        ADDI             R7, R0, 3340   # 0x4726
        LD_GLOBAL_IDX    R7, R5, R7, 0, 0   # 0x472a
        LD_LOCAL         R2, 68   # 0x472e
        ST_LOCAL         R9, 52   # 0x4732
        LD_LOCAL         R9, 72   # 0x4736
        FFMA_F0          R4, R7, R2, R9   # 0x473a
        ST_LOCAL         R4, 56   # 0x473e
        FFMA_F0          R12, R6, R2, R9   # 0x4742
        FFMA_F0          R4, R1, R2, R9   # 0x4746
        FFMA_F0          R14, R3, R2, R9   # 0x474a
        ADDI             R3, R0, 3320   # 0x474e
        LD_GLOBAL_IDX    R3, R5, R3, 0, 0   # 0x4752
        ADDI             R6, R8, 3320   # 0x4756
        LD_GLOBAL_IDX    R7, R5, R6, 0, 0   # 0x475a
        ADDI             R6, R8, 3332   # 0x475e
        LD_GLOBAL_IDX    R11, R5, R6, 0, 0   # 0x4762
        ADDI             R6, R0, 3332   # 0x4766
        LD_GLOBAL_IDX    R6, R5, R6, 0, 0   # 0x476a
        LD_LOCAL         R1, 64   # 0x476e
        LD_LOCAL         R2, 80   # 0x4772
        FFMA_F0          R6, R6, R1, R2   # 0x4776
        FFMA_F0          R11, R11, R1, R2   # 0x477a
        FFMA_F0          R7, R7, R1, R2   # 0x477e
        FFMA_F0          R3, R3, R1, R2   # 0x4782
        ADDI             R10, R8, 3336   # 0x4786
        ADDI             R8, R8, 3324   # 0x478a
        LD_GLOBAL_IDX    R9, R5, R8, 0, 0   # 0x478e
        LD_GLOBAL_IDX    R10, R5, R10, 0, 0   # 0x4792
        ADDI             R8, R0, 3324   # 0x4796
        LD_GLOBAL_IDX    R2, R5, R8, 0, 0   # 0x479a
        ADDI             R0, R0, 3336   # 0x479e
        LD_GLOBAL_IDX    R0, R5, R0, 0, 0   # 0x47a2
        LD_LOCAL         R1, 60   # 0x47a6
        LD_LOCAL         R5, 76   # 0x47aa
        FFMA_F0          R8, R0, R1, R5   # 0x47ae
        FFMA_F0          R2, R2, R1, R5   # 0x47b2
        FFMA_F0          R0, R10, R1, R5   # 0x47b6
        FFMA_F0          R1, R9, R1, R5   # 0x47ba
        FMAX             R9, R1, R0, R0   # 0x47be
        C_FMIN           R1, R0   # 0x47c2
        FMAX             R0, R7, R11, R0   # 0x47c4
        C_FMIN           R7, R11   # 0x47c8
        FMAX             R10, R2, R8, R0   # 0x47ca
        FMAX             R11, R3, R6, R0   # 0x47ce
        C_FMIN           R11, R10   # 0x47d2
        C_FMAX           R7, R1   # 0x47d4
        C_FMIN           R0, R9   # 0x47d6
        FMIN             R1, R14, R4, R0   # 0x47d8
        C_FMAX           R14, R4   # 0x47dc
        LD_LOCAL         R5, 56   # 0x47de
        FMAX             R4, R12, R5, R0   # 0x47e2
        LD_LOCAL         R9, 12   # 0x47e6
        C_FMIN           R4, R9   # 0x47ea
        C_FMIN           R14, R9   # 0x47ec
        C_FMIN           R14, R0   # 0x47ee
        MOVI             R0, 0   # 0x47f0
        C_FMAX           R1, R0   # 0x47f4
        C_FMAX           R1, R7   # 0x47f6
        C_FMIN           R4, R11   # 0x47f8
        MOVI48           R11, 8388607   # 0x47fa
        C_FMIN           R2, R8   # 0x4800
        C_FMIN           R3, R6   # 0x4802
        C_FMAX           R3, R2   # 0x4804
        C_FMIN           R12, R5   # 0x4806
        C_FMAX           R12, R0   # 0x4808
        C_FMAX           R12, R3   # 0x480a
        SETP_LE_F_NP     P1, R0, R12, R4   # 0x480c
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x4810
        ST_PRED_LOCAL    1, 232   # 0x4814
        SETP_LE_F_NP     P0, R0, R1, R14   # 0x4818
        ST_PRED_LOCAL    1, 228   # 0x481c
        PAND             P2, 1, 0   # 0x4820
        MOVI             R3, 24   # 0x4822
        LD_LOCAL         R5, 52   # 0x4826
        SEL              R0, 2, R5, R3, R0   # 0x482a
        LD_LOCAL         R2, 48   # 0x482e
        LD_PRED_LOCAL    1, 232   # 0x4832
        SEL              R1, 0, R2, R13, R0   # 0x4836
        ST_GLOBAL_IDX    R1, R15, R0, 1, 100   # 0x483a
        SEL              R0, 0, R13, R2, R0   # 0x483e
        MOV_P            R13, 1, R2, R0, R0   # 0x4842
        LD_PRED_LOCAL    1, 228   # 0x4846
        POR              P1, 1, 0   # 0x484a
        ADDI             R4, R5, -1   # 0x484c
        SEL              R1, 1, R3, R4, R0   # 0x4850
        MOVI             R14, 24   # 0x4854
        MOV_P            R1, 2, R3, R0, R0   # 0x4858
        LD_GLOBAL_IDX    R12, R15, R1, 1, 100   # 0x485c
        MOV_P            R12, 1, R13, R0, R0   # 0x4860
        MOV_P            R4, 1, R5, R0, R0   # 0x4864
        ADDI             R1, R5, 1   # 0x4868
        MOV_P            R4, 2, R1, R0, R0   # 0x486c
        MOV_P            R12, 2, R0, R0, R0   # 0x4870
        LD_LOCAL         R0, 44   # 0x4874
        C_ADDI           R0, 1   # 0x4878
        ST_LOCAL         R0, 44   # 0x487a
        SETP_NE_NPI      P0, R0, R12, -1   # 0x487e
        C_MOV            R9, R4   # 0x4882
        BRA_PRED         0, L46a8   # 0x4884
        MOVI48           R12, 4294967295   # 0x4888
        SETP_EQ_NPI      P0, R0, R12, -1   # 0x488e
        BRA_PRED         4, L48a4   # 0x4892
        BRA              L4aae   # 0x4896
L489a:  C_MOV            R4, R9   # 0x489a
        SETP_EQ_NPI      P0, R0, R12, -1   # 0x489c
        BRA_PRED         0, L4aae   # 0x48a0
L48a4:  MOVI48           R10, 2147483647   # 0x48a4
        MOVI48           R13, 8388608   # 0x48aa
        MOVI             R8, 0   # 0x48b0
L48b4:  MOVI             R0, 32   # 0x48b4
        SUB              R1, R0, R12, R0   # 0x48b8
        MOVI48           R3, 321332815   # 0x48bc
        SHL              R0, R3, R1, R0   # 0x48c2
        MOVI48           R6, 642665631   # 0x48c6
        SHR              R2, R6, R12, R0   # 0x48cc
        C_OR             R0, R2   # 0x48d0
        ADDI             R2, R12, -32   # 0x48d2
        C_SHR            R3, R2   # 0x48d6
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x48d8
        MOV_P            R3, 0, R0, R0, R0   # 0x48dc
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x48e0
        MOV_P            R3, 0, R6, R0, R0   # 0x48e4
        ANDI             R0, R3, 1   # 0x48e8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x48ec
        BRA_PRED         0, L4ab4   # 0x48f0
        MOVI48           R3, 1826150832   # 0x48f4
        SHL              R0, R3, R1, R0   # 0x48fa
        MOVI48           R5, 3652301664   # 0x48fe
        SHR              R1, R5, R12, R0   # 0x4904
        C_OR             R0, R1   # 0x4908
        SHR              R2, R3, R2, R0   # 0x490a
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x490e
        MOV_P            R2, 0, R0, R0, R0   # 0x4912
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x4916
        MOV_P            R2, 0, R5, R0, R0   # 0x491a
        MOVI             R0, 2   # 0x491e
        LD_GLOBAL        R0, R0, 28   # 0x4922
        C_SHLI           R12, 3   # 0x4926
        ADDI             R1, R12, 2820   # 0x4928
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x492c
        ADDI             R3, R12, 2816   # 0x4930
        LD_GLOBAL_IDX    R9, R0, R3, 0, 0   # 0x4934
        ANDI             R0, R2, 1   # 0x4938
        SETP_NE_NPI      P0, R0, R0, 0   # 0x493c
        BRA_PRED         4, L4a94   # 0x4940
        ADD              R12, R9, R1, R0   # 0x4944
L4948:  MULI             R0, R9, 40   # 0x4948
        MOVI             R1, 2   # 0x494c
        LD_GLOBAL        R1, R1, 28   # 0x4950
        LD_GLOBAL_IDX    R2, R1, R0, 0, 4   # 0x4954
        LD_LOCAL         R3, 32   # 0x4958
        FSUB             R3, R3, R2, R0   # 0x495c
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x4960
        LD_LOCAL         R5, 36   # 0x4964
        FSUB             R5, R5, R2, R0   # 0x4968
        LD_LOCAL         R2, 24   # 0x496c
        FMUL             R2, R2, R5, R0   # 0x4970
        LD_LOCAL         R6, 16   # 0x4974
        FFMA_ACC_F0      R2, R3, R6   # 0x4978
        LD_GLOBAL_IDX    R6, R1, R0, 0, 8   # 0x497a
        LD_LOCAL         R7, 28   # 0x497e
        FSUB             R6, R7, R6, R0   # 0x4982
        LD_LOCAL         R7, 20   # 0x4986
        FFMA_ACC_F0      R2, R6, R7   # 0x498a
        C_FMUL           R5, R5   # 0x498c
        FFMA_F0          R3, R3, R3, R5   # 0x498e
        FFMA_ACC_F0      R3, R6, R6   # 0x4992
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4994
        FNEG_F0          R1, R0, R0, R0   # 0x4998
        FFMA_F0          R0, R0, R1, R3   # 0x499c
        FNEG_F0          R0, R0, R0, R0   # 0x49a0
        FFMA_F0          R1, R2, R2, R0   # 0x49a4
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x49a8
        BRA_PRED         4, L4a8a   # 0x49ac
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x49b0
        SEL              R0, 0, R14, R8, R0   # 0x49b4
        MOVI48           R3, 1266679808   # 0x49b8
        FMUL             R3, R1, R3, R0   # 0x49be
        SEL              R3, 0, R3, R1, R0   # 0x49c2
        AND              R5, R3, R11, R0   # 0x49c6
        SHRI             R3, R3, 23   # 0x49ca
        SUB              R0, R3, R0, R0   # 0x49ce
        ADDI             R0, R0, -127   # 0x49d2
        ANDI             R3, R0, 1   # 0x49d6
        SHLI             R3, R3, 23   # 0x49da
        C_OR             R3, R5   # 0x49de
        MOVI48           R5, 1065353216   # 0x49e0
        C_ADD            R3, R5   # 0x49e6
        RSQRT_F32        R5, R3, R0, R0   # 0x49e8
        FMUL             R6, R3, R5, R0   # 0x49ec
        MOVI48           R8, 1056964608   # 0x49f0
        C_FMUL           R5, R8   # 0x49f6
        FNEG_F0          R7, R6, R0, R0   # 0x49f8
        FFMA_F0          R7, R7, R5, R8   # 0x49fc
        FFMA_ACC_F0      R6, R6, R7   # 0x4a00
        FNEG_F0          R8, R6, R0, R0   # 0x4a02
        FFMA_ACC_F0      R3, R8, R6   # 0x4a06
        MOVI             R8, 0   # 0x4a08
        FFMA_ACC_F0      R5, R5, R7   # 0x4a0c
        FFMA_F0          R3, R3, R5, R6   # 0x4a0e
        ANDI             R0, R0, 1022   # 0x4a12
        SHLI             R0, R0, 22   # 0x4a16
        C_ADD            R0, R3   # 0x4a1a
        MOVI48           R6, 2139095040   # 0x4a1c
        SETP_EQ_NP       P0, R0, R1, R6   # 0x4a22
        MOV_P            R0, 0, R1, R0, R0   # 0x4a26
        AND              R3, R1, R10, R0   # 0x4a2a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4a2e
        MOV_P            R0, 0, R1, R0, R0   # 0x4a32
        SETP_LT_NPI      P0, R0, R1, 0   # 0x4a36
        SEL              R1, 0, R10, R0, R0   # 0x4a3a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4a3e
        MOV_P            R0, 0, R1, R0, R0   # 0x4a42
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x4a46
        MOV_P            R0, 0, R10, R0, R0   # 0x4a4a
        FNEG_F0          R1, R2, R0, R0   # 0x4a4e
        FSUB             R2, R0, R2, R0   # 0x4a52
        FSUB             R0, R1, R0, R0   # 0x4a56
        MOVI48           R3, 953267991   # 0x4a5a
        SETP_LE_F_NP     P0, R0, R0, R3   # 0x4a60
        MOV_P            R0, 0, R2, R0, R0   # 0x4a64
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x4a68
        LD_LOCAL         R2, 12   # 0x4a6c
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x4a70
        PAND             P0, 0, 1   # 0x4a74
        LD_LOCAL         R1, 40   # 0x4a76
        MOV_P            R1, 0, R9, R0, R0   # 0x4a7a
        ST_LOCAL         R1, 40   # 0x4a7e
        MOV_P            R2, 0, R0, R0, R0   # 0x4a82
        ST_LOCAL         R2, 12   # 0x4a86
L4a8a:  C_ADDI           R9, 1   # 0x4a8a
        SETP_LT_NP       P0, R0, R9, R12   # 0x4a8c
        BRA_PRED         0, L4948   # 0x4a90
L4a94:  LD_LOCAL         R0, 44   # 0x4a94
        C_ADDI           R0, 1   # 0x4a98
        ST_LOCAL         R0, 44   # 0x4a9a
        ADDI             R4, R4, -1   # 0x4a9e
        LD_GLOBAL_IDX    R12, R15, R4, 1, 100   # 0x4aa2
        SETP_EQ_NPI      P0, R0, R12, -1   # 0x4aa6
        BRA_PRED         4, L48b4   # 0x4aaa
L4aae:  MOVI48           R12, 4294967295   # 0x4aae
L4ab4:  C_MOV            R9, R4   # 0x4ab4
        SETP_NE_NPI      P0, R0, R12, -1   # 0x4ab6
        BRA_PRED         0, L46a8   # 0x4aba
        LD_LOCAL         R13, 24   # 0x4abe
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x4ac2
        BRA_PRED         4, L4cdc   # 0x4ac6
        MOVI48           R0, 3212836864   # 0x4aca
        LD_LOCAL         R1, 36   # 0x4ad0
        FSUB             R12, R0, R1, R0   # 0x4ad4
        MOVI48           R0, 8388608   # 0x4ad8
        LD_LOCAL         R14, 104   # 0x4ade
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4ae2
        ST_PRED_LOCAL    1, 228   # 0x4ae6
        MOVI48           R9, 8388608   # 0x4aea
        LD_LOCAL         R0, 144   # 0x4af0
        SEL              R0, 0, R0, R14, R0   # 0x4af4
        AND              R1, R0, R11, R0   # 0x4af8
        MOVI48           R8, 1065353216   # 0x4afc
        OR               R6, R1, R8, R0   # 0x4b02
        RCP_F32          R1, R6, R0, R0   # 0x4b06
        FNEG_F0          R4, R6, R0, R0   # 0x4b0a
        FFMA_F0          R3, R4, R1, R8   # 0x4b0e
        FFMA_ACC_F0      R1, R1, R3   # 0x4b12
        FABS_F0          R3, R12, R0, R0   # 0x4b14
        MOVI48           R2, 1266679808   # 0x4b18
        C_FMUL           R3, R2   # 0x4b1e
        FFMA_F0          R5, R4, R1, R8   # 0x4b20
        FFMA_F0          R7, R1, R5, R1   # 0x4b24
        MOVI48           R1, 2147483647   # 0x4b28
        C_AND            R1, R12   # 0x4b2e
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x4b30
        SEL              R5, 1, R3, R1, R0   # 0x4b34
        AND              R3, R5, R11, R0   # 0x4b38
        C_OR             R3, R8   # 0x4b3c
        FMUL             R8, R3, R7, R0   # 0x4b3e
        FFMA_F0          R9, R4, R8, R3   # 0x4b42
        FFMA_F0          R7, R9, R7, R8   # 0x4b46
        ADDI             R8, R7, -1   # 0x4b4a
        FSUB             R9, R7, R8, R0   # 0x4b4e
        MOVI48           R2, 1056964608   # 0x4b52
        C_FMUL           R9, R2   # 0x4b58
        FFMA_F0          R10, R4, R7, R3   # 0x4b5a
        FFMA_F0          R6, R6, R9, R10   # 0x4b5e
        ANDI             R9, R7, 1   # 0x4b62
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4b66
        SEL              R9, 2, R8, R7, R0   # 0x4b6a
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4b6e
        SEL              R9, 0, R9, R7, R0   # 0x4b72
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4b76
        MOV_P            R9, 0, R8, R0, R0   # 0x4b7a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4b7e
        SEL              R6, 0, R9, R7, R0   # 0x4b82
        ADDI             R8, R7, 1   # 0x4b86
        FSUB             R7, R8, R7, R0   # 0x4b8a
        C_FMUL           R7, R2   # 0x4b8e
        SEL              R9, 2, R8, R6, R0   # 0x4b90
        FFMA_F0          R7, R4, R7, R10   # 0x4b94
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4b98
        MOVI48           R11, 8388607   # 0x4b9c
        SEL              R9, 0, R9, R6, R0   # 0x4ba2
        MOVI             R2, 0   # 0x4ba6
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x4baa
        MOV_P            R9, 0, R8, R0, R0   # 0x4bae
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x4bb2
        MOV_P            R6, 0, R9, R0, R0   # 0x4bb6
        SHRI             R7, R0, 23   # 0x4bba
        MOVI             R0, 0   # 0x4bbe
        MOVI             R2, 24   # 0x4bc2
        LD_PRED_LOCAL    1, 228   # 0x4bc6
        SEL              R8, 0, R2, R0, R0   # 0x4bca
        SUB              R7, R8, R7, R0   # 0x4bce
        SHRI             R5, R5, 23   # 0x4bd2
        SEL              R8, 1, R2, R0, R0   # 0x4bd6
        C_SUB            R5, R8   # 0x4bda
        C_ADD            R5, R7   # 0x4bdc
        SHRI             R7, R6, 23   # 0x4bde
        C_ADD            R5, R7   # 0x4be2
        MOVI             R9, 1   # 0x4be4
        SUB              R7, R9, R5, R0   # 0x4be8
        SETP_LT_NP       P0, R0, R2, R7   # 0x4bec
        ST_PRED_LOCAL    1, 228   # 0x4bf0
        MOV_P            R7, 0, R2, R0, R0   # 0x4bf4
        FFMA_F0          R4, R4, R6, R3   # 0x4bf8
        C_AND            R6, R11   # 0x4bfc
        ADDI             R3, R7, -1   # 0x4bfe
        SHL              R3, R9, R3, R0   # 0x4c02
        SHL              R8, R9, R7, R0   # 0x4c06
        ADDI             R8, R8, -1   # 0x4c0a
        MOVI48           R2, 8388608   # 0x4c0e
        OR               R9, R6, R2, R0   # 0x4c14
        C_AND            R8, R9   # 0x4c18
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x4c1a
        ST_PRED_LOCAL    1, 232   # 0x4c1e
        MOVI48           R10, 1065353216   # 0x4c22
        SETP_EQ_NP       P0, R0, R8, R3   # 0x4c28
        ST_PRED_LOCAL    1, 236   # 0x4c2c
        MOVI             R2, 0   # 0x4c30
        SHR              R3, R9, R7, R0   # 0x4c34
        ANDI             R7, R3, 1   # 0x4c38
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4c3c
        SETP_LT_F_NP     P1, R0, R2, R4   # 0x4c40
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4c44
        PAND             P0, 2, 0   # 0x4c48
        POR              P0, 1, 0   # 0x4c4a
        LD_PRED_LOCAL    2, 232   # 0x4c4c
        PAND             P0, 1, 0   # 0x4c50
        ADDI             R4, R5, -127   # 0x4c52
        SHLI             R5, R4, 23   # 0x4c56
        C_OR             R5, R6   # 0x4c5a
        LD_PRED_LOCAL    2, 228   # 0x4c5c
        POR              P0, 1, 0   # 0x4c60
        C_ADD            R5, R10   # 0x4c62
        ADDI_P           R3, 0, R3, 1   # 0x4c64
        LD_PRED_LOCAL    1, 228   # 0x4c68
        MOV_P            R3, 0, R0, R0, R0   # 0x4c6c
        MOVI48           R2, 4294967169   # 0x4c70
        SETP_LT_NP       P0, R0, R2, R4   # 0x4c76
        MOV_P            R3, 0, R5, R0, R0   # 0x4c7a
        XOR              R2, R12, R13, R0   # 0x4c7e
        MOVI48           R5, 2147483648   # 0x4c82
        C_AND            R2, R5   # 0x4c88
        MOVI             R5, 127   # 0x4c8a
        SETP_LT_NP       P0, R0, R5, R4   # 0x4c8e
        MOVI48           R5, 2139095040   # 0x4c92
        MOV_P            R3, 0, R5, R0, R0   # 0x4c98
        SETP_EQ_NP       P0, R0, R14, R5   # 0x4c9c
        MOV_P            R3, 0, R0, R0, R0   # 0x4ca0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4ca4
        MOV_P            R3, 1, R0, R0, R0   # 0x4ca8
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4cac
        MOV_P            R3, 1, R5, R0, R0   # 0x4cb0
        SETP_EQ_NP       P1, R0, R1, R5   # 0x4cb4
        MOV_P            R3, 1, R5, R0, R0   # 0x4cb8
        C_OR             R2, R3   # 0x4cbc
        MOVI48           R3, 2147483647   # 0x4cbe
        SEL              R3, 0, R3, R2, R0   # 0x4cc4
        MOV_P            R2, 1, R3, R0, R0   # 0x4cc8
        OR               R3, R1, R14, R0   # 0x4ccc
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x4cd0
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x4cd4
        BRA              L4ee2   # 0x4cd8
L4cdc:  MOVI48           R0, 8388608   # 0x4cdc
        LD_LOCAL         R12, 104   # 0x4ce2
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x4ce6
        ST_PRED_LOCAL    1, 228   # 0x4cea
        MOVI48           R9, 8388608   # 0x4cee
        LD_LOCAL         R0, 144   # 0x4cf4
        SEL              R0, 0, R0, R12, R0   # 0x4cf8
        AND              R1, R0, R11, R0   # 0x4cfc
        MOVI48           R8, 1065353216   # 0x4d00
        OR               R6, R1, R8, R0   # 0x4d06
        RCP_F32          R1, R6, R0, R0   # 0x4d0a
        FNEG_F0          R4, R6, R0, R0   # 0x4d0e
        FFMA_F0          R2, R4, R1, R8   # 0x4d12
        FFMA_ACC_F0      R1, R1, R2   # 0x4d16
        LD_LOCAL         R2, 36   # 0x4d18
        FSUB             R14, R8, R2, R0   # 0x4d1c
        FABS_F0          R3, R14, R0, R0   # 0x4d20
        MOVI48           R2, 1266679808   # 0x4d24
        C_FMUL           R3, R2   # 0x4d2a
        FFMA_F0          R5, R4, R1, R8   # 0x4d2c
        FFMA_F0          R7, R1, R5, R1   # 0x4d30
        MOVI48           R1, 2147483647   # 0x4d34
        C_AND            R1, R14   # 0x4d3a
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x4d3c
        SEL              R5, 1, R3, R1, R0   # 0x4d40
        AND              R3, R5, R11, R0   # 0x4d44
        C_OR             R3, R8   # 0x4d48
        FMUL             R8, R3, R7, R0   # 0x4d4a
        FFMA_F0          R9, R4, R8, R3   # 0x4d4e
        FFMA_F0          R7, R9, R7, R8   # 0x4d52
        ADDI             R8, R7, -1   # 0x4d56
        FSUB             R9, R7, R8, R0   # 0x4d5a
        MOVI48           R2, 1056964608   # 0x4d5e
        C_FMUL           R9, R2   # 0x4d64
        FFMA_F0          R10, R4, R7, R3   # 0x4d66
        FFMA_F0          R6, R6, R9, R10   # 0x4d6a
        ANDI             R9, R7, 1   # 0x4d6e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4d72
        SEL              R9, 2, R8, R7, R0   # 0x4d76
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4d7a
        SEL              R9, 0, R9, R7, R0   # 0x4d7e
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4d82
        MOV_P            R9, 0, R8, R0, R0   # 0x4d86
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4d8a
        SEL              R6, 0, R9, R7, R0   # 0x4d8e
        ADDI             R8, R7, 1   # 0x4d92
        FSUB             R7, R8, R7, R0   # 0x4d96
        C_FMUL           R7, R2   # 0x4d9a
        SEL              R9, 2, R8, R6, R0   # 0x4d9c
        FFMA_F0          R7, R4, R7, R10   # 0x4da0
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4da4
        MOVI48           R11, 8388607   # 0x4da8
        SEL              R9, 0, R9, R6, R0   # 0x4dae
        MOVI             R13, 0   # 0x4db2
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x4db6
        MOV_P            R9, 0, R8, R0, R0   # 0x4dba
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x4dbe
        MOV_P            R6, 0, R9, R0, R0   # 0x4dc2
        SHRI             R0, R0, 23   # 0x4dc6
        MOVI             R2, 24   # 0x4dca
        LD_PRED_LOCAL    1, 228   # 0x4dce
        SEL              R7, 0, R2, R13, R0   # 0x4dd2
        SUB              R0, R7, R0, R0   # 0x4dd6
        SHRI             R5, R5, 23   # 0x4dda
        SEL              R7, 1, R2, R13, R0   # 0x4dde
        C_SUB            R5, R7   # 0x4de2
        C_ADD            R0, R5   # 0x4de4
        SHRI             R5, R6, 23   # 0x4de6
        C_ADD            R5, R0   # 0x4dea
        MOVI             R0, 1   # 0x4dec
        SUB              R7, R0, R5, R0   # 0x4df0
        SETP_LT_NP       P0, R0, R2, R7   # 0x4df4
        ST_PRED_LOCAL    1, 228   # 0x4df8
        MOV_P            R7, 0, R2, R0, R0   # 0x4dfc
        FFMA_F0          R4, R4, R6, R3   # 0x4e00
        C_AND            R6, R11   # 0x4e04
        ADDI             R3, R7, -1   # 0x4e06
        SHL              R3, R0, R3, R0   # 0x4e0a
        SHL              R8, R0, R7, R0   # 0x4e0e
        ADDI             R8, R8, -1   # 0x4e12
        MOVI48           R2, 8388608   # 0x4e16
        OR               R9, R6, R2, R0   # 0x4e1c
        C_AND            R8, R9   # 0x4e20
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x4e22
        ST_PRED_LOCAL    1, 232   # 0x4e26
        MOVI48           R10, 1065353216   # 0x4e2a
        SETP_EQ_NP       P0, R0, R8, R3   # 0x4e30
        ST_PRED_LOCAL    1, 236   # 0x4e34
        MOVI             R8, 0   # 0x4e38
        SHR              R3, R9, R7, R0   # 0x4e3c
        ANDI             R7, R3, 1   # 0x4e40
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4e44
        SETP_LT_F_NP     P1, R0, R8, R4   # 0x4e48
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4e4c
        PAND             P0, 2, 0   # 0x4e50
        POR              P0, 1, 0   # 0x4e52
        LD_PRED_LOCAL    2, 232   # 0x4e54
        PAND             P0, 1, 0   # 0x4e58
        ADDI             R4, R5, -127   # 0x4e5a
        SHLI             R5, R4, 23   # 0x4e5e
        C_OR             R5, R6   # 0x4e62
        LD_PRED_LOCAL    2, 228   # 0x4e64
        POR              P0, 1, 0   # 0x4e68
        C_ADD            R5, R10   # 0x4e6a
        ADDI_P           R3, 0, R3, 1   # 0x4e6c
        LD_PRED_LOCAL    1, 228   # 0x4e70
        MOV_P            R3, 0, R8, R0, R0   # 0x4e74
        MOVI48           R2, 4294967169   # 0x4e78
        SETP_LT_NP       P0, R0, R2, R4   # 0x4e7e
        MOV_P            R3, 0, R5, R0, R0   # 0x4e82
        MOVI             R2, 127   # 0x4e86
        SETP_LT_NP       P0, R0, R2, R4   # 0x4e8a
        MOVI48           R5, 2139095040   # 0x4e8e
        MOV_P            R3, 0, R5, R0, R0   # 0x4e94
        SETP_EQ_NP       P0, R0, R12, R5   # 0x4e98
        MOV_P            R3, 0, R8, R0, R0   # 0x4e9c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4ea0
        MOV_P            R3, 1, R8, R0, R0   # 0x4ea4
        LD_LOCAL         R2, 24   # 0x4ea8
        C_XOR            R2, R14   # 0x4eac
        MOVI48           R4, 2147483648   # 0x4eae
        C_AND            R2, R4   # 0x4eb4
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4eb6
        MOV_P            R3, 1, R5, R0, R0   # 0x4eba
        SETP_EQ_NP       P1, R0, R1, R5   # 0x4ebe
        MOV_P            R3, 1, R5, R0, R0   # 0x4ec2
        C_OR             R2, R3   # 0x4ec6
        MOVI48           R3, 2147483647   # 0x4ec8
        SEL              R3, 0, R3, R2, R0   # 0x4ece
        MOV_P            R2, 1, R3, R0, R0   # 0x4ed2
        OR               R3, R1, R12, R0   # 0x4ed6
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x4eda
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x4ede
L4ee2:  SETP_EQ_NPI      P2, R0, R3, 0   # 0x4ee2
        MOVI48           R1, 2147483647   # 0x4ee6
        MOV_P            R2, 2, R1, R0, R0   # 0x4eec
        MOV_P            R2, 1, R1, R0, R0   # 0x4ef0
        MOV_P            R2, 0, R1, R0, R0   # 0x4ef4
        MOVI48           R3, 4294967295   # 0x4ef8
        LD_LOCAL         R1, 12   # 0x4efe
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4f02
        BRA_PRED         4, L4f10   # 0x4f06
        ST_LOCAL         R2, 12   # 0x4f0a
        C_MOV            R3, R0   # 0x4f0e
L4f10:  ST_LOCAL         R3, 48   # 0x4f10
        LD_LOCAL         R0, 16   # 0x4f14
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4f18
        BRA_PRED         4, L5144   # 0x4f1c
        MOVI48           R0, 3212836864   # 0x4f20
        LD_LOCAL         R1, 32   # 0x4f26
        FSUB             R14, R0, R1, R0   # 0x4f2a
        MOVI48           R0, 8388608   # 0x4f2e
        LD_LOCAL         R12, 100   # 0x4f34
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x4f38
        ST_PRED_LOCAL    1, 228   # 0x4f3c
        MOVI48           R8, 8388608   # 0x4f40
        LD_LOCAL         R0, 140   # 0x4f46
        SEL              R3, 0, R0, R12, R0   # 0x4f4a
        AND              R1, R3, R11, R0   # 0x4f4e
        OR               R6, R1, R10, R0   # 0x4f52
        RCP_F32          R1, R6, R0, R0   # 0x4f56
        FNEG_F0          R2, R6, R0, R0   # 0x4f5a
        FFMA_F0          R4, R2, R1, R10   # 0x4f5e
        FFMA_ACC_F0      R1, R1, R4   # 0x4f62
        FABS_F0          R4, R14, R0, R0   # 0x4f64
        MOVI48           R0, 1266679808   # 0x4f68
        C_FMUL           R4, R0   # 0x4f6e
        FFMA_F0          R5, R2, R1, R10   # 0x4f70
        FFMA_F0          R7, R1, R5, R1   # 0x4f74
        MOVI48           R0, 2147483647   # 0x4f78
        AND              R1, R14, R0, R0   # 0x4f7e
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x4f82
        SEL              R5, 1, R4, R1, R0   # 0x4f86
        AND              R4, R5, R11, R0   # 0x4f8a
        C_OR             R4, R10   # 0x4f8e
        FMUL             R8, R4, R7, R0   # 0x4f90
        FFMA_F0          R9, R2, R8, R4   # 0x4f94
        FFMA_F0          R7, R9, R7, R8   # 0x4f98
        ADDI             R8, R7, -1   # 0x4f9c
        FSUB             R9, R7, R8, R0   # 0x4fa0
        MOVI48           R0, 1056964608   # 0x4fa4
        C_FMUL           R9, R0   # 0x4faa
        FFMA_F0          R10, R2, R7, R4   # 0x4fac
        FFMA_F0          R6, R6, R9, R10   # 0x4fb0
        ANDI             R9, R7, 1   # 0x4fb4
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4fb8
        SEL              R9, 2, R8, R7, R0   # 0x4fbc
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4fc0
        SEL              R9, 0, R9, R7, R0   # 0x4fc4
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4fc8
        MOV_P            R9, 0, R8, R0, R0   # 0x4fcc
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4fd0
        SEL              R6, 0, R9, R7, R0   # 0x4fd4
        ADDI             R8, R7, 1   # 0x4fd8
        FSUB             R7, R8, R7, R0   # 0x4fdc
        C_FMUL           R7, R0   # 0x4fe0
        SEL              R9, 2, R8, R6, R0   # 0x4fe2
        FFMA_F0          R7, R2, R7, R10   # 0x4fe6
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4fea
        MOVI48           R11, 8388607   # 0x4fee
        SEL              R9, 0, R9, R6, R0   # 0x4ff4
        MOVI             R13, 0   # 0x4ff8
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x4ffc
        MOV_P            R9, 0, R8, R0, R0   # 0x5000
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x5004
        MOVI48           R10, 1065353216   # 0x5008
        MOV_P            R6, 0, R9, R0, R0   # 0x500e
        SHRI             R3, R3, 23   # 0x5012
        MOVI             R0, 24   # 0x5016
        LD_PRED_LOCAL    1, 228   # 0x501a
        SEL              R7, 0, R0, R13, R0   # 0x501e
        SUB              R3, R7, R3, R0   # 0x5022
        SHRI             R5, R5, 23   # 0x5026
        SEL              R7, 1, R0, R13, R0   # 0x502a
        C_SUB            R5, R7   # 0x502e
        C_ADD            R3, R5   # 0x5030
        SHRI             R5, R6, 23   # 0x5032
        C_ADD            R3, R5   # 0x5036
        MOVI             R8, 1   # 0x5038
        SUB              R5, R8, R3, R0   # 0x503c
        SETP_LT_NP       P0, R0, R0, R5   # 0x5040
        ST_PRED_LOCAL    1, 228   # 0x5044
        MOV_P            R5, 0, R0, R0, R0   # 0x5048
        FFMA_ACC_F0      R4, R2, R6   # 0x504c
        C_AND            R6, R11   # 0x504e
        ADDI             R2, R5, -1   # 0x5050
        SHL              R2, R8, R2, R0   # 0x5054
        SHL              R7, R8, R5, R0   # 0x5058
        ADDI             R7, R7, -1   # 0x505c
        MOVI48           R0, 8388608   # 0x5060
        OR               R8, R6, R0, R0   # 0x5066
        C_AND            R7, R8   # 0x506a
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x506c
        ST_PRED_LOCAL    1, 232   # 0x5070
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5074
        ST_PRED_LOCAL    1, 236   # 0x5078
        SHR              R2, R8, R5, R0   # 0x507c
        MOVI             R7, 0   # 0x5080
        ANDI             R5, R2, 1   # 0x5084
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5088
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x508c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5090
        PAND             P0, 2, 0   # 0x5094
        POR              P0, 1, 0   # 0x5096
        LD_PRED_LOCAL    2, 232   # 0x5098
        PAND             P0, 1, 0   # 0x509c
        ADDI             R3, R3, -127   # 0x509e
        SHLI             R4, R3, 23   # 0x50a2
        C_OR             R4, R6   # 0x50a6
        LD_PRED_LOCAL    2, 228   # 0x50a8
        POR              P0, 1, 0   # 0x50ac
        C_ADD            R4, R10   # 0x50ae
        ADDI_P           R2, 0, R2, 1   # 0x50b0
        LD_PRED_LOCAL    1, 228   # 0x50b4
        MOV_P            R2, 0, R7, R0, R0   # 0x50b8
        MOVI48           R0, 4294967169   # 0x50bc
        SETP_LT_NP       P0, R0, R0, R3   # 0x50c2
        MOV_P            R2, 0, R4, R0, R0   # 0x50c6
        MOVI             R0, 127   # 0x50ca
        SETP_LT_NP       P0, R0, R0, R3   # 0x50ce
        MOVI48           R4, 2139095040   # 0x50d2
        MOV_P            R2, 0, R4, R0, R0   # 0x50d8
        SETP_EQ_NP       P0, R0, R12, R4   # 0x50dc
        MOV_P            R2, 0, R7, R0, R0   # 0x50e0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x50e4
        MOV_P            R2, 1, R7, R0, R0   # 0x50e8
        LD_LOCAL         R0, 16   # 0x50ec
        C_XOR            R0, R14   # 0x50f0
        MOVI48           R3, 2147483648   # 0x50f2
        C_AND            R0, R3   # 0x50f8
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x50fa
        MOV_P            R2, 1, R4, R0, R0   # 0x50fe
        SETP_EQ_NP       P1, R0, R1, R4   # 0x5102
        MOV_P            R2, 1, R4, R0, R0   # 0x5106
        C_OR             R2, R0   # 0x510a
        MOVI48           R0, 2147483647   # 0x510c
        SEL              R0, 0, R0, R2, R0   # 0x5112
        MOV_P            R2, 1, R0, R0, R0   # 0x5116
        OR               R0, R1, R12, R0   # 0x511a
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x511e
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x5122
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5126
        MOVI48           R0, 2147483647   # 0x512a
        MOV_P            R2, 2, R0, R0, R0   # 0x5130
        MOV_P            R2, 1, R0, R0, R0   # 0x5134
        MOV_P            R2, 0, R0, R0, R0   # 0x5138
        MOVI             R0, 2   # 0x513c
        BRA              L535c   # 0x5140
L5144:  MOVI48           R0, 8388608   # 0x5144
        LD_LOCAL         R12, 100   # 0x514a
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x514e
        ST_PRED_LOCAL    1, 228   # 0x5152
        MOVI48           R8, 8388608   # 0x5156
        LD_LOCAL         R0, 140   # 0x515c
        SEL              R3, 0, R0, R12, R0   # 0x5160
        AND              R0, R3, R11, R0   # 0x5164
        OR               R6, R0, R10, R0   # 0x5168
        RCP_F32          R0, R6, R0, R0   # 0x516c
        FNEG_F0          R2, R6, R0, R0   # 0x5170
        FFMA_F0          R1, R2, R0, R10   # 0x5174
        FFMA_ACC_F0      R0, R0, R1   # 0x5178
        LD_LOCAL         R1, 32   # 0x517a
        FSUB             R14, R10, R1, R0   # 0x517e
        FABS_F0          R4, R14, R0, R0   # 0x5182
        MOVI48           R1, 1266679808   # 0x5186
        C_FMUL           R4, R1   # 0x518c
        FFMA_F0          R5, R2, R0, R10   # 0x518e
        FFMA_F0          R7, R0, R5, R0   # 0x5192
        MOVI48           R0, 2147483647   # 0x5196
        C_AND            R0, R14   # 0x519c
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x519e
        SEL              R5, 1, R4, R0, R0   # 0x51a2
        AND              R4, R5, R11, R0   # 0x51a6
        C_OR             R4, R10   # 0x51aa
        FMUL             R8, R4, R7, R0   # 0x51ac
        FFMA_F0          R9, R2, R8, R4   # 0x51b0
        FFMA_F0          R7, R9, R7, R8   # 0x51b4
        ADDI             R8, R7, -1   # 0x51b8
        FSUB             R9, R7, R8, R0   # 0x51bc
        MOVI48           R1, 1056964608   # 0x51c0
        C_FMUL           R9, R1   # 0x51c6
        FFMA_F0          R10, R2, R7, R4   # 0x51c8
        FFMA_F0          R6, R6, R9, R10   # 0x51cc
        ANDI             R9, R7, 1   # 0x51d0
        SETP_NE_NPI      P2, R0, R9, 0   # 0x51d4
        SEL              R9, 2, R8, R7, R0   # 0x51d8
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x51dc
        SEL              R9, 0, R9, R7, R0   # 0x51e0
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x51e4
        MOV_P            R9, 0, R8, R0, R0   # 0x51e8
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x51ec
        SEL              R6, 0, R9, R7, R0   # 0x51f0
        ADDI             R8, R7, 1   # 0x51f4
        FSUB             R7, R8, R7, R0   # 0x51f8
        C_FMUL           R7, R1   # 0x51fc
        SEL              R9, 2, R8, R6, R0   # 0x51fe
        FFMA_F0          R7, R2, R7, R10   # 0x5202
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5206
        MOVI48           R11, 8388607   # 0x520a
        SEL              R9, 0, R9, R6, R0   # 0x5210
        MOVI             R13, 0   # 0x5214
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5218
        MOV_P            R9, 0, R8, R0, R0   # 0x521c
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x5220
        MOVI48           R10, 1065353216   # 0x5224
        MOV_P            R6, 0, R9, R0, R0   # 0x522a
        SHRI             R3, R3, 23   # 0x522e
        MOVI             R1, 24   # 0x5232
        LD_PRED_LOCAL    1, 228   # 0x5236
        SEL              R7, 0, R1, R13, R0   # 0x523a
        SUB              R3, R7, R3, R0   # 0x523e
        SHRI             R5, R5, 23   # 0x5242
        SEL              R7, 1, R1, R13, R0   # 0x5246
        C_SUB            R5, R7   # 0x524a
        C_ADD            R3, R5   # 0x524c
        SHRI             R5, R6, 23   # 0x524e
        C_ADD            R3, R5   # 0x5252
        MOVI             R8, 1   # 0x5254
        SUB              R5, R8, R3, R0   # 0x5258
        SETP_LT_NP       P0, R0, R1, R5   # 0x525c
        ST_PRED_LOCAL    1, 228   # 0x5260
        MOV_P            R5, 0, R1, R0, R0   # 0x5264
        FFMA_ACC_F0      R4, R2, R6   # 0x5268
        C_AND            R6, R11   # 0x526a
        ADDI             R2, R5, -1   # 0x526c
        SHL              R2, R8, R2, R0   # 0x5270
        SHL              R7, R8, R5, R0   # 0x5274
        ADDI             R7, R7, -1   # 0x5278
        MOVI48           R1, 8388608   # 0x527c
        OR               R8, R6, R1, R0   # 0x5282
        C_AND            R7, R8   # 0x5286
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x5288
        ST_PRED_LOCAL    1, 232   # 0x528c
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5290
        ST_PRED_LOCAL    1, 236   # 0x5294
        SHR              R2, R8, R5, R0   # 0x5298
        MOVI             R7, 0   # 0x529c
        ANDI             R5, R2, 1   # 0x52a0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x52a4
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x52a8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x52ac
        PAND             P0, 2, 0   # 0x52b0
        POR              P0, 1, 0   # 0x52b2
        LD_PRED_LOCAL    2, 232   # 0x52b4
        PAND             P0, 1, 0   # 0x52b8
        ADDI             R3, R3, -127   # 0x52ba
        SHLI             R4, R3, 23   # 0x52be
        C_OR             R4, R6   # 0x52c2
        LD_PRED_LOCAL    2, 228   # 0x52c4
        POR              P0, 1, 0   # 0x52c8
        C_ADD            R4, R10   # 0x52ca
        ADDI_P           R2, 0, R2, 1   # 0x52cc
        LD_PRED_LOCAL    1, 228   # 0x52d0
        MOV_P            R2, 0, R7, R0, R0   # 0x52d4
        MOVI48           R1, 4294967169   # 0x52d8
        SETP_LT_NP       P0, R0, R1, R3   # 0x52de
        MOV_P            R2, 0, R4, R0, R0   # 0x52e2
        MOVI             R1, 127   # 0x52e6
        SETP_LT_NP       P0, R0, R1, R3   # 0x52ea
        MOVI48           R4, 2139095040   # 0x52ee
        MOV_P            R2, 0, R4, R0, R0   # 0x52f4
        SETP_EQ_NP       P0, R0, R12, R4   # 0x52f8
        MOV_P            R2, 0, R7, R0, R0   # 0x52fc
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x5300
        MOV_P            R2, 1, R7, R0, R0   # 0x5304
        LD_LOCAL         R1, 16   # 0x5308
        C_XOR            R1, R14   # 0x530c
        MOVI48           R3, 2147483648   # 0x530e
        C_AND            R1, R3   # 0x5314
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5316
        MOV_P            R2, 1, R4, R0, R0   # 0x531a
        SETP_EQ_NP       P1, R0, R0, R4   # 0x531e
        MOV_P            R2, 1, R4, R0, R0   # 0x5322
        C_OR             R2, R1   # 0x5326
        MOVI48           R1, 2147483647   # 0x5328
        SEL              R1, 0, R1, R2, R0   # 0x532e
        MOV_P            R2, 1, R1, R0, R0   # 0x5332
        OR               R1, R0, R12, R0   # 0x5336
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x533a
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x533e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5342
        MOVI48           R0, 2147483647   # 0x5346
        MOV_P            R2, 2, R0, R0, R0   # 0x534c
        MOV_P            R2, 1, R0, R0, R0   # 0x5350
        MOV_P            R2, 0, R0, R0, R0   # 0x5354
        MOVI             R0, 3   # 0x5358
L535c:  LD_LOCAL         R1, 12   # 0x535c
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x5360
        BRA_PRED         4, L5370   # 0x5364
        ST_LOCAL         R2, 12   # 0x5368
        ST_LOCAL         R0, 48   # 0x536c
L5370:  LD_LOCAL         R0, 20   # 0x5370
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5374
        BRA_PRED         4, L559c   # 0x5378
        MOVI48           R0, 3212836864   # 0x537c
        LD_LOCAL         R1, 28   # 0x5382
        FSUB             R14, R0, R1, R0   # 0x5386
        MOVI48           R0, 8388608   # 0x538a
        LD_LOCAL         R12, 96   # 0x5390
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x5394
        ST_PRED_LOCAL    1, 228   # 0x5398
        MOVI48           R8, 8388608   # 0x539c
        LD_LOCAL         R0, 136   # 0x53a2
        SEL              R3, 0, R0, R12, R0   # 0x53a6
        AND              R1, R3, R11, R0   # 0x53aa
        OR               R6, R1, R10, R0   # 0x53ae
        RCP_F32          R1, R6, R0, R0   # 0x53b2
        FNEG_F0          R2, R6, R0, R0   # 0x53b6
        FFMA_F0          R4, R2, R1, R10   # 0x53ba
        FFMA_ACC_F0      R1, R1, R4   # 0x53be
        FABS_F0          R4, R14, R0, R0   # 0x53c0
        MOVI48           R0, 1266679808   # 0x53c4
        C_FMUL           R4, R0   # 0x53ca
        FFMA_F0          R5, R2, R1, R10   # 0x53cc
        FFMA_F0          R7, R1, R5, R1   # 0x53d0
        MOVI48           R0, 2147483647   # 0x53d4
        AND              R1, R14, R0, R0   # 0x53da
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x53de
        SEL              R5, 1, R4, R1, R0   # 0x53e2
        AND              R4, R5, R11, R0   # 0x53e6
        C_OR             R4, R10   # 0x53ea
        FMUL             R8, R4, R7, R0   # 0x53ec
        FFMA_F0          R9, R2, R8, R4   # 0x53f0
        FFMA_F0          R7, R9, R7, R8   # 0x53f4
        ADDI             R8, R7, -1   # 0x53f8
        FSUB             R9, R7, R8, R0   # 0x53fc
        MOVI48           R0, 1056964608   # 0x5400
        C_FMUL           R9, R0   # 0x5406
        FFMA_F0          R10, R2, R7, R4   # 0x5408
        FFMA_F0          R6, R6, R9, R10   # 0x540c
        ANDI             R9, R7, 1   # 0x5410
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5414
        SEL              R9, 2, R8, R7, R0   # 0x5418
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x541c
        SEL              R9, 0, R9, R7, R0   # 0x5420
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5424
        MOV_P            R9, 0, R8, R0, R0   # 0x5428
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x542c
        SEL              R6, 0, R9, R7, R0   # 0x5430
        ADDI             R8, R7, 1   # 0x5434
        FSUB             R7, R8, R7, R0   # 0x5438
        C_FMUL           R7, R0   # 0x543c
        SEL              R9, 2, R8, R6, R0   # 0x543e
        FFMA_F0          R7, R2, R7, R10   # 0x5442
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5446
        MOVI48           R11, 8388607   # 0x544a
        SEL              R9, 0, R9, R6, R0   # 0x5450
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5454
        MOV_P            R9, 0, R8, R0, R0   # 0x5458
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x545c
        MOVI48           R10, 1065353216   # 0x5460
        MOV_P            R6, 0, R9, R0, R0   # 0x5466
        SHRI             R3, R3, 23   # 0x546a
        MOVI             R0, 24   # 0x546e
        LD_PRED_LOCAL    1, 228   # 0x5472
        SEL              R7, 0, R0, R13, R0   # 0x5476
        SUB              R3, R7, R3, R0   # 0x547a
        SHRI             R5, R5, 23   # 0x547e
        SEL              R7, 1, R0, R13, R0   # 0x5482
        C_SUB            R5, R7   # 0x5486
        C_ADD            R3, R5   # 0x5488
        SHRI             R5, R6, 23   # 0x548a
        C_ADD            R3, R5   # 0x548e
        MOVI             R8, 1   # 0x5490
        SUB              R5, R8, R3, R0   # 0x5494
        SETP_LT_NP       P0, R0, R0, R5   # 0x5498
        ST_PRED_LOCAL    1, 228   # 0x549c
        MOV_P            R5, 0, R0, R0, R0   # 0x54a0
        FFMA_ACC_F0      R4, R2, R6   # 0x54a4
        C_AND            R6, R11   # 0x54a6
        ADDI             R2, R5, -1   # 0x54a8
        SHL              R2, R8, R2, R0   # 0x54ac
        SHL              R7, R8, R5, R0   # 0x54b0
        ADDI             R7, R7, -1   # 0x54b4
        MOVI48           R0, 8388608   # 0x54b8
        OR               R8, R6, R0, R0   # 0x54be
        C_AND            R7, R8   # 0x54c2
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x54c4
        ST_PRED_LOCAL    1, 232   # 0x54c8
        SETP_EQ_NP       P0, R0, R7, R2   # 0x54cc
        ST_PRED_LOCAL    1, 236   # 0x54d0
        SHR              R2, R8, R5, R0   # 0x54d4
        MOVI             R7, 0   # 0x54d8
        ANDI             R5, R2, 1   # 0x54dc
        SETP_NE_NPI      P0, R0, R5, 0   # 0x54e0
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x54e4
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x54e8
        PAND             P0, 2, 0   # 0x54ec
        POR              P0, 1, 0   # 0x54ee
        LD_PRED_LOCAL    2, 232   # 0x54f0
        PAND             P0, 1, 0   # 0x54f4
        ADDI             R3, R3, -127   # 0x54f6
        SHLI             R4, R3, 23   # 0x54fa
        C_OR             R4, R6   # 0x54fe
        LD_PRED_LOCAL    2, 228   # 0x5500
        POR              P0, 1, 0   # 0x5504
        C_ADD            R4, R10   # 0x5506
        ADDI_P           R2, 0, R2, 1   # 0x5508
        LD_PRED_LOCAL    1, 228   # 0x550c
        MOV_P            R2, 0, R7, R0, R0   # 0x5510
        MOVI48           R0, 4294967169   # 0x5514
        SETP_LT_NP       P0, R0, R0, R3   # 0x551a
        MOV_P            R2, 0, R4, R0, R0   # 0x551e
        MOVI             R0, 127   # 0x5522
        SETP_LT_NP       P0, R0, R0, R3   # 0x5526
        MOVI48           R11, 2139095040   # 0x552a
        MOV_P            R2, 0, R11, R0, R0   # 0x5530
        SETP_EQ_NP       P0, R0, R12, R11   # 0x5534
        MOV_P            R2, 0, R7, R0, R0   # 0x5538
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x553c
        MOV_P            R2, 1, R7, R0, R0   # 0x5540
        LD_LOCAL         R0, 20   # 0x5544
        C_XOR            R0, R14   # 0x5548
        MOVI48           R3, 2147483648   # 0x554a
        C_AND            R0, R3   # 0x5550
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5552
        MOV_P            R2, 1, R11, R0, R0   # 0x5556
        SETP_EQ_NP       P1, R0, R1, R11   # 0x555a
        MOV_P            R2, 1, R11, R0, R0   # 0x555e
        C_OR             R0, R2   # 0x5562
        MOVI48           R2, 2147483647   # 0x5564
        SEL              R2, 0, R2, R0, R0   # 0x556a
        MOV_P            R0, 1, R2, R0, R0   # 0x556e
        OR               R2, R1, R12, R0   # 0x5572
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x5576
        SETP_LT_U_NP     P1, R0, R11, R12   # 0x557a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x557e
        MOVI48           R1, 2147483647   # 0x5582
        MOV_P            R0, 2, R1, R0, R0   # 0x5588
        MOV_P            R0, 1, R1, R0, R0   # 0x558c
        MOV_P            R0, 0, R1, R0, R0   # 0x5590
        MOVI             R1, 4   # 0x5594
        BRA              L57b8   # 0x5598
L559c:  MOVI48           R0, 1082130432   # 0x559c
        LD_LOCAL         R1, 28   # 0x55a2
        FSUB             R14, R0, R1, R0   # 0x55a6
        MOVI48           R0, 8388608   # 0x55aa
        LD_LOCAL         R12, 96   # 0x55b0
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x55b4
        ST_PRED_LOCAL    1, 228   # 0x55b8
        MOVI48           R8, 8388608   # 0x55bc
        LD_LOCAL         R0, 136   # 0x55c2
        SEL              R3, 0, R0, R12, R0   # 0x55c6
        AND              R1, R3, R11, R0   # 0x55ca
        OR               R6, R1, R10, R0   # 0x55ce
        RCP_F32          R1, R6, R0, R0   # 0x55d2
        FNEG_F0          R2, R6, R0, R0   # 0x55d6
        FFMA_F0          R4, R2, R1, R10   # 0x55da
        FFMA_ACC_F0      R1, R1, R4   # 0x55de
        FABS_F0          R4, R14, R0, R0   # 0x55e0
        MOVI48           R0, 1266679808   # 0x55e4
        C_FMUL           R4, R0   # 0x55ea
        FFMA_F0          R5, R2, R1, R10   # 0x55ec
        FFMA_F0          R7, R1, R5, R1   # 0x55f0
        MOVI48           R0, 2147483647   # 0x55f4
        AND              R1, R14, R0, R0   # 0x55fa
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x55fe
        SEL              R5, 1, R4, R1, R0   # 0x5602
        AND              R4, R5, R11, R0   # 0x5606
        C_OR             R4, R10   # 0x560a
        FMUL             R8, R4, R7, R0   # 0x560c
        FFMA_F0          R9, R2, R8, R4   # 0x5610
        FFMA_F0          R7, R9, R7, R8   # 0x5614
        ADDI             R8, R7, -1   # 0x5618
        FSUB             R9, R7, R8, R0   # 0x561c
        MOVI48           R0, 1056964608   # 0x5620
        C_FMUL           R9, R0   # 0x5626
        FFMA_F0          R10, R2, R7, R4   # 0x5628
        FFMA_F0          R6, R6, R9, R10   # 0x562c
        ANDI             R9, R7, 1   # 0x5630
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5634
        SEL              R9, 2, R8, R7, R0   # 0x5638
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x563c
        SEL              R9, 0, R9, R7, R0   # 0x5640
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5644
        MOV_P            R9, 0, R8, R0, R0   # 0x5648
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x564c
        SEL              R6, 0, R9, R7, R0   # 0x5650
        ADDI             R8, R7, 1   # 0x5654
        FSUB             R7, R8, R7, R0   # 0x5658
        C_FMUL           R7, R0   # 0x565c
        SEL              R9, 2, R8, R6, R0   # 0x565e
        FFMA_F0          R7, R2, R7, R10   # 0x5662
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5666
        MOVI48           R11, 8388607   # 0x566a
        SEL              R9, 0, R9, R6, R0   # 0x5670
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5674
        MOV_P            R9, 0, R8, R0, R0   # 0x5678
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x567c
        MOVI48           R10, 1065353216   # 0x5680
        MOV_P            R6, 0, R9, R0, R0   # 0x5686
        SHRI             R3, R3, 23   # 0x568a
        MOVI             R0, 24   # 0x568e
        LD_PRED_LOCAL    1, 228   # 0x5692
        SEL              R7, 0, R0, R13, R0   # 0x5696
        SUB              R3, R7, R3, R0   # 0x569a
        SHRI             R5, R5, 23   # 0x569e
        SEL              R7, 1, R0, R13, R0   # 0x56a2
        C_SUB            R5, R7   # 0x56a6
        C_ADD            R3, R5   # 0x56a8
        SHRI             R5, R6, 23   # 0x56aa
        C_ADD            R3, R5   # 0x56ae
        MOVI             R8, 1   # 0x56b0
        SUB              R5, R8, R3, R0   # 0x56b4
        SETP_LT_NP       P0, R0, R0, R5   # 0x56b8
        ST_PRED_LOCAL    1, 228   # 0x56bc
        MOV_P            R5, 0, R0, R0, R0   # 0x56c0
        FFMA_ACC_F0      R4, R2, R6   # 0x56c4
        C_AND            R6, R11   # 0x56c6
        ADDI             R2, R5, -1   # 0x56c8
        SHL              R2, R8, R2, R0   # 0x56cc
        SHL              R7, R8, R5, R0   # 0x56d0
        ADDI             R7, R7, -1   # 0x56d4
        MOVI48           R0, 8388608   # 0x56d8
        OR               R8, R6, R0, R0   # 0x56de
        C_AND            R7, R8   # 0x56e2
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x56e4
        ST_PRED_LOCAL    1, 232   # 0x56e8
        SETP_EQ_NP       P0, R0, R7, R2   # 0x56ec
        ST_PRED_LOCAL    1, 236   # 0x56f0
        SHR              R2, R8, R5, R0   # 0x56f4
        MOVI             R7, 0   # 0x56f8
        ANDI             R5, R2, 1   # 0x56fc
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5700
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5704
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5708
        PAND             P0, 2, 0   # 0x570c
        POR              P0, 1, 0   # 0x570e
        LD_PRED_LOCAL    2, 232   # 0x5710
        PAND             P0, 1, 0   # 0x5714
        ADDI             R3, R3, -127   # 0x5716
        SHLI             R4, R3, 23   # 0x571a
        C_OR             R4, R6   # 0x571e
        LD_PRED_LOCAL    2, 228   # 0x5720
        POR              P0, 1, 0   # 0x5724
        C_ADD            R4, R10   # 0x5726
        ADDI_P           R2, 0, R2, 1   # 0x5728
        LD_PRED_LOCAL    1, 228   # 0x572c
        MOV_P            R2, 0, R7, R0, R0   # 0x5730
        MOVI48           R0, 4294967169   # 0x5734
        SETP_LT_NP       P0, R0, R0, R3   # 0x573a
        MOV_P            R2, 0, R4, R0, R0   # 0x573e
        MOVI             R0, 127   # 0x5742
        SETP_LT_NP       P0, R0, R0, R3   # 0x5746
        MOVI48           R11, 2139095040   # 0x574a
        MOV_P            R2, 0, R11, R0, R0   # 0x5750
        SETP_EQ_NP       P0, R0, R12, R11   # 0x5754
        MOV_P            R2, 0, R7, R0, R0   # 0x5758
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x575c
        MOV_P            R2, 1, R7, R0, R0   # 0x5760
        LD_LOCAL         R0, 20   # 0x5764
        C_XOR            R0, R14   # 0x5768
        MOVI48           R3, 2147483648   # 0x576a
        C_AND            R0, R3   # 0x5770
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5772
        MOV_P            R2, 1, R11, R0, R0   # 0x5776
        SETP_EQ_NP       P1, R0, R1, R11   # 0x577a
        MOV_P            R2, 1, R11, R0, R0   # 0x577e
        C_OR             R0, R2   # 0x5782
        MOVI48           R2, 2147483647   # 0x5784
        SEL              R2, 0, R2, R0, R0   # 0x578a
        MOV_P            R0, 1, R2, R0, R0   # 0x578e
        OR               R2, R1, R12, R0   # 0x5792
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x5796
        SETP_LT_U_NP     P1, R0, R11, R12   # 0x579a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x579e
        MOVI48           R1, 2147483647   # 0x57a2
        MOV_P            R0, 2, R1, R0, R0   # 0x57a8
        MOV_P            R0, 1, R1, R0, R0   # 0x57ac
        MOV_P            R0, 0, R1, R0, R0   # 0x57b0
        MOVI             R1, 5   # 0x57b4
L57b8:  LD_LOCAL         R2, 12   # 0x57b8
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x57bc
        LD_LOCAL         R13, 48   # 0x57c0
        BRA_PRED         4, L57ce   # 0x57c4
        ST_LOCAL         R0, 12   # 0x57c8
        C_MOV            R13, R1   # 0x57cc
L57ce:  MOVI             R0, 2   # 0x57ce
        SETP_LT_NP       P0, R0, R0, R13   # 0x57d2
        LD_LOCAL         R4, 88   # 0x57d6
        LD_LOCAL         R5, 92   # 0x57da
        LD_LOCAL         R12, 120   # 0x57de
        LD_LOCAL         R7, 108   # 0x57e2
        LD_LOCAL         R9, 112   # 0x57e6
        LD_LOCAL         R14, 16   # 0x57ea
        BRA_PRED         0, L5816   # 0x57ee
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x57f2
        LD_LOCAL         R3, 20   # 0x57f6
        BRA_PRED         0, L5852   # 0x57fa
        SETP_EQ_NPI      P0, R0, R13, 1   # 0x57fe
        BRA_PRED         0, L5888   # 0x5802
        SETP_EQ_NPI      P0, R0, R13, 2   # 0x5806
        BRA_PRED         4, L58d2   # 0x580a
        MOVI48           R4, 1065353216   # 0x580e
        C_BRA            L5870   # 0x5814
L5816:  SETP_EQ_NPI      P0, R0, R13, 3   # 0x5816
        LD_LOCAL         R3, 20   # 0x581a
        BRA_PRED         0, L586a   # 0x581e
        SETP_EQ_NPI      P0, R0, R13, 4   # 0x5822
        BRA_PRED         0, L58ae   # 0x5826
        SETP_EQ_NPI      P0, R0, R13, 5   # 0x582a
        BRA_PRED         4, L58d2   # 0x582e
        MOVI48           R5, 3212836864   # 0x5832
        MOVI             R7, 0   # 0x5838
        MOVI             R9, 0   # 0x583c
        MOVI             R0, 0   # 0x5840
        ST_LOCAL         R0, 148   # 0x5844
        MOVI             R12, 0   # 0x5848
        MOVI             R4, 0   # 0x584c
        C_BRA            L58d2   # 0x5850
L5852:  MOVI             R4, 0   # 0x5852
        MOVI48           R12, 1065353216   # 0x5856
        MOVI48           R9, 1048576000   # 0x585c
        MOVI48           R7, 1061158912   # 0x5862
        C_BRA            L589e   # 0x5868
L586a:  MOVI48           R4, 3212836864   # 0x586a
L5870:  MOVI             R12, 0   # 0x5870
        MOVI48           R7, 1061158912   # 0x5874
        MOVI48           R9, 1061158912   # 0x587a
        MOVI48           R0, 1061158912   # 0x5880
        C_BRA            L58a4   # 0x5886
L5888:  MOVI             R4, 0   # 0x5888
        MOVI48           R12, 3212836864   # 0x588c
        MOVI48           R9, 1061158912   # 0x5892
        MOVI48           R7, 1048576000   # 0x5898
L589e:  MOVI48           R0, 1048576000   # 0x589e
L58a4:  ST_LOCAL         R0, 148   # 0x58a4
        MOVI             R5, 0   # 0x58a8
        C_BRA            L58d2   # 0x58ac
L58ae:  MOVI48           R5, 1065353216   # 0x58ae
        MOVI             R12, 0   # 0x58b4
        MOVI48           R7, 1061158912   # 0x58b8
        MOVI48           R9, 1061158912   # 0x58be
        MOVI48           R0, 1061158912   # 0x58c4
        ST_LOCAL         R0, 148   # 0x58ca
        MOVI             R4, 0   # 0x58ce
L58d2:  LD_LOCAL         R0, 28   # 0x58d2
        LD_LOCAL         R2, 12   # 0x58d6
        FFMA_F0          R8, R3, R2, R0   # 0x58da
        LD_LOCAL         R0, 32   # 0x58de
        FFMA_F0          R6, R14, R2, R0   # 0x58e2
        LD_LOCAL         R0, 36   # 0x58e6
        LD_LOCAL         R1, 24   # 0x58ea
        FFMA_F0          R1, R1, R2, R0   # 0x58ee
        MOVI48           R0, 4294967295   # 0x58f2
        SETP_LT_NP       P0, R0, R0, R13   # 0x58f8
        ST_LOCAL         R1, 48   # 0x58fc
        ST_LOCAL         R6, 52   # 0x5900
        ST_LOCAL         R8, 56   # 0x5904
        BRA_PRED         4, L5928   # 0x5908
        MOVI             R0, 0   # 0x590c
        ST_LOCAL         R0, 40   # 0x5910
        MOVI             R2, 0   # 0x5914
        MOVI             R14, 0   # 0x5918
        MOVI             R1, 0   # 0x591c
        MOVI             R8, 0   # 0x5920
        BRA              L5bf6   # 0x5924
L5928:  MOVI             R0, 2   # 0x5928
        LD_GLOBAL        R0, R0, 28   # 0x592c
        LD_LOCAL         R14, 40   # 0x5930
        MULI             R13, R14, 40   # 0x5934
        LD_GLOBAL_IDX    R2, R0, R13, 0, 8   # 0x5938
        FSUB             R3, R8, R2, R0   # 0x593c
        ST_LOCAL         R3, 92   # 0x5940
        LD_GLOBAL_IDX    R2, R0, R13, 0, 4   # 0x5944
        FSUB             R4, R6, R2, R0   # 0x5948
        ST_LOCAL         R4, 88   # 0x594c
        LD_GLOBAL_IDX    R2, R0, R13, 0, 0   # 0x5950
        FSUB             R1, R1, R2, R0   # 0x5954
        ST_LOCAL         R1, 12   # 0x5958
        FMUL             R2, R1, R1, R0   # 0x595c
        FFMA_ACC_F0      R2, R4, R4   # 0x5960
        FFMA_ACC_F0      R2, R3, R3   # 0x5962
        MOVI48           R11, 1266679808   # 0x5964
        FMUL             R3, R2, R11, R0   # 0x596a
        MOVI48           R4, 8388608   # 0x596e
        SETP_LT_U_NP     P0, R0, R2, R4   # 0x5974
        SEL              R3, 0, R3, R2, R0   # 0x5978
        MOVI48           R12, 2139095040   # 0x597c
        MOVI             R4, 24   # 0x5982
        MOVI             R1, 0   # 0x5986
        SEL              R5, 0, R4, R1, R0   # 0x598a
        SHRI             R6, R3, 23   # 0x598e
        SUB              R5, R6, R5, R0   # 0x5992
        MOVI48           R1, 8388607   # 0x5996
        C_AND            R3, R1   # 0x599c
        ADDI             R5, R5, -127   # 0x599e
        ANDI             R6, R5, 1   # 0x59a2
        SHLI             R6, R6, 23   # 0x59a6
        C_OR             R3, R6   # 0x59aa
        C_ADD            R3, R10   # 0x59ac
        RSQRT_F32        R6, R3, R0, R0   # 0x59ae
        FMUL             R7, R3, R6, R0   # 0x59b2
        MOVI48           R4, 1056964608   # 0x59b6
        C_FMUL           R6, R4   # 0x59bc
        FNEG_F0          R8, R7, R0, R0   # 0x59be
        FFMA_F0          R8, R8, R6, R4   # 0x59c2
        FFMA_ACC_F0      R7, R7, R8   # 0x59c6
        FNEG_F0          R9, R7, R0, R0   # 0x59c8
        FFMA_ACC_F0      R3, R9, R7   # 0x59cc
        FFMA_ACC_F0      R6, R6, R8   # 0x59ce
        FFMA_F0          R3, R3, R6, R7   # 0x59d0
        ANDI             R5, R5, 1022   # 0x59d4
        SHLI             R5, R5, 22   # 0x59d8
        C_ADD            R5, R3   # 0x59dc
        SETP_EQ_NP       P0, R0, R2, R12   # 0x59de
        MOV_P            R5, 0, R2, R0, R0   # 0x59e2
        MOVI48           R7, 2147483647   # 0x59e6
        AND              R3, R2, R7, R0   # 0x59ec
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x59f0
        MOV_P            R5, 0, R2, R0, R0   # 0x59f4
        SETP_LT_NPI      P0, R0, R2, 0   # 0x59f8
        SEL              R2, 0, R7, R5, R0   # 0x59fc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5a00
        MOV_P            R5, 0, R2, R0, R0   # 0x5a04
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x5a08
        MOV_P            R5, 0, R7, R0, R0   # 0x5a0c
        AND              R2, R5, R7, R0   # 0x5a10
        FMUL             R3, R2, R11, R0   # 0x5a14
        MOVI48           R6, 8388608   # 0x5a18
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x5a1e
        SEL              R6, 0, R3, R2, R0   # 0x5a22
        AND              R3, R6, R1, R0   # 0x5a26
        OR               R7, R3, R10, R0   # 0x5a2a
        RCP_F32          R8, R7, R0, R0   # 0x5a2e
        FNEG_F0          R3, R7, R0, R0   # 0x5a32
        FFMA_F0          R9, R3, R8, R10   # 0x5a36
        FFMA_ACC_F0      R8, R8, R9   # 0x5a3a
        FFMA_F0          R9, R3, R8, R10   # 0x5a3c
        FFMA_ACC_F0      R8, R8, R9   # 0x5a40
        FFMA_F0          R9, R3, R8, R10   # 0x5a42
        FFMA_ACC_F0      R8, R9, R8   # 0x5a46
        ADDI             R9, R8, -1   # 0x5a48
        MOVI48           R1, 1065353216   # 0x5a4c
        FSUB             R10, R8, R9, R0   # 0x5a52
        C_FMUL           R10, R4   # 0x5a56
        FFMA_F0          R11, R3, R8, R1   # 0x5a58
        FFMA_F0          R7, R7, R10, R11   # 0x5a5c
        ANDI             R10, R8, 1   # 0x5a60
        SETP_NE_NPI      P1, R0, R10, 0   # 0x5a64
        SEL              R10, 1, R9, R8, R0   # 0x5a68
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x5a6c
        SEL              R10, 2, R10, R8, R0   # 0x5a70
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x5a74
        MOV_P            R10, 2, R9, R0, R0   # 0x5a78
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x5a7c
        SEL              R7, 2, R10, R8, R0   # 0x5a80
        ADDI             R9, R8, 1   # 0x5a84
        FSUB             R8, R9, R8, R0   # 0x5a88
        C_FMUL           R8, R4   # 0x5a8c
        SEL              R10, 1, R9, R7, R0   # 0x5a8e
        FFMA_F0          R8, R3, R8, R11   # 0x5a92
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5a96
        SEL              R10, 1, R10, R7, R0   # 0x5a9a
        MOVI             R4, 0   # 0x5a9e
        SETP_LT_F_NP     P1, R0, R4, R8   # 0x5aa2
        MOV_P            R10, 1, R9, R0, R0   # 0x5aa6
        SETP_LT_F_NP     P1, R0, R4, R11   # 0x5aaa
        MOV_P            R7, 1, R10, R0, R0   # 0x5aae
        SHRI             R6, R6, 23   # 0x5ab2
        MOVI             R9, 24   # 0x5ab6
        SEL              R8, 0, R9, R4, R0   # 0x5aba
        SUB              R6, R8, R6, R0   # 0x5abe
        SHRI             R8, R7, 23   # 0x5ac2
        C_ADD            R6, R8   # 0x5ac6
        MOVI48           R4, 4294967170   # 0x5ac8
        SUB              R8, R4, R6, R0   # 0x5ace
        SETP_LT_NP       P0, R0, R9, R8   # 0x5ad2
        ST_PRED_LOCAL    1, 228   # 0x5ad6
        MOVI             R4, 24   # 0x5ada
        MOV_P            R8, 0, R4, R0, R0   # 0x5ade
        MOVI48           R4, 4294967169   # 0x5ae2
        FFMA_F0          R9, R3, R7, R1   # 0x5ae8
        MOVI48           R3, 8388607   # 0x5aec
        C_AND            R7, R3   # 0x5af2
        ADDI             R3, R8, -1   # 0x5af4
        MOVI             R11, 1   # 0x5af8
        SHL              R10, R11, R3, R0   # 0x5afc
        C_SHL            R11, R8   # 0x5b00
        MOVI48           R3, 8388608   # 0x5b02
        OR               R12, R7, R3, R0   # 0x5b08
        SHR              R3, R12, R8, R0   # 0x5b0c
        ADDI             R8, R11, -1   # 0x5b10
        C_AND            R8, R12   # 0x5b14
        MOVI48           R12, 2147483648   # 0x5b16
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x5b1c
        ST_PRED_LOCAL    1, 232   # 0x5b20
        LD_LOCAL         R1, 16   # 0x5b24
        SETP_EQ_NP       P0, R0, R8, R10   # 0x5b28
        ST_PRED_LOCAL    1, 236   # 0x5b2c
        MOVI48           R10, 1065353216   # 0x5b30
        SHLI             R8, R6, 23   # 0x5b36
        C_OR             R7, R8   # 0x5b3a
        ANDI             R8, R3, 1   # 0x5b3c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5b40
        MOVI             R8, 0   # 0x5b44
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x5b48
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x5b4c
        PAND             P0, 2, 0   # 0x5b50
        POR              P0, 1, 0   # 0x5b52
        LD_PRED_LOCAL    2, 232   # 0x5b54
        PAND             P0, 1, 0   # 0x5b58
        C_ADD            R7, R10   # 0x5b5a
        LD_PRED_LOCAL    2, 228   # 0x5b5c
        POR              P0, 1, 0   # 0x5b60
        ADDI_P           R3, 0, R3, 1   # 0x5b62
        MOVI             R8, 0   # 0x5b66
        LD_PRED_LOCAL    1, 228   # 0x5b6a
        MOV_P            R3, 0, R8, R0, R0   # 0x5b6e
        SETP_LT_NP       P0, R0, R4, R6   # 0x5b72
        MOVI             R8, 0   # 0x5b76
        MOV_P            R3, 0, R7, R0, R0   # 0x5b7a
        MOVI             R1, 127   # 0x5b7e
        SETP_LT_NP       P0, R0, R1, R6   # 0x5b82
        MOVI48           R11, 2139095040   # 0x5b86
        MOV_P            R3, 0, R11, R0, R0   # 0x5b8c
        SETP_EQ_NP       P0, R0, R2, R11   # 0x5b90
        MOV_P            R3, 0, R8, R0, R0   # 0x5b94
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x5b98
        MOV_P            R3, 0, R11, R0, R0   # 0x5b9c
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x5ba0
        AND              R2, R5, R12, R0   # 0x5ba4
        LD_LOCAL         R5, 92   # 0x5ba8
        LD_LOCAL         R4, 88   # 0x5bac
        OR               R12, R3, R2, R0   # 0x5bb0
        MOVI48           R1, 2147483647   # 0x5bb4
        MOV_P            R12, 0, R1, R0, R0   # 0x5bba
        C_SHLI           R14, 2   # 0x5bbe
        ADDI             R3, R14, 2560   # 0x5bc0
        LD_GLOBAL_IDX    R1, R0, R13, 0, 36   # 0x5bc4
        LD_GLOBAL_IDX    R14, R0, R13, 0, 32   # 0x5bc8
        LD_GLOBAL_IDX    R2, R0, R13, 0, 28   # 0x5bcc
        LD_GLOBAL_IDX    R6, R0, R13, 0, 24   # 0x5bd0
        ST_LOCAL         R6, 148   # 0x5bd4
        LD_GLOBAL_IDX    R9, R0, R13, 0, 20   # 0x5bd8
        LD_GLOBAL_IDX    R7, R0, R13, 0, 16   # 0x5bdc
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x5be0
        ST_LOCAL         R0, 40   # 0x5be4
        LD_LOCAL         R3, 20   # 0x5be8
        C_FMUL           R5, R12   # 0x5bec
        C_FMUL           R4, R12   # 0x5bee
        LD_LOCAL         R0, 12   # 0x5bf0
        C_FMUL           R12, R0   # 0x5bf4
L5bf6:  LD_LOCAL         R0, 156   # 0x5bf6
        C_FMUL           R14, R0   # 0x5bfa
        LD_LOCAL         R0, 160   # 0x5bfc
        FMUL             R13, R0, R2, R0   # 0x5c00
        LD_LOCAL         R0, 152   # 0x5c04
        C_FMUL           R1, R0   # 0x5c08
        SETP_LT_F_NP     P0, R0, R8, R2   # 0x5c0a
        MOVI             R6, 2   # 0x5c0e
        ST_LOCAL         R12, 120   # 0x5c12
        ST_LOCAL         R4, 88   # 0x5c16
        ST_LOCAL         R5, 92   # 0x5c1a
        ST_LOCAL         R14, 12   # 0x5c1e
        BRA_PRED         4, L5c42   # 0x5c22
        MOVI48           R14, 2147483647   # 0x5c26
        LD_LOCAL         R3, 124   # 0x5c2c
        LD_LOCAL         R4, 128   # 0x5c30
        LD_LOCAL         R5, 132   # 0x5c34
        MOVI48           R11, 8388607   # 0x5c38
        BRA              L707a   # 0x5c3e
L5c42:  LD_LOCAL         R0, 24   # 0x5c42
        FMUL             R0, R0, R12, R0   # 0x5c46
        LD_LOCAL         R2, 16   # 0x5c4a
        FFMA_ACC_F0      R0, R4, R2   # 0x5c4e
        FFMA_ACC_F0      R0, R5, R3   # 0x5c50
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5c52
        FNEG_F0          R2, R5, R0, R0   # 0x5c56
        MOV_P            R2, 0, R5, R0, R0   # 0x5c5a
        ST_LOCAL         R2, 64   # 0x5c5e
        FNEG_F0          R2, R4, R0, R0   # 0x5c62
        MOV_P            R2, 0, R4, R0, R0   # 0x5c66
        ST_LOCAL         R2, 60   # 0x5c6a
        FNEG_F0          R4, R12, R0, R0   # 0x5c6e
        MOV_P            R4, 0, R12, R0, R0   # 0x5c72
        LD_LOCAL         R2, 116   # 0x5c76
        SETP_LT_U_NPI    P0, R0, R2, 3   # 0x5c7a
        ST_LOCAL         R1, 68   # 0x5c7e
        BRA_PRED         0, L5eb2   # 0x5c82
        ST_LOCAL         R4, 72   # 0x5c86
        LD_LOCAL         R1, 148   # 0x5c8a
        SETP_LT_F_NP     P0, R0, R1, R9   # 0x5c8e
        SEL              R4, 0, R9, R1, R0   # 0x5c92
        SETP_LT_F_NP     P0, R0, R1, R7   # 0x5c96
        SEL              R2, 0, R7, R4, R0   # 0x5c9a
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x5c9e
        MOV_P            R4, 0, R2, R0, R0   # 0x5ca2
        LD_LOCAL         R3, 164   # 0x5ca6
        SHLI             R2, R3, 13   # 0x5caa
        C_XOR            R2, R3   # 0x5cae
        SHRI             R3, R2, 17   # 0x5cb0
        C_XOR            R2, R3   # 0x5cb4
        SHLI             R3, R2, 5   # 0x5cb6
        C_XOR            R2, R3   # 0x5cba
        ST_LOCAL         R2, 164   # 0x5cbc
        SHRI             R2, R2, 8   # 0x5cc0
        CVT_F32_U32      R5, R2, R0, R0   # 0x5cc4
        MOVI48           R2, 864026624   # 0x5cc8
        C_FMUL           R5, R2   # 0x5cce
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5cd0
        BRA_PRED         0, L5eba   # 0x5cd4
        FABS_F0          R3, R4, R0, R0   # 0x5cd8
        MOVI48           R2, 1266679808   # 0x5cdc
        C_FMUL           R3, R2   # 0x5ce2
        MOVI48           R2, 2147483647   # 0x5ce4
        C_AND            R2, R4   # 0x5cea
        MOVI48           R6, 8388608   # 0x5cec
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x5cf2
        SEL              R6, 0, R3, R2, R0   # 0x5cf6
        MOVI48           R3, 8388607   # 0x5cfa
        C_AND            R3, R6   # 0x5d00
        ST_LOCAL         R7, 108   # 0x5d02
        OR               R7, R3, R10, R0   # 0x5d06
        RCP_F32          R8, R7, R0, R0   # 0x5d0a
        FNEG_F0          R3, R7, R0, R0   # 0x5d0e
        ST_LOCAL         R9, 112   # 0x5d12
        FFMA_F0          R9, R3, R8, R10   # 0x5d16
        FFMA_ACC_F0      R8, R8, R9   # 0x5d1a
        FFMA_F0          R9, R3, R8, R10   # 0x5d1c
        FFMA_ACC_F0      R8, R8, R9   # 0x5d20
        FFMA_F0          R9, R3, R8, R10   # 0x5d22
        FFMA_ACC_F0      R8, R9, R8   # 0x5d26
        ADDI             R9, R8, -1   # 0x5d28
        FSUB             R11, R8, R9, R0   # 0x5d2c
        MOVI48           R14, 1056964608   # 0x5d30
        C_FMUL           R11, R14   # 0x5d36
        FFMA_F0          R12, R3, R8, R10   # 0x5d38
        FFMA_F0          R7, R7, R11, R12   # 0x5d3c
        ANDI             R11, R8, 1   # 0x5d40
        SETP_NE_NPI      P1, R0, R11, 0   # 0x5d44
        SEL              R11, 1, R9, R8, R0   # 0x5d48
        ST_LOCAL         R13, 76   # 0x5d4c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x5d50
        SEL              R11, 2, R11, R8, R0   # 0x5d54
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x5d58
        MOV_P            R11, 2, R9, R0, R0   # 0x5d5c
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5d60
        SEL              R9, 2, R11, R8, R0   # 0x5d64
        ADDI             R7, R8, 1   # 0x5d68
        FSUB             R8, R7, R8, R0   # 0x5d6c
        C_FMUL           R8, R14   # 0x5d70
        SEL              R11, 1, R7, R9, R0   # 0x5d72
        FFMA_F0          R8, R3, R8, R12   # 0x5d76
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5d7a
        SEL              R11, 1, R11, R9, R0   # 0x5d7e
        MOVI             R13, 0   # 0x5d82
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x5d86
        MOV_P            R11, 1, R7, R0, R0   # 0x5d8a
        MOVI             R7, 0   # 0x5d8e
        SETP_LT_F_NP     P1, R0, R7, R12   # 0x5d92
        MOV_P            R9, 1, R11, R0, R0   # 0x5d96
        SHRI             R7, R6, 23   # 0x5d9a
        MOVI             R6, 0   # 0x5d9e
        MOVI             R12, 24   # 0x5da2
        SEL              R8, 0, R12, R6, R0   # 0x5da6
        SUB              R7, R8, R7, R0   # 0x5daa
        SHRI             R8, R9, 23   # 0x5dae
        C_ADD            R7, R8   # 0x5db2
        MOVI48           R8, 4294967170   # 0x5db4
        C_SUB            R8, R7   # 0x5dba
        SETP_LT_NP       P0, R0, R12, R8   # 0x5dbc
        ST_PRED_LOCAL    1, 228   # 0x5dc0
        MOV_P            R8, 0, R12, R0, R0   # 0x5dc4
        FFMA_F0          R11, R3, R9, R10   # 0x5dc8
        MOVI48           R3, 8388607   # 0x5dcc
        C_AND            R9, R3   # 0x5dd2
        ADDI             R3, R8, -1   # 0x5dd4
        MOVI             R13, 1   # 0x5dd8
        SHL              R12, R13, R3, R0   # 0x5ddc
        C_SHL            R13, R8   # 0x5de0
        MOVI48           R3, 8388608   # 0x5de2
        OR               R14, R9, R3, R0   # 0x5de8
        SHR              R3, R14, R8, R0   # 0x5dec
        ADDI             R8, R13, -1   # 0x5df0
        C_AND            R8, R14   # 0x5df4
        MOVI48           R14, 8388608   # 0x5df6
        SETP_LT_U_NP     P0, R0, R12, R8   # 0x5dfc
        ST_PRED_LOCAL    1, 232   # 0x5e00
        MOVI48           R13, 4294967169   # 0x5e04
        SETP_EQ_NP       P0, R0, R8, R12   # 0x5e0a
        ST_PRED_LOCAL    1, 236   # 0x5e0e
        MOVI48           R12, 2147483648   # 0x5e12
        SHLI             R8, R7, 23   # 0x5e18
        C_OR             R8, R9   # 0x5e1c
        ANDI             R9, R3, 1   # 0x5e1e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5e22
        MOVI             R9, 0   # 0x5e26
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x5e2a
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x5e2e
        LD_LOCAL         R9, 16   # 0x5e32
        PAND             P0, 2, 0   # 0x5e36
        POR              P0, 1, 0   # 0x5e38
        LD_PRED_LOCAL    2, 232   # 0x5e3a
        PAND             P0, 1, 0   # 0x5e3e
        C_ADD            R8, R10   # 0x5e40
        LD_PRED_LOCAL    2, 228   # 0x5e42
        POR              P0, 1, 0   # 0x5e46
        ADDI_P           R3, 0, R3, 1   # 0x5e48
        LD_PRED_LOCAL    1, 228   # 0x5e4c
        MOV_P            R3, 0, R6, R0, R0   # 0x5e50
        SETP_LT_NP       P0, R0, R13, R7   # 0x5e54
        LD_LOCAL         R13, 76   # 0x5e58
        MOVI48           R11, 2139095040   # 0x5e5c
        MOVI             R9, 127   # 0x5e62
        MOV_P            R3, 0, R8, R0, R0   # 0x5e66
        MOVI             R8, 0   # 0x5e6a
        SETP_LT_NP       P0, R0, R9, R7   # 0x5e6e
        LD_LOCAL         R9, 112   # 0x5e72
        MOV_P            R3, 0, R11, R0, R0   # 0x5e76
        SETP_EQ_NP       P0, R0, R2, R11   # 0x5e7a
        MOV_P            R3, 0, R6, R0, R0   # 0x5e7e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x5e82
        LD_LOCAL         R7, 108   # 0x5e86
        MOV_P            R3, 0, R11, R0, R0   # 0x5e8a
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x5e8e
        AND              R2, R4, R12, R0   # 0x5e92
        LD_LOCAL         R12, 120   # 0x5e96
        C_OR             R2, R3   # 0x5e9a
        MOVI48           R3, 2147483647   # 0x5e9c
        MOV_P            R2, 0, R3, R0, R0   # 0x5ea2
        C_FMUL           R7, R2   # 0x5ea6
        C_FMUL           R9, R2   # 0x5ea8
        C_FMUL           R1, R2   # 0x5eaa
        ST_LOCAL         R1, 148   # 0x5eac
        C_BRA            L5ec0   # 0x5eb0
L5eb2:  MOVI48           R14, 8388608   # 0x5eb2
        C_BRA            L5ed0   # 0x5eb8
L5eba:  MOVI48           R14, 8388608   # 0x5eba
L5ec0:  SETP_LE_F_NP     P0, R0, R4, R5   # 0x5ec0
        LD_LOCAL         R3, 20   # 0x5ec4
        LD_LOCAL         R4, 72   # 0x5ec8
        BRA_PRED         0, L6652   # 0x5ecc
L5ed0:  LD_LOCAL         R2, 152   # 0x5ed0
        LD_LOCAL         R1, 148   # 0x5ed4
        C_FMUL           R2, R1   # 0x5ed8
        ST_LOCAL         R2, 152   # 0x5eda
        LD_LOCAL         R2, 156   # 0x5ede
        C_FMUL           R2, R9   # 0x5ee2
        ST_LOCAL         R2, 156   # 0x5ee4
        LD_LOCAL         R2, 160   # 0x5ee8
        C_FMUL           R2, R7   # 0x5eec
        ST_LOCAL         R2, 160   # 0x5eee
        LD_LOCAL         R1, 40   # 0x5ef2
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x5ef6
        MOVI             R5, 24   # 0x5efa
        BRA_PRED         0, L65f6   # 0x5efe
        SETP_NE_NPI      P0, R0, R1, 0   # 0x5f02
        BRA_PRED         0, L6672   # 0x5f06
        ST_LOCAL         R4, 72   # 0x5f0a
        ST_LOCAL         R13, 76   # 0x5f0e
        ST_LOCAL         R9, 112   # 0x5f12
        ST_LOCAL         R7, 108   # 0x5f16
        MOVI48           R4, 864026624   # 0x5f1a
        MOVI48           R6, 3212836864   # 0x5f20
        LD_LOCAL         R7, 164   # 0x5f26
L5f2a:  SHLI             R0, R7, 13   # 0x5f2a
        C_XOR            R0, R7   # 0x5f2e
        SHRI             R1, R0, 17   # 0x5f30
        C_XOR            R0, R1   # 0x5f34
        SHLI             R1, R0, 5   # 0x5f36
        C_XOR            R1, R0   # 0x5f3a
        SHLI             R0, R1, 13   # 0x5f3c
        C_XOR            R0, R1   # 0x5f40
        SHRI             R2, R0, 17   # 0x5f42
        C_XOR            R0, R2   # 0x5f46
        SHLI             R2, R0, 5   # 0x5f48
        XOR              R7, R2, R0, R0   # 0x5f4c
        C_SHRI           R1, 8   # 0x5f50
        SHRI             R0, R7, 8   # 0x5f52
        CVT_F32_U32      R0, R0, R0, R0   # 0x5f56
        CVT_F32_U32      R1, R1, R0, R0   # 0x5f5a
        C_FMUL           R0, R4   # 0x5f5e
        C_FMUL           R1, R4   # 0x5f60
        C_FADD           R0, R0   # 0x5f62
        C_FADD           R1, R1   # 0x5f64
        C_FADD           R0, R6   # 0x5f66
        C_FADD           R1, R6   # 0x5f68
        FMUL             R2, R0, R0, R0   # 0x5f6a
        FFMA_ACC_F0      R2, R1, R1   # 0x5f6e
        SETP_LE_F_NP     P0, R0, R10, R2   # 0x5f70
        BRA_PRED         0, L5f2a   # 0x5f74
        ST_LOCAL         R7, 164   # 0x5f78
        FSUB             R8, R10, R2, R0   # 0x5f7c
        MOVI48           R11, 1266679808   # 0x5f80
        FMUL             R2, R8, R11, R0   # 0x5f86
        SETP_LT_U_NP     P0, R0, R8, R14   # 0x5f8a
        SEL              R2, 0, R2, R8, R0   # 0x5f8e
        MOVI             R3, 0   # 0x5f92
        SEL              R3, 0, R5, R3, R0   # 0x5f96
        SHRI             R4, R2, 23   # 0x5f9a
        SUB              R3, R4, R3, R0   # 0x5f9e
        MOVI48           R4, 8388607   # 0x5fa2
        C_AND            R2, R4   # 0x5fa8
        ADDI             R3, R3, -127   # 0x5faa
        ST_LOCAL         R3, 24   # 0x5fae
        C_ANDI           R3, 1   # 0x5fb2
        SHLI             R3, R3, 23   # 0x5fb4
        C_OR             R2, R3   # 0x5fb8
        C_ADD            R2, R10   # 0x5fba
        RSQRT_F32        R3, R2, R0, R0   # 0x5fbc
        FMUL             R4, R2, R3, R0   # 0x5fc0
        MOVI48           R5, 1056964608   # 0x5fc4
        C_FMUL           R3, R5   # 0x5fca
        FNEG_F0          R7, R4, R0, R0   # 0x5fcc
        FFMA_F0          R7, R7, R3, R5   # 0x5fd0
        FFMA_ACC_F0      R4, R4, R7   # 0x5fd4
        FNEG_F0          R9, R4, R0, R0   # 0x5fd6
        FFMA_ACC_F0      R2, R9, R4   # 0x5fda
        FFMA_ACC_F0      R3, R3, R7   # 0x5fdc
        FFMA_F0          R7, R2, R3, R4   # 0x5fde
        FABS_F0          R2, R12, R0, R0   # 0x5fe2
        MOVI48           R3, 1036831949   # 0x5fe6
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x5fec
        MOVI             R12, 0   # 0x5ff0
        SEL              R3, 0, R12, R10, R0   # 0x5ff4
        SEL              R4, 0, R10, R12, R0   # 0x5ff8
        MOVI48           R13, 8388608   # 0x5ffc
        LD_LOCAL         R14, 72   # 0x6002
        FMUL             R2, R4, R14, R0   # 0x6006
        LD_LOCAL         R5, 60   # 0x600a
        FMUL             R9, R3, R5, R0   # 0x600e
        FSUB             R6, R9, R2, R0   # 0x6012
        ST_LOCAL         R6, 20   # 0x6016
        LD_LOCAL         R2, 64   # 0x601a
        C_FMUL           R3, R2   # 0x601e
        FMUL             R9, R14, R12, R0   # 0x6020
        FSUB             R3, R9, R3, R0   # 0x6024
        C_FMUL           R4, R2   # 0x6028
        FMUL             R9, R5, R12, R0   # 0x602a
        FSUB             R2, R4, R9, R0   # 0x602e
        ST_LOCAL         R2, 16   # 0x6032
        FMUL             R9, R2, R2, R0   # 0x6036
        FFMA_ACC_F0      R9, R3, R3   # 0x603a
        FFMA_ACC_F0      R9, R6, R6   # 0x603c
        MOVI             R6, 0   # 0x603e
        FMUL             R11, R9, R11, R0   # 0x6042
        SETP_LT_U_NP     P0, R0, R9, R13   # 0x6046
        SEL              R11, 0, R11, R9, R0   # 0x604a
        MOVI             R2, 24   # 0x604e
        SEL              R12, 0, R2, R6, R0   # 0x6052
        SHRI             R13, R11, 23   # 0x6056
        SUB              R12, R13, R12, R0   # 0x605a
        MOVI48           R4, 8388607   # 0x605e
        AND              R13, R11, R4, R0   # 0x6064
        ADDI             R11, R12, -127   # 0x6068
        ANDI             R12, R11, 1   # 0x606c
        SHLI             R12, R12, 23   # 0x6070
        C_OR             R12, R13   # 0x6074
        C_ADD            R12, R10   # 0x6076
        RSQRT_F32        R13, R12, R0, R0   # 0x6078
        MOVI48           R2, 8388608   # 0x607c
        FMUL             R14, R12, R13, R0   # 0x6082
        MOVI48           R5, 1056964608   # 0x6086
        C_FMUL           R13, R5   # 0x608c
        FNEG_F0          R4, R14, R0, R0   # 0x608e
        FFMA_F0          R4, R4, R13, R5   # 0x6092
        FFMA_ACC_F0      R14, R14, R4   # 0x6096
        FNEG_F0          R10, R14, R0, R0   # 0x6098
        FFMA_F0          R10, R10, R14, R12   # 0x609c
        FFMA_F0          R4, R13, R4, R13   # 0x60a0
        FFMA_F0          R4, R10, R4, R14   # 0x60a4
        LD_LOCAL         R5, 24   # 0x60a8
        ANDI             R5, R5, 1022   # 0x60ac
        SHLI             R5, R5, 22   # 0x60b0
        C_ADD            R5, R7   # 0x60b4
        MOVI48           R12, 2139095040   # 0x60b6
        SETP_EQ_NP       P0, R0, R8, R12   # 0x60bc
        MOV_P            R5, 0, R8, R0, R0   # 0x60c0
        MOVI48           R7, 2147483647   # 0x60c4
        AND              R13, R8, R7, R0   # 0x60ca
        ST_LOCAL         R13, 24   # 0x60ce
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x60d2
        MOV_P            R5, 0, R8, R0, R0   # 0x60d6
        SETP_LT_NPI      P0, R0, R8, 0   # 0x60da
        SEL              R8, 0, R7, R5, R0   # 0x60de
        SETP_NE_NPI      P0, R0, R13, 0   # 0x60e2
        MOV_P            R5, 0, R8, R0, R0   # 0x60e6
        ANDI             R8, R11, 1022   # 0x60ea
        SHLI             R8, R8, 22   # 0x60ee
        C_ADD            R8, R4   # 0x60f2
        SETP_EQ_NP       P0, R0, R9, R12   # 0x60f4
        MOV_P            R8, 0, R9, R0, R0   # 0x60f8
        AND              R4, R9, R7, R0   # 0x60fc
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x6100
        MOV_P            R8, 0, R9, R0, R0   # 0x6104
        SETP_LT_NPI      P0, R0, R9, 0   # 0x6108
        SEL              R9, 0, R7, R8, R0   # 0x610c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6110
        MOV_P            R8, 0, R9, R0, R0   # 0x6114
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x6118
        MOV_P            R8, 0, R7, R0, R0   # 0x611c
        AND              R9, R8, R7, R0   # 0x6120
        MOVI48           R4, 1266679808   # 0x6124
        FMUL             R4, R9, R4, R0   # 0x612a
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x612e
        SEL              R12, 0, R4, R9, R0   # 0x6132
        MOVI48           R2, 8388607   # 0x6136
        AND              R4, R12, R2, R0   # 0x613c
        MOVI48           R2, 1065353216   # 0x6140
        C_OR             R4, R2   # 0x6146
        RCP_F32          R10, R4, R0, R0   # 0x6148
        FNEG_F0          R11, R4, R0, R0   # 0x614c
        FFMA_F0          R13, R11, R10, R2   # 0x6150
        FFMA_ACC_F0      R10, R10, R13   # 0x6154
        FFMA_F0          R13, R11, R10, R2   # 0x6156
        FFMA_ACC_F0      R10, R10, R13   # 0x615a
        FFMA_F0          R13, R11, R10, R2   # 0x615c
        FFMA_ACC_F0      R10, R13, R10   # 0x6160
        ADDI             R13, R10, -1   # 0x6162
        FSUB             R14, R10, R13, R0   # 0x6166
        MOVI48           R2, 1056964608   # 0x616a
        C_FMUL           R14, R2   # 0x6170
        MOVI48           R2, 1065353216   # 0x6172
        FFMA_ACC_F0      R2, R11, R10   # 0x6178
        FFMA_F0          R4, R4, R14, R2   # 0x617a
        ANDI             R14, R10, 1   # 0x617e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x6182
        SEL              R14, 1, R13, R10, R0   # 0x6186
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x618a
        SEL              R7, 2, R14, R10, R0   # 0x618e
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x6192
        MOV_P            R7, 2, R13, R0, R0   # 0x6196
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x619a
        SEL              R4, 2, R7, R10, R0   # 0x619e
        ADDI             R7, R10, 1   # 0x61a2
        FSUB             R10, R7, R10, R0   # 0x61a6
        SEL              R13, 1, R7, R4, R0   # 0x61aa
        MOVI48           R14, 1056964608   # 0x61ae
        C_FMUL           R10, R14   # 0x61b4
        FFMA_F0          R10, R11, R10, R2   # 0x61b6
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x61ba
        SEL              R13, 1, R13, R4, R0   # 0x61be
        MOVI             R14, 0   # 0x61c2
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x61c6
        MOV_P            R13, 1, R7, R0, R0   # 0x61ca
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x61ce
        MOV_P            R4, 1, R13, R0, R0   # 0x61d2
        SHRI             R2, R12, 23   # 0x61d6
        MOVI             R10, 24   # 0x61da
        SEL              R7, 0, R10, R6, R0   # 0x61de
        SUB              R2, R7, R2, R0   # 0x61e2
        SHRI             R7, R4, 23   # 0x61e6
        ADD              R12, R7, R2, R0   # 0x61ea
        MOVI48           R2, 4294967170   # 0x61ee
        C_SUB            R2, R12   # 0x61f4
        SETP_LT_NP       P0, R0, R10, R2   # 0x61f6
        ST_PRED_LOCAL    1, 228   # 0x61fa
        MOV_P            R2, 0, R10, R0, R0   # 0x61fe
        MOVI             R13, 1   # 0x6202
        SHL              R7, R13, R2, R0   # 0x6206
        ADDI             R7, R7, -1   # 0x620a
        MOVI48           R10, 1065353216   # 0x620e
        FFMA_ACC_F0      R10, R11, R4   # 0x6214
        MOVI48           R11, 8388607   # 0x6216
        C_AND            R4, R11   # 0x621c
        MOVI48           R11, 8388608   # 0x621e
        C_OR             R11, R4   # 0x6224
        C_AND            R7, R11   # 0x6226
        C_SHR            R11, R2   # 0x6228
        ADDI             R2, R2, -1   # 0x622a
        SHL              R2, R13, R2, R0   # 0x622e
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x6232
        ST_PRED_LOCAL    1, 232   # 0x6236
        SETP_EQ_NP       P2, R0, R7, R2   # 0x623a
        SHLI             R2, R12, 23   # 0x623e
        C_OR             R2, R4   # 0x6242
        ANDI             R4, R11, 1   # 0x6244
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6248
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x624c
        PAND             P0, 1, 0   # 0x6250
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x6252
        POR              P0, 1, 0   # 0x6256
        PAND             P0, 2, 0   # 0x6258
        LD_PRED_LOCAL    2, 228   # 0x625a
        POR              P0, 1, 0   # 0x625e
        ADDI_P           R11, 0, R11, 1   # 0x6260
        LD_PRED_LOCAL    1, 228   # 0x6264
        MOV_P            R11, 0, R6, R0, R0   # 0x6268
        MOVI48           R4, 1065353216   # 0x626c
        C_ADD            R2, R4   # 0x6272
        MOVI48           R4, 4294967169   # 0x6274
        SETP_LT_NP       P0, R0, R4, R12   # 0x627a
        MOV_P            R11, 0, R2, R0, R0   # 0x627e
        MOVI             R2, 127   # 0x6282
        SETP_LT_NP       P0, R0, R2, R12   # 0x6286
        MOVI48           R4, 2139095040   # 0x628a
        MOV_P            R11, 0, R4, R0, R0   # 0x6290
        SETP_EQ_NP       P0, R0, R9, R4   # 0x6294
        MOV_P            R11, 0, R6, R0, R0   # 0x6298
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x629c
        MOV_P            R11, 0, R4, R0, R0   # 0x62a0
        MOVI48           R2, 2147483648   # 0x62a4
        C_AND            R2, R8   # 0x62aa
        C_OR             R2, R11   # 0x62ac
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x62ae
        MOVI48           R13, 2147483647   # 0x62b2
        MOV_P            R2, 0, R13, R0, R0   # 0x62b8
        LD_LOCAL         R14, 20   # 0x62bc
        C_FMUL           R14, R2   # 0x62c0
        C_FMUL           R3, R2   # 0x62c2
        LD_LOCAL         R4, 16   # 0x62c4
        C_FMUL           R2, R4   # 0x62c8
        LD_LOCAL         R11, 60   # 0x62ca
        FMUL             R4, R11, R2, R0   # 0x62ce
        LD_LOCAL         R8, 72   # 0x62d2
        FMUL             R7, R8, R3, R0   # 0x62d6
        FSUB             R4, R7, R4, R0   # 0x62da
        FMUL             R7, R8, R14, R0   # 0x62de
        C_MOV            R10, R8   # 0x62e2
        LD_LOCAL         R9, 64   # 0x62e4
        FMUL             R8, R9, R2, R0   # 0x62e8
        FSUB             R7, R8, R7, R0   # 0x62ec
        FMUL             R8, R9, R3, R0   # 0x62f0
        C_MOV            R12, R9   # 0x62f4
        FMUL             R9, R11, R14, R0   # 0x62f6
        FSUB             R8, R9, R8, R0   # 0x62fa
        C_FMUL           R14, R1   # 0x62fe
        C_FMUL           R3, R1   # 0x6300
        C_FMUL           R2, R1   # 0x6302
        FFMA_F0          R1, R8, R0, R2   # 0x6304
        FFMA_F0          R2, R7, R0, R3   # 0x6308
        FFMA_F0          R0, R4, R0, R14   # 0x630c
        MOVI48           R3, 953267991   # 0x6310
        LD_LOCAL         R4, 56   # 0x6316
        FFMA_ACC_F0      R4, R12, R3   # 0x631a
        ST_LOCAL         R4, 28   # 0x631c
        LD_LOCAL         R4, 52   # 0x6320
        FFMA_ACC_F0      R4, R11, R3   # 0x6324
        ST_LOCAL         R4, 32   # 0x6326
        LD_LOCAL         R4, 48   # 0x632a
        FFMA_F0          R3, R10, R3, R4   # 0x632e
        ST_LOCAL         R3, 36   # 0x6332
        LD_LOCAL         R3, 24   # 0x6336
        MOVI48           R4, 2139095040   # 0x633a
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x6340
        MOV_P            R5, 0, R13, R0, R0   # 0x6344
        FFMA_ACC_F0      R0, R12, R5   # 0x6348
        FFMA_F0          R12, R11, R5, R2   # 0x634a
        FFMA_ACC_F0      R1, R10, R5   # 0x634e
        ST_LOCAL         R1, 24   # 0x6350
        FMUL             R1, R1, R1, R0   # 0x6354
        FFMA_ACC_F0      R1, R12, R12   # 0x6358
        FFMA_F0          R2, R0, R0, R1   # 0x635a
        MOVI48           R10, 1266679808   # 0x635e
        FMUL             R1, R2, R10, R0   # 0x6364
        MOVI48           R9, 8388608   # 0x6368
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x636e
        SEL              R1, 0, R1, R2, R0   # 0x6372
        MOVI             R3, 24   # 0x6376
        SEL              R3, 0, R3, R6, R0   # 0x637a
        SHRI             R4, R1, 23   # 0x637e
        SUB              R3, R4, R3, R0   # 0x6382
        MOVI48           R4, 8388607   # 0x6386
        C_AND            R1, R4   # 0x638c
        ADDI             R3, R3, -127   # 0x638e
        ANDI             R4, R3, 1   # 0x6392
        SHLI             R4, R4, 23   # 0x6396
        C_OR             R1, R4   # 0x639a
        MOVI48           R4, 1065353216   # 0x639c
        C_ADD            R1, R4   # 0x63a2
        RSQRT_F32        R4, R1, R0, R0   # 0x63a4
        FMUL             R5, R1, R4, R0   # 0x63a8
        MOVI48           R8, 1056964608   # 0x63ac
        C_FMUL           R4, R8   # 0x63b2
        FNEG_F0          R7, R5, R0, R0   # 0x63b4
        FFMA_F0          R7, R7, R4, R8   # 0x63b8
        MOVI48           R14, 1056964608   # 0x63bc
        FFMA_ACC_F0      R5, R5, R7   # 0x63c2
        FNEG_F0          R8, R5, R0, R0   # 0x63c4
        FFMA_ACC_F0      R1, R8, R5   # 0x63c8
        FFMA_ACC_F0      R4, R4, R7   # 0x63ca
        FFMA_F0          R1, R1, R4, R5   # 0x63cc
        ANDI             R3, R3, 1022   # 0x63d0
        SHLI             R3, R3, 22   # 0x63d4
        C_ADD            R1, R3   # 0x63d8
        MOVI48           R7, 2139095040   # 0x63da
        SETP_EQ_NP       P0, R0, R2, R7   # 0x63e0
        MOV_P            R1, 0, R2, R0, R0   # 0x63e4
        MOVI48           R5, 2147483647   # 0x63e8
        AND              R3, R2, R5, R0   # 0x63ee
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x63f2
        MOV_P            R1, 0, R2, R0, R0   # 0x63f6
        SETP_LT_NPI      P0, R0, R2, 0   # 0x63fa
        SEL              R2, 0, R5, R1, R0   # 0x63fe
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6402
        MOV_P            R1, 0, R2, R0, R0   # 0x6406
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x640a
        MOV_P            R1, 0, R5, R0, R0   # 0x640e
        AND              R2, R1, R5, R0   # 0x6412
        FMUL             R3, R2, R10, R0   # 0x6416
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x641a
        MOVI48           R13, 8388608   # 0x641e
        SEL              R4, 0, R3, R2, R0   # 0x6424
        MOVI48           R3, 8388607   # 0x6428
        C_AND            R3, R4   # 0x642e
        MOVI48           R5, 1065353216   # 0x6430
        C_OR             R5, R3   # 0x6436
        RCP_F32          R7, R5, R0, R0   # 0x6438
        FNEG_F0          R3, R5, R0, R0   # 0x643c
        MOVI48           R8, 1065353216   # 0x6440
        FFMA_ACC_F0      R8, R3, R7   # 0x6446
        FFMA_ACC_F0      R7, R7, R8   # 0x6448
        MOVI48           R8, 1065353216   # 0x644a
        FFMA_ACC_F0      R8, R3, R7   # 0x6450
        FFMA_ACC_F0      R7, R7, R8   # 0x6452
        MOVI48           R8, 1065353216   # 0x6454
        FFMA_ACC_F0      R8, R3, R7   # 0x645a
        FFMA_ACC_F0      R7, R8, R7   # 0x645c
        ADDI             R8, R7, -1   # 0x645e
        FSUB             R9, R7, R8, R0   # 0x6462
        C_FMUL           R9, R14   # 0x6466
        MOVI48           R10, 1065353216   # 0x6468
        FFMA_ACC_F0      R10, R3, R7   # 0x646e
        FFMA_F0          R5, R5, R9, R10   # 0x6470
        ANDI             R9, R7, 1   # 0x6474
        SETP_NE_NPI      P1, R0, R9, 0   # 0x6478
        SEL              R9, 1, R8, R7, R0   # 0x647c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x6480
        SEL              R9, 2, R9, R7, R0   # 0x6484
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x6488
        MOV_P            R9, 2, R8, R0, R0   # 0x648c
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x6490
        SEL              R5, 2, R9, R7, R0   # 0x6494
        ADDI             R8, R7, 1   # 0x6498
        FSUB             R7, R8, R7, R0   # 0x649c
        C_FMUL           R7, R14   # 0x64a0
        SEL              R9, 1, R8, R5, R0   # 0x64a2
        FFMA_F0          R7, R3, R7, R10   # 0x64a6
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x64aa
        SEL              R9, 1, R9, R5, R0   # 0x64ae
        MOVI             R11, 0   # 0x64b2
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x64b6
        MOV_P            R9, 1, R8, R0, R0   # 0x64ba
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x64be
        MOV_P            R5, 1, R9, R0, R0   # 0x64c2
        SHRI             R4, R4, 23   # 0x64c6
        MOVI             R8, 24   # 0x64ca
        SEL              R7, 0, R8, R6, R0   # 0x64ce
        SUB              R4, R7, R4, R0   # 0x64d2
        SHRI             R7, R5, 23   # 0x64d6
        C_ADD            R4, R7   # 0x64da
        MOVI48           R7, 4294967170   # 0x64dc
        C_SUB            R7, R4   # 0x64e2
        SETP_LT_NP       P0, R0, R8, R7   # 0x64e4
        ST_PRED_LOCAL    1, 228   # 0x64e8
        MOVI             R8, 24   # 0x64ec
        MOV_P            R7, 0, R8, R0, R0   # 0x64f0
        MOVI48           R8, 1065353216   # 0x64f4
        FFMA_ACC_F0      R8, R3, R5   # 0x64fa
        MOVI48           R3, 8388607   # 0x64fc
        C_AND            R5, R3   # 0x6502
        ADDI             R3, R7, -1   # 0x6504
        MOVI             R10, 1   # 0x6508
        SHL              R9, R10, R3, R0   # 0x650c
        C_SHL            R10, R7   # 0x6510
        MOVI48           R14, 2147483647   # 0x6512
        OR               R11, R5, R13, R0   # 0x6518
        SHR              R3, R11, R7, R0   # 0x651c
        ADDI             R7, R10, -1   # 0x6520
        C_AND            R7, R11   # 0x6524
        MOVI48           R11, 8388607   # 0x6526
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x652c
        ST_PRED_LOCAL    1, 232   # 0x6530
        MOVI48           R10, 1065353216   # 0x6534
        SETP_EQ_NP       P0, R0, R7, R9   # 0x653a
        ST_PRED_LOCAL    1, 236   # 0x653e
        SHLI             R7, R4, 23   # 0x6542
        C_OR             R5, R7   # 0x6546
        ANDI             R7, R3, 1   # 0x6548
        SETP_NE_NPI      P0, R0, R7, 0   # 0x654c
        MOVI             R7, 0   # 0x6550
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x6554
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x6558
        MOVI             R8, 0   # 0x655c
        PAND             P0, 2, 0   # 0x6560
        POR              P0, 1, 0   # 0x6562
        LD_PRED_LOCAL    2, 232   # 0x6564
        PAND             P0, 1, 0   # 0x6568
        C_ADD            R5, R10   # 0x656a
        LD_PRED_LOCAL    2, 228   # 0x656c
        POR              P0, 1, 0   # 0x6570
        ADDI_P           R3, 0, R3, 1   # 0x6572
        LD_PRED_LOCAL    1, 228   # 0x6576
        MOV_P            R3, 0, R6, R0, R0   # 0x657a
        MOVI48           R7, 4294967169   # 0x657e
        SETP_LT_NP       P0, R0, R7, R4   # 0x6584
        MOV_P            R3, 0, R5, R0, R0   # 0x6588
        MOVI             R5, 127   # 0x658c
        SETP_LT_NP       P0, R0, R5, R4   # 0x6590
        MOVI48           R5, 2139095040   # 0x6594
        MOV_P            R3, 0, R5, R0, R0   # 0x659a
        SETP_EQ_NP       P0, R0, R2, R5   # 0x659e
        MOV_P            R3, 0, R6, R0, R0   # 0x65a2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x65a6
        MOV_P            R3, 0, R5, R0, R0   # 0x65aa
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x65ae
        MOVI48           R2, 2147483648   # 0x65b2
        C_AND            R1, R2   # 0x65b8
        C_OR             R1, R3   # 0x65ba
        MOV_P            R1, 0, R14, R0, R0   # 0x65bc
        C_FMUL           R0, R1   # 0x65c0
        ST_LOCAL         R0, 20   # 0x65c2
        C_FMUL           R12, R1   # 0x65c6
        ST_LOCAL         R12, 16   # 0x65c8
        LD_LOCAL         R0, 24   # 0x65cc
        C_FMUL           R1, R0   # 0x65d0
        ST_LOCAL         R1, 24   # 0x65d2
        LD_LOCAL         R3, 124   # 0x65d6
        LD_LOCAL         R4, 128   # 0x65da
        LD_LOCAL         R5, 132   # 0x65de
        LD_LOCAL         R7, 108   # 0x65e2
        LD_LOCAL         R9, 112   # 0x65e6
        LD_LOCAL         R1, 68   # 0x65ea
        LD_LOCAL         R13, 76   # 0x65ee
        BRA              L707a   # 0x65f2
L65f6:  MOVI48           R1, 953267991   # 0x65f6
        LD_LOCAL         R2, 56   # 0x65fc
        LD_LOCAL         R5, 64   # 0x6600
        FFMA_ACC_F0      R2, R5, R1   # 0x6604
        ST_LOCAL         R2, 28   # 0x6606
        LD_LOCAL         R2, 52   # 0x660a
        LD_LOCAL         R5, 60   # 0x660e
        FFMA_ACC_F0      R2, R5, R1   # 0x6612
        ST_LOCAL         R2, 32   # 0x6614
        LD_LOCAL         R2, 48   # 0x6618
        FFMA_F0          R1, R4, R1, R2   # 0x661c
        ST_LOCAL         R1, 36   # 0x6620
        MOVI48           R1, 3221225472   # 0x6624
        C_FMUL           R0, R1   # 0x662a
        LD_LOCAL         R1, 92   # 0x662c
        FFMA_ACC_F0      R3, R1, R0   # 0x6630
        ST_LOCAL         R3, 20   # 0x6632
        LD_LOCAL         R1, 88   # 0x6636
        LD_LOCAL         R2, 16   # 0x663a
        FFMA_ACC_F0      R2, R1, R0   # 0x663e
        ST_LOCAL         R2, 16   # 0x6640
        LD_LOCAL         R1, 24   # 0x6644
        FFMA_ACC_F0      R1, R12, R0   # 0x6648
        ST_LOCAL         R1, 24   # 0x664a
        MOVI             R6, 0   # 0x664e
L6652:  MOVI48           R14, 2147483647   # 0x6652
        LD_LOCAL         R3, 124   # 0x6658
        LD_LOCAL         R4, 128   # 0x665c
        LD_LOCAL         R5, 132   # 0x6660
        MOVI48           R11, 8388607   # 0x6664
        LD_LOCAL         R1, 68   # 0x666a
        BRA              L707a   # 0x666e
L6672:  SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6672
        MOVI48           R1, 1055100474   # 0x6676
        MOVI48           R2, 1074790400   # 0x667c
        SEL              R1, 0, R1, R2, R0   # 0x6682
        ST_LOCAL         R1, 32   # 0x6686
        LD_LOCAL         R14, 24   # 0x668a
        FMUL             R2, R14, R4, R0   # 0x668e
        LD_LOCAL         R1, 60   # 0x6692
        C_MOV            R6, R0   # 0x6696
        LD_LOCAL         R0, 16   # 0x6698
        FFMA_ACC_F0      R2, R0, R1   # 0x669c
        LD_LOCAL         R5, 64   # 0x669e
        FFMA_F0          R8, R3, R5, R2   # 0x66a2
        C_MOV            R1, R3   # 0x66a6
        MOVI48           R3, 3221225472   # 0x66a8
        ST_LOCAL         R6, 36   # 0x66ae
        FMUL             R3, R6, R3, R0   # 0x66b2
        LD_LOCAL         R2, 92   # 0x66b6
        FFMA_F0          R2, R2, R3, R1   # 0x66ba
        ST_LOCAL         R2, 96   # 0x66be
        LD_LOCAL         R2, 88   # 0x66c2
        FFMA_F0          R2, R2, R3, R0   # 0x66c6
        FFMA_F0          R3, R12, R3, R14   # 0x66ca
        ST_LOCAL         R3, 40   # 0x66ce
        ST_LOCAL         R8, 28   # 0x66d2
        FMUL             R3, R8, R8, R0   # 0x66d6
        FSUB             R3, R10, R3, R0   # 0x66da
        LD_LOCAL         R0, 32   # 0x66de
        C_FMUL           R3, R0   # 0x66e2
        FSUB             R3, R10, R3, R0   # 0x66e4
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x66e8
        ST_LOCAL         R3, 80   # 0x66ec
        BRA_PRED         0, L6d42   # 0x66f0
        ST_LOCAL         R2, 100   # 0x66f4
        ST_LOCAL         R4, 72   # 0x66f8
        ST_LOCAL         R13, 76   # 0x66fc
        ST_LOCAL         R9, 112   # 0x6700
        ST_LOCAL         R7, 108   # 0x6704
        MOVI48           R1, 1266679808   # 0x6708
        FMUL             R1, R3, R1, R0   # 0x670e
        C_MOV            R9, R3   # 0x6712
        MOVI48           R3, 8388608   # 0x6714
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x671a
        SEL              R1, 0, R1, R9, R0   # 0x671e
        MOVI             R8, 0   # 0x6722
        MOVI             R2, 24   # 0x6726
        SEL              R3, 0, R2, R8, R0   # 0x672a
        SHRI             R4, R1, 23   # 0x672e
        SUB              R3, R4, R3, R0   # 0x6732
        MOVI48           R2, 8388607   # 0x6736
        C_AND            R1, R2   # 0x673c
        ADDI             R3, R3, -127   # 0x673e
        ANDI             R4, R3, 1   # 0x6742
        SHLI             R4, R4, 23   # 0x6746
        C_OR             R1, R4   # 0x674a
        C_ADD            R1, R10   # 0x674c
        RSQRT_F32        R4, R1, R0, R0   # 0x674e
        MOVI             R13, 24   # 0x6752
        FMUL             R5, R1, R4, R0   # 0x6756
        MOVI48           R2, 1056964608   # 0x675a
        C_FMUL           R4, R2   # 0x6760
        FNEG_F0          R6, R5, R0, R0   # 0x6762
        FFMA_F0          R6, R6, R4, R2   # 0x6766
        FFMA_ACC_F0      R5, R5, R6   # 0x676a
        FNEG_F0          R7, R5, R0, R0   # 0x676c
        FFMA_ACC_F0      R1, R7, R5   # 0x6770
        FFMA_ACC_F0      R4, R4, R6   # 0x6772
        FFMA_F0          R1, R1, R4, R5   # 0x6774
        ANDI             R3, R3, 1022   # 0x6778
        SHLI             R3, R3, 22   # 0x677c
        C_ADD            R1, R3   # 0x6780
        SETP_EQ_NP       P0, R0, R9, R11   # 0x6782
        MOV_P            R1, 0, R9, R0, R0   # 0x6786
        MOVI48           R2, 2147483647   # 0x678a
        AND              R3, R9, R2, R0   # 0x6790
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6794
        MOV_P            R1, 0, R9, R0, R0   # 0x6798
        SETP_LT_NPI      P0, R0, R9, 0   # 0x679c
        SEL              R4, 0, R2, R1, R0   # 0x67a0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x67a4
        MOV_P            R1, 0, R4, R0, R0   # 0x67a8
        LD_LOCAL         R0, 36   # 0x67ac
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x67b0
        MOVI48           R0, 1059760811   # 0x67b4
        MOVI48           R4, 1069547520   # 0x67ba
        SEL              R0, 0, R0, R4, R0   # 0x67c0
        POR              P1, 0, 0   # 0x67c4
        ST_PRED_LOCAL    2, 224   # 0x67c6
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x67ca
        MOV_P            R1, 0, R2, R0, R0   # 0x67ce
        LD_LOCAL         R3, 24   # 0x67d2
        C_FMUL           R3, R0   # 0x67d6
        LD_LOCAL         R5, 16   # 0x67d8
        C_FMUL           R5, R0   # 0x67dc
        LD_LOCAL         R4, 20   # 0x67de
        C_FMUL           R4, R0   # 0x67e2
        LD_LOCAL         R2, 28   # 0x67e4
        C_FMUL           R0, R2   # 0x67e8
        C_FADD           R0, R1   # 0x67ea
        FNEG_F0          R1, R0, R0, R0   # 0x67ec
        MOV_P            R1, 1, R0, R0, R0   # 0x67f0
        LD_LOCAL         R0, 92   # 0x67f4
        FMUL             R0, R0, R1, R0   # 0x67f8
        FSUB             R4, R4, R0, R0   # 0x67fc
        ST_LOCAL         R4, 16   # 0x6800
        LD_LOCAL         R0, 88   # 0x6804
        FMUL             R0, R0, R1, R0   # 0x6808
        FSUB             R2, R5, R0, R0   # 0x680c
        C_FMUL           R1, R12   # 0x6810
        FSUB             R0, R3, R1, R0   # 0x6812
        MOVI48           R1, 8388608   # 0x6816
        FMUL             R3, R0, R0, R0   # 0x681c
        FFMA_ACC_F0      R3, R2, R2   # 0x6820
        FFMA_F0          R5, R4, R4, R3   # 0x6822
        MOVI48           R14, 1266679808   # 0x6826
        FMUL             R3, R5, R14, R0   # 0x682c
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x6830
        SEL              R3, 0, R3, R5, R0   # 0x6834
        SEL              R6, 0, R13, R8, R0   # 0x6838
        SHRI             R7, R3, 23   # 0x683c
        SUB              R6, R7, R6, R0   # 0x6840
        MOVI48           R13, 8388607   # 0x6844
        C_AND            R3, R13   # 0x684a
        ADDI             R6, R6, -127   # 0x684c
        ANDI             R7, R6, 1   # 0x6850
        SHLI             R7, R7, 23   # 0x6854
        C_OR             R3, R7   # 0x6858
        C_ADD            R3, R10   # 0x685a
        RSQRT_F32        R7, R3, R0, R0   # 0x685c
        FMUL             R8, R3, R7, R0   # 0x6860
        MOVI48           R1, 1056964608   # 0x6864
        C_FMUL           R7, R1   # 0x686a
        FNEG_F0          R9, R8, R0, R0   # 0x686c
        FFMA_F0          R9, R9, R7, R1   # 0x6870
        FFMA_ACC_F0      R8, R8, R9   # 0x6874
        MOVI48           R4, 1065353216   # 0x6876
        FNEG_F0          R10, R8, R0, R0   # 0x687c
        FFMA_ACC_F0      R3, R10, R8   # 0x6880
        FFMA_ACC_F0      R7, R7, R9   # 0x6882
        FFMA_F0          R3, R3, R7, R8   # 0x6884
        ANDI             R6, R6, 1022   # 0x6888
        SHLI             R6, R6, 22   # 0x688c
        C_ADD            R3, R6   # 0x6890
        SETP_EQ_NP       P0, R0, R5, R11   # 0x6892
        MOV_P            R3, 0, R5, R0, R0   # 0x6896
        MOVI48           R8, 2147483647   # 0x689a
        AND              R6, R5, R8, R0   # 0x68a0
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x68a4
        MOV_P            R3, 0, R5, R0, R0   # 0x68a8
        SETP_LT_NPI      P0, R0, R5, 0   # 0x68ac
        SEL              R5, 0, R8, R3, R0   # 0x68b0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x68b4
        MOV_P            R3, 0, R5, R0, R0   # 0x68b8
        SETP_LT_U_NP     P0, R0, R11, R6   # 0x68bc
        MOV_P            R3, 0, R8, R0, R0   # 0x68c0
        AND              R5, R3, R8, R0   # 0x68c4
        FMUL             R6, R5, R14, R0   # 0x68c8
        MOVI48           R7, 8388608   # 0x68cc
        SETP_LT_U_NP     P1, R0, R5, R7   # 0x68d2
        SEL              R7, 1, R6, R5, R0   # 0x68d6
        AND              R6, R7, R13, R0   # 0x68da
        OR               R8, R6, R4, R0   # 0x68de
        RCP_F32          R9, R8, R0, R0   # 0x68e2
        FNEG_F0          R6, R8, R0, R0   # 0x68e6
        FFMA_F0          R10, R6, R9, R4   # 0x68ea
        FFMA_ACC_F0      R9, R9, R10   # 0x68ee
        FFMA_F0          R10, R6, R9, R4   # 0x68f0
        FFMA_ACC_F0      R9, R9, R10   # 0x68f4
        FFMA_F0          R10, R6, R9, R4   # 0x68f6
        FFMA_ACC_F0      R9, R10, R9   # 0x68fa
        ADDI             R10, R9, -1   # 0x68fc
        FSUB             R11, R9, R10, R0   # 0x6900
        C_FMUL           R11, R1   # 0x6904
        FFMA_F0          R12, R6, R9, R4   # 0x6906
        FFMA_F0          R8, R8, R11, R12   # 0x690a
        ANDI             R11, R9, 1   # 0x690e
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6912
        SEL              R11, 2, R10, R9, R0   # 0x6916
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x691a
        SEL              R11, 0, R11, R9, R0   # 0x691e
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6922
        MOV_P            R11, 0, R10, R0, R0   # 0x6926
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x692a
        SEL              R8, 0, R11, R9, R0   # 0x692e
        ADDI             R10, R9, 1   # 0x6932
        FSUB             R9, R10, R9, R0   # 0x6936
        SEL              R11, 2, R10, R8, R0   # 0x693a
        C_FMUL           R9, R1   # 0x693e
        FFMA_F0          R9, R6, R9, R12   # 0x6940
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6944
        SEL              R11, 0, R11, R8, R0   # 0x6948
        MOVI             R1, 0   # 0x694c
        SETP_LT_F_NP     P0, R0, R1, R9   # 0x6950
        MOV_P            R11, 0, R10, R0, R0   # 0x6954
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x6958
        MOV_P            R8, 0, R11, R0, R0   # 0x695c
        SHRI             R7, R7, 23   # 0x6960
        MOVI             R10, 24   # 0x6964
        SEL              R9, 1, R10, R1, R0   # 0x6968
        MOVI             R14, 0   # 0x696c
        SUB              R7, R9, R7, R0   # 0x6970
        SHRI             R9, R8, 23   # 0x6974
        C_ADD            R9, R7   # 0x6978
        MOVI48           R7, 4294967170   # 0x697a
        C_SUB            R7, R9   # 0x6980
        SETP_LT_NP       P0, R0, R10, R7   # 0x6982
        ST_PRED_LOCAL    1, 232   # 0x6986
        MOVI             R10, 24   # 0x698a
        MOV_P            R7, 0, R10, R0, R0   # 0x698e
        ADDI             R10, R7, -1   # 0x6992
        MOVI             R11, 1   # 0x6996
        SHL              R10, R11, R10, R0   # 0x699a
        C_SHL            R11, R7   # 0x699e
        MOVI48           R1, 8388607   # 0x69a0
        AND              R12, R8, R1, R0   # 0x69a6
        MOVI48           R1, 8388608   # 0x69aa
        OR               R13, R12, R1, R0   # 0x69b0
        SHR              R7, R13, R7, R0   # 0x69b4
        ADDI             R11, R11, -1   # 0x69b8
        C_AND            R11, R13   # 0x69bc
        SETP_LT_U_NP     P0, R0, R10, R11   # 0x69be
        ST_PRED_LOCAL    1, 236   # 0x69c2
        MOVI48           R13, 1056964608   # 0x69c6
        SETP_EQ_NP       P0, R0, R11, R10   # 0x69cc
        ST_PRED_LOCAL    1, 240   # 0x69d0
        SHLI             R10, R9, 23   # 0x69d4
        C_OR             R10, R12   # 0x69d8
        FFMA_F0          R6, R6, R8, R4   # 0x69da
        ANDI             R8, R7, 1   # 0x69de
        SETP_NE_NPI      P0, R0, R8, 0   # 0x69e2
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x69e6
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x69ea
        PAND             P0, 2, 0   # 0x69ee
        POR              P0, 1, 0   # 0x69f0
        LD_PRED_LOCAL    2, 236   # 0x69f2
        PAND             P0, 1, 0   # 0x69f6
        ADD              R6, R10, R4, R0   # 0x69f8
        MOVI48           R10, 1065353216   # 0x69fc
        LD_PRED_LOCAL    2, 232   # 0x6a02
        POR              P0, 1, 0   # 0x6a06
        ADDI_P           R7, 0, R7, 1   # 0x6a08
        LD_PRED_LOCAL    1, 232   # 0x6a0c
        MOV_P            R7, 0, R14, R0, R0   # 0x6a10
        MOVI48           R1, 4294967169   # 0x6a14
        SETP_LT_NP       P0, R0, R1, R9   # 0x6a1a
        MOV_P            R7, 0, R6, R0, R0   # 0x6a1e
        MOVI             R1, 127   # 0x6a22
        SETP_LT_NP       P0, R0, R1, R9   # 0x6a26
        MOVI48           R1, 2139095040   # 0x6a2a
        MOV_P            R7, 0, R1, R0, R0   # 0x6a30
        SETP_EQ_NP       P0, R0, R5, R1   # 0x6a34
        MOV_P            R7, 0, R14, R0, R0   # 0x6a38
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x6a3c
        MOV_P            R7, 0, R1, R0, R0   # 0x6a40
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x6a44
        MOVI48           R1, 2147483648   # 0x6a48
        C_AND            R3, R1   # 0x6a4e
        C_OR             R3, R7   # 0x6a50
        MOVI48           R1, 2147483647   # 0x6a52
        MOV_P            R3, 0, R1, R0, R0   # 0x6a58
        C_FMUL           R2, R3   # 0x6a5c
        C_FMUL           R0, R3   # 0x6a5e
        ST_LOCAL         R0, 24   # 0x6a60
        LD_LOCAL         R1, 120   # 0x6a64
        FMUL             R5, R1, R0, R0   # 0x6a68
        ST_LOCAL         R2, 20   # 0x6a6c
        LD_LOCAL         R0, 88   # 0x6a70
        FFMA_ACC_F0      R5, R2, R0   # 0x6a74
        LD_LOCAL         R0, 16   # 0x6a76
        C_FMUL           R3, R0   # 0x6a7a
        LD_LOCAL         R0, 92   # 0x6a7c
        FFMA_F0          R4, R3, R0, R5   # 0x6a80
        LD_LOCAL         R0, 28   # 0x6a84
        FNEG_F0          R2, R0, R0, R0   # 0x6a88
        LD_PRED_LOCAL    1, 228   # 0x6a8c
        MOV_P            R4, 0, R2, R0, R0   # 0x6a90
        LD_LOCAL         R0, 164   # 0x6a94
        SHLI             R2, R0, 13   # 0x6a98
        C_XOR            R2, R0   # 0x6a9c
        SHRI             R5, R2, 17   # 0x6a9e
        C_XOR            R2, R5   # 0x6aa2
        SHLI             R5, R2, 5   # 0x6aa4
        XOR              R0, R5, R2, R0   # 0x6aa8
        ST_LOCAL         R0, 164   # 0x6aac
        SHRI             R2, R0, 8   # 0x6ab0
        CVT_F32_U32      R2, R2, R0, R0   # 0x6ab4
        MOVI48           R0, 864026624   # 0x6ab8
        C_FMUL           R2, R0   # 0x6abe
        FSUB             R5, R10, R4, R0   # 0x6ac0
        FMUL             R4, R5, R5, R0   # 0x6ac4
        MOVI48           R0, 1064682127   # 0x6ac8
        FMUL             R6, R4, R0, R0   # 0x6ace
        C_FMUL           R4, R6   # 0x6ad2
        C_FMUL           R4, R5   # 0x6ad4
        MOVI48           R0, 1025758986   # 0x6ad6
        C_FADD           R4, R0   # 0x6adc
        FMUL             R5, R4, R13, R0   # 0x6ade
        MOVI48           R0, 1048576000   # 0x6ae2
        C_FADD           R5, R0   # 0x6ae8
        SETP_LT_F_NP     P0, R0, R2, R5   # 0x6aea
        BRA_PRED         4, L6d98   # 0x6aee
        MOVI48           R0, 953267991   # 0x6af2
        LD_LOCAL         R1, 56   # 0x6af8
        LD_LOCAL         R2, 64   # 0x6afc
        FFMA_ACC_F0      R1, R2, R0   # 0x6b00
        ST_LOCAL         R1, 28   # 0x6b02
        LD_LOCAL         R1, 52   # 0x6b06
        LD_LOCAL         R2, 60   # 0x6b0a
        FFMA_ACC_F0      R1, R2, R0   # 0x6b0e
        ST_LOCAL         R1, 32   # 0x6b10
        LD_LOCAL         R1, 48   # 0x6b14
        LD_LOCAL         R2, 72   # 0x6b18
        FFMA_F0          R0, R2, R0, R1   # 0x6b1c
        ST_LOCAL         R0, 36   # 0x6b20
        FABS_F0          R1, R5, R0, R0   # 0x6b24
        MOVI48           R7, 1266679808   # 0x6b28
        C_FMUL           R1, R7   # 0x6b2e
        MOVI48           R0, 2147483647   # 0x6b30
        C_AND            R0, R5   # 0x6b36
        MOVI48           R11, 2147483647   # 0x6b38
        MOVI48           R2, 8388608   # 0x6b3e
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x6b44
        ST_PRED_LOCAL    1, 228   # 0x6b48
        MOVI48           R12, 8388608   # 0x6b4c
        SEL              R3, 0, R1, R0, R0   # 0x6b52
        MOVI48           R14, 8388607   # 0x6b56
        AND              R1, R3, R14, R0   # 0x6b5c
        OR               R8, R1, R10, R0   # 0x6b60
        RCP_F32          R1, R8, R0, R0   # 0x6b64
        FNEG_F0          R2, R8, R0, R0   # 0x6b68
        FFMA_F0          R6, R2, R1, R10   # 0x6b6c
        FFMA_ACC_F0      R1, R1, R6   # 0x6b70
        FABS_F0          R6, R4, R0, R0   # 0x6b72
        C_FMUL           R6, R7   # 0x6b76
        FFMA_F0          R7, R2, R1, R10   # 0x6b78
        FFMA_F0          R9, R1, R7, R1   # 0x6b7c
        AND              R1, R4, R11, R0   # 0x6b80
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x6b84
        SEL              R7, 1, R6, R1, R0   # 0x6b88
        AND              R6, R7, R14, R0   # 0x6b8c
        C_OR             R6, R10   # 0x6b90
        FMUL             R10, R6, R9, R0   # 0x6b92
        FFMA_F0          R11, R2, R10, R6   # 0x6b96
        FFMA_F0          R9, R11, R9, R10   # 0x6b9a
        ADDI             R10, R9, -1   # 0x6b9e
        FSUB             R11, R9, R10, R0   # 0x6ba2
        C_FMUL           R11, R13   # 0x6ba6
        FFMA_F0          R12, R2, R9, R6   # 0x6ba8
        FFMA_F0          R8, R8, R11, R12   # 0x6bac
        ANDI             R11, R9, 1   # 0x6bb0
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6bb4
        SEL              R11, 2, R10, R9, R0   # 0x6bb8
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x6bbc
        SEL              R11, 0, R11, R9, R0   # 0x6bc0
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6bc4
        MOV_P            R11, 0, R10, R0, R0   # 0x6bc8
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6bcc
        SEL              R8, 0, R11, R9, R0   # 0x6bd0
        ADDI             R10, R9, 1   # 0x6bd4
        FSUB             R9, R10, R9, R0   # 0x6bd8
        MOVI48           R11, 1056964608   # 0x6bdc
        C_FMUL           R9, R11   # 0x6be2
        SEL              R11, 2, R10, R8, R0   # 0x6be4
        FFMA_F0          R9, R2, R9, R12   # 0x6be8
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6bec
        SEL              R11, 0, R11, R8, R0   # 0x6bf0
        MOVI             R13, 0   # 0x6bf4
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x6bf8
        MOV_P            R11, 0, R10, R0, R0   # 0x6bfc
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6c00
        MOV_P            R8, 0, R11, R0, R0   # 0x6c04
        SHRI             R3, R3, 23   # 0x6c08
        MOVI             R10, 24   # 0x6c0c
        LD_PRED_LOCAL    1, 228   # 0x6c10
        SEL              R9, 0, R10, R13, R0   # 0x6c14
        SUB              R3, R9, R3, R0   # 0x6c18
        SHRI             R7, R7, 23   # 0x6c1c
        SEL              R9, 1, R10, R13, R0   # 0x6c20
        C_SUB            R7, R9   # 0x6c24
        C_ADD            R3, R7   # 0x6c26
        SHRI             R7, R8, 23   # 0x6c28
        C_ADD            R3, R7   # 0x6c2c
        MOVI             R11, 1   # 0x6c2e
        SUB              R7, R11, R3, R0   # 0x6c32
        SETP_LT_NP       P0, R0, R10, R7   # 0x6c36
        ST_PRED_LOCAL    1, 228   # 0x6c3a
        MOV_P            R7, 0, R10, R0, R0   # 0x6c3e
        FFMA_ACC_F0      R6, R2, R8   # 0x6c42
        C_AND            R8, R14   # 0x6c44
        ADDI             R2, R7, -1   # 0x6c46
        SHL              R2, R11, R2, R0   # 0x6c4a
        SHL              R9, R11, R7, R0   # 0x6c4e
        ADDI             R9, R9, -1   # 0x6c52
        MOVI48           R10, 8388608   # 0x6c56
        C_OR             R10, R8   # 0x6c5c
        C_AND            R9, R10   # 0x6c5e
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x6c60
        ST_PRED_LOCAL    1, 232   # 0x6c64
        SETP_EQ_NP       P0, R0, R9, R2   # 0x6c68
        ST_PRED_LOCAL    1, 236   # 0x6c6c
        SHR              R2, R10, R7, R0   # 0x6c70
        MOVI48           R10, 1065353216   # 0x6c74
        ANDI             R7, R2, 1   # 0x6c7a
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6c7e
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x6c82
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6c86
        PAND             P0, 2, 0   # 0x6c8a
        POR              P0, 1, 0   # 0x6c8c
        LD_PRED_LOCAL    2, 232   # 0x6c8e
        PAND             P0, 1, 0   # 0x6c92
        ADDI             R3, R3, -127   # 0x6c94
        SHLI             R6, R3, 23   # 0x6c98
        C_OR             R6, R8   # 0x6c9c
        LD_PRED_LOCAL    2, 228   # 0x6c9e
        POR              P0, 1, 0   # 0x6ca2
        C_ADD            R6, R10   # 0x6ca4
        ADDI_P           R2, 0, R2, 1   # 0x6ca6
        LD_PRED_LOCAL    1, 228   # 0x6caa
        MOV_P            R2, 0, R13, R0, R0   # 0x6cae
        MOVI48           R7, 4294967169   # 0x6cb2
        SETP_LT_NP       P0, R0, R7, R3   # 0x6cb8
        MOV_P            R2, 0, R6, R0, R0   # 0x6cbc
        MOVI             R6, 127   # 0x6cc0
        SETP_LT_NP       P0, R0, R6, R3   # 0x6cc4
        MOVI48           R6, 2139095040   # 0x6cc8
        MOV_P            R2, 0, R6, R0, R0   # 0x6cce
        SETP_EQ_NP       P0, R0, R0, R6   # 0x6cd2
        MOV_P            R2, 0, R13, R0, R0   # 0x6cd6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x6cda
        MOV_P            R2, 1, R13, R0, R0   # 0x6cde
        XOR              R3, R4, R5, R0   # 0x6ce2
        MOVI48           R4, 2147483648   # 0x6ce6
        C_AND            R3, R4   # 0x6cec
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x6cee
        MOV_P            R2, 1, R6, R0, R0   # 0x6cf2
        SETP_EQ_NP       P1, R0, R1, R6   # 0x6cf6
        MOV_P            R2, 1, R6, R0, R0   # 0x6cfa
        C_OR             R2, R3   # 0x6cfe
        MOVI48           R3, 2147483647   # 0x6d00
        SEL              R3, 0, R3, R2, R0   # 0x6d06
        MOV_P            R2, 1, R3, R0, R0   # 0x6d0a
        OR               R3, R1, R0, R0   # 0x6d0e
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x6d12
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x6d16
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x6d1a
        MOVI48           R0, 2147483647   # 0x6d1e
        MOV_P            R2, 2, R0, R0, R0   # 0x6d24
        MOV_P            R2, 1, R0, R0, R0   # 0x6d28
        MOV_P            R2, 0, R0, R0, R0   # 0x6d2c
        MOVI48           R14, 2147483647   # 0x6d30
        MOVI             R8, 0   # 0x6d36
        LD_LOCAL         R12, 96   # 0x6d3a
        BRA              L7012   # 0x6d3e
L6d42:  MOVI48           R0, 953267991   # 0x6d42
        LD_LOCAL         R1, 56   # 0x6d48
        FFMA_ACC_F0      R1, R5, R0   # 0x6d4c
        ST_LOCAL         R1, 28   # 0x6d4e
        LD_LOCAL         R1, 52   # 0x6d52
        LD_LOCAL         R3, 60   # 0x6d56
        FFMA_ACC_F0      R1, R3, R0   # 0x6d5a
        ST_LOCAL         R1, 32   # 0x6d5c
        LD_LOCAL         R1, 48   # 0x6d60
        FFMA_F0          R0, R4, R0, R1   # 0x6d64
        ST_LOCAL         R0, 36   # 0x6d68
        MOVI             R6, 4   # 0x6d6c
        MOVI48           R14, 2147483647   # 0x6d70
        LD_LOCAL         R3, 124   # 0x6d76
        LD_LOCAL         R4, 128   # 0x6d7a
        LD_LOCAL         R5, 132   # 0x6d7e
        MOVI48           R11, 8388607   # 0x6d82
        LD_LOCAL         R1, 68   # 0x6d88
        LD_LOCAL         R12, 96   # 0x6d8c
        MOVI             R8, 0   # 0x6d90
        BRA              L705a   # 0x6d94
L6d98:  MOVI48           R0, 3100751639   # 0x6d98
        LD_LOCAL         R1, 56   # 0x6d9e
        LD_LOCAL         R2, 64   # 0x6da2
        FFMA_ACC_F0      R1, R2, R0   # 0x6da6
        ST_LOCAL         R1, 28   # 0x6da8
        LD_LOCAL         R1, 52   # 0x6dac
        LD_LOCAL         R2, 60   # 0x6db0
        FFMA_ACC_F0      R1, R2, R0   # 0x6db4
        ST_LOCAL         R1, 32   # 0x6db6
        LD_LOCAL         R1, 48   # 0x6dba
        LD_LOCAL         R2, 72   # 0x6dbe
        FFMA_F0          R0, R2, R0, R1   # 0x6dc2
        ST_LOCAL         R0, 36   # 0x6dc6
        FSUB             R1, R10, R5, R0   # 0x6dca
        ST_LOCAL         R1, 16   # 0x6dce
        FABS_F0          R2, R1, R0, R0   # 0x6dd2
        MOVI48           R6, 1266679808   # 0x6dd6
        C_FMUL           R2, R6   # 0x6ddc
        MOVI48           R0, 2147483647   # 0x6dde
        AND              R5, R1, R0, R0   # 0x6de4
        MOVI48           R13, 2147483647   # 0x6de8
        MOVI48           R1, 8388608   # 0x6dee
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x6df4
        ST_PRED_LOCAL    1, 228   # 0x6df8
        SEL              R8, 0, R2, R5, R0   # 0x6dfc
        MOVI48           R0, 8388607   # 0x6e00
        AND              R2, R8, R0, R0   # 0x6e06
        MOVI48           R14, 8388607   # 0x6e0a
        OR               R11, R2, R10, R0   # 0x6e10
        RCP_F32          R2, R11, R0, R0   # 0x6e14
        FNEG_F0          R7, R11, R0, R0   # 0x6e18
        FFMA_F0          R9, R7, R2, R10   # 0x6e1c
        FFMA_F0          R9, R2, R9, R2   # 0x6e20
        FSUB             R2, R10, R4, R0   # 0x6e24
        MOVI48           R0, 1065353216   # 0x6e28
        FABS_F0          R10, R2, R0, R0   # 0x6e2e
        C_FMUL           R10, R6   # 0x6e32
        FFMA_F0          R4, R7, R9, R0   # 0x6e34
        FFMA_F0          R12, R9, R4, R9   # 0x6e38
        AND              R4, R2, R13, R0   # 0x6e3c
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x6e40
        SEL              R10, 1, R10, R4, R0   # 0x6e44
        AND              R9, R10, R14, R0   # 0x6e48
        C_OR             R9, R0   # 0x6e4c
        MOVI48           R1, 1056964608   # 0x6e4e
        FMUL             R13, R9, R12, R0   # 0x6e54
        FFMA_F0          R14, R7, R13, R9   # 0x6e58
        FFMA_F0          R12, R14, R12, R13   # 0x6e5c
        ADDI             R13, R12, -1   # 0x6e60
        FSUB             R14, R12, R13, R0   # 0x6e64
        C_FMUL           R14, R1   # 0x6e68
        FFMA_F0          R0, R7, R12, R9   # 0x6e6a
        FFMA_F0          R11, R11, R14, R0   # 0x6e6e
        ANDI             R14, R12, 1   # 0x6e72
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6e76
        SEL              R14, 2, R13, R12, R0   # 0x6e7a
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6e7e
        SEL              R6, 0, R14, R12, R0   # 0x6e82
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x6e86
        MOV_P            R6, 0, R13, R0, R0   # 0x6e8a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6e8e
        SEL              R6, 0, R6, R12, R0   # 0x6e92
        ADDI             R11, R12, 1   # 0x6e96
        FSUB             R12, R11, R12, R0   # 0x6e9a
        C_FMUL           R12, R1   # 0x6e9e
        SEL              R13, 2, R11, R6, R0   # 0x6ea0
        FFMA_F0          R12, R7, R12, R0   # 0x6ea4
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x6ea8
        MOVI             R14, 1   # 0x6eac
        SEL              R13, 0, R13, R6, R0   # 0x6eb0
        MOVI             R1, 0   # 0x6eb4
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x6eb8
        MOV_P            R13, 0, R11, R0, R0   # 0x6ebc
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x6ec0
        MOV_P            R6, 0, R13, R0, R0   # 0x6ec4
        SHRI             R0, R8, 23   # 0x6ec8
        MOVI             R11, 24   # 0x6ecc
        LD_PRED_LOCAL    1, 228   # 0x6ed0
        SEL              R8, 0, R11, R1, R0   # 0x6ed4
        SUB              R0, R8, R0, R0   # 0x6ed8
        SHRI             R8, R10, 23   # 0x6edc
        SEL              R10, 1, R11, R1, R0   # 0x6ee0
        C_SUB            R8, R10   # 0x6ee4
        C_ADD            R0, R8   # 0x6ee6
        SHRI             R8, R6, 23   # 0x6ee8
        C_ADD            R0, R8   # 0x6eec
        SUB              R8, R14, R0, R0   # 0x6eee
        SETP_LT_NP       P0, R0, R11, R8   # 0x6ef2
        ST_PRED_LOCAL    1, 228   # 0x6ef6
        MOV_P            R8, 0, R11, R0, R0   # 0x6efa
        FFMA_ACC_F0      R9, R7, R6   # 0x6efe
        MOVI48           R7, 8388607   # 0x6f00
        C_AND            R6, R7   # 0x6f06
        ADDI             R7, R8, -1   # 0x6f08
        SHL              R7, R14, R7, R0   # 0x6f0c
        SHL              R10, R14, R8, R0   # 0x6f10
        ADDI             R10, R10, -1   # 0x6f14
        MOVI48           R11, 8388608   # 0x6f18
        C_OR             R11, R6   # 0x6f1e
        C_AND            R10, R11   # 0x6f20
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x6f22
        ST_PRED_LOCAL    1, 232   # 0x6f26
        SETP_EQ_NP       P0, R0, R10, R7   # 0x6f2a
        ST_PRED_LOCAL    1, 236   # 0x6f2e
        MOVI48           R10, 1065353216   # 0x6f32
        SHR              R7, R11, R8, R0   # 0x6f38
        ANDI             R8, R7, 1   # 0x6f3c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6f40
        SETP_LT_F_NP     P1, R0, R1, R9   # 0x6f44
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x6f48
        PAND             P0, 2, 0   # 0x6f4c
        POR              P0, 1, 0   # 0x6f4e
        LD_PRED_LOCAL    2, 232   # 0x6f50
        PAND             P0, 1, 0   # 0x6f54
        ADDI             R0, R0, -127   # 0x6f56
        SHLI             R8, R0, 23   # 0x6f5a
        C_OR             R6, R8   # 0x6f5e
        LD_PRED_LOCAL    2, 228   # 0x6f60
        POR              P0, 1, 0   # 0x6f64
        C_ADD            R6, R10   # 0x6f66
        ADDI_P           R7, 0, R7, 1   # 0x6f68
        LD_PRED_LOCAL    1, 228   # 0x6f6c
        MOV_P            R7, 0, R1, R0, R0   # 0x6f70
        MOVI48           R8, 4294967169   # 0x6f74
        SETP_LT_NP       P0, R0, R8, R0   # 0x6f7a
        MOV_P            R7, 0, R6, R0, R0   # 0x6f7e
        MOVI             R6, 127   # 0x6f82
        SETP_LT_NP       P0, R0, R6, R0   # 0x6f86
        MOVI48           R6, 2139095040   # 0x6f8a
        MOV_P            R7, 0, R6, R0, R0   # 0x6f90
        SETP_EQ_NP       P0, R0, R5, R6   # 0x6f94
        MOV_P            R7, 0, R1, R0, R0   # 0x6f98
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6f9c
        MOV_P            R7, 1, R1, R0, R0   # 0x6fa0
        LD_LOCAL         R0, 16   # 0x6fa4
        C_XOR            R0, R2   # 0x6fa8
        MOVI48           R1, 2147483648   # 0x6faa
        C_AND            R0, R1   # 0x6fb0
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x6fb2
        MOV_P            R7, 1, R6, R0, R0   # 0x6fb6
        SETP_EQ_NP       P1, R0, R4, R6   # 0x6fba
        MOV_P            R7, 1, R6, R0, R0   # 0x6fbe
        OR               R2, R7, R0, R0   # 0x6fc2
        MOVI48           R0, 2147483647   # 0x6fc6
        SEL              R0, 0, R0, R2, R0   # 0x6fcc
        MOV_P            R2, 1, R0, R0, R0   # 0x6fd0
        OR               R0, R4, R5, R0   # 0x6fd4
        SETP_LT_U_NP     P0, R0, R6, R4   # 0x6fd8
        SETP_LT_U_NP     P1, R0, R6, R5   # 0x6fdc
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6fe0
        MOVI48           R0, 2147483647   # 0x6fe4
        MOV_P            R2, 2, R0, R0, R0   # 0x6fea
        MOV_P            R2, 1, R0, R0, R0   # 0x6fee
        MOV_P            R2, 0, R0, R0, R0   # 0x6ff2
        LD_LOCAL         R0, 24   # 0x6ff6
        ST_LOCAL         R0, 40   # 0x6ffa
        LD_LOCAL         R0, 20   # 0x6ffe
        ST_LOCAL         R0, 100   # 0x7002
        C_MOV            R12, R3   # 0x7006
        MOVI48           R14, 2147483647   # 0x7008
        MOVI             R8, 0   # 0x700e
L7012:  LD_LOCAL         R0, 160   # 0x7012
        C_FMUL           R0, R2   # 0x7016
        ST_LOCAL         R0, 160   # 0x7018
        LD_LOCAL         R0, 156   # 0x701c
        C_FMUL           R0, R2   # 0x7020
        ST_LOCAL         R0, 156   # 0x7022
        LD_LOCAL         R0, 152   # 0x7026
        C_FMUL           R0, R2   # 0x702a
        ST_LOCAL         R0, 152   # 0x702c
        MOVI             R6, 0   # 0x7030
        MOVI48           R11, 8388607   # 0x7034
        LD_LOCAL         R3, 124   # 0x703a
        LD_LOCAL         R4, 128   # 0x703e
        LD_LOCAL         R5, 132   # 0x7042
        LD_LOCAL         R7, 108   # 0x7046
        LD_LOCAL         R9, 112   # 0x704a
        LD_LOCAL         R1, 68   # 0x704e
        LD_LOCAL         R13, 76   # 0x7052
        LD_LOCAL         R2, 100   # 0x7056
L705a:  LD_LOCAL         R0, 80   # 0x705a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x705e
        BRA_PRED         0, L706a   # 0x7062
        MOVI             R6, 0   # 0x7066
L706a:  LD_LOCAL         R0, 40   # 0x706a
        ST_LOCAL         R0, 24   # 0x706e
        ST_LOCAL         R2, 16   # 0x7072
        ST_LOCAL         R12, 20   # 0x7076
L707a:  ST_LOCAL         R9, 112   # 0x707a
        ST_LOCAL         R7, 108   # 0x707e
        C_FADD           R5, R13   # 0x7082
        LD_LOCAL         R0, 12   # 0x7084
        C_FADD           R4, R0   # 0x7088
        C_FADD           R3, R1   # 0x708a
        ORI              R0, R6, 4   # 0x708c
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x7090
        BRA_PRED         4, L70aa   # 0x7094
        LD_LOCAL         R0, 116   # 0x7098
        C_ADDI           R0, 1   # 0x709c
        ST_LOCAL         R0, 116   # 0x709e
        SETP_NE_NPI      P0, R0, R0, 8   # 0x70a2
        BRA_PRED         0, L4134   # 0x70a6
L70aa:  MOVI             R0, 2   # 0x70aa
        LD_GLOBAL        R0, R0, 36   # 0x70ae
        MOVI             R1, 12   # 0x70b2
        LD_LOCAL         R2, 180   # 0x70b6
        MAD_ACC          R0, R2, R1   # 0x70ba
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x70bc
        C_FADD           R5, R1   # 0x70c0
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x70c2
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x70c6
        C_FADD           R4, R1   # 0x70ca
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x70cc
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x70d0
        C_FADD           R3, R1   # 0x70d4
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x70d6
        LD_LOCAL         R0, 196   # 0x70da
        LD_LOCAL         R7, 176   # 0x70de
        C_ADD            R7, R0   # 0x70e2
        LD_LOCAL         R0, 184   # 0x70e4
        SETP_LT_NP       P0, R0, R7, R0   # 0x70e8
        LD_LOCAL         R4, 188   # 0x70ec
        BRA_PRED         0, L391a   # 0x70f0
L70f4:  LD_LOCAL         R2, 84   # 0x70f4
        LD_LOCAL         R0, 44   # 0x70f8
        C_ADD            R2, R0   # 0x70fc
        LD_LOCAL         R1, 212   # 0x70fe
        C_ADDI           R1, 1   # 0x7102
        LD_LOCAL         R0, 220   # 0x7104
        ST_LOCAL         R1, 212   # 0x7108
        SETP_NE_NP       P0, R0, R1, R0   # 0x710c
        BRA_PRED         4, L711c   # 0x7110
        BRA              L38e2   # 0x7114
L7118:  LD_LOCAL         R2, 84   # 0x7118
L711c:  LD_LOCAL         R1, 224   # 0x711c
        C_SHLI           R1, 2   # 0x7120
        MOVI             R0, 2   # 0x7122
        LD_GLOBAL        R0, R0, 44   # 0x7126
        C_ADD            R0, R1   # 0x712a
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x712c
        C_EXIT           0   # 0x7130

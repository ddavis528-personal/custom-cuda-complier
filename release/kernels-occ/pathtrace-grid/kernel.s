# pathtrace-grid: test/pathtrace/kernel-grid.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x0.
        MOVI             R15, 2   # 0x0000
        LD_GLOBAL        R15, R15, 24   # 0x0004
        SRD              R14, 3   # 0x0008
        C_ADD            R15, R14   # 0x000a
        PMOV_IMM         P3, 1   # 0x000c
        MOVI             R0, 2   # 0x0012
        LD_GLOBAL_P      R1, 3, R0, 0   # 0x0016
        SHFL_IDX         R1, 7, R1, 0   # 0x001a
        SRD              R2, 0   # 0x001e
        SRD              R3, 1   # 0x0020
        MAD_ACC          R2, R3, R1   # 0x0022
        MOVI             R1, 0   # 0x0024
        ST_LOCAL         R1, 88   # 0x0028
        LD_GLOBAL_P      R1, 3, R0, 60   # 0x002c
        SHFL_IDX         R1, 7, R1, 0   # 0x0030
        ST_LOCAL         R1, 200   # 0x0034
        LD_GLOBAL_P      R1, 3, R0, 52   # 0x0038
        SHFL_IDX         R1, 7, R1, 0   # 0x003c
        LD_GLOBAL_P      R4, 3, R0, 48   # 0x0040
        SHFL_IDX         R4, 7, R4, 0   # 0x0044
        LD_GLOBAL_P      R0, 3, R0, 56   # 0x0048
        SHFL_IDX         R0, 7, R0, 0   # 0x004c
        ST_LOCAL         R0, 224   # 0x0050
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0054
        ST_LOCAL         R2, 228   # 0x0058
        ST_LOCAL         R4, 192   # 0x005c
        ST_LOCAL         R1, 208   # 0x0060
        BRA_PRED         0, L386a   # 0x0064
        SRAI_P           R0, 3, R1, 31   # 0x0068
        SHRI_P           R0, 3, R0, 30   # 0x006c
        ADD_P            R0, 3, R1, R0, R0   # 0x0070
        SHFL_IDX         R0, 7, R0, 0   # 0x0074
        SRAI_P           R1, 3, R4, 31   # 0x0078
        SHRI_P           R1, 3, R1, 29   # 0x007c
        ADD_P            R1, 3, R4, R1, R0   # 0x0080
        SHFL_IDX         R1, 7, R1, 0   # 0x0084
        C_SRAI           R1, 3   # 0x0088
        C_SRAI           R0, 2   # 0x008a
        ST_LOCAL         R1, 180   # 0x008c
        C_MUL_LO         R0, R1   # 0x0090
        SRAI             R7, R2, 5   # 0x0092
        ST_LOCAL         R0, 184   # 0x0096
        SETP_LE_NP       P0, R0, R0, R7   # 0x009a
        BRA_PRED         0, L386a   # 0x009e
        LD_LOCAL         R0, 200   # 0x00a2
        SRAI             R0, R0, 5   # 0x00a6
        ST_LOCAL         R0, 188   # 0x00aa
        LD_LOCAL         R0, 208   # 0x00ae
        CVT_F32_S32      R0, R0, R0, R0   # 0x00b2
        ST_LOCAL         R0, 164   # 0x00b6
        CVT_F32_S32      R0, R4, R0, R0   # 0x00ba
        ST_LOCAL         R0, 168   # 0x00be
        LD_LOCAL         R0, 228   # 0x00c2
        ANDI             R1, R0, 7   # 0x00c6
        ST_LOCAL         R1, 196   # 0x00ca
        SHRI             R0, R0, 3   # 0x00ce
        C_ANDI           R0, 3   # 0x00d2
        ST_LOCAL         R0, 204   # 0x00d4
        MOVI48           R14, 1266679808   # 0x00d8
        MOVI48           R11, 2147483647   # 0x00de
        MOVI48           R13, 8388608   # 0x00e4
        MOVI             R8, 1   # 0x00ea
        MOVI             R0, 0   # 0x00ee
        ST_LOCAL         R0, 88   # 0x00f2
L00f6:  LD_LOCAL         R5, 180   # 0x00f6
        SRAI             R0, R5, 31   # 0x00fa
        XOR              R1, R5, R0, R0   # 0x00fe
        SUB              R0, R1, R0, R0   # 0x0102
        SRAI             R1, R7, 31   # 0x0106
        XOR              R2, R7, R1, R0   # 0x010a
        C_SUB            R2, R1   # 0x010e
        RCP_U32          R1, R0, R0, R0   # 0x0110
        MUL_LO           R3, R1, R0, R0   # 0x0114
        C_NEG            R3, R3   # 0x0118
        MUL_HI_U         R3, R1, R3, R0   # 0x011a
        C_ADD            R1, R3   # 0x011e
        MUL_HI_U         R1, R2, R1, R0   # 0x0120
        MUL_LO           R3, R1, R0, R0   # 0x0124
        C_SUB            R2, R3   # 0x0128
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x012a
        ADDI             R3, R1, 1   # 0x012e
        MOV_P            R1, 0, R3, R0, R0   # 0x0132
        SUB              R3, R2, R0, R0   # 0x0136
        MOV_P            R2, 0, R3, R0, R0   # 0x013a
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x013e
        ADDI             R0, R1, 1   # 0x0142
        MOV_P            R1, 0, R0, R0, R0   # 0x0146
        XOR              R0, R7, R5, R0   # 0x014a
        SETP_LT_NPI      P0, R0, R0, 0   # 0x014e
        C_NEG            R0, R1   # 0x0152
        MOV_P            R1, 0, R0, R0, R0   # 0x0154
        LD_LOCAL         R2, 164   # 0x0158
        FABS_F0          R0, R2, R0, R0   # 0x015c
        C_FMUL           R0, R14   # 0x0160
        AND              R3, R2, R11, R0   # 0x0162
        ST_LOCAL         R3, 12   # 0x0166
        SETP_LT_U_NP     P0, R0, R3, R13   # 0x016a
        ST_PRED_LOCAL    1, 232   # 0x016e
        SEL              R2, 0, R0, R3, R0   # 0x0172
        ST_LOCAL         R2, 32   # 0x0176
        MOVI48           R0, 8388607   # 0x017a
        C_AND            R0, R2   # 0x0180
        MOVI48           R3, 1065353216   # 0x0182
        OR               R14, R0, R3, R0   # 0x0188
        RCP_F32          R0, R14, R0, R0   # 0x018c
        FNEG_F0          R6, R14, R0, R0   # 0x0190
        FFMA_F0          R2, R6, R0, R3   # 0x0194
        FFMA_ACC_F0      R0, R0, R2   # 0x0198
        FFMA_F0          R2, R6, R0, R3   # 0x019a
        MOVI48           R12, 1065353216   # 0x019e
        FFMA_ACC_F0      R0, R0, R2   # 0x01a4
        SHLI             R2, R1, 2   # 0x01a6
        LD_LOCAL         R3, 204   # 0x01aa
        C_OR             R2, R3   # 0x01ae
        C_MUL_LO         R1, R5   # 0x01b0
        ST_LOCAL         R7, 172   # 0x01b2
        SUB              R1, R7, R1, R0   # 0x01b6
        C_SHLI           R1, 3   # 0x01ba
        LD_LOCAL         R3, 196   # 0x01bc
        C_OR             R3, R1   # 0x01c0
        MADLO            R4, R2, R4, R3   # 0x01c2
        MOVI             R1, 9781   # 0x01c6
        ST_LOCAL         R4, 176   # 0x01ca
        C_MUL_LO         R1, R4   # 0x01ce
        C_ADDI           R1, 1   # 0x01d0
        SHRI             R4, R1, 16   # 0x01d2
        C_XOR            R1, R4   # 0x01d6
        XORI             R1, R1, 61   # 0x01d8
        MULI             R1, R1, 9   # 0x01dc
        SHRI             R4, R1, 4   # 0x01e0
        C_XOR            R1, R4   # 0x01e4
        MOVI48           R4, 668265261   # 0x01e6
        C_MUL_LO         R1, R4   # 0x01ec
        SHRI             R4, R1, 15   # 0x01ee
        C_XOR            R1, R4   # 0x01f2
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x01f4
        SEL              R1, 0, R1, R8, R0   # 0x01f8
        SHLI             R4, R1, 13   # 0x01fc
        C_XOR            R1, R4   # 0x0200
        SHRI             R4, R1, 17   # 0x0202
        C_XOR            R1, R4   # 0x0206
        SHLI             R4, R1, 5   # 0x0208
        XOR              R9, R4, R1, R0   # 0x020c
        SHLI             R1, R9, 13   # 0x0210
        C_XOR            R1, R9   # 0x0214
        SHRI             R4, R1, 17   # 0x0216
        C_XOR            R1, R4   # 0x021a
        SHLI             R4, R1, 5   # 0x021c
        C_XOR            R4, R1   # 0x0220
        CVT_F32_S32      R1, R2, R0, R0   # 0x0222
        ST_LOCAL         R4, 160   # 0x0226
        SHRI             R2, R4, 8   # 0x022a
        CVT_F32_U32      R7, R2, R0, R0   # 0x022e
        MOVI48           R10, 864026624   # 0x0232
        C_FMUL           R7, R10   # 0x0238
        C_FADD           R7, R1   # 0x023a
        FABS_F0          R1, R7, R0, R0   # 0x023c
        MOVI48           R2, 1266679808   # 0x0240
        C_FMUL           R1, R2   # 0x0246
        AND              R4, R7, R11, R0   # 0x0248
        ST_LOCAL         R4, 20   # 0x024c
        SETP_LT_U_NP     P0, R0, R4, R13   # 0x0250
        ST_PRED_LOCAL    1, 244   # 0x0254
        SEL              R1, 0, R1, R4, R0   # 0x0258
        ST_LOCAL         R1, 44   # 0x025c
        MOVI48           R4, 8388607   # 0x0260
        C_AND            R1, R4   # 0x0266
        C_OR             R12, R1   # 0x0268
        FMUL             R1, R12, R0, R0   # 0x026a
        FFMA_F0          R2, R6, R1, R12   # 0x026e
        FFMA_F0          R5, R2, R0, R1   # 0x0272
        LD_LOCAL         R2, 168   # 0x0276
        FABS_F0          R0, R2, R0, R0   # 0x027a
        MOVI48           R1, 1266679808   # 0x027e
        C_FMUL           R0, R1   # 0x0284
        AND              R1, R2, R11, R0   # 0x0286
        ST_LOCAL         R1, 16   # 0x028a
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x028e
        ST_PRED_LOCAL    1, 236   # 0x0292
        SEL              R0, 0, R0, R1, R0   # 0x0296
        ST_LOCAL         R0, 36   # 0x029a
        C_AND            R0, R4   # 0x029e
        MOVI48           R1, 1065353216   # 0x02a0
        OR               R2, R0, R1, R0   # 0x02a6
        RCP_F32          R0, R2, R0, R0   # 0x02aa
        FNEG_F0          R8, R2, R0, R0   # 0x02ae
        FFMA_F0          R4, R8, R0, R1   # 0x02b2
        FFMA_ACC_F0      R0, R0, R4   # 0x02b6
        FFMA_F0          R4, R8, R0, R1   # 0x02b8
        FFMA_ACC_F0      R0, R0, R4   # 0x02bc
        C_SHRI           R9, 8   # 0x02be
        CVT_F32_U32      R4, R9, R0, R0   # 0x02c0
        C_FMUL           R4, R10   # 0x02c4
        CVT_F32_S32      R9, R3, R0, R0   # 0x02c6
        C_FADD           R9, R4   # 0x02ca
        ST_LOCAL         R9, 28   # 0x02cc
        FABS_F0          R3, R9, R0, R0   # 0x02d0
        MOVI48           R1, 1266679808   # 0x02d4
        C_FMUL           R3, R1   # 0x02da
        AND              R1, R9, R11, R0   # 0x02dc
        ST_LOCAL         R1, 24   # 0x02e0
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x02e4
        ST_PRED_LOCAL    1, 240   # 0x02e8
        SEL              R1, 0, R3, R1, R0   # 0x02ec
        ST_LOCAL         R1, 40   # 0x02f0
        MOVI48           R3, 8388607   # 0x02f4
        C_AND            R3, R1   # 0x02fa
        MOVI48           R1, 1065353216   # 0x02fc
        OR               R10, R3, R1, R0   # 0x0302
        FMUL             R3, R10, R0, R0   # 0x0306
        FFMA_F0          R4, R8, R3, R10   # 0x030a
        FFMA_F0          R0, R4, R0, R3   # 0x030e
        ADDI             R3, R5, -1   # 0x0312
        FSUB             R1, R5, R3, R0   # 0x0316
        MOVI48           R9, 1056964608   # 0x031a
        C_FMUL           R1, R9   # 0x0320
        FFMA_F0          R4, R6, R5, R12   # 0x0322
        FFMA_F0          R1, R14, R1, R4   # 0x0326
        ANDI             R14, R5, 1   # 0x032a
        SETP_NE_NPI      P1, R0, R14, 0   # 0x032e
        SEL              R14, 1, R3, R5, R0   # 0x0332
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0336
        SEL              R13, 0, R14, R5, R0   # 0x033a
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x033e
        MOV_P            R13, 0, R3, R0, R0   # 0x0342
        ADDI             R1, R0, -1   # 0x0346
        FSUB             R14, R0, R1, R0   # 0x034a
        C_FMUL           R14, R9   # 0x034e
        FFMA_F0          R3, R8, R0, R10   # 0x0350
        FFMA_F0          R2, R2, R14, R3   # 0x0354
        ANDI             R14, R0, 1   # 0x0358
        SETP_NE_NPI      P0, R0, R14, 0   # 0x035c
        SEL              R14, 0, R1, R0, R0   # 0x0360
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0364
        SEL              R11, 2, R14, R0, R0   # 0x0368
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x036c
        MOV_P            R11, 2, R1, R0, R0   # 0x0370
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0374
        SEL              R2, 2, R13, R5, R0   # 0x0378
        ADDI             R1, R5, 1   # 0x037c
        FSUB             R5, R1, R5, R0   # 0x0380
        SEL              R13, 1, R1, R2, R0   # 0x0384
        C_FMUL           R5, R9   # 0x0388
        FFMA_F0          R5, R6, R5, R4   # 0x038a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x038e
        SEL              R13, 1, R13, R2, R0   # 0x0392
        MOVI             R14, 0   # 0x0396
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x039a
        MOV_P            R13, 1, R1, R0, R0   # 0x039e
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x03a2
        SEL              R14, 1, R11, R0, R0   # 0x03a6
        ADDI             R1, R0, 1   # 0x03aa
        FSUB             R0, R1, R0, R0   # 0x03ae
        SEL              R5, 0, R1, R14, R0   # 0x03b2
        C_FMUL           R0, R9   # 0x03b6
        FFMA_F0          R0, R8, R0, R3   # 0x03b8
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x03bc
        SEL              R5, 0, R5, R14, R0   # 0x03c0
        MOVI             R11, 0   # 0x03c4
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x03c8
        MOV_P            R5, 0, R1, R0, R0   # 0x03cc
        MOVI             R0, 0   # 0x03d0
        SETP_LT_F_NP     P0, R0, R0, R4   # 0x03d4
        MOV_P            R2, 0, R13, R0, R0   # 0x03d8
        MOVI             R4, 0   # 0x03dc
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x03e0
        MOV_P            R14, 0, R5, R0, R0   # 0x03e4
        LD_LOCAL         R0, 32   # 0x03e8
        SHRI             R0, R0, 23   # 0x03ec
        MOVI             R11, 24   # 0x03f0
        LD_PRED_LOCAL    1, 232   # 0x03f4
        SEL              R1, 0, R11, R4, R0   # 0x03f8
        SUB              R0, R1, R0, R0   # 0x03fc
        LD_LOCAL         R1, 44   # 0x0400
        SHRI             R1, R1, 23   # 0x0404
        LD_PRED_LOCAL    1, 244   # 0x0408
        SEL              R3, 0, R11, R4, R0   # 0x040c
        MOVI             R9, 0   # 0x0410
        C_SUB            R1, R3   # 0x0414
        C_ADD            R0, R1   # 0x0416
        SHRI             R1, R2, 23   # 0x0418
        C_ADD            R0, R1   # 0x041c
        FFMA_F0          R1, R6, R2, R12   # 0x041e
        MOVI             R5, 1   # 0x0422
        SUB              R3, R5, R0, R0   # 0x0426
        SETP_LT_NP       P0, R0, R11, R3   # 0x042a
        ST_PRED_LOCAL    1, 232   # 0x042e
        MOV_P            R3, 0, R11, R0, R0   # 0x0432
        ADDI             R4, R3, -1   # 0x0436
        SHL              R4, R5, R4, R0   # 0x043a
        C_SHL            R5, R3   # 0x043e
        ADDI             R5, R5, -1   # 0x0440
        MOVI48           R6, 8388607   # 0x0444
        C_AND            R2, R6   # 0x044a
        MOVI48           R13, 8388608   # 0x044c
        OR               R6, R2, R13, R0   # 0x0452
        C_AND            R5, R6   # 0x0456
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x0458
        ST_PRED_LOCAL    1, 244   # 0x045c
        MOVI48           R11, 2147483647   # 0x0460
        SETP_EQ_NP       P2, R0, R5, R4   # 0x0466
        C_SHR            R6, R3   # 0x046a
        ANDI             R3, R6, 1   # 0x046c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0470
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0474
        PAND             P0, 1, 0   # 0x0478
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x047a
        POR              P0, 1, 0   # 0x047e
        PAND             P0, 2, 0   # 0x0480
        ADDI             R12, R0, -127   # 0x0482
        SHLI             R0, R12, 23   # 0x0486
        C_OR             R0, R2   # 0x048a
        LD_PRED_LOCAL    2, 240   # 0x048c
        POR              P0, 1, 0   # 0x0490
        ADDI_P           R6, 0, R6, 1   # 0x0492
        LD_PRED_LOCAL    1, 232   # 0x0496
        MOV_P            R6, 0, R9, R0, R0   # 0x049a
        MOVI48           R1, 1065353216   # 0x049e
        C_ADD            R0, R1   # 0x04a4
        MOVI48           R1, 4294967169   # 0x04a6
        SETP_LT_NP       P0, R0, R1, R12   # 0x04ac
        MOV_P            R6, 0, R0, R0, R0   # 0x04b0
        LD_LOCAL         R0, 36   # 0x04b4
        SHRI             R0, R0, 23   # 0x04b8
        MOVI             R5, 24   # 0x04bc
        LD_PRED_LOCAL    1, 236   # 0x04c0
        SEL              R1, 0, R5, R9, R0   # 0x04c4
        SUB              R0, R1, R0, R0   # 0x04c8
        LD_LOCAL         R1, 40   # 0x04cc
        SHRI             R1, R1, 23   # 0x04d0
        LD_PRED_LOCAL    1, 240   # 0x04d4
        SEL              R2, 0, R5, R9, R0   # 0x04d8
        C_SUB            R1, R2   # 0x04dc
        C_ADD            R0, R1   # 0x04de
        SHRI             R1, R14, 23   # 0x04e0
        C_ADD            R1, R0   # 0x04e4
        FFMA_F0          R2, R8, R14, R10   # 0x04e6
        MOVI             R4, 1   # 0x04ea
        SUB              R0, R4, R1, R0   # 0x04ee
        SETP_LT_NP       P0, R0, R5, R0   # 0x04f2
        ST_PRED_LOCAL    1, 232   # 0x04f6
        MOV_P            R0, 0, R5, R0, R0   # 0x04fa
        ADDI             R3, R0, -1   # 0x04fe
        SHL              R3, R4, R3, R0   # 0x0502
        C_SHL            R4, R0   # 0x0506
        ADDI             R4, R4, -1   # 0x0508
        MOVI48           R5, 8388607   # 0x050c
        C_AND            R5, R14   # 0x0512
        MOVI48           R14, 1266679808   # 0x0514
        OR               R8, R5, R13, R0   # 0x051a
        C_AND            R4, R8   # 0x051e
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0520
        ST_PRED_LOCAL    1, 236   # 0x0524
        SETP_EQ_NP       P2, R0, R4, R3   # 0x0528
        SHR              R0, R8, R0, R0   # 0x052c
        ANDI             R3, R0, 1   # 0x0530
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0534
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0538
        PAND             P0, 1, 0   # 0x053c
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x053e
        POR              P0, 1, 0   # 0x0542
        PAND             P0, 2, 0   # 0x0544
        ADDI             R1, R1, -127   # 0x0546
        SHLI             R2, R1, 23   # 0x054a
        C_OR             R2, R5   # 0x054e
        LD_PRED_LOCAL    2, 232   # 0x0550
        POR              P0, 1, 0   # 0x0554
        ADDI_P           R0, 0, R0, 1   # 0x0556
        LD_PRED_LOCAL    1, 232   # 0x055a
        MOV_P            R0, 0, R9, R0, R0   # 0x055e
        MOVI48           R3, 1065353216   # 0x0562
        C_ADD            R2, R3   # 0x0568
        MOVI48           R3, 4294967169   # 0x056a
        SETP_LT_NP       P0, R0, R3, R1   # 0x0570
        MOV_P            R0, 0, R2, R0, R0   # 0x0574
        LD_LOCAL         R2, 164   # 0x0578
        C_XOR            R2, R7   # 0x057c
        MOVI             R3, 127   # 0x057e
        SETP_LT_NP       P0, R0, R3, R12   # 0x0582
        MOVI             R7, 127   # 0x0586
        MOVI48           R12, 2139095040   # 0x058a
        MOV_P            R6, 0, R12, R0, R0   # 0x0590
        LD_LOCAL         R5, 12   # 0x0594
        SETP_EQ_NP       P0, R0, R5, R12   # 0x0598
        MOV_P            R6, 0, R9, R0, R0   # 0x059c
        LD_LOCAL         R4, 20   # 0x05a0
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x05a4
        MOV_P            R6, 1, R9, R0, R0   # 0x05a8
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x05ac
        MOV_P            R6, 1, R12, R0, R0   # 0x05b0
        MOVI48           R3, 2147483648   # 0x05b4
        C_AND            R2, R3   # 0x05ba
        MOVI48           R8, 2147483648   # 0x05bc
        SETP_EQ_NP       P1, R0, R4, R12   # 0x05c2
        C_MOV            R3, R4   # 0x05c6
        MOV_P            R6, 1, R12, R0, R0   # 0x05c8
        OR               R4, R6, R2, R0   # 0x05cc
        SEL              R2, 0, R11, R4, R0   # 0x05d0
        MOV_P            R4, 1, R2, R0, R0   # 0x05d4
        LD_LOCAL         R2, 168   # 0x05d8
        LD_LOCAL         R6, 28   # 0x05dc
        C_XOR            R2, R6   # 0x05e0
        SETP_LT_NP       P0, R0, R7, R1   # 0x05e2
        MOV_P            R0, 0, R12, R0, R0   # 0x05e6
        LD_LOCAL         R6, 16   # 0x05ea
        SETP_EQ_NP       P0, R0, R6, R12   # 0x05ee
        MOV_P            R0, 0, R9, R0, R0   # 0x05f2
        LD_LOCAL         R7, 24   # 0x05f6
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x05fa
        MOV_P            R0, 1, R9, R0, R0   # 0x05fe
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0602
        MOV_P            R0, 1, R12, R0, R0   # 0x0606
        AND              R1, R2, R8, R0   # 0x060a
        SETP_EQ_NP       P1, R0, R7, R12   # 0x060e
        MOV_P            R0, 1, R12, R0, R0   # 0x0612
        OR               R10, R0, R1, R0   # 0x0616
        SEL              R0, 0, R11, R10, R0   # 0x061a
        MOV_P            R10, 1, R0, R0, R0   # 0x061e
        OR               R0, R3, R5, R0   # 0x0622
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0626
        MOV_P            R4, 0, R11, R0, R0   # 0x062a
        OR               R0, R7, R6, R0   # 0x062e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0632
        MOV_P            R10, 0, R11, R0, R0   # 0x0636
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x063a
        MOV_P            R4, 0, R11, R0, R0   # 0x063e
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x0642
        MOV_P            R10, 0, R11, R0, R0   # 0x0646
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x064a
        MOV_P            R4, 0, R11, R0, R0   # 0x064e
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x0652
        MOV_P            R10, 0, R11, R0, R0   # 0x0656
        C_FADD           R10, R10   # 0x065a
        MOVI48           R0, 3212836864   # 0x065c
        C_FADD           R10, R0   # 0x0662
        C_FADD           R4, R4   # 0x0664
        MOVI48           R1, 1065353216   # 0x0666
        FSUB             R2, R1, R4, R0   # 0x066c
        MOVI48           R0, 1056964608   # 0x0670
        C_FMUL           R2, R0   # 0x0676
        ST_LOCAL         R2, 40   # 0x0678
        C_FMUL           R10, R0   # 0x067c
        MOVI48           R13, 1056964608   # 0x067e
        FMUL             R0, R10, R10, R0   # 0x0684
        FFMA_ACC_F0      R0, R2, R2   # 0x0688
        C_FADD           R0, R1   # 0x068a
        MOVI48           R4, 1065353216   # 0x068c
        FMUL             R1, R0, R14, R0   # 0x0692
        MOVI48           R8, 8388608   # 0x0696
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x069c
        SEL              R1, 0, R1, R0, R0   # 0x06a0
        MOVI             R2, 24   # 0x06a4
        SEL              R2, 0, R2, R9, R0   # 0x06a8
        SHRI             R3, R1, 23   # 0x06ac
        SUB              R2, R3, R2, R0   # 0x06b0
        MOVI48           R7, 8388607   # 0x06b4
        C_AND            R1, R7   # 0x06ba
        ADDI             R2, R2, -127   # 0x06bc
        ANDI             R3, R2, 1   # 0x06c0
        SHLI             R3, R3, 23   # 0x06c4
        C_OR             R1, R3   # 0x06c8
        C_ADD            R1, R4   # 0x06ca
        RSQRT_F32        R3, R1, R0, R0   # 0x06cc
        FMUL             R4, R1, R3, R0   # 0x06d0
        C_FMUL           R3, R13   # 0x06d4
        FNEG_F0          R5, R4, R0, R0   # 0x06d6
        FFMA_F0          R5, R5, R3, R13   # 0x06da
        FFMA_ACC_F0      R4, R4, R5   # 0x06de
        FNEG_F0          R6, R4, R0, R0   # 0x06e0
        FFMA_ACC_F0      R1, R6, R4   # 0x06e4
        FFMA_ACC_F0      R3, R3, R5   # 0x06e6
        FFMA_F0          R1, R1, R3, R4   # 0x06e8
        ANDI             R2, R2, 1022   # 0x06ec
        SHLI             R2, R2, 22   # 0x06f0
        C_ADD            R1, R2   # 0x06f4
        SETP_EQ_NP       P0, R0, R0, R12   # 0x06f6
        MOV_P            R1, 0, R0, R0, R0   # 0x06fa
        AND              R2, R0, R11, R0   # 0x06fe
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0702
        MOV_P            R1, 0, R0, R0, R0   # 0x0706
        SETP_LT_NPI      P0, R0, R0, 0   # 0x070a
        SEL              R0, 0, R11, R1, R0   # 0x070e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0712
        MOV_P            R1, 0, R0, R0, R0   # 0x0716
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x071a
        MOV_P            R1, 0, R11, R0, R0   # 0x071e
        AND              R2, R1, R11, R0   # 0x0722
        FMUL             R0, R2, R14, R0   # 0x0726
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x072a
        SEL              R3, 0, R0, R2, R0   # 0x072e
        AND              R0, R3, R7, R0   # 0x0732
        MOVI48           R8, 1065353216   # 0x0736
        OR               R4, R0, R8, R0   # 0x073c
        RCP_F32          R5, R4, R0, R0   # 0x0740
        FNEG_F0          R0, R4, R0, R0   # 0x0744
        FFMA_F0          R6, R0, R5, R8   # 0x0748
        FFMA_ACC_F0      R5, R5, R6   # 0x074c
        FFMA_F0          R6, R0, R5, R8   # 0x074e
        FFMA_ACC_F0      R5, R5, R6   # 0x0752
        FFMA_F0          R6, R0, R5, R8   # 0x0754
        FFMA_ACC_F0      R5, R6, R5   # 0x0758
        ADDI             R6, R5, -1   # 0x075a
        FSUB             R7, R5, R6, R0   # 0x075e
        C_FMUL           R7, R13   # 0x0762
        FFMA_ACC_F0      R8, R0, R5   # 0x0764
        FFMA_F0          R4, R4, R7, R8   # 0x0766
        ANDI             R7, R5, 1   # 0x076a
        SETP_NE_NPI      P1, R0, R7, 0   # 0x076e
        SEL              R7, 1, R6, R5, R0   # 0x0772
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0776
        SEL              R7, 2, R7, R5, R0   # 0x077a
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x077e
        MOV_P            R7, 2, R6, R0, R0   # 0x0782
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x0786
        SEL              R4, 2, R7, R5, R0   # 0x078a
        ADDI             R6, R5, 1   # 0x078e
        FSUB             R5, R6, R5, R0   # 0x0792
        C_FMUL           R5, R13   # 0x0796
        SEL              R7, 1, R6, R4, R0   # 0x0798
        FFMA_F0          R5, R0, R5, R8   # 0x079c
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x07a0
        SEL              R7, 1, R7, R4, R0   # 0x07a4
        MOVI             R9, 0   # 0x07a8
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x07ac
        MOV_P            R7, 1, R6, R0, R0   # 0x07b0
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x07b4
        MOV_P            R4, 1, R7, R0, R0   # 0x07b8
        SHRI             R3, R3, 23   # 0x07bc
        MOVI             R6, 24   # 0x07c0
        SEL              R5, 0, R6, R9, R0   # 0x07c4
        MOVI             R13, 0   # 0x07c8
        SUB              R3, R5, R3, R0   # 0x07cc
        SHRI             R5, R4, 23   # 0x07d0
        C_ADD            R5, R3   # 0x07d4
        MOVI48           R3, 4294967170   # 0x07d6
        C_SUB            R3, R5   # 0x07dc
        SETP_LT_NP       P0, R0, R6, R3   # 0x07de
        ST_PRED_LOCAL    1, 232   # 0x07e2
        MOVI             R6, 24   # 0x07e6
        MOV_P            R3, 0, R6, R0, R0   # 0x07ea
        ADDI             R6, R3, -1   # 0x07ee
        MOVI             R7, 1   # 0x07f2
        SHL              R6, R7, R6, R0   # 0x07f6
        C_SHL            R7, R3   # 0x07fa
        MOVI48           R8, 8388607   # 0x07fc
        C_AND            R8, R4   # 0x0802
        MOVI48           R9, 8388608   # 0x0804
        C_OR             R9, R8   # 0x080a
        SHR              R3, R9, R3, R0   # 0x080c
        ADDI             R7, R7, -1   # 0x0810
        C_AND            R7, R9   # 0x0814
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0816
        ST_PRED_LOCAL    1, 236   # 0x081a
        SETP_EQ_NP       P2, R0, R7, R6   # 0x081e
        SHLI             R6, R5, 23   # 0x0822
        C_OR             R6, R8   # 0x0826
        MOVI48           R7, 1065353216   # 0x0828
        FFMA_F0          R0, R0, R4, R7   # 0x082e
        ANDI             R4, R3, 1   # 0x0832
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0836
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x083a
        PAND             P0, 1, 0   # 0x083e
        SETP_LT_F_NP     P1, R0, R13, R0   # 0x0840
        POR              P0, 1, 0   # 0x0844
        PAND             P0, 2, 0   # 0x0846
        ADD              R0, R6, R7, R0   # 0x0848
        LD_PRED_LOCAL    2, 232   # 0x084c
        POR              P0, 1, 0   # 0x0850
        ADDI_P           R3, 0, R3, 1   # 0x0852
        LD_PRED_LOCAL    1, 232   # 0x0856
        MOV_P            R3, 0, R13, R0, R0   # 0x085a
        MOVI48           R4, 4294967169   # 0x085e
        SETP_LT_NP       P0, R0, R4, R5   # 0x0864
        MOV_P            R3, 0, R0, R0, R0   # 0x0868
        MOVI             R0, 127   # 0x086c
        SETP_LT_NP       P0, R0, R0, R5   # 0x0870
        MOV_P            R3, 0, R12, R0, R0   # 0x0874
        SETP_EQ_NP       P0, R0, R2, R12   # 0x0878
        MOV_P            R3, 0, R13, R0, R0   # 0x087c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0880
        MOV_P            R3, 0, R12, R0, R0   # 0x0884
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x0888
        MOVI48           R0, 2147483648   # 0x088c
        C_AND            R0, R1   # 0x0892
        C_OR             R0, R3   # 0x0894
        MOV_P            R0, 0, R11, R0, R0   # 0x0896
        MOVI48           R1, 1080452710   # 0x089a
        ST_LOCAL         R1, 24   # 0x08a0
        LD_LOCAL         R1, 40   # 0x08a4
        C_FMUL           R1, R0   # 0x08a8
        ST_LOCAL         R1, 40   # 0x08aa
        C_FMUL           R10, R0   # 0x08ae
        ST_LOCAL         R10, 16   # 0x08b0
        FNEG_F0          R4, R0, R0, R0   # 0x08b4
        MOVI             R0, 0   # 0x08b8
        ST_LOCAL         R0, 124   # 0x08bc
        ST_LOCAL         R0, 128   # 0x08c0
        ST_LOCAL         R0, 132   # 0x08c4
        ST_LOCAL         R0, 28   # 0x08c8
        ST_LOCAL         R0, 32   # 0x08cc
        MOVI48           R0, 1065353216   # 0x08d0
        ST_LOCAL         R0, 148   # 0x08d6
        ST_LOCAL         R0, 152   # 0x08da
        ST_LOCAL         R0, 156   # 0x08de
        MOVI             R0, 0   # 0x08e2
        ST_LOCAL         R0, 116   # 0x08e6
L08ea:  ST_LOCAL         R4, 20   # 0x08ea
        FABS_F0          R1, R4, R0, R0   # 0x08ee
        C_FMUL           R1, R14   # 0x08f2
        AND              R2, R4, R11, R0   # 0x08f4
        ST_LOCAL         R2, 80   # 0x08f8
        MOVI48           R0, 8388608   # 0x08fc
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x0902
        ST_PRED_LOCAL    1, 236   # 0x0906
        MOVI48           R8, 8388608   # 0x090a
        ST_LOCAL         R1, 136   # 0x0910
        SEL              R1, 0, R1, R2, R0   # 0x0914
        ST_LOCAL         R1, 44   # 0x0918
        MOVI48           R0, 8388607   # 0x091c
        C_AND            R0, R1   # 0x0922
        MOVI48           R3, 1065353216   # 0x0924
        C_OR             R0, R3   # 0x092a
        RCP_F32          R1, R0, R0, R0   # 0x092c
        FNEG_F0          R4, R0, R0, R0   # 0x0930
        FFMA_F0          R2, R4, R1, R3   # 0x0934
        FFMA_ACC_F0      R1, R1, R2   # 0x0938
        FFMA_F0          R2, R4, R1, R3   # 0x093a
        FFMA_ACC_F0      R1, R1, R2   # 0x093e
        FFMA_F0          R2, R4, R1, R3   # 0x0940
        FFMA_ACC_F0      R1, R2, R1   # 0x0944
        ADDI             R2, R1, -1   # 0x0946
        FSUB             R5, R1, R2, R0   # 0x094a
        MOVI48           R6, 1056964608   # 0x094e
        C_FMUL           R5, R6   # 0x0954
        MOVI48           R9, 1056964608   # 0x0956
        FFMA_F0          R6, R4, R1, R3   # 0x095c
        FFMA_F0          R0, R0, R5, R6   # 0x0960
        ANDI             R5, R1, 1   # 0x0964
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0968
        SEL              R5, 0, R2, R1, R0   # 0x096c
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0970
        SEL              R5, 1, R5, R1, R0   # 0x0974
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0978
        MOV_P            R5, 1, R2, R0, R0   # 0x097c
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x0980
        SEL              R5, 1, R5, R1, R0   # 0x0984
        ADDI             R2, R1, 1   # 0x0988
        FSUB             R0, R2, R1, R0   # 0x098c
        SEL              R1, 0, R2, R5, R0   # 0x0990
        C_FMUL           R0, R9   # 0x0994
        MOVI48           R12, 1056964608   # 0x0996
        FFMA_F0          R7, R4, R0, R6   # 0x099c
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x09a0
        SEL              R3, 0, R1, R5, R0   # 0x09a4
        MOVI             R0, 0   # 0x09a8
        SETP_LT_F_NP     P0, R0, R0, R7   # 0x09ac
        MOV_P            R3, 0, R2, R0, R0   # 0x09b0
        LD_LOCAL         R1, 16   # 0x09b4
        ST_LOCAL         R1, 16   # 0x09b8
        FABS_F0          R0, R1, R0, R0   # 0x09bc
        C_FMUL           R0, R14   # 0x09c0
        AND              R2, R1, R11, R0   # 0x09c2
        ST_LOCAL         R2, 92   # 0x09c6
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x09ca
        ST_PRED_LOCAL    1, 232   # 0x09ce
        MOVI48           R14, 1266679808   # 0x09d2
        ST_LOCAL         R0, 144   # 0x09d8
        SEL              R0, 0, R0, R2, R0   # 0x09dc
        ST_LOCAL         R0, 36   # 0x09e0
        MOVI48           R13, 8388607   # 0x09e4
        AND              R1, R0, R13, R0   # 0x09ea
        MOVI48           R2, 1065353216   # 0x09ee
        OR               R9, R1, R2, R0   # 0x09f4
        RCP_F32          R7, R9, R0, R0   # 0x09f8
        FNEG_F0          R1, R9, R0, R0   # 0x09fc
        ST_LOCAL         R1, 12   # 0x0a00
        FFMA_F0          R8, R1, R7, R2   # 0x0a04
        FFMA_ACC_F0      R7, R7, R8   # 0x0a08
        FFMA_F0          R8, R1, R7, R2   # 0x0a0a
        FFMA_ACC_F0      R7, R7, R8   # 0x0a0e
        FFMA_F0          R8, R1, R7, R2   # 0x0a10
        FFMA_F0          R8, R8, R7, R7   # 0x0a14
        ADDI             R10, R8, -1   # 0x0a18
        MOVI48           R0, 2147483647   # 0x0a1c
        FSUB             R11, R8, R10, R0   # 0x0a22
        C_FMUL           R11, R12   # 0x0a26
        FFMA_F0          R7, R1, R8, R2   # 0x0a28
        FFMA_F0          R11, R9, R11, R7   # 0x0a2c
        ANDI             R9, R8, 1   # 0x0a30
        SETP_NE_NPI      P1, R0, R9, 0   # 0x0a34
        SEL              R9, 1, R10, R8, R0   # 0x0a38
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x0a3c
        SEL              R9, 0, R9, R8, R0   # 0x0a40
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x0a44
        MOV_P            R9, 0, R10, R0, R0   # 0x0a48
        LD_LOCAL         R10, 40   # 0x0a4c
        ST_LOCAL         R10, 40   # 0x0a50
        FABS_F0          R1, R10, R0, R0   # 0x0a54
        C_FMUL           R1, R14   # 0x0a58
        C_AND            R0, R10   # 0x0a5a
        ST_LOCAL         R0, 84   # 0x0a5c
        MOVI48           R10, 8388608   # 0x0a60
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x0a66
        ST_PRED_LOCAL    1, 240   # 0x0a6a
        ST_LOCAL         R1, 140   # 0x0a6e
        SEL              R0, 0, R1, R0, R0   # 0x0a72
        ST_LOCAL         R0, 48   # 0x0a76
        AND              R10, R0, R13, R0   # 0x0a7a
        OR               R14, R10, R2, R0   # 0x0a7e
        RCP_F32          R11, R14, R0, R0   # 0x0a82
        FNEG_F0          R10, R14, R0, R0   # 0x0a86
        MOVI             R12, 0   # 0x0a8a
        FFMA_F0          R13, R10, R11, R2   # 0x0a8e
        FFMA_ACC_F0      R11, R11, R13   # 0x0a92
        FFMA_F0          R13, R10, R11, R2   # 0x0a94
        FFMA_ACC_F0      R11, R11, R13   # 0x0a98
        FFMA_F0          R13, R10, R11, R2   # 0x0a9a
        FFMA_F0          R13, R13, R11, R11   # 0x0a9e
        ADDI             R1, R13, -1   # 0x0aa2
        FSUB             R0, R13, R1, R0   # 0x0aa6
        MOVI48           R11, 1056964608   # 0x0aaa
        C_FMUL           R0, R11   # 0x0ab0
        FFMA_F0          R11, R10, R13, R2   # 0x0ab2
        FFMA_F0          R0, R14, R0, R11   # 0x0ab6
        ANDI             R14, R13, 1   # 0x0aba
        SETP_NE_NPI      P0, R0, R14, 0   # 0x0abe
        SEL              R14, 0, R1, R13, R0   # 0x0ac2
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0ac6
        SEL              R2, 2, R14, R13, R0   # 0x0aca
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0ace
        MOV_P            R2, 2, R1, R0, R0   # 0x0ad2
        SETP_LT_F_NP     P2, R0, R12, R6   # 0x0ad6
        MOV_P            R5, 2, R3, R0, R0   # 0x0ada
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x0ade
        SEL              R9, 2, R9, R8, R0   # 0x0ae2
        ADDI             R0, R8, 1   # 0x0ae6
        FSUB             R1, R0, R8, R0   # 0x0aea
        SEL              R3, 1, R0, R9, R0   # 0x0aee
        MOVI48           R8, 1056964608   # 0x0af2
        C_FMUL           R1, R8   # 0x0af8
        LD_LOCAL         R6, 12   # 0x0afa
        FFMA_F0          R1, R6, R1, R7   # 0x0afe
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0b02
        SEL              R3, 1, R3, R9, R0   # 0x0b06
        SETP_LT_F_NP     P1, R0, R12, R1   # 0x0b0a
        MOV_P            R3, 1, R0, R0, R0   # 0x0b0e
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0b12
        SEL              R14, 1, R2, R13, R0   # 0x0b16
        ADDI             R0, R13, 1   # 0x0b1a
        FSUB             R1, R0, R13, R0   # 0x0b1e
        MOVI             R13, 0   # 0x0b22
        C_FMUL           R1, R8   # 0x0b26
        SEL              R2, 0, R0, R14, R0   # 0x0b28
        FFMA_F0          R1, R10, R1, R11   # 0x0b2c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0b30
        SEL              R2, 0, R2, R14, R0   # 0x0b34
        SETP_LT_F_NP     P0, R0, R13, R1   # 0x0b38
        MOV_P            R2, 0, R0, R0, R0   # 0x0b3c
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x0b40
        MOV_P            R14, 0, R2, R0, R0   # 0x0b44
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x0b48
        MOV_P            R9, 0, R3, R0, R0   # 0x0b4c
        LD_LOCAL         R0, 44   # 0x0b50
        SHRI             R0, R0, 23   # 0x0b54
        MOVI             R6, 0   # 0x0b58
        MOVI             R7, 24   # 0x0b5c
        LD_PRED_LOCAL    1, 236   # 0x0b60
        SEL              R1, 0, R7, R6, R0   # 0x0b64
        SUB              R0, R1, R0, R0   # 0x0b68
        SHRI             R1, R5, 23   # 0x0b6c
        ADD              R11, R1, R0, R0   # 0x0b70
        MOVI48           R0, 4294967170   # 0x0b74
        C_SUB            R0, R11   # 0x0b7a
        SETP_LT_NP       P0, R0, R7, R0   # 0x0b7c
        ST_PRED_LOCAL    1, 236   # 0x0b80
        MOV_P            R0, 0, R7, R0, R0   # 0x0b84
        MOVI             R12, 1   # 0x0b88
        SHL              R1, R12, R0, R0   # 0x0b8c
        ADDI             R1, R1, -1   # 0x0b90
        MOVI48           R8, 1065353216   # 0x0b94
        FFMA_F0          R2, R4, R5, R8   # 0x0b9a
        MOVI48           R3, 8388607   # 0x0b9e
        AND              R4, R5, R3, R0   # 0x0ba4
        MOVI48           R3, 8388608   # 0x0ba8
        C_OR             R3, R4   # 0x0bae
        C_AND            R1, R3   # 0x0bb0
        C_SHR            R3, R0   # 0x0bb2
        ADDI             R0, R0, -1   # 0x0bb4
        SHL              R0, R12, R0, R0   # 0x0bb8
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0bbc
        ST_PRED_LOCAL    1, 244   # 0x0bc0
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0bc4
        SHLI             R0, R11, 23   # 0x0bc8
        C_OR             R0, R4   # 0x0bcc
        ANDI             R1, R3, 1   # 0x0bce
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0bd2
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0bd6
        PAND             P0, 2, 0   # 0x0bda
        SETP_LT_F_NP     P2, R0, R13, R2   # 0x0bdc
        POR              P0, 2, 0   # 0x0be0
        PAND             P0, 1, 0   # 0x0be2
        LD_PRED_LOCAL    2, 240   # 0x0be4
        POR              P0, 1, 0   # 0x0be8
        ADDI_P           R3, 0, R3, 1   # 0x0bea
        LD_PRED_LOCAL    1, 236   # 0x0bee
        MOV_P            R3, 0, R6, R0, R0   # 0x0bf2
        C_ADD            R0, R8   # 0x0bf6
        MOVI48           R2, 1065353216   # 0x0bf8
        MOVI48           R1, 4294967169   # 0x0bfe
        SETP_LT_NP       P0, R0, R1, R11   # 0x0c04
        MOV_P            R3, 0, R0, R0, R0   # 0x0c08
        LD_LOCAL         R0, 48   # 0x0c0c
        SHRI             R0, R0, 23   # 0x0c10
        LD_PRED_LOCAL    1, 240   # 0x0c14
        SEL              R1, 0, R7, R6, R0   # 0x0c18
        SUB              R0, R1, R0, R0   # 0x0c1c
        SHRI             R1, R14, 23   # 0x0c20
        ADD              R8, R1, R0, R0   # 0x0c24
        MOVI48           R0, 4294967170   # 0x0c28
        C_SUB            R0, R8   # 0x0c2e
        SETP_LT_NP       P0, R0, R7, R0   # 0x0c30
        ST_PRED_LOCAL    1, 236   # 0x0c34
        MOV_P            R0, 0, R7, R0, R0   # 0x0c38
        SHL              R1, R12, R0, R0   # 0x0c3c
        ADDI             R1, R1, -1   # 0x0c40
        FFMA_ACC_F0      R2, R10, R14   # 0x0c44
        MOVI48           R4, 8388607   # 0x0c46
        C_AND            R4, R14   # 0x0c4c
        MOVI48           R5, 8388608   # 0x0c4e
        C_OR             R5, R4   # 0x0c54
        C_AND            R1, R5   # 0x0c56
        C_SHR            R5, R0   # 0x0c58
        ADDI             R0, R0, -1   # 0x0c5a
        SHL              R0, R12, R0, R0   # 0x0c5e
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0c62
        ST_PRED_LOCAL    1, 240   # 0x0c66
        SETP_EQ_NP       P2, R0, R1, R0   # 0x0c6a
        SHLI             R0, R8, 23   # 0x0c6e
        C_OR             R0, R4   # 0x0c72
        ANDI             R1, R5, 1   # 0x0c74
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0c78
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0c7c
        PAND             P0, 1, 0   # 0x0c80
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x0c82
        POR              P0, 1, 0   # 0x0c86
        PAND             P0, 2, 0   # 0x0c88
        LD_PRED_LOCAL    2, 236   # 0x0c8a
        POR              P0, 1, 0   # 0x0c8e
        ADDI_P           R5, 0, R5, 1   # 0x0c90
        LD_PRED_LOCAL    1, 236   # 0x0c94
        MOV_P            R5, 0, R6, R0, R0   # 0x0c98
        MOVI48           R4, 1065353216   # 0x0c9c
        C_ADD            R0, R4   # 0x0ca2
        MOVI48           R1, 4294967169   # 0x0ca4
        SETP_LT_NP       P0, R0, R1, R8   # 0x0caa
        MOV_P            R5, 0, R0, R0, R0   # 0x0cae
        LD_LOCAL         R0, 36   # 0x0cb2
        SHRI             R0, R0, 23   # 0x0cb6
        LD_PRED_LOCAL    1, 232   # 0x0cba
        SEL              R1, 0, R7, R6, R0   # 0x0cbe
        SUB              R0, R1, R0, R0   # 0x0cc2
        SHRI             R1, R9, 23   # 0x0cc6
        ADD              R2, R1, R0, R0   # 0x0cca
        MOVI48           R0, 4294967170   # 0x0cce
        SUB              R1, R0, R2, R0   # 0x0cd4
        SETP_LT_NP       P0, R0, R7, R1   # 0x0cd8
        ST_PRED_LOCAL    1, 232   # 0x0cdc
        MOVI             R14, 24   # 0x0ce0
        MOV_P            R1, 0, R7, R0, R0   # 0x0ce4
        MOVI             R7, 1   # 0x0ce8
        LD_LOCAL         R0, 12   # 0x0cec
        FFMA_ACC_F0      R4, R0, R9   # 0x0cf0
        MOVI48           R0, 8388607   # 0x0cf2
        C_AND            R9, R0   # 0x0cf8
        SHL              R0, R7, R1, R0   # 0x0cfa
        ADDI             R0, R0, -1   # 0x0cfe
        MOVI48           R10, 8388608   # 0x0d02
        C_OR             R10, R9   # 0x0d08
        AND              R12, R10, R0, R0   # 0x0d0a
        SHR              R0, R10, R1, R0   # 0x0d0e
        ADDI             R1, R1, -1   # 0x0d12
        SHL              R1, R7, R1, R0   # 0x0d16
        SETP_LT_U_NP     P0, R0, R1, R12   # 0x0d1a
        ST_PRED_LOCAL    1, 236   # 0x0d1e
        LD_LOCAL         R10, 40   # 0x0d22
        SETP_EQ_NP       P0, R0, R12, R1   # 0x0d26
        ST_PRED_LOCAL    1, 240   # 0x0d2a
        SHLI             R1, R2, 23   # 0x0d2e
        C_OR             R1, R9   # 0x0d32
        ANDI             R9, R0, 1   # 0x0d34
        SETP_NE_NPI      P0, R0, R9, 0   # 0x0d38
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x0d3c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0d40
        PAND             P0, 2, 0   # 0x0d44
        POR              P0, 1, 0   # 0x0d46
        LD_PRED_LOCAL    2, 236   # 0x0d48
        PAND             P0, 1, 0   # 0x0d4c
        MOVI48           R4, 1065353216   # 0x0d4e
        C_ADD            R1, R4   # 0x0d54
        LD_PRED_LOCAL    2, 232   # 0x0d56
        POR              P0, 1, 0   # 0x0d5a
        ADDI_P           R0, 0, R0, 1   # 0x0d5c
        LD_PRED_LOCAL    1, 232   # 0x0d60
        MOV_P            R0, 0, R6, R0, R0   # 0x0d64
        MOVI48           R4, 4294967169   # 0x0d68
        SETP_LT_NP       P0, R0, R4, R2   # 0x0d6e
        MOV_P            R0, 0, R1, R0, R0   # 0x0d72
        MOVI             R4, 127   # 0x0d76
        SETP_LT_NP       P0, R0, R4, R11   # 0x0d7a
        MOVI48           R13, 2147483647   # 0x0d7e
        SETP_LT_NP       P1, R0, R4, R8   # 0x0d84
        SETP_LT_NP       P2, R0, R4, R2   # 0x0d88
        MOVI48           R2, 2139095040   # 0x0d8c
        MOV_P            R0, 2, R2, R0, R0   # 0x0d92
        MOV_P            R5, 1, R2, R0, R0   # 0x0d96
        LD_LOCAL         R9, 84   # 0x0d9a
        SETP_EQ_NP       P1, R0, R9, R2   # 0x0d9e
        MOV_P            R5, 1, R6, R0, R0   # 0x0da2
        LD_LOCAL         R8, 92   # 0x0da6
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0daa
        MOV_P            R0, 1, R6, R0, R0   # 0x0dae
        MOV_P            R3, 0, R2, R0, R0   # 0x0db2
        LD_LOCAL         R4, 80   # 0x0db6
        SETP_EQ_NP       P0, R0, R4, R2   # 0x0dba
        MOV_P            R3, 0, R6, R0, R0   # 0x0dbe
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0dc2
        MOV_P            R3, 0, R2, R0, R0   # 0x0dc6
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x0dca
        MOV_P            R0, 0, R2, R0, R0   # 0x0dce
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x0dd2
        C_MOV            R1, R9   # 0x0dd6
        MOV_P            R5, 0, R2, R0, R0   # 0x0dd8
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x0ddc
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x0de0
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x0de4
        MOVI48           R4, 2147483648   # 0x0de8
        LD_LOCAL         R1, 20   # 0x0dee
        C_AND            R1, R4   # 0x0df2
        LD_LOCAL         R2, 16   # 0x0df4
        C_AND            R2, R4   # 0x0df8
        C_AND            R4, R10   # 0x0dfa
        C_OR             R4, R5   # 0x0dfc
        C_OR             R2, R0   # 0x0dfe
        C_OR             R3, R1   # 0x0e00
        MOV_P            R3, 2, R13, R0, R0   # 0x0e02
        MOV_P            R2, 1, R13, R0, R0   # 0x0e06
        MOV_P            R4, 0, R13, R0, R0   # 0x0e0a
        MOVI48           R1, 4294967295   # 0x0e0e
        MOVI48           R0, 4294967295   # 0x0e14
        ST_LOCAL         R0, 36   # 0x0e1a
        C_ST_GLOBAL      R1, R15   # 0x0e1e
        MOVI48           R0, 1900671690   # 0x0e20
        ST_LOCAL         R0, 12   # 0x0e26
        LD_LOCAL         R0, 24   # 0x0e2a
        FNEG_F0          R0, R0, R0, R0   # 0x0e2e
        ST_LOCAL         R3, 64   # 0x0e32
        C_FMUL           R0, R3   # 0x0e36
        ST_LOCAL         R0, 68   # 0x0e38
        LD_LOCAL         R0, 28   # 0x0e3c
        FNEG_F0          R0, R0, R0, R0   # 0x0e40
        ST_LOCAL         R4, 56   # 0x0e44
        C_FMUL           R0, R4   # 0x0e48
        ST_LOCAL         R0, 72   # 0x0e4a
        LD_LOCAL         R0, 32   # 0x0e4e
        FNEG_F0          R0, R0, R0, R0   # 0x0e52
        ST_LOCAL         R2, 60   # 0x0e56
        C_FMUL           R0, R2   # 0x0e5a
        ST_LOCAL         R0, 76   # 0x0e5c
        LD_LOCAL         R12, 88   # 0x0e60
L0e64:  MOVI             R0, 32   # 0x0e64
        C_SUB            R0, R6   # 0x0e68
        MOVI48           R2, 321332815   # 0x0e6a
        SHL              R0, R2, R0, R0   # 0x0e70
        MOVI48           R3, 642665631   # 0x0e74
        SHR              R1, R3, R6, R0   # 0x0e7a
        C_OR             R0, R1   # 0x0e7e
        ADDI             R1, R6, -32   # 0x0e80
        SHR              R1, R2, R1, R0   # 0x0e84
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x0e88
        MOV_P            R1, 0, R0, R0, R0   # 0x0e8c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0e90
        MOV_P            R1, 0, R3, R0, R0   # 0x0e94
        ANDI             R0, R1, 1   # 0x0e98
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0e9c
        BRA_PRED         4, L104e   # 0x0ea0
        MOVI             R0, 2   # 0x0ea4
        LD_GLOBAL        R2, R0, 28   # 0x0ea8
        SHLI             R0, R6, 3   # 0x0eac
        ADDI             R0, R0, 2816   # 0x0eb0
        LD_GLOBAL_IDX    R11, R2, R0, 0, 0   # 0x0eb4
        ADDI             R3, R6, 1   # 0x0eb8
        ST_LOCAL         R3, 44   # 0x0ebc
        MULI             R4, R11, 24   # 0x0ec0
        ADDI             R0, R4, 3328   # 0x0ec4
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x0ec8
        ADDI             R1, R4, 3340   # 0x0ecc
        LD_GLOBAL_IDX    R1, R2, R1, 0, 0   # 0x0ed0
        MULI             R9, R3, 24   # 0x0ed4
        ADDI             R6, R9, 3328   # 0x0ed8
        LD_GLOBAL_IDX    R6, R2, R6, 0, 0   # 0x0edc
        ADDI             R10, R9, 3340   # 0x0ee0
        LD_GLOBAL_IDX    R10, R2, R10, 0, 0   # 0x0ee4
        LD_LOCAL         R5, 64   # 0x0ee8
        ST_LOCAL         R7, 48   # 0x0eec
        LD_LOCAL         R7, 68   # 0x0ef0
        FFMA_F0          R3, R10, R5, R7   # 0x0ef4
        ST_LOCAL         R3, 52   # 0x0ef8
        FFMA_F0          R6, R6, R5, R7   # 0x0efc
        FFMA_F0          R3, R1, R5, R7   # 0x0f00
        FFMA_F0          R8, R0, R5, R7   # 0x0f04
        ADDI             R10, R9, 3320   # 0x0f08
        LD_GLOBAL_IDX    R13, R2, R10, 0, 0   # 0x0f0c
        ADDI             R10, R4, 3320   # 0x0f10
        LD_GLOBAL_IDX    R10, R2, R10, 0, 0   # 0x0f14
        ST_LOCAL         R12, 88   # 0x0f18
        ADDI             R14, R4, 3332   # 0x0f1c
        LD_GLOBAL_IDX    R12, R2, R14, 0, 0   # 0x0f20
        ADDI             R14, R9, 3332   # 0x0f24
        LD_GLOBAL_IDX    R14, R2, R14, 0, 0   # 0x0f28
        LD_LOCAL         R1, 60   # 0x0f2c
        LD_LOCAL         R0, 76   # 0x0f30
        FFMA_F0          R14, R14, R1, R0   # 0x0f34
        FFMA_F0          R12, R12, R1, R0   # 0x0f38
        FFMA_F0          R10, R10, R1, R0   # 0x0f3c
        FFMA_F0          R13, R13, R1, R0   # 0x0f40
        ADDI             R5, R4, 3336   # 0x0f44
        ADDI             R4, R4, 3324   # 0x0f48
        LD_GLOBAL_IDX    R7, R2, R4, 0, 0   # 0x0f4c
        LD_GLOBAL_IDX    R5, R2, R5, 0, 0   # 0x0f50
        ADDI             R4, R9, 3324   # 0x0f54
        LD_GLOBAL_IDX    R1, R2, R4, 0, 0   # 0x0f58
        ADDI             R4, R9, 3336   # 0x0f5c
        LD_GLOBAL_IDX    R2, R2, R4, 0, 0   # 0x0f60
        LD_LOCAL         R9, 56   # 0x0f64
        LD_LOCAL         R0, 72   # 0x0f68
        FFMA_F0          R4, R2, R9, R0   # 0x0f6c
        FFMA_F0          R2, R1, R9, R0   # 0x0f70
        FFMA_F0          R1, R5, R9, R0   # 0x0f74
        FFMA_F0          R5, R7, R9, R0   # 0x0f78
        FMAX             R7, R5, R1, R0   # 0x0f7c
        C_FMIN           R5, R1   # 0x0f80
        FMAX             R1, R10, R12, R0   # 0x0f82
        C_FMIN           R10, R12   # 0x0f86
        FMAX             R9, R2, R4, R0   # 0x0f88
        FMAX             R12, R13, R14, R0   # 0x0f8c
        C_FMIN           R12, R9   # 0x0f90
        C_FMAX           R10, R5   # 0x0f92
        C_FMIN           R1, R7   # 0x0f94
        FMIN             R5, R8, R3, R0   # 0x0f96
        C_FMAX           R8, R3   # 0x0f9a
        LD_LOCAL         R0, 52   # 0x0f9c
        FMAX             R3, R6, R0, R0   # 0x0fa0
        LD_LOCAL         R7, 12   # 0x0fa4
        C_FMIN           R3, R7   # 0x0fa8
        C_FMIN           R8, R7   # 0x0faa
        C_FMIN           R8, R1   # 0x0fac
        MOVI             R1, 0   # 0x0fae
        C_FMAX           R5, R1   # 0x0fb2
        C_FMAX           R5, R10   # 0x0fb4
        LD_LOCAL         R10, 40   # 0x0fb6
        C_FMIN           R3, R12   # 0x0fba
        C_FMIN           R2, R4   # 0x0fbc
        C_FMIN           R13, R14   # 0x0fbe
        LD_LOCAL         R12, 88   # 0x0fc0
        C_FMAX           R13, R2   # 0x0fc4
        C_FMIN           R6, R0   # 0x0fc6
        C_FMAX           R6, R1   # 0x0fc8
        C_FMAX           R6, R13   # 0x0fca
        SETP_LE_F_NP     P1, R0, R6, R3   # 0x0fcc
        SETP_LT_F_NP     P0, R0, R5, R6   # 0x0fd0
        ST_PRED_LOCAL    1, 236   # 0x0fd4
        SETP_LE_F_NP     P0, R0, R5, R8   # 0x0fd8
        ST_PRED_LOCAL    1, 232   # 0x0fdc
        PAND             P2, 1, 0   # 0x0fe0
        MOVI             R2, 24   # 0x0fe2
        LD_LOCAL         R4, 48   # 0x0fe6
        SEL              R0, 2, R4, R2, R0   # 0x0fea
        LD_LOCAL         R3, 44   # 0x0fee
        LD_PRED_LOCAL    1, 236   # 0x0ff2
        SEL              R1, 0, R3, R11, R0   # 0x0ff6
        ST_GLOBAL_IDX    R1, R15, R0, 1, 0   # 0x0ffa
        SEL              R0, 0, R11, R3, R0   # 0x0ffe
        MOV_P            R11, 1, R3, R0, R0   # 0x1002
        MOVI48           R13, 2147483647   # 0x1006
        LD_PRED_LOCAL    1, 232   # 0x100c
        POR              P1, 1, 0   # 0x1010
        ADDI             R3, R4, -1   # 0x1012
        SEL              R1, 1, R2, R3, R0   # 0x1016
        MOVI             R14, 24   # 0x101a
        MOV_P            R1, 2, R2, R0, R0   # 0x101e
        LD_GLOBAL_IDX    R6, R15, R1, 1, 0   # 0x1022
        MOV_P            R6, 1, R11, R0, R0   # 0x1026
        MOV_P            R3, 1, R4, R0, R0   # 0x102a
        ADDI             R1, R4, 1   # 0x102e
        MOV_P            R3, 2, R1, R0, R0   # 0x1032
        MOV_P            R6, 2, R0, R0, R0   # 0x1036
        C_ADDI           R12, 1   # 0x103a
        SETP_NE_NPI      P0, R0, R6, -1   # 0x103c
        C_MOV            R7, R3   # 0x1040
        BRA_PRED         0, L0e64   # 0x1042
        MOVI48           R6, 4294967295   # 0x1046
        C_BRA            L1050   # 0x104c
L104e:  C_MOV            R3, R7   # 0x104e
L1050:  SETP_EQ_NPI      P0, R0, R6, -1   # 0x1050
        MOVI             R11, 0   # 0x1054
        BRA_PRED         0, L124e   # 0x1058
L105c:  MOVI             R0, 32   # 0x105c
        C_SUB            R0, R6   # 0x1060
        MOVI48           R4, 321332815   # 0x1062
        SHL              R1, R4, R0, R0   # 0x1068
        MOVI48           R7, 642665631   # 0x106c
        SHR              R2, R7, R6, R0   # 0x1072
        C_OR             R2, R1   # 0x1076
        ADDI             R1, R6, -32   # 0x1078
        C_SHR            R4, R1   # 0x107c
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x107e
        MOV_P            R4, 0, R2, R0, R0   # 0x1082
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x1086
        MOV_P            R4, 0, R7, R0, R0   # 0x108a
        ANDI             R2, R4, 1   # 0x108e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1092
        BRA_PRED         0, L1254   # 0x1096
        MOVI48           R4, 1826150832   # 0x109a
        SHL              R0, R4, R0, R0   # 0x10a0
        MOVI48           R5, 3652301664   # 0x10a4
        SHR              R2, R5, R6, R0   # 0x10aa
        C_OR             R0, R2   # 0x10ae
        SHR              R1, R4, R1, R0   # 0x10b0
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x10b4
        MOV_P            R1, 0, R0, R0, R0   # 0x10b8
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x10bc
        MOV_P            R1, 0, R5, R0, R0   # 0x10c0
        MOVI             R0, 2   # 0x10c4
        LD_GLOBAL        R2, R0, 28   # 0x10c8
        C_SHLI           R6, 3   # 0x10cc
        ADDI             R0, R6, 2820   # 0x10ce
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x10d2
        ADDI             R4, R6, 2816   # 0x10d6
        LD_GLOBAL_IDX    R6, R2, R4, 0, 0   # 0x10da
        C_ANDI           R1, 1   # 0x10de
        SETP_NE_NPI      P0, R0, R1, 0   # 0x10e0
        BRA_PRED         4, L123c   # 0x10e4
        ADD              R7, R6, R0, R0   # 0x10e8
L10ec:  MULI             R1, R6, 40   # 0x10ec
        MOVI             R0, 2   # 0x10f0
        LD_GLOBAL        R2, R0, 28   # 0x10f4
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x10f8
        LD_LOCAL         R4, 28   # 0x10fc
        FSUB             R4, R4, R0, R0   # 0x1100
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x1104
        LD_LOCAL         R5, 32   # 0x1108
        FSUB             R5, R5, R0, R0   # 0x110c
        LD_LOCAL         R0, 16   # 0x1110
        FMUL             R0, R0, R5, R0   # 0x1114
        FFMA_ACC_F0      R0, R4, R10   # 0x1118
        LD_GLOBAL_IDX    R8, R2, R1, 0, 8   # 0x111a
        LD_LOCAL         R9, 24   # 0x111e
        FSUB             R8, R9, R8, R0   # 0x1122
        LD_LOCAL         R9, 20   # 0x1126
        FFMA_ACC_F0      R0, R8, R9   # 0x112a
        C_FMUL           R5, R5   # 0x112c
        FFMA_F0          R4, R4, R4, R5   # 0x112e
        FFMA_ACC_F0      R4, R8, R8   # 0x1132
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x1134
        FNEG_F0          R2, R1, R0, R0   # 0x1138
        FFMA_F0          R1, R1, R2, R4   # 0x113c
        FNEG_F0          R1, R1, R0, R0   # 0x1140
        FFMA_ACC_F0      R1, R0, R0   # 0x1144
        SETP_LT_F_NP     P0, R0, R11, R1   # 0x1146
        BRA_PRED         4, L1232   # 0x114a
        MOVI48           R2, 8388608   # 0x114e
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x1154
        SEL              R2, 0, R14, R11, R0   # 0x1158
        MOVI48           R4, 1266679808   # 0x115c
        FMUL             R4, R1, R4, R0   # 0x1162
        SEL              R4, 0, R4, R1, R0   # 0x1166
        MOVI48           R5, 8388607   # 0x116a
        C_AND            R5, R4   # 0x1170
        SHRI             R4, R4, 23   # 0x1172
        SUB              R2, R4, R2, R0   # 0x1176
        ADDI             R2, R2, -127   # 0x117a
        ANDI             R4, R2, 1   # 0x117e
        SHLI             R4, R4, 23   # 0x1182
        C_OR             R4, R5   # 0x1186
        MOVI48           R5, 1065353216   # 0x1188
        C_ADD            R4, R5   # 0x118e
        RSQRT_F32        R5, R4, R0, R0   # 0x1190
        FMUL             R8, R4, R5, R0   # 0x1194
        MOVI48           R10, 1056964608   # 0x1198
        C_FMUL           R5, R10   # 0x119e
        FNEG_F0          R9, R8, R0, R0   # 0x11a0
        FFMA_F0          R9, R9, R5, R10   # 0x11a4
        FFMA_ACC_F0      R8, R8, R9   # 0x11a8
        FNEG_F0          R10, R8, R0, R0   # 0x11aa
        FFMA_ACC_F0      R4, R10, R8   # 0x11ae
        LD_LOCAL         R10, 40   # 0x11b0
        FFMA_ACC_F0      R5, R5, R9   # 0x11b4
        FFMA_F0          R4, R4, R5, R8   # 0x11b6
        ANDI             R2, R2, 1022   # 0x11ba
        SHLI             R2, R2, 22   # 0x11be
        C_ADD            R2, R4   # 0x11c2
        MOVI48           R8, 2139095040   # 0x11c4
        SETP_EQ_NP       P0, R0, R1, R8   # 0x11ca
        MOV_P            R2, 0, R1, R0, R0   # 0x11ce
        AND              R4, R1, R13, R0   # 0x11d2
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x11d6
        MOV_P            R2, 0, R1, R0, R0   # 0x11da
        SETP_LT_NPI      P0, R0, R1, 0   # 0x11de
        SEL              R1, 0, R13, R2, R0   # 0x11e2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x11e6
        MOV_P            R2, 0, R1, R0, R0   # 0x11ea
        SETP_LT_U_NP     P0, R0, R8, R4   # 0x11ee
        MOV_P            R2, 0, R13, R0, R0   # 0x11f2
        FNEG_F0          R1, R0, R0, R0   # 0x11f6
        FSUB             R0, R2, R0, R0   # 0x11fa
        FSUB             R1, R1, R2, R0   # 0x11fe
        MOVI48           R4, 953267991   # 0x1202
        SETP_LE_F_NP     P0, R0, R1, R4   # 0x1208
        MOV_P            R1, 0, R0, R0, R0   # 0x120c
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1210
        LD_LOCAL         R2, 12   # 0x1214
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x1218
        PAND             P0, 0, 1   # 0x121c
        LD_LOCAL         R0, 36   # 0x121e
        MOV_P            R0, 0, R6, R0, R0   # 0x1222
        ST_LOCAL         R0, 36   # 0x1226
        MOV_P            R2, 0, R1, R0, R0   # 0x122a
        ST_LOCAL         R2, 12   # 0x122e
L1232:  C_ADDI           R6, 1   # 0x1232
        SETP_LT_NP       P0, R0, R6, R7   # 0x1234
        BRA_PRED         0, L10ec   # 0x1238
L123c:  C_ADDI           R12, 1   # 0x123c
        ADDI             R3, R3, -1   # 0x123e
        LD_GLOBAL_IDX    R6, R15, R3, 1, 0   # 0x1242
        SETP_EQ_NPI      P0, R0, R6, -1   # 0x1246
        BRA_PRED         4, L105c   # 0x124a
L124e:  MOVI48           R6, 4294967295   # 0x124e
L1254:  C_MOV            R7, R3   # 0x1254
        SETP_NE_NPI      P0, R0, R6, -1   # 0x1256
        BRA_PRED         0, L0e64   # 0x125a
        LD_LOCAL         R0, 16   # 0x125e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1262
        BRA_PRED         4, L1460   # 0x1266
        MOVI48           R0, 3212836864   # 0x126a
        LD_LOCAL         R1, 32   # 0x1270
        FSUB             R8, R0, R1, R0   # 0x1274
        ST_LOCAL         R8, 44   # 0x1278
        MOVI48           R0, 8388608   # 0x127c
        LD_LOCAL         R14, 92   # 0x1282
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1286
        ST_PRED_LOCAL    1, 232   # 0x128a
        MOVI48           R10, 8388608   # 0x128e
        LD_LOCAL         R0, 144   # 0x1294
        SEL              R1, 0, R0, R14, R0   # 0x1298
        MOVI48           R0, 8388607   # 0x129c
        C_AND            R0, R1   # 0x12a2
        MOVI48           R11, 8388607   # 0x12a4
        MOVI48           R9, 1065353216   # 0x12aa
        OR               R5, R0, R9, R0   # 0x12b0
        RCP_F32          R2, R5, R0, R0   # 0x12b4
        FNEG_F0          R0, R5, R0, R0   # 0x12b8
        FFMA_F0          R4, R0, R2, R9   # 0x12bc
        FFMA_ACC_F0      R2, R2, R4   # 0x12c0
        FABS_F0          R4, R8, R0, R0   # 0x12c2
        MOVI48           R3, 1266679808   # 0x12c6
        C_FMUL           R4, R3   # 0x12cc
        FFMA_F0          R6, R0, R2, R9   # 0x12ce
        FFMA_F0          R7, R2, R6, R2   # 0x12d2
        AND              R2, R8, R13, R0   # 0x12d6
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x12da
        SEL              R6, 1, R4, R2, R0   # 0x12de
        AND              R4, R6, R11, R0   # 0x12e2
        C_OR             R4, R9   # 0x12e6
        FMUL             R8, R4, R7, R0   # 0x12e8
        FFMA_F0          R9, R0, R8, R4   # 0x12ec
        FFMA_F0          R7, R9, R7, R8   # 0x12f0
        ADDI             R8, R7, -1   # 0x12f4
        FSUB             R9, R7, R8, R0   # 0x12f8
        MOVI48           R3, 1056964608   # 0x12fc
        C_FMUL           R9, R3   # 0x1302
        FFMA_F0          R10, R0, R7, R4   # 0x1304
        FFMA_F0          R5, R5, R9, R10   # 0x1308
        ANDI             R9, R7, 1   # 0x130c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1310
        SEL              R9, 2, R8, R7, R0   # 0x1314
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1318
        SEL              R9, 0, R9, R7, R0   # 0x131c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1320
        MOV_P            R9, 0, R8, R0, R0   # 0x1324
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1328
        SEL              R5, 0, R9, R7, R0   # 0x132c
        ADDI             R8, R7, 1   # 0x1330
        FSUB             R7, R8, R7, R0   # 0x1334
        C_FMUL           R7, R3   # 0x1338
        SEL              R9, 2, R8, R5, R0   # 0x133a
        FFMA_F0          R7, R0, R7, R10   # 0x133e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1342
        MOVI48           R11, 2147483647   # 0x1346
        SEL              R9, 0, R9, R5, R0   # 0x134c
        MOVI             R13, 0   # 0x1350
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1354
        MOV_P            R9, 0, R8, R0, R0   # 0x1358
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x135c
        MOV_P            R5, 0, R9, R0, R0   # 0x1360
        SHRI             R7, R1, 23   # 0x1364
        MOVI             R1, 0   # 0x1368
        MOVI             R3, 24   # 0x136c
        LD_PRED_LOCAL    1, 232   # 0x1370
        SEL              R8, 0, R3, R1, R0   # 0x1374
        SUB              R7, R8, R7, R0   # 0x1378
        SHRI             R6, R6, 23   # 0x137c
        SEL              R8, 1, R3, R1, R0   # 0x1380
        C_SUB            R6, R8   # 0x1384
        C_ADD            R6, R7   # 0x1386
        SHRI             R7, R5, 23   # 0x1388
        C_ADD            R6, R7   # 0x138c
        MOVI             R9, 1   # 0x138e
        SUB              R7, R9, R6, R0   # 0x1392
        SETP_LT_NP       P0, R0, R3, R7   # 0x1396
        ST_PRED_LOCAL    1, 232   # 0x139a
        MOV_P            R7, 0, R3, R0, R0   # 0x139e
        FFMA_ACC_F0      R4, R0, R5   # 0x13a2
        MOVI48           R0, 8388607   # 0x13a4
        C_AND            R5, R0   # 0x13aa
        ADDI             R0, R7, -1   # 0x13ac
        SHL              R0, R9, R0, R0   # 0x13b0
        SHL              R8, R9, R7, R0   # 0x13b4
        ADDI             R8, R8, -1   # 0x13b8
        MOVI48           R3, 8388608   # 0x13bc
        OR               R9, R5, R3, R0   # 0x13c2
        C_AND            R8, R9   # 0x13c6
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x13c8
        ST_PRED_LOCAL    1, 236   # 0x13cc
        SETP_EQ_NP       P0, R0, R8, R0   # 0x13d0
        ST_PRED_LOCAL    1, 240   # 0x13d4
        SHR              R0, R9, R7, R0   # 0x13d8
        ANDI             R7, R0, 1   # 0x13dc
        SETP_NE_NPI      P0, R0, R7, 0   # 0x13e0
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x13e4
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x13e8
        PAND             P0, 2, 0   # 0x13ec
        POR              P0, 1, 0   # 0x13ee
        LD_PRED_LOCAL    2, 236   # 0x13f0
        PAND             P0, 1, 0   # 0x13f4
        ADDI             R4, R6, -127   # 0x13f6
        SHLI             R6, R4, 23   # 0x13fa
        C_OR             R5, R6   # 0x13fe
        LD_PRED_LOCAL    2, 232   # 0x1400
        POR              P0, 1, 0   # 0x1404
        MOVI48           R3, 1065353216   # 0x1406
        C_ADD            R5, R3   # 0x140c
        ADDI_P           R0, 0, R0, 1   # 0x140e
        LD_PRED_LOCAL    1, 232   # 0x1412
        MOV_P            R0, 0, R1, R0, R0   # 0x1416
        MOVI48           R3, 4294967169   # 0x141a
        SETP_LT_NP       P0, R0, R3, R4   # 0x1420
        MOV_P            R0, 0, R5, R0, R0   # 0x1424
        LD_LOCAL         R3, 16   # 0x1428
        LD_LOCAL         R5, 44   # 0x142c
        C_XOR            R3, R5   # 0x1430
        MOVI48           R5, 2147483648   # 0x1432
        C_AND            R3, R5   # 0x1438
        MOVI             R5, 127   # 0x143a
        SETP_LT_NP       P0, R0, R5, R4   # 0x143e
        MOVI48           R5, 2139095040   # 0x1442
        MOV_P            R0, 0, R5, R0, R0   # 0x1448
        SETP_EQ_NP       P0, R0, R14, R5   # 0x144c
        MOV_P            R0, 0, R1, R0, R0   # 0x1450
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1454
        MOV_P            R0, 1, R1, R0, R0   # 0x1458
        BRA              L1648   # 0x145c
L1460:  MOVI48           R0, 8388608   # 0x1460
        LD_LOCAL         R14, 92   # 0x1466
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x146a
        ST_PRED_LOCAL    1, 232   # 0x146e
        MOVI48           R10, 8388608   # 0x1472
        LD_LOCAL         R0, 144   # 0x1478
        SEL              R1, 0, R0, R14, R0   # 0x147c
        MOVI48           R0, 8388607   # 0x1480
        C_AND            R0, R1   # 0x1486
        MOVI48           R11, 8388607   # 0x1488
        MOVI48           R9, 1065353216   # 0x148e
        OR               R5, R0, R9, R0   # 0x1494
        RCP_F32          R2, R5, R0, R0   # 0x1498
        FNEG_F0          R0, R5, R0, R0   # 0x149c
        FFMA_F0          R3, R0, R2, R9   # 0x14a0
        FFMA_ACC_F0      R2, R2, R3   # 0x14a4
        LD_LOCAL         R3, 32   # 0x14a6
        FSUB             R8, R9, R3, R0   # 0x14aa
        ST_LOCAL         R8, 44   # 0x14ae
        FABS_F0          R4, R8, R0, R0   # 0x14b2
        MOVI48           R3, 1266679808   # 0x14b6
        C_FMUL           R4, R3   # 0x14bc
        FFMA_F0          R6, R0, R2, R9   # 0x14be
        FFMA_F0          R7, R2, R6, R2   # 0x14c2
        AND              R2, R8, R13, R0   # 0x14c6
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x14ca
        SEL              R6, 1, R4, R2, R0   # 0x14ce
        AND              R4, R6, R11, R0   # 0x14d2
        C_OR             R4, R9   # 0x14d6
        FMUL             R8, R4, R7, R0   # 0x14d8
        FFMA_F0          R9, R0, R8, R4   # 0x14dc
        FFMA_F0          R7, R9, R7, R8   # 0x14e0
        ADDI             R8, R7, -1   # 0x14e4
        FSUB             R9, R7, R8, R0   # 0x14e8
        MOVI48           R3, 1056964608   # 0x14ec
        C_FMUL           R9, R3   # 0x14f2
        FFMA_F0          R10, R0, R7, R4   # 0x14f4
        FFMA_F0          R5, R5, R9, R10   # 0x14f8
        ANDI             R9, R7, 1   # 0x14fc
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1500
        SEL              R9, 2, R8, R7, R0   # 0x1504
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1508
        SEL              R9, 0, R9, R7, R0   # 0x150c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1510
        MOV_P            R9, 0, R8, R0, R0   # 0x1514
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1518
        SEL              R5, 0, R9, R7, R0   # 0x151c
        ADDI             R8, R7, 1   # 0x1520
        FSUB             R7, R8, R7, R0   # 0x1524
        C_FMUL           R7, R3   # 0x1528
        SEL              R9, 2, R8, R5, R0   # 0x152a
        FFMA_F0          R7, R0, R7, R10   # 0x152e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1532
        MOVI48           R11, 2147483647   # 0x1536
        SEL              R9, 0, R9, R5, R0   # 0x153c
        MOVI             R13, 0   # 0x1540
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1544
        MOV_P            R9, 0, R8, R0, R0   # 0x1548
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x154c
        MOV_P            R5, 0, R9, R0, R0   # 0x1550
        SHRI             R1, R1, 23   # 0x1554
        MOVI             R3, 24   # 0x1558
        LD_PRED_LOCAL    1, 232   # 0x155c
        SEL              R7, 0, R3, R13, R0   # 0x1560
        SUB              R1, R7, R1, R0   # 0x1564
        SHRI             R6, R6, 23   # 0x1568
        SEL              R7, 1, R3, R13, R0   # 0x156c
        C_SUB            R6, R7   # 0x1570
        C_ADD            R1, R6   # 0x1572
        SHRI             R6, R5, 23   # 0x1574
        C_ADD            R6, R1   # 0x1578
        MOVI             R1, 1   # 0x157a
        SUB              R7, R1, R6, R0   # 0x157e
        SETP_LT_NP       P0, R0, R3, R7   # 0x1582
        ST_PRED_LOCAL    1, 232   # 0x1586
        MOV_P            R7, 0, R3, R0, R0   # 0x158a
        FFMA_ACC_F0      R4, R0, R5   # 0x158e
        MOVI48           R0, 8388607   # 0x1590
        C_AND            R5, R0   # 0x1596
        ADDI             R0, R7, -1   # 0x1598
        SHL              R0, R1, R0, R0   # 0x159c
        SHL              R8, R1, R7, R0   # 0x15a0
        ADDI             R8, R8, -1   # 0x15a4
        MOVI48           R3, 8388608   # 0x15a8
        OR               R9, R5, R3, R0   # 0x15ae
        C_AND            R8, R9   # 0x15b2
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x15b4
        ST_PRED_LOCAL    1, 236   # 0x15b8
        SETP_EQ_NP       P0, R0, R8, R0   # 0x15bc
        ST_PRED_LOCAL    1, 240   # 0x15c0
        SHR              R0, R9, R7, R0   # 0x15c4
        ANDI             R7, R0, 1   # 0x15c8
        SETP_NE_NPI      P0, R0, R7, 0   # 0x15cc
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x15d0
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x15d4
        PAND             P0, 2, 0   # 0x15d8
        POR              P0, 1, 0   # 0x15da
        LD_PRED_LOCAL    2, 236   # 0x15dc
        PAND             P0, 1, 0   # 0x15e0
        ADDI             R4, R6, -127   # 0x15e2
        SHLI             R6, R4, 23   # 0x15e6
        C_OR             R5, R6   # 0x15ea
        LD_PRED_LOCAL    2, 232   # 0x15ec
        POR              P0, 1, 0   # 0x15f0
        MOVI48           R3, 1065353216   # 0x15f2
        C_ADD            R5, R3   # 0x15f8
        ADDI_P           R0, 0, R0, 1   # 0x15fa
        LD_PRED_LOCAL    1, 232   # 0x15fe
        MOV_P            R0, 0, R13, R0, R0   # 0x1602
        MOVI48           R3, 4294967169   # 0x1606
        SETP_LT_NP       P0, R0, R3, R4   # 0x160c
        MOV_P            R0, 0, R5, R0, R0   # 0x1610
        MOVI             R3, 127   # 0x1614
        SETP_LT_NP       P0, R0, R3, R4   # 0x1618
        MOVI48           R5, 2139095040   # 0x161c
        MOV_P            R0, 0, R5, R0, R0   # 0x1622
        SETP_EQ_NP       P0, R0, R14, R5   # 0x1626
        MOV_P            R0, 0, R13, R0, R0   # 0x162a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x162e
        MOV_P            R0, 1, R13, R0, R0   # 0x1632
        LD_LOCAL         R3, 16   # 0x1636
        LD_LOCAL         R4, 44   # 0x163a
        C_XOR            R3, R4   # 0x163e
        MOVI48           R4, 2147483648   # 0x1640
        C_AND            R3, R4   # 0x1646
L1648:  SETP_EQ_NPI      P1, R0, R14, 0   # 0x1648
        MOV_P            R0, 1, R5, R0, R0   # 0x164c
        SETP_EQ_NP       P1, R0, R2, R5   # 0x1650
        MOV_P            R0, 1, R5, R0, R0   # 0x1654
        C_OR             R0, R3   # 0x1658
        SEL              R3, 0, R11, R0, R0   # 0x165a
        MOV_P            R0, 1, R3, R0, R0   # 0x165e
        OR               R3, R2, R14, R0   # 0x1662
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x1666
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x166a
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x166e
        MOV_P            R0, 2, R11, R0, R0   # 0x1672
        MOV_P            R0, 1, R11, R0, R0   # 0x1676
        MOV_P            R0, 0, R11, R0, R0   # 0x167a
        MOVI48           R3, 4294967295   # 0x167e
        LD_LOCAL         R2, 12   # 0x1684
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1688
        BRA_PRED         4, L1696   # 0x168c
        ST_LOCAL         R0, 12   # 0x1690
        C_MOV            R3, R1   # 0x1694
L1696:  ST_LOCAL         R3, 44   # 0x1696
        LD_LOCAL         R0, 40   # 0x169a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x169e
        BRA_PRED         4, L18d2   # 0x16a2
        MOVI48           R0, 3212836864   # 0x16a6
        LD_LOCAL         R1, 28   # 0x16ac
        FSUB             R8, R0, R1, R0   # 0x16b0
        ST_LOCAL         R8, 48   # 0x16b4
        MOVI48           R0, 8388608   # 0x16b8
        LD_LOCAL         R14, 84   # 0x16be
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x16c2
        ST_PRED_LOCAL    1, 232   # 0x16c6
        MOVI48           R10, 8388608   # 0x16ca
        LD_LOCAL         R0, 140   # 0x16d0
        SEL              R3, 0, R0, R14, R0   # 0x16d4
        MOVI48           R0, 8388607   # 0x16d8
        C_AND            R0, R3   # 0x16de
        MOVI48           R13, 8388607   # 0x16e0
        MOVI48           R9, 1065353216   # 0x16e6
        OR               R5, R0, R9, R0   # 0x16ec
        RCP_F32          R2, R5, R0, R0   # 0x16f0
        FNEG_F0          R0, R5, R0, R0   # 0x16f4
        FFMA_F0          R4, R0, R2, R9   # 0x16f8
        FFMA_ACC_F0      R2, R2, R4   # 0x16fc
        FABS_F0          R4, R8, R0, R0   # 0x16fe
        MOVI48           R1, 1266679808   # 0x1702
        C_FMUL           R4, R1   # 0x1708
        FFMA_F0          R6, R0, R2, R9   # 0x170a
        FFMA_F0          R7, R2, R6, R2   # 0x170e
        AND              R2, R8, R11, R0   # 0x1712
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x1716
        SEL              R6, 1, R4, R2, R0   # 0x171a
        AND              R4, R6, R13, R0   # 0x171e
        C_OR             R4, R9   # 0x1722
        FMUL             R8, R4, R7, R0   # 0x1724
        FFMA_F0          R9, R0, R8, R4   # 0x1728
        FFMA_F0          R7, R9, R7, R8   # 0x172c
        ADDI             R8, R7, -1   # 0x1730
        FSUB             R9, R7, R8, R0   # 0x1734
        MOVI48           R1, 1056964608   # 0x1738
        C_FMUL           R9, R1   # 0x173e
        FFMA_F0          R10, R0, R7, R4   # 0x1740
        FFMA_F0          R5, R5, R9, R10   # 0x1744
        ANDI             R9, R7, 1   # 0x1748
        SETP_NE_NPI      P2, R0, R9, 0   # 0x174c
        SEL              R9, 2, R8, R7, R0   # 0x1750
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1754
        SEL              R9, 0, R9, R7, R0   # 0x1758
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x175c
        MOV_P            R9, 0, R8, R0, R0   # 0x1760
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1764
        SEL              R5, 0, R9, R7, R0   # 0x1768
        ADDI             R8, R7, 1   # 0x176c
        FSUB             R7, R8, R7, R0   # 0x1770
        C_FMUL           R7, R1   # 0x1774
        SEL              R9, 2, R8, R5, R0   # 0x1776
        FFMA_F0          R7, R0, R7, R10   # 0x177a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x177e
        MOVI48           R11, 2147483647   # 0x1782
        SEL              R9, 0, R9, R5, R0   # 0x1788
        MOVI             R13, 0   # 0x178c
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1790
        MOV_P            R9, 0, R8, R0, R0   # 0x1794
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1798
        MOV_P            R5, 0, R9, R0, R0   # 0x179c
        SHRI             R3, R3, 23   # 0x17a0
        MOVI             R1, 24   # 0x17a4
        LD_PRED_LOCAL    1, 232   # 0x17a8
        SEL              R7, 0, R1, R13, R0   # 0x17ac
        SUB              R3, R7, R3, R0   # 0x17b0
        SHRI             R6, R6, 23   # 0x17b4
        SEL              R7, 1, R1, R13, R0   # 0x17b8
        C_SUB            R6, R7   # 0x17bc
        C_ADD            R3, R6   # 0x17be
        SHRI             R6, R5, 23   # 0x17c0
        C_ADD            R3, R6   # 0x17c4
        MOVI             R8, 1   # 0x17c6
        SUB              R6, R8, R3, R0   # 0x17ca
        SETP_LT_NP       P0, R0, R1, R6   # 0x17ce
        ST_PRED_LOCAL    1, 232   # 0x17d2
        MOV_P            R6, 0, R1, R0, R0   # 0x17d6
        FFMA_ACC_F0      R4, R0, R5   # 0x17da
        MOVI48           R0, 8388607   # 0x17dc
        C_AND            R5, R0   # 0x17e2
        ADDI             R0, R6, -1   # 0x17e4
        SHL              R0, R8, R0, R0   # 0x17e8
        SHL              R7, R8, R6, R0   # 0x17ec
        ADDI             R7, R7, -1   # 0x17f0
        MOVI48           R1, 8388608   # 0x17f4
        OR               R8, R5, R1, R0   # 0x17fa
        C_AND            R7, R8   # 0x17fe
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1800
        ST_PRED_LOCAL    1, 236   # 0x1804
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1808
        ST_PRED_LOCAL    1, 240   # 0x180c
        SHR              R0, R8, R6, R0   # 0x1810
        ANDI             R6, R0, 1   # 0x1814
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1818
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x181c
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1820
        PAND             P0, 2, 0   # 0x1824
        POR              P0, 1, 0   # 0x1826
        LD_PRED_LOCAL    2, 236   # 0x1828
        PAND             P0, 1, 0   # 0x182c
        ADDI             R3, R3, -127   # 0x182e
        SHLI             R4, R3, 23   # 0x1832
        C_OR             R4, R5   # 0x1836
        LD_PRED_LOCAL    2, 232   # 0x1838
        POR              P0, 1, 0   # 0x183c
        MOVI48           R1, 1065353216   # 0x183e
        C_ADD            R4, R1   # 0x1844
        ADDI_P           R0, 0, R0, 1   # 0x1846
        LD_PRED_LOCAL    1, 232   # 0x184a
        MOV_P            R0, 0, R13, R0, R0   # 0x184e
        MOVI48           R1, 4294967169   # 0x1852
        SETP_LT_NP       P0, R0, R1, R3   # 0x1858
        MOV_P            R0, 0, R4, R0, R0   # 0x185c
        MOVI             R1, 127   # 0x1860
        SETP_LT_NP       P0, R0, R1, R3   # 0x1864
        MOVI48           R4, 2139095040   # 0x1868
        MOV_P            R0, 0, R4, R0, R0   # 0x186e
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1872
        MOV_P            R0, 0, R13, R0, R0   # 0x1876
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x187a
        MOV_P            R0, 1, R13, R0, R0   # 0x187e
        LD_LOCAL         R1, 40   # 0x1882
        LD_LOCAL         R3, 48   # 0x1886
        C_XOR            R1, R3   # 0x188a
        MOVI48           R3, 2147483648   # 0x188c
        C_AND            R1, R3   # 0x1892
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1894
        MOV_P            R0, 1, R4, R0, R0   # 0x1898
        SETP_EQ_NP       P1, R0, R2, R4   # 0x189c
        MOV_P            R0, 1, R4, R0, R0   # 0x18a0
        C_OR             R0, R1   # 0x18a4
        SEL              R1, 0, R11, R0, R0   # 0x18a6
        MOV_P            R0, 1, R1, R0, R0   # 0x18aa
        OR               R1, R2, R14, R0   # 0x18ae
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x18b2
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x18b6
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x18ba
        MOV_P            R0, 2, R11, R0, R0   # 0x18be
        MOV_P            R0, 1, R11, R0, R0   # 0x18c2
        MOV_P            R0, 0, R11, R0, R0   # 0x18c6
        MOVI             R1, 2   # 0x18ca
        BRA              L1af4   # 0x18ce
L18d2:  MOVI48           R0, 8388608   # 0x18d2
        LD_LOCAL         R14, 84   # 0x18d8
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x18dc
        ST_PRED_LOCAL    1, 232   # 0x18e0
        MOVI48           R10, 8388608   # 0x18e4
        LD_LOCAL         R0, 140   # 0x18ea
        SEL              R3, 0, R0, R14, R0   # 0x18ee
        MOVI48           R0, 8388607   # 0x18f2
        C_AND            R0, R3   # 0x18f8
        MOVI48           R13, 8388607   # 0x18fa
        MOVI48           R9, 1065353216   # 0x1900
        OR               R5, R0, R9, R0   # 0x1906
        RCP_F32          R1, R5, R0, R0   # 0x190a
        FNEG_F0          R0, R5, R0, R0   # 0x190e
        FFMA_F0          R2, R0, R1, R9   # 0x1912
        FFMA_ACC_F0      R1, R1, R2   # 0x1916
        LD_LOCAL         R2, 28   # 0x1918
        FSUB             R8, R9, R2, R0   # 0x191c
        ST_LOCAL         R8, 48   # 0x1920
        FABS_F0          R4, R8, R0, R0   # 0x1924
        MOVI48           R2, 1266679808   # 0x1928
        C_FMUL           R4, R2   # 0x192e
        FFMA_F0          R6, R0, R1, R9   # 0x1930
        FFMA_F0          R7, R1, R6, R1   # 0x1934
        AND              R1, R8, R11, R0   # 0x1938
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x193c
        SEL              R6, 1, R4, R1, R0   # 0x1940
        AND              R4, R6, R13, R0   # 0x1944
        C_OR             R4, R9   # 0x1948
        FMUL             R8, R4, R7, R0   # 0x194a
        FFMA_F0          R9, R0, R8, R4   # 0x194e
        FFMA_F0          R7, R9, R7, R8   # 0x1952
        ADDI             R8, R7, -1   # 0x1956
        FSUB             R9, R7, R8, R0   # 0x195a
        MOVI48           R2, 1056964608   # 0x195e
        C_FMUL           R9, R2   # 0x1964
        FFMA_F0          R10, R0, R7, R4   # 0x1966
        FFMA_F0          R5, R5, R9, R10   # 0x196a
        ANDI             R9, R7, 1   # 0x196e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1972
        SEL              R9, 2, R8, R7, R0   # 0x1976
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x197a
        SEL              R9, 0, R9, R7, R0   # 0x197e
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1982
        MOV_P            R9, 0, R8, R0, R0   # 0x1986
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x198a
        SEL              R5, 0, R9, R7, R0   # 0x198e
        ADDI             R8, R7, 1   # 0x1992
        FSUB             R7, R8, R7, R0   # 0x1996
        C_FMUL           R7, R2   # 0x199a
        SEL              R9, 2, R8, R5, R0   # 0x199c
        FFMA_F0          R7, R0, R7, R10   # 0x19a0
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x19a4
        MOVI48           R11, 2147483647   # 0x19a8
        SEL              R9, 0, R9, R5, R0   # 0x19ae
        MOVI             R13, 0   # 0x19b2
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x19b6
        MOV_P            R9, 0, R8, R0, R0   # 0x19ba
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x19be
        MOV_P            R5, 0, R9, R0, R0   # 0x19c2
        SHRI             R3, R3, 23   # 0x19c6
        MOVI             R2, 24   # 0x19ca
        LD_PRED_LOCAL    1, 232   # 0x19ce
        SEL              R7, 0, R2, R13, R0   # 0x19d2
        SUB              R3, R7, R3, R0   # 0x19d6
        SHRI             R6, R6, 23   # 0x19da
        SEL              R7, 1, R2, R13, R0   # 0x19de
        C_SUB            R6, R7   # 0x19e2
        C_ADD            R3, R6   # 0x19e4
        SHRI             R6, R5, 23   # 0x19e6
        C_ADD            R3, R6   # 0x19ea
        MOVI             R8, 1   # 0x19ec
        SUB              R6, R8, R3, R0   # 0x19f0
        SETP_LT_NP       P0, R0, R2, R6   # 0x19f4
        ST_PRED_LOCAL    1, 232   # 0x19f8
        MOV_P            R6, 0, R2, R0, R0   # 0x19fc
        FFMA_ACC_F0      R4, R0, R5   # 0x1a00
        MOVI48           R0, 8388607   # 0x1a02
        C_AND            R5, R0   # 0x1a08
        ADDI             R0, R6, -1   # 0x1a0a
        SHL              R0, R8, R0, R0   # 0x1a0e
        SHL              R7, R8, R6, R0   # 0x1a12
        ADDI             R7, R7, -1   # 0x1a16
        MOVI48           R2, 8388608   # 0x1a1a
        OR               R8, R5, R2, R0   # 0x1a20
        C_AND            R7, R8   # 0x1a24
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1a26
        ST_PRED_LOCAL    1, 236   # 0x1a2a
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1a2e
        ST_PRED_LOCAL    1, 240   # 0x1a32
        SHR              R0, R8, R6, R0   # 0x1a36
        ANDI             R6, R0, 1   # 0x1a3a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1a3e
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1a42
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1a46
        PAND             P0, 2, 0   # 0x1a4a
        POR              P0, 1, 0   # 0x1a4c
        LD_PRED_LOCAL    2, 236   # 0x1a4e
        PAND             P0, 1, 0   # 0x1a52
        ADDI             R3, R3, -127   # 0x1a54
        SHLI             R4, R3, 23   # 0x1a58
        C_OR             R4, R5   # 0x1a5c
        LD_PRED_LOCAL    2, 232   # 0x1a5e
        POR              P0, 1, 0   # 0x1a62
        MOVI48           R2, 1065353216   # 0x1a64
        C_ADD            R4, R2   # 0x1a6a
        ADDI_P           R0, 0, R0, 1   # 0x1a6c
        LD_PRED_LOCAL    1, 232   # 0x1a70
        MOV_P            R0, 0, R13, R0, R0   # 0x1a74
        MOVI48           R2, 4294967169   # 0x1a78
        SETP_LT_NP       P0, R0, R2, R3   # 0x1a7e
        MOV_P            R0, 0, R4, R0, R0   # 0x1a82
        MOVI             R2, 127   # 0x1a86
        SETP_LT_NP       P0, R0, R2, R3   # 0x1a8a
        MOVI48           R4, 2139095040   # 0x1a8e
        MOV_P            R0, 0, R4, R0, R0   # 0x1a94
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1a98
        MOV_P            R0, 0, R13, R0, R0   # 0x1a9c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1aa0
        MOV_P            R0, 1, R13, R0, R0   # 0x1aa4
        LD_LOCAL         R2, 40   # 0x1aa8
        LD_LOCAL         R3, 48   # 0x1aac
        C_XOR            R2, R3   # 0x1ab0
        MOVI48           R3, 2147483648   # 0x1ab2
        C_AND            R2, R3   # 0x1ab8
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1aba
        MOV_P            R0, 1, R4, R0, R0   # 0x1abe
        SETP_EQ_NP       P1, R0, R1, R4   # 0x1ac2
        MOV_P            R0, 1, R4, R0, R0   # 0x1ac6
        C_OR             R0, R2   # 0x1aca
        SEL              R2, 0, R11, R0, R0   # 0x1acc
        MOV_P            R0, 1, R2, R0, R0   # 0x1ad0
        OR               R2, R1, R14, R0   # 0x1ad4
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x1ad8
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x1adc
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1ae0
        MOV_P            R0, 2, R11, R0, R0   # 0x1ae4
        MOV_P            R0, 1, R11, R0, R0   # 0x1ae8
        MOV_P            R0, 0, R11, R0, R0   # 0x1aec
        MOVI             R1, 3   # 0x1af0
L1af4:  LD_LOCAL         R2, 12   # 0x1af4
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1af8
        BRA_PRED         4, L1b08   # 0x1afc
        ST_LOCAL         R0, 12   # 0x1b00
        ST_LOCAL         R1, 44   # 0x1b04
L1b08:  LD_LOCAL         R0, 20   # 0x1b08
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1b0c
        LD_LOCAL         R0, 16   # 0x1b10
        BRA_PRED         4, L1d44   # 0x1b14
        MOVI48           R0, 3212836864   # 0x1b18
        LD_LOCAL         R1, 24   # 0x1b1e
        FSUB             R8, R0, R1, R0   # 0x1b22
        ST_LOCAL         R8, 48   # 0x1b26
        MOVI48           R0, 8388608   # 0x1b2a
        LD_LOCAL         R14, 80   # 0x1b30
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1b34
        ST_PRED_LOCAL    1, 232   # 0x1b38
        MOVI48           R10, 8388608   # 0x1b3c
        LD_LOCAL         R0, 136   # 0x1b42
        SEL              R3, 0, R0, R14, R0   # 0x1b46
        MOVI48           R0, 8388607   # 0x1b4a
        C_AND            R0, R3   # 0x1b50
        MOVI48           R13, 8388607   # 0x1b52
        MOVI48           R9, 1065353216   # 0x1b58
        OR               R5, R0, R9, R0   # 0x1b5e
        RCP_F32          R2, R5, R0, R0   # 0x1b62
        FNEG_F0          R0, R5, R0, R0   # 0x1b66
        FFMA_F0          R4, R0, R2, R9   # 0x1b6a
        FFMA_ACC_F0      R2, R2, R4   # 0x1b6e
        FABS_F0          R4, R8, R0, R0   # 0x1b70
        MOVI48           R1, 1266679808   # 0x1b74
        C_FMUL           R4, R1   # 0x1b7a
        FFMA_F0          R6, R0, R2, R9   # 0x1b7c
        FFMA_F0          R7, R2, R6, R2   # 0x1b80
        AND              R2, R8, R11, R0   # 0x1b84
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x1b88
        SEL              R6, 1, R4, R2, R0   # 0x1b8c
        AND              R4, R6, R13, R0   # 0x1b90
        C_OR             R4, R9   # 0x1b94
        FMUL             R8, R4, R7, R0   # 0x1b96
        FFMA_F0          R9, R0, R8, R4   # 0x1b9a
        FFMA_F0          R7, R9, R7, R8   # 0x1b9e
        ADDI             R8, R7, -1   # 0x1ba2
        FSUB             R9, R7, R8, R0   # 0x1ba6
        MOVI48           R1, 1056964608   # 0x1baa
        C_FMUL           R9, R1   # 0x1bb0
        FFMA_F0          R10, R0, R7, R4   # 0x1bb2
        FFMA_F0          R5, R5, R9, R10   # 0x1bb6
        ANDI             R9, R7, 1   # 0x1bba
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1bbe
        SEL              R9, 2, R8, R7, R0   # 0x1bc2
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1bc6
        SEL              R9, 0, R9, R7, R0   # 0x1bca
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1bce
        MOV_P            R9, 0, R8, R0, R0   # 0x1bd2
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1bd6
        SEL              R5, 0, R9, R7, R0   # 0x1bda
        ADDI             R8, R7, 1   # 0x1bde
        FSUB             R7, R8, R7, R0   # 0x1be2
        C_FMUL           R7, R1   # 0x1be6
        SEL              R9, 2, R8, R5, R0   # 0x1be8
        FFMA_F0          R7, R0, R7, R10   # 0x1bec
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1bf0
        MOVI48           R11, 2147483647   # 0x1bf4
        SEL              R9, 0, R9, R5, R0   # 0x1bfa
        MOVI             R13, 0   # 0x1bfe
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1c02
        MOV_P            R9, 0, R8, R0, R0   # 0x1c06
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1c0a
        MOV_P            R5, 0, R9, R0, R0   # 0x1c0e
        SHRI             R3, R3, 23   # 0x1c12
        MOVI             R1, 24   # 0x1c16
        LD_PRED_LOCAL    1, 232   # 0x1c1a
        SEL              R7, 0, R1, R13, R0   # 0x1c1e
        SUB              R3, R7, R3, R0   # 0x1c22
        SHRI             R6, R6, 23   # 0x1c26
        SEL              R7, 1, R1, R13, R0   # 0x1c2a
        C_SUB            R6, R7   # 0x1c2e
        C_ADD            R3, R6   # 0x1c30
        SHRI             R6, R5, 23   # 0x1c32
        C_ADD            R3, R6   # 0x1c36
        MOVI             R8, 1   # 0x1c38
        SUB              R6, R8, R3, R0   # 0x1c3c
        SETP_LT_NP       P0, R0, R1, R6   # 0x1c40
        ST_PRED_LOCAL    1, 232   # 0x1c44
        MOV_P            R6, 0, R1, R0, R0   # 0x1c48
        FFMA_ACC_F0      R4, R0, R5   # 0x1c4c
        MOVI48           R0, 8388607   # 0x1c4e
        C_AND            R5, R0   # 0x1c54
        ADDI             R0, R6, -1   # 0x1c56
        SHL              R0, R8, R0, R0   # 0x1c5a
        SHL              R7, R8, R6, R0   # 0x1c5e
        ADDI             R7, R7, -1   # 0x1c62
        MOVI48           R1, 8388608   # 0x1c66
        OR               R8, R5, R1, R0   # 0x1c6c
        C_AND            R7, R8   # 0x1c70
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1c72
        ST_PRED_LOCAL    1, 236   # 0x1c76
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1c7a
        ST_PRED_LOCAL    1, 240   # 0x1c7e
        SHR              R0, R8, R6, R0   # 0x1c82
        ANDI             R6, R0, 1   # 0x1c86
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1c8a
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1c8e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1c92
        PAND             P0, 2, 0   # 0x1c96
        POR              P0, 1, 0   # 0x1c98
        LD_PRED_LOCAL    2, 236   # 0x1c9a
        PAND             P0, 1, 0   # 0x1c9e
        ADDI             R3, R3, -127   # 0x1ca0
        SHLI             R4, R3, 23   # 0x1ca4
        C_OR             R4, R5   # 0x1ca8
        LD_PRED_LOCAL    2, 232   # 0x1caa
        POR              P0, 1, 0   # 0x1cae
        MOVI48           R1, 1065353216   # 0x1cb0
        C_ADD            R4, R1   # 0x1cb6
        ADDI_P           R0, 0, R0, 1   # 0x1cb8
        LD_PRED_LOCAL    1, 232   # 0x1cbc
        MOV_P            R0, 0, R13, R0, R0   # 0x1cc0
        MOVI48           R1, 4294967169   # 0x1cc4
        SETP_LT_NP       P0, R0, R1, R3   # 0x1cca
        MOV_P            R0, 0, R4, R0, R0   # 0x1cce
        MOVI             R1, 127   # 0x1cd2
        SETP_LT_NP       P0, R0, R1, R3   # 0x1cd6
        MOVI48           R4, 2139095040   # 0x1cda
        MOV_P            R0, 0, R4, R0, R0   # 0x1ce0
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1ce4
        MOV_P            R0, 0, R13, R0, R0   # 0x1ce8
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1cec
        MOV_P            R0, 1, R13, R0, R0   # 0x1cf0
        LD_LOCAL         R1, 20   # 0x1cf4
        LD_LOCAL         R3, 48   # 0x1cf8
        C_XOR            R1, R3   # 0x1cfc
        MOVI48           R3, 2147483648   # 0x1cfe
        C_AND            R1, R3   # 0x1d04
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1d06
        MOV_P            R0, 1, R4, R0, R0   # 0x1d0a
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1d0e
        MOV_P            R0, 1, R4, R0, R0   # 0x1d12
        C_OR             R0, R1   # 0x1d16
        SEL              R1, 0, R11, R0, R0   # 0x1d18
        MOV_P            R0, 1, R1, R0, R0   # 0x1d1c
        OR               R1, R2, R14, R0   # 0x1d20
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x1d24
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x1d28
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1d2c
        MOV_P            R0, 2, R11, R0, R0   # 0x1d30
        MOV_P            R0, 1, R11, R0, R0   # 0x1d34
        MOV_P            R0, 0, R11, R0, R0   # 0x1d38
        MOVI             R1, 4   # 0x1d3c
        BRA              L1f6c   # 0x1d40
L1d44:  MOVI48           R0, 1082130432   # 0x1d44
        LD_LOCAL         R1, 24   # 0x1d4a
        FSUB             R8, R0, R1, R0   # 0x1d4e
        ST_LOCAL         R8, 48   # 0x1d52
        MOVI48           R0, 8388608   # 0x1d56
        LD_LOCAL         R14, 80   # 0x1d5c
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x1d60
        ST_PRED_LOCAL    1, 232   # 0x1d64
        MOVI48           R10, 8388608   # 0x1d68
        LD_LOCAL         R0, 136   # 0x1d6e
        SEL              R3, 0, R0, R14, R0   # 0x1d72
        MOVI48           R0, 8388607   # 0x1d76
        C_AND            R0, R3   # 0x1d7c
        MOVI48           R13, 8388607   # 0x1d7e
        MOVI48           R9, 1065353216   # 0x1d84
        OR               R5, R0, R9, R0   # 0x1d8a
        RCP_F32          R2, R5, R0, R0   # 0x1d8e
        FNEG_F0          R0, R5, R0, R0   # 0x1d92
        FFMA_F0          R4, R0, R2, R9   # 0x1d96
        FFMA_ACC_F0      R2, R2, R4   # 0x1d9a
        FABS_F0          R4, R8, R0, R0   # 0x1d9c
        MOVI48           R1, 1266679808   # 0x1da0
        C_FMUL           R4, R1   # 0x1da6
        FFMA_F0          R6, R0, R2, R9   # 0x1da8
        FFMA_F0          R7, R2, R6, R2   # 0x1dac
        AND              R2, R8, R11, R0   # 0x1db0
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x1db4
        SEL              R6, 1, R4, R2, R0   # 0x1db8
        AND              R4, R6, R13, R0   # 0x1dbc
        C_OR             R4, R9   # 0x1dc0
        FMUL             R8, R4, R7, R0   # 0x1dc2
        FFMA_F0          R9, R0, R8, R4   # 0x1dc6
        FFMA_F0          R7, R9, R7, R8   # 0x1dca
        ADDI             R8, R7, -1   # 0x1dce
        FSUB             R9, R7, R8, R0   # 0x1dd2
        MOVI48           R1, 1056964608   # 0x1dd6
        C_FMUL           R9, R1   # 0x1ddc
        FFMA_F0          R10, R0, R7, R4   # 0x1dde
        FFMA_F0          R5, R5, R9, R10   # 0x1de2
        ANDI             R9, R7, 1   # 0x1de6
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1dea
        SEL              R9, 2, R8, R7, R0   # 0x1dee
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x1df2
        SEL              R9, 0, R9, R7, R0   # 0x1df6
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x1dfa
        MOV_P            R9, 0, R8, R0, R0   # 0x1dfe
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1e02
        SEL              R5, 0, R9, R7, R0   # 0x1e06
        ADDI             R8, R7, 1   # 0x1e0a
        FSUB             R7, R8, R7, R0   # 0x1e0e
        C_FMUL           R7, R1   # 0x1e12
        SEL              R9, 2, R8, R5, R0   # 0x1e14
        FFMA_F0          R7, R0, R7, R10   # 0x1e18
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1e1c
        MOVI48           R11, 2147483647   # 0x1e20
        SEL              R9, 0, R9, R5, R0   # 0x1e26
        MOVI             R13, 0   # 0x1e2a
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x1e2e
        MOV_P            R9, 0, R8, R0, R0   # 0x1e32
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x1e36
        MOV_P            R5, 0, R9, R0, R0   # 0x1e3a
        SHRI             R3, R3, 23   # 0x1e3e
        MOVI             R1, 24   # 0x1e42
        LD_PRED_LOCAL    1, 232   # 0x1e46
        SEL              R7, 0, R1, R13, R0   # 0x1e4a
        SUB              R3, R7, R3, R0   # 0x1e4e
        SHRI             R6, R6, 23   # 0x1e52
        SEL              R7, 1, R1, R13, R0   # 0x1e56
        C_SUB            R6, R7   # 0x1e5a
        C_ADD            R3, R6   # 0x1e5c
        SHRI             R6, R5, 23   # 0x1e5e
        C_ADD            R3, R6   # 0x1e62
        MOVI             R8, 1   # 0x1e64
        SUB              R6, R8, R3, R0   # 0x1e68
        SETP_LT_NP       P0, R0, R1, R6   # 0x1e6c
        ST_PRED_LOCAL    1, 232   # 0x1e70
        MOV_P            R6, 0, R1, R0, R0   # 0x1e74
        FFMA_ACC_F0      R4, R0, R5   # 0x1e78
        MOVI48           R0, 8388607   # 0x1e7a
        C_AND            R5, R0   # 0x1e80
        ADDI             R0, R6, -1   # 0x1e82
        SHL              R0, R8, R0, R0   # 0x1e86
        SHL              R7, R8, R6, R0   # 0x1e8a
        ADDI             R7, R7, -1   # 0x1e8e
        MOVI48           R1, 8388608   # 0x1e92
        OR               R8, R5, R1, R0   # 0x1e98
        C_AND            R7, R8   # 0x1e9c
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1e9e
        ST_PRED_LOCAL    1, 236   # 0x1ea2
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1ea6
        ST_PRED_LOCAL    1, 240   # 0x1eaa
        SHR              R0, R8, R6, R0   # 0x1eae
        ANDI             R6, R0, 1   # 0x1eb2
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1eb6
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1eba
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x1ebe
        PAND             P0, 2, 0   # 0x1ec2
        POR              P0, 1, 0   # 0x1ec4
        LD_PRED_LOCAL    2, 236   # 0x1ec6
        PAND             P0, 1, 0   # 0x1eca
        ADDI             R3, R3, -127   # 0x1ecc
        SHLI             R4, R3, 23   # 0x1ed0
        C_OR             R4, R5   # 0x1ed4
        LD_PRED_LOCAL    2, 232   # 0x1ed6
        POR              P0, 1, 0   # 0x1eda
        MOVI48           R1, 1065353216   # 0x1edc
        C_ADD            R4, R1   # 0x1ee2
        ADDI_P           R0, 0, R0, 1   # 0x1ee4
        LD_PRED_LOCAL    1, 232   # 0x1ee8
        MOV_P            R0, 0, R13, R0, R0   # 0x1eec
        MOVI48           R1, 4294967169   # 0x1ef0
        SETP_LT_NP       P0, R0, R1, R3   # 0x1ef6
        MOV_P            R0, 0, R4, R0, R0   # 0x1efa
        MOVI             R1, 127   # 0x1efe
        SETP_LT_NP       P0, R0, R1, R3   # 0x1f02
        MOVI48           R4, 2139095040   # 0x1f06
        MOV_P            R0, 0, R4, R0, R0   # 0x1f0c
        SETP_EQ_NP       P0, R0, R14, R4   # 0x1f10
        MOV_P            R0, 0, R13, R0, R0   # 0x1f14
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1f18
        MOV_P            R0, 1, R13, R0, R0   # 0x1f1c
        LD_LOCAL         R1, 20   # 0x1f20
        LD_LOCAL         R3, 48   # 0x1f24
        C_XOR            R1, R3   # 0x1f28
        MOVI48           R3, 2147483648   # 0x1f2a
        C_AND            R1, R3   # 0x1f30
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x1f32
        MOV_P            R0, 1, R4, R0, R0   # 0x1f36
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1f3a
        MOV_P            R0, 1, R4, R0, R0   # 0x1f3e
        C_OR             R0, R1   # 0x1f42
        SEL              R1, 0, R11, R0, R0   # 0x1f44
        MOV_P            R0, 1, R1, R0, R0   # 0x1f48
        OR               R1, R2, R14, R0   # 0x1f4c
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x1f50
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x1f54
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1f58
        MOV_P            R0, 2, R11, R0, R0   # 0x1f5c
        MOV_P            R0, 1, R11, R0, R0   # 0x1f60
        MOV_P            R0, 0, R11, R0, R0   # 0x1f64
        MOVI             R1, 5   # 0x1f68
L1f6c:  LD_LOCAL         R2, 12   # 0x1f6c
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1f70
        LD_LOCAL         R2, 44   # 0x1f74
        BRA_PRED         4, L1f82   # 0x1f78
        ST_LOCAL         R0, 12   # 0x1f7c
        C_MOV            R2, R1   # 0x1f80
L1f82:  MOVI             R0, 2   # 0x1f82
        SETP_LT_NP       P0, R0, R0, R2   # 0x1f86
        LD_LOCAL         R5, 96   # 0x1f8a
        LD_LOCAL         R6, 100   # 0x1f8e
        LD_LOCAL         R4, 120   # 0x1f92
        LD_LOCAL         R9, 104   # 0x1f96
        LD_LOCAL         R8, 108   # 0x1f9a
        LD_LOCAL         R10, 112   # 0x1f9e
        BRA_PRED         0, L1fcc   # 0x1fa2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1fa6
        LD_LOCAL         R0, 20   # 0x1faa
        BRA_PRED         0, L2006   # 0x1fae
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x1fb2
        BRA_PRED         0, L2040   # 0x1fb6
        C_MOV            R7, R2   # 0x1fba
        SETP_EQ_NPI      P0, R0, R2, 2   # 0x1fbc
        BRA_PRED         4, L2086   # 0x1fc0
        MOVI48           R5, 1065353216   # 0x1fc4
        C_BRA            L2028   # 0x1fca
L1fcc:  SETP_EQ_NPI      P0, R0, R2, 3   # 0x1fcc
        LD_LOCAL         R0, 20   # 0x1fd0
        BRA_PRED         0, L2020   # 0x1fd4
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1fd8
        BRA_PRED         0, L2064   # 0x1fdc
        C_MOV            R7, R2   # 0x1fe0
        SETP_EQ_NPI      P0, R0, R2, 5   # 0x1fe2
        BRA_PRED         4, L2086   # 0x1fe6
        MOVI48           R6, 3212836864   # 0x1fea
        MOVI             R9, 0   # 0x1ff0
        MOVI             R8, 0   # 0x1ff4
        MOVI             R10, 0   # 0x1ff8
        MOVI             R4, 0   # 0x1ffc
        MOVI             R5, 0   # 0x2000
        C_BRA            L2086   # 0x2004
L2006:  C_MOV            R7, R2   # 0x2006
        MOVI             R5, 0   # 0x2008
        MOVI48           R4, 1065353216   # 0x200c
        MOVI48           R8, 1048576000   # 0x2012
        MOVI48           R9, 1061158912   # 0x2018
        C_BRA            L2058   # 0x201e
L2020:  C_MOV            R7, R2   # 0x2020
        MOVI48           R5, 3212836864   # 0x2022
L2028:  MOVI             R4, 0   # 0x2028
        MOVI48           R9, 1061158912   # 0x202c
        MOVI48           R8, 1061158912   # 0x2032
        MOVI48           R10, 1061158912   # 0x2038
        C_BRA            L205e   # 0x203e
L2040:  C_MOV            R7, R2   # 0x2040
        MOVI             R5, 0   # 0x2042
        MOVI48           R4, 3212836864   # 0x2046
        MOVI48           R8, 1061158912   # 0x204c
        MOVI48           R9, 1048576000   # 0x2052
L2058:  MOVI48           R10, 1048576000   # 0x2058
L205e:  MOVI             R6, 0   # 0x205e
        C_BRA            L2086   # 0x2062
L2064:  C_MOV            R7, R2   # 0x2064
        MOVI48           R6, 1065353216   # 0x2066
        MOVI             R4, 0   # 0x206c
        MOVI48           R9, 1061158912   # 0x2070
        MOVI48           R8, 1061158912   # 0x2076
        MOVI48           R10, 1061158912   # 0x207c
        MOVI             R5, 0   # 0x2082
L2086:  LD_LOCAL         R0, 24   # 0x2086
        LD_LOCAL         R2, 12   # 0x208a
        LD_LOCAL         R1, 20   # 0x208e
        FFMA_F0          R14, R1, R2, R0   # 0x2092
        LD_LOCAL         R0, 28   # 0x2096
        LD_LOCAL         R1, 40   # 0x209a
        FFMA_F0          R11, R1, R2, R0   # 0x209e
        LD_LOCAL         R0, 32   # 0x20a2
        LD_LOCAL         R1, 16   # 0x20a6
        FFMA_F0          R3, R1, R2, R0   # 0x20aa
        MOVI48           R0, 4294967295   # 0x20ae
        SETP_LT_NP       P0, R0, R0, R7   # 0x20b4
        ST_LOCAL         R12, 88   # 0x20b8
        ST_LOCAL         R3, 44   # 0x20bc
        ST_LOCAL         R11, 48   # 0x20c0
        ST_LOCAL         R14, 52   # 0x20c4
        BRA_PRED         4, L20f4   # 0x20c8
        MOVI             R2, 0   # 0x20cc
        MOVI             R0, 0   # 0x20d0
        MOVI             R3, 0   # 0x20d4
        MOVI             R12, 0   # 0x20d8
        MOVI48           R11, 2147483647   # 0x20dc
        C_MOV            R7, R9   # 0x20e2
        C_MOV            R9, R10   # 0x20e4
        C_MOV            R10, R4   # 0x20e6
        LD_LOCAL         R4, 20   # 0x20e8
        MOVI             R14, 0   # 0x20ec
        BRA              L23b6   # 0x20f0
L20f4:  MOVI             R0, 2   # 0x20f4
        LD_GLOBAL        R1, R0, 28   # 0x20f8
        LD_LOCAL         R0, 36   # 0x20fc
        ST_LOCAL         R0, 36   # 0x2100
        MULI             R2, R0, 40   # 0x2104
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x2108
        FSUB             R4, R14, R0, R0   # 0x210c
        ST_LOCAL         R4, 100   # 0x2110
        LD_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x2114
        FSUB             R5, R11, R0, R0   # 0x2118
        ST_LOCAL         R5, 96   # 0x211c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2120
        FSUB             R0, R3, R0, R0   # 0x2124
        ST_LOCAL         R0, 12   # 0x2128
        FMUL             R0, R0, R0, R0   # 0x212c
        FFMA_ACC_F0      R0, R5, R5   # 0x2130
        FFMA_ACC_F0      R0, R4, R4   # 0x2132
        MOVI48           R10, 1266679808   # 0x2134
        FMUL             R4, R0, R10, R0   # 0x213a
        MOVI48           R3, 8388608   # 0x213e
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x2144
        MOVI48           R11, 8388608   # 0x2148
        SEL              R4, 0, R4, R0, R0   # 0x214e
        MOVI             R3, 24   # 0x2152
        MOVI             R14, 0   # 0x2156
        SEL              R5, 0, R3, R14, R0   # 0x215a
        SHRI             R6, R4, 23   # 0x215e
        SUB              R5, R6, R5, R0   # 0x2162
        MOVI48           R3, 8388607   # 0x2166
        C_AND            R4, R3   # 0x216c
        MOVI48           R12, 8388607   # 0x216e
        ADDI             R5, R5, -127   # 0x2174
        ANDI             R6, R5, 1   # 0x2178
        SHLI             R6, R6, 23   # 0x217c
        C_OR             R4, R6   # 0x2180
        MOVI48           R3, 1065353216   # 0x2182
        C_ADD            R4, R3   # 0x2188
        RSQRT_F32        R6, R4, R0, R0   # 0x218a
        FMUL             R7, R4, R6, R0   # 0x218e
        MOVI48           R9, 1056964608   # 0x2192
        C_FMUL           R6, R9   # 0x2198
        FNEG_F0          R8, R7, R0, R0   # 0x219a
        FFMA_F0          R8, R8, R6, R9   # 0x219e
        FFMA_ACC_F0      R7, R7, R8   # 0x21a2
        FNEG_F0          R9, R7, R0, R0   # 0x21a4
        FFMA_ACC_F0      R4, R9, R7   # 0x21a8
        FFMA_ACC_F0      R6, R6, R8   # 0x21aa
        FFMA_F0          R4, R4, R6, R7   # 0x21ac
        ANDI             R5, R5, 1022   # 0x21b0
        SHLI             R5, R5, 22   # 0x21b4
        C_ADD            R4, R5   # 0x21b8
        MOVI48           R8, 2139095040   # 0x21ba
        SETP_EQ_NP       P0, R0, R0, R8   # 0x21c0
        MOV_P            R4, 0, R0, R0, R0   # 0x21c4
        MOVI48           R7, 2147483647   # 0x21c8
        AND              R5, R0, R7, R0   # 0x21ce
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x21d2
        MOV_P            R4, 0, R0, R0, R0   # 0x21d6
        SETP_LT_NPI      P0, R0, R0, 0   # 0x21da
        SEL              R0, 0, R7, R4, R0   # 0x21de
        SETP_NE_NPI      P0, R0, R5, 0   # 0x21e2
        MOV_P            R4, 0, R0, R0, R0   # 0x21e6
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x21ea
        MOV_P            R4, 0, R7, R0, R0   # 0x21ee
        AND              R5, R4, R7, R0   # 0x21f2
        FMUL             R0, R5, R10, R0   # 0x21f6
        SETP_LT_U_NP     P0, R0, R5, R11   # 0x21fa
        SEL              R6, 0, R0, R5, R0   # 0x21fe
        AND              R0, R6, R12, R0   # 0x2202
        OR               R7, R0, R3, R0   # 0x2206
        RCP_F32          R8, R7, R0, R0   # 0x220a
        FNEG_F0          R0, R7, R0, R0   # 0x220e
        FFMA_F0          R9, R0, R8, R3   # 0x2212
        FFMA_ACC_F0      R8, R8, R9   # 0x2216
        FFMA_F0          R9, R0, R8, R3   # 0x2218
        FFMA_ACC_F0      R8, R8, R9   # 0x221c
        FFMA_F0          R9, R0, R8, R3   # 0x221e
        FFMA_ACC_F0      R8, R9, R8   # 0x2222
        ADDI             R9, R8, -1   # 0x2224
        FSUB             R10, R8, R9, R0   # 0x2228
        MOVI48           R11, 1056964608   # 0x222c
        C_FMUL           R10, R11   # 0x2232
        MOVI48           R13, 1056964608   # 0x2234
        FFMA_F0          R11, R0, R8, R3   # 0x223a
        FFMA_F0          R7, R7, R10, R11   # 0x223e
        ANDI             R10, R8, 1   # 0x2242
        SETP_NE_NPI      P1, R0, R10, 0   # 0x2246
        SEL              R10, 1, R9, R8, R0   # 0x224a
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x224e
        SEL              R10, 2, R10, R8, R0   # 0x2252
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x2256
        MOV_P            R10, 2, R9, R0, R0   # 0x225a
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x225e
        SEL              R7, 2, R10, R8, R0   # 0x2262
        ADDI             R9, R8, 1   # 0x2266
        FSUB             R8, R9, R8, R0   # 0x226a
        C_FMUL           R8, R13   # 0x226e
        SEL              R10, 1, R9, R7, R0   # 0x2270
        FFMA_F0          R8, R0, R8, R11   # 0x2274
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x2278
        SEL              R10, 1, R10, R7, R0   # 0x227c
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x2280
        MOV_P            R10, 1, R9, R0, R0   # 0x2284
        SETP_LT_F_NP     P1, R0, R14, R11   # 0x2288
        MOV_P            R7, 1, R10, R0, R0   # 0x228c
        SHRI             R6, R6, 23   # 0x2290
        MOVI             R9, 24   # 0x2294
        SEL              R8, 0, R9, R14, R0   # 0x2298
        SUB              R6, R8, R6, R0   # 0x229c
        SHRI             R8, R7, 23   # 0x22a0
        C_ADD            R6, R8   # 0x22a4
        MOVI48           R8, 4294967170   # 0x22a6
        C_SUB            R8, R6   # 0x22ac
        SETP_LT_NP       P0, R0, R9, R8   # 0x22ae
        ST_PRED_LOCAL    1, 232   # 0x22b2
        MOVI             R9, 24   # 0x22b6
        MOV_P            R8, 0, R9, R0, R0   # 0x22ba
        FFMA_F0          R9, R0, R7, R3   # 0x22be
        MOVI48           R0, 8388607   # 0x22c2
        C_AND            R7, R0   # 0x22c8
        ADDI             R0, R8, -1   # 0x22ca
        MOVI             R11, 1   # 0x22ce
        SHL              R10, R11, R0, R0   # 0x22d2
        C_SHL            R11, R8   # 0x22d6
        MOVI48           R0, 8388608   # 0x22d8
        OR               R12, R7, R0, R0   # 0x22de
        SHR              R0, R12, R8, R0   # 0x22e2
        ADDI             R8, R11, -1   # 0x22e6
        C_AND            R8, R12   # 0x22ea
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x22ec
        ST_PRED_LOCAL    1, 236   # 0x22f0
        MOVI48           R11, 2147483647   # 0x22f4
        SETP_EQ_NP       P0, R0, R8, R10   # 0x22fa
        ST_PRED_LOCAL    1, 240   # 0x22fe
        SHLI             R8, R6, 23   # 0x2302
        C_OR             R7, R8   # 0x2306
        ANDI             R8, R0, 1   # 0x2308
        SETP_NE_NPI      P0, R0, R8, 0   # 0x230c
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x2310
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x2314
        PAND             P0, 2, 0   # 0x2318
        POR              P0, 1, 0   # 0x231a
        LD_PRED_LOCAL    2, 236   # 0x231c
        PAND             P0, 1, 0   # 0x2320
        C_ADD            R7, R3   # 0x2322
        LD_PRED_LOCAL    2, 232   # 0x2324
        POR              P0, 1, 0   # 0x2328
        ADDI_P           R0, 0, R0, 1   # 0x232a
        LD_PRED_LOCAL    1, 232   # 0x232e
        MOV_P            R0, 0, R14, R0, R0   # 0x2332
        MOVI48           R3, 4294967169   # 0x2336
        SETP_LT_NP       P0, R0, R3, R6   # 0x233c
        MOV_P            R0, 0, R7, R0, R0   # 0x2340
        MOVI             R3, 127   # 0x2344
        SETP_LT_NP       P0, R0, R3, R6   # 0x2348
        MOVI48           R3, 2139095040   # 0x234c
        MOV_P            R0, 0, R3, R0, R0   # 0x2352
        SETP_EQ_NP       P0, R0, R5, R3   # 0x2356
        MOV_P            R0, 0, R14, R0, R0   # 0x235a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x235e
        LD_LOCAL         R6, 100   # 0x2362
        MOV_P            R0, 0, R3, R0, R0   # 0x2366
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x236a
        LD_LOCAL         R5, 96   # 0x236e
        MOVI48           R3, 2147483648   # 0x2372
        C_AND            R4, R3   # 0x2378
        OR               R10, R0, R4, R0   # 0x237a
        MOV_P            R10, 0, R11, R0, R0   # 0x237e
        LD_LOCAL         R0, 36   # 0x2382
        C_SHLI           R0, 2   # 0x2386
        ADDI             R4, R0, 2560   # 0x2388
        LD_GLOBAL_IDX    R12, R1, R2, 0, 36   # 0x238c
        LD_GLOBAL_IDX    R3, R1, R2, 0, 32   # 0x2390
        LD_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x2394
        LD_GLOBAL_IDX    R9, R1, R2, 0, 24   # 0x2398
        LD_GLOBAL_IDX    R8, R1, R2, 0, 20   # 0x239c
        LD_GLOBAL_IDX    R7, R1, R2, 0, 16   # 0x23a0
        LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x23a4
        LD_LOCAL         R4, 20   # 0x23a8
        C_FMUL           R6, R10   # 0x23ac
        C_FMUL           R5, R10   # 0x23ae
        LD_LOCAL         R1, 12   # 0x23b0
        C_FMUL           R10, R1   # 0x23b4
L23b6:  LD_LOCAL         R1, 152   # 0x23b6
        C_FMUL           R3, R1   # 0x23ba
        LD_LOCAL         R1, 156   # 0x23bc
        FMUL             R1, R1, R0, R0   # 0x23c0
        ST_LOCAL         R1, 12   # 0x23c4
        LD_LOCAL         R1, 148   # 0x23c8
        C_FMUL           R12, R1   # 0x23cc
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x23ce
        MOVI             R14, 2   # 0x23d2
        ST_LOCAL         R5, 96   # 0x23d6
        ST_LOCAL         R6, 100   # 0x23da
        ST_LOCAL         R10, 120   # 0x23de
        BRA_PRED         0, L2dd2   # 0x23e2
        LD_LOCAL         R0, 16   # 0x23e6
        FMUL             R0, R0, R10, R0   # 0x23ea
        LD_LOCAL         R1, 40   # 0x23ee
        FFMA_ACC_F0      R0, R5, R1   # 0x23f2
        FFMA_F0          R1, R6, R4, R0   # 0x23f4
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x23f8
        FNEG_F0          R0, R6, R0, R0   # 0x23fc
        MOV_P            R0, 0, R6, R0, R0   # 0x2400
        ST_LOCAL         R0, 60   # 0x2404
        FNEG_F0          R0, R5, R0, R0   # 0x2408
        MOV_P            R0, 0, R5, R0, R0   # 0x240c
        ST_LOCAL         R0, 56   # 0x2410
        FNEG_F0          R0, R10, R0, R0   # 0x2414
        MOV_P            R0, 0, R10, R0, R0   # 0x2418
        ST_LOCAL         R0, 36   # 0x241c
        LD_LOCAL         R0, 116   # 0x2420
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x2424
        ST_LOCAL         R3, 64   # 0x2428
        BRA_PRED         0, L2662   # 0x242c
        SETP_LT_F_NP     P0, R0, R9, R8   # 0x2430
        SEL              R3, 0, R8, R9, R0   # 0x2434
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x2438
        SEL              R0, 0, R7, R3, R0   # 0x243c
        SETP_LT_F_NP     P0, R0, R8, R7   # 0x2440
        MOV_P            R3, 0, R0, R0, R0   # 0x2444
        LD_LOCAL         R4, 160   # 0x2448
        SHLI             R0, R4, 13   # 0x244c
        C_XOR            R0, R4   # 0x2450
        SHRI             R4, R0, 17   # 0x2452
        C_XOR            R0, R4   # 0x2456
        SHLI             R4, R0, 5   # 0x2458
        C_XOR            R0, R4   # 0x245c
        ST_LOCAL         R0, 160   # 0x245e
        SHRI             R0, R0, 8   # 0x2462
        CVT_F32_U32      R4, R0, R0, R0   # 0x2466
        MOVI48           R0, 864026624   # 0x246a
        C_FMUL           R4, R0   # 0x2470
        SETP_LE_F_NP     P0, R0, R3, R4   # 0x2472
        BRA_PRED         0, L2652   # 0x2476
        FABS_F0          R0, R3, R0, R0   # 0x247a
        MOVI48           R5, 1266679808   # 0x247e
        C_FMUL           R0, R5   # 0x2484
        AND              R6, R3, R11, R0   # 0x2486
        MOVI48           R5, 8388608   # 0x248a
        ST_LOCAL         R7, 104   # 0x2490
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x2494
        SEL              R7, 0, R0, R6, R0   # 0x2498
        MOVI48           R0, 8388607   # 0x249c
        C_AND            R0, R7   # 0x24a2
        MOVI48           R5, 1065353216   # 0x24a4
        ST_LOCAL         R8, 108   # 0x24aa
        OR               R8, R0, R5, R0   # 0x24ae
        ST_LOCAL         R9, 112   # 0x24b2
        RCP_F32          R9, R8, R0, R0   # 0x24b6
        FNEG_F0          R0, R8, R0, R0   # 0x24ba
        FFMA_F0          R10, R0, R9, R5   # 0x24be
        FFMA_ACC_F0      R9, R9, R10   # 0x24c2
        FFMA_F0          R10, R0, R9, R5   # 0x24c4
        FFMA_ACC_F0      R9, R9, R10   # 0x24c8
        FFMA_F0          R10, R0, R9, R5   # 0x24ca
        FFMA_ACC_F0      R9, R10, R9   # 0x24ce
        ADDI             R10, R9, -1   # 0x24d0
        FSUB             R11, R9, R10, R0   # 0x24d4
        MOVI48           R14, 1056964608   # 0x24d8
        C_FMUL           R11, R14   # 0x24de
        ST_LOCAL         R12, 68   # 0x24e0
        FFMA_F0          R12, R0, R9, R5   # 0x24e4
        FFMA_F0          R8, R8, R11, R12   # 0x24e8
        ANDI             R11, R9, 1   # 0x24ec
        SETP_NE_NPI      P1, R0, R11, 0   # 0x24f0
        SEL              R11, 1, R10, R9, R0   # 0x24f4
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x24f8
        SEL              R11, 2, R11, R9, R0   # 0x24fc
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x2500
        MOV_P            R11, 2, R10, R0, R0   # 0x2504
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x2508
        SEL              R8, 2, R11, R9, R0   # 0x250c
        ADDI             R10, R9, 1   # 0x2510
        FSUB             R9, R10, R9, R0   # 0x2514
        C_FMUL           R9, R14   # 0x2518
        SEL              R11, 1, R10, R8, R0   # 0x251a
        FFMA_F0          R9, R0, R9, R12   # 0x251e
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x2522
        SEL              R11, 1, R11, R8, R0   # 0x2526
        MOVI             R13, 0   # 0x252a
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x252e
        MOV_P            R11, 1, R10, R0, R0   # 0x2532
        MOVI             R9, 0   # 0x2536
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x253a
        MOV_P            R8, 1, R11, R0, R0   # 0x253e
        SHRI             R7, R7, 23   # 0x2542
        MOVI             R14, 0   # 0x2546
        MOVI             R11, 24   # 0x254a
        SEL              R9, 0, R11, R14, R0   # 0x254e
        SUB              R7, R9, R7, R0   # 0x2552
        SHRI             R9, R8, 23   # 0x2556
        C_ADD            R7, R9   # 0x255a
        MOVI48           R9, 4294967170   # 0x255c
        C_SUB            R9, R7   # 0x2562
        SETP_LT_NP       P0, R0, R11, R9   # 0x2564
        ST_PRED_LOCAL    1, 232   # 0x2568
        MOV_P            R9, 0, R11, R0, R0   # 0x256c
        FFMA_F0          R10, R0, R8, R5   # 0x2570
        MOVI48           R0, 8388607   # 0x2574
        C_AND            R8, R0   # 0x257a
        ADDI             R0, R9, -1   # 0x257c
        MOVI             R12, 1   # 0x2580
        SHL              R11, R12, R0, R0   # 0x2584
        C_SHL            R12, R9   # 0x2588
        MOVI48           R0, 8388608   # 0x258a
        OR               R13, R8, R0, R0   # 0x2590
        SHR              R0, R13, R9, R0   # 0x2594
        ADDI             R9, R12, -1   # 0x2598
        C_AND            R9, R13   # 0x259c
        MOVI             R13, 0   # 0x259e
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x25a2
        ST_PRED_LOCAL    1, 236   # 0x25a6
        LD_LOCAL         R12, 68   # 0x25aa
        SETP_EQ_NP       P0, R0, R9, R11   # 0x25ae
        ST_PRED_LOCAL    1, 240   # 0x25b2
        MOVI48           R11, 2147483647   # 0x25b6
        SHLI             R9, R7, 23   # 0x25bc
        C_OR             R8, R9   # 0x25c0
        ANDI             R9, R0, 1   # 0x25c2
        SETP_NE_NPI      P0, R0, R9, 0   # 0x25c6
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x25ca
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x25ce
        LD_LOCAL         R10, 120   # 0x25d2
        PAND             P0, 2, 0   # 0x25d6
        POR              P0, 1, 0   # 0x25d8
        LD_PRED_LOCAL    2, 236   # 0x25da
        PAND             P0, 1, 0   # 0x25de
        C_ADD            R8, R5   # 0x25e0
        LD_PRED_LOCAL    2, 232   # 0x25e2
        POR              P0, 1, 0   # 0x25e6
        ADDI_P           R0, 0, R0, 1   # 0x25e8
        LD_PRED_LOCAL    1, 232   # 0x25ec
        MOV_P            R0, 0, R14, R0, R0   # 0x25f0
        MOVI48           R5, 4294967169   # 0x25f4
        SETP_LT_NP       P0, R0, R5, R7   # 0x25fa
        LD_LOCAL         R9, 112   # 0x25fe
        MOV_P            R0, 0, R8, R0, R0   # 0x2602
        LD_LOCAL         R8, 108   # 0x2606
        MOVI             R5, 127   # 0x260a
        SETP_LT_NP       P0, R0, R5, R7   # 0x260e
        MOVI48           R5, 2139095040   # 0x2612
        MOV_P            R0, 0, R5, R0, R0   # 0x2618
        SETP_EQ_NP       P0, R0, R6, R5   # 0x261c
        MOV_P            R0, 0, R14, R0, R0   # 0x2620
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2624
        LD_LOCAL         R7, 104   # 0x2628
        MOV_P            R0, 0, R5, R0, R0   # 0x262c
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x2630
        MOVI48           R5, 2147483648   # 0x2634
        AND              R6, R3, R5, R0   # 0x263a
        LD_LOCAL         R5, 96   # 0x263e
        C_OR             R0, R6   # 0x2642
        LD_LOCAL         R6, 100   # 0x2644
        MOV_P            R0, 0, R11, R0, R0   # 0x2648
        C_FMUL           R7, R0   # 0x264c
        C_FMUL           R8, R0   # 0x264e
        C_FMUL           R9, R0   # 0x2650
L2652:  SETP_LE_F_NP     P0, R0, R3, R4   # 0x2652
        LD_LOCAL         R4, 20   # 0x2656
        LD_LOCAL         R3, 64   # 0x265a
        BRA_PRED         0, L2dd2   # 0x265e
L2662:  LD_LOCAL         R0, 148   # 0x2662
        C_FMUL           R0, R9   # 0x2666
        ST_LOCAL         R0, 148   # 0x2668
        LD_LOCAL         R0, 152   # 0x266c
        C_FMUL           R0, R8   # 0x2670
        ST_LOCAL         R0, 152   # 0x2672
        LD_LOCAL         R0, 156   # 0x2676
        C_FMUL           R0, R7   # 0x267a
        ST_LOCAL         R0, 156   # 0x267c
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x2680
        BRA_PRED         0, L2d78   # 0x2684
        ST_LOCAL         R12, 68   # 0x2688
        SETP_NE_NPI      P0, R0, R2, 0   # 0x268c
        LD_LOCAL         R12, 16   # 0x2690
        LD_LOCAL         R14, 36   # 0x2694
        ST_LOCAL         R7, 104   # 0x2698
        BRA_PRED         0, L2de6   # 0x269c
        ST_LOCAL         R9, 112   # 0x26a0
        ST_LOCAL         R8, 108   # 0x26a4
        MOVI48           R4, 1266679808   # 0x26a8
        MOVI48           R5, 1065353216   # 0x26ae
        MOVI48           R6, 864026624   # 0x26b4
        MOVI48           R7, 3212836864   # 0x26ba
        LD_LOCAL         R8, 160   # 0x26c0
        LD_LOCAL         R11, 60   # 0x26c4
L26c8:  SHLI             R0, R8, 13   # 0x26c8
        C_XOR            R0, R8   # 0x26cc
        SHRI             R1, R0, 17   # 0x26ce
        C_XOR            R0, R1   # 0x26d2
        SHLI             R1, R0, 5   # 0x26d4
        C_XOR            R1, R0   # 0x26d8
        SHLI             R0, R1, 13   # 0x26da
        C_XOR            R0, R1   # 0x26de
        SHRI             R2, R0, 17   # 0x26e0
        C_XOR            R0, R2   # 0x26e4
        SHLI             R2, R0, 5   # 0x26e6
        XOR              R8, R2, R0, R0   # 0x26ea
        C_SHRI           R1, 8   # 0x26ee
        SHRI             R0, R8, 8   # 0x26f0
        CVT_F32_U32      R0, R0, R0, R0   # 0x26f4
        CVT_F32_U32      R1, R1, R0, R0   # 0x26f8
        C_FMUL           R0, R6   # 0x26fc
        C_FMUL           R1, R6   # 0x26fe
        C_FADD           R0, R0   # 0x2700
        C_FADD           R1, R1   # 0x2702
        C_FADD           R0, R7   # 0x2704
        C_FADD           R1, R7   # 0x2706
        FMUL             R2, R0, R0, R0   # 0x2708
        FFMA_ACC_F0      R2, R1, R1   # 0x270c
        SETP_LE_F_NP     P0, R0, R5, R2   # 0x270e
        BRA_PRED         0, L26c8   # 0x2712
        ST_LOCAL         R8, 160   # 0x2716
        FSUB             R8, R5, R2, R0   # 0x271a
        FMUL             R2, R8, R4, R0   # 0x271e
        MOVI48           R3, 8388608   # 0x2722
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2728
        SEL              R2, 0, R2, R8, R0   # 0x272c
        MOVI48           R12, 1266679808   # 0x2730
        MOVI             R14, 0   # 0x2736
        MOVI             R13, 24   # 0x273a
        SEL              R3, 0, R13, R14, R0   # 0x273e
        SHRI             R4, R2, 23   # 0x2742
        SUB              R3, R4, R3, R0   # 0x2746
        MOVI48           R4, 8388607   # 0x274a
        C_AND            R2, R4   # 0x2750
        ADDI             R6, R3, -127   # 0x2752
        ANDI             R3, R6, 1   # 0x2756
        SHLI             R3, R3, 23   # 0x275a
        C_OR             R2, R3   # 0x275e
        C_ADD            R2, R5   # 0x2760
        RSQRT_F32        R3, R2, R0, R0   # 0x2762
        FMUL             R4, R2, R3, R0   # 0x2766
        MOVI48           R9, 1056964608   # 0x276a
        C_FMUL           R3, R9   # 0x2770
        FNEG_F0          R7, R4, R0, R0   # 0x2772
        FFMA_F0          R7, R7, R3, R9   # 0x2776
        FFMA_ACC_F0      R4, R4, R7   # 0x277a
        FNEG_F0          R9, R4, R0, R0   # 0x277c
        FFMA_ACC_F0      R2, R9, R4   # 0x2780
        FFMA_ACC_F0      R3, R3, R7   # 0x2782
        FFMA_F0          R2, R2, R3, R4   # 0x2784
        ST_LOCAL         R2, 24   # 0x2788
        FABS_F0          R2, R10, R0, R0   # 0x278c
        MOVI48           R3, 1036831949   # 0x2790
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x2796
        MOVI             R7, 0   # 0x279a
        SEL              R3, 0, R7, R5, R0   # 0x279e
        SEL              R4, 0, R5, R7, R0   # 0x27a2
        LD_LOCAL         R5, 36   # 0x27a6
        FMUL             R2, R4, R5, R0   # 0x27aa
        LD_LOCAL         R10, 56   # 0x27ae
        FMUL             R9, R3, R10, R0   # 0x27b2
        FSUB             R2, R9, R2, R0   # 0x27b6
        ST_LOCAL         R2, 20   # 0x27ba
        C_FMUL           R3, R11   # 0x27be
        FMUL             R9, R5, R7, R0   # 0x27c0
        FSUB             R3, R9, R3, R0   # 0x27c4
        C_FMUL           R4, R11   # 0x27c8
        FMUL             R9, R10, R7, R0   # 0x27ca
        FSUB             R4, R4, R9, R0   # 0x27ce
        ST_LOCAL         R4, 16   # 0x27d2
        FMUL             R9, R4, R4, R0   # 0x27d6
        FFMA_ACC_F0      R9, R3, R3   # 0x27da
        FFMA_ACC_F0      R9, R2, R2   # 0x27dc
        FMUL             R10, R9, R12, R0   # 0x27de
        MOVI48           R2, 1065353216   # 0x27e2
        MOVI48           R4, 8388608   # 0x27e8
        SETP_LT_U_NP     P0, R0, R9, R4   # 0x27ee
        SEL              R10, 0, R10, R9, R0   # 0x27f2
        SEL              R11, 0, R13, R14, R0   # 0x27f6
        SHRI             R12, R10, 23   # 0x27fa
        SUB              R11, R12, R11, R0   # 0x27fe
        MOVI48           R4, 8388607   # 0x2802
        AND              R12, R10, R4, R0   # 0x2808
        ADDI             R10, R11, -127   # 0x280c
        ANDI             R11, R10, 1   # 0x2810
        SHLI             R11, R11, 23   # 0x2814
        C_OR             R11, R12   # 0x2818
        C_ADD            R11, R2   # 0x281a
        RSQRT_F32        R12, R11, R0, R0   # 0x281c
        FMUL             R13, R11, R12, R0   # 0x2820
        MOVI48           R2, 1056964608   # 0x2824
        C_FMUL           R12, R2   # 0x282a
        FNEG_F0          R4, R13, R0, R0   # 0x282c
        FFMA_F0          R4, R4, R12, R2   # 0x2830
        FFMA_ACC_F0      R13, R13, R4   # 0x2834
        FNEG_F0          R5, R13, R0, R0   # 0x2836
        FFMA_F0          R5, R5, R13, R11   # 0x283a
        FFMA_F0          R4, R12, R4, R12   # 0x283e
        FFMA_F0          R4, R5, R4, R13   # 0x2842
        ANDI             R5, R6, 1022   # 0x2846
        SHLI             R5, R5, 22   # 0x284a
        LD_LOCAL         R2, 24   # 0x284e
        ADD              R6, R2, R5, R0   # 0x2852
        MOVI48           R7, 2139095040   # 0x2856
        SETP_EQ_NP       P0, R0, R8, R7   # 0x285c
        MOV_P            R6, 0, R8, R0, R0   # 0x2860
        MOVI48           R2, 2147483647   # 0x2864
        AND              R11, R8, R2, R0   # 0x286a
        ST_LOCAL         R11, 40   # 0x286e
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2872
        MOV_P            R6, 0, R8, R0, R0   # 0x2876
        SETP_LT_NPI      P0, R0, R8, 0   # 0x287a
        SEL              R5, 0, R2, R6, R0   # 0x287e
        SETP_NE_NPI      P0, R0, R11, 0   # 0x2882
        MOV_P            R6, 0, R5, R0, R0   # 0x2886
        ANDI             R5, R10, 1022   # 0x288a
        SHLI             R5, R5, 22   # 0x288e
        ADD              R8, R4, R5, R0   # 0x2892
        SETP_EQ_NP       P0, R0, R9, R7   # 0x2896
        MOV_P            R8, 0, R9, R0, R0   # 0x289a
        AND              R4, R9, R2, R0   # 0x289e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x28a2
        MOV_P            R8, 0, R9, R0, R0   # 0x28a6
        SETP_LT_NPI      P0, R0, R9, 0   # 0x28aa
        SEL              R5, 0, R2, R8, R0   # 0x28ae
        SETP_NE_NPI      P0, R0, R4, 0   # 0x28b2
        MOV_P            R8, 0, R5, R0, R0   # 0x28b6
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x28ba
        MOV_P            R8, 0, R2, R0, R0   # 0x28be
        AND              R9, R8, R2, R0   # 0x28c2
        MOVI48           R2, 1266679808   # 0x28c6
        FMUL             R4, R9, R2, R0   # 0x28cc
        MOVI48           R2, 8388608   # 0x28d0
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x28d6
        SEL              R11, 0, R4, R9, R0   # 0x28da
        MOVI48           R2, 8388607   # 0x28de
        AND              R4, R11, R2, R0   # 0x28e4
        MOVI48           R2, 1065353216   # 0x28e8
        C_OR             R4, R2   # 0x28ee
        RCP_F32          R5, R4, R0, R0   # 0x28f0
        FNEG_F0          R10, R4, R0, R0   # 0x28f4
        FFMA_F0          R12, R10, R5, R2   # 0x28f8
        FFMA_ACC_F0      R5, R5, R12   # 0x28fc
        FFMA_F0          R12, R10, R5, R2   # 0x28fe
        FFMA_ACC_F0      R5, R5, R12   # 0x2902
        FFMA_F0          R12, R10, R5, R2   # 0x2904
        FFMA_ACC_F0      R5, R12, R5   # 0x2908
        ADDI             R12, R5, -1   # 0x290a
        FSUB             R13, R5, R12, R0   # 0x290e
        MOVI48           R7, 1056964608   # 0x2912
        C_FMUL           R13, R7   # 0x2918
        FFMA_ACC_F0      R2, R10, R5   # 0x291a
        FFMA_F0          R4, R4, R13, R2   # 0x291c
        ANDI             R13, R5, 1   # 0x2920
        SETP_NE_NPI      P1, R0, R13, 0   # 0x2924
        SEL              R13, 1, R12, R5, R0   # 0x2928
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x292c
        SEL              R7, 2, R13, R5, R0   # 0x2930
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x2934
        MOV_P            R7, 2, R12, R0, R0   # 0x2938
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x293c
        SEL              R4, 2, R7, R5, R0   # 0x2940
        ADDI             R7, R5, 1   # 0x2944
        FSUB             R5, R7, R5, R0   # 0x2948
        SEL              R12, 1, R7, R4, R0   # 0x294c
        MOVI48           R13, 1056964608   # 0x2950
        C_FMUL           R5, R13   # 0x2956
        FFMA_F0          R5, R10, R5, R2   # 0x2958
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x295c
        MOVI             R13, 0   # 0x2960
        SEL              R12, 1, R12, R4, R0   # 0x2964
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x2968
        MOV_P            R12, 1, R7, R0, R0   # 0x296c
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x2970
        MOV_P            R4, 1, R12, R0, R0   # 0x2974
        SHRI             R2, R11, 23   # 0x2978
        MOVI             R7, 24   # 0x297c
        SEL              R5, 0, R7, R14, R0   # 0x2980
        SUB              R2, R5, R2, R0   # 0x2984
        SHRI             R5, R4, 23   # 0x2988
        ADD              R11, R5, R2, R0   # 0x298c
        MOVI48           R2, 4294967170   # 0x2990
        C_SUB            R2, R11   # 0x2996
        SETP_LT_NP       P0, R0, R7, R2   # 0x2998
        ST_PRED_LOCAL    1, 232   # 0x299c
        MOV_P            R2, 0, R7, R0, R0   # 0x29a0
        MOVI             R12, 1   # 0x29a4
        SHL              R5, R12, R2, R0   # 0x29a8
        ADDI             R5, R5, -1   # 0x29ac
        MOVI48           R13, 1065353216   # 0x29b0
        FFMA_F0          R7, R10, R4, R13   # 0x29b6
        MOVI48           R10, 8388607   # 0x29ba
        C_AND            R4, R10   # 0x29c0
        MOVI48           R10, 8388608   # 0x29c2
        C_OR             R10, R4   # 0x29c8
        C_AND            R5, R10   # 0x29ca
        C_SHR            R10, R2   # 0x29cc
        ADDI             R2, R2, -1   # 0x29ce
        SHL              R2, R12, R2, R0   # 0x29d2
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x29d6
        ST_PRED_LOCAL    1, 236   # 0x29da
        SETP_EQ_NP       P2, R0, R5, R2   # 0x29de
        SHLI             R2, R11, 23   # 0x29e2
        C_OR             R2, R4   # 0x29e6
        ANDI             R4, R10, 1   # 0x29e8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x29ec
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x29f0
        PAND             P0, 1, 0   # 0x29f4
        MOVI             R4, 0   # 0x29f6
        SETP_LT_F_NP     P1, R0, R4, R7   # 0x29fa
        POR              P0, 1, 0   # 0x29fe
        PAND             P0, 2, 0   # 0x2a00
        LD_PRED_LOCAL    2, 232   # 0x2a02
        POR              P0, 1, 0   # 0x2a06
        ADDI_P           R10, 0, R10, 1   # 0x2a08
        LD_PRED_LOCAL    1, 232   # 0x2a0c
        MOV_P            R10, 0, R14, R0, R0   # 0x2a10
        C_ADD            R2, R13   # 0x2a14
        MOVI48           R4, 4294967169   # 0x2a16
        SETP_LT_NP       P0, R0, R4, R11   # 0x2a1c
        MOV_P            R10, 0, R2, R0, R0   # 0x2a20
        MOVI             R2, 127   # 0x2a24
        SETP_LT_NP       P0, R0, R2, R11   # 0x2a28
        MOVI48           R11, 2147483647   # 0x2a2c
        MOVI48           R4, 2139095040   # 0x2a32
        MOV_P            R10, 0, R4, R0, R0   # 0x2a38
        SETP_EQ_NP       P0, R0, R9, R4   # 0x2a3c
        MOV_P            R10, 0, R14, R0, R0   # 0x2a40
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2a44
        MOV_P            R10, 0, R4, R0, R0   # 0x2a48
        MOVI48           R2, 2147483648   # 0x2a4c
        C_AND            R2, R8   # 0x2a52
        C_OR             R2, R10   # 0x2a54
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x2a56
        MOV_P            R2, 0, R11, R0, R0   # 0x2a5a
        LD_LOCAL         R12, 20   # 0x2a5e
        C_FMUL           R12, R2   # 0x2a62
        C_FMUL           R3, R2   # 0x2a64
        LD_LOCAL         R4, 16   # 0x2a66
        C_FMUL           R2, R4   # 0x2a6a
        LD_LOCAL         R10, 56   # 0x2a6c
        FMUL             R4, R10, R2, R0   # 0x2a70
        LD_LOCAL         R7, 36   # 0x2a74
        FMUL             R5, R7, R3, R0   # 0x2a78
        FSUB             R4, R5, R4, R0   # 0x2a7c
        FMUL             R5, R7, R12, R0   # 0x2a80
        C_MOV            R9, R7   # 0x2a84
        LD_LOCAL         R8, 60   # 0x2a86
        FMUL             R7, R8, R2, R0   # 0x2a8a
        FSUB             R5, R7, R5, R0   # 0x2a8e
        FMUL             R7, R8, R3, R0   # 0x2a92
        C_MOV            R13, R8   # 0x2a96
        FMUL             R8, R10, R12, R0   # 0x2a98
        FSUB             R7, R8, R7, R0   # 0x2a9c
        C_FMUL           R12, R1   # 0x2aa0
        C_FMUL           R3, R1   # 0x2aa2
        C_FMUL           R2, R1   # 0x2aa4
        FFMA_F0          R1, R7, R0, R2   # 0x2aa6
        FFMA_F0          R2, R5, R0, R3   # 0x2aaa
        FFMA_F0          R0, R4, R0, R12   # 0x2aae
        MOVI48           R3, 953267991   # 0x2ab2
        LD_LOCAL         R4, 52   # 0x2ab8
        FFMA_ACC_F0      R4, R13, R3   # 0x2abc
        ST_LOCAL         R4, 24   # 0x2abe
        LD_LOCAL         R4, 48   # 0x2ac2
        FFMA_ACC_F0      R4, R10, R3   # 0x2ac6
        ST_LOCAL         R4, 28   # 0x2ac8
        LD_LOCAL         R4, 44   # 0x2acc
        FFMA_F0          R3, R9, R3, R4   # 0x2ad0
        ST_LOCAL         R3, 32   # 0x2ad4
        LD_LOCAL         R3, 40   # 0x2ad8
        MOVI48           R4, 2139095040   # 0x2adc
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2ae2
        MOV_P            R6, 0, R11, R0, R0   # 0x2ae6
        FFMA_F0          R3, R13, R6, R0   # 0x2aea
        ST_LOCAL         R3, 20   # 0x2aee
        FFMA_F0          R12, R10, R6, R2   # 0x2af2
        FFMA_F0          R0, R9, R6, R1   # 0x2af6
        ST_LOCAL         R0, 16   # 0x2afa
        FMUL             R0, R0, R0, R0   # 0x2afe
        FFMA_ACC_F0      R0, R12, R12   # 0x2b02
        FFMA_ACC_F0      R0, R3, R3   # 0x2b04
        MOVI48           R10, 1266679808   # 0x2b06
        FMUL             R2, R0, R10, R0   # 0x2b0c
        MOVI48           R8, 8388608   # 0x2b10
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x2b16
        SEL              R2, 0, R2, R0, R0   # 0x2b1a
        MOVI             R1, 24   # 0x2b1e
        SEL              R3, 0, R1, R14, R0   # 0x2b22
        SHRI             R4, R2, 23   # 0x2b26
        SUB              R3, R4, R3, R0   # 0x2b2a
        MOVI48           R9, 8388607   # 0x2b2e
        C_AND            R2, R9   # 0x2b34
        ADDI             R3, R3, -127   # 0x2b36
        ANDI             R4, R3, 1   # 0x2b3a
        SHLI             R4, R4, 23   # 0x2b3e
        C_OR             R2, R4   # 0x2b42
        MOVI48           R1, 1065353216   # 0x2b44
        C_ADD            R2, R1   # 0x2b4a
        RSQRT_F32        R4, R2, R0, R0   # 0x2b4c
        FMUL             R5, R2, R4, R0   # 0x2b50
        MOVI48           R1, 1056964608   # 0x2b54
        C_FMUL           R4, R1   # 0x2b5a
        FNEG_F0          R6, R5, R0, R0   # 0x2b5c
        FFMA_F0          R6, R6, R4, R1   # 0x2b60
        MOVI48           R13, 1056964608   # 0x2b64
        FFMA_ACC_F0      R5, R5, R6   # 0x2b6a
        FNEG_F0          R7, R5, R0, R0   # 0x2b6c
        FFMA_ACC_F0      R2, R7, R5   # 0x2b70
        FFMA_ACC_F0      R4, R4, R6   # 0x2b72
        FFMA_F0          R2, R2, R4, R5   # 0x2b74
        ANDI             R3, R3, 1022   # 0x2b78
        SHLI             R3, R3, 22   # 0x2b7c
        C_ADD            R2, R3   # 0x2b80
        MOVI48           R1, 2139095040   # 0x2b82
        SETP_EQ_NP       P0, R0, R0, R1   # 0x2b88
        MOV_P            R2, 0, R0, R0, R0   # 0x2b8c
        AND              R3, R0, R11, R0   # 0x2b90
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2b94
        MOV_P            R2, 0, R0, R0, R0   # 0x2b98
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b9c
        SEL              R0, 0, R11, R2, R0   # 0x2ba0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2ba4
        MOV_P            R2, 0, R0, R0, R0   # 0x2ba8
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2bac
        MOV_P            R2, 0, R11, R0, R0   # 0x2bb0
        AND              R3, R2, R11, R0   # 0x2bb4
        FMUL             R0, R3, R10, R0   # 0x2bb8
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x2bbc
        SEL              R4, 0, R0, R3, R0   # 0x2bc0
        AND              R0, R4, R9, R0   # 0x2bc4
        MOVI48           R1, 1065353216   # 0x2bc8
        OR               R5, R0, R1, R0   # 0x2bce
        RCP_F32          R6, R5, R0, R0   # 0x2bd2
        FNEG_F0          R0, R5, R0, R0   # 0x2bd6
        FFMA_F0          R7, R0, R6, R1   # 0x2bda
        FFMA_ACC_F0      R6, R6, R7   # 0x2bde
        FFMA_F0          R7, R0, R6, R1   # 0x2be0
        FFMA_ACC_F0      R6, R6, R7   # 0x2be4
        FFMA_F0          R7, R0, R6, R1   # 0x2be6
        FFMA_ACC_F0      R6, R7, R6   # 0x2bea
        ADDI             R7, R6, -1   # 0x2bec
        FSUB             R8, R6, R7, R0   # 0x2bf0
        C_FMUL           R8, R13   # 0x2bf4
        FFMA_F0          R9, R0, R6, R1   # 0x2bf6
        FFMA_F0          R5, R5, R8, R9   # 0x2bfa
        ANDI             R8, R6, 1   # 0x2bfe
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2c02
        SEL              R8, 1, R7, R6, R0   # 0x2c06
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x2c0a
        SEL              R8, 2, R8, R6, R0   # 0x2c0e
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x2c12
        MOV_P            R8, 2, R7, R0, R0   # 0x2c16
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2c1a
        SEL              R5, 2, R8, R6, R0   # 0x2c1e
        ADDI             R7, R6, 1   # 0x2c22
        FSUB             R6, R7, R6, R0   # 0x2c26
        C_FMUL           R6, R13   # 0x2c2a
        SEL              R8, 1, R7, R5, R0   # 0x2c2c
        FFMA_F0          R6, R0, R6, R9   # 0x2c30
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2c34
        SEL              R8, 1, R8, R5, R0   # 0x2c38
        MOVI             R10, 0   # 0x2c3c
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x2c40
        MOV_P            R8, 1, R7, R0, R0   # 0x2c44
        SETP_LT_F_NP     P1, R0, R10, R9   # 0x2c48
        MOVI             R1, 0   # 0x2c4c
        MOV_P            R5, 1, R8, R0, R0   # 0x2c50
        SHRI             R4, R4, 23   # 0x2c54
        MOVI             R7, 24   # 0x2c58
        SEL              R6, 0, R7, R14, R0   # 0x2c5c
        SUB              R4, R6, R4, R0   # 0x2c60
        SHRI             R6, R5, 23   # 0x2c64
        C_ADD            R4, R6   # 0x2c68
        MOVI48           R6, 4294967170   # 0x2c6a
        C_SUB            R6, R4   # 0x2c70
        SETP_LT_NP       P0, R0, R7, R6   # 0x2c72
        ST_PRED_LOCAL    1, 232   # 0x2c76
        MOVI             R7, 24   # 0x2c7a
        MOV_P            R6, 0, R7, R0, R0   # 0x2c7e
        MOVI48           R7, 1065353216   # 0x2c82
        FFMA_ACC_F0      R7, R0, R5   # 0x2c88
        MOVI48           R13, 1065353216   # 0x2c8a
        MOVI48           R0, 8388607   # 0x2c90
        C_AND            R5, R0   # 0x2c96
        ADDI             R0, R6, -1   # 0x2c98
        MOVI             R9, 1   # 0x2c9c
        SHL              R8, R9, R0, R0   # 0x2ca0
        C_SHL            R9, R6   # 0x2ca4
        MOVI48           R0, 8388608   # 0x2ca6
        OR               R10, R5, R0, R0   # 0x2cac
        SHR              R0, R10, R6, R0   # 0x2cb0
        ADDI             R6, R9, -1   # 0x2cb4
        C_AND            R6, R10   # 0x2cb8
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x2cba
        ST_PRED_LOCAL    1, 236   # 0x2cbe
        SETP_EQ_NP       P0, R0, R6, R8   # 0x2cc2
        ST_PRED_LOCAL    1, 240   # 0x2cc6
        SHLI             R6, R4, 23   # 0x2cca
        C_OR             R5, R6   # 0x2cce
        ANDI             R6, R0, 1   # 0x2cd0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2cd4
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x2cd8
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2cdc
        PAND             P0, 2, 0   # 0x2ce0
        POR              P0, 1, 0   # 0x2ce2
        LD_PRED_LOCAL    2, 236   # 0x2ce4
        PAND             P0, 1, 0   # 0x2ce8
        C_ADD            R5, R13   # 0x2cea
        LD_PRED_LOCAL    2, 232   # 0x2cec
        POR              P0, 1, 0   # 0x2cf0
        ADDI_P           R0, 0, R0, 1   # 0x2cf2
        LD_PRED_LOCAL    1, 232   # 0x2cf6
        MOV_P            R0, 0, R14, R0, R0   # 0x2cfa
        MOVI48           R1, 4294967169   # 0x2cfe
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d04
        MOV_P            R0, 0, R5, R0, R0   # 0x2d08
        MOVI             R1, 127   # 0x2d0c
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d10
        MOVI48           R1, 2139095040   # 0x2d14
        MOV_P            R0, 0, R1, R0, R0   # 0x2d1a
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2d1e
        MOV_P            R0, 0, R14, R0, R0   # 0x2d22
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2d26
        LD_LOCAL         R4, 20   # 0x2d2a
        MOV_P            R0, 0, R1, R0, R0   # 0x2d2e
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2d32
        MOVI48           R1, 2147483648   # 0x2d36
        C_AND            R2, R1   # 0x2d3c
        C_OR             R0, R2   # 0x2d3e
        MOV_P            R0, 0, R11, R0, R0   # 0x2d40
        C_FMUL           R4, R0   # 0x2d44
        C_FMUL           R12, R0   # 0x2d46
        ST_LOCAL         R12, 40   # 0x2d48
        LD_LOCAL         R1, 16   # 0x2d4c
        C_FMUL           R0, R1   # 0x2d50
        ST_LOCAL         R0, 16   # 0x2d52
        LD_LOCAL         R0, 124   # 0x2d56
        LD_LOCAL         R1, 128   # 0x2d5a
        LD_LOCAL         R2, 132   # 0x2d5e
        LD_LOCAL         R7, 104   # 0x2d62
        LD_LOCAL         R8, 108   # 0x2d66
        LD_LOCAL         R9, 112   # 0x2d6a
        LD_LOCAL         R12, 68   # 0x2d6e
        LD_LOCAL         R3, 64   # 0x2d72
        C_BRA            L2dde   # 0x2d76
L2d78:  MOVI48           R0, 953267991   # 0x2d78
        LD_LOCAL         R2, 52   # 0x2d7e
        LD_LOCAL         R11, 60   # 0x2d82
        FFMA_ACC_F0      R2, R11, R0   # 0x2d86
        ST_LOCAL         R2, 24   # 0x2d88
        LD_LOCAL         R2, 48   # 0x2d8c
        LD_LOCAL         R11, 56   # 0x2d90
        FFMA_ACC_F0      R2, R11, R0   # 0x2d94
        MOVI48           R11, 2147483647   # 0x2d96
        ST_LOCAL         R2, 28   # 0x2d9c
        LD_LOCAL         R2, 44   # 0x2da0
        LD_LOCAL         R14, 36   # 0x2da4
        FFMA_F0          R0, R14, R0, R2   # 0x2da8
        ST_LOCAL         R0, 32   # 0x2dac
        MOVI48           R0, 3221225472   # 0x2db0
        C_FMUL           R1, R0   # 0x2db6
        FFMA_ACC_F0      R4, R6, R1   # 0x2db8
        LD_LOCAL         R0, 40   # 0x2dba
        FFMA_ACC_F0      R0, R5, R1   # 0x2dbe
        ST_LOCAL         R0, 40   # 0x2dc0
        LD_LOCAL         R0, 16   # 0x2dc4
        FFMA_ACC_F0      R0, R10, R1   # 0x2dc8
        ST_LOCAL         R0, 16   # 0x2dca
        MOVI             R14, 0   # 0x2dce
L2dd2:  LD_LOCAL         R0, 124   # 0x2dd2
        LD_LOCAL         R1, 128   # 0x2dd6
        LD_LOCAL         R2, 132   # 0x2dda
L2dde:  LD_LOCAL         R5, 12   # 0x2dde
        BRA              L37c8   # 0x2de2
L2de6:  C_MOV            R7, R8   # 0x2de6
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2de8
        MOVI48           R0, 1055100474   # 0x2dec
        MOVI48           R2, 1074790400   # 0x2df2
        SEL              R0, 0, R0, R2, R0   # 0x2df8
        FMUL             R2, R12, R14, R0   # 0x2dfc
        LD_LOCAL         R13, 40   # 0x2e00
        LD_LOCAL         R11, 56   # 0x2e04
        FFMA_ACC_F0      R2, R13, R11   # 0x2e08
        LD_LOCAL         R14, 60   # 0x2e0a
        FFMA_ACC_F0      R2, R4, R14   # 0x2e0e
        MOVI48           R3, 3221225472   # 0x2e10
        FMUL             R3, R1, R3, R0   # 0x2e16
        FFMA_F0          R8, R6, R3, R4   # 0x2e1a
        ST_LOCAL         R8, 72   # 0x2e1e
        FFMA_F0          R8, R5, R3, R13   # 0x2e22
        ST_LOCAL         R8, 76   # 0x2e26
        FFMA_F0          R3, R10, R3, R12   # 0x2e2a
        ST_LOCAL         R3, 80   # 0x2e2e
        FMUL             R3, R2, R2, R0   # 0x2e32
        MOVI48           R8, 1065353216   # 0x2e36
        FSUB             R3, R8, R3, R0   # 0x2e3c
        C_FMUL           R3, R0   # 0x2e40
        FSUB             R8, R8, R3, R0   # 0x2e42
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x2e46
        BRA_PRED         0, L34a2   # 0x2e4a
        ST_LOCAL         R9, 112   # 0x2e4e
        ST_LOCAL         R7, 108   # 0x2e52
        LD_LOCAL         R0, 104   # 0x2e56
        MOVI48           R0, 1266679808   # 0x2e5a
        FMUL             R0, R8, R0, R0   # 0x2e60
        MOVI48           R3, 8388608   # 0x2e64
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x2e6a
        SEL              R0, 0, R0, R8, R0   # 0x2e6e
        MOVI             R3, 0   # 0x2e72
        MOVI             R7, 24   # 0x2e76
        SEL              R3, 0, R7, R3, R0   # 0x2e7a
        C_MOV            R9, R8   # 0x2e7e
        C_MOV            R8, R4   # 0x2e80
        SHRI             R4, R0, 23   # 0x2e82
        SUB              R3, R4, R3, R0   # 0x2e86
        MOVI48           R4, 8388607   # 0x2e8a
        C_AND            R0, R4   # 0x2e90
        ADDI             R3, R3, -127   # 0x2e92
        ANDI             R4, R3, 1   # 0x2e96
        SHLI             R4, R4, 23   # 0x2e9a
        C_OR             R0, R4   # 0x2e9e
        MOVI48           R4, 1065353216   # 0x2ea0
        C_ADD            R0, R4   # 0x2ea6
        RSQRT_F32        R4, R0, R0, R0   # 0x2ea8
        C_MOV            R11, R5   # 0x2eac
        FMUL             R5, R0, R4, R0   # 0x2eae
        MOVI48           R7, 1056964608   # 0x2eb2
        C_FMUL           R4, R7   # 0x2eb8
        C_MOV            R10, R6   # 0x2eba
        FNEG_F0          R6, R5, R0, R0   # 0x2ebc
        FFMA_F0          R6, R6, R4, R7   # 0x2ec0
        FFMA_ACC_F0      R5, R5, R6   # 0x2ec4
        FNEG_F0          R7, R5, R0, R0   # 0x2ec6
        FFMA_ACC_F0      R0, R7, R5   # 0x2eca
        FFMA_ACC_F0      R4, R4, R6   # 0x2ecc
        FFMA_F0          R0, R0, R4, R5   # 0x2ece
        ANDI             R3, R3, 1022   # 0x2ed2
        SHLI             R3, R3, 22   # 0x2ed6
        C_ADD            R0, R3   # 0x2eda
        MOVI48           R14, 2139095040   # 0x2edc
        SETP_EQ_NP       P0, R0, R9, R14   # 0x2ee2
        MOV_P            R0, 0, R9, R0, R0   # 0x2ee6
        MOVI48           R12, 2147483647   # 0x2eea
        AND              R3, R9, R12, R0   # 0x2ef0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2ef4
        MOV_P            R0, 0, R9, R0, R0   # 0x2ef8
        ST_LOCAL         R9, 84   # 0x2efc
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2f00
        SEL              R4, 0, R12, R0, R0   # 0x2f04
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2f08
        MOV_P            R0, 0, R4, R0, R0   # 0x2f0c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2f10
        MOVI48           R1, 1059760811   # 0x2f14
        MOVI48           R4, 1069547520   # 0x2f1a
        SEL              R1, 0, R1, R4, R0   # 0x2f20
        POR              P1, 0, 0   # 0x2f24
        ST_PRED_LOCAL    2, 228   # 0x2f26
        SETP_LT_U_NP     P0, R0, R14, R3   # 0x2f2a
        MOV_P            R0, 0, R12, R0, R0   # 0x2f2e
        LD_LOCAL         R5, 16   # 0x2f32
        C_FMUL           R5, R1   # 0x2f36
        C_FMUL           R13, R1   # 0x2f38
        C_FMUL           R8, R1   # 0x2f3a
        C_FMUL           R1, R2   # 0x2f3c
        C_FADD           R1, R0   # 0x2f3e
        FNEG_F0          R3, R1, R0, R0   # 0x2f40
        MOV_P            R3, 1, R1, R0, R0   # 0x2f44
        FMUL             R0, R10, R3, R0   # 0x2f48
        FSUB             R1, R8, R0, R0   # 0x2f4c
        ST_LOCAL         R1, 20   # 0x2f50
        FMUL             R0, R11, R3, R0   # 0x2f54
        FSUB             R0, R13, R0, R0   # 0x2f58
        MOVI48           R4, 8388607   # 0x2f5c
        LD_LOCAL         R10, 120   # 0x2f62
        C_FMUL           R3, R10   # 0x2f66
        ST_LOCAL         R2, 16   # 0x2f68
        FSUB             R2, R5, R3, R0   # 0x2f6c
        FMUL             R3, R2, R2, R0   # 0x2f70
        FFMA_ACC_F0      R3, R0, R0   # 0x2f74
        FFMA_F0          R6, R1, R1, R3   # 0x2f76
        MOVI48           R11, 1266679808   # 0x2f7a
        FMUL             R3, R6, R11, R0   # 0x2f80
        MOVI48           R1, 8388608   # 0x2f84
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x2f8a
        SEL              R3, 0, R3, R6, R0   # 0x2f8e
        MOVI             R5, 0   # 0x2f92
        MOVI             R7, 24   # 0x2f96
        SEL              R5, 0, R7, R5, R0   # 0x2f9a
        SHRI             R7, R3, 23   # 0x2f9e
        SUB              R5, R7, R5, R0   # 0x2fa2
        C_AND            R3, R4   # 0x2fa6
        MOVI48           R13, 8388607   # 0x2fa8
        ADDI             R5, R5, -127   # 0x2fae
        ANDI             R7, R5, 1   # 0x2fb2
        SHLI             R7, R7, 23   # 0x2fb6
        C_OR             R3, R7   # 0x2fba
        MOVI48           R4, 1065353216   # 0x2fbc
        C_ADD            R3, R4   # 0x2fc2
        RSQRT_F32        R7, R3, R0, R0   # 0x2fc4
        FMUL             R8, R3, R7, R0   # 0x2fc8
        MOVI48           R4, 1056964608   # 0x2fcc
        C_FMUL           R7, R4   # 0x2fd2
        FNEG_F0          R9, R8, R0, R0   # 0x2fd4
        FFMA_F0          R9, R9, R7, R4   # 0x2fd8
        FFMA_ACC_F0      R8, R8, R9   # 0x2fdc
        FNEG_F0          R10, R8, R0, R0   # 0x2fde
        FFMA_ACC_F0      R3, R10, R8   # 0x2fe2
        FFMA_ACC_F0      R7, R7, R9   # 0x2fe4
        FFMA_F0          R3, R3, R7, R8   # 0x2fe6
        ANDI             R5, R5, 1022   # 0x2fea
        SHLI             R5, R5, 22   # 0x2fee
        C_ADD            R3, R5   # 0x2ff2
        SETP_EQ_NP       P0, R0, R6, R14   # 0x2ff4
        MOV_P            R3, 0, R6, R0, R0   # 0x2ff8
        AND              R5, R6, R12, R0   # 0x2ffc
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x3000
        MOV_P            R3, 0, R6, R0, R0   # 0x3004
        SETP_LT_NPI      P0, R0, R6, 0   # 0x3008
        SEL              R6, 0, R12, R3, R0   # 0x300c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x3010
        MOV_P            R3, 0, R6, R0, R0   # 0x3014
        SETP_LT_U_NP     P0, R0, R14, R5   # 0x3018
        MOV_P            R3, 0, R12, R0, R0   # 0x301c
        AND              R6, R3, R12, R0   # 0x3020
        FMUL             R5, R6, R11, R0   # 0x3024
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x3028
        SEL              R8, 1, R5, R6, R0   # 0x302c
        AND              R5, R8, R13, R0   # 0x3030
        MOVI48           R1, 1065353216   # 0x3034
        C_OR             R5, R1   # 0x303a
        RCP_F32          R9, R5, R0, R0   # 0x303c
        FNEG_F0          R7, R5, R0, R0   # 0x3040
        FFMA_F0          R10, R7, R9, R1   # 0x3044
        FFMA_ACC_F0      R9, R9, R10   # 0x3048
        FFMA_F0          R10, R7, R9, R1   # 0x304a
        FFMA_ACC_F0      R9, R9, R10   # 0x304e
        FFMA_F0          R10, R7, R9, R1   # 0x3050
        FFMA_F0          R10, R10, R9, R9   # 0x3054
        ADDI             R9, R10, -1   # 0x3058
        FSUB             R11, R10, R9, R0   # 0x305c
        C_FMUL           R11, R4   # 0x3060
        MOVI48           R14, 1056964608   # 0x3062
        MOVI             R4, 24   # 0x3068
        FFMA_F0          R12, R7, R10, R1   # 0x306c
        FFMA_F0          R5, R5, R11, R12   # 0x3070
        ANDI             R11, R10, 1   # 0x3074
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3078
        SEL              R11, 2, R9, R10, R0   # 0x307c
        MOVI             R1, 0   # 0x3080
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3084
        SEL              R11, 0, R11, R10, R0   # 0x3088
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x308c
        MOV_P            R11, 0, R9, R0, R0   # 0x3090
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3094
        SEL              R9, 0, R11, R10, R0   # 0x3098
        ADDI             R5, R10, 1   # 0x309c
        FSUB             R10, R5, R10, R0   # 0x30a0
        SEL              R11, 2, R5, R9, R0   # 0x30a4
        C_FMUL           R10, R14   # 0x30a8
        FFMA_F0          R10, R7, R10, R12   # 0x30aa
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x30ae
        SEL              R11, 0, R11, R9, R0   # 0x30b2
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x30b6
        MOV_P            R11, 0, R5, R0, R0   # 0x30ba
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x30be
        MOV_P            R9, 0, R11, R0, R0   # 0x30c2
        SHRI             R5, R8, 23   # 0x30c6
        SEL              R8, 1, R4, R1, R0   # 0x30ca
        SUB              R5, R8, R5, R0   # 0x30ce
        SHRI             R8, R9, 23   # 0x30d2
        ADD              R10, R8, R5, R0   # 0x30d6
        MOVI48           R5, 4294967170   # 0x30da
        C_SUB            R5, R10   # 0x30e0
        SETP_LT_NP       P0, R0, R4, R5   # 0x30e2
        ST_PRED_LOCAL    1, 236   # 0x30e6
        MOV_P            R5, 0, R4, R0, R0   # 0x30ea
        ADDI             R8, R5, -1   # 0x30ee
        MOVI             R4, 1   # 0x30f2
        SHL              R11, R4, R8, R0   # 0x30f6
        SHL              R12, R4, R5, R0   # 0x30fa
        MOVI48           R4, 8388607   # 0x30fe
        AND              R13, R9, R4, R0   # 0x3104
        MOVI48           R4, 8388608   # 0x3108
        OR               R14, R13, R4, R0   # 0x310e
        SHR              R8, R14, R5, R0   # 0x3112
        ADDI             R5, R12, -1   # 0x3116
        C_AND            R5, R14   # 0x311a
        SETP_LT_U_NP     P0, R0, R11, R5   # 0x311c
        ST_PRED_LOCAL    1, 240   # 0x3120
        SETP_EQ_NP       P0, R0, R5, R11   # 0x3124
        ST_PRED_LOCAL    1, 244   # 0x3128
        MOVI48           R11, 2147483647   # 0x312c
        SHLI             R5, R10, 23   # 0x3132
        C_OR             R5, R13   # 0x3136
        MOVI48           R12, 1056964608   # 0x3138
        MOVI48           R4, 1065353216   # 0x313e
        FFMA_F0          R7, R7, R9, R4   # 0x3144
        ANDI             R9, R8, 1   # 0x3148
        SETP_NE_NPI      P0, R0, R9, 0   # 0x314c
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x3150
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3154
        PAND             P0, 2, 0   # 0x3158
        POR              P0, 1, 0   # 0x315a
        LD_PRED_LOCAL    2, 240   # 0x315c
        PAND             P0, 1, 0   # 0x3160
        C_ADD            R5, R4   # 0x3162
        MOVI48           R9, 1065353216   # 0x3164
        LD_PRED_LOCAL    2, 236   # 0x316a
        POR              P0, 1, 0   # 0x316e
        ADDI_P           R8, 0, R8, 1   # 0x3170
        LD_PRED_LOCAL    1, 236   # 0x3174
        MOV_P            R8, 0, R1, R0, R0   # 0x3178
        MOVI48           R4, 4294967169   # 0x317c
        SETP_LT_NP       P0, R0, R4, R10   # 0x3182
        MOV_P            R8, 0, R5, R0, R0   # 0x3186
        MOVI             R4, 127   # 0x318a
        SETP_LT_NP       P0, R0, R4, R10   # 0x318e
        MOVI48           R4, 2139095040   # 0x3192
        MOV_P            R8, 0, R4, R0, R0   # 0x3198
        SETP_EQ_NP       P0, R0, R6, R4   # 0x319c
        MOV_P            R8, 0, R1, R0, R0   # 0x31a0
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x31a4
        MOV_P            R8, 0, R4, R0, R0   # 0x31a8
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x31ac
        MOVI48           R1, 2147483648   # 0x31b0
        C_AND            R3, R1   # 0x31b6
        C_OR             R3, R8   # 0x31b8
        MOV_P            R3, 0, R11, R0, R0   # 0x31ba
        C_FMUL           R0, R3   # 0x31be
        C_FMUL           R2, R3   # 0x31c0
        ST_LOCAL         R2, 92   # 0x31c2
        LD_LOCAL         R1, 120   # 0x31c6
        FMUL             R5, R1, R2, R0   # 0x31ca
        ST_LOCAL         R0, 40   # 0x31ce
        LD_LOCAL         R1, 96   # 0x31d2
        FFMA_ACC_F0      R5, R0, R1   # 0x31d6
        LD_LOCAL         R0, 20   # 0x31d8
        C_FMUL           R3, R0   # 0x31dc
        LD_LOCAL         R0, 100   # 0x31de
        FFMA_F0          R4, R3, R0, R5   # 0x31e2
        LD_LOCAL         R0, 16   # 0x31e6
        FNEG_F0          R2, R0, R0, R0   # 0x31ea
        LD_PRED_LOCAL    1, 232   # 0x31ee
        MOV_P            R4, 0, R2, R0, R0   # 0x31f2
        LD_LOCAL         R5, 160   # 0x31f6
        SHLI             R2, R5, 13   # 0x31fa
        C_XOR            R2, R5   # 0x31fe
        SHRI             R5, R2, 17   # 0x3200
        C_XOR            R2, R5   # 0x3204
        SHLI             R5, R2, 5   # 0x3206
        C_XOR            R2, R5   # 0x320a
        ST_LOCAL         R2, 160   # 0x320c
        SHRI             R2, R2, 8   # 0x3210
        CVT_F32_U32      R5, R2, R0, R0   # 0x3214
        MOVI48           R2, 864026624   # 0x3218
        C_FMUL           R5, R2   # 0x321e
        FSUB             R4, R9, R4, R0   # 0x3220
        FMUL             R2, R4, R4, R0   # 0x3224
        MOVI48           R6, 1064682127   # 0x3228
        FMUL             R6, R2, R6, R0   # 0x322e
        C_FMUL           R2, R6   # 0x3232
        C_FMUL           R2, R4   # 0x3234
        MOVI48           R4, 1025758986   # 0x3236
        C_FADD           R2, R4   # 0x323c
        FMUL             R4, R2, R12, R0   # 0x323e
        MOVI48           R6, 1048576000   # 0x3242
        C_FADD           R4, R6   # 0x3248
        SETP_LT_F_NP     P0, R0, R5, R4   # 0x324a
        BRA_PRED         4, L3502   # 0x324e
        MOVI48           R0, 953267991   # 0x3252
        LD_LOCAL         R1, 52   # 0x3258
        LD_LOCAL         R3, 60   # 0x325c
        FFMA_ACC_F0      R1, R3, R0   # 0x3260
        ST_LOCAL         R1, 24   # 0x3262
        LD_LOCAL         R1, 48   # 0x3266
        LD_LOCAL         R3, 56   # 0x326a
        FFMA_ACC_F0      R1, R3, R0   # 0x326e
        ST_LOCAL         R1, 28   # 0x3270
        LD_LOCAL         R1, 44   # 0x3274
        LD_LOCAL         R3, 36   # 0x3278
        FFMA_F0          R0, R3, R0, R1   # 0x327c
        ST_LOCAL         R0, 32   # 0x3280
        FABS_F0          R1, R4, R0, R0   # 0x3284
        MOVI48           R7, 1266679808   # 0x3288
        C_FMUL           R1, R7   # 0x328e
        MOVI48           R6, 8388607   # 0x3290
        AND              R0, R4, R11, R0   # 0x3296
        MOVI48           R3, 8388608   # 0x329a
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x32a0
        ST_PRED_LOCAL    1, 232   # 0x32a4
        MOVI48           R13, 8388608   # 0x32a8
        SEL              R5, 0, R1, R0, R0   # 0x32ae
        AND              R1, R5, R6, R0   # 0x32b2
        MOVI48           R14, 8388607   # 0x32b6
        MOVI48           R10, 1065353216   # 0x32bc
        OR               R8, R1, R10, R0   # 0x32c2
        RCP_F32          R1, R8, R0, R0   # 0x32c6
        FNEG_F0          R3, R8, R0, R0   # 0x32ca
        FFMA_F0          R6, R3, R1, R10   # 0x32ce
        FFMA_ACC_F0      R1, R1, R6   # 0x32d2
        FABS_F0          R6, R2, R0, R0   # 0x32d4
        C_FMUL           R6, R7   # 0x32d8
        FFMA_F0          R7, R3, R1, R10   # 0x32da
        FFMA_F0          R9, R1, R7, R1   # 0x32de
        AND              R1, R2, R11, R0   # 0x32e2
        SETP_LT_U_NP     P1, R0, R1, R13   # 0x32e6
        SEL              R7, 1, R6, R1, R0   # 0x32ea
        AND              R6, R7, R14, R0   # 0x32ee
        C_OR             R6, R10   # 0x32f2
        FMUL             R10, R6, R9, R0   # 0x32f4
        FFMA_F0          R11, R3, R10, R6   # 0x32f8
        FFMA_F0          R9, R11, R9, R10   # 0x32fc
        ADDI             R10, R9, -1   # 0x3300
        FSUB             R11, R9, R10, R0   # 0x3304
        C_FMUL           R11, R12   # 0x3308
        FFMA_F0          R12, R3, R9, R6   # 0x330a
        FFMA_F0          R8, R8, R11, R12   # 0x330e
        ANDI             R11, R9, 1   # 0x3312
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3316
        SEL              R11, 2, R10, R9, R0   # 0x331a
        MOVI48           R14, 1056964608   # 0x331e
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x3324
        SEL              R11, 0, R11, R9, R0   # 0x3328
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x332c
        MOV_P            R11, 0, R10, R0, R0   # 0x3330
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3334
        SEL              R8, 0, R11, R9, R0   # 0x3338
        ADDI             R10, R9, 1   # 0x333c
        FSUB             R9, R10, R9, R0   # 0x3340
        C_FMUL           R9, R14   # 0x3344
        SEL              R11, 2, R10, R8, R0   # 0x3346
        FFMA_F0          R9, R3, R9, R12   # 0x334a
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x334e
        SEL              R11, 0, R11, R8, R0   # 0x3352
        MOVI             R13, 0   # 0x3356
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x335a
        MOV_P            R11, 0, R10, R0, R0   # 0x335e
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x3362
        MOV_P            R8, 0, R11, R0, R0   # 0x3366
        SHRI             R5, R5, 23   # 0x336a
        MOVI             R10, 24   # 0x336e
        LD_PRED_LOCAL    1, 232   # 0x3372
        SEL              R9, 0, R10, R13, R0   # 0x3376
        SUB              R5, R9, R5, R0   # 0x337a
        SHRI             R7, R7, 23   # 0x337e
        SEL              R9, 1, R10, R13, R0   # 0x3382
        C_SUB            R7, R9   # 0x3386
        C_ADD            R5, R7   # 0x3388
        SHRI             R7, R8, 23   # 0x338a
        C_ADD            R5, R7   # 0x338e
        MOVI             R11, 1   # 0x3390
        SUB              R7, R11, R5, R0   # 0x3394
        SETP_LT_NP       P0, R0, R10, R7   # 0x3398
        ST_PRED_LOCAL    1, 232   # 0x339c
        MOV_P            R7, 0, R10, R0, R0   # 0x33a0
        FFMA_ACC_F0      R6, R3, R8   # 0x33a4
        MOVI48           R3, 8388607   # 0x33a6
        C_AND            R8, R3   # 0x33ac
        ADDI             R3, R7, -1   # 0x33ae
        SHL              R3, R11, R3, R0   # 0x33b2
        SHL              R9, R11, R7, R0   # 0x33b6
        ADDI             R9, R9, -1   # 0x33ba
        MOVI48           R10, 8388608   # 0x33be
        C_OR             R10, R8   # 0x33c4
        C_AND            R9, R10   # 0x33c6
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x33c8
        ST_PRED_LOCAL    1, 236   # 0x33cc
        MOVI48           R11, 2147483647   # 0x33d0
        SETP_EQ_NP       P0, R0, R9, R3   # 0x33d6
        ST_PRED_LOCAL    1, 240   # 0x33da
        SHR              R3, R10, R7, R0   # 0x33de
        ANDI             R7, R3, 1   # 0x33e2
        SETP_NE_NPI      P0, R0, R7, 0   # 0x33e6
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x33ea
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x33ee
        PAND             P0, 2, 0   # 0x33f2
        POR              P0, 1, 0   # 0x33f4
        LD_PRED_LOCAL    2, 236   # 0x33f6
        PAND             P0, 1, 0   # 0x33fa
        ADDI             R5, R5, -127   # 0x33fc
        SHLI             R6, R5, 23   # 0x3400
        C_OR             R6, R8   # 0x3404
        LD_PRED_LOCAL    2, 232   # 0x3406
        POR              P0, 1, 0   # 0x340a
        MOVI48           R7, 1065353216   # 0x340c
        C_ADD            R6, R7   # 0x3412
        ADDI_P           R3, 0, R3, 1   # 0x3414
        LD_PRED_LOCAL    1, 232   # 0x3418
        MOV_P            R3, 0, R13, R0, R0   # 0x341c
        MOVI48           R7, 4294967169   # 0x3420
        SETP_LT_NP       P0, R0, R7, R5   # 0x3426
        MOV_P            R3, 0, R6, R0, R0   # 0x342a
        MOVI             R6, 127   # 0x342e
        SETP_LT_NP       P0, R0, R6, R5   # 0x3432
        MOVI48           R6, 2139095040   # 0x3436
        MOV_P            R3, 0, R6, R0, R0   # 0x343c
        SETP_EQ_NP       P0, R0, R0, R6   # 0x3440
        MOV_P            R3, 0, R13, R0, R0   # 0x3444
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3448
        MOV_P            R3, 1, R13, R0, R0   # 0x344c
        C_XOR            R2, R4   # 0x3450
        MOVI48           R4, 2147483648   # 0x3452
        C_AND            R2, R4   # 0x3458
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x345a
        MOV_P            R3, 1, R6, R0, R0   # 0x345e
        SETP_EQ_NP       P1, R0, R1, R6   # 0x3462
        MOV_P            R3, 1, R6, R0, R0   # 0x3466
        OR               R5, R3, R2, R0   # 0x346a
        SEL              R2, 0, R11, R5, R0   # 0x346e
        MOV_P            R5, 1, R2, R0, R0   # 0x3472
        OR               R2, R1, R0, R0   # 0x3476
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x347a
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x347e
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x3482
        MOV_P            R5, 2, R11, R0, R0   # 0x3486
        MOV_P            R5, 1, R11, R0, R0   # 0x348a
        MOV_P            R5, 0, R11, R0, R0   # 0x348e
        LD_LOCAL         R10, 72   # 0x3492
        LD_LOCAL         R4, 76   # 0x3496
        LD_LOCAL         R6, 80   # 0x349a
        BRA              L3762   # 0x349e
L34a2:  MOVI48           R0, 953267991   # 0x34a2
        LD_LOCAL         R1, 52   # 0x34a8
        FFMA_ACC_F0      R1, R14, R0   # 0x34ac
        ST_LOCAL         R1, 24   # 0x34ae
        LD_LOCAL         R1, 48   # 0x34b2
        FFMA_ACC_F0      R1, R11, R0   # 0x34b6
        ST_LOCAL         R1, 28   # 0x34b8
        LD_LOCAL         R1, 44   # 0x34bc
        LD_LOCAL         R2, 36   # 0x34c0
        FFMA_F0          R0, R2, R0, R1   # 0x34c4
        ST_LOCAL         R0, 32   # 0x34c8
        MOVI             R14, 4   # 0x34cc
        LD_LOCAL         R1, 128   # 0x34d0
        LD_LOCAL         R2, 132   # 0x34d4
        LD_LOCAL         R12, 68   # 0x34d8
        LD_LOCAL         R3, 64   # 0x34dc
        LD_LOCAL         R5, 12   # 0x34e0
        MOVI48           R11, 2147483647   # 0x34e4
        LD_LOCAL         R10, 72   # 0x34ea
        LD_LOCAL         R4, 76   # 0x34ee
        LD_LOCAL         R6, 80   # 0x34f2
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x34f6
        BRA_PRED         4, L37b0   # 0x34fa
        BRA              L37b4   # 0x34fe
L3502:  MOVI48           R5, 3100751639   # 0x3502
        LD_LOCAL         R0, 52   # 0x3508
        LD_LOCAL         R6, 60   # 0x350c
        FFMA_ACC_F0      R0, R6, R5   # 0x3510
        ST_LOCAL         R0, 24   # 0x3512
        LD_LOCAL         R0, 48   # 0x3516
        LD_LOCAL         R6, 56   # 0x351a
        FFMA_ACC_F0      R0, R6, R5   # 0x351e
        ST_LOCAL         R0, 28   # 0x3520
        LD_LOCAL         R0, 44   # 0x3524
        LD_LOCAL         R6, 36   # 0x3528
        FFMA_ACC_F0      R0, R6, R5   # 0x352c
        ST_LOCAL         R0, 32   # 0x352e
        MOVI48           R1, 1065353216   # 0x3532
        FSUB             R0, R1, R4, R0   # 0x3538
        ST_LOCAL         R0, 16   # 0x353c
        FABS_F0          R6, R0, R0, R0   # 0x3540
        MOVI48           R5, 1266679808   # 0x3544
        C_FMUL           R6, R5   # 0x354a
        AND              R4, R0, R11, R0   # 0x354c
        MOVI48           R0, 8388608   # 0x3550
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x3556
        ST_PRED_LOCAL    1, 232   # 0x355a
        MOVI48           R13, 8388608   # 0x355e
        SEL              R8, 0, R6, R4, R0   # 0x3564
        MOVI48           R0, 8388607   # 0x3568
        AND              R6, R8, R0, R0   # 0x356e
        MOVI48           R14, 8388607   # 0x3572
        MOVI48           R0, 2147483647   # 0x3578
        OR               R11, R6, R1, R0   # 0x357e
        RCP_F32          R6, R11, R0, R0   # 0x3582
        FNEG_F0          R7, R11, R0, R0   # 0x3586
        FFMA_F0          R9, R7, R6, R1   # 0x358a
        FFMA_F0          R9, R6, R9, R6   # 0x358e
        FSUB             R6, R1, R2, R0   # 0x3592
        FABS_F0          R10, R6, R0, R0   # 0x3596
        C_FMUL           R10, R5   # 0x359a
        FFMA_F0          R2, R7, R9, R1   # 0x359c
        FFMA_F0          R12, R9, R2, R9   # 0x35a0
        AND              R2, R6, R0, R0   # 0x35a4
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x35a8
        SEL              R10, 1, R10, R2, R0   # 0x35ac
        AND              R9, R10, R14, R0   # 0x35b0
        C_OR             R9, R1   # 0x35b4
        MOVI48           R0, 1056964608   # 0x35b6
        FMUL             R13, R9, R12, R0   # 0x35bc
        FFMA_F0          R14, R7, R13, R9   # 0x35c0
        FFMA_F0          R12, R14, R12, R13   # 0x35c4
        ADDI             R13, R12, -1   # 0x35c8
        FSUB             R14, R12, R13, R0   # 0x35cc
        C_FMUL           R14, R0   # 0x35d0
        FFMA_F0          R0, R7, R12, R9   # 0x35d2
        FFMA_F0          R11, R11, R14, R0   # 0x35d6
        ANDI             R14, R12, 1   # 0x35da
        SETP_NE_NPI      P2, R0, R14, 0   # 0x35de
        SEL              R14, 2, R13, R12, R0   # 0x35e2
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x35e6
        SEL              R5, 0, R14, R12, R0   # 0x35ea
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x35ee
        MOV_P            R5, 0, R13, R0, R0   # 0x35f2
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x35f6
        SEL              R5, 0, R5, R12, R0   # 0x35fa
        ADDI             R11, R12, 1   # 0x35fe
        FSUB             R12, R11, R12, R0   # 0x3602
        MOVI48           R13, 1056964608   # 0x3606
        C_FMUL           R12, R13   # 0x360c
        SEL              R13, 2, R11, R5, R0   # 0x360e
        FFMA_F0          R12, R7, R12, R0   # 0x3612
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x3616
        SEL              R13, 0, R13, R5, R0   # 0x361a
        MOVI             R14, 0   # 0x361e
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x3622
        MOV_P            R13, 0, R11, R0, R0   # 0x3626
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x362a
        MOV_P            R5, 0, R13, R0, R0   # 0x362e
        SHRI             R0, R8, 23   # 0x3632
        MOVI             R11, 24   # 0x3636
        LD_PRED_LOCAL    1, 232   # 0x363a
        SEL              R8, 0, R11, R14, R0   # 0x363e
        SUB              R0, R8, R0, R0   # 0x3642
        SHRI             R8, R10, 23   # 0x3646
        SEL              R10, 1, R11, R14, R0   # 0x364a
        C_SUB            R8, R10   # 0x364e
        C_ADD            R0, R8   # 0x3650
        SHRI             R8, R5, 23   # 0x3652
        C_ADD            R0, R8   # 0x3656
        MOVI             R12, 1   # 0x3658
        SUB              R8, R12, R0, R0   # 0x365c
        SETP_LT_NP       P0, R0, R11, R8   # 0x3660
        ST_PRED_LOCAL    1, 232   # 0x3664
        MOV_P            R8, 0, R11, R0, R0   # 0x3668
        FFMA_ACC_F0      R9, R7, R5   # 0x366c
        MOVI48           R7, 8388607   # 0x366e
        C_AND            R5, R7   # 0x3674
        ADDI             R7, R8, -1   # 0x3676
        SHL              R7, R12, R7, R0   # 0x367a
        SHL              R10, R12, R8, R0   # 0x367e
        ADDI             R10, R10, -1   # 0x3682
        MOVI48           R11, 8388608   # 0x3686
        C_OR             R11, R5   # 0x368c
        C_AND            R10, R11   # 0x368e
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x3690
        ST_PRED_LOCAL    1, 236   # 0x3694
        SETP_EQ_NP       P0, R0, R10, R7   # 0x3698
        ST_PRED_LOCAL    1, 240   # 0x369c
        SHR              R7, R11, R8, R0   # 0x36a0
        MOVI48           R11, 2147483647   # 0x36a4
        ANDI             R8, R7, 1   # 0x36aa
        SETP_NE_NPI      P0, R0, R8, 0   # 0x36ae
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x36b2
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x36b6
        PAND             P0, 2, 0   # 0x36ba
        POR              P0, 1, 0   # 0x36bc
        LD_PRED_LOCAL    2, 236   # 0x36be
        PAND             P0, 1, 0   # 0x36c2
        ADDI             R0, R0, -127   # 0x36c4
        SHLI             R8, R0, 23   # 0x36c8
        C_OR             R5, R8   # 0x36cc
        LD_PRED_LOCAL    2, 232   # 0x36ce
        POR              P0, 1, 0   # 0x36d2
        C_ADD            R5, R1   # 0x36d4
        ADDI_P           R7, 0, R7, 1   # 0x36d6
        LD_PRED_LOCAL    1, 232   # 0x36da
        MOV_P            R7, 0, R14, R0, R0   # 0x36de
        MOVI48           R1, 4294967169   # 0x36e2
        SETP_LT_NP       P0, R0, R1, R0   # 0x36e8
        MOV_P            R7, 0, R5, R0, R0   # 0x36ec
        MOVI             R1, 127   # 0x36f0
        SETP_LT_NP       P0, R0, R1, R0   # 0x36f4
        MOVI48           R8, 2139095040   # 0x36f8
        MOV_P            R7, 0, R8, R0, R0   # 0x36fe
        SETP_EQ_NP       P0, R0, R4, R8   # 0x3702
        MOV_P            R7, 0, R14, R0, R0   # 0x3706
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x370a
        MOV_P            R7, 1, R14, R0, R0   # 0x370e
        LD_LOCAL         R0, 16   # 0x3712
        C_XOR            R0, R6   # 0x3716
        MOVI48           R1, 2147483648   # 0x3718
        C_AND            R0, R1   # 0x371e
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3720
        MOV_P            R7, 1, R8, R0, R0   # 0x3724
        SETP_EQ_NP       P1, R0, R2, R8   # 0x3728
        MOV_P            R7, 1, R8, R0, R0   # 0x372c
        OR               R5, R7, R0, R0   # 0x3730
        SEL              R0, 0, R11, R5, R0   # 0x3734
        MOV_P            R5, 1, R0, R0, R0   # 0x3738
        OR               R0, R2, R4, R0   # 0x373c
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x3740
        SETP_LT_U_NP     P1, R0, R8, R4   # 0x3744
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3748
        MOV_P            R5, 2, R11, R0, R0   # 0x374c
        MOV_P            R5, 1, R11, R0, R0   # 0x3750
        MOV_P            R5, 0, R11, R0, R0   # 0x3754
        LD_LOCAL         R6, 92   # 0x3758
        LD_LOCAL         R4, 40   # 0x375c
        C_MOV            R10, R3   # 0x3760
L3762:  LD_LOCAL         R0, 156   # 0x3762
        C_FMUL           R0, R5   # 0x3766
        ST_LOCAL         R0, 156   # 0x3768
        LD_LOCAL         R0, 152   # 0x376c
        C_FMUL           R0, R5   # 0x3770
        ST_LOCAL         R0, 152   # 0x3772
        LD_LOCAL         R0, 148   # 0x3776
        C_FMUL           R0, R5   # 0x377a
        ST_LOCAL         R0, 148   # 0x377c
        MOVI             R14, 0   # 0x3780
        LD_LOCAL         R1, 128   # 0x3784
        LD_LOCAL         R2, 132   # 0x3788
        LD_LOCAL         R0, 104   # 0x378c
        LD_LOCAL         R7, 108   # 0x3790
        LD_LOCAL         R9, 112   # 0x3794
        LD_LOCAL         R12, 68   # 0x3798
        LD_LOCAL         R3, 64   # 0x379c
        LD_LOCAL         R5, 12   # 0x37a0
        LD_LOCAL         R8, 84   # 0x37a4
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x37a8
        BRA_PRED         0, L37b4   # 0x37ac
L37b0:  MOVI             R14, 0   # 0x37b0
L37b4:  ST_LOCAL         R6, 16   # 0x37b4
        ST_LOCAL         R4, 40   # 0x37b8
        C_MOV            R4, R10   # 0x37bc
        LD_LOCAL         R0, 124   # 0x37be
        C_MOV            R8, R7   # 0x37c2
        LD_LOCAL         R7, 104   # 0x37c4
L37c8:  ST_LOCAL         R9, 112   # 0x37c8
        ST_LOCAL         R8, 108   # 0x37cc
        ST_LOCAL         R7, 104   # 0x37d0
        C_FADD           R2, R5   # 0x37d4
        ST_LOCAL         R2, 132   # 0x37d6
        C_FADD           R1, R3   # 0x37da
        ST_LOCAL         R1, 128   # 0x37dc
        C_FADD           R0, R12   # 0x37e0
        ST_LOCAL         R0, 124   # 0x37e2
        ORI              R0, R14, 4   # 0x37e6
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x37ea
        MOVI48           R14, 1266679808   # 0x37ee
        BRA_PRED         4, L380a   # 0x37f4
        LD_LOCAL         R0, 116   # 0x37f8
        C_ADDI           R0, 1   # 0x37fc
        ST_LOCAL         R0, 116   # 0x37fe
        SETP_NE_NPI      P0, R0, R0, 8   # 0x3802
        BRA_PRED         0, L08ea   # 0x3806
L380a:  MOVI             R0, 2   # 0x380a
        LD_GLOBAL        R0, R0, 36   # 0x380e
        MOVI             R1, 12   # 0x3812
        LD_LOCAL         R2, 176   # 0x3816
        MAD_ACC          R0, R2, R1   # 0x381a
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x381c
        LD_LOCAL         R2, 132   # 0x3820
        C_FADD           R2, R1   # 0x3824
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x3826
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x382a
        LD_LOCAL         R2, 128   # 0x382e
        C_FADD           R2, R1   # 0x3832
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 4   # 0x3834
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3838
        LD_LOCAL         R2, 124   # 0x383c
        C_FADD           R2, R1   # 0x3840
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3842
        LD_LOCAL         R7, 172   # 0x3846
        LD_LOCAL         R0, 188   # 0x384a
        C_ADD            R7, R0   # 0x384e
        LD_LOCAL         R0, 184   # 0x3850
        SETP_LT_NP       P0, R0, R7, R0   # 0x3854
        LD_LOCAL         R4, 192   # 0x3858
        MOVI48           R13, 8388608   # 0x385c
        MOVI             R8, 1   # 0x3862
        BRA_PRED         0, L00f6   # 0x3866
L386a:  LD_LOCAL         R0, 224   # 0x386a
        SETP_LT_NPI      P0, R0, R0, 2   # 0x386e
        BRA_PRED         0, L70e2   # 0x3872
        LD_LOCAL         R2, 228   # 0x3876
        SRAI             R0, R2, 5   # 0x387a
        ST_LOCAL         R0, 220   # 0x387e
        LD_LOCAL         R0, 200   # 0x3882
        C_SRAI           R0, 5   # 0x3886
        ST_LOCAL         R0, 200   # 0x3888
        LD_LOCAL         R1, 208   # 0x388c
        SRAI             R0, R1, 31   # 0x3890
        SHRI             R0, R0, 30   # 0x3894
        C_ADD            R0, R1   # 0x3898
        CVT_F32_S32      R1, R1, R0, R0   # 0x389a
        ST_LOCAL         R1, 172   # 0x389e
        SRAI             R1, R4, 31   # 0x38a2
        SHRI             R1, R1, 29   # 0x38a6
        ADD              R3, R4, R1, R0   # 0x38aa
        CVT_F32_S32      R1, R4, R0, R0   # 0x38ae
        ST_LOCAL         R1, 176   # 0x38b2
        ANDI             R1, R2, 7   # 0x38b6
        ST_LOCAL         R1, 208   # 0x38ba
        SHRI             R1, R2, 3   # 0x38be
        C_ANDI           R1, 3   # 0x38c2
        ST_LOCAL         R1, 212   # 0x38c4
        C_SRAI           R3, 3   # 0x38c8
        C_SRAI           R0, 2   # 0x38ca
        ST_LOCAL         R3, 204   # 0x38cc
        C_MUL_LO         R0, R3   # 0x38d0
        ST_LOCAL         R0, 188   # 0x38d2
        MOVI48           R6, 2147483647   # 0x38d6
        MOVI48           R11, 8388607   # 0x38dc
        MOVI             R0, 1   # 0x38e2
        ST_LOCAL         R0, 216   # 0x38e6
        LD_LOCAL         R2, 88   # 0x38ea
L38ee:  ST_LOCAL         R2, 88   # 0x38ee
        LD_LOCAL         R0, 220   # 0x38f2
        LD_LOCAL         R1, 188   # 0x38f6
        SETP_LE_NP       P0, R0, R1, R0   # 0x38fa
        MOVI             R0, 0   # 0x38fe
        ST_LOCAL         R0, 44   # 0x3902
        BRA_PRED         0, L70be   # 0x3906
        MOVI             R0, 6271   # 0x390a
        LD_LOCAL         R1, 216   # 0x390e
        C_MUL_LO         R0, R1   # 0x3912
        C_ADDI           R0, 1   # 0x3914
        ST_LOCAL         R0, 196   # 0x3916
        LD_LOCAL         R7, 220   # 0x391a
        MOVI             R0, 0   # 0x391e
        ST_LOCAL         R0, 44   # 0x3922
L3926:  LD_LOCAL         R5, 204   # 0x3926
        SRAI             R0, R5, 31   # 0x392a
        XOR              R1, R5, R0, R0   # 0x392e
        SUB              R0, R1, R0, R0   # 0x3932
        SRAI             R1, R7, 31   # 0x3936
        XOR              R2, R7, R1, R0   # 0x393a
        C_SUB            R2, R1   # 0x393e
        RCP_U32          R1, R0, R0, R0   # 0x3940
        MUL_LO           R3, R1, R0, R0   # 0x3944
        C_NEG            R3, R3   # 0x3948
        MUL_HI_U         R3, R1, R3, R0   # 0x394a
        C_ADD            R1, R3   # 0x394e
        MUL_HI_U         R1, R2, R1, R0   # 0x3950
        MUL_LO           R3, R1, R0, R0   # 0x3954
        C_SUB            R2, R3   # 0x3958
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x395a
        ADDI             R3, R1, 1   # 0x395e
        MOV_P            R1, 0, R3, R0, R0   # 0x3962
        SUB              R3, R2, R0, R0   # 0x3966
        MOV_P            R2, 0, R3, R0, R0   # 0x396a
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x396e
        ADDI             R0, R1, 1   # 0x3972
        MOV_P            R1, 0, R0, R0, R0   # 0x3976
        XOR              R0, R7, R5, R0   # 0x397a
        SETP_LT_NPI      P0, R0, R0, 0   # 0x397e
        C_NEG            R0, R1   # 0x3982
        MOV_P            R1, 0, R0, R0, R0   # 0x3984
        LD_LOCAL         R2, 172   # 0x3988
        FABS_F0          R0, R2, R0, R0   # 0x398c
        MOVI48           R13, 1266679808   # 0x3990
        C_FMUL           R0, R13   # 0x3996
        AND              R3, R2, R6, R0   # 0x3998
        ST_LOCAL         R3, 12   # 0x399c
        MOVI48           R2, 8388608   # 0x39a0
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x39a6
        ST_PRED_LOCAL    1, 232   # 0x39aa
        SEL              R0, 0, R0, R3, R0   # 0x39ae
        ST_LOCAL         R0, 32   # 0x39b2
        C_AND            R0, R11   # 0x39b6
        MOVI48           R2, 1065353216   # 0x39b8
        OR               R14, R0, R2, R0   # 0x39be
        RCP_F32          R0, R14, R0, R0   # 0x39c2
        FNEG_F0          R6, R14, R0, R0   # 0x39c6
        MOVI48           R3, 1065353216   # 0x39ca
        FFMA_F0          R2, R6, R0, R3   # 0x39d0
        FFMA_ACC_F0      R0, R0, R2   # 0x39d4
        FFMA_F0          R2, R6, R0, R3   # 0x39d6
        FFMA_ACC_F0      R0, R0, R2   # 0x39da
        SHLI             R2, R1, 2   # 0x39dc
        LD_LOCAL         R3, 212   # 0x39e0
        C_OR             R2, R3   # 0x39e4
        C_MUL_LO         R1, R5   # 0x39e6
        ST_LOCAL         R7, 180   # 0x39e8
        SUB              R1, R7, R1, R0   # 0x39ec
        C_SHLI           R1, 3   # 0x39f0
        LD_LOCAL         R3, 208   # 0x39f2
        C_OR             R3, R1   # 0x39f6
        MADLO            R5, R2, R4, R3   # 0x39f8
        MOVI             R1, 9781   # 0x39fc
        LD_LOCAL         R4, 196   # 0x3a00
        ST_LOCAL         R5, 184   # 0x3a04
        MADLO            R1, R5, R1, R4   # 0x3a08
        SHRI             R4, R1, 16   # 0x3a0c
        C_XOR            R1, R4   # 0x3a10
        XORI             R1, R1, 61   # 0x3a12
        MULI             R1, R1, 9   # 0x3a16
        SHRI             R4, R1, 4   # 0x3a1a
        C_XOR            R1, R4   # 0x3a1e
        MOVI48           R4, 668265261   # 0x3a20
        C_MUL_LO         R1, R4   # 0x3a26
        SHRI             R4, R1, 15   # 0x3a28
        C_XOR            R1, R4   # 0x3a2c
        MOVI             R5, 1   # 0x3a2e
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x3a32
        SEL              R1, 0, R1, R5, R0   # 0x3a36
        SHLI             R4, R1, 13   # 0x3a3a
        C_XOR            R1, R4   # 0x3a3e
        SHRI             R4, R1, 17   # 0x3a40
        C_XOR            R1, R4   # 0x3a44
        SHLI             R4, R1, 5   # 0x3a46
        XOR              R9, R4, R1, R0   # 0x3a4a
        SHLI             R1, R9, 13   # 0x3a4e
        C_XOR            R1, R9   # 0x3a52
        SHRI             R4, R1, 17   # 0x3a54
        C_XOR            R1, R4   # 0x3a58
        SHLI             R4, R1, 5   # 0x3a5a
        C_XOR            R4, R1   # 0x3a5e
        CVT_F32_S32      R1, R2, R0, R0   # 0x3a60
        ST_LOCAL         R4, 168   # 0x3a64
        SHRI             R2, R4, 8   # 0x3a68
        CVT_F32_U32      R7, R2, R0, R0   # 0x3a6c
        MOVI48           R10, 864026624   # 0x3a70
        C_FMUL           R7, R10   # 0x3a76
        C_FADD           R7, R1   # 0x3a78
        FABS_F0          R1, R7, R0, R0   # 0x3a7a
        C_FMUL           R1, R13   # 0x3a7e
        MOVI48           R2, 2147483647   # 0x3a80
        AND              R5, R7, R2, R0   # 0x3a86
        ST_LOCAL         R5, 20   # 0x3a8a
        MOVI48           R4, 8388608   # 0x3a8e
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x3a94
        ST_PRED_LOCAL    1, 244   # 0x3a98
        SEL              R1, 0, R1, R5, R0   # 0x3a9c
        ST_LOCAL         R1, 48   # 0x3aa0
        C_AND            R1, R11   # 0x3aa4
        MOVI48           R2, 1065353216   # 0x3aa6
        OR               R12, R1, R2, R0   # 0x3aac
        FMUL             R1, R12, R0, R0   # 0x3ab0
        FFMA_F0          R2, R6, R1, R12   # 0x3ab4
        FFMA_F0          R5, R2, R0, R1   # 0x3ab8
        LD_LOCAL         R2, 176   # 0x3abc
        FABS_F0          R0, R2, R0, R0   # 0x3ac0
        C_FMUL           R0, R13   # 0x3ac4
        MOVI48           R1, 2147483647   # 0x3ac6
        C_AND            R1, R2   # 0x3acc
        ST_LOCAL         R1, 16   # 0x3ace
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x3ad2
        ST_PRED_LOCAL    1, 236   # 0x3ad6
        SEL              R0, 0, R0, R1, R0   # 0x3ada
        ST_LOCAL         R0, 36   # 0x3ade
        C_AND            R0, R11   # 0x3ae2
        MOVI48           R1, 1065353216   # 0x3ae4
        OR               R2, R0, R1, R0   # 0x3aea
        RCP_F32          R0, R2, R0, R0   # 0x3aee
        FNEG_F0          R8, R2, R0, R0   # 0x3af2
        FFMA_F0          R4, R8, R0, R1   # 0x3af6
        FFMA_ACC_F0      R0, R0, R4   # 0x3afa
        FFMA_F0          R4, R8, R0, R1   # 0x3afc
        FFMA_ACC_F0      R0, R0, R4   # 0x3b00
        C_SHRI           R9, 8   # 0x3b02
        CVT_F32_U32      R4, R9, R0, R0   # 0x3b04
        C_FMUL           R4, R10   # 0x3b08
        CVT_F32_S32      R9, R3, R0, R0   # 0x3b0a
        C_FADD           R9, R4   # 0x3b0e
        ST_LOCAL         R9, 28   # 0x3b10
        FABS_F0          R3, R9, R0, R0   # 0x3b14
        C_FMUL           R3, R13   # 0x3b18
        MOVI48           R1, 2147483647   # 0x3b1a
        C_AND            R1, R9   # 0x3b20
        ST_LOCAL         R1, 24   # 0x3b22
        MOVI48           R4, 8388608   # 0x3b26
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x3b2c
        ST_PRED_LOCAL    1, 240   # 0x3b30
        SEL              R1, 0, R3, R1, R0   # 0x3b34
        ST_LOCAL         R1, 40   # 0x3b38
        AND              R3, R1, R11, R0   # 0x3b3c
        MOVI48           R1, 1065353216   # 0x3b40
        OR               R10, R3, R1, R0   # 0x3b46
        FMUL             R3, R10, R0, R0   # 0x3b4a
        FFMA_F0          R4, R8, R3, R10   # 0x3b4e
        FFMA_F0          R0, R4, R0, R3   # 0x3b52
        ADDI             R3, R5, -1   # 0x3b56
        FSUB             R1, R5, R3, R0   # 0x3b5a
        MOVI48           R9, 1056964608   # 0x3b5e
        C_FMUL           R1, R9   # 0x3b64
        FFMA_F0          R4, R6, R5, R12   # 0x3b66
        FFMA_F0          R1, R14, R1, R4   # 0x3b6a
        ANDI             R14, R5, 1   # 0x3b6e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3b72
        SEL              R14, 1, R3, R5, R0   # 0x3b76
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3b7a
        SEL              R13, 0, R14, R5, R0   # 0x3b7e
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3b82
        MOV_P            R13, 0, R3, R0, R0   # 0x3b86
        ADDI             R1, R0, -1   # 0x3b8a
        FSUB             R14, R0, R1, R0   # 0x3b8e
        C_FMUL           R14, R9   # 0x3b92
        FFMA_F0          R3, R8, R0, R10   # 0x3b94
        FFMA_F0          R2, R2, R14, R3   # 0x3b98
        ANDI             R14, R0, 1   # 0x3b9c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3ba0
        SEL              R14, 0, R1, R0, R0   # 0x3ba4
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3ba8
        SEL              R11, 2, R14, R0, R0   # 0x3bac
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3bb0
        MOV_P            R11, 2, R1, R0, R0   # 0x3bb4
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3bb8
        SEL              R2, 2, R13, R5, R0   # 0x3bbc
        ADDI             R1, R5, 1   # 0x3bc0
        FSUB             R5, R1, R5, R0   # 0x3bc4
        SEL              R13, 1, R1, R2, R0   # 0x3bc8
        C_FMUL           R5, R9   # 0x3bcc
        FFMA_F0          R5, R6, R5, R4   # 0x3bce
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3bd2
        SEL              R13, 1, R13, R2, R0   # 0x3bd6
        MOVI             R14, 0   # 0x3bda
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x3bde
        MOV_P            R13, 1, R1, R0, R0   # 0x3be2
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3be6
        SEL              R14, 1, R11, R0, R0   # 0x3bea
        ADDI             R1, R0, 1   # 0x3bee
        FSUB             R0, R1, R0, R0   # 0x3bf2
        SEL              R5, 0, R1, R14, R0   # 0x3bf6
        C_FMUL           R0, R9   # 0x3bfa
        FFMA_F0          R0, R8, R0, R3   # 0x3bfc
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3c00
        SEL              R5, 0, R5, R14, R0   # 0x3c04
        MOVI             R11, 0   # 0x3c08
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x3c0c
        MOV_P            R5, 0, R1, R0, R0   # 0x3c10
        SETP_LT_F_NP     P0, R0, R11, R4   # 0x3c14
        MOV_P            R2, 0, R13, R0, R0   # 0x3c18
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x3c1c
        MOV_P            R14, 0, R5, R0, R0   # 0x3c20
        LD_LOCAL         R0, 32   # 0x3c24
        SHRI             R0, R0, 23   # 0x3c28
        MOVI             R13, 24   # 0x3c2c
        LD_PRED_LOCAL    1, 232   # 0x3c30
        SEL              R1, 0, R13, R11, R0   # 0x3c34
        SUB              R0, R1, R0, R0   # 0x3c38
        LD_LOCAL         R1, 48   # 0x3c3c
        SHRI             R1, R1, 23   # 0x3c40
        LD_PRED_LOCAL    1, 244   # 0x3c44
        SEL              R3, 0, R13, R11, R0   # 0x3c48
        MOVI             R9, 0   # 0x3c4c
        C_SUB            R1, R3   # 0x3c50
        C_ADD            R0, R1   # 0x3c52
        SHRI             R1, R2, 23   # 0x3c54
        C_ADD            R0, R1   # 0x3c58
        FFMA_F0          R1, R6, R2, R12   # 0x3c5a
        MOVI             R5, 1   # 0x3c5e
        SUB              R3, R5, R0, R0   # 0x3c62
        SETP_LT_NP       P0, R0, R13, R3   # 0x3c66
        ST_PRED_LOCAL    1, 232   # 0x3c6a
        MOV_P            R3, 0, R13, R0, R0   # 0x3c6e
        ADDI             R4, R3, -1   # 0x3c72
        SHL              R4, R5, R4, R0   # 0x3c76
        C_SHL            R5, R3   # 0x3c7a
        ADDI             R5, R5, -1   # 0x3c7c
        MOVI48           R6, 8388607   # 0x3c80
        C_AND            R2, R6   # 0x3c86
        MOVI48           R13, 8388608   # 0x3c88
        OR               R6, R2, R13, R0   # 0x3c8e
        C_AND            R5, R6   # 0x3c92
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3c94
        ST_PRED_LOCAL    1, 244   # 0x3c98
        MOVI48           R11, 8388607   # 0x3c9c
        SETP_EQ_NP       P2, R0, R5, R4   # 0x3ca2
        C_SHR            R6, R3   # 0x3ca6
        ANDI             R3, R6, 1   # 0x3ca8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3cac
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3cb0
        PAND             P0, 1, 0   # 0x3cb4
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x3cb6
        POR              P0, 1, 0   # 0x3cba
        PAND             P0, 2, 0   # 0x3cbc
        ADDI             R12, R0, -127   # 0x3cbe
        SHLI             R0, R12, 23   # 0x3cc2
        C_OR             R0, R2   # 0x3cc6
        LD_PRED_LOCAL    2, 240   # 0x3cc8
        POR              P0, 1, 0   # 0x3ccc
        ADDI_P           R6, 0, R6, 1   # 0x3cce
        LD_PRED_LOCAL    1, 232   # 0x3cd2
        MOV_P            R6, 0, R9, R0, R0   # 0x3cd6
        MOVI48           R1, 1065353216   # 0x3cda
        C_ADD            R0, R1   # 0x3ce0
        MOVI48           R1, 4294967169   # 0x3ce2
        SETP_LT_NP       P0, R0, R1, R12   # 0x3ce8
        MOV_P            R6, 0, R0, R0, R0   # 0x3cec
        LD_LOCAL         R0, 36   # 0x3cf0
        SHRI             R0, R0, 23   # 0x3cf4
        MOVI             R5, 24   # 0x3cf8
        LD_PRED_LOCAL    1, 236   # 0x3cfc
        SEL              R1, 0, R5, R9, R0   # 0x3d00
        SUB              R0, R1, R0, R0   # 0x3d04
        LD_LOCAL         R1, 40   # 0x3d08
        SHRI             R1, R1, 23   # 0x3d0c
        LD_PRED_LOCAL    1, 240   # 0x3d10
        SEL              R2, 0, R5, R9, R0   # 0x3d14
        C_SUB            R1, R2   # 0x3d18
        C_ADD            R0, R1   # 0x3d1a
        SHRI             R1, R14, 23   # 0x3d1c
        C_ADD            R1, R0   # 0x3d20
        FFMA_F0          R2, R8, R14, R10   # 0x3d22
        MOVI             R4, 1   # 0x3d26
        SUB              R0, R4, R1, R0   # 0x3d2a
        SETP_LT_NP       P0, R0, R5, R0   # 0x3d2e
        ST_PRED_LOCAL    1, 232   # 0x3d32
        MOV_P            R0, 0, R5, R0, R0   # 0x3d36
        ADDI             R3, R0, -1   # 0x3d3a
        SHL              R3, R4, R3, R0   # 0x3d3e
        C_SHL            R4, R0   # 0x3d42
        ADDI             R4, R4, -1   # 0x3d44
        AND              R5, R14, R11, R0   # 0x3d48
        MOVI48           R11, 2147483647   # 0x3d4c
        OR               R8, R5, R13, R0   # 0x3d52
        C_AND            R4, R8   # 0x3d56
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3d58
        ST_PRED_LOCAL    1, 236   # 0x3d5c
        MOVI48           R10, 1065353216   # 0x3d60
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3d66
        SHR              R0, R8, R0, R0   # 0x3d6a
        ANDI             R3, R0, 1   # 0x3d6e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3d72
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3d76
        PAND             P0, 1, 0   # 0x3d7a
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x3d7c
        POR              P0, 1, 0   # 0x3d80
        PAND             P0, 2, 0   # 0x3d82
        ADDI             R1, R1, -127   # 0x3d84
        SHLI             R2, R1, 23   # 0x3d88
        C_OR             R2, R5   # 0x3d8c
        LD_PRED_LOCAL    2, 232   # 0x3d8e
        POR              P0, 1, 0   # 0x3d92
        ADDI_P           R0, 0, R0, 1   # 0x3d94
        LD_PRED_LOCAL    1, 232   # 0x3d98
        MOV_P            R0, 0, R9, R0, R0   # 0x3d9c
        C_ADD            R2, R10   # 0x3da0
        MOVI48           R3, 4294967169   # 0x3da2
        SETP_LT_NP       P0, R0, R3, R1   # 0x3da8
        MOV_P            R0, 0, R2, R0, R0   # 0x3dac
        LD_LOCAL         R2, 172   # 0x3db0
        C_XOR            R2, R7   # 0x3db4
        MOVI             R3, 127   # 0x3db6
        SETP_LT_NP       P0, R0, R3, R12   # 0x3dba
        MOVI             R7, 127   # 0x3dbe
        MOVI48           R12, 2139095040   # 0x3dc2
        MOV_P            R6, 0, R12, R0, R0   # 0x3dc8
        LD_LOCAL         R5, 12   # 0x3dcc
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3dd0
        MOV_P            R6, 0, R9, R0, R0   # 0x3dd4
        LD_LOCAL         R4, 20   # 0x3dd8
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3ddc
        MOV_P            R6, 1, R9, R0, R0   # 0x3de0
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3de4
        MOV_P            R6, 1, R12, R0, R0   # 0x3de8
        MOVI48           R3, 2147483648   # 0x3dec
        C_AND            R2, R3   # 0x3df2
        MOVI48           R8, 2147483648   # 0x3df4
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3dfa
        C_MOV            R3, R4   # 0x3dfe
        MOV_P            R6, 1, R12, R0, R0   # 0x3e00
        OR               R4, R6, R2, R0   # 0x3e04
        SEL              R2, 0, R11, R4, R0   # 0x3e08
        MOV_P            R4, 1, R2, R0, R0   # 0x3e0c
        LD_LOCAL         R2, 176   # 0x3e10
        LD_LOCAL         R6, 28   # 0x3e14
        C_XOR            R2, R6   # 0x3e18
        SETP_LT_NP       P0, R0, R7, R1   # 0x3e1a
        MOV_P            R0, 0, R12, R0, R0   # 0x3e1e
        LD_LOCAL         R6, 16   # 0x3e22
        SETP_EQ_NP       P0, R0, R6, R12   # 0x3e26
        MOV_P            R0, 0, R9, R0, R0   # 0x3e2a
        LD_LOCAL         R7, 24   # 0x3e2e
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3e32
        MOV_P            R0, 1, R9, R0, R0   # 0x3e36
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3e3a
        MOV_P            R0, 1, R12, R0, R0   # 0x3e3e
        AND              R1, R2, R8, R0   # 0x3e42
        SETP_EQ_NP       P1, R0, R7, R12   # 0x3e46
        MOV_P            R0, 1, R12, R0, R0   # 0x3e4a
        OR               R11, R0, R1, R0   # 0x3e4e
        MOVI48           R1, 2147483647   # 0x3e52
        SEL              R0, 0, R1, R11, R0   # 0x3e58
        MOV_P            R11, 1, R0, R0, R0   # 0x3e5c
        OR               R0, R3, R5, R0   # 0x3e60
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e64
        MOV_P            R4, 0, R1, R0, R0   # 0x3e68
        OR               R0, R7, R6, R0   # 0x3e6c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3e70
        MOV_P            R11, 0, R1, R0, R0   # 0x3e74
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3e78
        MOV_P            R4, 0, R1, R0, R0   # 0x3e7c
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3e80
        MOV_P            R11, 0, R1, R0, R0   # 0x3e84
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3e88
        MOV_P            R4, 0, R1, R0, R0   # 0x3e8c
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x3e90
        MOV_P            R11, 0, R1, R0, R0   # 0x3e94
        C_FADD           R11, R11   # 0x3e98
        MOVI48           R0, 3212836864   # 0x3e9a
        C_FADD           R11, R0   # 0x3ea0
        C_FADD           R4, R4   # 0x3ea2
        MOVI48           R2, 1065353216   # 0x3ea4
        FSUB             R13, R2, R4, R0   # 0x3eaa
        MOVI48           R0, 1056964608   # 0x3eae
        C_FMUL           R13, R0   # 0x3eb4
        C_FMUL           R11, R0   # 0x3eb6
        MOVI48           R6, 1056964608   # 0x3eb8
        FMUL             R0, R11, R11, R0   # 0x3ebe
        FFMA_F0          R1, R13, R13, R0   # 0x3ec2
        C_FADD           R1, R2   # 0x3ec6
        MOVI48           R8, 1266679808   # 0x3ec8
        FMUL             R0, R1, R8, R0   # 0x3ece
        MOVI48           R14, 8388608   # 0x3ed2
        SETP_LT_U_NP     P0, R0, R1, R14   # 0x3ed8
        SEL              R0, 0, R0, R1, R0   # 0x3edc
        MOVI             R2, 24   # 0x3ee0
        SEL              R2, 0, R2, R9, R0   # 0x3ee4
        SHRI             R3, R0, 23   # 0x3ee8
        SUB              R2, R3, R2, R0   # 0x3eec
        MOVI48           R7, 8388607   # 0x3ef0
        C_AND            R0, R7   # 0x3ef6
        ADDI             R2, R2, -127   # 0x3ef8
        ANDI             R3, R2, 1   # 0x3efc
        SHLI             R3, R3, 23   # 0x3f00
        C_OR             R0, R3   # 0x3f04
        C_ADD            R0, R10   # 0x3f06
        RSQRT_F32        R3, R0, R0, R0   # 0x3f08
        FMUL             R4, R0, R3, R0   # 0x3f0c
        C_FMUL           R3, R6   # 0x3f10
        FNEG_F0          R5, R4, R0, R0   # 0x3f12
        FFMA_F0          R5, R5, R3, R6   # 0x3f16
        MOVI48           R9, 1056964608   # 0x3f1a
        FFMA_ACC_F0      R4, R4, R5   # 0x3f20
        FNEG_F0          R6, R4, R0, R0   # 0x3f22
        FFMA_ACC_F0      R0, R6, R4   # 0x3f26
        FFMA_ACC_F0      R3, R3, R5   # 0x3f28
        FFMA_F0          R0, R0, R3, R4   # 0x3f2a
        ANDI             R2, R2, 1022   # 0x3f2e
        SHLI             R2, R2, 22   # 0x3f32
        C_ADD            R0, R2   # 0x3f36
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3f38
        MOV_P            R0, 0, R1, R0, R0   # 0x3f3c
        MOVI48           R4, 2147483647   # 0x3f40
        AND              R2, R1, R4, R0   # 0x3f46
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3f4a
        MOV_P            R0, 0, R1, R0, R0   # 0x3f4e
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3f52
        SEL              R1, 0, R4, R0, R0   # 0x3f56
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3f5a
        MOV_P            R0, 0, R1, R0, R0   # 0x3f5e
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3f62
        MOV_P            R0, 0, R4, R0, R0   # 0x3f66
        AND              R1, R0, R4, R0   # 0x3f6a
        FMUL             R2, R1, R8, R0   # 0x3f6e
        SETP_LT_U_NP     P0, R0, R1, R14   # 0x3f72
        SEL              R3, 0, R2, R1, R0   # 0x3f76
        AND              R2, R3, R7, R0   # 0x3f7a
        OR               R4, R2, R10, R0   # 0x3f7e
        RCP_F32          R5, R4, R0, R0   # 0x3f82
        FNEG_F0          R2, R4, R0, R0   # 0x3f86
        MOVI48           R8, 1065353216   # 0x3f8a
        FFMA_F0          R6, R2, R5, R8   # 0x3f90
        FFMA_ACC_F0      R5, R5, R6   # 0x3f94
        FFMA_F0          R6, R2, R5, R8   # 0x3f96
        FFMA_ACC_F0      R5, R5, R6   # 0x3f9a
        FFMA_F0          R6, R2, R5, R8   # 0x3f9c
        FFMA_ACC_F0      R5, R6, R5   # 0x3fa0
        ADDI             R6, R5, -1   # 0x3fa2
        FSUB             R7, R5, R6, R0   # 0x3fa6
        C_FMUL           R7, R9   # 0x3faa
        MOVI48           R14, 1056964608   # 0x3fac
        FFMA_ACC_F0      R8, R2, R5   # 0x3fb2
        FFMA_F0          R4, R4, R7, R8   # 0x3fb4
        ANDI             R7, R5, 1   # 0x3fb8
        SETP_NE_NPI      P1, R0, R7, 0   # 0x3fbc
        SEL              R7, 1, R6, R5, R0   # 0x3fc0
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x3fc4
        SEL              R7, 2, R7, R5, R0   # 0x3fc8
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3fcc
        MOV_P            R7, 2, R6, R0, R0   # 0x3fd0
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x3fd4
        SEL              R4, 2, R7, R5, R0   # 0x3fd8
        ADDI             R6, R5, 1   # 0x3fdc
        FSUB             R5, R6, R5, R0   # 0x3fe0
        C_FMUL           R5, R14   # 0x3fe4
        SEL              R7, 1, R6, R4, R0   # 0x3fe6
        FFMA_F0          R5, R2, R5, R8   # 0x3fea
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3fee
        SEL              R7, 1, R7, R4, R0   # 0x3ff2
        MOVI             R9, 0   # 0x3ff6
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x3ffa
        MOV_P            R7, 1, R6, R0, R0   # 0x3ffe
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x4002
        MOV_P            R4, 1, R7, R0, R0   # 0x4006
        SHRI             R3, R3, 23   # 0x400a
        MOVI             R6, 24   # 0x400e
        SEL              R5, 0, R6, R9, R0   # 0x4012
        MOVI             R14, 0   # 0x4016
        SUB              R3, R5, R3, R0   # 0x401a
        SHRI             R5, R4, 23   # 0x401e
        C_ADD            R5, R3   # 0x4022
        MOVI48           R3, 4294967170   # 0x4024
        C_SUB            R3, R5   # 0x402a
        SETP_LT_NP       P0, R0, R6, R3   # 0x402c
        ST_PRED_LOCAL    1, 232   # 0x4030
        MOVI             R6, 24   # 0x4034
        MOV_P            R3, 0, R6, R0, R0   # 0x4038
        ADDI             R6, R3, -1   # 0x403c
        MOVI             R7, 1   # 0x4040
        SHL              R6, R7, R6, R0   # 0x4044
        C_SHL            R7, R3   # 0x4048
        MOVI48           R8, 8388607   # 0x404a
        C_AND            R8, R4   # 0x4050
        MOVI48           R9, 8388608   # 0x4052
        C_OR             R9, R8   # 0x4058
        SHR              R3, R9, R3, R0   # 0x405a
        ADDI             R7, R7, -1   # 0x405e
        C_AND            R7, R9   # 0x4062
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x4064
        ST_PRED_LOCAL    1, 236   # 0x4068
        SETP_EQ_NP       P2, R0, R7, R6   # 0x406c
        SHLI             R6, R5, 23   # 0x4070
        C_OR             R6, R8   # 0x4074
        MOVI             R8, 0   # 0x4076
        MOVI48           R7, 1065353216   # 0x407a
        ST_LOCAL         R7, 156   # 0x4080
        FFMA_F0          R2, R2, R4, R7   # 0x4084
        ANDI             R4, R3, 1   # 0x4088
        SETP_NE_NPI      P0, R0, R4, 0   # 0x408c
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4090
        PAND             P0, 1, 0   # 0x4094
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x4096
        POR              P0, 1, 0   # 0x409a
        PAND             P0, 2, 0   # 0x409c
        ADD              R2, R6, R10, R0   # 0x409e
        LD_PRED_LOCAL    2, 232   # 0x40a2
        POR              P0, 1, 0   # 0x40a6
        ADDI_P           R3, 0, R3, 1   # 0x40a8
        LD_PRED_LOCAL    1, 232   # 0x40ac
        MOV_P            R3, 0, R14, R0, R0   # 0x40b0
        MOVI48           R4, 4294967169   # 0x40b4
        SETP_LT_NP       P0, R0, R4, R5   # 0x40ba
        MOV_P            R3, 0, R2, R0, R0   # 0x40be
        MOVI             R2, 127   # 0x40c2
        SETP_LT_NP       P0, R0, R2, R5   # 0x40c6
        MOV_P            R3, 0, R12, R0, R0   # 0x40ca
        SETP_EQ_NP       P0, R0, R1, R12   # 0x40ce
        MOV_P            R3, 0, R14, R0, R0   # 0x40d2
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x40d6
        MOV_P            R3, 0, R12, R0, R0   # 0x40da
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x40de
        MOVI48           R1, 2147483648   # 0x40e2
        C_AND            R0, R1   # 0x40e8
        C_OR             R0, R3   # 0x40ea
        MOVI48           R1, 2147483647   # 0x40ec
        MOV_P            R0, 0, R1, R0, R0   # 0x40f2
        MOVI48           R1, 1080452710   # 0x40f6
        ST_LOCAL         R1, 28   # 0x40fc
        C_FMUL           R13, R0   # 0x4100
        ST_LOCAL         R13, 16   # 0x4102
        C_FMUL           R11, R0   # 0x4106
        ST_LOCAL         R11, 20   # 0x4108
        FNEG_F0          R11, R0, R0, R0   # 0x410c
        MOVI             R3, 0   # 0x4110
        MOVI             R4, 0   # 0x4114
        MOVI             R5, 0   # 0x4118
        MOVI             R0, 0   # 0x411c
        ST_LOCAL         R0, 32   # 0x4120
        ST_LOCAL         R0, 36   # 0x4124
        MOVI48           R0, 1065353216   # 0x4128
        ST_LOCAL         R0, 160   # 0x412e
        ST_LOCAL         R0, 164   # 0x4132
        MOVI             R0, 0   # 0x4136
        ST_LOCAL         R0, 120   # 0x413a
L413e:  ST_LOCAL         R11, 24   # 0x413e
        ST_LOCAL         R5, 136   # 0x4142
        ST_LOCAL         R4, 132   # 0x4146
        ST_LOCAL         R3, 128   # 0x414a
        FABS_F0          R1, R11, R0, R0   # 0x414e
        MOVI48           R13, 1266679808   # 0x4152
        C_FMUL           R1, R13   # 0x4158
        MOVI48           R0, 2147483647   # 0x415a
        AND              R2, R11, R0, R0   # 0x4160
        MOVI48           R11, 2147483647   # 0x4164
        ST_LOCAL         R2, 100   # 0x416a
        MOVI48           R14, 8388608   # 0x416e
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x4174
        ST_PRED_LOCAL    1, 236   # 0x4178
        ST_LOCAL         R1, 140   # 0x417c
        SEL              R0, 0, R1, R2, R0   # 0x4180
        ST_LOCAL         R0, 48   # 0x4184
        MOVI48           R9, 8388607   # 0x4188
        C_AND            R0, R9   # 0x418e
        C_OR             R0, R10   # 0x4190
        RCP_F32          R1, R0, R0, R0   # 0x4192
        FNEG_F0          R5, R0, R0, R0   # 0x4196
        FFMA_F0          R2, R5, R1, R10   # 0x419a
        FFMA_ACC_F0      R1, R1, R2   # 0x419e
        FFMA_F0          R2, R5, R1, R10   # 0x41a0
        FFMA_ACC_F0      R1, R1, R2   # 0x41a4
        FFMA_F0          R2, R5, R1, R10   # 0x41a6
        FFMA_F0          R2, R2, R1, R1   # 0x41aa
        ADDI             R3, R2, -1   # 0x41ae
        FSUB             R6, R2, R3, R0   # 0x41b2
        MOVI48           R1, 1056964608   # 0x41b6
        C_FMUL           R6, R1   # 0x41bc
        FFMA_F0          R4, R5, R2, R10   # 0x41be
        FFMA_F0          R0, R0, R6, R4   # 0x41c2
        ANDI             R6, R2, 1   # 0x41c6
        SETP_NE_NPI      P0, R0, R6, 0   # 0x41ca
        SEL              R6, 0, R3, R2, R0   # 0x41ce
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x41d2
        SEL              R6, 1, R6, R2, R0   # 0x41d6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x41da
        MOV_P            R6, 1, R3, R0, R0   # 0x41de
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x41e2
        SEL              R6, 1, R6, R2, R0   # 0x41e6
        ADDI             R0, R2, 1   # 0x41ea
        FSUB             R2, R0, R2, R0   # 0x41ee
        SEL              R3, 0, R0, R6, R0   # 0x41f2
        C_FMUL           R2, R1   # 0x41f6
        MOVI48           R12, 1056964608   # 0x41f8
        FFMA_F0          R2, R5, R2, R4   # 0x41fe
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x4202
        SEL              R7, 0, R3, R6, R0   # 0x4206
        SETP_LT_F_NP     P0, R0, R8, R2   # 0x420a
        MOV_P            R7, 0, R0, R0, R0   # 0x420e
        LD_LOCAL         R0, 20   # 0x4212
        ST_LOCAL         R0, 20   # 0x4216
        FABS_F0          R1, R0, R0, R0   # 0x421a
        C_FMUL           R1, R13   # 0x421e
        AND              R2, R0, R11, R0   # 0x4220
        ST_LOCAL         R2, 108   # 0x4224
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x4228
        ST_PRED_LOCAL    1, 232   # 0x422c
        ST_LOCAL         R1, 148   # 0x4230
        SEL              R0, 0, R1, R2, R0   # 0x4234
        ST_LOCAL         R0, 40   # 0x4238
        C_AND            R0, R9   # 0x423c
        OR               R8, R0, R10, R0   # 0x423e
        RCP_F32          R3, R8, R0, R0   # 0x4242
        FNEG_F0          R1, R8, R0, R0   # 0x4246
        ST_LOCAL         R1, 12   # 0x424a
        FFMA_F0          R9, R1, R3, R10   # 0x424e
        FFMA_ACC_F0      R3, R3, R9   # 0x4252
        FFMA_F0          R9, R1, R3, R10   # 0x4254
        FFMA_ACC_F0      R3, R3, R9   # 0x4258
        FFMA_F0          R9, R1, R3, R10   # 0x425a
        FFMA_ACC_F0      R3, R9, R3   # 0x425e
        MOVI48           R0, 1065353216   # 0x4260
        ADDI             R10, R3, -1   # 0x4266
        FSUB             R11, R3, R10, R0   # 0x426a
        C_FMUL           R11, R12   # 0x426e
        FFMA_F0          R9, R1, R3, R0   # 0x4270
        FFMA_F0          R8, R8, R11, R9   # 0x4274
        ANDI             R11, R3, 1   # 0x4278
        SETP_NE_NPI      P1, R0, R11, 0   # 0x427c
        SEL              R11, 1, R10, R3, R0   # 0x4280
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x4284
        SEL              R12, 0, R11, R3, R0   # 0x4288
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x428c
        MOV_P            R12, 0, R10, R0, R0   # 0x4290
        LD_LOCAL         R1, 16   # 0x4294
        ST_LOCAL         R1, 16   # 0x4298
        FABS_F0          R0, R1, R0, R0   # 0x429c
        C_FMUL           R0, R13   # 0x42a0
        MOVI48           R2, 2147483647   # 0x42a2
        C_AND            R1, R2   # 0x42a8
        ST_LOCAL         R1, 104   # 0x42aa
        SETP_LT_U_NP     P0, R0, R1, R14   # 0x42ae
        ST_PRED_LOCAL    1, 240   # 0x42b2
        ST_LOCAL         R0, 144   # 0x42b6
        SEL              R10, 0, R0, R1, R0   # 0x42ba
        MOVI48           R0, 8388607   # 0x42be
        AND              R8, R10, R0, R0   # 0x42c4
        MOVI48           R0, 1065353216   # 0x42c8
        OR               R14, R8, R0, R0   # 0x42ce
        RCP_F32          R11, R14, R0, R0   # 0x42d2
        FNEG_F0          R8, R14, R0, R0   # 0x42d6
        FFMA_F0          R13, R8, R11, R0   # 0x42da
        FFMA_ACC_F0      R11, R11, R13   # 0x42de
        FFMA_F0          R13, R8, R11, R0   # 0x42e0
        FFMA_ACC_F0      R11, R11, R13   # 0x42e4
        FFMA_F0          R13, R8, R11, R0   # 0x42e6
        MOVI48           R2, 1065353216   # 0x42ea
        FFMA_F0          R13, R13, R11, R11   # 0x42f0
        ADDI             R1, R13, -1   # 0x42f4
        FSUB             R0, R13, R1, R0   # 0x42f8
        MOVI48           R11, 1056964608   # 0x42fc
        C_FMUL           R0, R11   # 0x4302
        FFMA_F0          R11, R8, R13, R2   # 0x4304
        FFMA_F0          R0, R14, R0, R11   # 0x4308
        ANDI             R14, R13, 1   # 0x430c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x4310
        SEL              R14, 0, R1, R13, R0   # 0x4314
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x4318
        SEL              R2, 2, R14, R13, R0   # 0x431c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4320
        MOV_P            R2, 2, R1, R0, R0   # 0x4324
        MOVI             R14, 0   # 0x4328
        SETP_LT_F_NP     P2, R0, R14, R4   # 0x432c
        MOV_P            R6, 2, R7, R0, R0   # 0x4330
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x4334
        SEL              R7, 2, R12, R3, R0   # 0x4338
        ADDI             R0, R3, 1   # 0x433c
        FSUB             R1, R0, R3, R0   # 0x4340
        SEL              R3, 1, R0, R7, R0   # 0x4344
        MOVI48           R12, 1056964608   # 0x4348
        C_FMUL           R1, R12   # 0x434e
        LD_LOCAL         R4, 12   # 0x4350
        FFMA_F0          R1, R4, R1, R9   # 0x4354
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4358
        SEL              R3, 1, R3, R7, R0   # 0x435c
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x4360
        MOV_P            R3, 1, R0, R0, R0   # 0x4364
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x4368
        SEL              R1, 1, R2, R13, R0   # 0x436c
        ADDI             R0, R13, 1   # 0x4370
        FSUB             R2, R0, R13, R0   # 0x4374
        C_FMUL           R2, R12   # 0x4378
        SEL              R4, 0, R0, R1, R0   # 0x437a
        FFMA_F0          R2, R8, R2, R11   # 0x437e
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x4382
        SEL              R4, 0, R4, R1, R0   # 0x4386
        MOVI             R12, 0   # 0x438a
        SETP_LT_F_NP     P0, R0, R12, R2   # 0x438e
        MOV_P            R4, 0, R0, R0, R0   # 0x4392
        SETP_LT_F_NP     P0, R0, R12, R11   # 0x4396
        MOV_P            R1, 0, R4, R0, R0   # 0x439a
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x439e
        MOV_P            R7, 0, R3, R0, R0   # 0x43a2
        LD_LOCAL         R0, 48   # 0x43a6
        SHRI             R0, R0, 23   # 0x43aa
        MOVI             R9, 24   # 0x43ae
        LD_PRED_LOCAL    1, 236   # 0x43b2
        SEL              R2, 0, R9, R12, R0   # 0x43b6
        SUB              R0, R2, R0, R0   # 0x43ba
        SHRI             R2, R6, 23   # 0x43be
        ADD              R3, R2, R0, R0   # 0x43c2
        MOVI48           R0, 4294967170   # 0x43c6
        C_SUB            R0, R3   # 0x43cc
        SETP_LT_NP       P0, R0, R9, R0   # 0x43ce
        ST_PRED_LOCAL    1, 236   # 0x43d2
        MOV_P            R0, 0, R9, R0, R0   # 0x43d6
        MOVI             R14, 1   # 0x43da
        SHL              R2, R14, R0, R0   # 0x43de
        ADDI             R2, R2, -1   # 0x43e2
        MOVI48           R4, 1065353216   # 0x43e6
        FFMA_F0          R5, R5, R6, R4   # 0x43ec
        MOVI48           R4, 8388607   # 0x43f0
        C_AND            R6, R4   # 0x43f6
        MOVI48           R4, 8388608   # 0x43f8
        C_OR             R4, R6   # 0x43fe
        C_AND            R2, R4   # 0x4400
        C_SHR            R4, R0   # 0x4402
        ADDI             R0, R0, -1   # 0x4404
        SHL              R0, R14, R0, R0   # 0x4408
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x440c
        ST_PRED_LOCAL    1, 244   # 0x4410
        SETP_EQ_NP       P1, R0, R2, R0   # 0x4414
        SHLI             R0, R3, 23   # 0x4418
        C_OR             R0, R6   # 0x441c
        ANDI             R2, R4, 1   # 0x441e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4422
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x4426
        PAND             P0, 2, 0   # 0x442a
        MOVI             R13, 0   # 0x442c
        SETP_LT_F_NP     P2, R0, R13, R5   # 0x4430
        POR              P0, 2, 0   # 0x4434
        PAND             P0, 1, 0   # 0x4436
        LD_PRED_LOCAL    2, 240   # 0x4438
        POR              P0, 1, 0   # 0x443c
        ADDI_P           R4, 0, R4, 1   # 0x443e
        LD_PRED_LOCAL    1, 236   # 0x4442
        MOV_P            R4, 0, R12, R0, R0   # 0x4446
        MOVI48           R5, 1065353216   # 0x444a
        C_ADD            R0, R5   # 0x4450
        MOVI48           R2, 4294967169   # 0x4452
        SETP_LT_NP       P0, R0, R2, R3   # 0x4458
        MOV_P            R4, 0, R0, R0, R0   # 0x445c
        SHRI             R0, R10, 23   # 0x4460
        LD_PRED_LOCAL    1, 240   # 0x4464
        SEL              R2, 0, R9, R12, R0   # 0x4468
        SUB              R0, R2, R0, R0   # 0x446c
        SHRI             R2, R1, 23   # 0x4470
        ADD              R6, R2, R0, R0   # 0x4474
        MOVI48           R0, 4294967170   # 0x4478
        C_SUB            R0, R6   # 0x447e
        SETP_LT_NP       P0, R0, R9, R0   # 0x4480
        ST_PRED_LOCAL    1, 236   # 0x4484
        MOV_P            R0, 0, R9, R0, R0   # 0x4488
        SHL              R2, R14, R0, R0   # 0x448c
        ADDI             R2, R2, -1   # 0x4490
        FFMA_ACC_F0      R5, R8, R1   # 0x4494
        MOVI48           R8, 8388607   # 0x4496
        C_AND            R8, R1   # 0x449c
        MOVI48           R11, 8388608   # 0x449e
        OR               R1, R8, R11, R0   # 0x44a4
        C_AND            R2, R1   # 0x44a8
        C_SHR            R1, R0   # 0x44aa
        ADDI             R0, R0, -1   # 0x44ac
        SHL              R0, R14, R0, R0   # 0x44b0
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x44b4
        ST_PRED_LOCAL    1, 240   # 0x44b8
        SETP_EQ_NP       P2, R0, R2, R0   # 0x44bc
        SHLI             R0, R6, 23   # 0x44c0
        C_OR             R0, R8   # 0x44c4
        ANDI             R2, R1, 1   # 0x44c6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x44ca
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x44ce
        PAND             P0, 1, 0   # 0x44d2
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x44d4
        POR              P0, 1, 0   # 0x44d8
        PAND             P0, 2, 0   # 0x44da
        LD_PRED_LOCAL    2, 236   # 0x44dc
        POR              P0, 1, 0   # 0x44e0
        ADDI_P           R1, 0, R1, 1   # 0x44e2
        LD_PRED_LOCAL    1, 236   # 0x44e6
        MOV_P            R1, 0, R12, R0, R0   # 0x44ea
        MOVI48           R8, 1065353216   # 0x44ee
        C_ADD            R0, R8   # 0x44f4
        MOVI48           R2, 4294967169   # 0x44f6
        SETP_LT_NP       P0, R0, R2, R6   # 0x44fc
        MOV_P            R1, 0, R0, R0, R0   # 0x4500
        LD_LOCAL         R0, 40   # 0x4504
        SHRI             R0, R0, 23   # 0x4508
        LD_PRED_LOCAL    1, 232   # 0x450c
        SEL              R2, 0, R9, R12, R0   # 0x4510
        SUB              R0, R2, R0, R0   # 0x4514
        SHRI             R2, R7, 23   # 0x4518
        C_ADD            R2, R0   # 0x451c
        MOVI48           R0, 4294967170   # 0x451e
        SUB              R5, R0, R2, R0   # 0x4524
        SETP_LT_NP       P0, R0, R9, R5   # 0x4528
        ST_PRED_LOCAL    1, 232   # 0x452c
        MOVI             R14, 24   # 0x4530
        MOV_P            R5, 0, R9, R0, R0   # 0x4534
        MOVI             R9, 1   # 0x4538
        LD_LOCAL         R0, 12   # 0x453c
        FFMA_ACC_F0      R8, R0, R7   # 0x4540
        MOVI48           R13, 1065353216   # 0x4542
        MOVI48           R0, 8388607   # 0x4548
        C_AND            R7, R0   # 0x454e
        SHL              R0, R9, R5, R0   # 0x4550
        ADDI             R0, R0, -1   # 0x4554
        OR               R10, R7, R11, R0   # 0x4558
        AND              R11, R10, R0, R0   # 0x455c
        SHR              R0, R10, R5, R0   # 0x4560
        ADDI             R5, R5, -1   # 0x4564
        SHL              R5, R9, R5, R0   # 0x4568
        SETP_LT_U_NP     P0, R0, R5, R11   # 0x456c
        ST_PRED_LOCAL    1, 236   # 0x4570
        SETP_EQ_NP       P0, R0, R11, R5   # 0x4574
        ST_PRED_LOCAL    1, 240   # 0x4578
        MOVI48           R11, 8388607   # 0x457c
        SHLI             R5, R2, 23   # 0x4582
        C_OR             R5, R7   # 0x4586
        ANDI             R7, R0, 1   # 0x4588
        SETP_NE_NPI      P0, R0, R7, 0   # 0x458c
        MOVI             R7, 0   # 0x4590
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x4594
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x4598
        PAND             P0, 2, 0   # 0x459c
        POR              P0, 1, 0   # 0x459e
        LD_PRED_LOCAL    2, 236   # 0x45a0
        PAND             P0, 1, 0   # 0x45a4
        C_ADD            R5, R13   # 0x45a6
        LD_PRED_LOCAL    2, 232   # 0x45a8
        POR              P0, 1, 0   # 0x45ac
        ADDI_P           R0, 0, R0, 1   # 0x45ae
        LD_PRED_LOCAL    1, 232   # 0x45b2
        MOV_P            R0, 0, R12, R0, R0   # 0x45b6
        MOVI48           R7, 4294967169   # 0x45ba
        SETP_LT_NP       P0, R0, R7, R2   # 0x45c0
        MOV_P            R0, 0, R5, R0, R0   # 0x45c4
        MOVI             R5, 127   # 0x45c8
        SETP_LT_NP       P0, R0, R5, R3   # 0x45cc
        SETP_LT_NP       P1, R0, R5, R6   # 0x45d0
        SETP_LT_NP       P2, R0, R5, R2   # 0x45d4
        MOVI48           R3, 2139095040   # 0x45d8
        MOV_P            R0, 2, R3, R0, R0   # 0x45de
        MOV_P            R1, 1, R3, R0, R0   # 0x45e2
        LD_LOCAL         R7, 104   # 0x45e6
        SETP_EQ_NP       P1, R0, R7, R3   # 0x45ea
        MOV_P            R1, 1, R12, R0, R0   # 0x45ee
        LD_LOCAL         R6, 108   # 0x45f2
        SETP_EQ_NP       P1, R0, R6, R3   # 0x45f6
        MOV_P            R0, 1, R12, R0, R0   # 0x45fa
        MOV_P            R4, 0, R3, R0, R0   # 0x45fe
        LD_LOCAL         R5, 100   # 0x4602
        SETP_EQ_NP       P0, R0, R5, R3   # 0x4606
        MOV_P            R4, 0, R12, R0, R0   # 0x460a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x460e
        MOV_P            R4, 0, R3, R0, R0   # 0x4612
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4616
        MOV_P            R0, 0, R3, R0, R0   # 0x461a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x461e
        C_MOV            R2, R7   # 0x4622
        MOV_P            R1, 0, R3, R0, R0   # 0x4624
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x4628
        SETP_LT_U_NP     P1, R0, R3, R6   # 0x462c
        SETP_LT_U_NP     P2, R0, R3, R5   # 0x4630
        MOVI48           R5, 2147483648   # 0x4634
        LD_LOCAL         R2, 24   # 0x463a
        C_AND            R2, R5   # 0x463e
        LD_LOCAL         R3, 20   # 0x4640
        C_AND            R3, R5   # 0x4644
        LD_LOCAL         R6, 16   # 0x4646
        C_AND            R5, R6   # 0x464a
        C_OR             R5, R1   # 0x464c
        C_OR             R3, R0   # 0x464e
        C_OR             R2, R4   # 0x4650
        MOVI48           R0, 2147483647   # 0x4652
        MOV_P            R2, 2, R0, R0, R0   # 0x4658
        MOV_P            R3, 1, R0, R0, R0   # 0x465c
        MOV_P            R5, 0, R0, R0, R0   # 0x4660
        MOVI48           R1, 4294967295   # 0x4664
        MOVI48           R0, 4294967295   # 0x466a
        ST_LOCAL         R0, 40   # 0x4670
        ST_GLOBAL        R1, R15, 100   # 0x4674
        MOVI48           R0, 1900671690   # 0x4678
        ST_LOCAL         R0, 12   # 0x467e
        LD_LOCAL         R0, 28   # 0x4682
        FNEG_F0          R0, R0, R0, R0   # 0x4686
        ST_LOCAL         R2, 72   # 0x468a
        C_FMUL           R0, R2   # 0x468e
        ST_LOCAL         R0, 76   # 0x4690
        LD_LOCAL         R0, 32   # 0x4694
        FNEG_F0          R0, R0, R0, R0   # 0x4698
        ST_LOCAL         R5, 64   # 0x469c
        C_FMUL           R0, R5   # 0x46a0
        ST_LOCAL         R0, 80   # 0x46a2
        LD_LOCAL         R0, 36   # 0x46a6
        FNEG_F0          R0, R0, R0, R0   # 0x46aa
        ST_LOCAL         R3, 68   # 0x46ae
        C_FMUL           R0, R3   # 0x46b2
        ST_LOCAL         R0, 84   # 0x46b4
L46b8:  MOVI             R0, 32   # 0x46b8
        SUB              R1, R0, R12, R0   # 0x46bc
        MOVI48           R0, 321332815   # 0x46c0
        SHL              R1, R0, R1, R0   # 0x46c6
        MOVI48           R4, 642665631   # 0x46ca
        SHR              R2, R4, R12, R0   # 0x46d0
        C_OR             R1, R2   # 0x46d4
        ADDI             R2, R12, -32   # 0x46d6
        SHR              R2, R0, R2, R0   # 0x46da
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x46de
        MOV_P            R2, 0, R1, R0, R0   # 0x46e2
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x46e6
        MOV_P            R2, 0, R4, R0, R0   # 0x46ea
        ANDI             R1, R2, 1   # 0x46ee
        SETP_NE_NPI      P0, R0, R1, 0   # 0x46f2
        BRA_PRED         4, L48b2   # 0x46f6
        MOVI             R0, 2   # 0x46fa
        LD_GLOBAL        R5, R0, 28   # 0x46fe
        SHLI             R1, R12, 3   # 0x4702
        ADDI             R1, R1, 2816   # 0x4706
        LD_GLOBAL_IDX    R13, R5, R1, 0, 0   # 0x470a
        ADDI             R0, R12, 1   # 0x470e
        ST_LOCAL         R0, 48   # 0x4712
        MULI             R8, R13, 24   # 0x4716
        ADDI             R2, R8, 3328   # 0x471a
        LD_GLOBAL_IDX    R3, R5, R2, 0, 0   # 0x471e
        ADDI             R2, R8, 3340   # 0x4722
        LD_GLOBAL_IDX    R2, R5, R2, 0, 0   # 0x4726
        MULI             R0, R0, 24   # 0x472a
        ADDI             R6, R0, 3328   # 0x472e
        LD_GLOBAL_IDX    R6, R5, R6, 0, 0   # 0x4732
        ADDI             R7, R0, 3340   # 0x4736
        LD_GLOBAL_IDX    R7, R5, R7, 0, 0   # 0x473a
        LD_LOCAL         R1, 72   # 0x473e
        ST_LOCAL         R9, 52   # 0x4742
        LD_LOCAL         R9, 76   # 0x4746
        FFMA_F0          R4, R7, R1, R9   # 0x474a
        ST_LOCAL         R4, 56   # 0x474e
        FFMA_F0          R12, R6, R1, R9   # 0x4752
        FFMA_F0          R4, R2, R1, R9   # 0x4756
        FFMA_F0          R14, R3, R1, R9   # 0x475a
        ADDI             R3, R0, 3320   # 0x475e
        LD_GLOBAL_IDX    R3, R5, R3, 0, 0   # 0x4762
        ADDI             R6, R8, 3320   # 0x4766
        LD_GLOBAL_IDX    R7, R5, R6, 0, 0   # 0x476a
        ADDI             R6, R8, 3332   # 0x476e
        LD_GLOBAL_IDX    R11, R5, R6, 0, 0   # 0x4772
        ADDI             R6, R0, 3332   # 0x4776
        LD_GLOBAL_IDX    R6, R5, R6, 0, 0   # 0x477a
        LD_LOCAL         R1, 68   # 0x477e
        LD_LOCAL         R2, 84   # 0x4782
        FFMA_F0          R6, R6, R1, R2   # 0x4786
        ST_LOCAL         R6, 60   # 0x478a
        FFMA_F0          R11, R11, R1, R2   # 0x478e
        FFMA_F0          R7, R7, R1, R2   # 0x4792
        FFMA_F0          R3, R3, R1, R2   # 0x4796
        ADDI             R10, R8, 3336   # 0x479a
        ADDI             R8, R8, 3324   # 0x479e
        LD_GLOBAL_IDX    R9, R5, R8, 0, 0   # 0x47a2
        LD_GLOBAL_IDX    R10, R5, R10, 0, 0   # 0x47a6
        ADDI             R8, R0, 3324   # 0x47aa
        LD_GLOBAL_IDX    R8, R5, R8, 0, 0   # 0x47ae
        ADDI             R0, R0, 3336   # 0x47b2
        LD_GLOBAL_IDX    R0, R5, R0, 0, 0   # 0x47b6
        LD_LOCAL         R2, 64   # 0x47ba
        LD_LOCAL         R1, 80   # 0x47be
        FFMA_F0          R6, R0, R2, R1   # 0x47c2
        FFMA_F0          R5, R8, R2, R1   # 0x47c6
        FFMA_F0          R8, R10, R2, R1   # 0x47ca
        FFMA_F0          R9, R9, R2, R1   # 0x47ce
        FMAX             R10, R9, R8, R0   # 0x47d2
        C_FMIN           R9, R8   # 0x47d6
        FMAX             R8, R7, R11, R0   # 0x47d8
        C_FMIN           R7, R11   # 0x47dc
        FMAX             R11, R5, R6, R0   # 0x47de
        LD_LOCAL         R2, 60   # 0x47e2
        FMAX             R0, R3, R2, R0   # 0x47e6
        C_FMIN           R0, R11   # 0x47ea
        MOVI48           R11, 8388607   # 0x47ec
        C_FMAX           R7, R9   # 0x47f2
        C_FMIN           R8, R10   # 0x47f4
        FMIN             R9, R14, R4, R0   # 0x47f6
        C_FMAX           R14, R4   # 0x47fa
        LD_LOCAL         R1, 56   # 0x47fc
        FMAX             R4, R12, R1, R0   # 0x4800
        LD_LOCAL         R10, 12   # 0x4804
        C_FMIN           R4, R10   # 0x4808
        C_FMIN           R14, R10   # 0x480a
        C_FMIN           R14, R8   # 0x480c
        MOVI             R8, 0   # 0x480e
        C_FMAX           R9, R8   # 0x4812
        C_FMAX           R9, R7   # 0x4814
        C_FMIN           R4, R0   # 0x4816
        C_FMIN           R5, R6   # 0x4818
        C_FMIN           R3, R2   # 0x481a
        C_FMAX           R3, R5   # 0x481c
        C_FMIN           R12, R1   # 0x481e
        C_FMAX           R12, R8   # 0x4820
        C_FMAX           R12, R3   # 0x4822
        SETP_LE_F_NP     P1, R0, R12, R4   # 0x4824
        SETP_LT_F_NP     P0, R0, R9, R12   # 0x4828
        ST_PRED_LOCAL    1, 236   # 0x482c
        SETP_LE_F_NP     P0, R0, R9, R14   # 0x4830
        ST_PRED_LOCAL    1, 232   # 0x4834
        PAND             P2, 1, 0   # 0x4838
        MOVI             R3, 24   # 0x483a
        LD_LOCAL         R5, 52   # 0x483e
        SEL              R0, 2, R5, R3, R0   # 0x4842
        LD_LOCAL         R1, 48   # 0x4846
        LD_PRED_LOCAL    1, 236   # 0x484a
        SEL              R2, 0, R1, R13, R0   # 0x484e
        ST_GLOBAL_IDX    R2, R15, R0, 1, 100   # 0x4852
        SEL              R0, 0, R13, R1, R0   # 0x4856
        MOV_P            R13, 1, R1, R0, R0   # 0x485a
        LD_PRED_LOCAL    1, 232   # 0x485e
        POR              P1, 1, 0   # 0x4862
        ADDI             R4, R5, -1   # 0x4864
        SEL              R2, 1, R3, R4, R0   # 0x4868
        MOVI             R14, 24   # 0x486c
        MOV_P            R2, 2, R3, R0, R0   # 0x4870
        LD_GLOBAL_IDX    R12, R15, R2, 1, 100   # 0x4874
        MOV_P            R12, 1, R13, R0, R0   # 0x4878
        MOV_P            R4, 1, R5, R0, R0   # 0x487c
        ADDI             R1, R5, 1   # 0x4880
        MOV_P            R4, 2, R1, R0, R0   # 0x4884
        MOV_P            R12, 2, R0, R0, R0   # 0x4888
        LD_LOCAL         R0, 44   # 0x488c
        C_ADDI           R0, 1   # 0x4890
        ST_LOCAL         R0, 44   # 0x4892
        SETP_NE_NPI      P0, R0, R12, -1   # 0x4896
        C_MOV            R9, R4   # 0x489a
        BRA_PRED         0, L46b8   # 0x489c
        MOVI48           R12, 4294967295   # 0x48a0
        SETP_EQ_NPI      P0, R0, R12, -1   # 0x48a6
        BRA_PRED         4, L48bc   # 0x48aa
        BRA              L4ac6   # 0x48ae
L48b2:  C_MOV            R4, R9   # 0x48b2
        SETP_EQ_NPI      P0, R0, R12, -1   # 0x48b4
        BRA_PRED         0, L4ac6   # 0x48b8
L48bc:  MOVI48           R10, 2147483647   # 0x48bc
        MOVI48           R13, 8388608   # 0x48c2
        MOVI             R8, 0   # 0x48c8
L48cc:  MOVI             R0, 32   # 0x48cc
        SUB              R1, R0, R12, R0   # 0x48d0
        MOVI48           R3, 321332815   # 0x48d4
        SHL              R0, R3, R1, R0   # 0x48da
        MOVI48           R6, 642665631   # 0x48de
        SHR              R2, R6, R12, R0   # 0x48e4
        C_OR             R0, R2   # 0x48e8
        ADDI             R2, R12, -32   # 0x48ea
        C_SHR            R3, R2   # 0x48ee
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x48f0
        MOV_P            R3, 0, R0, R0, R0   # 0x48f4
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x48f8
        MOV_P            R3, 0, R6, R0, R0   # 0x48fc
        ANDI             R0, R3, 1   # 0x4900
        SETP_NE_NPI      P0, R0, R0, 0   # 0x4904
        BRA_PRED         0, L4acc   # 0x4908
        MOVI48           R3, 1826150832   # 0x490c
        SHL              R0, R3, R1, R0   # 0x4912
        MOVI48           R5, 3652301664   # 0x4916
        SHR              R1, R5, R12, R0   # 0x491c
        C_OR             R0, R1   # 0x4920
        SHR              R2, R3, R2, R0   # 0x4922
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x4926
        MOV_P            R2, 0, R0, R0, R0   # 0x492a
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x492e
        MOV_P            R2, 0, R5, R0, R0   # 0x4932
        MOVI             R0, 2   # 0x4936
        LD_GLOBAL        R0, R0, 28   # 0x493a
        C_SHLI           R12, 3   # 0x493e
        ADDI             R1, R12, 2820   # 0x4940
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x4944
        ADDI             R3, R12, 2816   # 0x4948
        LD_GLOBAL_IDX    R9, R0, R3, 0, 0   # 0x494c
        ANDI             R0, R2, 1   # 0x4950
        SETP_NE_NPI      P0, R0, R0, 0   # 0x4954
        BRA_PRED         4, L4aac   # 0x4958
        ADD              R12, R9, R1, R0   # 0x495c
L4960:  MULI             R0, R9, 40   # 0x4960
        MOVI             R1, 2   # 0x4964
        LD_GLOBAL        R2, R1, 28   # 0x4968
        LD_GLOBAL_IDX    R1, R2, R0, 0, 4   # 0x496c
        LD_LOCAL         R3, 32   # 0x4970
        FSUB             R3, R3, R1, R0   # 0x4974
        LD_GLOBAL_IDX    R1, R2, R0, 0, 0   # 0x4978
        LD_LOCAL         R5, 36   # 0x497c
        FSUB             R5, R5, R1, R0   # 0x4980
        LD_LOCAL         R1, 20   # 0x4984
        FMUL             R1, R1, R5, R0   # 0x4988
        LD_LOCAL         R6, 16   # 0x498c
        FFMA_ACC_F0      R1, R3, R6   # 0x4990
        LD_GLOBAL_IDX    R6, R2, R0, 0, 8   # 0x4992
        LD_LOCAL         R7, 28   # 0x4996
        FSUB             R6, R7, R6, R0   # 0x499a
        LD_LOCAL         R7, 24   # 0x499e
        FFMA_ACC_F0      R1, R6, R7   # 0x49a2
        C_FMUL           R5, R5   # 0x49a4
        FFMA_F0          R3, R3, R3, R5   # 0x49a6
        FFMA_ACC_F0      R3, R6, R6   # 0x49aa
        LD_GLOBAL_IDX    R0, R2, R0, 0, 12   # 0x49ac
        FNEG_F0          R2, R0, R0, R0   # 0x49b0
        FFMA_F0          R0, R0, R2, R3   # 0x49b4
        FNEG_F0          R0, R0, R0, R0   # 0x49b8
        FFMA_F0          R2, R1, R1, R0   # 0x49bc
        SETP_LT_F_NP     P0, R0, R8, R2   # 0x49c0
        BRA_PRED         4, L4aa2   # 0x49c4
        SETP_LT_U_NP     P0, R0, R2, R13   # 0x49c8
        SEL              R0, 0, R14, R8, R0   # 0x49cc
        MOVI48           R3, 1266679808   # 0x49d0
        FMUL             R3, R2, R3, R0   # 0x49d6
        SEL              R3, 0, R3, R2, R0   # 0x49da
        AND              R5, R3, R11, R0   # 0x49de
        SHRI             R3, R3, 23   # 0x49e2
        SUB              R0, R3, R0, R0   # 0x49e6
        ADDI             R0, R0, -127   # 0x49ea
        ANDI             R3, R0, 1   # 0x49ee
        SHLI             R3, R3, 23   # 0x49f2
        C_OR             R3, R5   # 0x49f6
        MOVI48           R5, 1065353216   # 0x49f8
        C_ADD            R3, R5   # 0x49fe
        RSQRT_F32        R5, R3, R0, R0   # 0x4a00
        FMUL             R6, R3, R5, R0   # 0x4a04
        MOVI48           R8, 1056964608   # 0x4a08
        C_FMUL           R5, R8   # 0x4a0e
        FNEG_F0          R7, R6, R0, R0   # 0x4a10
        FFMA_F0          R7, R7, R5, R8   # 0x4a14
        FFMA_ACC_F0      R6, R6, R7   # 0x4a18
        FNEG_F0          R8, R6, R0, R0   # 0x4a1a
        FFMA_ACC_F0      R3, R8, R6   # 0x4a1e
        MOVI             R8, 0   # 0x4a20
        FFMA_ACC_F0      R5, R5, R7   # 0x4a24
        FFMA_F0          R3, R3, R5, R6   # 0x4a26
        ANDI             R0, R0, 1022   # 0x4a2a
        SHLI             R0, R0, 22   # 0x4a2e
        C_ADD            R0, R3   # 0x4a32
        MOVI48           R6, 2139095040   # 0x4a34
        SETP_EQ_NP       P0, R0, R2, R6   # 0x4a3a
        MOV_P            R0, 0, R2, R0, R0   # 0x4a3e
        AND              R3, R2, R10, R0   # 0x4a42
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4a46
        MOV_P            R0, 0, R2, R0, R0   # 0x4a4a
        SETP_LT_NPI      P0, R0, R2, 0   # 0x4a4e
        SEL              R2, 0, R10, R0, R0   # 0x4a52
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4a56
        MOV_P            R0, 0, R2, R0, R0   # 0x4a5a
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x4a5e
        MOV_P            R0, 0, R10, R0, R0   # 0x4a62
        FNEG_F0          R2, R1, R0, R0   # 0x4a66
        FSUB             R1, R0, R1, R0   # 0x4a6a
        FSUB             R0, R2, R0, R0   # 0x4a6e
        MOVI48           R3, 953267991   # 0x4a72
        SETP_LE_F_NP     P0, R0, R0, R3   # 0x4a78
        MOV_P            R0, 0, R1, R0, R0   # 0x4a7c
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x4a80
        LD_LOCAL         R2, 12   # 0x4a84
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x4a88
        PAND             P0, 0, 1   # 0x4a8c
        LD_LOCAL         R1, 40   # 0x4a8e
        MOV_P            R1, 0, R9, R0, R0   # 0x4a92
        ST_LOCAL         R1, 40   # 0x4a96
        MOV_P            R2, 0, R0, R0, R0   # 0x4a9a
        ST_LOCAL         R2, 12   # 0x4a9e
L4aa2:  C_ADDI           R9, 1   # 0x4aa2
        SETP_LT_NP       P0, R0, R9, R12   # 0x4aa4
        BRA_PRED         0, L4960   # 0x4aa8
L4aac:  LD_LOCAL         R0, 44   # 0x4aac
        C_ADDI           R0, 1   # 0x4ab0
        ST_LOCAL         R0, 44   # 0x4ab2
        ADDI             R4, R4, -1   # 0x4ab6
        LD_GLOBAL_IDX    R12, R15, R4, 1, 100   # 0x4aba
        SETP_EQ_NPI      P0, R0, R12, -1   # 0x4abe
        BRA_PRED         4, L48cc   # 0x4ac2
L4ac6:  MOVI48           R12, 4294967295   # 0x4ac6
L4acc:  C_MOV            R9, R4   # 0x4acc
        SETP_NE_NPI      P0, R0, R12, -1   # 0x4ace
        BRA_PRED         0, L46b8   # 0x4ad2
        LD_LOCAL         R13, 20   # 0x4ad6
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x4ada
        BRA_PRED         4, L4cf6   # 0x4ade
        MOVI48           R0, 3212836864   # 0x4ae2
        LD_LOCAL         R1, 36   # 0x4ae8
        FSUB             R12, R0, R1, R0   # 0x4aec
        MOVI48           R0, 8388608   # 0x4af0
        LD_LOCAL         R14, 108   # 0x4af6
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4afa
        ST_PRED_LOCAL    1, 232   # 0x4afe
        MOVI48           R9, 8388608   # 0x4b02
        LD_LOCAL         R0, 148   # 0x4b08
        SEL              R0, 0, R0, R14, R0   # 0x4b0c
        AND              R2, R0, R11, R0   # 0x4b10
        MOVI48           R8, 1065353216   # 0x4b14
        OR               R6, R2, R8, R0   # 0x4b1a
        RCP_F32          R2, R6, R0, R0   # 0x4b1e
        FNEG_F0          R4, R6, R0, R0   # 0x4b22
        FFMA_F0          R3, R4, R2, R8   # 0x4b26
        FFMA_ACC_F0      R2, R2, R3   # 0x4b2a
        FABS_F0          R3, R12, R0, R0   # 0x4b2c
        MOVI48           R1, 1266679808   # 0x4b30
        C_FMUL           R3, R1   # 0x4b36
        FFMA_F0          R5, R4, R2, R8   # 0x4b38
        FFMA_F0          R7, R2, R5, R2   # 0x4b3c
        MOVI48           R1, 2147483647   # 0x4b40
        AND              R2, R12, R1, R0   # 0x4b46
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x4b4a
        SEL              R5, 1, R3, R2, R0   # 0x4b4e
        AND              R3, R5, R11, R0   # 0x4b52
        C_OR             R3, R8   # 0x4b56
        FMUL             R8, R3, R7, R0   # 0x4b58
        FFMA_F0          R9, R4, R8, R3   # 0x4b5c
        FFMA_F0          R7, R9, R7, R8   # 0x4b60
        ADDI             R8, R7, -1   # 0x4b64
        FSUB             R9, R7, R8, R0   # 0x4b68
        MOVI48           R1, 1056964608   # 0x4b6c
        C_FMUL           R9, R1   # 0x4b72
        FFMA_F0          R10, R4, R7, R3   # 0x4b74
        FFMA_F0          R6, R6, R9, R10   # 0x4b78
        ANDI             R9, R7, 1   # 0x4b7c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4b80
        SEL              R9, 2, R8, R7, R0   # 0x4b84
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4b88
        SEL              R9, 0, R9, R7, R0   # 0x4b8c
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4b90
        MOV_P            R9, 0, R8, R0, R0   # 0x4b94
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4b98
        SEL              R6, 0, R9, R7, R0   # 0x4b9c
        ADDI             R8, R7, 1   # 0x4ba0
        FSUB             R7, R8, R7, R0   # 0x4ba4
        C_FMUL           R7, R1   # 0x4ba8
        SEL              R9, 2, R8, R6, R0   # 0x4baa
        FFMA_F0          R7, R4, R7, R10   # 0x4bae
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4bb2
        MOVI48           R11, 8388607   # 0x4bb6
        SEL              R9, 0, R9, R6, R0   # 0x4bbc
        MOVI             R1, 0   # 0x4bc0
        SETP_LT_F_NP     P0, R0, R1, R7   # 0x4bc4
        MOV_P            R9, 0, R8, R0, R0   # 0x4bc8
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x4bcc
        MOV_P            R6, 0, R9, R0, R0   # 0x4bd0
        SHRI             R7, R0, 23   # 0x4bd4
        MOVI             R0, 0   # 0x4bd8
        MOVI             R1, 24   # 0x4bdc
        LD_PRED_LOCAL    1, 232   # 0x4be0
        SEL              R8, 0, R1, R0, R0   # 0x4be4
        SUB              R7, R8, R7, R0   # 0x4be8
        SHRI             R5, R5, 23   # 0x4bec
        SEL              R8, 1, R1, R0, R0   # 0x4bf0
        C_SUB            R5, R8   # 0x4bf4
        C_ADD            R5, R7   # 0x4bf6
        SHRI             R7, R6, 23   # 0x4bf8
        C_ADD            R5, R7   # 0x4bfc
        MOVI             R9, 1   # 0x4bfe
        SUB              R7, R9, R5, R0   # 0x4c02
        SETP_LT_NP       P0, R0, R1, R7   # 0x4c06
        ST_PRED_LOCAL    1, 232   # 0x4c0a
        MOV_P            R7, 0, R1, R0, R0   # 0x4c0e
        FFMA_F0          R4, R4, R6, R3   # 0x4c12
        C_AND            R6, R11   # 0x4c16
        ADDI             R3, R7, -1   # 0x4c18
        SHL              R3, R9, R3, R0   # 0x4c1c
        SHL              R8, R9, R7, R0   # 0x4c20
        ADDI             R8, R8, -1   # 0x4c24
        MOVI48           R1, 8388608   # 0x4c28
        OR               R9, R6, R1, R0   # 0x4c2e
        C_AND            R8, R9   # 0x4c32
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x4c34
        ST_PRED_LOCAL    1, 236   # 0x4c38
        MOVI48           R10, 1065353216   # 0x4c3c
        SETP_EQ_NP       P0, R0, R8, R3   # 0x4c42
        ST_PRED_LOCAL    1, 240   # 0x4c46
        MOVI             R1, 0   # 0x4c4a
        SHR              R3, R9, R7, R0   # 0x4c4e
        ANDI             R7, R3, 1   # 0x4c52
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4c56
        SETP_LT_F_NP     P1, R0, R1, R4   # 0x4c5a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4c5e
        PAND             P0, 2, 0   # 0x4c62
        POR              P0, 1, 0   # 0x4c64
        LD_PRED_LOCAL    2, 236   # 0x4c66
        PAND             P0, 1, 0   # 0x4c6a
        ADDI             R4, R5, -127   # 0x4c6c
        SHLI             R5, R4, 23   # 0x4c70
        C_OR             R5, R6   # 0x4c74
        LD_PRED_LOCAL    2, 232   # 0x4c76
        POR              P0, 1, 0   # 0x4c7a
        C_ADD            R5, R10   # 0x4c7c
        ADDI_P           R3, 0, R3, 1   # 0x4c7e
        LD_PRED_LOCAL    1, 232   # 0x4c82
        MOV_P            R3, 0, R0, R0, R0   # 0x4c86
        MOVI48           R1, 4294967169   # 0x4c8a
        SETP_LT_NP       P0, R0, R1, R4   # 0x4c90
        MOV_P            R3, 0, R5, R0, R0   # 0x4c94
        XOR              R1, R12, R13, R0   # 0x4c98
        MOVI48           R5, 2147483648   # 0x4c9c
        C_AND            R1, R5   # 0x4ca2
        MOVI             R5, 127   # 0x4ca4
        SETP_LT_NP       P0, R0, R5, R4   # 0x4ca8
        MOVI48           R5, 2139095040   # 0x4cac
        MOV_P            R3, 0, R5, R0, R0   # 0x4cb2
        SETP_EQ_NP       P0, R0, R14, R5   # 0x4cb6
        MOV_P            R3, 0, R0, R0, R0   # 0x4cba
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4cbe
        MOV_P            R3, 1, R0, R0, R0   # 0x4cc2
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4cc6
        MOV_P            R3, 1, R5, R0, R0   # 0x4cca
        SETP_EQ_NP       P1, R0, R2, R5   # 0x4cce
        MOV_P            R3, 1, R5, R0, R0   # 0x4cd2
        C_OR             R1, R3   # 0x4cd6
        MOVI48           R3, 2147483647   # 0x4cd8
        SEL              R3, 0, R3, R1, R0   # 0x4cde
        MOV_P            R1, 1, R3, R0, R0   # 0x4ce2
        OR               R3, R2, R14, R0   # 0x4ce6
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x4cea
        SETP_LT_U_NP     P1, R0, R5, R14   # 0x4cee
        BRA              L4f00   # 0x4cf2
L4cf6:  MOVI48           R0, 8388608   # 0x4cf6
        LD_LOCAL         R12, 108   # 0x4cfc
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x4d00
        ST_PRED_LOCAL    1, 232   # 0x4d04
        MOVI48           R9, 8388608   # 0x4d08
        LD_LOCAL         R0, 148   # 0x4d0e
        SEL              R0, 0, R0, R12, R0   # 0x4d12
        AND              R1, R0, R11, R0   # 0x4d16
        MOVI48           R8, 1065353216   # 0x4d1a
        OR               R6, R1, R8, R0   # 0x4d20
        RCP_F32          R1, R6, R0, R0   # 0x4d24
        FNEG_F0          R4, R6, R0, R0   # 0x4d28
        FFMA_F0          R2, R4, R1, R8   # 0x4d2c
        FFMA_F0          R2, R1, R2, R1   # 0x4d30
        LD_LOCAL         R1, 36   # 0x4d34
        FSUB             R14, R8, R1, R0   # 0x4d38
        FABS_F0          R3, R14, R0, R0   # 0x4d3c
        MOVI48           R1, 1266679808   # 0x4d40
        C_FMUL           R3, R1   # 0x4d46
        FFMA_F0          R5, R4, R2, R8   # 0x4d48
        FFMA_F0          R7, R2, R5, R2   # 0x4d4c
        MOVI48           R1, 2147483647   # 0x4d50
        AND              R2, R14, R1, R0   # 0x4d56
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x4d5a
        SEL              R5, 1, R3, R2, R0   # 0x4d5e
        AND              R3, R5, R11, R0   # 0x4d62
        C_OR             R3, R8   # 0x4d66
        FMUL             R8, R3, R7, R0   # 0x4d68
        FFMA_F0          R9, R4, R8, R3   # 0x4d6c
        FFMA_F0          R7, R9, R7, R8   # 0x4d70
        ADDI             R8, R7, -1   # 0x4d74
        FSUB             R9, R7, R8, R0   # 0x4d78
        MOVI48           R1, 1056964608   # 0x4d7c
        C_FMUL           R9, R1   # 0x4d82
        FFMA_F0          R10, R4, R7, R3   # 0x4d84
        FFMA_F0          R6, R6, R9, R10   # 0x4d88
        ANDI             R9, R7, 1   # 0x4d8c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4d90
        SEL              R9, 2, R8, R7, R0   # 0x4d94
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4d98
        SEL              R9, 0, R9, R7, R0   # 0x4d9c
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4da0
        MOV_P            R9, 0, R8, R0, R0   # 0x4da4
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4da8
        SEL              R6, 0, R9, R7, R0   # 0x4dac
        ADDI             R8, R7, 1   # 0x4db0
        FSUB             R7, R8, R7, R0   # 0x4db4
        C_FMUL           R7, R1   # 0x4db8
        SEL              R9, 2, R8, R6, R0   # 0x4dba
        FFMA_F0          R7, R4, R7, R10   # 0x4dbe
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4dc2
        MOVI48           R11, 8388607   # 0x4dc6
        SEL              R9, 0, R9, R6, R0   # 0x4dcc
        MOVI             R13, 0   # 0x4dd0
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x4dd4
        MOV_P            R9, 0, R8, R0, R0   # 0x4dd8
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x4ddc
        MOV_P            R6, 0, R9, R0, R0   # 0x4de0
        SHRI             R0, R0, 23   # 0x4de4
        MOVI             R1, 24   # 0x4de8
        LD_PRED_LOCAL    1, 232   # 0x4dec
        SEL              R7, 0, R1, R13, R0   # 0x4df0
        SUB              R0, R7, R0, R0   # 0x4df4
        SHRI             R5, R5, 23   # 0x4df8
        SEL              R7, 1, R1, R13, R0   # 0x4dfc
        C_SUB            R5, R7   # 0x4e00
        C_ADD            R0, R5   # 0x4e02
        SHRI             R5, R6, 23   # 0x4e04
        C_ADD            R5, R0   # 0x4e08
        MOVI             R0, 1   # 0x4e0a
        SUB              R7, R0, R5, R0   # 0x4e0e
        SETP_LT_NP       P0, R0, R1, R7   # 0x4e12
        ST_PRED_LOCAL    1, 232   # 0x4e16
        MOV_P            R7, 0, R1, R0, R0   # 0x4e1a
        FFMA_F0          R4, R4, R6, R3   # 0x4e1e
        C_AND            R6, R11   # 0x4e22
        ADDI             R3, R7, -1   # 0x4e24
        SHL              R3, R0, R3, R0   # 0x4e28
        SHL              R8, R0, R7, R0   # 0x4e2c
        ADDI             R8, R8, -1   # 0x4e30
        MOVI48           R1, 8388608   # 0x4e34
        OR               R9, R6, R1, R0   # 0x4e3a
        C_AND            R8, R9   # 0x4e3e
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x4e40
        ST_PRED_LOCAL    1, 236   # 0x4e44
        MOVI48           R10, 1065353216   # 0x4e48
        SETP_EQ_NP       P0, R0, R8, R3   # 0x4e4e
        ST_PRED_LOCAL    1, 240   # 0x4e52
        MOVI             R8, 0   # 0x4e56
        SHR              R3, R9, R7, R0   # 0x4e5a
        ANDI             R7, R3, 1   # 0x4e5e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4e62
        SETP_LT_F_NP     P1, R0, R8, R4   # 0x4e66
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4e6a
        PAND             P0, 2, 0   # 0x4e6e
        POR              P0, 1, 0   # 0x4e70
        LD_PRED_LOCAL    2, 236   # 0x4e72
        PAND             P0, 1, 0   # 0x4e76
        ADDI             R4, R5, -127   # 0x4e78
        SHLI             R5, R4, 23   # 0x4e7c
        C_OR             R5, R6   # 0x4e80
        LD_PRED_LOCAL    2, 232   # 0x4e82
        POR              P0, 1, 0   # 0x4e86
        C_ADD            R5, R10   # 0x4e88
        ADDI_P           R3, 0, R3, 1   # 0x4e8a
        LD_PRED_LOCAL    1, 232   # 0x4e8e
        MOV_P            R3, 0, R8, R0, R0   # 0x4e92
        MOVI48           R1, 4294967169   # 0x4e96
        SETP_LT_NP       P0, R0, R1, R4   # 0x4e9c
        MOV_P            R3, 0, R5, R0, R0   # 0x4ea0
        MOVI             R1, 127   # 0x4ea4
        SETP_LT_NP       P0, R0, R1, R4   # 0x4ea8
        MOVI48           R5, 2139095040   # 0x4eac
        MOV_P            R3, 0, R5, R0, R0   # 0x4eb2
        SETP_EQ_NP       P0, R0, R12, R5   # 0x4eb6
        MOV_P            R3, 0, R8, R0, R0   # 0x4eba
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4ebe
        MOV_P            R3, 1, R8, R0, R0   # 0x4ec2
        LD_LOCAL         R1, 20   # 0x4ec6
        C_XOR            R1, R14   # 0x4eca
        MOVI48           R4, 2147483648   # 0x4ecc
        C_AND            R1, R4   # 0x4ed2
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4ed4
        MOV_P            R3, 1, R5, R0, R0   # 0x4ed8
        SETP_EQ_NP       P1, R0, R2, R5   # 0x4edc
        MOV_P            R3, 1, R5, R0, R0   # 0x4ee0
        C_OR             R1, R3   # 0x4ee4
        MOVI48           R3, 2147483647   # 0x4ee6
        SEL              R3, 0, R3, R1, R0   # 0x4eec
        MOV_P            R1, 1, R3, R0, R0   # 0x4ef0
        OR               R3, R2, R12, R0   # 0x4ef4
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x4ef8
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x4efc
L4f00:  SETP_EQ_NPI      P2, R0, R3, 0   # 0x4f00
        MOVI48           R2, 2147483647   # 0x4f04
        MOV_P            R1, 2, R2, R0, R0   # 0x4f0a
        MOV_P            R1, 1, R2, R0, R0   # 0x4f0e
        MOV_P            R1, 0, R2, R0, R0   # 0x4f12
        MOVI48           R3, 4294967295   # 0x4f16
        LD_LOCAL         R2, 12   # 0x4f1c
        SETP_LT_F_NP     P0, R0, R1, R2   # 0x4f20
        BRA_PRED         4, L4f2e   # 0x4f24
        ST_LOCAL         R1, 12   # 0x4f28
        C_MOV            R3, R0   # 0x4f2c
L4f2e:  ST_LOCAL         R3, 48   # 0x4f2e
        LD_LOCAL         R0, 16   # 0x4f32
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4f36
        BRA_PRED         4, L5162   # 0x4f3a
        MOVI48           R0, 3212836864   # 0x4f3e
        LD_LOCAL         R1, 32   # 0x4f44
        FSUB             R14, R0, R1, R0   # 0x4f48
        MOVI48           R0, 8388608   # 0x4f4c
        LD_LOCAL         R12, 104   # 0x4f52
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x4f56
        ST_PRED_LOCAL    1, 232   # 0x4f5a
        MOVI48           R8, 8388608   # 0x4f5e
        LD_LOCAL         R0, 144   # 0x4f64
        SEL              R3, 0, R0, R12, R0   # 0x4f68
        AND              R1, R3, R11, R0   # 0x4f6c
        OR               R6, R1, R10, R0   # 0x4f70
        RCP_F32          R2, R6, R0, R0   # 0x4f74
        FNEG_F0          R1, R6, R0, R0   # 0x4f78
        FFMA_F0          R4, R1, R2, R10   # 0x4f7c
        FFMA_ACC_F0      R2, R2, R4   # 0x4f80
        FABS_F0          R4, R14, R0, R0   # 0x4f82
        MOVI48           R0, 1266679808   # 0x4f86
        C_FMUL           R4, R0   # 0x4f8c
        FFMA_F0          R5, R1, R2, R10   # 0x4f8e
        FFMA_F0          R7, R2, R5, R2   # 0x4f92
        MOVI48           R0, 2147483647   # 0x4f96
        AND              R2, R14, R0, R0   # 0x4f9c
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x4fa0
        SEL              R5, 1, R4, R2, R0   # 0x4fa4
        AND              R4, R5, R11, R0   # 0x4fa8
        C_OR             R4, R10   # 0x4fac
        FMUL             R8, R4, R7, R0   # 0x4fae
        FFMA_F0          R9, R1, R8, R4   # 0x4fb2
        FFMA_F0          R7, R9, R7, R8   # 0x4fb6
        ADDI             R8, R7, -1   # 0x4fba
        FSUB             R9, R7, R8, R0   # 0x4fbe
        MOVI48           R0, 1056964608   # 0x4fc2
        C_FMUL           R9, R0   # 0x4fc8
        FFMA_F0          R10, R1, R7, R4   # 0x4fca
        FFMA_F0          R6, R6, R9, R10   # 0x4fce
        ANDI             R9, R7, 1   # 0x4fd2
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4fd6
        SEL              R9, 2, R8, R7, R0   # 0x4fda
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4fde
        SEL              R9, 0, R9, R7, R0   # 0x4fe2
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4fe6
        MOV_P            R9, 0, R8, R0, R0   # 0x4fea
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4fee
        SEL              R6, 0, R9, R7, R0   # 0x4ff2
        ADDI             R8, R7, 1   # 0x4ff6
        FSUB             R7, R8, R7, R0   # 0x4ffa
        C_FMUL           R7, R0   # 0x4ffe
        SEL              R9, 2, R8, R6, R0   # 0x5000
        FFMA_F0          R7, R1, R7, R10   # 0x5004
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5008
        MOVI48           R11, 8388607   # 0x500c
        SEL              R9, 0, R9, R6, R0   # 0x5012
        MOVI             R13, 0   # 0x5016
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x501a
        MOV_P            R9, 0, R8, R0, R0   # 0x501e
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x5022
        MOVI48           R10, 1065353216   # 0x5026
        MOV_P            R6, 0, R9, R0, R0   # 0x502c
        SHRI             R3, R3, 23   # 0x5030
        MOVI             R0, 24   # 0x5034
        LD_PRED_LOCAL    1, 232   # 0x5038
        SEL              R7, 0, R0, R13, R0   # 0x503c
        SUB              R3, R7, R3, R0   # 0x5040
        SHRI             R5, R5, 23   # 0x5044
        SEL              R7, 1, R0, R13, R0   # 0x5048
        C_SUB            R5, R7   # 0x504c
        C_ADD            R3, R5   # 0x504e
        SHRI             R5, R6, 23   # 0x5050
        C_ADD            R3, R5   # 0x5054
        MOVI             R8, 1   # 0x5056
        SUB              R5, R8, R3, R0   # 0x505a
        SETP_LT_NP       P0, R0, R0, R5   # 0x505e
        ST_PRED_LOCAL    1, 232   # 0x5062
        MOV_P            R5, 0, R0, R0, R0   # 0x5066
        FFMA_ACC_F0      R4, R1, R6   # 0x506a
        C_AND            R6, R11   # 0x506c
        ADDI             R1, R5, -1   # 0x506e
        SHL              R1, R8, R1, R0   # 0x5072
        SHL              R7, R8, R5, R0   # 0x5076
        ADDI             R7, R7, -1   # 0x507a
        MOVI48           R0, 8388608   # 0x507e
        OR               R8, R6, R0, R0   # 0x5084
        C_AND            R7, R8   # 0x5088
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x508a
        ST_PRED_LOCAL    1, 236   # 0x508e
        SETP_EQ_NP       P0, R0, R7, R1   # 0x5092
        ST_PRED_LOCAL    1, 240   # 0x5096
        SHR              R1, R8, R5, R0   # 0x509a
        MOVI             R7, 0   # 0x509e
        ANDI             R5, R1, 1   # 0x50a2
        SETP_NE_NPI      P0, R0, R5, 0   # 0x50a6
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x50aa
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x50ae
        PAND             P0, 2, 0   # 0x50b2
        POR              P0, 1, 0   # 0x50b4
        LD_PRED_LOCAL    2, 236   # 0x50b6
        PAND             P0, 1, 0   # 0x50ba
        ADDI             R3, R3, -127   # 0x50bc
        SHLI             R4, R3, 23   # 0x50c0
        C_OR             R4, R6   # 0x50c4
        LD_PRED_LOCAL    2, 232   # 0x50c6
        POR              P0, 1, 0   # 0x50ca
        C_ADD            R4, R10   # 0x50cc
        ADDI_P           R1, 0, R1, 1   # 0x50ce
        LD_PRED_LOCAL    1, 232   # 0x50d2
        MOV_P            R1, 0, R7, R0, R0   # 0x50d6
        MOVI48           R0, 4294967169   # 0x50da
        SETP_LT_NP       P0, R0, R0, R3   # 0x50e0
        MOV_P            R1, 0, R4, R0, R0   # 0x50e4
        MOVI             R0, 127   # 0x50e8
        SETP_LT_NP       P0, R0, R0, R3   # 0x50ec
        MOVI48           R4, 2139095040   # 0x50f0
        MOV_P            R1, 0, R4, R0, R0   # 0x50f6
        SETP_EQ_NP       P0, R0, R12, R4   # 0x50fa
        MOV_P            R1, 0, R7, R0, R0   # 0x50fe
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5102
        MOV_P            R1, 1, R7, R0, R0   # 0x5106
        LD_LOCAL         R0, 16   # 0x510a
        C_XOR            R0, R14   # 0x510e
        MOVI48           R3, 2147483648   # 0x5110
        C_AND            R0, R3   # 0x5116
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5118
        MOV_P            R1, 1, R4, R0, R0   # 0x511c
        SETP_EQ_NP       P1, R0, R2, R4   # 0x5120
        MOV_P            R1, 1, R4, R0, R0   # 0x5124
        C_OR             R1, R0   # 0x5128
        MOVI48           R0, 2147483647   # 0x512a
        SEL              R0, 0, R0, R1, R0   # 0x5130
        MOV_P            R1, 1, R0, R0, R0   # 0x5134
        OR               R0, R2, R12, R0   # 0x5138
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x513c
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x5140
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5144
        MOVI48           R0, 2147483647   # 0x5148
        MOV_P            R1, 2, R0, R0, R0   # 0x514e
        MOV_P            R1, 1, R0, R0, R0   # 0x5152
        MOV_P            R1, 0, R0, R0, R0   # 0x5156
        MOVI             R0, 2   # 0x515a
        BRA              L537a   # 0x515e
L5162:  MOVI48           R0, 8388608   # 0x5162
        LD_LOCAL         R12, 104   # 0x5168
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x516c
        ST_PRED_LOCAL    1, 232   # 0x5170
        MOVI48           R8, 8388608   # 0x5174
        LD_LOCAL         R0, 144   # 0x517a
        SEL              R3, 0, R0, R12, R0   # 0x517e
        AND              R0, R3, R11, R0   # 0x5182
        OR               R6, R0, R10, R0   # 0x5186
        RCP_F32          R0, R6, R0, R0   # 0x518a
        FNEG_F0          R2, R6, R0, R0   # 0x518e
        FFMA_F0          R1, R2, R0, R10   # 0x5192
        FFMA_ACC_F0      R0, R0, R1   # 0x5196
        LD_LOCAL         R1, 32   # 0x5198
        FSUB             R14, R10, R1, R0   # 0x519c
        FABS_F0          R4, R14, R0, R0   # 0x51a0
        MOVI48           R1, 1266679808   # 0x51a4
        C_FMUL           R4, R1   # 0x51aa
        FFMA_F0          R5, R2, R0, R10   # 0x51ac
        FFMA_F0          R7, R0, R5, R0   # 0x51b0
        MOVI48           R0, 2147483647   # 0x51b4
        C_AND            R0, R14   # 0x51ba
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x51bc
        SEL              R5, 1, R4, R0, R0   # 0x51c0
        AND              R4, R5, R11, R0   # 0x51c4
        C_OR             R4, R10   # 0x51c8
        FMUL             R8, R4, R7, R0   # 0x51ca
        FFMA_F0          R9, R2, R8, R4   # 0x51ce
        FFMA_F0          R7, R9, R7, R8   # 0x51d2
        ADDI             R8, R7, -1   # 0x51d6
        FSUB             R9, R7, R8, R0   # 0x51da
        MOVI48           R1, 1056964608   # 0x51de
        C_FMUL           R9, R1   # 0x51e4
        FFMA_F0          R10, R2, R7, R4   # 0x51e6
        FFMA_F0          R6, R6, R9, R10   # 0x51ea
        ANDI             R9, R7, 1   # 0x51ee
        SETP_NE_NPI      P2, R0, R9, 0   # 0x51f2
        SEL              R9, 2, R8, R7, R0   # 0x51f6
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x51fa
        SEL              R9, 0, R9, R7, R0   # 0x51fe
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5202
        MOV_P            R9, 0, R8, R0, R0   # 0x5206
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x520a
        SEL              R6, 0, R9, R7, R0   # 0x520e
        ADDI             R8, R7, 1   # 0x5212
        FSUB             R7, R8, R7, R0   # 0x5216
        C_FMUL           R7, R1   # 0x521a
        SEL              R9, 2, R8, R6, R0   # 0x521c
        FFMA_F0          R7, R2, R7, R10   # 0x5220
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5224
        MOVI48           R11, 8388607   # 0x5228
        SEL              R9, 0, R9, R6, R0   # 0x522e
        MOVI             R13, 0   # 0x5232
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5236
        MOV_P            R9, 0, R8, R0, R0   # 0x523a
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x523e
        MOVI48           R10, 1065353216   # 0x5242
        MOV_P            R6, 0, R9, R0, R0   # 0x5248
        SHRI             R3, R3, 23   # 0x524c
        MOVI             R1, 24   # 0x5250
        LD_PRED_LOCAL    1, 232   # 0x5254
        SEL              R7, 0, R1, R13, R0   # 0x5258
        SUB              R3, R7, R3, R0   # 0x525c
        SHRI             R5, R5, 23   # 0x5260
        SEL              R7, 1, R1, R13, R0   # 0x5264
        C_SUB            R5, R7   # 0x5268
        C_ADD            R3, R5   # 0x526a
        SHRI             R5, R6, 23   # 0x526c
        C_ADD            R3, R5   # 0x5270
        MOVI             R8, 1   # 0x5272
        SUB              R5, R8, R3, R0   # 0x5276
        SETP_LT_NP       P0, R0, R1, R5   # 0x527a
        ST_PRED_LOCAL    1, 232   # 0x527e
        MOV_P            R5, 0, R1, R0, R0   # 0x5282
        FFMA_ACC_F0      R4, R2, R6   # 0x5286
        C_AND            R6, R11   # 0x5288
        ADDI             R2, R5, -1   # 0x528a
        SHL              R2, R8, R2, R0   # 0x528e
        SHL              R7, R8, R5, R0   # 0x5292
        ADDI             R7, R7, -1   # 0x5296
        MOVI48           R1, 8388608   # 0x529a
        OR               R8, R6, R1, R0   # 0x52a0
        C_AND            R7, R8   # 0x52a4
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x52a6
        ST_PRED_LOCAL    1, 236   # 0x52aa
        SETP_EQ_NP       P0, R0, R7, R2   # 0x52ae
        ST_PRED_LOCAL    1, 240   # 0x52b2
        SHR              R2, R8, R5, R0   # 0x52b6
        MOVI             R7, 0   # 0x52ba
        ANDI             R5, R2, 1   # 0x52be
        SETP_NE_NPI      P0, R0, R5, 0   # 0x52c2
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x52c6
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x52ca
        PAND             P0, 2, 0   # 0x52ce
        POR              P0, 1, 0   # 0x52d0
        LD_PRED_LOCAL    2, 236   # 0x52d2
        PAND             P0, 1, 0   # 0x52d6
        ADDI             R3, R3, -127   # 0x52d8
        SHLI             R4, R3, 23   # 0x52dc
        C_OR             R4, R6   # 0x52e0
        LD_PRED_LOCAL    2, 232   # 0x52e2
        POR              P0, 1, 0   # 0x52e6
        C_ADD            R4, R10   # 0x52e8
        ADDI_P           R2, 0, R2, 1   # 0x52ea
        LD_PRED_LOCAL    1, 232   # 0x52ee
        MOV_P            R2, 0, R7, R0, R0   # 0x52f2
        MOVI48           R1, 4294967169   # 0x52f6
        SETP_LT_NP       P0, R0, R1, R3   # 0x52fc
        MOV_P            R2, 0, R4, R0, R0   # 0x5300
        MOVI             R1, 127   # 0x5304
        SETP_LT_NP       P0, R0, R1, R3   # 0x5308
        MOVI48           R4, 2139095040   # 0x530c
        MOV_P            R2, 0, R4, R0, R0   # 0x5312
        SETP_EQ_NP       P0, R0, R12, R4   # 0x5316
        MOV_P            R2, 0, R7, R0, R0   # 0x531a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x531e
        MOV_P            R2, 1, R7, R0, R0   # 0x5322
        LD_LOCAL         R1, 16   # 0x5326
        C_XOR            R1, R14   # 0x532a
        MOVI48           R3, 2147483648   # 0x532c
        C_AND            R1, R3   # 0x5332
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5334
        MOV_P            R2, 1, R4, R0, R0   # 0x5338
        SETP_EQ_NP       P1, R0, R0, R4   # 0x533c
        MOV_P            R2, 1, R4, R0, R0   # 0x5340
        C_OR             R1, R2   # 0x5344
        MOVI48           R2, 2147483647   # 0x5346
        SEL              R2, 0, R2, R1, R0   # 0x534c
        MOV_P            R1, 1, R2, R0, R0   # 0x5350
        OR               R2, R0, R12, R0   # 0x5354
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x5358
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x535c
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x5360
        MOVI48           R0, 2147483647   # 0x5364
        MOV_P            R1, 2, R0, R0, R0   # 0x536a
        MOV_P            R1, 1, R0, R0, R0   # 0x536e
        MOV_P            R1, 0, R0, R0, R0   # 0x5372
        MOVI             R0, 3   # 0x5376
L537a:  LD_LOCAL         R2, 12   # 0x537a
        SETP_LT_F_NP     P0, R0, R1, R2   # 0x537e
        BRA_PRED         4, L538e   # 0x5382
        ST_LOCAL         R1, 12   # 0x5386
        ST_LOCAL         R0, 48   # 0x538a
L538e:  LD_LOCAL         R0, 24   # 0x538e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5392
        BRA_PRED         4, L55bc   # 0x5396
        MOVI48           R0, 3212836864   # 0x539a
        LD_LOCAL         R1, 28   # 0x53a0
        FSUB             R14, R0, R1, R0   # 0x53a4
        MOVI48           R0, 8388608   # 0x53a8
        LD_LOCAL         R12, 100   # 0x53ae
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x53b2
        ST_PRED_LOCAL    1, 232   # 0x53b6
        MOVI48           R8, 8388608   # 0x53ba
        LD_LOCAL         R0, 140   # 0x53c0
        SEL              R3, 0, R0, R12, R0   # 0x53c4
        AND              R1, R3, R11, R0   # 0x53c8
        OR               R6, R1, R10, R0   # 0x53cc
        RCP_F32          R2, R6, R0, R0   # 0x53d0
        FNEG_F0          R1, R6, R0, R0   # 0x53d4
        FFMA_F0          R4, R1, R2, R10   # 0x53d8
        FFMA_ACC_F0      R2, R2, R4   # 0x53dc
        FABS_F0          R4, R14, R0, R0   # 0x53de
        MOVI48           R0, 1266679808   # 0x53e2
        C_FMUL           R4, R0   # 0x53e8
        FFMA_F0          R5, R1, R2, R10   # 0x53ea
        FFMA_F0          R7, R2, R5, R2   # 0x53ee
        MOVI48           R0, 2147483647   # 0x53f2
        AND              R2, R14, R0, R0   # 0x53f8
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x53fc
        SEL              R5, 1, R4, R2, R0   # 0x5400
        AND              R4, R5, R11, R0   # 0x5404
        C_OR             R4, R10   # 0x5408
        FMUL             R8, R4, R7, R0   # 0x540a
        FFMA_F0          R9, R1, R8, R4   # 0x540e
        FFMA_F0          R7, R9, R7, R8   # 0x5412
        ADDI             R8, R7, -1   # 0x5416
        FSUB             R9, R7, R8, R0   # 0x541a
        MOVI48           R0, 1056964608   # 0x541e
        C_FMUL           R9, R0   # 0x5424
        FFMA_F0          R10, R1, R7, R4   # 0x5426
        FFMA_F0          R6, R6, R9, R10   # 0x542a
        ANDI             R9, R7, 1   # 0x542e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5432
        SEL              R9, 2, R8, R7, R0   # 0x5436
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x543a
        SEL              R9, 0, R9, R7, R0   # 0x543e
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5442
        MOV_P            R9, 0, R8, R0, R0   # 0x5446
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x544a
        SEL              R6, 0, R9, R7, R0   # 0x544e
        ADDI             R8, R7, 1   # 0x5452
        FSUB             R7, R8, R7, R0   # 0x5456
        C_FMUL           R7, R0   # 0x545a
        SEL              R9, 2, R8, R6, R0   # 0x545c
        FFMA_F0          R7, R1, R7, R10   # 0x5460
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5464
        MOVI48           R11, 8388607   # 0x5468
        SEL              R9, 0, R9, R6, R0   # 0x546e
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5472
        MOV_P            R9, 0, R8, R0, R0   # 0x5476
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x547a
        MOVI48           R10, 1065353216   # 0x547e
        MOV_P            R6, 0, R9, R0, R0   # 0x5484
        SHRI             R3, R3, 23   # 0x5488
        MOVI             R0, 24   # 0x548c
        LD_PRED_LOCAL    1, 232   # 0x5490
        SEL              R7, 0, R0, R13, R0   # 0x5494
        SUB              R3, R7, R3, R0   # 0x5498
        SHRI             R5, R5, 23   # 0x549c
        SEL              R7, 1, R0, R13, R0   # 0x54a0
        C_SUB            R5, R7   # 0x54a4
        C_ADD            R3, R5   # 0x54a6
        SHRI             R5, R6, 23   # 0x54a8
        C_ADD            R3, R5   # 0x54ac
        MOVI             R8, 1   # 0x54ae
        SUB              R5, R8, R3, R0   # 0x54b2
        SETP_LT_NP       P0, R0, R0, R5   # 0x54b6
        ST_PRED_LOCAL    1, 232   # 0x54ba
        MOV_P            R5, 0, R0, R0, R0   # 0x54be
        FFMA_ACC_F0      R4, R1, R6   # 0x54c2
        C_AND            R6, R11   # 0x54c4
        ADDI             R1, R5, -1   # 0x54c6
        SHL              R1, R8, R1, R0   # 0x54ca
        SHL              R7, R8, R5, R0   # 0x54ce
        ADDI             R7, R7, -1   # 0x54d2
        MOVI48           R0, 8388608   # 0x54d6
        OR               R8, R6, R0, R0   # 0x54dc
        C_AND            R7, R8   # 0x54e0
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x54e2
        ST_PRED_LOCAL    1, 236   # 0x54e6
        SETP_EQ_NP       P0, R0, R7, R1   # 0x54ea
        ST_PRED_LOCAL    1, 240   # 0x54ee
        SHR              R1, R8, R5, R0   # 0x54f2
        MOVI             R7, 0   # 0x54f6
        ANDI             R5, R1, 1   # 0x54fa
        SETP_NE_NPI      P0, R0, R5, 0   # 0x54fe
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5502
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5506
        PAND             P0, 2, 0   # 0x550a
        POR              P0, 1, 0   # 0x550c
        LD_PRED_LOCAL    2, 236   # 0x550e
        PAND             P0, 1, 0   # 0x5512
        ADDI             R3, R3, -127   # 0x5514
        SHLI             R4, R3, 23   # 0x5518
        C_OR             R4, R6   # 0x551c
        LD_PRED_LOCAL    2, 232   # 0x551e
        POR              P0, 1, 0   # 0x5522
        C_ADD            R4, R10   # 0x5524
        ADDI_P           R1, 0, R1, 1   # 0x5526
        LD_PRED_LOCAL    1, 232   # 0x552a
        MOV_P            R1, 0, R7, R0, R0   # 0x552e
        MOVI48           R0, 4294967169   # 0x5532
        SETP_LT_NP       P0, R0, R0, R3   # 0x5538
        MOV_P            R1, 0, R4, R0, R0   # 0x553c
        MOVI             R0, 127   # 0x5540
        SETP_LT_NP       P0, R0, R0, R3   # 0x5544
        MOVI48           R4, 2139095040   # 0x5548
        MOV_P            R1, 0, R4, R0, R0   # 0x554e
        SETP_EQ_NP       P0, R0, R12, R4   # 0x5552
        MOV_P            R1, 0, R7, R0, R0   # 0x5556
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x555a
        MOV_P            R1, 1, R7, R0, R0   # 0x555e
        LD_LOCAL         R11, 24   # 0x5562
        XOR              R0, R14, R11, R0   # 0x5566
        MOVI48           R3, 2147483648   # 0x556a
        C_AND            R0, R3   # 0x5570
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5572
        MOV_P            R1, 1, R4, R0, R0   # 0x5576
        SETP_EQ_NP       P1, R0, R2, R4   # 0x557a
        MOV_P            R1, 1, R4, R0, R0   # 0x557e
        C_OR             R0, R1   # 0x5582
        MOVI48           R1, 2147483647   # 0x5584
        SEL              R1, 0, R1, R0, R0   # 0x558a
        MOV_P            R0, 1, R1, R0, R0   # 0x558e
        OR               R1, R2, R12, R0   # 0x5592
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x5596
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x559a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x559e
        MOVI48           R1, 2147483647   # 0x55a2
        MOV_P            R0, 2, R1, R0, R0   # 0x55a8
        MOV_P            R0, 1, R1, R0, R0   # 0x55ac
        MOV_P            R0, 0, R1, R0, R0   # 0x55b0
        MOVI             R1, 4   # 0x55b4
        BRA              L57da   # 0x55b8
L55bc:  MOVI48           R0, 1082130432   # 0x55bc
        LD_LOCAL         R1, 28   # 0x55c2
        FSUB             R14, R0, R1, R0   # 0x55c6
        MOVI48           R0, 8388608   # 0x55ca
        LD_LOCAL         R12, 100   # 0x55d0
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x55d4
        ST_PRED_LOCAL    1, 232   # 0x55d8
        MOVI48           R8, 8388608   # 0x55dc
        LD_LOCAL         R0, 140   # 0x55e2
        SEL              R3, 0, R0, R12, R0   # 0x55e6
        AND              R1, R3, R11, R0   # 0x55ea
        OR               R6, R1, R10, R0   # 0x55ee
        RCP_F32          R2, R6, R0, R0   # 0x55f2
        FNEG_F0          R1, R6, R0, R0   # 0x55f6
        FFMA_F0          R4, R1, R2, R10   # 0x55fa
        FFMA_ACC_F0      R2, R2, R4   # 0x55fe
        FABS_F0          R4, R14, R0, R0   # 0x5600
        MOVI48           R0, 1266679808   # 0x5604
        C_FMUL           R4, R0   # 0x560a
        FFMA_F0          R5, R1, R2, R10   # 0x560c
        FFMA_F0          R7, R2, R5, R2   # 0x5610
        MOVI48           R0, 2147483647   # 0x5614
        AND              R2, R14, R0, R0   # 0x561a
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x561e
        SEL              R5, 1, R4, R2, R0   # 0x5622
        AND              R4, R5, R11, R0   # 0x5626
        C_OR             R4, R10   # 0x562a
        FMUL             R8, R4, R7, R0   # 0x562c
        FFMA_F0          R9, R1, R8, R4   # 0x5630
        FFMA_F0          R7, R9, R7, R8   # 0x5634
        ADDI             R8, R7, -1   # 0x5638
        FSUB             R9, R7, R8, R0   # 0x563c
        MOVI48           R0, 1056964608   # 0x5640
        C_FMUL           R9, R0   # 0x5646
        FFMA_F0          R10, R1, R7, R4   # 0x5648
        FFMA_F0          R6, R6, R9, R10   # 0x564c
        ANDI             R9, R7, 1   # 0x5650
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5654
        SEL              R9, 2, R8, R7, R0   # 0x5658
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x565c
        SEL              R9, 0, R9, R7, R0   # 0x5660
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5664
        MOV_P            R9, 0, R8, R0, R0   # 0x5668
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x566c
        SEL              R6, 0, R9, R7, R0   # 0x5670
        ADDI             R8, R7, 1   # 0x5674
        FSUB             R7, R8, R7, R0   # 0x5678
        C_FMUL           R7, R0   # 0x567c
        SEL              R9, 2, R8, R6, R0   # 0x567e
        FFMA_F0          R7, R1, R7, R10   # 0x5682
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5686
        MOVI48           R11, 8388607   # 0x568a
        SEL              R9, 0, R9, R6, R0   # 0x5690
        SETP_LT_F_NP     P0, R0, R13, R7   # 0x5694
        MOV_P            R9, 0, R8, R0, R0   # 0x5698
        SETP_LT_F_NP     P0, R0, R13, R10   # 0x569c
        MOVI48           R10, 1065353216   # 0x56a0
        MOV_P            R6, 0, R9, R0, R0   # 0x56a6
        SHRI             R3, R3, 23   # 0x56aa
        MOVI             R0, 24   # 0x56ae
        LD_PRED_LOCAL    1, 232   # 0x56b2
        SEL              R7, 0, R0, R13, R0   # 0x56b6
        SUB              R3, R7, R3, R0   # 0x56ba
        SHRI             R5, R5, 23   # 0x56be
        SEL              R7, 1, R0, R13, R0   # 0x56c2
        C_SUB            R5, R7   # 0x56c6
        C_ADD            R3, R5   # 0x56c8
        SHRI             R5, R6, 23   # 0x56ca
        C_ADD            R3, R5   # 0x56ce
        MOVI             R8, 1   # 0x56d0
        SUB              R5, R8, R3, R0   # 0x56d4
        SETP_LT_NP       P0, R0, R0, R5   # 0x56d8
        ST_PRED_LOCAL    1, 232   # 0x56dc
        MOV_P            R5, 0, R0, R0, R0   # 0x56e0
        FFMA_ACC_F0      R4, R1, R6   # 0x56e4
        C_AND            R6, R11   # 0x56e6
        ADDI             R1, R5, -1   # 0x56e8
        SHL              R1, R8, R1, R0   # 0x56ec
        SHL              R7, R8, R5, R0   # 0x56f0
        ADDI             R7, R7, -1   # 0x56f4
        MOVI48           R0, 8388608   # 0x56f8
        OR               R8, R6, R0, R0   # 0x56fe
        C_AND            R7, R8   # 0x5702
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x5704
        ST_PRED_LOCAL    1, 236   # 0x5708
        SETP_EQ_NP       P0, R0, R7, R1   # 0x570c
        ST_PRED_LOCAL    1, 240   # 0x5710
        SHR              R1, R8, R5, R0   # 0x5714
        MOVI             R7, 0   # 0x5718
        ANDI             R5, R1, 1   # 0x571c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5720
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5724
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5728
        PAND             P0, 2, 0   # 0x572c
        POR              P0, 1, 0   # 0x572e
        LD_PRED_LOCAL    2, 236   # 0x5730
        PAND             P0, 1, 0   # 0x5734
        ADDI             R3, R3, -127   # 0x5736
        SHLI             R4, R3, 23   # 0x573a
        C_OR             R4, R6   # 0x573e
        LD_PRED_LOCAL    2, 232   # 0x5740
        POR              P0, 1, 0   # 0x5744
        C_ADD            R4, R10   # 0x5746
        ADDI_P           R1, 0, R1, 1   # 0x5748
        LD_PRED_LOCAL    1, 232   # 0x574c
        MOV_P            R1, 0, R7, R0, R0   # 0x5750
        MOVI48           R0, 4294967169   # 0x5754
        SETP_LT_NP       P0, R0, R0, R3   # 0x575a
        MOV_P            R1, 0, R4, R0, R0   # 0x575e
        MOVI             R0, 127   # 0x5762
        SETP_LT_NP       P0, R0, R0, R3   # 0x5766
        MOVI48           R4, 2139095040   # 0x576a
        MOV_P            R1, 0, R4, R0, R0   # 0x5770
        SETP_EQ_NP       P0, R0, R12, R4   # 0x5774
        MOV_P            R1, 0, R7, R0, R0   # 0x5778
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x577c
        MOV_P            R1, 1, R7, R0, R0   # 0x5780
        LD_LOCAL         R11, 24   # 0x5784
        XOR              R0, R14, R11, R0   # 0x5788
        MOVI48           R3, 2147483648   # 0x578c
        C_AND            R0, R3   # 0x5792
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5794
        MOV_P            R1, 1, R4, R0, R0   # 0x5798
        SETP_EQ_NP       P1, R0, R2, R4   # 0x579c
        MOV_P            R1, 1, R4, R0, R0   # 0x57a0
        C_OR             R0, R1   # 0x57a4
        MOVI48           R1, 2147483647   # 0x57a6
        SEL              R1, 0, R1, R0, R0   # 0x57ac
        MOV_P            R0, 1, R1, R0, R0   # 0x57b0
        OR               R1, R2, R12, R0   # 0x57b4
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x57b8
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x57bc
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x57c0
        MOVI48           R1, 2147483647   # 0x57c4
        MOV_P            R0, 2, R1, R0, R0   # 0x57ca
        MOV_P            R0, 1, R1, R0, R0   # 0x57ce
        MOV_P            R0, 0, R1, R0, R0   # 0x57d2
        MOVI             R1, 5   # 0x57d6
L57da:  LD_LOCAL         R2, 12   # 0x57da
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x57de
        LD_LOCAL         R14, 48   # 0x57e2
        BRA_PRED         4, L57f0   # 0x57e6
        ST_LOCAL         R0, 12   # 0x57ea
        C_MOV            R14, R1   # 0x57ee
L57f0:  MOVI             R0, 2   # 0x57f0
        SETP_LT_NP       P0, R0, R0, R14   # 0x57f4
        LD_LOCAL         R4, 92   # 0x57f8
        LD_LOCAL         R5, 96   # 0x57fc
        LD_LOCAL         R13, 124   # 0x5800
        LD_LOCAL         R9, 112   # 0x5804
        LD_LOCAL         R12, 116   # 0x5808
        LD_LOCAL         R3, 16   # 0x580c
        BRA_PRED         0, L5834   # 0x5810
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x5814
        BRA_PRED         0, L586c   # 0x5818
        SETP_EQ_NPI      P0, R0, R14, 1   # 0x581c
        BRA_PRED         0, L58a2   # 0x5820
        SETP_EQ_NPI      P0, R0, R14, 2   # 0x5824
        BRA_PRED         4, L58ec   # 0x5828
        MOVI48           R4, 1065353216   # 0x582c
        C_BRA            L588a   # 0x5832
L5834:  SETP_EQ_NPI      P0, R0, R14, 3   # 0x5834
        BRA_PRED         0, L5884   # 0x5838
        SETP_EQ_NPI      P0, R0, R14, 4   # 0x583c
        BRA_PRED         0, L58c8   # 0x5840
        SETP_EQ_NPI      P0, R0, R14, 5   # 0x5844
        BRA_PRED         4, L58ec   # 0x5848
        MOVI48           R5, 3212836864   # 0x584c
        MOVI             R9, 0   # 0x5852
        MOVI             R12, 0   # 0x5856
        MOVI             R0, 0   # 0x585a
        ST_LOCAL         R0, 152   # 0x585e
        MOVI             R13, 0   # 0x5862
        MOVI             R4, 0   # 0x5866
        C_BRA            L58ec   # 0x586a
L586c:  MOVI             R4, 0   # 0x586c
        MOVI48           R13, 1065353216   # 0x5870
        MOVI48           R12, 1048576000   # 0x5876
        MOVI48           R9, 1061158912   # 0x587c
        C_BRA            L58b8   # 0x5882
L5884:  MOVI48           R4, 3212836864   # 0x5884
L588a:  MOVI             R13, 0   # 0x588a
        MOVI48           R9, 1061158912   # 0x588e
        MOVI48           R12, 1061158912   # 0x5894
        MOVI48           R0, 1061158912   # 0x589a
        C_BRA            L58be   # 0x58a0
L58a2:  MOVI             R4, 0   # 0x58a2
        MOVI48           R13, 3212836864   # 0x58a6
        MOVI48           R12, 1061158912   # 0x58ac
        MOVI48           R9, 1048576000   # 0x58b2
L58b8:  MOVI48           R0, 1048576000   # 0x58b8
L58be:  ST_LOCAL         R0, 152   # 0x58be
        MOVI             R5, 0   # 0x58c2
        C_BRA            L58ec   # 0x58c6
L58c8:  MOVI48           R5, 1065353216   # 0x58c8
        MOVI             R13, 0   # 0x58ce
        MOVI48           R9, 1061158912   # 0x58d2
        MOVI48           R12, 1061158912   # 0x58d8
        MOVI48           R0, 1061158912   # 0x58de
        ST_LOCAL         R0, 152   # 0x58e4
        MOVI             R4, 0   # 0x58e8
L58ec:  LD_LOCAL         R0, 28   # 0x58ec
        LD_LOCAL         R2, 12   # 0x58f0
        FFMA_F0          R8, R11, R2, R0   # 0x58f4
        LD_LOCAL         R0, 32   # 0x58f8
        FFMA_F0          R7, R3, R2, R0   # 0x58fc
        LD_LOCAL         R0, 36   # 0x5900
        LD_LOCAL         R1, 20   # 0x5904
        FFMA_F0          R6, R1, R2, R0   # 0x5908
        MOVI48           R0, 4294967295   # 0x590c
        SETP_LT_NP       P0, R0, R0, R14   # 0x5912
        ST_LOCAL         R6, 12   # 0x5916
        ST_LOCAL         R7, 48   # 0x591a
        ST_LOCAL         R8, 52   # 0x591e
        BRA_PRED         4, L5942   # 0x5922
        MOVI             R0, 0   # 0x5926
        ST_LOCAL         R0, 40   # 0x592a
        MOVI             R1, 0   # 0x592e
        MOVI             R7, 0   # 0x5932
        MOVI             R14, 0   # 0x5936
        MOVI             R8, 0   # 0x593a
        BRA              L5c0c   # 0x593e
L5942:  MOVI             R0, 2   # 0x5942
        LD_GLOBAL        R0, R0, 28   # 0x5946
        LD_LOCAL         R14, 40   # 0x594a
        MULI             R2, R14, 40   # 0x594e
        LD_GLOBAL_IDX    R1, R0, R2, 0, 8   # 0x5952
        FSUB             R3, R8, R1, R0   # 0x5956
        ST_LOCAL         R3, 96   # 0x595a
        LD_GLOBAL_IDX    R1, R0, R2, 0, 4   # 0x595e
        FSUB             R4, R7, R1, R0   # 0x5962
        ST_LOCAL         R4, 92   # 0x5966
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x596a
        FSUB             R1, R6, R1, R0   # 0x596e
        ST_LOCAL         R1, 56   # 0x5972
        FMUL             R1, R1, R1, R0   # 0x5976
        FFMA_ACC_F0      R1, R4, R4   # 0x597a
        FFMA_ACC_F0      R1, R3, R3   # 0x597c
        MOVI48           R12, 1266679808   # 0x597e
        FMUL             R3, R1, R12, R0   # 0x5984
        MOVI48           R4, 8388608   # 0x5988
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x598e
        SEL              R3, 0, R3, R1, R0   # 0x5992
        MOVI             R5, 24   # 0x5996
        MOVI             R4, 0   # 0x599a
        SEL              R5, 0, R5, R4, R0   # 0x599e
        SHRI             R6, R3, 23   # 0x59a2
        SUB              R5, R6, R5, R0   # 0x59a6
        MOVI48           R11, 8388607   # 0x59aa
        C_AND            R3, R11   # 0x59b0
        ADDI             R5, R5, -127   # 0x59b2
        ANDI             R6, R5, 1   # 0x59b6
        SHLI             R6, R6, 23   # 0x59ba
        C_OR             R3, R6   # 0x59be
        C_ADD            R3, R10   # 0x59c0
        RSQRT_F32        R6, R3, R0, R0   # 0x59c2
        FMUL             R7, R3, R6, R0   # 0x59c6
        MOVI48           R4, 1056964608   # 0x59ca
        C_FMUL           R6, R4   # 0x59d0
        FNEG_F0          R8, R7, R0, R0   # 0x59d2
        FFMA_F0          R8, R8, R6, R4   # 0x59d6
        FFMA_ACC_F0      R7, R7, R8   # 0x59da
        FNEG_F0          R9, R7, R0, R0   # 0x59dc
        FFMA_ACC_F0      R3, R9, R7   # 0x59e0
        FFMA_ACC_F0      R6, R6, R8   # 0x59e2
        FFMA_F0          R3, R3, R6, R7   # 0x59e4
        ANDI             R5, R5, 1022   # 0x59e8
        SHLI             R5, R5, 22   # 0x59ec
        C_ADD            R5, R3   # 0x59f0
        MOVI48           R13, 2139095040   # 0x59f2
        SETP_EQ_NP       P0, R0, R1, R13   # 0x59f8
        MOV_P            R5, 0, R1, R0, R0   # 0x59fc
        MOVI48           R7, 2147483647   # 0x5a00
        AND              R3, R1, R7, R0   # 0x5a06
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x5a0a
        MOV_P            R5, 0, R1, R0, R0   # 0x5a0e
        SETP_LT_NPI      P0, R0, R1, 0   # 0x5a12
        SEL              R1, 0, R7, R5, R0   # 0x5a16
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5a1a
        MOV_P            R5, 0, R1, R0, R0   # 0x5a1e
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x5a22
        MOV_P            R5, 0, R7, R0, R0   # 0x5a26
        AND              R1, R5, R7, R0   # 0x5a2a
        FMUL             R3, R1, R12, R0   # 0x5a2e
        MOVI48           R6, 8388608   # 0x5a32
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x5a38
        SEL              R6, 0, R3, R1, R0   # 0x5a3c
        AND              R3, R6, R11, R0   # 0x5a40
        OR               R7, R3, R10, R0   # 0x5a44
        RCP_F32          R8, R7, R0, R0   # 0x5a48
        FNEG_F0          R3, R7, R0, R0   # 0x5a4c
        FFMA_F0          R9, R3, R8, R10   # 0x5a50
        FFMA_ACC_F0      R8, R8, R9   # 0x5a54
        FFMA_F0          R9, R3, R8, R10   # 0x5a56
        FFMA_ACC_F0      R8, R8, R9   # 0x5a5a
        FFMA_F0          R9, R3, R8, R10   # 0x5a5c
        FFMA_ACC_F0      R8, R9, R8   # 0x5a60
        ADDI             R9, R8, -1   # 0x5a62
        FSUB             R10, R8, R9, R0   # 0x5a66
        C_FMUL           R10, R4   # 0x5a6a
        MOVI48           R11, 1065353216   # 0x5a6c
        FFMA_ACC_F0      R11, R3, R8   # 0x5a72
        FFMA_F0          R7, R7, R10, R11   # 0x5a74
        ANDI             R10, R8, 1   # 0x5a78
        SETP_NE_NPI      P1, R0, R10, 0   # 0x5a7c
        SEL              R10, 1, R9, R8, R0   # 0x5a80
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x5a84
        SEL              R10, 2, R10, R8, R0   # 0x5a88
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x5a8c
        MOV_P            R10, 2, R9, R0, R0   # 0x5a90
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x5a94
        SEL              R7, 2, R10, R8, R0   # 0x5a98
        ADDI             R9, R8, 1   # 0x5a9c
        FSUB             R8, R9, R8, R0   # 0x5aa0
        C_FMUL           R8, R4   # 0x5aa4
        SEL              R10, 1, R9, R7, R0   # 0x5aa6
        FFMA_F0          R8, R3, R8, R11   # 0x5aaa
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5aae
        SEL              R10, 1, R10, R7, R0   # 0x5ab2
        MOVI             R4, 0   # 0x5ab6
        SETP_LT_F_NP     P1, R0, R4, R8   # 0x5aba
        MOV_P            R10, 1, R9, R0, R0   # 0x5abe
        SETP_LT_F_NP     P1, R0, R4, R11   # 0x5ac2
        MOV_P            R7, 1, R10, R0, R0   # 0x5ac6
        SHRI             R6, R6, 23   # 0x5aca
        MOVI             R9, 24   # 0x5ace
        SEL              R8, 0, R9, R4, R0   # 0x5ad2
        SUB              R6, R8, R6, R0   # 0x5ad6
        SHRI             R8, R7, 23   # 0x5ada
        C_ADD            R6, R8   # 0x5ade
        MOVI48           R4, 4294967170   # 0x5ae0
        SUB              R8, R4, R6, R0   # 0x5ae6
        SETP_LT_NP       P0, R0, R9, R8   # 0x5aea
        ST_PRED_LOCAL    1, 232   # 0x5aee
        MOVI             R4, 24   # 0x5af2
        MOV_P            R8, 0, R4, R0, R0   # 0x5af6
        MOVI48           R4, 4294967169   # 0x5afa
        MOVI48           R9, 1065353216   # 0x5b00
        FFMA_ACC_F0      R9, R3, R7   # 0x5b06
        MOVI48           R3, 8388607   # 0x5b08
        C_AND            R7, R3   # 0x5b0e
        ADDI             R3, R8, -1   # 0x5b10
        MOVI             R11, 1   # 0x5b14
        SHL              R10, R11, R3, R0   # 0x5b18
        C_SHL            R11, R8   # 0x5b1c
        MOVI48           R3, 8388608   # 0x5b1e
        OR               R12, R7, R3, R0   # 0x5b24
        SHR              R3, R12, R8, R0   # 0x5b28
        ADDI             R8, R11, -1   # 0x5b2c
        C_AND            R8, R12   # 0x5b30
        MOVI48           R12, 2147483648   # 0x5b32
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x5b38
        ST_PRED_LOCAL    1, 236   # 0x5b3c
        LD_LOCAL         R11, 24   # 0x5b40
        SETP_EQ_NP       P0, R0, R8, R10   # 0x5b44
        ST_PRED_LOCAL    1, 240   # 0x5b48
        MOVI48           R10, 1065353216   # 0x5b4c
        SHLI             R8, R6, 23   # 0x5b52
        C_OR             R7, R8   # 0x5b56
        ANDI             R8, R3, 1   # 0x5b58
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5b5c
        MOVI             R8, 0   # 0x5b60
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x5b64
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x5b68
        PAND             P0, 2, 0   # 0x5b6c
        POR              P0, 1, 0   # 0x5b6e
        LD_PRED_LOCAL    2, 236   # 0x5b70
        PAND             P0, 1, 0   # 0x5b74
        C_ADD            R7, R10   # 0x5b76
        LD_PRED_LOCAL    2, 232   # 0x5b78
        POR              P0, 1, 0   # 0x5b7c
        ADDI_P           R3, 0, R3, 1   # 0x5b7e
        MOVI             R8, 0   # 0x5b82
        LD_PRED_LOCAL    1, 232   # 0x5b86
        MOV_P            R3, 0, R8, R0, R0   # 0x5b8a
        SETP_LT_NP       P0, R0, R4, R6   # 0x5b8e
        MOVI             R8, 0   # 0x5b92
        MOV_P            R3, 0, R7, R0, R0   # 0x5b96
        MOVI             R4, 127   # 0x5b9a
        SETP_LT_NP       P0, R0, R4, R6   # 0x5b9e
        MOV_P            R3, 0, R13, R0, R0   # 0x5ba2
        SETP_EQ_NP       P0, R0, R1, R13   # 0x5ba6
        MOV_P            R3, 0, R8, R0, R0   # 0x5baa
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x5bae
        MOV_P            R3, 0, R13, R0, R0   # 0x5bb2
        SETP_LT_U_NP     P0, R0, R13, R1   # 0x5bb6
        AND              R1, R5, R12, R0   # 0x5bba
        LD_LOCAL         R5, 96   # 0x5bbe
        LD_LOCAL         R4, 92   # 0x5bc2
        OR               R13, R3, R1, R0   # 0x5bc6
        MOVI48           R1, 2147483647   # 0x5bca
        MOV_P            R13, 0, R1, R0, R0   # 0x5bd0
        C_SHLI           R14, 2   # 0x5bd4
        ADDI             R3, R14, 2560   # 0x5bd6
        LD_GLOBAL_IDX    R14, R0, R2, 0, 36   # 0x5bda
        LD_GLOBAL_IDX    R7, R0, R2, 0, 32   # 0x5bde
        LD_GLOBAL_IDX    R1, R0, R2, 0, 28   # 0x5be2
        LD_GLOBAL_IDX    R6, R0, R2, 0, 24   # 0x5be6
        ST_LOCAL         R6, 152   # 0x5bea
        LD_GLOBAL_IDX    R12, R0, R2, 0, 20   # 0x5bee
        LD_GLOBAL_IDX    R9, R0, R2, 0, 16   # 0x5bf2
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x5bf6
        ST_LOCAL         R0, 40   # 0x5bfa
        LD_LOCAL         R3, 16   # 0x5bfe
        C_FMUL           R5, R13   # 0x5c02
        C_FMUL           R4, R13   # 0x5c04
        LD_LOCAL         R0, 56   # 0x5c06
        C_FMUL           R13, R0   # 0x5c0a
L5c0c:  LD_LOCAL         R0, 160   # 0x5c0c
        C_FMUL           R7, R0   # 0x5c10
        LD_LOCAL         R0, 164   # 0x5c12
        FMUL             R2, R0, R1, R0   # 0x5c16
        LD_LOCAL         R0, 156   # 0x5c1a
        C_FMUL           R14, R0   # 0x5c1e
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x5c20
        MOVI             R6, 2   # 0x5c24
        ST_LOCAL         R13, 124   # 0x5c28
        ST_LOCAL         R4, 92   # 0x5c2c
        ST_LOCAL         R5, 96   # 0x5c30
        BRA_PRED         4, L5c48   # 0x5c34
        LD_LOCAL         R3, 128   # 0x5c38
        LD_LOCAL         R4, 132   # 0x5c3c
        LD_LOCAL         R5, 136   # 0x5c40
        BRA              L703c   # 0x5c44
L5c48:  ST_LOCAL         R7, 68   # 0x5c48
        LD_LOCAL         R0, 20   # 0x5c4c
        FMUL             R0, R0, R13, R0   # 0x5c50
        FFMA_ACC_F0      R0, R4, R3   # 0x5c54
        FFMA_ACC_F0      R0, R5, R11   # 0x5c56
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5c58
        FNEG_F0          R1, R5, R0, R0   # 0x5c5c
        MOV_P            R1, 0, R5, R0, R0   # 0x5c60
        ST_LOCAL         R1, 60   # 0x5c64
        FNEG_F0          R1, R4, R0, R0   # 0x5c68
        MOV_P            R1, 0, R4, R0, R0   # 0x5c6c
        ST_LOCAL         R1, 56   # 0x5c70
        FNEG_F0          R4, R13, R0, R0   # 0x5c74
        MOV_P            R4, 0, R13, R0, R0   # 0x5c78
        LD_LOCAL         R1, 120   # 0x5c7c
        SETP_LT_U_NPI    P0, R0, R1, 3   # 0x5c80
        MOVI48           R7, 3212836864   # 0x5c84
        ST_LOCAL         R14, 64   # 0x5c8a
        ST_LOCAL         R2, 72   # 0x5c8e
        BRA_PRED         0, L5ec0   # 0x5c92
        ST_LOCAL         R4, 76   # 0x5c96
        LD_LOCAL         R2, 152   # 0x5c9a
        SETP_LT_F_NP     P0, R0, R2, R12   # 0x5c9e
        SEL              R4, 0, R12, R2, R0   # 0x5ca2
        SETP_LT_F_NP     P0, R0, R2, R9   # 0x5ca6
        SEL              R1, 0, R9, R4, R0   # 0x5caa
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x5cae
        MOV_P            R4, 0, R1, R0, R0   # 0x5cb2
        LD_LOCAL         R3, 168   # 0x5cb6
        SHLI             R1, R3, 13   # 0x5cba
        C_XOR            R1, R3   # 0x5cbe
        SHRI             R3, R1, 17   # 0x5cc0
        C_XOR            R1, R3   # 0x5cc4
        SHLI             R3, R1, 5   # 0x5cc6
        C_XOR            R1, R3   # 0x5cca
        ST_LOCAL         R1, 168   # 0x5ccc
        SHRI             R1, R1, 8   # 0x5cd0
        CVT_F32_U32      R5, R1, R0, R0   # 0x5cd4
        MOVI48           R1, 864026624   # 0x5cd8
        C_FMUL           R5, R1   # 0x5cde
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5ce0
        BRA_PRED         0, L5ec8   # 0x5ce4
        FABS_F0          R3, R4, R0, R0   # 0x5ce8
        MOVI48           R1, 1266679808   # 0x5cec
        C_FMUL           R3, R1   # 0x5cf2
        MOVI48           R1, 2147483647   # 0x5cf4
        C_AND            R1, R4   # 0x5cfa
        MOVI48           R6, 8388608   # 0x5cfc
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x5d02
        SEL              R6, 0, R3, R1, R0   # 0x5d06
        MOVI48           R3, 8388607   # 0x5d0a
        C_AND            R3, R6   # 0x5d10
        OR               R7, R3, R10, R0   # 0x5d12
        RCP_F32          R8, R7, R0, R0   # 0x5d16
        FNEG_F0          R3, R7, R0, R0   # 0x5d1a
        ST_LOCAL         R9, 112   # 0x5d1e
        FFMA_F0          R9, R3, R8, R10   # 0x5d22
        FFMA_ACC_F0      R8, R8, R9   # 0x5d26
        FFMA_F0          R9, R3, R8, R10   # 0x5d28
        FFMA_ACC_F0      R8, R8, R9   # 0x5d2c
        FFMA_F0          R9, R3, R8, R10   # 0x5d2e
        FFMA_ACC_F0      R8, R9, R8   # 0x5d32
        ADDI             R9, R8, -1   # 0x5d34
        FSUB             R11, R8, R9, R0   # 0x5d38
        MOVI48           R14, 1056964608   # 0x5d3c
        C_FMUL           R11, R14   # 0x5d42
        ST_LOCAL         R12, 116   # 0x5d44
        FFMA_F0          R12, R3, R8, R10   # 0x5d48
        FFMA_F0          R7, R7, R11, R12   # 0x5d4c
        ANDI             R11, R8, 1   # 0x5d50
        SETP_NE_NPI      P1, R0, R11, 0   # 0x5d54
        SEL              R11, 1, R9, R8, R0   # 0x5d58
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x5d5c
        SEL              R11, 2, R11, R8, R0   # 0x5d60
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x5d64
        MOV_P            R11, 2, R9, R0, R0   # 0x5d68
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5d6c
        SEL              R9, 2, R11, R8, R0   # 0x5d70
        ADDI             R7, R8, 1   # 0x5d74
        FSUB             R8, R7, R8, R0   # 0x5d78
        C_FMUL           R8, R14   # 0x5d7c
        SEL              R11, 1, R7, R9, R0   # 0x5d7e
        FFMA_F0          R8, R3, R8, R12   # 0x5d82
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5d86
        SEL              R11, 1, R11, R9, R0   # 0x5d8a
        MOVI             R13, 0   # 0x5d8e
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x5d92
        MOV_P            R11, 1, R7, R0, R0   # 0x5d96
        MOVI             R7, 0   # 0x5d9a
        SETP_LT_F_NP     P1, R0, R7, R12   # 0x5d9e
        MOV_P            R9, 1, R11, R0, R0   # 0x5da2
        SHRI             R7, R6, 23   # 0x5da6
        MOVI             R6, 0   # 0x5daa
        MOVI             R12, 24   # 0x5dae
        SEL              R8, 0, R12, R6, R0   # 0x5db2
        SUB              R7, R8, R7, R0   # 0x5db6
        SHRI             R8, R9, 23   # 0x5dba
        C_ADD            R7, R8   # 0x5dbe
        MOVI48           R8, 4294967170   # 0x5dc0
        C_SUB            R8, R7   # 0x5dc6
        SETP_LT_NP       P0, R0, R12, R8   # 0x5dc8
        ST_PRED_LOCAL    1, 232   # 0x5dcc
        MOV_P            R8, 0, R12, R0, R0   # 0x5dd0
        FFMA_F0          R11, R3, R9, R10   # 0x5dd4
        MOVI48           R3, 8388607   # 0x5dd8
        C_AND            R9, R3   # 0x5dde
        ADDI             R3, R8, -1   # 0x5de0
        MOVI             R13, 1   # 0x5de4
        SHL              R12, R13, R3, R0   # 0x5de8
        C_SHL            R13, R8   # 0x5dec
        MOVI48           R3, 8388608   # 0x5dee
        OR               R14, R9, R3, R0   # 0x5df4
        SHR              R3, R14, R8, R0   # 0x5df8
        ADDI             R8, R13, -1   # 0x5dfc
        C_AND            R8, R14   # 0x5e00
        MOVI48           R14, 8388608   # 0x5e02
        SETP_LT_U_NP     P0, R0, R12, R8   # 0x5e08
        ST_PRED_LOCAL    1, 236   # 0x5e0c
        MOVI48           R13, 4294967169   # 0x5e10
        SETP_EQ_NP       P0, R0, R8, R12   # 0x5e16
        ST_PRED_LOCAL    1, 240   # 0x5e1a
        MOVI48           R12, 2147483648   # 0x5e1e
        SHLI             R8, R7, 23   # 0x5e24
        C_OR             R8, R9   # 0x5e28
        ANDI             R9, R3, 1   # 0x5e2a
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5e2e
        MOVI             R9, 0   # 0x5e32
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x5e36
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x5e3a
        LD_LOCAL         R11, 24   # 0x5e3e
        PAND             P0, 2, 0   # 0x5e42
        POR              P0, 1, 0   # 0x5e44
        LD_PRED_LOCAL    2, 236   # 0x5e46
        PAND             P0, 1, 0   # 0x5e4a
        C_ADD            R8, R10   # 0x5e4c
        LD_PRED_LOCAL    2, 232   # 0x5e4e
        POR              P0, 1, 0   # 0x5e52
        ADDI_P           R3, 0, R3, 1   # 0x5e54
        LD_PRED_LOCAL    1, 232   # 0x5e58
        MOV_P            R3, 0, R6, R0, R0   # 0x5e5c
        SETP_LT_NP       P0, R0, R13, R7   # 0x5e60
        LD_LOCAL         R13, 124   # 0x5e64
        MOVI             R9, 127   # 0x5e68
        MOV_P            R3, 0, R8, R0, R0   # 0x5e6c
        SETP_LT_NP       P0, R0, R9, R7   # 0x5e70
        LD_LOCAL         R9, 112   # 0x5e74
        MOVI48           R8, 2139095040   # 0x5e78
        MOV_P            R3, 0, R8, R0, R0   # 0x5e7e
        SETP_EQ_NP       P0, R0, R1, R8   # 0x5e82
        MOV_P            R3, 0, R6, R0, R0   # 0x5e86
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x5e8a
        MOV_P            R3, 0, R8, R0, R0   # 0x5e8e
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x5e92
        MOVI             R8, 0   # 0x5e96
        AND              R1, R4, R12, R0   # 0x5e9a
        LD_LOCAL         R12, 116   # 0x5e9e
        MOVI48           R7, 3212836864   # 0x5ea2
        C_OR             R1, R3   # 0x5ea8
        MOVI48           R3, 2147483647   # 0x5eaa
        MOV_P            R1, 0, R3, R0, R0   # 0x5eb0
        C_FMUL           R9, R1   # 0x5eb4
        C_FMUL           R12, R1   # 0x5eb6
        C_FMUL           R2, R1   # 0x5eb8
        ST_LOCAL         R2, 152   # 0x5eba
        C_BRA            L5ece   # 0x5ebe
L5ec0:  MOVI48           R14, 8388608   # 0x5ec0
        C_BRA            L5ede   # 0x5ec6
L5ec8:  MOVI48           R14, 8388608   # 0x5ec8
L5ece:  SETP_LE_F_NP     P0, R0, R4, R5   # 0x5ece
        LD_LOCAL         R3, 16   # 0x5ed2
        LD_LOCAL         R4, 76   # 0x5ed6
        BRA_PRED         0, L663c   # 0x5eda
L5ede:  LD_LOCAL         R1, 156   # 0x5ede
        LD_LOCAL         R2, 152   # 0x5ee2
        C_FMUL           R1, R2   # 0x5ee6
        ST_LOCAL         R1, 156   # 0x5ee8
        LD_LOCAL         R1, 160   # 0x5eec
        C_FMUL           R1, R12   # 0x5ef0
        ST_LOCAL         R1, 160   # 0x5ef2
        LD_LOCAL         R1, 164   # 0x5ef6
        C_FMUL           R1, R9   # 0x5efa
        ST_LOCAL         R1, 164   # 0x5efc
        LD_LOCAL         R2, 40   # 0x5f00
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x5f04
        MOVI             R5, 24   # 0x5f08
        BRA_PRED         0, L65e8   # 0x5f0c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x5f10
        BRA_PRED         0, L6658   # 0x5f14
        C_MOV            R11, R4   # 0x5f18
        ST_LOCAL         R12, 116   # 0x5f1a
        ST_LOCAL         R9, 112   # 0x5f1e
        MOVI48           R4, 864026624   # 0x5f22
        LD_LOCAL         R6, 168   # 0x5f28
L5f2c:  SHLI             R0, R6, 13   # 0x5f2c
        C_XOR            R0, R6   # 0x5f30
        SHRI             R1, R0, 17   # 0x5f32
        C_XOR            R0, R1   # 0x5f36
        SHLI             R1, R0, 5   # 0x5f38
        C_XOR            R1, R0   # 0x5f3c
        SHLI             R0, R1, 13   # 0x5f3e
        C_XOR            R0, R1   # 0x5f42
        SHRI             R2, R0, 17   # 0x5f44
        C_XOR            R0, R2   # 0x5f48
        SHLI             R2, R0, 5   # 0x5f4a
        XOR              R6, R2, R0, R0   # 0x5f4e
        C_SHRI           R1, 8   # 0x5f52
        SHRI             R0, R6, 8   # 0x5f54
        CVT_F32_U32      R0, R0, R0, R0   # 0x5f58
        CVT_F32_U32      R1, R1, R0, R0   # 0x5f5c
        C_FMUL           R0, R4   # 0x5f60
        C_FMUL           R1, R4   # 0x5f62
        C_FADD           R0, R0   # 0x5f64
        C_FADD           R1, R1   # 0x5f66
        C_FADD           R0, R7   # 0x5f68
        C_FADD           R1, R7   # 0x5f6a
        FMUL             R2, R0, R0, R0   # 0x5f6c
        FFMA_ACC_F0      R2, R1, R1   # 0x5f70
        SETP_LE_F_NP     P0, R0, R10, R2   # 0x5f72
        BRA_PRED         0, L5f2c   # 0x5f76
        ST_LOCAL         R6, 168   # 0x5f7a
        FSUB             R8, R10, R2, R0   # 0x5f7e
        MOVI48           R2, 1266679808   # 0x5f82
        FMUL             R2, R8, R2, R0   # 0x5f88
        SETP_LT_U_NP     P0, R0, R8, R14   # 0x5f8c
        SEL              R2, 0, R2, R8, R0   # 0x5f90
        MOVI             R6, 0   # 0x5f94
        SEL              R3, 0, R5, R6, R0   # 0x5f98
        SHRI             R4, R2, 23   # 0x5f9c
        SUB              R3, R4, R3, R0   # 0x5fa0
        MOVI48           R4, 8388607   # 0x5fa4
        C_AND            R2, R4   # 0x5faa
        ADDI             R3, R3, -127   # 0x5fac
        ST_LOCAL         R3, 24   # 0x5fb0
        C_ANDI           R3, 1   # 0x5fb4
        SHLI             R3, R3, 23   # 0x5fb6
        C_OR             R2, R3   # 0x5fba
        C_ADD            R2, R10   # 0x5fbc
        RSQRT_F32        R3, R2, R0, R0   # 0x5fbe
        FMUL             R4, R2, R3, R0   # 0x5fc2
        MOVI48           R5, 1056964608   # 0x5fc6
        C_FMUL           R3, R5   # 0x5fcc
        FNEG_F0          R7, R4, R0, R0   # 0x5fce
        FFMA_F0          R7, R7, R3, R5   # 0x5fd2
        FFMA_ACC_F0      R4, R4, R7   # 0x5fd6
        FNEG_F0          R9, R4, R0, R0   # 0x5fd8
        FFMA_ACC_F0      R2, R9, R4   # 0x5fdc
        FFMA_ACC_F0      R3, R3, R7   # 0x5fde
        FFMA_F0          R7, R2, R3, R4   # 0x5fe0
        FABS_F0          R2, R13, R0, R0   # 0x5fe4
        MOVI48           R3, 1036831949   # 0x5fe8
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x5fee
        MOVI             R13, 0   # 0x5ff2
        SEL              R3, 0, R13, R10, R0   # 0x5ff6
        SEL              R4, 0, R10, R13, R0   # 0x5ffa
        ST_LOCAL         R11, 76   # 0x5ffe
        FMUL             R2, R4, R11, R0   # 0x6002
        MOVI48           R12, 8388608   # 0x6006
        LD_LOCAL         R14, 56   # 0x600c
        FMUL             R9, R3, R14, R0   # 0x6010
        FSUB             R5, R9, R2, R0   # 0x6014
        ST_LOCAL         R5, 20   # 0x6018
        LD_LOCAL         R2, 60   # 0x601c
        C_FMUL           R3, R2   # 0x6020
        FMUL             R9, R11, R13, R0   # 0x6022
        FSUB             R3, R9, R3, R0   # 0x6026
        C_FMUL           R4, R2   # 0x602a
        FMUL             R9, R14, R13, R0   # 0x602c
        FSUB             R2, R4, R9, R0   # 0x6030
        ST_LOCAL         R2, 16   # 0x6034
        FMUL             R9, R2, R2, R0   # 0x6038
        FFMA_ACC_F0      R9, R3, R3   # 0x603c
        FFMA_ACC_F0      R9, R5, R5   # 0x603e
        MOVI48           R2, 1266679808   # 0x6040
        FMUL             R11, R9, R2, R0   # 0x6046
        SETP_LT_U_NP     P0, R0, R9, R12   # 0x604a
        SEL              R11, 0, R11, R9, R0   # 0x604e
        MOVI             R2, 24   # 0x6052
        SEL              R12, 0, R2, R6, R0   # 0x6056
        SHRI             R13, R11, 23   # 0x605a
        SUB              R12, R13, R12, R0   # 0x605e
        MOVI48           R4, 8388607   # 0x6062
        AND              R13, R11, R4, R0   # 0x6068
        ADDI             R11, R12, -127   # 0x606c
        ANDI             R12, R11, 1   # 0x6070
        SHLI             R12, R12, 23   # 0x6074
        C_OR             R12, R13   # 0x6078
        C_ADD            R12, R10   # 0x607a
        RSQRT_F32        R13, R12, R0, R0   # 0x607c
        MOVI48           R2, 8388608   # 0x6080
        FMUL             R14, R12, R13, R0   # 0x6086
        MOVI48           R5, 1056964608   # 0x608a
        C_FMUL           R13, R5   # 0x6090
        FNEG_F0          R4, R14, R0, R0   # 0x6092
        FFMA_F0          R4, R4, R13, R5   # 0x6096
        FFMA_ACC_F0      R14, R14, R4   # 0x609a
        FNEG_F0          R10, R14, R0, R0   # 0x609c
        FFMA_F0          R10, R10, R14, R12   # 0x60a0
        FFMA_F0          R4, R13, R4, R13   # 0x60a4
        FFMA_F0          R4, R10, R4, R14   # 0x60a8
        LD_LOCAL         R5, 24   # 0x60ac
        ANDI             R5, R5, 1022   # 0x60b0
        SHLI             R5, R5, 22   # 0x60b4
        C_ADD            R5, R7   # 0x60b8
        MOVI48           R12, 2139095040   # 0x60ba
        SETP_EQ_NP       P0, R0, R8, R12   # 0x60c0
        MOV_P            R5, 0, R8, R0, R0   # 0x60c4
        MOVI48           R7, 2147483647   # 0x60c8
        AND              R13, R8, R7, R0   # 0x60ce
        ST_LOCAL         R13, 24   # 0x60d2
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x60d6
        MOV_P            R5, 0, R8, R0, R0   # 0x60da
        SETP_LT_NPI      P0, R0, R8, 0   # 0x60de
        SEL              R8, 0, R7, R5, R0   # 0x60e2
        SETP_NE_NPI      P0, R0, R13, 0   # 0x60e6
        MOV_P            R5, 0, R8, R0, R0   # 0x60ea
        ANDI             R8, R11, 1022   # 0x60ee
        SHLI             R8, R8, 22   # 0x60f2
        C_ADD            R8, R4   # 0x60f6
        SETP_EQ_NP       P0, R0, R9, R12   # 0x60f8
        MOV_P            R8, 0, R9, R0, R0   # 0x60fc
        AND              R4, R9, R7, R0   # 0x6100
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x6104
        MOV_P            R8, 0, R9, R0, R0   # 0x6108
        SETP_LT_NPI      P0, R0, R9, 0   # 0x610c
        SEL              R9, 0, R7, R8, R0   # 0x6110
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6114
        MOV_P            R8, 0, R9, R0, R0   # 0x6118
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x611c
        MOV_P            R8, 0, R7, R0, R0   # 0x6120
        AND              R9, R8, R7, R0   # 0x6124
        MOVI48           R4, 1266679808   # 0x6128
        FMUL             R4, R9, R4, R0   # 0x612e
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x6132
        SEL              R12, 0, R4, R9, R0   # 0x6136
        MOVI48           R2, 8388607   # 0x613a
        AND              R4, R12, R2, R0   # 0x6140
        MOVI48           R2, 1065353216   # 0x6144
        C_OR             R4, R2   # 0x614a
        RCP_F32          R10, R4, R0, R0   # 0x614c
        FNEG_F0          R11, R4, R0, R0   # 0x6150
        FFMA_F0          R13, R11, R10, R2   # 0x6154
        FFMA_ACC_F0      R10, R10, R13   # 0x6158
        FFMA_F0          R13, R11, R10, R2   # 0x615a
        FFMA_ACC_F0      R10, R10, R13   # 0x615e
        FFMA_F0          R13, R11, R10, R2   # 0x6160
        FFMA_ACC_F0      R10, R13, R10   # 0x6164
        ADDI             R13, R10, -1   # 0x6166
        FSUB             R14, R10, R13, R0   # 0x616a
        MOVI48           R2, 1056964608   # 0x616e
        C_FMUL           R14, R2   # 0x6174
        MOVI48           R2, 1065353216   # 0x6176
        FFMA_ACC_F0      R2, R11, R10   # 0x617c
        FFMA_F0          R4, R4, R14, R2   # 0x617e
        ANDI             R14, R10, 1   # 0x6182
        SETP_NE_NPI      P1, R0, R14, 0   # 0x6186
        SEL              R14, 1, R13, R10, R0   # 0x618a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x618e
        SEL              R7, 2, R14, R10, R0   # 0x6192
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x6196
        MOV_P            R7, 2, R13, R0, R0   # 0x619a
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x619e
        SEL              R4, 2, R7, R10, R0   # 0x61a2
        ADDI             R7, R10, 1   # 0x61a6
        FSUB             R10, R7, R10, R0   # 0x61aa
        SEL              R13, 1, R7, R4, R0   # 0x61ae
        MOVI48           R14, 1056964608   # 0x61b2
        C_FMUL           R10, R14   # 0x61b8
        FFMA_F0          R10, R11, R10, R2   # 0x61ba
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x61be
        SEL              R13, 1, R13, R4, R0   # 0x61c2
        MOVI             R14, 0   # 0x61c6
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x61ca
        MOV_P            R13, 1, R7, R0, R0   # 0x61ce
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x61d2
        MOV_P            R4, 1, R13, R0, R0   # 0x61d6
        SHRI             R2, R12, 23   # 0x61da
        MOVI             R10, 24   # 0x61de
        SEL              R7, 0, R10, R6, R0   # 0x61e2
        SUB              R2, R7, R2, R0   # 0x61e6
        SHRI             R7, R4, 23   # 0x61ea
        ADD              R12, R7, R2, R0   # 0x61ee
        MOVI48           R2, 4294967170   # 0x61f2
        C_SUB            R2, R12   # 0x61f8
        SETP_LT_NP       P0, R0, R10, R2   # 0x61fa
        ST_PRED_LOCAL    1, 232   # 0x61fe
        MOV_P            R2, 0, R10, R0, R0   # 0x6202
        MOVI             R13, 1   # 0x6206
        SHL              R7, R13, R2, R0   # 0x620a
        ADDI             R7, R7, -1   # 0x620e
        MOVI48           R10, 1065353216   # 0x6212
        FFMA_ACC_F0      R10, R11, R4   # 0x6218
        MOVI48           R11, 8388607   # 0x621a
        C_AND            R4, R11   # 0x6220
        MOVI48           R11, 8388608   # 0x6222
        C_OR             R11, R4   # 0x6228
        C_AND            R7, R11   # 0x622a
        C_SHR            R11, R2   # 0x622c
        ADDI             R2, R2, -1   # 0x622e
        SHL              R2, R13, R2, R0   # 0x6232
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x6236
        ST_PRED_LOCAL    1, 236   # 0x623a
        SETP_EQ_NP       P2, R0, R7, R2   # 0x623e
        SHLI             R2, R12, 23   # 0x6242
        C_OR             R2, R4   # 0x6246
        ANDI             R4, R11, 1   # 0x6248
        SETP_NE_NPI      P0, R0, R4, 0   # 0x624c
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x6250
        PAND             P0, 1, 0   # 0x6254
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x6256
        POR              P0, 1, 0   # 0x625a
        PAND             P0, 2, 0   # 0x625c
        LD_PRED_LOCAL    2, 232   # 0x625e
        POR              P0, 1, 0   # 0x6262
        ADDI_P           R11, 0, R11, 1   # 0x6264
        LD_PRED_LOCAL    1, 232   # 0x6268
        MOV_P            R11, 0, R6, R0, R0   # 0x626c
        MOVI48           R4, 1065353216   # 0x6270
        C_ADD            R2, R4   # 0x6276
        MOVI48           R4, 4294967169   # 0x6278
        SETP_LT_NP       P0, R0, R4, R12   # 0x627e
        MOV_P            R11, 0, R2, R0, R0   # 0x6282
        MOVI             R2, 127   # 0x6286
        SETP_LT_NP       P0, R0, R2, R12   # 0x628a
        MOVI48           R4, 2139095040   # 0x628e
        MOV_P            R11, 0, R4, R0, R0   # 0x6294
        SETP_EQ_NP       P0, R0, R9, R4   # 0x6298
        MOV_P            R11, 0, R6, R0, R0   # 0x629c
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x62a0
        MOV_P            R11, 0, R4, R0, R0   # 0x62a4
        MOVI48           R2, 2147483648   # 0x62a8
        C_AND            R2, R8   # 0x62ae
        C_OR             R2, R11   # 0x62b0
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x62b2
        MOVI48           R13, 2147483647   # 0x62b6
        MOV_P            R2, 0, R13, R0, R0   # 0x62bc
        LD_LOCAL         R14, 20   # 0x62c0
        C_FMUL           R14, R2   # 0x62c4
        C_FMUL           R3, R2   # 0x62c6
        LD_LOCAL         R4, 16   # 0x62c8
        C_FMUL           R2, R4   # 0x62cc
        LD_LOCAL         R11, 56   # 0x62ce
        FMUL             R4, R11, R2, R0   # 0x62d2
        LD_LOCAL         R8, 76   # 0x62d6
        FMUL             R7, R8, R3, R0   # 0x62da
        FSUB             R4, R7, R4, R0   # 0x62de
        FMUL             R7, R8, R14, R0   # 0x62e2
        C_MOV            R10, R8   # 0x62e6
        LD_LOCAL         R9, 60   # 0x62e8
        FMUL             R8, R9, R2, R0   # 0x62ec
        FSUB             R7, R8, R7, R0   # 0x62f0
        FMUL             R8, R9, R3, R0   # 0x62f4
        C_MOV            R12, R9   # 0x62f8
        FMUL             R9, R11, R14, R0   # 0x62fa
        FSUB             R8, R9, R8, R0   # 0x62fe
        C_FMUL           R14, R1   # 0x6302
        C_FMUL           R3, R1   # 0x6304
        C_FMUL           R2, R1   # 0x6306
        FFMA_F0          R1, R8, R0, R2   # 0x6308
        FFMA_F0          R2, R7, R0, R3   # 0x630c
        FFMA_F0          R0, R4, R0, R14   # 0x6310
        MOVI48           R3, 953267991   # 0x6314
        LD_LOCAL         R4, 52   # 0x631a
        FFMA_ACC_F0      R4, R12, R3   # 0x631e
        ST_LOCAL         R4, 28   # 0x6320
        LD_LOCAL         R4, 48   # 0x6324
        FFMA_ACC_F0      R4, R11, R3   # 0x6328
        ST_LOCAL         R4, 32   # 0x632a
        LD_LOCAL         R4, 12   # 0x632e
        FFMA_F0          R3, R10, R3, R4   # 0x6332
        ST_LOCAL         R3, 36   # 0x6336
        LD_LOCAL         R3, 24   # 0x633a
        MOVI48           R4, 2139095040   # 0x633e
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x6344
        MOV_P            R5, 0, R13, R0, R0   # 0x6348
        FFMA_F0          R12, R12, R5, R0   # 0x634c
        FFMA_F0          R0, R11, R5, R2   # 0x6350
        FFMA_ACC_F0      R1, R10, R5   # 0x6354
        ST_LOCAL         R1, 12   # 0x6356
        FMUL             R1, R1, R1, R0   # 0x635a
        FFMA_ACC_F0      R1, R0, R0   # 0x635e
        FFMA_ACC_F0      R1, R12, R12   # 0x6360
        MOVI48           R10, 1266679808   # 0x6362
        FMUL             R2, R1, R10, R0   # 0x6368
        MOVI48           R9, 8388608   # 0x636c
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x6372
        SEL              R2, 0, R2, R1, R0   # 0x6376
        MOVI             R3, 24   # 0x637a
        SEL              R3, 0, R3, R6, R0   # 0x637e
        SHRI             R4, R2, 23   # 0x6382
        SUB              R3, R4, R3, R0   # 0x6386
        MOVI48           R4, 8388607   # 0x638a
        C_AND            R2, R4   # 0x6390
        ADDI             R3, R3, -127   # 0x6392
        ANDI             R4, R3, 1   # 0x6396
        SHLI             R4, R4, 23   # 0x639a
        C_OR             R2, R4   # 0x639e
        MOVI48           R4, 1065353216   # 0x63a0
        C_ADD            R2, R4   # 0x63a6
        RSQRT_F32        R4, R2, R0, R0   # 0x63a8
        FMUL             R5, R2, R4, R0   # 0x63ac
        MOVI48           R8, 1056964608   # 0x63b0
        C_FMUL           R4, R8   # 0x63b6
        FNEG_F0          R7, R5, R0, R0   # 0x63b8
        FFMA_F0          R7, R7, R4, R8   # 0x63bc
        MOVI48           R14, 1056964608   # 0x63c0
        FFMA_ACC_F0      R5, R5, R7   # 0x63c6
        FNEG_F0          R8, R5, R0, R0   # 0x63c8
        FFMA_ACC_F0      R2, R8, R5   # 0x63cc
        FFMA_ACC_F0      R4, R4, R7   # 0x63ce
        FFMA_F0          R2, R2, R4, R5   # 0x63d0
        ANDI             R3, R3, 1022   # 0x63d4
        SHLI             R3, R3, 22   # 0x63d8
        C_ADD            R2, R3   # 0x63dc
        MOVI48           R7, 2139095040   # 0x63de
        SETP_EQ_NP       P0, R0, R1, R7   # 0x63e4
        MOV_P            R2, 0, R1, R0, R0   # 0x63e8
        MOVI48           R5, 2147483647   # 0x63ec
        AND              R3, R1, R5, R0   # 0x63f2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x63f6
        MOV_P            R2, 0, R1, R0, R0   # 0x63fa
        SETP_LT_NPI      P0, R0, R1, 0   # 0x63fe
        SEL              R1, 0, R5, R2, R0   # 0x6402
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6406
        MOV_P            R2, 0, R1, R0, R0   # 0x640a
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x640e
        MOV_P            R2, 0, R5, R0, R0   # 0x6412
        AND              R1, R2, R5, R0   # 0x6416
        FMUL             R3, R1, R10, R0   # 0x641a
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x641e
        MOVI48           R13, 8388608   # 0x6422
        SEL              R4, 0, R3, R1, R0   # 0x6428
        MOVI48           R3, 8388607   # 0x642c
        C_AND            R3, R4   # 0x6432
        MOVI48           R5, 1065353216   # 0x6434
        C_OR             R5, R3   # 0x643a
        RCP_F32          R7, R5, R0, R0   # 0x643c
        FNEG_F0          R3, R5, R0, R0   # 0x6440
        MOVI48           R8, 1065353216   # 0x6444
        FFMA_ACC_F0      R8, R3, R7   # 0x644a
        FFMA_ACC_F0      R7, R7, R8   # 0x644c
        MOVI48           R8, 1065353216   # 0x644e
        FFMA_ACC_F0      R8, R3, R7   # 0x6454
        FFMA_ACC_F0      R7, R7, R8   # 0x6456
        MOVI48           R8, 1065353216   # 0x6458
        FFMA_ACC_F0      R8, R3, R7   # 0x645e
        FFMA_ACC_F0      R7, R8, R7   # 0x6460
        ADDI             R8, R7, -1   # 0x6462
        FSUB             R9, R7, R8, R0   # 0x6466
        C_FMUL           R9, R14   # 0x646a
        MOVI48           R10, 1065353216   # 0x646c
        FFMA_ACC_F0      R10, R3, R7   # 0x6472
        FFMA_F0          R5, R5, R9, R10   # 0x6474
        ANDI             R9, R7, 1   # 0x6478
        SETP_NE_NPI      P1, R0, R9, 0   # 0x647c
        SEL              R9, 1, R8, R7, R0   # 0x6480
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x6484
        SEL              R9, 2, R9, R7, R0   # 0x6488
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x648c
        MOV_P            R9, 2, R8, R0, R0   # 0x6490
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x6494
        SEL              R5, 2, R9, R7, R0   # 0x6498
        ADDI             R8, R7, 1   # 0x649c
        FSUB             R7, R8, R7, R0   # 0x64a0
        C_FMUL           R7, R14   # 0x64a4
        SEL              R9, 1, R8, R5, R0   # 0x64a6
        FFMA_F0          R7, R3, R7, R10   # 0x64aa
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x64ae
        SEL              R9, 1, R9, R5, R0   # 0x64b2
        MOVI             R11, 0   # 0x64b6
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x64ba
        MOV_P            R9, 1, R8, R0, R0   # 0x64be
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x64c2
        MOVI             R14, 0   # 0x64c6
        MOV_P            R5, 1, R9, R0, R0   # 0x64ca
        SHRI             R4, R4, 23   # 0x64ce
        MOVI             R8, 24   # 0x64d2
        SEL              R7, 0, R8, R6, R0   # 0x64d6
        SUB              R4, R7, R4, R0   # 0x64da
        SHRI             R7, R5, 23   # 0x64de
        C_ADD            R4, R7   # 0x64e2
        MOVI48           R7, 4294967170   # 0x64e4
        C_SUB            R7, R4   # 0x64ea
        SETP_LT_NP       P0, R0, R8, R7   # 0x64ec
        ST_PRED_LOCAL    1, 232   # 0x64f0
        MOVI             R8, 24   # 0x64f4
        MOV_P            R7, 0, R8, R0, R0   # 0x64f8
        MOVI48           R8, 1065353216   # 0x64fc
        FFMA_ACC_F0      R8, R3, R5   # 0x6502
        MOVI48           R3, 8388607   # 0x6504
        C_AND            R5, R3   # 0x650a
        ADDI             R3, R7, -1   # 0x650c
        MOVI             R10, 1   # 0x6510
        SHL              R9, R10, R3, R0   # 0x6514
        C_SHL            R10, R7   # 0x6518
        OR               R11, R5, R13, R0   # 0x651a
        SHR              R3, R11, R7, R0   # 0x651e
        ADDI             R7, R10, -1   # 0x6522
        C_AND            R7, R11   # 0x6526
        C_MOV            R11, R12   # 0x6528
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x652a
        ST_PRED_LOCAL    1, 236   # 0x652e
        MOVI48           R10, 1065353216   # 0x6532
        SETP_EQ_NP       P0, R0, R7, R9   # 0x6538
        ST_PRED_LOCAL    1, 240   # 0x653c
        SHLI             R7, R4, 23   # 0x6540
        C_OR             R5, R7   # 0x6544
        ANDI             R7, R3, 1   # 0x6546
        SETP_NE_NPI      P0, R0, R7, 0   # 0x654a
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x654e
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x6552
        MOVI             R8, 0   # 0x6556
        PAND             P0, 2, 0   # 0x655a
        POR              P0, 1, 0   # 0x655c
        LD_PRED_LOCAL    2, 236   # 0x655e
        PAND             P0, 1, 0   # 0x6562
        C_ADD            R5, R10   # 0x6564
        LD_PRED_LOCAL    2, 232   # 0x6566
        POR              P0, 1, 0   # 0x656a
        ADDI_P           R3, 0, R3, 1   # 0x656c
        LD_PRED_LOCAL    1, 232   # 0x6570
        MOV_P            R3, 0, R6, R0, R0   # 0x6574
        MOVI48           R7, 4294967169   # 0x6578
        SETP_LT_NP       P0, R0, R7, R4   # 0x657e
        MOV_P            R3, 0, R5, R0, R0   # 0x6582
        MOVI             R5, 127   # 0x6586
        SETP_LT_NP       P0, R0, R5, R4   # 0x658a
        MOVI48           R5, 2139095040   # 0x658e
        MOV_P            R3, 0, R5, R0, R0   # 0x6594
        SETP_EQ_NP       P0, R0, R1, R5   # 0x6598
        MOV_P            R3, 0, R6, R0, R0   # 0x659c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x65a0
        MOV_P            R3, 0, R5, R0, R0   # 0x65a4
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x65a8
        MOVI48           R1, 2147483648   # 0x65ac
        C_AND            R1, R2   # 0x65b2
        C_OR             R1, R3   # 0x65b4
        MOVI48           R2, 2147483647   # 0x65b6
        MOV_P            R1, 0, R2, R0, R0   # 0x65bc
        C_FMUL           R11, R1   # 0x65c0
        C_FMUL           R0, R1   # 0x65c2
        ST_LOCAL         R0, 16   # 0x65c4
        LD_LOCAL         R0, 12   # 0x65c8
        C_FMUL           R1, R0   # 0x65cc
        ST_LOCAL         R1, 20   # 0x65ce
        LD_LOCAL         R3, 128   # 0x65d2
        LD_LOCAL         R4, 132   # 0x65d6
        LD_LOCAL         R5, 136   # 0x65da
        LD_LOCAL         R9, 112   # 0x65de
        LD_LOCAL         R12, 116   # 0x65e2
        C_BRA            L6648   # 0x65e6
L65e8:  MOVI48           R1, 953267991   # 0x65e8
        LD_LOCAL         R2, 52   # 0x65ee
        LD_LOCAL         R5, 60   # 0x65f2
        FFMA_ACC_F0      R2, R5, R1   # 0x65f6
        ST_LOCAL         R2, 28   # 0x65f8
        LD_LOCAL         R2, 48   # 0x65fc
        LD_LOCAL         R5, 56   # 0x6600
        FFMA_ACC_F0      R2, R5, R1   # 0x6604
        ST_LOCAL         R2, 32   # 0x6606
        LD_LOCAL         R2, 12   # 0x660a
        FFMA_F0          R1, R4, R1, R2   # 0x660e
        ST_LOCAL         R1, 36   # 0x6612
        MOVI48           R1, 3221225472   # 0x6616
        C_FMUL           R0, R1   # 0x661c
        LD_LOCAL         R1, 96   # 0x661e
        FFMA_ACC_F0      R11, R1, R0   # 0x6622
        LD_LOCAL         R1, 92   # 0x6624
        FFMA_ACC_F0      R3, R1, R0   # 0x6628
        ST_LOCAL         R3, 16   # 0x662a
        LD_LOCAL         R1, 20   # 0x662e
        FFMA_ACC_F0      R1, R13, R0   # 0x6632
        ST_LOCAL         R1, 20   # 0x6634
        MOVI             R6, 0   # 0x6638
L663c:  LD_LOCAL         R3, 128   # 0x663c
        LD_LOCAL         R4, 132   # 0x6640
        LD_LOCAL         R5, 136   # 0x6644
L6648:  LD_LOCAL         R14, 64   # 0x6648
        LD_LOCAL         R7, 68   # 0x664c
        LD_LOCAL         R2, 72   # 0x6650
        BRA              L703c   # 0x6654
L6658:  SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6658
        MOVI48           R1, 1055100474   # 0x665c
        MOVI48           R2, 1074790400   # 0x6662
        SEL              R2, 0, R1, R2, R0   # 0x6668
        LD_LOCAL         R8, 20   # 0x666c
        FMUL             R1, R8, R4, R0   # 0x6670
        LD_LOCAL         R6, 56   # 0x6674
        FFMA_ACC_F0      R1, R3, R6   # 0x6678
        LD_LOCAL         R7, 60   # 0x667a
        FFMA_ACC_F0      R1, R11, R7   # 0x667e
        C_MOV            R14, R3   # 0x6680
        MOVI48           R3, 3221225472   # 0x6682
        FMUL             R3, R0, R3, R0   # 0x6688
        LD_LOCAL         R5, 96   # 0x668c
        FFMA_F0          R5, R5, R3, R11   # 0x6690
        ST_LOCAL         R5, 84   # 0x6694
        LD_LOCAL         R5, 92   # 0x6698
        FFMA_F0          R5, R5, R3, R14   # 0x669c
        C_MOV            R14, R8   # 0x66a0
        ST_LOCAL         R5, 100   # 0x66a2
        FFMA_F0          R3, R13, R3, R14   # 0x66a6
        ST_LOCAL         R3, 40   # 0x66aa
        ST_LOCAL         R1, 28   # 0x66ae
        FMUL             R3, R1, R1, R0   # 0x66b2
        FSUB             R3, R10, R3, R0   # 0x66b6
        C_FMUL           R3, R2   # 0x66ba
        FSUB             R3, R10, R3, R0   # 0x66bc
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x66c0
        ST_LOCAL         R3, 80   # 0x66c4
        BRA_PRED         0, L6d1c   # 0x66c8
        ST_LOCAL         R4, 76   # 0x66cc
        ST_LOCAL         R12, 116   # 0x66d0
        ST_LOCAL         R9, 112   # 0x66d4
        MOVI48           R1, 1266679808   # 0x66d8
        FMUL             R2, R3, R1, R0   # 0x66de
        C_MOV            R9, R3   # 0x66e2
        MOVI48           R3, 8388608   # 0x66e4
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x66ea
        SEL              R2, 0, R2, R9, R0   # 0x66ee
        MOVI             R1, 24   # 0x66f2
        MOVI             R8, 0   # 0x66f6
        SEL              R3, 0, R1, R8, R0   # 0x66fa
        SHRI             R4, R2, 23   # 0x66fe
        SUB              R3, R4, R3, R0   # 0x6702
        MOVI48           R1, 8388607   # 0x6706
        C_AND            R2, R1   # 0x670c
        ADDI             R3, R3, -127   # 0x670e
        ANDI             R4, R3, 1   # 0x6712
        SHLI             R4, R4, 23   # 0x6716
        C_OR             R2, R4   # 0x671a
        C_ADD            R2, R10   # 0x671c
        RSQRT_F32        R4, R2, R0, R0   # 0x671e
        FMUL             R5, R2, R4, R0   # 0x6722
        MOVI48           R1, 1056964608   # 0x6726
        C_FMUL           R4, R1   # 0x672c
        FNEG_F0          R6, R5, R0, R0   # 0x672e
        FFMA_F0          R6, R6, R4, R1   # 0x6732
        FFMA_ACC_F0      R5, R5, R6   # 0x6736
        FNEG_F0          R7, R5, R0, R0   # 0x6738
        FFMA_ACC_F0      R2, R7, R5   # 0x673c
        FFMA_ACC_F0      R4, R4, R6   # 0x673e
        FFMA_F0          R2, R2, R4, R5   # 0x6740
        ANDI             R3, R3, 1022   # 0x6744
        SHLI             R3, R3, 22   # 0x6748
        C_ADD            R2, R3   # 0x674c
        MOVI48           R12, 2139095040   # 0x674e
        SETP_EQ_NP       P0, R0, R9, R12   # 0x6754
        MOV_P            R2, 0, R9, R0, R0   # 0x6758
        MOVI48           R1, 2147483647   # 0x675c
        AND              R3, R9, R1, R0   # 0x6762
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6766
        MOV_P            R2, 0, R9, R0, R0   # 0x676a
        SETP_LT_NPI      P0, R0, R9, 0   # 0x676e
        SEL              R4, 0, R1, R2, R0   # 0x6772
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6776
        MOV_P            R2, 0, R4, R0, R0   # 0x677a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x677e
        MOVI48           R0, 1059760811   # 0x6782
        MOVI48           R4, 1069547520   # 0x6788
        SEL              R0, 0, R0, R4, R0   # 0x678e
        POR              P1, 0, 0   # 0x6792
        ST_PRED_LOCAL    2, 228   # 0x6794
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x6798
        MOV_P            R2, 0, R1, R0, R0   # 0x679c
        C_FMUL           R14, R0   # 0x67a0
        LD_LOCAL         R3, 16   # 0x67a2
        C_FMUL           R3, R0   # 0x67a6
        C_FMUL           R11, R0   # 0x67a8
        LD_LOCAL         R1, 28   # 0x67aa
        C_FMUL           R0, R1   # 0x67ae
        C_FADD           R0, R2   # 0x67b0
        FNEG_F0          R2, R0, R0, R0   # 0x67b2
        MOV_P            R2, 1, R0, R0, R0   # 0x67b6
        LD_LOCAL         R0, 96   # 0x67ba
        FMUL             R0, R0, R2, R0   # 0x67be
        FSUB             R4, R11, R0, R0   # 0x67c2
        ST_LOCAL         R4, 20   # 0x67c6
        LD_LOCAL         R0, 92   # 0x67ca
        FMUL             R0, R0, R2, R0   # 0x67ce
        FSUB             R1, R3, R0, R0   # 0x67d2
        ST_LOCAL         R1, 16   # 0x67d6
        C_FMUL           R2, R13   # 0x67da
        FSUB             R0, R14, R2, R0   # 0x67dc
        MOVI48           R2, 8388608   # 0x67e0
        FMUL             R3, R0, R0, R0   # 0x67e6
        FFMA_ACC_F0      R3, R1, R1   # 0x67ea
        FFMA_F0          R5, R4, R4, R3   # 0x67ec
        MOVI48           R3, 1266679808   # 0x67f0
        FMUL             R3, R5, R3, R0   # 0x67f6
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x67fa
        SEL              R3, 0, R3, R5, R0   # 0x67fe
        MOVI             R1, 24   # 0x6802
        SEL              R6, 0, R1, R8, R0   # 0x6806
        SHRI             R7, R3, 23   # 0x680a
        SUB              R6, R7, R6, R0   # 0x680e
        MOVI48           R11, 8388607   # 0x6812
        C_AND            R3, R11   # 0x6818
        ADDI             R6, R6, -127   # 0x681a
        ANDI             R7, R6, 1   # 0x681e
        SHLI             R7, R7, 23   # 0x6822
        C_OR             R3, R7   # 0x6826
        C_ADD            R3, R10   # 0x6828
        RSQRT_F32        R7, R3, R0, R0   # 0x682a
        MOVI             R2, 0   # 0x682e
        FMUL             R8, R3, R7, R0   # 0x6832
        MOVI48           R4, 1056964608   # 0x6836
        C_FMUL           R7, R4   # 0x683c
        FNEG_F0          R9, R8, R0, R0   # 0x683e
        FFMA_F0          R9, R9, R7, R4   # 0x6842
        FFMA_ACC_F0      R8, R8, R9   # 0x6846
        MOVI48           R14, 1065353216   # 0x6848
        FNEG_F0          R10, R8, R0, R0   # 0x684e
        FFMA_ACC_F0      R3, R10, R8   # 0x6852
        FFMA_ACC_F0      R7, R7, R9   # 0x6854
        FFMA_F0          R3, R3, R7, R8   # 0x6856
        ANDI             R6, R6, 1022   # 0x685a
        SHLI             R6, R6, 22   # 0x685e
        C_ADD            R3, R6   # 0x6862
        SETP_EQ_NP       P0, R0, R5, R12   # 0x6864
        MOV_P            R3, 0, R5, R0, R0   # 0x6868
        MOVI48           R4, 2147483647   # 0x686c
        AND              R6, R5, R4, R0   # 0x6872
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x6876
        MOV_P            R3, 0, R5, R0, R0   # 0x687a
        SETP_LT_NPI      P0, R0, R5, 0   # 0x687e
        SEL              R5, 0, R4, R3, R0   # 0x6882
        SETP_NE_NPI      P0, R0, R6, 0   # 0x6886
        MOV_P            R3, 0, R5, R0, R0   # 0x688a
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x688e
        MOV_P            R3, 0, R4, R0, R0   # 0x6892
        AND              R5, R3, R4, R0   # 0x6896
        MOVI48           R4, 1266679808   # 0x689a
        FMUL             R6, R5, R4, R0   # 0x68a0
        MOVI48           R4, 8388608   # 0x68a4
        SETP_LT_U_NP     P1, R0, R5, R4   # 0x68aa
        SEL              R7, 1, R6, R5, R0   # 0x68ae
        AND              R6, R7, R11, R0   # 0x68b2
        OR               R8, R6, R14, R0   # 0x68b6
        RCP_F32          R9, R8, R0, R0   # 0x68ba
        FNEG_F0          R6, R8, R0, R0   # 0x68be
        FFMA_F0          R10, R6, R9, R14   # 0x68c2
        FFMA_ACC_F0      R9, R9, R10   # 0x68c6
        FFMA_F0          R10, R6, R9, R14   # 0x68c8
        FFMA_ACC_F0      R9, R9, R10   # 0x68cc
        FFMA_F0          R10, R6, R9, R14   # 0x68ce
        FFMA_ACC_F0      R9, R10, R9   # 0x68d2
        ADDI             R10, R9, -1   # 0x68d4
        FSUB             R11, R9, R10, R0   # 0x68d8
        MOVI48           R1, 1056964608   # 0x68dc
        C_FMUL           R11, R1   # 0x68e2
        FFMA_F0          R12, R6, R9, R14   # 0x68e4
        FFMA_F0          R8, R8, R11, R12   # 0x68e8
        ANDI             R11, R9, 1   # 0x68ec
        SETP_NE_NPI      P2, R0, R11, 0   # 0x68f0
        SEL              R11, 2, R10, R9, R0   # 0x68f4
        C_MOV            R4, R13   # 0x68f8
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x68fa
        SEL              R11, 0, R11, R9, R0   # 0x68fe
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6902
        MOV_P            R11, 0, R10, R0, R0   # 0x6906
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x690a
        SEL              R8, 0, R11, R9, R0   # 0x690e
        ADDI             R10, R9, 1   # 0x6912
        FSUB             R9, R10, R9, R0   # 0x6916
        SEL              R11, 2, R10, R8, R0   # 0x691a
        C_FMUL           R9, R1   # 0x691e
        FFMA_F0          R9, R6, R9, R12   # 0x6920
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6924
        SEL              R11, 0, R11, R8, R0   # 0x6928
        SETP_LT_F_NP     P0, R0, R2, R9   # 0x692c
        MOV_P            R11, 0, R10, R0, R0   # 0x6930
        SETP_LT_F_NP     P0, R0, R2, R12   # 0x6934
        MOV_P            R8, 0, R11, R0, R0   # 0x6938
        SHRI             R7, R7, 23   # 0x693c
        MOVI             R10, 24   # 0x6940
        SEL              R9, 1, R10, R2, R0   # 0x6944
        SUB              R7, R9, R7, R0   # 0x6948
        SHRI             R9, R8, 23   # 0x694c
        C_ADD            R9, R7   # 0x6950
        MOVI48           R7, 4294967170   # 0x6952
        C_SUB            R7, R9   # 0x6958
        SETP_LT_NP       P0, R0, R10, R7   # 0x695a
        ST_PRED_LOCAL    1, 236   # 0x695e
        MOVI             R10, 24   # 0x6962
        MOV_P            R7, 0, R10, R0, R0   # 0x6966
        ADDI             R10, R7, -1   # 0x696a
        MOVI             R11, 1   # 0x696e
        SHL              R10, R11, R10, R0   # 0x6972
        C_SHL            R11, R7   # 0x6976
        MOVI48           R1, 8388607   # 0x6978
        AND              R12, R8, R1, R0   # 0x697e
        MOVI48           R1, 8388608   # 0x6982
        OR               R13, R12, R1, R0   # 0x6988
        SHR              R7, R13, R7, R0   # 0x698c
        ADDI             R11, R11, -1   # 0x6990
        C_AND            R11, R13   # 0x6994
        SETP_LT_U_NP     P0, R0, R10, R11   # 0x6996
        ST_PRED_LOCAL    1, 240   # 0x699a
        MOVI48           R13, 1056964608   # 0x699e
        SETP_EQ_NP       P0, R0, R11, R10   # 0x69a4
        ST_PRED_LOCAL    1, 244   # 0x69a8
        SHLI             R10, R9, 23   # 0x69ac
        C_OR             R10, R12   # 0x69b0
        FFMA_F0          R6, R6, R8, R14   # 0x69b2
        ANDI             R8, R7, 1   # 0x69b6
        SETP_NE_NPI      P0, R0, R8, 0   # 0x69ba
        SETP_LT_F_NP     P1, R0, R2, R6   # 0x69be
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x69c2
        PAND             P0, 2, 0   # 0x69c6
        POR              P0, 1, 0   # 0x69c8
        LD_PRED_LOCAL    2, 240   # 0x69ca
        PAND             P0, 1, 0   # 0x69ce
        ADD              R6, R10, R14, R0   # 0x69d0
        MOVI48           R10, 1065353216   # 0x69d4
        LD_PRED_LOCAL    2, 236   # 0x69da
        POR              P0, 1, 0   # 0x69de
        ADDI_P           R7, 0, R7, 1   # 0x69e0
        LD_PRED_LOCAL    1, 236   # 0x69e4
        MOV_P            R7, 0, R2, R0, R0   # 0x69e8
        MOVI48           R1, 4294967169   # 0x69ec
        SETP_LT_NP       P0, R0, R1, R9   # 0x69f2
        MOV_P            R7, 0, R6, R0, R0   # 0x69f6
        MOVI             R6, 127   # 0x69fa
        SETP_LT_NP       P0, R0, R6, R9   # 0x69fe
        MOVI48           R8, 2139095040   # 0x6a02
        MOV_P            R7, 0, R8, R0, R0   # 0x6a08
        SETP_EQ_NP       P0, R0, R5, R8   # 0x6a0c
        MOV_P            R7, 0, R2, R0, R0   # 0x6a10
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x6a14
        MOV_P            R7, 0, R8, R0, R0   # 0x6a18
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x6a1c
        MOVI48           R2, 2147483648   # 0x6a20
        C_AND            R3, R2   # 0x6a26
        C_OR             R3, R7   # 0x6a28
        MOVI48           R2, 2147483647   # 0x6a2a
        MOV_P            R3, 0, R2, R0, R0   # 0x6a30
        LD_LOCAL         R1, 16   # 0x6a34
        C_FMUL           R1, R3   # 0x6a38
        C_FMUL           R0, R3   # 0x6a3a
        ST_LOCAL         R0, 24   # 0x6a3c
        FMUL             R5, R4, R0, R0   # 0x6a40
        ST_LOCAL         R1, 16   # 0x6a44
        LD_LOCAL         R0, 92   # 0x6a48
        FFMA_ACC_F0      R5, R1, R0   # 0x6a4c
        LD_LOCAL         R0, 20   # 0x6a4e
        C_FMUL           R3, R0   # 0x6a52
        LD_LOCAL         R0, 96   # 0x6a54
        FFMA_F0          R4, R3, R0, R5   # 0x6a58
        LD_LOCAL         R0, 28   # 0x6a5c
        FNEG_F0          R1, R0, R0, R0   # 0x6a60
        LD_PRED_LOCAL    1, 232   # 0x6a64
        MOV_P            R4, 0, R1, R0, R0   # 0x6a68
        LD_LOCAL         R0, 168   # 0x6a6c
        SHLI             R1, R0, 13   # 0x6a70
        C_XOR            R1, R0   # 0x6a74
        SHRI             R5, R1, 17   # 0x6a76
        C_XOR            R1, R5   # 0x6a7a
        SHLI             R5, R1, 5   # 0x6a7c
        XOR              R0, R5, R1, R0   # 0x6a80
        ST_LOCAL         R0, 168   # 0x6a84
        SHRI             R1, R0, 8   # 0x6a88
        CVT_F32_U32      R1, R1, R0, R0   # 0x6a8c
        MOVI48           R0, 864026624   # 0x6a90
        C_FMUL           R1, R0   # 0x6a96
        FSUB             R5, R10, R4, R0   # 0x6a98
        FMUL             R4, R5, R5, R0   # 0x6a9c
        MOVI48           R0, 1064682127   # 0x6aa0
        FMUL             R6, R4, R0, R0   # 0x6aa6
        C_FMUL           R4, R6   # 0x6aaa
        C_FMUL           R4, R5   # 0x6aac
        MOVI48           R0, 1025758986   # 0x6aae
        C_FADD           R4, R0   # 0x6ab4
        FMUL             R5, R4, R13, R0   # 0x6ab6
        MOVI48           R0, 1048576000   # 0x6aba
        C_FADD           R5, R0   # 0x6ac0
        SETP_LT_F_NP     P0, R0, R1, R5   # 0x6ac2
        BRA_PRED         4, L6d6e   # 0x6ac6
        MOVI48           R0, 953267991   # 0x6aca
        LD_LOCAL         R1, 52   # 0x6ad0
        LD_LOCAL         R2, 60   # 0x6ad4
        FFMA_ACC_F0      R1, R2, R0   # 0x6ad8
        ST_LOCAL         R1, 28   # 0x6ada
        LD_LOCAL         R1, 48   # 0x6ade
        LD_LOCAL         R2, 56   # 0x6ae2
        FFMA_ACC_F0      R1, R2, R0   # 0x6ae6
        ST_LOCAL         R1, 32   # 0x6ae8
        LD_LOCAL         R1, 12   # 0x6aec
        LD_LOCAL         R2, 76   # 0x6af0
        FFMA_F0          R0, R2, R0, R1   # 0x6af4
        ST_LOCAL         R0, 36   # 0x6af8
        FABS_F0          R1, R5, R0, R0   # 0x6afc
        MOVI48           R7, 1266679808   # 0x6b00
        C_FMUL           R1, R7   # 0x6b06
        MOVI48           R0, 2147483647   # 0x6b08
        C_AND            R0, R5   # 0x6b0e
        MOVI48           R11, 2147483647   # 0x6b10
        MOVI48           R2, 8388608   # 0x6b16
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x6b1c
        ST_PRED_LOCAL    1, 232   # 0x6b20
        MOVI48           R12, 8388608   # 0x6b24
        SEL              R3, 0, R1, R0, R0   # 0x6b2a
        MOVI48           R14, 8388607   # 0x6b2e
        AND              R1, R3, R14, R0   # 0x6b34
        OR               R8, R1, R10, R0   # 0x6b38
        RCP_F32          R2, R8, R0, R0   # 0x6b3c
        FNEG_F0          R1, R8, R0, R0   # 0x6b40
        FFMA_F0          R6, R1, R2, R10   # 0x6b44
        FFMA_ACC_F0      R2, R2, R6   # 0x6b48
        FABS_F0          R6, R4, R0, R0   # 0x6b4a
        C_FMUL           R6, R7   # 0x6b4e
        FFMA_F0          R7, R1, R2, R10   # 0x6b50
        FFMA_F0          R9, R2, R7, R2   # 0x6b54
        AND              R2, R4, R11, R0   # 0x6b58
        SETP_LT_U_NP     P1, R0, R2, R12   # 0x6b5c
        SEL              R7, 1, R6, R2, R0   # 0x6b60
        AND              R6, R7, R14, R0   # 0x6b64
        C_OR             R6, R10   # 0x6b68
        FMUL             R10, R6, R9, R0   # 0x6b6a
        FFMA_F0          R11, R1, R10, R6   # 0x6b6e
        FFMA_F0          R9, R11, R9, R10   # 0x6b72
        ADDI             R10, R9, -1   # 0x6b76
        FSUB             R11, R9, R10, R0   # 0x6b7a
        C_FMUL           R11, R13   # 0x6b7e
        FFMA_F0          R12, R1, R9, R6   # 0x6b80
        FFMA_F0          R8, R8, R11, R12   # 0x6b84
        ANDI             R11, R9, 1   # 0x6b88
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6b8c
        SEL              R11, 2, R10, R9, R0   # 0x6b90
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x6b94
        SEL              R11, 0, R11, R9, R0   # 0x6b98
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6b9c
        MOV_P            R11, 0, R10, R0, R0   # 0x6ba0
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6ba4
        SEL              R8, 0, R11, R9, R0   # 0x6ba8
        ADDI             R10, R9, 1   # 0x6bac
        FSUB             R9, R10, R9, R0   # 0x6bb0
        MOVI48           R11, 1056964608   # 0x6bb4
        C_FMUL           R9, R11   # 0x6bba
        SEL              R11, 2, R10, R8, R0   # 0x6bbc
        FFMA_F0          R9, R1, R9, R12   # 0x6bc0
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6bc4
        SEL              R11, 0, R11, R8, R0   # 0x6bc8
        MOVI             R13, 0   # 0x6bcc
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x6bd0
        MOV_P            R11, 0, R10, R0, R0   # 0x6bd4
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6bd8
        MOV_P            R8, 0, R11, R0, R0   # 0x6bdc
        SHRI             R3, R3, 23   # 0x6be0
        MOVI             R10, 24   # 0x6be4
        LD_PRED_LOCAL    1, 232   # 0x6be8
        SEL              R9, 0, R10, R13, R0   # 0x6bec
        SUB              R3, R9, R3, R0   # 0x6bf0
        SHRI             R7, R7, 23   # 0x6bf4
        SEL              R9, 1, R10, R13, R0   # 0x6bf8
        C_SUB            R7, R9   # 0x6bfc
        C_ADD            R3, R7   # 0x6bfe
        SHRI             R7, R8, 23   # 0x6c00
        C_ADD            R3, R7   # 0x6c04
        MOVI             R11, 1   # 0x6c06
        SUB              R7, R11, R3, R0   # 0x6c0a
        SETP_LT_NP       P0, R0, R10, R7   # 0x6c0e
        ST_PRED_LOCAL    1, 232   # 0x6c12
        MOV_P            R7, 0, R10, R0, R0   # 0x6c16
        FFMA_ACC_F0      R6, R1, R8   # 0x6c1a
        C_AND            R8, R14   # 0x6c1c
        ADDI             R1, R7, -1   # 0x6c1e
        SHL              R1, R11, R1, R0   # 0x6c22
        SHL              R9, R11, R7, R0   # 0x6c26
        ADDI             R9, R9, -1   # 0x6c2a
        MOVI48           R10, 8388608   # 0x6c2e
        C_OR             R10, R8   # 0x6c34
        C_AND            R9, R10   # 0x6c36
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x6c38
        ST_PRED_LOCAL    1, 236   # 0x6c3c
        SETP_EQ_NP       P0, R0, R9, R1   # 0x6c40
        ST_PRED_LOCAL    1, 240   # 0x6c44
        SHR              R1, R10, R7, R0   # 0x6c48
        MOVI48           R10, 1065353216   # 0x6c4c
        ANDI             R7, R1, 1   # 0x6c52
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6c56
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x6c5a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6c5e
        PAND             P0, 2, 0   # 0x6c62
        POR              P0, 1, 0   # 0x6c64
        LD_PRED_LOCAL    2, 236   # 0x6c66
        PAND             P0, 1, 0   # 0x6c6a
        ADDI             R3, R3, -127   # 0x6c6c
        SHLI             R6, R3, 23   # 0x6c70
        C_OR             R6, R8   # 0x6c74
        LD_PRED_LOCAL    2, 232   # 0x6c76
        POR              P0, 1, 0   # 0x6c7a
        C_ADD            R6, R10   # 0x6c7c
        ADDI_P           R1, 0, R1, 1   # 0x6c7e
        LD_PRED_LOCAL    1, 232   # 0x6c82
        MOV_P            R1, 0, R13, R0, R0   # 0x6c86
        MOVI48           R7, 4294967169   # 0x6c8a
        SETP_LT_NP       P0, R0, R7, R3   # 0x6c90
        MOV_P            R1, 0, R6, R0, R0   # 0x6c94
        MOVI             R6, 127   # 0x6c98
        SETP_LT_NP       P0, R0, R6, R3   # 0x6c9c
        MOVI48           R6, 2139095040   # 0x6ca0
        MOV_P            R1, 0, R6, R0, R0   # 0x6ca6
        SETP_EQ_NP       P0, R0, R0, R6   # 0x6caa
        MOV_P            R1, 0, R13, R0, R0   # 0x6cae
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6cb2
        MOV_P            R1, 1, R13, R0, R0   # 0x6cb6
        XOR              R3, R4, R5, R0   # 0x6cba
        MOVI48           R4, 2147483648   # 0x6cbe
        C_AND            R3, R4   # 0x6cc4
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x6cc6
        MOV_P            R1, 1, R6, R0, R0   # 0x6cca
        SETP_EQ_NP       P1, R0, R2, R6   # 0x6cce
        MOV_P            R1, 1, R6, R0, R0   # 0x6cd2
        C_OR             R1, R3   # 0x6cd6
        MOVI48           R3, 2147483647   # 0x6cd8
        SEL              R3, 0, R3, R1, R0   # 0x6cde
        MOV_P            R1, 1, R3, R0, R0   # 0x6ce2
        OR               R3, R2, R0, R0   # 0x6ce6
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x6cea
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x6cee
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x6cf2
        MOVI48           R0, 2147483647   # 0x6cf6
        MOV_P            R1, 2, R0, R0, R0   # 0x6cfc
        MOV_P            R1, 1, R0, R0, R0   # 0x6d00
        MOV_P            R1, 0, R0, R0, R0   # 0x6d04
        MOVI             R8, 0   # 0x6d08
        LD_LOCAL         R2, 72   # 0x6d0c
        LD_LOCAL         R11, 84   # 0x6d10
        LD_LOCAL         R13, 100   # 0x6d14
        BRA              L6fe2   # 0x6d18
L6d1c:  MOVI48           R0, 953267991   # 0x6d1c
        LD_LOCAL         R1, 52   # 0x6d22
        FFMA_ACC_F0      R1, R7, R0   # 0x6d26
        ST_LOCAL         R1, 28   # 0x6d28
        LD_LOCAL         R1, 48   # 0x6d2c
        FFMA_ACC_F0      R1, R6, R0   # 0x6d30
        ST_LOCAL         R1, 32   # 0x6d32
        LD_LOCAL         R1, 12   # 0x6d36
        FFMA_F0          R0, R4, R0, R1   # 0x6d3a
        ST_LOCAL         R0, 36   # 0x6d3e
        MOVI             R6, 4   # 0x6d42
        LD_LOCAL         R3, 128   # 0x6d46
        LD_LOCAL         R4, 132   # 0x6d4a
        LD_LOCAL         R5, 136   # 0x6d4e
        LD_LOCAL         R14, 64   # 0x6d52
        LD_LOCAL         R7, 68   # 0x6d56
        LD_LOCAL         R2, 72   # 0x6d5a
        LD_LOCAL         R11, 84   # 0x6d5e
        LD_LOCAL         R13, 100   # 0x6d62
        MOVI             R8, 0   # 0x6d66
        BRA              L7020   # 0x6d6a
L6d6e:  MOVI48           R0, 3100751639   # 0x6d6e
        LD_LOCAL         R1, 52   # 0x6d74
        LD_LOCAL         R2, 60   # 0x6d78
        FFMA_ACC_F0      R1, R2, R0   # 0x6d7c
        ST_LOCAL         R1, 28   # 0x6d7e
        LD_LOCAL         R1, 48   # 0x6d82
        LD_LOCAL         R2, 56   # 0x6d86
        FFMA_ACC_F0      R1, R2, R0   # 0x6d8a
        ST_LOCAL         R1, 32   # 0x6d8c
        LD_LOCAL         R1, 12   # 0x6d90
        LD_LOCAL         R2, 76   # 0x6d94
        FFMA_F0          R0, R2, R0, R1   # 0x6d98
        ST_LOCAL         R0, 36   # 0x6d9c
        FSUB             R2, R10, R5, R0   # 0x6da0
        ST_LOCAL         R2, 12   # 0x6da4
        FABS_F0          R1, R2, R0, R0   # 0x6da8
        MOVI48           R12, 1266679808   # 0x6dac
        C_FMUL           R1, R12   # 0x6db2
        MOVI48           R0, 2147483647   # 0x6db4
        AND              R5, R2, R0, R0   # 0x6dba
        MOVI48           R13, 2147483647   # 0x6dbe
        MOVI48           R6, 8388608   # 0x6dc4
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x6dca
        ST_PRED_LOCAL    1, 232   # 0x6dce
        SEL              R8, 0, R1, R5, R0   # 0x6dd2
        MOVI48           R0, 8388607   # 0x6dd6
        AND              R1, R8, R0, R0   # 0x6ddc
        MOVI48           R14, 8388607   # 0x6de0
        OR               R11, R1, R10, R0   # 0x6de6
        RCP_F32          R1, R11, R0, R0   # 0x6dea
        FNEG_F0          R7, R11, R0, R0   # 0x6dee
        FFMA_F0          R9, R7, R1, R10   # 0x6df2
        FFMA_F0          R9, R1, R9, R1   # 0x6df6
        FSUB             R2, R10, R4, R0   # 0x6dfa
        MOVI48           R0, 1065353216   # 0x6dfe
        FABS_F0          R10, R2, R0, R0   # 0x6e04
        C_FMUL           R10, R12   # 0x6e08
        FFMA_F0          R4, R7, R9, R0   # 0x6e0a
        FFMA_F0          R12, R9, R4, R9   # 0x6e0e
        AND              R4, R2, R13, R0   # 0x6e12
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x6e16
        SEL              R10, 1, R10, R4, R0   # 0x6e1a
        AND              R9, R10, R14, R0   # 0x6e1e
        C_OR             R9, R0   # 0x6e22
        MOVI48           R1, 1056964608   # 0x6e24
        FMUL             R13, R9, R12, R0   # 0x6e2a
        FFMA_F0          R14, R7, R13, R9   # 0x6e2e
        FFMA_F0          R12, R14, R12, R13   # 0x6e32
        ADDI             R13, R12, -1   # 0x6e36
        FSUB             R14, R12, R13, R0   # 0x6e3a
        C_FMUL           R14, R1   # 0x6e3e
        FFMA_F0          R0, R7, R12, R9   # 0x6e40
        FFMA_F0          R11, R11, R14, R0   # 0x6e44
        ANDI             R14, R12, 1   # 0x6e48
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6e4c
        SEL              R14, 2, R13, R12, R0   # 0x6e50
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6e54
        SEL              R6, 0, R14, R12, R0   # 0x6e58
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x6e5c
        MOV_P            R6, 0, R13, R0, R0   # 0x6e60
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6e64
        SEL              R6, 0, R6, R12, R0   # 0x6e68
        ADDI             R11, R12, 1   # 0x6e6c
        FSUB             R12, R11, R12, R0   # 0x6e70
        C_FMUL           R12, R1   # 0x6e74
        SEL              R13, 2, R11, R6, R0   # 0x6e76
        FFMA_F0          R12, R7, R12, R0   # 0x6e7a
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x6e7e
        MOVI             R14, 1   # 0x6e82
        SEL              R13, 0, R13, R6, R0   # 0x6e86
        MOVI             R1, 0   # 0x6e8a
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x6e8e
        MOV_P            R13, 0, R11, R0, R0   # 0x6e92
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x6e96
        MOV_P            R6, 0, R13, R0, R0   # 0x6e9a
        SHRI             R0, R8, 23   # 0x6e9e
        MOVI             R11, 24   # 0x6ea2
        LD_PRED_LOCAL    1, 232   # 0x6ea6
        SEL              R8, 0, R11, R1, R0   # 0x6eaa
        SUB              R0, R8, R0, R0   # 0x6eae
        SHRI             R8, R10, 23   # 0x6eb2
        SEL              R10, 1, R11, R1, R0   # 0x6eb6
        C_SUB            R8, R10   # 0x6eba
        C_ADD            R0, R8   # 0x6ebc
        SHRI             R8, R6, 23   # 0x6ebe
        C_ADD            R0, R8   # 0x6ec2
        SUB              R8, R14, R0, R0   # 0x6ec4
        SETP_LT_NP       P0, R0, R11, R8   # 0x6ec8
        ST_PRED_LOCAL    1, 232   # 0x6ecc
        MOV_P            R8, 0, R11, R0, R0   # 0x6ed0
        FFMA_ACC_F0      R9, R7, R6   # 0x6ed4
        MOVI48           R7, 8388607   # 0x6ed6
        C_AND            R6, R7   # 0x6edc
        ADDI             R7, R8, -1   # 0x6ede
        SHL              R7, R14, R7, R0   # 0x6ee2
        SHL              R10, R14, R8, R0   # 0x6ee6
        ADDI             R10, R10, -1   # 0x6eea
        MOVI48           R11, 8388608   # 0x6eee
        C_OR             R11, R6   # 0x6ef4
        C_AND            R10, R11   # 0x6ef6
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x6ef8
        ST_PRED_LOCAL    1, 236   # 0x6efc
        SETP_EQ_NP       P0, R0, R10, R7   # 0x6f00
        ST_PRED_LOCAL    1, 240   # 0x6f04
        MOVI48           R10, 1065353216   # 0x6f08
        SHR              R7, R11, R8, R0   # 0x6f0e
        ANDI             R8, R7, 1   # 0x6f12
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6f16
        SETP_LT_F_NP     P1, R0, R1, R9   # 0x6f1a
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x6f1e
        PAND             P0, 2, 0   # 0x6f22
        POR              P0, 1, 0   # 0x6f24
        LD_PRED_LOCAL    2, 236   # 0x6f26
        PAND             P0, 1, 0   # 0x6f2a
        ADDI             R0, R0, -127   # 0x6f2c
        SHLI             R8, R0, 23   # 0x6f30
        C_OR             R6, R8   # 0x6f34
        LD_PRED_LOCAL    2, 232   # 0x6f36
        POR              P0, 1, 0   # 0x6f3a
        C_ADD            R6, R10   # 0x6f3c
        ADDI_P           R7, 0, R7, 1   # 0x6f3e
        LD_PRED_LOCAL    1, 232   # 0x6f42
        MOV_P            R7, 0, R1, R0, R0   # 0x6f46
        MOVI48           R8, 4294967169   # 0x6f4a
        SETP_LT_NP       P0, R0, R8, R0   # 0x6f50
        MOV_P            R7, 0, R6, R0, R0   # 0x6f54
        MOVI             R6, 127   # 0x6f58
        SETP_LT_NP       P0, R0, R6, R0   # 0x6f5c
        MOVI48           R6, 2139095040   # 0x6f60
        MOV_P            R7, 0, R6, R0, R0   # 0x6f66
        SETP_EQ_NP       P0, R0, R5, R6   # 0x6f6a
        MOV_P            R7, 0, R1, R0, R0   # 0x6f6e
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6f72
        MOV_P            R7, 1, R1, R0, R0   # 0x6f76
        LD_LOCAL         R0, 12   # 0x6f7a
        C_XOR            R0, R2   # 0x6f7e
        MOVI48           R1, 2147483648   # 0x6f80
        C_AND            R0, R1   # 0x6f86
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x6f88
        MOV_P            R7, 1, R6, R0, R0   # 0x6f8c
        SETP_EQ_NP       P1, R0, R4, R6   # 0x6f90
        MOV_P            R7, 1, R6, R0, R0   # 0x6f94
        OR               R1, R7, R0, R0   # 0x6f98
        MOVI48           R0, 2147483647   # 0x6f9c
        SEL              R0, 0, R0, R1, R0   # 0x6fa2
        MOV_P            R1, 1, R0, R0, R0   # 0x6fa6
        OR               R0, R4, R5, R0   # 0x6faa
        SETP_LT_U_NP     P0, R0, R6, R4   # 0x6fae
        SETP_LT_U_NP     P1, R0, R6, R5   # 0x6fb2
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x6fb6
        MOVI48           R0, 2147483647   # 0x6fba
        MOV_P            R1, 2, R0, R0, R0   # 0x6fc0
        MOV_P            R1, 1, R0, R0, R0   # 0x6fc4
        MOV_P            R1, 0, R0, R0, R0   # 0x6fc8
        LD_LOCAL         R0, 24   # 0x6fcc
        ST_LOCAL         R0, 40   # 0x6fd0
        LD_LOCAL         R13, 16   # 0x6fd4
        C_MOV            R11, R3   # 0x6fd8
        MOVI             R8, 0   # 0x6fda
        LD_LOCAL         R2, 72   # 0x6fde
L6fe2:  LD_LOCAL         R0, 164   # 0x6fe2
        C_FMUL           R0, R1   # 0x6fe6
        ST_LOCAL         R0, 164   # 0x6fe8
        LD_LOCAL         R0, 160   # 0x6fec
        C_FMUL           R0, R1   # 0x6ff0
        ST_LOCAL         R0, 160   # 0x6ff2
        LD_LOCAL         R0, 156   # 0x6ff6
        C_FMUL           R0, R1   # 0x6ffa
        ST_LOCAL         R0, 156   # 0x6ffc
        MOVI             R6, 0   # 0x7000
        LD_LOCAL         R3, 128   # 0x7004
        LD_LOCAL         R4, 132   # 0x7008
        LD_LOCAL         R5, 136   # 0x700c
        LD_LOCAL         R9, 112   # 0x7010
        LD_LOCAL         R12, 116   # 0x7014
        LD_LOCAL         R14, 64   # 0x7018
        LD_LOCAL         R7, 68   # 0x701c
L7020:  LD_LOCAL         R0, 80   # 0x7020
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x7024
        BRA_PRED         0, L7030   # 0x7028
        MOVI             R6, 0   # 0x702c
L7030:  LD_LOCAL         R0, 40   # 0x7030
        ST_LOCAL         R0, 20   # 0x7034
        ST_LOCAL         R13, 16   # 0x7038
L703c:  ST_LOCAL         R12, 116   # 0x703c
        ST_LOCAL         R9, 112   # 0x7040
        C_FADD           R5, R2   # 0x7044
        C_FADD           R4, R7   # 0x7046
        C_FADD           R3, R14   # 0x7048
        ORI              R0, R6, 4   # 0x704a
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x704e
        BRA_PRED         4, L7068   # 0x7052
        LD_LOCAL         R0, 120   # 0x7056
        C_ADDI           R0, 1   # 0x705a
        ST_LOCAL         R0, 120   # 0x705c
        SETP_NE_NPI      P0, R0, R0, 8   # 0x7060
        BRA_PRED         0, L413e   # 0x7064
L7068:  MOVI             R0, 2   # 0x7068
        LD_GLOBAL        R0, R0, 36   # 0x706c
        MOVI             R1, 12   # 0x7070
        LD_LOCAL         R2, 184   # 0x7074
        MAD_ACC          R0, R2, R1   # 0x7078
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x707a
        C_FADD           R5, R1   # 0x707e
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x7080
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x7084
        C_FADD           R4, R1   # 0x7088
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x708a
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x708e
        C_FADD           R3, R1   # 0x7092
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x7094
        LD_LOCAL         R0, 200   # 0x7098
        LD_LOCAL         R7, 180   # 0x709c
        C_ADD            R7, R0   # 0x70a0
        LD_LOCAL         R0, 188   # 0x70a2
        SETP_LT_NP       P0, R0, R7, R0   # 0x70a6
        LD_LOCAL         R4, 192   # 0x70aa
        MOVI48           R11, 8388607   # 0x70ae
        MOVI48           R6, 2147483647   # 0x70b4
        BRA_PRED         0, L3926   # 0x70ba
L70be:  LD_LOCAL         R2, 88   # 0x70be
        LD_LOCAL         R0, 44   # 0x70c2
        C_ADD            R2, R0   # 0x70c6
        LD_LOCAL         R1, 216   # 0x70c8
        C_ADDI           R1, 1   # 0x70cc
        LD_LOCAL         R0, 224   # 0x70ce
        ST_LOCAL         R1, 216   # 0x70d2
        SETP_NE_NP       P0, R0, R1, R0   # 0x70d6
        BRA_PRED         4, L70e6   # 0x70da
        BRA              L38ee   # 0x70de
L70e2:  LD_LOCAL         R2, 88   # 0x70e2
L70e6:  LD_LOCAL         R1, 228   # 0x70e6
        C_SHLI           R1, 2   # 0x70ea
        MOVI             R0, 2   # 0x70ec
        LD_GLOBAL        R0, R0, 44   # 0x70f0
        C_ADD            R0, R1   # 0x70f4
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x70f6
        C_EXIT           0   # 0x70fa

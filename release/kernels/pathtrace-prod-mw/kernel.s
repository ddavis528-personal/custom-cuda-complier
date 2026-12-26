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
        BRA_PRED         0, L38d2   # 0x0058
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
        BRA_PRED         0, L38d2   # 0x0092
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
        MOVI48           R10, 8388608   # 0x00d2
        MOVI             R8, 1   # 0x00d8
        MOVI             R0, 0   # 0x00dc
        ST_LOCAL         R0, 84   # 0x00e0
L00e4:  LD_LOCAL         R5, 180   # 0x00e4
        SRAI             R0, R5, 31   # 0x00e8
        XOR              R1, R5, R0, R0   # 0x00ec
        SUB              R0, R1, R0, R0   # 0x00f0
        SRAI             R1, R7, 31   # 0x00f4
        XOR              R2, R7, R1, R0   # 0x00f8
        C_SUB            R2, R1   # 0x00fc
        RCP_U32          R1, R0, R0, R0   # 0x00fe
        MUL_LO           R3, R1, R0, R0   # 0x0102
        C_NEG            R3, R3   # 0x0106
        MUL_HI_U         R3, R1, R3, R0   # 0x0108
        C_ADD            R1, R3   # 0x010c
        MUL_HI_U         R1, R2, R1, R0   # 0x010e
        MUL_LO           R3, R1, R0, R0   # 0x0112
        C_SUB            R2, R3   # 0x0116
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x0118
        ADDI             R3, R1, 1   # 0x011c
        MOV_P            R1, 0, R3, R0, R0   # 0x0120
        SUB              R3, R2, R0, R0   # 0x0124
        MOV_P            R2, 0, R3, R0, R0   # 0x0128
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x012c
        ADDI             R0, R1, 1   # 0x0130
        MOV_P            R1, 0, R0, R0, R0   # 0x0134
        XOR              R0, R7, R5, R0   # 0x0138
        SETP_LT_NPI      P0, R0, R0, 0   # 0x013c
        C_NEG            R0, R1   # 0x0140
        MOV_P            R1, 0, R0, R0, R0   # 0x0142
        LD_LOCAL         R2, 164   # 0x0146
        FABS_F0          R0, R2, R0, R0   # 0x014a
        C_FMUL           R0, R13   # 0x014e
        MOVI48           R3, 2147483647   # 0x0150
        C_AND            R3, R2   # 0x0156
        ST_LOCAL         R3, 12   # 0x0158
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x015c
        ST_PRED_LOCAL    1, 228   # 0x0160
        SEL              R2, 0, R0, R3, R0   # 0x0164
        ST_LOCAL         R2, 32   # 0x0168
        MOVI48           R0, 8388607   # 0x016c
        C_AND            R0, R2   # 0x0172
        MOVI48           R3, 1065353216   # 0x0174
        OR               R14, R0, R3, R0   # 0x017a
        RCP_F32          R0, R14, R0, R0   # 0x017e
        FNEG_F0          R6, R14, R0, R0   # 0x0182
        FFMA_F0          R2, R6, R0, R3   # 0x0186
        FFMA_ACC_F0      R0, R0, R2   # 0x018a
        FFMA_F0          R2, R6, R0, R3   # 0x018c
        MOVI48           R12, 1065353216   # 0x0190
        FFMA_ACC_F0      R0, R0, R2   # 0x0196
        SHLI             R2, R1, 2   # 0x0198
        LD_LOCAL         R3, 204   # 0x019c
        C_OR             R2, R3   # 0x01a0
        C_MUL_LO         R1, R5   # 0x01a2
        ST_LOCAL         R7, 172   # 0x01a4
        SUB              R1, R7, R1, R0   # 0x01a8
        C_SHLI           R1, 3   # 0x01ac
        LD_LOCAL         R3, 200   # 0x01ae
        C_OR             R3, R1   # 0x01b2
        MADLO            R4, R2, R4, R3   # 0x01b4
        MOVI             R1, 9781   # 0x01b8
        ST_LOCAL         R4, 176   # 0x01bc
        C_MUL_LO         R1, R4   # 0x01c0
        C_ADDI           R1, 1   # 0x01c2
        SHRI             R4, R1, 16   # 0x01c4
        C_XOR            R1, R4   # 0x01c8
        XORI             R1, R1, 61   # 0x01ca
        MULI             R1, R1, 9   # 0x01ce
        SHRI             R4, R1, 4   # 0x01d2
        C_XOR            R1, R4   # 0x01d6
        MOVI48           R4, 668265261   # 0x01d8
        C_MUL_LO         R1, R4   # 0x01de
        SHRI             R4, R1, 15   # 0x01e0
        C_XOR            R1, R4   # 0x01e4
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x01e6
        SEL              R1, 0, R1, R8, R0   # 0x01ea
        SHLI             R4, R1, 13   # 0x01ee
        C_XOR            R1, R4   # 0x01f2
        SHRI             R4, R1, 17   # 0x01f4
        C_XOR            R1, R4   # 0x01f8
        SHLI             R4, R1, 5   # 0x01fa
        XOR              R9, R4, R1, R0   # 0x01fe
        SHLI             R1, R9, 13   # 0x0202
        C_XOR            R1, R9   # 0x0206
        SHRI             R4, R1, 17   # 0x0208
        C_XOR            R1, R4   # 0x020c
        SHLI             R4, R1, 5   # 0x020e
        C_XOR            R4, R1   # 0x0212
        CVT_F32_S32      R1, R2, R0, R0   # 0x0214
        ST_LOCAL         R4, 160   # 0x0218
        SHRI             R2, R4, 8   # 0x021c
        CVT_F32_U32      R7, R2, R0, R0   # 0x0220
        MOVI48           R2, 864026624   # 0x0224
        C_FMUL           R7, R2   # 0x022a
        C_FADD           R7, R1   # 0x022c
        FABS_F0          R1, R7, R0, R0   # 0x022e
        C_FMUL           R1, R13   # 0x0232
        MOVI48           R10, 2147483647   # 0x0234
        AND              R4, R7, R10, R0   # 0x023a
        ST_LOCAL         R4, 20   # 0x023e
        MOVI48           R8, 8388608   # 0x0242
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x0248
        ST_PRED_LOCAL    1, 240   # 0x024c
        SEL              R1, 0, R1, R4, R0   # 0x0250
        ST_LOCAL         R1, 44   # 0x0254
        MOVI48           R4, 8388607   # 0x0258
        C_AND            R1, R4   # 0x025e
        C_OR             R12, R1   # 0x0260
        FMUL             R1, R12, R0, R0   # 0x0262
        FFMA_F0          R2, R6, R1, R12   # 0x0266
        FFMA_F0          R5, R2, R0, R1   # 0x026a
        LD_LOCAL         R1, 168   # 0x026e
        FABS_F0          R0, R1, R0, R0   # 0x0272
        C_FMUL           R0, R13   # 0x0276
        C_AND            R1, R10   # 0x0278
        ST_LOCAL         R1, 16   # 0x027a
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x027e
        ST_PRED_LOCAL    1, 232   # 0x0282
        SEL              R0, 0, R0, R1, R0   # 0x0286
        ST_LOCAL         R0, 36   # 0x028a
        C_AND            R0, R4   # 0x028e
        MOVI48           R1, 1065353216   # 0x0290
        OR               R2, R0, R1, R0   # 0x0296
        RCP_F32          R0, R2, R0, R0   # 0x029a
        FNEG_F0          R8, R2, R0, R0   # 0x029e
        FFMA_F0          R4, R8, R0, R1   # 0x02a2
        FFMA_ACC_F0      R0, R0, R4   # 0x02a6
        FFMA_F0          R4, R8, R0, R1   # 0x02a8
        MOVI48           R11, 1065353216   # 0x02ac
        FFMA_ACC_F0      R0, R0, R4   # 0x02b2
        C_SHRI           R9, 8   # 0x02b4
        CVT_F32_U32      R4, R9, R0, R0   # 0x02b6
        MOVI48           R1, 864026624   # 0x02ba
        C_FMUL           R4, R1   # 0x02c0
        CVT_F32_S32      R1, R3, R0, R0   # 0x02c2
        C_FADD           R1, R4   # 0x02c6
        ST_LOCAL         R1, 28   # 0x02c8
        FABS_F0          R3, R1, R0, R0   # 0x02cc
        C_FMUL           R3, R13   # 0x02d0
        C_AND            R1, R10   # 0x02d2
        ST_LOCAL         R1, 24   # 0x02d4
        MOVI48           R4, 8388608   # 0x02d8
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x02de
        ST_PRED_LOCAL    1, 236   # 0x02e2
        SEL              R1, 0, R3, R1, R0   # 0x02e6
        ST_LOCAL         R1, 40   # 0x02ea
        MOVI48           R3, 8388607   # 0x02ee
        C_AND            R3, R1   # 0x02f4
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
        MOVI48           R13, 1266679808   # 0x03d0
        MOVI             R0, 0   # 0x03d6
        SETP_LT_F_NP     P0, R0, R0, R3   # 0x03da
        MOV_P            R14, 0, R5, R0, R0   # 0x03de
        LD_LOCAL         R0, 32   # 0x03e2
        SHRI             R0, R0, 23   # 0x03e6
        MOVI             R1, 0   # 0x03ea
        MOVI             R9, 24   # 0x03ee
        LD_PRED_LOCAL    1, 228   # 0x03f2
        SEL              R1, 0, R9, R1, R0   # 0x03f6
        SUB              R0, R1, R0, R0   # 0x03fa
        LD_LOCAL         R1, 44   # 0x03fe
        SHRI             R1, R1, 23   # 0x0402
        MOVI             R3, 0   # 0x0406
        LD_PRED_LOCAL    1, 240   # 0x040a
        SEL              R3, 0, R9, R3, R0   # 0x040e
        C_SUB            R1, R3   # 0x0412
        C_ADD            R0, R1   # 0x0414
        SHRI             R1, R2, 23   # 0x0416
        C_ADD            R0, R1   # 0x041a
        FFMA_F0          R1, R6, R2, R12   # 0x041c
        MOVI             R5, 1   # 0x0420
        SUB              R3, R5, R0, R0   # 0x0424
        SETP_LT_NP       P0, R0, R9, R3   # 0x0428
        ST_PRED_LOCAL    1, 228   # 0x042c
        MOV_P            R3, 0, R9, R0, R0   # 0x0430
        ADDI             R4, R3, -1   # 0x0434
        SHL              R4, R5, R4, R0   # 0x0438
        C_SHL            R5, R3   # 0x043c
        ADDI             R5, R5, -1   # 0x043e
        MOVI48           R6, 8388607   # 0x0442
        C_AND            R2, R6   # 0x0448
        MOVI48           R6, 8388608   # 0x044a
        C_OR             R6, R2   # 0x0450
        C_AND            R5, R6   # 0x0452
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x0454
        ST_PRED_LOCAL    1, 240   # 0x0458
        MOVI48           R11, 8388608   # 0x045c
        SETP_EQ_NP       P2, R0, R5, R4   # 0x0462
        C_SHR            R6, R3   # 0x0466
        ANDI             R3, R6, 1   # 0x0468
        SETP_NE_NPI      P0, R0, R3, 0   # 0x046c
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0470
        PAND             P0, 1, 0   # 0x0474
        MOVI             R3, 0   # 0x0476
        SETP_LT_F_NP     P1, R0, R3, R1   # 0x047a
        POR              P0, 1, 0   # 0x047e
        PAND             P0, 2, 0   # 0x0480
        ADDI             R12, R0, -127   # 0x0482
        SHLI             R0, R12, 23   # 0x0486
        C_OR             R0, R2   # 0x048a
        LD_PRED_LOCAL    2, 236   # 0x048c
        POR              P0, 1, 0   # 0x0490
        ADDI_P           R6, 0, R6, 1   # 0x0492
        MOVI             R1, 0   # 0x0496
        LD_PRED_LOCAL    1, 228   # 0x049a
        MOV_P            R6, 0, R1, R0, R0   # 0x049e
        MOVI48           R9, 1065353216   # 0x04a2
        C_ADD            R0, R9   # 0x04a8
        MOVI48           R1, 4294967169   # 0x04aa
        SETP_LT_NP       P0, R0, R1, R12   # 0x04b0
        MOV_P            R6, 0, R0, R0, R0   # 0x04b4
        LD_LOCAL         R0, 36   # 0x04b8
        SHRI             R0, R0, 23   # 0x04bc
        MOVI             R1, 0   # 0x04c0
        MOVI             R4, 24   # 0x04c4
        LD_PRED_LOCAL    1, 232   # 0x04c8
        SEL              R1, 0, R4, R1, R0   # 0x04cc
        SUB              R0, R1, R0, R0   # 0x04d0
        LD_LOCAL         R1, 40   # 0x04d4
        SHRI             R1, R1, 23   # 0x04d8
        MOVI             R2, 0   # 0x04dc
        LD_PRED_LOCAL    1, 236   # 0x04e0
        SEL              R2, 0, R4, R2, R0   # 0x04e4
        C_SUB            R1, R2   # 0x04e8
        C_ADD            R0, R1   # 0x04ea
        SHRI             R1, R14, 23   # 0x04ec
        C_ADD            R1, R0   # 0x04f0
        FFMA_F0          R2, R8, R14, R10   # 0x04f2
        MOVI             R5, 1   # 0x04f6
        SUB              R0, R5, R1, R0   # 0x04fa
        SETP_LT_NP       P0, R0, R4, R0   # 0x04fe
        ST_PRED_LOCAL    1, 228   # 0x0502
        MOV_P            R0, 0, R4, R0, R0   # 0x0506
        ADDI             R3, R0, -1   # 0x050a
        SHL              R3, R5, R3, R0   # 0x050e
        SHL              R4, R5, R0, R0   # 0x0512
        ADDI             R4, R4, -1   # 0x0516
        MOVI48           R5, 8388607   # 0x051a
        C_AND            R5, R14   # 0x0520
        OR               R8, R5, R11, R0   # 0x0522
        C_AND            R4, R8   # 0x0526
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0528
        ST_PRED_LOCAL    1, 232   # 0x052c
        MOVI48           R10, 2147483647   # 0x0530
        SETP_EQ_NP       P2, R0, R4, R3   # 0x0536
        SHR              R0, R8, R0, R0   # 0x053a
        ANDI             R3, R0, 1   # 0x053e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0542
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x0546
        PAND             P0, 1, 0   # 0x054a
        MOVI             R3, 0   # 0x054c
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x0550
        POR              P0, 1, 0   # 0x0554
        PAND             P0, 2, 0   # 0x0556
        ADDI             R1, R1, -127   # 0x0558
        SHLI             R2, R1, 23   # 0x055c
        C_OR             R2, R5   # 0x0560
        LD_PRED_LOCAL    2, 228   # 0x0562
        POR              P0, 1, 0   # 0x0566
        ADDI_P           R0, 0, R0, 1   # 0x0568
        LD_PRED_LOCAL    1, 228   # 0x056c
        MOV_P            R0, 0, R3, R0, R0   # 0x0570
        C_ADD            R2, R9   # 0x0574
        MOVI48           R3, 4294967169   # 0x0576
        SETP_LT_NP       P0, R0, R3, R1   # 0x057c
        MOV_P            R0, 0, R2, R0, R0   # 0x0580
        LD_LOCAL         R2, 164   # 0x0584
        C_XOR            R2, R7   # 0x0588
        MOVI             R3, 127   # 0x058a
        SETP_LT_NP       P0, R0, R3, R12   # 0x058e
        MOVI             R7, 127   # 0x0592
        MOVI             R12, 0   # 0x0596
        MOVI48           R14, 2139095040   # 0x059a
        MOV_P            R6, 0, R14, R0, R0   # 0x05a0
        LD_LOCAL         R5, 12   # 0x05a4
        SETP_EQ_NP       P0, R0, R5, R14   # 0x05a8
        MOV_P            R6, 0, R12, R0, R0   # 0x05ac
        LD_LOCAL         R4, 20   # 0x05b0
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x05b4
        MOV_P            R6, 1, R12, R0, R0   # 0x05b8
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x05bc
        MOV_P            R6, 1, R14, R0, R0   # 0x05c0
        MOVI48           R3, 2147483648   # 0x05c4
        C_AND            R2, R3   # 0x05ca
        MOVI48           R8, 2147483648   # 0x05cc
        SETP_EQ_NP       P1, R0, R4, R14   # 0x05d2
        C_MOV            R3, R4   # 0x05d6
        MOV_P            R6, 1, R14, R0, R0   # 0x05d8
        OR               R4, R6, R2, R0   # 0x05dc
        SEL              R2, 0, R10, R4, R0   # 0x05e0
        MOV_P            R4, 1, R2, R0, R0   # 0x05e4
        LD_LOCAL         R2, 168   # 0x05e8
        LD_LOCAL         R6, 28   # 0x05ec
        C_XOR            R2, R6   # 0x05f0
        SETP_LT_NP       P0, R0, R7, R1   # 0x05f2
        MOV_P            R0, 0, R14, R0, R0   # 0x05f6
        LD_LOCAL         R6, 16   # 0x05fa
        SETP_EQ_NP       P0, R0, R6, R14   # 0x05fe
        MOV_P            R0, 0, R12, R0, R0   # 0x0602
        LD_LOCAL         R7, 24   # 0x0606
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x060a
        MOV_P            R0, 1, R12, R0, R0   # 0x060e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0612
        MOV_P            R0, 1, R14, R0, R0   # 0x0616
        AND              R1, R2, R8, R0   # 0x061a
        SETP_EQ_NP       P1, R0, R7, R14   # 0x061e
        MOV_P            R0, 1, R14, R0, R0   # 0x0622
        OR               R11, R0, R1, R0   # 0x0626
        MOVI48           R1, 2147483647   # 0x062a
        SEL              R0, 0, R1, R11, R0   # 0x0630
        MOV_P            R11, 1, R0, R0, R0   # 0x0634
        OR               R0, R3, R5, R0   # 0x0638
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x063c
        MOV_P            R4, 0, R1, R0, R0   # 0x0640
        OR               R0, R7, R6, R0   # 0x0644
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0648
        MOV_P            R11, 0, R1, R0, R0   # 0x064c
        SETP_LT_U_NP     P0, R0, R14, R5   # 0x0650
        MOV_P            R4, 0, R1, R0, R0   # 0x0654
        SETP_LT_U_NP     P0, R0, R14, R6   # 0x0658
        MOV_P            R11, 0, R1, R0, R0   # 0x065c
        SETP_LT_U_NP     P0, R0, R14, R3   # 0x0660
        MOV_P            R4, 0, R1, R0, R0   # 0x0664
        SETP_LT_U_NP     P0, R0, R14, R7   # 0x0668
        MOV_P            R11, 0, R1, R0, R0   # 0x066c
        C_FADD           R11, R11   # 0x0670
        MOVI48           R0, 3212836864   # 0x0672
        C_FADD           R11, R0   # 0x0678
        C_FADD           R4, R4   # 0x067a
        MOVI48           R1, 1065353216   # 0x067c
        FSUB             R2, R1, R4, R0   # 0x0682
        MOVI48           R0, 1056964608   # 0x0686
        C_FMUL           R2, R0   # 0x068c
        ST_LOCAL         R2, 40   # 0x068e
        C_FMUL           R11, R0   # 0x0692
        MOVI48           R6, 1056964608   # 0x0694
        FMUL             R0, R11, R11, R0   # 0x069a
        FFMA_ACC_F0      R0, R2, R2   # 0x069e
        C_FADD           R0, R1   # 0x06a0
        MOVI48           R4, 1065353216   # 0x06a2
        FMUL             R1, R0, R13, R0   # 0x06a8
        MOVI48           R8, 8388608   # 0x06ac
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x06b2
        SEL              R1, 0, R1, R0, R0   # 0x06b6
        MOVI             R2, 24   # 0x06ba
        SEL              R2, 0, R2, R12, R0   # 0x06be
        SHRI             R3, R1, 23   # 0x06c2
        SUB              R2, R3, R2, R0   # 0x06c6
        MOVI48           R7, 8388607   # 0x06ca
        C_AND            R1, R7   # 0x06d0
        ADDI             R2, R2, -127   # 0x06d2
        ANDI             R3, R2, 1   # 0x06d6
        SHLI             R3, R3, 23   # 0x06da
        C_OR             R1, R3   # 0x06de
        C_ADD            R1, R4   # 0x06e0
        RSQRT_F32        R3, R1, R0, R0   # 0x06e2
        FMUL             R4, R1, R3, R0   # 0x06e6
        C_FMUL           R3, R6   # 0x06ea
        FNEG_F0          R5, R4, R0, R0   # 0x06ec
        FFMA_F0          R5, R5, R3, R6   # 0x06f0
        MOVI48           R9, 1056964608   # 0x06f4
        FFMA_ACC_F0      R4, R4, R5   # 0x06fa
        FNEG_F0          R6, R4, R0, R0   # 0x06fc
        FFMA_ACC_F0      R1, R6, R4   # 0x0700
        FFMA_ACC_F0      R3, R3, R5   # 0x0702
        FFMA_F0          R1, R1, R3, R4   # 0x0704
        ANDI             R2, R2, 1022   # 0x0708
        SHLI             R2, R2, 22   # 0x070c
        C_ADD            R1, R2   # 0x0710
        SETP_EQ_NP       P0, R0, R0, R14   # 0x0712
        MOV_P            R1, 0, R0, R0, R0   # 0x0716
        MOVI48           R4, 2147483647   # 0x071a
        AND              R2, R0, R4, R0   # 0x0720
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0724
        MOV_P            R1, 0, R0, R0, R0   # 0x0728
        SETP_LT_NPI      P0, R0, R0, 0   # 0x072c
        SEL              R0, 0, R4, R1, R0   # 0x0730
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0734
        MOV_P            R1, 0, R0, R0, R0   # 0x0738
        SETP_LT_U_NP     P0, R0, R14, R2   # 0x073c
        MOV_P            R1, 0, R4, R0, R0   # 0x0740
        AND              R2, R1, R4, R0   # 0x0744
        FMUL             R0, R2, R13, R0   # 0x0748
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x074c
        SEL              R3, 0, R0, R2, R0   # 0x0750
        AND              R0, R3, R7, R0   # 0x0754
        MOVI48           R8, 1065353216   # 0x0758
        OR               R4, R0, R8, R0   # 0x075e
        RCP_F32          R5, R4, R0, R0   # 0x0762
        FNEG_F0          R0, R4, R0, R0   # 0x0766
        FFMA_F0          R6, R0, R5, R8   # 0x076a
        FFMA_ACC_F0      R5, R5, R6   # 0x076e
        FFMA_F0          R6, R0, R5, R8   # 0x0770
        FFMA_ACC_F0      R5, R5, R6   # 0x0774
        FFMA_F0          R6, R0, R5, R8   # 0x0776
        FFMA_ACC_F0      R5, R6, R5   # 0x077a
        ADDI             R6, R5, -1   # 0x077c
        FSUB             R7, R5, R6, R0   # 0x0780
        C_FMUL           R7, R9   # 0x0784
        FFMA_ACC_F0      R8, R0, R5   # 0x0786
        MOVI48           R10, 1065353216   # 0x0788
        FFMA_F0          R4, R4, R7, R8   # 0x078e
        ANDI             R7, R5, 1   # 0x0792
        SETP_NE_NPI      P1, R0, R7, 0   # 0x0796
        SEL              R7, 1, R6, R5, R0   # 0x079a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x079e
        SEL              R7, 2, R7, R5, R0   # 0x07a2
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x07a6
        MOV_P            R7, 2, R6, R0, R0   # 0x07aa
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x07ae
        SEL              R4, 2, R7, R5, R0   # 0x07b2
        ADDI             R6, R5, 1   # 0x07b6
        FSUB             R5, R6, R5, R0   # 0x07ba
        MOVI48           R7, 1056964608   # 0x07be
        C_FMUL           R5, R7   # 0x07c4
        SEL              R7, 1, R6, R4, R0   # 0x07c6
        FFMA_F0          R5, R0, R5, R8   # 0x07ca
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x07ce
        SEL              R7, 1, R7, R4, R0   # 0x07d2
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x07d6
        MOV_P            R7, 1, R6, R0, R0   # 0x07da
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x07de
        MOV_P            R4, 1, R7, R0, R0   # 0x07e2
        SHRI             R3, R3, 23   # 0x07e6
        MOVI             R6, 24   # 0x07ea
        SEL              R5, 0, R6, R12, R0   # 0x07ee
        SUB              R3, R5, R3, R0   # 0x07f2
        SHRI             R5, R4, 23   # 0x07f6
        C_ADD            R5, R3   # 0x07fa
        MOVI48           R3, 4294967170   # 0x07fc
        C_SUB            R3, R5   # 0x0802
        SETP_LT_NP       P0, R0, R6, R3   # 0x0804
        ST_PRED_LOCAL    1, 228   # 0x0808
        MOVI             R6, 24   # 0x080c
        MOV_P            R3, 0, R6, R0, R0   # 0x0810
        ADDI             R6, R3, -1   # 0x0814
        MOVI             R7, 1   # 0x0818
        SHL              R6, R7, R6, R0   # 0x081c
        C_SHL            R7, R3   # 0x0820
        MOVI48           R8, 8388607   # 0x0822
        C_AND            R8, R4   # 0x0828
        MOVI48           R9, 8388608   # 0x082a
        C_OR             R9, R8   # 0x0830
        SHR              R3, R9, R3, R0   # 0x0832
        ADDI             R7, R7, -1   # 0x0836
        C_AND            R7, R9   # 0x083a
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x083c
        ST_PRED_LOCAL    1, 232   # 0x0840
        SETP_EQ_NP       P2, R0, R7, R6   # 0x0844
        SHLI             R6, R5, 23   # 0x0848
        C_OR             R6, R8   # 0x084c
        FFMA_F0          R0, R0, R4, R10   # 0x084e
        ANDI             R4, R3, 1   # 0x0852
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0856
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x085a
        PAND             P0, 1, 0   # 0x085e
        SETP_LT_F_NP     P1, R0, R12, R0   # 0x0860
        POR              P0, 1, 0   # 0x0864
        PAND             P0, 2, 0   # 0x0866
        ADD              R0, R6, R10, R0   # 0x0868
        LD_PRED_LOCAL    2, 228   # 0x086c
        POR              P0, 1, 0   # 0x0870
        ADDI_P           R3, 0, R3, 1   # 0x0872
        LD_PRED_LOCAL    1, 228   # 0x0876
        MOV_P            R3, 0, R12, R0, R0   # 0x087a
        MOVI48           R4, 4294967169   # 0x087e
        SETP_LT_NP       P0, R0, R4, R5   # 0x0884
        MOV_P            R3, 0, R0, R0, R0   # 0x0888
        MOVI             R0, 127   # 0x088c
        SETP_LT_NP       P0, R0, R0, R5   # 0x0890
        MOV_P            R3, 0, R14, R0, R0   # 0x0894
        SETP_EQ_NP       P0, R0, R2, R14   # 0x0898
        MOV_P            R3, 0, R12, R0, R0   # 0x089c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x08a0
        MOV_P            R3, 0, R14, R0, R0   # 0x08a4
        SETP_LT_U_NP     P0, R0, R14, R2   # 0x08a8
        MOVI48           R10, 8388608   # 0x08ac
        MOVI48           R0, 2147483648   # 0x08b2
        C_AND            R0, R1   # 0x08b8
        C_OR             R0, R3   # 0x08ba
        MOVI48           R1, 2147483647   # 0x08bc
        MOV_P            R0, 0, R1, R0, R0   # 0x08c2
        MOVI48           R1, 1080452710   # 0x08c6
        ST_LOCAL         R1, 24   # 0x08cc
        LD_LOCAL         R1, 40   # 0x08d0
        C_FMUL           R1, R0   # 0x08d4
        ST_LOCAL         R1, 40   # 0x08d6
        C_FMUL           R11, R0   # 0x08da
        ST_LOCAL         R11, 16   # 0x08dc
        FNEG_F0          R7, R0, R0, R0   # 0x08e0
        MOVI             R3, 0   # 0x08e4
        MOVI             R4, 0   # 0x08e8
        MOVI             R5, 0   # 0x08ec
        MOVI             R0, 0   # 0x08f0
        ST_LOCAL         R0, 28   # 0x08f4
        ST_LOCAL         R0, 32   # 0x08f8
        MOVI48           R0, 1065353216   # 0x08fc
        ST_LOCAL         R0, 148   # 0x0902
        ST_LOCAL         R0, 152   # 0x0906
        ST_LOCAL         R0, 156   # 0x090a
        MOVI             R0, 0   # 0x090e
        ST_LOCAL         R0, 116   # 0x0912
L0916:  ST_LOCAL         R7, 20   # 0x0916
        ST_LOCAL         R5, 132   # 0x091a
        ST_LOCAL         R4, 128   # 0x091e
        ST_LOCAL         R3, 124   # 0x0922
        FABS_F0          R1, R7, R0, R0   # 0x0926
        C_FMUL           R1, R13   # 0x092a
        MOVI48           R11, 2147483647   # 0x092c
        AND              R2, R7, R11, R0   # 0x0932
        ST_LOCAL         R2, 96   # 0x0936
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x093a
        ST_PRED_LOCAL    1, 232   # 0x093e
        ST_LOCAL         R1, 136   # 0x0942
        SEL              R1, 0, R1, R2, R0   # 0x0946
        ST_LOCAL         R1, 44   # 0x094a
        MOVI48           R0, 8388607   # 0x094e
        C_AND            R0, R1   # 0x0954
        MOVI48           R4, 1065353216   # 0x0956
        C_OR             R0, R4   # 0x095c
        RCP_F32          R1, R0, R0, R0   # 0x095e
        FNEG_F0          R3, R0, R0, R0   # 0x0962
        FFMA_F0          R2, R3, R1, R4   # 0x0966
        FFMA_ACC_F0      R1, R1, R2   # 0x096a
        FFMA_F0          R2, R3, R1, R4   # 0x096c
        FFMA_ACC_F0      R1, R1, R2   # 0x0970
        FFMA_F0          R2, R3, R1, R4   # 0x0972
        FFMA_ACC_F0      R1, R2, R1   # 0x0976
        ADDI             R2, R1, -1   # 0x0978
        FSUB             R6, R1, R2, R0   # 0x097c
        MOVI48           R5, 1056964608   # 0x0980
        C_FMUL           R6, R5   # 0x0986
        MOVI48           R8, 1056964608   # 0x0988
        FFMA_F0          R5, R3, R1, R4   # 0x098e
        FFMA_F0          R0, R0, R6, R5   # 0x0992
        ANDI             R6, R1, 1   # 0x0996
        SETP_NE_NPI      P0, R0, R6, 0   # 0x099a
        SEL              R6, 0, R2, R1, R0   # 0x099e
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x09a2
        SEL              R6, 1, R6, R1, R0   # 0x09a6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x09aa
        MOV_P            R6, 1, R2, R0, R0   # 0x09ae
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x09b2
        SEL              R9, 1, R6, R1, R0   # 0x09b6
        ADDI             R0, R1, 1   # 0x09ba
        FSUB             R1, R0, R1, R0   # 0x09be
        SEL              R2, 0, R0, R9, R0   # 0x09c2
        C_FMUL           R1, R8   # 0x09c6
        MOVI48           R14, 1056964608   # 0x09c8
        FFMA_F0          R1, R3, R1, R5   # 0x09ce
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x09d2
        SEL              R6, 0, R2, R9, R0   # 0x09d6
        SETP_LT_F_NP     P0, R0, R12, R1   # 0x09da
        MOV_P            R6, 0, R0, R0, R0   # 0x09de
        LD_LOCAL         R0, 16   # 0x09e2
        ST_LOCAL         R0, 16   # 0x09e6
        FABS_F0          R1, R0, R0, R0   # 0x09ea
        C_FMUL           R1, R13   # 0x09ee
        AND              R2, R0, R11, R0   # 0x09f0
        ST_LOCAL         R2, 104   # 0x09f4
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x09f8
        ST_PRED_LOCAL    1, 228   # 0x09fc
        ST_LOCAL         R1, 144   # 0x0a00
        SEL              R0, 0, R1, R2, R0   # 0x0a04
        ST_LOCAL         R0, 36   # 0x0a08
        MOVI48           R4, 8388607   # 0x0a0c
        C_AND            R0, R4   # 0x0a12
        MOVI48           R1, 1065353216   # 0x0a14
        OR               R7, R0, R1, R0   # 0x0a1a
        RCP_F32          R0, R7, R0, R0   # 0x0a1e
        FNEG_F0          R2, R7, R0, R0   # 0x0a22
        ST_LOCAL         R2, 12   # 0x0a26
        FFMA_F0          R8, R2, R0, R1   # 0x0a2a
        FFMA_ACC_F0      R0, R0, R8   # 0x0a2e
        FFMA_F0          R8, R2, R0, R1   # 0x0a30
        FFMA_ACC_F0      R0, R0, R8   # 0x0a34
        FFMA_F0          R8, R2, R0, R1   # 0x0a36
        FFMA_F0          R8, R8, R0, R0   # 0x0a3a
        ADDI             R11, R8, -1   # 0x0a3e
        MOVI48           R0, 2147483647   # 0x0a42
        FSUB             R10, R8, R11, R0   # 0x0a48
        C_FMUL           R10, R14   # 0x0a4c
        FFMA_F0          R2, R2, R8, R1   # 0x0a4e
        FFMA_F0          R7, R7, R10, R2   # 0x0a52
        ANDI             R10, R8, 1   # 0x0a56
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0a5a
        SEL              R10, 1, R11, R8, R0   # 0x0a5e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x0a62
        SEL              R10, 0, R10, R8, R0   # 0x0a66
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x0a6a
        MOV_P            R10, 0, R11, R0, R0   # 0x0a6e
        LD_LOCAL         R7, 40   # 0x0a72
        ST_LOCAL         R7, 40   # 0x0a76
        FABS_F0          R1, R7, R0, R0   # 0x0a7a
        C_FMUL           R1, R13   # 0x0a7e
        AND              R11, R7, R0, R0   # 0x0a80
        ST_LOCAL         R11, 100   # 0x0a84
        MOVI48           R0, 8388608   # 0x0a88
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x0a8e
        ST_PRED_LOCAL    1, 236   # 0x0a92
        ST_LOCAL         R1, 140   # 0x0a96
        SEL              R7, 0, R1, R11, R0   # 0x0a9a
        AND              R11, R7, R4, R0   # 0x0a9e
        MOVI48           R0, 1065353216   # 0x0aa2
        OR               R14, R11, R0, R0   # 0x0aa8
        RCP_F32          R11, R14, R0, R0   # 0x0aac
        FNEG_F0          R12, R14, R0, R0   # 0x0ab0
        FFMA_F0          R13, R12, R11, R0   # 0x0ab4
        FFMA_ACC_F0      R11, R11, R13   # 0x0ab8
        FFMA_F0          R13, R12, R11, R0   # 0x0aba
        FFMA_ACC_F0      R11, R11, R13   # 0x0abe
        FFMA_F0          R13, R12, R11, R0   # 0x0ac0
        MOVI48           R4, 1065353216   # 0x0ac4
        FFMA_F0          R13, R13, R11, R11   # 0x0aca
        ADDI             R1, R13, -1   # 0x0ace
        FSUB             R0, R13, R1, R0   # 0x0ad2
        MOVI48           R11, 1056964608   # 0x0ad6
        C_FMUL           R0, R11   # 0x0adc
        FFMA_F0          R11, R12, R13, R4   # 0x0ade
        FFMA_F0          R0, R14, R0, R11   # 0x0ae2
        ANDI             R14, R13, 1   # 0x0ae6
        SETP_NE_NPI      P0, R0, R14, 0   # 0x0aea
        SEL              R14, 0, R1, R13, R0   # 0x0aee
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0af2
        SEL              R4, 2, R14, R13, R0   # 0x0af6
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0afa
        MOV_P            R4, 2, R1, R0, R0   # 0x0afe
        MOVI             R0, 0   # 0x0b02
        SETP_LT_F_NP     P2, R0, R0, R5   # 0x0b06
        MOV_P            R9, 2, R6, R0, R0   # 0x0b0a
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x0b0e
        SEL              R10, 2, R10, R8, R0   # 0x0b12
        ADDI             R0, R8, 1   # 0x0b16
        FSUB             R1, R0, R8, R0   # 0x0b1a
        SEL              R5, 1, R0, R10, R0   # 0x0b1e
        MOVI48           R14, 1056964608   # 0x0b22
        C_FMUL           R1, R14   # 0x0b28
        LD_LOCAL         R6, 12   # 0x0b2a
        FFMA_F0          R1, R6, R1, R2   # 0x0b2e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0b32
        SEL              R5, 1, R5, R10, R0   # 0x0b36
        MOVI             R6, 0   # 0x0b3a
        SETP_LT_F_NP     P1, R0, R6, R1   # 0x0b3e
        MOV_P            R5, 1, R0, R0, R0   # 0x0b42
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0b46
        SEL              R8, 1, R4, R13, R0   # 0x0b4a
        ADDI             R0, R13, 1   # 0x0b4e
        FSUB             R1, R0, R13, R0   # 0x0b52
        MOVI48           R13, 1266679808   # 0x0b56
        C_FMUL           R1, R14   # 0x0b5c
        SEL              R4, 0, R0, R8, R0   # 0x0b5e
        FFMA_F0          R1, R12, R1, R11   # 0x0b62
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0b66
        SEL              R4, 0, R4, R8, R0   # 0x0b6a
        MOVI             R6, 0   # 0x0b6e
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x0b72
        MOV_P            R4, 0, R0, R0, R0   # 0x0b76
        MOVI             R0, 0   # 0x0b7a
        SETP_LT_F_NP     P0, R0, R0, R11   # 0x0b7e
        MOV_P            R8, 0, R4, R0, R0   # 0x0b82
        MOVI             R0, 0   # 0x0b86
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x0b8a
        MOV_P            R10, 0, R5, R0, R0   # 0x0b8e
        LD_LOCAL         R0, 44   # 0x0b92
        SHRI             R0, R0, 23   # 0x0b96
        MOVI             R14, 24   # 0x0b9a
        LD_PRED_LOCAL    1, 232   # 0x0b9e
        SEL              R1, 0, R14, R6, R0   # 0x0ba2
        SUB              R0, R1, R0, R0   # 0x0ba6
        SHRI             R1, R9, 23   # 0x0baa
        ADD              R4, R1, R0, R0   # 0x0bae
        MOVI48           R0, 4294967170   # 0x0bb2
        C_SUB            R0, R4   # 0x0bb8
        SETP_LT_NP       P0, R0, R14, R0   # 0x0bba
        ST_PRED_LOCAL    1, 232   # 0x0bbe
        MOV_P            R0, 0, R14, R0, R0   # 0x0bc2
        MOVI             R11, 1   # 0x0bc6
        SHL              R1, R11, R0, R0   # 0x0bca
        ADDI             R1, R1, -1   # 0x0bce
        MOVI48           R2, 1065353216   # 0x0bd2
        FFMA_ACC_F0      R2, R3, R9   # 0x0bd8
        MOVI48           R5, 8388607   # 0x0bda
        C_AND            R9, R5   # 0x0be0
        MOVI48           R3, 8388608   # 0x0be2
        C_OR             R3, R9   # 0x0be8
        C_AND            R1, R3   # 0x0bea
        C_SHR            R3, R0   # 0x0bec
        ADDI             R0, R0, -1   # 0x0bee
        SHL              R0, R11, R0, R0   # 0x0bf2
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0bf6
        ST_PRED_LOCAL    1, 240   # 0x0bfa
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0bfe
        SHLI             R0, R4, 23   # 0x0c02
        C_OR             R0, R9   # 0x0c06
        ANDI             R1, R3, 1   # 0x0c08
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0c0c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0c10
        PAND             P0, 2, 0   # 0x0c14
        MOVI             R1, 0   # 0x0c16
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x0c1a
        POR              P0, 2, 0   # 0x0c1e
        PAND             P0, 1, 0   # 0x0c20
        LD_PRED_LOCAL    2, 236   # 0x0c22
        POR              P0, 1, 0   # 0x0c26
        ADDI_P           R3, 0, R3, 1   # 0x0c28
        LD_PRED_LOCAL    1, 232   # 0x0c2c
        MOV_P            R3, 0, R6, R0, R0   # 0x0c30
        MOVI48           R9, 1065353216   # 0x0c34
        C_ADD            R0, R9   # 0x0c3a
        MOVI48           R1, 4294967169   # 0x0c3c
        SETP_LT_NP       P0, R0, R1, R4   # 0x0c42
        MOV_P            R3, 0, R0, R0, R0   # 0x0c46
        SHRI             R0, R7, 23   # 0x0c4a
        LD_PRED_LOCAL    1, 236   # 0x0c4e
        SEL              R1, 0, R14, R6, R0   # 0x0c52
        SUB              R0, R1, R0, R0   # 0x0c56
        SHRI             R1, R8, 23   # 0x0c5a
        C_ADD            R0, R1   # 0x0c5e
        MOVI48           R1, 4294967170   # 0x0c60
        C_SUB            R1, R0   # 0x0c66
        SETP_LT_NP       P0, R0, R14, R1   # 0x0c68
        ST_PRED_LOCAL    1, 232   # 0x0c6c
        MOV_P            R1, 0, R14, R0, R0   # 0x0c70
        MOVI             R11, 1   # 0x0c74
        SHL              R2, R11, R1, R0   # 0x0c78
        ADDI             R2, R2, -1   # 0x0c7c
        FFMA_ACC_F0      R9, R12, R8   # 0x0c80
        C_AND            R8, R5   # 0x0c82
        MOVI48           R5, 8388608   # 0x0c84
        OR               R7, R8, R5, R0   # 0x0c8a
        C_AND            R2, R7   # 0x0c8e
        C_SHR            R7, R1   # 0x0c90
        ADDI             R1, R1, -1   # 0x0c92
        SHL              R1, R11, R1, R0   # 0x0c96
        MOVI             R12, 1   # 0x0c9a
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x0c9e
        ST_PRED_LOCAL    1, 236   # 0x0ca2
        SETP_EQ_NP       P2, R0, R2, R1   # 0x0ca6
        SHLI             R1, R0, 23   # 0x0caa
        C_OR             R1, R8   # 0x0cae
        ANDI             R2, R7, 1   # 0x0cb0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0cb4
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x0cb8
        PAND             P0, 1, 0   # 0x0cbc
        MOVI             R2, 0   # 0x0cbe
        SETP_LT_F_NP     P1, R0, R2, R9   # 0x0cc2
        POR              P0, 1, 0   # 0x0cc6
        PAND             P0, 2, 0   # 0x0cc8
        LD_PRED_LOCAL    2, 232   # 0x0cca
        POR              P0, 1, 0   # 0x0cce
        ADDI_P           R7, 0, R7, 1   # 0x0cd0
        LD_PRED_LOCAL    1, 232   # 0x0cd4
        MOV_P            R7, 0, R6, R0, R0   # 0x0cd8
        MOVI48           R5, 1065353216   # 0x0cdc
        C_ADD            R1, R5   # 0x0ce2
        MOVI48           R2, 4294967169   # 0x0ce4
        SETP_LT_NP       P0, R0, R2, R0   # 0x0cea
        MOV_P            R7, 0, R1, R0, R0   # 0x0cee
        LD_LOCAL         R1, 36   # 0x0cf2
        SHRI             R1, R1, 23   # 0x0cf6
        LD_PRED_LOCAL    1, 228   # 0x0cfa
        SEL              R2, 0, R14, R6, R0   # 0x0cfe
        SUB              R1, R2, R1, R0   # 0x0d02
        SHRI             R2, R10, 23   # 0x0d06
        C_ADD            R2, R1   # 0x0d0a
        MOVI48           R1, 4294967170   # 0x0d0c
        SUB              R8, R1, R2, R0   # 0x0d12
        SETP_LT_NP       P0, R0, R14, R8   # 0x0d16
        ST_PRED_LOCAL    1, 228   # 0x0d1a
        MOV_P            R8, 0, R14, R0, R0   # 0x0d1e
        LD_LOCAL         R1, 12   # 0x0d22
        FFMA_F0          R9, R1, R10, R5   # 0x0d26
        MOVI48           R1, 8388607   # 0x0d2a
        C_AND            R10, R1   # 0x0d30
        SHL              R1, R12, R8, R0   # 0x0d32
        MOVI             R14, 1   # 0x0d36
        ADDI             R1, R1, -1   # 0x0d3a
        MOVI48           R5, 8388608   # 0x0d3e
        OR               R11, R10, R5, R0   # 0x0d44
        AND              R12, R11, R1, R0   # 0x0d48
        SHR              R1, R11, R8, R0   # 0x0d4c
        ADDI             R8, R8, -1   # 0x0d50
        MOVI             R5, 1   # 0x0d54
        ST_LOCAL         R5, 44   # 0x0d58
        SHL              R8, R14, R8, R0   # 0x0d5c
        SETP_LT_U_NP     P0, R0, R8, R12   # 0x0d60
        ST_PRED_LOCAL    1, 232   # 0x0d64
        MOVI48           R11, 8388608   # 0x0d68
        SETP_EQ_NP       P0, R0, R12, R8   # 0x0d6e
        ST_PRED_LOCAL    1, 236   # 0x0d72
        MOVI             R12, 0   # 0x0d76
        SHLI             R8, R2, 23   # 0x0d7a
        C_OR             R8, R10   # 0x0d7e
        ANDI             R10, R1, 1   # 0x0d80
        SETP_NE_NPI      P0, R0, R10, 0   # 0x0d84
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x0d88
        MOVI48           R10, 2147483647   # 0x0d8c
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x0d92
        PAND             P0, 2, 0   # 0x0d96
        POR              P0, 1, 0   # 0x0d98
        LD_PRED_LOCAL    2, 232   # 0x0d9a
        PAND             P0, 1, 0   # 0x0d9e
        MOVI48           R5, 1065353216   # 0x0da0
        C_ADD            R8, R5   # 0x0da6
        LD_PRED_LOCAL    2, 228   # 0x0da8
        POR              P0, 1, 0   # 0x0dac
        ADDI_P           R1, 0, R1, 1   # 0x0dae
        LD_PRED_LOCAL    1, 228   # 0x0db2
        MOV_P            R1, 0, R6, R0, R0   # 0x0db6
        MOVI48           R5, 4294967169   # 0x0dba
        SETP_LT_NP       P0, R0, R5, R2   # 0x0dc0
        LD_LOCAL         R9, 40   # 0x0dc4
        MOV_P            R1, 0, R8, R0, R0   # 0x0dc8
        MOVI             R5, 127   # 0x0dcc
        SETP_LT_NP       P0, R0, R5, R4   # 0x0dd0
        SETP_LT_NP       P1, R0, R5, R0   # 0x0dd4
        SETP_LT_NP       P2, R0, R5, R2   # 0x0dd8
        MOVI48           R2, 2139095040   # 0x0ddc
        MOV_P            R1, 2, R2, R0, R0   # 0x0de2
        MOV_P            R7, 1, R2, R0, R0   # 0x0de6
        LD_LOCAL         R8, 100   # 0x0dea
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0dee
        MOV_P            R7, 1, R6, R0, R0   # 0x0df2
        LD_LOCAL         R5, 104   # 0x0df6
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0dfa
        MOV_P            R1, 1, R6, R0, R0   # 0x0dfe
        MOV_P            R3, 0, R2, R0, R0   # 0x0e02
        LD_LOCAL         R4, 96   # 0x0e06
        SETP_EQ_NP       P0, R0, R4, R2   # 0x0e0a
        MOV_P            R3, 0, R6, R0, R0   # 0x0e0e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0e12
        MOV_P            R3, 0, R2, R0, R0   # 0x0e16
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0e1a
        MOV_P            R1, 0, R2, R0, R0   # 0x0e1e
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x0e22
        C_MOV            R0, R8   # 0x0e26
        MOV_P            R7, 0, R2, R0, R0   # 0x0e28
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x0e2c
        SETP_LT_U_NP     P1, R0, R2, R5   # 0x0e30
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x0e34
        MOVI48           R4, 2147483648   # 0x0e38
        LD_LOCAL         R0, 20   # 0x0e3e
        C_AND            R0, R4   # 0x0e42
        LD_LOCAL         R2, 16   # 0x0e44
        C_AND            R2, R4   # 0x0e48
        C_AND            R4, R9   # 0x0e4a
        C_OR             R4, R7   # 0x0e4c
        C_OR             R2, R1   # 0x0e4e
        C_OR             R3, R0   # 0x0e50
        MOV_P            R3, 2, R10, R0, R0   # 0x0e52
        MOV_P            R2, 1, R10, R0, R0   # 0x0e56
        MOV_P            R4, 0, R10, R0, R0   # 0x0e5a
        MOVI48           R1, 4294967295   # 0x0e5e
        MOVI48           R0, 4294967295   # 0x0e64
        ST_LOCAL         R0, 36   # 0x0e6a
        C_ST_GLOBAL      R1, R15   # 0x0e6e
        MOVI48           R0, 1900671690   # 0x0e70
        ST_LOCAL         R0, 12   # 0x0e76
        LD_LOCAL         R0, 24   # 0x0e7a
        FNEG_F0          R0, R0, R0, R0   # 0x0e7e
        ST_LOCAL         R3, 64   # 0x0e82
        C_FMUL           R0, R3   # 0x0e86
        ST_LOCAL         R0, 68   # 0x0e88
        LD_LOCAL         R0, 28   # 0x0e8c
        FNEG_F0          R0, R0, R0, R0   # 0x0e90
        ST_LOCAL         R4, 56   # 0x0e94
        C_FMUL           R0, R4   # 0x0e98
        ST_LOCAL         R0, 72   # 0x0e9a
        LD_LOCAL         R0, 32   # 0x0e9e
        FNEG_F0          R0, R0, R0, R0   # 0x0ea2
        ST_LOCAL         R2, 60   # 0x0ea6
        C_FMUL           R0, R2   # 0x0eaa
        ST_LOCAL         R0, 76   # 0x0eac
        LD_LOCAL         R14, 84   # 0x0eb0
L0eb4:  MOVI             R0, 32   # 0x0eb4
        C_SUB            R0, R6   # 0x0eb8
        MOVI48           R1, 321332815   # 0x0eba
        SHL              R0, R1, R0, R0   # 0x0ec0
        MOVI48           R3, 642665631   # 0x0ec4
        SHR              R2, R3, R6, R0   # 0x0eca
        C_OR             R0, R2   # 0x0ece
        ADDI             R2, R6, -32   # 0x0ed0
        SHR              R2, R1, R2, R0   # 0x0ed4
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x0ed8
        MOV_P            R2, 0, R0, R0, R0   # 0x0edc
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0ee0
        MOV_P            R2, 0, R3, R0, R0   # 0x0ee4
        ANDI             R0, R2, 1   # 0x0ee8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0eec
        BRA_PRED         4, L10a2   # 0x0ef0
        ST_LOCAL         R14, 84   # 0x0ef4
        MOVI             R0, 2   # 0x0ef8
        LD_GLOBAL        R2, R0, 28   # 0x0efc
        SHLI             R0, R6, 3   # 0x0f00
        ADDI             R0, R0, 2816   # 0x0f04
        LD_GLOBAL_IDX    R11, R2, R0, 0, 0   # 0x0f08
        ADDI             R1, R6, 1   # 0x0f0c
        MULI             R9, R11, 24   # 0x0f10
        ADDI             R0, R9, 3328   # 0x0f14
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x0f18
        ADDI             R4, R9, 3340   # 0x0f1c
        LD_GLOBAL_IDX    R4, R2, R4, 0, 0   # 0x0f20
        ST_LOCAL         R1, 52   # 0x0f24
        MULI             R12, R1, 24   # 0x0f28
        ADDI             R6, R12, 3328   # 0x0f2c
        LD_GLOBAL_IDX    R6, R2, R6, 0, 0   # 0x0f30
        ADDI             R10, R12, 3340   # 0x0f34
        LD_GLOBAL_IDX    R10, R2, R10, 0, 0   # 0x0f38
        LD_LOCAL         R1, 64   # 0x0f3c
        LD_LOCAL         R3, 68   # 0x0f40
        FFMA_F0          R5, R10, R1, R3   # 0x0f44
        ST_LOCAL         R5, 48   # 0x0f48
        FFMA_F0          R6, R6, R1, R3   # 0x0f4c
        FFMA_F0          R10, R4, R1, R3   # 0x0f50
        FFMA_F0          R0, R0, R1, R3   # 0x0f54
        ADDI             R4, R12, 3320   # 0x0f58
        LD_GLOBAL_IDX    R13, R2, R4, 0, 0   # 0x0f5c
        ADDI             R4, R9, 3320   # 0x0f60
        LD_GLOBAL_IDX    R4, R2, R4, 0, 0   # 0x0f64
        ADDI             R14, R9, 3332   # 0x0f68
        LD_GLOBAL_IDX    R3, R2, R14, 0, 0   # 0x0f6c
        ADDI             R14, R12, 3332   # 0x0f70
        LD_GLOBAL_IDX    R14, R2, R14, 0, 0   # 0x0f74
        LD_LOCAL         R1, 60   # 0x0f78
        LD_LOCAL         R5, 76   # 0x0f7c
        FFMA_F0          R14, R14, R1, R5   # 0x0f80
        FFMA_F0          R3, R3, R1, R5   # 0x0f84
        FFMA_F0          R4, R4, R1, R5   # 0x0f88
        FFMA_F0          R13, R13, R1, R5   # 0x0f8c
        ADDI             R5, R9, 3336   # 0x0f90
        ADDI             R9, R9, 3324   # 0x0f94
        LD_GLOBAL_IDX    R1, R2, R9, 0, 0   # 0x0f98
        LD_GLOBAL_IDX    R5, R2, R5, 0, 0   # 0x0f9c
        ADDI             R9, R12, 3324   # 0x0fa0
        LD_GLOBAL_IDX    R9, R2, R9, 0, 0   # 0x0fa4
        ADDI             R12, R12, 3336   # 0x0fa8
        LD_GLOBAL_IDX    R2, R2, R12, 0, 0   # 0x0fac
        LD_LOCAL         R8, 56   # 0x0fb0
        LD_LOCAL         R7, 72   # 0x0fb4
        FFMA_F0          R12, R2, R8, R7   # 0x0fb8
        FFMA_F0          R9, R9, R8, R7   # 0x0fbc
        FFMA_F0          R2, R5, R8, R7   # 0x0fc0
        FFMA_F0          R1, R1, R8, R7   # 0x0fc4
        FMAX             R5, R1, R2, R0   # 0x0fc8
        C_FMIN           R1, R2   # 0x0fcc
        FMAX             R8, R4, R3, R0   # 0x0fce
        C_FMIN           R4, R3   # 0x0fd2
        FMAX             R2, R9, R12, R0   # 0x0fd4
        FMAX             R3, R13, R14, R0   # 0x0fd8
        C_FMIN           R3, R2   # 0x0fdc
        C_FMAX           R4, R1   # 0x0fde
        C_FMIN           R8, R5   # 0x0fe0
        FMIN             R2, R0, R10, R0   # 0x0fe2
        C_FMAX           R0, R10   # 0x0fe6
        LD_LOCAL         R5, 48   # 0x0fe8
        FMAX             R10, R6, R5, R0   # 0x0fec
        LD_LOCAL         R1, 12   # 0x0ff0
        C_FMIN           R10, R1   # 0x0ff4
        C_FMIN           R0, R1   # 0x0ff6
        C_FMIN           R0, R8   # 0x0ff8
        MOVI             R1, 0   # 0x0ffa
        C_FMAX           R2, R1   # 0x0ffe
        C_FMAX           R2, R4   # 0x1000
        C_FMIN           R10, R3   # 0x1002
        C_FMIN           R9, R12   # 0x1004
        MOVI             R12, 0   # 0x1006
        C_FMIN           R13, R14   # 0x100a
        C_FMAX           R13, R9   # 0x100c
        C_FMIN           R6, R5   # 0x100e
        C_FMAX           R6, R12   # 0x1010
        C_FMAX           R6, R13   # 0x1012
        SETP_LE_F_NP     P0, R0, R6, R10   # 0x1014
        BRA_PRED         4, L1048   # 0x1018
        SETP_LE_F_NP     P0, R0, R2, R0   # 0x101c
        BRA_PRED         4, L1048   # 0x1020
        SETP_LT_F_NP     P0, R0, R2, R6   # 0x1024
        LD_LOCAL         R0, 52   # 0x1028
        SEL              R6, 0, R11, R0, R0   # 0x102c
        MOV_P            R11, 0, R0, R0, R0   # 0x1030
        LD_LOCAL         R0, 44   # 0x1034
        ST_GLOBAL_IDX    R11, R15, R0, 1, 0   # 0x1038
        C_ADDI           R0, 1   # 0x103c
        ST_LOCAL         R0, 44   # 0x103e
        LD_LOCAL         R14, 84   # 0x1042
        C_BRA            L107c   # 0x1046
L1048:  SETP_LE_F_NP     P0, R0, R6, R10   # 0x1048
        LD_LOCAL         R14, 84   # 0x104c
        BRA_PRED         0, L105c   # 0x1050
        SETP_LE_F_NP     P0, R0, R2, R0   # 0x1054
        BRA_PRED         4, L106c   # 0x1058
L105c:  SETP_LE_F_NP     P0, R0, R6, R10   # 0x105c
        LD_LOCAL         R0, 52   # 0x1060
        MOV_P            R11, 0, R0, R0, R0   # 0x1064
        C_MOV            R6, R11   # 0x1068
        C_BRA            L107c   # 0x106a
L106c:  LD_LOCAL         R0, 44   # 0x106c
        ADDI             R0, R0, -1   # 0x1070
        ST_LOCAL         R0, 44   # 0x1074
        LD_GLOBAL_IDX    R6, R15, R0, 1, 0   # 0x1078
L107c:  MOVI48           R13, 1266679808   # 0x107c
        MOVI48           R10, 2147483647   # 0x1082
        MOVI48           R11, 8388608   # 0x1088
        LD_LOCAL         R9, 40   # 0x108e
        C_ADDI           R14, 1   # 0x1092
        SETP_NE_NPI      P0, R0, R6, -1   # 0x1094
        BRA_PRED         0, L0eb4   # 0x1098
        MOVI48           R6, 4294967295   # 0x109c
L10a2:  SETP_EQ_NPI      P0, R0, R6, -1   # 0x10a2
        BRA_PRED         0, L129a   # 0x10a6
        MOVI             R0, 32   # 0x10aa
        C_SUB            R0, R6   # 0x10ae
        MOVI48           R3, 321332815   # 0x10b0
        SHL              R1, R3, R0, R0   # 0x10b6
        MOVI48           R5, 642665631   # 0x10ba
        SHR              R2, R5, R6, R0   # 0x10c0
        C_OR             R1, R2   # 0x10c4
        ADDI             R2, R6, -32   # 0x10c6
        C_SHR            R3, R2   # 0x10ca
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x10cc
        MOV_P            R3, 0, R1, R0, R0   # 0x10d0
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x10d4
        MOV_P            R3, 0, R5, R0, R0   # 0x10d8
        ANDI             R1, R3, 1   # 0x10dc
        SETP_NE_NPI      P0, R0, R1, 0   # 0x10e0
        BRA_PRED         0, L12a0   # 0x10e4
        MOVI48           R3, 1826150832   # 0x10e8
        SHL              R0, R3, R0, R0   # 0x10ee
        MOVI48           R4, 3652301664   # 0x10f2
        SHR              R1, R4, R6, R0   # 0x10f8
        C_OR             R0, R1   # 0x10fc
        SHR              R1, R3, R2, R0   # 0x10fe
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x1102
        MOV_P            R1, 0, R0, R0, R0   # 0x1106
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x110a
        MOV_P            R1, 0, R4, R0, R0   # 0x110e
        MOVI             R0, 2   # 0x1112
        LD_GLOBAL        R2, R0, 28   # 0x1116
        C_SHLI           R6, 3   # 0x111a
        ADDI             R0, R6, 2820   # 0x111c
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x1120
        ADDI             R3, R6, 2816   # 0x1124
        LD_GLOBAL_IDX    R6, R2, R3, 0, 0   # 0x1128
        C_ANDI           R1, 1   # 0x112c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x112e
        BRA_PRED         4, L1284   # 0x1132
        ADD              R7, R6, R0, R0   # 0x1136
L113a:  MULI             R1, R6, 40   # 0x113a
        MOVI             R0, 2   # 0x113e
        LD_GLOBAL        R2, R0, 28   # 0x1142
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x1146
        LD_LOCAL         R3, 28   # 0x114a
        FSUB             R3, R3, R0, R0   # 0x114e
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x1152
        LD_LOCAL         R4, 32   # 0x1156
        FSUB             R4, R4, R0, R0   # 0x115a
        LD_LOCAL         R0, 16   # 0x115e
        FMUL             R0, R0, R4, R0   # 0x1162
        FFMA_ACC_F0      R0, R3, R9   # 0x1166
        LD_GLOBAL_IDX    R5, R2, R1, 0, 8   # 0x1168
        LD_LOCAL         R8, 24   # 0x116c
        FSUB             R5, R8, R5, R0   # 0x1170
        LD_LOCAL         R8, 20   # 0x1174
        FFMA_ACC_F0      R0, R5, R8   # 0x1178
        C_FMUL           R4, R4   # 0x117a
        FFMA_F0          R3, R3, R3, R4   # 0x117c
        FFMA_ACC_F0      R3, R5, R5   # 0x1180
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x1182
        FNEG_F0          R2, R1, R0, R0   # 0x1186
        FFMA_F0          R1, R1, R2, R3   # 0x118a
        FNEG_F0          R1, R1, R0, R0   # 0x118e
        FFMA_F0          R2, R0, R0, R1   # 0x1192
        SETP_LT_F_NP     P0, R0, R12, R2   # 0x1196
        BRA_PRED         4, L127a   # 0x119a
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x119e
        MOVI             R1, 24   # 0x11a2
        SEL              R1, 0, R1, R12, R0   # 0x11a6
        FMUL             R3, R2, R13, R0   # 0x11aa
        SEL              R3, 0, R3, R2, R0   # 0x11ae
        MOVI48           R4, 8388607   # 0x11b2
        C_AND            R4, R3   # 0x11b8
        SHRI             R3, R3, 23   # 0x11ba
        SUB              R1, R3, R1, R0   # 0x11be
        ADDI             R1, R1, -127   # 0x11c2
        ANDI             R3, R1, 1   # 0x11c6
        SHLI             R3, R3, 23   # 0x11ca
        C_OR             R3, R4   # 0x11ce
        MOVI48           R4, 1065353216   # 0x11d0
        C_ADD            R3, R4   # 0x11d6
        RSQRT_F32        R4, R3, R0, R0   # 0x11d8
        FMUL             R5, R3, R4, R0   # 0x11dc
        MOVI48           R9, 1056964608   # 0x11e0
        C_FMUL           R4, R9   # 0x11e6
        FNEG_F0          R8, R5, R0, R0   # 0x11e8
        FFMA_F0          R8, R8, R4, R9   # 0x11ec
        FFMA_ACC_F0      R5, R5, R8   # 0x11f0
        FNEG_F0          R9, R5, R0, R0   # 0x11f2
        FFMA_ACC_F0      R3, R9, R5   # 0x11f6
        LD_LOCAL         R9, 40   # 0x11f8
        FFMA_ACC_F0      R4, R4, R8   # 0x11fc
        FFMA_F0          R3, R3, R4, R5   # 0x11fe
        ANDI             R1, R1, 1022   # 0x1202
        SHLI             R1, R1, 22   # 0x1206
        C_ADD            R1, R3   # 0x120a
        MOVI48           R5, 2139095040   # 0x120c
        SETP_EQ_NP       P0, R0, R2, R5   # 0x1212
        MOV_P            R1, 0, R2, R0, R0   # 0x1216
        AND              R3, R2, R10, R0   # 0x121a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x121e
        MOV_P            R1, 0, R2, R0, R0   # 0x1222
        SETP_LT_NPI      P0, R0, R2, 0   # 0x1226
        SEL              R2, 0, R10, R1, R0   # 0x122a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x122e
        MOV_P            R1, 0, R2, R0, R0   # 0x1232
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x1236
        MOV_P            R1, 0, R10, R0, R0   # 0x123a
        FNEG_F0          R2, R0, R0, R0   # 0x123e
        FSUB             R0, R1, R0, R0   # 0x1242
        FSUB             R1, R2, R1, R0   # 0x1246
        MOVI48           R3, 953267991   # 0x124a
        SETP_LE_F_NP     P0, R0, R1, R3   # 0x1250
        MOV_P            R1, 0, R0, R0, R0   # 0x1254
        SETP_LT_F_NP     P0, R0, R3, R1   # 0x1258
        LD_LOCAL         R2, 12   # 0x125c
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x1260
        PAND             P0, 0, 1   # 0x1264
        LD_LOCAL         R0, 36   # 0x1266
        MOV_P            R0, 0, R6, R0, R0   # 0x126a
        ST_LOCAL         R0, 36   # 0x126e
        MOV_P            R2, 0, R1, R0, R0   # 0x1272
        ST_LOCAL         R2, 12   # 0x1276
L127a:  C_ADDI           R6, 1   # 0x127a
        SETP_LT_NP       P0, R0, R6, R7   # 0x127c
        BRA_PRED         0, L113a   # 0x1280
L1284:  C_ADDI           R14, 1   # 0x1284
        LD_LOCAL         R0, 44   # 0x1286
        ADDI             R0, R0, -1   # 0x128a
        ST_LOCAL         R0, 44   # 0x128e
        LD_GLOBAL_IDX    R6, R15, R0, 1, 0   # 0x1292
        BRA              L10a2   # 0x1296
L129a:  MOVI48           R6, 4294967295   # 0x129a
L12a0:  SETP_NE_NPI      P0, R0, R6, -1   # 0x12a0
        BRA_PRED         0, L0eb4   # 0x12a4
        LD_LOCAL         R0, 16   # 0x12a8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x12ac
        BRA_PRED         4, L1498   # 0x12b0
        MOVI48           R0, 3212836864   # 0x12b4
        LD_LOCAL         R1, 32   # 0x12ba
        FSUB             R4, R0, R1, R0   # 0x12be
        ST_LOCAL         R4, 44   # 0x12c2
        LD_LOCAL         R1, 104   # 0x12c6
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x12ca
        ST_PRED_LOCAL    1, 228   # 0x12ce
        LD_LOCAL         R0, 144   # 0x12d2
        SEL              R2, 0, R0, R1, R0   # 0x12d6
        MOVI48           R0, 8388607   # 0x12da
        C_AND            R0, R2   # 0x12e0
        MOVI48           R9, 8388607   # 0x12e2
        MOVI48           R8, 1065353216   # 0x12e8
        OR               R1, R0, R8, R0   # 0x12ee
        RCP_F32          R3, R1, R0, R0   # 0x12f2
        FNEG_F0          R0, R1, R0, R0   # 0x12f6
        FFMA_F0          R5, R0, R3, R8   # 0x12fa
        FFMA_ACC_F0      R3, R3, R5   # 0x12fe
        FABS_F0          R5, R4, R0, R0   # 0x1300
        C_FMUL           R5, R13   # 0x1304
        FFMA_F0          R6, R0, R3, R8   # 0x1306
        FFMA_F0          R7, R3, R6, R3   # 0x130a
        AND              R3, R4, R10, R0   # 0x130e
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1312
        SEL              R6, 1, R5, R3, R0   # 0x1316
        AND              R5, R6, R9, R0   # 0x131a
        C_OR             R5, R8   # 0x131e
        FMUL             R8, R5, R7, R0   # 0x1320
        FFMA_F0          R9, R0, R8, R5   # 0x1324
        FFMA_F0          R7, R9, R7, R8   # 0x1328
        ADDI             R8, R7, -1   # 0x132c
        FSUB             R9, R7, R8, R0   # 0x1330
        MOVI48           R4, 1056964608   # 0x1334
        C_FMUL           R9, R4   # 0x133a
        FFMA_F0          R10, R0, R7, R5   # 0x133c
        FFMA_F0          R1, R1, R9, R10   # 0x1340
        ANDI             R9, R7, 1   # 0x1344
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1348
        SEL              R9, 2, R8, R7, R0   # 0x134c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1350
        SEL              R9, 0, R9, R7, R0   # 0x1354
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1358
        MOV_P            R9, 0, R8, R0, R0   # 0x135c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1360
        SEL              R1, 0, R9, R7, R0   # 0x1364
        ADDI             R8, R7, 1   # 0x1368
        FSUB             R7, R8, R7, R0   # 0x136c
        C_FMUL           R7, R4   # 0x1370
        SEL              R9, 2, R8, R1, R0   # 0x1372
        FFMA_F0          R7, R0, R7, R10   # 0x1376
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x137a
        MOVI48           R11, 8388608   # 0x137e
        SEL              R9, 0, R9, R1, R0   # 0x1384
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x1388
        MOV_P            R9, 0, R8, R0, R0   # 0x138c
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1390
        MOV_P            R1, 0, R9, R0, R0   # 0x1394
        SHRI             R7, R2, 23   # 0x1398
        MOVI             R2, 0   # 0x139c
        MOVI             R4, 24   # 0x13a0
        LD_PRED_LOCAL    1, 228   # 0x13a4
        SEL              R8, 0, R4, R2, R0   # 0x13a8
        SUB              R7, R8, R7, R0   # 0x13ac
        SHRI             R6, R6, 23   # 0x13b0
        SEL              R8, 1, R4, R2, R0   # 0x13b4
        C_SUB            R6, R8   # 0x13b8
        C_ADD            R6, R7   # 0x13ba
        SHRI             R7, R1, 23   # 0x13bc
        C_ADD            R6, R7   # 0x13c0
        MOVI             R9, 1   # 0x13c2
        SUB              R7, R9, R6, R0   # 0x13c6
        SETP_LT_NP       P0, R0, R4, R7   # 0x13ca
        ST_PRED_LOCAL    1, 228   # 0x13ce
        MOV_P            R7, 0, R4, R0, R0   # 0x13d2
        FFMA_ACC_F0      R5, R0, R1   # 0x13d6
        MOVI48           R0, 8388607   # 0x13d8
        C_AND            R1, R0   # 0x13de
        ADDI             R0, R7, -1   # 0x13e0
        SHL              R0, R9, R0, R0   # 0x13e4
        SHL              R8, R9, R7, R0   # 0x13e8
        ADDI             R8, R8, -1   # 0x13ec
        OR               R9, R1, R11, R0   # 0x13f0
        C_AND            R8, R9   # 0x13f4
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x13f6
        ST_PRED_LOCAL    1, 232   # 0x13fa
        MOVI48           R10, 2147483647   # 0x13fe
        SETP_EQ_NP       P0, R0, R8, R0   # 0x1404
        ST_PRED_LOCAL    1, 236   # 0x1408
        SHR              R0, R9, R7, R0   # 0x140c
        ANDI             R7, R0, 1   # 0x1410
        SETP_NE_NPI      P0, R0, R7, 0   # 0x1414
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1418
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x141c
        PAND             P0, 2, 0   # 0x1420
        POR              P0, 1, 0   # 0x1422
        LD_PRED_LOCAL    2, 232   # 0x1424
        PAND             P0, 1, 0   # 0x1428
        ADDI             R5, R6, -127   # 0x142a
        SHLI             R6, R5, 23   # 0x142e
        C_OR             R1, R6   # 0x1432
        LD_PRED_LOCAL    2, 228   # 0x1434
        POR              P0, 1, 0   # 0x1438
        MOVI48           R4, 1065353216   # 0x143a
        C_ADD            R1, R4   # 0x1440
        ADDI_P           R0, 0, R0, 1   # 0x1442
        LD_PRED_LOCAL    1, 228   # 0x1446
        MOV_P            R0, 0, R2, R0, R0   # 0x144a
        MOVI48           R4, 4294967169   # 0x144e
        SETP_LT_NP       P0, R0, R4, R5   # 0x1454
        MOV_P            R0, 0, R1, R0, R0   # 0x1458
        LD_LOCAL         R1, 16   # 0x145c
        LD_LOCAL         R4, 44   # 0x1460
        C_XOR            R1, R4   # 0x1464
        MOVI48           R4, 2147483648   # 0x1466
        C_AND            R1, R4   # 0x146c
        MOVI             R4, 127   # 0x146e
        SETP_LT_NP       P0, R0, R4, R5   # 0x1472
        MOVI48           R5, 2139095040   # 0x1476
        MOV_P            R0, 0, R5, R0, R0   # 0x147c
        LD_LOCAL         R6, 104   # 0x1480
        SETP_EQ_NP       P0, R0, R6, R5   # 0x1484
        MOV_P            R0, 0, R2, R0, R0   # 0x1488
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x148c
        MOV_P            R0, 1, R2, R0, R0   # 0x1490
        BRA              L166e   # 0x1494
L1498:  LD_LOCAL         R1, 104   # 0x1498
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x149c
        ST_PRED_LOCAL    1, 228   # 0x14a0
        LD_LOCAL         R0, 144   # 0x14a4
        SEL              R2, 0, R0, R1, R0   # 0x14a8
        MOVI48           R0, 8388607   # 0x14ac
        C_AND            R0, R2   # 0x14b2
        MOVI48           R9, 8388607   # 0x14b4
        MOVI48           R8, 1065353216   # 0x14ba
        OR               R1, R0, R8, R0   # 0x14c0
        RCP_F32          R3, R1, R0, R0   # 0x14c4
        FNEG_F0          R0, R1, R0, R0   # 0x14c8
        FFMA_F0          R4, R0, R3, R8   # 0x14cc
        FFMA_ACC_F0      R3, R3, R4   # 0x14d0
        LD_LOCAL         R4, 32   # 0x14d2
        FSUB             R4, R8, R4, R0   # 0x14d6
        ST_LOCAL         R4, 44   # 0x14da
        FABS_F0          R5, R4, R0, R0   # 0x14de
        C_FMUL           R5, R13   # 0x14e2
        FFMA_F0          R6, R0, R3, R8   # 0x14e4
        FFMA_F0          R7, R3, R6, R3   # 0x14e8
        AND              R3, R4, R10, R0   # 0x14ec
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x14f0
        SEL              R6, 1, R5, R3, R0   # 0x14f4
        AND              R5, R6, R9, R0   # 0x14f8
        C_OR             R5, R8   # 0x14fc
        FMUL             R8, R5, R7, R0   # 0x14fe
        FFMA_F0          R9, R0, R8, R5   # 0x1502
        FFMA_F0          R7, R9, R7, R8   # 0x1506
        ADDI             R8, R7, -1   # 0x150a
        FSUB             R9, R7, R8, R0   # 0x150e
        MOVI48           R4, 1056964608   # 0x1512
        C_FMUL           R9, R4   # 0x1518
        FFMA_F0          R10, R0, R7, R5   # 0x151a
        FFMA_F0          R1, R1, R9, R10   # 0x151e
        ANDI             R9, R7, 1   # 0x1522
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1526
        SEL              R9, 2, R8, R7, R0   # 0x152a
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x152e
        SEL              R9, 0, R9, R7, R0   # 0x1532
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1536
        MOV_P            R9, 0, R8, R0, R0   # 0x153a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x153e
        SEL              R1, 0, R9, R7, R0   # 0x1542
        ADDI             R8, R7, 1   # 0x1546
        FSUB             R7, R8, R7, R0   # 0x154a
        C_FMUL           R7, R4   # 0x154e
        SEL              R9, 2, R8, R1, R0   # 0x1550
        FFMA_F0          R7, R0, R7, R10   # 0x1554
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1558
        MOVI48           R11, 8388608   # 0x155c
        SEL              R9, 0, R9, R1, R0   # 0x1562
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x1566
        MOV_P            R9, 0, R8, R0, R0   # 0x156a
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x156e
        MOV_P            R1, 0, R9, R0, R0   # 0x1572
        SHRI             R2, R2, 23   # 0x1576
        MOVI             R4, 24   # 0x157a
        LD_PRED_LOCAL    1, 228   # 0x157e
        SEL              R7, 0, R4, R12, R0   # 0x1582
        SUB              R2, R7, R2, R0   # 0x1586
        SHRI             R6, R6, 23   # 0x158a
        SEL              R7, 1, R4, R12, R0   # 0x158e
        C_SUB            R6, R7   # 0x1592
        C_ADD            R2, R6   # 0x1594
        SHRI             R6, R1, 23   # 0x1596
        C_ADD            R6, R2   # 0x159a
        MOVI             R2, 1   # 0x159c
        SUB              R7, R2, R6, R0   # 0x15a0
        SETP_LT_NP       P0, R0, R4, R7   # 0x15a4
        ST_PRED_LOCAL    1, 228   # 0x15a8
        MOV_P            R7, 0, R4, R0, R0   # 0x15ac
        FFMA_ACC_F0      R5, R0, R1   # 0x15b0
        MOVI48           R0, 8388607   # 0x15b2
        C_AND            R1, R0   # 0x15b8
        ADDI             R0, R7, -1   # 0x15ba
        SHL              R0, R2, R0, R0   # 0x15be
        SHL              R8, R2, R7, R0   # 0x15c2
        ADDI             R8, R8, -1   # 0x15c6
        OR               R9, R1, R11, R0   # 0x15ca
        C_AND            R8, R9   # 0x15ce
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x15d0
        ST_PRED_LOCAL    1, 232   # 0x15d4
        MOVI48           R10, 2147483647   # 0x15d8
        SETP_EQ_NP       P0, R0, R8, R0   # 0x15de
        ST_PRED_LOCAL    1, 236   # 0x15e2
        SHR              R0, R9, R7, R0   # 0x15e6
        ANDI             R7, R0, 1   # 0x15ea
        SETP_NE_NPI      P0, R0, R7, 0   # 0x15ee
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x15f2
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x15f6
        PAND             P0, 2, 0   # 0x15fa
        POR              P0, 1, 0   # 0x15fc
        LD_PRED_LOCAL    2, 232   # 0x15fe
        PAND             P0, 1, 0   # 0x1602
        ADDI             R5, R6, -127   # 0x1604
        SHLI             R6, R5, 23   # 0x1608
        C_OR             R1, R6   # 0x160c
        LD_PRED_LOCAL    2, 228   # 0x160e
        POR              P0, 1, 0   # 0x1612
        MOVI48           R4, 1065353216   # 0x1614
        C_ADD            R1, R4   # 0x161a
        ADDI_P           R0, 0, R0, 1   # 0x161c
        LD_PRED_LOCAL    1, 228   # 0x1620
        MOV_P            R0, 0, R12, R0, R0   # 0x1624
        MOVI48           R4, 4294967169   # 0x1628
        SETP_LT_NP       P0, R0, R4, R5   # 0x162e
        MOV_P            R0, 0, R1, R0, R0   # 0x1632
        MOVI             R1, 127   # 0x1636
        SETP_LT_NP       P0, R0, R1, R5   # 0x163a
        MOVI48           R5, 2139095040   # 0x163e
        MOV_P            R0, 0, R5, R0, R0   # 0x1644
        LD_LOCAL         R6, 104   # 0x1648
        SETP_EQ_NP       P0, R0, R6, R5   # 0x164c
        MOV_P            R0, 0, R12, R0, R0   # 0x1650
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1654
        MOV_P            R0, 1, R12, R0, R0   # 0x1658
        LD_LOCAL         R1, 16   # 0x165c
        LD_LOCAL         R4, 44   # 0x1660
        C_XOR            R1, R4   # 0x1664
        MOVI48           R4, 2147483648   # 0x1666
        C_AND            R1, R4   # 0x166c
L166e:  SETP_EQ_NPI      P1, R0, R6, 0   # 0x166e
        MOV_P            R0, 1, R5, R0, R0   # 0x1672
        SETP_EQ_NP       P1, R0, R3, R5   # 0x1676
        MOV_P            R0, 1, R5, R0, R0   # 0x167a
        C_OR             R0, R1   # 0x167e
        SEL              R1, 0, R10, R0, R0   # 0x1680
        MOV_P            R0, 1, R1, R0, R0   # 0x1684
        OR               R1, R3, R6, R0   # 0x1688
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x168c
        SETP_LT_U_NP     P1, R0, R5, R6   # 0x1690
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1694
        MOV_P            R0, 2, R10, R0, R0   # 0x1698
        MOV_P            R0, 1, R10, R0, R0   # 0x169c
        MOV_P            R0, 0, R10, R0, R0   # 0x16a0
        MOVI48           R3, 4294967295   # 0x16a4
        LD_LOCAL         R1, 12   # 0x16aa
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x16ae
        BRA_PRED         4, L16bc   # 0x16b2
        ST_LOCAL         R0, 12   # 0x16b6
        C_MOV            R3, R2   # 0x16ba
L16bc:  ST_LOCAL         R3, 44   # 0x16bc
        LD_LOCAL         R0, 40   # 0x16c0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x16c4
        BRA_PRED         4, L18e6   # 0x16c8
        MOVI48           R0, 3212836864   # 0x16cc
        LD_LOCAL         R1, 28   # 0x16d2
        FSUB             R2, R0, R1, R0   # 0x16d6
        ST_LOCAL         R2, 48   # 0x16da
        LD_LOCAL         R1, 100   # 0x16de
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x16e2
        ST_PRED_LOCAL    1, 228   # 0x16e6
        LD_LOCAL         R0, 140   # 0x16ea
        SEL              R4, 0, R0, R1, R0   # 0x16ee
        MOVI48           R0, 8388607   # 0x16f2
        C_AND            R0, R4   # 0x16f8
        MOVI48           R9, 8388607   # 0x16fa
        MOVI48           R8, 1065353216   # 0x1700
        OR               R1, R0, R8, R0   # 0x1706
        RCP_F32          R3, R1, R0, R0   # 0x170a
        FNEG_F0          R0, R1, R0, R0   # 0x170e
        FFMA_F0          R5, R0, R3, R8   # 0x1712
        FFMA_ACC_F0      R3, R3, R5   # 0x1716
        FABS_F0          R5, R2, R0, R0   # 0x1718
        C_FMUL           R5, R13   # 0x171c
        FFMA_F0          R6, R0, R3, R8   # 0x171e
        FFMA_F0          R7, R3, R6, R3   # 0x1722
        AND              R3, R2, R10, R0   # 0x1726
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x172a
        SEL              R6, 1, R5, R3, R0   # 0x172e
        AND              R5, R6, R9, R0   # 0x1732
        C_OR             R5, R8   # 0x1736
        FMUL             R8, R5, R7, R0   # 0x1738
        FFMA_F0          R9, R0, R8, R5   # 0x173c
        FFMA_F0          R7, R9, R7, R8   # 0x1740
        ADDI             R8, R7, -1   # 0x1744
        FSUB             R9, R7, R8, R0   # 0x1748
        MOVI48           R2, 1056964608   # 0x174c
        C_FMUL           R9, R2   # 0x1752
        FFMA_F0          R10, R0, R7, R5   # 0x1754
        FFMA_F0          R1, R1, R9, R10   # 0x1758
        ANDI             R9, R7, 1   # 0x175c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1760
        SEL              R9, 2, R8, R7, R0   # 0x1764
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1768
        SEL              R9, 0, R9, R7, R0   # 0x176c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1770
        MOV_P            R9, 0, R8, R0, R0   # 0x1774
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1778
        SEL              R1, 0, R9, R7, R0   # 0x177c
        ADDI             R8, R7, 1   # 0x1780
        FSUB             R7, R8, R7, R0   # 0x1784
        C_FMUL           R7, R2   # 0x1788
        SEL              R9, 2, R8, R1, R0   # 0x178a
        FFMA_F0          R7, R0, R7, R10   # 0x178e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1792
        MOVI48           R11, 8388608   # 0x1796
        SEL              R9, 0, R9, R1, R0   # 0x179c
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x17a0
        MOV_P            R9, 0, R8, R0, R0   # 0x17a4
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x17a8
        MOVI48           R10, 2147483647   # 0x17ac
        MOV_P            R1, 0, R9, R0, R0   # 0x17b2
        SHRI             R4, R4, 23   # 0x17b6
        MOVI             R2, 24   # 0x17ba
        LD_PRED_LOCAL    1, 228   # 0x17be
        SEL              R7, 0, R2, R12, R0   # 0x17c2
        SUB              R4, R7, R4, R0   # 0x17c6
        SHRI             R6, R6, 23   # 0x17ca
        SEL              R7, 1, R2, R12, R0   # 0x17ce
        C_SUB            R6, R7   # 0x17d2
        C_ADD            R4, R6   # 0x17d4
        SHRI             R6, R1, 23   # 0x17d6
        C_ADD            R4, R6   # 0x17da
        MOVI             R8, 1   # 0x17dc
        SUB              R6, R8, R4, R0   # 0x17e0
        SETP_LT_NP       P0, R0, R2, R6   # 0x17e4
        ST_PRED_LOCAL    1, 228   # 0x17e8
        MOV_P            R6, 0, R2, R0, R0   # 0x17ec
        FFMA_ACC_F0      R5, R0, R1   # 0x17f0
        MOVI48           R0, 8388607   # 0x17f2
        C_AND            R1, R0   # 0x17f8
        ADDI             R0, R6, -1   # 0x17fa
        SHL              R0, R8, R0, R0   # 0x17fe
        SHL              R7, R8, R6, R0   # 0x1802
        ADDI             R7, R7, -1   # 0x1806
        OR               R8, R1, R11, R0   # 0x180a
        C_AND            R7, R8   # 0x180e
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1810
        ST_PRED_LOCAL    1, 232   # 0x1814
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1818
        ST_PRED_LOCAL    1, 236   # 0x181c
        SHR              R0, R8, R6, R0   # 0x1820
        ANDI             R6, R0, 1   # 0x1824
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1828
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x182c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1830
        PAND             P0, 2, 0   # 0x1834
        POR              P0, 1, 0   # 0x1836
        LD_PRED_LOCAL    2, 232   # 0x1838
        PAND             P0, 1, 0   # 0x183c
        ADDI             R4, R4, -127   # 0x183e
        SHLI             R5, R4, 23   # 0x1842
        C_OR             R1, R5   # 0x1846
        LD_PRED_LOCAL    2, 228   # 0x1848
        POR              P0, 1, 0   # 0x184c
        MOVI48           R2, 1065353216   # 0x184e
        C_ADD            R1, R2   # 0x1854
        ADDI_P           R0, 0, R0, 1   # 0x1856
        LD_PRED_LOCAL    1, 228   # 0x185a
        MOV_P            R0, 0, R12, R0, R0   # 0x185e
        MOVI48           R2, 4294967169   # 0x1862
        SETP_LT_NP       P0, R0, R2, R4   # 0x1868
        MOV_P            R0, 0, R1, R0, R0   # 0x186c
        MOVI             R1, 127   # 0x1870
        SETP_LT_NP       P0, R0, R1, R4   # 0x1874
        MOVI48           R4, 2139095040   # 0x1878
        MOV_P            R0, 0, R4, R0, R0   # 0x187e
        LD_LOCAL         R5, 100   # 0x1882
        SETP_EQ_NP       P0, R0, R5, R4   # 0x1886
        MOV_P            R0, 0, R12, R0, R0   # 0x188a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x188e
        MOV_P            R0, 1, R12, R0, R0   # 0x1892
        LD_LOCAL         R1, 40   # 0x1896
        LD_LOCAL         R2, 48   # 0x189a
        C_XOR            R1, R2   # 0x189e
        MOVI48           R2, 2147483648   # 0x18a0
        C_AND            R1, R2   # 0x18a6
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x18a8
        MOV_P            R0, 1, R4, R0, R0   # 0x18ac
        SETP_EQ_NP       P1, R0, R3, R4   # 0x18b0
        MOV_P            R0, 1, R4, R0, R0   # 0x18b4
        C_OR             R0, R1   # 0x18b8
        SEL              R1, 0, R10, R0, R0   # 0x18ba
        MOV_P            R0, 1, R1, R0, R0   # 0x18be
        OR               R1, R3, R5, R0   # 0x18c2
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x18c6
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x18ca
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x18ce
        MOV_P            R0, 2, R10, R0, R0   # 0x18d2
        MOV_P            R0, 1, R10, R0, R0   # 0x18d6
        MOV_P            R0, 0, R10, R0, R0   # 0x18da
        MOVI             R2, 2   # 0x18de
        BRA              L1af6   # 0x18e2
L18e6:  LD_LOCAL         R1, 100   # 0x18e6
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x18ea
        ST_PRED_LOCAL    1, 228   # 0x18ee
        LD_LOCAL         R0, 140   # 0x18f2
        SEL              R4, 0, R0, R1, R0   # 0x18f6
        MOVI48           R0, 8388607   # 0x18fa
        C_AND            R0, R4   # 0x1900
        MOVI48           R9, 8388607   # 0x1902
        MOVI48           R8, 1065353216   # 0x1908
        OR               R1, R0, R8, R0   # 0x190e
        RCP_F32          R2, R1, R0, R0   # 0x1912
        FNEG_F0          R0, R1, R0, R0   # 0x1916
        FFMA_F0          R3, R0, R2, R8   # 0x191a
        FFMA_ACC_F0      R2, R2, R3   # 0x191e
        LD_LOCAL         R3, 28   # 0x1920
        FSUB             R3, R8, R3, R0   # 0x1924
        ST_LOCAL         R3, 48   # 0x1928
        FABS_F0          R5, R3, R0, R0   # 0x192c
        C_FMUL           R5, R13   # 0x1930
        FFMA_F0          R6, R0, R2, R8   # 0x1932
        FFMA_F0          R7, R2, R6, R2   # 0x1936
        AND              R2, R3, R10, R0   # 0x193a
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x193e
        SEL              R6, 1, R5, R2, R0   # 0x1942
        AND              R5, R6, R9, R0   # 0x1946
        C_OR             R5, R8   # 0x194a
        FMUL             R8, R5, R7, R0   # 0x194c
        FFMA_F0          R9, R0, R8, R5   # 0x1950
        FFMA_F0          R7, R9, R7, R8   # 0x1954
        ADDI             R8, R7, -1   # 0x1958
        FSUB             R9, R7, R8, R0   # 0x195c
        MOVI48           R3, 1056964608   # 0x1960
        C_FMUL           R9, R3   # 0x1966
        FFMA_F0          R10, R0, R7, R5   # 0x1968
        FFMA_F0          R1, R1, R9, R10   # 0x196c
        ANDI             R9, R7, 1   # 0x1970
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1974
        SEL              R9, 2, R8, R7, R0   # 0x1978
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x197c
        SEL              R9, 0, R9, R7, R0   # 0x1980
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1984
        MOV_P            R9, 0, R8, R0, R0   # 0x1988
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x198c
        SEL              R1, 0, R9, R7, R0   # 0x1990
        ADDI             R8, R7, 1   # 0x1994
        FSUB             R7, R8, R7, R0   # 0x1998
        C_FMUL           R7, R3   # 0x199c
        SEL              R9, 2, R8, R1, R0   # 0x199e
        FFMA_F0          R7, R0, R7, R10   # 0x19a2
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x19a6
        MOVI48           R11, 8388608   # 0x19aa
        SEL              R9, 0, R9, R1, R0   # 0x19b0
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x19b4
        MOV_P            R9, 0, R8, R0, R0   # 0x19b8
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x19bc
        MOVI48           R10, 2147483647   # 0x19c0
        MOV_P            R1, 0, R9, R0, R0   # 0x19c6
        SHRI             R4, R4, 23   # 0x19ca
        MOVI             R3, 24   # 0x19ce
        LD_PRED_LOCAL    1, 228   # 0x19d2
        SEL              R7, 0, R3, R12, R0   # 0x19d6
        SUB              R4, R7, R4, R0   # 0x19da
        SHRI             R6, R6, 23   # 0x19de
        SEL              R7, 1, R3, R12, R0   # 0x19e2
        C_SUB            R6, R7   # 0x19e6
        C_ADD            R4, R6   # 0x19e8
        SHRI             R6, R1, 23   # 0x19ea
        C_ADD            R4, R6   # 0x19ee
        MOVI             R8, 1   # 0x19f0
        SUB              R6, R8, R4, R0   # 0x19f4
        SETP_LT_NP       P0, R0, R3, R6   # 0x19f8
        ST_PRED_LOCAL    1, 228   # 0x19fc
        MOV_P            R6, 0, R3, R0, R0   # 0x1a00
        FFMA_ACC_F0      R5, R0, R1   # 0x1a04
        MOVI48           R0, 8388607   # 0x1a06
        C_AND            R1, R0   # 0x1a0c
        ADDI             R0, R6, -1   # 0x1a0e
        SHL              R0, R8, R0, R0   # 0x1a12
        SHL              R7, R8, R6, R0   # 0x1a16
        ADDI             R7, R7, -1   # 0x1a1a
        OR               R8, R1, R11, R0   # 0x1a1e
        C_AND            R7, R8   # 0x1a22
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1a24
        ST_PRED_LOCAL    1, 232   # 0x1a28
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1a2c
        ST_PRED_LOCAL    1, 236   # 0x1a30
        SHR              R0, R8, R6, R0   # 0x1a34
        ANDI             R6, R0, 1   # 0x1a38
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1a3c
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1a40
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1a44
        PAND             P0, 2, 0   # 0x1a48
        POR              P0, 1, 0   # 0x1a4a
        LD_PRED_LOCAL    2, 232   # 0x1a4c
        PAND             P0, 1, 0   # 0x1a50
        ADDI             R4, R4, -127   # 0x1a52
        SHLI             R5, R4, 23   # 0x1a56
        C_OR             R1, R5   # 0x1a5a
        LD_PRED_LOCAL    2, 228   # 0x1a5c
        POR              P0, 1, 0   # 0x1a60
        MOVI48           R3, 1065353216   # 0x1a62
        C_ADD            R1, R3   # 0x1a68
        ADDI_P           R0, 0, R0, 1   # 0x1a6a
        LD_PRED_LOCAL    1, 228   # 0x1a6e
        MOV_P            R0, 0, R12, R0, R0   # 0x1a72
        MOVI48           R3, 4294967169   # 0x1a76
        SETP_LT_NP       P0, R0, R3, R4   # 0x1a7c
        MOV_P            R0, 0, R1, R0, R0   # 0x1a80
        MOVI             R1, 127   # 0x1a84
        SETP_LT_NP       P0, R0, R1, R4   # 0x1a88
        MOVI48           R4, 2139095040   # 0x1a8c
        MOV_P            R0, 0, R4, R0, R0   # 0x1a92
        LD_LOCAL         R5, 100   # 0x1a96
        SETP_EQ_NP       P0, R0, R5, R4   # 0x1a9a
        MOV_P            R0, 0, R12, R0, R0   # 0x1a9e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x1aa2
        MOV_P            R0, 1, R12, R0, R0   # 0x1aa6
        LD_LOCAL         R1, 40   # 0x1aaa
        LD_LOCAL         R3, 48   # 0x1aae
        C_XOR            R1, R3   # 0x1ab2
        MOVI48           R3, 2147483648   # 0x1ab4
        C_AND            R1, R3   # 0x1aba
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x1abc
        MOV_P            R0, 1, R4, R0, R0   # 0x1ac0
        SETP_EQ_NP       P1, R0, R2, R4   # 0x1ac4
        MOV_P            R0, 1, R4, R0, R0   # 0x1ac8
        C_OR             R0, R1   # 0x1acc
        SEL              R1, 0, R10, R0, R0   # 0x1ace
        MOV_P            R0, 1, R1, R0, R0   # 0x1ad2
        OR               R1, R2, R5, R0   # 0x1ad6
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x1ada
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x1ade
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1ae2
        MOV_P            R0, 2, R10, R0, R0   # 0x1ae6
        MOV_P            R0, 1, R10, R0, R0   # 0x1aea
        MOV_P            R0, 0, R10, R0, R0   # 0x1aee
        MOVI             R2, 3   # 0x1af2
L1af6:  LD_LOCAL         R1, 12   # 0x1af6
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1afa
        BRA_PRED         4, L1b0a   # 0x1afe
        ST_LOCAL         R0, 12   # 0x1b02
        ST_LOCAL         R2, 44   # 0x1b06
L1b0a:  LD_LOCAL         R0, 20   # 0x1b0a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1b0e
        BRA_PRED         4, L1d30   # 0x1b12
        MOVI48           R0, 3212836864   # 0x1b16
        LD_LOCAL         R1, 24   # 0x1b1c
        FSUB             R2, R0, R1, R0   # 0x1b20
        ST_LOCAL         R2, 48   # 0x1b24
        LD_LOCAL         R1, 96   # 0x1b28
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1b2c
        ST_PRED_LOCAL    1, 228   # 0x1b30
        LD_LOCAL         R0, 136   # 0x1b34
        SEL              R4, 0, R0, R1, R0   # 0x1b38
        MOVI48           R0, 8388607   # 0x1b3c
        C_AND            R0, R4   # 0x1b42
        MOVI48           R9, 8388607   # 0x1b44
        MOVI48           R8, 1065353216   # 0x1b4a
        OR               R1, R0, R8, R0   # 0x1b50
        RCP_F32          R3, R1, R0, R0   # 0x1b54
        FNEG_F0          R0, R1, R0, R0   # 0x1b58
        FFMA_F0          R5, R0, R3, R8   # 0x1b5c
        FFMA_ACC_F0      R3, R3, R5   # 0x1b60
        FABS_F0          R5, R2, R0, R0   # 0x1b62
        C_FMUL           R5, R13   # 0x1b66
        FFMA_F0          R6, R0, R3, R8   # 0x1b68
        FFMA_F0          R7, R3, R6, R3   # 0x1b6c
        AND              R3, R2, R10, R0   # 0x1b70
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1b74
        SEL              R6, 1, R5, R3, R0   # 0x1b78
        AND              R5, R6, R9, R0   # 0x1b7c
        C_OR             R5, R8   # 0x1b80
        FMUL             R8, R5, R7, R0   # 0x1b82
        FFMA_F0          R9, R0, R8, R5   # 0x1b86
        FFMA_F0          R7, R9, R7, R8   # 0x1b8a
        ADDI             R8, R7, -1   # 0x1b8e
        FSUB             R9, R7, R8, R0   # 0x1b92
        MOVI48           R2, 1056964608   # 0x1b96
        C_FMUL           R9, R2   # 0x1b9c
        FFMA_F0          R10, R0, R7, R5   # 0x1b9e
        FFMA_F0          R1, R1, R9, R10   # 0x1ba2
        ANDI             R9, R7, 1   # 0x1ba6
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1baa
        SEL              R9, 2, R8, R7, R0   # 0x1bae
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1bb2
        SEL              R9, 0, R9, R7, R0   # 0x1bb6
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1bba
        MOV_P            R9, 0, R8, R0, R0   # 0x1bbe
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1bc2
        SEL              R1, 0, R9, R7, R0   # 0x1bc6
        ADDI             R8, R7, 1   # 0x1bca
        FSUB             R7, R8, R7, R0   # 0x1bce
        C_FMUL           R7, R2   # 0x1bd2
        SEL              R9, 2, R8, R1, R0   # 0x1bd4
        FFMA_F0          R7, R0, R7, R10   # 0x1bd8
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1bdc
        MOVI48           R11, 8388608   # 0x1be0
        SEL              R9, 0, R9, R1, R0   # 0x1be6
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x1bea
        MOV_P            R9, 0, R8, R0, R0   # 0x1bee
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1bf2
        MOVI48           R10, 2147483647   # 0x1bf6
        MOV_P            R1, 0, R9, R0, R0   # 0x1bfc
        SHRI             R4, R4, 23   # 0x1c00
        MOVI             R2, 24   # 0x1c04
        LD_PRED_LOCAL    1, 228   # 0x1c08
        SEL              R7, 0, R2, R12, R0   # 0x1c0c
        SUB              R4, R7, R4, R0   # 0x1c10
        SHRI             R6, R6, 23   # 0x1c14
        SEL              R7, 1, R2, R12, R0   # 0x1c18
        C_SUB            R6, R7   # 0x1c1c
        C_ADD            R4, R6   # 0x1c1e
        SHRI             R6, R1, 23   # 0x1c20
        C_ADD            R4, R6   # 0x1c24
        MOVI             R8, 1   # 0x1c26
        SUB              R6, R8, R4, R0   # 0x1c2a
        SETP_LT_NP       P0, R0, R2, R6   # 0x1c2e
        ST_PRED_LOCAL    1, 228   # 0x1c32
        MOV_P            R6, 0, R2, R0, R0   # 0x1c36
        FFMA_ACC_F0      R5, R0, R1   # 0x1c3a
        MOVI48           R0, 8388607   # 0x1c3c
        C_AND            R1, R0   # 0x1c42
        ADDI             R0, R6, -1   # 0x1c44
        SHL              R0, R8, R0, R0   # 0x1c48
        SHL              R7, R8, R6, R0   # 0x1c4c
        ADDI             R7, R7, -1   # 0x1c50
        OR               R8, R1, R11, R0   # 0x1c54
        C_AND            R7, R8   # 0x1c58
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1c5a
        ST_PRED_LOCAL    1, 232   # 0x1c5e
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1c62
        ST_PRED_LOCAL    1, 236   # 0x1c66
        SHR              R0, R8, R6, R0   # 0x1c6a
        ANDI             R6, R0, 1   # 0x1c6e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1c72
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1c76
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1c7a
        PAND             P0, 2, 0   # 0x1c7e
        POR              P0, 1, 0   # 0x1c80
        LD_PRED_LOCAL    2, 232   # 0x1c82
        PAND             P0, 1, 0   # 0x1c86
        ADDI             R4, R4, -127   # 0x1c88
        SHLI             R5, R4, 23   # 0x1c8c
        C_OR             R1, R5   # 0x1c90
        LD_PRED_LOCAL    2, 228   # 0x1c92
        POR              P0, 1, 0   # 0x1c96
        MOVI48           R2, 1065353216   # 0x1c98
        C_ADD            R1, R2   # 0x1c9e
        ADDI_P           R0, 0, R0, 1   # 0x1ca0
        LD_PRED_LOCAL    1, 228   # 0x1ca4
        MOV_P            R0, 0, R12, R0, R0   # 0x1ca8
        MOVI48           R2, 4294967169   # 0x1cac
        SETP_LT_NP       P0, R0, R2, R4   # 0x1cb2
        MOV_P            R0, 0, R1, R0, R0   # 0x1cb6
        MOVI             R1, 127   # 0x1cba
        SETP_LT_NP       P0, R0, R1, R4   # 0x1cbe
        MOVI48           R4, 2139095040   # 0x1cc2
        MOV_P            R0, 0, R4, R0, R0   # 0x1cc8
        LD_LOCAL         R6, 96   # 0x1ccc
        SETP_EQ_NP       P0, R0, R6, R4   # 0x1cd0
        MOV_P            R0, 0, R12, R0, R0   # 0x1cd4
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1cd8
        MOV_P            R0, 1, R12, R0, R0   # 0x1cdc
        LD_LOCAL         R5, 20   # 0x1ce0
        LD_LOCAL         R1, 48   # 0x1ce4
        C_XOR            R1, R5   # 0x1ce8
        MOVI48           R2, 2147483648   # 0x1cea
        C_AND            R1, R2   # 0x1cf0
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1cf2
        MOV_P            R0, 1, R4, R0, R0   # 0x1cf6
        SETP_EQ_NP       P1, R0, R3, R4   # 0x1cfa
        MOV_P            R0, 1, R4, R0, R0   # 0x1cfe
        C_OR             R0, R1   # 0x1d02
        SEL              R1, 0, R10, R0, R0   # 0x1d04
        MOV_P            R0, 1, R1, R0, R0   # 0x1d08
        OR               R1, R3, R6, R0   # 0x1d0c
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x1d10
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x1d14
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1d18
        MOV_P            R0, 2, R10, R0, R0   # 0x1d1c
        MOV_P            R0, 1, R10, R0, R0   # 0x1d20
        MOV_P            R0, 0, R10, R0, R0   # 0x1d24
        MOVI             R2, 4   # 0x1d28
        BRA              L1f46   # 0x1d2c
L1d30:  MOVI48           R0, 1082130432   # 0x1d30
        LD_LOCAL         R1, 24   # 0x1d36
        FSUB             R2, R0, R1, R0   # 0x1d3a
        ST_LOCAL         R2, 48   # 0x1d3e
        LD_LOCAL         R1, 96   # 0x1d42
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1d46
        ST_PRED_LOCAL    1, 228   # 0x1d4a
        LD_LOCAL         R0, 136   # 0x1d4e
        SEL              R4, 0, R0, R1, R0   # 0x1d52
        MOVI48           R0, 8388607   # 0x1d56
        C_AND            R0, R4   # 0x1d5c
        MOVI48           R9, 8388607   # 0x1d5e
        MOVI48           R8, 1065353216   # 0x1d64
        OR               R1, R0, R8, R0   # 0x1d6a
        RCP_F32          R3, R1, R0, R0   # 0x1d6e
        FNEG_F0          R0, R1, R0, R0   # 0x1d72
        FFMA_F0          R5, R0, R3, R8   # 0x1d76
        FFMA_ACC_F0      R3, R3, R5   # 0x1d7a
        FABS_F0          R5, R2, R0, R0   # 0x1d7c
        C_FMUL           R5, R13   # 0x1d80
        FFMA_F0          R6, R0, R3, R8   # 0x1d82
        FFMA_F0          R7, R3, R6, R3   # 0x1d86
        AND              R3, R2, R10, R0   # 0x1d8a
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1d8e
        SEL              R6, 1, R5, R3, R0   # 0x1d92
        AND              R5, R6, R9, R0   # 0x1d96
        C_OR             R5, R8   # 0x1d9a
        FMUL             R8, R5, R7, R0   # 0x1d9c
        FFMA_F0          R9, R0, R8, R5   # 0x1da0
        FFMA_F0          R7, R9, R7, R8   # 0x1da4
        ADDI             R8, R7, -1   # 0x1da8
        FSUB             R9, R7, R8, R0   # 0x1dac
        MOVI48           R2, 1056964608   # 0x1db0
        C_FMUL           R9, R2   # 0x1db6
        FFMA_F0          R10, R0, R7, R5   # 0x1db8
        FFMA_F0          R1, R1, R9, R10   # 0x1dbc
        ANDI             R9, R7, 1   # 0x1dc0
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1dc4
        SEL              R9, 2, R8, R7, R0   # 0x1dc8
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1dcc
        SEL              R9, 0, R9, R7, R0   # 0x1dd0
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1dd4
        MOV_P            R9, 0, R8, R0, R0   # 0x1dd8
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1ddc
        SEL              R1, 0, R9, R7, R0   # 0x1de0
        ADDI             R8, R7, 1   # 0x1de4
        FSUB             R7, R8, R7, R0   # 0x1de8
        C_FMUL           R7, R2   # 0x1dec
        SEL              R9, 2, R8, R1, R0   # 0x1dee
        FFMA_F0          R7, R0, R7, R10   # 0x1df2
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1df6
        MOVI48           R11, 8388608   # 0x1dfa
        SEL              R9, 0, R9, R1, R0   # 0x1e00
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x1e04
        MOV_P            R9, 0, R8, R0, R0   # 0x1e08
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1e0c
        MOVI48           R10, 2147483647   # 0x1e10
        MOV_P            R1, 0, R9, R0, R0   # 0x1e16
        SHRI             R4, R4, 23   # 0x1e1a
        MOVI             R2, 24   # 0x1e1e
        LD_PRED_LOCAL    1, 228   # 0x1e22
        SEL              R7, 0, R2, R12, R0   # 0x1e26
        SUB              R4, R7, R4, R0   # 0x1e2a
        SHRI             R6, R6, 23   # 0x1e2e
        SEL              R7, 1, R2, R12, R0   # 0x1e32
        C_SUB            R6, R7   # 0x1e36
        C_ADD            R4, R6   # 0x1e38
        SHRI             R6, R1, 23   # 0x1e3a
        C_ADD            R4, R6   # 0x1e3e
        MOVI             R8, 1   # 0x1e40
        SUB              R6, R8, R4, R0   # 0x1e44
        SETP_LT_NP       P0, R0, R2, R6   # 0x1e48
        ST_PRED_LOCAL    1, 228   # 0x1e4c
        MOV_P            R6, 0, R2, R0, R0   # 0x1e50
        FFMA_ACC_F0      R5, R0, R1   # 0x1e54
        MOVI48           R0, 8388607   # 0x1e56
        C_AND            R1, R0   # 0x1e5c
        ADDI             R0, R6, -1   # 0x1e5e
        SHL              R0, R8, R0, R0   # 0x1e62
        SHL              R7, R8, R6, R0   # 0x1e66
        ADDI             R7, R7, -1   # 0x1e6a
        OR               R8, R1, R11, R0   # 0x1e6e
        C_AND            R7, R8   # 0x1e72
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1e74
        ST_PRED_LOCAL    1, 232   # 0x1e78
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1e7c
        ST_PRED_LOCAL    1, 236   # 0x1e80
        SHR              R0, R8, R6, R0   # 0x1e84
        ANDI             R6, R0, 1   # 0x1e88
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1e8c
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1e90
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1e94
        PAND             P0, 2, 0   # 0x1e98
        POR              P0, 1, 0   # 0x1e9a
        LD_PRED_LOCAL    2, 232   # 0x1e9c
        PAND             P0, 1, 0   # 0x1ea0
        ADDI             R4, R4, -127   # 0x1ea2
        SHLI             R5, R4, 23   # 0x1ea6
        C_OR             R1, R5   # 0x1eaa
        LD_PRED_LOCAL    2, 228   # 0x1eac
        POR              P0, 1, 0   # 0x1eb0
        MOVI48           R2, 1065353216   # 0x1eb2
        C_ADD            R1, R2   # 0x1eb8
        ADDI_P           R0, 0, R0, 1   # 0x1eba
        LD_PRED_LOCAL    1, 228   # 0x1ebe
        MOV_P            R0, 0, R12, R0, R0   # 0x1ec2
        MOVI48           R2, 4294967169   # 0x1ec6
        SETP_LT_NP       P0, R0, R2, R4   # 0x1ecc
        MOV_P            R0, 0, R1, R0, R0   # 0x1ed0
        MOVI             R1, 127   # 0x1ed4
        SETP_LT_NP       P0, R0, R1, R4   # 0x1ed8
        MOVI48           R4, 2139095040   # 0x1edc
        MOV_P            R0, 0, R4, R0, R0   # 0x1ee2
        LD_LOCAL         R6, 96   # 0x1ee6
        SETP_EQ_NP       P0, R0, R6, R4   # 0x1eea
        MOV_P            R0, 0, R12, R0, R0   # 0x1eee
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1ef2
        MOV_P            R0, 1, R12, R0, R0   # 0x1ef6
        LD_LOCAL         R5, 20   # 0x1efa
        LD_LOCAL         R1, 48   # 0x1efe
        C_XOR            R1, R5   # 0x1f02
        MOVI48           R2, 2147483648   # 0x1f04
        C_AND            R1, R2   # 0x1f0a
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1f0c
        MOV_P            R0, 1, R4, R0, R0   # 0x1f10
        SETP_EQ_NP       P1, R0, R3, R4   # 0x1f14
        MOV_P            R0, 1, R4, R0, R0   # 0x1f18
        C_OR             R0, R1   # 0x1f1c
        SEL              R1, 0, R10, R0, R0   # 0x1f1e
        MOV_P            R0, 1, R1, R0, R0   # 0x1f22
        OR               R1, R3, R6, R0   # 0x1f26
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x1f2a
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x1f2e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1f32
        MOV_P            R0, 2, R10, R0, R0   # 0x1f36
        MOV_P            R0, 1, R10, R0, R0   # 0x1f3a
        MOV_P            R0, 0, R10, R0, R0   # 0x1f3e
        MOVI             R2, 5   # 0x1f42
L1f46:  LD_LOCAL         R1, 12   # 0x1f46
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1f4a
        C_MOV            R1, R5   # 0x1f4e
        LD_LOCAL         R3, 44   # 0x1f50
        BRA_PRED         4, L1f5e   # 0x1f54
        ST_LOCAL         R0, 12   # 0x1f58
        C_MOV            R3, R2   # 0x1f5c
L1f5e:  MOVI             R0, 2   # 0x1f5e
        SETP_LT_NP       P0, R0, R0, R3   # 0x1f62
        LD_LOCAL         R4, 108   # 0x1f66
        LD_LOCAL         R5, 112   # 0x1f6a
        LD_LOCAL         R6, 120   # 0x1f6e
        LD_LOCAL         R9, 88   # 0x1f72
        LD_LOCAL         R7, 92   # 0x1f76
        LD_LOCAL         R8, 80   # 0x1f7a
        ST_LOCAL         R3, 44   # 0x1f7e
        BRA_PRED         0, L1faa   # 0x1f82
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f86
        LD_LOCAL         R11, 16   # 0x1f8a
        BRA_PRED         0, L1fe2   # 0x1f8e
        SETP_EQ_NPI      P0, R0, R3, 1   # 0x1f92
        BRA_PRED         0, L2018   # 0x1f96
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1f9a
        BRA_PRED         4, L205a   # 0x1f9e
        MOVI48           R4, 1065353216   # 0x1fa2
        C_BRA            L2000   # 0x1fa8
L1faa:  SETP_EQ_NPI      P0, R0, R3, 3   # 0x1faa
        LD_LOCAL         R11, 16   # 0x1fae
        BRA_PRED         0, L1ffa   # 0x1fb2
        SETP_EQ_NPI      P0, R0, R3, 4   # 0x1fb6
        BRA_PRED         0, L203a   # 0x1fba
        SETP_EQ_NPI      P0, R0, R3, 5   # 0x1fbe
        BRA_PRED         4, L205a   # 0x1fc2
        MOVI48           R5, 3212836864   # 0x1fc6
        MOVI             R9, 0   # 0x1fcc
        MOVI             R7, 0   # 0x1fd0
        MOVI             R8, 0   # 0x1fd4
        MOVI             R6, 0   # 0x1fd8
        MOVI             R4, 0   # 0x1fdc
        C_BRA            L205a   # 0x1fe0
L1fe2:  MOVI             R4, 0   # 0x1fe2
        MOVI48           R6, 1065353216   # 0x1fe6
        MOVI48           R7, 1048576000   # 0x1fec
        MOVI48           R9, 1061158912   # 0x1ff2
        C_BRA            L202e   # 0x1ff8
L1ffa:  MOVI48           R4, 3212836864   # 0x1ffa
L2000:  MOVI             R6, 0   # 0x2000
        MOVI48           R9, 1061158912   # 0x2004
        MOVI48           R7, 1061158912   # 0x200a
        MOVI48           R8, 1061158912   # 0x2010
        C_BRA            L2034   # 0x2016
L2018:  MOVI             R4, 0   # 0x2018
        MOVI48           R6, 3212836864   # 0x201c
        MOVI48           R7, 1061158912   # 0x2022
        MOVI48           R9, 1048576000   # 0x2028
L202e:  MOVI48           R8, 1048576000   # 0x202e
L2034:  MOVI             R5, 0   # 0x2034
        C_BRA            L205a   # 0x2038
L203a:  MOVI48           R5, 1065353216   # 0x203a
        MOVI             R6, 0   # 0x2040
        MOVI48           R9, 1061158912   # 0x2044
        MOVI48           R7, 1061158912   # 0x204a
        MOVI48           R8, 1061158912   # 0x2050
        MOVI             R4, 0   # 0x2056
L205a:  ST_LOCAL         R8, 80   # 0x205a
        C_MOV            R2, R7   # 0x205e
        LD_LOCAL         R0, 24   # 0x2060
        LD_LOCAL         R3, 12   # 0x2064
        FFMA_F0          R7, R1, R3, R0   # 0x2068
        LD_LOCAL         R0, 28   # 0x206c
        LD_LOCAL         R1, 40   # 0x2070
        FFMA_F0          R8, R1, R3, R0   # 0x2074
        LD_LOCAL         R0, 32   # 0x2078
        FFMA_F0          R11, R11, R3, R0   # 0x207c
        MOVI48           R0, 4294967295   # 0x2080
        LD_LOCAL         R1, 44   # 0x2086
        SETP_LT_NP       P0, R0, R0, R1   # 0x208a
        ST_LOCAL         R11, 52   # 0x208e
        ST_LOCAL         R8, 56   # 0x2092
        ST_LOCAL         R7, 48   # 0x2096
        BRA_PRED         4, L20b6   # 0x209a
        MOVI             R3, 0   # 0x209e
        MOVI             R0, 0   # 0x20a2
        MOVI             R11, 0   # 0x20a6
        MOVI             R10, 0   # 0x20aa
        C_MOV            R8, R2   # 0x20ae
        C_MOV            R2, R9   # 0x20b0
        BRA              L237c   # 0x20b2
L20b6:  MOVI             R0, 2   # 0x20b6
        LD_GLOBAL        R1, R0, 28   # 0x20ba
        LD_LOCAL         R0, 36   # 0x20be
        ST_LOCAL         R0, 36   # 0x20c2
        MULI             R3, R0, 40   # 0x20c6
        LD_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x20ca
        FSUB             R4, R7, R0, R0   # 0x20ce
        ST_LOCAL         R4, 112   # 0x20d2
        LD_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x20d6
        FSUB             R2, R8, R0, R0   # 0x20da
        ST_LOCAL         R2, 108   # 0x20de
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x20e2
        FSUB             R0, R11, R0, R0   # 0x20e6
        ST_LOCAL         R0, 12   # 0x20ea
        FMUL             R0, R0, R0, R0   # 0x20ee
        FFMA_ACC_F0      R0, R2, R2   # 0x20f2
        FFMA_ACC_F0      R0, R4, R4   # 0x20f4
        FMUL             R4, R0, R13, R0   # 0x20f6
        MOVI48           R11, 8388608   # 0x20fa
        SETP_LT_U_NP     P0, R0, R0, R11   # 0x2100
        SEL              R4, 0, R4, R0, R0   # 0x2104
        MOVI             R2, 24   # 0x2108
        SEL              R5, 0, R2, R12, R0   # 0x210c
        SHRI             R6, R4, 23   # 0x2110
        SUB              R5, R6, R5, R0   # 0x2114
        MOVI48           R2, 8388607   # 0x2118
        C_AND            R4, R2   # 0x211e
        MOVI48           R12, 8388607   # 0x2120
        ADDI             R5, R5, -127   # 0x2126
        ANDI             R6, R5, 1   # 0x212a
        SHLI             R6, R6, 23   # 0x212e
        C_OR             R4, R6   # 0x2132
        MOVI48           R2, 1065353216   # 0x2134
        C_ADD            R4, R2   # 0x213a
        RSQRT_F32        R6, R4, R0, R0   # 0x213c
        FMUL             R7, R4, R6, R0   # 0x2140
        MOVI48           R9, 1056964608   # 0x2144
        C_FMUL           R6, R9   # 0x214a
        FNEG_F0          R8, R7, R0, R0   # 0x214c
        FFMA_F0          R8, R8, R6, R9   # 0x2150
        FFMA_ACC_F0      R7, R7, R8   # 0x2154
        FNEG_F0          R9, R7, R0, R0   # 0x2156
        FFMA_ACC_F0      R4, R9, R7   # 0x215a
        FFMA_ACC_F0      R6, R6, R8   # 0x215c
        FFMA_F0          R4, R4, R6, R7   # 0x215e
        ANDI             R5, R5, 1022   # 0x2162
        SHLI             R5, R5, 22   # 0x2166
        C_ADD            R4, R5   # 0x216a
        MOVI48           R7, 2139095040   # 0x216c
        SETP_EQ_NP       P0, R0, R0, R7   # 0x2172
        MOV_P            R4, 0, R0, R0, R0   # 0x2176
        AND              R5, R0, R10, R0   # 0x217a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x217e
        MOV_P            R4, 0, R0, R0, R0   # 0x2182
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2186
        SEL              R0, 0, R10, R4, R0   # 0x218a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x218e
        MOV_P            R4, 0, R0, R0, R0   # 0x2192
        SETP_LT_U_NP     P0, R0, R7, R5   # 0x2196
        MOV_P            R4, 0, R10, R0, R0   # 0x219a
        AND              R5, R4, R10, R0   # 0x219e
        FMUL             R0, R5, R13, R0   # 0x21a2
        SETP_LT_U_NP     P0, R0, R5, R11   # 0x21a6
        SEL              R6, 0, R0, R5, R0   # 0x21aa
        AND              R0, R6, R12, R0   # 0x21ae
        MOVI48           R11, 1065353216   # 0x21b2
        OR               R7, R0, R11, R0   # 0x21b8
        RCP_F32          R8, R7, R0, R0   # 0x21bc
        FNEG_F0          R0, R7, R0, R0   # 0x21c0
        FFMA_F0          R9, R0, R8, R11   # 0x21c4
        FFMA_ACC_F0      R8, R8, R9   # 0x21c8
        FFMA_F0          R9, R0, R8, R11   # 0x21ca
        FFMA_ACC_F0      R8, R8, R9   # 0x21ce
        FFMA_F0          R9, R0, R8, R11   # 0x21d0
        FFMA_ACC_F0      R8, R9, R8   # 0x21d4
        ADDI             R9, R8, -1   # 0x21d6
        FSUB             R10, R8, R9, R0   # 0x21da
        MOVI48           R2, 1056964608   # 0x21de
        C_FMUL           R10, R2   # 0x21e4
        FFMA_ACC_F0      R11, R0, R8   # 0x21e6
        FFMA_F0          R7, R7, R10, R11   # 0x21e8
        ANDI             R10, R8, 1   # 0x21ec
        SETP_NE_NPI      P1, R0, R10, 0   # 0x21f0
        SEL              R10, 1, R9, R8, R0   # 0x21f4
        MOVI             R13, 0   # 0x21f8
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x21fc
        SEL              R10, 2, R10, R8, R0   # 0x2200
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x2204
        MOV_P            R10, 2, R9, R0, R0   # 0x2208
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x220c
        SEL              R7, 2, R10, R8, R0   # 0x2210
        ADDI             R9, R8, 1   # 0x2214
        FSUB             R8, R9, R8, R0   # 0x2218
        C_FMUL           R8, R2   # 0x221c
        SEL              R10, 1, R9, R7, R0   # 0x221e
        FFMA_F0          R8, R0, R8, R11   # 0x2222
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x2226
        SEL              R10, 1, R10, R7, R0   # 0x222a
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x222e
        MOV_P            R10, 1, R9, R0, R0   # 0x2232
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x2236
        MOV_P            R7, 1, R10, R0, R0   # 0x223a
        SHRI             R6, R6, 23   # 0x223e
        MOVI             R9, 24   # 0x2242
        SEL              R8, 0, R9, R13, R0   # 0x2246
        MOVI48           R13, 1266679808   # 0x224a
        SUB              R6, R8, R6, R0   # 0x2250
        SHRI             R8, R7, 23   # 0x2254
        C_ADD            R6, R8   # 0x2258
        MOVI48           R8, 4294967170   # 0x225a
        C_SUB            R8, R6   # 0x2260
        SETP_LT_NP       P0, R0, R9, R8   # 0x2262
        ST_PRED_LOCAL    1, 228   # 0x2266
        MOVI             R9, 24   # 0x226a
        MOV_P            R8, 0, R9, R0, R0   # 0x226e
        MOVI48           R2, 1065353216   # 0x2272
        FFMA_F0          R9, R0, R7, R2   # 0x2278
        MOVI48           R0, 8388607   # 0x227c
        C_AND            R7, R0   # 0x2282
        ADDI             R0, R8, -1   # 0x2284
        MOVI             R11, 1   # 0x2288
        SHL              R10, R11, R0, R0   # 0x228c
        C_SHL            R11, R8   # 0x2290
        MOVI48           R0, 8388608   # 0x2292
        OR               R12, R7, R0, R0   # 0x2298
        SHR              R0, R12, R8, R0   # 0x229c
        ADDI             R8, R11, -1   # 0x22a0
        C_AND            R8, R12   # 0x22a4
        MOVI             R12, 0   # 0x22a6
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x22aa
        ST_PRED_LOCAL    1, 232   # 0x22ae
        LD_LOCAL         R11, 20   # 0x22b2
        SETP_EQ_NP       P0, R0, R8, R10   # 0x22b6
        ST_PRED_LOCAL    1, 236   # 0x22ba
        MOVI48           R10, 2147483647   # 0x22be
        SHLI             R8, R6, 23   # 0x22c4
        C_OR             R7, R8   # 0x22c8
        ANDI             R8, R0, 1   # 0x22ca
        SETP_NE_NPI      P0, R0, R8, 0   # 0x22ce
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x22d2
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x22d6
        PAND             P0, 2, 0   # 0x22da
        POR              P0, 1, 0   # 0x22dc
        LD_PRED_LOCAL    2, 232   # 0x22de
        PAND             P0, 1, 0   # 0x22e2
        C_ADD            R7, R2   # 0x22e4
        LD_PRED_LOCAL    2, 228   # 0x22e6
        POR              P0, 1, 0   # 0x22ea
        ADDI_P           R0, 0, R0, 1   # 0x22ec
        LD_PRED_LOCAL    1, 228   # 0x22f0
        MOV_P            R0, 0, R12, R0, R0   # 0x22f4
        MOVI48           R2, 4294967169   # 0x22f8
        SETP_LT_NP       P0, R0, R2, R6   # 0x22fe
        MOV_P            R0, 0, R7, R0, R0   # 0x2302
        MOVI48           R7, 2147483648   # 0x2306
        MOVI             R2, 127   # 0x230c
        SETP_LT_NP       P0, R0, R2, R6   # 0x2310
        LD_LOCAL         R2, 16   # 0x2314
        MOVI48           R2, 2139095040   # 0x2318
        MOV_P            R0, 0, R2, R0, R0   # 0x231e
        SETP_EQ_NP       P0, R0, R5, R2   # 0x2322
        MOV_P            R0, 0, R12, R0, R0   # 0x2326
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x232a
        MOV_P            R0, 0, R2, R0, R0   # 0x232e
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x2332
        LD_LOCAL         R5, 112   # 0x2336
        C_AND            R4, R7   # 0x233a
        OR               R6, R0, R4, R0   # 0x233c
        MOV_P            R6, 0, R10, R0, R0   # 0x2340
        LD_LOCAL         R0, 36   # 0x2344
        C_SHLI           R0, 2   # 0x2348
        ADDI             R4, R0, 2560   # 0x234a
        LD_GLOBAL_IDX    R10, R1, R3, 0, 36   # 0x234e
        LD_GLOBAL_IDX    R11, R1, R3, 0, 32   # 0x2352
        LD_GLOBAL_IDX    R0, R1, R3, 0, 28   # 0x2356
        LD_GLOBAL_IDX    R2, R1, R3, 0, 24   # 0x235a
        ST_LOCAL         R2, 80   # 0x235e
        LD_GLOBAL_IDX    R8, R1, R3, 0, 20   # 0x2362
        LD_GLOBAL_IDX    R2, R1, R3, 0, 16   # 0x2366
        LD_GLOBAL_IDX    R3, R1, R4, 0, 0   # 0x236a
        LD_LOCAL         R4, 108   # 0x236e
        C_FMUL           R5, R6   # 0x2372
        C_FMUL           R4, R6   # 0x2374
        LD_LOCAL         R1, 12   # 0x2376
        C_FMUL           R6, R1   # 0x237a
L237c:  LD_LOCAL         R1, 152   # 0x237c
        C_FMUL           R11, R1   # 0x2380
        ST_LOCAL         R11, 12   # 0x2382
        LD_LOCAL         R1, 156   # 0x2386
        FMUL             R11, R1, R0, R0   # 0x238a
        LD_LOCAL         R1, 148   # 0x238e
        C_FMUL           R10, R1   # 0x2392
        SETP_LT_F_NP     P0, R0, R12, R0   # 0x2394
        MOVI             R9, 2   # 0x2398
        ST_LOCAL         R4, 108   # 0x239c
        ST_LOCAL         R5, 112   # 0x23a0
        ST_LOCAL         R6, 120   # 0x23a4
        C_MOV            R1, R10   # 0x23a8
        ST_LOCAL         R14, 84   # 0x23aa
        BRA_PRED         4, L23d0   # 0x23ae
        LD_LOCAL         R3, 124   # 0x23b2
        LD_LOCAL         R4, 128   # 0x23b6
        LD_LOCAL         R5, 132   # 0x23ba
        MOVI48           R10, 8388608   # 0x23be
        LD_LOCAL         R0, 12   # 0x23c4
        LD_LOCAL         R7, 20   # 0x23c8
        BRA              L3850   # 0x23cc
L23d0:  ST_LOCAL         R2, 88   # 0x23d0
        ST_LOCAL         R8, 92   # 0x23d4
        ST_LOCAL         R1, 44   # 0x23d8
        LD_LOCAL         R0, 16   # 0x23dc
        FMUL             R0, R0, R6, R0   # 0x23e0
        LD_LOCAL         R1, 40   # 0x23e4
        FFMA_ACC_F0      R0, R4, R1   # 0x23e8
        LD_LOCAL         R7, 20   # 0x23ea
        FFMA_ACC_F0      R0, R5, R7   # 0x23ee
        ST_LOCAL         R0, 68   # 0x23f0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x23f4
        FNEG_F0          R8, R5, R0, R0   # 0x23f8
        MOV_P            R8, 0, R5, R0, R0   # 0x23fc
        FNEG_F0          R1, R4, R0, R0   # 0x2400
        MOV_P            R1, 0, R4, R0, R0   # 0x2404
        FNEG_F0          R0, R6, R0, R0   # 0x2408
        MOV_P            R0, 0, R6, R0, R0   # 0x240c
        ST_LOCAL         R0, 36   # 0x2410
        LD_LOCAL         R0, 116   # 0x2414
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x2418
        ST_LOCAL         R1, 60   # 0x241c
        ST_LOCAL         R8, 64   # 0x2420
        BRA_PRED         0, L268a   # 0x2424
        LD_LOCAL         R8, 92   # 0x2428
        LD_LOCAL         R10, 80   # 0x242c
        SETP_LT_F_NP     P0, R0, R10, R8   # 0x2430
        SEL              R4, 0, R8, R10, R0   # 0x2434
        LD_LOCAL         R2, 88   # 0x2438
        SETP_LT_F_NP     P0, R0, R10, R2   # 0x243c
        SEL              R0, 0, R2, R4, R0   # 0x2440
        SETP_LT_F_NP     P0, R0, R8, R2   # 0x2444
        MOV_P            R4, 0, R0, R0, R0   # 0x2448
        LD_LOCAL         R1, 160   # 0x244c
        SHLI             R0, R1, 13   # 0x2450
        C_XOR            R0, R1   # 0x2454
        SHRI             R5, R0, 17   # 0x2456
        C_XOR            R0, R5   # 0x245a
        SHLI             R5, R0, 5   # 0x245c
        C_XOR            R0, R5   # 0x2460
        ST_LOCAL         R0, 160   # 0x2462
        SHRI             R0, R0, 8   # 0x2466
        CVT_F32_U32      R5, R0, R0, R0   # 0x246a
        MOVI48           R0, 864026624   # 0x246e
        C_FMUL           R5, R0   # 0x2474
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x2476
        BRA_PRED         0, L266e   # 0x247a
        FABS_F0          R0, R4, R0, R0   # 0x247e
        C_FMUL           R0, R13   # 0x2482
        MOVI48           R1, 2147483647   # 0x2484
        AND              R6, R4, R1, R0   # 0x248a
        MOVI48           R1, 8388608   # 0x248e
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x2494
        SEL              R7, 0, R0, R6, R0   # 0x2498
        MOVI48           R0, 8388607   # 0x249c
        C_AND            R0, R7   # 0x24a2
        MOVI48           R1, 1065353216   # 0x24a4
        OR               R8, R0, R1, R0   # 0x24aa
        ST_LOCAL         R10, 80   # 0x24ae
        RCP_F32          R9, R8, R0, R0   # 0x24b2
        FNEG_F0          R0, R8, R0, R0   # 0x24b6
        FFMA_F0          R10, R0, R9, R1   # 0x24ba
        FFMA_ACC_F0      R9, R9, R10   # 0x24be
        FFMA_F0          R10, R0, R9, R1   # 0x24c0
        FFMA_ACC_F0      R9, R9, R10   # 0x24c4
        FFMA_F0          R10, R0, R9, R1   # 0x24c6
        FFMA_ACC_F0      R9, R10, R9   # 0x24ca
        ADDI             R10, R9, -1   # 0x24cc
        ST_LOCAL         R11, 72   # 0x24d0
        FSUB             R11, R9, R10, R0   # 0x24d4
        MOVI48           R12, 1056964608   # 0x24d8
        C_FMUL           R11, R12   # 0x24de
        MOVI48           R2, 1056964608   # 0x24e0
        FFMA_F0          R12, R0, R9, R1   # 0x24e6
        FFMA_F0          R8, R8, R11, R12   # 0x24ea
        ANDI             R11, R9, 1   # 0x24ee
        SETP_NE_NPI      P1, R0, R11, 0   # 0x24f2
        SEL              R11, 1, R10, R9, R0   # 0x24f6
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x24fa
        SEL              R11, 2, R11, R9, R0   # 0x24fe
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x2502
        MOV_P            R11, 2, R10, R0, R0   # 0x2506
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x250a
        SEL              R8, 2, R11, R9, R0   # 0x250e
        ADDI             R10, R9, 1   # 0x2512
        FSUB             R9, R10, R9, R0   # 0x2516
        C_FMUL           R9, R2   # 0x251a
        SEL              R11, 1, R10, R8, R0   # 0x251c
        FFMA_F0          R9, R0, R9, R12   # 0x2520
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x2524
        SEL              R11, 1, R11, R8, R0   # 0x2528
        MOVI             R13, 0   # 0x252c
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x2530
        MOV_P            R11, 1, R10, R0, R0   # 0x2534
        MOVI             R9, 0   # 0x2538
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x253c
        MOV_P            R8, 1, R11, R0, R0   # 0x2540
        SHRI             R7, R7, 23   # 0x2544
        MOVI             R9, 0   # 0x2548
        MOVI             R11, 24   # 0x254c
        SEL              R9, 0, R11, R9, R0   # 0x2550
        SUB              R7, R9, R7, R0   # 0x2554
        SHRI             R9, R8, 23   # 0x2558
        C_ADD            R7, R9   # 0x255c
        MOVI48           R9, 4294967170   # 0x255e
        C_SUB            R9, R7   # 0x2564
        SETP_LT_NP       P0, R0, R11, R9   # 0x2566
        ST_PRED_LOCAL    1, 228   # 0x256a
        MOV_P            R9, 0, R11, R0, R0   # 0x256e
        FFMA_F0          R10, R0, R8, R1   # 0x2572
        MOVI48           R0, 8388607   # 0x2576
        C_AND            R8, R0   # 0x257c
        ADDI             R0, R9, -1   # 0x257e
        MOVI             R12, 1   # 0x2582
        SHL              R11, R12, R0, R0   # 0x2586
        C_SHL            R12, R9   # 0x258a
        MOVI48           R0, 8388608   # 0x258c
        OR               R13, R8, R0, R0   # 0x2592
        SHR              R0, R13, R9, R0   # 0x2596
        ADDI             R9, R12, -1   # 0x259a
        C_AND            R9, R13   # 0x259e
        MOVI48           R13, 1266679808   # 0x25a0
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x25a6
        ST_PRED_LOCAL    1, 232   # 0x25aa
        MOVI             R12, 0   # 0x25ae
        SETP_EQ_NP       P0, R0, R9, R11   # 0x25b2
        ST_PRED_LOCAL    1, 236   # 0x25b6
        LD_LOCAL         R11, 72   # 0x25ba
        LD_LOCAL         R2, 20   # 0x25be
        SHLI             R9, R7, 23   # 0x25c2
        C_OR             R8, R9   # 0x25c6
        ANDI             R9, R0, 1   # 0x25c8
        SETP_NE_NPI      P0, R0, R9, 0   # 0x25cc
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x25d0
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x25d4
        MOVI48           R10, 2147483647   # 0x25d8
        PAND             P0, 2, 0   # 0x25de
        POR              P0, 1, 0   # 0x25e0
        LD_PRED_LOCAL    2, 232   # 0x25e2
        PAND             P0, 1, 0   # 0x25e6
        C_ADD            R8, R1   # 0x25e8
        LD_PRED_LOCAL    2, 228   # 0x25ea
        POR              P0, 1, 0   # 0x25ee
        ADDI_P           R0, 0, R0, 1   # 0x25f0
        MOVI             R1, 0   # 0x25f4
        LD_PRED_LOCAL    1, 228   # 0x25f8
        MOV_P            R0, 0, R1, R0, R0   # 0x25fc
        MOVI48           R1, 4294967169   # 0x2600
        SETP_LT_NP       P0, R0, R1, R7   # 0x2606
        MOVI             R9, 0   # 0x260a
        LD_LOCAL         R2, 80   # 0x260e
        MOV_P            R0, 0, R8, R0, R0   # 0x2612
        LD_LOCAL         R8, 92   # 0x2616
        MOVI             R1, 127   # 0x261a
        SETP_LT_NP       P0, R0, R1, R7   # 0x261e
        MOVI48           R1, 2139095040   # 0x2622
        MOV_P            R0, 0, R1, R0, R0   # 0x2628
        SETP_EQ_NP       P0, R0, R6, R1   # 0x262c
        MOV_P            R0, 0, R9, R0, R0   # 0x2630
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2634
        MOVI48           R7, 2147483648   # 0x2638
        MOV_P            R0, 0, R1, R0, R0   # 0x263e
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x2642
        AND              R6, R4, R7, R0   # 0x2646
        LD_LOCAL         R7, 20   # 0x264a
        LD_LOCAL         R1, 88   # 0x264e
        C_OR             R0, R6   # 0x2652
        LD_LOCAL         R6, 120   # 0x2654
        MOV_P            R0, 0, R10, R0, R0   # 0x2658
        C_FMUL           R1, R0   # 0x265c
        ST_LOCAL         R1, 88   # 0x265e
        C_FMUL           R8, R0   # 0x2662
        ST_LOCAL         R8, 92   # 0x2664
        C_FMUL           R2, R0   # 0x2668
        ST_LOCAL         R2, 80   # 0x266a
L266e:  LD_LOCAL         R1, 44   # 0x266e
        LD_LOCAL         R8, 48   # 0x2672
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x2676
        LD_LOCAL         R4, 108   # 0x267a
        LD_LOCAL         R5, 112   # 0x267e
        BRA_PRED         4, L268e   # 0x2682
        BRA              L2e1e   # 0x2686
L268a:  LD_LOCAL         R8, 48   # 0x268a
L268e:  LD_LOCAL         R0, 148   # 0x268e
        LD_LOCAL         R2, 80   # 0x2692
        C_FMUL           R0, R2   # 0x2696
        ST_LOCAL         R0, 148   # 0x2698
        LD_LOCAL         R0, 152   # 0x269c
        LD_LOCAL         R1, 92   # 0x26a0
        C_FMUL           R0, R1   # 0x26a4
        ST_LOCAL         R0, 152   # 0x26a6
        LD_LOCAL         R0, 156   # 0x26aa
        LD_LOCAL         R1, 88   # 0x26ae
        C_FMUL           R0, R1   # 0x26b2
        ST_LOCAL         R0, 156   # 0x26b4
        SETP_EQ_NPI      P0, R0, R3, 1   # 0x26b8
        BRA_PRED         0, L2dc4   # 0x26bc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x26c0
        ST_LOCAL         R11, 72   # 0x26c4
        BRA_PRED         0, L2e34   # 0x26c8
        ST_LOCAL         R2, 80   # 0x26cc
        LD_LOCAL         R0, 92   # 0x26d0
        ST_LOCAL         R0, 92   # 0x26d4
        LD_LOCAL         R0, 88   # 0x26d8
        ST_LOCAL         R0, 88   # 0x26dc
        MOVI48           R1, 1065353216   # 0x26e0
        MOVI48           R5, 864026624   # 0x26e6
        MOVI             R8, 24   # 0x26ec
        MOVI48           R6, 3212836864   # 0x26f0
        LD_LOCAL         R7, 160   # 0x26f6
L26fa:  SHLI             R0, R7, 13   # 0x26fa
        C_XOR            R0, R7   # 0x26fe
        SHRI             R2, R0, 17   # 0x2700
        C_XOR            R0, R2   # 0x2704
        SHLI             R2, R0, 5   # 0x2706
        C_XOR            R2, R0   # 0x270a
        SHLI             R0, R2, 13   # 0x270c
        C_XOR            R0, R2   # 0x2710
        SHRI             R3, R0, 17   # 0x2712
        C_XOR            R0, R3   # 0x2716
        SHLI             R3, R0, 5   # 0x2718
        XOR              R7, R3, R0, R0   # 0x271c
        C_SHRI           R2, 8   # 0x2720
        SHRI             R0, R7, 8   # 0x2722
        CVT_F32_U32      R0, R0, R0, R0   # 0x2726
        CVT_F32_U32      R2, R2, R0, R0   # 0x272a
        C_FMUL           R0, R5   # 0x272e
        C_FMUL           R2, R5   # 0x2730
        C_FADD           R0, R0   # 0x2732
        C_FADD           R2, R2   # 0x2734
        C_FADD           R0, R6   # 0x2736
        C_FADD           R2, R6   # 0x2738
        FMUL             R3, R0, R0, R0   # 0x273a
        FFMA_ACC_F0      R3, R2, R2   # 0x273e
        SETP_LE_F_NP     P0, R0, R1, R3   # 0x2740
        BRA_PRED         0, L26fa   # 0x2744
        ST_LOCAL         R7, 160   # 0x2748
        FSUB             R7, R1, R3, R0   # 0x274c
        FMUL             R3, R7, R13, R0   # 0x2750
        MOVI48           R4, 8388608   # 0x2754
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x275a
        SEL              R3, 0, R3, R7, R0   # 0x275e
        MOVI             R4, 0   # 0x2762
        SEL              R4, 0, R8, R4, R0   # 0x2766
        SHRI             R5, R3, 23   # 0x276a
        SUB              R4, R5, R4, R0   # 0x276e
        MOVI48           R5, 8388607   # 0x2772
        C_AND            R3, R5   # 0x2778
        ADDI             R6, R4, -127   # 0x277a
        ANDI             R4, R6, 1   # 0x277e
        SHLI             R4, R4, 23   # 0x2782
        C_OR             R3, R4   # 0x2786
        C_ADD            R3, R1   # 0x2788
        RSQRT_F32        R4, R3, R0, R0   # 0x278a
        FMUL             R5, R3, R4, R0   # 0x278e
        MOVI48           R9, 1056964608   # 0x2792
        C_FMUL           R4, R9   # 0x2798
        MOVI             R14, 24   # 0x279a
        FNEG_F0          R8, R5, R0, R0   # 0x279e
        FFMA_F0          R8, R8, R4, R9   # 0x27a2
        FFMA_ACC_F0      R5, R5, R8   # 0x27a6
        FNEG_F0          R9, R5, R0, R0   # 0x27a8
        FFMA_ACC_F0      R3, R9, R5   # 0x27ac
        FFMA_ACC_F0      R4, R4, R8   # 0x27ae
        FFMA_F0          R9, R3, R4, R5   # 0x27b0
        LD_LOCAL         R3, 120   # 0x27b4
        FABS_F0          R3, R3, R0, R0   # 0x27b8
        MOVI48           R4, 1036831949   # 0x27bc
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x27c2
        SEL              R4, 0, R12, R1, R0   # 0x27c6
        SEL              R5, 0, R1, R12, R0   # 0x27ca
        LD_LOCAL         R1, 36   # 0x27ce
        FMUL             R3, R5, R1, R0   # 0x27d2
        LD_LOCAL         R11, 60   # 0x27d6
        FMUL             R8, R4, R11, R0   # 0x27da
        FSUB             R3, R8, R3, R0   # 0x27de
        ST_LOCAL         R3, 20   # 0x27e2
        LD_LOCAL         R10, 64   # 0x27e6
        C_FMUL           R4, R10   # 0x27ea
        FMUL             R8, R1, R12, R0   # 0x27ec
        FSUB             R4, R8, R4, R0   # 0x27f0
        C_FMUL           R5, R10   # 0x27f4
        FMUL             R8, R11, R12, R0   # 0x27f6
        FSUB             R1, R5, R8, R0   # 0x27fa
        ST_LOCAL         R1, 16   # 0x27fe
        FMUL             R8, R1, R1, R0   # 0x2802
        FFMA_ACC_F0      R8, R4, R4   # 0x2806
        FFMA_ACC_F0      R8, R3, R3   # 0x2808
        MOVI48           R5, 1065353216   # 0x280a
        FMUL             R10, R8, R13, R0   # 0x2810
        MOVI48           R1, 8388608   # 0x2814
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x281a
        SEL              R10, 0, R10, R8, R0   # 0x281e
        MOVI             R1, 0   # 0x2822
        SEL              R11, 0, R14, R1, R0   # 0x2826
        SHRI             R12, R10, 23   # 0x282a
        SUB              R11, R12, R11, R0   # 0x282e
        MOVI48           R3, 8388607   # 0x2832
        AND              R12, R10, R3, R0   # 0x2838
        ADDI             R10, R11, -127   # 0x283c
        ANDI             R11, R10, 1   # 0x2840
        SHLI             R11, R11, 23   # 0x2844
        C_OR             R11, R12   # 0x2848
        C_ADD            R11, R5   # 0x284a
        RSQRT_F32        R12, R11, R0, R0   # 0x284c
        MOVI48           R14, 1266679808   # 0x2850
        FMUL             R13, R11, R12, R0   # 0x2856
        MOVI48           R1, 1056964608   # 0x285a
        C_FMUL           R12, R1   # 0x2860
        FNEG_F0          R5, R13, R0, R0   # 0x2862
        FFMA_F0          R5, R5, R12, R1   # 0x2866
        FFMA_ACC_F0      R13, R13, R5   # 0x286a
        FNEG_F0          R1, R13, R0, R0   # 0x286c
        FFMA_F0          R1, R1, R13, R11   # 0x2870
        FFMA_F0          R5, R12, R5, R12   # 0x2874
        FFMA_F0          R1, R1, R5, R13   # 0x2878
        ANDI             R5, R6, 1022   # 0x287c
        SHLI             R5, R5, 22   # 0x2880
        ADD              R6, R9, R5, R0   # 0x2884
        MOVI48           R9, 2139095040   # 0x2888
        SETP_EQ_NP       P0, R0, R7, R9   # 0x288e
        MOV_P            R6, 0, R7, R0, R0   # 0x2892
        MOVI48           R11, 2147483647   # 0x2896
        AND              R12, R7, R11, R0   # 0x289c
        ST_LOCAL         R12, 40   # 0x28a0
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x28a4
        MOV_P            R6, 0, R7, R0, R0   # 0x28a8
        SETP_LT_NPI      P0, R0, R7, 0   # 0x28ac
        SEL              R5, 0, R11, R6, R0   # 0x28b0
        SETP_NE_NPI      P0, R0, R12, 0   # 0x28b4
        MOV_P            R6, 0, R5, R0, R0   # 0x28b8
        ANDI             R5, R10, 1022   # 0x28bc
        SHLI             R5, R5, 22   # 0x28c0
        ADD              R7, R1, R5, R0   # 0x28c4
        SETP_EQ_NP       P0, R0, R8, R9   # 0x28c8
        MOV_P            R7, 0, R8, R0, R0   # 0x28cc
        AND              R1, R8, R11, R0   # 0x28d0
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x28d4
        MOV_P            R7, 0, R8, R0, R0   # 0x28d8
        SETP_LT_NPI      P0, R0, R8, 0   # 0x28dc
        SEL              R5, 0, R11, R7, R0   # 0x28e0
        SETP_NE_NPI      P0, R0, R1, 0   # 0x28e4
        MOV_P            R7, 0, R5, R0, R0   # 0x28e8
        SETP_LT_U_NP     P0, R0, R9, R1   # 0x28ec
        MOV_P            R7, 0, R11, R0, R0   # 0x28f0
        AND              R8, R7, R11, R0   # 0x28f4
        FMUL             R1, R8, R14, R0   # 0x28f8
        MOVI48           R5, 8388608   # 0x28fc
        SETP_LT_U_NP     P0, R0, R8, R5   # 0x2902
        SEL              R11, 0, R1, R8, R0   # 0x2906
        AND              R1, R11, R3, R0   # 0x290a
        MOVI48           R9, 1065353216   # 0x290e
        C_OR             R1, R9   # 0x2914
        RCP_F32          R5, R1, R0, R0   # 0x2916
        FNEG_F0          R10, R1, R0, R0   # 0x291a
        FFMA_F0          R12, R10, R5, R9   # 0x291e
        FFMA_ACC_F0      R5, R5, R12   # 0x2922
        FFMA_F0          R12, R10, R5, R9   # 0x2924
        FFMA_ACC_F0      R5, R5, R12   # 0x2928
        FFMA_F0          R12, R10, R5, R9   # 0x292a
        FFMA_ACC_F0      R5, R12, R5   # 0x292e
        ADDI             R12, R5, -1   # 0x2930
        FSUB             R13, R5, R12, R0   # 0x2934
        MOVI48           R3, 1056964608   # 0x2938
        C_FMUL           R13, R3   # 0x293e
        FFMA_F0          R14, R10, R5, R9   # 0x2940
        FFMA_F0          R1, R1, R13, R14   # 0x2944
        ANDI             R13, R5, 1   # 0x2948
        SETP_NE_NPI      P1, R0, R13, 0   # 0x294c
        SEL              R13, 1, R12, R5, R0   # 0x2950
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x2954
        SEL              R9, 2, R13, R5, R0   # 0x2958
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x295c
        MOV_P            R9, 2, R12, R0, R0   # 0x2960
        SETP_LT_F_NPI    P2, R0, R14, 0   # 0x2964
        SEL              R1, 2, R9, R5, R0   # 0x2968
        ADDI             R9, R5, 1   # 0x296c
        FSUB             R5, R9, R5, R0   # 0x2970
        SEL              R12, 1, R9, R1, R0   # 0x2974
        C_FMUL           R5, R3   # 0x2978
        FFMA_F0          R5, R10, R5, R14   # 0x297a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x297e
        SEL              R12, 1, R12, R1, R0   # 0x2982
        MOVI             R13, 0   # 0x2986
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x298a
        MOV_P            R12, 1, R9, R0, R0   # 0x298e
        MOVI             R5, 0   # 0x2992
        SETP_LT_F_NP     P1, R0, R5, R14   # 0x2996
        MOV_P            R1, 1, R12, R0, R0   # 0x299a
        SHRI             R5, R11, 23   # 0x299e
        MOVI             R12, 24   # 0x29a2
        MOVI             R9, 0   # 0x29a6
        SEL              R9, 0, R12, R9, R0   # 0x29aa
        SUB              R5, R9, R5, R0   # 0x29ae
        SHRI             R9, R1, 23   # 0x29b2
        ADD              R11, R9, R5, R0   # 0x29b6
        MOVI48           R5, 4294967170   # 0x29ba
        C_SUB            R5, R11   # 0x29c0
        SETP_LT_NP       P0, R0, R12, R5   # 0x29c2
        ST_PRED_LOCAL    1, 228   # 0x29c6
        MOV_P            R5, 0, R12, R0, R0   # 0x29ca
        MOVI             R13, 1   # 0x29ce
        SHL              R9, R13, R5, R0   # 0x29d2
        ADDI             R9, R9, -1   # 0x29d6
        MOVI48           R14, 1065353216   # 0x29da
        FFMA_F0          R12, R10, R1, R14   # 0x29e0
        MOVI48           R3, 8388607   # 0x29e4
        C_AND            R1, R3   # 0x29ea
        MOVI48           R10, 8388608   # 0x29ec
        C_OR             R10, R1   # 0x29f2
        C_AND            R9, R10   # 0x29f4
        C_SHR            R10, R5   # 0x29f6
        ADDI             R5, R5, -1   # 0x29f8
        SHL              R5, R13, R5, R0   # 0x29fc
        SETP_LT_U_NP     P0, R0, R5, R9   # 0x2a00
        ST_PRED_LOCAL    1, 232   # 0x2a04
        MOVI48           R13, 1266679808   # 0x2a08
        SETP_EQ_NP       P2, R0, R9, R5   # 0x2a0e
        SHLI             R5, R11, 23   # 0x2a12
        C_OR             R1, R5   # 0x2a16
        ANDI             R5, R10, 1   # 0x2a18
        SETP_NE_NPI      P0, R0, R5, 0   # 0x2a1c
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x2a20
        PAND             P0, 1, 0   # 0x2a24
        MOVI             R5, 0   # 0x2a26
        SETP_LT_F_NP     P1, R0, R5, R12   # 0x2a2a
        MOVI             R12, 0   # 0x2a2e
        POR              P0, 1, 0   # 0x2a32
        PAND             P0, 2, 0   # 0x2a34
        LD_PRED_LOCAL    2, 228   # 0x2a36
        POR              P0, 1, 0   # 0x2a3a
        ADDI_P           R10, 0, R10, 1   # 0x2a3c
        MOVI             R9, 0   # 0x2a40
        LD_PRED_LOCAL    1, 228   # 0x2a44
        MOV_P            R10, 0, R9, R0, R0   # 0x2a48
        C_ADD            R1, R14   # 0x2a4c
        MOVI48           R5, 4294967169   # 0x2a4e
        SETP_LT_NP       P0, R0, R5, R11   # 0x2a54
        MOV_P            R10, 0, R1, R0, R0   # 0x2a58
        MOVI             R1, 127   # 0x2a5c
        SETP_LT_NP       P0, R0, R1, R11   # 0x2a60
        MOVI48           R5, 2139095040   # 0x2a64
        MOV_P            R10, 0, R5, R0, R0   # 0x2a6a
        SETP_EQ_NP       P0, R0, R8, R5   # 0x2a6e
        MOV_P            R10, 0, R9, R0, R0   # 0x2a72
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x2a76
        MOV_P            R10, 0, R5, R0, R0   # 0x2a7a
        MOVI48           R1, 2147483648   # 0x2a7e
        C_AND            R1, R7   # 0x2a84
        C_OR             R1, R10   # 0x2a86
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x2a88
        MOVI48           R3, 2147483647   # 0x2a8c
        MOV_P            R1, 0, R3, R0, R0   # 0x2a92
        LD_LOCAL         R14, 20   # 0x2a96
        C_FMUL           R14, R1   # 0x2a9a
        C_FMUL           R4, R1   # 0x2a9c
        LD_LOCAL         R3, 16   # 0x2a9e
        C_FMUL           R1, R3   # 0x2aa2
        LD_LOCAL         R11, 60   # 0x2aa4
        FMUL             R5, R11, R1, R0   # 0x2aa8
        LD_LOCAL         R8, 36   # 0x2aac
        FMUL             R7, R8, R4, R0   # 0x2ab0
        FSUB             R3, R7, R5, R0   # 0x2ab4
        FMUL             R7, R8, R14, R0   # 0x2ab8
        C_MOV            R10, R8   # 0x2abc
        LD_LOCAL         R5, 64   # 0x2abe
        FMUL             R8, R5, R1, R0   # 0x2ac2
        FSUB             R7, R8, R7, R0   # 0x2ac6
        FMUL             R8, R5, R4, R0   # 0x2aca
        FMUL             R9, R11, R14, R0   # 0x2ace
        FSUB             R8, R9, R8, R0   # 0x2ad2
        C_FMUL           R14, R2   # 0x2ad6
        C_FMUL           R4, R2   # 0x2ad8
        C_FMUL           R1, R2   # 0x2ada
        FFMA_ACC_F0      R1, R8, R0   # 0x2adc
        FFMA_F0          R2, R7, R0, R4   # 0x2ade
        FFMA_F0          R0, R3, R0, R14   # 0x2ae2
        MOVI48           R3, 953267991   # 0x2ae6
        LD_LOCAL         R4, 48   # 0x2aec
        FFMA_ACC_F0      R4, R5, R3   # 0x2af0
        ST_LOCAL         R4, 24   # 0x2af2
        LD_LOCAL         R4, 56   # 0x2af6
        FFMA_ACC_F0      R4, R11, R3   # 0x2afa
        ST_LOCAL         R4, 28   # 0x2afc
        LD_LOCAL         R4, 52   # 0x2b00
        FFMA_F0          R3, R10, R3, R4   # 0x2b04
        ST_LOCAL         R3, 32   # 0x2b08
        LD_LOCAL         R3, 40   # 0x2b0c
        MOVI48           R4, 2139095040   # 0x2b10
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2b16
        MOVI48           R3, 2147483647   # 0x2b1a
        MOV_P            R6, 0, R3, R0, R0   # 0x2b20
        FFMA_F0          R3, R5, R6, R0   # 0x2b24
        ST_LOCAL         R3, 20   # 0x2b28
        FFMA_F0          R14, R11, R6, R2   # 0x2b2c
        FFMA_F0          R0, R10, R6, R1   # 0x2b30
        ST_LOCAL         R0, 16   # 0x2b34
        FMUL             R0, R0, R0, R0   # 0x2b38
        FFMA_ACC_F0      R0, R14, R14   # 0x2b3c
        FFMA_ACC_F0      R0, R3, R3   # 0x2b3e
        FMUL             R2, R0, R13, R0   # 0x2b40
        MOVI48           R9, 8388608   # 0x2b44
        SETP_LT_U_NP     P0, R0, R0, R9   # 0x2b4a
        SEL              R2, 0, R2, R0, R0   # 0x2b4e
        MOVI             R1, 0   # 0x2b52
        MOVI             R3, 24   # 0x2b56
        SEL              R3, 0, R3, R1, R0   # 0x2b5a
        SHRI             R4, R2, 23   # 0x2b5e
        SUB              R3, R4, R3, R0   # 0x2b62
        MOVI48           R8, 8388607   # 0x2b66
        C_AND            R2, R8   # 0x2b6c
        ADDI             R3, R3, -127   # 0x2b6e
        ANDI             R4, R3, 1   # 0x2b72
        SHLI             R4, R4, 23   # 0x2b76
        C_OR             R2, R4   # 0x2b7a
        MOVI48           R1, 1065353216   # 0x2b7c
        C_ADD            R2, R1   # 0x2b82
        RSQRT_F32        R4, R2, R0, R0   # 0x2b84
        FMUL             R5, R2, R4, R0   # 0x2b88
        MOVI48           R1, 1056964608   # 0x2b8c
        C_FMUL           R4, R1   # 0x2b92
        FNEG_F0          R6, R5, R0, R0   # 0x2b94
        FFMA_F0          R6, R6, R4, R1   # 0x2b98
        MOVI48           R10, 1056964608   # 0x2b9c
        FFMA_ACC_F0      R5, R5, R6   # 0x2ba2
        FNEG_F0          R7, R5, R0, R0   # 0x2ba4
        FFMA_ACC_F0      R2, R7, R5   # 0x2ba8
        FFMA_ACC_F0      R4, R4, R6   # 0x2baa
        FFMA_F0          R2, R2, R4, R5   # 0x2bac
        ANDI             R3, R3, 1022   # 0x2bb0
        SHLI             R3, R3, 22   # 0x2bb4
        C_ADD            R2, R3   # 0x2bb8
        MOVI48           R5, 2139095040   # 0x2bba
        SETP_EQ_NP       P0, R0, R0, R5   # 0x2bc0
        MOV_P            R2, 0, R0, R0, R0   # 0x2bc4
        MOVI48           R1, 2147483647   # 0x2bc8
        AND              R3, R0, R1, R0   # 0x2bce
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2bd2
        MOV_P            R2, 0, R0, R0, R0   # 0x2bd6
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2bda
        SEL              R0, 0, R1, R2, R0   # 0x2bde
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2be2
        MOV_P            R2, 0, R0, R0, R0   # 0x2be6
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x2bea
        MOV_P            R2, 0, R1, R0, R0   # 0x2bee
        AND              R3, R2, R1, R0   # 0x2bf2
        FMUL             R0, R3, R13, R0   # 0x2bf6
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x2bfa
        SEL              R4, 0, R0, R3, R0   # 0x2bfe
        AND              R0, R4, R8, R0   # 0x2c02
        MOVI48           R1, 1065353216   # 0x2c06
        OR               R5, R0, R1, R0   # 0x2c0c
        RCP_F32          R6, R5, R0, R0   # 0x2c10
        FNEG_F0          R0, R5, R0, R0   # 0x2c14
        FFMA_F0          R7, R0, R6, R1   # 0x2c18
        FFMA_ACC_F0      R6, R6, R7   # 0x2c1c
        FFMA_F0          R7, R0, R6, R1   # 0x2c1e
        FFMA_ACC_F0      R6, R6, R7   # 0x2c22
        FFMA_F0          R7, R0, R6, R1   # 0x2c24
        FFMA_ACC_F0      R6, R7, R6   # 0x2c28
        ADDI             R7, R6, -1   # 0x2c2a
        FSUB             R8, R6, R7, R0   # 0x2c2e
        C_FMUL           R8, R10   # 0x2c32
        MOVI48           R11, 1056964608   # 0x2c34
        FFMA_F0          R9, R0, R6, R1   # 0x2c3a
        FFMA_F0          R5, R5, R8, R9   # 0x2c3e
        ANDI             R8, R6, 1   # 0x2c42
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2c46
        SEL              R8, 1, R7, R6, R0   # 0x2c4a
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x2c4e
        SEL              R8, 2, R8, R6, R0   # 0x2c52
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x2c56
        MOV_P            R8, 2, R7, R0, R0   # 0x2c5a
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x2c5e
        SEL              R5, 2, R8, R6, R0   # 0x2c62
        ADDI             R7, R6, 1   # 0x2c66
        FSUB             R6, R7, R6, R0   # 0x2c6a
        C_FMUL           R6, R11   # 0x2c6e
        SEL              R8, 1, R7, R5, R0   # 0x2c70
        FFMA_F0          R6, R0, R6, R9   # 0x2c74
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2c78
        SEL              R8, 1, R8, R5, R0   # 0x2c7c
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x2c80
        MOV_P            R8, 1, R7, R0, R0   # 0x2c84
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x2c88
        MOV_P            R5, 1, R8, R0, R0   # 0x2c8c
        SHRI             R4, R4, 23   # 0x2c90
        MOVI             R7, 24   # 0x2c94
        MOVI             R6, 0   # 0x2c98
        SEL              R6, 0, R7, R6, R0   # 0x2c9c
        SUB              R4, R6, R4, R0   # 0x2ca0
        SHRI             R6, R5, 23   # 0x2ca4
        C_ADD            R4, R6   # 0x2ca8
        MOVI48           R6, 4294967170   # 0x2caa
        C_SUB            R6, R4   # 0x2cb0
        SETP_LT_NP       P0, R0, R7, R6   # 0x2cb2
        ST_PRED_LOCAL    1, 228   # 0x2cb6
        MOVI             R7, 24   # 0x2cba
        MOV_P            R6, 0, R7, R0, R0   # 0x2cbe
        FFMA_F0          R7, R0, R5, R1   # 0x2cc2
        MOVI48           R0, 8388607   # 0x2cc6
        C_AND            R5, R0   # 0x2ccc
        ADDI             R0, R6, -1   # 0x2cce
        MOVI             R9, 1   # 0x2cd2
        SHL              R8, R9, R0, R0   # 0x2cd6
        C_SHL            R9, R6   # 0x2cda
        MOVI48           R0, 8388608   # 0x2cdc
        OR               R10, R5, R0, R0   # 0x2ce2
        SHR              R0, R10, R6, R0   # 0x2ce6
        ADDI             R6, R9, -1   # 0x2cea
        C_AND            R6, R10   # 0x2cee
        MOVI48           R10, 2147483647   # 0x2cf0
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x2cf6
        ST_PRED_LOCAL    1, 232   # 0x2cfa
        MOVI             R9, 0   # 0x2cfe
        SETP_EQ_NP       P0, R0, R6, R8   # 0x2d02
        ST_PRED_LOCAL    1, 236   # 0x2d06
        SHLI             R6, R4, 23   # 0x2d0a
        C_OR             R5, R6   # 0x2d0e
        ANDI             R6, R0, 1   # 0x2d10
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2d14
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x2d18
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2d1c
        LD_LOCAL         R7, 20   # 0x2d20
        PAND             P0, 2, 0   # 0x2d24
        POR              P0, 1, 0   # 0x2d26
        LD_PRED_LOCAL    2, 232   # 0x2d28
        PAND             P0, 1, 0   # 0x2d2c
        C_ADD            R5, R1   # 0x2d2e
        LD_PRED_LOCAL    2, 228   # 0x2d30
        POR              P0, 1, 0   # 0x2d34
        ADDI_P           R0, 0, R0, 1   # 0x2d36
        LD_PRED_LOCAL    1, 228   # 0x2d3a
        MOV_P            R0, 0, R9, R0, R0   # 0x2d3e
        MOVI48           R1, 4294967169   # 0x2d42
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d48
        MOV_P            R0, 0, R5, R0, R0   # 0x2d4c
        MOVI             R1, 127   # 0x2d50
        SETP_LT_NP       P0, R0, R1, R4   # 0x2d54
        MOVI48           R1, 2139095040   # 0x2d58
        MOV_P            R0, 0, R1, R0, R0   # 0x2d5e
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2d62
        MOV_P            R0, 0, R9, R0, R0   # 0x2d66
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2d6a
        MOV_P            R0, 0, R1, R0, R0   # 0x2d6e
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2d72
        MOVI48           R1, 2147483648   # 0x2d76
        C_AND            R2, R1   # 0x2d7c
        C_OR             R0, R2   # 0x2d7e
        MOV_P            R0, 0, R10, R0, R0   # 0x2d80
        C_FMUL           R7, R0   # 0x2d84
        C_FMUL           R14, R0   # 0x2d86
        ST_LOCAL         R14, 40   # 0x2d88
        MOVI48           R10, 8388608   # 0x2d8c
        LD_LOCAL         R1, 16   # 0x2d92
        C_FMUL           R0, R1   # 0x2d96
        ST_LOCAL         R0, 16   # 0x2d98
        LD_LOCAL         R3, 124   # 0x2d9c
        LD_LOCAL         R4, 128   # 0x2da0
        LD_LOCAL         R5, 132   # 0x2da4
        LD_LOCAL         R2, 88   # 0x2da8
        LD_LOCAL         R8, 92   # 0x2dac
        LD_LOCAL         R0, 80   # 0x2db0
        LD_LOCAL         R1, 44   # 0x2db4
        LD_LOCAL         R0, 12   # 0x2db8
        LD_LOCAL         R11, 72   # 0x2dbc
        BRA              L3850   # 0x2dc0
L2dc4:  MOVI48           R0, 953267991   # 0x2dc4
        LD_LOCAL         R1, 64   # 0x2dca
        FFMA_F0          R1, R1, R0, R8   # 0x2dce
        ST_LOCAL         R1, 24   # 0x2dd2
        LD_LOCAL         R1, 56   # 0x2dd6
        LD_LOCAL         R3, 60   # 0x2dda
        FFMA_ACC_F0      R1, R3, R0   # 0x2dde
        ST_LOCAL         R1, 28   # 0x2de0
        LD_LOCAL         R1, 44   # 0x2de4
        LD_LOCAL         R3, 52   # 0x2de8
        LD_LOCAL         R8, 36   # 0x2dec
        FFMA_F0          R0, R8, R0, R3   # 0x2df0
        ST_LOCAL         R0, 32   # 0x2df4
        MOVI48           R0, 3221225472   # 0x2df8
        LD_LOCAL         R2, 68   # 0x2dfe
        C_FMUL           R2, R0   # 0x2e02
        FFMA_ACC_F0      R7, R5, R2   # 0x2e04
        LD_LOCAL         R0, 40   # 0x2e06
        FFMA_ACC_F0      R0, R4, R2   # 0x2e0a
        ST_LOCAL         R0, 40   # 0x2e0c
        LD_LOCAL         R0, 16   # 0x2e10
        FFMA_ACC_F0      R0, R6, R2   # 0x2e14
        ST_LOCAL         R0, 16   # 0x2e16
        MOVI             R9, 0   # 0x2e1a
L2e1e:  LD_LOCAL         R3, 124   # 0x2e1e
        LD_LOCAL         R4, 128   # 0x2e22
        LD_LOCAL         R5, 132   # 0x2e26
        MOVI48           R10, 8388608   # 0x2e2a
        BRA              L3844   # 0x2e30
L2e34:  LD_LOCAL         R10, 68   # 0x2e34
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x2e38
        MOVI48           R0, 1055100474   # 0x2e3c
        MOVI48           R1, 1074790400   # 0x2e42
        SEL              R0, 0, R0, R1, R0   # 0x2e48
        C_MOV            R9, R7   # 0x2e4c
        LD_LOCAL         R14, 16   # 0x2e4e
        LD_LOCAL         R1, 36   # 0x2e52
        FMUL             R1, R14, R1, R0   # 0x2e56
        LD_LOCAL         R11, 40   # 0x2e5a
        LD_LOCAL         R7, 60   # 0x2e5e
        FFMA_ACC_F0      R1, R11, R7   # 0x2e62
        LD_LOCAL         R3, 64   # 0x2e64
        FFMA_F0          R2, R9, R3, R1   # 0x2e68
        MOVI48           R1, 3221225472   # 0x2e6c
        FMUL             R1, R10, R1, R0   # 0x2e72
        FFMA_ACC_F0      R9, R5, R1   # 0x2e76
        ST_LOCAL         R9, 96   # 0x2e78
        FFMA_F0          R9, R4, R1, R11   # 0x2e7c
        ST_LOCAL         R9, 100   # 0x2e80
        FFMA_F0          R1, R6, R1, R14   # 0x2e84
        ST_LOCAL         R1, 104   # 0x2e88
        ST_LOCAL         R2, 24   # 0x2e8c
        FMUL             R1, R2, R2, R0   # 0x2e90
        MOVI48           R9, 1065353216   # 0x2e94
        FSUB             R1, R9, R1, R0   # 0x2e9a
        C_FMUL           R1, R0   # 0x2e9e
        FSUB             R1, R9, R1, R0   # 0x2ea0
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2ea4
        MOVI             R14, 24   # 0x2ea8
        ST_LOCAL         R1, 76   # 0x2eac
        BRA_PRED         0, L3518   # 0x2eb0
        LD_LOCAL         R0, 80   # 0x2eb4
        ST_LOCAL         R0, 80   # 0x2eb8
        LD_LOCAL         R0, 92   # 0x2ebc
        ST_LOCAL         R0, 92   # 0x2ec0
        LD_LOCAL         R0, 88   # 0x2ec4
        ST_LOCAL         R0, 88   # 0x2ec8
        FMUL             R0, R1, R13, R0   # 0x2ecc
        MOVI48           R2, 8388608   # 0x2ed0
        C_MOV            R3, R1   # 0x2ed6
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x2ed8
        SEL              R0, 0, R0, R3, R0   # 0x2edc
        SEL              R1, 0, R14, R12, R0   # 0x2ee0
        C_MOV            R10, R4   # 0x2ee4
        SHRI             R4, R0, 23   # 0x2ee6
        SUB              R1, R4, R1, R0   # 0x2eea
        MOVI48           R11, 8388607   # 0x2eee
        C_AND            R0, R11   # 0x2ef4
        ADDI             R1, R1, -127   # 0x2ef6
        ANDI             R4, R1, 1   # 0x2efa
        SHLI             R4, R4, 23   # 0x2efe
        C_OR             R0, R4   # 0x2f02
        MOVI48           R4, 1065353216   # 0x2f04
        C_ADD            R0, R4   # 0x2f0a
        RSQRT_F32        R4, R0, R0, R0   # 0x2f0c
        C_MOV            R9, R6   # 0x2f10
        FMUL             R6, R0, R4, R0   # 0x2f12
        MOVI48           R2, 1056964608   # 0x2f16
        C_FMUL           R4, R2   # 0x2f1c
        FNEG_F0          R7, R6, R0, R0   # 0x2f1e
        FFMA_F0          R7, R7, R4, R2   # 0x2f22
        FFMA_ACC_F0      R6, R6, R7   # 0x2f26
        FNEG_F0          R8, R6, R0, R0   # 0x2f28
        FFMA_ACC_F0      R0, R8, R6   # 0x2f2c
        FFMA_ACC_F0      R4, R4, R7   # 0x2f2e
        FFMA_F0          R0, R0, R4, R6   # 0x2f30
        ANDI             R1, R1, 1022   # 0x2f34
        SHLI             R1, R1, 22   # 0x2f38
        C_ADD            R0, R1   # 0x2f3c
        MOVI48           R1, 2139095040   # 0x2f3e
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2f44
        MOVI48           R8, 2139095040   # 0x2f48
        MOV_P            R0, 0, R3, R0, R0   # 0x2f4e
        MOVI48           R7, 2147483647   # 0x2f52
        AND              R1, R3, R7, R0   # 0x2f58
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2f5c
        MOV_P            R0, 0, R3, R0, R0   # 0x2f60
        SETP_LT_NPI      P0, R0, R3, 0   # 0x2f64
        SEL              R4, 0, R7, R0, R0   # 0x2f68
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2f6c
        MOV_P            R0, 0, R4, R0, R0   # 0x2f70
        LD_LOCAL         R2, 68   # 0x2f74
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x2f78
        MOVI48           R2, 1059760811   # 0x2f7c
        MOVI48           R4, 1069547520   # 0x2f82
        SEL              R2, 0, R2, R4, R0   # 0x2f88
        POR              P1, 0, 0   # 0x2f8c
        ST_PRED_LOCAL    2, 224   # 0x2f8e
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x2f92
        MOV_P            R0, 0, R7, R0, R0   # 0x2f96
        LD_LOCAL         R4, 16   # 0x2f9a
        C_FMUL           R4, R2   # 0x2f9e
        LD_LOCAL         R6, 40   # 0x2fa0
        C_FMUL           R6, R2   # 0x2fa4
        LD_LOCAL         R3, 20   # 0x2fa6
        C_FMUL           R3, R2   # 0x2faa
        LD_LOCAL         R1, 24   # 0x2fac
        C_FMUL           R2, R1   # 0x2fb0
        C_FADD           R2, R0   # 0x2fb2
        FNEG_F0          R1, R2, R0, R0   # 0x2fb4
        MOV_P            R1, 1, R2, R0, R0   # 0x2fb8
        FMUL             R0, R5, R1, R0   # 0x2fbc
        FSUB             R3, R3, R0, R0   # 0x2fc0
        ST_LOCAL         R3, 16   # 0x2fc4
        FMUL             R0, R10, R1, R0   # 0x2fc8
        FSUB             R6, R6, R0, R0   # 0x2fcc
        C_FMUL           R1, R9   # 0x2fd0
        FSUB             R2, R4, R1, R0   # 0x2fd2
        FMUL             R1, R2, R2, R0   # 0x2fd6
        FFMA_ACC_F0      R1, R6, R6   # 0x2fda
        FFMA_F0          R7, R3, R3, R1   # 0x2fdc
        FMUL             R1, R7, R13, R0   # 0x2fe0
        MOVI48           R0, 8388608   # 0x2fe4
        SETP_LT_U_NP     P0, R0, R7, R0   # 0x2fea
        SEL              R1, 0, R1, R7, R0   # 0x2fee
        SEL              R4, 0, R14, R12, R0   # 0x2ff2
        SHRI             R8, R1, 23   # 0x2ff6
        SUB              R4, R8, R4, R0   # 0x2ffa
        C_AND            R1, R11   # 0x2ffe
        ADDI             R4, R4, -127   # 0x3000
        ANDI             R8, R4, 1   # 0x3004
        SHLI             R8, R8, 23   # 0x3008
        C_OR             R1, R8   # 0x300c
        MOVI48           R0, 1065353216   # 0x300e
        C_ADD            R1, R0   # 0x3014
        RSQRT_F32        R8, R1, R0, R0   # 0x3016
        FMUL             R9, R1, R8, R0   # 0x301a
        MOVI48           R3, 1056964608   # 0x301e
        C_FMUL           R8, R3   # 0x3024
        MOVI48           R0, 2147483647   # 0x3026
        FNEG_F0          R10, R9, R0, R0   # 0x302c
        FFMA_F0          R10, R10, R8, R3   # 0x3030
        MOVI48           R14, 1056964608   # 0x3034
        FFMA_ACC_F0      R9, R9, R10   # 0x303a
        MOVI48           R3, 8388608   # 0x303c
        FNEG_F0          R11, R9, R0, R0   # 0x3042
        FFMA_ACC_F0      R1, R11, R9   # 0x3046
        FFMA_ACC_F0      R8, R8, R10   # 0x3048
        FFMA_F0          R1, R1, R8, R9   # 0x304a
        ANDI             R4, R4, 1022   # 0x304e
        SHLI             R4, R4, 22   # 0x3052
        C_ADD            R4, R1   # 0x3056
        MOVI48           R5, 2139095040   # 0x3058
        SETP_EQ_NP       P0, R0, R7, R5   # 0x305e
        MOV_P            R4, 0, R7, R0, R0   # 0x3062
        AND              R1, R7, R0, R0   # 0x3066
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x306a
        MOV_P            R4, 0, R7, R0, R0   # 0x306e
        SETP_LT_NPI      P0, R0, R7, 0   # 0x3072
        SEL              R7, 0, R0, R4, R0   # 0x3076
        SETP_NE_NPI      P0, R0, R1, 0   # 0x307a
        MOV_P            R4, 0, R7, R0, R0   # 0x307e
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x3082
        MOV_P            R4, 0, R0, R0, R0   # 0x3086
        AND              R7, R4, R0, R0   # 0x308a
        MOVI48           R0, 8388607   # 0x308e
        FMUL             R1, R7, R13, R0   # 0x3094
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x3098
        SEL              R9, 1, R1, R7, R0   # 0x309c
        AND              R1, R9, R0, R0   # 0x30a0
        MOVI48           R3, 1065353216   # 0x30a4
        C_OR             R1, R3   # 0x30aa
        RCP_F32          R10, R1, R0, R0   # 0x30ac
        FNEG_F0          R8, R1, R0, R0   # 0x30b0
        FFMA_F0          R11, R8, R10, R3   # 0x30b4
        FFMA_ACC_F0      R10, R10, R11   # 0x30b8
        FFMA_F0          R11, R8, R10, R3   # 0x30ba
        FFMA_ACC_F0      R10, R10, R11   # 0x30be
        FFMA_F0          R11, R8, R10, R3   # 0x30c0
        FFMA_F0          R11, R11, R10, R10   # 0x30c4
        ADDI             R10, R11, -1   # 0x30c8
        MOVI             R0, 0   # 0x30cc
        FSUB             R12, R11, R10, R0   # 0x30d0
        C_FMUL           R12, R14   # 0x30d4
        MOVI48           R5, 1056964608   # 0x30d6
        FFMA_F0          R13, R8, R11, R3   # 0x30dc
        FFMA_F0          R1, R1, R12, R13   # 0x30e0
        ANDI             R12, R11, 1   # 0x30e4
        SETP_NE_NPI      P2, R0, R12, 0   # 0x30e8
        SEL              R12, 2, R10, R11, R0   # 0x30ec
        MOVI             R3, 24   # 0x30f0
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x30f4
        SEL              R12, 0, R12, R11, R0   # 0x30f8
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x30fc
        MOV_P            R12, 0, R10, R0, R0   # 0x3100
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x3104
        SEL              R10, 0, R12, R11, R0   # 0x3108
        ADDI             R1, R11, 1   # 0x310c
        FSUB             R11, R1, R11, R0   # 0x3110
        SEL              R12, 2, R1, R10, R0   # 0x3114
        C_FMUL           R11, R5   # 0x3118
        FFMA_F0          R11, R8, R11, R13   # 0x311a
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x311e
        SEL              R12, 0, R12, R10, R0   # 0x3122
        SETP_LT_F_NP     P0, R0, R0, R11   # 0x3126
        MOV_P            R12, 0, R1, R0, R0   # 0x312a
        SETP_LT_F_NP     P0, R0, R0, R13   # 0x312e
        MOV_P            R10, 0, R12, R0, R0   # 0x3132
        SHRI             R1, R9, 23   # 0x3136
        SEL              R9, 1, R3, R0, R0   # 0x313a
        SUB              R1, R9, R1, R0   # 0x313e
        SHRI             R9, R10, 23   # 0x3142
        ADD              R11, R9, R1, R0   # 0x3146
        MOVI48           R1, 4294967170   # 0x314a
        C_SUB            R1, R11   # 0x3150
        SETP_LT_NP       P0, R0, R3, R1   # 0x3152
        ST_PRED_LOCAL    1, 232   # 0x3156
        MOV_P            R1, 0, R3, R0, R0   # 0x315a
        ADDI             R9, R1, -1   # 0x315e
        MOVI             R3, 1   # 0x3162
        SHL              R12, R3, R9, R0   # 0x3166
        SHL              R13, R3, R1, R0   # 0x316a
        MOVI48           R3, 8388607   # 0x316e
        AND              R14, R10, R3, R0   # 0x3174
        MOVI48           R3, 8388608   # 0x3178
        OR               R5, R14, R3, R0   # 0x317e
        SHR              R9, R5, R1, R0   # 0x3182
        ADDI             R1, R13, -1   # 0x3186
        MOVI48           R13, 1056964608   # 0x318a
        C_AND            R1, R5   # 0x3190
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x3192
        ST_PRED_LOCAL    1, 236   # 0x3196
        SETP_EQ_NP       P0, R0, R1, R12   # 0x319a
        ST_PRED_LOCAL    1, 240   # 0x319e
        SHLI             R1, R11, 23   # 0x31a2
        C_OR             R1, R14   # 0x31a6
        MOVI48           R3, 1065353216   # 0x31a8
        FFMA_F0          R5, R8, R10, R3   # 0x31ae
        MOVI48           R10, 2147483647   # 0x31b2
        ANDI             R8, R9, 1   # 0x31b8
        SETP_NE_NPI      P0, R0, R8, 0   # 0x31bc
        SETP_LT_F_NP     P1, R0, R0, R5   # 0x31c0
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x31c4
        PAND             P0, 2, 0   # 0x31c8
        POR              P0, 1, 0   # 0x31ca
        LD_PRED_LOCAL    2, 236   # 0x31cc
        PAND             P0, 1, 0   # 0x31d0
        C_ADD            R1, R3   # 0x31d2
        LD_PRED_LOCAL    2, 232   # 0x31d4
        POR              P0, 1, 0   # 0x31d8
        ADDI_P           R9, 0, R9, 1   # 0x31da
        LD_PRED_LOCAL    1, 232   # 0x31de
        MOV_P            R9, 0, R0, R0, R0   # 0x31e2
        MOVI48           R3, 4294967169   # 0x31e6
        SETP_LT_NP       P0, R0, R3, R11   # 0x31ec
        MOV_P            R9, 0, R1, R0, R0   # 0x31f0
        MOVI             R1, 127   # 0x31f4
        SETP_LT_NP       P0, R0, R1, R11   # 0x31f8
        MOVI48           R3, 2139095040   # 0x31fc
        MOV_P            R9, 0, R3, R0, R0   # 0x3202
        SETP_EQ_NP       P0, R0, R7, R3   # 0x3206
        MOV_P            R9, 0, R0, R0, R0   # 0x320a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x320e
        MOV_P            R9, 0, R3, R0, R0   # 0x3212
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x3216
        MOVI48           R0, 2147483648   # 0x321a
        AND              R1, R4, R0, R0   # 0x3220
        OR               R4, R9, R1, R0   # 0x3224
        MOVI48           R9, 1065353216   # 0x3228
        MOV_P            R4, 0, R10, R0, R0   # 0x322e
        C_FMUL           R6, R4   # 0x3232
        C_FMUL           R2, R4   # 0x3234
        ST_LOCAL         R2, 40   # 0x3236
        LD_LOCAL         R0, 120   # 0x323a
        FMUL             R1, R0, R2, R0   # 0x323e
        ST_LOCAL         R6, 20   # 0x3242
        LD_LOCAL         R0, 108   # 0x3246
        FFMA_ACC_F0      R1, R6, R0   # 0x324a
        LD_LOCAL         R0, 16   # 0x324c
        C_FMUL           R4, R0   # 0x3250
        LD_LOCAL         R0, 112   # 0x3252
        FFMA_ACC_F0      R1, R4, R0   # 0x3256
        LD_LOCAL         R0, 24   # 0x3258
        FNEG_F0          R3, R0, R0, R0   # 0x325c
        LD_PRED_LOCAL    1, 228   # 0x3260
        MOV_P            R1, 0, R3, R0, R0   # 0x3264
        LD_LOCAL         R5, 160   # 0x3268
        SHLI             R3, R5, 13   # 0x326c
        C_XOR            R3, R5   # 0x3270
        SHRI             R5, R3, 17   # 0x3272
        C_XOR            R3, R5   # 0x3276
        SHLI             R5, R3, 5   # 0x3278
        C_XOR            R3, R5   # 0x327c
        ST_LOCAL         R3, 160   # 0x327e
        SHRI             R3, R3, 8   # 0x3282
        CVT_F32_U32      R5, R3, R0, R0   # 0x3286
        MOVI48           R3, 864026624   # 0x328a
        C_FMUL           R5, R3   # 0x3290
        FSUB             R1, R9, R1, R0   # 0x3292
        FMUL             R3, R1, R1, R0   # 0x3296
        MOVI48           R6, 1064682127   # 0x329a
        FMUL             R6, R3, R6, R0   # 0x32a0
        C_FMUL           R3, R6   # 0x32a4
        C_FMUL           R3, R1   # 0x32a6
        MOVI48           R1, 1025758986   # 0x32a8
        C_FADD           R3, R1   # 0x32ae
        FMUL             R6, R3, R13, R0   # 0x32b0
        MOVI48           R1, 1048576000   # 0x32b4
        C_FADD           R6, R1   # 0x32ba
        SETP_LT_F_NP     P0, R0, R5, R6   # 0x32bc
        BRA_PRED         4, L356e   # 0x32c0
        MOVI48           R0, 953267991   # 0x32c4
        LD_LOCAL         R1, 48   # 0x32ca
        LD_LOCAL         R2, 64   # 0x32ce
        FFMA_ACC_F0      R1, R2, R0   # 0x32d2
        ST_LOCAL         R1, 24   # 0x32d4
        LD_LOCAL         R1, 56   # 0x32d8
        LD_LOCAL         R2, 60   # 0x32dc
        FFMA_ACC_F0      R1, R2, R0   # 0x32e0
        ST_LOCAL         R1, 28   # 0x32e2
        LD_LOCAL         R1, 52   # 0x32e6
        LD_LOCAL         R2, 36   # 0x32ea
        FFMA_F0          R0, R2, R0, R1   # 0x32ee
        ST_LOCAL         R0, 32   # 0x32f2
        FABS_F0          R1, R6, R0, R0   # 0x32f6
        MOVI48           R8, 1266679808   # 0x32fa
        C_FMUL           R1, R8   # 0x3300
        MOVI48           R5, 8388607   # 0x3302
        AND              R0, R6, R10, R0   # 0x3308
        MOVI48           R2, 8388608   # 0x330c
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x3312
        ST_PRED_LOCAL    1, 228   # 0x3316
        MOVI48           R12, 8388608   # 0x331a
        SEL              R4, 0, R1, R0, R0   # 0x3320
        AND              R1, R4, R5, R0   # 0x3324
        MOVI48           R14, 8388607   # 0x3328
        OR               R5, R1, R9, R0   # 0x332e
        RCP_F32          R1, R5, R0, R0   # 0x3332
        FNEG_F0          R2, R5, R0, R0   # 0x3336
        FFMA_F0          R7, R2, R1, R9   # 0x333a
        FFMA_ACC_F0      R1, R1, R7   # 0x333e
        FABS_F0          R7, R3, R0, R0   # 0x3340
        C_FMUL           R7, R8   # 0x3344
        FFMA_F0          R8, R2, R1, R9   # 0x3346
        MOVI48           R11, 1065353216   # 0x334a
        FFMA_F0          R9, R1, R8, R1   # 0x3350
        AND              R1, R3, R10, R0   # 0x3354
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x3358
        SEL              R8, 1, R7, R1, R0   # 0x335c
        AND              R7, R8, R14, R0   # 0x3360
        C_OR             R7, R11   # 0x3364
        FMUL             R10, R7, R9, R0   # 0x3366
        FFMA_F0          R11, R2, R10, R7   # 0x336a
        FFMA_F0          R9, R11, R9, R10   # 0x336e
        ADDI             R10, R9, -1   # 0x3372
        FSUB             R11, R9, R10, R0   # 0x3376
        C_FMUL           R11, R13   # 0x337a
        FFMA_F0          R12, R2, R9, R7   # 0x337c
        FFMA_F0          R5, R5, R11, R12   # 0x3380
        ANDI             R11, R9, 1   # 0x3384
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3388
        SEL              R11, 2, R10, R9, R0   # 0x338c
        MOVI48           R14, 1056964608   # 0x3390
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3396
        SEL              R11, 0, R11, R9, R0   # 0x339a
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x339e
        MOV_P            R11, 0, R10, R0, R0   # 0x33a2
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x33a6
        SEL              R5, 0, R11, R9, R0   # 0x33aa
        ADDI             R10, R9, 1   # 0x33ae
        FSUB             R9, R10, R9, R0   # 0x33b2
        C_FMUL           R9, R14   # 0x33b6
        SEL              R11, 2, R10, R5, R0   # 0x33b8
        FFMA_F0          R9, R2, R9, R12   # 0x33bc
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x33c0
        SEL              R11, 0, R11, R5, R0   # 0x33c4
        MOVI             R13, 0   # 0x33c8
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x33cc
        MOV_P            R11, 0, R10, R0, R0   # 0x33d0
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x33d4
        MOV_P            R5, 0, R11, R0, R0   # 0x33d8
        SHRI             R4, R4, 23   # 0x33dc
        MOVI             R10, 24   # 0x33e0
        LD_PRED_LOCAL    1, 228   # 0x33e4
        SEL              R9, 0, R10, R13, R0   # 0x33e8
        SUB              R4, R9, R4, R0   # 0x33ec
        SHRI             R8, R8, 23   # 0x33f0
        SEL              R9, 1, R10, R13, R0   # 0x33f4
        C_SUB            R8, R9   # 0x33f8
        C_ADD            R4, R8   # 0x33fa
        SHRI             R8, R5, 23   # 0x33fc
        C_ADD            R4, R8   # 0x3400
        MOVI             R11, 1   # 0x3402
        SUB              R8, R11, R4, R0   # 0x3406
        SETP_LT_NP       P0, R0, R10, R8   # 0x340a
        ST_PRED_LOCAL    1, 228   # 0x340e
        MOV_P            R8, 0, R10, R0, R0   # 0x3412
        FFMA_ACC_F0      R7, R2, R5   # 0x3416
        MOVI48           R2, 8388607   # 0x3418
        C_AND            R5, R2   # 0x341e
        ADDI             R2, R8, -1   # 0x3420
        SHL              R2, R11, R2, R0   # 0x3424
        SHL              R9, R11, R8, R0   # 0x3428
        ADDI             R9, R9, -1   # 0x342c
        MOVI48           R10, 8388608   # 0x3430
        C_OR             R10, R5   # 0x3436
        C_AND            R9, R10   # 0x3438
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x343a
        ST_PRED_LOCAL    1, 232   # 0x343e
        SETP_EQ_NP       P0, R0, R9, R2   # 0x3442
        ST_PRED_LOCAL    1, 236   # 0x3446
        SHR              R2, R10, R8, R0   # 0x344a
        MOVI48           R9, 2147483647   # 0x344e
        ANDI             R8, R2, 1   # 0x3454
        SETP_NE_NPI      P0, R0, R8, 0   # 0x3458
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x345c
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3460
        PAND             P0, 2, 0   # 0x3464
        POR              P0, 1, 0   # 0x3466
        LD_PRED_LOCAL    2, 232   # 0x3468
        PAND             P0, 1, 0   # 0x346c
        ADDI             R4, R4, -127   # 0x346e
        SHLI             R7, R4, 23   # 0x3472
        C_OR             R5, R7   # 0x3476
        LD_PRED_LOCAL    2, 228   # 0x3478
        POR              P0, 1, 0   # 0x347c
        MOVI48           R7, 1065353216   # 0x347e
        C_ADD            R5, R7   # 0x3484
        ADDI_P           R2, 0, R2, 1   # 0x3486
        LD_PRED_LOCAL    1, 228   # 0x348a
        MOV_P            R2, 0, R13, R0, R0   # 0x348e
        MOVI48           R7, 4294967169   # 0x3492
        SETP_LT_NP       P0, R0, R7, R4   # 0x3498
        MOV_P            R2, 0, R5, R0, R0   # 0x349c
        MOVI             R5, 127   # 0x34a0
        SETP_LT_NP       P0, R0, R5, R4   # 0x34a4
        MOVI48           R5, 2139095040   # 0x34a8
        MOV_P            R2, 0, R5, R0, R0   # 0x34ae
        SETP_EQ_NP       P0, R0, R0, R5   # 0x34b2
        MOV_P            R2, 0, R13, R0, R0   # 0x34b6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x34ba
        MOV_P            R2, 1, R13, R0, R0   # 0x34be
        C_XOR            R3, R6   # 0x34c2
        MOVI48           R4, 2147483648   # 0x34c4
        C_AND            R3, R4   # 0x34ca
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x34cc
        MOV_P            R2, 1, R5, R0, R0   # 0x34d0
        SETP_EQ_NP       P1, R0, R1, R5   # 0x34d4
        MOV_P            R2, 1, R5, R0, R0   # 0x34d8
        OR               R6, R2, R3, R0   # 0x34dc
        SEL              R2, 0, R9, R6, R0   # 0x34e0
        MOV_P            R6, 1, R2, R0, R0   # 0x34e4
        OR               R2, R1, R0, R0   # 0x34e8
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x34ec
        SETP_LT_U_NP     P1, R0, R5, R0   # 0x34f0
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x34f4
        MOV_P            R6, 2, R9, R0, R0   # 0x34f8
        MOV_P            R6, 1, R9, R0, R0   # 0x34fc
        MOV_P            R6, 0, R9, R0, R0   # 0x3500
        MOVI             R12, 0   # 0x3504
        LD_LOCAL         R2, 96   # 0x3508
        LD_LOCAL         R7, 100   # 0x350c
        LD_LOCAL         R8, 104   # 0x3510
        BRA              L37dc   # 0x3514
L3518:  MOVI48           R0, 953267991   # 0x3518
        FFMA_F0          R1, R3, R0, R8   # 0x351e
        ST_LOCAL         R1, 24   # 0x3522
        LD_LOCAL         R1, 56   # 0x3526
        FFMA_ACC_F0      R1, R7, R0   # 0x352a
        ST_LOCAL         R1, 28   # 0x352c
        LD_LOCAL         R1, 52   # 0x3530
        LD_LOCAL         R2, 36   # 0x3534
        FFMA_F0          R0, R2, R0, R1   # 0x3538
        ST_LOCAL         R0, 32   # 0x353c
        MOVI             R9, 4   # 0x3540
        LD_LOCAL         R3, 124   # 0x3544
        LD_LOCAL         R4, 128   # 0x3548
        LD_LOCAL         R5, 132   # 0x354c
        MOVI48           R10, 8388608   # 0x3550
        LD_LOCAL         R1, 44   # 0x3556
        LD_LOCAL         R11, 72   # 0x355a
        LD_LOCAL         R2, 96   # 0x355e
        LD_LOCAL         R7, 100   # 0x3562
        LD_LOCAL         R8, 104   # 0x3566
        BRA              L382a   # 0x356a
L356e:  MOVI48           R1, 3100751639   # 0x356e
        LD_LOCAL         R5, 48   # 0x3574
        LD_LOCAL         R7, 64   # 0x3578
        FFMA_ACC_F0      R5, R7, R1   # 0x357c
        ST_LOCAL         R5, 24   # 0x357e
        LD_LOCAL         R5, 56   # 0x3582
        LD_LOCAL         R7, 60   # 0x3586
        FFMA_ACC_F0      R5, R7, R1   # 0x358a
        ST_LOCAL         R5, 28   # 0x358c
        LD_LOCAL         R5, 52   # 0x3590
        LD_LOCAL         R7, 36   # 0x3594
        FFMA_F0          R1, R7, R1, R5   # 0x3598
        ST_LOCAL         R1, 32   # 0x359c
        FSUB             R0, R9, R6, R0   # 0x35a0
        ST_LOCAL         R0, 16   # 0x35a4
        FABS_F0          R6, R0, R0, R0   # 0x35a8
        MOVI48           R5, 1266679808   # 0x35ac
        C_FMUL           R6, R5   # 0x35b2
        AND              R1, R0, R10, R0   # 0x35b4
        MOVI48           R0, 8388608   # 0x35b8
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x35be
        MOVI48           R2, 8388608   # 0x35c2
        ST_PRED_LOCAL    1, 228   # 0x35c8
        SEL              R8, 0, R6, R1, R0   # 0x35cc
        MOVI48           R0, 8388607   # 0x35d0
        AND              R6, R8, R0, R0   # 0x35d6
        OR               R11, R6, R9, R0   # 0x35da
        RCP_F32          R6, R11, R0, R0   # 0x35de
        FNEG_F0          R7, R11, R0, R0   # 0x35e2
        MOVI48           R13, 1065353216   # 0x35e6
        FFMA_F0          R9, R7, R6, R13   # 0x35ec
        FFMA_F0          R9, R6, R9, R6   # 0x35f0
        FSUB             R6, R13, R3, R0   # 0x35f4
        MOVI48           R14, 8388607   # 0x35f8
        MOVI48           R0, 2147483647   # 0x35fe
        FABS_F0          R10, R6, R0, R0   # 0x3604
        C_FMUL           R10, R5   # 0x3608
        FFMA_F0          R3, R7, R9, R13   # 0x360a
        FFMA_F0          R12, R9, R3, R9   # 0x360e
        AND              R3, R6, R0, R0   # 0x3612
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3616
        SEL              R10, 1, R10, R3, R0   # 0x361a
        AND              R9, R10, R14, R0   # 0x361e
        C_OR             R9, R13   # 0x3622
        MOVI48           R0, 1056964608   # 0x3624
        FMUL             R13, R9, R12, R0   # 0x362a
        FFMA_F0          R14, R7, R13, R9   # 0x362e
        FFMA_F0          R12, R14, R12, R13   # 0x3632
        ADDI             R13, R12, -1   # 0x3636
        FSUB             R14, R12, R13, R0   # 0x363a
        C_FMUL           R14, R0   # 0x363e
        MOVI48           R2, 1056964608   # 0x3640
        FFMA_F0          R0, R7, R12, R9   # 0x3646
        FFMA_F0          R11, R11, R14, R0   # 0x364a
        ANDI             R14, R12, 1   # 0x364e
        SETP_NE_NPI      P2, R0, R14, 0   # 0x3652
        SEL              R14, 2, R13, R12, R0   # 0x3656
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x365a
        SEL              R5, 0, R14, R12, R0   # 0x365e
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x3662
        MOV_P            R5, 0, R13, R0, R0   # 0x3666
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x366a
        SEL              R5, 0, R5, R12, R0   # 0x366e
        ADDI             R11, R12, 1   # 0x3672
        FSUB             R12, R11, R12, R0   # 0x3676
        C_FMUL           R12, R2   # 0x367a
        SEL              R13, 2, R11, R5, R0   # 0x367c
        FFMA_F0          R12, R7, R12, R0   # 0x3680
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x3684
        SEL              R13, 0, R13, R5, R0   # 0x3688
        MOVI             R14, 0   # 0x368c
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x3690
        MOV_P            R13, 0, R11, R0, R0   # 0x3694
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x3698
        MOV_P            R5, 0, R13, R0, R0   # 0x369c
        SHRI             R0, R8, 23   # 0x36a0
        MOVI             R11, 24   # 0x36a4
        LD_PRED_LOCAL    1, 228   # 0x36a8
        SEL              R8, 0, R11, R14, R0   # 0x36ac
        SUB              R0, R8, R0, R0   # 0x36b0
        SHRI             R8, R10, 23   # 0x36b4
        SEL              R10, 1, R11, R14, R0   # 0x36b8
        C_SUB            R8, R10   # 0x36bc
        C_ADD            R0, R8   # 0x36be
        SHRI             R8, R5, 23   # 0x36c0
        C_ADD            R0, R8   # 0x36c4
        MOVI             R12, 1   # 0x36c6
        SUB              R8, R12, R0, R0   # 0x36ca
        SETP_LT_NP       P0, R0, R11, R8   # 0x36ce
        ST_PRED_LOCAL    1, 228   # 0x36d2
        MOV_P            R8, 0, R11, R0, R0   # 0x36d6
        FFMA_ACC_F0      R9, R7, R5   # 0x36da
        MOVI48           R7, 8388607   # 0x36dc
        C_AND            R5, R7   # 0x36e2
        ADDI             R7, R8, -1   # 0x36e4
        SHL              R7, R12, R7, R0   # 0x36e8
        SHL              R10, R12, R8, R0   # 0x36ec
        ADDI             R10, R10, -1   # 0x36f0
        MOVI48           R2, 8388608   # 0x36f4
        OR               R11, R5, R2, R0   # 0x36fa
        C_AND            R10, R11   # 0x36fe
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x3700
        ST_PRED_LOCAL    1, 232   # 0x3704
        SETP_EQ_NP       P0, R0, R10, R7   # 0x3708
        ST_PRED_LOCAL    1, 236   # 0x370c
        MOVI48           R10, 2147483647   # 0x3710
        SHR              R7, R11, R8, R0   # 0x3716
        ANDI             R8, R7, 1   # 0x371a
        SETP_NE_NPI      P0, R0, R8, 0   # 0x371e
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x3722
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x3726
        PAND             P0, 2, 0   # 0x372a
        POR              P0, 1, 0   # 0x372c
        LD_PRED_LOCAL    2, 232   # 0x372e
        PAND             P0, 1, 0   # 0x3732
        ADDI             R0, R0, -127   # 0x3734
        SHLI             R8, R0, 23   # 0x3738
        C_OR             R5, R8   # 0x373c
        LD_PRED_LOCAL    2, 228   # 0x373e
        POR              P0, 1, 0   # 0x3742
        MOVI48           R2, 1065353216   # 0x3744
        C_ADD            R5, R2   # 0x374a
        ADDI_P           R7, 0, R7, 1   # 0x374c
        LD_PRED_LOCAL    1, 228   # 0x3750
        MOV_P            R7, 0, R14, R0, R0   # 0x3754
        MOVI48           R2, 4294967169   # 0x3758
        SETP_LT_NP       P0, R0, R2, R0   # 0x375e
        MOV_P            R7, 0, R5, R0, R0   # 0x3762
        MOVI             R2, 127   # 0x3766
        SETP_LT_NP       P0, R0, R2, R0   # 0x376a
        MOVI48           R8, 2139095040   # 0x376e
        MOV_P            R7, 0, R8, R0, R0   # 0x3774
        SETP_EQ_NP       P0, R0, R1, R8   # 0x3778
        MOV_P            R7, 0, R14, R0, R0   # 0x377c
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x3780
        MOV_P            R7, 1, R14, R0, R0   # 0x3784
        LD_LOCAL         R0, 16   # 0x3788
        C_XOR            R0, R6   # 0x378c
        MOVI48           R2, 2147483648   # 0x378e
        C_AND            R0, R2   # 0x3794
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3796
        MOV_P            R7, 1, R8, R0, R0   # 0x379a
        SETP_EQ_NP       P1, R0, R3, R8   # 0x379e
        MOV_P            R7, 1, R8, R0, R0   # 0x37a2
        OR               R6, R7, R0, R0   # 0x37a6
        SEL              R0, 0, R10, R6, R0   # 0x37aa
        MOV_P            R6, 1, R0, R0, R0   # 0x37ae
        OR               R0, R3, R1, R0   # 0x37b2
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x37b6
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x37ba
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x37be
        MOV_P            R6, 2, R10, R0, R0   # 0x37c2
        MOV_P            R6, 1, R10, R0, R0   # 0x37c6
        MOV_P            R6, 0, R10, R0, R0   # 0x37ca
        LD_LOCAL         R8, 40   # 0x37ce
        LD_LOCAL         R7, 20   # 0x37d2
        C_MOV            R2, R4   # 0x37d6
        MOVI             R12, 0   # 0x37d8
L37dc:  LD_LOCAL         R0, 156   # 0x37dc
        C_FMUL           R0, R6   # 0x37e0
        ST_LOCAL         R0, 156   # 0x37e2
        LD_LOCAL         R0, 152   # 0x37e6
        C_FMUL           R0, R6   # 0x37ea
        ST_LOCAL         R0, 152   # 0x37ec
        LD_LOCAL         R0, 148   # 0x37f0
        C_FMUL           R0, R6   # 0x37f4
        ST_LOCAL         R0, 148   # 0x37f6
        MOVI             R9, 0   # 0x37fa
        MOVI48           R13, 1266679808   # 0x37fe
        MOVI48           R10, 8388608   # 0x3804
        LD_LOCAL         R3, 124   # 0x380a
        LD_LOCAL         R4, 128   # 0x380e
        LD_LOCAL         R5, 132   # 0x3812
        LD_LOCAL         R0, 88   # 0x3816
        LD_LOCAL         R0, 92   # 0x381a
        LD_LOCAL         R0, 80   # 0x381e
        LD_LOCAL         R1, 44   # 0x3822
        LD_LOCAL         R11, 72   # 0x3826
L382a:  LD_LOCAL         R0, 76   # 0x382a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x382e
        BRA_PRED         0, L383a   # 0x3832
        MOVI             R9, 0   # 0x3836
L383a:  ST_LOCAL         R8, 16   # 0x383a
        ST_LOCAL         R7, 40   # 0x383e
        C_MOV            R7, R2   # 0x3842
L3844:  LD_LOCAL         R0, 12   # 0x3844
        LD_LOCAL         R8, 92   # 0x3848
        LD_LOCAL         R2, 88   # 0x384c
L3850:  LD_LOCAL         R6, 80   # 0x3850
        ST_LOCAL         R6, 80   # 0x3854
        ST_LOCAL         R8, 92   # 0x3858
        ST_LOCAL         R2, 88   # 0x385c
        C_FADD           R5, R11   # 0x3860
        C_FADD           R4, R0   # 0x3862
        C_FADD           R3, R1   # 0x3864
        ORI              R0, R9, 4   # 0x3866
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x386a
        BRA_PRED         4, L3884   # 0x386e
        LD_LOCAL         R0, 116   # 0x3872
        C_ADDI           R0, 1   # 0x3876
        ST_LOCAL         R0, 116   # 0x3878
        SETP_NE_NPI      P0, R0, R0, 8   # 0x387c
        BRA_PRED         0, L0916   # 0x3880
L3884:  MOVI             R0, 2   # 0x3884
        LD_GLOBAL        R0, R0, 36   # 0x3888
        MOVI             R1, 12   # 0x388c
        LD_LOCAL         R2, 176   # 0x3890
        MAD_ACC          R0, R2, R1   # 0x3894
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3896
        C_FADD           R5, R1   # 0x389a
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x389c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x38a0
        C_FADD           R4, R1   # 0x38a4
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x38a6
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x38aa
        C_FADD           R3, R1   # 0x38ae
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x38b0
        LD_LOCAL         R7, 172   # 0x38b4
        LD_LOCAL         R0, 192   # 0x38b8
        C_ADD            R7, R0   # 0x38bc
        LD_LOCAL         R0, 184   # 0x38be
        SETP_LT_NP       P0, R0, R7, R0   # 0x38c2
        LD_LOCAL         R4, 188   # 0x38c6
        MOVI             R8, 1   # 0x38ca
        BRA_PRED         0, L00e4   # 0x38ce
L38d2:  LD_LOCAL         R0, 220   # 0x38d2
        SETP_LT_NPI      P0, R0, R0, 2   # 0x38d6
        BRA_PRED         0, L716e   # 0x38da
        LD_LOCAL         R2, 224   # 0x38de
        SRAI             R0, R2, 5   # 0x38e2
        ST_LOCAL         R0, 216   # 0x38e6
        LD_LOCAL         R0, 196   # 0x38ea
        C_SRAI           R0, 5   # 0x38ee
        ST_LOCAL         R0, 196   # 0x38f0
        LD_LOCAL         R1, 208   # 0x38f4
        SRAI             R0, R1, 31   # 0x38f8
        SHRI             R0, R0, 30   # 0x38fc
        C_ADD            R0, R1   # 0x3900
        CVT_F32_S32      R1, R1, R0, R0   # 0x3902
        ST_LOCAL         R1, 168   # 0x3906
        SRAI             R1, R4, 31   # 0x390a
        SHRI             R1, R1, 29   # 0x390e
        ADD              R3, R4, R1, R0   # 0x3912
        CVT_F32_S32      R1, R4, R0, R0   # 0x3916
        ST_LOCAL         R1, 172   # 0x391a
        ANDI             R1, R2, 7   # 0x391e
        ST_LOCAL         R1, 204   # 0x3922
        SHRI             R1, R2, 3   # 0x3926
        C_ANDI           R1, 3   # 0x392a
        ST_LOCAL         R1, 208   # 0x392c
        C_SRAI           R3, 3   # 0x3930
        C_SRAI           R0, 2   # 0x3932
        ST_LOCAL         R3, 200   # 0x3934
        C_MUL_LO         R0, R3   # 0x3938
        ST_LOCAL         R0, 184   # 0x393a
        MOVI48           R13, 1266679808   # 0x393e
        MOVI48           R11, 2147483647   # 0x3944
        MOVI48           R14, 8388607   # 0x394a
        MOVI48           R8, 1065353216   # 0x3950
        MOVI48           R10, 864026624   # 0x3956
        MOVI             R0, 1   # 0x395c
        ST_LOCAL         R0, 212   # 0x3960
        LD_LOCAL         R2, 84   # 0x3964
L3968:  ST_LOCAL         R2, 84   # 0x3968
        LD_LOCAL         R0, 216   # 0x396c
        LD_LOCAL         R1, 184   # 0x3970
        SETP_LE_NP       P0, R0, R1, R0   # 0x3974
        MOVI             R0, 0   # 0x3978
        ST_LOCAL         R0, 44   # 0x397c
        BRA_PRED         0, L714a   # 0x3980
        MOVI             R0, 6271   # 0x3984
        LD_LOCAL         R1, 212   # 0x3988
        C_MUL_LO         R0, R1   # 0x398c
        C_ADDI           R0, 1   # 0x398e
        ST_LOCAL         R0, 192   # 0x3990
        LD_LOCAL         R7, 216   # 0x3994
        MOVI             R0, 0   # 0x3998
        ST_LOCAL         R0, 44   # 0x399c
L39a0:  LD_LOCAL         R5, 200   # 0x39a0
        SRAI             R0, R5, 31   # 0x39a4
        XOR              R1, R5, R0, R0   # 0x39a8
        SUB              R0, R1, R0, R0   # 0x39ac
        SRAI             R1, R7, 31   # 0x39b0
        XOR              R2, R7, R1, R0   # 0x39b4
        C_SUB            R2, R1   # 0x39b8
        RCP_U32          R1, R0, R0, R0   # 0x39ba
        MUL_LO           R3, R1, R0, R0   # 0x39be
        C_NEG            R3, R3   # 0x39c2
        MUL_HI_U         R3, R1, R3, R0   # 0x39c4
        C_ADD            R1, R3   # 0x39c8
        MUL_HI_U         R1, R2, R1, R0   # 0x39ca
        MUL_LO           R3, R1, R0, R0   # 0x39ce
        C_SUB            R2, R3   # 0x39d2
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x39d4
        ADDI             R3, R1, 1   # 0x39d8
        MOV_P            R1, 0, R3, R0, R0   # 0x39dc
        SUB              R3, R2, R0, R0   # 0x39e0
        MOV_P            R2, 0, R3, R0, R0   # 0x39e4
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x39e8
        ADDI             R0, R1, 1   # 0x39ec
        MOV_P            R1, 0, R0, R0, R0   # 0x39f0
        XOR              R0, R7, R5, R0   # 0x39f4
        SETP_LT_NPI      P0, R0, R0, 0   # 0x39f8
        C_NEG            R0, R1   # 0x39fc
        MOV_P            R1, 0, R0, R0, R0   # 0x39fe
        LD_LOCAL         R2, 168   # 0x3a02
        FABS_F0          R0, R2, R0, R0   # 0x3a06
        C_FMUL           R0, R13   # 0x3a0a
        AND              R3, R2, R11, R0   # 0x3a0c
        ST_LOCAL         R3, 12   # 0x3a10
        MOVI48           R2, 8388608   # 0x3a14
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x3a1a
        ST_PRED_LOCAL    1, 228   # 0x3a1e
        SEL              R0, 0, R0, R3, R0   # 0x3a22
        ST_LOCAL         R0, 32   # 0x3a26
        C_AND            R0, R14   # 0x3a2a
        OR               R14, R0, R8, R0   # 0x3a2c
        RCP_F32          R0, R14, R0, R0   # 0x3a30
        FNEG_F0          R6, R14, R0, R0   # 0x3a34
        MOVI48           R3, 1065353216   # 0x3a38
        FFMA_F0          R2, R6, R0, R3   # 0x3a3e
        FFMA_ACC_F0      R0, R0, R2   # 0x3a42
        FFMA_F0          R2, R6, R0, R3   # 0x3a44
        FFMA_ACC_F0      R0, R0, R2   # 0x3a48
        SHLI             R2, R1, 2   # 0x3a4a
        LD_LOCAL         R3, 208   # 0x3a4e
        C_OR             R2, R3   # 0x3a52
        C_MUL_LO         R1, R5   # 0x3a54
        ST_LOCAL         R7, 176   # 0x3a56
        SUB              R1, R7, R1, R0   # 0x3a5a
        C_SHLI           R1, 3   # 0x3a5e
        LD_LOCAL         R3, 204   # 0x3a60
        C_OR             R3, R1   # 0x3a64
        MADLO            R5, R2, R4, R3   # 0x3a66
        MOVI             R1, 9781   # 0x3a6a
        LD_LOCAL         R4, 192   # 0x3a6e
        ST_LOCAL         R5, 180   # 0x3a72
        MADLO            R1, R5, R1, R4   # 0x3a76
        SHRI             R4, R1, 16   # 0x3a7a
        C_XOR            R1, R4   # 0x3a7e
        XORI             R1, R1, 61   # 0x3a80
        MULI             R1, R1, 9   # 0x3a84
        SHRI             R4, R1, 4   # 0x3a88
        C_XOR            R1, R4   # 0x3a8c
        MOVI48           R4, 668265261   # 0x3a8e
        C_MUL_LO         R1, R4   # 0x3a94
        SHRI             R4, R1, 15   # 0x3a96
        C_XOR            R1, R4   # 0x3a9a
        MOVI             R5, 1   # 0x3a9c
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x3aa0
        SEL              R1, 0, R1, R5, R0   # 0x3aa4
        SHLI             R4, R1, 13   # 0x3aa8
        C_XOR            R1, R4   # 0x3aac
        SHRI             R4, R1, 17   # 0x3aae
        C_XOR            R1, R4   # 0x3ab2
        SHLI             R4, R1, 5   # 0x3ab4
        XOR              R9, R4, R1, R0   # 0x3ab8
        SHLI             R1, R9, 13   # 0x3abc
        C_XOR            R1, R9   # 0x3ac0
        SHRI             R4, R1, 17   # 0x3ac2
        C_XOR            R1, R4   # 0x3ac6
        SHLI             R4, R1, 5   # 0x3ac8
        C_XOR            R4, R1   # 0x3acc
        CVT_F32_S32      R1, R2, R0, R0   # 0x3ace
        ST_LOCAL         R4, 164   # 0x3ad2
        SHRI             R2, R4, 8   # 0x3ad6
        CVT_F32_U32      R7, R2, R0, R0   # 0x3ada
        C_FMUL           R7, R10   # 0x3ade
        C_FADD           R7, R1   # 0x3ae0
        FABS_F0          R1, R7, R0, R0   # 0x3ae2
        C_FMUL           R1, R13   # 0x3ae6
        AND              R5, R7, R11, R0   # 0x3ae8
        ST_LOCAL         R5, 20   # 0x3aec
        MOVI48           R4, 8388608   # 0x3af0
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x3af6
        ST_PRED_LOCAL    1, 240   # 0x3afa
        SEL              R2, 0, R1, R5, R0   # 0x3afe
        ST_LOCAL         R2, 48   # 0x3b02
        MOVI48           R1, 8388607   # 0x3b06
        C_AND            R1, R2   # 0x3b0c
        OR               R12, R1, R8, R0   # 0x3b0e
        FMUL             R1, R12, R0, R0   # 0x3b12
        FFMA_F0          R2, R6, R1, R12   # 0x3b16
        FFMA_F0          R5, R2, R0, R1   # 0x3b1a
        LD_LOCAL         R1, 172   # 0x3b1e
        FABS_F0          R0, R1, R0, R0   # 0x3b22
        C_FMUL           R0, R13   # 0x3b26
        C_AND            R1, R11   # 0x3b28
        ST_LOCAL         R1, 16   # 0x3b2a
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x3b2e
        ST_PRED_LOCAL    1, 232   # 0x3b32
        SEL              R1, 0, R0, R1, R0   # 0x3b36
        ST_LOCAL         R1, 36   # 0x3b3a
        MOVI48           R0, 8388607   # 0x3b3e
        C_AND            R0, R1   # 0x3b44
        OR               R2, R0, R8, R0   # 0x3b46
        RCP_F32          R0, R2, R0, R0   # 0x3b4a
        FNEG_F0          R8, R2, R0, R0   # 0x3b4e
        MOVI48           R1, 1065353216   # 0x3b52
        FFMA_F0          R4, R8, R0, R1   # 0x3b58
        FFMA_ACC_F0      R0, R0, R4   # 0x3b5c
        FFMA_F0          R4, R8, R0, R1   # 0x3b5e
        FFMA_ACC_F0      R0, R0, R4   # 0x3b62
        C_SHRI           R9, 8   # 0x3b64
        CVT_F32_U32      R4, R9, R0, R0   # 0x3b66
        C_FMUL           R4, R10   # 0x3b6a
        CVT_F32_S32      R1, R3, R0, R0   # 0x3b6c
        C_FADD           R1, R4   # 0x3b70
        ST_LOCAL         R1, 28   # 0x3b72
        FABS_F0          R3, R1, R0, R0   # 0x3b76
        C_FMUL           R3, R13   # 0x3b7a
        C_AND            R1, R11   # 0x3b7c
        ST_LOCAL         R1, 24   # 0x3b7e
        MOVI48           R4, 8388608   # 0x3b82
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x3b88
        ST_PRED_LOCAL    1, 236   # 0x3b8c
        SEL              R3, 0, R3, R1, R0   # 0x3b90
        ST_LOCAL         R3, 40   # 0x3b94
        MOVI48           R1, 8388607   # 0x3b98
        C_AND            R3, R1   # 0x3b9e
        MOVI48           R1, 1065353216   # 0x3ba0
        OR               R10, R3, R1, R0   # 0x3ba6
        FMUL             R3, R10, R0, R0   # 0x3baa
        FFMA_F0          R4, R8, R3, R10   # 0x3bae
        FFMA_F0          R0, R4, R0, R3   # 0x3bb2
        ADDI             R3, R5, -1   # 0x3bb6
        FSUB             R1, R5, R3, R0   # 0x3bba
        MOVI48           R9, 1056964608   # 0x3bbe
        C_FMUL           R1, R9   # 0x3bc4
        FFMA_F0          R4, R6, R5, R12   # 0x3bc6
        FFMA_F0          R1, R14, R1, R4   # 0x3bca
        ANDI             R14, R5, 1   # 0x3bce
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3bd2
        SEL              R14, 1, R3, R5, R0   # 0x3bd6
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3bda
        SEL              R13, 0, R14, R5, R0   # 0x3bde
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3be2
        MOV_P            R13, 0, R3, R0, R0   # 0x3be6
        ADDI             R1, R0, -1   # 0x3bea
        FSUB             R14, R0, R1, R0   # 0x3bee
        C_FMUL           R14, R9   # 0x3bf2
        FFMA_F0          R3, R8, R0, R10   # 0x3bf4
        FFMA_F0          R2, R2, R14, R3   # 0x3bf8
        ANDI             R14, R0, 1   # 0x3bfc
        SETP_NE_NPI      P0, R0, R14, 0   # 0x3c00
        SEL              R14, 0, R1, R0, R0   # 0x3c04
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3c08
        SEL              R11, 2, R14, R0, R0   # 0x3c0c
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3c10
        MOV_P            R11, 2, R1, R0, R0   # 0x3c14
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3c18
        SEL              R2, 2, R13, R5, R0   # 0x3c1c
        ADDI             R1, R5, 1   # 0x3c20
        FSUB             R5, R1, R5, R0   # 0x3c24
        SEL              R13, 1, R1, R2, R0   # 0x3c28
        C_FMUL           R5, R9   # 0x3c2c
        FFMA_F0          R5, R6, R5, R4   # 0x3c2e
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3c32
        SEL              R13, 1, R13, R2, R0   # 0x3c36
        MOVI             R14, 0   # 0x3c3a
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x3c3e
        MOV_P            R13, 1, R1, R0, R0   # 0x3c42
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x3c46
        SEL              R14, 1, R11, R0, R0   # 0x3c4a
        ADDI             R1, R0, 1   # 0x3c4e
        FSUB             R0, R1, R0, R0   # 0x3c52
        SEL              R5, 0, R1, R14, R0   # 0x3c56
        C_FMUL           R0, R9   # 0x3c5a
        FFMA_F0          R0, R8, R0, R3   # 0x3c5c
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3c60
        SEL              R5, 0, R5, R14, R0   # 0x3c64
        MOVI             R11, 0   # 0x3c68
        SETP_LT_F_NP     P0, R0, R11, R0   # 0x3c6c
        MOV_P            R5, 0, R1, R0, R0   # 0x3c70
        SETP_LT_F_NP     P0, R0, R11, R4   # 0x3c74
        MOV_P            R2, 0, R13, R0, R0   # 0x3c78
        MOVI48           R13, 1266679808   # 0x3c7c
        SETP_LT_F_NP     P0, R0, R11, R3   # 0x3c82
        MOV_P            R14, 0, R5, R0, R0   # 0x3c86
        LD_LOCAL         R0, 32   # 0x3c8a
        SHRI             R0, R0, 23   # 0x3c8e
        MOVI             R5, 24   # 0x3c92
        LD_PRED_LOCAL    1, 228   # 0x3c96
        SEL              R1, 0, R5, R11, R0   # 0x3c9a
        SUB              R0, R1, R0, R0   # 0x3c9e
        LD_LOCAL         R1, 48   # 0x3ca2
        SHRI             R1, R1, 23   # 0x3ca6
        LD_PRED_LOCAL    1, 240   # 0x3caa
        SEL              R3, 0, R5, R11, R0   # 0x3cae
        MOVI             R9, 0   # 0x3cb2
        C_SUB            R1, R3   # 0x3cb6
        C_ADD            R0, R1   # 0x3cb8
        SHRI             R1, R2, 23   # 0x3cba
        C_ADD            R0, R1   # 0x3cbe
        FFMA_F0          R1, R6, R2, R12   # 0x3cc0
        MOVI             R6, 1   # 0x3cc4
        SUB              R3, R6, R0, R0   # 0x3cc8
        SETP_LT_NP       P0, R0, R5, R3   # 0x3ccc
        ST_PRED_LOCAL    1, 228   # 0x3cd0
        MOV_P            R3, 0, R5, R0, R0   # 0x3cd4
        ADDI             R4, R3, -1   # 0x3cd8
        SHL              R4, R6, R4, R0   # 0x3cdc
        SHL              R5, R6, R3, R0   # 0x3ce0
        ADDI             R5, R5, -1   # 0x3ce4
        MOVI48           R6, 8388607   # 0x3ce8
        C_AND            R2, R6   # 0x3cee
        MOVI48           R6, 8388608   # 0x3cf0
        C_OR             R6, R2   # 0x3cf6
        C_AND            R5, R6   # 0x3cf8
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3cfa
        ST_PRED_LOCAL    1, 240   # 0x3cfe
        MOVI48           R11, 2147483647   # 0x3d02
        SETP_EQ_NP       P2, R0, R5, R4   # 0x3d08
        C_SHR            R6, R3   # 0x3d0c
        ANDI             R3, R6, 1   # 0x3d0e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3d12
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3d16
        PAND             P0, 1, 0   # 0x3d1a
        SETP_LT_F_NP     P1, R0, R9, R1   # 0x3d1c
        POR              P0, 1, 0   # 0x3d20
        PAND             P0, 2, 0   # 0x3d22
        ADDI             R12, R0, -127   # 0x3d24
        SHLI             R0, R12, 23   # 0x3d28
        C_OR             R0, R2   # 0x3d2c
        LD_PRED_LOCAL    2, 236   # 0x3d2e
        POR              P0, 1, 0   # 0x3d32
        ADDI_P           R6, 0, R6, 1   # 0x3d34
        LD_PRED_LOCAL    1, 228   # 0x3d38
        MOV_P            R6, 0, R9, R0, R0   # 0x3d3c
        MOVI48           R1, 1065353216   # 0x3d40
        C_ADD            R0, R1   # 0x3d46
        MOVI48           R1, 4294967169   # 0x3d48
        SETP_LT_NP       P0, R0, R1, R12   # 0x3d4e
        MOV_P            R6, 0, R0, R0, R0   # 0x3d52
        LD_LOCAL         R0, 36   # 0x3d56
        SHRI             R0, R0, 23   # 0x3d5a
        MOVI             R4, 24   # 0x3d5e
        LD_PRED_LOCAL    1, 232   # 0x3d62
        SEL              R1, 0, R4, R9, R0   # 0x3d66
        SUB              R0, R1, R0, R0   # 0x3d6a
        LD_LOCAL         R1, 40   # 0x3d6e
        SHRI             R1, R1, 23   # 0x3d72
        LD_PRED_LOCAL    1, 236   # 0x3d76
        SEL              R2, 0, R4, R9, R0   # 0x3d7a
        C_SUB            R1, R2   # 0x3d7e
        C_ADD            R0, R1   # 0x3d80
        SHRI             R1, R14, 23   # 0x3d82
        C_ADD            R1, R0   # 0x3d86
        FFMA_F0          R2, R8, R14, R10   # 0x3d88
        MOVI             R5, 1   # 0x3d8c
        SUB              R0, R5, R1, R0   # 0x3d90
        SETP_LT_NP       P0, R0, R4, R0   # 0x3d94
        ST_PRED_LOCAL    1, 228   # 0x3d98
        MOV_P            R0, 0, R4, R0, R0   # 0x3d9c
        ADDI             R3, R0, -1   # 0x3da0
        SHL              R3, R5, R3, R0   # 0x3da4
        SHL              R4, R5, R0, R0   # 0x3da8
        ADDI             R4, R4, -1   # 0x3dac
        MOVI48           R5, 8388607   # 0x3db0
        C_AND            R5, R14   # 0x3db6
        MOVI48           R14, 8388607   # 0x3db8
        MOVI48           R8, 8388608   # 0x3dbe
        C_OR             R8, R5   # 0x3dc4
        C_AND            R4, R8   # 0x3dc6
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3dc8
        ST_PRED_LOCAL    1, 232   # 0x3dcc
        SETP_EQ_NP       P2, R0, R4, R3   # 0x3dd0
        SHR              R0, R8, R0, R0   # 0x3dd4
        ANDI             R3, R0, 1   # 0x3dd8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3ddc
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x3de0
        PAND             P0, 1, 0   # 0x3de4
        SETP_LT_F_NP     P1, R0, R9, R2   # 0x3de6
        POR              P0, 1, 0   # 0x3dea
        PAND             P0, 2, 0   # 0x3dec
        ADDI             R1, R1, -127   # 0x3dee
        SHLI             R2, R1, 23   # 0x3df2
        C_OR             R2, R5   # 0x3df6
        LD_PRED_LOCAL    2, 228   # 0x3df8
        POR              P0, 1, 0   # 0x3dfc
        ADDI_P           R0, 0, R0, 1   # 0x3dfe
        LD_PRED_LOCAL    1, 228   # 0x3e02
        MOV_P            R0, 0, R9, R0, R0   # 0x3e06
        MOVI48           R3, 1065353216   # 0x3e0a
        C_ADD            R2, R3   # 0x3e10
        MOVI48           R3, 4294967169   # 0x3e12
        SETP_LT_NP       P0, R0, R3, R1   # 0x3e18
        MOV_P            R0, 0, R2, R0, R0   # 0x3e1c
        LD_LOCAL         R2, 168   # 0x3e20
        C_XOR            R2, R7   # 0x3e24
        MOVI             R3, 127   # 0x3e26
        SETP_LT_NP       P0, R0, R3, R12   # 0x3e2a
        MOVI             R7, 127   # 0x3e2e
        MOVI48           R12, 2139095040   # 0x3e32
        MOV_P            R6, 0, R12, R0, R0   # 0x3e38
        LD_LOCAL         R5, 12   # 0x3e3c
        SETP_EQ_NP       P0, R0, R5, R12   # 0x3e40
        MOV_P            R6, 0, R9, R0, R0   # 0x3e44
        LD_LOCAL         R4, 20   # 0x3e48
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x3e4c
        MOV_P            R6, 1, R9, R0, R0   # 0x3e50
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3e54
        MOV_P            R6, 1, R12, R0, R0   # 0x3e58
        MOVI48           R3, 2147483648   # 0x3e5c
        C_AND            R2, R3   # 0x3e62
        MOVI48           R8, 2147483648   # 0x3e64
        SETP_EQ_NP       P1, R0, R4, R12   # 0x3e6a
        C_MOV            R3, R4   # 0x3e6e
        MOV_P            R6, 1, R12, R0, R0   # 0x3e70
        OR               R4, R6, R2, R0   # 0x3e74
        SEL              R2, 0, R11, R4, R0   # 0x3e78
        MOV_P            R4, 1, R2, R0, R0   # 0x3e7c
        LD_LOCAL         R2, 172   # 0x3e80
        LD_LOCAL         R6, 28   # 0x3e84
        C_XOR            R2, R6   # 0x3e88
        SETP_LT_NP       P0, R0, R7, R1   # 0x3e8a
        MOV_P            R0, 0, R12, R0, R0   # 0x3e8e
        LD_LOCAL         R6, 16   # 0x3e92
        SETP_EQ_NP       P0, R0, R6, R12   # 0x3e96
        MOV_P            R0, 0, R9, R0, R0   # 0x3e9a
        LD_LOCAL         R7, 24   # 0x3e9e
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3ea2
        MOV_P            R0, 1, R9, R0, R0   # 0x3ea6
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x3eaa
        MOV_P            R0, 1, R12, R0, R0   # 0x3eae
        AND              R1, R2, R8, R0   # 0x3eb2
        SETP_EQ_NP       P1, R0, R7, R12   # 0x3eb6
        MOV_P            R0, 1, R12, R0, R0   # 0x3eba
        OR               R10, R0, R1, R0   # 0x3ebe
        SEL              R0, 0, R11, R10, R0   # 0x3ec2
        MOV_P            R10, 1, R0, R0, R0   # 0x3ec6
        OR               R0, R3, R5, R0   # 0x3eca
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3ece
        MOV_P            R4, 0, R11, R0, R0   # 0x3ed2
        OR               R0, R7, R6, R0   # 0x3ed6
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3eda
        MOV_P            R10, 0, R11, R0, R0   # 0x3ede
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3ee2
        MOV_P            R4, 0, R11, R0, R0   # 0x3ee6
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3eea
        MOV_P            R10, 0, R11, R0, R0   # 0x3eee
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3ef2
        MOV_P            R4, 0, R11, R0, R0   # 0x3ef6
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x3efa
        MOV_P            R10, 0, R11, R0, R0   # 0x3efe
        C_FADD           R10, R10   # 0x3f02
        MOVI48           R0, 3212836864   # 0x3f04
        C_FADD           R10, R0   # 0x3f0a
        C_FADD           R4, R4   # 0x3f0c
        MOVI48           R2, 1065353216   # 0x3f0e
        FSUB             R1, R2, R4, R0   # 0x3f14
        MOVI48           R0, 1056964608   # 0x3f18
        C_FMUL           R1, R0   # 0x3f1e
        ST_LOCAL         R1, 16   # 0x3f20
        C_FMUL           R10, R0   # 0x3f24
        MOVI48           R6, 1056964608   # 0x3f26
        FMUL             R0, R10, R10, R0   # 0x3f2c
        FFMA_F0          R1, R1, R1, R0   # 0x3f30
        C_FADD           R1, R2   # 0x3f34
        FMUL             R0, R1, R13, R0   # 0x3f36
        MOVI48           R7, 8388608   # 0x3f3a
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x3f40
        SEL              R0, 0, R0, R1, R0   # 0x3f44
        MOVI             R2, 24   # 0x3f48
        SEL              R2, 0, R2, R9, R0   # 0x3f4c
        SHRI             R3, R0, 23   # 0x3f50
        SUB              R2, R3, R2, R0   # 0x3f54
        C_AND            R0, R14   # 0x3f58
        ADDI             R2, R2, -127   # 0x3f5a
        ANDI             R3, R2, 1   # 0x3f5e
        SHLI             R3, R3, 23   # 0x3f62
        C_OR             R0, R3   # 0x3f66
        MOVI48           R3, 1065353216   # 0x3f68
        C_ADD            R0, R3   # 0x3f6e
        RSQRT_F32        R3, R0, R0, R0   # 0x3f70
        FMUL             R4, R0, R3, R0   # 0x3f74
        C_FMUL           R3, R6   # 0x3f78
        FNEG_F0          R5, R4, R0, R0   # 0x3f7a
        FFMA_F0          R5, R5, R3, R6   # 0x3f7e
        MOVI48           R9, 1056964608   # 0x3f82
        FFMA_ACC_F0      R4, R4, R5   # 0x3f88
        FNEG_F0          R6, R4, R0, R0   # 0x3f8a
        FFMA_ACC_F0      R0, R6, R4   # 0x3f8e
        FFMA_ACC_F0      R3, R3, R5   # 0x3f90
        FFMA_F0          R0, R0, R3, R4   # 0x3f92
        ANDI             R2, R2, 1022   # 0x3f96
        SHLI             R2, R2, 22   # 0x3f9a
        C_ADD            R0, R2   # 0x3f9e
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3fa0
        MOV_P            R0, 0, R1, R0, R0   # 0x3fa4
        AND              R2, R1, R11, R0   # 0x3fa8
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3fac
        MOV_P            R0, 0, R1, R0, R0   # 0x3fb0
        SETP_LT_NPI      P0, R0, R1, 0   # 0x3fb4
        SEL              R1, 0, R11, R0, R0   # 0x3fb8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3fbc
        MOV_P            R0, 0, R1, R0, R0   # 0x3fc0
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x3fc4
        MOV_P            R0, 0, R11, R0, R0   # 0x3fc8
        AND              R1, R0, R11, R0   # 0x3fcc
        FMUL             R2, R1, R13, R0   # 0x3fd0
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x3fd4
        SEL              R3, 0, R2, R1, R0   # 0x3fd8
        AND              R2, R3, R14, R0   # 0x3fdc
        MOVI48           R4, 1065353216   # 0x3fe0
        C_OR             R4, R2   # 0x3fe6
        RCP_F32          R5, R4, R0, R0   # 0x3fe8
        FNEG_F0          R2, R4, R0, R0   # 0x3fec
        MOVI48           R8, 1065353216   # 0x3ff0
        FFMA_F0          R6, R2, R5, R8   # 0x3ff6
        FFMA_ACC_F0      R5, R5, R6   # 0x3ffa
        FFMA_F0          R6, R2, R5, R8   # 0x3ffc
        FFMA_ACC_F0      R5, R5, R6   # 0x4000
        FFMA_F0          R6, R2, R5, R8   # 0x4002
        FFMA_ACC_F0      R5, R6, R5   # 0x4006
        ADDI             R6, R5, -1   # 0x4008
        FSUB             R7, R5, R6, R0   # 0x400c
        C_FMUL           R7, R9   # 0x4010
        FFMA_ACC_F0      R8, R2, R5   # 0x4012
        FFMA_F0          R4, R4, R7, R8   # 0x4014
        ANDI             R7, R5, 1   # 0x4018
        SETP_NE_NPI      P1, R0, R7, 0   # 0x401c
        SEL              R7, 1, R6, R5, R0   # 0x4020
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4024
        SEL              R7, 2, R7, R5, R0   # 0x4028
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x402c
        MOV_P            R7, 2, R6, R0, R0   # 0x4030
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x4034
        SEL              R4, 2, R7, R5, R0   # 0x4038
        ADDI             R6, R5, 1   # 0x403c
        FSUB             R5, R6, R5, R0   # 0x4040
        MOVI48           R7, 1056964608   # 0x4044
        C_FMUL           R5, R7   # 0x404a
        SEL              R7, 1, R6, R4, R0   # 0x404c
        FFMA_F0          R5, R2, R5, R8   # 0x4050
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x4054
        SEL              R7, 1, R7, R4, R0   # 0x4058
        MOVI             R9, 0   # 0x405c
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x4060
        MOV_P            R7, 1, R6, R0, R0   # 0x4064
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x4068
        MOV_P            R4, 1, R7, R0, R0   # 0x406c
        SHRI             R3, R3, 23   # 0x4070
        MOVI             R6, 24   # 0x4074
        SEL              R5, 0, R6, R9, R0   # 0x4078
        SUB              R3, R5, R3, R0   # 0x407c
        SHRI             R5, R4, 23   # 0x4080
        C_ADD            R5, R3   # 0x4084
        MOVI48           R3, 4294967170   # 0x4086
        C_SUB            R3, R5   # 0x408c
        SETP_LT_NP       P0, R0, R6, R3   # 0x408e
        ST_PRED_LOCAL    1, 228   # 0x4092
        MOVI             R6, 24   # 0x4096
        MOV_P            R3, 0, R6, R0, R0   # 0x409a
        ADDI             R6, R3, -1   # 0x409e
        MOVI             R7, 1   # 0x40a2
        SHL              R6, R7, R6, R0   # 0x40a6
        C_SHL            R7, R3   # 0x40aa
        AND              R8, R4, R14, R0   # 0x40ac
        MOVI48           R9, 8388608   # 0x40b0
        C_OR             R9, R8   # 0x40b6
        SHR              R3, R9, R3, R0   # 0x40b8
        ADDI             R7, R7, -1   # 0x40bc
        C_AND            R7, R9   # 0x40c0
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x40c2
        ST_PRED_LOCAL    1, 232   # 0x40c6
        SETP_EQ_NP       P2, R0, R7, R6   # 0x40ca
        SHLI             R6, R5, 23   # 0x40ce
        C_OR             R6, R8   # 0x40d2
        MOVI48           R8, 1065353216   # 0x40d4
        MOVI48           R7, 1065353216   # 0x40da
        ST_LOCAL         R7, 152   # 0x40e0
        FFMA_F0          R2, R2, R4, R7   # 0x40e4
        ANDI             R4, R3, 1   # 0x40e8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x40ec
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x40f0
        PAND             P0, 1, 0   # 0x40f4
        MOVI             R4, 0   # 0x40f6
        SETP_LT_F_NP     P1, R0, R4, R2   # 0x40fa
        POR              P0, 1, 0   # 0x40fe
        PAND             P0, 2, 0   # 0x4100
        ADD              R2, R6, R8, R0   # 0x4102
        LD_PRED_LOCAL    2, 228   # 0x4106
        POR              P0, 1, 0   # 0x410a
        ADDI_P           R3, 0, R3, 1   # 0x410c
        LD_PRED_LOCAL    1, 228   # 0x4110
        MOV_P            R3, 0, R4, R0, R0   # 0x4114
        MOVI             R6, 0   # 0x4118
        MOVI48           R4, 4294967169   # 0x411c
        SETP_LT_NP       P0, R0, R4, R5   # 0x4122
        MOV_P            R3, 0, R2, R0, R0   # 0x4126
        MOVI             R2, 127   # 0x412a
        SETP_LT_NP       P0, R0, R2, R5   # 0x412e
        MOV_P            R3, 0, R12, R0, R0   # 0x4132
        SETP_EQ_NP       P0, R0, R1, R12   # 0x4136
        MOV_P            R3, 0, R6, R0, R0   # 0x413a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x413e
        MOV_P            R3, 0, R12, R0, R0   # 0x4142
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x4146
        MOVI48           R1, 2147483648   # 0x414a
        C_AND            R0, R1   # 0x4150
        C_OR             R0, R3   # 0x4152
        MOV_P            R0, 0, R11, R0, R0   # 0x4154
        MOVI48           R1, 1080452710   # 0x4158
        ST_LOCAL         R1, 28   # 0x415e
        C_MOV            R1, R10   # 0x4162
        LD_LOCAL         R2, 16   # 0x4164
        C_FMUL           R2, R0   # 0x4168
        ST_LOCAL         R2, 16   # 0x416a
        C_FMUL           R1, R0   # 0x416e
        FNEG_F0          R0, R0, R0, R0   # 0x4170
        ST_LOCAL         R0, 20   # 0x4174
        MOVI             R3, 0   # 0x4178
        MOVI             R4, 0   # 0x417c
        MOVI             R5, 0   # 0x4180
        MOVI             R0, 0   # 0x4184
        ST_LOCAL         R0, 32   # 0x4188
        ST_LOCAL         R0, 36   # 0x418c
        MOVI48           R0, 1065353216   # 0x4190
        ST_LOCAL         R0, 156   # 0x4196
        ST_LOCAL         R0, 160   # 0x419a
        MOVI             R0, 0   # 0x419e
        ST_LOCAL         R0, 116   # 0x41a2
L41a6:  ST_LOCAL         R1, 24   # 0x41a6
        ST_LOCAL         R5, 132   # 0x41aa
        ST_LOCAL         R4, 128   # 0x41ae
        ST_LOCAL         R3, 124   # 0x41b2
        LD_LOCAL         R0, 20   # 0x41b6
        ST_LOCAL         R0, 20   # 0x41ba
        FABS_F0          R2, R0, R0, R0   # 0x41be
        C_FMUL           R2, R13   # 0x41c2
        AND              R3, R0, R11, R0   # 0x41c4
        ST_LOCAL         R3, 104   # 0x41c8
        MOVI48           R0, 8388608   # 0x41cc
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x41d2
        ST_PRED_LOCAL    1, 232   # 0x41d6
        ST_LOCAL         R2, 136   # 0x41da
        SEL              R0, 0, R2, R3, R0   # 0x41de
        ST_LOCAL         R0, 40   # 0x41e2
        C_AND            R0, R14   # 0x41e6
        C_OR             R0, R8   # 0x41e8
        RCP_F32          R2, R0, R0, R0   # 0x41ea
        FNEG_F0          R5, R0, R0, R0   # 0x41ee
        FFMA_F0          R3, R5, R2, R8   # 0x41f2
        FFMA_ACC_F0      R2, R2, R3   # 0x41f6
        FFMA_F0          R3, R5, R2, R8   # 0x41f8
        FFMA_ACC_F0      R2, R2, R3   # 0x41fc
        FFMA_F0          R3, R5, R2, R8   # 0x41fe
        FFMA_ACC_F0      R2, R3, R2   # 0x4202
        ADDI             R3, R2, -1   # 0x4204
        FSUB             R4, R2, R3, R0   # 0x4208
        MOVI48           R6, 1056964608   # 0x420c
        C_FMUL           R4, R6   # 0x4212
        MOVI48           R9, 1056964608   # 0x4214
        FFMA_F0          R7, R5, R2, R8   # 0x421a
        FFMA_F0          R0, R0, R4, R7   # 0x421e
        ANDI             R4, R2, 1   # 0x4222
        SETP_NE_NPI      P0, R0, R4, 0   # 0x4226
        SEL              R4, 0, R3, R2, R0   # 0x422a
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x422e
        SEL              R4, 1, R4, R2, R0   # 0x4232
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4236
        MOV_P            R4, 1, R3, R0, R0   # 0x423a
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x423e
        SEL              R6, 1, R4, R2, R0   # 0x4242
        ADDI             R0, R2, 1   # 0x4246
        FSUB             R2, R0, R2, R0   # 0x424a
        SEL              R3, 0, R0, R6, R0   # 0x424e
        C_FMUL           R2, R9   # 0x4252
        FFMA_F0          R2, R5, R2, R7   # 0x4254
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x4258
        SEL              R9, 0, R3, R6, R0   # 0x425c
        MOVI             R3, 0   # 0x4260
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x4264
        MOV_P            R9, 0, R0, R0, R0   # 0x4268
        FABS_F0          R2, R1, R0, R0   # 0x426c
        C_FMUL           R2, R13   # 0x4270
        C_AND            R1, R11   # 0x4272
        ST_LOCAL         R1, 108   # 0x4274
        MOVI48           R0, 8388608   # 0x4278
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x427e
        ST_PRED_LOCAL    1, 228   # 0x4282
        ST_LOCAL         R2, 144   # 0x4286
        SEL              R0, 0, R2, R1, R0   # 0x428a
        ST_LOCAL         R0, 12   # 0x428e
        C_AND            R0, R14   # 0x4292
        OR               R2, R0, R8, R0   # 0x4294
        RCP_F32          R3, R2, R0, R0   # 0x4298
        FNEG_F0          R4, R2, R0, R0   # 0x429c
        MOVI48           R0, 1065353216   # 0x42a0
        FFMA_F0          R8, R4, R3, R0   # 0x42a6
        FFMA_ACC_F0      R3, R3, R8   # 0x42aa
        FFMA_F0          R8, R4, R3, R0   # 0x42ac
        FFMA_ACC_F0      R3, R3, R8   # 0x42b0
        FFMA_F0          R8, R4, R3, R0   # 0x42b2
        FFMA_ACC_F0      R3, R8, R3   # 0x42b6
        ADDI             R10, R3, -1   # 0x42b8
        MOVI48           R0, 2147483647   # 0x42bc
        FSUB             R11, R3, R10, R0   # 0x42c2
        MOVI48           R1, 1056964608   # 0x42c6
        C_FMUL           R11, R1   # 0x42cc
        MOVI48           R1, 1065353216   # 0x42ce
        FFMA_F0          R8, R4, R3, R1   # 0x42d4
        ST_LOCAL         R4, 48   # 0x42d8
        FFMA_F0          R2, R2, R11, R8   # 0x42dc
        ANDI             R11, R3, 1   # 0x42e0
        SETP_NE_NPI      P1, R0, R11, 0   # 0x42e4
        SEL              R11, 1, R10, R3, R0   # 0x42e8
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x42ec
        SEL              R12, 0, R11, R3, R0   # 0x42f0
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x42f4
        MOV_P            R12, 0, R10, R0, R0   # 0x42f8
        LD_LOCAL         R2, 16   # 0x42fc
        ST_LOCAL         R2, 16   # 0x4300
        FABS_F0          R1, R2, R0, R0   # 0x4304
        C_FMUL           R1, R13   # 0x4308
        C_AND            R0, R2   # 0x430a
        ST_LOCAL         R0, 92   # 0x430c
        MOVI48           R2, 8388608   # 0x4310
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x4316
        ST_PRED_LOCAL    1, 236   # 0x431a
        ST_LOCAL         R1, 140   # 0x431e
        SEL              R0, 0, R1, R0, R0   # 0x4322
        ST_LOCAL         R0, 52   # 0x4326
        AND              R10, R0, R14, R0   # 0x432a
        MOVI48           R0, 1065353216   # 0x432e
        OR               R14, R10, R0, R0   # 0x4334
        RCP_F32          R11, R14, R0, R0   # 0x4338
        FNEG_F0          R10, R14, R0, R0   # 0x433c
        FFMA_F0          R13, R10, R11, R0   # 0x4340
        FFMA_ACC_F0      R11, R11, R13   # 0x4344
        FFMA_F0          R13, R10, R11, R0   # 0x4346
        FFMA_ACC_F0      R11, R11, R13   # 0x434a
        FFMA_F0          R13, R10, R11, R0   # 0x434c
        FFMA_F0          R13, R13, R11, R11   # 0x4350
        ADDI             R1, R13, -1   # 0x4354
        FSUB             R0, R13, R1, R0   # 0x4358
        MOVI48           R2, 1056964608   # 0x435c
        C_FMUL           R0, R2   # 0x4362
        MOVI48           R2, 1065353216   # 0x4364
        FFMA_F0          R11, R10, R13, R2   # 0x436a
        FFMA_F0          R0, R14, R0, R11   # 0x436e
        ANDI             R14, R13, 1   # 0x4372
        SETP_NE_NPI      P0, R0, R14, 0   # 0x4376
        SEL              R14, 0, R1, R13, R0   # 0x437a
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x437e
        SEL              R2, 2, R14, R13, R0   # 0x4382
        MOVI48           R14, 8388607   # 0x4386
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x438c
        MOV_P            R2, 2, R1, R0, R0   # 0x4390
        MOVI             R0, 0   # 0x4394
        SETP_LT_F_NP     P2, R0, R0, R7   # 0x4398
        MOV_P            R6, 2, R9, R0, R0   # 0x439c
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x43a0
        SEL              R7, 2, R12, R3, R0   # 0x43a4
        ADDI             R0, R3, 1   # 0x43a8
        FSUB             R1, R0, R3, R0   # 0x43ac
        SEL              R3, 1, R0, R7, R0   # 0x43b0
        MOVI48           R9, 1056964608   # 0x43b4
        C_FMUL           R1, R9   # 0x43ba
        MOVI48           R12, 1056964608   # 0x43bc
        FFMA_F0          R1, R4, R1, R8   # 0x43c2
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x43c6
        SEL              R3, 1, R3, R7, R0   # 0x43ca
        MOVI             R4, 0   # 0x43ce
        SETP_LT_F_NP     P1, R0, R4, R1   # 0x43d2
        MOV_P            R3, 1, R0, R0, R0   # 0x43d6
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x43da
        SEL              R9, 1, R2, R13, R0   # 0x43de
        ADDI             R0, R13, 1   # 0x43e2
        FSUB             R1, R0, R13, R0   # 0x43e6
        MOVI48           R13, 1266679808   # 0x43ea
        C_FMUL           R1, R12   # 0x43f0
        SEL              R2, 0, R0, R9, R0   # 0x43f2
        FFMA_F0          R1, R10, R1, R11   # 0x43f6
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x43fa
        SEL              R2, 0, R2, R9, R0   # 0x43fe
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x4402
        MOV_P            R2, 0, R0, R0, R0   # 0x4406
        SETP_LT_F_NP     P0, R0, R4, R11   # 0x440a
        MOV_P            R9, 0, R2, R0, R0   # 0x440e
        SETP_LT_F_NP     P0, R0, R4, R8   # 0x4412
        MOV_P            R7, 0, R3, R0, R0   # 0x4416
        LD_LOCAL         R0, 40   # 0x441a
        SHRI             R0, R0, 23   # 0x441e
        MOVI             R12, 0   # 0x4422
        MOVI             R4, 24   # 0x4426
        LD_PRED_LOCAL    1, 232   # 0x442a
        SEL              R1, 0, R4, R12, R0   # 0x442e
        SUB              R0, R1, R0, R0   # 0x4432
        SHRI             R1, R6, 23   # 0x4436
        C_ADD            R1, R0   # 0x443a
        MOVI48           R0, 4294967170   # 0x443c
        C_SUB            R0, R1   # 0x4442
        C_MOV            R8, R1   # 0x4444
        SETP_LT_NP       P0, R0, R4, R0   # 0x4446
        ST_PRED_LOCAL    1, 232   # 0x444a
        MOV_P            R0, 0, R4, R0, R0   # 0x444e
        MOVI             R11, 1   # 0x4452
        SHL              R2, R11, R0, R0   # 0x4456
        ADDI             R2, R2, -1   # 0x445a
        MOVI48           R1, 1065353216   # 0x445e
        FFMA_F0          R3, R5, R6, R1   # 0x4464
        AND              R5, R6, R14, R0   # 0x4468
        MOVI48           R1, 8388608   # 0x446c
        OR               R6, R5, R1, R0   # 0x4472
        C_AND            R2, R6   # 0x4476
        C_SHR            R6, R0   # 0x4478
        ADDI             R0, R0, -1   # 0x447a
        SHL              R0, R11, R0, R0   # 0x447e
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x4482
        ST_PRED_LOCAL    1, 240   # 0x4486
        SETP_EQ_NP       P1, R0, R2, R0   # 0x448a
        ST_LOCAL         R8, 40   # 0x448e
        SHLI             R0, R8, 23   # 0x4492
        C_OR             R0, R5   # 0x4496
        ANDI             R2, R6, 1   # 0x4498
        SETP_NE_NPI      P0, R0, R2, 0   # 0x449c
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x44a0
        PAND             P0, 2, 0   # 0x44a4
        MOVI             R1, 0   # 0x44a6
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x44aa
        POR              P0, 2, 0   # 0x44ae
        PAND             P0, 1, 0   # 0x44b0
        LD_PRED_LOCAL    2, 236   # 0x44b2
        POR              P0, 1, 0   # 0x44b6
        ADDI_P           R6, 0, R6, 1   # 0x44b8
        LD_PRED_LOCAL    1, 232   # 0x44bc
        MOV_P            R6, 0, R12, R0, R0   # 0x44c0
        MOVI48           R1, 1065353216   # 0x44c4
        C_ADD            R0, R1   # 0x44ca
        MOVI48           R1, 4294967169   # 0x44cc
        SETP_LT_NP       P0, R0, R1, R8   # 0x44d2
        MOV_P            R6, 0, R0, R0, R0   # 0x44d6
        LD_LOCAL         R0, 52   # 0x44da
        SHRI             R0, R0, 23   # 0x44de
        LD_PRED_LOCAL    1, 236   # 0x44e2
        SEL              R2, 0, R4, R12, R0   # 0x44e6
        SUB              R0, R2, R0, R0   # 0x44ea
        SHRI             R2, R9, 23   # 0x44ee
        ADD              R5, R2, R0, R0   # 0x44f2
        MOVI48           R0, 4294967170   # 0x44f6
        C_SUB            R0, R5   # 0x44fc
        SETP_LT_NP       P0, R0, R4, R0   # 0x44fe
        ST_PRED_LOCAL    1, 232   # 0x4502
        MOV_P            R0, 0, R4, R0, R0   # 0x4506
        MOVI             R8, 1   # 0x450a
        SHL              R2, R8, R0, R0   # 0x450e
        ADDI             R2, R2, -1   # 0x4512
        MOVI48           R1, 1065353216   # 0x4516
        FFMA_F0          R3, R10, R9, R1   # 0x451c
        C_AND            R9, R14   # 0x4520
        MOVI48           R1, 8388608   # 0x4522
        OR               R10, R9, R1, R0   # 0x4528
        AND              R11, R10, R2, R0   # 0x452c
        SHR              R2, R10, R0, R0   # 0x4530
        ADDI             R0, R0, -1   # 0x4534
        SHL              R0, R8, R0, R0   # 0x4538
        SETP_LT_U_NP     P0, R0, R0, R11   # 0x453c
        ST_PRED_LOCAL    1, 236   # 0x4540
        SETP_EQ_NP       P2, R0, R11, R0   # 0x4544
        SHLI             R0, R5, 23   # 0x4548
        C_OR             R0, R9   # 0x454c
        ANDI             R9, R2, 1   # 0x454e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x4552
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x4556
        PAND             P0, 1, 0   # 0x455a
        MOVI             R1, 0   # 0x455c
        SETP_LT_F_NP     P1, R0, R1, R3   # 0x4560
        POR              P0, 1, 0   # 0x4564
        PAND             P0, 2, 0   # 0x4566
        LD_PRED_LOCAL    2, 232   # 0x4568
        POR              P0, 1, 0   # 0x456c
        ADDI_P           R2, 0, R2, 1   # 0x456e
        LD_PRED_LOCAL    1, 232   # 0x4572
        MOV_P            R2, 0, R12, R0, R0   # 0x4576
        MOVI48           R1, 1065353216   # 0x457a
        C_ADD            R0, R1   # 0x4580
        MOVI48           R1, 4294967169   # 0x4582
        SETP_LT_NP       P0, R0, R1, R5   # 0x4588
        MOV_P            R2, 0, R0, R0, R0   # 0x458c
        LD_LOCAL         R0, 12   # 0x4590
        SHRI             R0, R0, 23   # 0x4594
        LD_PRED_LOCAL    1, 228   # 0x4598
        SEL              R3, 0, R4, R12, R0   # 0x459c
        SUB              R0, R3, R0, R0   # 0x45a0
        SHRI             R3, R7, 23   # 0x45a4
        C_ADD            R3, R0   # 0x45a8
        MOVI48           R0, 4294967170   # 0x45aa
        SUB              R9, R0, R3, R0   # 0x45b0
        SETP_LT_NP       P0, R0, R4, R9   # 0x45b4
        ST_PRED_LOCAL    1, 228   # 0x45b8
        MOV_P            R9, 0, R4, R0, R0   # 0x45bc
        MOVI48           R0, 1065353216   # 0x45c0
        LD_LOCAL         R1, 48   # 0x45c6
        FFMA_F0          R4, R1, R7, R0   # 0x45ca
        C_AND            R7, R14   # 0x45ce
        MOVI             R0, 1   # 0x45d0
        C_SHL            R0, R9   # 0x45d4
        ADDI             R0, R0, -1   # 0x45d6
        MOVI48           R1, 8388608   # 0x45da
        OR               R10, R7, R1, R0   # 0x45e0
        AND              R11, R10, R0, R0   # 0x45e4
        SHR              R0, R10, R9, R0   # 0x45e8
        ADDI             R9, R9, -1   # 0x45ec
        MOVI             R1, 1   # 0x45f0
        ST_LOCAL         R1, 48   # 0x45f4
        SHL              R9, R8, R9, R0   # 0x45f8
        SETP_LT_U_NP     P0, R0, R9, R11   # 0x45fc
        ST_PRED_LOCAL    1, 232   # 0x4600
        SETP_EQ_NP       P0, R0, R11, R9   # 0x4604
        ST_PRED_LOCAL    1, 236   # 0x4608
        MOVI48           R11, 8388608   # 0x460c
        MOVI48           R10, 2147483647   # 0x4612
        SHLI             R9, R3, 23   # 0x4618
        C_OR             R7, R9   # 0x461c
        ANDI             R9, R0, 1   # 0x461e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x4622
        MOVI             R1, 0   # 0x4626
        SETP_LT_F_NP     P1, R0, R1, R4   # 0x462a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x462e
        PAND             P0, 2, 0   # 0x4632
        POR              P0, 1, 0   # 0x4634
        LD_PRED_LOCAL    2, 232   # 0x4636
        PAND             P0, 1, 0   # 0x463a
        MOVI48           R1, 1065353216   # 0x463c
        ADD              R4, R7, R1, R0   # 0x4642
        LD_PRED_LOCAL    2, 228   # 0x4646
        POR              P0, 1, 0   # 0x464a
        ADDI_P           R0, 0, R0, 1   # 0x464c
        LD_PRED_LOCAL    1, 228   # 0x4650
        MOV_P            R0, 0, R12, R0, R0   # 0x4654
        MOVI48           R1, 4294967169   # 0x4658
        SETP_LT_NP       P0, R0, R1, R3   # 0x465e
        MOV_P            R0, 0, R4, R0, R0   # 0x4662
        MOVI             R1, 127   # 0x4666
        LD_LOCAL         R4, 40   # 0x466a
        SETP_LT_NP       P0, R0, R1, R4   # 0x466e
        MOVI48           R8, 1065353216   # 0x4672
        SETP_LT_NP       P1, R0, R1, R5   # 0x4678
        SETP_LT_NP       P2, R0, R1, R3   # 0x467c
        MOVI48           R1, 2139095040   # 0x4680
        MOV_P            R0, 2, R1, R0, R0   # 0x4686
        MOV_P            R2, 1, R1, R0, R0   # 0x468a
        LD_LOCAL         R7, 92   # 0x468e
        SETP_EQ_NP       P1, R0, R7, R1   # 0x4692
        MOV_P            R2, 1, R12, R0, R0   # 0x4696
        LD_LOCAL         R5, 108   # 0x469a
        SETP_EQ_NP       P1, R0, R5, R1   # 0x469e
        MOV_P            R0, 1, R12, R0, R0   # 0x46a2
        MOV_P            R6, 0, R1, R0, R0   # 0x46a6
        LD_LOCAL         R4, 104   # 0x46aa
        SETP_EQ_NP       P0, R0, R4, R1   # 0x46ae
        MOV_P            R6, 0, R12, R0, R0   # 0x46b2
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x46b6
        MOV_P            R6, 0, R1, R0, R0   # 0x46ba
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x46be
        MOV_P            R0, 0, R1, R0, R0   # 0x46c2
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x46c6
        C_MOV            R3, R7   # 0x46ca
        MOV_P            R2, 0, R1, R0, R0   # 0x46cc
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x46d0
        SETP_LT_U_NP     P1, R0, R1, R5   # 0x46d4
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x46d8
        MOVI48           R1, 2147483648   # 0x46dc
        LD_LOCAL         R3, 20   # 0x46e2
        C_AND            R3, R1   # 0x46e6
        LD_LOCAL         R4, 24   # 0x46e8
        C_AND            R4, R1   # 0x46ec
        LD_LOCAL         R5, 16   # 0x46ee
        C_AND            R5, R1   # 0x46f2
        C_OR             R2, R5   # 0x46f4
        C_OR             R4, R0   # 0x46f6
        C_OR             R3, R6   # 0x46f8
        MOVI             R6, 0   # 0x46fa
        MOV_P            R3, 2, R10, R0, R0   # 0x46fe
        MOV_P            R4, 1, R10, R0, R0   # 0x4702
        MOV_P            R2, 0, R10, R0, R0   # 0x4706
        MOVI48           R1, 4294967295   # 0x470a
        MOVI48           R0, 4294967295   # 0x4710
        ST_LOCAL         R0, 40   # 0x4716
        ST_GLOBAL        R1, R15, 96   # 0x471a
        MOVI48           R0, 1900671690   # 0x471e
        ST_LOCAL         R0, 12   # 0x4724
        LD_LOCAL         R0, 28   # 0x4728
        FNEG_F0          R0, R0, R0, R0   # 0x472c
        ST_LOCAL         R3, 68   # 0x4730
        C_FMUL           R0, R3   # 0x4734
        ST_LOCAL         R0, 72   # 0x4736
        LD_LOCAL         R0, 32   # 0x473a
        FNEG_F0          R0, R0, R0, R0   # 0x473e
        ST_LOCAL         R2, 60   # 0x4742
        C_FMUL           R0, R2   # 0x4746
        ST_LOCAL         R0, 76   # 0x4748
        LD_LOCAL         R0, 36   # 0x474c
        FNEG_F0          R0, R0, R0, R0   # 0x4750
        ST_LOCAL         R4, 64   # 0x4754
        C_FMUL           R0, R4   # 0x4758
        ST_LOCAL         R0, 80   # 0x475a
L475e:  MOVI             R0, 32   # 0x475e
        C_SUB            R0, R12   # 0x4762
        MOVI48           R1, 321332815   # 0x4764
        SHL              R0, R1, R0, R0   # 0x476a
        MOVI48           R4, 642665631   # 0x476e
        SHR              R2, R4, R12, R0   # 0x4774
        C_OR             R0, R2   # 0x4778
        ADDI             R2, R12, -32   # 0x477a
        SHR              R2, R1, R2, R0   # 0x477e
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x4782
        MOV_P            R2, 0, R0, R0, R0   # 0x4786
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x478a
        MOV_P            R2, 0, R4, R0, R0   # 0x478e
        ANDI             R0, R2, 1   # 0x4792
        SETP_NE_NPI      P0, R0, R0, 0   # 0x4796
        BRA_PRED         4, L494c   # 0x479a
        MOVI             R0, 2   # 0x479e
        LD_GLOBAL        R5, R0, 28   # 0x47a2
        SHLI             R0, R12, 3   # 0x47a6
        ADDI             R0, R0, 2816   # 0x47aa
        LD_GLOBAL_IDX    R13, R5, R0, 0, 0   # 0x47ae
        ADDI             R1, R12, 1   # 0x47b2
        MULI             R0, R13, 24   # 0x47b6
        ADDI             R3, R0, 3328   # 0x47ba
        LD_GLOBAL_IDX    R3, R5, R3, 0, 0   # 0x47be
        ADDI             R7, R0, 3340   # 0x47c2
        LD_GLOBAL_IDX    R7, R5, R7, 0, 0   # 0x47c6
        ST_LOCAL         R1, 56   # 0x47ca
        MULI             R11, R1, 24   # 0x47ce
        ADDI             R8, R11, 3328   # 0x47d2
        LD_GLOBAL_IDX    R8, R5, R8, 0, 0   # 0x47d6
        ADDI             R10, R11, 3340   # 0x47da
        LD_GLOBAL_IDX    R10, R5, R10, 0, 0   # 0x47de
        LD_LOCAL         R1, 68   # 0x47e2
        LD_LOCAL         R2, 72   # 0x47e6
        FFMA_F0          R4, R10, R1, R2   # 0x47ea
        ST_LOCAL         R4, 52   # 0x47ee
        FFMA_F0          R12, R8, R1, R2   # 0x47f2
        FFMA_F0          R7, R7, R1, R2   # 0x47f6
        FFMA_F0          R14, R3, R1, R2   # 0x47fa
        ADDI             R3, R11, 3320   # 0x47fe
        LD_GLOBAL_IDX    R3, R5, R3, 0, 0   # 0x4802
        ADDI             R8, R0, 3320   # 0x4806
        LD_GLOBAL_IDX    R8, R5, R8, 0, 0   # 0x480a
        ADDI             R10, R0, 3332   # 0x480e
        LD_GLOBAL_IDX    R4, R5, R10, 0, 0   # 0x4812
        ADDI             R10, R11, 3332   # 0x4816
        LD_GLOBAL_IDX    R10, R5, R10, 0, 0   # 0x481a
        LD_LOCAL         R1, 64   # 0x481e
        LD_LOCAL         R2, 80   # 0x4822
        FFMA_F0          R10, R10, R1, R2   # 0x4826
        FFMA_F0          R4, R4, R1, R2   # 0x482a
        FFMA_F0          R8, R8, R1, R2   # 0x482e
        FFMA_F0          R3, R3, R1, R2   # 0x4832
        ADDI             R1, R0, 3336   # 0x4836
        ADDI             R0, R0, 3324   # 0x483a
        LD_GLOBAL_IDX    R6, R5, R0, 0, 0   # 0x483e
        LD_GLOBAL_IDX    R1, R5, R1, 0, 0   # 0x4842
        ADDI             R0, R11, 3324   # 0x4846
        LD_GLOBAL_IDX    R0, R5, R0, 0, 0   # 0x484a
        ADDI             R11, R11, 3336   # 0x484e
        LD_GLOBAL_IDX    R5, R5, R11, 0, 0   # 0x4852
        LD_LOCAL         R2, 60   # 0x4856
        LD_LOCAL         R9, 76   # 0x485a
        FFMA_F0          R11, R5, R2, R9   # 0x485e
        FFMA_F0          R0, R0, R2, R9   # 0x4862
        FFMA_F0          R1, R1, R2, R9   # 0x4866
        FFMA_F0          R5, R6, R2, R9   # 0x486a
        FMAX             R6, R5, R1, R0   # 0x486e
        C_FMIN           R5, R1   # 0x4872
        FMAX             R1, R8, R4, R0   # 0x4874
        C_FMIN           R8, R4   # 0x4878
        FMAX             R4, R0, R11, R0   # 0x487a
        FMAX             R2, R3, R10, R0   # 0x487e
        C_FMIN           R2, R4   # 0x4882
        C_FMAX           R8, R5   # 0x4884
        C_FMIN           R1, R6   # 0x4886
        MOVI             R6, 0   # 0x4888
        FMIN             R5, R14, R7, R0   # 0x488c
        C_FMAX           R14, R7   # 0x4890
        LD_LOCAL         R9, 52   # 0x4892
        FMAX             R7, R12, R9, R0   # 0x4896
        LD_LOCAL         R4, 12   # 0x489a
        C_FMIN           R7, R4   # 0x489e
        C_FMIN           R14, R4   # 0x48a0
        C_FMIN           R14, R1   # 0x48a2
        C_FMAX           R5, R6   # 0x48a4
        C_FMAX           R5, R8   # 0x48a6
        C_FMIN           R7, R2   # 0x48a8
        C_FMIN           R0, R11   # 0x48aa
        C_FMIN           R3, R10   # 0x48ac
        C_FMAX           R3, R0   # 0x48ae
        C_FMIN           R12, R9   # 0x48b0
        C_FMAX           R12, R6   # 0x48b2
        C_FMAX           R12, R3   # 0x48b4
        SETP_LE_F_NP     P0, R0, R12, R7   # 0x48b6
        BRA_PRED         4, L48e6   # 0x48ba
        SETP_LE_F_NP     P0, R0, R5, R14   # 0x48be
        BRA_PRED         4, L48e6   # 0x48c2
        SETP_LT_F_NP     P0, R0, R5, R12   # 0x48c6
        LD_LOCAL         R0, 56   # 0x48ca
        SEL              R12, 0, R13, R0, R0   # 0x48ce
        MOV_P            R13, 0, R0, R0, R0   # 0x48d2
        LD_LOCAL         R0, 48   # 0x48d6
        ST_GLOBAL_IDX    R13, R15, R0, 1, 96   # 0x48da
        C_ADDI           R0, 1   # 0x48de
        ST_LOCAL         R0, 48   # 0x48e0
        C_BRA            L4916   # 0x48e4
L48e6:  SETP_LE_F_NP     P0, R0, R12, R7   # 0x48e6
        BRA_PRED         0, L48f6   # 0x48ea
        SETP_LE_F_NP     P0, R0, R5, R14   # 0x48ee
        BRA_PRED         4, L4906   # 0x48f2
L48f6:  SETP_LE_F_NP     P0, R0, R12, R7   # 0x48f6
        LD_LOCAL         R0, 56   # 0x48fa
        MOV_P            R13, 0, R0, R0, R0   # 0x48fe
        C_MOV            R12, R13   # 0x4902
        C_BRA            L4916   # 0x4904
L4906:  LD_LOCAL         R0, 48   # 0x4906
        ADDI             R0, R0, -1   # 0x490a
        ST_LOCAL         R0, 48   # 0x490e
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4912
L4916:  MOVI48           R13, 1266679808   # 0x4916
        MOVI48           R10, 2147483647   # 0x491c
        MOVI48           R11, 8388608   # 0x4922
        MOVI48           R8, 1065353216   # 0x4928
        LD_LOCAL         R0, 44   # 0x492e
        C_ADDI           R0, 1   # 0x4932
        ST_LOCAL         R0, 44   # 0x4934
        SETP_NE_NPI      P0, R0, R12, -1   # 0x4938
        MOVI48           R14, 8388607   # 0x493c
        BRA_PRED         0, L475e   # 0x4942
        MOVI48           R12, 4294967295   # 0x4946
L494c:  SETP_EQ_NPI      P0, R0, R12, -1   # 0x494c
        BRA_PRED         0, L4b44   # 0x4950
        MOVI             R0, 32   # 0x4954
        C_SUB            R0, R12   # 0x4958
        MOVI48           R3, 321332815   # 0x495a
        SHL              R1, R3, R0, R0   # 0x4960
        MOVI48           R5, 642665631   # 0x4964
        SHR              R2, R5, R12, R0   # 0x496a
        C_OR             R1, R2   # 0x496e
        ADDI             R2, R12, -32   # 0x4970
        C_SHR            R3, R2   # 0x4974
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x4976
        MOV_P            R3, 0, R1, R0, R0   # 0x497a
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x497e
        MOV_P            R3, 0, R5, R0, R0   # 0x4982
        ANDI             R1, R3, 1   # 0x4986
        SETP_NE_NPI      P0, R0, R1, 0   # 0x498a
        BRA_PRED         0, L4b4a   # 0x498e
        MOVI48           R3, 1826150832   # 0x4992
        SHL              R0, R3, R0, R0   # 0x4998
        MOVI48           R4, 3652301664   # 0x499c
        SHR              R1, R4, R12, R0   # 0x49a2
        C_OR             R0, R1   # 0x49a6
        SHR              R1, R3, R2, R0   # 0x49a8
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x49ac
        MOV_P            R1, 0, R0, R0, R0   # 0x49b0
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x49b4
        MOV_P            R1, 0, R4, R0, R0   # 0x49b8
        MOVI             R0, 2   # 0x49bc
        LD_GLOBAL        R2, R0, 28   # 0x49c0
        C_SHLI           R12, 3   # 0x49c4
        ADDI             R0, R12, 2820   # 0x49c6
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x49ca
        ADDI             R3, R12, 2816   # 0x49ce
        LD_GLOBAL_IDX    R12, R2, R3, 0, 0   # 0x49d2
        C_ANDI           R1, 1   # 0x49d6
        SETP_NE_NPI      P0, R0, R1, 0   # 0x49d8
        BRA_PRED         4, L4b26   # 0x49dc
        ADD              R9, R12, R0, R0   # 0x49e0
L49e4:  MULI             R0, R12, 40   # 0x49e4
        MOVI             R1, 2   # 0x49e8
        LD_GLOBAL        R1, R1, 28   # 0x49ec
        LD_GLOBAL_IDX    R2, R1, R0, 0, 4   # 0x49f0
        LD_LOCAL         R3, 32   # 0x49f4
        FSUB             R3, R3, R2, R0   # 0x49f8
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x49fc
        LD_LOCAL         R4, 36   # 0x4a00
        FSUB             R4, R4, R2, R0   # 0x4a04
        LD_LOCAL         R2, 24   # 0x4a08
        FMUL             R2, R2, R4, R0   # 0x4a0c
        LD_LOCAL         R5, 16   # 0x4a10
        FFMA_ACC_F0      R2, R3, R5   # 0x4a14
        LD_GLOBAL_IDX    R5, R1, R0, 0, 8   # 0x4a16
        LD_LOCAL         R7, 28   # 0x4a1a
        FSUB             R5, R7, R5, R0   # 0x4a1e
        LD_LOCAL         R7, 20   # 0x4a22
        FFMA_ACC_F0      R2, R5, R7   # 0x4a26
        C_FMUL           R4, R4   # 0x4a28
        FFMA_F0          R3, R3, R3, R4   # 0x4a2a
        FFMA_ACC_F0      R3, R5, R5   # 0x4a2e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4a30
        FNEG_F0          R1, R0, R0, R0   # 0x4a34
        FFMA_F0          R0, R0, R1, R3   # 0x4a38
        FNEG_F0          R0, R0, R0, R0   # 0x4a3c
        FFMA_ACC_F0      R0, R2, R2   # 0x4a40
        SETP_LT_F_NP     P0, R0, R6, R0   # 0x4a42
        BRA_PRED         4, L4b1c   # 0x4a46
        SETP_LT_U_NP     P0, R0, R0, R11   # 0x4a4a
        MOVI             R1, 24   # 0x4a4e
        SEL              R1, 0, R1, R6, R0   # 0x4a52
        FMUL             R3, R0, R13, R0   # 0x4a56
        SEL              R3, 0, R3, R0, R0   # 0x4a5a
        AND              R4, R3, R14, R0   # 0x4a5e
        SHRI             R3, R3, 23   # 0x4a62
        SUB              R1, R3, R1, R0   # 0x4a66
        ADDI             R1, R1, -127   # 0x4a6a
        ANDI             R3, R1, 1   # 0x4a6e
        SHLI             R3, R3, 23   # 0x4a72
        C_OR             R3, R4   # 0x4a76
        C_ADD            R3, R8   # 0x4a78
        RSQRT_F32        R4, R3, R0, R0   # 0x4a7a
        FMUL             R5, R3, R4, R0   # 0x4a7e
        MOVI48           R7, 1056964608   # 0x4a82
        C_FMUL           R4, R7   # 0x4a88
        FNEG_F0          R6, R5, R0, R0   # 0x4a8a
        FFMA_F0          R6, R6, R4, R7   # 0x4a8e
        FFMA_ACC_F0      R5, R5, R6   # 0x4a92
        FNEG_F0          R7, R5, R0, R0   # 0x4a94
        FFMA_ACC_F0      R3, R7, R5   # 0x4a98
        FFMA_ACC_F0      R4, R4, R6   # 0x4a9a
        MOVI             R6, 0   # 0x4a9c
        FFMA_F0          R3, R3, R4, R5   # 0x4aa0
        ANDI             R1, R1, 1022   # 0x4aa4
        SHLI             R1, R1, 22   # 0x4aa8
        C_ADD            R1, R3   # 0x4aac
        MOVI48           R5, 2139095040   # 0x4aae
        SETP_EQ_NP       P0, R0, R0, R5   # 0x4ab4
        MOV_P            R1, 0, R0, R0, R0   # 0x4ab8
        AND              R3, R0, R10, R0   # 0x4abc
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4ac0
        MOV_P            R1, 0, R0, R0, R0   # 0x4ac4
        SETP_LT_NPI      P0, R0, R0, 0   # 0x4ac8
        SEL              R0, 0, R10, R1, R0   # 0x4acc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4ad0
        MOV_P            R1, 0, R0, R0, R0   # 0x4ad4
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x4ad8
        MOV_P            R1, 0, R10, R0, R0   # 0x4adc
        FNEG_F0          R0, R2, R0, R0   # 0x4ae0
        FSUB             R2, R1, R2, R0   # 0x4ae4
        FSUB             R0, R0, R1, R0   # 0x4ae8
        MOVI48           R3, 953267991   # 0x4aec
        SETP_LE_F_NP     P0, R0, R0, R3   # 0x4af2
        MOV_P            R0, 0, R2, R0, R0   # 0x4af6
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x4afa
        LD_LOCAL         R2, 12   # 0x4afe
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x4b02
        PAND             P0, 0, 1   # 0x4b06
        LD_LOCAL         R1, 40   # 0x4b08
        MOV_P            R1, 0, R12, R0, R0   # 0x4b0c
        ST_LOCAL         R1, 40   # 0x4b10
        MOV_P            R2, 0, R0, R0, R0   # 0x4b14
        ST_LOCAL         R2, 12   # 0x4b18
L4b1c:  C_ADDI           R12, 1   # 0x4b1c
        SETP_LT_NP       P0, R0, R12, R9   # 0x4b1e
        BRA_PRED         0, L49e4   # 0x4b22
L4b26:  LD_LOCAL         R0, 44   # 0x4b26
        C_ADDI           R0, 1   # 0x4b2a
        ST_LOCAL         R0, 44   # 0x4b2c
        LD_LOCAL         R0, 48   # 0x4b30
        ADDI             R0, R0, -1   # 0x4b34
        ST_LOCAL         R0, 48   # 0x4b38
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4b3c
        BRA              L494c   # 0x4b40
L4b44:  MOVI48           R12, 4294967295   # 0x4b44
L4b4a:  SETP_NE_NPI      P0, R0, R12, -1   # 0x4b4a
        BRA_PRED         0, L475e   # 0x4b4e
        LD_LOCAL         R0, 24   # 0x4b52
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4b56
        BRA_PRED         4, L4d2e   # 0x4b5a
        MOVI48           R0, 3212836864   # 0x4b5e
        LD_LOCAL         R1, 36   # 0x4b64
        FSUB             R2, R0, R1, R0   # 0x4b68
        ST_LOCAL         R2, 48   # 0x4b6c
        LD_LOCAL         R12, 108   # 0x4b70
        SETP_LT_U_NP     P0, R0, R12, R11   # 0x4b74
        ST_PRED_LOCAL    1, 228   # 0x4b78
        LD_LOCAL         R0, 144   # 0x4b7c
        SEL              R0, 0, R0, R12, R0   # 0x4b80
        AND              R1, R0, R14, R0   # 0x4b84
        OR               R6, R1, R8, R0   # 0x4b88
        RCP_F32          R1, R6, R0, R0   # 0x4b8c
        FNEG_F0          R4, R6, R0, R0   # 0x4b90
        FFMA_F0          R3, R4, R1, R8   # 0x4b94
        FFMA_ACC_F0      R1, R1, R3   # 0x4b98
        FABS_F0          R3, R2, R0, R0   # 0x4b9a
        C_FMUL           R3, R13   # 0x4b9e
        FFMA_F0          R5, R4, R1, R8   # 0x4ba0
        FFMA_F0          R7, R1, R5, R1   # 0x4ba4
        AND              R1, R2, R10, R0   # 0x4ba8
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x4bac
        SEL              R5, 1, R3, R1, R0   # 0x4bb0
        AND              R3, R5, R14, R0   # 0x4bb4
        C_OR             R3, R8   # 0x4bb8
        FMUL             R8, R3, R7, R0   # 0x4bba
        FFMA_F0          R9, R4, R8, R3   # 0x4bbe
        FFMA_F0          R7, R9, R7, R8   # 0x4bc2
        ADDI             R8, R7, -1   # 0x4bc6
        FSUB             R9, R7, R8, R0   # 0x4bca
        MOVI48           R2, 1056964608   # 0x4bce
        C_FMUL           R9, R2   # 0x4bd4
        FFMA_F0          R10, R4, R7, R3   # 0x4bd6
        FFMA_F0          R6, R6, R9, R10   # 0x4bda
        ANDI             R9, R7, 1   # 0x4bde
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4be2
        SEL              R9, 2, R8, R7, R0   # 0x4be6
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4bea
        SEL              R9, 0, R9, R7, R0   # 0x4bee
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4bf2
        MOV_P            R9, 0, R8, R0, R0   # 0x4bf6
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4bfa
        SEL              R6, 0, R9, R7, R0   # 0x4bfe
        ADDI             R8, R7, 1   # 0x4c02
        FSUB             R7, R8, R7, R0   # 0x4c06
        C_FMUL           R7, R2   # 0x4c0a
        SEL              R9, 2, R8, R6, R0   # 0x4c0c
        FFMA_F0          R7, R4, R7, R10   # 0x4c10
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4c14
        SEL              R9, 0, R9, R6, R0   # 0x4c18
        MOVI             R11, 0   # 0x4c1c
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4c20
        MOV_P            R9, 0, R8, R0, R0   # 0x4c24
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4c28
        MOV_P            R6, 0, R9, R0, R0   # 0x4c2c
        SHRI             R7, R0, 23   # 0x4c30
        MOVI             R0, 0   # 0x4c34
        MOVI             R2, 24   # 0x4c38
        LD_PRED_LOCAL    1, 228   # 0x4c3c
        SEL              R8, 0, R2, R0, R0   # 0x4c40
        SUB              R7, R8, R7, R0   # 0x4c44
        SHRI             R5, R5, 23   # 0x4c48
        SEL              R8, 1, R2, R0, R0   # 0x4c4c
        C_SUB            R5, R8   # 0x4c50
        C_ADD            R5, R7   # 0x4c52
        SHRI             R7, R6, 23   # 0x4c54
        C_ADD            R5, R7   # 0x4c58
        MOVI             R9, 1   # 0x4c5a
        SUB              R7, R9, R5, R0   # 0x4c5e
        SETP_LT_NP       P0, R0, R2, R7   # 0x4c62
        ST_PRED_LOCAL    1, 228   # 0x4c66
        MOV_P            R7, 0, R2, R0, R0   # 0x4c6a
        FFMA_F0          R4, R4, R6, R3   # 0x4c6e
        C_AND            R6, R14   # 0x4c72
        ADDI             R3, R7, -1   # 0x4c74
        SHL              R3, R9, R3, R0   # 0x4c78
        SHL              R8, R9, R7, R0   # 0x4c7c
        ADDI             R8, R8, -1   # 0x4c80
        MOVI48           R2, 8388608   # 0x4c84
        OR               R9, R6, R2, R0   # 0x4c8a
        C_AND            R8, R9   # 0x4c8e
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x4c90
        ST_PRED_LOCAL    1, 232   # 0x4c94
        SETP_EQ_NP       P0, R0, R8, R3   # 0x4c98
        ST_PRED_LOCAL    1, 236   # 0x4c9c
        MOVI48           R8, 1065353216   # 0x4ca0
        SHR              R3, R9, R7, R0   # 0x4ca6
        MOVI48           R9, 2147483647   # 0x4caa
        ANDI             R7, R3, 1   # 0x4cb0
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4cb4
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x4cb8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4cbc
        PAND             P0, 2, 0   # 0x4cc0
        POR              P0, 1, 0   # 0x4cc2
        LD_PRED_LOCAL    2, 232   # 0x4cc4
        PAND             P0, 1, 0   # 0x4cc8
        ADDI             R4, R5, -127   # 0x4cca
        SHLI             R5, R4, 23   # 0x4cce
        C_OR             R5, R6   # 0x4cd2
        LD_PRED_LOCAL    2, 228   # 0x4cd4
        POR              P0, 1, 0   # 0x4cd8
        C_ADD            R5, R8   # 0x4cda
        ADDI_P           R3, 0, R3, 1   # 0x4cdc
        LD_PRED_LOCAL    1, 228   # 0x4ce0
        MOV_P            R3, 0, R0, R0, R0   # 0x4ce4
        MOVI48           R2, 4294967169   # 0x4ce8
        SETP_LT_NP       P0, R0, R2, R4   # 0x4cee
        MOV_P            R3, 0, R5, R0, R0   # 0x4cf2
        LD_LOCAL         R2, 24   # 0x4cf6
        LD_LOCAL         R5, 48   # 0x4cfa
        C_XOR            R2, R5   # 0x4cfe
        MOVI48           R5, 2147483648   # 0x4d00
        C_AND            R2, R5   # 0x4d06
        MOVI             R5, 127   # 0x4d08
        SETP_LT_NP       P0, R0, R5, R4   # 0x4d0c
        MOVI48           R5, 2139095040   # 0x4d10
        MOV_P            R3, 0, R5, R0, R0   # 0x4d16
        SETP_EQ_NP       P0, R0, R12, R5   # 0x4d1a
        MOV_P            R3, 0, R0, R0, R0   # 0x4d1e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4d22
        MOV_P            R3, 1, R0, R0, R0   # 0x4d26
        BRA              L4ef0   # 0x4d2a
L4d2e:  LD_LOCAL         R12, 108   # 0x4d2e
        SETP_LT_U_NP     P0, R0, R12, R11   # 0x4d32
        ST_PRED_LOCAL    1, 228   # 0x4d36
        LD_LOCAL         R0, 144   # 0x4d3a
        SEL              R0, 0, R0, R12, R0   # 0x4d3e
        AND              R1, R0, R14, R0   # 0x4d42
        OR               R6, R1, R8, R0   # 0x4d46
        RCP_F32          R1, R6, R0, R0   # 0x4d4a
        FNEG_F0          R4, R6, R0, R0   # 0x4d4e
        FFMA_F0          R2, R4, R1, R8   # 0x4d52
        FFMA_ACC_F0      R1, R1, R2   # 0x4d56
        LD_LOCAL         R2, 36   # 0x4d58
        FSUB             R2, R8, R2, R0   # 0x4d5c
        ST_LOCAL         R2, 48   # 0x4d60
        FABS_F0          R3, R2, R0, R0   # 0x4d64
        C_FMUL           R3, R13   # 0x4d68
        FFMA_F0          R5, R4, R1, R8   # 0x4d6a
        FFMA_F0          R7, R1, R5, R1   # 0x4d6e
        AND              R1, R2, R10, R0   # 0x4d72
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x4d76
        SEL              R5, 1, R3, R1, R0   # 0x4d7a
        AND              R3, R5, R14, R0   # 0x4d7e
        C_OR             R3, R8   # 0x4d82
        FMUL             R8, R3, R7, R0   # 0x4d84
        FFMA_F0          R9, R4, R8, R3   # 0x4d88
        FFMA_F0          R7, R9, R7, R8   # 0x4d8c
        ADDI             R8, R7, -1   # 0x4d90
        FSUB             R9, R7, R8, R0   # 0x4d94
        MOVI48           R2, 1056964608   # 0x4d98
        C_FMUL           R9, R2   # 0x4d9e
        FFMA_F0          R10, R4, R7, R3   # 0x4da0
        FFMA_F0          R6, R6, R9, R10   # 0x4da4
        ANDI             R9, R7, 1   # 0x4da8
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4dac
        SEL              R9, 2, R8, R7, R0   # 0x4db0
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4db4
        SEL              R9, 0, R9, R7, R0   # 0x4db8
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4dbc
        MOV_P            R9, 0, R8, R0, R0   # 0x4dc0
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4dc4
        SEL              R6, 0, R9, R7, R0   # 0x4dc8
        ADDI             R8, R7, 1   # 0x4dcc
        FSUB             R7, R8, R7, R0   # 0x4dd0
        C_FMUL           R7, R2   # 0x4dd4
        SEL              R9, 2, R8, R6, R0   # 0x4dd6
        FFMA_F0          R7, R4, R7, R10   # 0x4dda
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4dde
        SEL              R9, 0, R9, R6, R0   # 0x4de2
        MOVI             R11, 0   # 0x4de6
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4dea
        MOV_P            R9, 0, R8, R0, R0   # 0x4dee
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4df2
        MOV_P            R6, 0, R9, R0, R0   # 0x4df6
        SHRI             R0, R0, 23   # 0x4dfa
        MOVI             R2, 24   # 0x4dfe
        LD_PRED_LOCAL    1, 228   # 0x4e02
        SEL              R7, 0, R2, R11, R0   # 0x4e06
        SUB              R0, R7, R0, R0   # 0x4e0a
        SHRI             R5, R5, 23   # 0x4e0e
        SEL              R7, 1, R2, R11, R0   # 0x4e12
        C_SUB            R5, R7   # 0x4e16
        C_ADD            R0, R5   # 0x4e18
        SHRI             R5, R6, 23   # 0x4e1a
        C_ADD            R5, R0   # 0x4e1e
        MOVI             R0, 1   # 0x4e20
        SUB              R7, R0, R5, R0   # 0x4e24
        SETP_LT_NP       P0, R0, R2, R7   # 0x4e28
        ST_PRED_LOCAL    1, 228   # 0x4e2c
        MOV_P            R7, 0, R2, R0, R0   # 0x4e30
        FFMA_F0          R4, R4, R6, R3   # 0x4e34
        C_AND            R6, R14   # 0x4e38
        ADDI             R3, R7, -1   # 0x4e3a
        SHL              R3, R0, R3, R0   # 0x4e3e
        SHL              R8, R0, R7, R0   # 0x4e42
        ADDI             R8, R8, -1   # 0x4e46
        MOVI48           R2, 8388608   # 0x4e4a
        OR               R9, R6, R2, R0   # 0x4e50
        C_AND            R8, R9   # 0x4e54
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x4e56
        ST_PRED_LOCAL    1, 232   # 0x4e5a
        SETP_EQ_NP       P0, R0, R8, R3   # 0x4e5e
        ST_PRED_LOCAL    1, 236   # 0x4e62
        MOVI48           R8, 1065353216   # 0x4e66
        SHR              R3, R9, R7, R0   # 0x4e6c
        MOVI48           R9, 2147483647   # 0x4e70
        ANDI             R7, R3, 1   # 0x4e76
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4e7a
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x4e7e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4e82
        PAND             P0, 2, 0   # 0x4e86
        POR              P0, 1, 0   # 0x4e88
        LD_PRED_LOCAL    2, 232   # 0x4e8a
        PAND             P0, 1, 0   # 0x4e8e
        ADDI             R4, R5, -127   # 0x4e90
        SHLI             R5, R4, 23   # 0x4e94
        C_OR             R5, R6   # 0x4e98
        LD_PRED_LOCAL    2, 228   # 0x4e9a
        POR              P0, 1, 0   # 0x4e9e
        C_ADD            R5, R8   # 0x4ea0
        ADDI_P           R3, 0, R3, 1   # 0x4ea2
        LD_PRED_LOCAL    1, 228   # 0x4ea6
        MOV_P            R3, 0, R11, R0, R0   # 0x4eaa
        MOVI48           R2, 4294967169   # 0x4eae
        SETP_LT_NP       P0, R0, R2, R4   # 0x4eb4
        MOV_P            R3, 0, R5, R0, R0   # 0x4eb8
        MOVI             R2, 127   # 0x4ebc
        SETP_LT_NP       P0, R0, R2, R4   # 0x4ec0
        MOVI48           R5, 2139095040   # 0x4ec4
        MOV_P            R3, 0, R5, R0, R0   # 0x4eca
        SETP_EQ_NP       P0, R0, R12, R5   # 0x4ece
        MOV_P            R3, 0, R11, R0, R0   # 0x4ed2
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4ed6
        MOV_P            R3, 1, R11, R0, R0   # 0x4eda
        LD_LOCAL         R2, 24   # 0x4ede
        LD_LOCAL         R4, 48   # 0x4ee2
        C_XOR            R2, R4   # 0x4ee6
        MOVI48           R4, 2147483648   # 0x4ee8
        C_AND            R2, R4   # 0x4eee
L4ef0:  SETP_EQ_NPI      P1, R0, R12, 0   # 0x4ef0
        MOV_P            R3, 1, R5, R0, R0   # 0x4ef4
        SETP_EQ_NP       P1, R0, R1, R5   # 0x4ef8
        MOV_P            R3, 1, R5, R0, R0   # 0x4efc
        C_OR             R2, R3   # 0x4f00
        SEL              R3, 0, R9, R2, R0   # 0x4f02
        MOV_P            R2, 1, R3, R0, R0   # 0x4f06
        OR               R3, R1, R12, R0   # 0x4f0a
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x4f0e
        SETP_LT_U_NP     P1, R0, R5, R12   # 0x4f12
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x4f16
        MOV_P            R2, 2, R9, R0, R0   # 0x4f1a
        MOV_P            R2, 1, R9, R0, R0   # 0x4f1e
        MOV_P            R2, 0, R9, R0, R0   # 0x4f22
        MOVI48           R3, 4294967295   # 0x4f26
        LD_LOCAL         R1, 12   # 0x4f2c
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4f30
        BRA_PRED         4, L4f3e   # 0x4f34
        ST_LOCAL         R2, 12   # 0x4f38
        C_MOV            R3, R0   # 0x4f3c
L4f3e:  ST_LOCAL         R3, 48   # 0x4f3e
        LD_LOCAL         R0, 16   # 0x4f42
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4f46
        BRA_PRED         4, L5168   # 0x4f4a
        MOVI48           R0, 3212836864   # 0x4f4e
        LD_LOCAL         R1, 32   # 0x4f54
        FSUB             R5, R0, R1, R0   # 0x4f58
        MOVI48           R0, 8388608   # 0x4f5c
        LD_LOCAL         R2, 92   # 0x4f62
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x4f66
        ST_PRED_LOCAL    1, 228   # 0x4f6a
        MOVI48           R10, 8388608   # 0x4f6e
        LD_LOCAL         R0, 140   # 0x4f74
        SEL              R3, 0, R0, R2, R0   # 0x4f78
        AND              R1, R3, R14, R0   # 0x4f7c
        OR               R6, R1, R8, R0   # 0x4f80
        RCP_F32          R1, R6, R0, R0   # 0x4f84
        FNEG_F0          R2, R6, R0, R0   # 0x4f88
        FFMA_F0          R4, R2, R1, R8   # 0x4f8c
        FFMA_ACC_F0      R1, R1, R4   # 0x4f90
        C_MOV            R0, R5   # 0x4f92
        ST_LOCAL         R0, 52   # 0x4f94
        FABS_F0          R4, R0, R0, R0   # 0x4f98
        C_FMUL           R4, R13   # 0x4f9c
        FFMA_F0          R5, R2, R1, R8   # 0x4f9e
        FFMA_F0          R7, R1, R5, R1   # 0x4fa2
        AND              R1, R0, R9, R0   # 0x4fa6
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x4faa
        SEL              R5, 1, R4, R1, R0   # 0x4fae
        AND              R4, R5, R14, R0   # 0x4fb2
        C_OR             R4, R8   # 0x4fb6
        FMUL             R8, R4, R7, R0   # 0x4fb8
        FFMA_F0          R9, R2, R8, R4   # 0x4fbc
        FFMA_F0          R7, R9, R7, R8   # 0x4fc0
        ADDI             R8, R7, -1   # 0x4fc4
        FSUB             R9, R7, R8, R0   # 0x4fc8
        MOVI48           R0, 1056964608   # 0x4fcc
        C_FMUL           R9, R0   # 0x4fd2
        FFMA_F0          R10, R2, R7, R4   # 0x4fd4
        FFMA_F0          R6, R6, R9, R10   # 0x4fd8
        ANDI             R9, R7, 1   # 0x4fdc
        SETP_NE_NPI      P2, R0, R9, 0   # 0x4fe0
        SEL              R9, 2, R8, R7, R0   # 0x4fe4
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4fe8
        SEL              R9, 0, R9, R7, R0   # 0x4fec
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4ff0
        MOV_P            R9, 0, R8, R0, R0   # 0x4ff4
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4ff8
        SEL              R6, 0, R9, R7, R0   # 0x4ffc
        ADDI             R8, R7, 1   # 0x5000
        FSUB             R7, R8, R7, R0   # 0x5004
        C_FMUL           R7, R0   # 0x5008
        SEL              R9, 2, R8, R6, R0   # 0x500a
        FFMA_F0          R7, R2, R7, R10   # 0x500e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5012
        MOVI48           R11, 2147483647   # 0x5016
        SEL              R9, 0, R9, R6, R0   # 0x501c
        MOVI             R12, 0   # 0x5020
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x5024
        MOV_P            R9, 0, R8, R0, R0   # 0x5028
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x502c
        MOV_P            R6, 0, R9, R0, R0   # 0x5030
        SHRI             R3, R3, 23   # 0x5034
        MOVI             R0, 24   # 0x5038
        LD_PRED_LOCAL    1, 228   # 0x503c
        SEL              R7, 0, R0, R12, R0   # 0x5040
        SUB              R3, R7, R3, R0   # 0x5044
        SHRI             R5, R5, 23   # 0x5048
        SEL              R7, 1, R0, R12, R0   # 0x504c
        C_SUB            R5, R7   # 0x5050
        C_ADD            R3, R5   # 0x5052
        SHRI             R5, R6, 23   # 0x5054
        C_ADD            R3, R5   # 0x5058
        MOVI             R8, 1   # 0x505a
        SUB              R5, R8, R3, R0   # 0x505e
        SETP_LT_NP       P0, R0, R0, R5   # 0x5062
        ST_PRED_LOCAL    1, 228   # 0x5066
        MOV_P            R5, 0, R0, R0, R0   # 0x506a
        FFMA_ACC_F0      R4, R2, R6   # 0x506e
        C_AND            R6, R14   # 0x5070
        ADDI             R2, R5, -1   # 0x5072
        SHL              R2, R8, R2, R0   # 0x5076
        SHL              R7, R8, R5, R0   # 0x507a
        ADDI             R7, R7, -1   # 0x507e
        MOVI48           R0, 8388608   # 0x5082
        OR               R8, R6, R0, R0   # 0x5088
        C_AND            R7, R8   # 0x508c
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x508e
        ST_PRED_LOCAL    1, 232   # 0x5092
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5096
        ST_PRED_LOCAL    1, 236   # 0x509a
        SHR              R2, R8, R5, R0   # 0x509e
        MOVI48           R8, 1065353216   # 0x50a2
        ANDI             R5, R2, 1   # 0x50a8
        SETP_NE_NPI      P0, R0, R5, 0   # 0x50ac
        SETP_LT_F_NP     P1, R0, R12, R4   # 0x50b0
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x50b4
        PAND             P0, 2, 0   # 0x50b8
        POR              P0, 1, 0   # 0x50ba
        LD_PRED_LOCAL    2, 232   # 0x50bc
        PAND             P0, 1, 0   # 0x50c0
        ADDI             R3, R3, -127   # 0x50c2
        SHLI             R4, R3, 23   # 0x50c6
        C_OR             R4, R6   # 0x50ca
        MOVI             R6, 0   # 0x50cc
        LD_PRED_LOCAL    2, 228   # 0x50d0
        POR              P0, 1, 0   # 0x50d4
        C_ADD            R4, R8   # 0x50d6
        ADDI_P           R2, 0, R2, 1   # 0x50d8
        LD_PRED_LOCAL    1, 228   # 0x50dc
        MOV_P            R2, 0, R6, R0, R0   # 0x50e0
        MOVI48           R0, 4294967169   # 0x50e4
        SETP_LT_NP       P0, R0, R0, R3   # 0x50ea
        MOV_P            R2, 0, R4, R0, R0   # 0x50ee
        MOVI             R0, 127   # 0x50f2
        SETP_LT_NP       P0, R0, R0, R3   # 0x50f6
        MOVI48           R4, 2139095040   # 0x50fa
        MOV_P            R2, 0, R4, R0, R0   # 0x5100
        LD_LOCAL         R5, 92   # 0x5104
        SETP_EQ_NP       P0, R0, R5, R4   # 0x5108
        MOV_P            R2, 0, R6, R0, R0   # 0x510c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5110
        MOV_P            R2, 1, R6, R0, R0   # 0x5114
        LD_LOCAL         R0, 16   # 0x5118
        LD_LOCAL         R3, 52   # 0x511c
        C_XOR            R0, R3   # 0x5120
        MOVI48           R3, 2147483648   # 0x5122
        C_AND            R0, R3   # 0x5128
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x512a
        MOV_P            R2, 1, R4, R0, R0   # 0x512e
        SETP_EQ_NP       P1, R0, R1, R4   # 0x5132
        MOV_P            R2, 1, R4, R0, R0   # 0x5136
        C_OR             R2, R0   # 0x513a
        SEL              R0, 0, R11, R2, R0   # 0x513c
        MOV_P            R2, 1, R0, R0, R0   # 0x5140
        OR               R0, R1, R5, R0   # 0x5144
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x5148
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x514c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5150
        MOV_P            R2, 2, R11, R0, R0   # 0x5154
        MOV_P            R2, 1, R11, R0, R0   # 0x5158
        MOV_P            R2, 0, R11, R0, R0   # 0x515c
        MOVI             R0, 2   # 0x5160
        BRA              L5376   # 0x5164
L5168:  MOVI48           R0, 8388608   # 0x5168
        LD_LOCAL         R1, 92   # 0x516e
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x5172
        ST_PRED_LOCAL    1, 228   # 0x5176
        MOVI48           R10, 8388608   # 0x517a
        LD_LOCAL         R0, 140   # 0x5180
        SEL              R3, 0, R0, R1, R0   # 0x5184
        AND              R0, R3, R14, R0   # 0x5188
        OR               R6, R0, R8, R0   # 0x518c
        RCP_F32          R0, R6, R0, R0   # 0x5190
        FNEG_F0          R2, R6, R0, R0   # 0x5194
        FFMA_F0          R1, R2, R0, R8   # 0x5198
        FFMA_ACC_F0      R0, R0, R1   # 0x519c
        LD_LOCAL         R1, 32   # 0x519e
        FSUB             R1, R8, R1, R0   # 0x51a2
        ST_LOCAL         R1, 52   # 0x51a6
        FABS_F0          R4, R1, R0, R0   # 0x51aa
        C_FMUL           R4, R13   # 0x51ae
        FFMA_F0          R5, R2, R0, R8   # 0x51b0
        FFMA_F0          R7, R0, R5, R0   # 0x51b4
        AND              R0, R1, R9, R0   # 0x51b8
        SETP_LT_U_NP     P1, R0, R0, R10   # 0x51bc
        SEL              R5, 1, R4, R0, R0   # 0x51c0
        AND              R4, R5, R14, R0   # 0x51c4
        C_OR             R4, R8   # 0x51c8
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
        MOVI48           R11, 2147483647   # 0x5228
        SEL              R9, 0, R9, R6, R0   # 0x522e
        MOVI             R12, 0   # 0x5232
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x5236
        MOV_P            R9, 0, R8, R0, R0   # 0x523a
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x523e
        MOV_P            R6, 0, R9, R0, R0   # 0x5242
        SHRI             R3, R3, 23   # 0x5246
        MOVI             R1, 24   # 0x524a
        LD_PRED_LOCAL    1, 228   # 0x524e
        SEL              R7, 0, R1, R12, R0   # 0x5252
        SUB              R3, R7, R3, R0   # 0x5256
        SHRI             R5, R5, 23   # 0x525a
        SEL              R7, 1, R1, R12, R0   # 0x525e
        C_SUB            R5, R7   # 0x5262
        C_ADD            R3, R5   # 0x5264
        SHRI             R5, R6, 23   # 0x5266
        C_ADD            R3, R5   # 0x526a
        MOVI             R8, 1   # 0x526c
        SUB              R5, R8, R3, R0   # 0x5270
        SETP_LT_NP       P0, R0, R1, R5   # 0x5274
        ST_PRED_LOCAL    1, 228   # 0x5278
        MOV_P            R5, 0, R1, R0, R0   # 0x527c
        FFMA_ACC_F0      R4, R2, R6   # 0x5280
        C_AND            R6, R14   # 0x5282
        ADDI             R2, R5, -1   # 0x5284
        SHL              R2, R8, R2, R0   # 0x5288
        SHL              R7, R8, R5, R0   # 0x528c
        ADDI             R7, R7, -1   # 0x5290
        MOVI48           R1, 8388608   # 0x5294
        OR               R8, R6, R1, R0   # 0x529a
        C_AND            R7, R8   # 0x529e
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x52a0
        ST_PRED_LOCAL    1, 232   # 0x52a4
        SETP_EQ_NP       P0, R0, R7, R2   # 0x52a8
        ST_PRED_LOCAL    1, 236   # 0x52ac
        SHR              R2, R8, R5, R0   # 0x52b0
        MOVI48           R8, 1065353216   # 0x52b4
        ANDI             R5, R2, 1   # 0x52ba
        SETP_NE_NPI      P0, R0, R5, 0   # 0x52be
        SETP_LT_F_NP     P1, R0, R12, R4   # 0x52c2
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x52c6
        PAND             P0, 2, 0   # 0x52ca
        POR              P0, 1, 0   # 0x52cc
        LD_PRED_LOCAL    2, 232   # 0x52ce
        PAND             P0, 1, 0   # 0x52d2
        ADDI             R3, R3, -127   # 0x52d4
        SHLI             R4, R3, 23   # 0x52d8
        C_OR             R4, R6   # 0x52dc
        MOVI             R6, 0   # 0x52de
        LD_PRED_LOCAL    2, 228   # 0x52e2
        POR              P0, 1, 0   # 0x52e6
        C_ADD            R4, R8   # 0x52e8
        ADDI_P           R2, 0, R2, 1   # 0x52ea
        LD_PRED_LOCAL    1, 228   # 0x52ee
        MOV_P            R2, 0, R6, R0, R0   # 0x52f2
        MOVI48           R1, 4294967169   # 0x52f6
        SETP_LT_NP       P0, R0, R1, R3   # 0x52fc
        MOV_P            R2, 0, R4, R0, R0   # 0x5300
        MOVI             R1, 127   # 0x5304
        SETP_LT_NP       P0, R0, R1, R3   # 0x5308
        MOVI48           R4, 2139095040   # 0x530c
        MOV_P            R2, 0, R4, R0, R0   # 0x5312
        LD_LOCAL         R5, 92   # 0x5316
        SETP_EQ_NP       P0, R0, R5, R4   # 0x531a
        MOV_P            R2, 0, R6, R0, R0   # 0x531e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x5322
        MOV_P            R2, 1, R6, R0, R0   # 0x5326
        LD_LOCAL         R1, 16   # 0x532a
        LD_LOCAL         R3, 52   # 0x532e
        C_XOR            R1, R3   # 0x5332
        MOVI48           R3, 2147483648   # 0x5334
        C_AND            R1, R3   # 0x533a
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x533c
        MOV_P            R2, 1, R4, R0, R0   # 0x5340
        SETP_EQ_NP       P1, R0, R0, R4   # 0x5344
        MOV_P            R2, 1, R4, R0, R0   # 0x5348
        C_OR             R2, R1   # 0x534c
        SEL              R1, 0, R11, R2, R0   # 0x534e
        MOV_P            R2, 1, R1, R0, R0   # 0x5352
        OR               R1, R0, R5, R0   # 0x5356
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x535a
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x535e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5362
        MOV_P            R2, 2, R11, R0, R0   # 0x5366
        MOV_P            R2, 1, R11, R0, R0   # 0x536a
        MOV_P            R2, 0, R11, R0, R0   # 0x536e
        MOVI             R0, 3   # 0x5372
L5376:  LD_LOCAL         R1, 12   # 0x5376
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x537a
        BRA_PRED         4, L538a   # 0x537e
        ST_LOCAL         R2, 12   # 0x5382
        ST_LOCAL         R0, 48   # 0x5386
L538a:  LD_LOCAL         R0, 20   # 0x538a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x538e
        BRA_PRED         4, L55aa   # 0x5392
        MOVI48           R0, 3212836864   # 0x5396
        LD_LOCAL         R1, 28   # 0x539c
        FSUB             R5, R0, R1, R0   # 0x53a0
        MOVI48           R0, 8388608   # 0x53a4
        LD_LOCAL         R12, 104   # 0x53aa
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x53ae
        ST_PRED_LOCAL    1, 228   # 0x53b2
        MOVI48           R9, 8388608   # 0x53b6
        LD_LOCAL         R0, 136   # 0x53bc
        SEL              R3, 0, R0, R12, R0   # 0x53c0
        AND              R1, R3, R14, R0   # 0x53c4
        OR               R6, R1, R8, R0   # 0x53c8
        RCP_F32          R1, R6, R0, R0   # 0x53cc
        FNEG_F0          R2, R6, R0, R0   # 0x53d0
        FFMA_F0          R4, R2, R1, R8   # 0x53d4
        FFMA_ACC_F0      R1, R1, R4   # 0x53d8
        C_MOV            R0, R5   # 0x53da
        ST_LOCAL         R0, 52   # 0x53dc
        FABS_F0          R4, R0, R0, R0   # 0x53e0
        C_FMUL           R4, R13   # 0x53e4
        FFMA_F0          R5, R2, R1, R8   # 0x53e6
        FFMA_F0          R7, R1, R5, R1   # 0x53ea
        AND              R1, R0, R11, R0   # 0x53ee
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x53f2
        SEL              R5, 1, R4, R1, R0   # 0x53f6
        AND              R4, R5, R14, R0   # 0x53fa
        C_OR             R4, R8   # 0x53fe
        FMUL             R8, R4, R7, R0   # 0x5400
        FFMA_F0          R9, R2, R8, R4   # 0x5404
        FFMA_F0          R7, R9, R7, R8   # 0x5408
        ADDI             R8, R7, -1   # 0x540c
        FSUB             R9, R7, R8, R0   # 0x5410
        MOVI48           R0, 1056964608   # 0x5414
        C_FMUL           R9, R0   # 0x541a
        FFMA_F0          R10, R2, R7, R4   # 0x541c
        FFMA_F0          R6, R6, R9, R10   # 0x5420
        ANDI             R9, R7, 1   # 0x5424
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5428
        SEL              R9, 2, R8, R7, R0   # 0x542c
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x5430
        SEL              R9, 0, R9, R7, R0   # 0x5434
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5438
        MOV_P            R9, 0, R8, R0, R0   # 0x543c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x5440
        SEL              R6, 0, R9, R7, R0   # 0x5444
        ADDI             R8, R7, 1   # 0x5448
        FSUB             R7, R8, R7, R0   # 0x544c
        C_FMUL           R7, R0   # 0x5450
        SEL              R9, 2, R8, R6, R0   # 0x5452
        FFMA_F0          R7, R2, R7, R10   # 0x5456
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x545a
        MOVI48           R11, 2147483647   # 0x545e
        SEL              R9, 0, R9, R6, R0   # 0x5464
        MOVI             R0, 0   # 0x5468
        SETP_LT_F_NP     P0, R0, R0, R7   # 0x546c
        MOV_P            R9, 0, R8, R0, R0   # 0x5470
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x5474
        MOV_P            R6, 0, R9, R0, R0   # 0x5478
        SHRI             R3, R3, 23   # 0x547c
        MOVI             R10, 24   # 0x5480
        LD_PRED_LOCAL    1, 228   # 0x5484
        SEL              R7, 0, R10, R0, R0   # 0x5488
        SUB              R3, R7, R3, R0   # 0x548c
        SHRI             R5, R5, 23   # 0x5490
        SEL              R7, 1, R10, R0, R0   # 0x5494
        C_SUB            R5, R7   # 0x5498
        C_ADD            R3, R5   # 0x549a
        SHRI             R5, R6, 23   # 0x549c
        C_ADD            R3, R5   # 0x54a0
        MOVI             R8, 1   # 0x54a2
        SUB              R5, R8, R3, R0   # 0x54a6
        SETP_LT_NP       P0, R0, R10, R5   # 0x54aa
        ST_PRED_LOCAL    1, 228   # 0x54ae
        MOV_P            R5, 0, R10, R0, R0   # 0x54b2
        FFMA_ACC_F0      R4, R2, R6   # 0x54b6
        C_AND            R6, R14   # 0x54b8
        ADDI             R2, R5, -1   # 0x54ba
        SHL              R2, R8, R2, R0   # 0x54be
        SHL              R7, R8, R5, R0   # 0x54c2
        ADDI             R7, R7, -1   # 0x54c6
        MOVI48           R8, 8388608   # 0x54ca
        C_OR             R8, R6   # 0x54d0
        C_AND            R7, R8   # 0x54d2
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x54d4
        ST_PRED_LOCAL    1, 232   # 0x54d8
        SETP_EQ_NP       P0, R0, R7, R2   # 0x54dc
        ST_PRED_LOCAL    1, 236   # 0x54e0
        SHR              R2, R8, R5, R0   # 0x54e4
        MOVI48           R7, 1065353216   # 0x54e8
        ANDI             R5, R2, 1   # 0x54ee
        SETP_NE_NPI      P0, R0, R5, 0   # 0x54f2
        SETP_LT_F_NP     P1, R0, R0, R4   # 0x54f6
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x54fa
        PAND             P0, 2, 0   # 0x54fe
        POR              P0, 1, 0   # 0x5500
        LD_PRED_LOCAL    2, 232   # 0x5502
        PAND             P0, 1, 0   # 0x5506
        ADDI             R3, R3, -127   # 0x5508
        SHLI             R4, R3, 23   # 0x550c
        C_OR             R4, R6   # 0x5510
        MOVI             R6, 0   # 0x5512
        LD_PRED_LOCAL    2, 228   # 0x5516
        POR              P0, 1, 0   # 0x551a
        C_ADD            R4, R7   # 0x551c
        ADDI_P           R2, 0, R2, 1   # 0x551e
        LD_PRED_LOCAL    1, 228   # 0x5522
        MOV_P            R2, 0, R6, R0, R0   # 0x5526
        MOVI48           R0, 4294967169   # 0x552a
        SETP_LT_NP       P0, R0, R0, R3   # 0x5530
        MOV_P            R2, 0, R4, R0, R0   # 0x5534
        MOVI             R0, 127   # 0x5538
        SETP_LT_NP       P0, R0, R0, R3   # 0x553c
        MOVI48           R4, 2139095040   # 0x5540
        MOV_P            R2, 0, R4, R0, R0   # 0x5546
        SETP_EQ_NP       P0, R0, R12, R4   # 0x554a
        MOV_P            R2, 0, R6, R0, R0   # 0x554e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5552
        MOV_P            R2, 1, R6, R0, R0   # 0x5556
        LD_LOCAL         R0, 20   # 0x555a
        LD_LOCAL         R3, 52   # 0x555e
        C_XOR            R0, R3   # 0x5562
        MOVI48           R3, 2147483648   # 0x5564
        C_AND            R0, R3   # 0x556a
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x556c
        MOV_P            R2, 1, R4, R0, R0   # 0x5570
        SETP_EQ_NP       P1, R0, R1, R4   # 0x5574
        MOV_P            R2, 1, R4, R0, R0   # 0x5578
        C_OR             R0, R2   # 0x557c
        SEL              R2, 0, R11, R0, R0   # 0x557e
        MOV_P            R0, 1, R2, R0, R0   # 0x5582
        OR               R2, R1, R12, R0   # 0x5586
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x558a
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x558e
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x5592
        MOV_P            R0, 2, R11, R0, R0   # 0x5596
        MOV_P            R0, 1, R11, R0, R0   # 0x559a
        MOV_P            R0, 0, R11, R0, R0   # 0x559e
        MOVI             R1, 4   # 0x55a2
        BRA              L57ba   # 0x55a6
L55aa:  MOVI48           R0, 1082130432   # 0x55aa
        LD_LOCAL         R1, 28   # 0x55b0
        FSUB             R5, R0, R1, R0   # 0x55b4
        MOVI48           R0, 8388608   # 0x55b8
        LD_LOCAL         R12, 104   # 0x55be
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x55c2
        ST_PRED_LOCAL    1, 228   # 0x55c6
        MOVI48           R9, 8388608   # 0x55ca
        LD_LOCAL         R0, 136   # 0x55d0
        SEL              R3, 0, R0, R12, R0   # 0x55d4
        AND              R1, R3, R14, R0   # 0x55d8
        OR               R6, R1, R8, R0   # 0x55dc
        RCP_F32          R1, R6, R0, R0   # 0x55e0
        FNEG_F0          R2, R6, R0, R0   # 0x55e4
        FFMA_F0          R4, R2, R1, R8   # 0x55e8
        FFMA_ACC_F0      R1, R1, R4   # 0x55ec
        C_MOV            R0, R5   # 0x55ee
        ST_LOCAL         R0, 52   # 0x55f0
        FABS_F0          R4, R0, R0, R0   # 0x55f4
        C_FMUL           R4, R13   # 0x55f8
        FFMA_F0          R5, R2, R1, R8   # 0x55fa
        FFMA_F0          R7, R1, R5, R1   # 0x55fe
        AND              R1, R0, R11, R0   # 0x5602
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x5606
        SEL              R5, 1, R4, R1, R0   # 0x560a
        AND              R4, R5, R14, R0   # 0x560e
        C_OR             R4, R8   # 0x5612
        FMUL             R8, R4, R7, R0   # 0x5614
        FFMA_F0          R9, R2, R8, R4   # 0x5618
        FFMA_F0          R7, R9, R7, R8   # 0x561c
        ADDI             R8, R7, -1   # 0x5620
        FSUB             R9, R7, R8, R0   # 0x5624
        MOVI48           R0, 1056964608   # 0x5628
        C_FMUL           R9, R0   # 0x562e
        FFMA_F0          R10, R2, R7, R4   # 0x5630
        FFMA_F0          R6, R6, R9, R10   # 0x5634
        ANDI             R9, R7, 1   # 0x5638
        SETP_NE_NPI      P2, R0, R9, 0   # 0x563c
        SEL              R9, 2, R8, R7, R0   # 0x5640
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x5644
        SEL              R9, 0, R9, R7, R0   # 0x5648
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x564c
        MOV_P            R9, 0, R8, R0, R0   # 0x5650
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x5654
        SEL              R6, 0, R9, R7, R0   # 0x5658
        ADDI             R8, R7, 1   # 0x565c
        FSUB             R7, R8, R7, R0   # 0x5660
        C_FMUL           R7, R0   # 0x5664
        SEL              R9, 2, R8, R6, R0   # 0x5666
        FFMA_F0          R7, R2, R7, R10   # 0x566a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x566e
        MOVI48           R11, 2147483647   # 0x5672
        SEL              R9, 0, R9, R6, R0   # 0x5678
        MOVI             R0, 0   # 0x567c
        SETP_LT_F_NP     P0, R0, R0, R7   # 0x5680
        MOV_P            R9, 0, R8, R0, R0   # 0x5684
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x5688
        MOV_P            R6, 0, R9, R0, R0   # 0x568c
        SHRI             R3, R3, 23   # 0x5690
        MOVI             R10, 24   # 0x5694
        LD_PRED_LOCAL    1, 228   # 0x5698
        SEL              R7, 0, R10, R0, R0   # 0x569c
        SUB              R3, R7, R3, R0   # 0x56a0
        SHRI             R5, R5, 23   # 0x56a4
        SEL              R7, 1, R10, R0, R0   # 0x56a8
        C_SUB            R5, R7   # 0x56ac
        C_ADD            R3, R5   # 0x56ae
        SHRI             R5, R6, 23   # 0x56b0
        C_ADD            R3, R5   # 0x56b4
        MOVI             R8, 1   # 0x56b6
        SUB              R5, R8, R3, R0   # 0x56ba
        SETP_LT_NP       P0, R0, R10, R5   # 0x56be
        ST_PRED_LOCAL    1, 228   # 0x56c2
        MOV_P            R5, 0, R10, R0, R0   # 0x56c6
        FFMA_ACC_F0      R4, R2, R6   # 0x56ca
        C_AND            R6, R14   # 0x56cc
        ADDI             R2, R5, -1   # 0x56ce
        SHL              R2, R8, R2, R0   # 0x56d2
        SHL              R7, R8, R5, R0   # 0x56d6
        ADDI             R7, R7, -1   # 0x56da
        MOVI48           R8, 8388608   # 0x56de
        C_OR             R8, R6   # 0x56e4
        C_AND            R7, R8   # 0x56e6
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x56e8
        ST_PRED_LOCAL    1, 232   # 0x56ec
        SETP_EQ_NP       P0, R0, R7, R2   # 0x56f0
        ST_PRED_LOCAL    1, 236   # 0x56f4
        SHR              R2, R8, R5, R0   # 0x56f8
        MOVI48           R7, 1065353216   # 0x56fc
        ANDI             R5, R2, 1   # 0x5702
        SETP_NE_NPI      P0, R0, R5, 0   # 0x5706
        SETP_LT_F_NP     P1, R0, R0, R4   # 0x570a
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x570e
        PAND             P0, 2, 0   # 0x5712
        POR              P0, 1, 0   # 0x5714
        LD_PRED_LOCAL    2, 232   # 0x5716
        PAND             P0, 1, 0   # 0x571a
        ADDI             R3, R3, -127   # 0x571c
        SHLI             R4, R3, 23   # 0x5720
        C_OR             R4, R6   # 0x5724
        MOVI             R6, 0   # 0x5726
        LD_PRED_LOCAL    2, 228   # 0x572a
        POR              P0, 1, 0   # 0x572e
        C_ADD            R4, R7   # 0x5730
        ADDI_P           R2, 0, R2, 1   # 0x5732
        LD_PRED_LOCAL    1, 228   # 0x5736
        MOV_P            R2, 0, R6, R0, R0   # 0x573a
        MOVI48           R0, 4294967169   # 0x573e
        SETP_LT_NP       P0, R0, R0, R3   # 0x5744
        MOV_P            R2, 0, R4, R0, R0   # 0x5748
        MOVI             R0, 127   # 0x574c
        SETP_LT_NP       P0, R0, R0, R3   # 0x5750
        MOVI48           R4, 2139095040   # 0x5754
        MOV_P            R2, 0, R4, R0, R0   # 0x575a
        SETP_EQ_NP       P0, R0, R12, R4   # 0x575e
        MOV_P            R2, 0, R6, R0, R0   # 0x5762
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5766
        MOV_P            R2, 1, R6, R0, R0   # 0x576a
        LD_LOCAL         R0, 20   # 0x576e
        LD_LOCAL         R3, 52   # 0x5772
        C_XOR            R0, R3   # 0x5776
        MOVI48           R3, 2147483648   # 0x5778
        C_AND            R0, R3   # 0x577e
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5780
        MOV_P            R2, 1, R4, R0, R0   # 0x5784
        SETP_EQ_NP       P1, R0, R1, R4   # 0x5788
        MOV_P            R2, 1, R4, R0, R0   # 0x578c
        C_OR             R0, R2   # 0x5790
        SEL              R2, 0, R11, R0, R0   # 0x5792
        MOV_P            R0, 1, R2, R0, R0   # 0x5796
        OR               R2, R1, R12, R0   # 0x579a
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x579e
        SETP_LT_U_NP     P1, R0, R4, R12   # 0x57a2
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x57a6
        MOV_P            R0, 2, R11, R0, R0   # 0x57aa
        MOV_P            R0, 1, R11, R0, R0   # 0x57ae
        MOV_P            R0, 0, R11, R0, R0   # 0x57b2
        MOVI             R1, 5   # 0x57b6
L57ba:  LD_LOCAL         R2, 12   # 0x57ba
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x57be
        LD_LOCAL         R2, 48   # 0x57c2
        BRA_PRED         4, L57d0   # 0x57c6
        ST_LOCAL         R0, 12   # 0x57ca
        C_MOV            R2, R1   # 0x57ce
L57d0:  MOVI             R0, 2   # 0x57d0
        SETP_LT_NP       P0, R0, R0, R2   # 0x57d4
        LD_LOCAL         R4, 96   # 0x57d8
        LD_LOCAL         R5, 100   # 0x57dc
        LD_LOCAL         R3, 120   # 0x57e0
        LD_LOCAL         R6, 88   # 0x57e4
        LD_LOCAL         R7, 112   # 0x57e8
        LD_LOCAL         R0, 16   # 0x57ec
        BRA_PRED         0, L581a   # 0x57f0
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x57f4
        LD_LOCAL         R1, 24   # 0x57f8
        BRA_PRED         0, L5858   # 0x57fc
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x5800
        BRA_PRED         0, L5892   # 0x5804
        C_MOV            R12, R2   # 0x5808
        SETP_EQ_NPI      P0, R0, R2, 2   # 0x580a
        BRA_PRED         4, L58e0   # 0x580e
        MOVI48           R4, 1065353216   # 0x5812
        C_BRA            L587a   # 0x5818
L581a:  SETP_EQ_NPI      P0, R0, R2, 3   # 0x581a
        LD_LOCAL         R1, 24   # 0x581e
        BRA_PRED         0, L5872   # 0x5822
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x5826
        BRA_PRED         0, L58ba   # 0x582a
        C_MOV            R12, R2   # 0x582e
        SETP_EQ_NPI      P0, R0, R2, 5   # 0x5830
        BRA_PRED         4, L58e0   # 0x5834
        MOVI48           R5, 3212836864   # 0x5838
        MOVI             R6, 0   # 0x583e
        MOVI             R7, 0   # 0x5842
        MOVI             R0, 0   # 0x5846
        ST_LOCAL         R0, 148   # 0x584a
        MOVI             R3, 0   # 0x584e
        MOVI             R4, 0   # 0x5852
        C_BRA            L58e0   # 0x5856
L5858:  C_MOV            R12, R2   # 0x5858
        MOVI             R4, 0   # 0x585a
        MOVI48           R3, 1065353216   # 0x585e
        MOVI48           R7, 1048576000   # 0x5864
        MOVI48           R6, 1061158912   # 0x586a
        C_BRA            L58aa   # 0x5870
L5872:  C_MOV            R12, R2   # 0x5872
        MOVI48           R4, 3212836864   # 0x5874
L587a:  MOVI             R3, 0   # 0x587a
        MOVI48           R6, 1061158912   # 0x587e
        MOVI48           R7, 1061158912   # 0x5884
        MOVI48           R0, 1061158912   # 0x588a
        C_BRA            L58b0   # 0x5890
L5892:  C_MOV            R12, R2   # 0x5892
        MOVI             R4, 0   # 0x5894
        MOVI48           R3, 3212836864   # 0x5898
        MOVI48           R7, 1061158912   # 0x589e
        MOVI48           R6, 1048576000   # 0x58a4
L58aa:  MOVI48           R0, 1048576000   # 0x58aa
L58b0:  ST_LOCAL         R0, 148   # 0x58b0
        MOVI             R5, 0   # 0x58b4
        C_BRA            L58e0   # 0x58b8
L58ba:  C_MOV            R12, R2   # 0x58ba
        MOVI48           R5, 1065353216   # 0x58bc
        MOVI             R3, 0   # 0x58c2
        MOVI48           R6, 1061158912   # 0x58c6
        MOVI48           R7, 1061158912   # 0x58cc
        MOVI48           R0, 1061158912   # 0x58d2
        ST_LOCAL         R0, 148   # 0x58d8
        MOVI             R4, 0   # 0x58dc
L58e0:  ST_LOCAL         R6, 88   # 0x58e0
        LD_LOCAL         R0, 28   # 0x58e4
        LD_LOCAL         R2, 20   # 0x58e8
        LD_LOCAL         R8, 12   # 0x58ec
        FFMA_F0          R9, R2, R8, R0   # 0x58f0
        LD_LOCAL         R0, 32   # 0x58f4
        LD_LOCAL         R2, 16   # 0x58f8
        FFMA_F0          R6, R2, R8, R0   # 0x58fc
        LD_LOCAL         R0, 36   # 0x5900
        FFMA_F0          R8, R1, R8, R0   # 0x5904
        MOVI48           R0, 4294967295   # 0x5908
        SETP_LT_NP       P0, R0, R0, R12   # 0x590e
        ST_LOCAL         R8, 52   # 0x5912
        ST_LOCAL         R6, 56   # 0x5916
        ST_LOCAL         R9, 48   # 0x591a
        BRA_PRED         4, L5940   # 0x591e
        MOVI             R0, 0   # 0x5922
        ST_LOCAL         R0, 60   # 0x5926
        MOVI             R2, 0   # 0x592a
        MOVI             R11, 0   # 0x592e
        MOVI             R10, 0   # 0x5932
        MOVI             R6, 0   # 0x5936
        C_MOV            R12, R3   # 0x593a
        BRA              L5c1e   # 0x593c
L5940:  MOVI             R0, 2   # 0x5940
        LD_GLOBAL        R0, R0, 28   # 0x5944
        LD_LOCAL         R1, 40   # 0x5948
        ST_LOCAL         R1, 40   # 0x594c
        MULI             R1, R1, 40   # 0x5950
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x5954
        FSUB             R3, R9, R2, R0   # 0x5958
        ST_LOCAL         R3, 100   # 0x595c
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x5960
        FSUB             R4, R6, R2, R0   # 0x5964
        ST_LOCAL         R4, 96   # 0x5968
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x596c
        FSUB             R2, R8, R2, R0   # 0x5970
        ST_LOCAL         R2, 12   # 0x5974
        FMUL             R2, R2, R2, R0   # 0x5978
        FFMA_ACC_F0      R2, R4, R4   # 0x597c
        FFMA_ACC_F0      R2, R3, R3   # 0x597e
        FMUL             R3, R2, R13, R0   # 0x5980
        MOVI48           R4, 8388608   # 0x5984
        SETP_LT_U_NP     P0, R0, R2, R4   # 0x598a
        MOVI48           R12, 8388608   # 0x598e
        SEL              R3, 0, R3, R2, R0   # 0x5994
        MOVI             R4, 0   # 0x5998
        SEL              R5, 0, R10, R4, R0   # 0x599c
        SHRI             R6, R3, 23   # 0x59a0
        SUB              R5, R6, R5, R0   # 0x59a4
        MOVI48           R4, 8388607   # 0x59a8
        C_AND            R3, R4   # 0x59ae
        ADDI             R5, R5, -127   # 0x59b0
        ANDI             R6, R5, 1   # 0x59b4
        SHLI             R6, R6, 23   # 0x59b8
        C_OR             R3, R6   # 0x59bc
        MOVI48           R4, 1065353216   # 0x59be
        C_ADD            R3, R4   # 0x59c4
        RSQRT_F32        R6, R3, R0, R0   # 0x59c6
        FMUL             R7, R3, R6, R0   # 0x59ca
        MOVI48           R9, 1056964608   # 0x59ce
        C_FMUL           R6, R9   # 0x59d4
        FNEG_F0          R8, R7, R0, R0   # 0x59d6
        FFMA_F0          R8, R8, R6, R9   # 0x59da
        FFMA_ACC_F0      R7, R7, R8   # 0x59de
        FNEG_F0          R9, R7, R0, R0   # 0x59e0
        FFMA_ACC_F0      R3, R9, R7   # 0x59e4
        FFMA_ACC_F0      R6, R6, R8   # 0x59e6
        FFMA_F0          R3, R3, R6, R7   # 0x59e8
        ANDI             R5, R5, 1022   # 0x59ec
        SHLI             R5, R5, 22   # 0x59f0
        C_ADD            R5, R3   # 0x59f4
        MOVI48           R7, 2139095040   # 0x59f6
        SETP_EQ_NP       P0, R0, R2, R7   # 0x59fc
        MOV_P            R5, 0, R2, R0, R0   # 0x5a00
        AND              R3, R2, R11, R0   # 0x5a04
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x5a08
        MOV_P            R5, 0, R2, R0, R0   # 0x5a0c
        SETP_LT_NPI      P0, R0, R2, 0   # 0x5a10
        SEL              R2, 0, R11, R5, R0   # 0x5a14
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5a18
        MOV_P            R5, 0, R2, R0, R0   # 0x5a1c
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x5a20
        MOV_P            R5, 0, R11, R0, R0   # 0x5a24
        AND              R2, R5, R11, R0   # 0x5a28
        FMUL             R3, R2, R13, R0   # 0x5a2c
        SETP_LT_U_NP     P0, R0, R2, R12   # 0x5a30
        SEL              R6, 0, R3, R2, R0   # 0x5a34
        MOVI48           R3, 8388607   # 0x5a38
        C_AND            R3, R6   # 0x5a3e
        OR               R7, R3, R4, R0   # 0x5a40
        RCP_F32          R8, R7, R0, R0   # 0x5a44
        FNEG_F0          R3, R7, R0, R0   # 0x5a48
        FFMA_F0          R9, R3, R8, R4   # 0x5a4c
        FFMA_ACC_F0      R8, R8, R9   # 0x5a50
        FFMA_F0          R9, R3, R8, R4   # 0x5a52
        FFMA_ACC_F0      R8, R8, R9   # 0x5a56
        FFMA_F0          R9, R3, R8, R4   # 0x5a58
        FFMA_ACC_F0      R8, R9, R8   # 0x5a5c
        ADDI             R9, R8, -1   # 0x5a5e
        MOVI             R14, 24   # 0x5a62
        FSUB             R10, R8, R9, R0   # 0x5a66
        MOVI48           R11, 1056964608   # 0x5a6a
        C_FMUL           R10, R11   # 0x5a70
        FFMA_F0          R11, R3, R8, R4   # 0x5a72
        FFMA_F0          R7, R7, R10, R11   # 0x5a76
        ANDI             R10, R8, 1   # 0x5a7a
        SETP_NE_NPI      P1, R0, R10, 0   # 0x5a7e
        SEL              R10, 1, R9, R8, R0   # 0x5a82
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x5a86
        SEL              R10, 2, R10, R8, R0   # 0x5a8a
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x5a8e
        MOV_P            R10, 2, R9, R0, R0   # 0x5a92
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x5a96
        SEL              R7, 2, R10, R8, R0   # 0x5a9a
        ADDI             R9, R8, 1   # 0x5a9e
        FSUB             R8, R9, R8, R0   # 0x5aa2
        MOVI48           R10, 1056964608   # 0x5aa6
        C_FMUL           R8, R10   # 0x5aac
        SEL              R10, 1, R9, R7, R0   # 0x5aae
        FFMA_F0          R8, R3, R8, R11   # 0x5ab2
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5ab6
        SEL              R10, 1, R10, R7, R0   # 0x5aba
        MOVI             R12, 0   # 0x5abe
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x5ac2
        MOV_P            R10, 1, R9, R0, R0   # 0x5ac6
        MOVI             R8, 0   # 0x5aca
        SETP_LT_F_NP     P1, R0, R8, R11   # 0x5ace
        MOV_P            R7, 1, R10, R0, R0   # 0x5ad2
        SHRI             R6, R6, 23   # 0x5ad6
        MOVI             R8, 0   # 0x5ada
        SEL              R8, 0, R14, R8, R0   # 0x5ade
        SUB              R6, R8, R6, R0   # 0x5ae2
        SHRI             R8, R7, 23   # 0x5ae6
        C_ADD            R6, R8   # 0x5aea
        MOVI48           R8, 4294967170   # 0x5aec
        C_SUB            R8, R6   # 0x5af2
        SETP_LT_NP       P0, R0, R14, R8   # 0x5af4
        ST_PRED_LOCAL    1, 228   # 0x5af8
        MOV_P            R8, 0, R14, R0, R0   # 0x5afc
        FFMA_F0          R9, R3, R7, R4   # 0x5b00
        MOVI48           R3, 8388607   # 0x5b04
        C_AND            R7, R3   # 0x5b0a
        ADDI             R3, R8, -1   # 0x5b0c
        MOVI             R11, 1   # 0x5b10
        SHL              R10, R11, R3, R0   # 0x5b14
        C_SHL            R11, R8   # 0x5b18
        MOVI48           R3, 8388608   # 0x5b1a
        OR               R12, R7, R3, R0   # 0x5b20
        MOVI48           R14, 8388607   # 0x5b24
        SHR              R3, R12, R8, R0   # 0x5b2a
        ADDI             R8, R11, -1   # 0x5b2e
        C_AND            R8, R12   # 0x5b32
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x5b34
        ST_PRED_LOCAL    1, 232   # 0x5b38
        MOVI48           R11, 2147483647   # 0x5b3c
        SETP_EQ_NP       P0, R0, R8, R10   # 0x5b42
        ST_PRED_LOCAL    1, 236   # 0x5b46
        SHLI             R8, R6, 23   # 0x5b4a
        C_OR             R7, R8   # 0x5b4e
        ANDI             R8, R3, 1   # 0x5b50
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5b54
        MOVI             R8, 0   # 0x5b58
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x5b5c
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x5b60
        PAND             P0, 2, 0   # 0x5b64
        POR              P0, 1, 0   # 0x5b66
        LD_PRED_LOCAL    2, 232   # 0x5b68
        PAND             P0, 1, 0   # 0x5b6c
        C_ADD            R7, R4   # 0x5b6e
        LD_PRED_LOCAL    2, 228   # 0x5b70
        POR              P0, 1, 0   # 0x5b74
        ADDI_P           R3, 0, R3, 1   # 0x5b76
        MOVI             R4, 0   # 0x5b7a
        LD_PRED_LOCAL    1, 228   # 0x5b7e
        MOV_P            R3, 0, R4, R0, R0   # 0x5b82
        MOVI48           R4, 4294967169   # 0x5b86
        SETP_LT_NP       P0, R0, R4, R6   # 0x5b8c
        MOV_P            R3, 0, R7, R0, R0   # 0x5b90
        MOVI             R4, 127   # 0x5b94
        SETP_LT_NP       P0, R0, R4, R6   # 0x5b98
        MOVI48           R7, 2139095040   # 0x5b9c
        MOV_P            R3, 0, R7, R0, R0   # 0x5ba2
        SETP_EQ_NP       P0, R0, R2, R7   # 0x5ba6
        MOVI             R4, 0   # 0x5baa
        MOV_P            R3, 0, R4, R0, R0   # 0x5bae
        LD_LOCAL         R4, 96   # 0x5bb2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x5bb6
        MOVI             R6, 0   # 0x5bba
        MOV_P            R3, 0, R7, R0, R0   # 0x5bbe
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x5bc2
        MOVI48           R2, 2147483648   # 0x5bc6
        C_AND            R2, R5   # 0x5bcc
        LD_LOCAL         R5, 100   # 0x5bce
        OR               R12, R3, R2, R0   # 0x5bd2
        MOV_P            R12, 0, R11, R0, R0   # 0x5bd6
        LD_LOCAL         R2, 40   # 0x5bda
        C_SHLI           R2, 2   # 0x5bde
        ADDI             R3, R2, 2560   # 0x5be0
        LD_GLOBAL_IDX    R10, R0, R1, 0, 36   # 0x5be4
        LD_GLOBAL_IDX    R11, R0, R1, 0, 32   # 0x5be8
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x5bec
        LD_GLOBAL_IDX    R7, R0, R1, 0, 24   # 0x5bf0
        ST_LOCAL         R7, 148   # 0x5bf4
        LD_GLOBAL_IDX    R7, R0, R1, 0, 20   # 0x5bf8
        LD_GLOBAL_IDX    R1, R0, R1, 0, 16   # 0x5bfc
        ST_LOCAL         R1, 88   # 0x5c00
        LD_LOCAL         R1, 24   # 0x5c04
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x5c08
        ST_LOCAL         R0, 60   # 0x5c0c
        LD_LOCAL         R0, 16   # 0x5c10
        C_FMUL           R5, R12   # 0x5c14
        C_FMUL           R4, R12   # 0x5c16
        LD_LOCAL         R0, 12   # 0x5c18
        C_FMUL           R12, R0   # 0x5c1c
L5c1e:  LD_LOCAL         R0, 156   # 0x5c1e
        C_FMUL           R11, R0   # 0x5c22
        ST_LOCAL         R11, 40   # 0x5c24
        LD_LOCAL         R0, 160   # 0x5c28
        FMUL             R8, R0, R2, R0   # 0x5c2c
        LD_LOCAL         R0, 152   # 0x5c30
        C_FMUL           R10, R0   # 0x5c34
        ST_LOCAL         R10, 12   # 0x5c36
        SETP_LT_F_NP     P0, R0, R6, R2   # 0x5c3a
        MOVI             R10, 2   # 0x5c3e
        ST_LOCAL         R4, 96   # 0x5c42
        ST_LOCAL         R5, 100   # 0x5c46
        ST_LOCAL         R12, 120   # 0x5c4a
        BRA_PRED         4, L5c6c   # 0x5c4e
        LD_LOCAL         R3, 124   # 0x5c52
        LD_LOCAL         R4, 128   # 0x5c56
        LD_LOCAL         R5, 132   # 0x5c5a
        LD_LOCAL         R0, 40   # 0x5c5e
        MOVI48           R11, 2147483647   # 0x5c62
        BRA              L70c0   # 0x5c68
L5c6c:  FMUL             R0, R1, R12, R0   # 0x5c6c
        LD_LOCAL         R1, 16   # 0x5c70
        FFMA_ACC_F0      R0, R4, R1   # 0x5c74
        LD_LOCAL         R1, 20   # 0x5c76
        FFMA_ACC_F0      R0, R5, R1   # 0x5c7a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5c7c
        FNEG_F0          R6, R5, R0, R0   # 0x5c80
        MOV_P            R6, 0, R5, R0, R0   # 0x5c84
        FNEG_F0          R1, R4, R0, R0   # 0x5c88
        MOV_P            R1, 0, R4, R0, R0   # 0x5c8c
        FNEG_F0          R9, R12, R0, R0   # 0x5c90
        MOV_P            R9, 0, R12, R0, R0   # 0x5c94
        LD_LOCAL         R2, 116   # 0x5c98
        SETP_LT_U_NPI    P0, R0, R2, 3   # 0x5c9c
        MOVI48           R11, 2147483647   # 0x5ca0
        ST_LOCAL         R1, 64   # 0x5ca6
        ST_LOCAL         R6, 68   # 0x5caa
        BRA_PRED         0, L5f1a   # 0x5cae
        LD_LOCAL         R1, 148   # 0x5cb2
        SETP_LT_F_NP     P0, R0, R1, R7   # 0x5cb6
        SEL              R4, 0, R7, R1, R0   # 0x5cba
        LD_LOCAL         R6, 88   # 0x5cbe
        SETP_LT_F_NP     P0, R0, R1, R6   # 0x5cc2
        SEL              R2, 0, R6, R4, R0   # 0x5cc6
        SETP_LT_F_NP     P0, R0, R7, R6   # 0x5cca
        MOV_P            R4, 0, R2, R0, R0   # 0x5cce
        LD_LOCAL         R3, 164   # 0x5cd2
        SHLI             R2, R3, 13   # 0x5cd6
        C_XOR            R2, R3   # 0x5cda
        SHRI             R3, R2, 17   # 0x5cdc
        C_XOR            R2, R3   # 0x5ce0
        SHLI             R3, R2, 5   # 0x5ce2
        C_XOR            R2, R3   # 0x5ce6
        ST_LOCAL         R2, 164   # 0x5ce8
        SHRI             R2, R2, 8   # 0x5cec
        CVT_F32_U32      R5, R2, R0, R0   # 0x5cf0
        MOVI48           R2, 864026624   # 0x5cf4
        C_FMUL           R5, R2   # 0x5cfa
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5cfc
        BRA_PRED         0, L5eea   # 0x5d00
        FABS_F0          R3, R4, R0, R0   # 0x5d04
        C_FMUL           R3, R13   # 0x5d08
        AND              R2, R4, R11, R0   # 0x5d0a
        MOVI48           R11, 8388608   # 0x5d0e
        ST_LOCAL         R6, 88   # 0x5d14
        C_MOV            R10, R7   # 0x5d18
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x5d1a
        SEL              R7, 0, R3, R2, R0   # 0x5d1e
        AND              R3, R7, R14, R0   # 0x5d22
        MOVI48           R6, 1065353216   # 0x5d26
        ST_LOCAL         R8, 72   # 0x5d2c
        OR               R8, R3, R6, R0   # 0x5d30
        ST_LOCAL         R10, 112   # 0x5d34
        ST_LOCAL         R9, 76   # 0x5d38
        RCP_F32          R9, R8, R0, R0   # 0x5d3c
        FNEG_F0          R3, R8, R0, R0   # 0x5d40
        FFMA_F0          R10, R3, R9, R6   # 0x5d44
        FFMA_ACC_F0      R9, R9, R10   # 0x5d48
        FFMA_F0          R10, R3, R9, R6   # 0x5d4a
        FFMA_ACC_F0      R9, R9, R10   # 0x5d4e
        FFMA_F0          R10, R3, R9, R6   # 0x5d50
        FFMA_ACC_F0      R9, R10, R9   # 0x5d54
        ADDI             R10, R9, -1   # 0x5d56
        FSUB             R11, R9, R10, R0   # 0x5d5a
        MOVI48           R12, 1056964608   # 0x5d5e
        C_FMUL           R11, R12   # 0x5d64
        FFMA_F0          R12, R3, R9, R6   # 0x5d66
        FFMA_F0          R8, R8, R11, R12   # 0x5d6a
        ANDI             R11, R9, 1   # 0x5d6e
        SETP_NE_NPI      P1, R0, R11, 0   # 0x5d72
        SEL              R11, 1, R10, R9, R0   # 0x5d76
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5d7a
        SEL              R11, 2, R11, R9, R0   # 0x5d7e
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x5d82
        MOV_P            R11, 2, R10, R0, R0   # 0x5d86
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x5d8a
        SEL              R8, 2, R11, R9, R0   # 0x5d8e
        ADDI             R10, R9, 1   # 0x5d92
        FSUB             R9, R10, R9, R0   # 0x5d96
        MOVI48           R11, 1056964608   # 0x5d9a
        C_FMUL           R9, R11   # 0x5da0
        SEL              R11, 1, R10, R8, R0   # 0x5da2
        FFMA_F0          R9, R3, R9, R12   # 0x5da6
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x5daa
        SEL              R11, 1, R11, R8, R0   # 0x5dae
        MOVI             R13, 0   # 0x5db2
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x5db6
        MOV_P            R11, 1, R10, R0, R0   # 0x5dba
        MOVI             R9, 0   # 0x5dbe
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x5dc2
        MOV_P            R8, 1, R11, R0, R0   # 0x5dc6
        SHRI             R7, R7, 23   # 0x5dca
        MOVI             R10, 0   # 0x5dce
        MOVI             R12, 24   # 0x5dd2
        SEL              R9, 0, R12, R10, R0   # 0x5dd6
        SUB              R7, R9, R7, R0   # 0x5dda
        SHRI             R9, R8, 23   # 0x5dde
        C_ADD            R7, R9   # 0x5de2
        MOVI48           R9, 4294967170   # 0x5de4
        C_SUB            R9, R7   # 0x5dea
        SETP_LT_NP       P0, R0, R12, R9   # 0x5dec
        ST_PRED_LOCAL    1, 228   # 0x5df0
        MOV_P            R9, 0, R12, R0, R0   # 0x5df4
        FFMA_F0          R11, R3, R8, R6   # 0x5df8
        C_AND            R8, R14   # 0x5dfc
        ADDI             R3, R9, -1   # 0x5dfe
        MOVI             R13, 1   # 0x5e02
        SHL              R12, R13, R3, R0   # 0x5e06
        C_SHL            R13, R9   # 0x5e0a
        MOVI48           R3, 8388608   # 0x5e0c
        OR               R14, R8, R3, R0   # 0x5e12
        SHR              R3, R14, R9, R0   # 0x5e16
        ADDI             R9, R13, -1   # 0x5e1a
        C_AND            R9, R14   # 0x5e1e
        MOVI48           R14, 8388607   # 0x5e20
        SETP_LT_U_NP     P0, R0, R12, R9   # 0x5e26
        ST_PRED_LOCAL    1, 232   # 0x5e2a
        MOVI48           R13, 1266679808   # 0x5e2e
        SETP_EQ_NP       P0, R0, R9, R12   # 0x5e34
        ST_PRED_LOCAL    1, 236   # 0x5e38
        LD_LOCAL         R9, 120   # 0x5e3c
        SHLI             R9, R7, 23   # 0x5e40
        C_OR             R8, R9   # 0x5e44
        ANDI             R9, R3, 1   # 0x5e46
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5e4a
        MOVI             R9, 0   # 0x5e4e
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x5e52
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x5e56
        PAND             P0, 2, 0   # 0x5e5a
        POR              P0, 1, 0   # 0x5e5c
        LD_PRED_LOCAL    2, 232   # 0x5e5e
        PAND             P0, 1, 0   # 0x5e62
        C_ADD            R8, R6   # 0x5e64
        LD_PRED_LOCAL    2, 228   # 0x5e66
        POR              P0, 1, 0   # 0x5e6a
        ADDI_P           R3, 0, R3, 1   # 0x5e6c
        LD_PRED_LOCAL    1, 228   # 0x5e70
        MOV_P            R3, 0, R10, R0, R0   # 0x5e74
        MOVI48           R6, 4294967169   # 0x5e78
        SETP_LT_NP       P0, R0, R6, R7   # 0x5e7e
        LD_LOCAL         R9, 76   # 0x5e82
        LD_LOCAL         R12, 112   # 0x5e86
        MOV_P            R3, 0, R8, R0, R0   # 0x5e8a
        LD_LOCAL         R8, 72   # 0x5e8e
        MOVI             R6, 127   # 0x5e92
        SETP_LT_NP       P0, R0, R6, R7   # 0x5e96
        MOVI48           R6, 2139095040   # 0x5e9a
        MOV_P            R3, 0, R6, R0, R0   # 0x5ea0
        SETP_EQ_NP       P0, R0, R2, R6   # 0x5ea4
        MOV_P            R3, 0, R10, R0, R0   # 0x5ea8
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x5eac
        C_MOV            R7, R12   # 0x5eb0
        LD_LOCAL         R12, 120   # 0x5eb2
        LD_LOCAL         R11, 88   # 0x5eb6
        MOV_P            R3, 0, R6, R0, R0   # 0x5eba
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x5ebe
        MOVI48           R2, 2147483648   # 0x5ec2
        C_AND            R2, R4   # 0x5ec8
        C_OR             R2, R3   # 0x5eca
        MOVI48           R3, 2147483647   # 0x5ecc
        MOV_P            R2, 0, R3, R0, R0   # 0x5ed2
        C_FMUL           R11, R2   # 0x5ed6
        ST_LOCAL         R11, 88   # 0x5ed8
        MOVI48           R11, 2147483647   # 0x5edc
        C_FMUL           R7, R2   # 0x5ee2
        C_FMUL           R1, R2   # 0x5ee4
        ST_LOCAL         R1, 148   # 0x5ee6
L5eea:  LD_LOCAL         R6, 48   # 0x5eea
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5eee
        LD_LOCAL         R4, 96   # 0x5ef2
        LD_LOCAL         R5, 100   # 0x5ef6
        LD_LOCAL         R1, 16   # 0x5efa
        BRA_PRED         4, L5f1e   # 0x5efe
        LD_LOCAL         R3, 124   # 0x5f02
        LD_LOCAL         R4, 128   # 0x5f06
        LD_LOCAL         R5, 132   # 0x5f0a
        LD_LOCAL         R1, 24   # 0x5f0e
        LD_LOCAL         R0, 40   # 0x5f12
        BRA              L70c0   # 0x5f16
L5f1a:  LD_LOCAL         R6, 48   # 0x5f1a
L5f1e:  LD_LOCAL         R2, 152   # 0x5f1e
        LD_LOCAL         R1, 148   # 0x5f22
        C_FMUL           R2, R1   # 0x5f26
        ST_LOCAL         R2, 152   # 0x5f28
        LD_LOCAL         R2, 156   # 0x5f2c
        C_FMUL           R2, R7   # 0x5f30
        ST_LOCAL         R2, 156   # 0x5f32
        LD_LOCAL         R2, 160   # 0x5f36
        LD_LOCAL         R1, 88   # 0x5f3a
        C_FMUL           R2, R1   # 0x5f3e
        ST_LOCAL         R2, 160   # 0x5f40
        LD_LOCAL         R1, 60   # 0x5f44
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x5f48
        BRA_PRED         0, L6654   # 0x5f4c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x5f50
        ST_LOCAL         R7, 112   # 0x5f54
        BRA_PRED         0, L66ba   # 0x5f58
        C_MOV            R11, R9   # 0x5f5c
        ST_LOCAL         R8, 72   # 0x5f5e
        LD_LOCAL         R0, 88   # 0x5f62
        ST_LOCAL         R0, 88   # 0x5f66
        MOVI48           R4, 864026624   # 0x5f6a
        MOVI48           R5, 3212836864   # 0x5f70
        LD_LOCAL         R7, 164   # 0x5f76
        MOVI48           R8, 1065353216   # 0x5f7a
L5f80:  SHLI             R0, R7, 13   # 0x5f80
        C_XOR            R0, R7   # 0x5f84
        SHRI             R1, R0, 17   # 0x5f86
        C_XOR            R0, R1   # 0x5f8a
        SHLI             R1, R0, 5   # 0x5f8c
        C_XOR            R1, R0   # 0x5f90
        SHLI             R0, R1, 13   # 0x5f92
        C_XOR            R0, R1   # 0x5f96
        SHRI             R2, R0, 17   # 0x5f98
        C_XOR            R0, R2   # 0x5f9c
        SHLI             R2, R0, 5   # 0x5f9e
        XOR              R7, R2, R0, R0   # 0x5fa2
        C_SHRI           R1, 8   # 0x5fa6
        SHRI             R0, R7, 8   # 0x5fa8
        CVT_F32_U32      R0, R0, R0, R0   # 0x5fac
        CVT_F32_U32      R1, R1, R0, R0   # 0x5fb0
        C_FMUL           R0, R4   # 0x5fb4
        C_FMUL           R1, R4   # 0x5fb6
        C_FADD           R0, R0   # 0x5fb8
        C_FADD           R1, R1   # 0x5fba
        C_FADD           R0, R5   # 0x5fbc
        C_FADD           R1, R5   # 0x5fbe
        FMUL             R2, R0, R0, R0   # 0x5fc0
        FFMA_ACC_F0      R2, R1, R1   # 0x5fc4
        SETP_LE_F_NP     P0, R0, R8, R2   # 0x5fc6
        BRA_PRED         0, L5f80   # 0x5fca
        ST_LOCAL         R7, 164   # 0x5fce
        MOVI48           R3, 1065353216   # 0x5fd2
        FSUB             R8, R3, R2, R0   # 0x5fd8
        FMUL             R2, R8, R13, R0   # 0x5fdc
        MOVI48           R3, 8388608   # 0x5fe0
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x5fe6
        SEL              R2, 0, R2, R8, R0   # 0x5fea
        MOVI             R10, 0   # 0x5fee
        MOVI             R3, 24   # 0x5ff2
        SEL              R3, 0, R3, R10, R0   # 0x5ff6
        SHRI             R4, R2, 23   # 0x5ffa
        SUB              R3, R4, R3, R0   # 0x5ffe
        C_AND            R2, R14   # 0x6002
        ADDI             R5, R3, -127   # 0x6004
        ANDI             R3, R5, 1   # 0x6008
        SHLI             R3, R3, 23   # 0x600c
        C_OR             R2, R3   # 0x6010
        MOVI48           R3, 1065353216   # 0x6012
        C_ADD            R2, R3   # 0x6018
        RSQRT_F32        R3, R2, R0, R0   # 0x601a
        FMUL             R4, R2, R3, R0   # 0x601e
        MOVI48           R6, 1056964608   # 0x6022
        C_FMUL           R3, R6   # 0x6028
        FNEG_F0          R7, R4, R0, R0   # 0x602a
        FFMA_F0          R7, R7, R3, R6   # 0x602e
        FFMA_ACC_F0      R4, R4, R7   # 0x6032
        FNEG_F0          R9, R4, R0, R0   # 0x6034
        FFMA_ACC_F0      R2, R9, R4   # 0x6038
        FFMA_ACC_F0      R3, R3, R7   # 0x603a
        FFMA_F0          R2, R2, R3, R4   # 0x603c
        ST_LOCAL         R2, 24   # 0x6040
        FABS_F0          R2, R12, R0, R0   # 0x6044
        MOVI48           R3, 1036831949   # 0x6048
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x604e
        MOVI48           R2, 1065353216   # 0x6052
        MOVI             R6, 0   # 0x6058
        SEL              R3, 0, R6, R2, R0   # 0x605c
        SEL              R4, 0, R2, R6, R0   # 0x6060
        ST_LOCAL         R11, 76   # 0x6064
        FMUL             R2, R4, R11, R0   # 0x6068
        LD_LOCAL         R7, 64   # 0x606c
        FMUL             R9, R3, R7, R0   # 0x6070
        FSUB             R12, R9, R2, R0   # 0x6074
        ST_LOCAL         R12, 20   # 0x6078
        LD_LOCAL         R2, 68   # 0x607c
        C_FMUL           R3, R2   # 0x6080
        FMUL             R9, R11, R6, R0   # 0x6082
        FSUB             R3, R9, R3, R0   # 0x6086
        C_FMUL           R4, R2   # 0x608a
        FMUL             R9, R7, R6, R0   # 0x608c
        FSUB             R2, R4, R9, R0   # 0x6090
        ST_LOCAL         R2, 16   # 0x6094
        FMUL             R9, R2, R2, R0   # 0x6098
        FFMA_ACC_F0      R9, R3, R3   # 0x609c
        FFMA_ACC_F0      R9, R12, R12   # 0x609e
        FMUL             R11, R9, R13, R0   # 0x60a0
        MOVI48           R2, 8388608   # 0x60a4
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x60aa
        SEL              R11, 0, R11, R9, R0   # 0x60ae
        MOVI             R4, 24   # 0x60b2
        SEL              R12, 0, R4, R10, R0   # 0x60b6
        SHRI             R13, R11, 23   # 0x60ba
        SUB              R12, R13, R12, R0   # 0x60be
        AND              R13, R11, R14, R0   # 0x60c2
        ADDI             R11, R12, -127   # 0x60c6
        ANDI             R12, R11, 1   # 0x60ca
        SHLI             R12, R12, 23   # 0x60ce
        C_OR             R12, R13   # 0x60d2
        MOVI48           R4, 1065353216   # 0x60d4
        C_ADD            R12, R4   # 0x60da
        RSQRT_F32        R13, R12, R0, R0   # 0x60dc
        FMUL             R14, R12, R13, R0   # 0x60e0
        MOVI48           R6, 1056964608   # 0x60e4
        C_FMUL           R13, R6   # 0x60ea
        FNEG_F0          R4, R14, R0, R0   # 0x60ec
        FFMA_F0          R4, R4, R13, R6   # 0x60f0
        FFMA_ACC_F0      R14, R14, R4   # 0x60f4
        FNEG_F0          R6, R14, R0, R0   # 0x60f6
        FFMA_F0          R6, R6, R14, R12   # 0x60fa
        FFMA_F0          R4, R13, R4, R13   # 0x60fe
        FFMA_F0          R4, R6, R4, R14   # 0x6102
        ANDI             R5, R5, 1022   # 0x6106
        SHLI             R5, R5, 22   # 0x610a
        LD_LOCAL         R6, 24   # 0x610e
        C_ADD            R5, R6   # 0x6112
        MOVI48           R7, 2139095040   # 0x6114
        SETP_EQ_NP       P0, R0, R8, R7   # 0x611a
        MOV_P            R5, 0, R8, R0, R0   # 0x611e
        MOVI48           R12, 2147483647   # 0x6122
        AND              R13, R8, R12, R0   # 0x6128
        ST_LOCAL         R13, 24   # 0x612c
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x6130
        MOV_P            R5, 0, R8, R0, R0   # 0x6134
        SETP_LT_NPI      P0, R0, R8, 0   # 0x6138
        SEL              R6, 0, R12, R5, R0   # 0x613c
        SETP_NE_NPI      P0, R0, R13, 0   # 0x6140
        MOV_P            R5, 0, R6, R0, R0   # 0x6144
        ANDI             R6, R11, 1022   # 0x6148
        SHLI             R6, R6, 22   # 0x614c
        ADD              R8, R4, R6, R0   # 0x6150
        SETP_EQ_NP       P0, R0, R9, R7   # 0x6154
        MOV_P            R8, 0, R9, R0, R0   # 0x6158
        AND              R4, R9, R12, R0   # 0x615c
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x6160
        MOV_P            R8, 0, R9, R0, R0   # 0x6164
        SETP_LT_NPI      P0, R0, R9, 0   # 0x6168
        SEL              R6, 0, R12, R8, R0   # 0x616c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6170
        MOV_P            R8, 0, R6, R0, R0   # 0x6174
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x6178
        MOV_P            R8, 0, R12, R0, R0   # 0x617c
        AND              R9, R8, R12, R0   # 0x6180
        MOVI48           R4, 1266679808   # 0x6184
        FMUL             R4, R9, R4, R0   # 0x618a
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x618e
        SEL              R12, 0, R4, R9, R0   # 0x6192
        MOVI48           R2, 8388607   # 0x6196
        AND              R4, R12, R2, R0   # 0x619c
        MOVI48           R2, 1065353216   # 0x61a0
        C_OR             R4, R2   # 0x61a6
        RCP_F32          R6, R4, R0, R0   # 0x61a8
        FNEG_F0          R11, R4, R0, R0   # 0x61ac
        FFMA_F0          R13, R11, R6, R2   # 0x61b0
        FFMA_ACC_F0      R6, R6, R13   # 0x61b4
        FFMA_F0          R13, R11, R6, R2   # 0x61b6
        FFMA_ACC_F0      R6, R6, R13   # 0x61ba
        FFMA_F0          R13, R11, R6, R2   # 0x61bc
        FFMA_ACC_F0      R6, R13, R6   # 0x61c0
        ADDI             R13, R6, -1   # 0x61c2
        FSUB             R14, R6, R13, R0   # 0x61c6
        MOVI48           R2, 1056964608   # 0x61ca
        C_FMUL           R14, R2   # 0x61d0
        MOVI48           R2, 1065353216   # 0x61d2
        FFMA_ACC_F0      R2, R11, R6   # 0x61d8
        FFMA_F0          R4, R4, R14, R2   # 0x61da
        ANDI             R14, R6, 1   # 0x61de
        SETP_NE_NPI      P1, R0, R14, 0   # 0x61e2
        SEL              R14, 1, R13, R6, R0   # 0x61e6
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x61ea
        SEL              R7, 2, R14, R6, R0   # 0x61ee
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x61f2
        MOV_P            R7, 2, R13, R0, R0   # 0x61f6
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x61fa
        SEL              R4, 2, R7, R6, R0   # 0x61fe
        ADDI             R7, R6, 1   # 0x6202
        FSUB             R6, R7, R6, R0   # 0x6206
        SEL              R13, 1, R7, R4, R0   # 0x620a
        MOVI48           R14, 1056964608   # 0x620e
        C_FMUL           R6, R14   # 0x6214
        FFMA_F0          R6, R11, R6, R2   # 0x6216
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x621a
        SEL              R13, 1, R13, R4, R0   # 0x621e
        MOVI             R14, 0   # 0x6222
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x6226
        MOV_P            R13, 1, R7, R0, R0   # 0x622a
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x622e
        MOV_P            R4, 1, R13, R0, R0   # 0x6232
        SHRI             R2, R12, 23   # 0x6236
        MOVI             R7, 24   # 0x623a
        SEL              R6, 0, R7, R10, R0   # 0x623e
        SUB              R2, R6, R2, R0   # 0x6242
        SHRI             R6, R4, 23   # 0x6246
        ADD              R12, R6, R2, R0   # 0x624a
        MOVI48           R2, 4294967170   # 0x624e
        C_SUB            R2, R12   # 0x6254
        SETP_LT_NP       P0, R0, R7, R2   # 0x6256
        ST_PRED_LOCAL    1, 228   # 0x625a
        MOV_P            R2, 0, R7, R0, R0   # 0x625e
        MOVI             R13, 1   # 0x6262
        SHL              R6, R13, R2, R0   # 0x6266
        ADDI             R6, R6, -1   # 0x626a
        MOVI48           R7, 1065353216   # 0x626e
        FFMA_ACC_F0      R7, R11, R4   # 0x6274
        MOVI48           R11, 8388607   # 0x6276
        C_AND            R4, R11   # 0x627c
        MOVI48           R11, 8388608   # 0x627e
        C_OR             R11, R4   # 0x6284
        C_AND            R6, R11   # 0x6286
        C_SHR            R11, R2   # 0x6288
        ADDI             R2, R2, -1   # 0x628a
        SHL              R2, R13, R2, R0   # 0x628e
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x6292
        ST_PRED_LOCAL    1, 232   # 0x6296
        MOVI48           R13, 1266679808   # 0x629a
        SETP_EQ_NP       P2, R0, R6, R2   # 0x62a0
        SHLI             R2, R12, 23   # 0x62a4
        C_OR             R2, R4   # 0x62a8
        ANDI             R4, R11, 1   # 0x62aa
        SETP_NE_NPI      P0, R0, R4, 0   # 0x62ae
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x62b2
        PAND             P0, 1, 0   # 0x62b6
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x62b8
        POR              P0, 1, 0   # 0x62bc
        PAND             P0, 2, 0   # 0x62be
        LD_PRED_LOCAL    2, 228   # 0x62c0
        POR              P0, 1, 0   # 0x62c4
        ADDI_P           R11, 0, R11, 1   # 0x62c6
        LD_PRED_LOCAL    1, 228   # 0x62ca
        MOV_P            R11, 0, R10, R0, R0   # 0x62ce
        MOVI48           R4, 1065353216   # 0x62d2
        C_ADD            R2, R4   # 0x62d8
        MOVI48           R4, 4294967169   # 0x62da
        SETP_LT_NP       P0, R0, R4, R12   # 0x62e0
        MOV_P            R11, 0, R2, R0, R0   # 0x62e4
        MOVI             R2, 127   # 0x62e8
        SETP_LT_NP       P0, R0, R2, R12   # 0x62ec
        MOVI48           R4, 2139095040   # 0x62f0
        MOV_P            R11, 0, R4, R0, R0   # 0x62f6
        SETP_EQ_NP       P0, R0, R9, R4   # 0x62fa
        MOV_P            R11, 0, R10, R0, R0   # 0x62fe
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x6302
        MOV_P            R11, 0, R4, R0, R0   # 0x6306
        MOVI48           R2, 2147483648   # 0x630a
        C_AND            R2, R8   # 0x6310
        C_OR             R2, R11   # 0x6312
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x6314
        MOVI48           R4, 2147483647   # 0x6318
        MOV_P            R2, 0, R4, R0, R0   # 0x631e
        LD_LOCAL         R14, 20   # 0x6322
        C_FMUL           R14, R2   # 0x6326
        C_FMUL           R3, R2   # 0x6328
        LD_LOCAL         R4, 16   # 0x632a
        C_FMUL           R2, R4   # 0x632e
        LD_LOCAL         R11, 64   # 0x6330
        FMUL             R4, R11, R2, R0   # 0x6334
        LD_LOCAL         R7, 76   # 0x6338
        FMUL             R6, R7, R3, R0   # 0x633c
        FSUB             R4, R6, R4, R0   # 0x6340
        FMUL             R6, R7, R14, R0   # 0x6344
        C_MOV            R9, R7   # 0x6348
        LD_LOCAL         R8, 68   # 0x634a
        FMUL             R7, R8, R2, R0   # 0x634e
        FSUB             R6, R7, R6, R0   # 0x6352
        FMUL             R7, R8, R3, R0   # 0x6356
        C_MOV            R12, R8   # 0x635a
        FMUL             R8, R11, R14, R0   # 0x635c
        FSUB             R7, R8, R7, R0   # 0x6360
        C_FMUL           R14, R1   # 0x6364
        C_FMUL           R3, R1   # 0x6366
        C_FMUL           R2, R1   # 0x6368
        FFMA_F0          R1, R7, R0, R2   # 0x636a
        FFMA_F0          R2, R6, R0, R3   # 0x636e
        FFMA_F0          R0, R4, R0, R14   # 0x6372
        MOVI48           R3, 953267991   # 0x6376
        LD_LOCAL         R4, 48   # 0x637c
        FFMA_ACC_F0      R4, R12, R3   # 0x6380
        ST_LOCAL         R4, 28   # 0x6382
        LD_LOCAL         R4, 56   # 0x6386
        FFMA_ACC_F0      R4, R11, R3   # 0x638a
        ST_LOCAL         R4, 32   # 0x638c
        LD_LOCAL         R4, 52   # 0x6390
        FFMA_F0          R3, R9, R3, R4   # 0x6394
        ST_LOCAL         R3, 36   # 0x6398
        LD_LOCAL         R3, 24   # 0x639c
        MOVI48           R4, 2139095040   # 0x63a0
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x63a6
        MOVI48           R3, 2147483647   # 0x63aa
        MOV_P            R5, 0, R3, R0, R0   # 0x63b0
        FFMA_ACC_F0      R0, R12, R5   # 0x63b4
        FFMA_F0          R12, R11, R5, R2   # 0x63b6
        FFMA_ACC_F0      R1, R9, R5   # 0x63ba
        ST_LOCAL         R1, 24   # 0x63bc
        FMUL             R1, R1, R1, R0   # 0x63c0
        FFMA_ACC_F0      R1, R12, R12   # 0x63c4
        FFMA_F0          R2, R0, R0, R1   # 0x63c6
        FMUL             R1, R2, R13, R0   # 0x63ca
        MOVI48           R8, 8388608   # 0x63ce
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x63d4
        SEL              R1, 0, R1, R2, R0   # 0x63d8
        MOVI             R3, 24   # 0x63dc
        SEL              R3, 0, R3, R10, R0   # 0x63e0
        SHRI             R4, R1, 23   # 0x63e4
        SUB              R3, R4, R3, R0   # 0x63e8
        MOVI48           R4, 8388607   # 0x63ec
        C_AND            R1, R4   # 0x63f2
        ADDI             R3, R3, -127   # 0x63f4
        ANDI             R4, R3, 1   # 0x63f8
        SHLI             R4, R4, 23   # 0x63fc
        C_OR             R1, R4   # 0x6400
        MOVI48           R4, 1065353216   # 0x6402
        C_ADD            R1, R4   # 0x6408
        RSQRT_F32        R4, R1, R0, R0   # 0x640a
        FMUL             R5, R1, R4, R0   # 0x640e
        MOVI48           R7, 1056964608   # 0x6412
        C_FMUL           R4, R7   # 0x6418
        FNEG_F0          R6, R5, R0, R0   # 0x641a
        FFMA_F0          R6, R6, R4, R7   # 0x641e
        MOVI48           R14, 1056964608   # 0x6422
        FFMA_ACC_F0      R5, R5, R6   # 0x6428
        FNEG_F0          R7, R5, R0, R0   # 0x642a
        FFMA_ACC_F0      R1, R7, R5   # 0x642e
        FFMA_ACC_F0      R4, R4, R6   # 0x6430
        FFMA_F0          R1, R1, R4, R5   # 0x6432
        ANDI             R3, R3, 1022   # 0x6436
        SHLI             R3, R3, 22   # 0x643a
        C_ADD            R1, R3   # 0x643e
        MOVI48           R6, 2139095040   # 0x6440
        SETP_EQ_NP       P0, R0, R2, R6   # 0x6446
        MOV_P            R1, 0, R2, R0, R0   # 0x644a
        MOVI48           R5, 2147483647   # 0x644e
        AND              R3, R2, R5, R0   # 0x6454
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6458
        MOV_P            R1, 0, R2, R0, R0   # 0x645c
        SETP_LT_NPI      P0, R0, R2, 0   # 0x6460
        SEL              R2, 0, R5, R1, R0   # 0x6464
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6468
        MOV_P            R1, 0, R2, R0, R0   # 0x646c
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x6470
        MOV_P            R1, 0, R5, R0, R0   # 0x6474
        AND              R2, R1, R5, R0   # 0x6478
        FMUL             R3, R2, R13, R0   # 0x647c
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x6480
        SEL              R4, 0, R3, R2, R0   # 0x6484
        MOVI48           R3, 8388607   # 0x6488
        C_AND            R3, R4   # 0x648e
        MOVI48           R5, 1065353216   # 0x6490
        C_OR             R5, R3   # 0x6496
        RCP_F32          R6, R5, R0, R0   # 0x6498
        FNEG_F0          R3, R5, R0, R0   # 0x649c
        MOVI48           R7, 1065353216   # 0x64a0
        FFMA_ACC_F0      R7, R3, R6   # 0x64a6
        FFMA_ACC_F0      R6, R6, R7   # 0x64a8
        MOVI48           R7, 1065353216   # 0x64aa
        FFMA_ACC_F0      R7, R3, R6   # 0x64b0
        FFMA_ACC_F0      R6, R6, R7   # 0x64b2
        MOVI48           R7, 1065353216   # 0x64b4
        FFMA_ACC_F0      R7, R3, R6   # 0x64ba
        FFMA_ACC_F0      R6, R7, R6   # 0x64bc
        ADDI             R7, R6, -1   # 0x64be
        FSUB             R8, R6, R7, R0   # 0x64c2
        C_FMUL           R8, R14   # 0x64c6
        MOVI48           R9, 1065353216   # 0x64c8
        FFMA_ACC_F0      R9, R3, R6   # 0x64ce
        FFMA_F0          R5, R5, R8, R9   # 0x64d0
        ANDI             R8, R6, 1   # 0x64d4
        SETP_NE_NPI      P1, R0, R8, 0   # 0x64d8
        SEL              R8, 1, R7, R6, R0   # 0x64dc
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x64e0
        SEL              R8, 2, R8, R6, R0   # 0x64e4
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x64e8
        MOV_P            R8, 2, R7, R0, R0   # 0x64ec
        SETP_LT_F_NPI    P2, R0, R9, 0   # 0x64f0
        SEL              R5, 2, R8, R6, R0   # 0x64f4
        ADDI             R7, R6, 1   # 0x64f8
        FSUB             R6, R7, R6, R0   # 0x64fc
        C_FMUL           R6, R14   # 0x6500
        SEL              R8, 1, R7, R5, R0   # 0x6502
        FFMA_F0          R6, R3, R6, R9   # 0x6506
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x650a
        SEL              R8, 1, R8, R5, R0   # 0x650e
        MOVI             R11, 0   # 0x6512
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x6516
        MOV_P            R8, 1, R7, R0, R0   # 0x651a
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x651e
        MOV_P            R5, 1, R8, R0, R0   # 0x6522
        SHRI             R4, R4, 23   # 0x6526
        MOVI             R7, 24   # 0x652a
        SEL              R6, 0, R7, R10, R0   # 0x652e
        SUB              R4, R6, R4, R0   # 0x6532
        SHRI             R6, R5, 23   # 0x6536
        C_ADD            R4, R6   # 0x653a
        MOVI48           R6, 4294967170   # 0x653c
        C_SUB            R6, R4   # 0x6542
        SETP_LT_NP       P0, R0, R7, R6   # 0x6544
        ST_PRED_LOCAL    1, 228   # 0x6548
        MOVI             R7, 24   # 0x654c
        MOV_P            R6, 0, R7, R0, R0   # 0x6550
        MOVI48           R7, 1065353216   # 0x6554
        FFMA_ACC_F0      R7, R3, R5   # 0x655a
        MOVI48           R3, 8388607   # 0x655c
        C_AND            R5, R3   # 0x6562
        ADDI             R3, R6, -1   # 0x6564
        MOVI             R9, 1   # 0x6568
        SHL              R8, R9, R3, R0   # 0x656c
        C_SHL            R9, R6   # 0x6570
        MOVI48           R14, 8388607   # 0x6572
        MOVI48           R3, 8388608   # 0x6578
        OR               R11, R5, R3, R0   # 0x657e
        SHR              R3, R11, R6, R0   # 0x6582
        ADDI             R6, R9, -1   # 0x6586
        C_AND            R6, R11   # 0x658a
        MOVI48           R11, 2147483647   # 0x658c
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x6592
        ST_PRED_LOCAL    1, 232   # 0x6596
        SETP_EQ_NP       P0, R0, R6, R8   # 0x659a
        ST_PRED_LOCAL    1, 236   # 0x659e
        MOVI48           R8, 1065353216   # 0x65a2
        SHLI             R6, R4, 23   # 0x65a8
        C_OR             R5, R6   # 0x65ac
        ANDI             R6, R3, 1   # 0x65ae
        SETP_NE_NPI      P0, R0, R6, 0   # 0x65b2
        MOVI             R6, 0   # 0x65b6
        SETP_LT_F_NP     P1, R0, R6, R7   # 0x65ba
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x65be
        PAND             P0, 2, 0   # 0x65c2
        POR              P0, 1, 0   # 0x65c4
        LD_PRED_LOCAL    2, 232   # 0x65c6
        PAND             P0, 1, 0   # 0x65ca
        C_ADD            R5, R8   # 0x65cc
        LD_PRED_LOCAL    2, 228   # 0x65ce
        POR              P0, 1, 0   # 0x65d2
        ADDI_P           R3, 0, R3, 1   # 0x65d4
        LD_PRED_LOCAL    1, 228   # 0x65d8
        MOV_P            R3, 0, R10, R0, R0   # 0x65dc
        MOVI48           R6, 4294967169   # 0x65e0
        SETP_LT_NP       P0, R0, R6, R4   # 0x65e6
        MOV_P            R3, 0, R5, R0, R0   # 0x65ea
        MOVI             R5, 127   # 0x65ee
        SETP_LT_NP       P0, R0, R5, R4   # 0x65f2
        MOVI48           R5, 2139095040   # 0x65f6
        MOV_P            R3, 0, R5, R0, R0   # 0x65fc
        SETP_EQ_NP       P0, R0, R2, R5   # 0x6600
        MOV_P            R3, 0, R10, R0, R0   # 0x6604
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x6608
        MOV_P            R3, 0, R5, R0, R0   # 0x660c
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x6610
        MOVI48           R2, 2147483648   # 0x6614
        C_AND            R1, R2   # 0x661a
        C_OR             R1, R3   # 0x661c
        MOV_P            R1, 0, R11, R0, R0   # 0x661e
        C_FMUL           R0, R1   # 0x6622
        ST_LOCAL         R0, 20   # 0x6624
        C_FMUL           R12, R1   # 0x6628
        ST_LOCAL         R12, 16   # 0x662a
        LD_LOCAL         R0, 24   # 0x662e
        C_FMUL           R1, R0   # 0x6632
        LD_LOCAL         R3, 124   # 0x6634
        LD_LOCAL         R4, 128   # 0x6638
        LD_LOCAL         R5, 132   # 0x663c
        LD_LOCAL         R2, 88   # 0x6640
        LD_LOCAL         R7, 112   # 0x6644
        LD_LOCAL         R0, 40   # 0x6648
        LD_LOCAL         R8, 72   # 0x664c
        BRA              L70c4   # 0x6650
L6654:  MOVI48           R1, 953267991   # 0x6654
        LD_LOCAL         R2, 68   # 0x665a
        FFMA_F0          R2, R2, R1, R6   # 0x665e
        ST_LOCAL         R2, 28   # 0x6662
        LD_LOCAL         R2, 56   # 0x6666
        LD_LOCAL         R6, 64   # 0x666a
        FFMA_ACC_F0      R2, R6, R1   # 0x666e
        ST_LOCAL         R2, 32   # 0x6670
        LD_LOCAL         R2, 52   # 0x6674
        FFMA_F0          R1, R9, R1, R2   # 0x6678
        ST_LOCAL         R1, 36   # 0x667c
        MOVI48           R1, 3221225472   # 0x6680
        C_FMUL           R0, R1   # 0x6686
        LD_LOCAL         R1, 20   # 0x6688
        FFMA_ACC_F0      R1, R5, R0   # 0x668c
        ST_LOCAL         R1, 20   # 0x668e
        LD_LOCAL         R1, 16   # 0x6692
        FFMA_ACC_F0      R1, R4, R0   # 0x6696
        ST_LOCAL         R1, 16   # 0x6698
        LD_LOCAL         R1, 24   # 0x669c
        FFMA_ACC_F0      R1, R12, R0   # 0x66a0
        MOVI             R10, 0   # 0x66a2
        LD_LOCAL         R3, 124   # 0x66a6
        LD_LOCAL         R4, 128   # 0x66aa
        LD_LOCAL         R5, 132   # 0x66ae
        LD_LOCAL         R0, 40   # 0x66b2
        BRA              L70c0   # 0x66b6
L66ba:  C_MOV            R3, R12   # 0x66ba
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x66bc
        MOVI48           R1, 1055100474   # 0x66c0
        MOVI48           R2, 1074790400   # 0x66c6
        LD_LOCAL         R11, 16   # 0x66cc
        SEL              R1, 0, R1, R2, R0   # 0x66d0
        ST_LOCAL         R1, 32   # 0x66d4
        LD_LOCAL         R2, 24   # 0x66d8
        FMUL             R1, R2, R9, R0   # 0x66dc
        LD_LOCAL         R7, 64   # 0x66e0
        FFMA_ACC_F0      R1, R11, R7   # 0x66e4
        LD_LOCAL         R7, 20   # 0x66e6
        LD_LOCAL         R10, 68   # 0x66ea
        FFMA_F0          R12, R7, R10, R1   # 0x66ee
        MOVI48           R1, 3221225472   # 0x66f2
        ST_LOCAL         R0, 36   # 0x66f8
        FMUL             R1, R0, R1, R0   # 0x66fc
        FFMA_ACC_F0      R7, R5, R1   # 0x6700
        ST_LOCAL         R7, 60   # 0x6702
        FFMA_F0          R7, R4, R1, R11   # 0x6706
        ST_LOCAL         R7, 80   # 0x670a
        FFMA_F0          R1, R3, R1, R2   # 0x670e
        ST_LOCAL         R1, 92   # 0x6712
        C_MOV            R1, R2   # 0x6716
        ST_LOCAL         R12, 28   # 0x6718
        FMUL             R4, R12, R12, R0   # 0x671c
        MOVI48           R2, 1065353216   # 0x6720
        FSUB             R4, R2, R4, R0   # 0x6726
        LD_LOCAL         R0, 32   # 0x672a
        C_FMUL           R4, R0   # 0x672e
        FSUB             R7, R2, R4, R0   # 0x6730
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x6734
        C_MOV            R12, R5   # 0x6738
        BRA_PRED         0, L6d96   # 0x673a
        LD_LOCAL         R0, 64   # 0x673e
        ST_LOCAL         R9, 76   # 0x6742
        ST_LOCAL         R8, 72   # 0x6746
        LD_LOCAL         R3, 112   # 0x674a
        LD_LOCAL         R3, 88   # 0x674e
        ST_LOCAL         R3, 88   # 0x6752
        FMUL             R3, R7, R13, R0   # 0x6756
        MOVI48           R4, 8388608   # 0x675a
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x6760
        SEL              R3, 0, R3, R7, R0   # 0x6764
        MOVI             R11, 24   # 0x6768
        MOVI             R4, 0   # 0x676c
        SEL              R4, 0, R11, R4, R0   # 0x6770
        SHRI             R5, R3, 23   # 0x6774
        SUB              R4, R5, R4, R0   # 0x6778
        C_AND            R3, R14   # 0x677c
        ADDI             R4, R4, -127   # 0x677e
        ANDI             R5, R4, 1   # 0x6782
        SHLI             R5, R5, 23   # 0x6786
        C_OR             R3, R5   # 0x678a
        C_ADD            R3, R2   # 0x678c
        RSQRT_F32        R5, R3, R0, R0   # 0x678e
        FMUL             R6, R3, R5, R0   # 0x6792
        C_MOV            R9, R1   # 0x6796
        MOVI48           R0, 1056964608   # 0x6798
        C_FMUL           R5, R0   # 0x679e
        C_MOV            R10, R7   # 0x67a0
        FNEG_F0          R7, R6, R0, R0   # 0x67a2
        FFMA_F0          R7, R7, R5, R0   # 0x67a6
        FFMA_ACC_F0      R6, R6, R7   # 0x67aa
        FNEG_F0          R8, R6, R0, R0   # 0x67ac
        FFMA_ACC_F0      R3, R8, R6   # 0x67b0
        FFMA_ACC_F0      R5, R5, R7   # 0x67b2
        FFMA_F0          R3, R3, R5, R6   # 0x67b4
        ANDI             R4, R4, 1022   # 0x67b8
        SHLI             R4, R4, 22   # 0x67bc
        C_ADD            R3, R4   # 0x67c0
        MOVI48           R1, 2139095040   # 0x67c2
        SETP_EQ_NP       P0, R0, R10, R1   # 0x67c8
        MOV_P            R3, 0, R10, R0, R0   # 0x67cc
        MOVI48           R2, 2147483647   # 0x67d0
        AND              R4, R10, R2, R0   # 0x67d6
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x67da
        MOV_P            R3, 0, R10, R0, R0   # 0x67de
        ST_LOCAL         R10, 104   # 0x67e2
        SETP_LT_NPI      P0, R0, R10, 0   # 0x67e6
        SEL              R5, 0, R2, R3, R0   # 0x67ea
        SETP_NE_NPI      P0, R0, R4, 0   # 0x67ee
        MOV_P            R3, 0, R5, R0, R0   # 0x67f2
        LD_LOCAL         R0, 36   # 0x67f6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x67fa
        MOVI48           R0, 1059760811   # 0x67fe
        MOVI48           R5, 1069547520   # 0x6804
        SEL              R0, 0, R0, R5, R0   # 0x680a
        POR              P1, 0, 0   # 0x680e
        ST_PRED_LOCAL    2, 224   # 0x6810
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x6814
        MOV_P            R3, 0, R2, R0, R0   # 0x6818
        C_FMUL           R9, R0   # 0x681c
        LD_LOCAL         R4, 16   # 0x681e
        C_FMUL           R4, R0   # 0x6822
        LD_LOCAL         R5, 20   # 0x6824
        C_FMUL           R5, R0   # 0x6828
        LD_LOCAL         R2, 28   # 0x682a
        C_FMUL           R0, R2   # 0x682e
        C_FADD           R0, R3   # 0x6830
        FNEG_F0          R3, R0, R0, R0   # 0x6832
        MOV_P            R3, 1, R0, R0, R0   # 0x6836
        FMUL             R0, R12, R3, R0   # 0x683a
        FSUB             R6, R5, R0, R0   # 0x683e
        ST_LOCAL         R6, 16   # 0x6842
        LD_LOCAL         R0, 96   # 0x6846
        FMUL             R0, R0, R3, R0   # 0x684a
        FSUB             R5, R4, R0, R0   # 0x684e
        LD_LOCAL         R0, 120   # 0x6852
        C_FMUL           R3, R0   # 0x6856
        FSUB             R2, R9, R3, R0   # 0x6858
        FMUL             R4, R2, R2, R0   # 0x685c
        FFMA_ACC_F0      R4, R5, R5   # 0x6860
        FFMA_F0          R7, R6, R6, R4   # 0x6862
        FMUL             R4, R7, R13, R0   # 0x6866
        MOVI48           R3, 8388608   # 0x686a
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x6870
        SEL              R4, 0, R4, R7, R0   # 0x6874
        MOVI             R0, 0   # 0x6878
        SEL              R6, 0, R11, R0, R0   # 0x687c
        SHRI             R8, R4, 23   # 0x6880
        SUB              R6, R8, R6, R0   # 0x6884
        C_AND            R4, R14   # 0x6888
        ADDI             R6, R6, -127   # 0x688a
        ANDI             R8, R6, 1   # 0x688e
        SHLI             R8, R8, 23   # 0x6892
        C_OR             R4, R8   # 0x6896
        MOVI48           R0, 1065353216   # 0x6898
        C_ADD            R4, R0   # 0x689e
        RSQRT_F32        R8, R4, R0, R0   # 0x68a0
        FMUL             R9, R4, R8, R0   # 0x68a4
        MOVI48           R0, 1056964608   # 0x68a8
        C_FMUL           R8, R0   # 0x68ae
        FNEG_F0          R10, R9, R0, R0   # 0x68b0
        FFMA_F0          R10, R10, R8, R0   # 0x68b4
        FFMA_ACC_F0      R9, R9, R10   # 0x68b8
        MOVI48           R0, 2147483647   # 0x68ba
        FNEG_F0          R11, R9, R0, R0   # 0x68c0
        FFMA_ACC_F0      R4, R11, R9   # 0x68c4
        FFMA_ACC_F0      R8, R8, R10   # 0x68c6
        FFMA_F0          R4, R4, R8, R9   # 0x68c8
        ANDI             R6, R6, 1022   # 0x68cc
        SHLI             R6, R6, 22   # 0x68d0
        C_ADD            R4, R6   # 0x68d4
        SETP_EQ_NP       P0, R0, R7, R1   # 0x68d6
        MOV_P            R4, 0, R7, R0, R0   # 0x68da
        AND              R6, R7, R0, R0   # 0x68de
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x68e2
        MOV_P            R4, 0, R7, R0, R0   # 0x68e6
        SETP_LT_NPI      P0, R0, R7, 0   # 0x68ea
        SEL              R7, 0, R0, R4, R0   # 0x68ee
        SETP_NE_NPI      P0, R0, R6, 0   # 0x68f2
        MOV_P            R4, 0, R7, R0, R0   # 0x68f6
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x68fa
        MOV_P            R4, 0, R0, R0, R0   # 0x68fe
        AND              R7, R4, R0, R0   # 0x6902
        FMUL             R6, R7, R13, R0   # 0x6906
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x690a
        SEL              R9, 1, R6, R7, R0   # 0x690e
        AND              R6, R9, R14, R0   # 0x6912
        MOVI48           R0, 1065353216   # 0x6916
        C_OR             R6, R0   # 0x691c
        RCP_F32          R10, R6, R0, R0   # 0x691e
        FNEG_F0          R8, R6, R0, R0   # 0x6922
        FFMA_F0          R11, R8, R10, R0   # 0x6926
        FFMA_ACC_F0      R10, R10, R11   # 0x692a
        FFMA_F0          R11, R8, R10, R0   # 0x692c
        FFMA_ACC_F0      R10, R10, R11   # 0x6930
        FFMA_F0          R11, R8, R10, R0   # 0x6932
        FFMA_F0          R11, R11, R10, R10   # 0x6936
        ADDI             R10, R11, -1   # 0x693a
        FSUB             R12, R11, R10, R0   # 0x693e
        MOVI48           R3, 1056964608   # 0x6942
        C_FMUL           R12, R3   # 0x6948
        FFMA_F0          R13, R8, R11, R0   # 0x694a
        FFMA_F0          R6, R6, R12, R13   # 0x694e
        ANDI             R12, R11, 1   # 0x6952
        SETP_NE_NPI      P2, R0, R12, 0   # 0x6956
        SEL              R12, 2, R10, R11, R0   # 0x695a
        MOVI             R1, 1   # 0x695e
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x6962
        SEL              R12, 0, R12, R11, R0   # 0x6966
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x696a
        MOV_P            R12, 0, R10, R0, R0   # 0x696e
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x6972
        SEL              R10, 0, R12, R11, R0   # 0x6976
        ADDI             R6, R11, 1   # 0x697a
        FSUB             R11, R6, R11, R0   # 0x697e
        SEL              R12, 2, R6, R10, R0   # 0x6982
        C_FMUL           R11, R3   # 0x6986
        FFMA_F0          R11, R8, R11, R13   # 0x6988
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x698c
        SEL              R12, 0, R12, R10, R0   # 0x6990
        MOVI             R0, 0   # 0x6994
        SETP_LT_F_NP     P0, R0, R0, R11   # 0x6998
        MOV_P            R12, 0, R6, R0, R0   # 0x699c
        SETP_LT_F_NP     P0, R0, R0, R13   # 0x69a0
        MOV_P            R10, 0, R12, R0, R0   # 0x69a4
        SHRI             R6, R9, 23   # 0x69a8
        MOVI             R12, 24   # 0x69ac
        SEL              R9, 1, R12, R0, R0   # 0x69b0
        MOVI             R3, 0   # 0x69b4
        SUB              R6, R9, R6, R0   # 0x69b8
        SHRI             R9, R10, 23   # 0x69bc
        ADD              R11, R9, R6, R0   # 0x69c0
        MOVI48           R0, 4294967170   # 0x69c4
        SUB              R6, R0, R11, R0   # 0x69ca
        SETP_LT_NP       P0, R0, R12, R6   # 0x69ce
        ST_PRED_LOCAL    1, 232   # 0x69d2
        MOVI             R0, 24   # 0x69d6
        MOV_P            R6, 0, R0, R0, R0   # 0x69da
        ADDI             R9, R6, -1   # 0x69de
        SHL              R12, R1, R9, R0   # 0x69e2
        SHL              R13, R1, R6, R0   # 0x69e6
        MOVI48           R0, 8388607   # 0x69ea
        AND              R14, R10, R0, R0   # 0x69f0
        MOVI48           R0, 8388608   # 0x69f4
        OR               R1, R14, R0, R0   # 0x69fa
        SHR              R9, R1, R6, R0   # 0x69fe
        ADDI             R6, R13, -1   # 0x6a02
        C_AND            R1, R6   # 0x6a06
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x6a08
        ST_PRED_LOCAL    1, 236   # 0x6a0c
        SETP_EQ_NP       P0, R0, R1, R12   # 0x6a10
        ST_PRED_LOCAL    1, 240   # 0x6a14
        SHLI             R1, R11, 23   # 0x6a18
        C_OR             R1, R14   # 0x6a1c
        MOVI48           R12, 1056964608   # 0x6a1e
        MOVI48           R0, 1065353216   # 0x6a24
        FFMA_F0          R6, R8, R10, R0   # 0x6a2a
        ANDI             R8, R9, 1   # 0x6a2e
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6a32
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x6a36
        MOVI48           R8, 1065353216   # 0x6a3a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6a40
        PAND             P0, 2, 0   # 0x6a44
        POR              P0, 1, 0   # 0x6a46
        LD_PRED_LOCAL    2, 236   # 0x6a48
        PAND             P0, 1, 0   # 0x6a4c
        C_ADD            R1, R8   # 0x6a4e
        LD_PRED_LOCAL    2, 232   # 0x6a50
        POR              P0, 1, 0   # 0x6a54
        ADDI_P           R9, 0, R9, 1   # 0x6a56
        LD_PRED_LOCAL    1, 232   # 0x6a5a
        MOV_P            R9, 0, R3, R0, R0   # 0x6a5e
        MOVI48           R0, 4294967169   # 0x6a62
        SETP_LT_NP       P0, R0, R0, R11   # 0x6a68
        MOV_P            R9, 0, R1, R0, R0   # 0x6a6c
        MOVI             R0, 127   # 0x6a70
        SETP_LT_NP       P0, R0, R0, R11   # 0x6a74
        MOVI48           R10, 2147483647   # 0x6a78
        MOVI48           R0, 2139095040   # 0x6a7e
        MOV_P            R9, 0, R0, R0, R0   # 0x6a84
        SETP_EQ_NP       P0, R0, R7, R0   # 0x6a88
        MOV_P            R9, 0, R3, R0, R0   # 0x6a8c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x6a90
        MOV_P            R9, 0, R0, R0, R0   # 0x6a94
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x6a98
        MOVI48           R0, 2147483648   # 0x6a9c
        AND              R1, R4, R0, R0   # 0x6aa2
        OR               R4, R9, R1, R0   # 0x6aa6
        MOV_P            R4, 0, R10, R0, R0   # 0x6aaa
        C_FMUL           R5, R4   # 0x6aae
        C_FMUL           R2, R4   # 0x6ab0
        ST_LOCAL         R2, 24   # 0x6ab2
        LD_LOCAL         R0, 120   # 0x6ab6
        FMUL             R1, R0, R2, R0   # 0x6aba
        ST_LOCAL         R5, 20   # 0x6abe
        LD_LOCAL         R0, 96   # 0x6ac2
        FFMA_ACC_F0      R1, R5, R0   # 0x6ac6
        LD_LOCAL         R0, 16   # 0x6ac8
        C_FMUL           R4, R0   # 0x6acc
        LD_LOCAL         R0, 100   # 0x6ace
        FFMA_ACC_F0      R1, R4, R0   # 0x6ad2
        LD_LOCAL         R0, 28   # 0x6ad4
        FNEG_F0          R2, R0, R0, R0   # 0x6ad8
        LD_PRED_LOCAL    1, 228   # 0x6adc
        MOV_P            R1, 0, R2, R0, R0   # 0x6ae0
        LD_LOCAL         R0, 164   # 0x6ae4
        SHLI             R2, R0, 13   # 0x6ae8
        C_XOR            R2, R0   # 0x6aec
        SHRI             R5, R2, 17   # 0x6aee
        C_XOR            R2, R5   # 0x6af2
        SHLI             R5, R2, 5   # 0x6af4
        XOR              R0, R5, R2, R0   # 0x6af8
        ST_LOCAL         R0, 164   # 0x6afc
        SHRI             R2, R0, 8   # 0x6b00
        CVT_F32_U32      R2, R2, R0, R0   # 0x6b04
        MOVI48           R0, 864026624   # 0x6b08
        C_FMUL           R2, R0   # 0x6b0e
        FSUB             R1, R8, R1, R0   # 0x6b10
        FMUL             R5, R1, R1, R0   # 0x6b14
        MOVI48           R0, 1064682127   # 0x6b18
        FMUL             R6, R5, R0, R0   # 0x6b1e
        C_FMUL           R5, R6   # 0x6b22
        C_FMUL           R5, R1   # 0x6b24
        MOVI48           R0, 1025758986   # 0x6b26
        C_FADD           R5, R0   # 0x6b2c
        FMUL             R7, R5, R12, R0   # 0x6b2e
        MOVI48           R0, 1048576000   # 0x6b32
        C_FADD           R7, R0   # 0x6b38
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x6b3a
        BRA_PRED         4, L6dec   # 0x6b3e
        MOVI48           R0, 953267991   # 0x6b42
        LD_LOCAL         R1, 48   # 0x6b48
        LD_LOCAL         R2, 68   # 0x6b4c
        FFMA_ACC_F0      R1, R2, R0   # 0x6b50
        ST_LOCAL         R1, 28   # 0x6b52
        LD_LOCAL         R1, 56   # 0x6b56
        LD_LOCAL         R2, 64   # 0x6b5a
        FFMA_ACC_F0      R1, R2, R0   # 0x6b5e
        ST_LOCAL         R1, 32   # 0x6b60
        LD_LOCAL         R1, 52   # 0x6b64
        LD_LOCAL         R2, 76   # 0x6b68
        FFMA_F0          R0, R2, R0, R1   # 0x6b6c
        ST_LOCAL         R0, 36   # 0x6b70
        FABS_F0          R1, R7, R0, R0   # 0x6b74
        MOVI48           R9, 1266679808   # 0x6b78
        C_FMUL           R1, R9   # 0x6b7e
        AND              R0, R7, R10, R0   # 0x6b80
        MOVI48           R2, 8388608   # 0x6b84
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x6b8a
        ST_PRED_LOCAL    1, 228   # 0x6b8e
        MOVI48           R13, 8388608   # 0x6b92
        SEL              R4, 0, R1, R0, R0   # 0x6b98
        MOVI48           R1, 8388607   # 0x6b9c
        C_AND            R1, R4   # 0x6ba2
        MOVI48           R14, 8388607   # 0x6ba4
        C_OR             R1, R8   # 0x6baa
        RCP_F32          R2, R1, R0, R0   # 0x6bac
        FNEG_F0          R3, R1, R0, R0   # 0x6bb0
        FFMA_F0          R6, R3, R2, R8   # 0x6bb4
        FFMA_ACC_F0      R2, R2, R6   # 0x6bb8
        FABS_F0          R6, R5, R0, R0   # 0x6bba
        C_FMUL           R6, R9   # 0x6bbe
        MOVI48           R11, 1065353216   # 0x6bc0
        FFMA_F0          R8, R3, R2, R11   # 0x6bc6
        FFMA_F0          R9, R2, R8, R2   # 0x6bca
        AND              R2, R5, R10, R0   # 0x6bce
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x6bd2
        SEL              R8, 1, R6, R2, R0   # 0x6bd6
        AND              R6, R8, R14, R0   # 0x6bda
        C_OR             R6, R11   # 0x6bde
        FMUL             R10, R6, R9, R0   # 0x6be0
        FFMA_F0          R11, R3, R10, R6   # 0x6be4
        FFMA_F0          R9, R11, R9, R10   # 0x6be8
        ADDI             R10, R9, -1   # 0x6bec
        FSUB             R11, R9, R10, R0   # 0x6bf0
        C_FMUL           R11, R12   # 0x6bf4
        MOVI48           R14, 1056964608   # 0x6bf6
        FFMA_F0          R12, R3, R9, R6   # 0x6bfc
        FFMA_F0          R1, R1, R11, R12   # 0x6c00
        ANDI             R11, R9, 1   # 0x6c04
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6c08
        SEL              R11, 2, R10, R9, R0   # 0x6c0c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x6c10
        SEL              R11, 0, R11, R9, R0   # 0x6c14
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6c18
        MOV_P            R11, 0, R10, R0, R0   # 0x6c1c
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6c20
        SEL              R1, 0, R11, R9, R0   # 0x6c24
        ADDI             R10, R9, 1   # 0x6c28
        FSUB             R9, R10, R9, R0   # 0x6c2c
        C_FMUL           R9, R14   # 0x6c30
        SEL              R11, 2, R10, R1, R0   # 0x6c32
        FFMA_F0          R9, R3, R9, R12   # 0x6c36
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6c3a
        SEL              R11, 0, R11, R1, R0   # 0x6c3e
        MOVI             R13, 0   # 0x6c42
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x6c46
        MOV_P            R11, 0, R10, R0, R0   # 0x6c4a
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6c4e
        MOV_P            R1, 0, R11, R0, R0   # 0x6c52
        SHRI             R4, R4, 23   # 0x6c56
        MOVI             R10, 24   # 0x6c5a
        LD_PRED_LOCAL    1, 228   # 0x6c5e
        SEL              R9, 0, R10, R13, R0   # 0x6c62
        SUB              R4, R9, R4, R0   # 0x6c66
        SHRI             R8, R8, 23   # 0x6c6a
        SEL              R9, 1, R10, R13, R0   # 0x6c6e
        C_SUB            R8, R9   # 0x6c72
        C_ADD            R4, R8   # 0x6c74
        SHRI             R8, R1, 23   # 0x6c76
        C_ADD            R4, R8   # 0x6c7a
        MOVI             R11, 1   # 0x6c7c
        SUB              R8, R11, R4, R0   # 0x6c80
        SETP_LT_NP       P0, R0, R10, R8   # 0x6c84
        ST_PRED_LOCAL    1, 228   # 0x6c88
        MOV_P            R8, 0, R10, R0, R0   # 0x6c8c
        FFMA_ACC_F0      R6, R3, R1   # 0x6c90
        MOVI48           R3, 8388607   # 0x6c92
        C_AND            R1, R3   # 0x6c98
        ADDI             R3, R8, -1   # 0x6c9a
        SHL              R3, R11, R3, R0   # 0x6c9e
        SHL              R9, R11, R8, R0   # 0x6ca2
        ADDI             R9, R9, -1   # 0x6ca6
        MOVI48           R10, 8388608   # 0x6caa
        C_OR             R10, R1   # 0x6cb0
        C_AND            R9, R10   # 0x6cb2
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x6cb4
        ST_PRED_LOCAL    1, 232   # 0x6cb8
        MOVI48           R11, 2147483647   # 0x6cbc
        SETP_EQ_NP       P0, R0, R9, R3   # 0x6cc2
        ST_PRED_LOCAL    1, 236   # 0x6cc6
        SHR              R3, R10, R8, R0   # 0x6cca
        ANDI             R8, R3, 1   # 0x6cce
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6cd2
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x6cd6
        MOVI48           R8, 1065353216   # 0x6cda
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6ce0
        PAND             P0, 2, 0   # 0x6ce4
        POR              P0, 1, 0   # 0x6ce6
        LD_PRED_LOCAL    2, 232   # 0x6ce8
        PAND             P0, 1, 0   # 0x6cec
        ADDI             R4, R4, -127   # 0x6cee
        SHLI             R6, R4, 23   # 0x6cf2
        C_OR             R1, R6   # 0x6cf6
        LD_PRED_LOCAL    2, 228   # 0x6cf8
        POR              P0, 1, 0   # 0x6cfc
        C_ADD            R1, R8   # 0x6cfe
        ADDI_P           R3, 0, R3, 1   # 0x6d00
        LD_PRED_LOCAL    1, 228   # 0x6d04
        MOV_P            R3, 0, R13, R0, R0   # 0x6d08
        MOVI48           R6, 4294967169   # 0x6d0c
        SETP_LT_NP       P0, R0, R6, R4   # 0x6d12
        MOV_P            R3, 0, R1, R0, R0   # 0x6d16
        MOVI             R1, 127   # 0x6d1a
        SETP_LT_NP       P0, R0, R1, R4   # 0x6d1e
        MOVI48           R6, 2139095040   # 0x6d22
        MOV_P            R3, 0, R6, R0, R0   # 0x6d28
        SETP_EQ_NP       P0, R0, R0, R6   # 0x6d2c
        MOV_P            R3, 0, R13, R0, R0   # 0x6d30
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6d34
        MOV_P            R3, 1, R13, R0, R0   # 0x6d38
        XOR              R1, R5, R7, R0   # 0x6d3c
        MOVI48           R4, 2147483648   # 0x6d40
        C_AND            R1, R4   # 0x6d46
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x6d48
        MOV_P            R3, 1, R6, R0, R0   # 0x6d4c
        SETP_EQ_NP       P1, R0, R2, R6   # 0x6d50
        MOV_P            R3, 1, R6, R0, R0   # 0x6d54
        OR               R5, R3, R1, R0   # 0x6d58
        SEL              R1, 0, R11, R5, R0   # 0x6d5c
        MOV_P            R5, 1, R1, R0, R0   # 0x6d60
        OR               R1, R2, R0, R0   # 0x6d64
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x6d68
        SETP_LT_U_NP     P1, R0, R6, R0   # 0x6d6c
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x6d70
        MOV_P            R5, 2, R11, R0, R0   # 0x6d74
        MOV_P            R5, 1, R11, R0, R0   # 0x6d78
        MOV_P            R5, 0, R11, R0, R0   # 0x6d7c
        MOVI48           R14, 8388607   # 0x6d80
        LD_LOCAL         R2, 60   # 0x6d86
        LD_LOCAL         R6, 80   # 0x6d8a
        LD_LOCAL         R1, 92   # 0x6d8e
        BRA              L7060   # 0x6d92
L6d96:  MOVI48           R0, 953267991   # 0x6d96
        FFMA_F0          R1, R10, R0, R6   # 0x6d9c
        ST_LOCAL         R1, 28   # 0x6da0
        LD_LOCAL         R1, 56   # 0x6da4
        LD_LOCAL         R2, 64   # 0x6da8
        FFMA_ACC_F0      R1, R2, R0   # 0x6dac
        ST_LOCAL         R1, 32   # 0x6dae
        LD_LOCAL         R1, 52   # 0x6db2
        FFMA_F0          R0, R9, R0, R1   # 0x6db6
        ST_LOCAL         R0, 36   # 0x6dba
        MOVI             R10, 4   # 0x6dbe
        LD_LOCAL         R3, 124   # 0x6dc2
        LD_LOCAL         R4, 128   # 0x6dc6
        LD_LOCAL         R5, 132   # 0x6dca
        MOVI48           R11, 2147483647   # 0x6dce
        LD_LOCAL         R2, 60   # 0x6dd4
        LD_LOCAL         R6, 80   # 0x6dd8
        LD_LOCAL         R1, 92   # 0x6ddc
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x6de0
        BRA_PRED         4, L70ac   # 0x6de4
        BRA              L70b0   # 0x6de8
L6dec:  MOVI48           R0, 3100751639   # 0x6dec
        LD_LOCAL         R1, 48   # 0x6df2
        LD_LOCAL         R2, 68   # 0x6df6
        FFMA_ACC_F0      R1, R2, R0   # 0x6dfa
        ST_LOCAL         R1, 28   # 0x6dfc
        LD_LOCAL         R1, 56   # 0x6e00
        LD_LOCAL         R2, 64   # 0x6e04
        FFMA_ACC_F0      R1, R2, R0   # 0x6e08
        ST_LOCAL         R1, 32   # 0x6e0a
        LD_LOCAL         R1, 52   # 0x6e0e
        LD_LOCAL         R2, 76   # 0x6e12
        FFMA_F0          R0, R2, R0, R1   # 0x6e16
        ST_LOCAL         R0, 36   # 0x6e1a
        FSUB             R0, R8, R7, R0   # 0x6e1e
        ST_LOCAL         R0, 16   # 0x6e22
        FABS_F0          R2, R0, R0, R0   # 0x6e26
        MOVI48           R12, 1266679808   # 0x6e2a
        C_FMUL           R2, R12   # 0x6e30
        AND              R1, R0, R10, R0   # 0x6e32
        MOVI48           R0, 8388608   # 0x6e36
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x6e3c
        ST_PRED_LOCAL    1, 228   # 0x6e40
        MOVI48           R13, 8388608   # 0x6e44
        SEL              R8, 0, R2, R1, R0   # 0x6e4a
        MOVI48           R0, 8388607   # 0x6e4e
        AND              R2, R8, R0, R0   # 0x6e54
        MOVI48           R3, 8388607   # 0x6e58
        MOVI48           R0, 2147483647   # 0x6e5e
        MOVI48           R6, 1065353216   # 0x6e64
        OR               R11, R2, R6, R0   # 0x6e6a
        RCP_F32          R2, R11, R0, R0   # 0x6e6e
        FNEG_F0          R7, R11, R0, R0   # 0x6e72
        FFMA_F0          R9, R7, R2, R6   # 0x6e76
        FFMA_ACC_F0      R2, R2, R9   # 0x6e7a
        FSUB             R5, R6, R5, R0   # 0x6e7c
        FABS_F0          R9, R5, R0, R0   # 0x6e80
        C_FMUL           R9, R12   # 0x6e84
        FFMA_F0          R10, R7, R2, R6   # 0x6e86
        FFMA_F0          R12, R2, R10, R2   # 0x6e8a
        AND              R2, R5, R0, R0   # 0x6e8e
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x6e92
        SEL              R10, 1, R9, R2, R0   # 0x6e96
        AND              R9, R10, R3, R0   # 0x6e9a
        MOVI48           R0, 1065353216   # 0x6e9e
        C_OR             R9, R0   # 0x6ea4
        FMUL             R13, R9, R12, R0   # 0x6ea6
        MOVI48           R0, 1056964608   # 0x6eaa
        FFMA_F0          R14, R7, R13, R9   # 0x6eb0
        FFMA_F0          R12, R14, R12, R13   # 0x6eb4
        ADDI             R13, R12, -1   # 0x6eb8
        FSUB             R14, R12, R13, R0   # 0x6ebc
        C_FMUL           R14, R0   # 0x6ec0
        MOVI48           R3, 1056964608   # 0x6ec2
        FFMA_F0          R0, R7, R12, R9   # 0x6ec8
        FFMA_F0          R11, R11, R14, R0   # 0x6ecc
        ANDI             R14, R12, 1   # 0x6ed0
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6ed4
        SEL              R14, 2, R13, R12, R0   # 0x6ed8
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6edc
        SEL              R6, 0, R14, R12, R0   # 0x6ee0
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x6ee4
        MOV_P            R6, 0, R13, R0, R0   # 0x6ee8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6eec
        SEL              R6, 0, R6, R12, R0   # 0x6ef0
        ADDI             R11, R12, 1   # 0x6ef4
        FSUB             R12, R11, R12, R0   # 0x6ef8
        C_FMUL           R12, R3   # 0x6efc
        SEL              R13, 2, R11, R6, R0   # 0x6efe
        FFMA_F0          R12, R7, R12, R0   # 0x6f02
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x6f06
        SEL              R13, 0, R13, R6, R0   # 0x6f0a
        MOVI             R14, 0   # 0x6f0e
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x6f12
        MOV_P            R13, 0, R11, R0, R0   # 0x6f16
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x6f1a
        MOV_P            R6, 0, R13, R0, R0   # 0x6f1e
        SHRI             R0, R8, 23   # 0x6f22
        MOVI             R11, 24   # 0x6f26
        LD_PRED_LOCAL    1, 228   # 0x6f2a
        SEL              R8, 0, R11, R14, R0   # 0x6f2e
        SUB              R0, R8, R0, R0   # 0x6f32
        SHRI             R8, R10, 23   # 0x6f36
        SEL              R10, 1, R11, R14, R0   # 0x6f3a
        C_SUB            R8, R10   # 0x6f3e
        C_ADD            R0, R8   # 0x6f40
        SHRI             R8, R6, 23   # 0x6f42
        C_ADD            R0, R8   # 0x6f46
        MOVI             R12, 1   # 0x6f48
        SUB              R8, R12, R0, R0   # 0x6f4c
        SETP_LT_NP       P0, R0, R11, R8   # 0x6f50
        ST_PRED_LOCAL    1, 228   # 0x6f54
        MOV_P            R8, 0, R11, R0, R0   # 0x6f58
        FFMA_ACC_F0      R9, R7, R6   # 0x6f5c
        MOVI48           R3, 8388607   # 0x6f5e
        C_AND            R6, R3   # 0x6f64
        ADDI             R7, R8, -1   # 0x6f66
        SHL              R7, R12, R7, R0   # 0x6f6a
        SHL              R10, R12, R8, R0   # 0x6f6e
        ADDI             R10, R10, -1   # 0x6f72
        MOVI48           R3, 8388608   # 0x6f76
        OR               R11, R6, R3, R0   # 0x6f7c
        C_AND            R10, R11   # 0x6f80
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x6f82
        ST_PRED_LOCAL    1, 232   # 0x6f86
        SETP_EQ_NP       P0, R0, R10, R7   # 0x6f8a
        ST_PRED_LOCAL    1, 236   # 0x6f8e
        SHR              R7, R11, R8, R0   # 0x6f92
        MOVI48           R11, 2147483647   # 0x6f96
        ANDI             R8, R7, 1   # 0x6f9c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6fa0
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x6fa4
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x6fa8
        PAND             P0, 2, 0   # 0x6fac
        POR              P0, 1, 0   # 0x6fae
        LD_PRED_LOCAL    2, 232   # 0x6fb0
        PAND             P0, 1, 0   # 0x6fb4
        ADDI             R0, R0, -127   # 0x6fb6
        SHLI             R8, R0, 23   # 0x6fba
        C_OR             R6, R8   # 0x6fbe
        LD_PRED_LOCAL    2, 228   # 0x6fc0
        POR              P0, 1, 0   # 0x6fc4
        MOVI48           R8, 1065353216   # 0x6fc6
        C_ADD            R6, R8   # 0x6fcc
        ADDI_P           R7, 0, R7, 1   # 0x6fce
        LD_PRED_LOCAL    1, 228   # 0x6fd2
        MOV_P            R7, 0, R14, R0, R0   # 0x6fd6
        MOVI48           R3, 4294967169   # 0x6fda
        SETP_LT_NP       P0, R0, R3, R0   # 0x6fe0
        MOV_P            R7, 0, R6, R0, R0   # 0x6fe4
        MOVI             R3, 127   # 0x6fe8
        SETP_LT_NP       P0, R0, R3, R0   # 0x6fec
        MOVI48           R3, 2139095040   # 0x6ff0
        MOV_P            R7, 0, R3, R0, R0   # 0x6ff6
        SETP_EQ_NP       P0, R0, R1, R3   # 0x6ffa
        MOV_P            R7, 0, R14, R0, R0   # 0x6ffe
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x7002
        MOV_P            R7, 1, R14, R0, R0   # 0x7006
        LD_LOCAL         R0, 16   # 0x700a
        C_XOR            R0, R5   # 0x700e
        MOVI48           R5, 2147483648   # 0x7010
        C_AND            R0, R5   # 0x7016
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x7018
        MOV_P            R7, 1, R3, R0, R0   # 0x701c
        SETP_EQ_NP       P1, R0, R2, R3   # 0x7020
        MOV_P            R7, 1, R3, R0, R0   # 0x7024
        OR               R5, R7, R0, R0   # 0x7028
        SEL              R0, 0, R11, R5, R0   # 0x702c
        MOV_P            R5, 1, R0, R0, R0   # 0x7030
        OR               R0, R2, R1, R0   # 0x7034
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x7038
        SETP_LT_U_NP     P1, R0, R3, R1   # 0x703c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x7040
        MOV_P            R5, 2, R11, R0, R0   # 0x7044
        MOV_P            R5, 1, R11, R0, R0   # 0x7048
        MOV_P            R5, 0, R11, R0, R0   # 0x704c
        LD_LOCAL         R1, 24   # 0x7050
        LD_LOCAL         R6, 20   # 0x7054
        C_MOV            R2, R4   # 0x7058
        MOVI48           R14, 8388607   # 0x705a
L7060:  LD_LOCAL         R0, 160   # 0x7060
        C_FMUL           R0, R5   # 0x7064
        ST_LOCAL         R0, 160   # 0x7066
        LD_LOCAL         R0, 156   # 0x706a
        C_FMUL           R0, R5   # 0x706e
        ST_LOCAL         R0, 156   # 0x7070
        LD_LOCAL         R0, 152   # 0x7074
        C_FMUL           R0, R5   # 0x7078
        ST_LOCAL         R0, 152   # 0x707a
        MOVI             R10, 0   # 0x707e
        MOVI48           R13, 1266679808   # 0x7082
        LD_LOCAL         R3, 124   # 0x7088
        LD_LOCAL         R4, 128   # 0x708c
        LD_LOCAL         R5, 132   # 0x7090
        LD_LOCAL         R0, 88   # 0x7094
        LD_LOCAL         R0, 112   # 0x7098
        LD_LOCAL         R8, 72   # 0x709c
        LD_LOCAL         R7, 104   # 0x70a0
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x70a4
        BRA_PRED         0, L70b0   # 0x70a8
L70ac:  MOVI             R10, 0   # 0x70ac
L70b0:  ST_LOCAL         R6, 16   # 0x70b0
        ST_LOCAL         R2, 20   # 0x70b4
        LD_LOCAL         R0, 40   # 0x70b8
        LD_LOCAL         R7, 112   # 0x70bc
L70c0:  LD_LOCAL         R2, 88   # 0x70c0
L70c4:  ST_LOCAL         R7, 112   # 0x70c4
        ST_LOCAL         R2, 88   # 0x70c8
        C_FADD           R5, R8   # 0x70cc
        C_FADD           R4, R0   # 0x70ce
        LD_LOCAL         R0, 12   # 0x70d0
        C_FADD           R3, R0   # 0x70d4
        ORI              R0, R10, 4   # 0x70d6
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x70da
        MOVI48           R8, 1065353216   # 0x70de
        BRA_PRED         4, L70fa   # 0x70e4
        LD_LOCAL         R0, 116   # 0x70e8
        C_ADDI           R0, 1   # 0x70ec
        ST_LOCAL         R0, 116   # 0x70ee
        SETP_NE_NPI      P0, R0, R0, 8   # 0x70f2
        BRA_PRED         0, L41a6   # 0x70f6
L70fa:  MOVI             R0, 2   # 0x70fa
        LD_GLOBAL        R0, R0, 36   # 0x70fe
        MOVI             R1, 12   # 0x7102
        LD_LOCAL         R2, 180   # 0x7106
        MAD_ACC          R0, R2, R1   # 0x710a
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x710c
        C_FADD           R5, R1   # 0x7110
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x7112
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x7116
        C_FADD           R4, R1   # 0x711a
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x711c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x7120
        C_FADD           R3, R1   # 0x7124
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x7126
        LD_LOCAL         R0, 196   # 0x712a
        LD_LOCAL         R7, 176   # 0x712e
        C_ADD            R7, R0   # 0x7132
        LD_LOCAL         R0, 184   # 0x7134
        SETP_LT_NP       P0, R0, R7, R0   # 0x7138
        LD_LOCAL         R4, 188   # 0x713c
        MOVI48           R10, 864026624   # 0x7140
        BRA_PRED         0, L39a0   # 0x7146
L714a:  LD_LOCAL         R2, 84   # 0x714a
        LD_LOCAL         R0, 44   # 0x714e
        C_ADD            R2, R0   # 0x7152
        LD_LOCAL         R1, 212   # 0x7154
        C_ADDI           R1, 1   # 0x7158
        LD_LOCAL         R0, 220   # 0x715a
        ST_LOCAL         R1, 212   # 0x715e
        SETP_NE_NP       P0, R0, R1, R0   # 0x7162
        BRA_PRED         4, L7172   # 0x7166
        BRA              L3968   # 0x716a
L716e:  LD_LOCAL         R2, 84   # 0x716e
L7172:  LD_LOCAL         R1, 224   # 0x7172
        C_SHLI           R1, 2   # 0x7176
        MOVI             R0, 2   # 0x7178
        LD_GLOBAL        R0, R0, 44   # 0x717c
        C_ADD            R0, R1   # 0x7180
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x7182
        C_EXIT           0   # 0x7186

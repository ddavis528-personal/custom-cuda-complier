# pathtrace-prod-mw: test/pathtrace/kernel-prod.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x0.
        MOVI             R15, 2   # 0x0000
        LD_GLOBAL        R15, R15, 24   # 0x0004
        SRD              R14, 3   # 0x0008
        C_ADD            R15, R14   # 0x000a
        PMOV_IMM         P3, 1   # 0x000c
        MOVI             R0, 0   # 0x0012
        ST_LOCAL         R0, 88   # 0x0016
        SRD              R2, 0   # 0x001a
        MOVI             R0, 2   # 0x001c
        LD_GLOBAL_P      R3, 3, R0, 52   # 0x0020
        SHFL_IDX         R3, 7, R3, 0   # 0x0024
        LD_GLOBAL_P      R4, 3, R0, 48   # 0x0028
        SHFL_IDX         R4, 7, R4, 0   # 0x002c
        LD_GLOBAL_P      R1, 3, R0, 0   # 0x0030
        SHFL_IDX         R1, 7, R1, 0   # 0x0034
        ST_LOCAL         R1, 200   # 0x0038
        LD_GLOBAL_P      R0, 3, R0, 56   # 0x003c
        SHFL_IDX         R0, 7, R0, 0   # 0x0040
        ST_LOCAL         R0, 224   # 0x0044
        SETP_LT_NPI      P1, R0, R0, 1   # 0x0048
        PMOV_IMM         P0, 4294967295   # 0x004c
        ST_LOCAL         R2, 228   # 0x0052
        ST_LOCAL         R4, 192   # 0x0056
        ST_LOCAL         R3, 208   # 0x005a
        BRA_PRED         1, L3d64   # 0x005e
        SRAI_P           R0, 3, R3, 31   # 0x0062
        SHRI_P           R0, 3, R0, 30   # 0x0066
        ADD_P            R0, 3, R3, R0, R0   # 0x006a
        SHFL_IDX         R0, 7, R0, 0   # 0x006e
        SRAI_P           R1, 3, R4, 31   # 0x0072
        SHRI_P           R1, 3, R1, 29   # 0x0076
        ADD_P            R1, 3, R4, R1, R0   # 0x007a
        SHFL_IDX         R1, 7, R1, 0   # 0x007e
        C_SRAI           R1, 3   # 0x0082
        C_SRAI           R0, 2   # 0x0084
        ST_LOCAL         R1, 180   # 0x0086
        C_MUL_LO         R0, R1   # 0x008a
        C_MOV            R8, R2   # 0x008c
        C_SRAI           R8, 5   # 0x008e
        ST_LOCAL         R0, 184   # 0x0090
        SETP_LE_NP       P1, R0, R0, R8   # 0x0094
        BRA_PRED         1, L3d64   # 0x0098
        LD_LOCAL         R0, 200   # 0x009c
        C_SRAI           R0, 5   # 0x00a0
        ST_LOCAL         R0, 188   # 0x00a2
        LD_LOCAL         R0, 208   # 0x00a6
        CVT_F32_S32      R0, R0, R0, R0   # 0x00aa
        ST_LOCAL         R0, 164   # 0x00ae
        CVT_F32_S32      R0, R4, R0, R0   # 0x00b2
        ST_LOCAL         R0, 168   # 0x00b6
        LD_LOCAL         R0, 228   # 0x00ba
        ANDI             R1, R0, 7   # 0x00be
        ST_LOCAL         R1, 196   # 0x00c2
        C_SHRI           R0, 3   # 0x00c6
        C_ANDI           R0, 3   # 0x00c8
        ST_LOCAL         R0, 204   # 0x00ca
        MOVI48           R12, 1266679808   # 0x00ce
        MOVI48           R14, 2147483647   # 0x00d4
        MOVI48           R6, 8388607   # 0x00da
        MOVI             R9, 1   # 0x00e0
        MOVI             R0, 0   # 0x00e4
        ST_LOCAL         R0, 88   # 0x00e8
        C_BRA            L0142   # 0x00ec
L00ee:  MOVI             R0, 2   # 0x00ee
        LD_GLOBAL        R0, R0, 36   # 0x00f2
        MOVI             R1, 12   # 0x00f6
        LD_LOCAL         R2, 176   # 0x00fa
        MAD_ACC          R0, R2, R1   # 0x00fe
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x0100
        C_FADD           R5, R1   # 0x0104
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x0106
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x010a
        C_FADD           R4, R1   # 0x010e
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x0110
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x0114
        C_FADD           R3, R1   # 0x0118
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x011a
        LD_LOCAL         R8, 172   # 0x011e
        LD_LOCAL         R0, 188   # 0x0122
        C_ADD            R8, R0   # 0x0126
        LD_LOCAL         R0, 184   # 0x0128
        SETP_LT_NP       P1, R0, R8, R0   # 0x012c
        LD_LOCAL         R4, 192   # 0x0130
        MOVI48           R6, 8388607   # 0x0134
        MOVI             R9, 1   # 0x013a
        BRA_PRED         5, L3d64   # 0x013e
L0142:  LD_LOCAL         R5, 180   # 0x0142
        SRAI             R0, R5, 31   # 0x0146
        XOR              R1, R5, R0, R0   # 0x014a
        SUB              R0, R1, R0, R0   # 0x014e
        SRAI             R1, R8, 31   # 0x0152
        XOR              R2, R8, R1, R0   # 0x0156
        C_SUB            R2, R1   # 0x015a
        RCP_U32          R1, R0, R0, R0   # 0x015c
        MUL_LO           R3, R1, R0, R0   # 0x0160
        C_NEG            R3, R3   # 0x0164
        MUL_HI_U         R3, R1, R3, R0   # 0x0166
        C_ADD            R1, R3   # 0x016a
        MUL_HI_U         R1, R2, R1, R0   # 0x016c
        MUL_LO           R3, R1, R0, R0   # 0x0170
        C_SUB            R2, R3   # 0x0174
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x0176
        ADDI             R3, R1, 1   # 0x017a
        MOV_P            R1, 1, R3, R0, R0   # 0x017e
        SUB              R3, R2, R0, R0   # 0x0182
        MOV_P            R2, 1, R3, R0, R0   # 0x0186
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x018a
        ADDI             R0, R1, 1   # 0x018e
        MOV_P            R1, 1, R0, R0, R0   # 0x0192
        XOR              R0, R8, R5, R0   # 0x0196
        SETP_LT_NPI      P1, R0, R0, 0   # 0x019a
        C_NEG            R0, R1   # 0x019e
        MOV_P            R1, 1, R0, R0, R0   # 0x01a0
        LD_LOCAL         R2, 164   # 0x01a4
        FABS_F0          R0, R2, R0, R0   # 0x01a8
        C_FMUL           R0, R12   # 0x01ac
        AND              R3, R2, R14, R0   # 0x01ae
        ST_LOCAL         R3, 12   # 0x01b2
        MOVI48           R11, 8388608   # 0x01b6
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x01bc
        ST_PRED_LOCAL    2, 228   # 0x01c0
        MOV_P            R3, 1, R0, R0, R0   # 0x01c4
        ST_LOCAL         R3, 28   # 0x01c8
        AND              R0, R3, R6, R0   # 0x01cc
        MOVI48           R10, 1065353216   # 0x01d0
        OR               R7, R0, R10, R0   # 0x01d6
        RCP_F32          R0, R7, R0, R0   # 0x01da
        FNEG_F0          R6, R7, R0, R0   # 0x01de
        FFMA_F0          R2, R6, R0, R10   # 0x01e2
        FFMA_ACC_F0      R0, R0, R2   # 0x01e6
        FFMA_F0          R2, R6, R0, R10   # 0x01e8
        FFMA_ACC_F0      R0, R0, R2   # 0x01ec
        MUL_LO           R2, R1, R5, R0   # 0x01ee
        C_SHLI           R1, 2   # 0x01f2
        LD_LOCAL         R3, 204   # 0x01f4
        C_OR             R1, R3   # 0x01f8
        ST_LOCAL         R8, 172   # 0x01fa
        SUB              R2, R8, R2, R0   # 0x01fe
        C_SHLI           R2, 3   # 0x0202
        LD_LOCAL         R3, 196   # 0x0204
        OR               R3, R2, R3, R0   # 0x0208
        MADLO            R4, R1, R4, R3   # 0x020c
        MOVI             R2, 9781   # 0x0210
        ST_LOCAL         R4, 176   # 0x0214
        MUL_LO           R2, R4, R2, R0   # 0x0218
        C_ADDI           R2, 1   # 0x021c
        SHRI             R4, R2, 16   # 0x021e
        C_XOR            R2, R4   # 0x0222
        XORI             R2, R2, 61   # 0x0224
        MULI             R2, R2, 9   # 0x0228
        C_MOV            R4, R2   # 0x022c
        C_SHRI           R4, 4   # 0x022e
        XOR              R2, R4, R2, R0   # 0x0230
        MOVI48           R4, 668265261   # 0x0234
        C_MUL_LO         R2, R4   # 0x023a
        C_MOV            R4, R2   # 0x023c
        C_SHRI           R4, 15   # 0x023e
        XOR              R2, R4, R2, R0   # 0x0240
        SETP_LT_U_NP     P1, R0, R9, R2   # 0x0244
        MOVI             R4, 1   # 0x0248
        MOV_P            R4, 1, R2, R0, R0   # 0x024c
        C_MOV            R2, R4   # 0x0250
        C_SHLI           R2, 13   # 0x0252
        C_XOR            R2, R4   # 0x0254
        SHRI             R4, R2, 17   # 0x0256
        XOR              R2, R4, R2, R0   # 0x025a
        C_MOV            R4, R2   # 0x025e
        C_SHLI           R4, 5   # 0x0260
        XOR              R2, R4, R2, R0   # 0x0262
        C_MOV            R4, R2   # 0x0266
        C_SHLI           R4, 13   # 0x0268
        C_XOR            R4, R2   # 0x026a
        SHRI             R5, R4, 17   # 0x026c
        XOR              R4, R5, R4, R0   # 0x0270
        C_MOV            R5, R4   # 0x0274
        C_SHLI           R5, 5   # 0x0276
        XOR              R4, R5, R4, R0   # 0x0278
        CVT_F32_S32      R1, R1, R0, R0   # 0x027c
        ST_LOCAL         R4, 160   # 0x0280
        C_SHRI           R4, 8   # 0x0284
        CVT_F32_U32      R9, R4, R0, R0   # 0x0286
        MOVI48           R4, 864026624   # 0x028a
        C_FMUL           R9, R4   # 0x0290
        C_FADD           R9, R1   # 0x0292
        FABS_F0          R1, R9, R0, R0   # 0x0294
        C_FMUL           R1, R12   # 0x0298
        AND              R13, R9, R14, R0   # 0x029a
        ST_LOCAL         R13, 20   # 0x029e
        SETP_LT_U_NP     P1, R0, R13, R11   # 0x02a2
        ST_PRED_LOCAL    2, 240   # 0x02a6
        MOVI48           R4, 8388607   # 0x02aa
        MOV_P            R13, 1, R1, R0, R0   # 0x02b0
        AND              R1, R13, R4, R0   # 0x02b4
        MOVI48           R8, 8388607   # 0x02b8
        MOVI48           R11, 1266679808   # 0x02be
        OR               R12, R1, R10, R0   # 0x02c4
        C_MOV            R1, R12   # 0x02c8
        C_FMUL           R1, R0   # 0x02ca
        FFMA_F0          R5, R6, R1, R12   # 0x02cc
        FFMA_ACC_F0      R1, R5, R0   # 0x02d0
        LD_LOCAL         R4, 168   # 0x02d2
        FABS_F0          R0, R4, R0, R0   # 0x02d6
        C_FMUL           R0, R11   # 0x02da
        AND              R10, R4, R14, R0   # 0x02dc
        ST_LOCAL         R10, 16   # 0x02e0
        MOVI48           R4, 8388608   # 0x02e4
        SETP_LT_U_NP     P1, R0, R10, R4   # 0x02ea
        ST_PRED_LOCAL    2, 232   # 0x02ee
        MOV_P            R10, 1, R0, R0, R0   # 0x02f2
        ST_LOCAL         R10, 32   # 0x02f6
        AND              R0, R10, R8, R0   # 0x02fa
        MOVI48           R14, 1065353216   # 0x02fe
        OR               R4, R0, R14, R0   # 0x0304
        RCP_F32          R5, R4, R0, R0   # 0x0308
        FNEG_F0          R8, R4, R0, R0   # 0x030c
        MOVI48           R0, 2147483647   # 0x0310
        FFMA_F0          R10, R8, R5, R14   # 0x0316
        FFMA_ACC_F0      R5, R5, R10   # 0x031a
        FFMA_F0          R10, R8, R5, R14   # 0x031c
        FFMA_F0          R14, R5, R10, R5   # 0x0320
        C_SHRI           R2, 8   # 0x0324
        CVT_F32_U32      R5, R2, R0, R0   # 0x0326
        MOVI48           R2, 864026624   # 0x032a
        C_FMUL           R5, R2   # 0x0330
        CVT_F32_S32      R2, R3, R0, R0   # 0x0332
        C_FADD           R5, R2   # 0x0336
        FABS_F0          R2, R5, R0, R0   # 0x0338
        C_FMUL           R2, R11   # 0x033c
        AND              R3, R5, R0, R0   # 0x033e
        ST_LOCAL         R3, 24   # 0x0342
        MOVI48           R0, 8388608   # 0x0346
        SETP_LT_U_NP     P1, R0, R3, R0   # 0x034c
        ST_PRED_LOCAL    2, 236   # 0x0350
        MOV_P            R3, 1, R2, R0, R0   # 0x0354
        ST_LOCAL         R3, 36   # 0x0358
        MOVI48           R0, 8388607   # 0x035c
        AND              R2, R3, R0, R0   # 0x0362
        MOVI48           R0, 1065353216   # 0x0366
        OR               R0, R2, R0, R0   # 0x036c
        C_MOV            R2, R0   # 0x0370
        C_FMUL           R2, R14   # 0x0372
        FFMA_F0          R3, R8, R2, R0   # 0x0374
        C_MOV            R11, R0   # 0x0378
        ST_LOCAL         R11, 40   # 0x037a
        FFMA_F0          R14, R3, R14, R2   # 0x037e
        ADDI             R3, R1, -1   # 0x0382
        FSUB             R0, R1, R3, R0   # 0x0386
        MOVI48           R2, 1056964608   # 0x038a
        C_FMUL           R0, R2   # 0x0390
        FFMA_F0          R2, R6, R1, R12   # 0x0392
        FFMA_F0          R0, R7, R0, R2   # 0x0396
        ANDI             R7, R1, 1   # 0x039a
        SETP_NE_NPI      P1, R0, R7, 0   # 0x039e
        ST_PRED_LOCAL    2, 244   # 0x03a2
        C_MOV            R7, R1   # 0x03a6
        MOV_P            R7, 1, R3, R0, R0   # 0x03a8
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x03ac
        C_MOV            R10, R1   # 0x03b0
        MOV_P            R10, 2, R7, R0, R0   # 0x03b2
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x03b6
        MOV_P            R10, 2, R3, R0, R0   # 0x03ba
        ADDI             R0, R14, -1   # 0x03be
        FSUB             R3, R14, R0, R0   # 0x03c2
        MOVI48           R7, 1056964608   # 0x03c6
        C_FMUL           R3, R7   # 0x03cc
        FFMA_F0          R7, R8, R14, R11   # 0x03ce
        FFMA_F0          R3, R4, R3, R7   # 0x03d2
        ANDI             R4, R14, 1   # 0x03d6
        SETP_NE_NPI      P2, R0, R4, 0   # 0x03da
        C_MOV            R4, R14   # 0x03de
        MOV_P            R4, 2, R0, R0, R0   # 0x03e0
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x03e4
        C_MOV            R11, R14   # 0x03e8
        MOV_P            R11, 1, R4, R0, R0   # 0x03ea
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x03ee
        MOV_P            R11, 1, R0, R0, R0   # 0x03f2
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x03f6
        C_MOV            R0, R1   # 0x03fa
        MOV_P            R0, 1, R10, R0, R0   # 0x03fc
        ADDI             R3, R1, 1   # 0x0400
        FSUB             R1, R3, R1, R0   # 0x0404
        C_MOV            R4, R0   # 0x0408
        LD_PRED_LOCAL    2, 244   # 0x040a
        MOV_P            R4, 1, R3, R0, R0   # 0x040e
        MOVI48           R10, 1056964608   # 0x0412
        C_FMUL           R1, R10   # 0x0418
        FFMA_F0          R1, R6, R1, R2   # 0x041a
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x041e
        C_MOV            R10, R0   # 0x0422
        MOV_P            R10, 1, R4, R0, R0   # 0x0424
        MOVI             R4, 0   # 0x0428
        SETP_LT_F_NP     P1, R0, R4, R1   # 0x042c
        MOV_P            R10, 1, R3, R0, R0   # 0x0430
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x0434
        C_MOV            R1, R14   # 0x0438
        MOV_P            R1, 1, R11, R0, R0   # 0x043a
        ADDI             R3, R14, 1   # 0x043e
        FSUB             R4, R3, R14, R0   # 0x0442
        C_MOV            R11, R1   # 0x0446
        MOV_P            R11, 2, R3, R0, R0   # 0x0448
        MOVI48           R14, 1056964608   # 0x044c
        C_FMUL           R4, R14   # 0x0452
        FFMA_F0          R4, R8, R4, R7   # 0x0454
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x0458
        C_MOV            R14, R1   # 0x045c
        MOV_P            R14, 1, R11, R0, R0   # 0x045e
        MOVI             R11, 0   # 0x0462
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x0466
        MOV_P            R14, 1, R3, R0, R0   # 0x046a
        MOVI             R3, 0   # 0x046e
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x0472
        MOV_P            R0, 1, R10, R0, R0   # 0x0476
        MOVI             R2, 0   # 0x047a
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x047e
        MOV_P            R1, 1, R14, R0, R0   # 0x0482
        LD_LOCAL         R2, 28   # 0x0486
        SHRI             R2, R2, 23   # 0x048a
        MOVI             R10, 24   # 0x048e
        LD_PRED_LOCAL    2, 228   # 0x0492
        MOV_P            R3, 1, R10, R0, R0   # 0x0496
        SUB              R2, R3, R2, R0   # 0x049a
        SHRI             R3, R13, 23   # 0x049e
        MOVI             R13, 0   # 0x04a2
        MOVI             R4, 0   # 0x04a6
        LD_PRED_LOCAL    2, 240   # 0x04aa
        MOV_P            R4, 1, R10, R0, R0   # 0x04ae
        C_SUB            R3, R4   # 0x04b2
        ADD              R2, R3, R2, R0   # 0x04b4
        SHRI             R3, R0, 23   # 0x04b8
        ADD              R2, R3, R2, R0   # 0x04bc
        FFMA_F0          R3, R6, R0, R12   # 0x04c0
        MOVI48           R12, 1266679808   # 0x04c4
        MOVI             R7, 1   # 0x04ca
        SUB              R4, R7, R2, R0   # 0x04ce
        SETP_LT_NP       P1, R0, R10, R4   # 0x04d2
        ST_PRED_LOCAL    2, 228   # 0x04d6
        MOV_P            R4, 1, R10, R0, R0   # 0x04da
        ADDI             R6, R4, -1   # 0x04de
        SHL              R6, R7, R6, R0   # 0x04e2
        C_SHL            R7, R4   # 0x04e6
        ADDI             R7, R7, -1   # 0x04e8
        MOVI48           R10, 8388607   # 0x04ec
        C_AND            R0, R10   # 0x04f2
        MOVI48           R10, 8388608   # 0x04f4
        OR               R10, R0, R10, R0   # 0x04fa
        AND              R7, R10, R7, R0   # 0x04fe
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x0502
        ST_PRED_LOCAL    2, 240   # 0x0506
        SETP_EQ_NP       P1, R0, R7, R6   # 0x050a
        ST_PRED_LOCAL    2, 244   # 0x050e
        SHR              R6, R10, R4, R0   # 0x0512
        ANDI             R4, R6, 1   # 0x0516
        SETP_NE_NPI      P1, R0, R4, 0   # 0x051a
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x051e
        PAND             P1, 2, 1   # 0x0522
        SETP_LT_F_NP     P2, R0, R13, R3   # 0x0524
        POR              P1, 2, 1   # 0x0528
        LD_PRED_LOCAL    4, 240   # 0x052a
        PAND             P1, 2, 1   # 0x052e
        ADDI             R2, R2, -127   # 0x0530
        SHLI             R3, R2, 23   # 0x0534
        OR               R0, R3, R0, R0   # 0x0538
        LD_PRED_LOCAL    4, 236   # 0x053c
        POR              P1, 2, 1   # 0x0540
        ADDI_P           R6, 1, R6, 1   # 0x0542
        LD_PRED_LOCAL    2, 228   # 0x0546
        MOV_P            R6, 1, R13, R0, R0   # 0x054a
        MOVI48           R14, 1065353216   # 0x054e
        C_ADD            R0, R14   # 0x0554
        MOVI48           R3, 4294967169   # 0x0556
        SETP_LT_NP       P1, R0, R3, R2   # 0x055c
        MOV_P            R6, 1, R0, R0, R0   # 0x0560
        LD_LOCAL         R0, 32   # 0x0564
        SHRI             R0, R0, 23   # 0x0568
        MOVI             R3, 0   # 0x056c
        MOVI             R10, 24   # 0x0570
        LD_PRED_LOCAL    2, 232   # 0x0574
        MOV_P            R3, 1, R10, R0, R0   # 0x0578
        SUB              R0, R3, R0, R0   # 0x057c
        LD_LOCAL         R3, 36   # 0x0580
        SHRI             R3, R3, 23   # 0x0584
        MOVI             R4, 0   # 0x0588
        LD_PRED_LOCAL    2, 236   # 0x058c
        MOV_P            R4, 1, R10, R0, R0   # 0x0590
        C_SUB            R3, R4   # 0x0594
        ADD              R0, R3, R0, R0   # 0x0596
        SHRI             R3, R1, 23   # 0x059a
        C_ADD            R3, R0   # 0x059e
        LD_LOCAL         R0, 40   # 0x05a0
        FFMA_F0          R4, R8, R1, R0   # 0x05a4
        MOVI             R8, 1   # 0x05a8
        SUB              R0, R8, R3, R0   # 0x05ac
        SETP_LT_NP       P1, R0, R10, R0   # 0x05b0
        ST_PRED_LOCAL    2, 228   # 0x05b4
        MOV_P            R0, 1, R10, R0, R0   # 0x05b8
        ADDI             R7, R0, -1   # 0x05bc
        SHL              R7, R8, R7, R0   # 0x05c0
        C_SHL            R8, R0   # 0x05c4
        ADDI             R8, R8, -1   # 0x05c6
        MOVI48           R10, 8388607   # 0x05ca
        C_AND            R1, R10   # 0x05d0
        MOVI48           R10, 8388608   # 0x05d2
        OR               R10, R1, R10, R0   # 0x05d8
        AND              R8, R10, R8, R0   # 0x05dc
        SETP_LT_U_NP     P1, R0, R7, R8   # 0x05e0
        ST_PRED_LOCAL    2, 232   # 0x05e4
        SETP_EQ_NP       P1, R0, R8, R7   # 0x05e8
        ST_PRED_LOCAL    2, 236   # 0x05ec
        SHR              R0, R10, R0, R0   # 0x05f0
        MOVI48           R8, 2147483647   # 0x05f4
        ANDI             R7, R0, 1   # 0x05fa
        SETP_NE_NPI      P1, R0, R7, 0   # 0x05fe
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x0602
        PAND             P1, 2, 1   # 0x0606
        SETP_LT_F_NP     P2, R0, R13, R4   # 0x0608
        POR              P1, 2, 1   # 0x060c
        LD_PRED_LOCAL    4, 232   # 0x060e
        PAND             P1, 2, 1   # 0x0612
        ADDI             R7, R3, -127   # 0x0614
        SHLI             R3, R7, 23   # 0x0618
        OR               R1, R3, R1, R0   # 0x061c
        LD_PRED_LOCAL    4, 228   # 0x0620
        POR              P1, 2, 1   # 0x0624
        ADDI_P           R0, 1, R0, 1   # 0x0626
        LD_PRED_LOCAL    2, 228   # 0x062a
        MOV_P            R0, 1, R13, R0, R0   # 0x062e
        C_ADD            R1, R14   # 0x0632
        MOVI48           R3, 4294967169   # 0x0634
        SETP_LT_NP       P1, R0, R3, R7   # 0x063a
        MOV_P            R0, 1, R1, R0, R0   # 0x063e
        LD_LOCAL         R1, 164   # 0x0642
        XOR              R1, R9, R1, R0   # 0x0646
        MOVI             R3, 127   # 0x064a
        SETP_LT_NP       P1, R0, R3, R2   # 0x064e
        MOVI48           R14, 2139095040   # 0x0652
        MOV_P            R6, 1, R14, R0, R0   # 0x0658
        LD_LOCAL         R4, 12   # 0x065c
        SETP_EQ_NP       P1, R0, R4, R14   # 0x0660
        MOV_P            R6, 1, R13, R0, R0   # 0x0664
        LD_LOCAL         R9, 20   # 0x0668
        SETP_EQ_NPI      P2, R0, R9, 0   # 0x066c
        MOV_P            R6, 2, R13, R0, R0   # 0x0670
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x0674
        MOV_P            R6, 2, R14, R0, R0   # 0x0678
        MOVI48           R2, 2147483648   # 0x067c
        C_AND            R1, R2   # 0x0682
        MOVI48           R10, 2147483648   # 0x0684
        SETP_EQ_NP       P2, R0, R9, R14   # 0x068a
        MOV_P            R6, 2, R14, R0, R0   # 0x068e
        OR               R1, R6, R1, R0   # 0x0692
        C_MOV            R2, R1   # 0x0696
        MOV_P            R2, 1, R8, R0, R0   # 0x0698
        MOV_P            R1, 2, R2, R0, R0   # 0x069c
        LD_LOCAL         R2, 168   # 0x06a0
        XOR              R2, R5, R2, R0   # 0x06a4
        SETP_LT_NP       P1, R0, R3, R7   # 0x06a8
        MOV_P            R0, 1, R14, R0, R0   # 0x06ac
        LD_LOCAL         R5, 16   # 0x06b0
        SETP_EQ_NP       P1, R0, R5, R14   # 0x06b4
        MOV_P            R0, 1, R13, R0, R0   # 0x06b8
        LD_LOCAL         R6, 24   # 0x06bc
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x06c0
        MOV_P            R0, 2, R13, R0, R0   # 0x06c4
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x06c8
        MOV_P            R0, 2, R14, R0, R0   # 0x06cc
        C_AND            R2, R10   # 0x06d0
        SETP_EQ_NP       P2, R0, R6, R14   # 0x06d2
        MOV_P            R0, 2, R14, R0, R0   # 0x06d6
        OR               R10, R0, R2, R0   # 0x06da
        C_MOV            R0, R10   # 0x06de
        MOV_P            R0, 1, R8, R0, R0   # 0x06e0
        MOV_P            R10, 2, R0, R0, R0   # 0x06e4
        OR               R0, R9, R4, R0   # 0x06e8
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x06ec
        MOV_P            R1, 1, R8, R0, R0   # 0x06f0
        OR               R0, R6, R5, R0   # 0x06f4
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x06f8
        MOV_P            R10, 1, R8, R0, R0   # 0x06fc
        SETP_LT_U_NP     P1, R0, R14, R4   # 0x0700
        MOV_P            R1, 1, R8, R0, R0   # 0x0704
        SETP_LT_U_NP     P1, R0, R14, R5   # 0x0708
        MOV_P            R10, 1, R8, R0, R0   # 0x070c
        SETP_LT_U_NP     P1, R0, R14, R9   # 0x0710
        MOV_P            R1, 1, R8, R0, R0   # 0x0714
        SETP_LT_U_NP     P1, R0, R14, R6   # 0x0718
        MOV_P            R10, 1, R8, R0, R0   # 0x071c
        C_FADD           R10, R10   # 0x0720
        MOVI48           R0, 3212836864   # 0x0722
        C_FADD           R10, R0   # 0x0728
        C_FADD           R1, R1   # 0x072a
        MOVI48           R2, 1065353216   # 0x072c
        FSUB             R11, R2, R1, R0   # 0x0732
        MOVI48           R0, 1056964608   # 0x0736
        C_FMUL           R11, R0   # 0x073c
        C_FMUL           R10, R0   # 0x073e
        MOVI48           R6, 1056964608   # 0x0740
        C_MOV            R0, R10   # 0x0746
        C_FMUL           R0, R0   # 0x0748
        FFMA_F0          R1, R11, R11, R0   # 0x074a
        C_FADD           R1, R2   # 0x074e
        MOVI48           R4, 1065353216   # 0x0750
        C_MOV            R0, R1   # 0x0756
        C_FMUL           R0, R12   # 0x0758
        MOVI48           R9, 8388608   # 0x075a
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x0760
        C_MOV            R2, R1   # 0x0764
        MOV_P            R2, 1, R0, R0, R0   # 0x0766
        MOVI             R0, 0   # 0x076a
        MOVI             R3, 24   # 0x076e
        MOV_P            R0, 1, R3, R0, R0   # 0x0772
        SHRI             R3, R2, 23   # 0x0776
        SUB              R0, R3, R0, R0   # 0x077a
        MOVI48           R7, 8388607   # 0x077e
        C_AND            R2, R7   # 0x0784
        ADDI             R0, R0, -127   # 0x0786
        ANDI             R3, R0, 1   # 0x078a
        SHLI             R3, R3, 23   # 0x078e
        OR               R2, R3, R2, R0   # 0x0792
        C_ADD            R2, R4   # 0x0796
        RSQRT_F32        R3, R2, R0, R0   # 0x0798
        C_MOV            R4, R2   # 0x079c
        C_FMUL           R4, R3   # 0x079e
        C_FMUL           R3, R6   # 0x07a0
        FNEG_F0          R5, R4, R0, R0   # 0x07a2
        FFMA_F0          R5, R5, R3, R6   # 0x07a6
        FFMA_ACC_F0      R4, R4, R5   # 0x07aa
        FNEG_F0          R6, R4, R0, R0   # 0x07ac
        FFMA_ACC_F0      R2, R6, R4   # 0x07b0
        FFMA_ACC_F0      R3, R3, R5   # 0x07b2
        FFMA_F0          R2, R2, R3, R4   # 0x07b4
        ANDI             R0, R0, 1022   # 0x07b8
        SHLI             R0, R0, 22   # 0x07bc
        ADD              R0, R2, R0, R0   # 0x07c0
        SETP_EQ_NP       P1, R0, R1, R14   # 0x07c4
        MOV_P            R0, 1, R1, R0, R0   # 0x07c8
        AND              R2, R1, R8, R0   # 0x07cc
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x07d0
        MOV_P            R0, 1, R1, R0, R0   # 0x07d4
        SETP_LT_NPI      P1, R0, R1, 0   # 0x07d8
        C_MOV            R1, R0   # 0x07dc
        MOV_P            R1, 1, R8, R0, R0   # 0x07de
        SETP_NE_NPI      P1, R0, R2, 0   # 0x07e2
        MOV_P            R0, 1, R1, R0, R0   # 0x07e6
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x07ea
        MOV_P            R0, 1, R8, R0, R0   # 0x07ee
        AND              R1, R0, R8, R0   # 0x07f2
        C_MOV            R2, R1   # 0x07f6
        C_FMUL           R2, R12   # 0x07f8
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x07fa
        ST_PRED_LOCAL    2, 228   # 0x07fe
        C_MOV            R3, R1   # 0x0802
        MOV_P            R3, 1, R2, R0, R0   # 0x0804
        AND              R2, R3, R7, R0   # 0x0808
        MOVI48           R8, 1065353216   # 0x080c
        OR               R4, R2, R8, R0   # 0x0812
        RCP_F32          R5, R4, R0, R0   # 0x0816
        FNEG_F0          R2, R4, R0, R0   # 0x081a
        FFMA_F0          R6, R2, R5, R8   # 0x081e
        FFMA_ACC_F0      R5, R5, R6   # 0x0822
        FFMA_F0          R6, R2, R5, R8   # 0x0824
        FFMA_ACC_F0      R5, R5, R6   # 0x0828
        FFMA_F0          R6, R2, R5, R8   # 0x082a
        FFMA_ACC_F0      R5, R6, R5   # 0x082e
        ADDI             R6, R5, -1   # 0x0830
        FSUB             R7, R5, R6, R0   # 0x0834
        MOVI48           R9, 1056964608   # 0x0838
        C_FMUL           R7, R9   # 0x083e
        FFMA_ACC_F0      R8, R2, R5   # 0x0840
        FFMA_F0          R4, R4, R7, R8   # 0x0842
        ANDI             R7, R5, 1   # 0x0846
        SETP_NE_NPI      P2, R0, R7, 0   # 0x084a
        C_MOV            R7, R5   # 0x084e
        MOV_P            R7, 2, R6, R0, R0   # 0x0850
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x0854
        C_MOV            R9, R5   # 0x0858
        MOV_P            R9, 1, R7, R0, R0   # 0x085a
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x085e
        MOV_P            R9, 1, R6, R0, R0   # 0x0862
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x0866
        C_MOV            R4, R5   # 0x086a
        MOV_P            R4, 1, R9, R0, R0   # 0x086c
        ADDI             R6, R5, 1   # 0x0870
        FSUB             R5, R6, R5, R0   # 0x0874
        MOVI48           R7, 1056964608   # 0x0878
        C_FMUL           R5, R7   # 0x087e
        C_MOV            R7, R4   # 0x0880
        MOV_P            R7, 2, R6, R0, R0   # 0x0882
        FFMA_F0          R5, R2, R5, R8   # 0x0886
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x088a
        C_MOV            R9, R4   # 0x088e
        MOV_P            R9, 1, R7, R0, R0   # 0x0890
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x0894
        MOV_P            R9, 1, R6, R0, R0   # 0x0898
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x089c
        MOV_P            R4, 1, R9, R0, R0   # 0x08a0
        SHRI             R3, R3, 23   # 0x08a4
        MOVI             R5, 0   # 0x08a8
        MOVI             R6, 24   # 0x08ac
        LD_PRED_LOCAL    2, 228   # 0x08b0
        MOV_P            R5, 1, R6, R0, R0   # 0x08b4
        SUB              R3, R5, R3, R0   # 0x08b8
        SHRI             R5, R4, 23   # 0x08bc
        C_ADD            R5, R3   # 0x08c0
        MOVI48           R3, 4294967170   # 0x08c2
        C_SUB            R3, R5   # 0x08c8
        SETP_LT_NP       P1, R0, R6, R3   # 0x08ca
        ST_PRED_LOCAL    2, 228   # 0x08ce
        MOVI             R6, 24   # 0x08d2
        MOV_P            R3, 1, R6, R0, R0   # 0x08d6
        ADDI             R6, R3, -1   # 0x08da
        MOVI             R7, 1   # 0x08de
        SHL              R6, R7, R6, R0   # 0x08e2
        C_SHL            R7, R3   # 0x08e6
        MOVI48           R8, 8388607   # 0x08e8
        AND              R8, R4, R8, R0   # 0x08ee
        MOVI48           R9, 8388608   # 0x08f2
        OR               R9, R8, R9, R0   # 0x08f8
        SHR              R3, R9, R3, R0   # 0x08fc
        ADDI             R7, R7, -1   # 0x0900
        AND              R7, R9, R7, R0   # 0x0904
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x0908
        ST_PRED_LOCAL    2, 232   # 0x090c
        MOVI48           R9, 8388608   # 0x0910
        SETP_EQ_NP       P1, R0, R7, R6   # 0x0916
        ST_PRED_LOCAL    2, 236   # 0x091a
        SHLI             R6, R5, 23   # 0x091e
        C_OR             R6, R8   # 0x0922
        MOVI48           R7, 1065353216   # 0x0924
        FFMA_F0          R2, R2, R4, R7   # 0x092a
        ANDI             R4, R3, 1   # 0x092e
        SETP_NE_NPI      P1, R0, R4, 0   # 0x0932
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0936
        PAND             P1, 2, 1   # 0x093a
        SETP_LT_F_NP     P2, R0, R13, R2   # 0x093c
        POR              P1, 2, 1   # 0x0940
        LD_PRED_LOCAL    4, 232   # 0x0942
        PAND             P1, 2, 1   # 0x0946
        ADD              R2, R6, R7, R0   # 0x0948
        LD_PRED_LOCAL    4, 228   # 0x094c
        POR              P1, 2, 1   # 0x0950
        ADDI_P           R3, 1, R3, 1   # 0x0952
        LD_PRED_LOCAL    2, 228   # 0x0956
        MOV_P            R3, 1, R13, R0, R0   # 0x095a
        MOVI48           R4, 4294967169   # 0x095e
        SETP_LT_NP       P1, R0, R4, R5   # 0x0964
        MOV_P            R3, 1, R2, R0, R0   # 0x0968
        MOVI             R2, 127   # 0x096c
        SETP_LT_NP       P1, R0, R2, R5   # 0x0970
        MOV_P            R3, 1, R14, R0, R0   # 0x0974
        SETP_EQ_NP       P1, R0, R1, R14   # 0x0978
        MOV_P            R3, 1, R13, R0, R0   # 0x097c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x0980
        MOV_P            R3, 1, R14, R0, R0   # 0x0984
        SETP_LT_U_NP     P1, R0, R14, R1   # 0x0988
        MOVI48           R14, 2147483647   # 0x098c
        MOVI48           R1, 2147483648   # 0x0992
        C_AND            R0, R1   # 0x0998
        OR               R0, R3, R0, R0   # 0x099a
        MOV_P            R0, 1, R14, R0, R0   # 0x099e
        MOVI48           R1, 1080452710   # 0x09a2
        ST_LOCAL         R1, 24   # 0x09a8
        C_FMUL           R11, R0   # 0x09ac
        ST_LOCAL         R11, 16   # 0x09ae
        C_FMUL           R10, R0   # 0x09b2
        FNEG_F0          R0, R0, R0, R0   # 0x09b4
        ST_LOCAL         R0, 20   # 0x09b8
        MOVI             R3, 0   # 0x09bc
        MOVI             R4, 0   # 0x09c0
        MOVI             R5, 0   # 0x09c4
        MOVI             R0, 0   # 0x09c8
        ST_LOCAL         R0, 28   # 0x09cc
        ST_LOCAL         R0, 32   # 0x09d0
        MOVI48           R0, 1065353216   # 0x09d4
        ST_LOCAL         R0, 148   # 0x09da
        ST_LOCAL         R0, 152   # 0x09de
        ST_LOCAL         R0, 156   # 0x09e2
        MOVI             R0, 0   # 0x09e6
        ST_LOCAL         R0, 120   # 0x09ea
L09ee:  ST_LOCAL         R10, 40   # 0x09ee
        ST_LOCAL         R5, 132   # 0x09f2
        ST_LOCAL         R4, 128   # 0x09f6
        ST_LOCAL         R3, 124   # 0x09fa
        LD_LOCAL         R0, 20   # 0x09fe
        ST_LOCAL         R0, 20   # 0x0a02
        FABS_F0          R1, R0, R0, R0   # 0x0a06
        C_FMUL           R1, R12   # 0x0a0a
        AND              R2, R0, R14, R0   # 0x0a0c
        ST_LOCAL         R2, 80   # 0x0a10
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x0a14
        ST_PRED_LOCAL    2, 232   # 0x0a18
        ST_LOCAL         R1, 136   # 0x0a1c
        MOV_P            R2, 1, R1, R0, R0   # 0x0a20
        ST_LOCAL         R2, 44   # 0x0a24
        MOVI48           R0, 8388607   # 0x0a28
        AND              R0, R2, R0, R0   # 0x0a2e
        MOVI48           R11, 8388607   # 0x0a32
        MOVI48           R3, 1065353216   # 0x0a38
        C_OR             R0, R3   # 0x0a3e
        RCP_F32          R1, R0, R0, R0   # 0x0a40
        FNEG_F0          R2, R0, R0, R0   # 0x0a44
        FFMA_F0          R4, R2, R1, R3   # 0x0a48
        FFMA_ACC_F0      R1, R1, R4   # 0x0a4c
        FFMA_F0          R4, R2, R1, R3   # 0x0a4e
        FFMA_ACC_F0      R1, R1, R4   # 0x0a52
        FFMA_F0          R4, R2, R1, R3   # 0x0a54
        FFMA_ACC_F0      R1, R4, R1   # 0x0a58
        ADDI             R4, R1, -1   # 0x0a5a
        FSUB             R6, R1, R4, R0   # 0x0a5e
        MOVI48           R5, 1056964608   # 0x0a62
        C_FMUL           R6, R5   # 0x0a68
        MOVI48           R8, 1056964608   # 0x0a6a
        FFMA_F0          R5, R2, R1, R3   # 0x0a70
        FFMA_F0          R0, R0, R6, R5   # 0x0a74
        ANDI             R6, R1, 1   # 0x0a78
        SETP_NE_NPI      P1, R0, R6, 0   # 0x0a7c
        C_MOV            R6, R1   # 0x0a80
        MOV_P            R6, 1, R4, R0, R0   # 0x0a82
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0a86
        C_MOV            R7, R1   # 0x0a8a
        MOV_P            R7, 2, R6, R0, R0   # 0x0a8c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0a90
        MOV_P            R7, 2, R4, R0, R0   # 0x0a94
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x0a98
        C_MOV            R4, R1   # 0x0a9c
        MOV_P            R4, 2, R7, R0, R0   # 0x0a9e
        ADDI             R0, R1, 1   # 0x0aa2
        FSUB             R1, R0, R1, R0   # 0x0aa6
        C_MOV            R6, R4   # 0x0aaa
        MOV_P            R6, 1, R0, R0, R0   # 0x0aac
        C_FMUL           R1, R8   # 0x0ab0
        MOVI48           R3, 2147483647   # 0x0ab2
        MOVI48           R14, 1056964608   # 0x0ab8
        FFMA_F0          R1, R2, R1, R5   # 0x0abe
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0ac2
        C_MOV            R8, R4   # 0x0ac6
        MOV_P            R8, 1, R6, R0, R0   # 0x0ac8
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x0acc
        MOV_P            R8, 1, R0, R0, R0   # 0x0ad0
        FABS_F0          R1, R10, R0, R0   # 0x0ad4
        C_FMUL           R1, R12   # 0x0ad8
        AND              R3, R10, R3, R0   # 0x0ada
        ST_LOCAL         R3, 92   # 0x0ade
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x0ae2
        ST_PRED_LOCAL    2, 228   # 0x0ae6
        ST_LOCAL         R1, 144   # 0x0aea
        MOV_P            R3, 1, R1, R0, R0   # 0x0aee
        ST_LOCAL         R3, 36   # 0x0af2
        AND              R0, R3, R11, R0   # 0x0af6
        MOVI48           R3, 1065353216   # 0x0afa
        OR               R7, R0, R3, R0   # 0x0b00
        RCP_F32          R6, R7, R0, R0   # 0x0b04
        FNEG_F0          R0, R7, R0, R0   # 0x0b08
        ST_LOCAL         R0, 12   # 0x0b0c
        FFMA_F0          R9, R0, R6, R3   # 0x0b10
        FFMA_ACC_F0      R6, R6, R9   # 0x0b14
        FFMA_F0          R9, R0, R6, R3   # 0x0b16
        FFMA_ACC_F0      R6, R6, R9   # 0x0b1a
        FFMA_F0          R9, R0, R6, R3   # 0x0b1c
        FFMA_F0          R9, R9, R6, R6   # 0x0b20
        MOVI48           R1, 2147483647   # 0x0b24
        ADDI             R10, R9, -1   # 0x0b2a
        FSUB             R11, R9, R10, R0   # 0x0b2e
        C_FMUL           R11, R14   # 0x0b32
        FFMA_F0          R6, R0, R9, R3   # 0x0b34
        FFMA_F0          R7, R7, R11, R6   # 0x0b38
        ANDI             R11, R9, 1   # 0x0b3c
        SETP_NE_NPI      P1, R0, R11, 0   # 0x0b40
        ST_PRED_LOCAL    2, 240   # 0x0b44
        C_MOV            R11, R9   # 0x0b48
        MOV_P            R11, 1, R10, R0, R0   # 0x0b4a
        MOVI48           R0, 1266679808   # 0x0b4e
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x0b54
        C_MOV            R13, R9   # 0x0b58
        MOV_P            R13, 1, R11, R0, R0   # 0x0b5a
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x0b5e
        MOV_P            R13, 1, R10, R0, R0   # 0x0b62
        LD_LOCAL         R7, 16   # 0x0b66
        ST_LOCAL         R7, 16   # 0x0b6a
        FABS_F0          R3, R7, R0, R0   # 0x0b6e
        C_FMUL           R3, R0   # 0x0b72
        AND              R1, R7, R1, R0   # 0x0b74
        ST_LOCAL         R1, 84   # 0x0b78
        MOVI48           R0, 8388608   # 0x0b7c
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x0b82
        ST_PRED_LOCAL    2, 236   # 0x0b86
        C_MOV            R7, R1   # 0x0b8a
        ST_LOCAL         R3, 140   # 0x0b8c
        MOV_P            R7, 1, R3, R0, R0   # 0x0b90
        MOVI48           R0, 8388607   # 0x0b94
        AND              R10, R7, R0, R0   # 0x0b9a
        MOVI48           R3, 1065353216   # 0x0b9e
        C_OR             R10, R3   # 0x0ba4
        RCP_F32          R11, R10, R0, R0   # 0x0ba6
        FNEG_F0          R12, R10, R0, R0   # 0x0baa
        FFMA_F0          R14, R12, R11, R3   # 0x0bae
        FFMA_ACC_F0      R11, R11, R14   # 0x0bb2
        FFMA_F0          R14, R12, R11, R3   # 0x0bb4
        FFMA_ACC_F0      R11, R11, R14   # 0x0bb8
        FFMA_F0          R14, R12, R11, R3   # 0x0bba
        FFMA_F0          R14, R14, R11, R11   # 0x0bbe
        ADDI             R1, R14, -1   # 0x0bc2
        FSUB             R0, R14, R1, R0   # 0x0bc6
        MOVI48           R11, 1056964608   # 0x0bca
        C_FMUL           R0, R11   # 0x0bd0
        FFMA_F0          R11, R12, R14, R3   # 0x0bd2
        FFMA_F0          R0, R10, R0, R11   # 0x0bd6
        ANDI             R10, R14, 1   # 0x0bda
        SETP_NE_NPI      P2, R0, R10, 0   # 0x0bde
        C_MOV            R10, R14   # 0x0be2
        MOV_P            R10, 2, R1, R0, R0   # 0x0be4
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0be8
        C_MOV            R3, R14   # 0x0bec
        MOV_P            R3, 1, R10, R0, R0   # 0x0bee
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0bf2
        MOV_P            R3, 1, R1, R0, R0   # 0x0bf6
        MOVI             R0, 0   # 0x0bfa
        SETP_LT_F_NP     P1, R0, R0, R5   # 0x0bfe
        MOV_P            R4, 1, R8, R0, R0   # 0x0c02
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x0c06
        C_MOV            R10, R9   # 0x0c0a
        MOV_P            R10, 1, R13, R0, R0   # 0x0c0c
        MOVI             R13, 0   # 0x0c10
        ADDI             R0, R9, 1   # 0x0c14
        FSUB             R1, R0, R9, R0   # 0x0c18
        C_MOV            R5, R10   # 0x0c1c
        LD_PRED_LOCAL    2, 240   # 0x0c1e
        MOV_P            R5, 1, R0, R0, R0   # 0x0c22
        MOVI48           R8, 1056964608   # 0x0c26
        C_FMUL           R1, R8   # 0x0c2c
        LD_LOCAL         R8, 12   # 0x0c2e
        FFMA_F0          R1, R8, R1, R6   # 0x0c32
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0c36
        C_MOV            R9, R10   # 0x0c3a
        MOV_P            R9, 1, R5, R0, R0   # 0x0c3c
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x0c40
        MOV_P            R9, 1, R0, R0, R0   # 0x0c44
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0c48
        C_MOV            R8, R14   # 0x0c4c
        MOV_P            R8, 1, R3, R0, R0   # 0x0c4e
        ADDI             R0, R14, 1   # 0x0c52
        FSUB             R1, R0, R14, R0   # 0x0c56
        MOVI48           R3, 1056964608   # 0x0c5a
        C_FMUL           R1, R3   # 0x0c60
        C_MOV            R3, R8   # 0x0c62
        MOV_P            R3, 2, R0, R0, R0   # 0x0c64
        FFMA_F0          R1, R12, R1, R11   # 0x0c68
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0c6c
        C_MOV            R5, R8   # 0x0c70
        MOV_P            R5, 1, R3, R0, R0   # 0x0c72
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x0c76
        MOV_P            R5, 1, R0, R0, R0   # 0x0c7a
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x0c7e
        MOV_P            R8, 1, R5, R0, R0   # 0x0c82
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x0c86
        MOV_P            R10, 1, R9, R0, R0   # 0x0c8a
        LD_LOCAL         R0, 44   # 0x0c8e
        SHRI             R0, R0, 23   # 0x0c92
        MOVI             R9, 0   # 0x0c96
        MOVI             R1, 0   # 0x0c9a
        MOVI             R5, 24   # 0x0c9e
        LD_PRED_LOCAL    2, 232   # 0x0ca2
        MOV_P            R1, 1, R5, R0, R0   # 0x0ca6
        SUB              R0, R1, R0, R0   # 0x0caa
        SHRI             R1, R4, 23   # 0x0cae
        ADD              R3, R1, R0, R0   # 0x0cb2
        MOVI48           R0, 4294967170   # 0x0cb6
        C_SUB            R0, R3   # 0x0cbc
        SETP_LT_NP       P1, R0, R5, R0   # 0x0cbe
        ST_PRED_LOCAL    2, 232   # 0x0cc2
        MOV_P            R0, 1, R5, R0, R0   # 0x0cc6
        MOVI             R14, 1   # 0x0cca
        SHL              R1, R14, R0, R0   # 0x0cce
        ADDI             R1, R1, -1   # 0x0cd2
        MOVI48           R6, 1065353216   # 0x0cd6
        FFMA_ACC_F0      R6, R2, R4   # 0x0cdc
        MOVI48           R2, 8388607   # 0x0cde
        C_AND            R4, R2   # 0x0ce4
        MOVI48           R2, 8388608   # 0x0ce6
        OR               R2, R4, R2, R0   # 0x0cec
        AND              R1, R2, R1, R0   # 0x0cf0
        C_SHR            R2, R0   # 0x0cf4
        ADDI             R0, R0, -1   # 0x0cf6
        SHL              R0, R14, R0, R0   # 0x0cfa
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0cfe
        ST_PRED_LOCAL    2, 240   # 0x0d02
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0d06
        ST_PRED_LOCAL    2, 244   # 0x0d0a
        SHLI             R0, R3, 23   # 0x0d0e
        C_OR             R0, R4   # 0x0d12
        ANDI             R1, R2, 1   # 0x0d14
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0d18
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x0d1c
        PAND             P1, 2, 1   # 0x0d20
        SETP_LT_F_NP     P2, R0, R13, R6   # 0x0d22
        POR              P1, 2, 1   # 0x0d26
        LD_PRED_LOCAL    4, 240   # 0x0d28
        PAND             P1, 2, 1   # 0x0d2c
        LD_PRED_LOCAL    4, 236   # 0x0d2e
        POR              P1, 2, 1   # 0x0d32
        ADDI_P           R2, 1, R2, 1   # 0x0d34
        LD_PRED_LOCAL    2, 232   # 0x0d38
        MOV_P            R2, 1, R9, R0, R0   # 0x0d3c
        MOVI48           R4, 1065353216   # 0x0d40
        C_ADD            R0, R4   # 0x0d46
        MOVI48           R1, 4294967169   # 0x0d48
        SETP_LT_NP       P1, R0, R1, R3   # 0x0d4e
        MOV_P            R2, 1, R0, R0, R0   # 0x0d52
        SHRI             R0, R7, 23   # 0x0d56
        MOVI             R1, 0   # 0x0d5a
        LD_PRED_LOCAL    2, 236   # 0x0d5e
        MOV_P            R1, 1, R5, R0, R0   # 0x0d62
        SUB              R0, R1, R0, R0   # 0x0d66
        SHRI             R1, R8, 23   # 0x0d6a
        ADD              R6, R1, R0, R0   # 0x0d6e
        MOVI48           R0, 4294967170   # 0x0d72
        C_SUB            R0, R6   # 0x0d78
        SETP_LT_NP       P1, R0, R5, R0   # 0x0d7a
        ST_PRED_LOCAL    2, 232   # 0x0d7e
        MOV_P            R0, 1, R5, R0, R0   # 0x0d82
        SHL              R1, R14, R0, R0   # 0x0d86
        ADDI             R1, R1, -1   # 0x0d8a
        FFMA_F0          R7, R12, R8, R4   # 0x0d8e
        MOVI48           R12, 8388607   # 0x0d92
        C_AND            R8, R12   # 0x0d98
        MOVI48           R4, 8388608   # 0x0d9a
        OR               R4, R8, R4, R0   # 0x0da0
        AND              R1, R4, R1, R0   # 0x0da4
        C_SHR            R4, R0   # 0x0da8
        ADDI             R0, R0, -1   # 0x0daa
        SHL              R0, R14, R0, R0   # 0x0dae
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0db2
        ST_PRED_LOCAL    2, 236   # 0x0db6
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0dba
        ST_PRED_LOCAL    2, 240   # 0x0dbe
        SHLI             R0, R6, 23   # 0x0dc2
        C_OR             R0, R8   # 0x0dc6
        ANDI             R1, R4, 1   # 0x0dc8
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0dcc
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x0dd0
        PAND             P1, 2, 1   # 0x0dd4
        SETP_LT_F_NP     P2, R0, R13, R7   # 0x0dd6
        POR              P1, 2, 1   # 0x0dda
        LD_PRED_LOCAL    4, 236   # 0x0ddc
        PAND             P1, 2, 1   # 0x0de0
        LD_PRED_LOCAL    4, 232   # 0x0de2
        POR              P1, 2, 1   # 0x0de6
        ADDI_P           R4, 1, R4, 1   # 0x0de8
        LD_PRED_LOCAL    2, 232   # 0x0dec
        MOV_P            R4, 1, R9, R0, R0   # 0x0df0
        MOVI48           R8, 1065353216   # 0x0df4
        C_ADD            R0, R8   # 0x0dfa
        MOVI48           R1, 4294967169   # 0x0dfc
        SETP_LT_NP       P1, R0, R1, R6   # 0x0e02
        MOV_P            R4, 1, R0, R0, R0   # 0x0e06
        LD_LOCAL         R0, 36   # 0x0e0a
        SHRI             R0, R0, 23   # 0x0e0e
        MOVI             R1, 0   # 0x0e12
        LD_PRED_LOCAL    2, 228   # 0x0e16
        MOV_P            R1, 1, R5, R0, R0   # 0x0e1a
        SUB              R0, R1, R0, R0   # 0x0e1e
        SHRI             R1, R10, 23   # 0x0e22
        C_ADD            R1, R0   # 0x0e26
        MOVI48           R0, 4294967170   # 0x0e28
        SUB              R7, R0, R1, R0   # 0x0e2e
        SETP_LT_NP       P1, R0, R5, R7   # 0x0e32
        ST_PRED_LOCAL    2, 228   # 0x0e36
        MOV_P            R7, 1, R5, R0, R0   # 0x0e3a
        LD_LOCAL         R0, 12   # 0x0e3e
        FFMA_ACC_F0      R8, R0, R10   # 0x0e42
        C_AND            R10, R12   # 0x0e44
        SHL              R0, R14, R7, R0   # 0x0e46
        ADDI             R0, R0, -1   # 0x0e4a
        MOVI48           R5, 8388608   # 0x0e4e
        OR               R11, R10, R5, R0   # 0x0e54
        AND              R12, R11, R0, R0   # 0x0e58
        SHR              R0, R11, R7, R0   # 0x0e5c
        ADDI             R7, R7, -1   # 0x0e60
        MOVI             R5, 1   # 0x0e64
        ST_LOCAL         R5, 44   # 0x0e68
        SHL              R7, R14, R7, R0   # 0x0e6c
        SETP_LT_U_NP     P1, R0, R7, R12   # 0x0e70
        ST_PRED_LOCAL    2, 232   # 0x0e74
        MOVI48           R11, 8388608   # 0x0e78
        SETP_EQ_NP       P1, R0, R12, R7   # 0x0e7e
        ST_PRED_LOCAL    2, 236   # 0x0e82
        MOVI48           R12, 1266679808   # 0x0e86
        SHLI             R7, R1, 23   # 0x0e8c
        C_OR             R7, R10   # 0x0e90
        ANDI             R10, R0, 1   # 0x0e92
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0e96
        ST_PRED_LOCAL    2, 240   # 0x0e9a
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x0e9e
        ST_PRED_LOCAL    2, 244   # 0x0ea2
        MOVI48           R10, 2147483647   # 0x0ea6
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x0eac
        LD_PRED_LOCAL    4, 236   # 0x0eb0
        PAND             P1, 1, 2   # 0x0eb4
        LD_PRED_LOCAL    4, 240   # 0x0eb6
        POR              P1, 2, 1   # 0x0eba
        LD_PRED_LOCAL    4, 232   # 0x0ebc
        PAND             P1, 2, 1   # 0x0ec0
        MOVI48           R5, 1065353216   # 0x0ec2
        C_ADD            R7, R5   # 0x0ec8
        LD_PRED_LOCAL    4, 228   # 0x0eca
        POR              P1, 2, 1   # 0x0ece
        ADDI_P           R0, 1, R0, 1   # 0x0ed0
        LD_PRED_LOCAL    2, 228   # 0x0ed4
        MOV_P            R0, 1, R9, R0, R0   # 0x0ed8
        MOVI48           R5, 4294967169   # 0x0edc
        SETP_LT_NP       P1, R0, R5, R1   # 0x0ee2
        MOV_P            R0, 1, R7, R0, R0   # 0x0ee6
        MOVI             R5, 127   # 0x0eea
        SETP_LT_NP       P1, R0, R5, R3   # 0x0eee
        ST_PRED_LOCAL    2, 228   # 0x0ef2
        SETP_LT_NP       P2, R0, R5, R6   # 0x0ef6
        SETP_LT_NP       P1, R0, R5, R1   # 0x0efa
        MOVI48           R3, 2139095040   # 0x0efe
        MOV_P            R0, 1, R3, R0, R0   # 0x0f04
        MOV_P            R4, 2, R3, R0, R0   # 0x0f08
        LD_LOCAL         R7, 84   # 0x0f0c
        SETP_EQ_NP       P1, R0, R7, R3   # 0x0f10
        MOV_P            R4, 1, R9, R0, R0   # 0x0f14
        LD_LOCAL         R6, 92   # 0x0f18
        SETP_EQ_NP       P1, R0, R6, R3   # 0x0f1c
        MOV_P            R0, 1, R9, R0, R0   # 0x0f20
        LD_PRED_LOCAL    2, 228   # 0x0f24
        MOV_P            R2, 1, R3, R0, R0   # 0x0f28
        LD_LOCAL         R5, 80   # 0x0f2c
        SETP_EQ_NP       P1, R0, R5, R3   # 0x0f30
        MOV_P            R2, 1, R9, R0, R0   # 0x0f34
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x0f38
        MOV_P            R2, 1, R3, R0, R0   # 0x0f3c
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0f40
        MOV_P            R0, 1, R3, R0, R0   # 0x0f44
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x0f48
        C_MOV            R1, R7   # 0x0f4c
        MOV_P            R4, 1, R3, R0, R0   # 0x0f4e
        SETP_LT_U_NP     P1, R0, R3, R1   # 0x0f52
        ST_PRED_LOCAL    2, 228   # 0x0f56
        SETP_LT_U_NP     P2, R0, R3, R6   # 0x0f5a
        SETP_LT_U_NP     P1, R0, R3, R5   # 0x0f5e
        MOVI48           R5, 2147483648   # 0x0f62
        LD_LOCAL         R1, 20   # 0x0f68
        C_AND            R1, R5   # 0x0f6c
        LD_LOCAL         R3, 40   # 0x0f6e
        C_AND            R3, R5   # 0x0f72
        LD_LOCAL         R6, 16   # 0x0f74
        C_AND            R6, R5   # 0x0f78
        C_OR             R4, R6   # 0x0f7a
        OR               R3, R0, R3, R0   # 0x0f7c
        C_OR             R2, R1   # 0x0f80
        MOV_P            R2, 1, R10, R0, R0   # 0x0f82
        MOV_P            R3, 2, R10, R0, R0   # 0x0f86
        LD_PRED_LOCAL    2, 228   # 0x0f8a
        MOV_P            R4, 1, R10, R0, R0   # 0x0f8e
        MOVI48           R1, 4294967295   # 0x0f92
        MOVI48           R0, 4294967295   # 0x0f98
        ST_LOCAL         R0, 36   # 0x0f9e
        C_ST_GLOBAL      R1, R15   # 0x0fa2
        MOVI48           R0, 1900671690   # 0x0fa4
        ST_LOCAL         R0, 12   # 0x0faa
        LD_LOCAL         R0, 24   # 0x0fae
        FNEG_F0          R1, R0, R0, R0   # 0x0fb2
        ST_LOCAL         R2, 64   # 0x0fb6
        C_FMUL           R2, R1   # 0x0fba
        ST_LOCAL         R2, 68   # 0x0fbc
        LD_LOCAL         R0, 28   # 0x0fc0
        FNEG_F0          R1, R0, R0, R0   # 0x0fc4
        ST_LOCAL         R4, 56   # 0x0fc8
        C_FMUL           R4, R1   # 0x0fcc
        ST_LOCAL         R4, 72   # 0x0fce
        LD_LOCAL         R0, 32   # 0x0fd2
        FNEG_F0          R1, R0, R0, R0   # 0x0fd6
        ST_LOCAL         R3, 60   # 0x0fda
        C_FMUL           R3, R1   # 0x0fde
        ST_LOCAL         R3, 76   # 0x0fe0
        LD_LOCAL         R14, 88   # 0x0fe4
        C_BRA            L1016   # 0x0fe8
L0fea:  SETP_LE_F_NP     P1, R0, R11, R9   # 0x0fea
        LD_LOCAL         R9, 48   # 0x0fee
        LD_LOCAL         R0, 52   # 0x0ff2
        MOV_P            R9, 1, R0, R0, R0   # 0x0ff6
L0ffa:  MOVI48           R12, 1266679808   # 0x0ffa
        MOVI48           R10, 2147483647   # 0x1000
        C_ADDI           R14, 1   # 0x1006
        SETP_NE_NPI      P1, R0, R9, -1   # 0x1008
        MOVI48           R11, 8388608   # 0x100c
        BRA_PRED         5, L11e0   # 0x1012
L1016:  MOVI             R0, 32   # 0x1016
        SUB              R1, R0, R9, R0   # 0x101a
        MOVI48           R0, 321332815   # 0x101e
        SHL              R1, R0, R1, R0   # 0x1024
        MOVI48           R4, 642665631   # 0x1028
        SHR              R2, R4, R9, R0   # 0x102e
        OR               R1, R2, R1, R0   # 0x1032
        ADDI             R2, R9, -32   # 0x1036
        SHR              R2, R0, R2, R0   # 0x103a
        SETP_LT_U_NPI    P1, R0, R9, 32   # 0x103e
        MOV_P            R2, 1, R1, R0, R0   # 0x1042
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x1046
        MOV_P            R2, 1, R4, R0, R0   # 0x104a
        ANDI             R1, R2, 1   # 0x104e
        SETP_NE_NPI      P1, R0, R1, 0   # 0x1052
        BRA_PRED         5, L11fa   # 0x1056
        ST_LOCAL         R14, 88   # 0x105a
        MOVI             R0, 2   # 0x105e
        LD_GLOBAL        R4, R0, 28   # 0x1062
        C_MOV            R1, R9   # 0x1066
        C_SHLI           R1, 3   # 0x1068
        ADDI             R1, R1, 2816   # 0x106a
        LD_GLOBAL_IDX    R0, R4, R1, 0, 0   # 0x106e
        ADDI             R1, R9, 1   # 0x1072
        ST_LOCAL         R1, 52   # 0x1076
        MULI             R9, R1, 24   # 0x107a
        ADDI             R1, R9, 3320   # 0x107e
        LD_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x1082
        ADDI             R1, R9, 3332   # 0x1086
        LD_GLOBAL_IDX    R3, R4, R1, 0, 0   # 0x108a
        ST_LOCAL         R0, 48   # 0x108e
        MULI             R12, R0, 24   # 0x1092
        ADDI             R1, R12, 3320   # 0x1096
        LD_GLOBAL_IDX    R1, R4, R1, 0, 0   # 0x109a
        ADDI             R6, R12, 3332   # 0x109e
        LD_GLOBAL_IDX    R6, R4, R6, 0, 0   # 0x10a2
        LD_LOCAL         R0, 60   # 0x10a6
        LD_LOCAL         R5, 76   # 0x10aa
        FFMA_F0          R13, R6, R0, R5   # 0x10ae
        FFMA_F0          R1, R1, R0, R5   # 0x10b2
        FFMA_F0          R6, R3, R0, R5   # 0x10b6
        FFMA_F0          R11, R2, R0, R5   # 0x10ba
        ADDI             R2, R9, 3324   # 0x10be
        LD_GLOBAL_IDX    R2, R4, R2, 0, 0   # 0x10c2
        ADDI             R3, R9, 3336   # 0x10c6
        LD_GLOBAL_IDX    R3, R4, R3, 0, 0   # 0x10ca
        ADDI             R10, R12, 3324   # 0x10ce
        LD_GLOBAL_IDX    R14, R4, R10, 0, 0   # 0x10d2
        ADDI             R10, R12, 3336   # 0x10d6
        LD_GLOBAL_IDX    R10, R4, R10, 0, 0   # 0x10da
        LD_LOCAL         R0, 56   # 0x10de
        LD_LOCAL         R7, 72   # 0x10e2
        FFMA_F0          R10, R10, R0, R7   # 0x10e6
        FFMA_F0          R14, R14, R0, R7   # 0x10ea
        FFMA_F0          R5, R3, R0, R7   # 0x10ee
        FFMA_F0          R3, R2, R0, R7   # 0x10f2
        ADDI             R2, R12, 3340   # 0x10f6
        ADDI             R12, R12, 3328   # 0x10fa
        LD_GLOBAL_IDX    R12, R4, R12, 0, 0   # 0x10fe
        LD_GLOBAL_IDX    R0, R4, R2, 0, 0   # 0x1102
        ADDI             R2, R9, 3328   # 0x1106
        LD_GLOBAL_IDX    R2, R4, R2, 0, 0   # 0x110a
        ADDI             R9, R9, 3340   # 0x110e
        LD_GLOBAL_IDX    R4, R4, R9, 0, 0   # 0x1112
        LD_LOCAL         R9, 64   # 0x1116
        LD_LOCAL         R7, 68   # 0x111a
        FFMA_F0          R8, R4, R9, R7   # 0x111e
        FFMA_F0          R2, R2, R9, R7   # 0x1122
        FFMA_F0          R4, R0, R9, R7   # 0x1126
        FFMA_F0          R12, R12, R9, R7   # 0x112a
        C_MOV            R0, R3   # 0x112e
        C_FMAX           R0, R5   # 0x1130
        C_MOV            R9, R11   # 0x1132
        C_FMAX           R9, R6   # 0x1134
        C_FMIN           R9, R0   # 0x1136
        C_FMIN           R3, R5   # 0x1138
        C_FMIN           R11, R6   # 0x113a
        C_MOV            R0, R14   # 0x113c
        C_FMAX           R0, R10   # 0x113e
        C_MOV            R6, R1   # 0x1140
        C_FMAX           R6, R13   # 0x1142
        C_FMIN           R6, R0   # 0x1144
        C_MOV            R0, R2   # 0x1146
        C_FMAX           R0, R8   # 0x1148
        LD_LOCAL         R5, 12   # 0x114a
        C_FMIN           R0, R5   # 0x114e
        C_FMIN           R9, R0   # 0x1150
        C_FMAX           R11, R3   # 0x1152
        C_FMIN           R2, R8   # 0x1154
        MOVI             R0, 0   # 0x1156
        C_FMAX           R2, R0   # 0x115a
        C_FMAX           R11, R2   # 0x115c
        C_FMIN           R14, R10   # 0x115e
        C_FMIN           R1, R13   # 0x1160
        MOVI             R13, 0   # 0x1162
        C_MOV            R0, R12   # 0x1166
        C_FMAX           R0, R4   # 0x1168
        C_FMIN           R0, R5   # 0x116a
        SETP_LE_F_NP     P1, R0, R11, R9   # 0x116c
        PXOR             P1, 1, 0   # 0x1170
        C_FMIN           R6, R0   # 0x1172
        C_FMAX           R1, R14   # 0x1174
        C_FMIN           R12, R4   # 0x1176
        C_FMAX           R12, R13   # 0x1178
        C_FMAX           R1, R12   # 0x117a
        BRA_PRED         1, L11b6   # 0x117c
        SETP_LE_F_NP     P1, R0, R1, R6   # 0x1180
        PXOR             P1, 1, 0   # 0x1184
        BRA_PRED         1, L11b6   # 0x1186
        SETP_LT_F_NP     P1, R0, R1, R11   # 0x118a
        LD_LOCAL         R0, 52   # 0x118e
        C_MOV            R9, R0   # 0x1192
        LD_LOCAL         R1, 48   # 0x1194
        MOV_P            R9, 1, R1, R0, R0   # 0x1198
        MOV_P            R1, 1, R0, R0, R0   # 0x119c
        LD_LOCAL         R0, 44   # 0x11a0
        ST_GLOBAL_IDX    R1, R15, R0, 1, 0   # 0x11a4
        C_ADDI           R0, 1   # 0x11a8
        ST_LOCAL         R0, 44   # 0x11aa
        LD_LOCAL         R14, 88   # 0x11ae
        BRA              L0ffa   # 0x11b2
L11b6:  SETP_LE_F_NP     P1, R0, R11, R9   # 0x11b6
        LD_LOCAL         R14, 88   # 0x11ba
        BRA_PRED         1, L0fea   # 0x11be
        SETP_LE_F_NP     P1, R0, R1, R6   # 0x11c2
        PXOR             P1, 1, 0   # 0x11c6
        BRA_PRED         5, L0fea   # 0x11c8
        LD_LOCAL         R0, 44   # 0x11cc
        ADDI             R0, R0, -1   # 0x11d0
        ST_LOCAL         R0, 44   # 0x11d4
        LD_GLOBAL_IDX    R9, R15, R0, 1, 0   # 0x11d8
        BRA              L0ffa   # 0x11dc
L11e0:  MOVI48           R9, 4294967295   # 0x11e0
        C_BRA            L11fa   # 0x11e6
L11e8:  C_ADDI           R14, 1   # 0x11e8
        LD_LOCAL         R0, 44   # 0x11ea
        ADDI             R0, R0, -1   # 0x11ee
        ST_LOCAL         R0, 44   # 0x11f2
        LD_GLOBAL_IDX    R9, R15, R0, 1, 0   # 0x11f6
L11fa:  SETP_EQ_NPI      P1, R0, R9, -1   # 0x11fa
        BRA_PRED         1, L1400   # 0x11fe
        MOVI             R0, 32   # 0x1202
        SUB              R1, R0, R9, R0   # 0x1206
        MOVI48           R3, 321332815   # 0x120a
        SHL              R0, R3, R1, R0   # 0x1210
        MOVI48           R5, 642665631   # 0x1214
        SHR              R2, R5, R9, R0   # 0x121a
        OR               R0, R2, R0, R0   # 0x121e
        ADDI             R2, R9, -32   # 0x1222
        C_SHR            R3, R2   # 0x1226
        SETP_LT_U_NPI    P1, R0, R9, 32   # 0x1228
        MOV_P            R3, 1, R0, R0, R0   # 0x122c
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x1230
        MOV_P            R3, 1, R5, R0, R0   # 0x1234
        ANDI             R0, R3, 1   # 0x1238
        SETP_NE_NPI      P1, R0, R0, 0   # 0x123c
        BRA_PRED         1, L1406   # 0x1240
        MOVI48           R3, 1826150832   # 0x1244
        SHL              R0, R3, R1, R0   # 0x124a
        MOVI48           R4, 3652301664   # 0x124e
        SHR              R1, R4, R9, R0   # 0x1254
        OR               R0, R1, R0, R0   # 0x1258
        SHR              R2, R3, R2, R0   # 0x125c
        SETP_LT_U_NPI    P1, R0, R9, 32   # 0x1260
        MOV_P            R2, 1, R0, R0, R0   # 0x1264
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x1268
        MOV_P            R2, 1, R4, R0, R0   # 0x126c
        MOVI             R0, 2   # 0x1270
        LD_GLOBAL        R0, R0, 28   # 0x1274
        C_SHLI           R9, 3   # 0x1278
        ADDI             R1, R9, 2820   # 0x127a
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x127e
        ADDI             R3, R9, 2816   # 0x1282
        LD_GLOBAL_IDX    R7, R0, R3, 0, 0   # 0x1286
        ANDI             R0, R2, 1   # 0x128a
        SETP_NE_NPI      P1, R0, R0, 0   # 0x128e
        BRA_PRED         5, L11e8   # 0x1292
        ADD              R8, R7, R1, R0   # 0x1296
        LD_LOCAL         R9, 40   # 0x129a
        C_BRA            L12aa   # 0x129e
L12a0:  C_ADDI           R7, 1   # 0x12a0
        SETP_LT_NP       P1, R0, R7, R8   # 0x12a2
        BRA_PRED         5, L11e8   # 0x12a6
L12aa:  MULI             R0, R7, 40   # 0x12aa
        MOVI             R1, 2   # 0x12ae
        LD_GLOBAL        R1, R1, 28   # 0x12b2
        LD_GLOBAL_IDX    R2, R1, R0, 0, 4   # 0x12b6
        LD_LOCAL         R3, 28   # 0x12ba
        FSUB             R2, R3, R2, R0   # 0x12be
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x12c2
        LD_LOCAL         R4, 32   # 0x12c6
        FSUB             R3, R4, R3, R0   # 0x12ca
        C_MOV            R4, R9   # 0x12ce
        C_FMUL           R4, R3   # 0x12d0
        LD_LOCAL         R5, 16   # 0x12d2
        FFMA_ACC_F0      R4, R2, R5   # 0x12d6
        LD_GLOBAL_IDX    R5, R1, R0, 0, 8   # 0x12d8
        LD_LOCAL         R6, 24   # 0x12dc
        FSUB             R5, R6, R5, R0   # 0x12e0
        LD_LOCAL         R6, 20   # 0x12e4
        FFMA_F0          R6, R5, R6, R4   # 0x12e8
        C_FMUL           R3, R3   # 0x12ec
        FFMA_F0          R2, R2, R2, R3   # 0x12ee
        FFMA_ACC_F0      R2, R5, R5   # 0x12f2
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x12f4
        FNEG_F0          R1, R0, R0, R0   # 0x12f8
        FFMA_F0          R0, R0, R1, R2   # 0x12fc
        FNEG_F0          R0, R0, R0, R0   # 0x1300
        FFMA_F0          R1, R6, R6, R0   # 0x1304
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x1308
        PXOR             P1, 1, 0   # 0x130c
        BRA_PRED         1, L12a0   # 0x130e
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1312
        MOVI             R0, 0   # 0x1316
        MOVI             R2, 24   # 0x131a
        MOV_P            R0, 1, R2, R0, R0   # 0x131e
        C_MOV            R2, R1   # 0x1322
        C_FMUL           R2, R12   # 0x1324
        C_MOV            R3, R1   # 0x1326
        MOV_P            R3, 1, R2, R0, R0   # 0x1328
        MOVI48           R2, 8388607   # 0x132c
        AND              R2, R3, R2, R0   # 0x1332
        SHRI             R3, R3, 23   # 0x1336
        SUB              R0, R3, R0, R0   # 0x133a
        ADDI             R0, R0, -127   # 0x133e
        ANDI             R3, R0, 1   # 0x1342
        SHLI             R3, R3, 23   # 0x1346
        OR               R2, R3, R2, R0   # 0x134a
        MOVI48           R3, 1065353216   # 0x134e
        C_ADD            R2, R3   # 0x1354
        RSQRT_F32        R3, R2, R0, R0   # 0x1356
        C_MOV            R4, R2   # 0x135a
        C_FMUL           R4, R3   # 0x135c
        MOVI48           R9, 1056964608   # 0x135e
        C_FMUL           R3, R9   # 0x1364
        FNEG_F0          R5, R4, R0, R0   # 0x1366
        FFMA_F0          R5, R5, R3, R9   # 0x136a
        FFMA_ACC_F0      R4, R4, R5   # 0x136e
        FNEG_F0          R9, R4, R0, R0   # 0x1370
        FFMA_ACC_F0      R2, R9, R4   # 0x1374
        LD_LOCAL         R9, 40   # 0x1376
        FFMA_ACC_F0      R3, R3, R5   # 0x137a
        FFMA_F0          R2, R2, R3, R4   # 0x137c
        ANDI             R0, R0, 1022   # 0x1380
        SHLI             R0, R0, 22   # 0x1384
        ADD              R0, R2, R0, R0   # 0x1388
        MOVI48           R4, 2139095040   # 0x138c
        SETP_EQ_NP       P1, R0, R1, R4   # 0x1392
        MOV_P            R0, 1, R1, R0, R0   # 0x1396
        AND              R2, R1, R10, R0   # 0x139a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x139e
        MOV_P            R0, 1, R1, R0, R0   # 0x13a2
        SETP_LT_NPI      P1, R0, R1, 0   # 0x13a6
        C_MOV            R1, R0   # 0x13aa
        MOV_P            R1, 1, R10, R0, R0   # 0x13ac
        SETP_NE_NPI      P1, R0, R2, 0   # 0x13b0
        MOV_P            R0, 1, R1, R0, R0   # 0x13b4
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x13b8
        MOV_P            R0, 1, R10, R0, R0   # 0x13bc
        FNEG_F0          R1, R6, R0, R0   # 0x13c0
        FSUB             R2, R0, R6, R0   # 0x13c4
        FSUB             R0, R1, R0, R0   # 0x13c8
        MOVI48           R3, 953267991   # 0x13cc
        SETP_LE_F_NP     P1, R0, R0, R3   # 0x13d2
        MOV_P            R0, 1, R2, R0, R0   # 0x13d6
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x13da
        LD_LOCAL         R2, 12   # 0x13de
        SETP_LT_F_NP     P2, R0, R0, R2   # 0x13e2
        PAND             P1, 1, 2   # 0x13e6
        LD_LOCAL         R1, 36   # 0x13e8
        MOV_P            R1, 1, R7, R0, R0   # 0x13ec
        ST_LOCAL         R1, 36   # 0x13f0
        MOV_P            R2, 1, R0, R0, R0   # 0x13f4
        ST_LOCAL         R2, 12   # 0x13f8
        BRA              L12a0   # 0x13fc
L1400:  MOVI48           R9, 4294967295   # 0x1400
L1406:  SETP_NE_NPI      P1, R0, R9, -1   # 0x1406
        BRA_PRED         1, L1016   # 0x140a
        LD_LOCAL         R0, 40   # 0x140e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1412
        PXOR             P1, 1, 0   # 0x1416
        BRA_PRED         1, L1686   # 0x1418
        MOVI48           R0, 3212836864   # 0x141c
        LD_LOCAL         R1, 32   # 0x1422
        FSUB             R3, R0, R1, R0   # 0x1426
        ST_LOCAL         R3, 44   # 0x142a
        LD_LOCAL         R1, 92   # 0x142e
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1432
        ST_PRED_LOCAL    2, 228   # 0x1436
        LD_LOCAL         R0, 144   # 0x143a
        MOV_P            R1, 1, R0, R0, R0   # 0x143e
        MOVI48           R0, 8388607   # 0x1442
        AND              R0, R1, R0, R0   # 0x1448
        MOVI48           R9, 8388607   # 0x144c
        MOVI48           R8, 1065353216   # 0x1452
        C_OR             R0, R8   # 0x1458
        RCP_F32          R2, R0, R0, R0   # 0x145a
        FNEG_F0          R4, R0, R0, R0   # 0x145e
        FFMA_F0          R5, R4, R2, R8   # 0x1462
        FFMA_ACC_F0      R2, R2, R5   # 0x1466
        FABS_F0          R5, R3, R0, R0   # 0x1468
        C_FMUL           R5, R12   # 0x146c
        FFMA_F0          R6, R4, R2, R8   # 0x146e
        FFMA_F0          R7, R2, R6, R2   # 0x1472
        AND              R2, R3, R10, R0   # 0x1476
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x147a
        ST_PRED_LOCAL    2, 232   # 0x147e
        C_MOV            R6, R2   # 0x1482
        MOV_P            R6, 1, R5, R0, R0   # 0x1484
        AND              R5, R6, R9, R0   # 0x1488
        C_OR             R5, R8   # 0x148c
        C_MOV            R8, R5   # 0x148e
        C_FMUL           R8, R7   # 0x1490
        FFMA_F0          R9, R4, R8, R5   # 0x1492
        FFMA_ACC_F0      R8, R9, R7   # 0x1496
        ADDI             R7, R8, -1   # 0x1498
        FSUB             R9, R8, R7, R0   # 0x149c
        MOVI48           R3, 1056964608   # 0x14a0
        C_FMUL           R9, R3   # 0x14a6
        FFMA_F0          R10, R4, R8, R5   # 0x14a8
        FFMA_F0          R0, R0, R9, R10   # 0x14ac
        ANDI             R9, R8, 1   # 0x14b0
        SETP_NE_NPI      P2, R0, R9, 0   # 0x14b4
        C_MOV            R9, R8   # 0x14b8
        MOV_P            R9, 2, R7, R0, R0   # 0x14ba
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x14be
        C_MOV            R11, R8   # 0x14c2
        MOV_P            R11, 1, R9, R0, R0   # 0x14c4
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x14c8
        MOV_P            R11, 1, R7, R0, R0   # 0x14cc
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x14d0
        C_MOV            R7, R8   # 0x14d4
        MOV_P            R7, 1, R11, R0, R0   # 0x14d6
        ADDI             R0, R8, 1   # 0x14da
        FSUB             R8, R0, R8, R0   # 0x14de
        C_FMUL           R8, R3   # 0x14e2
        C_MOV            R9, R7   # 0x14e4
        MOV_P            R9, 2, R0, R0, R0   # 0x14e6
        FFMA_F0          R8, R4, R8, R10   # 0x14ea
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x14ee
        C_MOV            R11, R7   # 0x14f2
        MOV_P            R11, 1, R9, R0, R0   # 0x14f4
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x14f8
        MOV_P            R11, 1, R0, R0, R0   # 0x14fc
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1500
        MOV_P            R7, 1, R11, R0, R0   # 0x1504
        MOVI48           R11, 8388608   # 0x1508
        SHRI             R0, R1, 23   # 0x150e
        MOVI             R1, 0   # 0x1512
        MOVI             R8, 0   # 0x1516
        MOVI             R3, 24   # 0x151a
        LD_PRED_LOCAL    2, 228   # 0x151e
        MOV_P            R8, 1, R3, R0, R0   # 0x1522
        SUB              R0, R8, R0, R0   # 0x1526
        SHRI             R6, R6, 23   # 0x152a
        MOVI             R8, 0   # 0x152e
        LD_PRED_LOCAL    2, 232   # 0x1532
        MOV_P            R8, 1, R3, R0, R0   # 0x1536
        C_SUB            R6, R8   # 0x153a
        ADD              R0, R6, R0, R0   # 0x153c
        SHRI             R6, R7, 23   # 0x1540
        ADD              R0, R6, R0, R0   # 0x1544
        MOVI             R9, 1   # 0x1548
        SUB              R6, R9, R0, R0   # 0x154c
        SETP_LT_NP       P1, R0, R3, R6   # 0x1550
        ST_PRED_LOCAL    2, 228   # 0x1554
        MOV_P            R6, 1, R3, R0, R0   # 0x1558
        FFMA_ACC_F0      R5, R4, R7   # 0x155c
        MOVI48           R3, 8388607   # 0x155e
        C_AND            R7, R3   # 0x1564
        ADDI             R4, R6, -1   # 0x1566
        SHL              R4, R9, R4, R0   # 0x156a
        SHL              R8, R9, R6, R0   # 0x156e
        ADDI             R8, R8, -1   # 0x1572
        OR               R9, R7, R11, R0   # 0x1576
        AND              R8, R9, R8, R0   # 0x157a
        SETP_LT_U_NP     P1, R0, R4, R8   # 0x157e
        ST_PRED_LOCAL    2, 232   # 0x1582
        MOVI48           R10, 2147483647   # 0x1586
        SETP_EQ_NP       P1, R0, R8, R4   # 0x158c
        ST_PRED_LOCAL    2, 236   # 0x1590
        SHR              R4, R9, R6, R0   # 0x1594
        ANDI             R6, R4, 1   # 0x1598
        SETP_NE_NPI      P1, R0, R6, 0   # 0x159c
        ST_PRED_LOCAL    2, 240   # 0x15a0
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x15a4
        ST_PRED_LOCAL    2, 244   # 0x15a8
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x15ac
        LD_PRED_LOCAL    4, 236   # 0x15b0
        PAND             P1, 1, 2   # 0x15b4
        LD_PRED_LOCAL    4, 240   # 0x15b6
        POR              P1, 2, 1   # 0x15ba
        LD_PRED_LOCAL    4, 232   # 0x15bc
        PAND             P1, 2, 1   # 0x15c0
        ADDI             R0, R0, -127   # 0x15c2
        SHLI             R5, R0, 23   # 0x15c6
        C_OR             R5, R7   # 0x15ca
        LD_PRED_LOCAL    4, 228   # 0x15cc
        POR              P1, 2, 1   # 0x15d0
        MOVI48           R3, 1065353216   # 0x15d2
        C_ADD            R5, R3   # 0x15d8
        ADDI_P           R4, 1, R4, 1   # 0x15da
        LD_PRED_LOCAL    2, 228   # 0x15de
        MOV_P            R4, 1, R1, R0, R0   # 0x15e2
        MOVI48           R3, 4294967169   # 0x15e6
        SETP_LT_NP       P1, R0, R3, R0   # 0x15ec
        MOV_P            R4, 1, R5, R0, R0   # 0x15f0
        LD_LOCAL         R3, 40   # 0x15f4
        LD_LOCAL         R5, 44   # 0x15f8
        XOR              R3, R5, R3, R0   # 0x15fc
        MOVI48           R5, 2147483648   # 0x1600
        C_AND            R3, R5   # 0x1606
        MOVI             R5, 127   # 0x1608
        SETP_LT_NP       P1, R0, R5, R0   # 0x160c
        MOVI48           R5, 2139095040   # 0x1610
        MOV_P            R4, 1, R5, R0, R0   # 0x1616
        LD_LOCAL         R6, 92   # 0x161a
        SETP_EQ_NP       P1, R0, R6, R5   # 0x161e
        MOV_P            R4, 1, R1, R0, R0   # 0x1622
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1626
        MOV_P            R4, 2, R1, R0, R0   # 0x162a
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x162e
        MOV_P            R4, 2, R5, R0, R0   # 0x1632
        SETP_EQ_NP       P2, R0, R2, R5   # 0x1636
        MOV_P            R4, 2, R5, R0, R0   # 0x163a
        OR               R3, R4, R3, R0   # 0x163e
        C_MOV            R0, R3   # 0x1642
        MOV_P            R0, 1, R10, R0, R0   # 0x1644
        MOV_P            R3, 2, R0, R0, R0   # 0x1648
        OR               R0, R2, R6, R0   # 0x164c
        SETP_LT_U_NP     P1, R0, R5, R2   # 0x1650
        ST_PRED_LOCAL    2, 228   # 0x1654
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x1658
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x165c
        MOV_P            R3, 1, R10, R0, R0   # 0x1660
        MOV_P            R3, 2, R10, R0, R0   # 0x1664
        LD_PRED_LOCAL    2, 228   # 0x1668
        MOV_P            R3, 1, R10, R0, R0   # 0x166c
        MOVI48           R2, 4294967295   # 0x1670
        LD_LOCAL         R0, 12   # 0x1676
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x167a
        BRA_PRED         1, L18e8   # 0x167e
        BRA              L18ee   # 0x1682
L1686:  LD_LOCAL         R1, 92   # 0x1686
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x168a
        ST_PRED_LOCAL    2, 228   # 0x168e
        LD_LOCAL         R0, 144   # 0x1692
        MOV_P            R1, 1, R0, R0, R0   # 0x1696
        MOVI48           R0, 8388607   # 0x169a
        AND              R0, R1, R0, R0   # 0x16a0
        MOVI48           R9, 8388607   # 0x16a4
        MOVI48           R6, 1065353216   # 0x16aa
        C_OR             R0, R6   # 0x16b0
        RCP_F32          R2, R0, R0, R0   # 0x16b2
        FNEG_F0          R4, R0, R0, R0   # 0x16b6
        FFMA_F0          R3, R4, R2, R6   # 0x16ba
        FFMA_ACC_F0      R2, R2, R3   # 0x16be
        LD_LOCAL         R3, 32   # 0x16c0
        FSUB             R3, R6, R3, R0   # 0x16c4
        ST_LOCAL         R3, 44   # 0x16c8
        FABS_F0          R5, R3, R0, R0   # 0x16cc
        C_FMUL           R5, R12   # 0x16d0
        FFMA_ACC_F0      R6, R4, R2   # 0x16d2
        MOVI48           R8, 1065353216   # 0x16d4
        FFMA_F0          R7, R2, R6, R2   # 0x16da
        AND              R2, R3, R10, R0   # 0x16de
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x16e2
        ST_PRED_LOCAL    2, 232   # 0x16e6
        C_MOV            R6, R2   # 0x16ea
        MOV_P            R6, 1, R5, R0, R0   # 0x16ec
        AND              R5, R6, R9, R0   # 0x16f0
        C_OR             R5, R8   # 0x16f4
        C_MOV            R8, R5   # 0x16f6
        C_FMUL           R8, R7   # 0x16f8
        FFMA_F0          R9, R4, R8, R5   # 0x16fa
        FFMA_ACC_F0      R8, R9, R7   # 0x16fe
        ADDI             R7, R8, -1   # 0x1700
        FSUB             R9, R8, R7, R0   # 0x1704
        MOVI48           R3, 1056964608   # 0x1708
        C_FMUL           R9, R3   # 0x170e
        FFMA_F0          R10, R4, R8, R5   # 0x1710
        FFMA_F0          R0, R0, R9, R10   # 0x1714
        ANDI             R9, R8, 1   # 0x1718
        SETP_NE_NPI      P2, R0, R9, 0   # 0x171c
        C_MOV            R9, R8   # 0x1720
        MOV_P            R9, 2, R7, R0, R0   # 0x1722
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x1726
        C_MOV            R11, R8   # 0x172a
        MOV_P            R11, 1, R9, R0, R0   # 0x172c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1730
        MOV_P            R11, 1, R7, R0, R0   # 0x1734
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1738
        C_MOV            R7, R8   # 0x173c
        MOV_P            R7, 1, R11, R0, R0   # 0x173e
        ADDI             R0, R8, 1   # 0x1742
        FSUB             R8, R0, R8, R0   # 0x1746
        C_FMUL           R8, R3   # 0x174a
        C_MOV            R9, R7   # 0x174c
        MOV_P            R9, 2, R0, R0, R0   # 0x174e
        FFMA_F0          R8, R4, R8, R10   # 0x1752
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1756
        C_MOV            R11, R7   # 0x175a
        MOV_P            R11, 1, R9, R0, R0   # 0x175c
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x1760
        MOV_P            R11, 1, R0, R0, R0   # 0x1764
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1768
        MOV_P            R7, 1, R11, R0, R0   # 0x176c
        MOVI48           R11, 8388608   # 0x1770
        SHRI             R0, R1, 23   # 0x1776
        MOVI             R1, 0   # 0x177a
        MOVI             R3, 24   # 0x177e
        LD_PRED_LOCAL    2, 228   # 0x1782
        MOV_P            R1, 1, R3, R0, R0   # 0x1786
        SUB              R0, R1, R0, R0   # 0x178a
        SHRI             R1, R6, 23   # 0x178e
        MOVI             R6, 0   # 0x1792
        LD_PRED_LOCAL    2, 232   # 0x1796
        MOV_P            R6, 1, R3, R0, R0   # 0x179a
        C_SUB            R1, R6   # 0x179e
        ADD              R0, R1, R0, R0   # 0x17a0
        SHRI             R1, R7, 23   # 0x17a4
        ADD              R0, R1, R0, R0   # 0x17a8
        MOVI             R1, 1   # 0x17ac
        SUB              R6, R1, R0, R0   # 0x17b0
        SETP_LT_NP       P1, R0, R3, R6   # 0x17b4
        ST_PRED_LOCAL    2, 228   # 0x17b8
        MOV_P            R6, 1, R3, R0, R0   # 0x17bc
        FFMA_ACC_F0      R5, R4, R7   # 0x17c0
        MOVI48           R3, 8388607   # 0x17c2
        C_AND            R7, R3   # 0x17c8
        ADDI             R4, R6, -1   # 0x17ca
        SHL              R4, R1, R4, R0   # 0x17ce
        SHL              R8, R1, R6, R0   # 0x17d2
        ADDI             R8, R8, -1   # 0x17d6
        OR               R9, R7, R11, R0   # 0x17da
        AND              R8, R9, R8, R0   # 0x17de
        SETP_LT_U_NP     P1, R0, R4, R8   # 0x17e2
        ST_PRED_LOCAL    2, 232   # 0x17e6
        MOVI48           R10, 2147483647   # 0x17ea
        SETP_EQ_NP       P1, R0, R8, R4   # 0x17f0
        ST_PRED_LOCAL    2, 236   # 0x17f4
        SHR              R4, R9, R6, R0   # 0x17f8
        ANDI             R6, R4, 1   # 0x17fc
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1800
        ST_PRED_LOCAL    2, 240   # 0x1804
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x1808
        ST_PRED_LOCAL    2, 244   # 0x180c
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1810
        LD_PRED_LOCAL    4, 236   # 0x1814
        PAND             P1, 1, 2   # 0x1818
        LD_PRED_LOCAL    4, 240   # 0x181a
        POR              P1, 2, 1   # 0x181e
        LD_PRED_LOCAL    4, 232   # 0x1820
        PAND             P1, 2, 1   # 0x1824
        ADDI             R0, R0, -127   # 0x1826
        SHLI             R5, R0, 23   # 0x182a
        C_OR             R5, R7   # 0x182e
        LD_PRED_LOCAL    4, 228   # 0x1830
        POR              P1, 2, 1   # 0x1834
        MOVI48           R3, 1065353216   # 0x1836
        C_ADD            R5, R3   # 0x183c
        ADDI_P           R4, 1, R4, 1   # 0x183e
        LD_PRED_LOCAL    2, 228   # 0x1842
        MOV_P            R4, 1, R13, R0, R0   # 0x1846
        MOVI48           R3, 4294967169   # 0x184a
        SETP_LT_NP       P1, R0, R3, R0   # 0x1850
        MOV_P            R4, 1, R5, R0, R0   # 0x1854
        MOVI             R3, 127   # 0x1858
        SETP_LT_NP       P1, R0, R3, R0   # 0x185c
        MOVI48           R5, 2139095040   # 0x1860
        MOV_P            R4, 1, R5, R0, R0   # 0x1866
        LD_LOCAL         R6, 92   # 0x186a
        SETP_EQ_NP       P1, R0, R6, R5   # 0x186e
        MOV_P            R4, 1, R13, R0, R0   # 0x1872
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1876
        MOV_P            R4, 2, R13, R0, R0   # 0x187a
        LD_LOCAL         R0, 40   # 0x187e
        LD_LOCAL         R3, 44   # 0x1882
        XOR              R0, R3, R0, R0   # 0x1886
        MOVI48           R3, 2147483648   # 0x188a
        C_AND            R0, R3   # 0x1890
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1892
        MOV_P            R4, 2, R5, R0, R0   # 0x1896
        SETP_EQ_NP       P2, R0, R2, R5   # 0x189a
        MOV_P            R4, 2, R5, R0, R0   # 0x189e
        OR               R3, R4, R0, R0   # 0x18a2
        C_MOV            R0, R3   # 0x18a6
        MOV_P            R0, 1, R10, R0, R0   # 0x18a8
        MOV_P            R3, 2, R0, R0, R0   # 0x18ac
        OR               R0, R2, R6, R0   # 0x18b0
        SETP_LT_U_NP     P1, R0, R5, R2   # 0x18b4
        ST_PRED_LOCAL    2, 228   # 0x18b8
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x18bc
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x18c0
        MOV_P            R3, 1, R10, R0, R0   # 0x18c4
        MOV_P            R3, 2, R10, R0, R0   # 0x18c8
        LD_PRED_LOCAL    2, 228   # 0x18cc
        MOV_P            R3, 1, R10, R0, R0   # 0x18d0
        LD_LOCAL         R0, 12   # 0x18d4
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x18d8
        PXOR             P1, 1, 0   # 0x18dc
        MOVI48           R2, 4294967295   # 0x18de
        BRA_PRED         1, L18ee   # 0x18e4
L18e8:  ST_LOCAL         R3, 12   # 0x18e8
        C_MOV            R2, R1   # 0x18ec
L18ee:  ST_LOCAL         R2, 44   # 0x18ee
        LD_LOCAL         R0, 16   # 0x18f2
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x18f6
        PXOR             P1, 1, 0   # 0x18fa
        BRA_PRED         1, L1b66   # 0x18fc
        MOVI48           R0, 3212836864   # 0x1900
        LD_LOCAL         R1, 28   # 0x1906
        FSUB             R6, R0, R1, R0   # 0x190a
        LD_LOCAL         R4, 84   # 0x190e
        SETP_LT_U_NP     P1, R0, R4, R11   # 0x1912
        ST_PRED_LOCAL    2, 228   # 0x1916
        LD_LOCAL         R0, 140   # 0x191a
        MOV_P            R4, 1, R0, R0, R0   # 0x191e
        MOVI48           R0, 8388607   # 0x1922
        AND              R0, R4, R0, R0   # 0x1928
        MOVI48           R9, 8388607   # 0x192c
        MOVI48           R8, 1065353216   # 0x1932
        C_OR             R0, R8   # 0x1938
        RCP_F32          R2, R0, R0, R0   # 0x193a
        FNEG_F0          R3, R0, R0, R0   # 0x193e
        FFMA_F0          R5, R3, R2, R8   # 0x1942
        FFMA_ACC_F0      R2, R2, R5   # 0x1946
        C_MOV            R1, R6   # 0x1948
        ST_LOCAL         R1, 48   # 0x194a
        FABS_F0          R5, R1, R0, R0   # 0x194e
        C_FMUL           R5, R12   # 0x1952
        FFMA_F0          R6, R3, R2, R8   # 0x1954
        FFMA_F0          R7, R2, R6, R2   # 0x1958
        AND              R2, R1, R10, R0   # 0x195c
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1960
        ST_PRED_LOCAL    2, 232   # 0x1964
        C_MOV            R6, R2   # 0x1968
        MOV_P            R6, 1, R5, R0, R0   # 0x196a
        AND              R5, R6, R9, R0   # 0x196e
        C_OR             R5, R8   # 0x1972
        C_MOV            R8, R5   # 0x1974
        C_FMUL           R8, R7   # 0x1976
        FFMA_F0          R9, R3, R8, R5   # 0x1978
        FFMA_ACC_F0      R8, R9, R7   # 0x197c
        ADDI             R7, R8, -1   # 0x197e
        FSUB             R9, R8, R7, R0   # 0x1982
        MOVI48           R1, 1056964608   # 0x1986
        C_FMUL           R9, R1   # 0x198c
        FFMA_F0          R10, R3, R8, R5   # 0x198e
        FFMA_F0          R0, R0, R9, R10   # 0x1992
        ANDI             R9, R8, 1   # 0x1996
        SETP_NE_NPI      P2, R0, R9, 0   # 0x199a
        C_MOV            R9, R8   # 0x199e
        MOV_P            R9, 2, R7, R0, R0   # 0x19a0
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x19a4
        C_MOV            R11, R8   # 0x19a8
        MOV_P            R11, 1, R9, R0, R0   # 0x19aa
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x19ae
        MOV_P            R11, 1, R7, R0, R0   # 0x19b2
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x19b6
        C_MOV            R7, R8   # 0x19ba
        MOV_P            R7, 1, R11, R0, R0   # 0x19bc
        ADDI             R0, R8, 1   # 0x19c0
        FSUB             R8, R0, R8, R0   # 0x19c4
        C_FMUL           R8, R1   # 0x19c8
        C_MOV            R9, R7   # 0x19ca
        MOV_P            R9, 2, R0, R0, R0   # 0x19cc
        FFMA_F0          R8, R3, R8, R10   # 0x19d0
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x19d4
        C_MOV            R11, R7   # 0x19d8
        MOV_P            R11, 1, R9, R0, R0   # 0x19da
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x19de
        MOV_P            R11, 1, R0, R0, R0   # 0x19e2
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x19e6
        MOVI48           R10, 2147483647   # 0x19ea
        MOV_P            R7, 1, R11, R0, R0   # 0x19f0
        MOVI48           R11, 8388608   # 0x19f4
        SHRI             R0, R4, 23   # 0x19fa
        MOVI             R4, 0   # 0x19fe
        MOVI             R1, 24   # 0x1a02
        LD_PRED_LOCAL    2, 228   # 0x1a06
        MOV_P            R4, 1, R1, R0, R0   # 0x1a0a
        SUB              R0, R4, R0, R0   # 0x1a0e
        SHRI             R4, R6, 23   # 0x1a12
        MOVI             R6, 0   # 0x1a16
        LD_PRED_LOCAL    2, 232   # 0x1a1a
        MOV_P            R6, 1, R1, R0, R0   # 0x1a1e
        C_SUB            R4, R6   # 0x1a22
        ADD              R0, R4, R0, R0   # 0x1a24
        SHRI             R4, R7, 23   # 0x1a28
        ADD              R0, R4, R0, R0   # 0x1a2c
        MOVI             R8, 1   # 0x1a30
        SUB              R4, R8, R0, R0   # 0x1a34
        SETP_LT_NP       P1, R0, R1, R4   # 0x1a38
        ST_PRED_LOCAL    2, 228   # 0x1a3c
        MOV_P            R4, 1, R1, R0, R0   # 0x1a40
        FFMA_ACC_F0      R5, R3, R7   # 0x1a44
        MOVI48           R1, 8388607   # 0x1a46
        AND              R6, R7, R1, R0   # 0x1a4c
        ADDI             R3, R4, -1   # 0x1a50
        SHL              R3, R8, R3, R0   # 0x1a54
        SHL              R7, R8, R4, R0   # 0x1a58
        ADDI             R7, R7, -1   # 0x1a5c
        OR               R8, R6, R11, R0   # 0x1a60
        AND              R7, R8, R7, R0   # 0x1a64
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x1a68
        ST_PRED_LOCAL    2, 232   # 0x1a6c
        SETP_EQ_NP       P1, R0, R7, R3   # 0x1a70
        ST_PRED_LOCAL    2, 236   # 0x1a74
        SHR              R3, R8, R4, R0   # 0x1a78
        ANDI             R4, R3, 1   # 0x1a7c
        SETP_NE_NPI      P1, R0, R4, 0   # 0x1a80
        ST_PRED_LOCAL    2, 240   # 0x1a84
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x1a88
        ST_PRED_LOCAL    2, 244   # 0x1a8c
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1a90
        LD_PRED_LOCAL    4, 236   # 0x1a94
        PAND             P1, 1, 2   # 0x1a98
        LD_PRED_LOCAL    4, 240   # 0x1a9a
        POR              P1, 2, 1   # 0x1a9e
        LD_PRED_LOCAL    4, 232   # 0x1aa0
        PAND             P1, 2, 1   # 0x1aa4
        ADDI             R0, R0, -127   # 0x1aa6
        SHLI             R4, R0, 23   # 0x1aaa
        C_OR             R4, R6   # 0x1aae
        LD_PRED_LOCAL    4, 228   # 0x1ab0
        POR              P1, 2, 1   # 0x1ab4
        MOVI48           R1, 1065353216   # 0x1ab6
        C_ADD            R4, R1   # 0x1abc
        ADDI_P           R3, 1, R3, 1   # 0x1abe
        LD_PRED_LOCAL    2, 228   # 0x1ac2
        MOV_P            R3, 1, R13, R0, R0   # 0x1ac6
        MOVI48           R1, 4294967169   # 0x1aca
        SETP_LT_NP       P1, R0, R1, R0   # 0x1ad0
        MOV_P            R3, 1, R4, R0, R0   # 0x1ad4
        MOVI             R1, 127   # 0x1ad8
        SETP_LT_NP       P1, R0, R1, R0   # 0x1adc
        MOVI48           R4, 2139095040   # 0x1ae0
        MOV_P            R3, 1, R4, R0, R0   # 0x1ae6
        LD_LOCAL         R5, 84   # 0x1aea
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1aee
        MOV_P            R3, 1, R13, R0, R0   # 0x1af2
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1af6
        MOV_P            R3, 2, R13, R0, R0   # 0x1afa
        LD_LOCAL         R0, 16   # 0x1afe
        LD_LOCAL         R1, 48   # 0x1b02
        XOR              R0, R1, R0, R0   # 0x1b06
        MOVI48           R1, 2147483648   # 0x1b0a
        C_AND            R0, R1   # 0x1b10
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1b12
        MOV_P            R3, 2, R4, R0, R0   # 0x1b16
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1b1a
        MOV_P            R3, 2, R4, R0, R0   # 0x1b1e
        C_OR             R3, R0   # 0x1b22
        C_MOV            R0, R3   # 0x1b24
        MOV_P            R0, 1, R10, R0, R0   # 0x1b26
        MOV_P            R3, 2, R0, R0, R0   # 0x1b2a
        OR               R0, R2, R5, R0   # 0x1b2e
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1b32
        ST_PRED_LOCAL    2, 228   # 0x1b36
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1b3a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1b3e
        MOV_P            R3, 1, R10, R0, R0   # 0x1b42
        MOV_P            R3, 2, R10, R0, R0   # 0x1b46
        LD_PRED_LOCAL    2, 228   # 0x1b4a
        MOV_P            R3, 1, R10, R0, R0   # 0x1b4e
        MOVI             R1, 2   # 0x1b52
        LD_LOCAL         R0, 12   # 0x1b56
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x1b5a
        BRA_PRED         1, L1dc6   # 0x1b5e
        BRA              L1dce   # 0x1b62
L1b66:  LD_LOCAL         R4, 84   # 0x1b66
        SETP_LT_U_NP     P1, R0, R4, R11   # 0x1b6a
        ST_PRED_LOCAL    2, 228   # 0x1b6e
        LD_LOCAL         R0, 140   # 0x1b72
        MOV_P            R4, 1, R0, R0, R0   # 0x1b76
        MOVI48           R0, 8388607   # 0x1b7a
        AND              R0, R4, R0, R0   # 0x1b80
        MOVI48           R9, 8388607   # 0x1b84
        MOVI48           R6, 1065353216   # 0x1b8a
        C_OR             R0, R6   # 0x1b90
        RCP_F32          R1, R0, R0, R0   # 0x1b92
        FNEG_F0          R3, R0, R0, R0   # 0x1b96
        FFMA_F0          R2, R3, R1, R6   # 0x1b9a
        FFMA_ACC_F0      R1, R1, R2   # 0x1b9e
        LD_LOCAL         R2, 28   # 0x1ba0
        FSUB             R2, R6, R2, R0   # 0x1ba4
        ST_LOCAL         R2, 48   # 0x1ba8
        FABS_F0          R5, R2, R0, R0   # 0x1bac
        C_FMUL           R5, R12   # 0x1bb0
        FFMA_ACC_F0      R6, R3, R1   # 0x1bb2
        MOVI48           R8, 1065353216   # 0x1bb4
        FFMA_F0          R7, R1, R6, R1   # 0x1bba
        AND              R1, R2, R10, R0   # 0x1bbe
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1bc2
        ST_PRED_LOCAL    2, 232   # 0x1bc6
        C_MOV            R6, R1   # 0x1bca
        MOV_P            R6, 1, R5, R0, R0   # 0x1bcc
        AND              R5, R6, R9, R0   # 0x1bd0
        C_OR             R5, R8   # 0x1bd4
        C_MOV            R8, R5   # 0x1bd6
        C_FMUL           R8, R7   # 0x1bd8
        FFMA_F0          R9, R3, R8, R5   # 0x1bda
        FFMA_ACC_F0      R8, R9, R7   # 0x1bde
        ADDI             R7, R8, -1   # 0x1be0
        FSUB             R9, R8, R7, R0   # 0x1be4
        MOVI48           R2, 1056964608   # 0x1be8
        C_FMUL           R9, R2   # 0x1bee
        FFMA_F0          R10, R3, R8, R5   # 0x1bf0
        FFMA_F0          R0, R0, R9, R10   # 0x1bf4
        ANDI             R9, R8, 1   # 0x1bf8
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1bfc
        C_MOV            R9, R8   # 0x1c00
        MOV_P            R9, 2, R7, R0, R0   # 0x1c02
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x1c06
        C_MOV            R11, R8   # 0x1c0a
        MOV_P            R11, 1, R9, R0, R0   # 0x1c0c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1c10
        MOV_P            R11, 1, R7, R0, R0   # 0x1c14
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1c18
        C_MOV            R7, R8   # 0x1c1c
        MOV_P            R7, 1, R11, R0, R0   # 0x1c1e
        ADDI             R0, R8, 1   # 0x1c22
        FSUB             R8, R0, R8, R0   # 0x1c26
        C_FMUL           R8, R2   # 0x1c2a
        C_MOV            R9, R7   # 0x1c2c
        MOV_P            R9, 2, R0, R0, R0   # 0x1c2e
        FFMA_F0          R8, R3, R8, R10   # 0x1c32
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1c36
        C_MOV            R11, R7   # 0x1c3a
        MOV_P            R11, 1, R9, R0, R0   # 0x1c3c
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x1c40
        MOV_P            R11, 1, R0, R0, R0   # 0x1c44
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1c48
        MOVI48           R10, 2147483647   # 0x1c4c
        MOV_P            R7, 1, R11, R0, R0   # 0x1c52
        MOVI48           R11, 8388608   # 0x1c56
        SHRI             R0, R4, 23   # 0x1c5c
        MOVI             R4, 0   # 0x1c60
        MOVI             R2, 24   # 0x1c64
        LD_PRED_LOCAL    2, 228   # 0x1c68
        MOV_P            R4, 1, R2, R0, R0   # 0x1c6c
        SUB              R0, R4, R0, R0   # 0x1c70
        SHRI             R4, R6, 23   # 0x1c74
        MOVI             R6, 0   # 0x1c78
        LD_PRED_LOCAL    2, 232   # 0x1c7c
        MOV_P            R6, 1, R2, R0, R0   # 0x1c80
        C_SUB            R4, R6   # 0x1c84
        ADD              R0, R4, R0, R0   # 0x1c86
        SHRI             R4, R7, 23   # 0x1c8a
        ADD              R0, R4, R0, R0   # 0x1c8e
        MOVI             R8, 1   # 0x1c92
        SUB              R4, R8, R0, R0   # 0x1c96
        SETP_LT_NP       P1, R0, R2, R4   # 0x1c9a
        ST_PRED_LOCAL    2, 228   # 0x1c9e
        MOV_P            R4, 1, R2, R0, R0   # 0x1ca2
        FFMA_ACC_F0      R5, R3, R7   # 0x1ca6
        MOVI48           R2, 8388607   # 0x1ca8
        AND              R6, R7, R2, R0   # 0x1cae
        ADDI             R3, R4, -1   # 0x1cb2
        SHL              R3, R8, R3, R0   # 0x1cb6
        SHL              R7, R8, R4, R0   # 0x1cba
        ADDI             R7, R7, -1   # 0x1cbe
        OR               R8, R6, R11, R0   # 0x1cc2
        AND              R7, R8, R7, R0   # 0x1cc6
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x1cca
        ST_PRED_LOCAL    2, 232   # 0x1cce
        SETP_EQ_NP       P1, R0, R7, R3   # 0x1cd2
        ST_PRED_LOCAL    2, 236   # 0x1cd6
        SHR              R3, R8, R4, R0   # 0x1cda
        ANDI             R4, R3, 1   # 0x1cde
        SETP_NE_NPI      P1, R0, R4, 0   # 0x1ce2
        ST_PRED_LOCAL    2, 240   # 0x1ce6
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x1cea
        ST_PRED_LOCAL    2, 244   # 0x1cee
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1cf2
        LD_PRED_LOCAL    4, 236   # 0x1cf6
        PAND             P1, 1, 2   # 0x1cfa
        LD_PRED_LOCAL    4, 240   # 0x1cfc
        POR              P1, 2, 1   # 0x1d00
        LD_PRED_LOCAL    4, 232   # 0x1d02
        PAND             P1, 2, 1   # 0x1d06
        ADDI             R0, R0, -127   # 0x1d08
        SHLI             R4, R0, 23   # 0x1d0c
        C_OR             R4, R6   # 0x1d10
        LD_PRED_LOCAL    4, 228   # 0x1d12
        POR              P1, 2, 1   # 0x1d16
        MOVI48           R2, 1065353216   # 0x1d18
        C_ADD            R4, R2   # 0x1d1e
        ADDI_P           R3, 1, R3, 1   # 0x1d20
        LD_PRED_LOCAL    2, 228   # 0x1d24
        MOV_P            R3, 1, R13, R0, R0   # 0x1d28
        MOVI48           R2, 4294967169   # 0x1d2c
        SETP_LT_NP       P1, R0, R2, R0   # 0x1d32
        MOV_P            R3, 1, R4, R0, R0   # 0x1d36
        MOVI             R2, 127   # 0x1d3a
        SETP_LT_NP       P1, R0, R2, R0   # 0x1d3e
        MOVI48           R4, 2139095040   # 0x1d42
        MOV_P            R3, 1, R4, R0, R0   # 0x1d48
        LD_LOCAL         R5, 84   # 0x1d4c
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1d50
        MOV_P            R3, 1, R13, R0, R0   # 0x1d54
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1d58
        MOV_P            R3, 2, R13, R0, R0   # 0x1d5c
        LD_LOCAL         R0, 16   # 0x1d60
        LD_LOCAL         R2, 48   # 0x1d64
        XOR              R0, R2, R0, R0   # 0x1d68
        MOVI48           R2, 2147483648   # 0x1d6c
        C_AND            R0, R2   # 0x1d72
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1d74
        MOV_P            R3, 2, R4, R0, R0   # 0x1d78
        SETP_EQ_NP       P2, R0, R1, R4   # 0x1d7c
        MOV_P            R3, 2, R4, R0, R0   # 0x1d80
        C_OR             R3, R0   # 0x1d84
        C_MOV            R0, R3   # 0x1d86
        MOV_P            R0, 1, R10, R0, R0   # 0x1d88
        MOV_P            R3, 2, R0, R0, R0   # 0x1d8c
        OR               R0, R1, R5, R0   # 0x1d90
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x1d94
        ST_PRED_LOCAL    2, 228   # 0x1d98
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1d9c
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1da0
        MOV_P            R3, 1, R10, R0, R0   # 0x1da4
        MOV_P            R3, 2, R10, R0, R0   # 0x1da8
        LD_PRED_LOCAL    2, 228   # 0x1dac
        MOV_P            R3, 1, R10, R0, R0   # 0x1db0
        LD_LOCAL         R0, 12   # 0x1db4
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x1db8
        PXOR             P1, 1, 0   # 0x1dbc
        MOVI             R1, 3   # 0x1dbe
        BRA_PRED         1, L1dce   # 0x1dc2
L1dc6:  ST_LOCAL         R3, 12   # 0x1dc6
        ST_LOCAL         R1, 44   # 0x1dca
L1dce:  LD_LOCAL         R0, 20   # 0x1dce
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1dd2
        PXOR             P1, 1, 0   # 0x1dd6
        BRA_PRED         1, L2048   # 0x1dd8
        MOVI48           R0, 3212836864   # 0x1ddc
        LD_LOCAL         R1, 24   # 0x1de2
        FSUB             R6, R0, R1, R0   # 0x1de6
        LD_LOCAL         R4, 80   # 0x1dea
        SETP_LT_U_NP     P1, R0, R4, R11   # 0x1dee
        ST_PRED_LOCAL    2, 228   # 0x1df2
        LD_LOCAL         R0, 136   # 0x1df6
        MOV_P            R4, 1, R0, R0, R0   # 0x1dfa
        MOVI48           R0, 8388607   # 0x1dfe
        AND              R0, R4, R0, R0   # 0x1e04
        MOVI48           R9, 8388607   # 0x1e08
        MOVI48           R8, 1065353216   # 0x1e0e
        C_OR             R0, R8   # 0x1e14
        RCP_F32          R2, R0, R0, R0   # 0x1e16
        FNEG_F0          R3, R0, R0, R0   # 0x1e1a
        FFMA_F0          R5, R3, R2, R8   # 0x1e1e
        FFMA_ACC_F0      R2, R2, R5   # 0x1e22
        C_MOV            R1, R6   # 0x1e24
        ST_LOCAL         R1, 48   # 0x1e26
        FABS_F0          R5, R1, R0, R0   # 0x1e2a
        C_FMUL           R5, R12   # 0x1e2e
        FFMA_F0          R6, R3, R2, R8   # 0x1e30
        FFMA_F0          R7, R2, R6, R2   # 0x1e34
        AND              R2, R1, R10, R0   # 0x1e38
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1e3c
        ST_PRED_LOCAL    2, 232   # 0x1e40
        C_MOV            R6, R2   # 0x1e44
        MOV_P            R6, 1, R5, R0, R0   # 0x1e46
        AND              R5, R6, R9, R0   # 0x1e4a
        C_OR             R5, R8   # 0x1e4e
        C_MOV            R8, R5   # 0x1e50
        C_FMUL           R8, R7   # 0x1e52
        FFMA_F0          R9, R3, R8, R5   # 0x1e54
        FFMA_ACC_F0      R8, R9, R7   # 0x1e58
        ADDI             R7, R8, -1   # 0x1e5a
        FSUB             R9, R8, R7, R0   # 0x1e5e
        MOVI48           R1, 1056964608   # 0x1e62
        C_FMUL           R9, R1   # 0x1e68
        FFMA_F0          R10, R3, R8, R5   # 0x1e6a
        FFMA_F0          R0, R0, R9, R10   # 0x1e6e
        ANDI             R9, R8, 1   # 0x1e72
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1e76
        C_MOV            R9, R8   # 0x1e7a
        MOV_P            R9, 2, R7, R0, R0   # 0x1e7c
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x1e80
        C_MOV            R11, R8   # 0x1e84
        MOV_P            R11, 1, R9, R0, R0   # 0x1e86
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1e8a
        MOV_P            R11, 1, R7, R0, R0   # 0x1e8e
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1e92
        C_MOV            R7, R8   # 0x1e96
        MOV_P            R7, 1, R11, R0, R0   # 0x1e98
        ADDI             R0, R8, 1   # 0x1e9c
        FSUB             R8, R0, R8, R0   # 0x1ea0
        C_FMUL           R8, R1   # 0x1ea4
        C_MOV            R9, R7   # 0x1ea6
        MOV_P            R9, 2, R0, R0, R0   # 0x1ea8
        FFMA_F0          R8, R3, R8, R10   # 0x1eac
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1eb0
        C_MOV            R11, R7   # 0x1eb4
        MOV_P            R11, 1, R9, R0, R0   # 0x1eb6
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x1eba
        MOV_P            R11, 1, R0, R0, R0   # 0x1ebe
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1ec2
        MOVI48           R10, 2147483647   # 0x1ec6
        MOV_P            R7, 1, R11, R0, R0   # 0x1ecc
        MOVI48           R9, 8388608   # 0x1ed0
        SHRI             R0, R4, 23   # 0x1ed6
        MOVI             R4, 0   # 0x1eda
        MOVI             R1, 24   # 0x1ede
        LD_PRED_LOCAL    2, 228   # 0x1ee2
        MOV_P            R4, 1, R1, R0, R0   # 0x1ee6
        SUB              R0, R4, R0, R0   # 0x1eea
        SHRI             R4, R6, 23   # 0x1eee
        MOVI             R6, 0   # 0x1ef2
        LD_PRED_LOCAL    2, 232   # 0x1ef6
        MOV_P            R6, 1, R1, R0, R0   # 0x1efa
        C_SUB            R4, R6   # 0x1efe
        ADD              R0, R4, R0, R0   # 0x1f00
        SHRI             R4, R7, 23   # 0x1f04
        ADD              R0, R4, R0, R0   # 0x1f08
        MOVI             R8, 1   # 0x1f0c
        SUB              R4, R8, R0, R0   # 0x1f10
        SETP_LT_NP       P1, R0, R1, R4   # 0x1f14
        ST_PRED_LOCAL    2, 228   # 0x1f18
        MOV_P            R4, 1, R1, R0, R0   # 0x1f1c
        FFMA_ACC_F0      R5, R3, R7   # 0x1f20
        MOVI48           R1, 8388607   # 0x1f22
        AND              R6, R7, R1, R0   # 0x1f28
        ADDI             R3, R4, -1   # 0x1f2c
        SHL              R3, R8, R3, R0   # 0x1f30
        SHL              R7, R8, R4, R0   # 0x1f34
        ADDI             R7, R7, -1   # 0x1f38
        OR               R8, R6, R9, R0   # 0x1f3c
        AND              R7, R8, R7, R0   # 0x1f40
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x1f44
        ST_PRED_LOCAL    2, 232   # 0x1f48
        SETP_EQ_NP       P1, R0, R7, R3   # 0x1f4c
        ST_PRED_LOCAL    2, 236   # 0x1f50
        SHR              R3, R8, R4, R0   # 0x1f54
        ANDI             R4, R3, 1   # 0x1f58
        SETP_NE_NPI      P1, R0, R4, 0   # 0x1f5c
        ST_PRED_LOCAL    2, 240   # 0x1f60
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x1f64
        ST_PRED_LOCAL    2, 244   # 0x1f68
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1f6c
        LD_PRED_LOCAL    4, 236   # 0x1f70
        PAND             P1, 1, 2   # 0x1f74
        LD_PRED_LOCAL    4, 240   # 0x1f76
        POR              P1, 2, 1   # 0x1f7a
        LD_PRED_LOCAL    4, 232   # 0x1f7c
        PAND             P1, 2, 1   # 0x1f80
        ADDI             R0, R0, -127   # 0x1f82
        SHLI             R4, R0, 23   # 0x1f86
        C_OR             R4, R6   # 0x1f8a
        LD_PRED_LOCAL    4, 228   # 0x1f8c
        POR              P1, 2, 1   # 0x1f90
        MOVI48           R1, 1065353216   # 0x1f92
        C_ADD            R4, R1   # 0x1f98
        ADDI_P           R3, 1, R3, 1   # 0x1f9a
        LD_PRED_LOCAL    2, 228   # 0x1f9e
        MOV_P            R3, 1, R13, R0, R0   # 0x1fa2
        MOVI48           R1, 4294967169   # 0x1fa6
        SETP_LT_NP       P1, R0, R1, R0   # 0x1fac
        MOV_P            R3, 1, R4, R0, R0   # 0x1fb0
        MOVI             R1, 127   # 0x1fb4
        SETP_LT_NP       P1, R0, R1, R0   # 0x1fb8
        MOVI48           R4, 2139095040   # 0x1fbc
        MOV_P            R3, 1, R4, R0, R0   # 0x1fc2
        LD_LOCAL         R6, 80   # 0x1fc6
        SETP_EQ_NP       P1, R0, R6, R4   # 0x1fca
        MOV_P            R3, 1, R13, R0, R0   # 0x1fce
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1fd2
        MOV_P            R3, 2, R13, R0, R0   # 0x1fd6
        LD_LOCAL         R5, 20   # 0x1fda
        LD_LOCAL         R0, 48   # 0x1fde
        C_XOR            R0, R5   # 0x1fe2
        MOVI48           R1, 2147483648   # 0x1fe4
        C_AND            R0, R1   # 0x1fea
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1fec
        MOV_P            R3, 2, R4, R0, R0   # 0x1ff0
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1ff4
        MOV_P            R3, 2, R4, R0, R0   # 0x1ff8
        OR               R1, R3, R0, R0   # 0x1ffc
        C_MOV            R0, R1   # 0x2000
        MOV_P            R0, 1, R10, R0, R0   # 0x2002
        MOV_P            R1, 2, R0, R0, R0   # 0x2006
        OR               R0, R2, R6, R0   # 0x200a
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x200e
        ST_PRED_LOCAL    2, 228   # 0x2012
        SETP_LT_U_NP     P2, R0, R4, R6   # 0x2016
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x201a
        MOV_P            R1, 1, R10, R0, R0   # 0x201e
        MOV_P            R1, 2, R10, R0, R0   # 0x2022
        LD_PRED_LOCAL    2, 228   # 0x2026
        MOV_P            R1, 1, R10, R0, R0   # 0x202a
        MOVI             R2, 4   # 0x202e
        LD_LOCAL         R0, 12   # 0x2032
        SETP_LT_F_NP     P1, R0, R1, R0   # 0x2036
        C_MOV            R3, R5   # 0x203a
        LD_LOCAL         R4, 44   # 0x203c
        BRA_PRED         1, L22b2   # 0x2040
        BRA              L22b8   # 0x2044
L2048:  MOVI48           R0, 1082130432   # 0x2048
        LD_LOCAL         R1, 24   # 0x204e
        FSUB             R6, R0, R1, R0   # 0x2052
        LD_LOCAL         R4, 80   # 0x2056
        SETP_LT_U_NP     P1, R0, R4, R11   # 0x205a
        ST_PRED_LOCAL    2, 228   # 0x205e
        LD_LOCAL         R0, 136   # 0x2062
        MOV_P            R4, 1, R0, R0, R0   # 0x2066
        MOVI48           R0, 8388607   # 0x206a
        AND              R0, R4, R0, R0   # 0x2070
        MOVI48           R9, 8388607   # 0x2074
        MOVI48           R8, 1065353216   # 0x207a
        C_OR             R0, R8   # 0x2080
        RCP_F32          R2, R0, R0, R0   # 0x2082
        FNEG_F0          R3, R0, R0, R0   # 0x2086
        FFMA_F0          R5, R3, R2, R8   # 0x208a
        FFMA_ACC_F0      R2, R2, R5   # 0x208e
        C_MOV            R1, R6   # 0x2090
        ST_LOCAL         R1, 48   # 0x2092
        FABS_F0          R5, R1, R0, R0   # 0x2096
        C_FMUL           R5, R12   # 0x209a
        FFMA_F0          R6, R3, R2, R8   # 0x209c
        FFMA_F0          R7, R2, R6, R2   # 0x20a0
        AND              R2, R1, R10, R0   # 0x20a4
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x20a8
        ST_PRED_LOCAL    2, 232   # 0x20ac
        C_MOV            R6, R2   # 0x20b0
        MOV_P            R6, 1, R5, R0, R0   # 0x20b2
        AND              R5, R6, R9, R0   # 0x20b6
        C_OR             R5, R8   # 0x20ba
        C_MOV            R8, R5   # 0x20bc
        C_FMUL           R8, R7   # 0x20be
        FFMA_F0          R9, R3, R8, R5   # 0x20c0
        FFMA_ACC_F0      R8, R9, R7   # 0x20c4
        ADDI             R7, R8, -1   # 0x20c6
        FSUB             R9, R8, R7, R0   # 0x20ca
        MOVI48           R1, 1056964608   # 0x20ce
        C_FMUL           R9, R1   # 0x20d4
        FFMA_F0          R10, R3, R8, R5   # 0x20d6
        FFMA_F0          R0, R0, R9, R10   # 0x20da
        ANDI             R9, R8, 1   # 0x20de
        SETP_NE_NPI      P2, R0, R9, 0   # 0x20e2
        C_MOV            R9, R8   # 0x20e6
        MOV_P            R9, 2, R7, R0, R0   # 0x20e8
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x20ec
        C_MOV            R11, R8   # 0x20f0
        MOV_P            R11, 1, R9, R0, R0   # 0x20f2
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x20f6
        MOV_P            R11, 1, R7, R0, R0   # 0x20fa
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x20fe
        C_MOV            R7, R8   # 0x2102
        MOV_P            R7, 1, R11, R0, R0   # 0x2104
        ADDI             R0, R8, 1   # 0x2108
        FSUB             R8, R0, R8, R0   # 0x210c
        C_FMUL           R8, R1   # 0x2110
        C_MOV            R9, R7   # 0x2112
        MOV_P            R9, 2, R0, R0, R0   # 0x2114
        FFMA_F0          R8, R3, R8, R10   # 0x2118
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x211c
        C_MOV            R11, R7   # 0x2120
        MOV_P            R11, 1, R9, R0, R0   # 0x2122
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x2126
        MOV_P            R11, 1, R0, R0, R0   # 0x212a
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x212e
        MOVI48           R10, 2147483647   # 0x2132
        MOV_P            R7, 1, R11, R0, R0   # 0x2138
        MOVI48           R9, 8388608   # 0x213c
        SHRI             R0, R4, 23   # 0x2142
        MOVI             R4, 0   # 0x2146
        MOVI             R1, 24   # 0x214a
        LD_PRED_LOCAL    2, 228   # 0x214e
        MOV_P            R4, 1, R1, R0, R0   # 0x2152
        SUB              R0, R4, R0, R0   # 0x2156
        SHRI             R4, R6, 23   # 0x215a
        MOVI             R6, 0   # 0x215e
        LD_PRED_LOCAL    2, 232   # 0x2162
        MOV_P            R6, 1, R1, R0, R0   # 0x2166
        C_SUB            R4, R6   # 0x216a
        ADD              R0, R4, R0, R0   # 0x216c
        SHRI             R4, R7, 23   # 0x2170
        ADD              R0, R4, R0, R0   # 0x2174
        MOVI             R8, 1   # 0x2178
        SUB              R4, R8, R0, R0   # 0x217c
        SETP_LT_NP       P1, R0, R1, R4   # 0x2180
        ST_PRED_LOCAL    2, 228   # 0x2184
        MOV_P            R4, 1, R1, R0, R0   # 0x2188
        FFMA_ACC_F0      R5, R3, R7   # 0x218c
        MOVI48           R1, 8388607   # 0x218e
        AND              R6, R7, R1, R0   # 0x2194
        ADDI             R3, R4, -1   # 0x2198
        SHL              R3, R8, R3, R0   # 0x219c
        SHL              R7, R8, R4, R0   # 0x21a0
        ADDI             R7, R7, -1   # 0x21a4
        OR               R8, R6, R9, R0   # 0x21a8
        AND              R7, R8, R7, R0   # 0x21ac
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x21b0
        ST_PRED_LOCAL    2, 232   # 0x21b4
        SETP_EQ_NP       P1, R0, R7, R3   # 0x21b8
        ST_PRED_LOCAL    2, 236   # 0x21bc
        SHR              R3, R8, R4, R0   # 0x21c0
        ANDI             R4, R3, 1   # 0x21c4
        SETP_NE_NPI      P1, R0, R4, 0   # 0x21c8
        ST_PRED_LOCAL    2, 240   # 0x21cc
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x21d0
        ST_PRED_LOCAL    2, 244   # 0x21d4
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x21d8
        LD_PRED_LOCAL    4, 236   # 0x21dc
        PAND             P1, 1, 2   # 0x21e0
        LD_PRED_LOCAL    4, 240   # 0x21e2
        POR              P1, 2, 1   # 0x21e6
        LD_PRED_LOCAL    4, 232   # 0x21e8
        PAND             P1, 2, 1   # 0x21ec
        ADDI             R0, R0, -127   # 0x21ee
        SHLI             R4, R0, 23   # 0x21f2
        C_OR             R4, R6   # 0x21f6
        LD_PRED_LOCAL    4, 228   # 0x21f8
        POR              P1, 2, 1   # 0x21fc
        MOVI48           R1, 1065353216   # 0x21fe
        C_ADD            R4, R1   # 0x2204
        ADDI_P           R3, 1, R3, 1   # 0x2206
        LD_PRED_LOCAL    2, 228   # 0x220a
        MOV_P            R3, 1, R13, R0, R0   # 0x220e
        MOVI48           R1, 4294967169   # 0x2212
        SETP_LT_NP       P1, R0, R1, R0   # 0x2218
        MOV_P            R3, 1, R4, R0, R0   # 0x221c
        MOVI             R1, 127   # 0x2220
        SETP_LT_NP       P1, R0, R1, R0   # 0x2224
        MOVI48           R4, 2139095040   # 0x2228
        MOV_P            R3, 1, R4, R0, R0   # 0x222e
        LD_LOCAL         R6, 80   # 0x2232
        SETP_EQ_NP       P1, R0, R6, R4   # 0x2236
        MOV_P            R3, 1, R13, R0, R0   # 0x223a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x223e
        MOV_P            R3, 2, R13, R0, R0   # 0x2242
        LD_LOCAL         R5, 20   # 0x2246
        LD_LOCAL         R0, 48   # 0x224a
        C_XOR            R0, R5   # 0x224e
        MOVI48           R1, 2147483648   # 0x2250
        C_AND            R0, R1   # 0x2256
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x2258
        MOV_P            R3, 2, R4, R0, R0   # 0x225c
        SETP_EQ_NP       P2, R0, R2, R4   # 0x2260
        MOV_P            R3, 2, R4, R0, R0   # 0x2264
        OR               R1, R3, R0, R0   # 0x2268
        C_MOV            R0, R1   # 0x226c
        MOV_P            R0, 1, R10, R0, R0   # 0x226e
        MOV_P            R1, 2, R0, R0, R0   # 0x2272
        OR               R0, R2, R6, R0   # 0x2276
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x227a
        ST_PRED_LOCAL    2, 228   # 0x227e
        SETP_LT_U_NP     P2, R0, R4, R6   # 0x2282
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x2286
        MOV_P            R1, 1, R10, R0, R0   # 0x228a
        MOV_P            R1, 2, R10, R0, R0   # 0x228e
        LD_PRED_LOCAL    2, 228   # 0x2292
        MOV_P            R1, 1, R10, R0, R0   # 0x2296
        LD_LOCAL         R0, 12   # 0x229a
        SETP_LT_F_NP     P1, R0, R1, R0   # 0x229e
        PXOR             P1, 1, 0   # 0x22a2
        MOVI             R2, 5   # 0x22a4
        C_MOV            R3, R5   # 0x22a8
        LD_LOCAL         R4, 44   # 0x22aa
        BRA_PRED         1, L22b8   # 0x22ae
L22b2:  ST_LOCAL         R1, 12   # 0x22b2
        C_MOV            R4, R2   # 0x22b6
L22b8:  MOVI             R0, 2   # 0x22b8
        SETP_LT_NP       P1, R0, R0, R4   # 0x22bc
        LD_LOCAL         R7, 100   # 0x22c0
        LD_LOCAL         R9, 104   # 0x22c4
        LD_LOCAL         R8, 108   # 0x22c8
        LD_LOCAL         R6, 112   # 0x22cc
        LD_LOCAL         R11, 116   # 0x22d0
        LD_LOCAL         R1, 16   # 0x22d4
        BRA_PRED         1, L22fe   # 0x22d8
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x22dc
        BRA_PRED         1, L2338   # 0x22e0
        SETP_EQ_NPI      P1, R0, R4, 1   # 0x22e4
        BRA_PRED         1, L237a   # 0x22e8
        C_MOV            R10, R4   # 0x22ec
        SETP_EQ_NPI      P1, R0, R4, 2   # 0x22ee
        BRA_PRED         5, L23a0   # 0x22f2
        MOVI48           R7, 1065353216   # 0x22f6
        C_BRA            L235e   # 0x22fc
L22fe:  SETP_EQ_NPI      P1, R0, R4, 3   # 0x22fe
        BRA_PRED         1, L2356   # 0x2302
        SETP_EQ_NPI      P1, R0, R4, 4   # 0x2306
        BRA_PRED         1, L31c4   # 0x230a
        C_MOV            R10, R4   # 0x230e
        SETP_EQ_NPI      P1, R0, R4, 5   # 0x2310
        BRA_PRED         5, L23a0   # 0x2314
        MOVI48           R9, 3212836864   # 0x2318
        MOVI             R8, 0   # 0x231e
        MOVI             R6, 0   # 0x2322
        MOVI             R11, 0   # 0x2326
        MOVI             R0, 0   # 0x232a
        ST_LOCAL         R0, 96   # 0x232e
        MOVI             R7, 0   # 0x2332
        C_BRA            L23a0   # 0x2336
L2338:  C_MOV            R10, R4   # 0x2338
        MOVI             R7, 0   # 0x233a
        MOVI48           R0, 1065353216   # 0x233e
        ST_LOCAL         R0, 96   # 0x2344
        MOVI48           R6, 1048576000   # 0x2348
        MOVI48           R8, 1061158912   # 0x234e
        C_BRA            L2396   # 0x2354
L2356:  C_MOV            R10, R4   # 0x2356
        MOVI48           R7, 3212836864   # 0x2358
L235e:  MOVI             R0, 0   # 0x235e
        ST_LOCAL         R0, 96   # 0x2362
        MOVI48           R8, 1061158912   # 0x2366
        MOVI48           R6, 1061158912   # 0x236c
        MOVI48           R11, 1061158912   # 0x2372
        C_BRA            L239c   # 0x2378
L237a:  C_MOV            R10, R4   # 0x237a
        MOVI             R7, 0   # 0x237c
        MOVI48           R0, 3212836864   # 0x2380
        ST_LOCAL         R0, 96   # 0x2386
        MOVI48           R6, 1061158912   # 0x238a
        MOVI48           R8, 1048576000   # 0x2390
L2396:  MOVI48           R11, 1048576000   # 0x2396
L239c:  MOVI             R9, 0   # 0x239c
L23a0:  LD_LOCAL         R0, 24   # 0x23a0
        LD_LOCAL         R2, 12   # 0x23a4
        FFMA_F0          R5, R3, R2, R0   # 0x23a8
        LD_LOCAL         R0, 28   # 0x23ac
        FFMA_F0          R4, R1, R2, R0   # 0x23b0
        LD_LOCAL         R0, 32   # 0x23b4
        LD_LOCAL         R1, 40   # 0x23b8
        FFMA_F0          R3, R1, R2, R0   # 0x23bc
        MOVI48           R0, 4294967295   # 0x23c0
        SETP_LT_NP       P1, R0, R0, R10   # 0x23c6
        ST_LOCAL         R3, 48   # 0x23ca
        ST_LOCAL         R4, 52   # 0x23ce
        ST_LOCAL         R5, 44   # 0x23d2
        BRA_PRED         5, L23ee   # 0x23d6
        MOVI             R2, 0   # 0x23da
        MOVI             R3, 0   # 0x23de
        MOVI             R5, 0   # 0x23e2
        MOVI             R4, 0   # 0x23e6
        BRA              L26f0   # 0x23ea
L23ee:  MOVI             R0, 2   # 0x23ee
        LD_GLOBAL        R0, R0, 28   # 0x23f2
        LD_LOCAL         R1, 36   # 0x23f6
        ST_LOCAL         R1, 36   # 0x23fa
        MULI             R1, R1, 40   # 0x23fe
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x2402
        FSUB             R5, R5, R2, R0   # 0x2406
        ST_LOCAL         R5, 104   # 0x240a
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x240e
        FSUB             R4, R4, R2, R0   # 0x2412
        ST_LOCAL         R4, 100   # 0x2416
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x241a
        FSUB             R2, R3, R2, R0   # 0x241e
        ST_LOCAL         R2, 96   # 0x2422
        C_FMUL           R2, R2   # 0x2426
        FFMA_ACC_F0      R2, R4, R4   # 0x2428
        FFMA_F0          R3, R5, R5, R2   # 0x242a
        C_MOV            R2, R3   # 0x242e
        C_FMUL           R2, R12   # 0x2430
        MOVI48           R9, 8388608   # 0x2432
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x2438
        C_MOV            R4, R3   # 0x243c
        MOV_P            R4, 1, R2, R0, R0   # 0x243e
        MOVI             R2, 0   # 0x2442
        MOVI             R5, 24   # 0x2446
        MOV_P            R2, 1, R5, R0, R0   # 0x244a
        SHRI             R5, R4, 23   # 0x244e
        SUB              R2, R5, R2, R0   # 0x2452
        MOVI48           R5, 8388607   # 0x2456
        C_AND            R4, R5   # 0x245c
        MOVI48           R10, 8388607   # 0x245e
        ADDI             R2, R2, -127   # 0x2464
        ANDI             R5, R2, 1   # 0x2468
        SHLI             R5, R5, 23   # 0x246c
        OR               R4, R5, R4, R0   # 0x2470
        MOVI48           R5, 1065353216   # 0x2474
        C_ADD            R4, R5   # 0x247a
        RSQRT_F32        R5, R4, R0, R0   # 0x247c
        C_MOV            R6, R4   # 0x2480
        C_FMUL           R6, R5   # 0x2482
        MOVI48           R8, 1056964608   # 0x2484
        C_FMUL           R5, R8   # 0x248a
        FNEG_F0          R7, R6, R0, R0   # 0x248c
        FFMA_F0          R7, R7, R5, R8   # 0x2490
        MOVI48           R11, 1056964608   # 0x2494
        FFMA_ACC_F0      R6, R6, R7   # 0x249a
        FNEG_F0          R8, R6, R0, R0   # 0x249c
        FFMA_ACC_F0      R4, R8, R6   # 0x24a0
        FFMA_ACC_F0      R5, R5, R7   # 0x24a2
        FFMA_F0          R4, R4, R5, R6   # 0x24a4
        ANDI             R2, R2, 1022   # 0x24a8
        SHLI             R2, R2, 22   # 0x24ac
        ADD              R2, R4, R2, R0   # 0x24b0
        MOVI48           R7, 2139095040   # 0x24b4
        SETP_EQ_NP       P1, R0, R3, R7   # 0x24ba
        MOV_P            R2, 1, R3, R0, R0   # 0x24be
        MOVI48           R6, 2147483647   # 0x24c2
        AND              R4, R3, R6, R0   # 0x24c8
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x24cc
        MOV_P            R2, 1, R3, R0, R0   # 0x24d0
        SETP_LT_NPI      P1, R0, R3, 0   # 0x24d4
        C_MOV            R3, R2   # 0x24d8
        MOV_P            R3, 1, R6, R0, R0   # 0x24da
        SETP_NE_NPI      P1, R0, R4, 0   # 0x24de
        MOV_P            R2, 1, R3, R0, R0   # 0x24e2
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x24e6
        MOV_P            R2, 1, R6, R0, R0   # 0x24ea
        AND              R3, R2, R6, R0   # 0x24ee
        C_MOV            R4, R3   # 0x24f2
        C_FMUL           R4, R12   # 0x24f4
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x24f6
        ST_PRED_LOCAL    2, 228   # 0x24fa
        C_MOV            R5, R3   # 0x24fe
        MOV_P            R5, 1, R4, R0, R0   # 0x2500
        AND              R4, R5, R10, R0   # 0x2504
        MOVI48           R10, 1065353216   # 0x2508
        OR               R6, R4, R10, R0   # 0x250e
        RCP_F32          R7, R6, R0, R0   # 0x2512
        FNEG_F0          R4, R6, R0, R0   # 0x2516
        FFMA_F0          R8, R4, R7, R10   # 0x251a
        FFMA_ACC_F0      R7, R7, R8   # 0x251e
        FFMA_F0          R8, R4, R7, R10   # 0x2520
        FFMA_ACC_F0      R7, R7, R8   # 0x2524
        FFMA_F0          R8, R4, R7, R10   # 0x2526
        FFMA_ACC_F0      R7, R8, R7   # 0x252a
        ADDI             R8, R7, -1   # 0x252c
        FSUB             R9, R7, R8, R0   # 0x2530
        C_FMUL           R9, R11   # 0x2534
        FFMA_ACC_F0      R10, R4, R7   # 0x2536
        FFMA_F0          R6, R6, R9, R10   # 0x2538
        ANDI             R9, R7, 1   # 0x253c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x2540
        C_MOV            R9, R7   # 0x2544
        MOV_P            R9, 2, R8, R0, R0   # 0x2546
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x254a
        C_MOV            R11, R7   # 0x254e
        MOV_P            R11, 1, R9, R0, R0   # 0x2550
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x2554
        MOV_P            R11, 1, R8, R0, R0   # 0x2558
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x255c
        C_MOV            R6, R7   # 0x2560
        MOV_P            R6, 1, R11, R0, R0   # 0x2562
        ADDI             R8, R7, 1   # 0x2566
        FSUB             R7, R8, R7, R0   # 0x256a
        MOVI48           R9, 1056964608   # 0x256e
        C_FMUL           R7, R9   # 0x2574
        C_MOV            R9, R6   # 0x2576
        MOV_P            R9, 2, R8, R0, R0   # 0x2578
        FFMA_F0          R7, R4, R7, R10   # 0x257c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x2580
        C_MOV            R11, R6   # 0x2584
        MOV_P            R11, 1, R9, R0, R0   # 0x2586
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x258a
        MOV_P            R11, 1, R8, R0, R0   # 0x258e
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x2592
        MOV_P            R6, 1, R11, R0, R0   # 0x2596
        SHRI             R5, R5, 23   # 0x259a
        MOVI             R7, 0   # 0x259e
        MOVI             R8, 24   # 0x25a2
        LD_PRED_LOCAL    2, 228   # 0x25a6
        MOV_P            R7, 1, R8, R0, R0   # 0x25aa
        SUB              R5, R7, R5, R0   # 0x25ae
        SHRI             R7, R6, 23   # 0x25b2
        ADD              R5, R7, R5, R0   # 0x25b6
        MOVI48           R7, 4294967170   # 0x25ba
        C_SUB            R7, R5   # 0x25c0
        SETP_LT_NP       P1, R0, R8, R7   # 0x25c2
        ST_PRED_LOCAL    2, 228   # 0x25c6
        MOVI             R8, 24   # 0x25ca
        MOV_P            R7, 1, R8, R0, R0   # 0x25ce
        MOVI48           R8, 1065353216   # 0x25d2
        FFMA_ACC_F0      R8, R4, R6   # 0x25d8
        MOVI48           R4, 8388607   # 0x25da
        C_AND            R6, R4   # 0x25e0
        ADDI             R4, R7, -1   # 0x25e2
        MOVI             R10, 1   # 0x25e6
        SHL              R9, R10, R4, R0   # 0x25ea
        C_SHL            R10, R7   # 0x25ee
        MOVI48           R4, 8388608   # 0x25f0
        OR               R11, R6, R4, R0   # 0x25f6
        SHR              R4, R11, R7, R0   # 0x25fa
        ADDI             R7, R10, -1   # 0x25fe
        AND              R7, R11, R7, R0   # 0x2602
        SETP_LT_U_NP     P1, R0, R9, R7   # 0x2606
        ST_PRED_LOCAL    2, 232   # 0x260a
        MOVI48           R10, 2147483647   # 0x260e
        SETP_EQ_NP       P1, R0, R7, R9   # 0x2614
        ST_PRED_LOCAL    2, 236   # 0x2618
        MOVI             R9, 127   # 0x261c
        SHLI             R7, R5, 23   # 0x2620
        OR               R6, R7, R6, R0   # 0x2624
        ANDI             R7, R4, 1   # 0x2628
        SETP_NE_NPI      P1, R0, R7, 0   # 0x262c
        ST_PRED_LOCAL    2, 240   # 0x2630
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x2634
        ST_PRED_LOCAL    2, 244   # 0x2638
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x263c
        MOVI48           R7, 4294967169   # 0x2640
        LD_PRED_LOCAL    4, 236   # 0x2646
        PAND             P1, 1, 2   # 0x264a
        LD_PRED_LOCAL    4, 240   # 0x264c
        POR              P1, 2, 1   # 0x2650
        LD_PRED_LOCAL    4, 232   # 0x2652
        PAND             P1, 2, 1   # 0x2656
        MOVI48           R8, 1065353216   # 0x2658
        C_ADD            R6, R8   # 0x265e
        LD_PRED_LOCAL    4, 228   # 0x2660
        POR              P1, 2, 1   # 0x2664
        ADDI_P           R4, 1, R4, 1   # 0x2666
        LD_PRED_LOCAL    2, 228   # 0x266a
        MOV_P            R4, 1, R13, R0, R0   # 0x266e
        SETP_LT_NP       P1, R0, R7, R5   # 0x2672
        LD_LOCAL         R7, 100   # 0x2676
        MOV_P            R4, 1, R6, R0, R0   # 0x267a
        SETP_LT_NP       P1, R0, R9, R5   # 0x267e
        LD_LOCAL         R9, 104   # 0x2682
        MOVI48           R6, 2147483648   # 0x2686
        MOVI48           R8, 2139095040   # 0x268c
        MOV_P            R4, 1, R8, R0, R0   # 0x2692
        SETP_EQ_NP       P1, R0, R3, R8   # 0x2696
        MOV_P            R4, 1, R13, R0, R0   # 0x269a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x269e
        MOV_P            R4, 1, R8, R0, R0   # 0x26a2
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x26a6
        C_AND            R2, R6   # 0x26aa
        OR               R6, R4, R2, R0   # 0x26ac
        MOV_P            R6, 1, R10, R0, R0   # 0x26b0
        LD_LOCAL         R2, 36   # 0x26b4
        C_SHLI           R2, 2   # 0x26b8
        ADDI             R2, R2, 2560   # 0x26ba
        LD_GLOBAL_IDX    R4, R0, R1, 0, 36   # 0x26be
        LD_GLOBAL_IDX    R5, R0, R1, 0, 32   # 0x26c2
        LD_GLOBAL_IDX    R3, R0, R1, 0, 28   # 0x26c6
        LD_GLOBAL_IDX    R10, R0, R1, 0, 24   # 0x26ca
        LD_GLOBAL_IDX    R11, R0, R1, 0, 20   # 0x26ce
        LD_GLOBAL_IDX    R8, R0, R1, 0, 16   # 0x26d2
        LD_GLOBAL_IDX    R2, R0, R2, 0, 0   # 0x26d6
        C_FMUL           R9, R6   # 0x26da
        C_FMUL           R7, R6   # 0x26dc
        LD_LOCAL         R1, 96   # 0x26de
        C_FMUL           R1, R6   # 0x26e2
        C_MOV            R6, R11   # 0x26e4
        C_MOV            R11, R10   # 0x26e6
        LD_LOCAL         R0, 16   # 0x26e8
        ST_LOCAL         R1, 96   # 0x26ec
L26f0:  LD_LOCAL         R1, 152   # 0x26f0
        C_FMUL           R1, R5   # 0x26f4
        LD_LOCAL         R0, 156   # 0x26f6
        C_FMUL           R0, R3   # 0x26fa
        ST_LOCAL         R0, 36   # 0x26fc
        LD_LOCAL         R0, 148   # 0x2700
        C_FMUL           R0, R4   # 0x2704
        ST_LOCAL         R0, 12   # 0x2706
        SETP_LT_F_NP     P1, R0, R13, R3   # 0x270a
        ST_LOCAL         R7, 100   # 0x270e
        ST_LOCAL         R9, 104   # 0x2712
        ST_LOCAL         R14, 88   # 0x2716
        BRA_PRED         5, L2742   # 0x271a
        MOVI             R7, 2   # 0x271e
        LD_LOCAL         R3, 124   # 0x2722
        LD_LOCAL         R4, 128   # 0x2726
        LD_LOCAL         R5, 132   # 0x272a
        LD_LOCAL         R10, 40   # 0x272e
        MOVI48           R14, 2147483647   # 0x2732
        MOVI48           R9, 8388608   # 0x2738
        BRA              L3260   # 0x273e
L2742:  ST_LOCAL         R1, 68   # 0x2742
        LD_LOCAL         R0, 40   # 0x2746
        LD_LOCAL         R3, 96   # 0x274a
        C_FMUL           R0, R3   # 0x274e
        LD_LOCAL         R1, 16   # 0x2750
        FFMA_ACC_F0      R0, R7, R1   # 0x2754
        LD_LOCAL         R4, 20   # 0x2756
        FFMA_F0          R1, R9, R4, R0   # 0x275a
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x275e
        FNEG_F0          R0, R9, R0, R0   # 0x2762
        MOV_P            R0, 1, R9, R0, R0   # 0x2766
        ST_LOCAL         R0, 64   # 0x276a
        FNEG_F0          R0, R7, R0, R0   # 0x276e
        MOV_P            R0, 1, R7, R0, R0   # 0x2772
        ST_LOCAL         R0, 60   # 0x2776
        FNEG_F0          R0, R3, R0, R0   # 0x277a
        MOV_P            R0, 1, R3, R0, R0   # 0x277e
        ST_LOCAL         R0, 56   # 0x2782
        LD_LOCAL         R0, 120   # 0x2786
        SETP_LT_U_NPI    P1, R0, R0, 3   # 0x278a
        BRA_PRED         1, L2a1c   # 0x278e
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x2792
        C_MOV            R3, R11   # 0x2796
        MOV_P            R3, 1, R6, R0, R0   # 0x2798
        SETP_LT_F_NP     P1, R0, R11, R8   # 0x279c
        C_MOV            R4, R3   # 0x27a0
        MOV_P            R4, 1, R8, R0, R0   # 0x27a2
        SETP_LT_F_NP     P1, R0, R6, R8   # 0x27a6
        MOV_P            R3, 1, R4, R0, R0   # 0x27aa
        LD_LOCAL         R0, 160   # 0x27ae
        C_MOV            R4, R0   # 0x27b2
        C_SHLI           R4, 13   # 0x27b4
        C_XOR            R4, R0   # 0x27b6
        SHRI             R5, R4, 17   # 0x27b8
        XOR              R4, R5, R4, R0   # 0x27bc
        C_MOV            R5, R4   # 0x27c0
        C_SHLI           R5, 5   # 0x27c2
        XOR              R4, R5, R4, R0   # 0x27c4
        ST_LOCAL         R4, 160   # 0x27c8
        C_SHRI           R4, 8   # 0x27cc
        CVT_F32_U32      R4, R4, R0, R0   # 0x27ce
        MOVI48           R0, 864026624   # 0x27d2
        C_FMUL           R4, R0   # 0x27d8
        MOVI             R10, 2   # 0x27da
        SETP_LE_F_NP     P1, R0, R3, R4   # 0x27de
        BRA_PRED         1, L29f6   # 0x27e2
        ST_LOCAL         R6, 112   # 0x27e6
        FABS_F0          R6, R3, R0, R0   # 0x27ea
        C_FMUL           R6, R12   # 0x27ee
        MOVI48           R0, 2147483647   # 0x27f0
        AND              R5, R3, R0, R0   # 0x27f6
        MOVI48           R0, 8388608   # 0x27fa
        SETP_LT_U_NP     P1, R0, R5, R0   # 0x2800
        ST_PRED_LOCAL    2, 228   # 0x2804
        C_MOV            R7, R5   # 0x2808
        MOV_P            R7, 1, R6, R0, R0   # 0x280a
        MOVI48           R0, 8388607   # 0x280e
        AND              R6, R7, R0, R0   # 0x2814
        MOVI48           R12, 1065353216   # 0x2818
        ST_LOCAL         R8, 108   # 0x281e
        OR               R8, R6, R12, R0   # 0x2822
        RCP_F32          R9, R8, R0, R0   # 0x2826
        FNEG_F0          R6, R8, R0, R0   # 0x282a
        FFMA_F0          R10, R6, R9, R12   # 0x282e
        FFMA_ACC_F0      R9, R9, R10   # 0x2832
        FFMA_F0          R10, R6, R9, R12   # 0x2834
        FFMA_ACC_F0      R9, R9, R10   # 0x2838
        FFMA_F0          R10, R6, R9, R12   # 0x283a
        FFMA_ACC_F0      R9, R10, R9   # 0x283e
        ADDI             R10, R9, -1   # 0x2840
        ST_LOCAL         R11, 116   # 0x2844
        FSUB             R11, R9, R10, R0   # 0x2848
        MOVI48           R0, 1056964608   # 0x284c
        C_FMUL           R11, R0   # 0x2852
        FFMA_ACC_F0      R12, R6, R9   # 0x2854
        FFMA_F0          R8, R8, R11, R12   # 0x2856
        ANDI             R11, R9, 1   # 0x285a
        SETP_NE_NPI      P2, R0, R11, 0   # 0x285e
        C_MOV            R11, R9   # 0x2862
        MOV_P            R11, 2, R10, R0, R0   # 0x2864
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x2868
        C_MOV            R13, R9   # 0x286c
        MOV_P            R13, 1, R11, R0, R0   # 0x286e
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x2872
        MOV_P            R13, 1, R10, R0, R0   # 0x2876
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x287a
        C_MOV            R8, R9   # 0x287e
        MOV_P            R8, 1, R13, R0, R0   # 0x2880
        ADDI             R10, R9, 1   # 0x2884
        FSUB             R9, R10, R9, R0   # 0x2888
        C_FMUL           R9, R0   # 0x288c
        C_MOV            R11, R8   # 0x288e
        MOV_P            R11, 2, R10, R0, R0   # 0x2890
        FFMA_F0          R9, R6, R9, R12   # 0x2894
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x2898
        C_MOV            R13, R8   # 0x289c
        MOV_P            R13, 1, R11, R0, R0   # 0x289e
        MOVI             R0, 0   # 0x28a2
        SETP_LT_F_NP     P1, R0, R0, R9   # 0x28a6
        MOV_P            R13, 1, R10, R0, R0   # 0x28aa
        SETP_LT_F_NP     P1, R0, R0, R12   # 0x28ae
        MOV_P            R8, 1, R13, R0, R0   # 0x28b2
        SHRI             R7, R7, 23   # 0x28b6
        MOVI             R9, 0   # 0x28ba
        MOVI             R0, 24   # 0x28be
        LD_PRED_LOCAL    2, 228   # 0x28c2
        MOV_P            R9, 1, R0, R0, R0   # 0x28c6
        SUB              R7, R9, R7, R0   # 0x28ca
        SHRI             R9, R8, 23   # 0x28ce
        ADD              R7, R9, R7, R0   # 0x28d2
        MOVI48           R9, 4294967170   # 0x28d6
        C_SUB            R9, R7   # 0x28dc
        SETP_LT_NP       P1, R0, R0, R9   # 0x28de
        ST_PRED_LOCAL    2, 228   # 0x28e2
        MOV_P            R9, 1, R0, R0, R0   # 0x28e6
        MOVI48           R0, 1065353216   # 0x28ea
        FFMA_F0          R10, R6, R8, R0   # 0x28f0
        MOVI48           R0, 8388607   # 0x28f4
        C_AND            R8, R0   # 0x28fa
        ADDI             R6, R9, -1   # 0x28fc
        MOVI             R0, 1   # 0x2900
        SHL              R11, R0, R6, R0   # 0x2904
        SHL              R12, R0, R9, R0   # 0x2908
        MOVI48           R0, 8388608   # 0x290c
        OR               R13, R8, R0, R0   # 0x2912
        SHR              R6, R13, R9, R0   # 0x2916
        ADDI             R9, R12, -1   # 0x291a
        AND              R9, R13, R9, R0   # 0x291e
        MOVI             R13, 0   # 0x2922
        SETP_LT_U_NP     P1, R0, R11, R9   # 0x2926
        ST_PRED_LOCAL    2, 232   # 0x292a
        MOVI48           R12, 1266679808   # 0x292e
        SETP_EQ_NP       P1, R0, R9, R11   # 0x2934
        ST_PRED_LOCAL    2, 236   # 0x2938
        LD_LOCAL         R11, 116   # 0x293c
        SHLI             R9, R7, 23   # 0x2940
        OR               R8, R9, R8, R0   # 0x2944
        ANDI             R9, R6, 1   # 0x2948
        SETP_NE_NPI      P1, R0, R9, 0   # 0x294c
        ST_PRED_LOCAL    2, 240   # 0x2950
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x2954
        ST_PRED_LOCAL    2, 244   # 0x2958
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x295c
        MOVI             R10, 0   # 0x2960
        LD_LOCAL         R0, 16   # 0x2964
        LD_PRED_LOCAL    4, 236   # 0x2968
        PAND             P1, 1, 2   # 0x296c
        LD_PRED_LOCAL    4, 240   # 0x296e
        POR              P1, 2, 1   # 0x2972
        LD_PRED_LOCAL    4, 232   # 0x2974
        PAND             P1, 2, 1   # 0x2978
        MOVI48           R0, 1065353216   # 0x297a
        C_ADD            R8, R0   # 0x2980
        LD_PRED_LOCAL    4, 228   # 0x2982
        POR              P1, 2, 1   # 0x2986
        ADDI_P           R6, 1, R6, 1   # 0x2988
        LD_PRED_LOCAL    2, 228   # 0x298c
        MOV_P            R6, 1, R10, R0, R0   # 0x2990
        MOVI48           R0, 4294967169   # 0x2994
        SETP_LT_NP       P1, R0, R0, R7   # 0x299a
        MOVI48           R9, 2147483648   # 0x299e
        MOVI             R0, 127   # 0x29a4
        MOV_P            R6, 1, R8, R0, R0   # 0x29a8
        LD_LOCAL         R8, 108   # 0x29ac
        SETP_LT_NP       P1, R0, R0, R7   # 0x29b0
        MOVI48           R0, 2139095040   # 0x29b4
        MOV_P            R6, 1, R0, R0, R0   # 0x29ba
        SETP_EQ_NP       P1, R0, R5, R0   # 0x29be
        MOV_P            R6, 1, R10, R0, R0   # 0x29c2
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x29c6
        LD_LOCAL         R7, 100   # 0x29ca
        MOV_P            R6, 1, R0, R0, R0   # 0x29ce
        SETP_LT_U_NP     P1, R0, R0, R5   # 0x29d2
        AND              R5, R3, R9, R0   # 0x29d6
        LD_LOCAL         R9, 104   # 0x29da
        OR               R5, R6, R5, R0   # 0x29de
        LD_LOCAL         R6, 112   # 0x29e2
        MOVI48           R0, 2147483647   # 0x29e6
        MOV_P            R5, 1, R0, R0, R0   # 0x29ec
        C_FMUL           R8, R5   # 0x29f0
        C_FMUL           R6, R5   # 0x29f2
        C_FMUL           R11, R5   # 0x29f4
L29f6:  LD_LOCAL         R5, 44   # 0x29f6
        SETP_LE_F_NP     P1, R0, R3, R4   # 0x29fa
        LD_LOCAL         R4, 20   # 0x29fe
        BRA_PRED         5, L2a20   # 0x2a02
        C_MOV            R7, R10   # 0x2a06
        LD_LOCAL         R3, 124   # 0x2a08
        LD_LOCAL         R4, 128   # 0x2a0c
        LD_LOCAL         R5, 132   # 0x2a10
        LD_LOCAL         R10, 40   # 0x2a14
        BRA              L3250   # 0x2a18
L2a1c:  LD_LOCAL         R5, 44   # 0x2a1c
L2a20:  LD_LOCAL         R0, 148   # 0x2a20
        C_FMUL           R0, R11   # 0x2a24
        ST_LOCAL         R0, 148   # 0x2a26
        LD_LOCAL         R0, 152   # 0x2a2a
        C_FMUL           R0, R6   # 0x2a2e
        ST_LOCAL         R0, 152   # 0x2a30
        LD_LOCAL         R0, 156   # 0x2a34
        C_FMUL           R0, R8   # 0x2a38
        ST_LOCAL         R0, 156   # 0x2a3a
        SETP_EQ_NPI      P1, R0, R2, 1   # 0x2a3e
        BRA_PRED         1, L31ee   # 0x2a42
        SETP_NE_NPI      P1, R0, R2, 0   # 0x2a46
        LD_LOCAL         R10, 96   # 0x2a4a
        BRA_PRED         1, L329c   # 0x2a4e
        ST_LOCAL         R11, 116   # 0x2a52
        ST_LOCAL         R6, 112   # 0x2a56
        ST_LOCAL         R8, 108   # 0x2a5a
        MOVI48           R0, 1065353216   # 0x2a5e
        MOVI48           R5, 864026624   # 0x2a64
        MOVI48           R6, 3212836864   # 0x2a6a
        LD_LOCAL         R7, 160   # 0x2a70
        LD_LOCAL         R14, 60   # 0x2a74
L2a78:  C_MOV            R1, R7   # 0x2a78
        C_SHLI           R1, 13   # 0x2a7a
        C_XOR            R1, R7   # 0x2a7c
        SHRI             R2, R1, 17   # 0x2a7e
        XOR              R1, R2, R1, R0   # 0x2a82
        C_MOV            R2, R1   # 0x2a86
        C_SHLI           R2, 5   # 0x2a88
        C_XOR            R2, R1   # 0x2a8a
        C_MOV            R1, R2   # 0x2a8c
        C_SHLI           R1, 13   # 0x2a8e
        C_XOR            R1, R2   # 0x2a90
        SHRI             R3, R1, 17   # 0x2a92
        XOR              R1, R3, R1, R0   # 0x2a96
        C_MOV            R3, R1   # 0x2a9a
        C_SHLI           R3, 5   # 0x2a9c
        XOR              R7, R3, R1, R0   # 0x2a9e
        C_SHRI           R2, 8   # 0x2aa2
        C_MOV            R1, R7   # 0x2aa4
        C_SHRI           R1, 8   # 0x2aa6
        CVT_F32_U32      R1, R1, R0, R0   # 0x2aa8
        CVT_F32_U32      R2, R2, R0, R0   # 0x2aac
        C_FMUL           R1, R5   # 0x2ab0
        C_FMUL           R2, R5   # 0x2ab2
        C_FADD           R1, R1   # 0x2ab4
        C_FADD           R2, R2   # 0x2ab6
        C_FADD           R1, R6   # 0x2ab8
        C_FADD           R2, R6   # 0x2aba
        C_MOV            R3, R1   # 0x2abc
        C_FMUL           R3, R3   # 0x2abe
        FFMA_ACC_F0      R3, R2, R2   # 0x2ac0
        SETP_LE_F_NP     P1, R0, R0, R3   # 0x2ac2
        BRA_PRED         1, L2a78   # 0x2ac6
        ST_LOCAL         R7, 160   # 0x2aca
        FSUB             R7, R0, R3, R0   # 0x2ace
        C_MOV            R3, R7   # 0x2ad2
        C_FMUL           R3, R12   # 0x2ad4
        MOVI48           R4, 8388608   # 0x2ad6
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x2adc
        C_MOV            R4, R7   # 0x2ae0
        MOV_P            R4, 1, R3, R0, R0   # 0x2ae2
        MOVI             R3, 0   # 0x2ae6
        MOVI             R5, 24   # 0x2aea
        MOV_P            R3, 1, R5, R0, R0   # 0x2aee
        SHRI             R5, R4, 23   # 0x2af2
        SUB              R3, R5, R3, R0   # 0x2af6
        MOVI48           R5, 8388607   # 0x2afa
        C_AND            R4, R5   # 0x2b00
        ADDI             R6, R3, -127   # 0x2b02
        ANDI             R3, R6, 1   # 0x2b06
        SHLI             R3, R3, 23   # 0x2b0a
        C_OR             R3, R4   # 0x2b0e
        C_ADD            R3, R0   # 0x2b10
        RSQRT_F32        R4, R3, R0, R0   # 0x2b12
        C_MOV            R5, R3   # 0x2b16
        C_FMUL           R5, R4   # 0x2b18
        MOVI48           R9, 1056964608   # 0x2b1a
        C_FMUL           R4, R9   # 0x2b20
        FNEG_F0          R8, R5, R0, R0   # 0x2b22
        FFMA_F0          R8, R8, R4, R9   # 0x2b26
        FFMA_ACC_F0      R5, R5, R8   # 0x2b2a
        FNEG_F0          R9, R5, R0, R0   # 0x2b2c
        FFMA_ACC_F0      R3, R9, R5   # 0x2b30
        FFMA_ACC_F0      R4, R4, R8   # 0x2b32
        FFMA_F0          R3, R3, R4, R5   # 0x2b34
        ST_LOCAL         R3, 20   # 0x2b38
        FABS_F0          R3, R10, R0, R0   # 0x2b3c
        MOVI48           R4, 1036831949   # 0x2b40
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x2b46
        MOVI48           R4, 1065353216   # 0x2b4a
        MOV_P            R4, 1, R13, R0, R0   # 0x2b50
        MOVI             R5, 0   # 0x2b54
        MOV_P            R5, 1, R0, R0, R0   # 0x2b58
        C_MOV            R3, R5   # 0x2b5c
        LD_LOCAL         R0, 56   # 0x2b5e
        C_FMUL           R3, R0   # 0x2b62
        C_MOV            R9, R4   # 0x2b64
        C_FMUL           R9, R14   # 0x2b66
        FSUB             R10, R9, R3, R0   # 0x2b68
        ST_LOCAL         R10, 16   # 0x2b6c
        LD_LOCAL         R3, 64   # 0x2b70
        C_FMUL           R4, R3   # 0x2b74
        C_MOV            R9, R0   # 0x2b76
        C_FMUL           R9, R13   # 0x2b78
        FSUB             R0, R9, R4, R0   # 0x2b7a
        ST_LOCAL         R0, 24   # 0x2b7e
        C_FMUL           R5, R3   # 0x2b82
        C_MOV            R9, R14   # 0x2b84
        C_FMUL           R9, R13   # 0x2b86
        FSUB             R9, R5, R9, R0   # 0x2b88
        ST_LOCAL         R9, 28   # 0x2b8c
        C_FMUL           R9, R9   # 0x2b90
        FFMA_ACC_F0      R9, R0, R0   # 0x2b92
        MOVI48           R8, 1065353216   # 0x2b94
        FFMA_F0          R10, R10, R10, R9   # 0x2b9a
        C_MOV            R9, R10   # 0x2b9e
        C_FMUL           R9, R12   # 0x2ba0
        MOVI48           R0, 8388608   # 0x2ba2
        SETP_LT_U_NP     P1, R0, R10, R0   # 0x2ba8
        C_MOV            R11, R10   # 0x2bac
        MOV_P            R11, 1, R9, R0, R0   # 0x2bae
        MOVI             R9, 0   # 0x2bb2
        MOVI             R0, 24   # 0x2bb6
        MOV_P            R9, 1, R0, R0, R0   # 0x2bba
        MOVI48           R3, 1266679808   # 0x2bbe
        SHRI             R12, R11, 23   # 0x2bc4
        SUB              R9, R12, R9, R0   # 0x2bc8
        MOVI48           R0, 8388607   # 0x2bcc
        AND              R12, R11, R0, R0   # 0x2bd2
        MOVI48           R5, 8388607   # 0x2bd6
        ADDI             R11, R9, -127   # 0x2bdc
        ANDI             R9, R11, 1   # 0x2be0
        SHLI             R9, R9, 23   # 0x2be4
        C_OR             R9, R12   # 0x2be8
        C_ADD            R9, R8   # 0x2bea
        RSQRT_F32        R12, R9, R0, R0   # 0x2bec
        C_MOV            R13, R9   # 0x2bf0
        C_FMUL           R13, R12   # 0x2bf2
        MOVI48           R0, 1056964608   # 0x2bf4
        C_FMUL           R12, R0   # 0x2bfa
        FNEG_F0          R8, R13, R0, R0   # 0x2bfc
        FFMA_F0          R8, R8, R12, R0   # 0x2c00
        FFMA_ACC_F0      R13, R13, R8   # 0x2c04
        FNEG_F0          R0, R13, R0, R0   # 0x2c06
        FFMA_F0          R0, R0, R13, R9   # 0x2c0a
        FFMA_F0          R8, R12, R8, R12   # 0x2c0e
        FFMA_F0          R0, R0, R8, R13   # 0x2c12
        ANDI             R6, R6, 1022   # 0x2c16
        SHLI             R6, R6, 22   # 0x2c1a
        LD_LOCAL         R4, 20   # 0x2c1e
        ADD              R6, R4, R6, R0   # 0x2c22
        MOVI48           R12, 2139095040   # 0x2c26
        SETP_EQ_NP       P1, R0, R7, R12   # 0x2c2c
        MOV_P            R6, 1, R7, R0, R0   # 0x2c30
        MOVI48           R9, 2147483647   # 0x2c34
        AND              R13, R7, R9, R0   # 0x2c3a
        ST_LOCAL         R13, 20   # 0x2c3e
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x2c42
        MOV_P            R6, 1, R7, R0, R0   # 0x2c46
        SETP_LT_NPI      P1, R0, R7, 0   # 0x2c4a
        C_MOV            R7, R6   # 0x2c4e
        MOV_P            R7, 1, R9, R0, R0   # 0x2c50
        SETP_NE_NPI      P1, R0, R13, 0   # 0x2c54
        MOV_P            R6, 1, R7, R0, R0   # 0x2c58
        ANDI             R7, R11, 1022   # 0x2c5c
        SHLI             R7, R7, 22   # 0x2c60
        ADD              R7, R0, R7, R0   # 0x2c64
        SETP_EQ_NP       P1, R0, R10, R12   # 0x2c68
        MOV_P            R7, 1, R10, R0, R0   # 0x2c6c
        AND              R0, R10, R9, R0   # 0x2c70
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x2c74
        MOV_P            R7, 1, R10, R0, R0   # 0x2c78
        SETP_LT_NPI      P1, R0, R10, 0   # 0x2c7c
        C_MOV            R8, R7   # 0x2c80
        MOV_P            R8, 1, R9, R0, R0   # 0x2c82
        SETP_NE_NPI      P1, R0, R0, 0   # 0x2c86
        MOV_P            R7, 1, R8, R0, R0   # 0x2c8a
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x2c8e
        MOV_P            R7, 1, R9, R0, R0   # 0x2c92
        AND              R8, R7, R9, R0   # 0x2c96
        C_MOV            R0, R8   # 0x2c9a
        C_FMUL           R0, R3   # 0x2c9c
        MOVI48           R3, 8388608   # 0x2c9e
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x2ca4
        ST_PRED_LOCAL    2, 228   # 0x2ca8
        C_MOV            R11, R8   # 0x2cac
        MOV_P            R11, 1, R0, R0, R0   # 0x2cae
        AND              R0, R11, R5, R0   # 0x2cb2
        MOVI48           R3, 1065353216   # 0x2cb6
        C_OR             R0, R3   # 0x2cbc
        RCP_F32          R12, R0, R0, R0   # 0x2cbe
        FNEG_F0          R10, R0, R0, R0   # 0x2cc2
        FFMA_F0          R13, R10, R12, R3   # 0x2cc6
        FFMA_ACC_F0      R12, R12, R13   # 0x2cca
        FFMA_F0          R13, R10, R12, R3   # 0x2ccc
        FFMA_ACC_F0      R12, R12, R13   # 0x2cd0
        FFMA_F0          R13, R10, R12, R3   # 0x2cd2
        FFMA_F0          R13, R13, R12, R12   # 0x2cd6
        ADDI             R12, R13, -1   # 0x2cda
        FSUB             R14, R13, R12, R0   # 0x2cde
        MOVI48           R9, 1056964608   # 0x2ce2
        C_FMUL           R14, R9   # 0x2ce8
        MOVI48           R4, 1056964608   # 0x2cea
        FFMA_ACC_F0      R3, R10, R13   # 0x2cf0
        FFMA_F0          R0, R0, R14, R3   # 0x2cf2
        ANDI             R14, R13, 1   # 0x2cf6
        SETP_NE_NPI      P2, R0, R14, 0   # 0x2cfa
        C_MOV            R14, R13   # 0x2cfe
        MOV_P            R14, 2, R12, R0, R0   # 0x2d00
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x2d04
        C_MOV            R9, R13   # 0x2d08
        MOV_P            R9, 1, R14, R0, R0   # 0x2d0a
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x2d0e
        MOV_P            R9, 1, R12, R0, R0   # 0x2d12
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x2d16
        C_MOV            R12, R13   # 0x2d1a
        MOV_P            R12, 1, R9, R0, R0   # 0x2d1c
        ADDI             R0, R13, 1   # 0x2d20
        FSUB             R9, R0, R13, R0   # 0x2d24
        C_MOV            R13, R12   # 0x2d28
        MOV_P            R13, 2, R0, R0, R0   # 0x2d2a
        C_FMUL           R9, R4   # 0x2d2e
        FFMA_F0          R9, R10, R9, R3   # 0x2d30
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x2d34
        C_MOV            R14, R12   # 0x2d38
        MOV_P            R14, 1, R13, R0, R0   # 0x2d3a
        MOVI             R13, 0   # 0x2d3e
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x2d42
        MOV_P            R14, 1, R0, R0, R0   # 0x2d46
        MOVI             R0, 0   # 0x2d4a
        SETP_LT_F_NP     P1, R0, R0, R3   # 0x2d4e
        MOV_P            R12, 1, R14, R0, R0   # 0x2d52
        SHRI             R0, R11, 23   # 0x2d56
        MOVI             R3, 0   # 0x2d5a
        MOVI             R9, 24   # 0x2d5e
        LD_PRED_LOCAL    2, 228   # 0x2d62
        MOV_P            R3, 1, R9, R0, R0   # 0x2d66
        SUB              R0, R3, R0, R0   # 0x2d6a
        SHRI             R3, R12, 23   # 0x2d6e
        ADD              R11, R3, R0, R0   # 0x2d72
        MOVI48           R0, 4294967170   # 0x2d76
        C_SUB            R0, R11   # 0x2d7c
        SETP_LT_NP       P1, R0, R9, R0   # 0x2d7e
        ST_PRED_LOCAL    2, 228   # 0x2d82
        MOV_P            R0, 1, R9, R0, R0   # 0x2d86
        MOVI             R13, 1   # 0x2d8a
        SHL              R3, R13, R0, R0   # 0x2d8e
        ADDI             R3, R3, -1   # 0x2d92
        MOVI48           R14, 1065353216   # 0x2d96
        FFMA_F0          R9, R10, R12, R14   # 0x2d9c
        C_AND            R12, R5   # 0x2da0
        MOVI48           R10, 8388608   # 0x2da2
        OR               R10, R12, R10, R0   # 0x2da8
        AND              R3, R10, R3, R0   # 0x2dac
        C_SHR            R10, R0   # 0x2db0
        ADDI             R0, R0, -1   # 0x2db2
        SHL              R0, R13, R0, R0   # 0x2db6
        SETP_LT_U_NP     P1, R0, R0, R3   # 0x2dba
        ST_PRED_LOCAL    2, 232   # 0x2dbe
        MOVI             R13, 0   # 0x2dc2
        SETP_EQ_NP       P1, R0, R3, R0   # 0x2dc6
        ST_PRED_LOCAL    2, 236   # 0x2dca
        SHLI             R0, R11, 23   # 0x2dce
        C_OR             R0, R12   # 0x2dd2
        MOVI48           R12, 1266679808   # 0x2dd4
        ANDI             R3, R10, 1   # 0x2dda
        SETP_NE_NPI      P1, R0, R3, 0   # 0x2dde
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x2de2
        PAND             P1, 2, 1   # 0x2de6
        SETP_LT_F_NP     P2, R0, R13, R9   # 0x2de8
        POR              P1, 2, 1   # 0x2dec
        LD_PRED_LOCAL    4, 232   # 0x2dee
        PAND             P1, 2, 1   # 0x2df2
        LD_PRED_LOCAL    4, 228   # 0x2df4
        POR              P1, 2, 1   # 0x2df8
        ADDI_P           R10, 1, R10, 1   # 0x2dfa
        MOVI             R9, 0   # 0x2dfe
        LD_PRED_LOCAL    2, 228   # 0x2e02
        MOV_P            R10, 1, R9, R0, R0   # 0x2e06
        C_ADD            R0, R14   # 0x2e0a
        MOVI48           R3, 4294967169   # 0x2e0c
        SETP_LT_NP       P1, R0, R3, R11   # 0x2e12
        MOV_P            R10, 1, R0, R0, R0   # 0x2e16
        MOVI             R0, 127   # 0x2e1a
        SETP_LT_NP       P1, R0, R0, R11   # 0x2e1e
        MOVI48           R3, 2139095040   # 0x2e22
        MOV_P            R10, 1, R3, R0, R0   # 0x2e28
        SETP_EQ_NP       P1, R0, R8, R3   # 0x2e2c
        MOV_P            R10, 1, R9, R0, R0   # 0x2e30
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x2e34
        MOV_P            R10, 1, R3, R0, R0   # 0x2e38
        MOVI48           R0, 2147483648   # 0x2e3c
        AND              R0, R7, R0, R0   # 0x2e42
        OR               R0, R10, R0, R0   # 0x2e46
        MOVI48           R4, 2147483647   # 0x2e4a
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x2e50
        MOV_P            R0, 1, R4, R0, R0   # 0x2e54
        LD_LOCAL         R11, 16   # 0x2e58
        C_FMUL           R11, R0   # 0x2e5c
        LD_LOCAL         R5, 24   # 0x2e5e
        C_FMUL           R5, R0   # 0x2e62
        LD_LOCAL         R10, 28   # 0x2e64
        C_FMUL           R10, R0   # 0x2e68
        LD_LOCAL         R14, 60   # 0x2e6a
        C_MOV            R0, R14   # 0x2e6e
        C_FMUL           R0, R10   # 0x2e70
        LD_LOCAL         R7, 56   # 0x2e72
        C_MOV            R3, R7   # 0x2e76
        C_FMUL           R3, R5   # 0x2e78
        FSUB             R0, R3, R0, R0   # 0x2e7a
        ST_LOCAL         R0, 16   # 0x2e7e
        C_MOV            R3, R7   # 0x2e82
        C_MOV            R9, R7   # 0x2e84
        C_FMUL           R3, R11   # 0x2e86
        LD_LOCAL         R0, 64   # 0x2e88
        C_MOV            R7, R0   # 0x2e8c
        C_FMUL           R7, R10   # 0x2e8e
        FSUB             R3, R7, R3, R0   # 0x2e90
        C_MOV            R7, R0   # 0x2e94
        C_FMUL           R7, R5   # 0x2e96
        C_MOV            R8, R14   # 0x2e98
        C_FMUL           R8, R11   # 0x2e9a
        FSUB             R7, R8, R7, R0   # 0x2e9c
        C_FMUL           R11, R2   # 0x2ea0
        C_FMUL           R5, R2   # 0x2ea2
        C_FMUL           R10, R2   # 0x2ea4
        FFMA_F0          R2, R7, R1, R10   # 0x2ea6
        FFMA_F0          R3, R3, R1, R5   # 0x2eaa
        LD_LOCAL         R4, 16   # 0x2eae
        FFMA_F0          R7, R4, R1, R11   # 0x2eb2
        MOVI48           R1, 953267991   # 0x2eb6
        LD_LOCAL         R4, 44   # 0x2ebc
        FFMA_ACC_F0      R4, R0, R1   # 0x2ec0
        ST_LOCAL         R4, 24   # 0x2ec2
        LD_LOCAL         R4, 52   # 0x2ec6
        FFMA_ACC_F0      R4, R14, R1   # 0x2eca
        ST_LOCAL         R4, 28   # 0x2ecc
        LD_LOCAL         R4, 48   # 0x2ed0
        FFMA_F0          R1, R9, R1, R4   # 0x2ed4
        ST_LOCAL         R1, 32   # 0x2ed8
        LD_LOCAL         R1, 20   # 0x2edc
        MOVI48           R4, 2139095040   # 0x2ee0
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x2ee6
        MOVI48           R1, 2147483647   # 0x2eea
        MOV_P            R6, 1, R1, R0, R0   # 0x2ef0
        FFMA_F0          R11, R0, R6, R7   # 0x2ef4
        FFMA_F0          R14, R14, R6, R3   # 0x2ef8
        FFMA_F0          R0, R9, R6, R2   # 0x2efc
        ST_LOCAL         R0, 40   # 0x2f00
        C_FMUL           R0, R0   # 0x2f04
        FFMA_ACC_F0      R0, R14, R14   # 0x2f06
        FFMA_F0          R1, R11, R11, R0   # 0x2f08
        C_MOV            R0, R1   # 0x2f0c
        C_FMUL           R0, R12   # 0x2f0e
        MOVI48           R8, 8388608   # 0x2f10
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x2f16
        C_MOV            R2, R1   # 0x2f1a
        MOV_P            R2, 1, R0, R0, R0   # 0x2f1c
        MOVI             R0, 0   # 0x2f20
        MOVI             R3, 24   # 0x2f24
        MOV_P            R0, 1, R3, R0, R0   # 0x2f28
        SHRI             R3, R2, 23   # 0x2f2c
        SUB              R0, R3, R0, R0   # 0x2f30
        MOVI48           R7, 8388607   # 0x2f34
        C_AND            R2, R7   # 0x2f3a
        ADDI             R0, R0, -127   # 0x2f3c
        ANDI             R3, R0, 1   # 0x2f40
        SHLI             R3, R3, 23   # 0x2f44
        OR               R2, R3, R2, R0   # 0x2f48
        MOVI48           R3, 1065353216   # 0x2f4c
        C_ADD            R2, R3   # 0x2f52
        RSQRT_F32        R3, R2, R0, R0   # 0x2f54
        C_MOV            R4, R2   # 0x2f58
        C_FMUL           R4, R3   # 0x2f5a
        MOVI48           R6, 1056964608   # 0x2f5c
        C_FMUL           R3, R6   # 0x2f62
        FNEG_F0          R5, R4, R0, R0   # 0x2f64
        FFMA_F0          R5, R5, R3, R6   # 0x2f68
        MOVI48           R9, 1056964608   # 0x2f6c
        FFMA_ACC_F0      R4, R4, R5   # 0x2f72
        FNEG_F0          R6, R4, R0, R0   # 0x2f74
        FFMA_ACC_F0      R2, R6, R4   # 0x2f78
        FFMA_ACC_F0      R3, R3, R5   # 0x2f7a
        FFMA_F0          R2, R2, R3, R4   # 0x2f7c
        ANDI             R0, R0, 1022   # 0x2f80
        SHLI             R0, R0, 22   # 0x2f84
        ADD              R0, R2, R0, R0   # 0x2f88
        MOVI48           R5, 2139095040   # 0x2f8c
        SETP_EQ_NP       P1, R0, R1, R5   # 0x2f92
        MOV_P            R0, 1, R1, R0, R0   # 0x2f96
        MOVI48           R4, 2147483647   # 0x2f9a
        AND              R2, R1, R4, R0   # 0x2fa0
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x2fa4
        MOV_P            R0, 1, R1, R0, R0   # 0x2fa8
        SETP_LT_NPI      P1, R0, R1, 0   # 0x2fac
        C_MOV            R1, R0   # 0x2fb0
        MOV_P            R1, 1, R4, R0, R0   # 0x2fb2
        SETP_NE_NPI      P1, R0, R2, 0   # 0x2fb6
        MOV_P            R0, 1, R1, R0, R0   # 0x2fba
        SETP_LT_U_NP     P1, R0, R5, R2   # 0x2fbe
        MOV_P            R0, 1, R4, R0, R0   # 0x2fc2
        AND              R1, R0, R4, R0   # 0x2fc6
        C_MOV            R2, R1   # 0x2fca
        C_FMUL           R2, R12   # 0x2fcc
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x2fce
        ST_PRED_LOCAL    2, 228   # 0x2fd2
        C_MOV            R3, R1   # 0x2fd6
        MOV_P            R3, 1, R2, R0, R0   # 0x2fd8
        AND              R2, R3, R7, R0   # 0x2fdc
        MOVI48           R8, 1065353216   # 0x2fe0
        OR               R4, R2, R8, R0   # 0x2fe6
        RCP_F32          R5, R4, R0, R0   # 0x2fea
        FNEG_F0          R2, R4, R0, R0   # 0x2fee
        FFMA_F0          R6, R2, R5, R8   # 0x2ff2
        FFMA_ACC_F0      R5, R5, R6   # 0x2ff6
        FFMA_F0          R6, R2, R5, R8   # 0x2ff8
        FFMA_ACC_F0      R5, R5, R6   # 0x2ffc
        FFMA_F0          R6, R2, R5, R8   # 0x2ffe
        FFMA_ACC_F0      R5, R6, R5   # 0x3002
        ADDI             R6, R5, -1   # 0x3004
        FSUB             R7, R5, R6, R0   # 0x3008
        C_FMUL           R7, R9   # 0x300c
        MOVI48           R10, 1056964608   # 0x300e
        FFMA_ACC_F0      R8, R2, R5   # 0x3014
        FFMA_F0          R4, R4, R7, R8   # 0x3016
        ANDI             R7, R5, 1   # 0x301a
        SETP_NE_NPI      P2, R0, R7, 0   # 0x301e
        C_MOV            R7, R5   # 0x3022
        MOV_P            R7, 2, R6, R0, R0   # 0x3024
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x3028
        C_MOV            R9, R5   # 0x302c
        MOV_P            R9, 1, R7, R0, R0   # 0x302e
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x3032
        MOV_P            R9, 1, R6, R0, R0   # 0x3036
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x303a
        C_MOV            R4, R5   # 0x303e
        MOV_P            R4, 1, R9, R0, R0   # 0x3040
        ADDI             R6, R5, 1   # 0x3044
        FSUB             R5, R6, R5, R0   # 0x3048
        C_FMUL           R5, R10   # 0x304c
        C_MOV            R7, R4   # 0x304e
        MOV_P            R7, 2, R6, R0, R0   # 0x3050
        FFMA_F0          R5, R2, R5, R8   # 0x3054
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3058
        C_MOV            R9, R4   # 0x305c
        MOV_P            R9, 1, R7, R0, R0   # 0x305e
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x3062
        MOV_P            R9, 1, R6, R0, R0   # 0x3066
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x306a
        MOV_P            R4, 1, R9, R0, R0   # 0x306e
        SHRI             R3, R3, 23   # 0x3072
        MOVI             R5, 0   # 0x3076
        MOVI             R6, 24   # 0x307a
        LD_PRED_LOCAL    2, 228   # 0x307e
        MOV_P            R5, 1, R6, R0, R0   # 0x3082
        SUB              R3, R5, R3, R0   # 0x3086
        SHRI             R5, R4, 23   # 0x308a
        ADD              R3, R5, R3, R0   # 0x308e
        MOVI48           R5, 4294967170   # 0x3092
        C_SUB            R5, R3   # 0x3098
        SETP_LT_NP       P1, R0, R6, R5   # 0x309a
        ST_PRED_LOCAL    2, 228   # 0x309e
        MOVI             R6, 24   # 0x30a2
        MOV_P            R5, 1, R6, R0, R0   # 0x30a6
        MOVI48           R6, 1065353216   # 0x30aa
        FFMA_ACC_F0      R6, R2, R4   # 0x30b0
        MOVI48           R2, 8388607   # 0x30b2
        C_AND            R4, R2   # 0x30b8
        ADDI             R2, R5, -1   # 0x30ba
        MOVI             R8, 1   # 0x30be
        SHL              R7, R8, R2, R0   # 0x30c2
        C_SHL            R8, R5   # 0x30c6
        MOVI48           R2, 8388608   # 0x30c8
        OR               R9, R4, R2, R0   # 0x30ce
        SHR              R2, R9, R5, R0   # 0x30d2
        ADDI             R5, R8, -1   # 0x30d6
        AND              R5, R9, R5, R0   # 0x30da
        MOVI48           R9, 8388608   # 0x30de
        LD_LOCAL         R10, 40   # 0x30e4
        SETP_LT_U_NP     P1, R0, R7, R5   # 0x30e8
        ST_PRED_LOCAL    2, 232   # 0x30ec
        SETP_EQ_NP       P1, R0, R5, R7   # 0x30f0
        ST_PRED_LOCAL    2, 236   # 0x30f4
        SHLI             R5, R3, 23   # 0x30f8
        OR               R4, R5, R4, R0   # 0x30fc
        ANDI             R5, R2, 1   # 0x3100
        SETP_NE_NPI      P1, R0, R5, 0   # 0x3104
        ST_PRED_LOCAL    2, 240   # 0x3108
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x310c
        ST_PRED_LOCAL    2, 244   # 0x3110
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x3114
        LD_PRED_LOCAL    4, 236   # 0x3118
        PAND             P1, 1, 2   # 0x311c
        LD_PRED_LOCAL    4, 240   # 0x311e
        POR              P1, 2, 1   # 0x3122
        LD_PRED_LOCAL    4, 232   # 0x3124
        PAND             P1, 2, 1   # 0x3128
        MOVI48           R5, 1065353216   # 0x312a
        C_ADD            R4, R5   # 0x3130
        LD_PRED_LOCAL    4, 228   # 0x3132
        POR              P1, 2, 1   # 0x3136
        ADDI_P           R2, 1, R2, 1   # 0x3138
        MOVI             R6, 0   # 0x313c
        LD_PRED_LOCAL    2, 228   # 0x3140
        MOV_P            R2, 1, R6, R0, R0   # 0x3144
        MOVI48           R5, 4294967169   # 0x3148
        SETP_LT_NP       P1, R0, R5, R3   # 0x314e
        MOV_P            R2, 1, R4, R0, R0   # 0x3152
        MOVI             R4, 127   # 0x3156
        SETP_LT_NP       P1, R0, R4, R3   # 0x315a
        MOVI48           R4, 2139095040   # 0x315e
        MOV_P            R2, 1, R4, R0, R0   # 0x3164
        SETP_EQ_NP       P1, R0, R1, R4   # 0x3168
        MOVI             R7, 0   # 0x316c
        MOV_P            R2, 1, R6, R0, R0   # 0x3170
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3174
        MOV_P            R2, 1, R4, R0, R0   # 0x3178
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x317c
        MOVI48           R1, 2147483648   # 0x3180
        C_AND            R0, R1   # 0x3186
        OR               R0, R2, R0, R0   # 0x3188
        MOVI48           R1, 2147483647   # 0x318c
        MOV_P            R0, 1, R1, R0, R0   # 0x3192
        C_FMUL           R11, R0   # 0x3196
        ST_LOCAL         R11, 20   # 0x3198
        C_FMUL           R14, R0   # 0x319c
        ST_LOCAL         R14, 16   # 0x319e
        MOVI48           R14, 2147483647   # 0x31a2
        C_FMUL           R10, R0   # 0x31a8
        LD_LOCAL         R3, 124   # 0x31aa
        LD_LOCAL         R4, 128   # 0x31ae
        LD_LOCAL         R5, 132   # 0x31b2
        LD_LOCAL         R8, 108   # 0x31b6
        LD_LOCAL         R6, 112   # 0x31ba
        LD_LOCAL         R11, 116   # 0x31be
        C_BRA            L325c   # 0x31c2
L31c4:  C_MOV            R10, R4   # 0x31c4
        MOVI48           R9, 1065353216   # 0x31c6
        MOVI             R0, 0   # 0x31cc
        ST_LOCAL         R0, 96   # 0x31d0
        MOVI48           R8, 1061158912   # 0x31d4
        MOVI48           R6, 1061158912   # 0x31da
        MOVI48           R11, 1061158912   # 0x31e0
        MOVI             R7, 0   # 0x31e6
        BRA              L23a0   # 0x31ea
L31ee:  MOVI48           R0, 953267991   # 0x31ee
        LD_LOCAL         R2, 64   # 0x31f4
        FFMA_F0          R2, R2, R0, R5   # 0x31f8
        ST_LOCAL         R2, 24   # 0x31fc
        LD_LOCAL         R2, 52   # 0x3200
        LD_LOCAL         R3, 60   # 0x3204
        FFMA_ACC_F0      R2, R3, R0   # 0x3208
        ST_LOCAL         R2, 28   # 0x320a
        LD_LOCAL         R2, 48   # 0x320e
        LD_LOCAL         R3, 56   # 0x3212
        FFMA_F0          R0, R3, R0, R2   # 0x3216
        ST_LOCAL         R0, 32   # 0x321a
        MOVI48           R0, 3221225472   # 0x321e
        C_FMUL           R1, R0   # 0x3224
        FFMA_ACC_F0      R4, R9, R1   # 0x3226
        ST_LOCAL         R4, 20   # 0x3228
        LD_LOCAL         R0, 16   # 0x322c
        FFMA_ACC_F0      R0, R7, R1   # 0x3230
        ST_LOCAL         R0, 16   # 0x3232
        LD_LOCAL         R0, 96   # 0x3236
        LD_LOCAL         R10, 40   # 0x323a
        FFMA_ACC_F0      R10, R0, R1   # 0x323e
        MOVI             R7, 0   # 0x3240
        LD_LOCAL         R3, 124   # 0x3244
        LD_LOCAL         R4, 128   # 0x3248
        LD_LOCAL         R5, 132   # 0x324c
L3250:  MOVI48           R14, 2147483647   # 0x3250
        MOVI48           R9, 8388608   # 0x3256
L325c:  LD_LOCAL         R1, 68   # 0x325c
L3260:  LD_LOCAL         R0, 12   # 0x3260
        LD_LOCAL         R2, 36   # 0x3264
L3268:  ST_LOCAL         R11, 116   # 0x3268
        ST_LOCAL         R6, 112   # 0x326c
        ST_LOCAL         R8, 108   # 0x3270
        C_FADD           R5, R2   # 0x3274
        C_FADD           R4, R1   # 0x3276
        C_FADD           R3, R0   # 0x3278
        ORI              R0, R7, 4   # 0x327a
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x327e
        BRA_PRED         5, L00ee   # 0x3282
        LD_LOCAL         R0, 120   # 0x3286
        C_ADDI           R0, 1   # 0x328a
        ST_LOCAL         R0, 120   # 0x328c
        SETP_NE_NPI      P1, R0, R0, 8   # 0x3290
        BRA_PRED         1, L09ee   # 0x3294
        BRA              L00ee   # 0x3298
L329c:  SETP_LT_F_NPI    P1, R0, R1, 0   # 0x329c
        MOVI48           R0, 1074790400   # 0x32a0
        MOVI48           R2, 1055100474   # 0x32a6
        MOV_P            R0, 1, R2, R0, R0   # 0x32ac
        LD_LOCAL         R5, 16   # 0x32b0
        LD_LOCAL         R14, 40   # 0x32b4
        C_MOV            R2, R14   # 0x32b8
        LD_LOCAL         R3, 56   # 0x32ba
        C_FMUL           R2, R3   # 0x32be
        LD_LOCAL         R3, 60   # 0x32c0
        FFMA_ACC_F0      R2, R5, R3   # 0x32c4
        C_MOV            R3, R1   # 0x32c6
        LD_LOCAL         R1, 64   # 0x32c8
        FFMA_F0          R1, R4, R1, R2   # 0x32cc
        ST_LOCAL         R3, 28   # 0x32d0
        C_MOV            R2, R3   # 0x32d4
        MOVI48           R3, 3221225472   # 0x32d6
        C_FMUL           R2, R3   # 0x32dc
        FFMA_F0          R3, R9, R2, R4   # 0x32de
        ST_LOCAL         R3, 72   # 0x32e2
        FFMA_F0          R3, R7, R2, R5   # 0x32e6
        ST_LOCAL         R3, 76   # 0x32ea
        ST_LOCAL         R10, 96   # 0x32ee
        FFMA_F0          R2, R10, R2, R14   # 0x32f2
        ST_LOCAL         R2, 84   # 0x32f6
        ST_LOCAL         R1, 24   # 0x32fa
        C_FMUL           R1, R1   # 0x32fe
        MOVI48           R3, 1065353216   # 0x3300
        FSUB             R2, R3, R1, R0   # 0x3306
        C_FMUL           R0, R2   # 0x330a
        FSUB             R2, R3, R0, R0   # 0x330c
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x3310
        PXOR             P1, 1, 0   # 0x3314
        MOVI             R3, 24   # 0x3316
        ST_LOCAL         R2, 80   # 0x331a
        BRA_PRED         5, L39f2   # 0x331e
        ST_LOCAL         R11, 116   # 0x3322
        ST_LOCAL         R6, 112   # 0x3326
        ST_LOCAL         R8, 108   # 0x332a
        C_MOV            R0, R2   # 0x332e
        C_FMUL           R0, R12   # 0x3330
        MOVI48           R11, 8388608   # 0x3332
        C_MOV            R5, R2   # 0x3338
        SETP_LT_U_NP     P1, R0, R5, R11   # 0x333a
        C_MOV            R2, R5   # 0x333e
        MOV_P            R2, 1, R0, R0, R0   # 0x3340
        MOVI             R0, 0   # 0x3344
        MOV_P            R0, 1, R3, R0, R0   # 0x3348
        SHRI             R3, R2, 23   # 0x334c
        SUB              R0, R3, R0, R0   # 0x3350
        MOVI48           R1, 8388607   # 0x3354
        C_AND            R2, R1   # 0x335a
        ADDI             R0, R0, -127   # 0x335c
        ANDI             R3, R0, 1   # 0x3360
        SHLI             R3, R3, 23   # 0x3364
        OR               R2, R3, R2, R0   # 0x3368
        MOVI48           R10, 1065353216   # 0x336c
        C_ADD            R2, R10   # 0x3372
        RSQRT_F32        R3, R2, R0, R0   # 0x3374
        C_MOV            R6, R2   # 0x3378
        C_FMUL           R6, R3   # 0x337a
        MOVI48           R1, 1056964608   # 0x337c
        C_FMUL           R3, R1   # 0x3382
        C_MOV            R13, R7   # 0x3384
        FNEG_F0          R7, R6, R0, R0   # 0x3386
        FFMA_F0          R7, R7, R3, R1   # 0x338a
        FFMA_ACC_F0      R6, R6, R7   # 0x338e
        FNEG_F0          R8, R6, R0, R0   # 0x3390
        FFMA_ACC_F0      R2, R8, R6   # 0x3394
        FFMA_ACC_F0      R3, R3, R7   # 0x3396
        FFMA_F0          R2, R2, R3, R6   # 0x3398
        ANDI             R0, R0, 1022   # 0x339c
        SHLI             R0, R0, 22   # 0x33a0
        ADD              R0, R2, R0, R0   # 0x33a4
        MOVI48           R14, 2139095040   # 0x33a8
        SETP_EQ_NP       P1, R0, R5, R14   # 0x33ae
        MOV_P            R0, 1, R5, R0, R0   # 0x33b2
        MOVI48           R7, 2147483647   # 0x33b6
        AND              R2, R5, R7, R0   # 0x33bc
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x33c0
        MOV_P            R0, 1, R5, R0, R0   # 0x33c4
        SETP_LT_NPI      P1, R0, R5, 0   # 0x33c8
        C_MOV            R3, R0   # 0x33cc
        MOV_P            R3, 1, R7, R0, R0   # 0x33ce
        SETP_NE_NPI      P1, R0, R2, 0   # 0x33d2
        MOV_P            R0, 1, R3, R0, R0   # 0x33d6
        LD_LOCAL         R1, 28   # 0x33da
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x33de
        MOVI48           R1, 1069547520   # 0x33e2
        MOVI48           R3, 1059760811   # 0x33e8
        MOV_P            R1, 1, R3, R0, R0   # 0x33ee
        POR              P2, 1, 1   # 0x33f2
        ST_PRED_LOCAL    4, 224   # 0x33f4
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x33f8
        MOV_P            R0, 1, R7, R0, R0   # 0x33fc
        LD_LOCAL         R6, 40   # 0x3400
        C_FMUL           R6, R1   # 0x3404
        LD_LOCAL         R3, 16   # 0x3406
        C_FMUL           R3, R1   # 0x340a
        LD_LOCAL         R4, 20   # 0x340c
        C_FMUL           R4, R1   # 0x3410
        LD_LOCAL         R2, 24   # 0x3412
        C_FMUL           R1, R2   # 0x3416
        C_FADD           R1, R0   # 0x3418
        FNEG_F0          R0, R1, R0, R0   # 0x341a
        MOV_P            R0, 2, R1, R0, R0   # 0x341e
        C_MOV            R1, R9   # 0x3422
        C_FMUL           R1, R0   # 0x3424
        FSUB             R1, R4, R1, R0   # 0x3426
        ST_LOCAL         R1, 16   # 0x342a
        C_MOV            R2, R13   # 0x342e
        C_FMUL           R2, R0   # 0x3430
        FSUB             R4, R3, R2, R0   # 0x3432
        LD_LOCAL         R5, 96   # 0x3436
        C_MOV            R3, R5   # 0x343a
        C_FMUL           R3, R0   # 0x343c
        FSUB             R2, R6, R3, R0   # 0x343e
        C_MOV            R0, R2   # 0x3442
        C_FMUL           R0, R0   # 0x3444
        FFMA_ACC_F0      R0, R4, R4   # 0x3446
        FFMA_F0          R7, R1, R1, R0   # 0x3448
        C_MOV            R0, R7   # 0x344c
        C_FMUL           R0, R12   # 0x344e
        SETP_LT_U_NP     P1, R0, R7, R11   # 0x3450
        C_MOV            R6, R7   # 0x3454
        MOV_P            R6, 1, R0, R0, R0   # 0x3456
        MOVI             R0, 0   # 0x345a
        MOVI             R1, 24   # 0x345e
        MOV_P            R0, 1, R1, R0, R0   # 0x3462
        SHRI             R8, R6, 23   # 0x3466
        SUB              R0, R8, R0, R0   # 0x346a
        MOVI48           R3, 8388607   # 0x346e
        C_AND            R6, R3   # 0x3474
        ADDI             R0, R0, -127   # 0x3476
        ANDI             R8, R0, 1   # 0x347a
        SHLI             R8, R8, 23   # 0x347e
        OR               R6, R8, R6, R0   # 0x3482
        C_ADD            R6, R10   # 0x3486
        RSQRT_F32        R8, R6, R0, R0   # 0x3488
        C_MOV            R9, R6   # 0x348c
        C_FMUL           R9, R8   # 0x348e
        MOVI48           R11, 1056964608   # 0x3490
        C_FMUL           R8, R11   # 0x3496
        MOVI48           R1, 2147483647   # 0x3498
        FNEG_F0          R10, R9, R0, R0   # 0x349e
        FFMA_F0          R10, R10, R8, R11   # 0x34a2
        FFMA_ACC_F0      R9, R9, R10   # 0x34a6
        MOVI48           R13, 8388608   # 0x34a8
        FNEG_F0          R11, R9, R0, R0   # 0x34ae
        FFMA_ACC_F0      R6, R11, R9   # 0x34b2
        FFMA_ACC_F0      R8, R8, R10   # 0x34b4
        FFMA_F0          R6, R6, R8, R9   # 0x34b6
        ANDI             R0, R0, 1022   # 0x34ba
        SHLI             R0, R0, 22   # 0x34be
        C_ADD            R6, R0   # 0x34c2
        SETP_EQ_NP       P1, R0, R7, R14   # 0x34c4
        MOV_P            R6, 1, R7, R0, R0   # 0x34c8
        AND              R0, R7, R1, R0   # 0x34cc
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x34d0
        MOV_P            R6, 1, R7, R0, R0   # 0x34d4
        SETP_LT_NPI      P1, R0, R7, 0   # 0x34d8
        C_MOV            R7, R6   # 0x34dc
        MOV_P            R7, 1, R1, R0, R0   # 0x34de
        SETP_NE_NPI      P1, R0, R0, 0   # 0x34e2
        MOV_P            R6, 1, R7, R0, R0   # 0x34e6
        SETP_LT_U_NP     P1, R0, R14, R0   # 0x34ea
        MOV_P            R6, 1, R1, R0, R0   # 0x34ee
        AND              R7, R6, R1, R0   # 0x34f2
        C_MOV            R0, R7   # 0x34f6
        C_FMUL           R0, R12   # 0x34f8
        SETP_LT_U_NP     P1, R0, R7, R13   # 0x34fa
        ST_PRED_LOCAL    2, 232   # 0x34fe
        C_MOV            R9, R7   # 0x3502
        MOV_P            R9, 1, R0, R0, R0   # 0x3504
        AND              R0, R9, R3, R0   # 0x3508
        MOVI48           R1, 1065353216   # 0x350c
        C_OR             R0, R1   # 0x3512
        RCP_F32          R10, R0, R0, R0   # 0x3514
        FNEG_F0          R8, R0, R0, R0   # 0x3518
        FFMA_F0          R11, R8, R10, R1   # 0x351c
        FFMA_ACC_F0      R10, R10, R11   # 0x3520
        FFMA_F0          R11, R8, R10, R1   # 0x3522
        FFMA_ACC_F0      R10, R10, R11   # 0x3526
        FFMA_F0          R11, R8, R10, R1   # 0x3528
        FFMA_F0          R11, R11, R10, R10   # 0x352c
        ADDI             R10, R11, -1   # 0x3530
        FSUB             R12, R11, R10, R0   # 0x3534
        MOVI48           R3, 1056964608   # 0x3538
        C_FMUL           R12, R3   # 0x353e
        FFMA_F0          R13, R8, R11, R1   # 0x3540
        FFMA_F0          R0, R0, R12, R13   # 0x3544
        ANDI             R12, R11, 1   # 0x3548
        SETP_NE_NPI      P1, R0, R12, 0   # 0x354c
        C_MOV            R12, R11   # 0x3550
        MOV_P            R12, 1, R10, R0, R0   # 0x3552
        C_MOV            R1, R5   # 0x3556
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x3558
        C_MOV            R14, R11   # 0x355c
        MOV_P            R14, 2, R12, R0, R0   # 0x355e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x3562
        MOV_P            R14, 2, R10, R0, R0   # 0x3566
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x356a
        C_MOV            R10, R11   # 0x356e
        MOV_P            R10, 2, R14, R0, R0   # 0x3570
        ADDI             R0, R11, 1   # 0x3574
        FSUB             R11, R0, R11, R0   # 0x3578
        C_MOV            R12, R10   # 0x357c
        MOV_P            R12, 1, R0, R0, R0   # 0x357e
        C_FMUL           R11, R3   # 0x3582
        FFMA_F0          R11, R8, R11, R13   # 0x3584
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x3588
        C_MOV            R14, R10   # 0x358c
        MOV_P            R14, 1, R12, R0, R0   # 0x358e
        MOVI             R3, 0   # 0x3592
        SETP_LT_F_NP     P1, R0, R3, R11   # 0x3596
        MOV_P            R14, 1, R0, R0, R0   # 0x359a
        SETP_LT_F_NP     P1, R0, R3, R13   # 0x359e
        MOV_P            R10, 1, R14, R0, R0   # 0x35a2
        SHRI             R0, R9, 23   # 0x35a6
        MOVI             R9, 0   # 0x35aa
        MOVI             R12, 24   # 0x35ae
        LD_PRED_LOCAL    2, 232   # 0x35b2
        MOV_P            R9, 1, R12, R0, R0   # 0x35b6
        SUB              R0, R9, R0, R0   # 0x35ba
        SHRI             R9, R10, 23   # 0x35be
        ADD              R11, R9, R0, R0   # 0x35c2
        MOVI48           R0, 4294967170   # 0x35c6
        C_SUB            R0, R11   # 0x35cc
        SETP_LT_NP       P1, R0, R12, R0   # 0x35ce
        ST_PRED_LOCAL    2, 232   # 0x35d2
        MOVI             R9, 24   # 0x35d6
        MOV_P            R0, 1, R9, R0, R0   # 0x35da
        ADDI             R9, R0, -1   # 0x35de
        MOVI             R13, 1   # 0x35e2
        SHL              R12, R13, R9, R0   # 0x35e6
        C_SHL            R13, R0   # 0x35ea
        MOVI48           R5, 8388607   # 0x35ec
        AND              R14, R10, R5, R0   # 0x35f2
        MOVI48           R5, 8388608   # 0x35f6
        OR               R5, R14, R5, R0   # 0x35fc
        SHR              R9, R5, R0, R0   # 0x3600
        ADDI             R0, R13, -1   # 0x3604
        AND              R0, R5, R0, R0   # 0x3608
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x360c
        ST_PRED_LOCAL    2, 236   # 0x3610
        SETP_EQ_NP       P1, R0, R0, R12   # 0x3614
        ST_PRED_LOCAL    2, 240   # 0x3618
        SHLI             R0, R11, 23   # 0x361c
        C_OR             R0, R14   # 0x3620
        MOVI48           R12, 1065353216   # 0x3622
        FFMA_F0          R5, R8, R10, R12   # 0x3628
        MOVI48           R10, 2147483647   # 0x362c
        ANDI             R8, R9, 1   # 0x3632
        SETP_NE_NPI      P1, R0, R8, 0   # 0x3636
        ST_PRED_LOCAL    2, 244   # 0x363a
        SETP_LT_F_NP     P1, R0, R3, R5   # 0x363e
        ST_PRED_LOCAL    2, 248   # 0x3642
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3646
        LD_PRED_LOCAL    4, 240   # 0x364a
        PAND             P1, 1, 2   # 0x364e
        LD_PRED_LOCAL    4, 244   # 0x3650
        POR              P1, 2, 1   # 0x3654
        LD_PRED_LOCAL    4, 236   # 0x3656
        PAND             P1, 2, 1   # 0x365a
        C_ADD            R0, R12   # 0x365c
        MOVI48           R8, 1065353216   # 0x365e
        LD_PRED_LOCAL    4, 232   # 0x3664
        POR              P1, 2, 1   # 0x3668
        ADDI_P           R9, 1, R9, 1   # 0x366a
        LD_PRED_LOCAL    2, 232   # 0x366e
        MOV_P            R9, 1, R3, R0, R0   # 0x3672
        MOVI48           R5, 4294967169   # 0x3676
        SETP_LT_NP       P1, R0, R5, R11   # 0x367c
        MOV_P            R9, 1, R0, R0, R0   # 0x3680
        MOVI             R0, 127   # 0x3684
        SETP_LT_NP       P1, R0, R0, R11   # 0x3688
        MOVI48           R5, 2139095040   # 0x368c
        MOV_P            R9, 1, R5, R0, R0   # 0x3692
        SETP_EQ_NP       P1, R0, R7, R5   # 0x3696
        MOV_P            R9, 1, R3, R0, R0   # 0x369a
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x369e
        MOV_P            R9, 1, R5, R0, R0   # 0x36a2
        SETP_LT_U_NP     P1, R0, R5, R7   # 0x36a6
        MOVI48           R0, 2147483648   # 0x36aa
        AND              R0, R6, R0, R0   # 0x36b0
        OR               R0, R9, R0, R0   # 0x36b4
        MOV_P            R0, 1, R10, R0, R0   # 0x36b8
        C_FMUL           R4, R0   # 0x36bc
        C_FMUL           R2, R0   # 0x36be
        C_MOV            R5, R1   # 0x36c0
        ST_LOCAL         R2, 40   # 0x36c2
        C_FMUL           R5, R2   # 0x36c6
        ST_LOCAL         R4, 20   # 0x36c8
        LD_LOCAL         R1, 100   # 0x36cc
        FFMA_ACC_F0      R5, R4, R1   # 0x36d0
        LD_LOCAL         R1, 16   # 0x36d2
        C_FMUL           R1, R0   # 0x36d6
        ST_LOCAL         R1, 16   # 0x36d8
        LD_LOCAL         R0, 104   # 0x36dc
        FFMA_F0          R0, R1, R0, R5   # 0x36e0
        LD_LOCAL         R1, 24   # 0x36e4
        FNEG_F0          R4, R1, R0, R0   # 0x36e8
        LD_PRED_LOCAL    2, 228   # 0x36ec
        MOV_P            R0, 1, R4, R0, R0   # 0x36f0
        LD_LOCAL         R1, 160   # 0x36f4
        C_MOV            R4, R1   # 0x36f8
        C_SHLI           R4, 13   # 0x36fa
        C_XOR            R4, R1   # 0x36fc
        SHRI             R5, R4, 17   # 0x36fe
        XOR              R4, R5, R4, R0   # 0x3702
        C_MOV            R5, R4   # 0x3706
        C_SHLI           R5, 5   # 0x3708
        XOR              R4, R5, R4, R0   # 0x370a
        ST_LOCAL         R4, 160   # 0x370e
        C_SHRI           R4, 8   # 0x3712
        CVT_F32_U32      R5, R4, R0, R0   # 0x3714
        MOVI48           R1, 864026624   # 0x3718
        C_FMUL           R5, R1   # 0x371e
        MOVI48           R1, 1056964608   # 0x3720
        FSUB             R4, R8, R0, R0   # 0x3726
        C_MOV            R0, R4   # 0x372a
        C_FMUL           R0, R0   # 0x372c
        C_MOV            R6, R0   # 0x372e
        MOVI48           R7, 1064682127   # 0x3730
        C_FMUL           R6, R7   # 0x3736
        C_FMUL           R0, R6   # 0x3738
        C_FMUL           R4, R0   # 0x373a
        MOVI48           R0, 1025758986   # 0x373c
        C_FADD           R4, R0   # 0x3742
        C_MOV            R6, R4   # 0x3744
        C_FMUL           R6, R1   # 0x3746
        MOVI48           R0, 1048576000   # 0x3748
        C_FADD           R6, R0   # 0x374e
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x3750
        PXOR             P1, 1, 0   # 0x3754
        BRA_PRED         1, L3a50   # 0x3756
        MOVI48           R0, 953267991   # 0x375a
        LD_LOCAL         R1, 44   # 0x3760
        LD_LOCAL         R2, 64   # 0x3764
        FFMA_ACC_F0      R1, R2, R0   # 0x3768
        ST_LOCAL         R1, 24   # 0x376a
        LD_LOCAL         R1, 52   # 0x376e
        LD_LOCAL         R2, 60   # 0x3772
        FFMA_ACC_F0      R1, R2, R0   # 0x3776
        ST_LOCAL         R1, 28   # 0x3778
        LD_LOCAL         R1, 48   # 0x377c
        LD_LOCAL         R2, 56   # 0x3780
        FFMA_F0          R0, R2, R0, R1   # 0x3784
        ST_LOCAL         R0, 32   # 0x3788
        MOVI48           R13, 1056964608   # 0x378c
        FABS_F0          R1, R6, R0, R0   # 0x3792
        MOVI48           R8, 1266679808   # 0x3796
        C_FMUL           R1, R8   # 0x379c
        AND              R0, R6, R10, R0   # 0x379e
        MOVI48           R2, 8388608   # 0x37a2
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x37a8
        ST_PRED_LOCAL    2, 228   # 0x37ac
        MOVI48           R12, 8388608   # 0x37b0
        C_MOV            R3, R0   # 0x37b6
        MOV_P            R3, 1, R1, R0, R0   # 0x37b8
        MOVI48           R1, 8388607   # 0x37bc
        AND              R1, R3, R1, R0   # 0x37c2
        MOVI48           R14, 8388607   # 0x37c6
        MOVI48           R11, 1065353216   # 0x37cc
        OR               R5, R1, R11, R0   # 0x37d2
        RCP_F32          R1, R5, R0, R0   # 0x37d6
        FNEG_F0          R2, R5, R0, R0   # 0x37da
        FFMA_F0          R7, R2, R1, R11   # 0x37de
        FFMA_ACC_F0      R1, R1, R7   # 0x37e2
        FABS_F0          R7, R4, R0, R0   # 0x37e4
        C_FMUL           R7, R8   # 0x37e8
        FFMA_F0          R8, R2, R1, R11   # 0x37ea
        FFMA_F0          R9, R1, R8, R1   # 0x37ee
        AND              R1, R4, R10, R0   # 0x37f2
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x37f6
        ST_PRED_LOCAL    2, 232   # 0x37fa
        C_MOV            R8, R1   # 0x37fe
        MOV_P            R8, 1, R7, R0, R0   # 0x3800
        AND              R7, R8, R14, R0   # 0x3804
        C_OR             R7, R11   # 0x3808
        C_MOV            R10, R7   # 0x380a
        C_FMUL           R10, R9   # 0x380c
        FFMA_F0          R11, R2, R10, R7   # 0x380e
        FFMA_ACC_F0      R10, R11, R9   # 0x3812
        ADDI             R9, R10, -1   # 0x3814
        FSUB             R11, R10, R9, R0   # 0x3818
        C_FMUL           R11, R13   # 0x381c
        MOVI48           R14, 1056964608   # 0x381e
        FFMA_F0          R12, R2, R10, R7   # 0x3824
        FFMA_F0          R5, R5, R11, R12   # 0x3828
        ANDI             R11, R10, 1   # 0x382c
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3830
        C_MOV            R11, R10   # 0x3834
        MOV_P            R11, 2, R9, R0, R0   # 0x3836
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x383a
        C_MOV            R13, R10   # 0x383e
        MOV_P            R13, 1, R11, R0, R0   # 0x3840
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x3844
        MOV_P            R13, 1, R9, R0, R0   # 0x3848
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x384c
        C_MOV            R9, R10   # 0x3850
        MOV_P            R9, 1, R13, R0, R0   # 0x3852
        ADDI             R5, R10, 1   # 0x3856
        FSUB             R10, R5, R10, R0   # 0x385a
        C_FMUL           R10, R14   # 0x385e
        C_MOV            R11, R9   # 0x3860
        MOV_P            R11, 2, R5, R0, R0   # 0x3862
        FFMA_F0          R10, R2, R10, R12   # 0x3866
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x386a
        C_MOV            R13, R9   # 0x386e
        MOV_P            R13, 1, R11, R0, R0   # 0x3870
        MOVI             R11, 0   # 0x3874
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x3878
        MOV_P            R13, 1, R5, R0, R0   # 0x387c
        SETP_LT_F_NP     P1, R0, R11, R12   # 0x3880
        MOVI             R12, 0   # 0x3884
        MOV_P            R9, 1, R13, R0, R0   # 0x3888
        SHRI             R3, R3, 23   # 0x388c
        MOVI             R5, 0   # 0x3890
        MOVI             R10, 24   # 0x3894
        LD_PRED_LOCAL    2, 228   # 0x3898
        MOV_P            R5, 1, R10, R0, R0   # 0x389c
        SUB              R3, R5, R3, R0   # 0x38a0
        SHRI             R5, R8, 23   # 0x38a4
        MOVI             R8, 0   # 0x38a8
        LD_PRED_LOCAL    2, 232   # 0x38ac
        MOV_P            R8, 1, R10, R0, R0   # 0x38b0
        C_SUB            R5, R8   # 0x38b4
        ADD              R3, R5, R3, R0   # 0x38b6
        SHRI             R5, R9, 23   # 0x38ba
        ADD              R3, R5, R3, R0   # 0x38be
        MOVI             R11, 1   # 0x38c2
        SUB              R5, R11, R3, R0   # 0x38c6
        SETP_LT_NP       P1, R0, R10, R5   # 0x38ca
        ST_PRED_LOCAL    2, 228   # 0x38ce
        MOV_P            R5, 1, R10, R0, R0   # 0x38d2
        FFMA_ACC_F0      R7, R2, R9   # 0x38d6
        MOVI48           R2, 8388607   # 0x38d8
        AND              R8, R9, R2, R0   # 0x38de
        ADDI             R2, R5, -1   # 0x38e2
        SHL              R2, R11, R2, R0   # 0x38e6
        SHL              R9, R11, R5, R0   # 0x38ea
        ADDI             R9, R9, -1   # 0x38ee
        MOVI48           R10, 8388608   # 0x38f2
        OR               R10, R8, R10, R0   # 0x38f8
        AND              R9, R10, R9, R0   # 0x38fc
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x3900
        ST_PRED_LOCAL    2, 232   # 0x3904
        SETP_EQ_NP       P1, R0, R9, R2   # 0x3908
        ST_PRED_LOCAL    2, 236   # 0x390c
        SHR              R2, R10, R5, R0   # 0x3910
        MOVI48           R14, 2147483647   # 0x3914
        ANDI             R5, R2, 1   # 0x391a
        SETP_NE_NPI      P1, R0, R5, 0   # 0x391e
        ST_PRED_LOCAL    2, 240   # 0x3922
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x3926
        ST_PRED_LOCAL    2, 244   # 0x392a
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x392e
        LD_PRED_LOCAL    4, 236   # 0x3932
        PAND             P1, 1, 2   # 0x3936
        LD_PRED_LOCAL    4, 240   # 0x3938
        POR              P1, 2, 1   # 0x393c
        LD_PRED_LOCAL    4, 232   # 0x393e
        PAND             P1, 2, 1   # 0x3942
        ADDI             R3, R3, -127   # 0x3944
        SHLI             R5, R3, 23   # 0x3948
        C_OR             R5, R8   # 0x394c
        LD_PRED_LOCAL    4, 228   # 0x394e
        POR              P1, 2, 1   # 0x3952
        MOVI48           R7, 1065353216   # 0x3954
        C_ADD            R5, R7   # 0x395a
        ADDI_P           R2, 1, R2, 1   # 0x395c
        LD_PRED_LOCAL    2, 228   # 0x3960
        MOV_P            R2, 1, R12, R0, R0   # 0x3964
        MOVI48           R7, 4294967169   # 0x3968
        SETP_LT_NP       P1, R0, R7, R3   # 0x396e
        MOV_P            R2, 1, R5, R0, R0   # 0x3972
        MOVI             R5, 127   # 0x3976
        SETP_LT_NP       P1, R0, R5, R3   # 0x397a
        MOVI48           R5, 2139095040   # 0x397e
        MOV_P            R2, 1, R5, R0, R0   # 0x3984
        SETP_EQ_NP       P1, R0, R0, R5   # 0x3988
        MOV_P            R2, 1, R12, R0, R0   # 0x398c
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x3990
        MOV_P            R2, 2, R12, R0, R0   # 0x3994
        XOR              R3, R4, R6, R0   # 0x3998
        MOVI48           R4, 2147483648   # 0x399c
        C_AND            R3, R4   # 0x39a2
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x39a4
        MOV_P            R2, 2, R5, R0, R0   # 0x39a8
        SETP_EQ_NP       P2, R0, R1, R5   # 0x39ac
        MOV_P            R2, 2, R5, R0, R0   # 0x39b0
        OR               R6, R2, R3, R0   # 0x39b4
        C_MOV            R2, R6   # 0x39b8
        MOV_P            R2, 1, R14, R0, R0   # 0x39ba
        MOV_P            R6, 2, R2, R0, R0   # 0x39be
        OR               R2, R1, R0, R0   # 0x39c2
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x39c6
        ST_PRED_LOCAL    2, 228   # 0x39ca
        SETP_LT_U_NP     P2, R0, R5, R0   # 0x39ce
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x39d2
        MOV_P            R6, 1, R14, R0, R0   # 0x39d6
        MOV_P            R6, 2, R14, R0, R0   # 0x39da
        LD_PRED_LOCAL    2, 228   # 0x39de
        MOV_P            R6, 1, R14, R0, R0   # 0x39e2
        MOVI             R13, 0   # 0x39e6
        LD_LOCAL         R10, 84   # 0x39ea
        BRA              L3cee   # 0x39ee
L39f2:  MOVI48           R0, 953267991   # 0x39f2
        LD_LOCAL         R1, 44   # 0x39f8
        LD_LOCAL         R2, 64   # 0x39fc
        FFMA_ACC_F0      R1, R2, R0   # 0x3a00
        ST_LOCAL         R1, 24   # 0x3a02
        LD_LOCAL         R1, 52   # 0x3a06
        LD_LOCAL         R2, 60   # 0x3a0a
        FFMA_ACC_F0      R1, R2, R0   # 0x3a0e
        ST_LOCAL         R1, 28   # 0x3a10
        LD_LOCAL         R1, 48   # 0x3a14
        LD_LOCAL         R2, 56   # 0x3a18
        FFMA_F0          R0, R2, R0, R1   # 0x3a1c
        ST_LOCAL         R0, 32   # 0x3a20
        MOVI             R7, 4   # 0x3a24
        LD_LOCAL         R3, 124   # 0x3a28
        LD_LOCAL         R4, 128   # 0x3a2c
        LD_LOCAL         R5, 132   # 0x3a30
        MOVI48           R14, 2147483647   # 0x3a34
        MOVI48           R9, 8388608   # 0x3a3a
        LD_LOCAL         R1, 68   # 0x3a40
        LD_LOCAL         R2, 36   # 0x3a44
        LD_LOCAL         R10, 84   # 0x3a48
        BRA              L3d3c   # 0x3a4c
L3a50:  MOVI48           R0, 3100751639   # 0x3a50
        LD_LOCAL         R5, 44   # 0x3a56
        LD_LOCAL         R7, 64   # 0x3a5a
        FFMA_ACC_F0      R5, R7, R0   # 0x3a5e
        ST_LOCAL         R5, 24   # 0x3a60
        LD_LOCAL         R5, 52   # 0x3a64
        LD_LOCAL         R7, 60   # 0x3a68
        FFMA_ACC_F0      R5, R7, R0   # 0x3a6c
        ST_LOCAL         R5, 28   # 0x3a6e
        LD_LOCAL         R5, 48   # 0x3a72
        LD_LOCAL         R7, 56   # 0x3a76
        FFMA_F0          R0, R7, R0, R5   # 0x3a7a
        ST_LOCAL         R0, 32   # 0x3a7e
        MOVI48           R2, 1065353216   # 0x3a82
        FSUB             R0, R2, R6, R0   # 0x3a88
        ST_LOCAL         R0, 44   # 0x3a8c
        FABS_F0          R6, R0, R0, R0   # 0x3a90
        MOVI48           R3, 1266679808   # 0x3a94
        C_FMUL           R6, R3   # 0x3a9a
        C_AND            R0, R10   # 0x3a9c
        MOVI48           R5, 8388608   # 0x3a9e
        SETP_LT_U_NP     P1, R0, R0, R5   # 0x3aa4
        ST_PRED_LOCAL    2, 228   # 0x3aa8
        C_MOV            R8, R0   # 0x3aac
        MOV_P            R8, 1, R6, R0, R0   # 0x3aae
        MOVI48           R6, 8388607   # 0x3ab2
        AND              R6, R8, R6, R0   # 0x3ab8
        MOVI48           R14, 8388607   # 0x3abc
        OR               R11, R6, R2, R0   # 0x3ac2
        RCP_F32          R6, R11, R0, R0   # 0x3ac6
        FNEG_F0          R7, R11, R0, R0   # 0x3aca
        FFMA_F0          R9, R7, R6, R2   # 0x3ace
        FFMA_F0          R9, R6, R9, R6   # 0x3ad2
        FSUB             R6, R2, R4, R0   # 0x3ad6
        FABS_F0          R12, R6, R0, R0   # 0x3ada
        C_FMUL           R12, R3   # 0x3ade
        FFMA_F0          R4, R7, R9, R2   # 0x3ae0
        FFMA_F0          R13, R9, R4, R9   # 0x3ae4
        AND              R4, R6, R10, R0   # 0x3ae8
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x3aec
        ST_PRED_LOCAL    2, 232   # 0x3af0
        C_MOV            R10, R4   # 0x3af4
        MOV_P            R10, 1, R12, R0, R0   # 0x3af6
        AND              R9, R10, R14, R0   # 0x3afa
        C_OR             R9, R2   # 0x3afe
        C_MOV            R12, R9   # 0x3b00
        C_FMUL           R12, R13   # 0x3b02
        FFMA_F0          R14, R7, R12, R9   # 0x3b04
        FFMA_ACC_F0      R12, R14, R13   # 0x3b08
        ADDI             R13, R12, -1   # 0x3b0a
        FSUB             R14, R12, R13, R0   # 0x3b0e
        C_FMUL           R14, R1   # 0x3b12
        MOVI48           R3, 1056964608   # 0x3b14
        FFMA_F0          R1, R7, R12, R9   # 0x3b1a
        FFMA_F0          R11, R11, R14, R1   # 0x3b1e
        ANDI             R14, R12, 1   # 0x3b22
        SETP_NE_NPI      P2, R0, R14, 0   # 0x3b26
        C_MOV            R14, R12   # 0x3b2a
        MOV_P            R14, 2, R13, R0, R0   # 0x3b2c
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x3b30
        C_MOV            R5, R12   # 0x3b34
        MOV_P            R5, 1, R14, R0, R0   # 0x3b36
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x3b3a
        MOV_P            R5, 1, R13, R0, R0   # 0x3b3e
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x3b42
        C_MOV            R11, R12   # 0x3b46
        MOV_P            R11, 1, R5, R0, R0   # 0x3b48
        ADDI             R5, R12, 1   # 0x3b4c
        FSUB             R12, R5, R12, R0   # 0x3b50
        C_FMUL           R12, R3   # 0x3b54
        C_MOV            R13, R11   # 0x3b56
        MOV_P            R13, 2, R5, R0, R0   # 0x3b58
        FFMA_F0          R12, R7, R12, R1   # 0x3b5c
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x3b60
        C_MOV            R14, R11   # 0x3b64
        MOV_P            R14, 1, R13, R0, R0   # 0x3b66
        MOVI             R3, 0   # 0x3b6a
        SETP_LT_F_NP     P1, R0, R3, R12   # 0x3b6e
        MOV_P            R14, 1, R5, R0, R0   # 0x3b72
        SETP_LT_F_NP     P1, R0, R3, R1   # 0x3b76
        MOV_P            R11, 1, R14, R0, R0   # 0x3b7a
        SHRI             R1, R8, 23   # 0x3b7e
        MOVI             R5, 0   # 0x3b82
        MOVI             R12, 24   # 0x3b86
        LD_PRED_LOCAL    2, 228   # 0x3b8a
        MOV_P            R5, 1, R12, R0, R0   # 0x3b8e
        SUB              R1, R5, R1, R0   # 0x3b92
        SHRI             R5, R10, 23   # 0x3b96
        MOVI             R8, 0   # 0x3b9a
        LD_PRED_LOCAL    2, 232   # 0x3b9e
        MOV_P            R8, 1, R12, R0, R0   # 0x3ba2
        C_SUB            R5, R8   # 0x3ba6
        ADD              R1, R5, R1, R0   # 0x3ba8
        SHRI             R5, R11, 23   # 0x3bac
        ADD              R1, R5, R1, R0   # 0x3bb0
        MOVI             R10, 1   # 0x3bb4
        SUB              R5, R10, R1, R0   # 0x3bb8
        SETP_LT_NP       P1, R0, R12, R5   # 0x3bbc
        ST_PRED_LOCAL    2, 228   # 0x3bc0
        MOV_P            R5, 1, R12, R0, R0   # 0x3bc4
        FFMA_F0          R8, R7, R11, R9   # 0x3bc8
        MOVI48           R7, 8388607   # 0x3bcc
        AND              R9, R11, R7, R0   # 0x3bd2
        ADDI             R7, R5, -1   # 0x3bd6
        SHL              R7, R10, R7, R0   # 0x3bda
        C_SHL            R10, R5   # 0x3bde
        ADDI             R10, R10, -1   # 0x3be0
        MOVI48           R11, 8388608   # 0x3be4
        OR               R11, R9, R11, R0   # 0x3bea
        AND              R10, R11, R10, R0   # 0x3bee
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x3bf2
        ST_PRED_LOCAL    2, 232   # 0x3bf6
        SETP_EQ_NP       P1, R0, R10, R7   # 0x3bfa
        ST_PRED_LOCAL    2, 236   # 0x3bfe
        MOVI48           R14, 2147483647   # 0x3c02
        SHR              R7, R11, R5, R0   # 0x3c08
        ANDI             R5, R7, 1   # 0x3c0c
        SETP_NE_NPI      P1, R0, R5, 0   # 0x3c10
        ST_PRED_LOCAL    2, 240   # 0x3c14
        SETP_LT_F_NP     P1, R0, R3, R8   # 0x3c18
        ST_PRED_LOCAL    2, 244   # 0x3c1c
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x3c20
        LD_PRED_LOCAL    4, 236   # 0x3c24
        PAND             P1, 1, 2   # 0x3c28
        LD_PRED_LOCAL    4, 240   # 0x3c2a
        POR              P1, 2, 1   # 0x3c2e
        LD_PRED_LOCAL    4, 232   # 0x3c30
        PAND             P1, 2, 1   # 0x3c34
        ADDI             R1, R1, -127   # 0x3c36
        SHLI             R5, R1, 23   # 0x3c3a
        C_OR             R5, R9   # 0x3c3e
        LD_PRED_LOCAL    4, 228   # 0x3c40
        POR              P1, 2, 1   # 0x3c44
        C_ADD            R5, R2   # 0x3c46
        ADDI_P           R7, 1, R7, 1   # 0x3c48
        LD_PRED_LOCAL    2, 228   # 0x3c4c
        MOV_P            R7, 1, R3, R0, R0   # 0x3c50
        MOVI48           R2, 4294967169   # 0x3c54
        SETP_LT_NP       P1, R0, R2, R1   # 0x3c5a
        MOV_P            R7, 1, R5, R0, R0   # 0x3c5e
        MOVI             R2, 127   # 0x3c62
        SETP_LT_NP       P1, R0, R2, R1   # 0x3c66
        MOVI48           R8, 2139095040   # 0x3c6a
        MOV_P            R7, 1, R8, R0, R0   # 0x3c70
        SETP_EQ_NP       P1, R0, R0, R8   # 0x3c74
        MOV_P            R7, 1, R3, R0, R0   # 0x3c78
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x3c7c
        MOV_P            R7, 2, R3, R0, R0   # 0x3c80
        LD_LOCAL         R1, 44   # 0x3c84
        XOR              R1, R6, R1, R0   # 0x3c88
        MOVI48           R2, 2147483648   # 0x3c8c
        C_AND            R1, R2   # 0x3c92
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3c94
        MOV_P            R7, 2, R8, R0, R0   # 0x3c98
        SETP_EQ_NP       P2, R0, R4, R8   # 0x3c9c
        MOV_P            R7, 2, R8, R0, R0   # 0x3ca0
        OR               R6, R7, R1, R0   # 0x3ca4
        C_MOV            R1, R6   # 0x3ca8
        MOV_P            R1, 1, R14, R0, R0   # 0x3caa
        MOV_P            R6, 2, R1, R0, R0   # 0x3cae
        OR               R1, R4, R0, R0   # 0x3cb2
        SETP_LT_U_NP     P1, R0, R8, R4   # 0x3cb6
        ST_PRED_LOCAL    2, 228   # 0x3cba
        SETP_LT_U_NP     P2, R0, R8, R0   # 0x3cbe
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3cc2
        MOV_P            R6, 1, R14, R0, R0   # 0x3cc6
        MOV_P            R6, 2, R14, R0, R0   # 0x3cca
        LD_PRED_LOCAL    2, 228   # 0x3cce
        MOV_P            R6, 1, R14, R0, R0   # 0x3cd2
        LD_LOCAL         R10, 40   # 0x3cd6
        LD_LOCAL         R0, 20   # 0x3cda
        ST_LOCAL         R0, 76   # 0x3cde
        LD_LOCAL         R0, 16   # 0x3ce2
        ST_LOCAL         R0, 72   # 0x3ce6
        MOVI             R13, 0   # 0x3cea
L3cee:  LD_LOCAL         R0, 156   # 0x3cee
        C_FMUL           R0, R6   # 0x3cf2
        ST_LOCAL         R0, 156   # 0x3cf4
        LD_LOCAL         R0, 152   # 0x3cf8
        C_FMUL           R0, R6   # 0x3cfc
        ST_LOCAL         R0, 152   # 0x3cfe
        LD_LOCAL         R0, 148   # 0x3d02
        C_FMUL           R0, R6   # 0x3d06
        ST_LOCAL         R0, 148   # 0x3d08
        MOVI             R7, 0   # 0x3d0c
        MOVI48           R12, 1266679808   # 0x3d10
        MOVI48           R9, 8388608   # 0x3d16
        LD_LOCAL         R3, 124   # 0x3d1c
        LD_LOCAL         R4, 128   # 0x3d20
        LD_LOCAL         R5, 132   # 0x3d24
        LD_LOCAL         R8, 108   # 0x3d28
        LD_LOCAL         R6, 112   # 0x3d2c
        LD_LOCAL         R11, 116   # 0x3d30
        LD_LOCAL         R1, 68   # 0x3d34
        LD_LOCAL         R2, 36   # 0x3d38
L3d3c:  LD_LOCAL         R0, 80   # 0x3d3c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3d40
        BRA_PRED         1, L3d4c   # 0x3d44
        MOVI             R7, 0   # 0x3d48
L3d4c:  LD_LOCAL         R0, 76   # 0x3d4c
        ST_LOCAL         R0, 16   # 0x3d50
        LD_LOCAL         R0, 72   # 0x3d54
        ST_LOCAL         R0, 20   # 0x3d58
        LD_LOCAL         R0, 12   # 0x3d5c
        BRA              L3268   # 0x3d60
L3d64:  LD_LOCAL         R0, 224   # 0x3d64
        SETP_LT_NPI      P1, R0, R0, 2   # 0x3d68
        BRA_PRED         1, L7aac   # 0x3d6c
        LD_LOCAL         R2, 228   # 0x3d70
        C_MOV            R0, R2   # 0x3d74
        C_SRAI           R0, 5   # 0x3d76
        ST_LOCAL         R0, 220   # 0x3d78
        MOVI             R10, 1   # 0x3d7c
        LD_LOCAL         R0, 200   # 0x3d80
        C_SRAI           R0, 5   # 0x3d84
        ST_LOCAL         R0, 200   # 0x3d86
        LD_LOCAL         R1, 208   # 0x3d8a
        SRAI             R0, R1, 31   # 0x3d8e
        SHRI             R0, R0, 30   # 0x3d92
        ADD              R0, R1, R0, R0   # 0x3d96
        CVT_F32_S32      R1, R1, R0, R0   # 0x3d9a
        ST_LOCAL         R1, 172   # 0x3d9e
        SRAI             R1, R4, 31   # 0x3da2
        SHRI             R1, R1, 29   # 0x3da6
        ADD              R3, R4, R1, R0   # 0x3daa
        CVT_F32_S32      R1, R4, R0, R0   # 0x3dae
        ST_LOCAL         R1, 176   # 0x3db2
        ANDI             R1, R2, 7   # 0x3db6
        ST_LOCAL         R1, 208   # 0x3dba
        C_MOV            R1, R2   # 0x3dbe
        C_SHRI           R1, 3   # 0x3dc0
        C_ANDI           R1, 3   # 0x3dc2
        ST_LOCAL         R1, 212   # 0x3dc4
        C_SRAI           R3, 3   # 0x3dc8
        C_SRAI           R0, 2   # 0x3dca
        ST_LOCAL         R3, 204   # 0x3dcc
        C_MUL_LO         R0, R3   # 0x3dd0
        ST_LOCAL         R0, 188   # 0x3dd2
        MOVI48           R13, 1266679808   # 0x3dd6
        MOVI48           R11, 2147483647   # 0x3ddc
        MOVI48           R8, 1065353216   # 0x3de2
        MOVI             R0, 1   # 0x3de8
        ST_LOCAL         R0, 216   # 0x3dec
        LD_LOCAL         R2, 88   # 0x3df0
        C_BRA            L3e18   # 0x3df4
L3df6:  LD_LOCAL         R2, 88   # 0x3df6
        LD_LOCAL         R0, 44   # 0x3dfa
        ADD              R2, R0, R2, R0   # 0x3dfe
        LD_LOCAL         R1, 216   # 0x3e02
        C_ADDI           R1, 1   # 0x3e06
        LD_LOCAL         R0, 224   # 0x3e08
        ST_LOCAL         R1, 216   # 0x3e0c
        SETP_NE_NP       P1, R0, R1, R0   # 0x3e10
        BRA_PRED         5, L7ab0   # 0x3e14
L3e18:  ST_LOCAL         R2, 88   # 0x3e18
        LD_LOCAL         R0, 220   # 0x3e1c
        LD_LOCAL         R1, 188   # 0x3e20
        SETP_LE_NP       P1, R0, R1, R0   # 0x3e24
        MOVI             R0, 0   # 0x3e28
        ST_LOCAL         R0, 44   # 0x3e2c
        BRA_PRED         1, L3df6   # 0x3e30
        MOVI             R0, 6271   # 0x3e34
        LD_LOCAL         R1, 216   # 0x3e38
        MUL_LO           R0, R1, R0, R0   # 0x3e3c
        C_ADDI           R0, 1   # 0x3e40
        ST_LOCAL         R0, 196   # 0x3e42
        LD_LOCAL         R9, 220   # 0x3e46
        MOVI             R0, 0   # 0x3e4a
        ST_LOCAL         R0, 44   # 0x3e4e
        C_BRA            L3eae   # 0x3e52
L3e54:  MOVI             R0, 2   # 0x3e54
        LD_GLOBAL        R0, R0, 36   # 0x3e58
        MOVI             R1, 12   # 0x3e5c
        LD_LOCAL         R2, 184   # 0x3e60
        MAD_ACC          R0, R2, R1   # 0x3e64
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3e66
        LD_LOCAL         R2, 132   # 0x3e6a
        C_FADD           R2, R1   # 0x3e6e
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x3e70
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3e74
        LD_LOCAL         R2, 128   # 0x3e78
        C_FADD           R2, R1   # 0x3e7c
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 4   # 0x3e7e
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3e82
        LD_LOCAL         R2, 124   # 0x3e86
        C_FADD           R2, R1   # 0x3e8a
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3e8c
        LD_LOCAL         R0, 200   # 0x3e90
        LD_LOCAL         R9, 180   # 0x3e94
        C_ADD            R9, R0   # 0x3e98
        LD_LOCAL         R0, 188   # 0x3e9a
        SETP_LT_NP       P1, R0, R9, R0   # 0x3e9e
        LD_LOCAL         R4, 192   # 0x3ea2
        MOVI             R10, 1   # 0x3ea6
        BRA_PRED         5, L3df6   # 0x3eaa
L3eae:  LD_LOCAL         R5, 204   # 0x3eae
        SRAI             R0, R5, 31   # 0x3eb2
        XOR              R1, R5, R0, R0   # 0x3eb6
        SUB              R0, R1, R0, R0   # 0x3eba
        SRAI             R1, R9, 31   # 0x3ebe
        XOR              R2, R9, R1, R0   # 0x3ec2
        C_SUB            R2, R1   # 0x3ec6
        RCP_U32          R1, R0, R0, R0   # 0x3ec8
        MUL_LO           R3, R1, R0, R0   # 0x3ecc
        C_NEG            R3, R3   # 0x3ed0
        MUL_HI_U         R3, R1, R3, R0   # 0x3ed2
        C_ADD            R1, R3   # 0x3ed6
        MUL_HI_U         R1, R2, R1, R0   # 0x3ed8
        MUL_LO           R3, R1, R0, R0   # 0x3edc
        C_SUB            R2, R3   # 0x3ee0
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x3ee2
        ADDI             R3, R1, 1   # 0x3ee6
        MOV_P            R1, 1, R3, R0, R0   # 0x3eea
        SUB              R3, R2, R0, R0   # 0x3eee
        MOV_P            R2, 1, R3, R0, R0   # 0x3ef2
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x3ef6
        ADDI             R0, R1, 1   # 0x3efa
        MOV_P            R1, 1, R0, R0, R0   # 0x3efe
        XOR              R0, R9, R5, R0   # 0x3f02
        SETP_LT_NPI      P1, R0, R0, 0   # 0x3f06
        C_NEG            R0, R1   # 0x3f0a
        MOV_P            R1, 1, R0, R0, R0   # 0x3f0c
        LD_LOCAL         R2, 172   # 0x3f10
        FABS_F0          R0, R2, R0, R0   # 0x3f14
        C_FMUL           R0, R13   # 0x3f18
        AND              R3, R2, R11, R0   # 0x3f1a
        ST_LOCAL         R3, 12   # 0x3f1e
        MOVI48           R2, 8388608   # 0x3f22
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3f28
        ST_PRED_LOCAL    2, 228   # 0x3f2c
        MOV_P            R3, 1, R0, R0, R0   # 0x3f30
        ST_LOCAL         R3, 28   # 0x3f34
        MOVI48           R0, 8388607   # 0x3f38
        AND              R0, R3, R0, R0   # 0x3f3e
        OR               R7, R0, R8, R0   # 0x3f42
        RCP_F32          R0, R7, R0, R0   # 0x3f46
        FNEG_F0          R6, R7, R0, R0   # 0x3f4a
        MOVI48           R3, 1065353216   # 0x3f4e
        FFMA_F0          R2, R6, R0, R3   # 0x3f54
        FFMA_ACC_F0      R0, R0, R2   # 0x3f58
        FFMA_F0          R2, R6, R0, R3   # 0x3f5a
        FFMA_ACC_F0      R0, R0, R2   # 0x3f5e
        MUL_LO           R2, R1, R5, R0   # 0x3f60
        C_SHLI           R1, 2   # 0x3f64
        LD_LOCAL         R3, 212   # 0x3f66
        C_OR             R1, R3   # 0x3f6a
        ST_LOCAL         R9, 180   # 0x3f6c
        SUB              R2, R9, R2, R0   # 0x3f70
        C_SHLI           R2, 3   # 0x3f74
        LD_LOCAL         R3, 208   # 0x3f76
        OR               R3, R2, R3, R0   # 0x3f7a
        MADLO            R5, R1, R4, R3   # 0x3f7e
        MOVI             R2, 9781   # 0x3f82
        LD_LOCAL         R4, 196   # 0x3f86
        ST_LOCAL         R5, 184   # 0x3f8a
        MADLO            R2, R5, R2, R4   # 0x3f8e
        SHRI             R4, R2, 16   # 0x3f92
        C_XOR            R2, R4   # 0x3f96
        XORI             R2, R2, 61   # 0x3f98
        MULI             R2, R2, 9   # 0x3f9c
        C_MOV            R4, R2   # 0x3fa0
        C_SHRI           R4, 4   # 0x3fa2
        XOR              R2, R4, R2, R0   # 0x3fa4
        MOVI48           R4, 668265261   # 0x3fa8
        C_MUL_LO         R2, R4   # 0x3fae
        C_MOV            R4, R2   # 0x3fb0
        C_SHRI           R4, 15   # 0x3fb2
        XOR              R2, R4, R2, R0   # 0x3fb4
        SETP_LT_U_NP     P1, R0, R10, R2   # 0x3fb8
        MOVI             R4, 1   # 0x3fbc
        MOV_P            R4, 1, R2, R0, R0   # 0x3fc0
        C_MOV            R2, R4   # 0x3fc4
        C_SHLI           R2, 13   # 0x3fc6
        C_XOR            R2, R4   # 0x3fc8
        SHRI             R4, R2, 17   # 0x3fca
        XOR              R2, R4, R2, R0   # 0x3fce
        C_MOV            R4, R2   # 0x3fd2
        C_SHLI           R4, 5   # 0x3fd4
        XOR              R2, R4, R2, R0   # 0x3fd6
        C_MOV            R4, R2   # 0x3fda
        C_SHLI           R4, 13   # 0x3fdc
        C_XOR            R4, R2   # 0x3fde
        SHRI             R5, R4, 17   # 0x3fe0
        XOR              R4, R5, R4, R0   # 0x3fe4
        C_MOV            R5, R4   # 0x3fe8
        C_SHLI           R5, 5   # 0x3fea
        XOR              R4, R5, R4, R0   # 0x3fec
        CVT_F32_S32      R1, R1, R0, R0   # 0x3ff0
        ST_LOCAL         R4, 168   # 0x3ff4
        C_SHRI           R4, 8   # 0x3ff8
        CVT_F32_U32      R9, R4, R0, R0   # 0x3ffa
        MOVI48           R4, 864026624   # 0x3ffe
        C_FMUL           R9, R4   # 0x4004
        C_FADD           R9, R1   # 0x4006
        FABS_F0          R1, R9, R0, R0   # 0x4008
        C_FMUL           R1, R13   # 0x400c
        AND              R13, R9, R11, R0   # 0x400e
        ST_LOCAL         R13, 20   # 0x4012
        MOVI48           R10, 8388608   # 0x4016
        SETP_LT_U_NP     P1, R0, R13, R10   # 0x401c
        ST_PRED_LOCAL    2, 240   # 0x4020
        MOVI48           R11, 1266679808   # 0x4024
        MOV_P            R13, 1, R1, R0, R0   # 0x402a
        MOVI48           R14, 8388607   # 0x402e
        AND              R1, R13, R14, R0   # 0x4034
        OR               R12, R1, R8, R0   # 0x4038
        C_MOV            R1, R12   # 0x403c
        C_FMUL           R1, R0   # 0x403e
        FFMA_F0          R5, R6, R1, R12   # 0x4040
        FFMA_ACC_F0      R1, R5, R0   # 0x4044
        LD_LOCAL         R5, 176   # 0x4046
        FABS_F0          R0, R5, R0, R0   # 0x404a
        C_FMUL           R0, R11   # 0x404e
        MOVI48           R4, 2147483647   # 0x4050
        AND              R4, R5, R4, R0   # 0x4056
        ST_LOCAL         R4, 16   # 0x405a
        SETP_LT_U_NP     P1, R0, R4, R10   # 0x405e
        ST_PRED_LOCAL    2, 232   # 0x4062
        MOV_P            R4, 1, R0, R0, R0   # 0x4066
        ST_LOCAL         R4, 32   # 0x406a
        AND              R0, R4, R14, R0   # 0x406e
        OR               R4, R0, R8, R0   # 0x4072
        RCP_F32          R5, R4, R0, R0   # 0x4076
        FNEG_F0          R8, R4, R0, R0   # 0x407a
        MOVI48           R0, 1065353216   # 0x407e
        FFMA_F0          R10, R8, R5, R0   # 0x4084
        FFMA_ACC_F0      R5, R5, R10   # 0x4088
        FFMA_F0          R10, R8, R5, R0   # 0x408a
        FFMA_F0          R14, R5, R10, R5   # 0x408e
        C_SHRI           R2, 8   # 0x4092
        CVT_F32_U32      R5, R2, R0, R0   # 0x4094
        MOVI48           R0, 864026624   # 0x4098
        C_FMUL           R5, R0   # 0x409e
        CVT_F32_S32      R2, R3, R0, R0   # 0x40a0
        C_FADD           R5, R2   # 0x40a4
        FABS_F0          R2, R5, R0, R0   # 0x40a6
        C_FMUL           R2, R11   # 0x40aa
        MOVI48           R0, 2147483647   # 0x40ac
        AND              R0, R5, R0, R0   # 0x40b2
        ST_LOCAL         R0, 24   # 0x40b6
        MOVI48           R3, 8388608   # 0x40ba
        SETP_LT_U_NP     P1, R0, R0, R3   # 0x40c0
        ST_PRED_LOCAL    2, 236   # 0x40c4
        MOV_P            R0, 1, R2, R0, R0   # 0x40c8
        ST_LOCAL         R0, 36   # 0x40cc
        MOVI48           R2, 8388607   # 0x40d0
        AND              R2, R0, R2, R0   # 0x40d6
        MOVI48           R0, 1065353216   # 0x40da
        OR               R0, R2, R0, R0   # 0x40e0
        C_MOV            R2, R0   # 0x40e4
        C_FMUL           R2, R14   # 0x40e6
        FFMA_F0          R3, R8, R2, R0   # 0x40e8
        C_MOV            R11, R0   # 0x40ec
        ST_LOCAL         R11, 40   # 0x40ee
        FFMA_F0          R14, R3, R14, R2   # 0x40f2
        ADDI             R3, R1, -1   # 0x40f6
        FSUB             R0, R1, R3, R0   # 0x40fa
        MOVI48           R2, 1056964608   # 0x40fe
        C_FMUL           R0, R2   # 0x4104
        FFMA_F0          R2, R6, R1, R12   # 0x4106
        FFMA_F0          R0, R7, R0, R2   # 0x410a
        ANDI             R7, R1, 1   # 0x410e
        SETP_NE_NPI      P1, R0, R7, 0   # 0x4112
        ST_PRED_LOCAL    2, 244   # 0x4116
        C_MOV            R7, R1   # 0x411a
        MOV_P            R7, 1, R3, R0, R0   # 0x411c
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x4120
        C_MOV            R10, R1   # 0x4124
        MOV_P            R10, 2, R7, R0, R0   # 0x4126
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x412a
        MOV_P            R10, 2, R3, R0, R0   # 0x412e
        ADDI             R0, R14, -1   # 0x4132
        FSUB             R3, R14, R0, R0   # 0x4136
        MOVI48           R7, 1056964608   # 0x413a
        C_FMUL           R3, R7   # 0x4140
        FFMA_F0          R7, R8, R14, R11   # 0x4142
        FFMA_F0          R3, R4, R3, R7   # 0x4146
        ANDI             R4, R14, 1   # 0x414a
        SETP_NE_NPI      P2, R0, R4, 0   # 0x414e
        C_MOV            R4, R14   # 0x4152
        MOV_P            R4, 2, R0, R0, R0   # 0x4154
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x4158
        C_MOV            R11, R14   # 0x415c
        MOV_P            R11, 1, R4, R0, R0   # 0x415e
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x4162
        MOV_P            R11, 1, R0, R0, R0   # 0x4166
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x416a
        C_MOV            R0, R1   # 0x416e
        MOV_P            R0, 1, R10, R0, R0   # 0x4170
        ADDI             R3, R1, 1   # 0x4174
        FSUB             R1, R3, R1, R0   # 0x4178
        C_MOV            R4, R0   # 0x417c
        LD_PRED_LOCAL    2, 244   # 0x417e
        MOV_P            R4, 1, R3, R0, R0   # 0x4182
        MOVI48           R10, 1056964608   # 0x4186
        C_FMUL           R1, R10   # 0x418c
        FFMA_F0          R1, R6, R1, R2   # 0x418e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4192
        C_MOV            R10, R0   # 0x4196
        MOV_P            R10, 1, R4, R0, R0   # 0x4198
        MOVI             R4, 0   # 0x419c
        SETP_LT_F_NP     P1, R0, R4, R1   # 0x41a0
        MOV_P            R10, 1, R3, R0, R0   # 0x41a4
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x41a8
        C_MOV            R1, R14   # 0x41ac
        MOV_P            R1, 1, R11, R0, R0   # 0x41ae
        ADDI             R3, R14, 1   # 0x41b2
        FSUB             R4, R3, R14, R0   # 0x41b6
        C_MOV            R11, R1   # 0x41ba
        MOV_P            R11, 2, R3, R0, R0   # 0x41bc
        MOVI48           R14, 1056964608   # 0x41c0
        C_FMUL           R4, R14   # 0x41c6
        FFMA_F0          R4, R8, R4, R7   # 0x41c8
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x41cc
        C_MOV            R14, R1   # 0x41d0
        MOV_P            R14, 1, R11, R0, R0   # 0x41d2
        MOVI             R11, 0   # 0x41d6
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x41da
        MOV_P            R14, 1, R3, R0, R0   # 0x41de
        SETP_LT_F_NP     P1, R0, R11, R2   # 0x41e2
        MOV_P            R0, 1, R10, R0, R0   # 0x41e6
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x41ea
        MOV_P            R1, 1, R14, R0, R0   # 0x41ee
        MOVI             R7, 1   # 0x41f2
        LD_LOCAL         R2, 28   # 0x41f6
        SHRI             R2, R2, 23   # 0x41fa
        MOVI             R3, 0   # 0x41fe
        MOVI             R10, 24   # 0x4202
        LD_PRED_LOCAL    2, 228   # 0x4206
        MOV_P            R3, 1, R10, R0, R0   # 0x420a
        SUB              R2, R3, R2, R0   # 0x420e
        SHRI             R3, R13, 23   # 0x4212
        MOVI48           R13, 1266679808   # 0x4216
        MOVI             R4, 0   # 0x421c
        LD_PRED_LOCAL    2, 240   # 0x4220
        MOV_P            R4, 1, R10, R0, R0   # 0x4224
        C_SUB            R3, R4   # 0x4228
        ADD              R2, R3, R2, R0   # 0x422a
        SHRI             R3, R0, 23   # 0x422e
        ADD              R2, R3, R2, R0   # 0x4232
        FFMA_F0          R3, R6, R0, R12   # 0x4236
        SUB              R4, R7, R2, R0   # 0x423a
        SETP_LT_NP       P1, R0, R10, R4   # 0x423e
        ST_PRED_LOCAL    2, 228   # 0x4242
        MOV_P            R4, 1, R10, R0, R0   # 0x4246
        ADDI             R6, R4, -1   # 0x424a
        SHL              R6, R7, R6, R0   # 0x424e
        C_SHL            R7, R4   # 0x4252
        ADDI             R7, R7, -1   # 0x4254
        MOVI48           R14, 8388607   # 0x4258
        C_AND            R0, R14   # 0x425e
        MOVI48           R12, 8388608   # 0x4260
        OR               R10, R0, R12, R0   # 0x4266
        AND              R7, R10, R7, R0   # 0x426a
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x426e
        ST_PRED_LOCAL    2, 240   # 0x4272
        SETP_EQ_NP       P1, R0, R7, R6   # 0x4276
        ST_PRED_LOCAL    2, 244   # 0x427a
        SHR              R6, R10, R4, R0   # 0x427e
        ANDI             R4, R6, 1   # 0x4282
        SETP_NE_NPI      P1, R0, R4, 0   # 0x4286
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x428a
        PAND             P1, 2, 1   # 0x428e
        MOVI             R4, 0   # 0x4290
        SETP_LT_F_NP     P2, R0, R4, R3   # 0x4294
        POR              P1, 2, 1   # 0x4298
        LD_PRED_LOCAL    4, 240   # 0x429a
        PAND             P1, 2, 1   # 0x429e
        ADDI             R2, R2, -127   # 0x42a0
        SHLI             R3, R2, 23   # 0x42a4
        OR               R0, R3, R0, R0   # 0x42a8
        LD_PRED_LOCAL    4, 236   # 0x42ac
        POR              P1, 2, 1   # 0x42b0
        ADDI_P           R6, 1, R6, 1   # 0x42b2
        LD_PRED_LOCAL    2, 228   # 0x42b6
        MOV_P            R6, 1, R4, R0, R0   # 0x42ba
        MOVI48           R3, 1065353216   # 0x42be
        C_ADD            R0, R3   # 0x42c4
        MOVI48           R3, 4294967169   # 0x42c6
        SETP_LT_NP       P1, R0, R3, R2   # 0x42cc
        MOV_P            R6, 1, R0, R0, R0   # 0x42d0
        LD_LOCAL         R0, 32   # 0x42d4
        SHRI             R0, R0, 23   # 0x42d8
        MOVI             R3, 0   # 0x42dc
        MOVI             R10, 24   # 0x42e0
        LD_PRED_LOCAL    2, 232   # 0x42e4
        MOV_P            R3, 1, R10, R0, R0   # 0x42e8
        SUB              R0, R3, R0, R0   # 0x42ec
        LD_LOCAL         R3, 36   # 0x42f0
        SHRI             R3, R3, 23   # 0x42f4
        LD_PRED_LOCAL    2, 236   # 0x42f8
        MOV_P            R4, 1, R10, R0, R0   # 0x42fc
        C_SUB            R3, R4   # 0x4300
        ADD              R0, R3, R0, R0   # 0x4302
        SHRI             R3, R1, 23   # 0x4306
        C_ADD            R3, R0   # 0x430a
        LD_LOCAL         R0, 40   # 0x430c
        FFMA_F0          R4, R8, R1, R0   # 0x4310
        MOVI             R8, 1   # 0x4314
        SUB              R0, R8, R3, R0   # 0x4318
        SETP_LT_NP       P1, R0, R10, R0   # 0x431c
        ST_PRED_LOCAL    2, 228   # 0x4320
        MOV_P            R0, 1, R10, R0, R0   # 0x4324
        ADDI             R7, R0, -1   # 0x4328
        SHL              R7, R8, R7, R0   # 0x432c
        C_SHL            R8, R0   # 0x4330
        ADDI             R8, R8, -1   # 0x4332
        C_AND            R1, R14   # 0x4336
        OR               R10, R1, R12, R0   # 0x4338
        AND              R8, R10, R8, R0   # 0x433c
        SETP_LT_U_NP     P1, R0, R7, R8   # 0x4340
        ST_PRED_LOCAL    2, 232   # 0x4344
        MOVI48           R11, 2147483647   # 0x4348
        SETP_EQ_NP       P1, R0, R8, R7   # 0x434e
        ST_PRED_LOCAL    2, 236   # 0x4352
        SHR              R0, R10, R0, R0   # 0x4356
        ANDI             R7, R0, 1   # 0x435a
        SETP_NE_NPI      P1, R0, R7, 0   # 0x435e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4362
        PAND             P1, 2, 1   # 0x4366
        MOVI             R10, 0   # 0x4368
        SETP_LT_F_NP     P2, R0, R10, R4   # 0x436c
        POR              P1, 2, 1   # 0x4370
        LD_PRED_LOCAL    4, 232   # 0x4372
        PAND             P1, 2, 1   # 0x4376
        ADDI             R7, R3, -127   # 0x4378
        SHLI             R3, R7, 23   # 0x437c
        OR               R1, R3, R1, R0   # 0x4380
        LD_PRED_LOCAL    4, 228   # 0x4384
        POR              P1, 2, 1   # 0x4388
        ADDI_P           R0, 1, R0, 1   # 0x438a
        LD_PRED_LOCAL    2, 228   # 0x438e
        MOV_P            R0, 1, R10, R0, R0   # 0x4392
        MOVI48           R3, 1065353216   # 0x4396
        C_ADD            R1, R3   # 0x439c
        MOVI48           R3, 4294967169   # 0x439e
        SETP_LT_NP       P1, R0, R3, R7   # 0x43a4
        MOV_P            R0, 1, R1, R0, R0   # 0x43a8
        LD_LOCAL         R1, 172   # 0x43ac
        XOR              R1, R9, R1, R0   # 0x43b0
        MOVI             R3, 127   # 0x43b4
        SETP_LT_NP       P1, R0, R3, R2   # 0x43b8
        MOVI48           R12, 2139095040   # 0x43bc
        MOV_P            R6, 1, R12, R0, R0   # 0x43c2
        LD_LOCAL         R4, 12   # 0x43c6
        SETP_EQ_NP       P1, R0, R4, R12   # 0x43ca
        MOV_P            R6, 1, R10, R0, R0   # 0x43ce
        LD_LOCAL         R8, 20   # 0x43d2
        SETP_EQ_NPI      P2, R0, R8, 0   # 0x43d6
        MOV_P            R6, 2, R10, R0, R0   # 0x43da
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x43de
        MOV_P            R6, 2, R12, R0, R0   # 0x43e2
        MOVI48           R2, 2147483648   # 0x43e6
        C_AND            R1, R2   # 0x43ec
        MOVI48           R9, 2147483648   # 0x43ee
        SETP_EQ_NP       P2, R0, R8, R12   # 0x43f4
        MOV_P            R6, 2, R12, R0, R0   # 0x43f8
        OR               R1, R6, R1, R0   # 0x43fc
        C_MOV            R2, R1   # 0x4400
        MOV_P            R2, 1, R11, R0, R0   # 0x4402
        MOV_P            R1, 2, R2, R0, R0   # 0x4406
        LD_LOCAL         R2, 176   # 0x440a
        XOR              R2, R5, R2, R0   # 0x440e
        SETP_LT_NP       P1, R0, R3, R7   # 0x4412
        MOV_P            R0, 1, R12, R0, R0   # 0x4416
        LD_LOCAL         R5, 16   # 0x441a
        SETP_EQ_NP       P1, R0, R5, R12   # 0x441e
        MOV_P            R0, 1, R10, R0, R0   # 0x4422
        LD_LOCAL         R6, 24   # 0x4426
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x442a
        MOV_P            R0, 2, R10, R0, R0   # 0x442e
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x4432
        MOV_P            R0, 2, R12, R0, R0   # 0x4436
        C_AND            R2, R9   # 0x443a
        SETP_EQ_NP       P2, R0, R6, R12   # 0x443c
        MOV_P            R0, 2, R12, R0, R0   # 0x4440
        OR               R10, R0, R2, R0   # 0x4444
        C_MOV            R0, R10   # 0x4448
        MOV_P            R0, 1, R11, R0, R0   # 0x444a
        MOV_P            R10, 2, R0, R0, R0   # 0x444e
        OR               R0, R8, R4, R0   # 0x4452
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x4456
        MOV_P            R1, 1, R11, R0, R0   # 0x445a
        OR               R0, R6, R5, R0   # 0x445e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x4462
        MOV_P            R10, 1, R11, R0, R0   # 0x4466
        SETP_LT_U_NP     P1, R0, R12, R4   # 0x446a
        MOV_P            R1, 1, R11, R0, R0   # 0x446e
        SETP_LT_U_NP     P1, R0, R12, R5   # 0x4472
        MOV_P            R10, 1, R11, R0, R0   # 0x4476
        SETP_LT_U_NP     P1, R0, R12, R8   # 0x447a
        MOV_P            R1, 1, R11, R0, R0   # 0x447e
        SETP_LT_U_NP     P1, R0, R12, R6   # 0x4482
        MOV_P            R10, 1, R11, R0, R0   # 0x4486
        C_FADD           R10, R10   # 0x448a
        MOVI48           R0, 3212836864   # 0x448c
        C_FADD           R10, R0   # 0x4492
        C_FADD           R1, R1   # 0x4494
        MOVI48           R2, 1065353216   # 0x4496
        FSUB             R14, R2, R1, R0   # 0x449c
        MOVI48           R0, 1056964608   # 0x44a0
        C_FMUL           R14, R0   # 0x44a6
        C_FMUL           R10, R0   # 0x44a8
        MOVI48           R6, 1056964608   # 0x44aa
        C_MOV            R0, R10   # 0x44b0
        C_FMUL           R0, R0   # 0x44b2
        FFMA_F0          R1, R14, R14, R0   # 0x44b4
        C_FADD           R1, R2   # 0x44b8
        C_MOV            R0, R1   # 0x44ba
        C_FMUL           R0, R13   # 0x44bc
        MOVI48           R8, 8388608   # 0x44be
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x44c4
        C_MOV            R2, R1   # 0x44c8
        MOV_P            R2, 1, R0, R0, R0   # 0x44ca
        MOVI             R0, 0   # 0x44ce
        MOVI             R3, 24   # 0x44d2
        MOV_P            R0, 1, R3, R0, R0   # 0x44d6
        SHRI             R3, R2, 23   # 0x44da
        SUB              R0, R3, R0, R0   # 0x44de
        MOVI48           R7, 8388607   # 0x44e2
        C_AND            R2, R7   # 0x44e8
        ADDI             R0, R0, -127   # 0x44ea
        ANDI             R3, R0, 1   # 0x44ee
        SHLI             R3, R3, 23   # 0x44f2
        OR               R2, R3, R2, R0   # 0x44f6
        MOVI48           R3, 1065353216   # 0x44fa
        C_ADD            R2, R3   # 0x4500
        RSQRT_F32        R3, R2, R0, R0   # 0x4502
        C_MOV            R4, R2   # 0x4506
        C_FMUL           R4, R3   # 0x4508
        C_FMUL           R3, R6   # 0x450a
        FNEG_F0          R5, R4, R0, R0   # 0x450c
        FFMA_F0          R5, R5, R3, R6   # 0x4510
        MOVI48           R9, 1056964608   # 0x4514
        FFMA_ACC_F0      R4, R4, R5   # 0x451a
        FNEG_F0          R6, R4, R0, R0   # 0x451c
        FFMA_ACC_F0      R2, R6, R4   # 0x4520
        FFMA_ACC_F0      R3, R3, R5   # 0x4522
        FFMA_F0          R2, R2, R3, R4   # 0x4524
        ANDI             R0, R0, 1022   # 0x4528
        SHLI             R0, R0, 22   # 0x452c
        ADD              R0, R2, R0, R0   # 0x4530
        SETP_EQ_NP       P1, R0, R1, R12   # 0x4534
        MOV_P            R0, 1, R1, R0, R0   # 0x4538
        AND              R2, R1, R11, R0   # 0x453c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4540
        MOV_P            R0, 1, R1, R0, R0   # 0x4544
        SETP_LT_NPI      P1, R0, R1, 0   # 0x4548
        C_MOV            R1, R0   # 0x454c
        MOV_P            R1, 1, R11, R0, R0   # 0x454e
        SETP_NE_NPI      P1, R0, R2, 0   # 0x4552
        MOV_P            R0, 1, R1, R0, R0   # 0x4556
        SETP_LT_U_NP     P1, R0, R12, R2   # 0x455a
        MOV_P            R0, 1, R11, R0, R0   # 0x455e
        AND              R1, R0, R11, R0   # 0x4562
        C_MOV            R2, R1   # 0x4566
        C_FMUL           R2, R13   # 0x4568
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x456a
        ST_PRED_LOCAL    2, 228   # 0x456e
        C_MOV            R3, R1   # 0x4572
        MOV_P            R3, 1, R2, R0, R0   # 0x4574
        AND              R2, R3, R7, R0   # 0x4578
        MOVI48           R4, 1065353216   # 0x457c
        OR               R4, R2, R4, R0   # 0x4582
        RCP_F32          R5, R4, R0, R0   # 0x4586
        FNEG_F0          R2, R4, R0, R0   # 0x458a
        MOVI48           R8, 1065353216   # 0x458e
        FFMA_F0          R6, R2, R5, R8   # 0x4594
        FFMA_ACC_F0      R5, R5, R6   # 0x4598
        FFMA_F0          R6, R2, R5, R8   # 0x459a
        FFMA_ACC_F0      R5, R5, R6   # 0x459e
        FFMA_F0          R6, R2, R5, R8   # 0x45a0
        FFMA_ACC_F0      R5, R6, R5   # 0x45a4
        ADDI             R6, R5, -1   # 0x45a6
        FSUB             R7, R5, R6, R0   # 0x45aa
        C_FMUL           R7, R9   # 0x45ae
        FFMA_ACC_F0      R8, R2, R5   # 0x45b0
        FFMA_F0          R4, R4, R7, R8   # 0x45b2
        ANDI             R7, R5, 1   # 0x45b6
        SETP_NE_NPI      P2, R0, R7, 0   # 0x45ba
        C_MOV            R7, R5   # 0x45be
        MOV_P            R7, 2, R6, R0, R0   # 0x45c0
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x45c4
        C_MOV            R9, R5   # 0x45c8
        MOV_P            R9, 1, R7, R0, R0   # 0x45ca
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x45ce
        MOV_P            R9, 1, R6, R0, R0   # 0x45d2
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x45d6
        C_MOV            R4, R5   # 0x45da
        MOV_P            R4, 1, R9, R0, R0   # 0x45dc
        ADDI             R6, R5, 1   # 0x45e0
        FSUB             R5, R6, R5, R0   # 0x45e4
        MOVI48           R7, 1056964608   # 0x45e8
        C_FMUL           R5, R7   # 0x45ee
        C_MOV            R7, R4   # 0x45f0
        MOV_P            R7, 2, R6, R0, R0   # 0x45f2
        FFMA_F0          R5, R2, R5, R8   # 0x45f6
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x45fa
        C_MOV            R9, R4   # 0x45fe
        MOV_P            R9, 1, R7, R0, R0   # 0x4600
        MOVI             R7, 0   # 0x4604
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x4608
        MOV_P            R9, 1, R6, R0, R0   # 0x460c
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x4610
        MOV_P            R4, 1, R9, R0, R0   # 0x4614
        SHRI             R3, R3, 23   # 0x4618
        MOVI             R5, 0   # 0x461c
        MOVI             R6, 24   # 0x4620
        LD_PRED_LOCAL    2, 228   # 0x4624
        MOV_P            R5, 1, R6, R0, R0   # 0x4628
        SUB              R3, R5, R3, R0   # 0x462c
        SHRI             R5, R4, 23   # 0x4630
        C_ADD            R5, R3   # 0x4634
        MOVI48           R3, 4294967170   # 0x4636
        C_SUB            R3, R5   # 0x463c
        SETP_LT_NP       P1, R0, R6, R3   # 0x463e
        ST_PRED_LOCAL    2, 228   # 0x4642
        MOVI             R6, 24   # 0x4646
        MOV_P            R3, 1, R6, R0, R0   # 0x464a
        ADDI             R6, R3, -1   # 0x464e
        MOVI             R7, 1   # 0x4652
        SHL              R6, R7, R6, R0   # 0x4656
        C_SHL            R7, R3   # 0x465a
        MOVI48           R8, 8388607   # 0x465c
        AND              R8, R4, R8, R0   # 0x4662
        MOVI48           R9, 8388608   # 0x4666
        OR               R9, R8, R9, R0   # 0x466c
        SHR              R3, R9, R3, R0   # 0x4670
        ADDI             R7, R7, -1   # 0x4674
        AND              R7, R9, R7, R0   # 0x4678
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x467c
        ST_PRED_LOCAL    2, 232   # 0x4680
        SETP_EQ_NP       P1, R0, R7, R6   # 0x4684
        ST_PRED_LOCAL    2, 236   # 0x4688
        SHLI             R6, R5, 23   # 0x468c
        C_OR             R6, R8   # 0x4690
        MOVI48           R8, 1065353216   # 0x4692
        MOVI48           R7, 1065353216   # 0x4698
        ST_LOCAL         R7, 156   # 0x469e
        FFMA_F0          R2, R2, R4, R7   # 0x46a2
        ANDI             R4, R3, 1   # 0x46a6
        SETP_NE_NPI      P1, R0, R4, 0   # 0x46aa
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x46ae
        PAND             P1, 2, 1   # 0x46b2
        MOVI             R4, 0   # 0x46b4
        SETP_LT_F_NP     P2, R0, R4, R2   # 0x46b8
        POR              P1, 2, 1   # 0x46bc
        LD_PRED_LOCAL    4, 232   # 0x46be
        PAND             P1, 2, 1   # 0x46c2
        ADD              R2, R6, R8, R0   # 0x46c4
        LD_PRED_LOCAL    4, 228   # 0x46c8
        POR              P1, 2, 1   # 0x46cc
        ADDI_P           R3, 1, R3, 1   # 0x46ce
        LD_PRED_LOCAL    2, 228   # 0x46d2
        MOV_P            R3, 1, R4, R0, R0   # 0x46d6
        MOVI             R6, 0   # 0x46da
        MOVI48           R4, 4294967169   # 0x46de
        SETP_LT_NP       P1, R0, R4, R5   # 0x46e4
        MOV_P            R3, 1, R2, R0, R0   # 0x46e8
        MOVI             R2, 127   # 0x46ec
        SETP_LT_NP       P1, R0, R2, R5   # 0x46f0
        MOV_P            R3, 1, R12, R0, R0   # 0x46f4
        SETP_EQ_NP       P1, R0, R1, R12   # 0x46f8
        MOV_P            R3, 1, R6, R0, R0   # 0x46fc
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4700
        MOV_P            R3, 1, R12, R0, R0   # 0x4704
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x4708
        MOVI48           R1, 2147483648   # 0x470c
        C_AND            R0, R1   # 0x4712
        OR               R0, R3, R0, R0   # 0x4714
        MOV_P            R0, 1, R11, R0, R0   # 0x4718
        MOVI48           R1, 1080452710   # 0x471c
        ST_LOCAL         R1, 28   # 0x4722
        C_FMUL           R14, R0   # 0x4726
        ST_LOCAL         R14, 16   # 0x4728
        C_FMUL           R10, R0   # 0x472c
        ST_LOCAL         R10, 20   # 0x472e
        FNEG_F0          R4, R0, R0, R0   # 0x4732
        MOVI             R0, 0   # 0x4736
        ST_LOCAL         R0, 124   # 0x473a
        ST_LOCAL         R0, 128   # 0x473e
        ST_LOCAL         R0, 132   # 0x4742
        ST_LOCAL         R0, 32   # 0x4746
        ST_LOCAL         R0, 36   # 0x474a
        MOVI48           R0, 1065353216   # 0x474e
        ST_LOCAL         R0, 160   # 0x4754
        ST_LOCAL         R0, 164   # 0x4758
        MOVI             R0, 0   # 0x475c
        ST_LOCAL         R0, 120   # 0x4760
L4764:  ST_LOCAL         R4, 24   # 0x4764
        FABS_F0          R1, R4, R0, R0   # 0x4768
        C_FMUL           R1, R13   # 0x476c
        AND              R2, R4, R11, R0   # 0x476e
        ST_LOCAL         R2, 96   # 0x4772
        MOVI48           R0, 8388608   # 0x4776
        SETP_LT_U_NP     P1, R0, R2, R0   # 0x477c
        ST_PRED_LOCAL    2, 232   # 0x4780
        ST_LOCAL         R1, 136   # 0x4784
        MOV_P            R2, 1, R1, R0, R0   # 0x4788
        ST_LOCAL         R2, 48   # 0x478c
        MOVI48           R1, 8388607   # 0x4790
        AND              R0, R2, R1, R0   # 0x4796
        C_OR             R0, R8   # 0x479a
        RCP_F32          R2, R0, R0, R0   # 0x479c
        FNEG_F0          R5, R0, R0, R0   # 0x47a0
        FFMA_F0          R3, R5, R2, R8   # 0x47a4
        FFMA_ACC_F0      R2, R2, R3   # 0x47a8
        FFMA_F0          R3, R5, R2, R8   # 0x47aa
        FFMA_ACC_F0      R2, R2, R3   # 0x47ae
        FFMA_F0          R3, R5, R2, R8   # 0x47b0
        FFMA_F0          R3, R3, R2, R2   # 0x47b4
        ADDI             R4, R3, -1   # 0x47b8
        FSUB             R6, R3, R4, R0   # 0x47bc
        MOVI48           R2, 1056964608   # 0x47c0
        C_FMUL           R6, R2   # 0x47c6
        MOVI48           R9, 1056964608   # 0x47c8
        FFMA_F0          R2, R5, R3, R8   # 0x47ce
        FFMA_F0          R0, R0, R6, R2   # 0x47d2
        ANDI             R6, R3, 1   # 0x47d6
        SETP_NE_NPI      P1, R0, R6, 0   # 0x47da
        C_MOV            R6, R3   # 0x47de
        MOV_P            R6, 1, R4, R0, R0   # 0x47e0
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x47e4
        C_MOV            R7, R3   # 0x47e8
        MOV_P            R7, 2, R6, R0, R0   # 0x47ea
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x47ee
        MOV_P            R7, 2, R4, R0, R0   # 0x47f2
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x47f6
        C_MOV            R6, R3   # 0x47fa
        MOV_P            R6, 2, R7, R0, R0   # 0x47fc
        ADDI             R0, R3, 1   # 0x4800
        FSUB             R3, R0, R3, R0   # 0x4804
        C_MOV            R4, R6   # 0x4808
        MOV_P            R4, 1, R0, R0, R0   # 0x480a
        C_FMUL           R3, R9   # 0x480e
        MOVI48           R12, 1056964608   # 0x4810
        FFMA_F0          R3, R5, R3, R2   # 0x4816
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x481a
        C_MOV            R7, R6   # 0x481e
        MOV_P            R7, 1, R4, R0, R0   # 0x4820
        MOVI             R4, 0   # 0x4824
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x4828
        MOV_P            R7, 1, R0, R0, R0   # 0x482c
        LD_LOCAL         R0, 20   # 0x4830
        ST_LOCAL         R0, 20   # 0x4834
        FABS_F0          R3, R0, R0, R0   # 0x4838
        C_FMUL           R3, R13   # 0x483c
        AND              R4, R0, R11, R0   # 0x483e
        ST_LOCAL         R4, 104   # 0x4842
        MOVI48           R14, 8388608   # 0x4846
        SETP_LT_U_NP     P1, R0, R4, R14   # 0x484c
        ST_PRED_LOCAL    2, 228   # 0x4850
        ST_LOCAL         R3, 144   # 0x4854
        MOV_P            R4, 1, R3, R0, R0   # 0x4858
        ST_LOCAL         R4, 40   # 0x485c
        AND              R0, R4, R1, R0   # 0x4860
        MOVI48           R3, 1065353216   # 0x4864
        OR               R8, R0, R3, R0   # 0x486a
        RCP_F32          R3, R8, R0, R0   # 0x486e
        FNEG_F0          R10, R8, R0, R0   # 0x4872
        ST_LOCAL         R10, 12   # 0x4876
        MOVI48           R0, 1065353216   # 0x487a
        FFMA_F0          R9, R10, R3, R0   # 0x4880
        FFMA_ACC_F0      R3, R3, R9   # 0x4884
        FFMA_F0          R9, R10, R3, R0   # 0x4886
        FFMA_ACC_F0      R3, R3, R9   # 0x488a
        FFMA_F0          R9, R10, R3, R0   # 0x488c
        FFMA_ACC_F0      R3, R9, R3   # 0x4890
        ADDI             R9, R3, -1   # 0x4892
        MOVI48           R0, 2147483647   # 0x4896
        FSUB             R11, R3, R9, R0   # 0x489c
        C_FMUL           R11, R12   # 0x48a0
        MOVI48           R4, 1065353216   # 0x48a2
        FFMA_F0          R10, R10, R3, R4   # 0x48a8
        FFMA_F0          R8, R8, R11, R10   # 0x48ac
        ANDI             R11, R3, 1   # 0x48b0
        SETP_NE_NPI      P1, R0, R11, 0   # 0x48b4
        ST_PRED_LOCAL    2, 240   # 0x48b8
        C_MOV            R12, R3   # 0x48bc
        MOV_P            R12, 1, R9, R0, R0   # 0x48be
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x48c2
        C_MOV            R11, R3   # 0x48c6
        MOV_P            R11, 1, R12, R0, R0   # 0x48c8
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x48cc
        MOV_P            R11, 1, R9, R0, R0   # 0x48d0
        LD_LOCAL         R8, 16   # 0x48d4
        ST_LOCAL         R8, 16   # 0x48d8
        FABS_F0          R4, R8, R0, R0   # 0x48dc
        C_FMUL           R4, R13   # 0x48e0
        AND              R9, R8, R0, R0   # 0x48e2
        ST_LOCAL         R9, 100   # 0x48e6
        SETP_LT_U_NP     P1, R0, R9, R14   # 0x48ea
        ST_PRED_LOCAL    2, 236   # 0x48ee
        ST_LOCAL         R4, 140   # 0x48f2
        MOV_P            R9, 1, R4, R0, R0   # 0x48f6
        AND              R8, R9, R1, R0   # 0x48fa
        MOVI48           R0, 1065353216   # 0x48fe
        OR               R14, R8, R0, R0   # 0x4904
        RCP_F32          R12, R14, R0, R0   # 0x4908
        FNEG_F0          R8, R14, R0, R0   # 0x490c
        FFMA_F0          R13, R8, R12, R0   # 0x4910
        FFMA_ACC_F0      R12, R12, R13   # 0x4914
        FFMA_F0          R13, R8, R12, R0   # 0x4916
        FFMA_ACC_F0      R12, R12, R13   # 0x491a
        FFMA_F0          R13, R8, R12, R0   # 0x491c
        FFMA_F0          R13, R13, R12, R12   # 0x4920
        ADDI             R1, R13, -1   # 0x4924
        FSUB             R0, R13, R1, R0   # 0x4928
        MOVI48           R4, 1056964608   # 0x492c
        C_FMUL           R0, R4   # 0x4932
        MOVI48           R4, 1065353216   # 0x4934
        FFMA_F0          R12, R8, R13, R4   # 0x493a
        FFMA_F0          R0, R14, R0, R12   # 0x493e
        ANDI             R14, R13, 1   # 0x4942
        SETP_NE_NPI      P2, R0, R14, 0   # 0x4946
        C_MOV            R14, R13   # 0x494a
        MOV_P            R14, 2, R1, R0, R0   # 0x494c
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x4950
        C_MOV            R4, R13   # 0x4954
        MOV_P            R4, 1, R14, R0, R0   # 0x4956
        MOVI48           R14, 8388607   # 0x495a
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4960
        MOV_P            R4, 1, R1, R0, R0   # 0x4964
        MOVI             R0, 0   # 0x4968
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x496c
        MOV_P            R6, 1, R7, R0, R0   # 0x4970
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x4974
        C_MOV            R7, R3   # 0x4978
        MOV_P            R7, 1, R11, R0, R0   # 0x497a
        ADDI             R0, R3, 1   # 0x497e
        FSUB             R1, R0, R3, R0   # 0x4982
        C_MOV            R2, R7   # 0x4986
        LD_PRED_LOCAL    2, 240   # 0x4988
        MOV_P            R2, 1, R0, R0, R0   # 0x498c
        MOVI48           R3, 1056964608   # 0x4990
        C_FMUL           R1, R3   # 0x4996
        LD_LOCAL         R3, 12   # 0x4998
        FFMA_F0          R1, R3, R1, R10   # 0x499c
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x49a0
        C_MOV            R3, R7   # 0x49a4
        MOV_P            R3, 1, R2, R0, R0   # 0x49a6
        MOVI             R2, 0   # 0x49aa
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x49ae
        MOV_P            R3, 1, R0, R0, R0   # 0x49b2
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x49b6
        C_MOV            R11, R13   # 0x49ba
        MOV_P            R11, 1, R4, R0, R0   # 0x49bc
        ADDI             R0, R13, 1   # 0x49c0
        FSUB             R1, R0, R13, R0   # 0x49c4
        MOVI48           R13, 1266679808   # 0x49c8
        MOVI48           R2, 1056964608   # 0x49ce
        C_FMUL           R1, R2   # 0x49d4
        C_MOV            R2, R11   # 0x49d6
        MOV_P            R2, 2, R0, R0, R0   # 0x49d8
        FFMA_F0          R1, R8, R1, R12   # 0x49dc
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x49e0
        C_MOV            R4, R11   # 0x49e4
        MOV_P            R4, 1, R2, R0, R0   # 0x49e6
        MOVI             R2, 0   # 0x49ea
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x49ee
        MOV_P            R4, 1, R0, R0, R0   # 0x49f2
        SETP_LT_F_NP     P1, R0, R2, R12   # 0x49f6
        MOV_P            R11, 1, R4, R0, R0   # 0x49fa
        SETP_LT_F_NP     P1, R0, R2, R10   # 0x49fe
        MOV_P            R7, 1, R3, R0, R0   # 0x4a02
        LD_LOCAL         R0, 48   # 0x4a06
        SHRI             R0, R0, 23   # 0x4a0a
        MOVI             R12, 0   # 0x4a0e
        MOVI             R1, 0   # 0x4a12
        MOVI             R3, 24   # 0x4a16
        LD_PRED_LOCAL    2, 232   # 0x4a1a
        MOV_P            R1, 1, R3, R0, R0   # 0x4a1e
        SUB              R0, R1, R0, R0   # 0x4a22
        SHRI             R1, R6, 23   # 0x4a26
        ADD              R2, R1, R0, R0   # 0x4a2a
        MOVI48           R0, 4294967170   # 0x4a2e
        C_SUB            R0, R2   # 0x4a34
        SETP_LT_NP       P1, R0, R3, R0   # 0x4a36
        ST_PRED_LOCAL    2, 232   # 0x4a3a
        MOV_P            R0, 1, R3, R0, R0   # 0x4a3e
        MOVI             R10, 1   # 0x4a42
        SHL              R3, R10, R0, R0   # 0x4a46
        ADDI             R3, R3, -1   # 0x4a4a
        MOVI48           R1, 1065353216   # 0x4a4e
        FFMA_F0          R4, R5, R6, R1   # 0x4a54
        C_AND            R6, R14   # 0x4a58
        MOVI48           R1, 8388608   # 0x4a5a
        OR               R5, R6, R1, R0   # 0x4a60
        AND              R3, R5, R3, R0   # 0x4a64
        C_SHR            R5, R0   # 0x4a68
        ADDI             R0, R0, -1   # 0x4a6a
        SHL              R0, R10, R0, R0   # 0x4a6e
        SETP_LT_U_NP     P1, R0, R0, R3   # 0x4a72
        ST_PRED_LOCAL    2, 240   # 0x4a76
        SETP_EQ_NP       P1, R0, R3, R0   # 0x4a7a
        ST_PRED_LOCAL    2, 244   # 0x4a7e
        ST_LOCAL         R2, 52   # 0x4a82
        SHLI             R0, R2, 23   # 0x4a86
        C_OR             R0, R6   # 0x4a8a
        ANDI             R3, R5, 1   # 0x4a8c
        SETP_NE_NPI      P1, R0, R3, 0   # 0x4a90
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4a94
        PAND             P1, 2, 1   # 0x4a98
        MOVI             R1, 0   # 0x4a9a
        SETP_LT_F_NP     P2, R0, R1, R4   # 0x4a9e
        POR              P1, 2, 1   # 0x4aa2
        LD_PRED_LOCAL    4, 240   # 0x4aa4
        PAND             P1, 2, 1   # 0x4aa8
        LD_PRED_LOCAL    4, 236   # 0x4aaa
        POR              P1, 2, 1   # 0x4aae
        ADDI_P           R5, 1, R5, 1   # 0x4ab0
        LD_PRED_LOCAL    2, 232   # 0x4ab4
        MOV_P            R5, 1, R12, R0, R0   # 0x4ab8
        MOVI48           R1, 1065353216   # 0x4abc
        C_ADD            R0, R1   # 0x4ac2
        MOVI48           R1, 4294967169   # 0x4ac4
        SETP_LT_NP       P1, R0, R1, R2   # 0x4aca
        MOV_P            R5, 1, R0, R0, R0   # 0x4ace
        SHRI             R0, R9, 23   # 0x4ad2
        MOVI             R3, 0   # 0x4ad6
        LD_PRED_LOCAL    2, 236   # 0x4ada
        MOVI             R1, 24   # 0x4ade
        MOV_P            R3, 1, R1, R0, R0   # 0x4ae2
        SUB              R0, R3, R0, R0   # 0x4ae6
        SHRI             R3, R11, 23   # 0x4aea
        ADD              R9, R3, R0, R0   # 0x4aee
        MOVI48           R0, 4294967170   # 0x4af2
        C_SUB            R0, R9   # 0x4af8
        SETP_LT_NP       P1, R0, R1, R0   # 0x4afa
        ST_PRED_LOCAL    2, 232   # 0x4afe
        MOV_P            R0, 1, R1, R0, R0   # 0x4b02
        MOVI             R2, 1   # 0x4b06
        SHL              R3, R2, R0, R0   # 0x4b0a
        ADDI             R3, R3, -1   # 0x4b0e
        MOVI48           R1, 1065353216   # 0x4b12
        FFMA_F0          R4, R8, R11, R1   # 0x4b18
        AND              R8, R11, R14, R0   # 0x4b1c
        MOVI48           R11, 8388608   # 0x4b20
        OR               R6, R8, R11, R0   # 0x4b26
        AND              R3, R6, R3, R0   # 0x4b2a
        C_SHR            R6, R0   # 0x4b2e
        ADDI             R0, R0, -1   # 0x4b30
        SHL              R0, R2, R0, R0   # 0x4b34
        SETP_LT_U_NP     P1, R0, R0, R3   # 0x4b38
        ST_PRED_LOCAL    2, 236   # 0x4b3c
        SETP_EQ_NP       P1, R0, R3, R0   # 0x4b40
        ST_PRED_LOCAL    2, 240   # 0x4b44
        SHLI             R0, R9, 23   # 0x4b48
        C_OR             R0, R8   # 0x4b4c
        ANDI             R3, R6, 1   # 0x4b4e
        SETP_NE_NPI      P1, R0, R3, 0   # 0x4b52
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4b56
        PAND             P1, 2, 1   # 0x4b5a
        MOVI             R1, 0   # 0x4b5c
        SETP_LT_F_NP     P2, R0, R1, R4   # 0x4b60
        POR              P1, 2, 1   # 0x4b64
        LD_PRED_LOCAL    4, 236   # 0x4b66
        PAND             P1, 2, 1   # 0x4b6a
        LD_PRED_LOCAL    4, 232   # 0x4b6c
        POR              P1, 2, 1   # 0x4b70
        ADDI_P           R6, 1, R6, 1   # 0x4b72
        LD_PRED_LOCAL    2, 232   # 0x4b76
        MOV_P            R6, 1, R12, R0, R0   # 0x4b7a
        MOVI48           R1, 1065353216   # 0x4b7e
        C_ADD            R0, R1   # 0x4b84
        MOVI48           R1, 4294967169   # 0x4b86
        SETP_LT_NP       P1, R0, R1, R9   # 0x4b8c
        MOV_P            R6, 1, R0, R0, R0   # 0x4b90
        LD_LOCAL         R0, 40   # 0x4b94
        SHRI             R0, R0, 23   # 0x4b98
        MOVI             R3, 0   # 0x4b9c
        LD_PRED_LOCAL    2, 228   # 0x4ba0
        MOVI             R1, 24   # 0x4ba4
        MOV_P            R3, 1, R1, R0, R0   # 0x4ba8
        SUB              R0, R3, R0, R0   # 0x4bac
        SHRI             R3, R7, 23   # 0x4bb0
        ADD              R4, R3, R0, R0   # 0x4bb4
        MOVI48           R0, 4294967170   # 0x4bb8
        C_SUB            R0, R4   # 0x4bbe
        SETP_LT_NP       P1, R0, R1, R0   # 0x4bc0
        ST_PRED_LOCAL    2, 228   # 0x4bc4
        MOV_P            R0, 1, R1, R0, R0   # 0x4bc8
        MOVI48           R1, 1065353216   # 0x4bcc
        LD_LOCAL         R2, 12   # 0x4bd2
        FFMA_F0          R8, R2, R7, R1   # 0x4bd6
        C_AND            R7, R14   # 0x4bda
        MOVI             R2, 1   # 0x4bdc
        SHL              R3, R2, R0, R0   # 0x4be0
        ADDI             R3, R3, -1   # 0x4be4
        OR               R10, R7, R11, R0   # 0x4be8
        AND              R11, R10, R3, R0   # 0x4bec
        SHR              R3, R10, R0, R0   # 0x4bf0
        ADDI             R0, R0, -1   # 0x4bf4
        MOVI             R1, 1   # 0x4bf8
        ST_LOCAL         R1, 48   # 0x4bfc
        SHL              R0, R2, R0, R0   # 0x4c00
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x4c04
        ST_PRED_LOCAL    2, 232   # 0x4c08
        SETP_EQ_NP       P1, R0, R11, R0   # 0x4c0c
        ST_PRED_LOCAL    2, 236   # 0x4c10
        MOVI48           R11, 8388608   # 0x4c14
        MOVI48           R10, 2147483647   # 0x4c1a
        SHLI             R0, R4, 23   # 0x4c20
        C_OR             R0, R7   # 0x4c24
        ANDI             R7, R3, 1   # 0x4c26
        SETP_NE_NPI      P1, R0, R7, 0   # 0x4c2a
        ST_PRED_LOCAL    2, 240   # 0x4c2e
        MOVI             R1, 0   # 0x4c32
        SETP_LT_F_NP     P1, R0, R1, R8   # 0x4c36
        ST_PRED_LOCAL    2, 244   # 0x4c3a
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x4c3e
        MOVI48           R8, 1065353216   # 0x4c42
        LD_PRED_LOCAL    4, 236   # 0x4c48
        PAND             P1, 1, 2   # 0x4c4c
        LD_PRED_LOCAL    4, 240   # 0x4c4e
        POR              P1, 2, 1   # 0x4c52
        LD_PRED_LOCAL    4, 232   # 0x4c54
        PAND             P1, 2, 1   # 0x4c58
        C_ADD            R0, R8   # 0x4c5a
        LD_PRED_LOCAL    4, 228   # 0x4c5c
        POR              P1, 2, 1   # 0x4c60
        ADDI_P           R3, 1, R3, 1   # 0x4c62
        LD_PRED_LOCAL    2, 228   # 0x4c66
        MOV_P            R3, 1, R12, R0, R0   # 0x4c6a
        MOVI48           R1, 4294967169   # 0x4c6e
        SETP_LT_NP       P1, R0, R1, R4   # 0x4c74
        MOVI             R7, 0   # 0x4c78
        MOV_P            R3, 1, R0, R0, R0   # 0x4c7c
        MOVI             R1, 127   # 0x4c80
        LD_LOCAL         R0, 52   # 0x4c84
        SETP_LT_NP       P1, R0, R1, R0   # 0x4c88
        ST_PRED_LOCAL    2, 228   # 0x4c8c
        SETP_LT_NP       P2, R0, R1, R9   # 0x4c90
        SETP_LT_NP       P1, R0, R1, R4   # 0x4c94
        MOVI48           R1, 2139095040   # 0x4c98
        MOV_P            R3, 1, R1, R0, R0   # 0x4c9e
        MOV_P            R6, 2, R1, R0, R0   # 0x4ca2
        LD_LOCAL         R9, 100   # 0x4ca6
        SETP_EQ_NP       P1, R0, R9, R1   # 0x4caa
        MOV_P            R6, 1, R12, R0, R0   # 0x4cae
        LD_LOCAL         R4, 104   # 0x4cb2
        SETP_EQ_NP       P1, R0, R4, R1   # 0x4cb6
        MOV_P            R3, 1, R12, R0, R0   # 0x4cba
        LD_PRED_LOCAL    2, 228   # 0x4cbe
        MOV_P            R5, 1, R1, R0, R0   # 0x4cc2
        LD_LOCAL         R2, 96   # 0x4cc6
        SETP_EQ_NP       P1, R0, R2, R1   # 0x4cca
        MOV_P            R5, 1, R12, R0, R0   # 0x4cce
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4cd2
        MOV_P            R5, 1, R1, R0, R0   # 0x4cd6
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x4cda
        MOV_P            R3, 1, R1, R0, R0   # 0x4cde
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x4ce2
        C_MOV            R0, R9   # 0x4ce6
        MOV_P            R6, 1, R1, R0, R0   # 0x4ce8
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x4cec
        ST_PRED_LOCAL    2, 228   # 0x4cf0
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x4cf4
        SETP_LT_U_NP     P1, R0, R1, R2   # 0x4cf8
        MOVI48           R1, 2147483648   # 0x4cfc
        LD_LOCAL         R0, 24   # 0x4d02
        C_AND            R0, R1   # 0x4d06
        LD_LOCAL         R2, 20   # 0x4d08
        C_AND            R2, R1   # 0x4d0c
        LD_LOCAL         R4, 16   # 0x4d0e
        C_AND            R4, R1   # 0x4d12
        OR               R4, R6, R4, R0   # 0x4d14
        OR               R2, R3, R2, R0   # 0x4d18
        OR               R3, R5, R0, R0   # 0x4d1c
        MOV_P            R3, 1, R10, R0, R0   # 0x4d20
        MOV_P            R2, 2, R10, R0, R0   # 0x4d24
        LD_PRED_LOCAL    2, 228   # 0x4d28
        MOV_P            R4, 1, R10, R0, R0   # 0x4d2c
        MOVI48           R1, 4294967295   # 0x4d30
        MOVI48           R0, 4294967295   # 0x4d36
        ST_LOCAL         R0, 40   # 0x4d3c
        ST_GLOBAL        R1, R15, 96   # 0x4d40
        MOVI48           R0, 1900671690   # 0x4d44
        ST_LOCAL         R0, 12   # 0x4d4a
        LD_LOCAL         R0, 28   # 0x4d4e
        FNEG_F0          R0, R0, R0, R0   # 0x4d52
        ST_LOCAL         R3, 72   # 0x4d56
        C_FMUL           R3, R0   # 0x4d5a
        ST_LOCAL         R3, 76   # 0x4d5c
        LD_LOCAL         R0, 32   # 0x4d60
        FNEG_F0          R0, R0, R0, R0   # 0x4d64
        ST_LOCAL         R4, 64   # 0x4d68
        C_FMUL           R4, R0   # 0x4d6c
        ST_LOCAL         R4, 80   # 0x4d6e
        LD_LOCAL         R0, 36   # 0x4d72
        FNEG_F0          R0, R0, R0, R0   # 0x4d76
        ST_LOCAL         R2, 68   # 0x4d7a
        C_FMUL           R2, R0   # 0x4d7e
        ST_LOCAL         R2, 84   # 0x4d80
        C_BRA            L4dc6   # 0x4d84
L4d86:  SETP_LE_F_NP     P1, R0, R13, R12   # 0x4d86
        LD_LOCAL         R12, 56   # 0x4d8a
        LD_LOCAL         R0, 60   # 0x4d8e
        MOV_P            R12, 1, R0, R0, R0   # 0x4d92
L4d96:  MOVI48           R10, 2147483647   # 0x4d96
        MOVI48           R11, 8388608   # 0x4d9c
        MOVI48           R8, 1065353216   # 0x4da2
        LD_LOCAL         R0, 44   # 0x4da8
        C_ADDI           R0, 1   # 0x4dac
        ST_LOCAL         R0, 44   # 0x4dae
        SETP_NE_NPI      P1, R0, R12, -1   # 0x4db2
        MOVI48           R13, 1266679808   # 0x4db6
        MOVI48           R14, 8388607   # 0x4dbc
        BRA_PRED         5, L4f86   # 0x4dc2
L4dc6:  MOVI             R0, 32   # 0x4dc6
        C_SUB            R0, R12   # 0x4dca
        MOVI48           R1, 321332815   # 0x4dcc
        SHL              R0, R1, R0, R0   # 0x4dd2
        MOVI48           R4, 642665631   # 0x4dd6
        SHR              R2, R4, R12, R0   # 0x4ddc
        OR               R0, R2, R0, R0   # 0x4de0
        ADDI             R2, R12, -32   # 0x4de4
        SHR              R2, R1, R2, R0   # 0x4de8
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4dec
        MOV_P            R2, 1, R0, R0, R0   # 0x4df0
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4df4
        MOV_P            R2, 1, R4, R0, R0   # 0x4df8
        ANDI             R0, R2, 1   # 0x4dfc
        SETP_NE_NPI      P1, R0, R0, 0   # 0x4e00
        BRA_PRED         5, L4fa8   # 0x4e04
        MOVI             R0, 2   # 0x4e08
        LD_GLOBAL        R4, R0, 28   # 0x4e0c
        C_MOV            R0, R12   # 0x4e10
        C_SHLI           R0, 3   # 0x4e12
        ADDI             R0, R0, 2816   # 0x4e14
        LD_GLOBAL_IDX    R1, R4, R0, 0, 0   # 0x4e18
        ADDI             R0, R12, 1   # 0x4e1c
        ST_LOCAL         R0, 60   # 0x4e20
        MULI             R8, R0, 24   # 0x4e24
        ADDI             R0, R8, 3320   # 0x4e28
        LD_GLOBAL_IDX    R5, R4, R0, 0, 0   # 0x4e2c
        ADDI             R0, R8, 3332   # 0x4e30
        LD_GLOBAL_IDX    R7, R4, R0, 0, 0   # 0x4e34
        ST_LOCAL         R1, 56   # 0x4e38
        MULI             R12, R1, 24   # 0x4e3c
        ADDI             R0, R12, 3320   # 0x4e40
        LD_GLOBAL_IDX    R0, R4, R0, 0, 0   # 0x4e44
        ADDI             R3, R12, 3332   # 0x4e48
        LD_GLOBAL_IDX    R3, R4, R3, 0, 0   # 0x4e4c
        LD_LOCAL         R1, 68   # 0x4e50
        LD_LOCAL         R2, 84   # 0x4e54
        FFMA_F0          R3, R3, R1, R2   # 0x4e58
        ST_LOCAL         R3, 52   # 0x4e5c
        FFMA_F0          R3, R0, R1, R2   # 0x4e60
        FFMA_F0          R14, R7, R1, R2   # 0x4e64
        FFMA_F0          R13, R5, R1, R2   # 0x4e68
        ADDI             R5, R8, 3324   # 0x4e6c
        LD_GLOBAL_IDX    R5, R4, R5, 0, 0   # 0x4e70
        ADDI             R7, R8, 3336   # 0x4e74
        LD_GLOBAL_IDX    R7, R4, R7, 0, 0   # 0x4e78
        ADDI             R10, R12, 3324   # 0x4e7c
        LD_GLOBAL_IDX    R10, R4, R10, 0, 0   # 0x4e80
        ADDI             R11, R12, 3336   # 0x4e84
        LD_GLOBAL_IDX    R11, R4, R11, 0, 0   # 0x4e88
        LD_LOCAL         R2, 64   # 0x4e8c
        LD_LOCAL         R0, 80   # 0x4e90
        FFMA_F0          R11, R11, R2, R0   # 0x4e94
        FFMA_F0          R10, R10, R2, R0   # 0x4e98
        FFMA_F0          R1, R7, R2, R0   # 0x4e9c
        FFMA_F0          R7, R5, R2, R0   # 0x4ea0
        ADDI             R5, R12, 3340   # 0x4ea4
        ADDI             R12, R12, 3328   # 0x4ea8
        LD_GLOBAL_IDX    R12, R4, R12, 0, 0   # 0x4eac
        LD_GLOBAL_IDX    R6, R4, R5, 0, 0   # 0x4eb0
        ADDI             R5, R8, 3328   # 0x4eb4
        LD_GLOBAL_IDX    R5, R4, R5, 0, 0   # 0x4eb8
        ADDI             R8, R8, 3340   # 0x4ebc
        LD_GLOBAL_IDX    R4, R4, R8, 0, 0   # 0x4ec0
        LD_LOCAL         R9, 72   # 0x4ec4
        LD_LOCAL         R0, 76   # 0x4ec8
        FFMA_F0          R2, R4, R9, R0   # 0x4ecc
        FFMA_F0          R5, R5, R9, R0   # 0x4ed0
        FFMA_F0          R8, R6, R9, R0   # 0x4ed4
        FFMA_F0          R4, R12, R9, R0   # 0x4ed8
        C_MOV            R6, R7   # 0x4edc
        C_FMAX           R6, R1   # 0x4ede
        C_MOV            R12, R13   # 0x4ee0
        C_FMAX           R12, R14   # 0x4ee2
        C_FMIN           R12, R6   # 0x4ee4
        C_FMIN           R7, R1   # 0x4ee6
        C_FMIN           R13, R14   # 0x4ee8
        C_MOV            R1, R10   # 0x4eea
        C_FMAX           R1, R11   # 0x4eec
        C_MOV            R14, R3   # 0x4eee
        LD_LOCAL         R0, 52   # 0x4ef0
        C_FMAX           R14, R0   # 0x4ef4
        C_FMIN           R14, R1   # 0x4ef6
        C_MOV            R1, R5   # 0x4ef8
        C_FMAX           R1, R2   # 0x4efa
        LD_LOCAL         R6, 12   # 0x4efc
        C_FMIN           R1, R6   # 0x4f00
        C_FMIN           R12, R1   # 0x4f02
        C_FMAX           R13, R7   # 0x4f04
        MOVI             R7, 0   # 0x4f06
        C_FMIN           R5, R2   # 0x4f0a
        C_FMAX           R5, R7   # 0x4f0c
        C_FMAX           R13, R5   # 0x4f0e
        C_FMIN           R10, R11   # 0x4f10
        C_FMIN           R3, R0   # 0x4f12
        C_MOV            R1, R4   # 0x4f14
        C_FMAX           R1, R8   # 0x4f16
        C_FMIN           R1, R6   # 0x4f18
        SETP_LE_F_NP     P1, R0, R13, R12   # 0x4f1a
        PXOR             P1, 1, 0   # 0x4f1e
        C_FMIN           R14, R1   # 0x4f20
        C_FMAX           R3, R10   # 0x4f22
        C_FMIN           R4, R8   # 0x4f24
        C_FMAX           R4, R7   # 0x4f26
        C_FMAX           R3, R4   # 0x4f28
        BRA_PRED         1, L4f60   # 0x4f2a
        SETP_LE_F_NP     P1, R0, R3, R14   # 0x4f2e
        PXOR             P1, 1, 0   # 0x4f32
        BRA_PRED         1, L4f60   # 0x4f34
        SETP_LT_F_NP     P1, R0, R3, R13   # 0x4f38
        LD_LOCAL         R0, 60   # 0x4f3c
        C_MOV            R12, R0   # 0x4f40
        LD_LOCAL         R1, 56   # 0x4f42
        MOV_P            R12, 1, R1, R0, R0   # 0x4f46
        MOV_P            R1, 1, R0, R0, R0   # 0x4f4a
        LD_LOCAL         R0, 48   # 0x4f4e
        ST_GLOBAL_IDX    R1, R15, R0, 1, 96   # 0x4f52
        C_ADDI           R0, 1   # 0x4f56
        ST_LOCAL         R0, 48   # 0x4f58
        BRA              L4d96   # 0x4f5c
L4f60:  SETP_LE_F_NP     P1, R0, R13, R12   # 0x4f60
        BRA_PRED         1, L4d86   # 0x4f64
        SETP_LE_F_NP     P1, R0, R3, R14   # 0x4f68
        PXOR             P1, 1, 0   # 0x4f6c
        BRA_PRED         5, L4d86   # 0x4f6e
        LD_LOCAL         R0, 48   # 0x4f72
        ADDI             R0, R0, -1   # 0x4f76
        ST_LOCAL         R0, 48   # 0x4f7a
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4f7e
        BRA              L4d96   # 0x4f82
L4f86:  MOVI48           R12, 4294967295   # 0x4f86
        C_BRA            L4fa8   # 0x4f8c
L4f8e:  LD_LOCAL         R0, 44   # 0x4f8e
        C_ADDI           R0, 1   # 0x4f92
        ST_LOCAL         R0, 44   # 0x4f94
        LD_LOCAL         R0, 48   # 0x4f98
        ADDI             R0, R0, -1   # 0x4f9c
        ST_LOCAL         R0, 48   # 0x4fa0
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4fa4
L4fa8:  SETP_EQ_NPI      P1, R0, R12, -1   # 0x4fa8
        BRA_PRED         1, L519a   # 0x4fac
        MOVI             R0, 32   # 0x4fb0
        C_SUB            R0, R12   # 0x4fb4
        MOVI48           R3, 321332815   # 0x4fb6
        SHL              R1, R3, R0, R0   # 0x4fbc
        MOVI48           R5, 642665631   # 0x4fc0
        SHR              R2, R5, R12, R0   # 0x4fc6
        OR               R1, R2, R1, R0   # 0x4fca
        ADDI             R2, R12, -32   # 0x4fce
        C_SHR            R3, R2   # 0x4fd2
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4fd4
        MOV_P            R3, 1, R1, R0, R0   # 0x4fd8
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4fdc
        MOV_P            R3, 1, R5, R0, R0   # 0x4fe0
        ANDI             R1, R3, 1   # 0x4fe4
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4fe8
        BRA_PRED         1, L51a0   # 0x4fec
        MOVI48           R3, 1826150832   # 0x4ff0
        SHL              R0, R3, R0, R0   # 0x4ff6
        MOVI48           R4, 3652301664   # 0x4ffa
        SHR              R1, R4, R12, R0   # 0x5000
        OR               R0, R1, R0, R0   # 0x5004
        SHR              R1, R3, R2, R0   # 0x5008
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x500c
        MOV_P            R1, 1, R0, R0, R0   # 0x5010
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x5014
        MOV_P            R1, 1, R4, R0, R0   # 0x5018
        MOVI             R0, 2   # 0x501c
        LD_GLOBAL        R2, R0, 28   # 0x5020
        C_SHLI           R12, 3   # 0x5024
        ADDI             R0, R12, 2820   # 0x5026
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x502a
        ADDI             R3, R12, 2816   # 0x502e
        LD_GLOBAL_IDX    R9, R2, R3, 0, 0   # 0x5032
        C_ANDI           R1, 1   # 0x5036
        SETP_NE_NPI      P1, R0, R1, 0   # 0x5038
        BRA_PRED         5, L4f8e   # 0x503c
        ADD              R2, R9, R0, R0   # 0x5040
        C_BRA            L5050   # 0x5044
L5046:  C_ADDI           R9, 1   # 0x5046
        SETP_LT_NP       P1, R0, R9, R2   # 0x5048
        BRA_PRED         5, L4f8e   # 0x504c
L5050:  MULI             R0, R9, 40   # 0x5050
        MOVI             R1, 2   # 0x5054
        LD_GLOBAL        R1, R1, 28   # 0x5058
        LD_GLOBAL_IDX    R3, R1, R0, 0, 4   # 0x505c
        LD_LOCAL         R4, 32   # 0x5060
        FSUB             R3, R4, R3, R0   # 0x5064
        LD_GLOBAL_IDX    R4, R1, R0, 0, 0   # 0x5068
        LD_LOCAL         R5, 36   # 0x506c
        FSUB             R4, R5, R4, R0   # 0x5070
        LD_LOCAL         R5, 20   # 0x5074
        C_FMUL           R5, R4   # 0x5078
        LD_LOCAL         R6, 16   # 0x507a
        FFMA_ACC_F0      R5, R3, R6   # 0x507e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 8   # 0x5080
        LD_LOCAL         R12, 28   # 0x5084
        FSUB             R6, R12, R6, R0   # 0x5088
        LD_LOCAL         R12, 24   # 0x508c
        FFMA_F0          R12, R6, R12, R5   # 0x5090
        C_FMUL           R4, R4   # 0x5094
        FFMA_F0          R3, R3, R3, R4   # 0x5096
        FFMA_ACC_F0      R3, R6, R6   # 0x509a
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x509c
        FNEG_F0          R1, R0, R0, R0   # 0x50a0
        FFMA_F0          R0, R0, R1, R3   # 0x50a4
        FNEG_F0          R0, R0, R0, R0   # 0x50a8
        FFMA_ACC_F0      R0, R12, R12   # 0x50ac
        SETP_LT_F_NP     P1, R0, R7, R0   # 0x50ae
        PXOR             P1, 1, 0   # 0x50b2
        BRA_PRED         1, L5046   # 0x50b4
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x50b8
        MOVI             R1, 0   # 0x50bc
        MOVI             R3, 24   # 0x50c0
        MOV_P            R1, 1, R3, R0, R0   # 0x50c4
        C_MOV            R3, R0   # 0x50c8
        C_FMUL           R3, R13   # 0x50ca
        C_MOV            R4, R0   # 0x50cc
        MOV_P            R4, 1, R3, R0, R0   # 0x50ce
        AND              R3, R4, R14, R0   # 0x50d2
        SHRI             R4, R4, 23   # 0x50d6
        SUB              R1, R4, R1, R0   # 0x50da
        ADDI             R1, R1, -127   # 0x50de
        ANDI             R4, R1, 1   # 0x50e2
        SHLI             R4, R4, 23   # 0x50e6
        OR               R3, R4, R3, R0   # 0x50ea
        C_ADD            R3, R8   # 0x50ee
        RSQRT_F32        R4, R3, R0, R0   # 0x50f0
        C_MOV            R5, R3   # 0x50f4
        C_FMUL           R5, R4   # 0x50f6
        MOVI48           R7, 1056964608   # 0x50f8
        C_FMUL           R4, R7   # 0x50fe
        FNEG_F0          R6, R5, R0, R0   # 0x5100
        FFMA_F0          R6, R6, R4, R7   # 0x5104
        FFMA_ACC_F0      R5, R5, R6   # 0x5108
        FNEG_F0          R7, R5, R0, R0   # 0x510a
        FFMA_ACC_F0      R3, R7, R5   # 0x510e
        MOVI             R7, 0   # 0x5110
        FFMA_ACC_F0      R4, R4, R6   # 0x5114
        FFMA_F0          R3, R3, R4, R5   # 0x5116
        ANDI             R1, R1, 1022   # 0x511a
        SHLI             R1, R1, 22   # 0x511e
        ADD              R1, R3, R1, R0   # 0x5122
        MOVI48           R5, 2139095040   # 0x5126
        SETP_EQ_NP       P1, R0, R0, R5   # 0x512c
        MOV_P            R1, 1, R0, R0, R0   # 0x5130
        AND              R3, R0, R10, R0   # 0x5134
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x5138
        MOV_P            R1, 1, R0, R0, R0   # 0x513c
        SETP_LT_NPI      P1, R0, R0, 0   # 0x5140
        C_MOV            R0, R1   # 0x5144
        MOV_P            R0, 1, R10, R0, R0   # 0x5146
        SETP_NE_NPI      P1, R0, R3, 0   # 0x514a
        MOV_P            R1, 1, R0, R0, R0   # 0x514e
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x5152
        MOV_P            R1, 1, R10, R0, R0   # 0x5156
        FNEG_F0          R0, R12, R0, R0   # 0x515a
        FSUB             R3, R1, R12, R0   # 0x515e
        FSUB             R0, R0, R1, R0   # 0x5162
        MOVI48           R4, 953267991   # 0x5166
        SETP_LE_F_NP     P1, R0, R0, R4   # 0x516c
        MOV_P            R0, 1, R3, R0, R0   # 0x5170
        SETP_LT_F_NP     P1, R0, R4, R0   # 0x5174
        LD_LOCAL         R3, 12   # 0x5178
        SETP_LT_F_NP     P2, R0, R0, R3   # 0x517c
        PAND             P1, 1, 2   # 0x5180
        LD_LOCAL         R1, 40   # 0x5182
        MOV_P            R1, 1, R9, R0, R0   # 0x5186
        ST_LOCAL         R1, 40   # 0x518a
        MOV_P            R3, 1, R0, R0, R0   # 0x518e
        ST_LOCAL         R3, 12   # 0x5192
        BRA              L5046   # 0x5196
L519a:  MOVI48           R12, 4294967295   # 0x519a
L51a0:  SETP_NE_NPI      P1, R0, R12, -1   # 0x51a0
        BRA_PRED         1, L4dc6   # 0x51a4
        LD_LOCAL         R0, 20   # 0x51a8
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x51ac
        PXOR             P1, 1, 0   # 0x51b0
        BRA_PRED         1, L541e   # 0x51b2
        MOVI48           R0, 3212836864   # 0x51b6
        LD_LOCAL         R1, 36   # 0x51bc
        FSUB             R2, R0, R1, R0   # 0x51c0
        ST_LOCAL         R2, 48   # 0x51c4
        LD_LOCAL         R12, 104   # 0x51c8
        SETP_LT_U_NP     P1, R0, R12, R11   # 0x51cc
        ST_PRED_LOCAL    2, 228   # 0x51d0
        C_MOV            R0, R12   # 0x51d4
        LD_LOCAL         R1, 144   # 0x51d6
        MOV_P            R0, 1, R1, R0, R0   # 0x51da
        MOVI48           R1, 8388607   # 0x51de
        AND              R1, R0, R1, R0   # 0x51e4
        MOVI48           R9, 8388607   # 0x51e8
        OR               R6, R1, R8, R0   # 0x51ee
        RCP_F32          R1, R6, R0, R0   # 0x51f2
        FNEG_F0          R4, R6, R0, R0   # 0x51f6
        FFMA_F0          R3, R4, R1, R8   # 0x51fa
        FFMA_ACC_F0      R1, R1, R3   # 0x51fe
        FABS_F0          R3, R2, R0, R0   # 0x5200
        C_FMUL           R3, R13   # 0x5204
        FFMA_F0          R5, R4, R1, R8   # 0x5206
        FFMA_F0          R7, R1, R5, R1   # 0x520a
        AND              R1, R2, R10, R0   # 0x520e
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x5212
        ST_PRED_LOCAL    2, 232   # 0x5216
        C_MOV            R5, R1   # 0x521a
        MOV_P            R5, 1, R3, R0, R0   # 0x521c
        AND              R3, R5, R9, R0   # 0x5220
        C_OR             R3, R8   # 0x5224
        C_MOV            R8, R3   # 0x5226
        C_FMUL           R8, R7   # 0x5228
        FFMA_F0          R9, R4, R8, R3   # 0x522a
        FFMA_ACC_F0      R8, R9, R7   # 0x522e
        ADDI             R7, R8, -1   # 0x5230
        FSUB             R9, R8, R7, R0   # 0x5234
        MOVI48           R2, 1056964608   # 0x5238
        C_FMUL           R9, R2   # 0x523e
        FFMA_F0          R10, R4, R8, R3   # 0x5240
        FFMA_F0          R6, R6, R9, R10   # 0x5244
        ANDI             R9, R8, 1   # 0x5248
        SETP_NE_NPI      P2, R0, R9, 0   # 0x524c
        C_MOV            R9, R8   # 0x5250
        MOV_P            R9, 2, R7, R0, R0   # 0x5252
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x5256
        C_MOV            R11, R8   # 0x525a
        MOV_P            R11, 1, R9, R0, R0   # 0x525c
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5260
        MOV_P            R11, 1, R7, R0, R0   # 0x5264
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x5268
        C_MOV            R7, R8   # 0x526c
        MOV_P            R7, 1, R11, R0, R0   # 0x526e
        ADDI             R6, R8, 1   # 0x5272
        FSUB             R8, R6, R8, R0   # 0x5276
        C_FMUL           R8, R2   # 0x527a
        C_MOV            R9, R7   # 0x527c
        MOV_P            R9, 2, R6, R0, R0   # 0x527e
        FFMA_F0          R8, R4, R8, R10   # 0x5282
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5286
        C_MOV            R11, R7   # 0x528a
        MOV_P            R11, 1, R9, R0, R0   # 0x528c
        MOVI             R14, 0   # 0x5290
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x5294
        MOV_P            R11, 1, R6, R0, R0   # 0x5298
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x529c
        MOV_P            R7, 1, R11, R0, R0   # 0x52a0
        MOVI48           R11, 2147483647   # 0x52a4
        SHRI             R6, R0, 23   # 0x52aa
        MOVI             R0, 0   # 0x52ae
        MOVI             R8, 0   # 0x52b2
        MOVI             R2, 24   # 0x52b6
        LD_PRED_LOCAL    2, 228   # 0x52ba
        MOV_P            R8, 1, R2, R0, R0   # 0x52be
        SUB              R6, R8, R6, R0   # 0x52c2
        SHRI             R5, R5, 23   # 0x52c6
        MOVI             R8, 0   # 0x52ca
        LD_PRED_LOCAL    2, 232   # 0x52ce
        MOV_P            R8, 1, R2, R0, R0   # 0x52d2
        C_SUB            R5, R8   # 0x52d6
        C_ADD            R5, R6   # 0x52d8
        SHRI             R6, R7, 23   # 0x52da
        ADD              R5, R6, R5, R0   # 0x52de
        MOVI             R9, 1   # 0x52e2
        SUB              R6, R9, R5, R0   # 0x52e6
        SETP_LT_NP       P1, R0, R2, R6   # 0x52ea
        ST_PRED_LOCAL    2, 228   # 0x52ee
        MOV_P            R6, 1, R2, R0, R0   # 0x52f2
        FFMA_F0          R4, R4, R7, R3   # 0x52f6
        MOVI48           R2, 8388607   # 0x52fa
        C_AND            R7, R2   # 0x5300
        ADDI             R3, R6, -1   # 0x5302
        SHL              R3, R9, R3, R0   # 0x5306
        SHL              R8, R9, R6, R0   # 0x530a
        ADDI             R8, R8, -1   # 0x530e
        MOVI48           R2, 8388608   # 0x5312
        OR               R9, R7, R2, R0   # 0x5318
        AND              R8, R9, R8, R0   # 0x531c
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x5320
        ST_PRED_LOCAL    2, 232   # 0x5324
        SETP_EQ_NP       P1, R0, R8, R3   # 0x5328
        ST_PRED_LOCAL    2, 236   # 0x532c
        MOVI48           R8, 1065353216   # 0x5330
        SHR              R3, R9, R6, R0   # 0x5336
        ANDI             R6, R3, 1   # 0x533a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x533e
        ST_PRED_LOCAL    2, 240   # 0x5342
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x5346
        ST_PRED_LOCAL    2, 244   # 0x534a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x534e
        LD_PRED_LOCAL    4, 236   # 0x5352
        PAND             P1, 1, 2   # 0x5356
        LD_PRED_LOCAL    4, 240   # 0x5358
        POR              P1, 2, 1   # 0x535c
        LD_PRED_LOCAL    4, 232   # 0x535e
        PAND             P1, 2, 1   # 0x5362
        ADDI             R4, R5, -127   # 0x5364
        SHLI             R5, R4, 23   # 0x5368
        C_OR             R5, R7   # 0x536c
        LD_PRED_LOCAL    4, 228   # 0x536e
        POR              P1, 2, 1   # 0x5372
        C_ADD            R5, R8   # 0x5374
        ADDI_P           R3, 1, R3, 1   # 0x5376
        LD_PRED_LOCAL    2, 228   # 0x537a
        MOV_P            R3, 1, R0, R0, R0   # 0x537e
        MOVI48           R2, 4294967169   # 0x5382
        SETP_LT_NP       P1, R0, R2, R4   # 0x5388
        MOV_P            R3, 1, R5, R0, R0   # 0x538c
        LD_LOCAL         R2, 20   # 0x5390
        LD_LOCAL         R5, 48   # 0x5394
        XOR              R2, R5, R2, R0   # 0x5398
        MOVI48           R5, 2147483648   # 0x539c
        C_AND            R2, R5   # 0x53a2
        MOVI             R5, 127   # 0x53a4
        SETP_LT_NP       P1, R0, R5, R4   # 0x53a8
        MOVI48           R5, 2139095040   # 0x53ac
        MOV_P            R3, 1, R5, R0, R0   # 0x53b2
        SETP_EQ_NP       P1, R0, R12, R5   # 0x53b6
        MOV_P            R3, 1, R0, R0, R0   # 0x53ba
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x53be
        MOV_P            R3, 2, R0, R0, R0   # 0x53c2
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x53c6
        MOV_P            R3, 2, R5, R0, R0   # 0x53ca
        SETP_EQ_NP       P2, R0, R1, R5   # 0x53ce
        MOV_P            R3, 2, R5, R0, R0   # 0x53d2
        OR               R2, R3, R2, R0   # 0x53d6
        C_MOV            R3, R2   # 0x53da
        MOV_P            R3, 1, R11, R0, R0   # 0x53dc
        MOV_P            R2, 2, R3, R0, R0   # 0x53e0
        OR               R3, R1, R12, R0   # 0x53e4
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x53e8
        ST_PRED_LOCAL    2, 228   # 0x53ec
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x53f0
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x53f4
        MOV_P            R2, 1, R11, R0, R0   # 0x53f8
        MOV_P            R2, 2, R11, R0, R0   # 0x53fc
        LD_PRED_LOCAL    2, 228   # 0x5400
        MOV_P            R2, 1, R11, R0, R0   # 0x5404
        MOVI48           R3, 4294967295   # 0x5408
        LD_LOCAL         R1, 12   # 0x540e
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x5412
        BRA_PRED         1, L567a   # 0x5416
        BRA              L5680   # 0x541a
L541e:  LD_LOCAL         R12, 104   # 0x541e
        SETP_LT_U_NP     P1, R0, R12, R11   # 0x5422
        ST_PRED_LOCAL    2, 228   # 0x5426
        C_MOV            R0, R12   # 0x542a
        LD_LOCAL         R1, 144   # 0x542c
        MOV_P            R0, 1, R1, R0, R0   # 0x5430
        MOVI48           R1, 8388607   # 0x5434
        AND              R1, R0, R1, R0   # 0x543a
        MOVI48           R9, 8388607   # 0x543e
        OR               R6, R1, R8, R0   # 0x5444
        RCP_F32          R1, R6, R0, R0   # 0x5448
        FNEG_F0          R4, R6, R0, R0   # 0x544c
        FFMA_F0          R2, R4, R1, R8   # 0x5450
        FFMA_ACC_F0      R1, R1, R2   # 0x5454
        LD_LOCAL         R2, 36   # 0x5456
        FSUB             R2, R8, R2, R0   # 0x545a
        ST_LOCAL         R2, 48   # 0x545e
        FABS_F0          R3, R2, R0, R0   # 0x5462
        C_FMUL           R3, R13   # 0x5466
        FFMA_F0          R5, R4, R1, R8   # 0x5468
        FFMA_F0          R7, R1, R5, R1   # 0x546c
        AND              R1, R2, R10, R0   # 0x5470
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x5474
        ST_PRED_LOCAL    2, 232   # 0x5478
        C_MOV            R5, R1   # 0x547c
        MOV_P            R5, 1, R3, R0, R0   # 0x547e
        AND              R3, R5, R9, R0   # 0x5482
        C_OR             R3, R8   # 0x5486
        C_MOV            R8, R3   # 0x5488
        C_FMUL           R8, R7   # 0x548a
        FFMA_F0          R9, R4, R8, R3   # 0x548c
        FFMA_ACC_F0      R8, R9, R7   # 0x5490
        ADDI             R7, R8, -1   # 0x5492
        FSUB             R9, R8, R7, R0   # 0x5496
        MOVI48           R2, 1056964608   # 0x549a
        C_FMUL           R9, R2   # 0x54a0
        FFMA_F0          R10, R4, R8, R3   # 0x54a2
        FFMA_F0          R6, R6, R9, R10   # 0x54a6
        ANDI             R9, R8, 1   # 0x54aa
        SETP_NE_NPI      P2, R0, R9, 0   # 0x54ae
        C_MOV            R9, R8   # 0x54b2
        MOV_P            R9, 2, R7, R0, R0   # 0x54b4
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x54b8
        C_MOV            R11, R8   # 0x54bc
        MOV_P            R11, 1, R9, R0, R0   # 0x54be
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x54c2
        MOV_P            R11, 1, R7, R0, R0   # 0x54c6
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x54ca
        C_MOV            R7, R8   # 0x54ce
        MOV_P            R7, 1, R11, R0, R0   # 0x54d0
        ADDI             R6, R8, 1   # 0x54d4
        FSUB             R8, R6, R8, R0   # 0x54d8
        C_FMUL           R8, R2   # 0x54dc
        C_MOV            R9, R7   # 0x54de
        MOV_P            R9, 2, R6, R0, R0   # 0x54e0
        FFMA_F0          R8, R4, R8, R10   # 0x54e4
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x54e8
        C_MOV            R11, R7   # 0x54ec
        MOV_P            R11, 1, R9, R0, R0   # 0x54ee
        MOVI             R14, 0   # 0x54f2
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x54f6
        MOV_P            R11, 1, R6, R0, R0   # 0x54fa
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x54fe
        MOV_P            R7, 1, R11, R0, R0   # 0x5502
        MOVI48           R11, 2147483647   # 0x5506
        SHRI             R0, R0, 23   # 0x550c
        MOVI             R6, 0   # 0x5510
        MOVI             R2, 24   # 0x5514
        LD_PRED_LOCAL    2, 228   # 0x5518
        MOV_P            R6, 1, R2, R0, R0   # 0x551c
        SUB              R0, R6, R0, R0   # 0x5520
        SHRI             R5, R5, 23   # 0x5524
        MOVI             R6, 0   # 0x5528
        LD_PRED_LOCAL    2, 232   # 0x552c
        MOV_P            R6, 1, R2, R0, R0   # 0x5530
        C_SUB            R5, R6   # 0x5534
        ADD              R0, R5, R0, R0   # 0x5536
        SHRI             R5, R7, 23   # 0x553a
        C_ADD            R5, R0   # 0x553e
        MOVI             R0, 1   # 0x5540
        SUB              R6, R0, R5, R0   # 0x5544
        SETP_LT_NP       P1, R0, R2, R6   # 0x5548
        ST_PRED_LOCAL    2, 228   # 0x554c
        MOV_P            R6, 1, R2, R0, R0   # 0x5550
        FFMA_F0          R4, R4, R7, R3   # 0x5554
        MOVI48           R2, 8388607   # 0x5558
        C_AND            R7, R2   # 0x555e
        ADDI             R3, R6, -1   # 0x5560
        SHL              R3, R0, R3, R0   # 0x5564
        SHL              R8, R0, R6, R0   # 0x5568
        ADDI             R8, R8, -1   # 0x556c
        MOVI48           R2, 8388608   # 0x5570
        OR               R9, R7, R2, R0   # 0x5576
        AND              R8, R9, R8, R0   # 0x557a
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x557e
        ST_PRED_LOCAL    2, 232   # 0x5582
        SETP_EQ_NP       P1, R0, R8, R3   # 0x5586
        ST_PRED_LOCAL    2, 236   # 0x558a
        MOVI48           R8, 1065353216   # 0x558e
        SHR              R3, R9, R6, R0   # 0x5594
        ANDI             R6, R3, 1   # 0x5598
        SETP_NE_NPI      P1, R0, R6, 0   # 0x559c
        ST_PRED_LOCAL    2, 240   # 0x55a0
        SETP_LT_F_NP     P1, R0, R14, R4   # 0x55a4
        ST_PRED_LOCAL    2, 244   # 0x55a8
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x55ac
        LD_PRED_LOCAL    4, 236   # 0x55b0
        PAND             P1, 1, 2   # 0x55b4
        LD_PRED_LOCAL    4, 240   # 0x55b6
        POR              P1, 2, 1   # 0x55ba
        LD_PRED_LOCAL    4, 232   # 0x55bc
        PAND             P1, 2, 1   # 0x55c0
        ADDI             R4, R5, -127   # 0x55c2
        SHLI             R5, R4, 23   # 0x55c6
        C_OR             R5, R7   # 0x55ca
        LD_PRED_LOCAL    4, 228   # 0x55cc
        POR              P1, 2, 1   # 0x55d0
        C_ADD            R5, R8   # 0x55d2
        ADDI_P           R3, 1, R3, 1   # 0x55d4
        LD_PRED_LOCAL    2, 228   # 0x55d8
        MOV_P            R3, 1, R14, R0, R0   # 0x55dc
        MOVI48           R2, 4294967169   # 0x55e0
        SETP_LT_NP       P1, R0, R2, R4   # 0x55e6
        MOV_P            R3, 1, R5, R0, R0   # 0x55ea
        MOVI             R2, 127   # 0x55ee
        SETP_LT_NP       P1, R0, R2, R4   # 0x55f2
        MOVI48           R5, 2139095040   # 0x55f6
        MOV_P            R3, 1, R5, R0, R0   # 0x55fc
        SETP_EQ_NP       P1, R0, R12, R5   # 0x5600
        MOV_P            R3, 1, R14, R0, R0   # 0x5604
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5608
        MOV_P            R3, 2, R14, R0, R0   # 0x560c
        LD_LOCAL         R2, 20   # 0x5610
        LD_LOCAL         R4, 48   # 0x5614
        XOR              R2, R4, R2, R0   # 0x5618
        MOVI48           R4, 2147483648   # 0x561c
        C_AND            R2, R4   # 0x5622
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5624
        MOV_P            R3, 2, R5, R0, R0   # 0x5628
        SETP_EQ_NP       P2, R0, R1, R5   # 0x562c
        MOV_P            R3, 2, R5, R0, R0   # 0x5630
        OR               R2, R3, R2, R0   # 0x5634
        C_MOV            R3, R2   # 0x5638
        MOV_P            R3, 1, R11, R0, R0   # 0x563a
        MOV_P            R2, 2, R3, R0, R0   # 0x563e
        OR               R3, R1, R12, R0   # 0x5642
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x5646
        ST_PRED_LOCAL    2, 228   # 0x564a
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x564e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x5652
        MOV_P            R2, 1, R11, R0, R0   # 0x5656
        MOV_P            R2, 2, R11, R0, R0   # 0x565a
        LD_PRED_LOCAL    2, 228   # 0x565e
        MOV_P            R2, 1, R11, R0, R0   # 0x5662
        LD_LOCAL         R1, 12   # 0x5666
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x566a
        PXOR             P1, 1, 0   # 0x566e
        MOVI48           R3, 4294967295   # 0x5670
        BRA_PRED         1, L5680   # 0x5676
L567a:  ST_LOCAL         R2, 12   # 0x567a
        C_MOV            R3, R0   # 0x567e
L5680:  ST_LOCAL         R3, 48   # 0x5680
        LD_LOCAL         R0, 16   # 0x5684
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5688
        PXOR             P1, 1, 0   # 0x568c
        BRA_PRED         1, L58fa   # 0x568e
        MOVI48           R0, 3212836864   # 0x5692
        LD_LOCAL         R1, 32   # 0x5698
        FSUB             R0, R0, R1, R0   # 0x569c
        MOVI48           R8, 8388608   # 0x56a0
        LD_LOCAL         R12, 100   # 0x56a6
        SETP_LT_U_NP     P1, R0, R12, R8   # 0x56aa
        ST_PRED_LOCAL    2, 228   # 0x56ae
        C_MOV            R3, R12   # 0x56b2
        LD_LOCAL         R1, 140   # 0x56b4
        MOV_P            R3, 1, R1, R0, R0   # 0x56b8
        MOVI48           R1, 8388607   # 0x56bc
        AND              R1, R3, R1, R0   # 0x56c2
        MOVI48           R10, 8388607   # 0x56c6
        MOVI48           R9, 1065353216   # 0x56cc
        OR               R6, R1, R9, R0   # 0x56d2
        RCP_F32          R1, R6, R0, R0   # 0x56d6
        FNEG_F0          R2, R6, R0, R0   # 0x56da
        FFMA_F0          R4, R2, R1, R9   # 0x56de
        FFMA_ACC_F0      R1, R1, R4   # 0x56e2
        FABS_F0          R4, R0, R0, R0   # 0x56e4
        C_FMUL           R4, R13   # 0x56e8
        FFMA_F0          R5, R2, R1, R9   # 0x56ea
        FFMA_F0          R7, R1, R5, R1   # 0x56ee
        AND              R1, R0, R11, R0   # 0x56f2
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x56f6
        ST_PRED_LOCAL    2, 232   # 0x56fa
        C_MOV            R5, R1   # 0x56fe
        MOV_P            R5, 1, R4, R0, R0   # 0x5700
        AND              R4, R5, R10, R0   # 0x5704
        C_OR             R4, R9   # 0x5708
        C_MOV            R8, R4   # 0x570a
        C_FMUL           R8, R7   # 0x570c
        FFMA_F0          R9, R2, R8, R4   # 0x570e
        FFMA_ACC_F0      R8, R9, R7   # 0x5712
        ADDI             R7, R8, -1   # 0x5714
        FSUB             R9, R8, R7, R0   # 0x5718
        MOVI48           R14, 1056964608   # 0x571c
        C_FMUL           R9, R14   # 0x5722
        FFMA_F0          R10, R2, R8, R4   # 0x5724
        FFMA_F0          R6, R6, R9, R10   # 0x5728
        ANDI             R9, R8, 1   # 0x572c
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5730
        C_MOV            R9, R8   # 0x5734
        MOV_P            R9, 2, R7, R0, R0   # 0x5736
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x573a
        C_MOV            R11, R8   # 0x573e
        MOV_P            R11, 1, R9, R0, R0   # 0x5740
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5744
        MOV_P            R11, 1, R7, R0, R0   # 0x5748
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x574c
        C_MOV            R7, R8   # 0x5750
        MOV_P            R7, 1, R11, R0, R0   # 0x5752
        ADDI             R6, R8, 1   # 0x5756
        FSUB             R8, R6, R8, R0   # 0x575a
        C_FMUL           R8, R14   # 0x575e
        C_MOV            R9, R7   # 0x5760
        MOV_P            R9, 2, R6, R0, R0   # 0x5762
        FFMA_F0          R8, R2, R8, R10   # 0x5766
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x576a
        C_MOV            R11, R7   # 0x576e
        MOV_P            R11, 1, R9, R0, R0   # 0x5770
        MOVI             R9, 0   # 0x5774
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x5778
        MOV_P            R11, 1, R6, R0, R0   # 0x577c
        SETP_LT_F_NP     P1, R0, R9, R10   # 0x5780
        MOV_P            R7, 1, R11, R0, R0   # 0x5784
        MOVI48           R11, 8388608   # 0x5788
        MOVI48           R10, 2147483647   # 0x578e
        SHRI             R3, R3, 23   # 0x5794
        MOVI             R6, 0   # 0x5798
        MOVI             R8, 24   # 0x579c
        LD_PRED_LOCAL    2, 228   # 0x57a0
        MOV_P            R6, 1, R8, R0, R0   # 0x57a4
        SUB              R3, R6, R3, R0   # 0x57a8
        SHRI             R5, R5, 23   # 0x57ac
        MOVI             R6, 0   # 0x57b0
        LD_PRED_LOCAL    2, 232   # 0x57b4
        MOV_P            R6, 1, R8, R0, R0   # 0x57b8
        C_SUB            R5, R6   # 0x57bc
        ADD              R3, R5, R3, R0   # 0x57be
        SHRI             R5, R7, 23   # 0x57c2
        ADD              R3, R5, R3, R0   # 0x57c6
        MOVI             R9, 1   # 0x57ca
        SUB              R5, R9, R3, R0   # 0x57ce
        SETP_LT_NP       P1, R0, R8, R5   # 0x57d2
        ST_PRED_LOCAL    2, 228   # 0x57d6
        MOV_P            R5, 1, R8, R0, R0   # 0x57da
        FFMA_ACC_F0      R4, R2, R7   # 0x57de
        MOVI48           R2, 8388607   # 0x57e0
        AND              R6, R7, R2, R0   # 0x57e6
        ADDI             R2, R5, -1   # 0x57ea
        SHL              R2, R9, R2, R0   # 0x57ee
        SHL              R7, R9, R5, R0   # 0x57f2
        ADDI             R7, R7, -1   # 0x57f6
        OR               R8, R6, R11, R0   # 0x57fa
        AND              R7, R8, R7, R0   # 0x57fe
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5802
        ST_PRED_LOCAL    2, 232   # 0x5806
        SETP_EQ_NP       P1, R0, R7, R2   # 0x580a
        ST_PRED_LOCAL    2, 236   # 0x580e
        MOVI             R7, 0   # 0x5812
        SHR              R2, R8, R5, R0   # 0x5816
        MOVI48           R8, 1065353216   # 0x581a
        ANDI             R5, R2, 1   # 0x5820
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5824
        ST_PRED_LOCAL    2, 240   # 0x5828
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x582c
        ST_PRED_LOCAL    2, 244   # 0x5830
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5834
        LD_PRED_LOCAL    4, 236   # 0x5838
        PAND             P1, 1, 2   # 0x583c
        LD_PRED_LOCAL    4, 240   # 0x583e
        POR              P1, 2, 1   # 0x5842
        LD_PRED_LOCAL    4, 232   # 0x5844
        PAND             P1, 2, 1   # 0x5848
        ADDI             R3, R3, -127   # 0x584a
        SHLI             R4, R3, 23   # 0x584e
        C_OR             R4, R6   # 0x5852
        LD_PRED_LOCAL    4, 228   # 0x5854
        POR              P1, 2, 1   # 0x5858
        C_ADD            R4, R8   # 0x585a
        ADDI_P           R2, 1, R2, 1   # 0x585c
        LD_PRED_LOCAL    2, 228   # 0x5860
        MOV_P            R2, 1, R7, R0, R0   # 0x5864
        MOVI48           R5, 4294967169   # 0x5868
        SETP_LT_NP       P1, R0, R5, R3   # 0x586e
        MOV_P            R2, 1, R4, R0, R0   # 0x5872
        MOVI             R4, 127   # 0x5876
        SETP_LT_NP       P1, R0, R4, R3   # 0x587a
        MOVI48           R4, 2139095040   # 0x587e
        MOV_P            R2, 1, R4, R0, R0   # 0x5884
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5888
        MOV_P            R2, 1, R7, R0, R0   # 0x588c
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5890
        MOV_P            R2, 2, R7, R0, R0   # 0x5894
        LD_LOCAL         R3, 16   # 0x5898
        C_XOR            R0, R3   # 0x589c
        MOVI48           R3, 2147483648   # 0x589e
        C_AND            R0, R3   # 0x58a4
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x58a6
        MOV_P            R2, 2, R4, R0, R0   # 0x58aa
        SETP_EQ_NP       P2, R0, R1, R4   # 0x58ae
        MOV_P            R2, 2, R4, R0, R0   # 0x58b2
        C_OR             R2, R0   # 0x58b6
        C_MOV            R0, R2   # 0x58b8
        MOV_P            R0, 1, R10, R0, R0   # 0x58ba
        MOV_P            R2, 2, R0, R0, R0   # 0x58be
        OR               R0, R1, R12, R0   # 0x58c2
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x58c6
        ST_PRED_LOCAL    2, 228   # 0x58ca
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x58ce
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x58d2
        MOV_P            R2, 1, R10, R0, R0   # 0x58d6
        MOV_P            R2, 2, R10, R0, R0   # 0x58da
        LD_PRED_LOCAL    2, 228   # 0x58de
        MOV_P            R2, 1, R10, R0, R0   # 0x58e2
        MOVI             R0, 2   # 0x58e6
        LD_LOCAL         R1, 12   # 0x58ea
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x58ee
        BRA_PRED         1, L5b5a   # 0x58f2
        BRA              L5b62   # 0x58f6
L58fa:  MOVI48           R8, 8388608   # 0x58fa
        LD_LOCAL         R12, 100   # 0x5900
        SETP_LT_U_NP     P1, R0, R12, R8   # 0x5904
        ST_PRED_LOCAL    2, 228   # 0x5908
        C_MOV            R3, R12   # 0x590c
        LD_LOCAL         R0, 140   # 0x590e
        MOV_P            R3, 1, R0, R0, R0   # 0x5912
        MOVI48           R0, 8388607   # 0x5916
        AND              R0, R3, R0, R0   # 0x591c
        MOVI48           R10, 8388607   # 0x5920
        MOVI48           R9, 1065353216   # 0x5926
        OR               R6, R0, R9, R0   # 0x592c
        RCP_F32          R0, R6, R0, R0   # 0x5930
        FNEG_F0          R2, R6, R0, R0   # 0x5934
        FFMA_F0          R1, R2, R0, R9   # 0x5938
        FFMA_ACC_F0      R0, R0, R1   # 0x593c
        LD_LOCAL         R1, 32   # 0x593e
        FSUB             R1, R9, R1, R0   # 0x5942
        FABS_F0          R4, R1, R0, R0   # 0x5946
        C_FMUL           R4, R13   # 0x594a
        FFMA_F0          R5, R2, R0, R9   # 0x594c
        FFMA_F0          R7, R0, R5, R0   # 0x5950
        AND              R0, R1, R11, R0   # 0x5954
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x5958
        ST_PRED_LOCAL    2, 232   # 0x595c
        C_MOV            R5, R0   # 0x5960
        MOV_P            R5, 1, R4, R0, R0   # 0x5962
        AND              R4, R5, R10, R0   # 0x5966
        C_OR             R4, R9   # 0x596a
        C_MOV            R8, R4   # 0x596c
        C_FMUL           R8, R7   # 0x596e
        FFMA_F0          R9, R2, R8, R4   # 0x5970
        FFMA_ACC_F0      R8, R9, R7   # 0x5974
        ADDI             R7, R8, -1   # 0x5976
        FSUB             R9, R8, R7, R0   # 0x597a
        MOVI48           R14, 1056964608   # 0x597e
        C_FMUL           R9, R14   # 0x5984
        FFMA_F0          R10, R2, R8, R4   # 0x5986
        FFMA_F0          R6, R6, R9, R10   # 0x598a
        ANDI             R9, R8, 1   # 0x598e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5992
        C_MOV            R9, R8   # 0x5996
        MOV_P            R9, 2, R7, R0, R0   # 0x5998
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x599c
        C_MOV            R11, R8   # 0x59a0
        MOV_P            R11, 1, R9, R0, R0   # 0x59a2
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x59a6
        MOV_P            R11, 1, R7, R0, R0   # 0x59aa
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x59ae
        C_MOV            R7, R8   # 0x59b2
        MOV_P            R7, 1, R11, R0, R0   # 0x59b4
        ADDI             R6, R8, 1   # 0x59b8
        FSUB             R8, R6, R8, R0   # 0x59bc
        C_FMUL           R8, R14   # 0x59c0
        C_MOV            R9, R7   # 0x59c2
        MOV_P            R9, 2, R6, R0, R0   # 0x59c4
        FFMA_F0          R8, R2, R8, R10   # 0x59c8
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x59cc
        C_MOV            R11, R7   # 0x59d0
        MOV_P            R11, 1, R9, R0, R0   # 0x59d2
        MOVI             R9, 0   # 0x59d6
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x59da
        MOV_P            R11, 1, R6, R0, R0   # 0x59de
        SETP_LT_F_NP     P1, R0, R9, R10   # 0x59e2
        MOV_P            R7, 1, R11, R0, R0   # 0x59e6
        MOVI48           R11, 8388608   # 0x59ea
        MOVI48           R10, 2147483647   # 0x59f0
        SHRI             R3, R3, 23   # 0x59f6
        MOVI             R6, 0   # 0x59fa
        MOVI             R8, 24   # 0x59fe
        LD_PRED_LOCAL    2, 228   # 0x5a02
        MOV_P            R6, 1, R8, R0, R0   # 0x5a06
        SUB              R3, R6, R3, R0   # 0x5a0a
        SHRI             R5, R5, 23   # 0x5a0e
        MOVI             R6, 0   # 0x5a12
        LD_PRED_LOCAL    2, 232   # 0x5a16
        MOV_P            R6, 1, R8, R0, R0   # 0x5a1a
        C_SUB            R5, R6   # 0x5a1e
        ADD              R3, R5, R3, R0   # 0x5a20
        SHRI             R5, R7, 23   # 0x5a24
        ADD              R3, R5, R3, R0   # 0x5a28
        MOVI             R9, 1   # 0x5a2c
        SUB              R5, R9, R3, R0   # 0x5a30
        SETP_LT_NP       P1, R0, R8, R5   # 0x5a34
        ST_PRED_LOCAL    2, 228   # 0x5a38
        MOV_P            R5, 1, R8, R0, R0   # 0x5a3c
        FFMA_ACC_F0      R4, R2, R7   # 0x5a40
        MOVI48           R2, 8388607   # 0x5a42
        AND              R6, R7, R2, R0   # 0x5a48
        ADDI             R2, R5, -1   # 0x5a4c
        SHL              R2, R9, R2, R0   # 0x5a50
        SHL              R7, R9, R5, R0   # 0x5a54
        ADDI             R7, R7, -1   # 0x5a58
        OR               R8, R6, R11, R0   # 0x5a5c
        AND              R7, R8, R7, R0   # 0x5a60
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5a64
        ST_PRED_LOCAL    2, 232   # 0x5a68
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5a6c
        ST_PRED_LOCAL    2, 236   # 0x5a70
        MOVI             R7, 0   # 0x5a74
        SHR              R2, R8, R5, R0   # 0x5a78
        MOVI48           R8, 1065353216   # 0x5a7c
        ANDI             R5, R2, 1   # 0x5a82
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5a86
        ST_PRED_LOCAL    2, 240   # 0x5a8a
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5a8e
        ST_PRED_LOCAL    2, 244   # 0x5a92
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5a96
        LD_PRED_LOCAL    4, 236   # 0x5a9a
        PAND             P1, 1, 2   # 0x5a9e
        LD_PRED_LOCAL    4, 240   # 0x5aa0
        POR              P1, 2, 1   # 0x5aa4
        LD_PRED_LOCAL    4, 232   # 0x5aa6
        PAND             P1, 2, 1   # 0x5aaa
        ADDI             R3, R3, -127   # 0x5aac
        SHLI             R4, R3, 23   # 0x5ab0
        C_OR             R4, R6   # 0x5ab4
        LD_PRED_LOCAL    4, 228   # 0x5ab6
        POR              P1, 2, 1   # 0x5aba
        C_ADD            R4, R8   # 0x5abc
        ADDI_P           R2, 1, R2, 1   # 0x5abe
        LD_PRED_LOCAL    2, 228   # 0x5ac2
        MOV_P            R2, 1, R7, R0, R0   # 0x5ac6
        MOVI48           R5, 4294967169   # 0x5aca
        SETP_LT_NP       P1, R0, R5, R3   # 0x5ad0
        MOV_P            R2, 1, R4, R0, R0   # 0x5ad4
        MOVI             R4, 127   # 0x5ad8
        SETP_LT_NP       P1, R0, R4, R3   # 0x5adc
        MOVI48           R4, 2139095040   # 0x5ae0
        MOV_P            R2, 1, R4, R0, R0   # 0x5ae6
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5aea
        MOV_P            R2, 1, R7, R0, R0   # 0x5aee
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5af2
        MOV_P            R2, 2, R7, R0, R0   # 0x5af6
        LD_LOCAL         R3, 16   # 0x5afa
        C_XOR            R1, R3   # 0x5afe
        MOVI48           R3, 2147483648   # 0x5b00
        C_AND            R1, R3   # 0x5b06
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5b08
        MOV_P            R2, 2, R4, R0, R0   # 0x5b0c
        SETP_EQ_NP       P2, R0, R0, R4   # 0x5b10
        MOV_P            R2, 2, R4, R0, R0   # 0x5b14
        C_OR             R2, R1   # 0x5b18
        C_MOV            R1, R2   # 0x5b1a
        MOV_P            R1, 1, R10, R0, R0   # 0x5b1c
        MOV_P            R2, 2, R1, R0, R0   # 0x5b20
        OR               R1, R0, R12, R0   # 0x5b24
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x5b28
        ST_PRED_LOCAL    2, 228   # 0x5b2c
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5b30
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5b34
        MOV_P            R2, 1, R10, R0, R0   # 0x5b38
        MOV_P            R2, 2, R10, R0, R0   # 0x5b3c
        LD_PRED_LOCAL    2, 228   # 0x5b40
        MOV_P            R2, 1, R10, R0, R0   # 0x5b44
        LD_LOCAL         R0, 12   # 0x5b48
        SETP_LT_F_NP     P1, R0, R2, R0   # 0x5b4c
        PXOR             P1, 1, 0   # 0x5b50
        MOVI             R0, 3   # 0x5b52
        BRA_PRED         1, L5b62   # 0x5b56
L5b5a:  ST_LOCAL         R2, 12   # 0x5b5a
        ST_LOCAL         R0, 48   # 0x5b5e
L5b62:  LD_LOCAL         R0, 24   # 0x5b62
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5b66
        PXOR             P1, 1, 0   # 0x5b6a
        BRA_PRED         1, L5dce   # 0x5b6c
        MOVI48           R0, 3212836864   # 0x5b70
        LD_LOCAL         R1, 28   # 0x5b76
        FSUB             R12, R0, R1, R0   # 0x5b7a
        LD_LOCAL         R14, 96   # 0x5b7e
        SETP_LT_U_NP     P1, R0, R14, R11   # 0x5b82
        ST_PRED_LOCAL    2, 228   # 0x5b86
        C_MOV            R3, R14   # 0x5b8a
        LD_LOCAL         R0, 136   # 0x5b8c
        MOV_P            R3, 1, R0, R0, R0   # 0x5b90
        MOVI48           R0, 8388607   # 0x5b94
        AND              R1, R3, R0, R0   # 0x5b9a
        OR               R6, R1, R8, R0   # 0x5b9e
        RCP_F32          R1, R6, R0, R0   # 0x5ba2
        FNEG_F0          R2, R6, R0, R0   # 0x5ba6
        FFMA_F0          R4, R2, R1, R8   # 0x5baa
        FFMA_ACC_F0      R1, R1, R4   # 0x5bae
        FABS_F0          R4, R12, R0, R0   # 0x5bb0
        C_FMUL           R4, R13   # 0x5bb4
        FFMA_F0          R5, R2, R1, R8   # 0x5bb6
        FFMA_F0          R7, R1, R5, R1   # 0x5bba
        AND              R1, R12, R10, R0   # 0x5bbe
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x5bc2
        ST_PRED_LOCAL    2, 232   # 0x5bc6
        C_MOV            R5, R1   # 0x5bca
        MOV_P            R5, 1, R4, R0, R0   # 0x5bcc
        AND              R4, R5, R0, R0   # 0x5bd0
        C_OR             R4, R8   # 0x5bd4
        C_MOV            R8, R4   # 0x5bd6
        C_FMUL           R8, R7   # 0x5bd8
        FFMA_F0          R9, R2, R8, R4   # 0x5bda
        FFMA_ACC_F0      R8, R9, R7   # 0x5bde
        ADDI             R7, R8, -1   # 0x5be0
        FSUB             R9, R8, R7, R0   # 0x5be4
        MOVI48           R0, 1056964608   # 0x5be8
        C_FMUL           R9, R0   # 0x5bee
        FFMA_F0          R10, R2, R8, R4   # 0x5bf0
        FFMA_F0          R6, R6, R9, R10   # 0x5bf4
        ANDI             R9, R8, 1   # 0x5bf8
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5bfc
        C_MOV            R9, R8   # 0x5c00
        MOV_P            R9, 2, R7, R0, R0   # 0x5c02
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x5c06
        C_MOV            R11, R8   # 0x5c0a
        MOV_P            R11, 1, R9, R0, R0   # 0x5c0c
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5c10
        MOV_P            R11, 1, R7, R0, R0   # 0x5c14
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x5c18
        C_MOV            R7, R8   # 0x5c1c
        MOV_P            R7, 1, R11, R0, R0   # 0x5c1e
        ADDI             R6, R8, 1   # 0x5c22
        FSUB             R8, R6, R8, R0   # 0x5c26
        C_FMUL           R8, R0   # 0x5c2a
        C_MOV            R9, R7   # 0x5c2c
        MOV_P            R9, 2, R6, R0, R0   # 0x5c2e
        FFMA_F0          R8, R2, R8, R10   # 0x5c32
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5c36
        C_MOV            R11, R7   # 0x5c3a
        MOV_P            R11, 1, R9, R0, R0   # 0x5c3c
        MOVI             R0, 0   # 0x5c40
        SETP_LT_F_NP     P1, R0, R0, R8   # 0x5c44
        MOV_P            R11, 1, R6, R0, R0   # 0x5c48
        SETP_LT_F_NP     P1, R0, R0, R10   # 0x5c4c
        MOV_P            R7, 1, R11, R0, R0   # 0x5c50
        MOVI48           R11, 2147483647   # 0x5c54
        SHRI             R3, R3, 23   # 0x5c5a
        MOVI             R6, 0   # 0x5c5e
        MOVI             R10, 24   # 0x5c62
        LD_PRED_LOCAL    2, 228   # 0x5c66
        MOV_P            R6, 1, R10, R0, R0   # 0x5c6a
        SUB              R3, R6, R3, R0   # 0x5c6e
        SHRI             R5, R5, 23   # 0x5c72
        MOVI             R6, 0   # 0x5c76
        LD_PRED_LOCAL    2, 232   # 0x5c7a
        MOV_P            R6, 1, R10, R0, R0   # 0x5c7e
        C_SUB            R5, R6   # 0x5c82
        ADD              R3, R5, R3, R0   # 0x5c84
        SHRI             R5, R7, 23   # 0x5c88
        ADD              R3, R5, R3, R0   # 0x5c8c
        MOVI             R0, 1   # 0x5c90
        SUB              R5, R0, R3, R0   # 0x5c94
        SETP_LT_NP       P1, R0, R10, R5   # 0x5c98
        ST_PRED_LOCAL    2, 228   # 0x5c9c
        MOV_P            R5, 1, R10, R0, R0   # 0x5ca0
        FFMA_ACC_F0      R4, R2, R7   # 0x5ca4
        MOVI48           R2, 8388607   # 0x5ca6
        AND              R6, R7, R2, R0   # 0x5cac
        ADDI             R2, R5, -1   # 0x5cb0
        SHL              R2, R0, R2, R0   # 0x5cb4
        SHL              R7, R0, R5, R0   # 0x5cb8
        ADDI             R7, R7, -1   # 0x5cbc
        MOVI48           R0, 8388608   # 0x5cc0
        OR               R8, R6, R0, R0   # 0x5cc6
        AND              R7, R8, R7, R0   # 0x5cca
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5cce
        ST_PRED_LOCAL    2, 232   # 0x5cd2
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5cd6
        ST_PRED_LOCAL    2, 236   # 0x5cda
        MOVI             R7, 0   # 0x5cde
        SHR              R2, R8, R5, R0   # 0x5ce2
        MOVI48           R0, 1065353216   # 0x5ce6
        ANDI             R5, R2, 1   # 0x5cec
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5cf0
        ST_PRED_LOCAL    2, 240   # 0x5cf4
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5cf8
        ST_PRED_LOCAL    2, 244   # 0x5cfc
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5d00
        LD_PRED_LOCAL    4, 236   # 0x5d04
        PAND             P1, 1, 2   # 0x5d08
        LD_PRED_LOCAL    4, 240   # 0x5d0a
        POR              P1, 2, 1   # 0x5d0e
        LD_PRED_LOCAL    4, 232   # 0x5d10
        PAND             P1, 2, 1   # 0x5d14
        ADDI             R3, R3, -127   # 0x5d16
        SHLI             R4, R3, 23   # 0x5d1a
        C_OR             R4, R6   # 0x5d1e
        LD_PRED_LOCAL    4, 228   # 0x5d20
        POR              P1, 2, 1   # 0x5d24
        C_ADD            R4, R0   # 0x5d26
        ADDI_P           R2, 1, R2, 1   # 0x5d28
        LD_PRED_LOCAL    2, 228   # 0x5d2c
        MOV_P            R2, 1, R7, R0, R0   # 0x5d30
        MOVI48           R0, 4294967169   # 0x5d34
        SETP_LT_NP       P1, R0, R0, R3   # 0x5d3a
        MOV_P            R2, 1, R4, R0, R0   # 0x5d3e
        MOVI             R0, 127   # 0x5d42
        SETP_LT_NP       P1, R0, R0, R3   # 0x5d46
        MOVI48           R4, 2139095040   # 0x5d4a
        MOV_P            R2, 1, R4, R0, R0   # 0x5d50
        SETP_EQ_NP       P1, R0, R14, R4   # 0x5d54
        MOV_P            R2, 1, R7, R0, R0   # 0x5d58
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5d5c
        MOV_P            R2, 2, R7, R0, R0   # 0x5d60
        LD_LOCAL         R0, 24   # 0x5d64
        XOR              R0, R12, R0, R0   # 0x5d68
        MOVI48           R3, 2147483648   # 0x5d6c
        C_AND            R0, R3   # 0x5d72
        SETP_EQ_NPI      P2, R0, R14, 0   # 0x5d74
        MOV_P            R2, 2, R4, R0, R0   # 0x5d78
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5d7c
        MOV_P            R2, 2, R4, R0, R0   # 0x5d80
        OR               R0, R2, R0, R0   # 0x5d84
        C_MOV            R2, R0   # 0x5d88
        MOV_P            R2, 1, R11, R0, R0   # 0x5d8a
        MOV_P            R0, 2, R2, R0, R0   # 0x5d8e
        OR               R2, R1, R14, R0   # 0x5d92
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5d96
        ST_PRED_LOCAL    2, 228   # 0x5d9a
        SETP_LT_U_NP     P2, R0, R4, R14   # 0x5d9e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5da2
        MOV_P            R0, 1, R11, R0, R0   # 0x5da6
        MOV_P            R0, 2, R11, R0, R0   # 0x5daa
        LD_PRED_LOCAL    2, 228   # 0x5dae
        MOV_P            R0, 1, R11, R0, R0   # 0x5db2
        MOVI             R1, 4   # 0x5db6
        LD_LOCAL         R2, 12   # 0x5dba
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x5dbe
        LD_LOCAL         R2, 48   # 0x5dc2
        BRA_PRED         1, L602a   # 0x5dc6
        BRA              L6030   # 0x5dca
L5dce:  MOVI48           R0, 1082130432   # 0x5dce
        LD_LOCAL         R1, 28   # 0x5dd4
        FSUB             R12, R0, R1, R0   # 0x5dd8
        LD_LOCAL         R14, 96   # 0x5ddc
        SETP_LT_U_NP     P1, R0, R14, R11   # 0x5de0
        ST_PRED_LOCAL    2, 228   # 0x5de4
        C_MOV            R3, R14   # 0x5de8
        LD_LOCAL         R0, 136   # 0x5dea
        MOV_P            R3, 1, R0, R0, R0   # 0x5dee
        MOVI48           R0, 8388607   # 0x5df2
        AND              R1, R3, R0, R0   # 0x5df8
        OR               R6, R1, R8, R0   # 0x5dfc
        RCP_F32          R1, R6, R0, R0   # 0x5e00
        FNEG_F0          R2, R6, R0, R0   # 0x5e04
        FFMA_F0          R4, R2, R1, R8   # 0x5e08
        FFMA_ACC_F0      R1, R1, R4   # 0x5e0c
        FABS_F0          R4, R12, R0, R0   # 0x5e0e
        C_FMUL           R4, R13   # 0x5e12
        FFMA_F0          R5, R2, R1, R8   # 0x5e14
        FFMA_F0          R7, R1, R5, R1   # 0x5e18
        AND              R1, R12, R10, R0   # 0x5e1c
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x5e20
        ST_PRED_LOCAL    2, 232   # 0x5e24
        C_MOV            R5, R1   # 0x5e28
        MOV_P            R5, 1, R4, R0, R0   # 0x5e2a
        AND              R4, R5, R0, R0   # 0x5e2e
        C_OR             R4, R8   # 0x5e32
        C_MOV            R8, R4   # 0x5e34
        C_FMUL           R8, R7   # 0x5e36
        FFMA_F0          R9, R2, R8, R4   # 0x5e38
        FFMA_ACC_F0      R8, R9, R7   # 0x5e3c
        ADDI             R7, R8, -1   # 0x5e3e
        FSUB             R9, R8, R7, R0   # 0x5e42
        MOVI48           R0, 1056964608   # 0x5e46
        C_FMUL           R9, R0   # 0x5e4c
        FFMA_F0          R10, R2, R8, R4   # 0x5e4e
        FFMA_F0          R6, R6, R9, R10   # 0x5e52
        ANDI             R9, R8, 1   # 0x5e56
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5e5a
        C_MOV            R9, R8   # 0x5e5e
        MOV_P            R9, 2, R7, R0, R0   # 0x5e60
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x5e64
        C_MOV            R11, R8   # 0x5e68
        MOV_P            R11, 1, R9, R0, R0   # 0x5e6a
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5e6e
        MOV_P            R11, 1, R7, R0, R0   # 0x5e72
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x5e76
        C_MOV            R7, R8   # 0x5e7a
        MOV_P            R7, 1, R11, R0, R0   # 0x5e7c
        ADDI             R6, R8, 1   # 0x5e80
        FSUB             R8, R6, R8, R0   # 0x5e84
        C_FMUL           R8, R0   # 0x5e88
        C_MOV            R9, R7   # 0x5e8a
        MOV_P            R9, 2, R6, R0, R0   # 0x5e8c
        FFMA_F0          R8, R2, R8, R10   # 0x5e90
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5e94
        C_MOV            R11, R7   # 0x5e98
        MOV_P            R11, 1, R9, R0, R0   # 0x5e9a
        MOVI             R0, 0   # 0x5e9e
        SETP_LT_F_NP     P1, R0, R0, R8   # 0x5ea2
        MOV_P            R11, 1, R6, R0, R0   # 0x5ea6
        SETP_LT_F_NP     P1, R0, R0, R10   # 0x5eaa
        MOV_P            R7, 1, R11, R0, R0   # 0x5eae
        MOVI48           R11, 2147483647   # 0x5eb2
        SHRI             R3, R3, 23   # 0x5eb8
        MOVI             R6, 0   # 0x5ebc
        MOVI             R10, 24   # 0x5ec0
        LD_PRED_LOCAL    2, 228   # 0x5ec4
        MOV_P            R6, 1, R10, R0, R0   # 0x5ec8
        SUB              R3, R6, R3, R0   # 0x5ecc
        SHRI             R5, R5, 23   # 0x5ed0
        MOVI             R6, 0   # 0x5ed4
        LD_PRED_LOCAL    2, 232   # 0x5ed8
        MOV_P            R6, 1, R10, R0, R0   # 0x5edc
        C_SUB            R5, R6   # 0x5ee0
        ADD              R3, R5, R3, R0   # 0x5ee2
        SHRI             R5, R7, 23   # 0x5ee6
        ADD              R3, R5, R3, R0   # 0x5eea
        MOVI             R0, 1   # 0x5eee
        SUB              R5, R0, R3, R0   # 0x5ef2
        SETP_LT_NP       P1, R0, R10, R5   # 0x5ef6
        ST_PRED_LOCAL    2, 228   # 0x5efa
        MOV_P            R5, 1, R10, R0, R0   # 0x5efe
        FFMA_ACC_F0      R4, R2, R7   # 0x5f02
        MOVI48           R2, 8388607   # 0x5f04
        AND              R6, R7, R2, R0   # 0x5f0a
        ADDI             R2, R5, -1   # 0x5f0e
        SHL              R2, R0, R2, R0   # 0x5f12
        SHL              R7, R0, R5, R0   # 0x5f16
        ADDI             R7, R7, -1   # 0x5f1a
        MOVI48           R0, 8388608   # 0x5f1e
        OR               R8, R6, R0, R0   # 0x5f24
        AND              R7, R8, R7, R0   # 0x5f28
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5f2c
        ST_PRED_LOCAL    2, 232   # 0x5f30
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5f34
        ST_PRED_LOCAL    2, 236   # 0x5f38
        MOVI             R7, 0   # 0x5f3c
        SHR              R2, R8, R5, R0   # 0x5f40
        MOVI48           R0, 1065353216   # 0x5f44
        ANDI             R5, R2, 1   # 0x5f4a
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5f4e
        ST_PRED_LOCAL    2, 240   # 0x5f52
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5f56
        ST_PRED_LOCAL    2, 244   # 0x5f5a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5f5e
        LD_PRED_LOCAL    4, 236   # 0x5f62
        PAND             P1, 1, 2   # 0x5f66
        LD_PRED_LOCAL    4, 240   # 0x5f68
        POR              P1, 2, 1   # 0x5f6c
        LD_PRED_LOCAL    4, 232   # 0x5f6e
        PAND             P1, 2, 1   # 0x5f72
        ADDI             R3, R3, -127   # 0x5f74
        SHLI             R4, R3, 23   # 0x5f78
        C_OR             R4, R6   # 0x5f7c
        LD_PRED_LOCAL    4, 228   # 0x5f7e
        POR              P1, 2, 1   # 0x5f82
        C_ADD            R4, R0   # 0x5f84
        ADDI_P           R2, 1, R2, 1   # 0x5f86
        LD_PRED_LOCAL    2, 228   # 0x5f8a
        MOV_P            R2, 1, R7, R0, R0   # 0x5f8e
        MOVI48           R0, 4294967169   # 0x5f92
        SETP_LT_NP       P1, R0, R0, R3   # 0x5f98
        MOV_P            R2, 1, R4, R0, R0   # 0x5f9c
        MOVI             R0, 127   # 0x5fa0
        SETP_LT_NP       P1, R0, R0, R3   # 0x5fa4
        MOVI48           R4, 2139095040   # 0x5fa8
        MOV_P            R2, 1, R4, R0, R0   # 0x5fae
        SETP_EQ_NP       P1, R0, R14, R4   # 0x5fb2
        MOV_P            R2, 1, R7, R0, R0   # 0x5fb6
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5fba
        MOV_P            R2, 2, R7, R0, R0   # 0x5fbe
        LD_LOCAL         R0, 24   # 0x5fc2
        XOR              R0, R12, R0, R0   # 0x5fc6
        MOVI48           R3, 2147483648   # 0x5fca
        C_AND            R0, R3   # 0x5fd0
        SETP_EQ_NPI      P2, R0, R14, 0   # 0x5fd2
        MOV_P            R2, 2, R4, R0, R0   # 0x5fd6
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5fda
        MOV_P            R2, 2, R4, R0, R0   # 0x5fde
        OR               R0, R2, R0, R0   # 0x5fe2
        C_MOV            R2, R0   # 0x5fe6
        MOV_P            R2, 1, R11, R0, R0   # 0x5fe8
        MOV_P            R0, 2, R2, R0, R0   # 0x5fec
        OR               R2, R1, R14, R0   # 0x5ff0
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5ff4
        ST_PRED_LOCAL    2, 228   # 0x5ff8
        SETP_LT_U_NP     P2, R0, R4, R14   # 0x5ffc
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6000
        MOV_P            R0, 1, R11, R0, R0   # 0x6004
        MOV_P            R0, 2, R11, R0, R0   # 0x6008
        LD_PRED_LOCAL    2, 228   # 0x600c
        MOV_P            R0, 1, R11, R0, R0   # 0x6010
        LD_LOCAL         R1, 12   # 0x6014
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x6018
        PXOR             P1, 1, 0   # 0x601c
        MOVI             R1, 5   # 0x601e
        LD_LOCAL         R2, 48   # 0x6022
        BRA_PRED         1, L6030   # 0x6026
L602a:  ST_LOCAL         R0, 12   # 0x602a
        C_MOV            R2, R1   # 0x602e
L6030:  MOVI             R0, 2   # 0x6030
        SETP_LT_NP       P1, R0, R0, R2   # 0x6034
        LD_LOCAL         R8, 92   # 0x6038
        LD_LOCAL         R6, 108   # 0x603c
        LD_LOCAL         R9, 112   # 0x6040
        LD_LOCAL         R14, 116   # 0x6044
        LD_LOCAL         R5, 20   # 0x6048
        BRA_PRED         1, L6076   # 0x604c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6050
        LD_LOCAL         R1, 24   # 0x6054
        BRA_PRED         1, L60b4   # 0x6058
        SETP_EQ_NPI      P1, R0, R2, 1   # 0x605c
        BRA_PRED         1, L60f0   # 0x6060
        C_MOV            R12, R2   # 0x6064
        SETP_EQ_NPI      P1, R0, R2, 2   # 0x6066
        BRA_PRED         5, L611a   # 0x606a
        MOVI48           R6, 1065353216   # 0x606e
        C_BRA            L60da   # 0x6074
L6076:  SETP_EQ_NPI      P1, R0, R2, 3   # 0x6076
        LD_LOCAL         R1, 24   # 0x607a
        BRA_PRED         1, L60d2   # 0x607e
        SETP_EQ_NPI      P1, R0, R2, 4   # 0x6082
        BRA_PRED         1, L6f32   # 0x6086
        C_MOV            R12, R2   # 0x608a
        SETP_EQ_NPI      P1, R0, R2, 5   # 0x608c
        BRA_PRED         5, L611a   # 0x6090
        MOVI48           R9, 3212836864   # 0x6094
        MOVI             R14, 0   # 0x609a
        MOVI             R0, 0   # 0x609e
        ST_LOCAL         R0, 148   # 0x60a2
        ST_LOCAL         R0, 152   # 0x60a6
        MOVI             R8, 0   # 0x60aa
        MOVI             R6, 0   # 0x60ae
        C_BRA            L611a   # 0x60b2
L60b4:  C_MOV            R12, R2   # 0x60b4
        MOVI             R6, 0   # 0x60b6
        MOVI48           R8, 1065353216   # 0x60ba
        MOVI48           R0, 1048576000   # 0x60c0
        ST_LOCAL         R0, 148   # 0x60c6
        MOVI48           R14, 1061158912   # 0x60ca
        C_BRA            L6112   # 0x60d0
L60d2:  C_MOV            R12, R2   # 0x60d2
        MOVI48           R6, 3212836864   # 0x60d4
L60da:  MOVI             R8, 0   # 0x60da
        MOVI48           R14, 1061158912   # 0x60de
        MOVI48           R0, 1061158912   # 0x60e4
        ST_LOCAL         R0, 148   # 0x60ea
        C_BRA            L6112   # 0x60ee
L60f0:  C_MOV            R12, R2   # 0x60f0
        MOVI             R6, 0   # 0x60f2
        MOVI48           R8, 3212836864   # 0x60f6
        MOVI48           R0, 1061158912   # 0x60fc
        ST_LOCAL         R0, 148   # 0x6102
        MOVI48           R14, 1048576000   # 0x6106
        MOVI48           R0, 1048576000   # 0x610c
L6112:  ST_LOCAL         R0, 152   # 0x6112
        MOVI             R9, 0   # 0x6116
L611a:  LD_LOCAL         R0, 28   # 0x611a
        LD_LOCAL         R2, 12   # 0x611e
        FFMA_F0          R11, R1, R2, R0   # 0x6122
        LD_LOCAL         R0, 32   # 0x6126
        LD_LOCAL         R1, 16   # 0x612a
        FFMA_F0          R4, R1, R2, R0   # 0x612e
        LD_LOCAL         R0, 36   # 0x6132
        FFMA_F0          R3, R5, R2, R0   # 0x6136
        MOVI48           R0, 4294967295   # 0x613a
        SETP_LT_NP       P1, R0, R0, R12   # 0x6140
        ST_LOCAL         R3, 56   # 0x6144
        ST_LOCAL         R4, 60   # 0x6148
        ST_LOCAL         R11, 52   # 0x614c
        BRA_PRED         5, L6176   # 0x6150
        MOVI             R1, 0   # 0x6154
        MOVI             R2, 0   # 0x6158
        MOVI             R4, 0   # 0x615c
        MOVI             R3, 0   # 0x6160
        MOVI48           R11, 2147483647   # 0x6164
        C_MOV            R12, R8   # 0x616a
        MOVI48           R8, 1065353216   # 0x616c
        BRA              L6486   # 0x6172
L6176:  MOVI             R0, 2   # 0x6176
        LD_GLOBAL        R0, R0, 28   # 0x617a
        LD_LOCAL         R1, 40   # 0x617e
        ST_LOCAL         R1, 40   # 0x6182
        MULI             R1, R1, 40   # 0x6186
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x618a
        FSUB             R5, R11, R2, R0   # 0x618e
        ST_LOCAL         R5, 112   # 0x6192
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x6196
        FSUB             R4, R4, R2, R0   # 0x619a
        ST_LOCAL         R4, 108   # 0x619e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x61a2
        FSUB             R2, R3, R2, R0   # 0x61a6
        ST_LOCAL         R2, 92   # 0x61aa
        C_FMUL           R2, R2   # 0x61ae
        FFMA_ACC_F0      R2, R4, R4   # 0x61b0
        FFMA_ACC_F0      R2, R5, R5   # 0x61b2
        C_MOV            R3, R2   # 0x61b4
        C_FMUL           R3, R13   # 0x61b6
        MOVI48           R4, 8388608   # 0x61b8
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x61be
        MOVI48           R9, 8388608   # 0x61c2
        C_MOV            R4, R2   # 0x61c8
        MOV_P            R4, 1, R3, R0, R0   # 0x61ca
        MOVI             R3, 0   # 0x61ce
        MOV_P            R3, 1, R10, R0, R0   # 0x61d2
        SHRI             R5, R4, 23   # 0x61d6
        SUB              R3, R5, R3, R0   # 0x61da
        MOVI48           R5, 8388607   # 0x61de
        C_AND            R4, R5   # 0x61e4
        MOVI48           R10, 8388607   # 0x61e6
        ADDI             R3, R3, -127   # 0x61ec
        ANDI             R5, R3, 1   # 0x61f0
        SHLI             R5, R5, 23   # 0x61f4
        OR               R4, R5, R4, R0   # 0x61f8
        MOVI48           R5, 1065353216   # 0x61fc
        C_ADD            R4, R5   # 0x6202
        RSQRT_F32        R5, R4, R0, R0   # 0x6204
        C_MOV            R6, R4   # 0x6208
        C_FMUL           R6, R5   # 0x620a
        MOVI48           R8, 1056964608   # 0x620c
        C_FMUL           R5, R8   # 0x6212
        FNEG_F0          R7, R6, R0, R0   # 0x6214
        FFMA_F0          R7, R7, R5, R8   # 0x6218
        MOVI48           R11, 1056964608   # 0x621c
        FFMA_ACC_F0      R6, R6, R7   # 0x6222
        MOVI48           R12, 1065353216   # 0x6224
        FNEG_F0          R8, R6, R0, R0   # 0x622a
        FFMA_ACC_F0      R4, R8, R6   # 0x622e
        FFMA_ACC_F0      R5, R5, R7   # 0x6230
        FFMA_F0          R4, R4, R5, R6   # 0x6232
        ANDI             R3, R3, 1022   # 0x6236
        SHLI             R3, R3, 22   # 0x623a
        C_ADD            R4, R3   # 0x623e
        MOVI48           R7, 2139095040   # 0x6240
        SETP_EQ_NP       P1, R0, R2, R7   # 0x6246
        MOV_P            R4, 1, R2, R0, R0   # 0x624a
        MOVI48           R6, 2147483647   # 0x624e
        AND              R3, R2, R6, R0   # 0x6254
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x6258
        MOV_P            R4, 1, R2, R0, R0   # 0x625c
        SETP_LT_NPI      P1, R0, R2, 0   # 0x6260
        C_MOV            R2, R4   # 0x6264
        MOV_P            R2, 1, R6, R0, R0   # 0x6266
        SETP_NE_NPI      P1, R0, R3, 0   # 0x626a
        MOV_P            R4, 1, R2, R0, R0   # 0x626e
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x6272
        MOV_P            R4, 1, R6, R0, R0   # 0x6276
        AND              R2, R4, R6, R0   # 0x627a
        C_MOV            R3, R2   # 0x627e
        C_FMUL           R3, R13   # 0x6280
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x6282
        ST_PRED_LOCAL    2, 228   # 0x6286
        C_MOV            R5, R2   # 0x628a
        MOV_P            R5, 1, R3, R0, R0   # 0x628c
        AND              R3, R5, R10, R0   # 0x6290
        OR               R6, R3, R12, R0   # 0x6294
        RCP_F32          R7, R6, R0, R0   # 0x6298
        FNEG_F0          R3, R6, R0, R0   # 0x629c
        FFMA_F0          R8, R3, R7, R12   # 0x62a0
        FFMA_ACC_F0      R7, R7, R8   # 0x62a4
        FFMA_F0          R8, R3, R7, R12   # 0x62a6
        FFMA_ACC_F0      R7, R7, R8   # 0x62aa
        FFMA_F0          R8, R3, R7, R12   # 0x62ac
        FFMA_ACC_F0      R7, R8, R7   # 0x62b0
        ADDI             R8, R7, -1   # 0x62b2
        FSUB             R9, R7, R8, R0   # 0x62b6
        C_FMUL           R9, R11   # 0x62ba
        MOVI             R14, 24   # 0x62bc
        FFMA_F0          R10, R3, R7, R12   # 0x62c0
        FFMA_F0          R6, R6, R9, R10   # 0x62c4
        ANDI             R9, R7, 1   # 0x62c8
        SETP_NE_NPI      P2, R0, R9, 0   # 0x62cc
        C_MOV            R9, R7   # 0x62d0
        MOV_P            R9, 2, R8, R0, R0   # 0x62d2
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x62d6
        C_MOV            R11, R7   # 0x62da
        MOV_P            R11, 1, R9, R0, R0   # 0x62dc
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x62e0
        MOV_P            R11, 1, R8, R0, R0   # 0x62e4
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x62e8
        C_MOV            R6, R7   # 0x62ec
        MOV_P            R6, 1, R11, R0, R0   # 0x62ee
        ADDI             R8, R7, 1   # 0x62f2
        FSUB             R7, R8, R7, R0   # 0x62f6
        MOVI48           R9, 1056964608   # 0x62fa
        C_FMUL           R7, R9   # 0x6300
        C_MOV            R9, R6   # 0x6302
        MOV_P            R9, 2, R8, R0, R0   # 0x6304
        FFMA_F0          R7, R3, R7, R10   # 0x6308
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x630c
        C_MOV            R11, R6   # 0x6310
        MOV_P            R11, 1, R9, R0, R0   # 0x6312
        MOVI             R9, 0   # 0x6316
        SETP_LT_F_NP     P1, R0, R9, R7   # 0x631a
        MOV_P            R11, 1, R8, R0, R0   # 0x631e
        MOVI             R7, 0   # 0x6322
        SETP_LT_F_NP     P1, R0, R7, R10   # 0x6326
        MOV_P            R6, 1, R11, R0, R0   # 0x632a
        SHRI             R5, R5, 23   # 0x632e
        MOVI             R7, 0   # 0x6332
        LD_PRED_LOCAL    2, 228   # 0x6336
        MOV_P            R7, 1, R14, R0, R0   # 0x633a
        SUB              R5, R7, R5, R0   # 0x633e
        SHRI             R7, R6, 23   # 0x6342
        ADD              R5, R7, R5, R0   # 0x6346
        MOVI48           R7, 4294967170   # 0x634a
        C_SUB            R7, R5   # 0x6350
        SETP_LT_NP       P1, R0, R14, R7   # 0x6352
        ST_PRED_LOCAL    2, 228   # 0x6356
        MOV_P            R7, 1, R14, R0, R0   # 0x635a
        FFMA_F0          R8, R3, R6, R12   # 0x635e
        LD_LOCAL         R12, 92   # 0x6362
        MOVI48           R3, 8388607   # 0x6366
        C_AND            R6, R3   # 0x636c
        ADDI             R3, R7, -1   # 0x636e
        MOVI             R10, 1   # 0x6372
        SHL              R9, R10, R3, R0   # 0x6376
        C_SHL            R10, R7   # 0x637a
        MOVI48           R3, 8388608   # 0x637c
        OR               R11, R6, R3, R0   # 0x6382
        SHR              R3, R11, R7, R0   # 0x6386
        ADDI             R7, R10, -1   # 0x638a
        AND              R7, R11, R7, R0   # 0x638e
        MOVI48           R11, 2147483647   # 0x6392
        SETP_LT_U_NP     P1, R0, R9, R7   # 0x6398
        ST_PRED_LOCAL    2, 232   # 0x639c
        SETP_EQ_NP       P1, R0, R7, R9   # 0x63a0
        ST_PRED_LOCAL    2, 236   # 0x63a4
        LD_LOCAL         R9, 112   # 0x63a8
        SHLI             R7, R5, 23   # 0x63ac
        OR               R6, R7, R6, R0   # 0x63b0
        ANDI             R7, R3, 1   # 0x63b4
        SETP_NE_NPI      P1, R0, R7, 0   # 0x63b8
        ST_PRED_LOCAL    2, 240   # 0x63bc
        MOVI             R7, 0   # 0x63c0
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x63c4
        ST_PRED_LOCAL    2, 244   # 0x63c8
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x63cc
        MOVI48           R8, 1065353216   # 0x63d0
        LD_PRED_LOCAL    4, 236   # 0x63d6
        PAND             P1, 1, 2   # 0x63da
        LD_PRED_LOCAL    4, 240   # 0x63dc
        POR              P1, 2, 1   # 0x63e0
        LD_PRED_LOCAL    4, 232   # 0x63e2
        PAND             P1, 2, 1   # 0x63e6
        C_ADD            R6, R8   # 0x63e8
        LD_PRED_LOCAL    4, 228   # 0x63ea
        POR              P1, 2, 1   # 0x63ee
        ADDI_P           R3, 1, R3, 1   # 0x63f0
        MOVI             R7, 0   # 0x63f4
        LD_PRED_LOCAL    2, 228   # 0x63f8
        MOV_P            R3, 1, R7, R0, R0   # 0x63fc
        MOVI48           R7, 4294967169   # 0x6400
        SETP_LT_NP       P1, R0, R7, R5   # 0x6406
        MOVI             R7, 0   # 0x640a
        MOV_P            R3, 1, R6, R0, R0   # 0x640e
        MOVI             R6, 127   # 0x6412
        SETP_LT_NP       P1, R0, R6, R5   # 0x6416
        MOVI48           R6, 2139095040   # 0x641a
        MOV_P            R3, 1, R6, R0, R0   # 0x6420
        SETP_EQ_NP       P1, R0, R2, R6   # 0x6424
        MOV_P            R3, 1, R7, R0, R0   # 0x6428
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x642c
        MOV_P            R3, 1, R6, R0, R0   # 0x6430
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x6434
        MOVI48           R2, 2147483648   # 0x6438
        AND              R2, R4, R2, R0   # 0x643e
        OR               R5, R3, R2, R0   # 0x6442
        MOV_P            R5, 1, R11, R0, R0   # 0x6446
        LD_LOCAL         R2, 40   # 0x644a
        C_SHLI           R2, 2   # 0x644e
        ADDI             R6, R2, 2560   # 0x6450
        LD_GLOBAL_IDX    R3, R0, R1, 0, 36   # 0x6454
        LD_GLOBAL_IDX    R4, R0, R1, 0, 32   # 0x6458
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x645c
        LD_GLOBAL_IDX    R10, R0, R1, 0, 24   # 0x6460
        ST_LOCAL         R10, 152   # 0x6464
        LD_GLOBAL_IDX    R10, R0, R1, 0, 20   # 0x6468
        ST_LOCAL         R10, 148   # 0x646c
        LD_GLOBAL_IDX    R14, R0, R1, 0, 16   # 0x6470
        LD_GLOBAL_IDX    R1, R0, R6, 0, 0   # 0x6474
        LD_LOCAL         R6, 108   # 0x6478
        C_FMUL           R9, R5   # 0x647c
        C_FMUL           R6, R5   # 0x647e
        C_FMUL           R12, R5   # 0x6480
        LD_LOCAL         R5, 20   # 0x6482
L6486:  LD_LOCAL         R0, 160   # 0x6486
        C_FMUL           R0, R4   # 0x648a
        ST_LOCAL         R0, 12   # 0x648c
        LD_LOCAL         R0, 164   # 0x6490
        C_FMUL           R0, R2   # 0x6494
        ST_LOCAL         R0, 48   # 0x6496
        LD_LOCAL         R0, 156   # 0x649a
        C_FMUL           R0, R3   # 0x649e
        ST_LOCAL         R0, 40   # 0x64a0
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x64a4
        MOVI             R10, 2   # 0x64a8
        ST_LOCAL         R12, 92   # 0x64ac
        ST_LOCAL         R6, 108   # 0x64b0
        ST_LOCAL         R9, 112   # 0x64b4
        BRA_PRED         5, L64d0   # 0x64b8
        LD_LOCAL         R0, 124   # 0x64bc
        LD_LOCAL         R1, 128   # 0x64c0
        LD_LOCAL         R2, 132   # 0x64c4
        LD_LOCAL         R4, 24   # 0x64c8
        BRA              L6fb0   # 0x64cc
L64d0:  ST_LOCAL         R1, 76   # 0x64d0
        C_MOV            R0, R5   # 0x64d4
        C_FMUL           R0, R12   # 0x64d6
        LD_LOCAL         R7, 16   # 0x64d8
        FFMA_ACC_F0      R0, R6, R7   # 0x64dc
        LD_LOCAL         R4, 24   # 0x64de
        FFMA_ACC_F0      R0, R9, R4   # 0x64e2
        ST_LOCAL         R0, 80   # 0x64e4
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x64e8
        FNEG_F0          R0, R9, R0, R0   # 0x64ec
        MOV_P            R0, 1, R9, R0, R0   # 0x64f0
        ST_LOCAL         R0, 68   # 0x64f4
        FNEG_F0          R0, R6, R0, R0   # 0x64f8
        MOV_P            R0, 1, R6, R0, R0   # 0x64fc
        ST_LOCAL         R0, 64   # 0x6500
        FNEG_F0          R3, R12, R0, R0   # 0x6504
        MOV_P            R3, 1, R12, R0, R0   # 0x6508
        LD_LOCAL         R2, 120   # 0x650c
        SETP_LT_U_NPI    P1, R0, R2, 3   # 0x6510
        BRA_PRED         1, L6788   # 0x6514
        ST_LOCAL         R3, 72   # 0x6518
        LD_LOCAL         R1, 148   # 0x651c
        LD_LOCAL         R0, 152   # 0x6520
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x6524
        C_MOV            R4, R0   # 0x6528
        MOV_P            R4, 1, R1, R0, R0   # 0x652a
        SETP_LT_F_NP     P1, R0, R0, R14   # 0x652e
        C_MOV            R2, R4   # 0x6532
        MOV_P            R2, 1, R14, R0, R0   # 0x6534
        SETP_LT_F_NP     P1, R0, R1, R14   # 0x6538
        MOV_P            R4, 1, R2, R0, R0   # 0x653c
        LD_LOCAL         R3, 168   # 0x6540
        C_MOV            R2, R3   # 0x6544
        C_SHLI           R2, 13   # 0x6546
        C_XOR            R2, R3   # 0x6548
        SHRI             R3, R2, 17   # 0x654a
        XOR              R2, R3, R2, R0   # 0x654e
        C_MOV            R3, R2   # 0x6552
        C_SHLI           R3, 5   # 0x6554
        XOR              R2, R3, R2, R0   # 0x6556
        ST_LOCAL         R2, 168   # 0x655a
        C_SHRI           R2, 8   # 0x655e
        CVT_F32_U32      R5, R2, R0, R0   # 0x6560
        MOVI48           R2, 864026624   # 0x6564
        C_FMUL           R5, R2   # 0x656a
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x656c
        BRA_PRED         1, L6774   # 0x6570
        FABS_F0          R3, R4, R0, R0   # 0x6574
        C_FMUL           R3, R13   # 0x6578
        AND              R2, R4, R11, R0   # 0x657a
        MOVI48           R6, 8388608   # 0x657e
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x6584
        ST_PRED_LOCAL    2, 228   # 0x6588
        C_MOV            R7, R2   # 0x658c
        MOV_P            R7, 1, R3, R0, R0   # 0x658e
        MOVI48           R3, 8388607   # 0x6592
        AND              R3, R7, R3, R0   # 0x6598
        MOVI48           R6, 1065353216   # 0x659c
        OR               R8, R3, R6, R0   # 0x65a2
        RCP_F32          R9, R8, R0, R0   # 0x65a6
        FNEG_F0          R3, R8, R0, R0   # 0x65aa
        FFMA_F0          R10, R3, R9, R6   # 0x65ae
        FFMA_ACC_F0      R9, R9, R10   # 0x65b2
        FFMA_F0          R10, R3, R9, R6   # 0x65b4
        FFMA_ACC_F0      R9, R9, R10   # 0x65b8
        FFMA_F0          R10, R3, R9, R6   # 0x65ba
        FFMA_ACC_F0      R9, R10, R9   # 0x65be
        ADDI             R10, R9, -1   # 0x65c0
        FSUB             R11, R9, R10, R0   # 0x65c4
        ST_LOCAL         R14, 116   # 0x65c8
        MOVI48           R14, 1056964608   # 0x65cc
        C_FMUL           R11, R14   # 0x65d2
        FFMA_F0          R12, R3, R9, R6   # 0x65d4
        FFMA_F0          R8, R8, R11, R12   # 0x65d8
        ANDI             R11, R9, 1   # 0x65dc
        SETP_NE_NPI      P2, R0, R11, 0   # 0x65e0
        C_MOV            R11, R9   # 0x65e4
        MOV_P            R11, 2, R10, R0, R0   # 0x65e6
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x65ea
        C_MOV            R13, R9   # 0x65ee
        MOV_P            R13, 1, R11, R0, R0   # 0x65f0
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x65f4
        MOV_P            R13, 1, R10, R0, R0   # 0x65f8
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x65fc
        C_MOV            R8, R9   # 0x6600
        MOV_P            R8, 1, R13, R0, R0   # 0x6602
        ADDI             R10, R9, 1   # 0x6606
        FSUB             R9, R10, R9, R0   # 0x660a
        C_FMUL           R9, R14   # 0x660e
        C_MOV            R11, R8   # 0x6610
        MOV_P            R11, 2, R10, R0, R0   # 0x6612
        FFMA_F0          R9, R3, R9, R12   # 0x6616
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x661a
        C_MOV            R13, R8   # 0x661e
        MOV_P            R13, 1, R11, R0, R0   # 0x6620
        MOVI             R11, 0   # 0x6624
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x6628
        MOV_P            R13, 1, R10, R0, R0   # 0x662c
        SETP_LT_F_NP     P1, R0, R11, R12   # 0x6630
        MOV_P            R8, 1, R13, R0, R0   # 0x6634
        SHRI             R7, R7, 23   # 0x6638
        MOVI             R10, 0   # 0x663c
        MOVI             R9, 0   # 0x6640
        MOVI             R12, 24   # 0x6644
        LD_PRED_LOCAL    2, 228   # 0x6648
        MOV_P            R9, 1, R12, R0, R0   # 0x664c
        SUB              R7, R9, R7, R0   # 0x6650
        SHRI             R9, R8, 23   # 0x6654
        ADD              R7, R9, R7, R0   # 0x6658
        MOVI48           R9, 4294967170   # 0x665c
        C_SUB            R9, R7   # 0x6662
        SETP_LT_NP       P1, R0, R12, R9   # 0x6664
        ST_PRED_LOCAL    2, 228   # 0x6668
        MOV_P            R9, 1, R12, R0, R0   # 0x666c
        FFMA_F0          R11, R3, R8, R6   # 0x6670
        MOVI48           R3, 8388607   # 0x6674
        C_AND            R8, R3   # 0x667a
        ADDI             R3, R9, -1   # 0x667c
        MOVI             R13, 1   # 0x6680
        SHL              R12, R13, R3, R0   # 0x6684
        C_SHL            R13, R9   # 0x6688
        MOVI48           R3, 8388608   # 0x668a
        OR               R14, R8, R3, R0   # 0x6690
        SHR              R3, R14, R9, R0   # 0x6694
        ADDI             R9, R13, -1   # 0x6698
        AND              R9, R14, R9, R0   # 0x669c
        LD_LOCAL         R14, 116   # 0x66a0
        SETP_LT_U_NP     P1, R0, R12, R9   # 0x66a4
        ST_PRED_LOCAL    2, 232   # 0x66a8
        MOVI48           R13, 1266679808   # 0x66ac
        SETP_EQ_NP       P1, R0, R9, R12   # 0x66b2
        ST_PRED_LOCAL    2, 236   # 0x66b6
        LD_LOCAL         R12, 92   # 0x66ba
        SHLI             R9, R7, 23   # 0x66be
        OR               R8, R9, R8, R0   # 0x66c2
        ANDI             R9, R3, 1   # 0x66c6
        SETP_NE_NPI      P1, R0, R9, 0   # 0x66ca
        ST_PRED_LOCAL    2, 240   # 0x66ce
        MOVI             R9, 0   # 0x66d2
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x66d6
        ST_PRED_LOCAL    2, 244   # 0x66da
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x66de
        MOVI48           R11, 2147483647   # 0x66e2
        LD_PRED_LOCAL    4, 236   # 0x66e8
        PAND             P1, 1, 2   # 0x66ec
        LD_PRED_LOCAL    4, 240   # 0x66ee
        POR              P1, 2, 1   # 0x66f2
        LD_PRED_LOCAL    4, 232   # 0x66f4
        PAND             P1, 2, 1   # 0x66f8
        C_ADD            R8, R6   # 0x66fa
        LD_PRED_LOCAL    4, 228   # 0x66fc
        POR              P1, 2, 1   # 0x6700
        ADDI_P           R3, 1, R3, 1   # 0x6702
        LD_PRED_LOCAL    2, 228   # 0x6706
        MOV_P            R3, 1, R10, R0, R0   # 0x670a
        MOVI48           R6, 4294967169   # 0x670e
        SETP_LT_NP       P1, R0, R6, R7   # 0x6714
        LD_LOCAL         R9, 112   # 0x6718
        MOV_P            R3, 1, R8, R0, R0   # 0x671c
        MOVI48           R8, 1065353216   # 0x6720
        MOVI             R6, 127   # 0x6726
        SETP_LT_NP       P1, R0, R6, R7   # 0x672a
        MOVI48           R6, 2139095040   # 0x672e
        MOV_P            R3, 1, R6, R0, R0   # 0x6734
        SETP_EQ_NP       P1, R0, R2, R6   # 0x6738
        MOV_P            R3, 1, R10, R0, R0   # 0x673c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6740
        LD_LOCAL         R7, 16   # 0x6744
        MOV_P            R3, 1, R6, R0, R0   # 0x6748
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x674c
        LD_LOCAL         R6, 108   # 0x6750
        MOVI48           R2, 2147483648   # 0x6754
        AND              R2, R4, R2, R0   # 0x675a
        OR               R2, R3, R2, R0   # 0x675e
        MOV_P            R2, 1, R11, R0, R0   # 0x6762
        C_FMUL           R14, R2   # 0x6766
        C_FMUL           R1, R2   # 0x6768
        ST_LOCAL         R1, 148   # 0x676a
        C_FMUL           R0, R2   # 0x676e
        ST_LOCAL         R0, 152   # 0x6770
L6774:  SETP_LE_F_NP     P1, R0, R4, R5   # 0x6774
        LD_LOCAL         R5, 20   # 0x6778
        LD_LOCAL         R4, 24   # 0x677c
        LD_LOCAL         R3, 72   # 0x6780
        BRA_PRED         1, L6fa4   # 0x6784
L6788:  LD_LOCAL         R2, 156   # 0x6788
        LD_LOCAL         R0, 152   # 0x678c
        C_FMUL           R2, R0   # 0x6790
        ST_LOCAL         R2, 156   # 0x6792
        LD_LOCAL         R2, 160   # 0x6796
        LD_LOCAL         R1, 148   # 0x679a
        C_FMUL           R2, R1   # 0x679e
        ST_LOCAL         R2, 160   # 0x67a0
        LD_LOCAL         R2, 164   # 0x67a4
        C_FMUL           R2, R14   # 0x67a8
        ST_LOCAL         R2, 164   # 0x67aa
        LD_LOCAL         R0, 76   # 0x67ae
        SETP_EQ_NPI      P1, R0, R0, 1   # 0x67b2
        BRA_PRED         1, L6f5a   # 0x67b6
        SETP_NE_NPI      P1, R0, R0, 0   # 0x67ba
        LD_LOCAL         R10, 52   # 0x67be
        BRA_PRED         1, L6ff4   # 0x67c2
        C_MOV            R11, R3   # 0x67c6
        ST_LOCAL         R14, 116   # 0x67c8
        MOVI48           R4, 864026624   # 0x67cc
        MOVI48           R5, 3212836864   # 0x67d2
        LD_LOCAL         R6, 168   # 0x67d8
L67dc:  C_MOV            R0, R6   # 0x67dc
        C_SHLI           R0, 13   # 0x67de
        C_XOR            R0, R6   # 0x67e0
        SHRI             R1, R0, 17   # 0x67e2
        XOR              R0, R1, R0, R0   # 0x67e6
        C_MOV            R1, R0   # 0x67ea
        C_SHLI           R1, 5   # 0x67ec
        C_XOR            R1, R0   # 0x67ee
        C_MOV            R0, R1   # 0x67f0
        C_SHLI           R0, 13   # 0x67f2
        C_XOR            R0, R1   # 0x67f4
        SHRI             R2, R0, 17   # 0x67f6
        XOR              R0, R2, R0, R0   # 0x67fa
        C_MOV            R2, R0   # 0x67fe
        C_SHLI           R2, 5   # 0x6800
        XOR              R6, R2, R0, R0   # 0x6802
        C_SHRI           R1, 8   # 0x6806
        C_MOV            R0, R6   # 0x6808
        C_SHRI           R0, 8   # 0x680a
        CVT_F32_U32      R0, R0, R0, R0   # 0x680c
        CVT_F32_U32      R1, R1, R0, R0   # 0x6810
        C_FMUL           R0, R4   # 0x6814
        C_FMUL           R1, R4   # 0x6816
        C_FADD           R0, R0   # 0x6818
        C_FADD           R1, R1   # 0x681a
        C_FADD           R0, R5   # 0x681c
        C_FADD           R1, R5   # 0x681e
        C_MOV            R2, R0   # 0x6820
        C_FMUL           R2, R2   # 0x6822
        FFMA_ACC_F0      R2, R1, R1   # 0x6824
        SETP_LE_F_NP     P1, R0, R8, R2   # 0x6826
        BRA_PRED         1, L67dc   # 0x682a
        ST_LOCAL         R6, 168   # 0x682e
        MOVI48           R3, 1065353216   # 0x6832
        FSUB             R8, R3, R2, R0   # 0x6838
        C_MOV            R2, R8   # 0x683c
        C_FMUL           R2, R13   # 0x683e
        MOVI48           R3, 8388608   # 0x6840
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x6846
        MOVI48           R14, 8388608   # 0x684a
        C_MOV            R3, R8   # 0x6850
        MOV_P            R3, 1, R2, R0, R0   # 0x6852
        MOVI             R10, 0   # 0x6856
        MOVI             R2, 0   # 0x685a
        MOVI             R6, 24   # 0x685e
        MOV_P            R2, 1, R6, R0, R0   # 0x6862
        SHRI             R4, R3, 23   # 0x6866
        SUB              R2, R4, R2, R0   # 0x686a
        MOVI48           R4, 8388607   # 0x686e
        C_AND            R3, R4   # 0x6874
        ADDI             R2, R2, -127   # 0x6876
        ST_LOCAL         R2, 24   # 0x687a
        C_ANDI           R2, 1   # 0x687e
        SHLI             R2, R2, 23   # 0x6880
        C_OR             R2, R3   # 0x6884
        MOVI48           R3, 1065353216   # 0x6886
        C_ADD            R2, R3   # 0x688c
        RSQRT_F32        R3, R2, R0, R0   # 0x688e
        C_MOV            R4, R2   # 0x6892
        C_FMUL           R4, R3   # 0x6894
        MOVI48           R9, 1056964608   # 0x6896
        C_FMUL           R3, R9   # 0x689c
        FNEG_F0          R7, R4, R0, R0   # 0x689e
        FFMA_F0          R7, R7, R3, R9   # 0x68a2
        FFMA_ACC_F0      R4, R4, R7   # 0x68a6
        FNEG_F0          R9, R4, R0, R0   # 0x68a8
        FFMA_ACC_F0      R2, R9, R4   # 0x68ac
        FFMA_ACC_F0      R3, R3, R7   # 0x68ae
        FFMA_F0          R2, R2, R3, R4   # 0x68b0
        ST_LOCAL         R2, 28   # 0x68b4
        FABS_F0          R2, R12, R0, R0   # 0x68b8
        MOVI48           R3, 1036831949   # 0x68bc
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x68c2
        MOVI48           R3, 1065353216   # 0x68c6
        MOVI             R5, 0   # 0x68cc
        MOV_P            R3, 1, R5, R0, R0   # 0x68d0
        MOVI             R4, 0   # 0x68d4
        MOVI48           R2, 1065353216   # 0x68d8
        MOV_P            R4, 1, R2, R0, R0   # 0x68de
        C_MOV            R2, R4   # 0x68e2
        ST_LOCAL         R11, 72   # 0x68e4
        C_FMUL           R2, R11   # 0x68e8
        C_MOV            R9, R3   # 0x68ea
        LD_LOCAL         R7, 64   # 0x68ec
        C_FMUL           R9, R7   # 0x68f0
        FSUB             R12, R9, R2, R0   # 0x68f2
        ST_LOCAL         R12, 20   # 0x68f6
        LD_LOCAL         R2, 68   # 0x68fa
        C_FMUL           R3, R2   # 0x68fe
        C_MOV            R9, R11   # 0x6900
        C_FMUL           R9, R5   # 0x6902
        FSUB             R3, R9, R3, R0   # 0x6904
        ST_LOCAL         R3, 16   # 0x6908
        C_FMUL           R4, R2   # 0x690c
        C_MOV            R9, R7   # 0x690e
        C_FMUL           R9, R5   # 0x6910
        FSUB             R4, R4, R9, R0   # 0x6912
        C_MOV            R9, R4   # 0x6916
        C_FMUL           R9, R9   # 0x6918
        FFMA_ACC_F0      R9, R3, R3   # 0x691a
        FFMA_ACC_F0      R9, R12, R12   # 0x691c
        C_MOV            R11, R9   # 0x691e
        C_FMUL           R11, R13   # 0x6920
        SETP_LT_U_NP     P1, R0, R9, R14   # 0x6922
        C_MOV            R12, R9   # 0x6926
        MOV_P            R12, 1, R11, R0, R0   # 0x6928
        MOVI             R11, 0   # 0x692c
        MOV_P            R11, 1, R6, R0, R0   # 0x6930
        SHRI             R13, R12, 23   # 0x6934
        SUB              R11, R13, R11, R0   # 0x6938
        MOVI48           R2, 8388607   # 0x693c
        C_AND            R12, R2   # 0x6942
        ADDI             R11, R11, -127   # 0x6944
        ANDI             R13, R11, 1   # 0x6948
        SHLI             R13, R13, 23   # 0x694c
        OR               R12, R13, R12, R0   # 0x6950
        MOVI48           R3, 1065353216   # 0x6954
        C_ADD            R12, R3   # 0x695a
        RSQRT_F32        R13, R12, R0, R0   # 0x695c
        C_MOV            R14, R12   # 0x6960
        C_FMUL           R14, R13   # 0x6962
        MOVI48           R3, 1056964608   # 0x6964
        C_FMUL           R13, R3   # 0x696a
        FNEG_F0          R7, R14, R0, R0   # 0x696c
        FFMA_F0          R7, R7, R13, R3   # 0x6970
        FFMA_ACC_F0      R14, R14, R7   # 0x6974
        FNEG_F0          R6, R14, R0, R0   # 0x6976
        FFMA_F0          R6, R6, R14, R12   # 0x697a
        FFMA_F0          R7, R13, R7, R13   # 0x697e
        FFMA_F0          R6, R6, R7, R14   # 0x6982
        LD_LOCAL         R3, 24   # 0x6986
        ANDI             R5, R3, 1022   # 0x698a
        SHLI             R5, R5, 22   # 0x698e
        LD_LOCAL         R3, 28   # 0x6992
        ADD              R5, R3, R5, R0   # 0x6996
        MOVI48           R13, 2139095040   # 0x699a
        SETP_EQ_NP       P1, R0, R8, R13   # 0x69a0
        MOV_P            R5, 1, R8, R0, R0   # 0x69a4
        MOVI48           R3, 2147483647   # 0x69a8
        AND              R7, R8, R3, R0   # 0x69ae
        ST_LOCAL         R7, 24   # 0x69b2
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x69b6
        MOV_P            R5, 1, R8, R0, R0   # 0x69ba
        SETP_LT_NPI      P1, R0, R8, 0   # 0x69be
        C_MOV            R8, R5   # 0x69c2
        MOV_P            R8, 1, R3, R0, R0   # 0x69c4
        SETP_NE_NPI      P1, R0, R7, 0   # 0x69c8
        MOV_P            R5, 1, R8, R0, R0   # 0x69cc
        ANDI             R8, R11, 1022   # 0x69d0
        SHLI             R8, R8, 22   # 0x69d4
        ADD              R8, R6, R8, R0   # 0x69d8
        SETP_EQ_NP       P1, R0, R9, R13   # 0x69dc
        MOV_P            R8, 1, R9, R0, R0   # 0x69e0
        AND              R6, R9, R3, R0   # 0x69e4
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x69e8
        MOV_P            R8, 1, R9, R0, R0   # 0x69ec
        SETP_LT_NPI      P1, R0, R9, 0   # 0x69f0
        C_MOV            R9, R8   # 0x69f4
        MOV_P            R9, 1, R3, R0, R0   # 0x69f6
        SETP_NE_NPI      P1, R0, R6, 0   # 0x69fa
        MOV_P            R8, 1, R9, R0, R0   # 0x69fe
        SETP_LT_U_NP     P1, R0, R13, R6   # 0x6a02
        MOV_P            R8, 1, R3, R0, R0   # 0x6a06
        AND              R9, R8, R3, R0   # 0x6a0a
        C_MOV            R6, R9   # 0x6a0e
        MOVI48           R3, 1266679808   # 0x6a10
        C_FMUL           R6, R3   # 0x6a16
        MOVI48           R3, 8388608   # 0x6a18
        SETP_LT_U_NP     P1, R0, R9, R3   # 0x6a1e
        ST_PRED_LOCAL    2, 228   # 0x6a22
        C_MOV            R12, R9   # 0x6a26
        MOV_P            R12, 1, R6, R0, R0   # 0x6a28
        AND              R6, R12, R2, R0   # 0x6a2c
        MOVI48           R2, 1065353216   # 0x6a30
        C_OR             R6, R2   # 0x6a36
        RCP_F32          R13, R6, R0, R0   # 0x6a38
        FNEG_F0          R11, R6, R0, R0   # 0x6a3c
        FFMA_F0          R14, R11, R13, R2   # 0x6a40
        FFMA_ACC_F0      R13, R13, R14   # 0x6a44
        FFMA_F0          R14, R11, R13, R2   # 0x6a46
        FFMA_ACC_F0      R13, R13, R14   # 0x6a4a
        FFMA_F0          R14, R11, R13, R2   # 0x6a4c
        FFMA_F0          R14, R14, R13, R13   # 0x6a50
        ADDI             R13, R14, -1   # 0x6a54
        FSUB             R2, R14, R13, R0   # 0x6a58
        MOVI48           R3, 1056964608   # 0x6a5c
        C_FMUL           R2, R3   # 0x6a62
        MOVI48           R3, 1065353216   # 0x6a64
        FFMA_ACC_F0      R3, R11, R14   # 0x6a6a
        FFMA_F0          R2, R6, R2, R3   # 0x6a6c
        ANDI             R6, R14, 1   # 0x6a70
        SETP_NE_NPI      P2, R0, R6, 0   # 0x6a74
        C_MOV            R6, R14   # 0x6a78
        MOV_P            R6, 2, R13, R0, R0   # 0x6a7a
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x6a7e
        C_MOV            R7, R14   # 0x6a82
        MOV_P            R7, 1, R6, R0, R0   # 0x6a84
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x6a88
        MOV_P            R7, 1, R13, R0, R0   # 0x6a8c
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x6a90
        C_MOV            R13, R14   # 0x6a94
        MOV_P            R13, 1, R7, R0, R0   # 0x6a96
        ADDI             R2, R14, 1   # 0x6a9a
        FSUB             R6, R2, R14, R0   # 0x6a9e
        C_MOV            R7, R13   # 0x6aa2
        MOV_P            R7, 2, R2, R0, R0   # 0x6aa4
        MOVI48           R14, 1056964608   # 0x6aa8
        C_FMUL           R6, R14   # 0x6aae
        FFMA_F0          R6, R11, R6, R3   # 0x6ab0
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6ab4
        C_MOV            R14, R13   # 0x6ab8
        MOV_P            R14, 1, R7, R0, R0   # 0x6aba
        MOVI             R7, 0   # 0x6abe
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x6ac2
        MOV_P            R14, 1, R2, R0, R0   # 0x6ac6
        SETP_LT_F_NP     P1, R0, R7, R3   # 0x6aca
        MOV_P            R13, 1, R14, R0, R0   # 0x6ace
        SHRI             R2, R12, 23   # 0x6ad2
        MOVI             R3, 0   # 0x6ad6
        MOVI             R6, 24   # 0x6ada
        LD_PRED_LOCAL    2, 228   # 0x6ade
        MOV_P            R3, 1, R6, R0, R0   # 0x6ae2
        SUB              R2, R3, R2, R0   # 0x6ae6
        SHRI             R3, R13, 23   # 0x6aea
        ADD              R12, R3, R2, R0   # 0x6aee
        MOVI48           R2, 4294967170   # 0x6af2
        C_SUB            R2, R12   # 0x6af8
        SETP_LT_NP       P1, R0, R6, R2   # 0x6afa
        ST_PRED_LOCAL    2, 228   # 0x6afe
        MOV_P            R2, 1, R6, R0, R0   # 0x6b02
        MOVI             R14, 1   # 0x6b06
        SHL              R3, R14, R2, R0   # 0x6b0a
        ADDI             R3, R3, -1   # 0x6b0e
        MOVI48           R6, 1065353216   # 0x6b12
        FFMA_ACC_F0      R6, R11, R13   # 0x6b18
        MOVI48           R7, 8388607   # 0x6b1a
        AND              R7, R13, R7, R0   # 0x6b20
        MOVI48           R11, 8388608   # 0x6b24
        OR               R11, R7, R11, R0   # 0x6b2a
        AND              R3, R11, R3, R0   # 0x6b2e
        C_SHR            R11, R2   # 0x6b32
        ADDI             R2, R2, -1   # 0x6b34
        SHL              R2, R14, R2, R0   # 0x6b38
        SETP_LT_U_NP     P1, R0, R2, R3   # 0x6b3c
        ST_PRED_LOCAL    2, 232   # 0x6b40
        MOVI48           R13, 1266679808   # 0x6b44
        SETP_EQ_NP       P1, R0, R3, R2   # 0x6b4a
        ST_PRED_LOCAL    2, 236   # 0x6b4e
        SHLI             R2, R12, 23   # 0x6b52
        C_OR             R2, R7   # 0x6b56
        ANDI             R3, R11, 1   # 0x6b58
        SETP_NE_NPI      P1, R0, R3, 0   # 0x6b5c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6b60
        PAND             P1, 2, 1   # 0x6b64
        MOVI             R3, 0   # 0x6b66
        SETP_LT_F_NP     P2, R0, R3, R6   # 0x6b6a
        POR              P1, 2, 1   # 0x6b6e
        LD_PRED_LOCAL    4, 232   # 0x6b70
        PAND             P1, 2, 1   # 0x6b74
        LD_PRED_LOCAL    4, 228   # 0x6b76
        POR              P1, 2, 1   # 0x6b7a
        ADDI_P           R11, 1, R11, 1   # 0x6b7c
        LD_PRED_LOCAL    2, 228   # 0x6b80
        MOV_P            R11, 1, R10, R0, R0   # 0x6b84
        MOVI48           R3, 1065353216   # 0x6b88
        C_ADD            R2, R3   # 0x6b8e
        MOVI48           R3, 4294967169   # 0x6b90
        SETP_LT_NP       P1, R0, R3, R12   # 0x6b96
        MOV_P            R11, 1, R2, R0, R0   # 0x6b9a
        MOVI             R2, 127   # 0x6b9e
        SETP_LT_NP       P1, R0, R2, R12   # 0x6ba2
        MOVI48           R3, 2139095040   # 0x6ba6
        MOV_P            R11, 1, R3, R0, R0   # 0x6bac
        SETP_EQ_NP       P1, R0, R9, R3   # 0x6bb0
        MOV_P            R11, 1, R10, R0, R0   # 0x6bb4
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x6bb8
        MOV_P            R11, 1, R3, R0, R0   # 0x6bbc
        MOVI48           R2, 2147483648   # 0x6bc0
        AND              R2, R8, R2, R0   # 0x6bc6
        OR               R2, R11, R2, R0   # 0x6bca
        MOVI48           R6, 2147483647   # 0x6bce
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x6bd4
        MOV_P            R2, 1, R6, R0, R0   # 0x6bd8
        LD_LOCAL         R12, 20   # 0x6bdc
        C_FMUL           R12, R2   # 0x6be0
        LD_LOCAL         R11, 16   # 0x6be2
        C_FMUL           R11, R2   # 0x6be6
        C_FMUL           R4, R2   # 0x6be8
        LD_LOCAL         R14, 64   # 0x6bea
        C_MOV            R2, R14   # 0x6bee
        C_FMUL           R2, R4   # 0x6bf0
        LD_LOCAL         R6, 72   # 0x6bf2
        C_MOV            R3, R6   # 0x6bf6
        C_FMUL           R3, R11   # 0x6bf8
        FSUB             R2, R3, R2, R0   # 0x6bfa
        C_MOV            R3, R6   # 0x6bfe
        C_MOV            R8, R6   # 0x6c00
        C_FMUL           R3, R12   # 0x6c02
        LD_LOCAL         R7, 68   # 0x6c04
        C_MOV            R6, R7   # 0x6c08
        C_FMUL           R6, R4   # 0x6c0a
        FSUB             R3, R6, R3, R0   # 0x6c0c
        C_MOV            R6, R7   # 0x6c10
        C_MOV            R9, R7   # 0x6c12
        C_FMUL           R6, R11   # 0x6c14
        C_MOV            R7, R14   # 0x6c16
        C_FMUL           R7, R12   # 0x6c18
        FSUB             R6, R7, R6, R0   # 0x6c1a
        C_FMUL           R12, R1   # 0x6c1e
        C_FMUL           R11, R1   # 0x6c20
        C_FMUL           R4, R1   # 0x6c22
        FFMA_F0          R1, R6, R0, R4   # 0x6c24
        FFMA_F0          R3, R3, R0, R11   # 0x6c28
        MOVI48           R11, 2147483647   # 0x6c2c
        FFMA_F0          R0, R2, R0, R12   # 0x6c32
        MOVI48           R2, 953267991   # 0x6c36
        LD_LOCAL         R4, 52   # 0x6c3c
        FFMA_ACC_F0      R4, R9, R2   # 0x6c40
        ST_LOCAL         R4, 28   # 0x6c42
        LD_LOCAL         R4, 60   # 0x6c46
        FFMA_ACC_F0      R4, R14, R2   # 0x6c4a
        ST_LOCAL         R4, 32   # 0x6c4c
        LD_LOCAL         R4, 56   # 0x6c50
        FFMA_F0          R2, R8, R2, R4   # 0x6c54
        ST_LOCAL         R2, 36   # 0x6c58
        LD_LOCAL         R2, 24   # 0x6c5c
        MOVI48           R4, 2139095040   # 0x6c60
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x6c66
        MOV_P            R5, 1, R11, R0, R0   # 0x6c6a
        FFMA_F0          R2, R9, R5, R0   # 0x6c6e
        ST_LOCAL         R2, 24   # 0x6c72
        FFMA_F0          R12, R14, R5, R3   # 0x6c76
        FFMA_F0          R14, R8, R5, R1   # 0x6c7a
        C_MOV            R0, R14   # 0x6c7e
        C_FMUL           R0, R0   # 0x6c80
        FFMA_ACC_F0      R0, R12, R12   # 0x6c82
        FFMA_F0          R1, R2, R2, R0   # 0x6c84
        C_MOV            R0, R1   # 0x6c88
        C_FMUL           R0, R13   # 0x6c8a
        MOVI48           R7, 8388608   # 0x6c8c
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x6c92
        C_MOV            R2, R1   # 0x6c96
        MOV_P            R2, 1, R0, R0, R0   # 0x6c98
        MOVI             R0, 0   # 0x6c9c
        MOVI             R3, 24   # 0x6ca0
        MOV_P            R0, 1, R3, R0, R0   # 0x6ca4
        SHRI             R3, R2, 23   # 0x6ca8
        SUB              R0, R3, R0, R0   # 0x6cac
        MOVI48           R8, 8388607   # 0x6cb0
        C_AND            R2, R8   # 0x6cb6
        ADDI             R0, R0, -127   # 0x6cb8
        ANDI             R3, R0, 1   # 0x6cbc
        SHLI             R3, R3, 23   # 0x6cc0
        OR               R2, R3, R2, R0   # 0x6cc4
        MOVI48           R3, 1065353216   # 0x6cc8
        C_ADD            R2, R3   # 0x6cce
        RSQRT_F32        R3, R2, R0, R0   # 0x6cd0
        C_MOV            R4, R2   # 0x6cd4
        C_FMUL           R4, R3   # 0x6cd6
        MOVI48           R6, 1056964608   # 0x6cd8
        C_FMUL           R3, R6   # 0x6cde
        FNEG_F0          R5, R4, R0, R0   # 0x6ce0
        FFMA_F0          R5, R5, R3, R6   # 0x6ce4
        MOVI48           R9, 1056964608   # 0x6ce8
        FFMA_ACC_F0      R4, R4, R5   # 0x6cee
        FNEG_F0          R6, R4, R0, R0   # 0x6cf0
        FFMA_ACC_F0      R2, R6, R4   # 0x6cf4
        FFMA_ACC_F0      R3, R3, R5   # 0x6cf6
        FFMA_F0          R2, R2, R3, R4   # 0x6cf8
        ANDI             R0, R0, 1022   # 0x6cfc
        SHLI             R0, R0, 22   # 0x6d00
        ADD              R0, R2, R0, R0   # 0x6d04
        MOVI48           R4, 2139095040   # 0x6d08
        SETP_EQ_NP       P1, R0, R1, R4   # 0x6d0e
        MOV_P            R0, 1, R1, R0, R0   # 0x6d12
        AND              R2, R1, R11, R0   # 0x6d16
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6d1a
        MOV_P            R0, 1, R1, R0, R0   # 0x6d1e
        SETP_LT_NPI      P1, R0, R1, 0   # 0x6d22
        C_MOV            R1, R0   # 0x6d26
        MOV_P            R1, 1, R11, R0, R0   # 0x6d28
        SETP_NE_NPI      P1, R0, R2, 0   # 0x6d2c
        MOV_P            R0, 1, R1, R0, R0   # 0x6d30
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x6d34
        MOV_P            R0, 1, R11, R0, R0   # 0x6d38
        AND              R1, R0, R11, R0   # 0x6d3c
        C_MOV            R2, R1   # 0x6d40
        C_FMUL           R2, R13   # 0x6d42
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x6d44
        ST_PRED_LOCAL    2, 228   # 0x6d48
        C_MOV            R3, R1   # 0x6d4c
        MOV_P            R3, 1, R2, R0, R0   # 0x6d4e
        AND              R2, R3, R8, R0   # 0x6d52
        MOVI48           R4, 1065353216   # 0x6d56
        OR               R4, R2, R4, R0   # 0x6d5c
        RCP_F32          R5, R4, R0, R0   # 0x6d60
        FNEG_F0          R2, R4, R0, R0   # 0x6d64
        MOVI48           R6, 1065353216   # 0x6d68
        FFMA_ACC_F0      R6, R2, R5   # 0x6d6e
        FFMA_ACC_F0      R5, R5, R6   # 0x6d70
        MOVI48           R6, 1065353216   # 0x6d72
        FFMA_ACC_F0      R6, R2, R5   # 0x6d78
        FFMA_ACC_F0      R5, R5, R6   # 0x6d7a
        MOVI48           R6, 1065353216   # 0x6d7c
        FFMA_ACC_F0      R6, R2, R5   # 0x6d82
        FFMA_ACC_F0      R5, R6, R5   # 0x6d84
        ADDI             R6, R5, -1   # 0x6d86
        FSUB             R7, R5, R6, R0   # 0x6d8a
        C_FMUL           R7, R9   # 0x6d8e
        MOVI48           R8, 1065353216   # 0x6d90
        FFMA_ACC_F0      R8, R2, R5   # 0x6d96
        FFMA_F0          R4, R4, R7, R8   # 0x6d98
        ANDI             R7, R5, 1   # 0x6d9c
        SETP_NE_NPI      P2, R0, R7, 0   # 0x6da0
        C_MOV            R7, R5   # 0x6da4
        MOV_P            R7, 2, R6, R0, R0   # 0x6da6
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x6daa
        C_MOV            R9, R5   # 0x6dae
        MOV_P            R9, 1, R7, R0, R0   # 0x6db0
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x6db4
        MOV_P            R9, 1, R6, R0, R0   # 0x6db8
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x6dbc
        C_MOV            R4, R5   # 0x6dc0
        MOV_P            R4, 1, R9, R0, R0   # 0x6dc2
        ADDI             R6, R5, 1   # 0x6dc6
        FSUB             R5, R6, R5, R0   # 0x6dca
        MOVI48           R7, 1056964608   # 0x6dce
        C_FMUL           R5, R7   # 0x6dd4
        C_MOV            R7, R4   # 0x6dd6
        MOV_P            R7, 2, R6, R0, R0   # 0x6dd8
        FFMA_F0          R5, R2, R5, R8   # 0x6ddc
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x6de0
        C_MOV            R9, R4   # 0x6de4
        MOV_P            R9, 1, R7, R0, R0   # 0x6de6
        MOVI             R7, 0   # 0x6dea
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x6dee
        MOV_P            R9, 1, R6, R0, R0   # 0x6df2
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x6df6
        MOV_P            R4, 1, R9, R0, R0   # 0x6dfa
        SHRI             R3, R3, 23   # 0x6dfe
        MOVI             R5, 0   # 0x6e02
        MOVI             R6, 24   # 0x6e06
        LD_PRED_LOCAL    2, 228   # 0x6e0a
        MOV_P            R5, 1, R6, R0, R0   # 0x6e0e
        SUB              R3, R5, R3, R0   # 0x6e12
        SHRI             R5, R4, 23   # 0x6e16
        ADD              R3, R5, R3, R0   # 0x6e1a
        MOVI48           R5, 4294967170   # 0x6e1e
        C_SUB            R5, R3   # 0x6e24
        SETP_LT_NP       P1, R0, R6, R5   # 0x6e26
        ST_PRED_LOCAL    2, 228   # 0x6e2a
        MOVI             R6, 24   # 0x6e2e
        MOV_P            R5, 1, R6, R0, R0   # 0x6e32
        MOVI48           R6, 1065353216   # 0x6e36
        FFMA_ACC_F0      R6, R2, R4   # 0x6e3c
        MOVI48           R2, 8388607   # 0x6e3e
        C_AND            R4, R2   # 0x6e44
        ADDI             R2, R5, -1   # 0x6e46
        MOVI             R8, 1   # 0x6e4a
        SHL              R7, R8, R2, R0   # 0x6e4e
        C_SHL            R8, R5   # 0x6e52
        MOVI48           R2, 8388608   # 0x6e54
        OR               R9, R4, R2, R0   # 0x6e5a
        SHR              R2, R9, R5, R0   # 0x6e5e
        ADDI             R5, R8, -1   # 0x6e62
        AND              R5, R9, R5, R0   # 0x6e66
        SETP_LT_U_NP     P1, R0, R7, R5   # 0x6e6a
        ST_PRED_LOCAL    2, 232   # 0x6e6e
        MOVI48           R8, 1065353216   # 0x6e72
        SETP_EQ_NP       P1, R0, R5, R7   # 0x6e78
        ST_PRED_LOCAL    2, 236   # 0x6e7c
        SHLI             R5, R3, 23   # 0x6e80
        OR               R4, R5, R4, R0   # 0x6e84
        ANDI             R5, R2, 1   # 0x6e88
        SETP_NE_NPI      P1, R0, R5, 0   # 0x6e8c
        ST_PRED_LOCAL    2, 240   # 0x6e90
        MOVI             R5, 0   # 0x6e94
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x6e98
        ST_PRED_LOCAL    2, 244   # 0x6e9c
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6ea0
        LD_PRED_LOCAL    4, 236   # 0x6ea4
        PAND             P1, 1, 2   # 0x6ea8
        LD_PRED_LOCAL    4, 240   # 0x6eaa
        POR              P1, 2, 1   # 0x6eae
        LD_PRED_LOCAL    4, 232   # 0x6eb0
        PAND             P1, 2, 1   # 0x6eb4
        C_ADD            R4, R8   # 0x6eb6
        LD_PRED_LOCAL    4, 228   # 0x6eb8
        POR              P1, 2, 1   # 0x6ebc
        ADDI_P           R2, 1, R2, 1   # 0x6ebe
        LD_PRED_LOCAL    2, 228   # 0x6ec2
        MOV_P            R2, 1, R10, R0, R0   # 0x6ec6
        MOVI48           R5, 4294967169   # 0x6eca
        SETP_LT_NP       P1, R0, R5, R3   # 0x6ed0
        MOV_P            R2, 1, R4, R0, R0   # 0x6ed4
        LD_LOCAL         R4, 24   # 0x6ed8
        MOVI             R5, 127   # 0x6edc
        SETP_LT_NP       P1, R0, R5, R3   # 0x6ee0
        MOVI48           R5, 2139095040   # 0x6ee4
        MOV_P            R2, 1, R5, R0, R0   # 0x6eea
        SETP_EQ_NP       P1, R0, R1, R5   # 0x6eee
        MOV_P            R2, 1, R10, R0, R0   # 0x6ef2
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x6ef6
        MOV_P            R2, 1, R5, R0, R0   # 0x6efa
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x6efe
        MOVI48           R1, 2147483648   # 0x6f02
        C_AND            R0, R1   # 0x6f08
        OR               R0, R2, R0, R0   # 0x6f0a
        MOV_P            R0, 1, R11, R0, R0   # 0x6f0e
        C_FMUL           R4, R0   # 0x6f12
        C_FMUL           R12, R0   # 0x6f14
        ST_LOCAL         R12, 16   # 0x6f16
        C_FMUL           R14, R0   # 0x6f1a
        ST_LOCAL         R14, 20   # 0x6f1c
        LD_LOCAL         R0, 124   # 0x6f20
        LD_LOCAL         R1, 128   # 0x6f24
        LD_LOCAL         R2, 132   # 0x6f28
        LD_LOCAL         R14, 116   # 0x6f2c
        C_BRA            L6fb0   # 0x6f30
L6f32:  C_MOV            R12, R2   # 0x6f32
        MOVI48           R9, 1065353216   # 0x6f34
        MOVI             R8, 0   # 0x6f3a
        MOVI48           R14, 1061158912   # 0x6f3e
        MOVI48           R0, 1061158912   # 0x6f44
        ST_LOCAL         R0, 148   # 0x6f4a
        ST_LOCAL         R0, 152   # 0x6f4e
        MOVI             R6, 0   # 0x6f52
        BRA              L611a   # 0x6f56
L6f5a:  MOVI48           R1, 953267991   # 0x6f5a
        LD_LOCAL         R0, 52   # 0x6f60
        LD_LOCAL         R2, 68   # 0x6f64
        FFMA_ACC_F0      R0, R2, R1   # 0x6f68
        ST_LOCAL         R0, 28   # 0x6f6a
        LD_LOCAL         R0, 60   # 0x6f6e
        LD_LOCAL         R2, 64   # 0x6f72
        FFMA_ACC_F0      R0, R2, R1   # 0x6f76
        ST_LOCAL         R0, 32   # 0x6f78
        LD_LOCAL         R0, 56   # 0x6f7c
        FFMA_ACC_F0      R0, R3, R1   # 0x6f80
        ST_LOCAL         R0, 36   # 0x6f82
        MOVI48           R1, 3221225472   # 0x6f86
        LD_LOCAL         R0, 80   # 0x6f8c
        C_FMUL           R0, R1   # 0x6f90
        FFMA_ACC_F0      R4, R9, R0   # 0x6f92
        FFMA_ACC_F0      R7, R6, R0   # 0x6f94
        ST_LOCAL         R7, 16   # 0x6f96
        FFMA_ACC_F0      R5, R12, R0   # 0x6f9a
        ST_LOCAL         R5, 20   # 0x6f9c
        MOVI             R10, 0   # 0x6fa0
L6fa4:  LD_LOCAL         R0, 124   # 0x6fa4
        LD_LOCAL         R1, 128   # 0x6fa8
        LD_LOCAL         R2, 132   # 0x6fac
L6fb0:  LD_LOCAL         R3, 12   # 0x6fb0
        LD_LOCAL         R5, 40   # 0x6fb4
        LD_LOCAL         R6, 48   # 0x6fb8
L6fbc:  ST_LOCAL         R14, 116   # 0x6fbc
        C_FADD           R2, R6   # 0x6fc0
        ST_LOCAL         R2, 132   # 0x6fc2
        C_FADD           R1, R3   # 0x6fc6
        ST_LOCAL         R1, 128   # 0x6fc8
        C_FADD           R0, R5   # 0x6fcc
        ST_LOCAL         R0, 124   # 0x6fce
        ORI              R0, R10, 4   # 0x6fd2
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x6fd6
        BRA_PRED         5, L3e54   # 0x6fda
        LD_LOCAL         R0, 120   # 0x6fde
        C_ADDI           R0, 1   # 0x6fe2
        ST_LOCAL         R0, 120   # 0x6fe4
        SETP_NE_NPI      P1, R0, R0, 8   # 0x6fe8
        BRA_PRED         1, L4764   # 0x6fec
        BRA              L3e54   # 0x6ff0
L6ff4:  LD_LOCAL         R0, 80   # 0x6ff4
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6ff8
        C_MOV            R2, R3   # 0x6ffc
        MOVI48           R3, 1074790400   # 0x6ffe
        MOVI48           R1, 1055100474   # 0x7004
        MOV_P            R3, 1, R1, R0, R0   # 0x700a
        C_MOV            R1, R5   # 0x700e
        C_FMUL           R1, R2   # 0x7010
        LD_LOCAL         R11, 64   # 0x7012
        FFMA_ACC_F0      R1, R7, R11   # 0x7016
        LD_LOCAL         R11, 68   # 0x7018
        FFMA_F0          R11, R4, R11, R1   # 0x701c
        C_MOV            R1, R0   # 0x7020
        C_MOV            R0, R4   # 0x7022
        MOVI48           R4, 3221225472   # 0x7024
        C_FMUL           R1, R4   # 0x702a
        FFMA_F0          R4, R9, R1, R0   # 0x702c
        ST_LOCAL         R4, 76   # 0x7030
        FFMA_F0          R4, R6, R1, R7   # 0x7034
        ST_LOCAL         R4, 84   # 0x7038
        FFMA_F0          R1, R12, R1, R5   # 0x703c
        ST_LOCAL         R1, 96   # 0x7040
        C_MOV            R1, R11   # 0x7044
        C_FMUL           R11, R11   # 0x7046
        FSUB             R4, R8, R11, R0   # 0x7048
        C_FMUL           R3, R4   # 0x704c
        FSUB             R12, R8, R3, R0   # 0x704e
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x7052
        PXOR             P1, 1, 0   # 0x7056
        BRA_PRED         5, L7734   # 0x7058
        ST_LOCAL         R2, 72   # 0x705c
        ST_LOCAL         R14, 116   # 0x7060
        C_MOV            R3, R12   # 0x7064
        C_FMUL           R3, R13   # 0x7066
        MOVI48           R0, 8388608   # 0x7068
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x706e
        C_MOV            R4, R12   # 0x7072
        MOV_P            R4, 1, R3, R0, R0   # 0x7074
        MOVI             R3, 0   # 0x7078
        MOVI             R0, 24   # 0x707c
        MOV_P            R3, 1, R0, R0, R0   # 0x7080
        C_MOV            R10, R5   # 0x7084
        SHRI             R5, R4, 23   # 0x7086
        SUB              R3, R5, R3, R0   # 0x708a
        MOVI48           R0, 8388607   # 0x708e
        C_AND            R4, R0   # 0x7094
        ADDI             R3, R3, -127   # 0x7096
        ANDI             R5, R3, 1   # 0x709a
        SHLI             R5, R5, 23   # 0x709e
        OR               R4, R5, R4, R0   # 0x70a2
        C_ADD            R4, R8   # 0x70a6
        RSQRT_F32        R5, R4, R0, R0   # 0x70a8
        C_MOV            R11, R6   # 0x70ac
        C_MOV            R6, R4   # 0x70ae
        C_FMUL           R6, R5   # 0x70b0
        MOVI48           R0, 1056964608   # 0x70b2
        C_FMUL           R5, R0   # 0x70b8
        C_MOV            R14, R7   # 0x70ba
        FNEG_F0          R7, R6, R0, R0   # 0x70bc
        FFMA_F0          R7, R7, R5, R0   # 0x70c0
        FFMA_ACC_F0      R6, R6, R7   # 0x70c4
        FNEG_F0          R8, R6, R0, R0   # 0x70c6
        FFMA_ACC_F0      R4, R8, R6   # 0x70ca
        FFMA_ACC_F0      R5, R5, R7   # 0x70cc
        FFMA_F0          R4, R4, R5, R6   # 0x70ce
        ANDI             R3, R3, 1022   # 0x70d2
        SHLI             R3, R3, 22   # 0x70d6
        ADD              R3, R4, R3, R0   # 0x70da
        MOVI48           R0, 2139095040   # 0x70de
        SETP_EQ_NP       P1, R0, R12, R0   # 0x70e4
        MOVI48           R7, 2139095040   # 0x70e8
        MOV_P            R3, 1, R12, R0, R0   # 0x70ee
        MOVI48           R2, 2147483647   # 0x70f2
        AND              R4, R12, R2, R0   # 0x70f8
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x70fc
        MOV_P            R3, 1, R12, R0, R0   # 0x7100
        ST_LOCAL         R12, 100   # 0x7104
        SETP_LT_NPI      P1, R0, R12, 0   # 0x7108
        C_MOV            R5, R3   # 0x710c
        MOV_P            R5, 1, R2, R0, R0   # 0x710e
        SETP_NE_NPI      P1, R0, R4, 0   # 0x7112
        MOV_P            R3, 1, R5, R0, R0   # 0x7116
        LD_LOCAL         R0, 80   # 0x711a
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x711e
        MOVI48           R0, 1069547520   # 0x7122
        MOVI48           R5, 1059760811   # 0x7128
        MOV_P            R0, 1, R5, R0, R0   # 0x712e
        POR              P2, 1, 1   # 0x7132
        ST_PRED_LOCAL    4, 224   # 0x7134
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x7138
        MOV_P            R3, 1, R2, R0, R0   # 0x713c
        C_FMUL           R10, R0   # 0x7140
        C_FMUL           R14, R0   # 0x7142
        LD_LOCAL         R2, 24   # 0x7144
        C_FMUL           R2, R0   # 0x7148
        ST_LOCAL         R1, 28   # 0x714a
        C_FMUL           R0, R1   # 0x714e
        C_FADD           R0, R3   # 0x7150
        FNEG_F0          R4, R0, R0, R0   # 0x7152
        MOV_P            R4, 2, R0, R0, R0   # 0x7156
        C_MOV            R0, R9   # 0x715a
        C_FMUL           R0, R4   # 0x715c
        FSUB             R0, R2, R0, R0   # 0x715e
        ST_LOCAL         R0, 16   # 0x7162
        C_MOV            R3, R11   # 0x7166
        C_FMUL           R3, R4   # 0x7168
        FSUB             R2, R14, R3, R0   # 0x716a
        LD_LOCAL         R5, 92   # 0x716e
        C_FMUL           R5, R4   # 0x7172
        FSUB             R3, R10, R5, R0   # 0x7174
        C_MOV            R5, R3   # 0x7178
        C_FMUL           R5, R5   # 0x717a
        FFMA_ACC_F0      R5, R2, R2   # 0x717c
        FFMA_F0          R7, R0, R0, R5   # 0x717e
        C_MOV            R5, R7   # 0x7182
        C_FMUL           R5, R13   # 0x7184
        MOVI48           R1, 8388608   # 0x7186
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x718c
        C_MOV            R6, R7   # 0x7190
        MOV_P            R6, 1, R5, R0, R0   # 0x7192
        MOVI             R5, 0   # 0x7196
        MOVI             R0, 24   # 0x719a
        MOV_P            R5, 1, R0, R0, R0   # 0x719e
        SHRI             R8, R6, 23   # 0x71a2
        SUB              R5, R8, R5, R0   # 0x71a6
        MOVI48           R4, 8388607   # 0x71aa
        C_AND            R6, R4   # 0x71b0
        ADDI             R5, R5, -127   # 0x71b2
        ANDI             R8, R5, 1   # 0x71b6
        SHLI             R8, R8, 23   # 0x71ba
        OR               R6, R8, R6, R0   # 0x71be
        MOVI48           R0, 1065353216   # 0x71c2
        C_ADD            R6, R0   # 0x71c8
        RSQRT_F32        R8, R6, R0, R0   # 0x71ca
        C_MOV            R9, R6   # 0x71ce
        C_FMUL           R9, R8   # 0x71d0
        MOVI48           R0, 1056964608   # 0x71d2
        C_FMUL           R8, R0   # 0x71d8
        FNEG_F0          R10, R9, R0, R0   # 0x71da
        FFMA_F0          R10, R10, R8, R0   # 0x71de
        MOVI48           R14, 1056964608   # 0x71e2
        FFMA_ACC_F0      R9, R9, R10   # 0x71e8
        MOVI48           R0, 2147483647   # 0x71ea
        FNEG_F0          R11, R9, R0, R0   # 0x71f0
        FFMA_ACC_F0      R6, R11, R9   # 0x71f4
        FFMA_ACC_F0      R8, R8, R10   # 0x71f6
        FFMA_F0          R6, R6, R8, R9   # 0x71f8
        ANDI             R5, R5, 1022   # 0x71fc
        SHLI             R5, R5, 22   # 0x7200
        ADD              R5, R6, R5, R0   # 0x7204
        MOVI48           R9, 2139095040   # 0x7208
        SETP_EQ_NP       P1, R0, R7, R9   # 0x720e
        MOV_P            R5, 1, R7, R0, R0   # 0x7212
        AND              R6, R7, R0, R0   # 0x7216
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x721a
        MOV_P            R5, 1, R7, R0, R0   # 0x721e
        SETP_LT_NPI      P1, R0, R7, 0   # 0x7222
        C_MOV            R7, R5   # 0x7226
        MOV_P            R7, 1, R0, R0, R0   # 0x7228
        SETP_NE_NPI      P1, R0, R6, 0   # 0x722c
        MOV_P            R5, 1, R7, R0, R0   # 0x7230
        SETP_LT_U_NP     P1, R0, R9, R6   # 0x7234
        MOV_P            R5, 1, R0, R0, R0   # 0x7238
        AND              R7, R5, R0, R0   # 0x723c
        C_MOV            R6, R7   # 0x7240
        C_FMUL           R6, R13   # 0x7242
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x7244
        ST_PRED_LOCAL    2, 232   # 0x7248
        C_MOV            R9, R7   # 0x724c
        MOV_P            R9, 1, R6, R0, R0   # 0x724e
        AND              R6, R9, R4, R0   # 0x7252
        MOVI48           R0, 1065353216   # 0x7256
        C_OR             R6, R0   # 0x725c
        RCP_F32          R10, R6, R0, R0   # 0x725e
        FNEG_F0          R8, R6, R0, R0   # 0x7262
        FFMA_F0          R11, R8, R10, R0   # 0x7266
        FFMA_ACC_F0      R10, R10, R11   # 0x726a
        FFMA_F0          R11, R8, R10, R0   # 0x726c
        FFMA_ACC_F0      R10, R10, R11   # 0x7270
        FFMA_F0          R11, R8, R10, R0   # 0x7272
        FFMA_F0          R11, R11, R10, R10   # 0x7276
        ADDI             R10, R11, -1   # 0x727a
        FSUB             R12, R11, R10, R0   # 0x727e
        C_FMUL           R12, R14   # 0x7282
        MOVI48           R4, 1056964608   # 0x7284
        FFMA_F0          R13, R8, R11, R0   # 0x728a
        FFMA_F0          R6, R6, R12, R13   # 0x728e
        ANDI             R12, R11, 1   # 0x7292
        SETP_NE_NPI      P1, R0, R12, 0   # 0x7296
        C_MOV            R12, R11   # 0x729a
        MOV_P            R12, 1, R10, R0, R0   # 0x729c
        MOVI             R1, 1   # 0x72a0
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x72a4
        C_MOV            R14, R11   # 0x72a8
        MOV_P            R14, 2, R12, R0, R0   # 0x72aa
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x72ae
        MOV_P            R14, 2, R10, R0, R0   # 0x72b2
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x72b6
        C_MOV            R10, R11   # 0x72ba
        MOV_P            R10, 2, R14, R0, R0   # 0x72bc
        ADDI             R6, R11, 1   # 0x72c0
        FSUB             R11, R6, R11, R0   # 0x72c4
        C_MOV            R12, R10   # 0x72c8
        MOV_P            R12, 1, R6, R0, R0   # 0x72ca
        C_FMUL           R11, R4   # 0x72ce
        FFMA_F0          R11, R8, R11, R13   # 0x72d0
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x72d4
        C_MOV            R14, R10   # 0x72d8
        MOV_P            R14, 1, R12, R0, R0   # 0x72da
        MOVI             R4, 0   # 0x72de
        SETP_LT_F_NP     P1, R0, R4, R11   # 0x72e2
        MOV_P            R14, 1, R6, R0, R0   # 0x72e6
        SETP_LT_F_NP     P1, R0, R4, R13   # 0x72ea
        MOV_P            R10, 1, R14, R0, R0   # 0x72ee
        SHRI             R6, R9, 23   # 0x72f2
        MOVI             R9, 0   # 0x72f6
        MOVI             R12, 24   # 0x72fa
        LD_PRED_LOCAL    2, 232   # 0x72fe
        MOV_P            R9, 1, R12, R0, R0   # 0x7302
        SUB              R6, R9, R6, R0   # 0x7306
        SHRI             R9, R10, 23   # 0x730a
        ADD              R11, R9, R6, R0   # 0x730e
        MOVI48           R0, 4294967170   # 0x7312
        SUB              R6, R0, R11, R0   # 0x7318
        SETP_LT_NP       P1, R0, R12, R6   # 0x731c
        ST_PRED_LOCAL    2, 232   # 0x7320
        MOVI             R0, 24   # 0x7324
        MOV_P            R6, 1, R0, R0, R0   # 0x7328
        ADDI             R9, R6, -1   # 0x732c
        SHL              R12, R1, R9, R0   # 0x7330
        SHL              R13, R1, R6, R0   # 0x7334
        MOVI48           R0, 8388607   # 0x7338
        AND              R14, R10, R0, R0   # 0x733e
        MOVI48           R0, 8388608   # 0x7342
        OR               R1, R14, R0, R0   # 0x7348
        SHR              R9, R1, R6, R0   # 0x734c
        ADDI             R6, R13, -1   # 0x7350
        MOVI48           R13, 1056964608   # 0x7354
        C_AND            R1, R6   # 0x735a
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x735c
        ST_PRED_LOCAL    2, 236   # 0x7360
        SETP_EQ_NP       P1, R0, R1, R12   # 0x7364
        ST_PRED_LOCAL    2, 240   # 0x7368
        SHLI             R1, R11, 23   # 0x736c
        C_OR             R1, R14   # 0x7370
        MOVI48           R0, 1065353216   # 0x7372
        FFMA_F0          R6, R8, R10, R0   # 0x7378
        ANDI             R8, R9, 1   # 0x737c
        SETP_NE_NPI      P1, R0, R8, 0   # 0x7380
        ST_PRED_LOCAL    2, 244   # 0x7384
        SETP_LT_F_NP     P1, R0, R4, R6   # 0x7388
        ST_PRED_LOCAL    2, 248   # 0x738c
        MOVI48           R8, 1065353216   # 0x7390
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x7396
        LD_PRED_LOCAL    4, 240   # 0x739a
        PAND             P1, 1, 2   # 0x739e
        LD_PRED_LOCAL    4, 244   # 0x73a0
        POR              P1, 2, 1   # 0x73a4
        LD_PRED_LOCAL    4, 236   # 0x73a6
        PAND             P1, 2, 1   # 0x73aa
        C_ADD            R1, R8   # 0x73ac
        LD_PRED_LOCAL    4, 232   # 0x73ae
        POR              P1, 2, 1   # 0x73b2
        ADDI_P           R9, 1, R9, 1   # 0x73b4
        LD_PRED_LOCAL    2, 232   # 0x73b8
        MOV_P            R9, 1, R4, R0, R0   # 0x73bc
        MOVI48           R0, 4294967169   # 0x73c0
        SETP_LT_NP       P1, R0, R0, R11   # 0x73c6
        MOV_P            R9, 1, R1, R0, R0   # 0x73ca
        MOVI             R0, 127   # 0x73ce
        SETP_LT_NP       P1, R0, R0, R11   # 0x73d2
        MOVI48           R10, 2147483647   # 0x73d6
        MOVI48           R0, 2139095040   # 0x73dc
        MOV_P            R9, 1, R0, R0, R0   # 0x73e2
        SETP_EQ_NP       P1, R0, R7, R0   # 0x73e6
        MOV_P            R9, 1, R4, R0, R0   # 0x73ea
        C_MOV            R4, R3   # 0x73ee
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x73f0
        MOV_P            R9, 1, R0, R0, R0   # 0x73f4
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x73f8
        MOVI48           R0, 2147483648   # 0x73fc
        AND              R1, R5, R0, R0   # 0x7402
        OR               R1, R9, R1, R0   # 0x7406
        MOV_P            R1, 1, R10, R0, R0   # 0x740a
        C_FMUL           R2, R1   # 0x740e
        C_FMUL           R4, R1   # 0x7410
        LD_LOCAL         R5, 92   # 0x7412
        C_FMUL           R5, R4   # 0x7416
        ST_LOCAL         R2, 20   # 0x7418
        LD_LOCAL         R0, 108   # 0x741c
        FFMA_ACC_F0      R5, R2, R0   # 0x7420
        LD_LOCAL         R0, 16   # 0x7422
        C_FMUL           R0, R1   # 0x7426
        ST_LOCAL         R0, 16   # 0x7428
        LD_LOCAL         R1, 112   # 0x742c
        FFMA_F0          R1, R0, R1, R5   # 0x7430
        LD_LOCAL         R0, 28   # 0x7434
        FNEG_F0          R2, R0, R0, R0   # 0x7438
        LD_PRED_LOCAL    2, 228   # 0x743c
        MOV_P            R1, 1, R2, R0, R0   # 0x7440
        LD_LOCAL         R0, 168   # 0x7444
        C_MOV            R2, R0   # 0x7448
        C_SHLI           R2, 13   # 0x744a
        C_XOR            R2, R0   # 0x744c
        SHRI             R5, R2, 17   # 0x744e
        XOR              R2, R5, R2, R0   # 0x7452
        C_MOV            R5, R2   # 0x7456
        C_SHLI           R5, 5   # 0x7458
        XOR              R2, R5, R2, R0   # 0x745a
        ST_LOCAL         R2, 168   # 0x745e
        C_SHRI           R2, 8   # 0x7462
        CVT_F32_U32      R2, R2, R0, R0   # 0x7464
        MOVI48           R0, 864026624   # 0x7468
        C_FMUL           R2, R0   # 0x746e
        FSUB             R5, R8, R1, R0   # 0x7470
        C_MOV            R1, R5   # 0x7474
        C_FMUL           R1, R1   # 0x7476
        C_MOV            R6, R1   # 0x7478
        MOVI48           R0, 1064682127   # 0x747a
        C_FMUL           R6, R0   # 0x7480
        C_FMUL           R1, R6   # 0x7482
        C_FMUL           R5, R1   # 0x7484
        MOVI48           R0, 1025758986   # 0x7486
        C_FADD           R5, R0   # 0x748c
        C_MOV            R7, R5   # 0x748e
        C_FMUL           R7, R13   # 0x7490
        MOVI48           R0, 1048576000   # 0x7492
        C_FADD           R7, R0   # 0x7498
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x749a
        PXOR             P1, 1, 0   # 0x749e
        BRA_PRED         1, L7796   # 0x74a0
        MOVI48           R0, 953267991   # 0x74a4
        LD_LOCAL         R1, 52   # 0x74aa
        LD_LOCAL         R2, 68   # 0x74ae
        FFMA_ACC_F0      R1, R2, R0   # 0x74b2
        ST_LOCAL         R1, 28   # 0x74b4
        LD_LOCAL         R1, 60   # 0x74b8
        LD_LOCAL         R2, 64   # 0x74bc
        FFMA_ACC_F0      R1, R2, R0   # 0x74c0
        ST_LOCAL         R1, 32   # 0x74c2
        LD_LOCAL         R1, 56   # 0x74c6
        LD_LOCAL         R2, 72   # 0x74ca
        FFMA_F0          R0, R2, R0, R1   # 0x74ce
        ST_LOCAL         R0, 36   # 0x74d2
        FABS_F0          R1, R7, R0, R0   # 0x74d6
        MOVI48           R9, 1266679808   # 0x74da
        C_FMUL           R1, R9   # 0x74e0
        AND              R0, R7, R10, R0   # 0x74e2
        MOVI48           R2, 8388608   # 0x74e6
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x74ec
        ST_PRED_LOCAL    2, 228   # 0x74f0
        MOVI48           R12, 8388608   # 0x74f4
        C_MOV            R4, R0   # 0x74fa
        MOV_P            R4, 1, R1, R0, R0   # 0x74fc
        MOVI48           R1, 8388607   # 0x7500
        AND              R1, R4, R1, R0   # 0x7506
        MOVI48           R14, 8388607   # 0x750a
        C_OR             R1, R8   # 0x7510
        RCP_F32          R2, R1, R0, R0   # 0x7512
        FNEG_F0          R3, R1, R0, R0   # 0x7516
        FFMA_F0          R6, R3, R2, R8   # 0x751a
        FFMA_ACC_F0      R2, R2, R6   # 0x751e
        FABS_F0          R6, R5, R0, R0   # 0x7520
        C_FMUL           R6, R9   # 0x7524
        MOVI48           R11, 1065353216   # 0x7526
        FFMA_F0          R8, R3, R2, R11   # 0x752c
        FFMA_F0          R9, R2, R8, R2   # 0x7530
        AND              R2, R5, R10, R0   # 0x7534
        SETP_LT_U_NP     P1, R0, R2, R12   # 0x7538
        ST_PRED_LOCAL    2, 232   # 0x753c
        C_MOV            R8, R2   # 0x7540
        MOV_P            R8, 1, R6, R0, R0   # 0x7542
        AND              R6, R8, R14, R0   # 0x7546
        C_OR             R6, R11   # 0x754a
        C_MOV            R10, R6   # 0x754c
        C_FMUL           R10, R9   # 0x754e
        FFMA_F0          R11, R3, R10, R6   # 0x7550
        FFMA_ACC_F0      R10, R11, R9   # 0x7554
        ADDI             R9, R10, -1   # 0x7556
        FSUB             R11, R10, R9, R0   # 0x755a
        C_FMUL           R11, R13   # 0x755e
        FFMA_F0          R12, R3, R10, R6   # 0x7560
        FFMA_F0          R1, R1, R11, R12   # 0x7564
        ANDI             R11, R10, 1   # 0x7568
        SETP_NE_NPI      P2, R0, R11, 0   # 0x756c
        C_MOV            R11, R10   # 0x7570
        MOV_P            R11, 2, R9, R0, R0   # 0x7572
        MOVI48           R14, 1056964608   # 0x7576
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x757c
        C_MOV            R13, R10   # 0x7580
        MOV_P            R13, 1, R11, R0, R0   # 0x7582
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x7586
        MOV_P            R13, 1, R9, R0, R0   # 0x758a
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x758e
        C_MOV            R9, R10   # 0x7592
        MOV_P            R9, 1, R13, R0, R0   # 0x7594
        ADDI             R1, R10, 1   # 0x7598
        FSUB             R10, R1, R10, R0   # 0x759c
        C_FMUL           R10, R14   # 0x75a0
        C_MOV            R11, R9   # 0x75a2
        MOV_P            R11, 2, R1, R0, R0   # 0x75a4
        FFMA_F0          R10, R3, R10, R12   # 0x75a8
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x75ac
        C_MOV            R13, R9   # 0x75b0
        MOV_P            R13, 1, R11, R0, R0   # 0x75b2
        MOVI             R14, 0   # 0x75b6
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x75ba
        MOV_P            R13, 1, R1, R0, R0   # 0x75be
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x75c2
        MOV_P            R9, 1, R13, R0, R0   # 0x75c6
        SHRI             R1, R4, 23   # 0x75ca
        MOVI             R4, 0   # 0x75ce
        MOVI             R10, 24   # 0x75d2
        LD_PRED_LOCAL    2, 228   # 0x75d6
        MOV_P            R4, 1, R10, R0, R0   # 0x75da
        SUB              R1, R4, R1, R0   # 0x75de
        SHRI             R4, R8, 23   # 0x75e2
        MOVI             R8, 0   # 0x75e6
        LD_PRED_LOCAL    2, 232   # 0x75ea
        MOV_P            R8, 1, R10, R0, R0   # 0x75ee
        C_SUB            R4, R8   # 0x75f2
        ADD              R1, R4, R1, R0   # 0x75f4
        SHRI             R4, R9, 23   # 0x75f8
        ADD              R1, R4, R1, R0   # 0x75fc
        MOVI             R11, 1   # 0x7600
        SUB              R4, R11, R1, R0   # 0x7604
        SETP_LT_NP       P1, R0, R10, R4   # 0x7608
        ST_PRED_LOCAL    2, 228   # 0x760c
        MOV_P            R4, 1, R10, R0, R0   # 0x7610
        FFMA_ACC_F0      R6, R3, R9   # 0x7614
        MOVI48           R3, 8388607   # 0x7616
        AND              R8, R9, R3, R0   # 0x761c
        ADDI             R3, R4, -1   # 0x7620
        SHL              R3, R11, R3, R0   # 0x7624
        SHL              R9, R11, R4, R0   # 0x7628
        ADDI             R9, R9, -1   # 0x762c
        MOVI48           R10, 8388608   # 0x7630
        OR               R10, R8, R10, R0   # 0x7636
        AND              R9, R10, R9, R0   # 0x763a
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x763e
        ST_PRED_LOCAL    2, 232   # 0x7642
        MOVI48           R11, 2147483647   # 0x7646
        SETP_EQ_NP       P1, R0, R9, R3   # 0x764c
        ST_PRED_LOCAL    2, 236   # 0x7650
        SHR              R3, R10, R4, R0   # 0x7654
        ANDI             R4, R3, 1   # 0x7658
        SETP_NE_NPI      P1, R0, R4, 0   # 0x765c
        ST_PRED_LOCAL    2, 240   # 0x7660
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x7664
        ST_PRED_LOCAL    2, 244   # 0x7668
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x766c
        LD_PRED_LOCAL    4, 236   # 0x7670
        PAND             P1, 1, 2   # 0x7674
        LD_PRED_LOCAL    4, 240   # 0x7676
        POR              P1, 2, 1   # 0x767a
        LD_PRED_LOCAL    4, 232   # 0x767c
        PAND             P1, 2, 1   # 0x7680
        ADDI             R1, R1, -127   # 0x7682
        SHLI             R4, R1, 23   # 0x7686
        C_OR             R4, R8   # 0x768a
        MOVI48           R8, 1065353216   # 0x768c
        LD_PRED_LOCAL    4, 228   # 0x7692
        POR              P1, 2, 1   # 0x7696
        C_ADD            R4, R8   # 0x7698
        ADDI_P           R3, 1, R3, 1   # 0x769a
        LD_PRED_LOCAL    2, 228   # 0x769e
        MOV_P            R3, 1, R14, R0, R0   # 0x76a2
        MOVI48           R6, 4294967169   # 0x76a6
        SETP_LT_NP       P1, R0, R6, R1   # 0x76ac
        MOV_P            R3, 1, R4, R0, R0   # 0x76b0
        MOVI             R4, 127   # 0x76b4
        SETP_LT_NP       P1, R0, R4, R1   # 0x76b8
        MOVI48           R6, 2139095040   # 0x76bc
        MOV_P            R3, 1, R6, R0, R0   # 0x76c2
        SETP_EQ_NP       P1, R0, R0, R6   # 0x76c6
        MOV_P            R3, 1, R14, R0, R0   # 0x76ca
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x76ce
        MOV_P            R3, 2, R14, R0, R0   # 0x76d2
        XOR              R1, R5, R7, R0   # 0x76d6
        MOVI48           R4, 2147483648   # 0x76da
        C_AND            R1, R4   # 0x76e0
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x76e2
        MOV_P            R3, 2, R6, R0, R0   # 0x76e6
        SETP_EQ_NP       P2, R0, R2, R6   # 0x76ea
        MOV_P            R3, 2, R6, R0, R0   # 0x76ee
        OR               R5, R3, R1, R0   # 0x76f2
        C_MOV            R1, R5   # 0x76f6
        MOV_P            R1, 1, R11, R0, R0   # 0x76f8
        MOV_P            R5, 2, R1, R0, R0   # 0x76fc
        OR               R1, R2, R0, R0   # 0x7700
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x7704
        ST_PRED_LOCAL    2, 228   # 0x7708
        SETP_LT_U_NP     P2, R0, R6, R0   # 0x770c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x7710
        MOV_P            R5, 1, R11, R0, R0   # 0x7714
        MOV_P            R5, 2, R11, R0, R0   # 0x7718
        LD_PRED_LOCAL    2, 228   # 0x771c
        MOV_P            R5, 1, R11, R0, R0   # 0x7720
        LD_LOCAL         R4, 76   # 0x7724
        LD_LOCAL         R7, 84   # 0x7728
        LD_LOCAL         R9, 96   # 0x772c
        BRA              L7a4c   # 0x7730
L7734:  MOVI48           R3, 953267991   # 0x7734
        LD_LOCAL         R0, 68   # 0x773a
        FFMA_F0          R1, R0, R3, R10   # 0x773e
        ST_LOCAL         R1, 28   # 0x7742
        LD_LOCAL         R1, 60   # 0x7746
        LD_LOCAL         R0, 64   # 0x774a
        FFMA_ACC_F0      R1, R0, R3   # 0x774e
        ST_LOCAL         R1, 32   # 0x7750
        LD_LOCAL         R1, 56   # 0x7754
        FFMA_F0          R0, R2, R3, R1   # 0x7758
        ST_LOCAL         R0, 36   # 0x775c
        MOVI             R10, 4   # 0x7760
        LD_LOCAL         R1, 128   # 0x7764
        LD_LOCAL         R2, 132   # 0x7768
        LD_LOCAL         R3, 12   # 0x776c
        LD_LOCAL         R5, 40   # 0x7770
        LD_LOCAL         R6, 48   # 0x7774
        MOVI48           R11, 2147483647   # 0x7778
        LD_LOCAL         R4, 76   # 0x777e
        LD_LOCAL         R7, 84   # 0x7782
        LD_LOCAL         R9, 96   # 0x7786
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x778a
        BRA_PRED         5, L7a98   # 0x778e
        BRA              L7a9c   # 0x7792
L7796:  MOVI48           R0, 3100751639   # 0x7796
        LD_LOCAL         R1, 52   # 0x779c
        LD_LOCAL         R2, 68   # 0x77a0
        FFMA_ACC_F0      R1, R2, R0   # 0x77a4
        ST_LOCAL         R1, 28   # 0x77a6
        LD_LOCAL         R1, 60   # 0x77aa
        LD_LOCAL         R2, 64   # 0x77ae
        FFMA_ACC_F0      R1, R2, R0   # 0x77b2
        ST_LOCAL         R1, 32   # 0x77b4
        LD_LOCAL         R1, 56   # 0x77b8
        LD_LOCAL         R2, 72   # 0x77bc
        FFMA_F0          R0, R2, R0, R1   # 0x77c0
        ST_LOCAL         R0, 36   # 0x77c4
        FSUB             R0, R8, R7, R0   # 0x77c8
        ST_LOCAL         R0, 24   # 0x77cc
        FABS_F0          R2, R0, R0, R0   # 0x77d0
        MOVI48           R12, 1266679808   # 0x77d4
        C_FMUL           R2, R12   # 0x77da
        AND              R1, R0, R10, R0   # 0x77dc
        MOVI48           R0, 8388608   # 0x77e0
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x77e6
        ST_PRED_LOCAL    2, 228   # 0x77ea
        MOVI48           R13, 8388608   # 0x77ee
        C_MOV            R8, R1   # 0x77f4
        MOV_P            R8, 1, R2, R0, R0   # 0x77f6
        MOVI48           R0, 8388607   # 0x77fa
        AND              R2, R8, R0, R0   # 0x7800
        MOVI48           R3, 8388607   # 0x7804
        MOVI48           R0, 2147483647   # 0x780a
        MOVI48           R6, 1065353216   # 0x7810
        OR               R11, R2, R6, R0   # 0x7816
        RCP_F32          R2, R11, R0, R0   # 0x781a
        FNEG_F0          R7, R11, R0, R0   # 0x781e
        FFMA_F0          R9, R7, R2, R6   # 0x7822
        FFMA_ACC_F0      R2, R2, R9   # 0x7826
        FSUB             R5, R6, R5, R0   # 0x7828
        FABS_F0          R9, R5, R0, R0   # 0x782c
        C_FMUL           R9, R12   # 0x7830
        FFMA_F0          R10, R7, R2, R6   # 0x7832
        FFMA_F0          R12, R2, R10, R2   # 0x7836
        AND              R2, R5, R0, R0   # 0x783a
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x783e
        ST_PRED_LOCAL    2, 232   # 0x7842
        C_MOV            R10, R2   # 0x7846
        MOV_P            R10, 1, R9, R0, R0   # 0x7848
        AND              R9, R10, R3, R0   # 0x784c
        MOVI48           R0, 1065353216   # 0x7850
        C_OR             R9, R0   # 0x7856
        MOVI48           R0, 1056964608   # 0x7858
        C_MOV            R13, R9   # 0x785e
        C_FMUL           R13, R12   # 0x7860
        FFMA_F0          R14, R7, R13, R9   # 0x7862
        FFMA_F0          R12, R14, R12, R13   # 0x7866
        ADDI             R13, R12, -1   # 0x786a
        FSUB             R14, R12, R13, R0   # 0x786e
        C_FMUL           R14, R0   # 0x7872
        MOVI48           R3, 1056964608   # 0x7874
        FFMA_F0          R0, R7, R12, R9   # 0x787a
        FFMA_F0          R11, R11, R14, R0   # 0x787e
        ANDI             R14, R12, 1   # 0x7882
        SETP_NE_NPI      P2, R0, R14, 0   # 0x7886
        C_MOV            R14, R12   # 0x788a
        MOV_P            R14, 2, R13, R0, R0   # 0x788c
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x7890
        C_MOV            R6, R12   # 0x7894
        MOV_P            R6, 1, R14, R0, R0   # 0x7896
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x789a
        MOV_P            R6, 1, R13, R0, R0   # 0x789e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x78a2
        C_MOV            R11, R12   # 0x78a6
        MOV_P            R11, 1, R6, R0, R0   # 0x78a8
        ADDI             R6, R12, 1   # 0x78ac
        FSUB             R12, R6, R12, R0   # 0x78b0
        C_FMUL           R12, R3   # 0x78b4
        C_MOV            R13, R11   # 0x78b6
        MOV_P            R13, 2, R6, R0, R0   # 0x78b8
        FFMA_F0          R12, R7, R12, R0   # 0x78bc
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x78c0
        C_MOV            R14, R11   # 0x78c4
        MOV_P            R14, 1, R13, R0, R0   # 0x78c6
        MOVI             R13, 0   # 0x78ca
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x78ce
        MOV_P            R14, 1, R6, R0, R0   # 0x78d2
        SETP_LT_F_NP     P1, R0, R13, R0   # 0x78d6
        MOV_P            R11, 1, R14, R0, R0   # 0x78da
        SHRI             R0, R8, 23   # 0x78de
        MOVI             R6, 0   # 0x78e2
        MOVI             R12, 24   # 0x78e6
        LD_PRED_LOCAL    2, 228   # 0x78ea
        MOV_P            R6, 1, R12, R0, R0   # 0x78ee
        SUB              R0, R6, R0, R0   # 0x78f2
        SHRI             R6, R10, 23   # 0x78f6
        MOVI             R8, 0   # 0x78fa
        LD_PRED_LOCAL    2, 232   # 0x78fe
        MOV_P            R8, 1, R12, R0, R0   # 0x7902
        C_SUB            R6, R8   # 0x7906
        ADD              R0, R6, R0, R0   # 0x7908
        SHRI             R6, R11, 23   # 0x790c
        ADD              R0, R6, R0, R0   # 0x7910
        MOVI             R10, 1   # 0x7914
        SUB              R6, R10, R0, R0   # 0x7918
        SETP_LT_NP       P1, R0, R12, R6   # 0x791c
        ST_PRED_LOCAL    2, 228   # 0x7920
        MOV_P            R6, 1, R12, R0, R0   # 0x7924
        FFMA_F0          R8, R7, R11, R9   # 0x7928
        MOVI48           R3, 8388607   # 0x792c
        AND              R9, R11, R3, R0   # 0x7932
        ADDI             R7, R6, -1   # 0x7936
        SHL              R7, R10, R7, R0   # 0x793a
        C_SHL            R10, R6   # 0x793e
        ADDI             R10, R10, -1   # 0x7940
        MOVI48           R3, 8388608   # 0x7944
        OR               R11, R9, R3, R0   # 0x794a
        AND              R10, R11, R10, R0   # 0x794e
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x7952
        ST_PRED_LOCAL    2, 232   # 0x7956
        SETP_EQ_NP       P1, R0, R10, R7   # 0x795a
        ST_PRED_LOCAL    2, 236   # 0x795e
        SHR              R7, R11, R6, R0   # 0x7962
        MOVI48           R11, 2147483647   # 0x7966
        ANDI             R6, R7, 1   # 0x796c
        SETP_NE_NPI      P1, R0, R6, 0   # 0x7970
        ST_PRED_LOCAL    2, 240   # 0x7974
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x7978
        ST_PRED_LOCAL    2, 244   # 0x797c
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x7980
        LD_PRED_LOCAL    4, 236   # 0x7984
        PAND             P1, 1, 2   # 0x7988
        LD_PRED_LOCAL    4, 240   # 0x798a
        POR              P1, 2, 1   # 0x798e
        LD_PRED_LOCAL    4, 232   # 0x7990
        PAND             P1, 2, 1   # 0x7994
        ADDI             R0, R0, -127   # 0x7996
        SHLI             R6, R0, 23   # 0x799a
        C_OR             R6, R9   # 0x799e
        LD_PRED_LOCAL    4, 228   # 0x79a0
        POR              P1, 2, 1   # 0x79a4
        MOVI48           R8, 1065353216   # 0x79a6
        C_ADD            R6, R8   # 0x79ac
        ADDI_P           R7, 1, R7, 1   # 0x79ae
        LD_PRED_LOCAL    2, 228   # 0x79b2
        MOV_P            R7, 1, R13, R0, R0   # 0x79b6
        MOVI48           R3, 4294967169   # 0x79ba
        SETP_LT_NP       P1, R0, R3, R0   # 0x79c0
        MOVI48           R8, 1065353216   # 0x79c4
        MOV_P            R7, 1, R6, R0, R0   # 0x79ca
        MOVI             R3, 127   # 0x79ce
        SETP_LT_NP       P1, R0, R3, R0   # 0x79d2
        MOVI48           R3, 2139095040   # 0x79d6
        MOV_P            R7, 1, R3, R0, R0   # 0x79dc
        SETP_EQ_NP       P1, R0, R1, R3   # 0x79e0
        MOV_P            R7, 1, R13, R0, R0   # 0x79e4
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x79e8
        MOV_P            R7, 2, R13, R0, R0   # 0x79ec
        LD_LOCAL         R0, 24   # 0x79f0
        XOR              R0, R5, R0, R0   # 0x79f4
        MOVI48           R5, 2147483648   # 0x79f8
        C_AND            R0, R5   # 0x79fe
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x7a00
        MOV_P            R7, 2, R3, R0, R0   # 0x7a04
        SETP_EQ_NP       P2, R0, R2, R3   # 0x7a08
        MOV_P            R7, 2, R3, R0, R0   # 0x7a0c
        OR               R5, R7, R0, R0   # 0x7a10
        C_MOV            R0, R5   # 0x7a14
        MOV_P            R0, 1, R11, R0, R0   # 0x7a16
        MOV_P            R5, 2, R0, R0, R0   # 0x7a1a
        OR               R0, R2, R1, R0   # 0x7a1e
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x7a22
        ST_PRED_LOCAL    2, 228   # 0x7a26
        SETP_LT_U_NP     P2, R0, R3, R1   # 0x7a2a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x7a2e
        MOV_P            R5, 1, R11, R0, R0   # 0x7a32
        MOV_P            R5, 2, R11, R0, R0   # 0x7a36
        LD_PRED_LOCAL    2, 228   # 0x7a3a
        MOV_P            R5, 1, R11, R0, R0   # 0x7a3e
        C_MOV            R9, R4   # 0x7a42
        LD_LOCAL         R7, 20   # 0x7a44
        LD_LOCAL         R4, 16   # 0x7a48
L7a4c:  LD_LOCAL         R0, 164   # 0x7a4c
        C_FMUL           R0, R5   # 0x7a50
        ST_LOCAL         R0, 164   # 0x7a52
        LD_LOCAL         R0, 160   # 0x7a56
        C_FMUL           R0, R5   # 0x7a5a
        ST_LOCAL         R0, 160   # 0x7a5c
        LD_LOCAL         R0, 156   # 0x7a60
        C_FMUL           R0, R5   # 0x7a64
        ST_LOCAL         R0, 156   # 0x7a66
        MOVI             R10, 0   # 0x7a6a
        MOVI48           R13, 1266679808   # 0x7a6e
        LD_LOCAL         R1, 128   # 0x7a74
        LD_LOCAL         R2, 132   # 0x7a78
        LD_LOCAL         R14, 116   # 0x7a7c
        LD_LOCAL         R3, 12   # 0x7a80
        LD_LOCAL         R5, 40   # 0x7a84
        LD_LOCAL         R6, 48   # 0x7a88
        LD_LOCAL         R12, 100   # 0x7a8c
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x7a90
        BRA_PRED         1, L7a9c   # 0x7a94
L7a98:  MOVI             R10, 0   # 0x7a98
L7a9c:  ST_LOCAL         R9, 20   # 0x7a9c
        ST_LOCAL         R7, 16   # 0x7aa0
        LD_LOCAL         R0, 124   # 0x7aa4
        BRA              L6fbc   # 0x7aa8
L7aac:  LD_LOCAL         R2, 88   # 0x7aac
L7ab0:  LD_LOCAL         R1, 228   # 0x7ab0
        C_SHLI           R1, 2   # 0x7ab4
        MOVI             R0, 2   # 0x7ab6
        LD_GLOBAL        R0, R0, 44   # 0x7aba
        C_ADD            R0, R1   # 0x7abe
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x7ac0
        C_EXIT           0   # 0x7ac4

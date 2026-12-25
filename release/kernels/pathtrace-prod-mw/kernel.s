# pathtrace-prod-mw: test/pathtrace/kernel-prod.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x0.
        MOVI             R15, 2   # 0x0000
        LD_GLOBAL        R15, R15, 24   # 0x0004
        SRD              R14, 3   # 0x0008
        C_ADD            R15, R14   # 0x000a
        PMOV_IMM         P3, 1   # 0x000c
        MOVI             R0, 0   # 0x0012
        ST_LOCAL         R0, 92   # 0x0016
        SRD              R2, 0   # 0x001a
        MOVI             R0, 2   # 0x001c
        LD_GLOBAL_P      R3, 3, R0, 52   # 0x0020
        SHFL_IDX         R3, 7, R3, 0   # 0x0024
        LD_GLOBAL_P      R7, 3, R0, 48   # 0x0028
        SHFL_IDX         R7, 7, R7, 0   # 0x002c
        LD_GLOBAL_P      R1, 3, R0, 0   # 0x0030
        SHFL_IDX         R1, 7, R1, 0   # 0x0034
        ST_LOCAL         R1, 204   # 0x0038
        LD_GLOBAL_P      R0, 3, R0, 56   # 0x003c
        SHFL_IDX         R0, 7, R0, 0   # 0x0040
        ST_LOCAL         R0, 228   # 0x0044
        SETP_LT_NPI      P1, R0, R0, 1   # 0x0048
        PMOV_IMM         P0, 4294967295   # 0x004c
        ST_LOCAL         R2, 232   # 0x0052
        ST_LOCAL         R7, 196   # 0x0056
        ST_LOCAL         R3, 212   # 0x005a
        BRA_PRED         1, L3c12   # 0x005e
        SRAI_P           R0, 3, R3, 31   # 0x0062
        SHRI_P           R0, 3, R0, 30   # 0x0066
        ADD_P            R0, 3, R3, R0, R0   # 0x006a
        SHFL_IDX         R0, 7, R0, 0   # 0x006e
        SRAI_P           R1, 3, R7, 31   # 0x0072
        SHRI_P           R1, 3, R1, 29   # 0x0076
        ADD_P            R1, 3, R7, R1, R0   # 0x007a
        SHFL_IDX         R1, 7, R1, 0   # 0x007e
        C_SRAI           R1, 3   # 0x0082
        C_SRAI           R0, 2   # 0x0084
        ST_LOCAL         R1, 184   # 0x0086
        C_MUL_LO         R0, R1   # 0x008a
        SRAI             R9, R2, 5   # 0x008c
        ST_LOCAL         R0, 188   # 0x0090
        SETP_LE_NP       P1, R0, R0, R9   # 0x0094
        BRA_PRED         1, L3c12   # 0x0098
        LD_LOCAL         R0, 204   # 0x009c
        SRAI             R0, R0, 5   # 0x00a0
        ST_LOCAL         R0, 192   # 0x00a4
        LD_LOCAL         R0, 212   # 0x00a8
        CVT_F32_S32      R0, R0, R0, R0   # 0x00ac
        ST_LOCAL         R0, 168   # 0x00b0
        CVT_F32_S32      R0, R7, R0, R0   # 0x00b4
        ST_LOCAL         R0, 172   # 0x00b8
        LD_LOCAL         R0, 232   # 0x00bc
        ANDI             R1, R0, 7   # 0x00c0
        ST_LOCAL         R1, 200   # 0x00c4
        SHRI             R0, R0, 3   # 0x00c8
        C_ANDI           R0, 3   # 0x00cc
        ST_LOCAL         R0, 208   # 0x00ce
        MOVI48           R14, 1266679808   # 0x00d2
        MOVI48           R10, 2147483647   # 0x00d8
        MOVI48           R4, 8388608   # 0x00de
        MOVI             R12, 1   # 0x00e4
        MOVI             R0, 0   # 0x00e8
        ST_LOCAL         R0, 92   # 0x00ec
        C_BRA            L014e   # 0x00f0
L00f2:  MOVI             R0, 2   # 0x00f2
        LD_GLOBAL        R0, R0, 36   # 0x00f6
        MOVI             R1, 12   # 0x00fa
        LD_LOCAL         R2, 180   # 0x00fe
        MAD_ACC          R0, R2, R1   # 0x0102
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x0104
        LD_LOCAL         R2, 124   # 0x0108
        C_FADD           R2, R1   # 0x010c
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x010e
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x0112
        LD_LOCAL         R2, 128   # 0x0116
        C_FADD           R2, R1   # 0x011a
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 4   # 0x011c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x0120
        C_FADD           R3, R1   # 0x0124
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x0126
        LD_LOCAL         R9, 176   # 0x012a
        LD_LOCAL         R0, 192   # 0x012e
        C_ADD            R9, R0   # 0x0132
        LD_LOCAL         R0, 188   # 0x0134
        SETP_LT_NP       P1, R0, R9, R0   # 0x0138
        LD_LOCAL         R7, 196   # 0x013c
        MOVI             R12, 1   # 0x0140
        MOVI48           R4, 8388608   # 0x0144
        BRA_PRED         5, L3c12   # 0x014a
L014e:  LD_LOCAL         R8, 184   # 0x014e
        SRAI             R0, R8, 31   # 0x0152
        XOR              R1, R8, R0, R0   # 0x0156
        C_SUB            R1, R0   # 0x015a
        SRAI             R0, R9, 31   # 0x015c
        XOR              R2, R9, R0, R0   # 0x0160
        C_SUB            R2, R0   # 0x0164
        RCP_U32          R0, R1, R0, R0   # 0x0166
        MUL_LO           R3, R0, R1, R0   # 0x016a
        C_NEG            R3, R3   # 0x016e
        MUL_HI_U         R3, R0, R3, R0   # 0x0170
        C_ADD            R0, R3   # 0x0174
        MUL_HI_U         R0, R2, R0, R0   # 0x0176
        MUL_LO           R3, R0, R1, R0   # 0x017a
        C_SUB            R2, R3   # 0x017e
        SETP_LE_U_NP     P1, R0, R1, R2   # 0x0180
        ADDI             R3, R0, 1   # 0x0184
        MOV_P            R0, 1, R3, R0, R0   # 0x0188
        SUB              R3, R2, R1, R0   # 0x018c
        MOV_P            R2, 1, R3, R0, R0   # 0x0190
        SETP_LE_U_NP     P1, R0, R1, R2   # 0x0194
        ADDI             R1, R0, 1   # 0x0198
        MOV_P            R0, 1, R1, R0, R0   # 0x019c
        XOR              R1, R9, R8, R0   # 0x01a0
        SETP_LT_NPI      P1, R0, R1, 0   # 0x01a4
        C_NEG            R1, R0   # 0x01a8
        MOV_P            R0, 1, R1, R0, R0   # 0x01aa
        LD_LOCAL         R2, 168   # 0x01ae
        FABS_F0          R1, R2, R0, R0   # 0x01b2
        C_FMUL           R1, R14   # 0x01b6
        AND              R3, R2, R10, R0   # 0x01b8
        ST_LOCAL         R3, 12   # 0x01bc
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x01c0
        ST_PRED_LOCAL    2, 232   # 0x01c4
        MOV_P            R3, 1, R1, R0, R0   # 0x01c8
        ST_LOCAL         R3, 32   # 0x01cc
        MOVI48           R1, 8388607   # 0x01d0
        C_AND            R1, R3   # 0x01d6
        MOVI48           R3, 1065353216   # 0x01d8
        OR               R5, R1, R3, R0   # 0x01de
        RCP_F32          R1, R5, R0, R0   # 0x01e2
        FNEG_F0          R6, R5, R0, R0   # 0x01e6
        FFMA_F0          R2, R6, R1, R3   # 0x01ea
        FFMA_ACC_F0      R1, R1, R2   # 0x01ee
        FFMA_F0          R2, R6, R1, R3   # 0x01f0
        FFMA_ACC_F0      R1, R1, R2   # 0x01f4
        SHLI             R2, R0, 2   # 0x01f6
        LD_LOCAL         R3, 208   # 0x01fa
        OR               R4, R2, R3, R0   # 0x01fe
        C_MUL_LO         R0, R8   # 0x0202
        ST_LOCAL         R9, 176   # 0x0204
        SUB              R0, R9, R0, R0   # 0x0208
        C_SHLI           R0, 3   # 0x020c
        LD_LOCAL         R2, 200   # 0x020e
        OR               R11, R0, R2, R0   # 0x0212
        MADLO            R2, R4, R7, R11   # 0x0216
        MOVI             R0, 9781   # 0x021a
        ST_LOCAL         R2, 180   # 0x021e
        C_MUL_LO         R0, R2   # 0x0222
        C_ADDI           R0, 1   # 0x0224
        SHRI             R2, R0, 16   # 0x0226
        C_XOR            R0, R2   # 0x022a
        XORI             R0, R0, 61   # 0x022c
        MULI             R0, R0, 9   # 0x0230
        SHRI             R2, R0, 4   # 0x0234
        C_XOR            R0, R2   # 0x0238
        MOVI48           R2, 668265261   # 0x023a
        C_MUL_LO         R0, R2   # 0x0240
        SHRI             R2, R0, 15   # 0x0242
        C_XOR            R0, R2   # 0x0246
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x0248
        MOVI             R2, 1   # 0x024c
        MOV_P            R2, 1, R0, R0, R0   # 0x0250
        SHLI             R0, R2, 13   # 0x0254
        C_XOR            R0, R2   # 0x0258
        SHRI             R2, R0, 17   # 0x025a
        C_XOR            R0, R2   # 0x025e
        SHLI             R2, R0, 5   # 0x0260
        C_XOR            R2, R0   # 0x0264
        SHLI             R0, R2, 13   # 0x0266
        C_XOR            R0, R2   # 0x026a
        SHRI             R7, R0, 17   # 0x026c
        C_XOR            R0, R7   # 0x0270
        SHLI             R7, R0, 5   # 0x0272
        XOR              R3, R7, R0, R0   # 0x0276
        CVT_F32_S32      R0, R4, R0, R0   # 0x027a
        ST_LOCAL         R3, 164   # 0x027e
        SHRI             R4, R3, 8   # 0x0282
        CVT_F32_U32      R4, R4, R0, R0   # 0x0286
        MOVI48           R9, 864026624   # 0x028a
        C_FMUL           R4, R9   # 0x0290
        C_FADD           R4, R0   # 0x0292
        FABS_F0          R0, R4, R0, R0   # 0x0294
        C_FMUL           R0, R14   # 0x0298
        AND              R13, R4, R10, R0   # 0x029a
        ST_LOCAL         R13, 20   # 0x029e
        MOVI48           R3, 8388608   # 0x02a2
        SETP_LT_U_NP     P1, R0, R13, R3   # 0x02a8
        ST_PRED_LOCAL    2, 244   # 0x02ac
        MOV_P            R13, 1, R0, R0, R0   # 0x02b0
        MOVI48           R8, 8388607   # 0x02b4
        AND              R0, R13, R8, R0   # 0x02ba
        MOVI48           R3, 1065353216   # 0x02be
        OR               R12, R0, R3, R0   # 0x02c4
        FMUL             R0, R12, R1, R0   # 0x02c8
        FFMA_F0          R7, R6, R0, R12   # 0x02cc
        FFMA_F0          R1, R7, R1, R0   # 0x02d0
        LD_LOCAL         R3, 172   # 0x02d4
        FABS_F0          R0, R3, R0, R0   # 0x02d8
        C_FMUL           R0, R14   # 0x02dc
        C_AND            R10, R3   # 0x02de
        ST_LOCAL         R10, 16   # 0x02e0
        MOVI48           R3, 8388608   # 0x02e4
        SETP_LT_U_NP     P1, R0, R10, R3   # 0x02ea
        ST_PRED_LOCAL    2, 236   # 0x02ee
        MOV_P            R10, 1, R0, R0, R0   # 0x02f2
        ST_LOCAL         R10, 36   # 0x02f6
        AND              R0, R10, R8, R0   # 0x02fa
        MOVI48           R14, 1065353216   # 0x02fe
        OR               R3, R0, R14, R0   # 0x0304
        RCP_F32          R7, R3, R0, R0   # 0x0308
        FNEG_F0          R8, R3, R0, R0   # 0x030c
        FFMA_F0          R10, R8, R7, R14   # 0x0310
        FFMA_ACC_F0      R7, R7, R10   # 0x0314
        FFMA_F0          R10, R8, R7, R14   # 0x0316
        MOVI48           R0, 1266679808   # 0x031a
        FFMA_F0          R14, R7, R10, R7   # 0x0320
        C_SHRI           R2, 8   # 0x0324
        CVT_F32_U32      R2, R2, R0, R0   # 0x0326
        C_FMUL           R2, R9   # 0x032a
        CVT_F32_S32      R7, R11, R0, R0   # 0x032c
        C_FADD           R7, R2   # 0x0330
        ST_LOCAL         R7, 28   # 0x0332
        FABS_F0          R2, R7, R0, R0   # 0x0336
        C_FMUL           R2, R0   # 0x033a
        MOVI48           R0, 2147483647   # 0x033c
        AND              R11, R7, R0, R0   # 0x0342
        ST_LOCAL         R11, 24   # 0x0346
        MOVI48           R0, 8388608   # 0x034a
        SETP_LT_U_NP     P1, R0, R11, R0   # 0x0350
        ST_PRED_LOCAL    2, 240   # 0x0354
        MOV_P            R11, 1, R2, R0, R0   # 0x0358
        MOVI48           R0, 8388607   # 0x035c
        AND              R2, R11, R0, R0   # 0x0362
        MOVI48           R0, 1065353216   # 0x0366
        C_OR             R0, R2   # 0x036c
        FMUL             R2, R0, R14, R0   # 0x036e
        FFMA_F0          R7, R8, R2, R0   # 0x0372
        C_MOV            R10, R0   # 0x0376
        ST_LOCAL         R10, 40   # 0x0378
        FFMA_F0          R14, R7, R14, R2   # 0x037c
        ADDI             R7, R1, -1   # 0x0380
        FSUB             R0, R1, R7, R0   # 0x0384
        MOVI48           R2, 1056964608   # 0x0388
        C_FMUL           R0, R2   # 0x038e
        FFMA_F0          R2, R6, R1, R12   # 0x0390
        FFMA_F0          R0, R5, R0, R2   # 0x0394
        ANDI             R5, R1, 1   # 0x0398
        SETP_NE_NPI      P1, R0, R5, 0   # 0x039c
        ST_PRED_LOCAL    2, 248   # 0x03a0
        C_MOV            R5, R1   # 0x03a4
        MOV_P            R5, 1, R7, R0, R0   # 0x03a6
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x03aa
        C_MOV            R9, R1   # 0x03ae
        MOV_P            R9, 2, R5, R0, R0   # 0x03b0
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x03b4
        MOV_P            R9, 2, R7, R0, R0   # 0x03b8
        ADDI             R0, R14, -1   # 0x03bc
        FSUB             R7, R14, R0, R0   # 0x03c0
        MOVI48           R5, 1056964608   # 0x03c4
        C_FMUL           R7, R5   # 0x03ca
        FFMA_F0          R5, R8, R14, R10   # 0x03cc
        FFMA_F0          R3, R3, R7, R5   # 0x03d0
        ANDI             R7, R14, 1   # 0x03d4
        SETP_NE_NPI      P2, R0, R7, 0   # 0x03d8
        C_MOV            R7, R14   # 0x03dc
        MOV_P            R7, 2, R0, R0, R0   # 0x03de
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x03e2
        C_MOV            R10, R14   # 0x03e6
        MOV_P            R10, 1, R7, R0, R0   # 0x03e8
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x03ec
        MOV_P            R10, 1, R0, R0, R0   # 0x03f0
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x03f4
        C_MOV            R0, R1   # 0x03f8
        MOV_P            R0, 1, R9, R0, R0   # 0x03fa
        ADDI             R3, R1, 1   # 0x03fe
        FSUB             R1, R3, R1, R0   # 0x0402
        C_MOV            R7, R0   # 0x0406
        LD_PRED_LOCAL    2, 248   # 0x0408
        MOV_P            R7, 1, R3, R0, R0   # 0x040c
        MOVI48           R9, 1056964608   # 0x0410
        C_FMUL           R1, R9   # 0x0416
        FFMA_F0          R1, R6, R1, R2   # 0x0418
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x041c
        C_MOV            R9, R0   # 0x0420
        MOV_P            R9, 1, R7, R0, R0   # 0x0422
        MOVI             R7, 0   # 0x0426
        SETP_LT_F_NP     P1, R0, R7, R1   # 0x042a
        MOV_P            R9, 1, R3, R0, R0   # 0x042e
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x0432
        C_MOV            R1, R14   # 0x0436
        MOV_P            R1, 1, R10, R0, R0   # 0x0438
        ADDI             R3, R14, 1   # 0x043c
        FSUB             R7, R3, R14, R0   # 0x0440
        C_MOV            R10, R1   # 0x0444
        MOV_P            R10, 2, R3, R0, R0   # 0x0446
        MOVI48           R14, 1056964608   # 0x044a
        C_FMUL           R7, R14   # 0x0450
        FFMA_F0          R7, R8, R7, R5   # 0x0452
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x0456
        C_MOV            R14, R1   # 0x045a
        MOV_P            R14, 1, R10, R0, R0   # 0x045c
        MOVI             R10, 0   # 0x0460
        SETP_LT_F_NP     P1, R0, R10, R7   # 0x0464
        MOV_P            R14, 1, R3, R0, R0   # 0x0468
        MOVI             R3, 0   # 0x046c
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x0470
        MOV_P            R0, 1, R9, R0, R0   # 0x0474
        MOVI             R2, 0   # 0x0478
        SETP_LT_F_NP     P1, R0, R2, R5   # 0x047c
        MOV_P            R1, 1, R14, R0, R0   # 0x0480
        MOVI48           R14, 1266679808   # 0x0484
        LD_LOCAL         R2, 32   # 0x048a
        SHRI             R2, R2, 23   # 0x048e
        MOVI             R9, 24   # 0x0492
        LD_PRED_LOCAL    2, 232   # 0x0496
        MOV_P            R3, 1, R9, R0, R0   # 0x049a
        SUB              R2, R3, R2, R0   # 0x049e
        SHRI             R3, R13, 23   # 0x04a2
        MOVI             R13, 0   # 0x04a6
        MOVI             R5, 0   # 0x04aa
        LD_PRED_LOCAL    2, 244   # 0x04ae
        MOV_P            R5, 1, R9, R0, R0   # 0x04b2
        C_SUB            R3, R5   # 0x04b6
        C_ADD            R2, R3   # 0x04b8
        SHRI             R3, R0, 23   # 0x04ba
        C_ADD            R2, R3   # 0x04be
        FFMA_F0          R3, R6, R0, R12   # 0x04c0
        MOVI             R7, 1   # 0x04c4
        SUB              R5, R7, R2, R0   # 0x04c8
        SETP_LT_NP       P1, R0, R9, R5   # 0x04cc
        ST_PRED_LOCAL    2, 232   # 0x04d0
        MOV_P            R5, 1, R9, R0, R0   # 0x04d4
        ADDI             R6, R5, -1   # 0x04d8
        SHL              R6, R7, R6, R0   # 0x04dc
        C_SHL            R7, R5   # 0x04e0
        ADDI             R7, R7, -1   # 0x04e2
        MOVI48           R9, 8388607   # 0x04e6
        C_AND            R0, R9   # 0x04ec
        MOVI48           R9, 8388608   # 0x04ee
        C_OR             R9, R0   # 0x04f4
        C_AND            R7, R9   # 0x04f6
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x04f8
        ST_PRED_LOCAL    2, 244   # 0x04fc
        SETP_EQ_NP       P1, R0, R7, R6   # 0x0500
        ST_PRED_LOCAL    2, 248   # 0x0504
        SHR              R6, R9, R5, R0   # 0x0508
        ANDI             R5, R6, 1   # 0x050c
        SETP_NE_NPI      P1, R0, R5, 0   # 0x0510
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x0514
        PAND             P1, 2, 1   # 0x0518
        SETP_LT_F_NP     P2, R0, R13, R3   # 0x051a
        POR              P1, 2, 1   # 0x051e
        LD_PRED_LOCAL    4, 244   # 0x0520
        PAND             P1, 2, 1   # 0x0524
        ADDI             R2, R2, -127   # 0x0526
        SHLI             R3, R2, 23   # 0x052a
        C_OR             R0, R3   # 0x052e
        LD_PRED_LOCAL    4, 240   # 0x0530
        POR              P1, 2, 1   # 0x0534
        ADDI_P           R6, 1, R6, 1   # 0x0536
        LD_PRED_LOCAL    2, 232   # 0x053a
        MOV_P            R6, 1, R13, R0, R0   # 0x053e
        MOVI48           R12, 1065353216   # 0x0542
        C_ADD            R0, R12   # 0x0548
        MOVI48           R3, 4294967169   # 0x054a
        SETP_LT_NP       P1, R0, R3, R2   # 0x0550
        MOV_P            R6, 1, R0, R0, R0   # 0x0554
        LD_LOCAL         R0, 36   # 0x0558
        SHRI             R0, R0, 23   # 0x055c
        MOVI             R3, 0   # 0x0560
        MOVI             R9, 24   # 0x0564
        LD_PRED_LOCAL    2, 236   # 0x0568
        MOV_P            R3, 1, R9, R0, R0   # 0x056c
        SUB              R0, R3, R0, R0   # 0x0570
        SHRI             R3, R11, 23   # 0x0574
        MOVI48           R10, 8388608   # 0x0578
        MOVI             R5, 0   # 0x057e
        LD_PRED_LOCAL    2, 240   # 0x0582
        MOV_P            R5, 1, R9, R0, R0   # 0x0586
        C_SUB            R3, R5   # 0x058a
        C_ADD            R0, R3   # 0x058c
        SHRI             R3, R1, 23   # 0x058e
        C_ADD            R3, R0   # 0x0592
        LD_LOCAL         R0, 40   # 0x0594
        FFMA_F0          R5, R8, R1, R0   # 0x0598
        MOVI             R8, 1   # 0x059c
        SUB              R0, R8, R3, R0   # 0x05a0
        SETP_LT_NP       P1, R0, R9, R0   # 0x05a4
        ST_PRED_LOCAL    2, 232   # 0x05a8
        MOV_P            R0, 1, R9, R0, R0   # 0x05ac
        ADDI             R7, R0, -1   # 0x05b0
        SHL              R7, R8, R7, R0   # 0x05b4
        C_SHL            R8, R0   # 0x05b8
        ADDI             R8, R8, -1   # 0x05ba
        MOVI48           R9, 8388607   # 0x05be
        C_AND            R1, R9   # 0x05c4
        OR               R9, R1, R10, R0   # 0x05c6
        C_AND            R8, R9   # 0x05ca
        SETP_LT_U_NP     P1, R0, R7, R8   # 0x05cc
        ST_PRED_LOCAL    2, 236   # 0x05d0
        MOVI48           R10, 2147483647   # 0x05d4
        SETP_EQ_NP       P1, R0, R8, R7   # 0x05da
        ST_PRED_LOCAL    2, 240   # 0x05de
        SHR              R0, R9, R0, R0   # 0x05e2
        ANDI             R7, R0, 1   # 0x05e6
        SETP_NE_NPI      P1, R0, R7, 0   # 0x05ea
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x05ee
        PAND             P1, 2, 1   # 0x05f2
        SETP_LT_F_NP     P2, R0, R13, R5   # 0x05f4
        POR              P1, 2, 1   # 0x05f8
        LD_PRED_LOCAL    4, 236   # 0x05fa
        PAND             P1, 2, 1   # 0x05fe
        ADDI             R5, R3, -127   # 0x0600
        SHLI             R3, R5, 23   # 0x0604
        C_OR             R1, R3   # 0x0608
        LD_PRED_LOCAL    4, 232   # 0x060a
        POR              P1, 2, 1   # 0x060e
        ADDI_P           R0, 1, R0, 1   # 0x0610
        LD_PRED_LOCAL    2, 232   # 0x0614
        MOV_P            R0, 1, R13, R0, R0   # 0x0618
        C_ADD            R1, R12   # 0x061c
        MOVI48           R3, 4294967169   # 0x061e
        SETP_LT_NP       P1, R0, R3, R5   # 0x0624
        MOV_P            R0, 1, R1, R0, R0   # 0x0628
        LD_LOCAL         R1, 168   # 0x062c
        C_XOR            R1, R4   # 0x0630
        MOVI             R3, 127   # 0x0632
        SETP_LT_NP       P1, R0, R3, R2   # 0x0636
        MOVI48           R12, 2139095040   # 0x063a
        MOV_P            R6, 1, R12, R0, R0   # 0x0640
        LD_LOCAL         R4, 12   # 0x0644
        SETP_EQ_NP       P1, R0, R4, R12   # 0x0648
        MOV_P            R6, 1, R13, R0, R0   # 0x064c
        LD_LOCAL         R7, 20   # 0x0650
        SETP_EQ_NPI      P2, R0, R7, 0   # 0x0654
        MOV_P            R6, 2, R13, R0, R0   # 0x0658
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x065c
        MOV_P            R6, 2, R12, R0, R0   # 0x0660
        MOVI48           R2, 2147483648   # 0x0664
        C_AND            R1, R2   # 0x066a
        MOVI48           R8, 2147483648   # 0x066c
        SETP_EQ_NP       P2, R0, R7, R12   # 0x0672
        MOV_P            R6, 2, R12, R0, R0   # 0x0676
        C_OR             R1, R6   # 0x067a
        C_MOV            R2, R1   # 0x067c
        MOV_P            R2, 1, R10, R0, R0   # 0x067e
        MOV_P            R1, 2, R2, R0, R0   # 0x0682
        LD_LOCAL         R2, 172   # 0x0686
        LD_LOCAL         R6, 28   # 0x068a
        C_XOR            R2, R6   # 0x068e
        SETP_LT_NP       P1, R0, R3, R5   # 0x0690
        MOV_P            R0, 1, R12, R0, R0   # 0x0694
        LD_LOCAL         R5, 16   # 0x0698
        SETP_EQ_NP       P1, R0, R5, R12   # 0x069c
        MOV_P            R0, 1, R13, R0, R0   # 0x06a0
        LD_LOCAL         R6, 24   # 0x06a4
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x06a8
        MOV_P            R0, 2, R13, R0, R0   # 0x06ac
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x06b0
        MOV_P            R0, 2, R12, R0, R0   # 0x06b4
        C_AND            R2, R8   # 0x06b8
        SETP_EQ_NP       P2, R0, R6, R12   # 0x06ba
        MOV_P            R0, 2, R12, R0, R0   # 0x06be
        OR               R11, R0, R2, R0   # 0x06c2
        C_MOV            R0, R11   # 0x06c6
        MOV_P            R0, 1, R10, R0, R0   # 0x06c8
        MOV_P            R11, 2, R0, R0, R0   # 0x06cc
        OR               R0, R7, R4, R0   # 0x06d0
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x06d4
        MOV_P            R1, 1, R10, R0, R0   # 0x06d8
        OR               R0, R6, R5, R0   # 0x06dc
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x06e0
        MOV_P            R11, 1, R10, R0, R0   # 0x06e4
        SETP_LT_U_NP     P1, R0, R12, R4   # 0x06e8
        MOV_P            R1, 1, R10, R0, R0   # 0x06ec
        SETP_LT_U_NP     P1, R0, R12, R5   # 0x06f0
        MOV_P            R11, 1, R10, R0, R0   # 0x06f4
        SETP_LT_U_NP     P1, R0, R12, R7   # 0x06f8
        MOV_P            R1, 1, R10, R0, R0   # 0x06fc
        SETP_LT_U_NP     P1, R0, R12, R6   # 0x0700
        MOV_P            R11, 1, R10, R0, R0   # 0x0704
        C_FADD           R11, R11   # 0x0708
        MOVI48           R0, 3212836864   # 0x070a
        C_FADD           R11, R0   # 0x0710
        C_FADD           R1, R1   # 0x0712
        MOVI48           R2, 1065353216   # 0x0714
        FSUB             R1, R2, R1, R0   # 0x071a
        MOVI48           R0, 1056964608   # 0x071e
        C_FMUL           R1, R0   # 0x0724
        ST_LOCAL         R1, 40   # 0x0726
        C_FMUL           R11, R0   # 0x072a
        MOVI48           R6, 1056964608   # 0x072c
        FMUL             R0, R11, R11, R0   # 0x0732
        FFMA_ACC_F0      R0, R1, R1   # 0x0736
        C_FADD           R0, R2   # 0x0738
        MOVI48           R4, 1065353216   # 0x073a
        FMUL             R1, R0, R14, R0   # 0x0740
        MOVI48           R8, 8388608   # 0x0744
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x074a
        C_MOV            R2, R0   # 0x074e
        MOV_P            R2, 1, R1, R0, R0   # 0x0750
        MOVI             R1, 0   # 0x0754
        MOVI             R3, 24   # 0x0758
        MOV_P            R1, 1, R3, R0, R0   # 0x075c
        SHRI             R3, R2, 23   # 0x0760
        SUB              R1, R3, R1, R0   # 0x0764
        MOVI48           R7, 8388607   # 0x0768
        C_AND            R2, R7   # 0x076e
        ADDI             R1, R1, -127   # 0x0770
        ANDI             R3, R1, 1   # 0x0774
        SHLI             R3, R3, 23   # 0x0778
        C_OR             R2, R3   # 0x077c
        C_ADD            R2, R4   # 0x077e
        RSQRT_F32        R3, R2, R0, R0   # 0x0780
        FMUL             R4, R2, R3, R0   # 0x0784
        C_FMUL           R3, R6   # 0x0788
        FNEG_F0          R5, R4, R0, R0   # 0x078a
        FFMA_F0          R5, R5, R3, R6   # 0x078e
        MOVI48           R9, 1056964608   # 0x0792
        FFMA_ACC_F0      R4, R4, R5   # 0x0798
        FNEG_F0          R6, R4, R0, R0   # 0x079a
        FFMA_ACC_F0      R2, R6, R4   # 0x079e
        FFMA_ACC_F0      R3, R3, R5   # 0x07a0
        FFMA_F0          R2, R2, R3, R4   # 0x07a2
        ANDI             R1, R1, 1022   # 0x07a6
        SHLI             R1, R1, 22   # 0x07aa
        C_ADD            R1, R2   # 0x07ae
        SETP_EQ_NP       P1, R0, R0, R12   # 0x07b0
        MOV_P            R1, 1, R0, R0, R0   # 0x07b4
        AND              R2, R0, R10, R0   # 0x07b8
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x07bc
        MOV_P            R1, 1, R0, R0, R0   # 0x07c0
        SETP_LT_NPI      P1, R0, R0, 0   # 0x07c4
        C_MOV            R0, R1   # 0x07c8
        MOV_P            R0, 1, R10, R0, R0   # 0x07ca
        SETP_NE_NPI      P1, R0, R2, 0   # 0x07ce
        MOV_P            R1, 1, R0, R0, R0   # 0x07d2
        SETP_LT_U_NP     P1, R0, R12, R2   # 0x07d6
        MOV_P            R1, 1, R10, R0, R0   # 0x07da
        AND              R2, R1, R10, R0   # 0x07de
        FMUL             R0, R2, R14, R0   # 0x07e2
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x07e6
        ST_PRED_LOCAL    2, 232   # 0x07ea
        C_MOV            R3, R2   # 0x07ee
        MOV_P            R3, 1, R0, R0, R0   # 0x07f0
        AND              R0, R3, R7, R0   # 0x07f4
        MOVI48           R8, 1065353216   # 0x07f8
        OR               R4, R0, R8, R0   # 0x07fe
        RCP_F32          R5, R4, R0, R0   # 0x0802
        FNEG_F0          R0, R4, R0, R0   # 0x0806
        FFMA_F0          R6, R0, R5, R8   # 0x080a
        FFMA_ACC_F0      R5, R5, R6   # 0x080e
        FFMA_F0          R6, R0, R5, R8   # 0x0810
        FFMA_ACC_F0      R5, R5, R6   # 0x0814
        FFMA_F0          R6, R0, R5, R8   # 0x0816
        FFMA_ACC_F0      R5, R6, R5   # 0x081a
        ADDI             R6, R5, -1   # 0x081c
        FSUB             R7, R5, R6, R0   # 0x0820
        C_FMUL           R7, R9   # 0x0824
        FFMA_ACC_F0      R8, R0, R5   # 0x0826
        FFMA_F0          R4, R4, R7, R8   # 0x0828
        ANDI             R7, R5, 1   # 0x082c
        SETP_NE_NPI      P2, R0, R7, 0   # 0x0830
        C_MOV            R7, R5   # 0x0834
        MOV_P            R7, 2, R6, R0, R0   # 0x0836
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x083a
        C_MOV            R9, R5   # 0x083e
        MOV_P            R9, 1, R7, R0, R0   # 0x0840
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x0844
        MOV_P            R9, 1, R6, R0, R0   # 0x0848
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x084c
        C_MOV            R4, R5   # 0x0850
        MOV_P            R4, 1, R9, R0, R0   # 0x0852
        ADDI             R6, R5, 1   # 0x0856
        FSUB             R5, R6, R5, R0   # 0x085a
        MOVI48           R7, 1056964608   # 0x085e
        C_FMUL           R5, R7   # 0x0864
        C_MOV            R7, R4   # 0x0866
        MOV_P            R7, 2, R6, R0, R0   # 0x0868
        FFMA_F0          R5, R0, R5, R8   # 0x086c
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0870
        C_MOV            R9, R4   # 0x0874
        MOV_P            R9, 1, R7, R0, R0   # 0x0876
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x087a
        MOV_P            R9, 1, R6, R0, R0   # 0x087e
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x0882
        MOV_P            R4, 1, R9, R0, R0   # 0x0886
        SHRI             R3, R3, 23   # 0x088a
        MOVI             R5, 0   # 0x088e
        MOVI             R6, 24   # 0x0892
        LD_PRED_LOCAL    2, 232   # 0x0896
        MOV_P            R5, 1, R6, R0, R0   # 0x089a
        SUB              R3, R5, R3, R0   # 0x089e
        SHRI             R5, R4, 23   # 0x08a2
        C_ADD            R5, R3   # 0x08a6
        MOVI48           R3, 4294967170   # 0x08a8
        C_SUB            R3, R5   # 0x08ae
        SETP_LT_NP       P1, R0, R6, R3   # 0x08b0
        ST_PRED_LOCAL    2, 232   # 0x08b4
        MOVI             R6, 24   # 0x08b8
        MOV_P            R3, 1, R6, R0, R0   # 0x08bc
        ADDI             R6, R3, -1   # 0x08c0
        MOVI             R7, 1   # 0x08c4
        SHL              R6, R7, R6, R0   # 0x08c8
        C_SHL            R7, R3   # 0x08cc
        MOVI48           R8, 8388607   # 0x08ce
        C_AND            R8, R4   # 0x08d4
        MOVI48           R9, 8388608   # 0x08d6
        C_OR             R9, R8   # 0x08dc
        SHR              R3, R9, R3, R0   # 0x08de
        ADDI             R7, R7, -1   # 0x08e2
        C_AND            R7, R9   # 0x08e6
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x08e8
        ST_PRED_LOCAL    2, 236   # 0x08ec
        SETP_EQ_NP       P1, R0, R7, R6   # 0x08f0
        ST_PRED_LOCAL    2, 240   # 0x08f4
        SHLI             R6, R5, 23   # 0x08f8
        C_OR             R6, R8   # 0x08fc
        MOVI48           R7, 1065353216   # 0x08fe
        FFMA_F0          R0, R0, R4, R7   # 0x0904
        ANDI             R4, R3, 1   # 0x0908
        SETP_NE_NPI      P1, R0, R4, 0   # 0x090c
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0910
        PAND             P1, 2, 1   # 0x0914
        SETP_LT_F_NP     P2, R0, R13, R0   # 0x0916
        POR              P1, 2, 1   # 0x091a
        LD_PRED_LOCAL    4, 236   # 0x091c
        PAND             P1, 2, 1   # 0x0920
        ADD              R0, R6, R7, R0   # 0x0922
        LD_PRED_LOCAL    4, 232   # 0x0926
        POR              P1, 2, 1   # 0x092a
        ADDI_P           R3, 1, R3, 1   # 0x092c
        LD_PRED_LOCAL    2, 232   # 0x0930
        MOV_P            R3, 1, R13, R0, R0   # 0x0934
        MOVI48           R4, 4294967169   # 0x0938
        SETP_LT_NP       P1, R0, R4, R5   # 0x093e
        MOV_P            R3, 1, R0, R0, R0   # 0x0942
        MOVI             R0, 127   # 0x0946
        SETP_LT_NP       P1, R0, R0, R5   # 0x094a
        MOV_P            R3, 1, R12, R0, R0   # 0x094e
        SETP_EQ_NP       P1, R0, R2, R12   # 0x0952
        MOV_P            R3, 1, R13, R0, R0   # 0x0956
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x095a
        MOV_P            R3, 1, R12, R0, R0   # 0x095e
        SETP_LT_U_NP     P1, R0, R12, R2   # 0x0962
        MOVI48           R0, 2147483648   # 0x0966
        C_AND            R0, R1   # 0x096c
        C_OR             R0, R3   # 0x096e
        MOV_P            R0, 1, R10, R0, R0   # 0x0970
        MOVI48           R1, 1080452710   # 0x0974
        ST_LOCAL         R1, 24   # 0x097a
        LD_LOCAL         R1, 40   # 0x097e
        C_FMUL           R1, R0   # 0x0982
        ST_LOCAL         R1, 40   # 0x0984
        C_FMUL           R11, R0   # 0x0988
        ST_LOCAL         R11, 16   # 0x098a
        FNEG_F0          R11, R0, R0, R0   # 0x098e
        MOVI             R3, 0   # 0x0992
        MOVI             R0, 0   # 0x0996
        ST_LOCAL         R0, 128   # 0x099a
        ST_LOCAL         R0, 124   # 0x099e
        ST_LOCAL         R0, 28   # 0x09a2
        ST_LOCAL         R0, 32   # 0x09a6
        MOVI48           R0, 1065353216   # 0x09aa
        ST_LOCAL         R0, 152   # 0x09b0
        ST_LOCAL         R0, 156   # 0x09b4
        ST_LOCAL         R0, 160   # 0x09b8
        MOVI             R0, 0   # 0x09bc
        ST_LOCAL         R0, 116   # 0x09c0
L09c4:  ST_LOCAL         R11, 20   # 0x09c4
        ST_LOCAL         R3, 132   # 0x09c8
        FABS_F0          R1, R11, R0, R0   # 0x09cc
        C_FMUL           R1, R14   # 0x09d0
        AND              R2, R11, R10, R0   # 0x09d2
        ST_LOCAL         R2, 84   # 0x09d6
        MOVI48           R12, 8388608   # 0x09da
        SETP_LT_U_NP     P1, R0, R2, R12   # 0x09e0
        ST_PRED_LOCAL    2, 236   # 0x09e4
        ST_LOCAL         R1, 136   # 0x09e8
        MOV_P            R2, 1, R1, R0, R0   # 0x09ec
        ST_LOCAL         R2, 44   # 0x09f0
        MOVI48           R0, 8388607   # 0x09f4
        C_AND            R0, R2   # 0x09fa
        MOVI48           R14, 1266679808   # 0x09fc
        MOVI48           R11, 8388607   # 0x0a02
        MOVI48           R5, 1065353216   # 0x0a08
        C_OR             R0, R5   # 0x0a0e
        RCP_F32          R1, R0, R0, R0   # 0x0a10
        FNEG_F0          R3, R0, R0, R0   # 0x0a14
        FFMA_F0          R2, R3, R1, R5   # 0x0a18
        FFMA_ACC_F0      R1, R1, R2   # 0x0a1c
        FFMA_F0          R2, R3, R1, R5   # 0x0a1e
        FFMA_ACC_F0      R1, R1, R2   # 0x0a22
        FFMA_F0          R2, R3, R1, R5   # 0x0a24
        FFMA_ACC_F0      R1, R2, R1   # 0x0a28
        ADDI             R2, R1, -1   # 0x0a2a
        FSUB             R6, R1, R2, R0   # 0x0a2e
        MOVI48           R7, 1056964608   # 0x0a32
        C_FMUL           R6, R7   # 0x0a38
        MOVI48           R4, 1056964608   # 0x0a3a
        FFMA_ACC_F0      R5, R3, R1   # 0x0a40
        ST_LOCAL         R3, 48   # 0x0a42
        FFMA_F0          R0, R0, R6, R5   # 0x0a46
        ANDI             R6, R1, 1   # 0x0a4a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x0a4e
        C_MOV            R6, R1   # 0x0a52
        MOV_P            R6, 1, R2, R0, R0   # 0x0a54
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0a58
        C_MOV            R7, R1   # 0x0a5c
        MOV_P            R7, 2, R6, R0, R0   # 0x0a5e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0a62
        MOV_P            R7, 2, R2, R0, R0   # 0x0a66
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x0a6a
        C_MOV            R9, R1   # 0x0a6e
        MOV_P            R9, 2, R7, R0, R0   # 0x0a70
        ADDI             R0, R1, 1   # 0x0a74
        FSUB             R1, R0, R1, R0   # 0x0a78
        C_MOV            R2, R9   # 0x0a7c
        MOV_P            R2, 1, R0, R0, R0   # 0x0a7e
        C_FMUL           R1, R4   # 0x0a82
        FFMA_F0          R1, R3, R1, R5   # 0x0a84
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0a88
        C_MOV            R8, R9   # 0x0a8c
        MOV_P            R8, 1, R2, R0, R0   # 0x0a8e
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x0a92
        MOV_P            R8, 1, R0, R0, R0   # 0x0a96
        LD_LOCAL         R0, 16   # 0x0a9a
        ST_LOCAL         R0, 16   # 0x0a9e
        FABS_F0          R1, R0, R0, R0   # 0x0aa2
        C_FMUL           R1, R14   # 0x0aa6
        AND              R2, R0, R10, R0   # 0x0aa8
        ST_LOCAL         R2, 96   # 0x0aac
        SETP_LT_U_NP     P1, R0, R2, R12   # 0x0ab0
        ST_PRED_LOCAL    2, 232   # 0x0ab4
        ST_LOCAL         R1, 144   # 0x0ab8
        MOV_P            R2, 1, R1, R0, R0   # 0x0abc
        ST_LOCAL         R2, 36   # 0x0ac0
        AND              R0, R2, R11, R0   # 0x0ac4
        MOVI48           R1, 1065353216   # 0x0ac8
        OR               R7, R0, R1, R0   # 0x0ace
        RCP_F32          R0, R7, R0, R0   # 0x0ad2
        FNEG_F0          R2, R7, R0, R0   # 0x0ad6
        FFMA_F0          R6, R2, R0, R1   # 0x0ada
        FFMA_ACC_F0      R0, R0, R6   # 0x0ade
        FFMA_F0          R6, R2, R0, R1   # 0x0ae0
        FFMA_ACC_F0      R0, R0, R6   # 0x0ae4
        FFMA_F0          R6, R2, R0, R1   # 0x0ae6
        ST_LOCAL         R2, 12   # 0x0aea
        FFMA_F0          R13, R6, R0, R0   # 0x0aee
        MOVI48           R0, 2147483647   # 0x0af2
        ADDI             R10, R13, -1   # 0x0af8
        FSUB             R11, R13, R10, R0   # 0x0afc
        C_FMUL           R11, R4   # 0x0b00
        FFMA_F0          R6, R2, R13, R1   # 0x0b02
        FFMA_F0          R7, R7, R11, R6   # 0x0b06
        ANDI             R11, R13, 1   # 0x0b0a
        SETP_NE_NPI      P1, R0, R11, 0   # 0x0b0e
        ST_PRED_LOCAL    2, 244   # 0x0b12
        C_MOV            R11, R13   # 0x0b16
        MOV_P            R11, 1, R10, R0, R0   # 0x0b18
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x0b1c
        C_MOV            R2, R13   # 0x0b20
        MOV_P            R2, 1, R11, R0, R0   # 0x0b22
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x0b26
        MOV_P            R2, 1, R10, R0, R0   # 0x0b2a
        LD_LOCAL         R3, 40   # 0x0b2e
        ST_LOCAL         R3, 40   # 0x0b32
        FABS_F0          R1, R3, R0, R0   # 0x0b36
        C_FMUL           R1, R14   # 0x0b3a
        AND              R4, R3, R0, R0   # 0x0b3c
        ST_LOCAL         R4, 88   # 0x0b40
        MOVI48           R0, 8388608   # 0x0b44
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x0b4a
        ST_PRED_LOCAL    2, 240   # 0x0b4e
        C_MOV            R7, R4   # 0x0b52
        ST_LOCAL         R1, 140   # 0x0b54
        MOV_P            R7, 1, R1, R0, R0   # 0x0b58
        MOVI48           R0, 8388607   # 0x0b5c
        AND              R10, R7, R0, R0   # 0x0b62
        MOVI48           R4, 1065353216   # 0x0b66
        C_OR             R10, R4   # 0x0b6c
        RCP_F32          R11, R10, R0, R0   # 0x0b6e
        FNEG_F0          R12, R10, R0, R0   # 0x0b72
        FFMA_F0          R14, R12, R11, R4   # 0x0b76
        FFMA_ACC_F0      R11, R11, R14   # 0x0b7a
        FFMA_F0          R14, R12, R11, R4   # 0x0b7c
        FFMA_ACC_F0      R11, R11, R14   # 0x0b80
        FFMA_F0          R14, R12, R11, R4   # 0x0b82
        FFMA_F0          R14, R14, R11, R11   # 0x0b86
        ADDI             R1, R14, -1   # 0x0b8a
        FSUB             R0, R14, R1, R0   # 0x0b8e
        MOVI48           R3, 1056964608   # 0x0b92
        C_FMUL           R0, R3   # 0x0b98
        FFMA_F0          R11, R12, R14, R4   # 0x0b9a
        FFMA_F0          R0, R10, R0, R11   # 0x0b9e
        ANDI             R10, R14, 1   # 0x0ba2
        SETP_NE_NPI      P2, R0, R10, 0   # 0x0ba6
        C_MOV            R10, R14   # 0x0baa
        MOV_P            R10, 2, R1, R0, R0   # 0x0bac
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0bb0
        C_MOV            R4, R14   # 0x0bb4
        MOV_P            R4, 1, R10, R0, R0   # 0x0bb6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0bba
        MOV_P            R4, 1, R1, R0, R0   # 0x0bbe
        MOVI             R0, 0   # 0x0bc2
        SETP_LT_F_NP     P1, R0, R0, R5   # 0x0bc6
        MOV_P            R9, 1, R8, R0, R0   # 0x0bca
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x0bce
        C_MOV            R10, R13   # 0x0bd2
        MOV_P            R10, 1, R2, R0, R0   # 0x0bd4
        ADDI             R0, R13, 1   # 0x0bd8
        FSUB             R1, R0, R13, R0   # 0x0bdc
        MOVI             R13, 0   # 0x0be0
        C_MOV            R2, R10   # 0x0be4
        LD_PRED_LOCAL    2, 244   # 0x0be6
        MOV_P            R2, 1, R0, R0, R0   # 0x0bea
        C_FMUL           R1, R3   # 0x0bee
        LD_LOCAL         R3, 12   # 0x0bf0
        FFMA_F0          R1, R3, R1, R6   # 0x0bf4
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0bf8
        C_MOV            R5, R10   # 0x0bfc
        MOV_P            R5, 1, R2, R0, R0   # 0x0bfe
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x0c02
        MOV_P            R5, 1, R0, R0, R0   # 0x0c06
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0c0a
        C_MOV            R8, R14   # 0x0c0e
        MOV_P            R8, 1, R4, R0, R0   # 0x0c10
        ADDI             R0, R14, 1   # 0x0c14
        FSUB             R1, R0, R14, R0   # 0x0c18
        MOVI48           R14, 1266679808   # 0x0c1c
        MOVI48           R2, 1056964608   # 0x0c22
        C_FMUL           R1, R2   # 0x0c28
        C_MOV            R2, R8   # 0x0c2a
        MOV_P            R2, 2, R0, R0, R0   # 0x0c2c
        FFMA_F0          R1, R12, R1, R11   # 0x0c30
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0c34
        C_MOV            R4, R8   # 0x0c38
        MOV_P            R4, 1, R2, R0, R0   # 0x0c3a
        SETP_LT_F_NP     P1, R0, R13, R1   # 0x0c3e
        MOV_P            R4, 1, R0, R0, R0   # 0x0c42
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x0c46
        MOV_P            R8, 1, R4, R0, R0   # 0x0c4a
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x0c4e
        MOV_P            R10, 1, R5, R0, R0   # 0x0c52
        LD_LOCAL         R0, 44   # 0x0c56
        SHRI             R0, R0, 23   # 0x0c5a
        MOVI             R6, 0   # 0x0c5e
        MOVI             R1, 0   # 0x0c62
        MOVI             R2, 24   # 0x0c66
        LD_PRED_LOCAL    2, 236   # 0x0c6a
        MOV_P            R1, 1, R2, R0, R0   # 0x0c6e
        SUB              R0, R1, R0, R0   # 0x0c72
        SHRI             R1, R9, 23   # 0x0c76
        ADD              R4, R1, R0, R0   # 0x0c7a
        MOVI48           R0, 4294967170   # 0x0c7e
        C_SUB            R0, R4   # 0x0c84
        SETP_LT_NP       P1, R0, R2, R0   # 0x0c86
        ST_PRED_LOCAL    2, 236   # 0x0c8a
        MOV_P            R0, 1, R2, R0, R0   # 0x0c8e
        MOVI             R11, 1   # 0x0c92
        SHL              R1, R11, R0, R0   # 0x0c96
        ADDI             R1, R1, -1   # 0x0c9a
        LD_LOCAL         R2, 48   # 0x0c9e
        MOVI48           R3, 1065353216   # 0x0ca2
        FFMA_F0          R2, R2, R9, R3   # 0x0ca8
        MOVI48           R5, 8388607   # 0x0cac
        C_AND            R9, R5   # 0x0cb2
        MOVI48           R3, 8388608   # 0x0cb4
        C_OR             R3, R9   # 0x0cba
        C_AND            R1, R3   # 0x0cbc
        C_SHR            R3, R0   # 0x0cbe
        ADDI             R0, R0, -1   # 0x0cc0
        SHL              R0, R11, R0, R0   # 0x0cc4
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0cc8
        ST_PRED_LOCAL    2, 244   # 0x0ccc
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0cd0
        ST_PRED_LOCAL    2, 248   # 0x0cd4
        ST_LOCAL         R4, 52   # 0x0cd8
        SHLI             R0, R4, 23   # 0x0cdc
        C_OR             R0, R9   # 0x0ce0
        ANDI             R1, R3, 1   # 0x0ce2
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0ce6
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0cea
        PAND             P1, 2, 1   # 0x0cee
        SETP_LT_F_NP     P2, R0, R13, R2   # 0x0cf0
        POR              P1, 2, 1   # 0x0cf4
        LD_PRED_LOCAL    4, 244   # 0x0cf6
        PAND             P1, 2, 1   # 0x0cfa
        LD_PRED_LOCAL    4, 240   # 0x0cfc
        POR              P1, 2, 1   # 0x0d00
        ADDI_P           R3, 1, R3, 1   # 0x0d02
        LD_PRED_LOCAL    2, 236   # 0x0d06
        MOV_P            R3, 1, R6, R0, R0   # 0x0d0a
        MOVI48           R2, 1065353216   # 0x0d0e
        C_ADD            R0, R2   # 0x0d14
        MOVI48           R1, 4294967169   # 0x0d16
        SETP_LT_NP       P1, R0, R1, R4   # 0x0d1c
        MOV_P            R3, 1, R0, R0, R0   # 0x0d20
        SHRI             R0, R7, 23   # 0x0d24
        MOVI             R1, 0   # 0x0d28
        LD_PRED_LOCAL    2, 240   # 0x0d2c
        MOVI             R4, 24   # 0x0d30
        MOV_P            R1, 1, R4, R0, R0   # 0x0d34
        SUB              R0, R1, R0, R0   # 0x0d38
        SHRI             R1, R8, 23   # 0x0d3c
        ADD              R9, R1, R0, R0   # 0x0d40
        MOVI48           R0, 4294967170   # 0x0d44
        C_SUB            R0, R9   # 0x0d4a
        SETP_LT_NP       P1, R0, R4, R0   # 0x0d4c
        ST_PRED_LOCAL    2, 236   # 0x0d50
        MOV_P            R0, 1, R4, R0, R0   # 0x0d54
        MOVI             R4, 1   # 0x0d58
        SHL              R1, R4, R0, R0   # 0x0d5c
        ADDI             R1, R1, -1   # 0x0d60
        FFMA_ACC_F0      R2, R12, R8   # 0x0d64
        C_AND            R8, R5   # 0x0d66
        MOVI48           R12, 8388607   # 0x0d68
        MOVI48           R5, 8388608   # 0x0d6e
        OR               R7, R8, R5, R0   # 0x0d74
        C_AND            R1, R7   # 0x0d78
        C_SHR            R7, R0   # 0x0d7a
        ADDI             R0, R0, -1   # 0x0d7c
        SHL              R0, R4, R0, R0   # 0x0d80
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0d84
        ST_PRED_LOCAL    2, 240   # 0x0d88
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0d8c
        ST_PRED_LOCAL    2, 244   # 0x0d90
        SHLI             R0, R9, 23   # 0x0d94
        C_OR             R0, R8   # 0x0d98
        ANDI             R1, R7, 1   # 0x0d9a
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0d9e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0da2
        PAND             P1, 2, 1   # 0x0da6
        SETP_LT_F_NP     P2, R0, R13, R2   # 0x0da8
        POR              P1, 2, 1   # 0x0dac
        LD_PRED_LOCAL    4, 240   # 0x0dae
        PAND             P1, 2, 1   # 0x0db2
        LD_PRED_LOCAL    4, 236   # 0x0db4
        POR              P1, 2, 1   # 0x0db8
        ADDI_P           R7, 1, R7, 1   # 0x0dba
        LD_PRED_LOCAL    2, 236   # 0x0dbe
        MOV_P            R7, 1, R6, R0, R0   # 0x0dc2
        MOVI48           R5, 1065353216   # 0x0dc6
        C_ADD            R0, R5   # 0x0dcc
        MOVI48           R1, 4294967169   # 0x0dce
        SETP_LT_NP       P1, R0, R1, R9   # 0x0dd4
        MOV_P            R7, 1, R0, R0, R0   # 0x0dd8
        LD_LOCAL         R0, 36   # 0x0ddc
        SHRI             R0, R0, 23   # 0x0de0
        MOVI             R1, 0   # 0x0de4
        LD_PRED_LOCAL    2, 232   # 0x0de8
        MOVI             R4, 24   # 0x0dec
        MOV_P            R1, 1, R4, R0, R0   # 0x0df0
        SUB              R0, R1, R0, R0   # 0x0df4
        SHRI             R1, R10, 23   # 0x0df8
        ADD              R2, R1, R0, R0   # 0x0dfc
        MOVI48           R0, 4294967170   # 0x0e00
        SUB              R1, R0, R2, R0   # 0x0e06
        SETP_LT_NP       P1, R0, R4, R1   # 0x0e0a
        ST_PRED_LOCAL    2, 232   # 0x0e0e
        MOVI             R0, 24   # 0x0e12
        MOV_P            R1, 1, R0, R0, R0   # 0x0e16
        LD_LOCAL         R0, 12   # 0x0e1a
        FFMA_F0          R8, R0, R10, R5   # 0x0e1e
        C_AND            R10, R12   # 0x0e22
        MOVI             R0, 1   # 0x0e24
        C_SHL            R0, R1   # 0x0e28
        ADDI             R0, R0, -1   # 0x0e2a
        MOVI48           R5, 8388608   # 0x0e2e
        OR               R11, R10, R5, R0   # 0x0e34
        AND              R12, R11, R0, R0   # 0x0e38
        SHR              R0, R11, R1, R0   # 0x0e3c
        ADDI             R1, R1, -1   # 0x0e40
        MOVI             R4, 1   # 0x0e44
        ST_LOCAL         R4, 44   # 0x0e48
        SHL              R1, R4, R1, R0   # 0x0e4c
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x0e50
        ST_PRED_LOCAL    2, 236   # 0x0e54
        MOVI48           R11, 8388608   # 0x0e58
        SETP_EQ_NP       P1, R0, R12, R1   # 0x0e5e
        ST_PRED_LOCAL    2, 240   # 0x0e62
        SHLI             R1, R2, 23   # 0x0e66
        C_OR             R1, R10   # 0x0e6a
        ANDI             R10, R0, 1   # 0x0e6c
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0e70
        ST_PRED_LOCAL    2, 244   # 0x0e74
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x0e78
        ST_PRED_LOCAL    2, 248   # 0x0e7c
        MOVI48           R10, 2147483647   # 0x0e80
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x0e86
        LD_PRED_LOCAL    4, 240   # 0x0e8a
        PAND             P1, 1, 2   # 0x0e8e
        LD_PRED_LOCAL    4, 244   # 0x0e90
        POR              P1, 2, 1   # 0x0e94
        LD_PRED_LOCAL    4, 236   # 0x0e96
        PAND             P1, 2, 1   # 0x0e9a
        MOVI48           R4, 1065353216   # 0x0e9c
        C_ADD            R1, R4   # 0x0ea2
        LD_PRED_LOCAL    4, 232   # 0x0ea4
        POR              P1, 2, 1   # 0x0ea8
        ADDI_P           R0, 1, R0, 1   # 0x0eaa
        LD_PRED_LOCAL    2, 232   # 0x0eae
        MOV_P            R0, 1, R6, R0, R0   # 0x0eb2
        MOVI48           R4, 4294967169   # 0x0eb6
        SETP_LT_NP       P1, R0, R4, R2   # 0x0ebc
        MOV_P            R0, 1, R1, R0, R0   # 0x0ec0
        MOVI             R4, 127   # 0x0ec4
        LD_LOCAL         R1, 52   # 0x0ec8
        SETP_LT_NP       P1, R0, R4, R1   # 0x0ecc
        ST_PRED_LOCAL    2, 232   # 0x0ed0
        SETP_LT_NP       P2, R0, R4, R9   # 0x0ed4
        LD_LOCAL         R9, 40   # 0x0ed8
        SETP_LT_NP       P1, R0, R4, R2   # 0x0edc
        MOVI48           R2, 2139095040   # 0x0ee0
        MOV_P            R0, 1, R2, R0, R0   # 0x0ee6
        MOV_P            R7, 2, R2, R0, R0   # 0x0eea
        LD_LOCAL         R8, 88   # 0x0eee
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0ef2
        MOV_P            R7, 1, R6, R0, R0   # 0x0ef6
        LD_LOCAL         R5, 96   # 0x0efa
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0efe
        MOV_P            R0, 1, R6, R0, R0   # 0x0f02
        LD_PRED_LOCAL    2, 232   # 0x0f06
        MOV_P            R3, 1, R2, R0, R0   # 0x0f0a
        LD_LOCAL         R4, 84   # 0x0f0e
        SETP_EQ_NP       P1, R0, R4, R2   # 0x0f12
        MOV_P            R3, 1, R6, R0, R0   # 0x0f16
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x0f1a
        MOV_P            R3, 1, R2, R0, R0   # 0x0f1e
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x0f22
        MOV_P            R0, 1, R2, R0, R0   # 0x0f26
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x0f2a
        C_MOV            R1, R8   # 0x0f2e
        MOV_P            R7, 1, R2, R0, R0   # 0x0f30
        SETP_LT_U_NP     P1, R0, R2, R1   # 0x0f34
        ST_PRED_LOCAL    2, 232   # 0x0f38
        SETP_LT_U_NP     P2, R0, R2, R5   # 0x0f3c
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x0f40
        MOVI48           R4, 2147483648   # 0x0f44
        LD_LOCAL         R1, 20   # 0x0f4a
        C_AND            R1, R4   # 0x0f4e
        LD_LOCAL         R2, 16   # 0x0f50
        C_AND            R2, R4   # 0x0f54
        C_AND            R4, R9   # 0x0f56
        C_OR             R4, R7   # 0x0f58
        C_OR             R2, R0   # 0x0f5a
        C_OR             R3, R1   # 0x0f5c
        MOV_P            R3, 1, R10, R0, R0   # 0x0f5e
        MOV_P            R2, 2, R10, R0, R0   # 0x0f62
        LD_PRED_LOCAL    2, 232   # 0x0f66
        MOV_P            R4, 1, R10, R0, R0   # 0x0f6a
        MOVI48           R1, 4294967295   # 0x0f6e
        MOVI48           R0, 4294967295   # 0x0f74
        ST_LOCAL         R0, 36   # 0x0f7a
        C_ST_GLOBAL      R1, R15   # 0x0f7e
        MOVI48           R0, 1900671690   # 0x0f80
        ST_LOCAL         R0, 12   # 0x0f86
        LD_LOCAL         R0, 24   # 0x0f8a
        FNEG_F0          R0, R0, R0, R0   # 0x0f8e
        ST_LOCAL         R3, 68   # 0x0f92
        C_FMUL           R0, R3   # 0x0f96
        ST_LOCAL         R0, 72   # 0x0f98
        LD_LOCAL         R0, 28   # 0x0f9c
        FNEG_F0          R0, R0, R0, R0   # 0x0fa0
        ST_LOCAL         R4, 60   # 0x0fa4
        C_FMUL           R0, R4   # 0x0fa8
        ST_LOCAL         R0, 76   # 0x0faa
        LD_LOCAL         R0, 32   # 0x0fae
        FNEG_F0          R0, R0, R0, R0   # 0x0fb2
        ST_LOCAL         R2, 64   # 0x0fb6
        C_FMUL           R0, R2   # 0x0fba
        ST_LOCAL         R0, 80   # 0x0fbc
        LD_LOCAL         R12, 92   # 0x0fc0
        C_BRA            L0ff6   # 0x0fc4
L0fc6:  SETP_LE_F_NP     P1, R0, R0, R10   # 0x0fc6
        LD_LOCAL         R6, 52   # 0x0fca
        LD_LOCAL         R0, 56   # 0x0fce
        MOV_P            R6, 1, R0, R0, R0   # 0x0fd2
L0fd6:  MOVI48           R14, 1266679808   # 0x0fd6
        MOVI48           R10, 2147483647   # 0x0fdc
        LD_LOCAL         R9, 40   # 0x0fe2
        C_ADDI           R12, 1   # 0x0fe6
        SETP_NE_NPI      P1, R0, R6, -1   # 0x0fe8
        MOVI48           R11, 8388608   # 0x0fec
        BRA_PRED         5, L11c4   # 0x0ff2
L0ff6:  MOVI             R0, 32   # 0x0ff6
        C_SUB            R0, R6   # 0x0ffa
        MOVI48           R1, 321332815   # 0x0ffc
        SHL              R0, R1, R0, R0   # 0x1002
        MOVI48           R4, 642665631   # 0x1006
        SHR              R2, R4, R6, R0   # 0x100c
        C_OR             R0, R2   # 0x1010
        ADDI             R2, R6, -32   # 0x1012
        SHR              R2, R1, R2, R0   # 0x1016
        SETP_LT_U_NPI    P1, R0, R6, 32   # 0x101a
        MOV_P            R2, 1, R0, R0, R0   # 0x101e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1022
        MOV_P            R2, 1, R4, R0, R0   # 0x1026
        ANDI             R0, R2, 1   # 0x102a
        SETP_NE_NPI      P1, R0, R0, 0   # 0x102e
        BRA_PRED         5, L11de   # 0x1032
        ST_LOCAL         R12, 92   # 0x1036
        MOVI             R0, 2   # 0x103a
        LD_GLOBAL        R0, R0, 28   # 0x103e
        SHLI             R2, R6, 3   # 0x1042
        ADDI             R2, R2, 2816   # 0x1046
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x104a
        ADDI             R2, R6, 1   # 0x104e
        ST_LOCAL         R2, 56   # 0x1052
        MULI             R9, R2, 24   # 0x1056
        ADDI             R2, R9, 3320   # 0x105a
        LD_GLOBAL_IDX    R2, R0, R2, 0, 0   # 0x105e
        ADDI             R3, R9, 3332   # 0x1062
        LD_GLOBAL_IDX    R3, R0, R3, 0, 0   # 0x1066
        ST_LOCAL         R1, 52   # 0x106a
        MULI             R11, R1, 24   # 0x106e
        ADDI             R4, R11, 3320   # 0x1072
        LD_GLOBAL_IDX    R4, R0, R4, 0, 0   # 0x1076
        ADDI             R6, R11, 3332   # 0x107a
        LD_GLOBAL_IDX    R6, R0, R6, 0, 0   # 0x107e
        LD_LOCAL         R1, 64   # 0x1082
        LD_LOCAL         R5, 80   # 0x1086
        FFMA_F0          R6, R6, R1, R5   # 0x108a
        ST_LOCAL         R6, 48   # 0x108e
        FFMA_F0          R6, R4, R1, R5   # 0x1092
        FFMA_F0          R10, R3, R1, R5   # 0x1096
        FFMA_F0          R2, R2, R1, R5   # 0x109a
        ADDI             R3, R9, 3324   # 0x109e
        LD_GLOBAL_IDX    R3, R0, R3, 0, 0   # 0x10a2
        ADDI             R4, R9, 3336   # 0x10a6
        LD_GLOBAL_IDX    R12, R0, R4, 0, 0   # 0x10aa
        ADDI             R4, R11, 3324   # 0x10ae
        LD_GLOBAL_IDX    R14, R0, R4, 0, 0   # 0x10b2
        ADDI             R4, R11, 3336   # 0x10b6
        LD_GLOBAL_IDX    R4, R0, R4, 0, 0   # 0x10ba
        LD_LOCAL         R1, 60   # 0x10be
        LD_LOCAL         R5, 76   # 0x10c2
        FFMA_F0          R13, R4, R1, R5   # 0x10c6
        FFMA_F0          R14, R14, R1, R5   # 0x10ca
        FFMA_F0          R12, R12, R1, R5   # 0x10ce
        FFMA_F0          R3, R3, R1, R5   # 0x10d2
        ADDI             R5, R11, 3340   # 0x10d6
        ADDI             R11, R11, 3328   # 0x10da
        LD_GLOBAL_IDX    R11, R0, R11, 0, 0   # 0x10de
        LD_GLOBAL_IDX    R5, R0, R5, 0, 0   # 0x10e2
        ADDI             R1, R9, 3328   # 0x10e6
        LD_GLOBAL_IDX    R4, R0, R1, 0, 0   # 0x10ea
        ADDI             R9, R9, 3340   # 0x10ee
        LD_GLOBAL_IDX    R0, R0, R9, 0, 0   # 0x10f2
        LD_LOCAL         R7, 68   # 0x10f6
        LD_LOCAL         R1, 72   # 0x10fa
        FFMA_F0          R8, R0, R7, R1   # 0x10fe
        FFMA_F0          R0, R4, R7, R1   # 0x1102
        FFMA_F0          R9, R5, R7, R1   # 0x1106
        FFMA_F0          R11, R11, R7, R1   # 0x110a
        FMAX             R1, R3, R12, R0   # 0x110e
        FMAX             R5, R2, R10, R0   # 0x1112
        C_FMIN           R5, R1   # 0x1116
        C_FMIN           R3, R12   # 0x1118
        C_FMIN           R2, R10   # 0x111a
        FMAX             R1, R14, R13, R0   # 0x111c
        LD_LOCAL         R4, 48   # 0x1120
        FMAX             R12, R6, R4, R0   # 0x1124
        C_FMIN           R12, R1   # 0x1128
        FMAX             R10, R0, R8, R0   # 0x112a
        LD_LOCAL         R7, 12   # 0x112e
        C_FMIN           R10, R7   # 0x1132
        C_FMIN           R10, R5   # 0x1134
        C_FMAX           R2, R3   # 0x1136
        C_FMIN           R0, R8   # 0x1138
        MOVI             R1, 0   # 0x113a
        C_FMAX           R0, R1   # 0x113e
        C_FMAX           R0, R2   # 0x1140
        C_FMIN           R14, R13   # 0x1142
        C_FMIN           R6, R4   # 0x1144
        MOVI             R13, 0   # 0x1146
        FMAX             R2, R11, R9, R0   # 0x114a
        C_FMIN           R2, R7   # 0x114e
        SETP_LE_F_NP     P1, R0, R0, R10   # 0x1150
        PXOR             P1, 1, 0   # 0x1154
        C_FMIN           R2, R12   # 0x1156
        C_FMAX           R6, R14   # 0x1158
        C_FMIN           R11, R9   # 0x115a
        C_FMAX           R11, R13   # 0x115c
        C_FMAX           R11, R6   # 0x115e
        BRA_PRED         1, L119a   # 0x1160
        SETP_LE_F_NP     P1, R0, R11, R2   # 0x1164
        PXOR             P1, 1, 0   # 0x1168
        BRA_PRED         1, L119a   # 0x116a
        SETP_LT_F_NP     P1, R0, R11, R0   # 0x116e
        LD_LOCAL         R0, 56   # 0x1172
        C_MOV            R6, R0   # 0x1176
        LD_LOCAL         R1, 52   # 0x1178
        MOV_P            R6, 1, R1, R0, R0   # 0x117c
        MOV_P            R1, 1, R0, R0, R0   # 0x1180
        LD_LOCAL         R0, 44   # 0x1184
        ST_GLOBAL_IDX    R1, R15, R0, 1, 0   # 0x1188
        C_ADDI           R0, 1   # 0x118c
        ST_LOCAL         R0, 44   # 0x118e
        LD_LOCAL         R12, 92   # 0x1192
        BRA              L0fd6   # 0x1196
L119a:  SETP_LE_F_NP     P1, R0, R0, R10   # 0x119a
        LD_LOCAL         R12, 92   # 0x119e
        BRA_PRED         1, L0fc6   # 0x11a2
        SETP_LE_F_NP     P1, R0, R11, R2   # 0x11a6
        PXOR             P1, 1, 0   # 0x11aa
        BRA_PRED         5, L0fc6   # 0x11ac
        LD_LOCAL         R0, 44   # 0x11b0
        ADDI             R0, R0, -1   # 0x11b4
        ST_LOCAL         R0, 44   # 0x11b8
        LD_GLOBAL_IDX    R6, R15, R0, 1, 0   # 0x11bc
        BRA              L0fd6   # 0x11c0
L11c4:  MOVI48           R6, 4294967295   # 0x11c4
        C_BRA            L11de   # 0x11ca
L11cc:  C_ADDI           R12, 1   # 0x11cc
        LD_LOCAL         R0, 44   # 0x11ce
        ADDI             R0, R0, -1   # 0x11d2
        ST_LOCAL         R0, 44   # 0x11d6
        LD_GLOBAL_IDX    R6, R15, R0, 1, 0   # 0x11da
L11de:  SETP_EQ_NPI      P1, R0, R6, -1   # 0x11de
        BRA_PRED         1, L13d0   # 0x11e2
        MOVI             R0, 32   # 0x11e6
        C_SUB            R0, R6   # 0x11ea
        MOVI48           R3, 321332815   # 0x11ec
        SHL              R1, R3, R0, R0   # 0x11f2
        MOVI48           R5, 642665631   # 0x11f6
        SHR              R2, R5, R6, R0   # 0x11fc
        C_OR             R1, R2   # 0x1200
        ADDI             R2, R6, -32   # 0x1202
        C_SHR            R3, R2   # 0x1206
        SETP_LT_U_NPI    P1, R0, R6, 32   # 0x1208
        MOV_P            R3, 1, R1, R0, R0   # 0x120c
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1210
        MOV_P            R3, 1, R5, R0, R0   # 0x1214
        ANDI             R1, R3, 1   # 0x1218
        SETP_NE_NPI      P1, R0, R1, 0   # 0x121c
        BRA_PRED         1, L13d6   # 0x1220
        MOVI48           R3, 1826150832   # 0x1224
        SHL              R0, R3, R0, R0   # 0x122a
        MOVI48           R4, 3652301664   # 0x122e
        SHR              R1, R4, R6, R0   # 0x1234
        C_OR             R0, R1   # 0x1238
        SHR              R1, R3, R2, R0   # 0x123a
        SETP_LT_U_NPI    P1, R0, R6, 32   # 0x123e
        MOV_P            R1, 1, R0, R0, R0   # 0x1242
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1246
        MOV_P            R1, 1, R4, R0, R0   # 0x124a
        MOVI             R0, 2   # 0x124e
        LD_GLOBAL        R2, R0, 28   # 0x1252
        C_SHLI           R6, 3   # 0x1256
        ADDI             R0, R6, 2820   # 0x1258
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x125c
        ADDI             R3, R6, 2816   # 0x1260
        LD_GLOBAL_IDX    R6, R2, R3, 0, 0   # 0x1264
        C_ANDI           R1, 1   # 0x1268
        SETP_NE_NPI      P1, R0, R1, 0   # 0x126a
        BRA_PRED         5, L11cc   # 0x126e
        ADD              R7, R6, R0, R0   # 0x1272
        C_BRA            L1282   # 0x1276
L1278:  C_ADDI           R6, 1   # 0x1278
        SETP_LT_NP       P1, R0, R6, R7   # 0x127a
        BRA_PRED         5, L11cc   # 0x127e
L1282:  MULI             R1, R6, 40   # 0x1282
        MOVI             R0, 2   # 0x1286
        LD_GLOBAL        R2, R0, 28   # 0x128a
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x128e
        LD_LOCAL         R3, 28   # 0x1292
        FSUB             R3, R3, R0, R0   # 0x1296
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x129a
        LD_LOCAL         R4, 32   # 0x129e
        FSUB             R4, R4, R0, R0   # 0x12a2
        LD_LOCAL         R0, 16   # 0x12a6
        FMUL             R0, R0, R4, R0   # 0x12aa
        FFMA_ACC_F0      R0, R3, R9   # 0x12ae
        LD_GLOBAL_IDX    R5, R2, R1, 0, 8   # 0x12b0
        LD_LOCAL         R8, 24   # 0x12b4
        FSUB             R5, R8, R5, R0   # 0x12b8
        LD_LOCAL         R8, 20   # 0x12bc
        FFMA_ACC_F0      R0, R5, R8   # 0x12c0
        C_FMUL           R4, R4   # 0x12c2
        FFMA_F0          R3, R3, R3, R4   # 0x12c4
        FFMA_ACC_F0      R3, R5, R5   # 0x12c8
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x12ca
        FNEG_F0          R2, R1, R0, R0   # 0x12ce
        FFMA_F0          R1, R1, R2, R3   # 0x12d2
        FNEG_F0          R1, R1, R0, R0   # 0x12d6
        FFMA_F0          R2, R0, R0, R1   # 0x12da
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x12de
        PXOR             P1, 1, 0   # 0x12e2
        BRA_PRED         1, L1278   # 0x12e4
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x12e8
        MOVI             R1, 0   # 0x12ec
        MOVI             R3, 24   # 0x12f0
        MOV_P            R1, 1, R3, R0, R0   # 0x12f4
        FMUL             R3, R2, R14, R0   # 0x12f8
        C_MOV            R4, R2   # 0x12fc
        MOV_P            R4, 1, R3, R0, R0   # 0x12fe
        MOVI48           R3, 8388607   # 0x1302
        C_AND            R3, R4   # 0x1308
        SHRI             R4, R4, 23   # 0x130a
        SUB              R1, R4, R1, R0   # 0x130e
        ADDI             R1, R1, -127   # 0x1312
        ANDI             R4, R1, 1   # 0x1316
        SHLI             R4, R4, 23   # 0x131a
        C_OR             R3, R4   # 0x131e
        MOVI48           R4, 1065353216   # 0x1320
        C_ADD            R3, R4   # 0x1326
        RSQRT_F32        R4, R3, R0, R0   # 0x1328
        FMUL             R5, R3, R4, R0   # 0x132c
        MOVI48           R9, 1056964608   # 0x1330
        C_FMUL           R4, R9   # 0x1336
        FNEG_F0          R8, R5, R0, R0   # 0x1338
        FFMA_F0          R8, R8, R4, R9   # 0x133c
        FFMA_ACC_F0      R5, R5, R8   # 0x1340
        FNEG_F0          R9, R5, R0, R0   # 0x1342
        FFMA_ACC_F0      R3, R9, R5   # 0x1346
        LD_LOCAL         R9, 40   # 0x1348
        FFMA_ACC_F0      R4, R4, R8   # 0x134c
        FFMA_F0          R3, R3, R4, R5   # 0x134e
        ANDI             R1, R1, 1022   # 0x1352
        SHLI             R1, R1, 22   # 0x1356
        C_ADD            R1, R3   # 0x135a
        MOVI48           R5, 2139095040   # 0x135c
        SETP_EQ_NP       P1, R0, R2, R5   # 0x1362
        MOV_P            R1, 1, R2, R0, R0   # 0x1366
        AND              R3, R2, R10, R0   # 0x136a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x136e
        MOV_P            R1, 1, R2, R0, R0   # 0x1372
        SETP_LT_NPI      P1, R0, R2, 0   # 0x1376
        C_MOV            R2, R1   # 0x137a
        MOV_P            R2, 1, R10, R0, R0   # 0x137c
        SETP_NE_NPI      P1, R0, R3, 0   # 0x1380
        MOV_P            R1, 1, R2, R0, R0   # 0x1384
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x1388
        MOV_P            R1, 1, R10, R0, R0   # 0x138c
        FNEG_F0          R2, R0, R0, R0   # 0x1390
        FSUB             R0, R1, R0, R0   # 0x1394
        FSUB             R1, R2, R1, R0   # 0x1398
        MOVI48           R3, 953267991   # 0x139c
        SETP_LE_F_NP     P1, R0, R1, R3   # 0x13a2
        MOV_P            R1, 1, R0, R0, R0   # 0x13a6
        SETP_LT_F_NP     P1, R0, R3, R1   # 0x13aa
        LD_LOCAL         R2, 12   # 0x13ae
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x13b2
        PAND             P1, 1, 2   # 0x13b6
        LD_LOCAL         R0, 36   # 0x13b8
        MOV_P            R0, 1, R6, R0, R0   # 0x13bc
        ST_LOCAL         R0, 36   # 0x13c0
        MOV_P            R2, 1, R1, R0, R0   # 0x13c4
        ST_LOCAL         R2, 12   # 0x13c8
        BRA              L1278   # 0x13cc
L13d0:  MOVI48           R6, 4294967295   # 0x13d0
L13d6:  SETP_NE_NPI      P1, R0, R6, -1   # 0x13d6
        BRA_PRED         1, L0ff6   # 0x13da
        LD_LOCAL         R0, 16   # 0x13de
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x13e2
        PXOR             P1, 1, 0   # 0x13e6
        BRA_PRED         1, L1650   # 0x13e8
        MOVI48           R0, 3212836864   # 0x13ec
        LD_LOCAL         R1, 32   # 0x13f2
        FSUB             R4, R0, R1, R0   # 0x13f6
        ST_LOCAL         R4, 44   # 0x13fa
        LD_LOCAL         R1, 96   # 0x13fe
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1402
        ST_PRED_LOCAL    2, 232   # 0x1406
        C_MOV            R0, R1   # 0x140a
        LD_LOCAL         R1, 144   # 0x140c
        MOV_P            R0, 1, R1, R0, R0   # 0x1410
        MOVI48           R1, 8388607   # 0x1414
        C_AND            R1, R0   # 0x141a
        MOVI48           R9, 8388607   # 0x141c
        MOVI48           R8, 1065353216   # 0x1422
        C_OR             R1, R8   # 0x1428
        RCP_F32          R2, R1, R0, R0   # 0x142a
        FNEG_F0          R5, R1, R0, R0   # 0x142e
        FFMA_F0          R3, R5, R2, R8   # 0x1432
        FFMA_ACC_F0      R2, R2, R3   # 0x1436
        FABS_F0          R6, R4, R0, R0   # 0x1438
        C_FMUL           R6, R14   # 0x143c
        FFMA_F0          R3, R5, R2, R8   # 0x143e
        FFMA_ACC_F0      R2, R2, R3   # 0x1442
        AND              R3, R4, R10, R0   # 0x1444
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1448
        ST_PRED_LOCAL    2, 236   # 0x144c
        C_MOV            R7, R3   # 0x1450
        MOV_P            R7, 1, R6, R0, R0   # 0x1452
        AND              R6, R7, R9, R0   # 0x1456
        C_OR             R6, R8   # 0x145a
        FMUL             R8, R6, R2, R0   # 0x145c
        FFMA_F0          R9, R5, R8, R6   # 0x1460
        FFMA_F0          R2, R9, R2, R8   # 0x1464
        ADDI             R8, R2, -1   # 0x1468
        FSUB             R9, R2, R8, R0   # 0x146c
        MOVI48           R4, 1056964608   # 0x1470
        C_FMUL           R9, R4   # 0x1476
        FFMA_F0          R10, R5, R2, R6   # 0x1478
        FFMA_F0          R1, R1, R9, R10   # 0x147c
        ANDI             R9, R2, 1   # 0x1480
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1484
        C_MOV            R9, R2   # 0x1488
        MOV_P            R9, 2, R8, R0, R0   # 0x148a
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x148e
        C_MOV            R11, R2   # 0x1492
        MOV_P            R11, 1, R9, R0, R0   # 0x1494
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x1498
        MOV_P            R11, 1, R8, R0, R0   # 0x149c
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x14a0
        C_MOV            R8, R2   # 0x14a4
        MOV_P            R8, 1, R11, R0, R0   # 0x14a6
        ADDI             R1, R2, 1   # 0x14aa
        FSUB             R2, R1, R2, R0   # 0x14ae
        C_FMUL           R2, R4   # 0x14b2
        C_MOV            R9, R8   # 0x14b4
        MOV_P            R9, 2, R1, R0, R0   # 0x14b6
        FFMA_F0          R2, R5, R2, R10   # 0x14ba
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x14be
        C_MOV            R11, R8   # 0x14c2
        MOV_P            R11, 1, R9, R0, R0   # 0x14c4
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x14c8
        MOV_P            R11, 1, R1, R0, R0   # 0x14cc
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x14d0
        MOV_P            R8, 1, R11, R0, R0   # 0x14d4
        MOVI48           R11, 8388608   # 0x14d8
        SHRI             R0, R0, 23   # 0x14de
        MOVI             R2, 0   # 0x14e2
        MOVI             R1, 0   # 0x14e6
        MOVI             R4, 24   # 0x14ea
        LD_PRED_LOCAL    2, 232   # 0x14ee
        MOV_P            R1, 1, R4, R0, R0   # 0x14f2
        SUB              R0, R1, R0, R0   # 0x14f6
        SHRI             R1, R7, 23   # 0x14fa
        MOVI             R7, 0   # 0x14fe
        LD_PRED_LOCAL    2, 236   # 0x1502
        MOV_P            R7, 1, R4, R0, R0   # 0x1506
        C_SUB            R1, R7   # 0x150a
        C_ADD            R0, R1   # 0x150c
        SHRI             R1, R8, 23   # 0x150e
        C_ADD            R1, R0   # 0x1512
        MOVI             R9, 1   # 0x1514
        SUB              R0, R9, R1, R0   # 0x1518
        SETP_LT_NP       P1, R0, R4, R0   # 0x151c
        ST_PRED_LOCAL    2, 232   # 0x1520
        MOV_P            R0, 1, R4, R0, R0   # 0x1524
        FFMA_F0          R5, R5, R8, R6   # 0x1528
        MOVI48           R4, 8388607   # 0x152c
        AND              R6, R8, R4, R0   # 0x1532
        ADDI             R7, R0, -1   # 0x1536
        SHL              R7, R9, R7, R0   # 0x153a
        SHL              R8, R9, R0, R0   # 0x153e
        ADDI             R8, R8, -1   # 0x1542
        OR               R9, R6, R11, R0   # 0x1546
        C_AND            R8, R9   # 0x154a
        SETP_LT_U_NP     P1, R0, R7, R8   # 0x154c
        ST_PRED_LOCAL    2, 236   # 0x1550
        MOVI48           R10, 2147483647   # 0x1554
        SETP_EQ_NP       P1, R0, R8, R7   # 0x155a
        ST_PRED_LOCAL    2, 240   # 0x155e
        SHR              R0, R9, R0, R0   # 0x1562
        ANDI             R7, R0, 1   # 0x1566
        SETP_NE_NPI      P1, R0, R7, 0   # 0x156a
        ST_PRED_LOCAL    2, 244   # 0x156e
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x1572
        ST_PRED_LOCAL    2, 248   # 0x1576
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x157a
        LD_PRED_LOCAL    4, 240   # 0x157e
        PAND             P1, 1, 2   # 0x1582
        LD_PRED_LOCAL    4, 244   # 0x1584
        POR              P1, 2, 1   # 0x1588
        LD_PRED_LOCAL    4, 236   # 0x158a
        PAND             P1, 2, 1   # 0x158e
        ADDI             R1, R1, -127   # 0x1590
        SHLI             R5, R1, 23   # 0x1594
        C_OR             R5, R6   # 0x1598
        LD_PRED_LOCAL    4, 232   # 0x159a
        POR              P1, 2, 1   # 0x159e
        MOVI48           R4, 1065353216   # 0x15a0
        C_ADD            R5, R4   # 0x15a6
        ADDI_P           R0, 1, R0, 1   # 0x15a8
        LD_PRED_LOCAL    2, 232   # 0x15ac
        MOV_P            R0, 1, R2, R0, R0   # 0x15b0
        MOVI48           R4, 4294967169   # 0x15b4
        SETP_LT_NP       P1, R0, R4, R1   # 0x15ba
        MOV_P            R0, 1, R5, R0, R0   # 0x15be
        LD_LOCAL         R4, 16   # 0x15c2
        LD_LOCAL         R5, 44   # 0x15c6
        C_XOR            R4, R5   # 0x15ca
        MOVI48           R5, 2147483648   # 0x15cc
        C_AND            R4, R5   # 0x15d2
        MOVI             R5, 127   # 0x15d4
        SETP_LT_NP       P1, R0, R5, R1   # 0x15d8
        MOVI48           R5, 2139095040   # 0x15dc
        MOV_P            R0, 1, R5, R0, R0   # 0x15e2
        LD_LOCAL         R6, 96   # 0x15e6
        SETP_EQ_NP       P1, R0, R6, R5   # 0x15ea
        MOV_P            R0, 1, R2, R0, R0   # 0x15ee
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x15f2
        MOV_P            R0, 2, R2, R0, R0   # 0x15f6
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x15fa
        MOV_P            R0, 2, R5, R0, R0   # 0x15fe
        SETP_EQ_NP       P2, R0, R3, R5   # 0x1602
        MOV_P            R0, 2, R5, R0, R0   # 0x1606
        C_OR             R0, R4   # 0x160a
        C_MOV            R1, R0   # 0x160c
        MOV_P            R1, 1, R10, R0, R0   # 0x160e
        MOV_P            R0, 2, R1, R0, R0   # 0x1612
        OR               R1, R3, R6, R0   # 0x1616
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x161a
        ST_PRED_LOCAL    2, 232   # 0x161e
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x1622
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1626
        MOV_P            R0, 1, R10, R0, R0   # 0x162a
        MOV_P            R0, 2, R10, R0, R0   # 0x162e
        LD_PRED_LOCAL    2, 232   # 0x1632
        MOV_P            R0, 1, R10, R0, R0   # 0x1636
        MOVI48           R3, 4294967295   # 0x163a
        LD_LOCAL         R1, 12   # 0x1640
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1644
        BRA_PRED         1, L18ae   # 0x1648
        BRA              L18b4   # 0x164c
L1650:  LD_LOCAL         R1, 96   # 0x1650
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1654
        ST_PRED_LOCAL    2, 232   # 0x1658
        C_MOV            R0, R1   # 0x165c
        LD_LOCAL         R1, 144   # 0x165e
        MOV_P            R0, 1, R1, R0, R0   # 0x1662
        MOVI48           R1, 8388607   # 0x1666
        C_AND            R1, R0   # 0x166c
        MOVI48           R9, 8388607   # 0x166e
        MOVI48           R7, 1065353216   # 0x1674
        C_OR             R1, R7   # 0x167a
        RCP_F32          R2, R1, R0, R0   # 0x167c
        FNEG_F0          R5, R1, R0, R0   # 0x1680
        FFMA_F0          R3, R5, R2, R7   # 0x1684
        FFMA_ACC_F0      R2, R2, R3   # 0x1688
        LD_LOCAL         R3, 32   # 0x168a
        FSUB             R4, R7, R3, R0   # 0x168e
        ST_LOCAL         R4, 44   # 0x1692
        FABS_F0          R6, R4, R0, R0   # 0x1696
        C_FMUL           R6, R14   # 0x169a
        FFMA_F0          R3, R5, R2, R7   # 0x169c
        MOVI48           R8, 1065353216   # 0x16a0
        FFMA_F0          R7, R2, R3, R2   # 0x16a6
        AND              R3, R4, R10, R0   # 0x16aa
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x16ae
        ST_PRED_LOCAL    2, 236   # 0x16b2
        C_MOV            R2, R3   # 0x16b6
        MOV_P            R2, 1, R6, R0, R0   # 0x16b8
        AND              R6, R2, R9, R0   # 0x16bc
        C_OR             R6, R8   # 0x16c0
        FMUL             R8, R6, R7, R0   # 0x16c2
        FFMA_F0          R9, R5, R8, R6   # 0x16c6
        FFMA_ACC_F0      R8, R9, R7   # 0x16ca
        ADDI             R7, R8, -1   # 0x16cc
        FSUB             R9, R8, R7, R0   # 0x16d0
        MOVI48           R4, 1056964608   # 0x16d4
        C_FMUL           R9, R4   # 0x16da
        FFMA_F0          R10, R5, R8, R6   # 0x16dc
        FFMA_F0          R1, R1, R9, R10   # 0x16e0
        ANDI             R9, R8, 1   # 0x16e4
        SETP_NE_NPI      P2, R0, R9, 0   # 0x16e8
        C_MOV            R9, R8   # 0x16ec
        MOV_P            R9, 2, R7, R0, R0   # 0x16ee
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x16f2
        C_MOV            R11, R8   # 0x16f6
        MOV_P            R11, 1, R9, R0, R0   # 0x16f8
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x16fc
        MOV_P            R11, 1, R7, R0, R0   # 0x1700
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1704
        C_MOV            R7, R8   # 0x1708
        MOV_P            R7, 1, R11, R0, R0   # 0x170a
        ADDI             R1, R8, 1   # 0x170e
        FSUB             R8, R1, R8, R0   # 0x1712
        C_FMUL           R8, R4   # 0x1716
        C_MOV            R9, R7   # 0x1718
        MOV_P            R9, 2, R1, R0, R0   # 0x171a
        FFMA_F0          R8, R5, R8, R10   # 0x171e
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1722
        C_MOV            R11, R7   # 0x1726
        MOV_P            R11, 1, R9, R0, R0   # 0x1728
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x172c
        MOV_P            R11, 1, R1, R0, R0   # 0x1730
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1734
        MOV_P            R7, 1, R11, R0, R0   # 0x1738
        MOVI48           R11, 8388608   # 0x173c
        SHRI             R0, R0, 23   # 0x1742
        MOVI             R1, 0   # 0x1746
        MOVI             R4, 24   # 0x174a
        LD_PRED_LOCAL    2, 232   # 0x174e
        MOV_P            R1, 1, R4, R0, R0   # 0x1752
        SUB              R0, R1, R0, R0   # 0x1756
        SHRI             R1, R2, 23   # 0x175a
        MOVI             R2, 0   # 0x175e
        LD_PRED_LOCAL    2, 236   # 0x1762
        MOV_P            R2, 1, R4, R0, R0   # 0x1766
        C_SUB            R1, R2   # 0x176a
        C_ADD            R0, R1   # 0x176c
        SHRI             R1, R7, 23   # 0x176e
        C_ADD            R1, R0   # 0x1772
        MOVI             R2, 1   # 0x1774
        SUB              R0, R2, R1, R0   # 0x1778
        SETP_LT_NP       P1, R0, R4, R0   # 0x177c
        ST_PRED_LOCAL    2, 232   # 0x1780
        MOV_P            R0, 1, R4, R0, R0   # 0x1784
        FFMA_F0          R5, R5, R7, R6   # 0x1788
        MOVI48           R4, 8388607   # 0x178c
        AND              R6, R7, R4, R0   # 0x1792
        ADDI             R7, R0, -1   # 0x1796
        SHL              R7, R2, R7, R0   # 0x179a
        SHL              R8, R2, R0, R0   # 0x179e
        ADDI             R8, R8, -1   # 0x17a2
        OR               R9, R6, R11, R0   # 0x17a6
        C_AND            R8, R9   # 0x17aa
        SETP_LT_U_NP     P1, R0, R7, R8   # 0x17ac
        ST_PRED_LOCAL    2, 236   # 0x17b0
        MOVI48           R10, 2147483647   # 0x17b4
        SETP_EQ_NP       P1, R0, R8, R7   # 0x17ba
        ST_PRED_LOCAL    2, 240   # 0x17be
        SHR              R0, R9, R0, R0   # 0x17c2
        ANDI             R7, R0, 1   # 0x17c6
        SETP_NE_NPI      P1, R0, R7, 0   # 0x17ca
        ST_PRED_LOCAL    2, 244   # 0x17ce
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x17d2
        ST_PRED_LOCAL    2, 248   # 0x17d6
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x17da
        LD_PRED_LOCAL    4, 240   # 0x17de
        PAND             P1, 1, 2   # 0x17e2
        LD_PRED_LOCAL    4, 244   # 0x17e4
        POR              P1, 2, 1   # 0x17e8
        LD_PRED_LOCAL    4, 236   # 0x17ea
        PAND             P1, 2, 1   # 0x17ee
        ADDI             R1, R1, -127   # 0x17f0
        SHLI             R5, R1, 23   # 0x17f4
        C_OR             R5, R6   # 0x17f8
        LD_PRED_LOCAL    4, 232   # 0x17fa
        POR              P1, 2, 1   # 0x17fe
        MOVI48           R4, 1065353216   # 0x1800
        C_ADD            R5, R4   # 0x1806
        ADDI_P           R0, 1, R0, 1   # 0x1808
        LD_PRED_LOCAL    2, 232   # 0x180c
        MOV_P            R0, 1, R13, R0, R0   # 0x1810
        MOVI48           R4, 4294967169   # 0x1814
        SETP_LT_NP       P1, R0, R4, R1   # 0x181a
        MOV_P            R0, 1, R5, R0, R0   # 0x181e
        MOVI             R4, 127   # 0x1822
        SETP_LT_NP       P1, R0, R4, R1   # 0x1826
        MOVI48           R5, 2139095040   # 0x182a
        MOV_P            R0, 1, R5, R0, R0   # 0x1830
        LD_LOCAL         R6, 96   # 0x1834
        SETP_EQ_NP       P1, R0, R6, R5   # 0x1838
        MOV_P            R0, 1, R13, R0, R0   # 0x183c
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1840
        MOV_P            R0, 2, R13, R0, R0   # 0x1844
        LD_LOCAL         R1, 16   # 0x1848
        LD_LOCAL         R4, 44   # 0x184c
        C_XOR            R1, R4   # 0x1850
        MOVI48           R4, 2147483648   # 0x1852
        C_AND            R1, R4   # 0x1858
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x185a
        MOV_P            R0, 2, R5, R0, R0   # 0x185e
        SETP_EQ_NP       P2, R0, R3, R5   # 0x1862
        MOV_P            R0, 2, R5, R0, R0   # 0x1866
        C_OR             R0, R1   # 0x186a
        C_MOV            R1, R0   # 0x186c
        MOV_P            R1, 1, R10, R0, R0   # 0x186e
        MOV_P            R0, 2, R1, R0, R0   # 0x1872
        OR               R1, R3, R6, R0   # 0x1876
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x187a
        ST_PRED_LOCAL    2, 232   # 0x187e
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x1882
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1886
        MOV_P            R0, 1, R10, R0, R0   # 0x188a
        MOV_P            R0, 2, R10, R0, R0   # 0x188e
        LD_PRED_LOCAL    2, 232   # 0x1892
        MOV_P            R0, 1, R10, R0, R0   # 0x1896
        LD_LOCAL         R1, 12   # 0x189a
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x189e
        PXOR             P1, 1, 0   # 0x18a2
        MOVI48           R3, 4294967295   # 0x18a4
        BRA_PRED         1, L18b4   # 0x18aa
L18ae:  ST_LOCAL         R0, 12   # 0x18ae
        C_MOV            R3, R2   # 0x18b2
L18b4:  ST_LOCAL         R3, 44   # 0x18b4
        LD_LOCAL         R0, 40   # 0x18b8
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x18bc
        PXOR             P1, 1, 0   # 0x18c0
        BRA_PRED         1, L1b24   # 0x18c2
        MOVI48           R0, 3212836864   # 0x18c6
        LD_LOCAL         R1, 28   # 0x18cc
        FSUB             R2, R0, R1, R0   # 0x18d0
        ST_LOCAL         R2, 48   # 0x18d4
        LD_LOCAL         R1, 88   # 0x18d8
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x18dc
        ST_PRED_LOCAL    2, 232   # 0x18e0
        C_MOV            R0, R1   # 0x18e4
        LD_LOCAL         R1, 140   # 0x18e6
        MOV_P            R0, 1, R1, R0, R0   # 0x18ea
        MOVI48           R1, 8388607   # 0x18ee
        C_AND            R1, R0   # 0x18f4
        MOVI48           R9, 8388607   # 0x18f6
        MOVI48           R8, 1065353216   # 0x18fc
        C_OR             R1, R8   # 0x1902
        RCP_F32          R3, R1, R0, R0   # 0x1904
        FNEG_F0          R4, R1, R0, R0   # 0x1908
        FFMA_F0          R5, R4, R3, R8   # 0x190c
        FFMA_ACC_F0      R3, R3, R5   # 0x1910
        FABS_F0          R5, R2, R0, R0   # 0x1912
        C_FMUL           R5, R14   # 0x1916
        FFMA_F0          R6, R4, R3, R8   # 0x1918
        FFMA_F0          R7, R3, R6, R3   # 0x191c
        AND              R3, R2, R10, R0   # 0x1920
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1924
        ST_PRED_LOCAL    2, 236   # 0x1928
        C_MOV            R6, R3   # 0x192c
        MOV_P            R6, 1, R5, R0, R0   # 0x192e
        AND              R5, R6, R9, R0   # 0x1932
        C_OR             R5, R8   # 0x1936
        FMUL             R8, R5, R7, R0   # 0x1938
        FFMA_F0          R9, R4, R8, R5   # 0x193c
        FFMA_ACC_F0      R8, R9, R7   # 0x1940
        ADDI             R7, R8, -1   # 0x1942
        FSUB             R9, R8, R7, R0   # 0x1946
        MOVI48           R2, 1056964608   # 0x194a
        C_FMUL           R9, R2   # 0x1950
        FFMA_F0          R10, R4, R8, R5   # 0x1952
        FFMA_F0          R1, R1, R9, R10   # 0x1956
        ANDI             R9, R8, 1   # 0x195a
        SETP_NE_NPI      P2, R0, R9, 0   # 0x195e
        C_MOV            R9, R8   # 0x1962
        MOV_P            R9, 2, R7, R0, R0   # 0x1964
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x1968
        C_MOV            R11, R8   # 0x196c
        MOV_P            R11, 1, R9, R0, R0   # 0x196e
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x1972
        MOV_P            R11, 1, R7, R0, R0   # 0x1976
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x197a
        C_MOV            R7, R8   # 0x197e
        MOV_P            R7, 1, R11, R0, R0   # 0x1980
        ADDI             R1, R8, 1   # 0x1984
        FSUB             R8, R1, R8, R0   # 0x1988
        C_FMUL           R8, R2   # 0x198c
        C_MOV            R9, R7   # 0x198e
        MOV_P            R9, 2, R1, R0, R0   # 0x1990
        FFMA_F0          R8, R4, R8, R10   # 0x1994
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1998
        C_MOV            R11, R7   # 0x199c
        MOV_P            R11, 1, R9, R0, R0   # 0x199e
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x19a2
        MOV_P            R11, 1, R1, R0, R0   # 0x19a6
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x19aa
        MOVI48           R10, 2147483647   # 0x19ae
        MOV_P            R7, 1, R11, R0, R0   # 0x19b4
        MOVI48           R11, 8388608   # 0x19b8
        SHRI             R0, R0, 23   # 0x19be
        MOVI             R1, 0   # 0x19c2
        MOVI             R2, 24   # 0x19c6
        LD_PRED_LOCAL    2, 232   # 0x19ca
        MOV_P            R1, 1, R2, R0, R0   # 0x19ce
        SUB              R0, R1, R0, R0   # 0x19d2
        SHRI             R1, R6, 23   # 0x19d6
        MOVI             R6, 0   # 0x19da
        LD_PRED_LOCAL    2, 236   # 0x19de
        MOV_P            R6, 1, R2, R0, R0   # 0x19e2
        C_SUB            R1, R6   # 0x19e6
        C_ADD            R0, R1   # 0x19e8
        SHRI             R1, R7, 23   # 0x19ea
        C_ADD            R1, R0   # 0x19ee
        MOVI             R8, 1   # 0x19f0
        SUB              R0, R8, R1, R0   # 0x19f4
        SETP_LT_NP       P1, R0, R2, R0   # 0x19f8
        ST_PRED_LOCAL    2, 232   # 0x19fc
        MOV_P            R0, 1, R2, R0, R0   # 0x1a00
        FFMA_F0          R4, R4, R7, R5   # 0x1a04
        MOVI48           R2, 8388607   # 0x1a08
        AND              R5, R7, R2, R0   # 0x1a0e
        ADDI             R6, R0, -1   # 0x1a12
        SHL              R6, R8, R6, R0   # 0x1a16
        SHL              R7, R8, R0, R0   # 0x1a1a
        ADDI             R7, R7, -1   # 0x1a1e
        OR               R8, R5, R11, R0   # 0x1a22
        C_AND            R7, R8   # 0x1a26
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x1a28
        ST_PRED_LOCAL    2, 236   # 0x1a2c
        SETP_EQ_NP       P1, R0, R7, R6   # 0x1a30
        ST_PRED_LOCAL    2, 240   # 0x1a34
        SHR              R0, R8, R0, R0   # 0x1a38
        ANDI             R6, R0, 1   # 0x1a3c
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1a40
        ST_PRED_LOCAL    2, 244   # 0x1a44
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1a48
        ST_PRED_LOCAL    2, 248   # 0x1a4c
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x1a50
        LD_PRED_LOCAL    4, 240   # 0x1a54
        PAND             P1, 1, 2   # 0x1a58
        LD_PRED_LOCAL    4, 244   # 0x1a5a
        POR              P1, 2, 1   # 0x1a5e
        LD_PRED_LOCAL    4, 236   # 0x1a60
        PAND             P1, 2, 1   # 0x1a64
        ADDI             R1, R1, -127   # 0x1a66
        SHLI             R4, R1, 23   # 0x1a6a
        C_OR             R4, R5   # 0x1a6e
        LD_PRED_LOCAL    4, 232   # 0x1a70
        POR              P1, 2, 1   # 0x1a74
        MOVI48           R2, 1065353216   # 0x1a76
        C_ADD            R4, R2   # 0x1a7c
        ADDI_P           R0, 1, R0, 1   # 0x1a7e
        LD_PRED_LOCAL    2, 232   # 0x1a82
        MOV_P            R0, 1, R13, R0, R0   # 0x1a86
        MOVI48           R2, 4294967169   # 0x1a8a
        SETP_LT_NP       P1, R0, R2, R1   # 0x1a90
        MOV_P            R0, 1, R4, R0, R0   # 0x1a94
        MOVI             R2, 127   # 0x1a98
        SETP_LT_NP       P1, R0, R2, R1   # 0x1a9c
        MOVI48           R4, 2139095040   # 0x1aa0
        MOV_P            R0, 1, R4, R0, R0   # 0x1aa6
        LD_LOCAL         R5, 88   # 0x1aaa
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1aae
        MOV_P            R0, 1, R13, R0, R0   # 0x1ab2
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1ab6
        MOV_P            R0, 2, R13, R0, R0   # 0x1aba
        LD_LOCAL         R1, 40   # 0x1abe
        LD_LOCAL         R2, 48   # 0x1ac2
        C_XOR            R1, R2   # 0x1ac6
        MOVI48           R2, 2147483648   # 0x1ac8
        C_AND            R1, R2   # 0x1ace
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1ad0
        MOV_P            R0, 2, R4, R0, R0   # 0x1ad4
        SETP_EQ_NP       P2, R0, R3, R4   # 0x1ad8
        MOV_P            R0, 2, R4, R0, R0   # 0x1adc
        C_OR             R0, R1   # 0x1ae0
        C_MOV            R1, R0   # 0x1ae2
        MOV_P            R1, 1, R10, R0, R0   # 0x1ae4
        MOV_P            R0, 2, R1, R0, R0   # 0x1ae8
        OR               R1, R3, R5, R0   # 0x1aec
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1af0
        ST_PRED_LOCAL    2, 232   # 0x1af4
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1af8
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1afc
        MOV_P            R0, 1, R10, R0, R0   # 0x1b00
        MOV_P            R0, 2, R10, R0, R0   # 0x1b04
        LD_PRED_LOCAL    2, 232   # 0x1b08
        MOV_P            R0, 1, R10, R0, R0   # 0x1b0c
        MOVI             R2, 2   # 0x1b10
        LD_LOCAL         R1, 12   # 0x1b14
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1b18
        BRA_PRED         1, L1d7e   # 0x1b1c
        BRA              L1d86   # 0x1b20
L1b24:  LD_LOCAL         R1, 88   # 0x1b24
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1b28
        ST_PRED_LOCAL    2, 232   # 0x1b2c
        C_MOV            R0, R1   # 0x1b30
        LD_LOCAL         R1, 140   # 0x1b32
        MOV_P            R0, 1, R1, R0, R0   # 0x1b36
        MOVI48           R1, 8388607   # 0x1b3a
        C_AND            R1, R0   # 0x1b40
        MOVI48           R9, 8388607   # 0x1b42
        MOVI48           R6, 1065353216   # 0x1b48
        C_OR             R1, R6   # 0x1b4e
        RCP_F32          R2, R1, R0, R0   # 0x1b50
        FNEG_F0          R4, R1, R0, R0   # 0x1b54
        FFMA_F0          R3, R4, R2, R6   # 0x1b58
        FFMA_ACC_F0      R2, R2, R3   # 0x1b5c
        LD_LOCAL         R3, 28   # 0x1b5e
        FSUB             R3, R6, R3, R0   # 0x1b62
        ST_LOCAL         R3, 48   # 0x1b66
        FABS_F0          R5, R3, R0, R0   # 0x1b6a
        C_FMUL           R5, R14   # 0x1b6e
        FFMA_ACC_F0      R6, R4, R2   # 0x1b70
        MOVI48           R8, 1065353216   # 0x1b72
        FFMA_F0          R7, R2, R6, R2   # 0x1b78
        AND              R2, R3, R10, R0   # 0x1b7c
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1b80
        ST_PRED_LOCAL    2, 236   # 0x1b84
        C_MOV            R6, R2   # 0x1b88
        MOV_P            R6, 1, R5, R0, R0   # 0x1b8a
        AND              R5, R6, R9, R0   # 0x1b8e
        C_OR             R5, R8   # 0x1b92
        FMUL             R8, R5, R7, R0   # 0x1b94
        FFMA_F0          R9, R4, R8, R5   # 0x1b98
        FFMA_ACC_F0      R8, R9, R7   # 0x1b9c
        ADDI             R7, R8, -1   # 0x1b9e
        FSUB             R9, R8, R7, R0   # 0x1ba2
        MOVI48           R3, 1056964608   # 0x1ba6
        C_FMUL           R9, R3   # 0x1bac
        FFMA_F0          R10, R4, R8, R5   # 0x1bae
        FFMA_F0          R1, R1, R9, R10   # 0x1bb2
        ANDI             R9, R8, 1   # 0x1bb6
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1bba
        C_MOV            R9, R8   # 0x1bbe
        MOV_P            R9, 2, R7, R0, R0   # 0x1bc0
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x1bc4
        C_MOV            R11, R8   # 0x1bc8
        MOV_P            R11, 1, R9, R0, R0   # 0x1bca
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x1bce
        MOV_P            R11, 1, R7, R0, R0   # 0x1bd2
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1bd6
        C_MOV            R7, R8   # 0x1bda
        MOV_P            R7, 1, R11, R0, R0   # 0x1bdc
        ADDI             R1, R8, 1   # 0x1be0
        FSUB             R8, R1, R8, R0   # 0x1be4
        C_FMUL           R8, R3   # 0x1be8
        C_MOV            R9, R7   # 0x1bea
        MOV_P            R9, 2, R1, R0, R0   # 0x1bec
        FFMA_F0          R8, R4, R8, R10   # 0x1bf0
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1bf4
        C_MOV            R11, R7   # 0x1bf8
        MOV_P            R11, 1, R9, R0, R0   # 0x1bfa
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x1bfe
        MOV_P            R11, 1, R1, R0, R0   # 0x1c02
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1c06
        MOVI48           R10, 2147483647   # 0x1c0a
        MOV_P            R7, 1, R11, R0, R0   # 0x1c10
        MOVI48           R11, 8388608   # 0x1c14
        SHRI             R0, R0, 23   # 0x1c1a
        MOVI             R1, 0   # 0x1c1e
        MOVI             R3, 24   # 0x1c22
        LD_PRED_LOCAL    2, 232   # 0x1c26
        MOV_P            R1, 1, R3, R0, R0   # 0x1c2a
        SUB              R0, R1, R0, R0   # 0x1c2e
        SHRI             R1, R6, 23   # 0x1c32
        MOVI             R6, 0   # 0x1c36
        LD_PRED_LOCAL    2, 236   # 0x1c3a
        MOV_P            R6, 1, R3, R0, R0   # 0x1c3e
        C_SUB            R1, R6   # 0x1c42
        C_ADD            R0, R1   # 0x1c44
        SHRI             R1, R7, 23   # 0x1c46
        C_ADD            R1, R0   # 0x1c4a
        MOVI             R8, 1   # 0x1c4c
        SUB              R0, R8, R1, R0   # 0x1c50
        SETP_LT_NP       P1, R0, R3, R0   # 0x1c54
        ST_PRED_LOCAL    2, 232   # 0x1c58
        MOV_P            R0, 1, R3, R0, R0   # 0x1c5c
        FFMA_F0          R4, R4, R7, R5   # 0x1c60
        MOVI48           R3, 8388607   # 0x1c64
        AND              R5, R7, R3, R0   # 0x1c6a
        ADDI             R6, R0, -1   # 0x1c6e
        SHL              R6, R8, R6, R0   # 0x1c72
        SHL              R7, R8, R0, R0   # 0x1c76
        ADDI             R7, R7, -1   # 0x1c7a
        OR               R8, R5, R11, R0   # 0x1c7e
        C_AND            R7, R8   # 0x1c82
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x1c84
        ST_PRED_LOCAL    2, 236   # 0x1c88
        SETP_EQ_NP       P1, R0, R7, R6   # 0x1c8c
        ST_PRED_LOCAL    2, 240   # 0x1c90
        SHR              R0, R8, R0, R0   # 0x1c94
        ANDI             R6, R0, 1   # 0x1c98
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1c9c
        ST_PRED_LOCAL    2, 244   # 0x1ca0
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1ca4
        ST_PRED_LOCAL    2, 248   # 0x1ca8
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x1cac
        LD_PRED_LOCAL    4, 240   # 0x1cb0
        PAND             P1, 1, 2   # 0x1cb4
        LD_PRED_LOCAL    4, 244   # 0x1cb6
        POR              P1, 2, 1   # 0x1cba
        LD_PRED_LOCAL    4, 236   # 0x1cbc
        PAND             P1, 2, 1   # 0x1cc0
        ADDI             R1, R1, -127   # 0x1cc2
        SHLI             R4, R1, 23   # 0x1cc6
        C_OR             R4, R5   # 0x1cca
        LD_PRED_LOCAL    4, 232   # 0x1ccc
        POR              P1, 2, 1   # 0x1cd0
        MOVI48           R3, 1065353216   # 0x1cd2
        C_ADD            R4, R3   # 0x1cd8
        ADDI_P           R0, 1, R0, 1   # 0x1cda
        LD_PRED_LOCAL    2, 232   # 0x1cde
        MOV_P            R0, 1, R13, R0, R0   # 0x1ce2
        MOVI48           R3, 4294967169   # 0x1ce6
        SETP_LT_NP       P1, R0, R3, R1   # 0x1cec
        MOV_P            R0, 1, R4, R0, R0   # 0x1cf0
        MOVI             R3, 127   # 0x1cf4
        SETP_LT_NP       P1, R0, R3, R1   # 0x1cf8
        MOVI48           R4, 2139095040   # 0x1cfc
        MOV_P            R0, 1, R4, R0, R0   # 0x1d02
        LD_LOCAL         R5, 88   # 0x1d06
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1d0a
        MOV_P            R0, 1, R13, R0, R0   # 0x1d0e
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1d12
        MOV_P            R0, 2, R13, R0, R0   # 0x1d16
        LD_LOCAL         R1, 40   # 0x1d1a
        LD_LOCAL         R3, 48   # 0x1d1e
        C_XOR            R1, R3   # 0x1d22
        MOVI48           R3, 2147483648   # 0x1d24
        C_AND            R1, R3   # 0x1d2a
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1d2c
        MOV_P            R0, 2, R4, R0, R0   # 0x1d30
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1d34
        MOV_P            R0, 2, R4, R0, R0   # 0x1d38
        C_OR             R0, R1   # 0x1d3c
        C_MOV            R1, R0   # 0x1d3e
        MOV_P            R1, 1, R10, R0, R0   # 0x1d40
        MOV_P            R0, 2, R1, R0, R0   # 0x1d44
        OR               R1, R2, R5, R0   # 0x1d48
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1d4c
        ST_PRED_LOCAL    2, 232   # 0x1d50
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1d54
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1d58
        MOV_P            R0, 1, R10, R0, R0   # 0x1d5c
        MOV_P            R0, 2, R10, R0, R0   # 0x1d60
        LD_PRED_LOCAL    2, 232   # 0x1d64
        MOV_P            R0, 1, R10, R0, R0   # 0x1d68
        LD_LOCAL         R1, 12   # 0x1d6c
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1d70
        PXOR             P1, 1, 0   # 0x1d74
        MOVI             R2, 3   # 0x1d76
        BRA_PRED         1, L1d86   # 0x1d7a
L1d7e:  ST_LOCAL         R0, 12   # 0x1d7e
        ST_LOCAL         R2, 44   # 0x1d82
L1d86:  LD_LOCAL         R0, 20   # 0x1d86
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1d8a
        PXOR             P1, 1, 0   # 0x1d8e
        BRA_PRED         1, L1ff6   # 0x1d90
        MOVI48           R0, 3212836864   # 0x1d94
        LD_LOCAL         R1, 24   # 0x1d9a
        FSUB             R2, R0, R1, R0   # 0x1d9e
        ST_LOCAL         R2, 48   # 0x1da2
        LD_LOCAL         R1, 84   # 0x1da6
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1daa
        ST_PRED_LOCAL    2, 232   # 0x1dae
        C_MOV            R0, R1   # 0x1db2
        LD_LOCAL         R1, 136   # 0x1db4
        MOV_P            R0, 1, R1, R0, R0   # 0x1db8
        MOVI48           R1, 8388607   # 0x1dbc
        C_AND            R1, R0   # 0x1dc2
        MOVI48           R9, 8388607   # 0x1dc4
        MOVI48           R8, 1065353216   # 0x1dca
        C_OR             R1, R8   # 0x1dd0
        RCP_F32          R3, R1, R0, R0   # 0x1dd2
        FNEG_F0          R4, R1, R0, R0   # 0x1dd6
        FFMA_F0          R5, R4, R3, R8   # 0x1dda
        FFMA_ACC_F0      R3, R3, R5   # 0x1dde
        FABS_F0          R5, R2, R0, R0   # 0x1de0
        C_FMUL           R5, R14   # 0x1de4
        FFMA_F0          R6, R4, R3, R8   # 0x1de6
        FFMA_F0          R7, R3, R6, R3   # 0x1dea
        AND              R3, R2, R10, R0   # 0x1dee
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1df2
        ST_PRED_LOCAL    2, 236   # 0x1df6
        C_MOV            R6, R3   # 0x1dfa
        MOV_P            R6, 1, R5, R0, R0   # 0x1dfc
        AND              R5, R6, R9, R0   # 0x1e00
        C_OR             R5, R8   # 0x1e04
        FMUL             R8, R5, R7, R0   # 0x1e06
        FFMA_F0          R9, R4, R8, R5   # 0x1e0a
        FFMA_ACC_F0      R8, R9, R7   # 0x1e0e
        ADDI             R7, R8, -1   # 0x1e10
        FSUB             R9, R8, R7, R0   # 0x1e14
        MOVI48           R2, 1056964608   # 0x1e18
        C_FMUL           R9, R2   # 0x1e1e
        FFMA_F0          R10, R4, R8, R5   # 0x1e20
        FFMA_F0          R1, R1, R9, R10   # 0x1e24
        ANDI             R9, R8, 1   # 0x1e28
        SETP_NE_NPI      P2, R0, R9, 0   # 0x1e2c
        C_MOV            R9, R8   # 0x1e30
        MOV_P            R9, 2, R7, R0, R0   # 0x1e32
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x1e36
        C_MOV            R11, R8   # 0x1e3a
        MOV_P            R11, 1, R9, R0, R0   # 0x1e3c
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x1e40
        MOV_P            R11, 1, R7, R0, R0   # 0x1e44
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x1e48
        C_MOV            R7, R8   # 0x1e4c
        MOV_P            R7, 1, R11, R0, R0   # 0x1e4e
        ADDI             R1, R8, 1   # 0x1e52
        FSUB             R8, R1, R8, R0   # 0x1e56
        C_FMUL           R8, R2   # 0x1e5a
        C_MOV            R9, R7   # 0x1e5c
        MOV_P            R9, 2, R1, R0, R0   # 0x1e5e
        FFMA_F0          R8, R4, R8, R10   # 0x1e62
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x1e66
        C_MOV            R11, R7   # 0x1e6a
        MOV_P            R11, 1, R9, R0, R0   # 0x1e6c
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x1e70
        MOV_P            R11, 1, R1, R0, R0   # 0x1e74
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x1e78
        MOVI48           R10, 2147483647   # 0x1e7c
        MOV_P            R7, 1, R11, R0, R0   # 0x1e82
        MOVI48           R9, 8388608   # 0x1e86
        SHRI             R0, R0, 23   # 0x1e8c
        MOVI             R1, 0   # 0x1e90
        MOVI             R2, 24   # 0x1e94
        LD_PRED_LOCAL    2, 232   # 0x1e98
        MOV_P            R1, 1, R2, R0, R0   # 0x1e9c
        SUB              R0, R1, R0, R0   # 0x1ea0
        SHRI             R1, R6, 23   # 0x1ea4
        MOVI             R6, 0   # 0x1ea8
        LD_PRED_LOCAL    2, 236   # 0x1eac
        MOV_P            R6, 1, R2, R0, R0   # 0x1eb0
        C_SUB            R1, R6   # 0x1eb4
        C_ADD            R0, R1   # 0x1eb6
        SHRI             R1, R7, 23   # 0x1eb8
        C_ADD            R1, R0   # 0x1ebc
        MOVI             R8, 1   # 0x1ebe
        SUB              R0, R8, R1, R0   # 0x1ec2
        SETP_LT_NP       P1, R0, R2, R0   # 0x1ec6
        ST_PRED_LOCAL    2, 232   # 0x1eca
        MOV_P            R0, 1, R2, R0, R0   # 0x1ece
        FFMA_F0          R4, R4, R7, R5   # 0x1ed2
        MOVI48           R2, 8388607   # 0x1ed6
        AND              R5, R7, R2, R0   # 0x1edc
        ADDI             R6, R0, -1   # 0x1ee0
        SHL              R6, R8, R6, R0   # 0x1ee4
        SHL              R7, R8, R0, R0   # 0x1ee8
        ADDI             R7, R7, -1   # 0x1eec
        OR               R8, R5, R9, R0   # 0x1ef0
        C_AND            R7, R8   # 0x1ef4
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x1ef6
        ST_PRED_LOCAL    2, 236   # 0x1efa
        SETP_EQ_NP       P1, R0, R7, R6   # 0x1efe
        ST_PRED_LOCAL    2, 240   # 0x1f02
        SHR              R0, R8, R0, R0   # 0x1f06
        ANDI             R6, R0, 1   # 0x1f0a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1f0e
        ST_PRED_LOCAL    2, 244   # 0x1f12
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x1f16
        ST_PRED_LOCAL    2, 248   # 0x1f1a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x1f1e
        LD_PRED_LOCAL    4, 240   # 0x1f22
        PAND             P1, 1, 2   # 0x1f26
        LD_PRED_LOCAL    4, 244   # 0x1f28
        POR              P1, 2, 1   # 0x1f2c
        LD_PRED_LOCAL    4, 236   # 0x1f2e
        PAND             P1, 2, 1   # 0x1f32
        ADDI             R1, R1, -127   # 0x1f34
        SHLI             R4, R1, 23   # 0x1f38
        C_OR             R4, R5   # 0x1f3c
        LD_PRED_LOCAL    4, 232   # 0x1f3e
        POR              P1, 2, 1   # 0x1f42
        MOVI48           R2, 1065353216   # 0x1f44
        C_ADD            R4, R2   # 0x1f4a
        ADDI_P           R0, 1, R0, 1   # 0x1f4c
        LD_PRED_LOCAL    2, 232   # 0x1f50
        MOV_P            R0, 1, R13, R0, R0   # 0x1f54
        MOVI48           R2, 4294967169   # 0x1f58
        SETP_LT_NP       P1, R0, R2, R1   # 0x1f5e
        MOV_P            R0, 1, R4, R0, R0   # 0x1f62
        MOVI             R2, 127   # 0x1f66
        SETP_LT_NP       P1, R0, R2, R1   # 0x1f6a
        MOVI48           R4, 2139095040   # 0x1f6e
        MOV_P            R0, 1, R4, R0, R0   # 0x1f74
        LD_LOCAL         R5, 84   # 0x1f78
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1f7c
        MOV_P            R0, 1, R13, R0, R0   # 0x1f80
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1f84
        MOV_P            R0, 2, R13, R0, R0   # 0x1f88
        LD_LOCAL         R11, 20   # 0x1f8c
        LD_LOCAL         R1, 48   # 0x1f90
        C_XOR            R1, R11   # 0x1f94
        MOVI48           R2, 2147483648   # 0x1f96
        C_AND            R1, R2   # 0x1f9c
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1f9e
        MOV_P            R0, 2, R4, R0, R0   # 0x1fa2
        SETP_EQ_NP       P2, R0, R3, R4   # 0x1fa6
        MOV_P            R0, 2, R4, R0, R0   # 0x1faa
        C_OR             R0, R1   # 0x1fae
        C_MOV            R1, R0   # 0x1fb0
        MOV_P            R1, 1, R10, R0, R0   # 0x1fb2
        MOV_P            R0, 2, R1, R0, R0   # 0x1fb6
        OR               R1, R3, R5, R0   # 0x1fba
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1fbe
        ST_PRED_LOCAL    2, 232   # 0x1fc2
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1fc6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1fca
        MOV_P            R0, 1, R10, R0, R0   # 0x1fce
        MOV_P            R0, 2, R10, R0, R0   # 0x1fd2
        LD_PRED_LOCAL    2, 232   # 0x1fd6
        MOV_P            R0, 1, R10, R0, R0   # 0x1fda
        MOVI             R2, 4   # 0x1fde
        LD_LOCAL         R1, 12   # 0x1fe2
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1fe6
        LD_LOCAL         R3, 44   # 0x1fea
        BRA_PRED         1, L2256   # 0x1fee
        BRA              L225c   # 0x1ff2
L1ff6:  MOVI48           R0, 1082130432   # 0x1ff6
        LD_LOCAL         R1, 24   # 0x1ffc
        FSUB             R2, R0, R1, R0   # 0x2000
        ST_LOCAL         R2, 48   # 0x2004
        LD_LOCAL         R1, 84   # 0x2008
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x200c
        ST_PRED_LOCAL    2, 232   # 0x2010
        C_MOV            R0, R1   # 0x2014
        LD_LOCAL         R1, 136   # 0x2016
        MOV_P            R0, 1, R1, R0, R0   # 0x201a
        MOVI48           R1, 8388607   # 0x201e
        C_AND            R1, R0   # 0x2024
        MOVI48           R9, 8388607   # 0x2026
        MOVI48           R8, 1065353216   # 0x202c
        C_OR             R1, R8   # 0x2032
        RCP_F32          R3, R1, R0, R0   # 0x2034
        FNEG_F0          R4, R1, R0, R0   # 0x2038
        FFMA_F0          R5, R4, R3, R8   # 0x203c
        FFMA_ACC_F0      R3, R3, R5   # 0x2040
        FABS_F0          R5, R2, R0, R0   # 0x2042
        C_FMUL           R5, R14   # 0x2046
        FFMA_F0          R6, R4, R3, R8   # 0x2048
        FFMA_F0          R7, R3, R6, R3   # 0x204c
        AND              R3, R2, R10, R0   # 0x2050
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x2054
        ST_PRED_LOCAL    2, 236   # 0x2058
        C_MOV            R6, R3   # 0x205c
        MOV_P            R6, 1, R5, R0, R0   # 0x205e
        AND              R5, R6, R9, R0   # 0x2062
        C_OR             R5, R8   # 0x2066
        FMUL             R8, R5, R7, R0   # 0x2068
        FFMA_F0          R9, R4, R8, R5   # 0x206c
        FFMA_ACC_F0      R8, R9, R7   # 0x2070
        ADDI             R7, R8, -1   # 0x2072
        FSUB             R9, R8, R7, R0   # 0x2076
        MOVI48           R2, 1056964608   # 0x207a
        C_FMUL           R9, R2   # 0x2080
        FFMA_F0          R10, R4, R8, R5   # 0x2082
        FFMA_F0          R1, R1, R9, R10   # 0x2086
        ANDI             R9, R8, 1   # 0x208a
        SETP_NE_NPI      P2, R0, R9, 0   # 0x208e
        C_MOV            R9, R8   # 0x2092
        MOV_P            R9, 2, R7, R0, R0   # 0x2094
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x2098
        C_MOV            R11, R8   # 0x209c
        MOV_P            R11, 1, R9, R0, R0   # 0x209e
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x20a2
        MOV_P            R11, 1, R7, R0, R0   # 0x20a6
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x20aa
        C_MOV            R7, R8   # 0x20ae
        MOV_P            R7, 1, R11, R0, R0   # 0x20b0
        ADDI             R1, R8, 1   # 0x20b4
        FSUB             R8, R1, R8, R0   # 0x20b8
        C_FMUL           R8, R2   # 0x20bc
        C_MOV            R9, R7   # 0x20be
        MOV_P            R9, 2, R1, R0, R0   # 0x20c0
        FFMA_F0          R8, R4, R8, R10   # 0x20c4
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x20c8
        C_MOV            R11, R7   # 0x20cc
        MOV_P            R11, 1, R9, R0, R0   # 0x20ce
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x20d2
        MOV_P            R11, 1, R1, R0, R0   # 0x20d6
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x20da
        MOVI48           R10, 2147483647   # 0x20de
        MOV_P            R7, 1, R11, R0, R0   # 0x20e4
        MOVI48           R9, 8388608   # 0x20e8
        SHRI             R0, R0, 23   # 0x20ee
        MOVI             R1, 0   # 0x20f2
        MOVI             R2, 24   # 0x20f6
        LD_PRED_LOCAL    2, 232   # 0x20fa
        MOV_P            R1, 1, R2, R0, R0   # 0x20fe
        SUB              R0, R1, R0, R0   # 0x2102
        SHRI             R1, R6, 23   # 0x2106
        MOVI             R6, 0   # 0x210a
        LD_PRED_LOCAL    2, 236   # 0x210e
        MOV_P            R6, 1, R2, R0, R0   # 0x2112
        C_SUB            R1, R6   # 0x2116
        C_ADD            R0, R1   # 0x2118
        SHRI             R1, R7, 23   # 0x211a
        C_ADD            R1, R0   # 0x211e
        MOVI             R8, 1   # 0x2120
        SUB              R0, R8, R1, R0   # 0x2124
        SETP_LT_NP       P1, R0, R2, R0   # 0x2128
        ST_PRED_LOCAL    2, 232   # 0x212c
        MOV_P            R0, 1, R2, R0, R0   # 0x2130
        FFMA_F0          R4, R4, R7, R5   # 0x2134
        MOVI48           R2, 8388607   # 0x2138
        AND              R5, R7, R2, R0   # 0x213e
        ADDI             R6, R0, -1   # 0x2142
        SHL              R6, R8, R6, R0   # 0x2146
        SHL              R7, R8, R0, R0   # 0x214a
        ADDI             R7, R7, -1   # 0x214e
        OR               R8, R5, R9, R0   # 0x2152
        C_AND            R7, R8   # 0x2156
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x2158
        ST_PRED_LOCAL    2, 236   # 0x215c
        SETP_EQ_NP       P1, R0, R7, R6   # 0x2160
        ST_PRED_LOCAL    2, 240   # 0x2164
        SHR              R0, R8, R0, R0   # 0x2168
        ANDI             R6, R0, 1   # 0x216c
        SETP_NE_NPI      P1, R0, R6, 0   # 0x2170
        ST_PRED_LOCAL    2, 244   # 0x2174
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x2178
        ST_PRED_LOCAL    2, 248   # 0x217c
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x2180
        LD_PRED_LOCAL    4, 240   # 0x2184
        PAND             P1, 1, 2   # 0x2188
        LD_PRED_LOCAL    4, 244   # 0x218a
        POR              P1, 2, 1   # 0x218e
        LD_PRED_LOCAL    4, 236   # 0x2190
        PAND             P1, 2, 1   # 0x2194
        ADDI             R1, R1, -127   # 0x2196
        SHLI             R4, R1, 23   # 0x219a
        C_OR             R4, R5   # 0x219e
        LD_PRED_LOCAL    4, 232   # 0x21a0
        POR              P1, 2, 1   # 0x21a4
        MOVI48           R2, 1065353216   # 0x21a6
        C_ADD            R4, R2   # 0x21ac
        ADDI_P           R0, 1, R0, 1   # 0x21ae
        LD_PRED_LOCAL    2, 232   # 0x21b2
        MOV_P            R0, 1, R13, R0, R0   # 0x21b6
        MOVI48           R2, 4294967169   # 0x21ba
        SETP_LT_NP       P1, R0, R2, R1   # 0x21c0
        MOV_P            R0, 1, R4, R0, R0   # 0x21c4
        MOVI             R2, 127   # 0x21c8
        SETP_LT_NP       P1, R0, R2, R1   # 0x21cc
        MOVI48           R4, 2139095040   # 0x21d0
        MOV_P            R0, 1, R4, R0, R0   # 0x21d6
        LD_LOCAL         R5, 84   # 0x21da
        SETP_EQ_NP       P1, R0, R5, R4   # 0x21de
        MOV_P            R0, 1, R13, R0, R0   # 0x21e2
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x21e6
        MOV_P            R0, 2, R13, R0, R0   # 0x21ea
        LD_LOCAL         R11, 20   # 0x21ee
        LD_LOCAL         R1, 48   # 0x21f2
        C_XOR            R1, R11   # 0x21f6
        MOVI48           R2, 2147483648   # 0x21f8
        C_AND            R1, R2   # 0x21fe
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x2200
        MOV_P            R0, 2, R4, R0, R0   # 0x2204
        SETP_EQ_NP       P2, R0, R3, R4   # 0x2208
        MOV_P            R0, 2, R4, R0, R0   # 0x220c
        C_OR             R0, R1   # 0x2210
        C_MOV            R1, R0   # 0x2212
        MOV_P            R1, 1, R10, R0, R0   # 0x2214
        MOV_P            R0, 2, R1, R0, R0   # 0x2218
        OR               R1, R3, R5, R0   # 0x221c
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x2220
        ST_PRED_LOCAL    2, 232   # 0x2224
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x2228
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x222c
        MOV_P            R0, 1, R10, R0, R0   # 0x2230
        MOV_P            R0, 2, R10, R0, R0   # 0x2234
        LD_PRED_LOCAL    2, 232   # 0x2238
        MOV_P            R0, 1, R10, R0, R0   # 0x223c
        LD_LOCAL         R1, 12   # 0x2240
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x2244
        PXOR             P1, 1, 0   # 0x2248
        MOVI             R2, 5   # 0x224a
        LD_LOCAL         R3, 44   # 0x224e
        BRA_PRED         1, L225c   # 0x2252
L2256:  ST_LOCAL         R0, 12   # 0x2256
        C_MOV            R3, R2   # 0x225a
L225c:  MOVI             R0, 2   # 0x225c
        SETP_LT_NP       P1, R0, R0, R3   # 0x2260
        LD_LOCAL         R6, 104   # 0x2264
        LD_LOCAL         R7, 108   # 0x2268
        LD_LOCAL         R8, 120   # 0x226c
        LD_LOCAL         R9, 112   # 0x2270
        LD_LOCAL         R4, 16   # 0x2274
        BRA_PRED         1, L229c   # 0x2278
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x227c
        BRA_PRED         1, L22d4   # 0x2280
        SETP_EQ_NPI      P1, R0, R3, 1   # 0x2284
        BRA_PRED         1, L230c   # 0x2288
        SETP_EQ_NPI      P1, R0, R3, 2   # 0x228c
        BRA_PRED         5, L2334   # 0x2290
        MOVI48           R6, 1065353216   # 0x2294
        C_BRA            L22f6   # 0x229a
L229c:  SETP_EQ_NPI      P1, R0, R3, 3   # 0x229c
        BRA_PRED         1, L22f0   # 0x22a0
        SETP_EQ_NPI      P1, R0, R3, 4   # 0x22a4
        BRA_PRED         1, L2960   # 0x22a8
        SETP_EQ_NPI      P1, R0, R3, 5   # 0x22ac
        BRA_PRED         5, L2334   # 0x22b0
        MOVI48           R7, 3212836864   # 0x22b4
        MOVI             R9, 0   # 0x22ba
        MOVI             R0, 0   # 0x22be
        ST_LOCAL         R0, 148   # 0x22c2
        ST_LOCAL         R0, 100   # 0x22c6
        MOVI             R8, 0   # 0x22ca
        MOVI             R6, 0   # 0x22ce
        C_BRA            L2334   # 0x22d2
L22d4:  MOVI             R6, 0   # 0x22d4
        MOVI48           R8, 1065353216   # 0x22d8
        MOVI48           R0, 1048576000   # 0x22de
        ST_LOCAL         R0, 148   # 0x22e4
        MOVI48           R9, 1061158912   # 0x22e8
        C_BRA            L232c   # 0x22ee
L22f0:  MOVI48           R6, 3212836864   # 0x22f0
L22f6:  MOVI             R8, 0   # 0x22f6
        MOVI48           R9, 1061158912   # 0x22fa
        MOVI48           R0, 1061158912   # 0x2300
        ST_LOCAL         R0, 148   # 0x2306
        C_BRA            L232c   # 0x230a
L230c:  MOVI             R6, 0   # 0x230c
        MOVI48           R8, 3212836864   # 0x2310
        MOVI48           R0, 1061158912   # 0x2316
        ST_LOCAL         R0, 148   # 0x231c
        MOVI48           R9, 1048576000   # 0x2320
        MOVI48           R0, 1048576000   # 0x2326
L232c:  ST_LOCAL         R0, 100   # 0x232c
        MOVI             R7, 0   # 0x2330
L2334:  LD_LOCAL         R0, 24   # 0x2334
        LD_LOCAL         R2, 12   # 0x2338
        FFMA_F0          R10, R11, R2, R0   # 0x233c
        LD_LOCAL         R0, 28   # 0x2340
        LD_LOCAL         R1, 40   # 0x2344
        FFMA_F0          R5, R1, R2, R0   # 0x2348
        LD_LOCAL         R0, 32   # 0x234c
        FFMA_F0          R2, R4, R2, R0   # 0x2350
        MOVI48           R0, 4294967295   # 0x2354
        SETP_LT_NP       P1, R0, R0, R3   # 0x235a
        ST_LOCAL         R12, 92   # 0x235e
        ST_LOCAL         R2, 12   # 0x2362
        ST_LOCAL         R5, 44   # 0x2366
        ST_LOCAL         R10, 48   # 0x236a
        BRA_PRED         5, L2390   # 0x236e
        MOVI             R3, 0   # 0x2372
        MOVI             R0, 0   # 0x2376
        MOVI             R14, 0   # 0x237a
        MOVI             R5, 0   # 0x237e
        LD_LOCAL         R12, 100   # 0x2382
        MOVI48           R10, 2147483647   # 0x2386
        BRA              L2680   # 0x238c
L2390:  MOVI             R0, 2   # 0x2390
        LD_GLOBAL        R1, R0, 28   # 0x2394
        LD_LOCAL         R0, 36   # 0x2398
        ST_LOCAL         R0, 36   # 0x239c
        MULI             R3, R0, 40   # 0x23a0
        LD_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x23a4
        FSUB             R4, R10, R0, R0   # 0x23a8
        ST_LOCAL         R4, 108   # 0x23ac
        LD_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x23b0
        FSUB             R5, R5, R0, R0   # 0x23b4
        ST_LOCAL         R5, 104   # 0x23b8
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x23bc
        FSUB             R0, R2, R0, R0   # 0x23c0
        ST_LOCAL         R0, 52   # 0x23c4
        FMUL             R0, R0, R0, R0   # 0x23c8
        FFMA_ACC_F0      R0, R5, R5   # 0x23cc
        FFMA_ACC_F0      R0, R4, R4   # 0x23ce
        FMUL             R4, R0, R14, R0   # 0x23d0
        MOVI48           R11, 8388608   # 0x23d4
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x23da
        C_MOV            R5, R0   # 0x23de
        MOV_P            R5, 1, R4, R0, R0   # 0x23e0
        MOVI             R4, 0   # 0x23e4
        MOVI             R2, 24   # 0x23e8
        MOV_P            R4, 1, R2, R0, R0   # 0x23ec
        SHRI             R6, R5, 23   # 0x23f0
        SUB              R4, R6, R4, R0   # 0x23f4
        MOVI48           R2, 8388607   # 0x23f8
        C_AND            R5, R2   # 0x23fe
        MOVI48           R10, 8388607   # 0x2400
        ADDI             R4, R4, -127   # 0x2406
        ANDI             R6, R4, 1   # 0x240a
        SHLI             R6, R6, 23   # 0x240e
        C_OR             R5, R6   # 0x2412
        MOVI48           R2, 1065353216   # 0x2414
        C_ADD            R5, R2   # 0x241a
        RSQRT_F32        R6, R5, R0, R0   # 0x241c
        FMUL             R7, R5, R6, R0   # 0x2420
        MOVI48           R9, 1056964608   # 0x2424
        C_FMUL           R6, R9   # 0x242a
        FNEG_F0          R8, R7, R0, R0   # 0x242c
        FFMA_F0          R8, R8, R6, R9   # 0x2430
        FFMA_ACC_F0      R7, R7, R8   # 0x2434
        FNEG_F0          R9, R7, R0, R0   # 0x2436
        FFMA_ACC_F0      R5, R9, R7   # 0x243a
        FFMA_ACC_F0      R6, R6, R8   # 0x243c
        FFMA_F0          R5, R5, R6, R7   # 0x243e
        ANDI             R4, R4, 1022   # 0x2442
        SHLI             R4, R4, 22   # 0x2446
        C_ADD            R4, R5   # 0x244a
        MOVI48           R5, 2139095040   # 0x244c
        SETP_EQ_NP       P1, R0, R0, R5   # 0x2452
        MOV_P            R4, 1, R0, R0, R0   # 0x2456
        MOVI48           R7, 2147483647   # 0x245a
        AND              R5, R0, R7, R0   # 0x2460
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x2464
        MOV_P            R4, 1, R0, R0, R0   # 0x2468
        SETP_LT_NPI      P1, R0, R0, 0   # 0x246c
        C_MOV            R0, R4   # 0x2470
        MOV_P            R0, 1, R7, R0, R0   # 0x2472
        SETP_NE_NPI      P1, R0, R5, 0   # 0x2476
        MOV_P            R4, 1, R0, R0, R0   # 0x247a
        MOVI48           R0, 2139095040   # 0x247e
        SETP_LT_U_NP     P1, R0, R0, R5   # 0x2484
        MOV_P            R4, 1, R7, R0, R0   # 0x2488
        AND              R5, R4, R7, R0   # 0x248c
        FMUL             R0, R5, R14, R0   # 0x2490
        SETP_LT_U_NP     P1, R0, R5, R11   # 0x2494
        ST_PRED_LOCAL    2, 232   # 0x2498
        C_MOV            R6, R5   # 0x249c
        MOV_P            R6, 1, R0, R0, R0   # 0x249e
        AND              R0, R6, R10, R0   # 0x24a2
        OR               R7, R0, R2, R0   # 0x24a6
        RCP_F32          R8, R7, R0, R0   # 0x24aa
        FNEG_F0          R0, R7, R0, R0   # 0x24ae
        FFMA_F0          R9, R0, R8, R2   # 0x24b2
        FFMA_ACC_F0      R8, R8, R9   # 0x24b6
        FFMA_F0          R9, R0, R8, R2   # 0x24b8
        FFMA_ACC_F0      R8, R8, R9   # 0x24bc
        FFMA_F0          R9, R0, R8, R2   # 0x24be
        MOVI48           R14, 1065353216   # 0x24c2
        FFMA_ACC_F0      R8, R9, R8   # 0x24c8
        ADDI             R9, R8, -1   # 0x24ca
        FSUB             R10, R8, R9, R0   # 0x24ce
        MOVI48           R2, 1056964608   # 0x24d2
        C_FMUL           R10, R2   # 0x24d8
        FFMA_F0          R11, R0, R8, R14   # 0x24da
        FFMA_F0          R7, R7, R10, R11   # 0x24de
        ANDI             R10, R8, 1   # 0x24e2
        SETP_NE_NPI      P2, R0, R10, 0   # 0x24e6
        C_MOV            R10, R8   # 0x24ea
        MOV_P            R10, 2, R9, R0, R0   # 0x24ec
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x24f0
        C_MOV            R12, R8   # 0x24f4
        MOV_P            R12, 1, R10, R0, R0   # 0x24f6
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x24fa
        MOV_P            R12, 1, R9, R0, R0   # 0x24fe
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x2502
        C_MOV            R7, R8   # 0x2506
        MOV_P            R7, 1, R12, R0, R0   # 0x2508
        ADDI             R9, R8, 1   # 0x250c
        FSUB             R8, R9, R8, R0   # 0x2510
        C_FMUL           R8, R2   # 0x2514
        C_MOV            R10, R7   # 0x2516
        MOV_P            R10, 2, R9, R0, R0   # 0x2518
        FFMA_F0          R8, R0, R8, R11   # 0x251c
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x2520
        C_MOV            R12, R7   # 0x2524
        MOV_P            R12, 1, R10, R0, R0   # 0x2526
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x252a
        MOV_P            R12, 1, R9, R0, R0   # 0x252e
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x2532
        MOV_P            R7, 1, R12, R0, R0   # 0x2536
        SHRI             R6, R6, 23   # 0x253a
        MOVI             R8, 0   # 0x253e
        MOVI             R9, 24   # 0x2542
        LD_PRED_LOCAL    2, 232   # 0x2546
        MOV_P            R8, 1, R9, R0, R0   # 0x254a
        SUB              R6, R8, R6, R0   # 0x254e
        SHRI             R8, R7, 23   # 0x2552
        C_ADD            R6, R8   # 0x2556
        MOVI48           R8, 4294967170   # 0x2558
        C_SUB            R8, R6   # 0x255e
        SETP_LT_NP       P1, R0, R9, R8   # 0x2560
        ST_PRED_LOCAL    2, 232   # 0x2564
        MOVI             R9, 24   # 0x2568
        MOV_P            R8, 1, R9, R0, R0   # 0x256c
        FFMA_F0          R9, R0, R7, R14   # 0x2570
        MOVI48           R0, 8388607   # 0x2574
        C_AND            R7, R0   # 0x257a
        ADDI             R0, R8, -1   # 0x257c
        MOVI             R11, 1   # 0x2580
        SHL              R10, R11, R0, R0   # 0x2584
        C_SHL            R11, R8   # 0x2588
        MOVI48           R0, 8388608   # 0x258a
        OR               R12, R7, R0, R0   # 0x2590
        SHR              R0, R12, R8, R0   # 0x2594
        ADDI             R8, R11, -1   # 0x2598
        C_AND            R8, R12   # 0x259c
        SETP_LT_U_NP     P1, R0, R10, R8   # 0x259e
        ST_PRED_LOCAL    2, 236   # 0x25a2
        LD_LOCAL         R11, 20   # 0x25a6
        SETP_EQ_NP       P1, R0, R8, R10   # 0x25aa
        ST_PRED_LOCAL    2, 240   # 0x25ae
        MOVI48           R10, 2147483647   # 0x25b2
        SHLI             R8, R6, 23   # 0x25b8
        C_OR             R7, R8   # 0x25bc
        ANDI             R8, R0, 1   # 0x25be
        SETP_NE_NPI      P1, R0, R8, 0   # 0x25c2
        ST_PRED_LOCAL    2, 244   # 0x25c6
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x25ca
        ST_PRED_LOCAL    2, 248   # 0x25ce
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x25d2
        LD_PRED_LOCAL    4, 240   # 0x25d6
        PAND             P1, 1, 2   # 0x25da
        LD_PRED_LOCAL    4, 244   # 0x25dc
        POR              P1, 2, 1   # 0x25e0
        LD_PRED_LOCAL    4, 236   # 0x25e2
        PAND             P1, 2, 1   # 0x25e6
        C_ADD            R7, R14   # 0x25e8
        LD_PRED_LOCAL    4, 232   # 0x25ea
        POR              P1, 2, 1   # 0x25ee
        ADDI_P           R0, 1, R0, 1   # 0x25f0
        LD_PRED_LOCAL    2, 232   # 0x25f4
        MOV_P            R0, 1, R13, R0, R0   # 0x25f8
        MOVI48           R2, 4294967169   # 0x25fc
        SETP_LT_NP       P1, R0, R2, R6   # 0x2602
        MOV_P            R0, 1, R7, R0, R0   # 0x2606
        MOVI48           R7, 2147483648   # 0x260a
        MOVI             R2, 127   # 0x2610
        SETP_LT_NP       P1, R0, R2, R6   # 0x2614
        MOVI48           R2, 2139095040   # 0x2618
        MOV_P            R0, 1, R2, R0, R0   # 0x261e
        SETP_EQ_NP       P1, R0, R5, R2   # 0x2622
        MOV_P            R0, 1, R13, R0, R0   # 0x2626
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x262a
        LD_LOCAL         R6, 104   # 0x262e
        MOV_P            R0, 1, R2, R0, R0   # 0x2632
        SETP_LT_U_NP     P1, R0, R2, R5   # 0x2636
        C_AND            R4, R7   # 0x263a
        LD_LOCAL         R7, 108   # 0x263c
        OR               R8, R0, R4, R0   # 0x2640
        MOV_P            R8, 1, R10, R0, R0   # 0x2644
        LD_LOCAL         R0, 36   # 0x2648
        C_SHLI           R0, 2   # 0x264c
        ADDI             R4, R0, 2560   # 0x264e
        LD_GLOBAL_IDX    R5, R1, R3, 0, 36   # 0x2652
        LD_GLOBAL_IDX    R14, R1, R3, 0, 32   # 0x2656
        LD_GLOBAL_IDX    R0, R1, R3, 0, 28   # 0x265a
        LD_GLOBAL_IDX    R12, R1, R3, 0, 24   # 0x265e
        LD_GLOBAL_IDX    R2, R1, R3, 0, 20   # 0x2662
        ST_LOCAL         R2, 148   # 0x2666
        LD_GLOBAL_IDX    R9, R1, R3, 0, 16   # 0x266a
        LD_GLOBAL_IDX    R3, R1, R4, 0, 0   # 0x266e
        LD_LOCAL         R4, 16   # 0x2672
        C_FMUL           R7, R8   # 0x2676
        C_FMUL           R6, R8   # 0x2678
        LD_LOCAL         R1, 52   # 0x267a
        C_FMUL           R8, R1   # 0x267e
L2680:  LD_LOCAL         R1, 156   # 0x2680
        C_FMUL           R14, R1   # 0x2684
        LD_LOCAL         R1, 160   # 0x2686
        FMUL             R2, R1, R0, R0   # 0x268a
        LD_LOCAL         R1, 152   # 0x268e
        C_FMUL           R5, R1   # 0x2692
        SETP_LT_F_NP     P1, R0, R13, R0   # 0x2694
        ST_LOCAL         R6, 104   # 0x2698
        ST_LOCAL         R7, 108   # 0x269c
        ST_LOCAL         R8, 120   # 0x26a0
        BRA_PRED         5, L26b8   # 0x26a4
        MOVI             R10, 2   # 0x26a8
        LD_LOCAL         R3, 132   # 0x26ac
L26b0:  LD_LOCAL         R0, 128   # 0x26b0
        BRA              L3158   # 0x26b4
L26b8:  ST_LOCAL         R2, 68   # 0x26b8
        FMUL             R0, R4, R8, R0   # 0x26bc
        LD_LOCAL         R1, 40   # 0x26c0
        FFMA_ACC_F0      R0, R6, R1   # 0x26c4
        FFMA_F0          R2, R7, R11, R0   # 0x26c6
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x26ca
        FNEG_F0          R0, R7, R0, R0   # 0x26ce
        MOV_P            R0, 1, R7, R0, R0   # 0x26d2
        ST_LOCAL         R0, 56   # 0x26d6
        FNEG_F0          R0, R6, R0, R0   # 0x26da
        MOV_P            R0, 1, R6, R0, R0   # 0x26de
        ST_LOCAL         R0, 52   # 0x26e2
        FNEG_F0          R0, R8, R0, R0   # 0x26e6
        MOV_P            R0, 1, R8, R0, R0   # 0x26ea
        ST_LOCAL         R0, 36   # 0x26ee
        LD_LOCAL         R0, 116   # 0x26f2
        SETP_LT_U_NPI    P1, R0, R0, 3   # 0x26f6
        ST_LOCAL         R5, 60   # 0x26fa
        ST_LOCAL         R14, 64   # 0x26fe
        BRA_PRED         1, L299e   # 0x2702
        LD_LOCAL         R14, 148   # 0x2706
        SETP_LT_F_NP     P1, R0, R12, R14   # 0x270a
        C_MOV            R4, R12   # 0x270e
        MOV_P            R4, 1, R14, R0, R0   # 0x2710
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x2714
        C_MOV            R0, R4   # 0x2718
        MOV_P            R0, 1, R9, R0, R0   # 0x271a
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x271e
        MOV_P            R4, 1, R0, R0, R0   # 0x2722
        LD_LOCAL         R1, 164   # 0x2726
        SHLI             R0, R1, 13   # 0x272a
        C_XOR            R0, R1   # 0x272e
        SHRI             R5, R0, 17   # 0x2730
        C_XOR            R0, R5   # 0x2734
        SHLI             R5, R0, 5   # 0x2736
        C_XOR            R0, R5   # 0x273a
        ST_LOCAL         R0, 164   # 0x273c
        SHRI             R0, R0, 8   # 0x2740
        CVT_F32_U32      R5, R0, R0, R0   # 0x2744
        MOVI48           R0, 864026624   # 0x2748
        C_FMUL           R5, R0   # 0x274e
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x2750
        BRA_PRED         1, L2986   # 0x2754
        FABS_F0          R0, R4, R0, R0   # 0x2758
        MOVI48           R1, 1266679808   # 0x275c
        C_FMUL           R0, R1   # 0x2762
        AND              R6, R4, R10, R0   # 0x2764
        MOVI48           R1, 8388608   # 0x2768
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x276e
        ST_PRED_LOCAL    2, 232   # 0x2772
        C_MOV            R7, R6   # 0x2776
        MOV_P            R7, 1, R0, R0, R0   # 0x2778
        MOVI48           R0, 8388607   # 0x277c
        C_AND            R0, R7   # 0x2782
        MOVI48           R1, 1065353216   # 0x2784
        OR               R8, R0, R1, R0   # 0x278a
        ST_LOCAL         R9, 112   # 0x278e
        RCP_F32          R9, R8, R0, R0   # 0x2792
        FNEG_F0          R0, R8, R0, R0   # 0x2796
        FFMA_F0          R10, R0, R9, R1   # 0x279a
        FFMA_ACC_F0      R9, R9, R10   # 0x279e
        FFMA_F0          R10, R0, R9, R1   # 0x27a0
        FFMA_ACC_F0      R9, R9, R10   # 0x27a4
        FFMA_F0          R10, R0, R9, R1   # 0x27a6
        FFMA_ACC_F0      R9, R10, R9   # 0x27aa
        ADDI             R10, R9, -1   # 0x27ac
        FSUB             R11, R9, R10, R0   # 0x27b0
        MOVI48           R13, 1056964608   # 0x27b4
        C_FMUL           R11, R13   # 0x27ba
        ST_LOCAL         R12, 100   # 0x27bc
        FFMA_F0          R12, R0, R9, R1   # 0x27c0
        FFMA_F0          R8, R8, R11, R12   # 0x27c4
        ANDI             R11, R9, 1   # 0x27c8
        SETP_NE_NPI      P2, R0, R11, 0   # 0x27cc
        C_MOV            R11, R9   # 0x27d0
        MOV_P            R11, 2, R10, R0, R0   # 0x27d2
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x27d6
        C_MOV            R13, R9   # 0x27da
        MOV_P            R13, 1, R11, R0, R0   # 0x27dc
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x27e0
        MOV_P            R13, 1, R10, R0, R0   # 0x27e4
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x27e8
        C_MOV            R8, R9   # 0x27ec
        MOV_P            R8, 1, R13, R0, R0   # 0x27ee
        ADDI             R10, R9, 1   # 0x27f2
        FSUB             R9, R10, R9, R0   # 0x27f6
        MOVI48           R11, 1056964608   # 0x27fa
        C_FMUL           R9, R11   # 0x2800
        C_MOV            R11, R8   # 0x2802
        MOV_P            R11, 2, R10, R0, R0   # 0x2804
        FFMA_F0          R9, R0, R9, R12   # 0x2808
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x280c
        C_MOV            R13, R8   # 0x2810
        MOV_P            R13, 1, R11, R0, R0   # 0x2812
        MOVI             R11, 0   # 0x2816
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x281a
        MOV_P            R13, 1, R10, R0, R0   # 0x281e
        MOVI             R9, 0   # 0x2822
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x2826
        MOV_P            R8, 1, R13, R0, R0   # 0x282a
        SHRI             R7, R7, 23   # 0x282e
        MOVI             R9, 0   # 0x2832
        MOVI             R11, 24   # 0x2836
        LD_PRED_LOCAL    2, 232   # 0x283a
        MOV_P            R9, 1, R11, R0, R0   # 0x283e
        SUB              R7, R9, R7, R0   # 0x2842
        SHRI             R9, R8, 23   # 0x2846
        C_ADD            R7, R9   # 0x284a
        MOVI48           R9, 4294967170   # 0x284c
        C_SUB            R9, R7   # 0x2852
        SETP_LT_NP       P1, R0, R11, R9   # 0x2854
        ST_PRED_LOCAL    2, 232   # 0x2858
        MOV_P            R9, 1, R11, R0, R0   # 0x285c
        FFMA_F0          R10, R0, R8, R1   # 0x2860
        MOVI48           R0, 8388607   # 0x2864
        C_AND            R8, R0   # 0x286a
        ADDI             R0, R9, -1   # 0x286c
        MOVI             R12, 1   # 0x2870
        SHL              R11, R12, R0, R0   # 0x2874
        C_SHL            R12, R9   # 0x2878
        MOVI48           R0, 8388608   # 0x287a
        OR               R13, R8, R0, R0   # 0x2880
        SHR              R0, R13, R9, R0   # 0x2884
        ADDI             R9, R12, -1   # 0x2888
        C_AND            R9, R13   # 0x288c
        MOVI             R13, 0   # 0x288e
        SETP_LT_U_NP     P1, R0, R11, R9   # 0x2892
        ST_PRED_LOCAL    2, 236   # 0x2896
        LD_LOCAL         R12, 100   # 0x289a
        SETP_EQ_NP       P1, R0, R9, R11   # 0x289e
        ST_PRED_LOCAL    2, 240   # 0x28a2
        LD_LOCAL         R11, 20   # 0x28a6
        SHLI             R9, R7, 23   # 0x28aa
        C_OR             R8, R9   # 0x28ae
        ANDI             R9, R0, 1   # 0x28b0
        SETP_NE_NPI      P1, R0, R9, 0   # 0x28b4
        ST_PRED_LOCAL    2, 244   # 0x28b8
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x28bc
        ST_PRED_LOCAL    2, 248   # 0x28c0
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x28c4
        LD_PRED_LOCAL    4, 240   # 0x28c8
        PAND             P1, 1, 2   # 0x28cc
        LD_PRED_LOCAL    4, 244   # 0x28ce
        POR              P1, 2, 1   # 0x28d2
        LD_PRED_LOCAL    4, 236   # 0x28d4
        PAND             P1, 2, 1   # 0x28d8
        C_ADD            R8, R1   # 0x28da
        LD_PRED_LOCAL    4, 232   # 0x28dc
        POR              P1, 2, 1   # 0x28e0
        ADDI_P           R0, 1, R0, 1   # 0x28e2
        MOVI             R1, 0   # 0x28e6
        LD_PRED_LOCAL    2, 232   # 0x28ea
        MOV_P            R0, 1, R1, R0, R0   # 0x28ee
        MOVI48           R1, 4294967169   # 0x28f2
        SETP_LT_NP       P1, R0, R1, R7   # 0x28f8
        LD_LOCAL         R9, 112   # 0x28fc
        MOV_P            R0, 1, R8, R0, R0   # 0x2900
        LD_LOCAL         R8, 120   # 0x2904
        MOVI             R1, 127   # 0x2908
        SETP_LT_NP       P1, R0, R1, R7   # 0x290c
        MOVI48           R1, 2139095040   # 0x2910
        MOV_P            R0, 1, R1, R0, R0   # 0x2916
        SETP_EQ_NP       P1, R0, R6, R1   # 0x291a
        MOVI             R10, 0   # 0x291e
        MOVI             R7, 0   # 0x2922
        MOV_P            R0, 1, R7, R0, R0   # 0x2926
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x292a
        LD_LOCAL         R7, 108   # 0x292e
        MOV_P            R0, 1, R1, R0, R0   # 0x2932
        SETP_LT_U_NP     P1, R0, R1, R6   # 0x2936
        MOVI48           R1, 2147483648   # 0x293a
        AND              R6, R4, R1, R0   # 0x2940
        C_OR             R0, R6   # 0x2944
        LD_LOCAL         R6, 104   # 0x2946
        MOVI48           R1, 2147483647   # 0x294a
        MOV_P            R0, 1, R1, R0, R0   # 0x2950
        C_FMUL           R9, R0   # 0x2954
        C_FMUL           R14, R0   # 0x2956
        ST_LOCAL         R14, 148   # 0x2958
        C_FMUL           R12, R0   # 0x295c
        C_BRA            L298a   # 0x295e
L2960:  MOVI48           R7, 1065353216   # 0x2960
        MOVI             R8, 0   # 0x2966
        MOVI48           R9, 1061158912   # 0x296a
        MOVI48           R0, 1061158912   # 0x2970
        ST_LOCAL         R0, 148   # 0x2976
        ST_LOCAL         R0, 100   # 0x297a
        MOVI             R6, 0   # 0x297e
        BRA              L2334   # 0x2982
L2986:  MOVI             R10, 2   # 0x2986
L298a:  SETP_LE_F_NP     P1, R0, R4, R5   # 0x298a
        LD_LOCAL         R4, 16   # 0x298e
        LD_LOCAL         R5, 60   # 0x2992
        LD_LOCAL         R14, 64   # 0x2996
        BRA_PRED         1, L314c   # 0x299a
L299e:  LD_LOCAL         R0, 152   # 0x299e
        C_FMUL           R0, R12   # 0x29a2
        ST_LOCAL         R0, 152   # 0x29a4
        LD_LOCAL         R0, 156   # 0x29a8
        LD_LOCAL         R1, 148   # 0x29ac
        C_FMUL           R0, R1   # 0x29b0
        ST_LOCAL         R0, 156   # 0x29b2
        LD_LOCAL         R0, 160   # 0x29b6
        C_FMUL           R0, R9   # 0x29ba
        ST_LOCAL         R0, 160   # 0x29bc
        SETP_EQ_NPI      P1, R0, R3, 1   # 0x29c0
        BRA_PRED         1, L30fc   # 0x29c4
        SETP_NE_NPI      P1, R0, R3, 0   # 0x29c8
        BRA_PRED         1, L31a0   # 0x29cc
        ST_LOCAL         R12, 100   # 0x29d0
        ST_LOCAL         R9, 112   # 0x29d4
        MOVI48           R1, 1266679808   # 0x29d8
        MOVI48           R10, 1065353216   # 0x29de
        MOVI48           R5, 864026624   # 0x29e4
        MOVI48           R6, 3212836864   # 0x29ea
        LD_LOCAL         R7, 164   # 0x29f0
L29f4:  SHLI             R0, R7, 13   # 0x29f4
        C_XOR            R0, R7   # 0x29f8
        SHRI             R2, R0, 17   # 0x29fa
        C_XOR            R0, R2   # 0x29fe
        SHLI             R2, R0, 5   # 0x2a00
        C_XOR            R2, R0   # 0x2a04
        SHLI             R0, R2, 13   # 0x2a06
        C_XOR            R0, R2   # 0x2a0a
        SHRI             R3, R0, 17   # 0x2a0c
        C_XOR            R0, R3   # 0x2a10
        SHLI             R3, R0, 5   # 0x2a12
        XOR              R7, R3, R0, R0   # 0x2a16
        C_SHRI           R2, 8   # 0x2a1a
        SHRI             R0, R7, 8   # 0x2a1c
        CVT_F32_U32      R0, R0, R0, R0   # 0x2a20
        CVT_F32_U32      R2, R2, R0, R0   # 0x2a24
        C_FMUL           R0, R5   # 0x2a28
        C_FMUL           R2, R5   # 0x2a2a
        C_FADD           R0, R0   # 0x2a2c
        C_FADD           R2, R2   # 0x2a2e
        C_FADD           R0, R6   # 0x2a30
        C_FADD           R2, R6   # 0x2a32
        FMUL             R3, R0, R0, R0   # 0x2a34
        FFMA_ACC_F0      R3, R2, R2   # 0x2a38
        SETP_LE_F_NP     P1, R0, R10, R3   # 0x2a3a
        BRA_PRED         1, L29f4   # 0x2a3e
        ST_LOCAL         R7, 164   # 0x2a42
        FSUB             R7, R10, R3, R0   # 0x2a46
        FMUL             R3, R7, R1, R0   # 0x2a4a
        MOVI48           R1, 8388608   # 0x2a4e
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x2a54
        C_MOV            R4, R7   # 0x2a58
        MOV_P            R4, 1, R3, R0, R0   # 0x2a5a
        MOVI             R3, 0   # 0x2a5e
        MOVI             R12, 24   # 0x2a62
        MOV_P            R3, 1, R12, R0, R0   # 0x2a66
        SHRI             R5, R4, 23   # 0x2a6a
        SUB              R3, R5, R3, R0   # 0x2a6e
        MOVI48           R1, 8388607   # 0x2a72
        C_AND            R4, R1   # 0x2a78
        ADDI             R6, R3, -127   # 0x2a7a
        ANDI             R3, R6, 1   # 0x2a7e
        SHLI             R3, R3, 23   # 0x2a82
        C_OR             R3, R4   # 0x2a86
        C_ADD            R3, R10   # 0x2a88
        RSQRT_F32        R4, R3, R0, R0   # 0x2a8a
        FMUL             R5, R3, R4, R0   # 0x2a8e
        MOVI48           R1, 1056964608   # 0x2a92
        C_FMUL           R4, R1   # 0x2a98
        FNEG_F0          R8, R5, R0, R0   # 0x2a9a
        FFMA_F0          R8, R8, R4, R1   # 0x2a9e
        FFMA_ACC_F0      R5, R5, R8   # 0x2aa2
        FNEG_F0          R9, R5, R0, R0   # 0x2aa4
        FFMA_ACC_F0      R3, R9, R5   # 0x2aa8
        FFMA_ACC_F0      R4, R4, R8   # 0x2aaa
        FFMA_F0          R1, R3, R4, R5   # 0x2aac
        ST_LOCAL         R1, 24   # 0x2ab0
        LD_LOCAL         R1, 120   # 0x2ab4
        FABS_F0          R3, R1, R0, R0   # 0x2ab8
        MOVI48           R1, 1036831949   # 0x2abc
        SETP_LT_F_NP     P1, R0, R1, R3   # 0x2ac2
        MOVI48           R4, 1065353216   # 0x2ac6
        MOV_P            R4, 1, R13, R0, R0   # 0x2acc
        MOVI             R5, 0   # 0x2ad0
        MOV_P            R5, 1, R10, R0, R0   # 0x2ad4
        LD_LOCAL         R1, 36   # 0x2ad8
        FMUL             R3, R5, R1, R0   # 0x2adc
        LD_LOCAL         R9, 52   # 0x2ae0
        FMUL             R8, R4, R9, R0   # 0x2ae4
        FSUB             R10, R8, R3, R0   # 0x2ae8
        ST_LOCAL         R10, 20   # 0x2aec
        LD_LOCAL         R3, 56   # 0x2af0
        C_FMUL           R4, R3   # 0x2af4
        FMUL             R8, R1, R13, R0   # 0x2af6
        FSUB             R14, R8, R4, R0   # 0x2afa
        C_FMUL           R5, R3   # 0x2afe
        FMUL             R8, R9, R13, R0   # 0x2b00
        FSUB             R1, R5, R8, R0   # 0x2b04
        ST_LOCAL         R1, 16   # 0x2b08
        FMUL             R8, R1, R1, R0   # 0x2b0c
        FFMA_ACC_F0      R8, R14, R14   # 0x2b10
        FFMA_ACC_F0      R8, R10, R10   # 0x2b12
        MOVI48           R3, 1065353216   # 0x2b14
        MOVI48           R9, 1266679808   # 0x2b1a
        FMUL             R10, R8, R9, R0   # 0x2b20
        MOVI48           R1, 8388608   # 0x2b24
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x2b2a
        C_MOV            R11, R8   # 0x2b2e
        MOV_P            R11, 1, R10, R0, R0   # 0x2b30
        MOVI             R10, 0   # 0x2b34
        MOV_P            R10, 1, R12, R0, R0   # 0x2b38
        SHRI             R12, R11, 23   # 0x2b3c
        SUB              R10, R12, R10, R0   # 0x2b40
        MOVI48           R4, 8388607   # 0x2b44
        C_AND            R11, R4   # 0x2b4a
        ADDI             R10, R10, -127   # 0x2b4c
        ANDI             R12, R10, 1   # 0x2b50
        SHLI             R12, R12, 23   # 0x2b54
        C_OR             R11, R12   # 0x2b58
        C_ADD            R11, R3   # 0x2b5a
        RSQRT_F32        R12, R11, R0, R0   # 0x2b5c
        FMUL             R13, R11, R12, R0   # 0x2b60
        MOVI48           R1, 1056964608   # 0x2b64
        C_FMUL           R12, R1   # 0x2b6a
        FNEG_F0          R5, R13, R0, R0   # 0x2b6c
        FFMA_F0          R5, R5, R12, R1   # 0x2b70
        FFMA_ACC_F0      R13, R13, R5   # 0x2b74
        FNEG_F0          R1, R13, R0, R0   # 0x2b76
        FFMA_F0          R1, R1, R13, R11   # 0x2b7a
        FFMA_F0          R5, R12, R5, R12   # 0x2b7e
        FFMA_F0          R1, R1, R5, R13   # 0x2b82
        ANDI             R5, R6, 1022   # 0x2b86
        SHLI             R5, R5, 22   # 0x2b8a
        LD_LOCAL         R3, 24   # 0x2b8e
        ADD              R6, R3, R5, R0   # 0x2b92
        MOVI48           R3, 2139095040   # 0x2b96
        SETP_EQ_NP       P1, R0, R7, R3   # 0x2b9c
        MOV_P            R6, 1, R7, R0, R0   # 0x2ba0
        MOVI48           R11, 2147483647   # 0x2ba4
        AND              R12, R7, R11, R0   # 0x2baa
        ST_LOCAL         R12, 40   # 0x2bae
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x2bb2
        MOV_P            R6, 1, R7, R0, R0   # 0x2bb6
        SETP_LT_NPI      P1, R0, R7, 0   # 0x2bba
        C_MOV            R5, R6   # 0x2bbe
        MOV_P            R5, 1, R11, R0, R0   # 0x2bc0
        SETP_NE_NPI      P1, R0, R12, 0   # 0x2bc4
        MOV_P            R6, 1, R5, R0, R0   # 0x2bc8
        ANDI             R5, R10, 1022   # 0x2bcc
        SHLI             R5, R5, 22   # 0x2bd0
        ADD              R7, R1, R5, R0   # 0x2bd4
        SETP_EQ_NP       P1, R0, R8, R3   # 0x2bd8
        MOV_P            R7, 1, R8, R0, R0   # 0x2bdc
        AND              R1, R8, R11, R0   # 0x2be0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x2be4
        MOV_P            R7, 1, R8, R0, R0   # 0x2be8
        SETP_LT_NPI      P1, R0, R8, 0   # 0x2bec
        C_MOV            R5, R7   # 0x2bf0
        MOV_P            R5, 1, R11, R0, R0   # 0x2bf2
        SETP_NE_NPI      P1, R0, R1, 0   # 0x2bf6
        MOV_P            R7, 1, R5, R0, R0   # 0x2bfa
        SETP_LT_U_NP     P1, R0, R3, R1   # 0x2bfe
        MOV_P            R7, 1, R11, R0, R0   # 0x2c02
        AND              R8, R7, R11, R0   # 0x2c06
        FMUL             R1, R8, R9, R0   # 0x2c0a
        MOVI48           R3, 8388608   # 0x2c0e
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x2c14
        ST_PRED_LOCAL    2, 232   # 0x2c18
        C_MOV            R11, R8   # 0x2c1c
        MOV_P            R11, 1, R1, R0, R0   # 0x2c1e
        AND              R1, R11, R4, R0   # 0x2c22
        MOVI48           R3, 1065353216   # 0x2c26
        C_OR             R1, R3   # 0x2c2c
        RCP_F32          R5, R1, R0, R0   # 0x2c2e
        FNEG_F0          R10, R1, R0, R0   # 0x2c32
        FFMA_F0          R12, R10, R5, R3   # 0x2c36
        FFMA_ACC_F0      R5, R5, R12   # 0x2c3a
        FFMA_F0          R12, R10, R5, R3   # 0x2c3c
        FFMA_ACC_F0      R5, R5, R12   # 0x2c40
        FFMA_F0          R12, R10, R5, R3   # 0x2c42
        FFMA_ACC_F0      R5, R12, R5   # 0x2c46
        ADDI             R12, R5, -1   # 0x2c48
        FSUB             R13, R5, R12, R0   # 0x2c4c
        MOVI48           R4, 1056964608   # 0x2c50
        C_FMUL           R13, R4   # 0x2c56
        FFMA_ACC_F0      R3, R10, R5   # 0x2c58
        FFMA_F0          R1, R1, R13, R3   # 0x2c5a
        ANDI             R13, R5, 1   # 0x2c5e
        SETP_NE_NPI      P2, R0, R13, 0   # 0x2c62
        C_MOV            R13, R5   # 0x2c66
        MOV_P            R13, 2, R12, R0, R0   # 0x2c68
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x2c6c
        C_MOV            R9, R5   # 0x2c70
        MOV_P            R9, 1, R13, R0, R0   # 0x2c72
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x2c76
        MOV_P            R9, 1, R12, R0, R0   # 0x2c7a
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x2c7e
        C_MOV            R12, R5   # 0x2c82
        MOV_P            R12, 1, R9, R0, R0   # 0x2c84
        ADDI             R1, R5, 1   # 0x2c88
        FSUB             R5, R1, R5, R0   # 0x2c8c
        C_MOV            R9, R12   # 0x2c90
        MOV_P            R9, 2, R1, R0, R0   # 0x2c92
        C_FMUL           R5, R4   # 0x2c96
        FFMA_F0          R5, R10, R5, R3   # 0x2c98
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2c9c
        C_MOV            R13, R12   # 0x2ca0
        MOV_P            R13, 1, R9, R0, R0   # 0x2ca2
        MOVI             R9, 0   # 0x2ca6
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x2caa
        MOV_P            R13, 1, R1, R0, R0   # 0x2cae
        MOVI             R1, 0   # 0x2cb2
        SETP_LT_F_NP     P1, R0, R1, R3   # 0x2cb6
        MOV_P            R12, 1, R13, R0, R0   # 0x2cba
        MOVI             R13, 0   # 0x2cbe
        SHRI             R1, R11, 23   # 0x2cc2
        MOVI             R3, 0   # 0x2cc6
        MOVI             R5, 24   # 0x2cca
        LD_PRED_LOCAL    2, 232   # 0x2cce
        MOV_P            R3, 1, R5, R0, R0   # 0x2cd2
        SUB              R1, R3, R1, R0   # 0x2cd6
        SHRI             R3, R12, 23   # 0x2cda
        ADD              R11, R3, R1, R0   # 0x2cde
        MOVI48           R1, 4294967170   # 0x2ce2
        C_SUB            R1, R11   # 0x2ce8
        SETP_LT_NP       P1, R0, R5, R1   # 0x2cea
        ST_PRED_LOCAL    2, 232   # 0x2cee
        MOV_P            R1, 1, R5, R0, R0   # 0x2cf2
        MOVI             R4, 1   # 0x2cf6
        SHL              R3, R4, R1, R0   # 0x2cfa
        ADDI             R3, R3, -1   # 0x2cfe
        MOVI48           R5, 1065353216   # 0x2d02
        FFMA_ACC_F0      R5, R10, R12   # 0x2d08
        MOVI48           R9, 8388607   # 0x2d0a
        C_AND            R9, R12   # 0x2d10
        MOVI48           R10, 8388608   # 0x2d12
        C_OR             R10, R9   # 0x2d18
        C_AND            R3, R10   # 0x2d1a
        C_SHR            R10, R1   # 0x2d1c
        ADDI             R1, R1, -1   # 0x2d1e
        SHL              R1, R4, R1, R0   # 0x2d22
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x2d26
        ST_PRED_LOCAL    2, 236   # 0x2d2a
        SETP_EQ_NP       P1, R0, R3, R1   # 0x2d2e
        ST_PRED_LOCAL    2, 240   # 0x2d32
        SHLI             R1, R11, 23   # 0x2d36
        C_OR             R1, R9   # 0x2d3a
        ANDI             R3, R10, 1   # 0x2d3c
        SETP_NE_NPI      P1, R0, R3, 0   # 0x2d40
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x2d44
        PAND             P1, 2, 1   # 0x2d48
        SETP_LT_F_NP     P2, R0, R13, R5   # 0x2d4a
        POR              P1, 2, 1   # 0x2d4e
        LD_PRED_LOCAL    4, 236   # 0x2d50
        PAND             P1, 2, 1   # 0x2d54
        LD_PRED_LOCAL    4, 232   # 0x2d56
        POR              P1, 2, 1   # 0x2d5a
        ADDI_P           R10, 1, R10, 1   # 0x2d5c
        MOVI             R5, 0   # 0x2d60
        LD_PRED_LOCAL    2, 232   # 0x2d64
        MOV_P            R10, 1, R5, R0, R0   # 0x2d68
        MOVI48           R3, 1065353216   # 0x2d6c
        C_ADD            R1, R3   # 0x2d72
        MOVI48           R3, 4294967169   # 0x2d74
        SETP_LT_NP       P1, R0, R3, R11   # 0x2d7a
        MOV_P            R10, 1, R1, R0, R0   # 0x2d7e
        MOVI             R1, 127   # 0x2d82
        SETP_LT_NP       P1, R0, R1, R11   # 0x2d86
        MOVI48           R3, 2139095040   # 0x2d8a
        MOV_P            R10, 1, R3, R0, R0   # 0x2d90
        SETP_EQ_NP       P1, R0, R8, R3   # 0x2d94
        MOV_P            R10, 1, R5, R0, R0   # 0x2d98
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x2d9c
        MOV_P            R10, 1, R3, R0, R0   # 0x2da0
        MOVI48           R1, 2147483648   # 0x2da4
        C_AND            R1, R7   # 0x2daa
        C_OR             R1, R10   # 0x2dac
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x2dae
        MOVI48           R3, 2147483647   # 0x2db2
        MOV_P            R1, 1, R3, R0, R0   # 0x2db8
        LD_LOCAL         R11, 20   # 0x2dbc
        C_FMUL           R11, R1   # 0x2dc0
        C_FMUL           R14, R1   # 0x2dc2
        LD_LOCAL         R3, 16   # 0x2dc4
        C_FMUL           R1, R3   # 0x2dc8
        LD_LOCAL         R10, 52   # 0x2dca
        FMUL             R3, R10, R1, R0   # 0x2dce
        LD_LOCAL         R7, 36   # 0x2dd2
        FMUL             R5, R7, R14, R0   # 0x2dd6
        FSUB             R3, R5, R3, R0   # 0x2dda
        FMUL             R5, R7, R11, R0   # 0x2dde
        C_MOV            R9, R7   # 0x2de2
        LD_LOCAL         R4, 56   # 0x2de4
        FMUL             R7, R4, R1, R0   # 0x2de8
        FSUB             R5, R7, R5, R0   # 0x2dec
        FMUL             R7, R4, R14, R0   # 0x2df0
        C_MOV            R12, R4   # 0x2df4
        FMUL             R8, R10, R11, R0   # 0x2df6
        FSUB             R7, R8, R7, R0   # 0x2dfa
        C_FMUL           R11, R2   # 0x2dfe
        C_FMUL           R14, R2   # 0x2e00
        C_FMUL           R1, R2   # 0x2e02
        FFMA_ACC_F0      R1, R7, R0   # 0x2e04
        FFMA_F0          R2, R5, R0, R14   # 0x2e06
        FFMA_F0          R0, R3, R0, R11   # 0x2e0a
        MOVI48           R3, 953267991   # 0x2e0e
        LD_LOCAL         R4, 48   # 0x2e14
        FFMA_ACC_F0      R4, R12, R3   # 0x2e18
        ST_LOCAL         R4, 24   # 0x2e1a
        LD_LOCAL         R4, 44   # 0x2e1e
        FFMA_ACC_F0      R4, R10, R3   # 0x2e22
        ST_LOCAL         R4, 28   # 0x2e24
        LD_LOCAL         R4, 12   # 0x2e28
        FFMA_F0          R3, R9, R3, R4   # 0x2e2c
        ST_LOCAL         R3, 32   # 0x2e30
        LD_LOCAL         R3, 40   # 0x2e34
        MOVI48           R4, 2139095040   # 0x2e38
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x2e3e
        MOVI48           R3, 2147483647   # 0x2e42
        MOV_P            R6, 1, R3, R0, R0   # 0x2e48
        FFMA_F0          R11, R12, R6, R0   # 0x2e4c
        FFMA_F0          R12, R10, R6, R2   # 0x2e50
        FFMA_F0          R0, R9, R6, R1   # 0x2e54
        ST_LOCAL         R0, 12   # 0x2e58
        FMUL             R0, R0, R0, R0   # 0x2e5c
        FFMA_ACC_F0      R0, R12, R12   # 0x2e60
        FFMA_ACC_F0      R0, R11, R11   # 0x2e62
        MOVI48           R9, 1266679808   # 0x2e64
        FMUL             R2, R0, R9, R0   # 0x2e6a
        MOVI48           R10, 8388608   # 0x2e6e
        SETP_LT_U_NP     P1, R0, R0, R10   # 0x2e74
        C_MOV            R3, R0   # 0x2e78
        MOV_P            R3, 1, R2, R0, R0   # 0x2e7a
        MOVI             R2, 0   # 0x2e7e
        MOVI             R1, 24   # 0x2e82
        MOV_P            R2, 1, R1, R0, R0   # 0x2e86
        SHRI             R4, R3, 23   # 0x2e8a
        SUB              R2, R4, R2, R0   # 0x2e8e
        MOVI48           R8, 8388607   # 0x2e92
        C_AND            R3, R8   # 0x2e98
        ADDI             R2, R2, -127   # 0x2e9a
        ANDI             R4, R2, 1   # 0x2e9e
        SHLI             R4, R4, 23   # 0x2ea2
        C_OR             R3, R4   # 0x2ea6
        MOVI48           R1, 1065353216   # 0x2ea8
        C_ADD            R3, R1   # 0x2eae
        RSQRT_F32        R4, R3, R0, R0   # 0x2eb0
        FMUL             R5, R3, R4, R0   # 0x2eb4
        MOVI48           R1, 1056964608   # 0x2eb8
        C_FMUL           R4, R1   # 0x2ebe
        FNEG_F0          R6, R5, R0, R0   # 0x2ec0
        FFMA_F0          R6, R6, R4, R1   # 0x2ec4
        MOVI48           R14, 1056964608   # 0x2ec8
        FFMA_ACC_F0      R5, R5, R6   # 0x2ece
        FNEG_F0          R7, R5, R0, R0   # 0x2ed0
        FFMA_ACC_F0      R3, R7, R5   # 0x2ed4
        FFMA_ACC_F0      R4, R4, R6   # 0x2ed6
        FFMA_F0          R3, R3, R4, R5   # 0x2ed8
        ANDI             R2, R2, 1022   # 0x2edc
        SHLI             R2, R2, 22   # 0x2ee0
        C_ADD            R2, R3   # 0x2ee4
        MOVI48           R5, 2139095040   # 0x2ee6
        SETP_EQ_NP       P1, R0, R0, R5   # 0x2eec
        MOV_P            R2, 1, R0, R0, R0   # 0x2ef0
        MOVI48           R1, 2147483647   # 0x2ef4
        AND              R3, R0, R1, R0   # 0x2efa
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x2efe
        MOV_P            R2, 1, R0, R0, R0   # 0x2f02
        SETP_LT_NPI      P1, R0, R0, 0   # 0x2f06
        C_MOV            R0, R2   # 0x2f0a
        MOV_P            R0, 1, R1, R0, R0   # 0x2f0c
        SETP_NE_NPI      P1, R0, R3, 0   # 0x2f10
        MOV_P            R2, 1, R0, R0, R0   # 0x2f14
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x2f18
        MOV_P            R2, 1, R1, R0, R0   # 0x2f1c
        AND              R3, R2, R1, R0   # 0x2f20
        FMUL             R0, R3, R9, R0   # 0x2f24
        SETP_LT_U_NP     P1, R0, R3, R10   # 0x2f28
        ST_PRED_LOCAL    2, 232   # 0x2f2c
        C_MOV            R4, R3   # 0x2f30
        MOV_P            R4, 1, R0, R0, R0   # 0x2f32
        AND              R0, R4, R8, R0   # 0x2f36
        MOVI48           R1, 1065353216   # 0x2f3a
        OR               R5, R0, R1, R0   # 0x2f40
        RCP_F32          R6, R5, R0, R0   # 0x2f44
        FNEG_F0          R0, R5, R0, R0   # 0x2f48
        FFMA_F0          R7, R0, R6, R1   # 0x2f4c
        FFMA_ACC_F0      R6, R6, R7   # 0x2f50
        FFMA_F0          R7, R0, R6, R1   # 0x2f52
        FFMA_ACC_F0      R6, R6, R7   # 0x2f56
        FFMA_F0          R7, R0, R6, R1   # 0x2f58
        FFMA_ACC_F0      R6, R7, R6   # 0x2f5c
        ADDI             R7, R6, -1   # 0x2f5e
        FSUB             R8, R6, R7, R0   # 0x2f62
        C_FMUL           R8, R14   # 0x2f66
        FFMA_F0          R9, R0, R6, R1   # 0x2f68
        FFMA_F0          R5, R5, R8, R9   # 0x2f6c
        ANDI             R8, R6, 1   # 0x2f70
        SETP_NE_NPI      P2, R0, R8, 0   # 0x2f74
        C_MOV            R8, R6   # 0x2f78
        MOV_P            R8, 2, R7, R0, R0   # 0x2f7a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2f7e
        C_MOV            R10, R6   # 0x2f82
        MOV_P            R10, 1, R8, R0, R0   # 0x2f84
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x2f88
        MOV_P            R10, 1, R7, R0, R0   # 0x2f8c
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x2f90
        C_MOV            R5, R6   # 0x2f94
        MOV_P            R5, 1, R10, R0, R0   # 0x2f96
        ADDI             R7, R6, 1   # 0x2f9a
        FSUB             R6, R7, R6, R0   # 0x2f9e
        C_FMUL           R6, R14   # 0x2fa2
        C_MOV            R8, R5   # 0x2fa4
        MOV_P            R8, 2, R7, R0, R0   # 0x2fa6
        FFMA_F0          R6, R0, R6, R9   # 0x2faa
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2fae
        C_MOV            R10, R5   # 0x2fb2
        MOV_P            R10, 1, R8, R0, R0   # 0x2fb4
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x2fb8
        MOV_P            R10, 1, R7, R0, R0   # 0x2fbc
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x2fc0
        MOV_P            R5, 1, R10, R0, R0   # 0x2fc4
        SHRI             R4, R4, 23   # 0x2fc8
        MOVI             R6, 0   # 0x2fcc
        MOVI             R7, 24   # 0x2fd0
        LD_PRED_LOCAL    2, 232   # 0x2fd4
        MOV_P            R6, 1, R7, R0, R0   # 0x2fd8
        SUB              R4, R6, R4, R0   # 0x2fdc
        SHRI             R6, R5, 23   # 0x2fe0
        C_ADD            R4, R6   # 0x2fe4
        MOVI48           R6, 4294967170   # 0x2fe6
        C_SUB            R6, R4   # 0x2fec
        SETP_LT_NP       P1, R0, R7, R6   # 0x2fee
        ST_PRED_LOCAL    2, 232   # 0x2ff2
        MOVI             R7, 24   # 0x2ff6
        MOV_P            R6, 1, R7, R0, R0   # 0x2ffa
        FFMA_F0          R7, R0, R5, R1   # 0x2ffe
        MOVI48           R0, 8388607   # 0x3002
        C_AND            R5, R0   # 0x3008
        ADDI             R0, R6, -1   # 0x300a
        MOVI             R9, 1   # 0x300e
        SHL              R8, R9, R0, R0   # 0x3012
        C_SHL            R9, R6   # 0x3016
        MOVI48           R0, 8388608   # 0x3018
        OR               R10, R5, R0, R0   # 0x301e
        SHR              R0, R10, R6, R0   # 0x3022
        ADDI             R6, R9, -1   # 0x3026
        C_AND            R6, R10   # 0x302a
        MOVI48           R14, 2147483647   # 0x302c
        SETP_LT_U_NP     P1, R0, R8, R6   # 0x3032
        ST_PRED_LOCAL    2, 236   # 0x3036
        SETP_EQ_NP       P1, R0, R6, R8   # 0x303a
        ST_PRED_LOCAL    2, 240   # 0x303e
        SHLI             R6, R4, 23   # 0x3042
        C_OR             R5, R6   # 0x3046
        ANDI             R6, R0, 1   # 0x3048
        SETP_NE_NPI      P1, R0, R6, 0   # 0x304c
        ST_PRED_LOCAL    2, 244   # 0x3050
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x3054
        ST_PRED_LOCAL    2, 248   # 0x3058
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x305c
        LD_PRED_LOCAL    4, 240   # 0x3060
        PAND             P1, 1, 2   # 0x3064
        LD_PRED_LOCAL    4, 244   # 0x3066
        POR              P1, 2, 1   # 0x306a
        LD_PRED_LOCAL    4, 236   # 0x306c
        PAND             P1, 2, 1   # 0x3070
        C_ADD            R5, R1   # 0x3072
        LD_PRED_LOCAL    4, 232   # 0x3074
        POR              P1, 2, 1   # 0x3078
        ADDI_P           R0, 1, R0, 1   # 0x307a
        MOVI             R1, 0   # 0x307e
        LD_PRED_LOCAL    2, 232   # 0x3082
        MOV_P            R0, 1, R1, R0, R0   # 0x3086
        MOVI48           R6, 4294967169   # 0x308a
        SETP_LT_NP       P1, R0, R6, R4   # 0x3090
        MOV_P            R0, 1, R5, R0, R0   # 0x3094
        MOVI             R5, 127   # 0x3098
        SETP_LT_NP       P1, R0, R5, R4   # 0x309c
        MOVI48           R5, 2139095040   # 0x30a0
        MOV_P            R0, 1, R5, R0, R0   # 0x30a6
        SETP_EQ_NP       P1, R0, R3, R5   # 0x30aa
        MOVI             R10, 0   # 0x30ae
        MOV_P            R0, 1, R1, R0, R0   # 0x30b2
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x30b6
        MOV_P            R0, 1, R5, R0, R0   # 0x30ba
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x30be
        MOVI48           R1, 2147483648   # 0x30c2
        C_AND            R2, R1   # 0x30c8
        C_OR             R0, R2   # 0x30ca
        MOV_P            R0, 1, R14, R0, R0   # 0x30cc
        C_FMUL           R11, R0   # 0x30d0
        C_FMUL           R12, R0   # 0x30d2
        ST_LOCAL         R12, 40   # 0x30d4
        LD_LOCAL         R1, 12   # 0x30d8
        C_FMUL           R0, R1   # 0x30dc
        ST_LOCAL         R0, 16   # 0x30de
        LD_LOCAL         R3, 132   # 0x30e2
        LD_LOCAL         R0, 128   # 0x30e6
        LD_LOCAL         R9, 112   # 0x30ea
        LD_LOCAL         R12, 100   # 0x30ee
        LD_LOCAL         R5, 60   # 0x30f2
        LD_LOCAL         R14, 64   # 0x30f6
        C_BRA            L3154   # 0x30fa
L30fc:  MOVI48           R0, 953267991   # 0x30fc
        LD_LOCAL         R1, 48   # 0x3102
        LD_LOCAL         R3, 56   # 0x3106
        FFMA_ACC_F0      R1, R3, R0   # 0x310a
        ST_LOCAL         R1, 24   # 0x310c
        LD_LOCAL         R1, 44   # 0x3110
        LD_LOCAL         R3, 52   # 0x3114
        FFMA_ACC_F0      R1, R3, R0   # 0x3118
        ST_LOCAL         R1, 28   # 0x311a
        LD_LOCAL         R1, 12   # 0x311e
        LD_LOCAL         R3, 36   # 0x3122
        FFMA_F0          R0, R3, R0, R1   # 0x3126
        ST_LOCAL         R0, 32   # 0x312a
        MOVI48           R0, 3221225472   # 0x312e
        C_FMUL           R2, R0   # 0x3134
        FFMA_ACC_F0      R11, R7, R2   # 0x3136
        LD_LOCAL         R0, 40   # 0x3138
        FFMA_ACC_F0      R0, R6, R2   # 0x313c
        ST_LOCAL         R0, 40   # 0x313e
        FFMA_ACC_F0      R4, R8, R2   # 0x3142
        ST_LOCAL         R4, 16   # 0x3144
        MOVI             R10, 0   # 0x3148
L314c:  LD_LOCAL         R3, 132   # 0x314c
        LD_LOCAL         R0, 128   # 0x3150
L3154:  LD_LOCAL         R2, 68   # 0x3154
L3158:  ST_LOCAL         R12, 100   # 0x3158
        ST_LOCAL         R9, 112   # 0x315c
        LD_LOCAL         R1, 124   # 0x3160
        C_FADD           R1, R2   # 0x3164
        ST_LOCAL         R1, 124   # 0x3166
        C_FADD           R0, R14   # 0x316a
        ST_LOCAL         R0, 128   # 0x316c
        C_FADD           R3, R5   # 0x3170
        ORI              R0, R10, 4   # 0x3172
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x3176
        MOVI48           R14, 1266679808   # 0x317a
        MOVI48           R10, 2147483647   # 0x3180
        BRA_PRED         5, L00f2   # 0x3186
        LD_LOCAL         R0, 116   # 0x318a
        C_ADDI           R0, 1   # 0x318e
        ST_LOCAL         R0, 116   # 0x3190
        SETP_NE_NPI      P1, R0, R0, 8   # 0x3194
        BRA_PRED         1, L09c4   # 0x3198
        BRA              L00f2   # 0x319c
L31a0:  SETP_LT_F_NPI    P1, R0, R2, 0   # 0x31a0
        MOVI48           R0, 1074790400   # 0x31a4
        MOVI48           R1, 1055100474   # 0x31aa
        MOV_P            R0, 1, R1, R0, R0   # 0x31b0
        LD_LOCAL         R1, 36   # 0x31b4
        FMUL             R1, R4, R1, R0   # 0x31b8
        LD_LOCAL         R3, 40   # 0x31bc
        LD_LOCAL         R5, 52   # 0x31c0
        FFMA_ACC_F0      R1, R3, R5   # 0x31c4
        LD_LOCAL         R10, 56   # 0x31c6
        C_MOV            R14, R2   # 0x31ca
        FFMA_F0          R2, R11, R10, R1   # 0x31cc
        MOVI48           R1, 3221225472   # 0x31d0
        ST_LOCAL         R14, 28   # 0x31d6
        FMUL             R1, R14, R1, R0   # 0x31da
        FFMA_F0          R14, R7, R1, R11   # 0x31de
        ST_LOCAL         R14, 72   # 0x31e2
        FFMA_F0          R14, R6, R1, R3   # 0x31e6
        ST_LOCAL         R14, 76   # 0x31ea
        FFMA_F0          R1, R8, R1, R4   # 0x31ee
        ST_LOCAL         R1, 80   # 0x31f2
        ST_LOCAL         R2, 24   # 0x31f6
        FMUL             R1, R2, R2, R0   # 0x31fa
        MOVI48           R2, 1065353216   # 0x31fe
        FSUB             R1, R2, R1, R0   # 0x3204
        C_FMUL           R1, R0   # 0x3208
        FSUB             R1, R2, R1, R0   # 0x320a
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x320e
        PXOR             P1, 1, 0   # 0x3212
        C_MOV            R0, R4   # 0x3214
        MOVI             R4, 24   # 0x3216
        BRA_PRED         5, L38d2   # 0x321a
        ST_LOCAL         R12, 100   # 0x321e
        ST_LOCAL         R9, 112   # 0x3222
        C_MOV            R9, R0   # 0x3226
        MOVI48           R0, 1266679808   # 0x3228
        FMUL             R0, R1, R0, R0   # 0x322e
        MOVI48           R3, 8388608   # 0x3232
        C_MOV            R5, R1   # 0x3238
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x323a
        C_MOV            R1, R5   # 0x323e
        MOV_P            R1, 1, R0, R0, R0   # 0x3240
        MOVI             R0, 0   # 0x3244
        MOV_P            R0, 1, R4, R0, R0   # 0x3248
        SHRI             R4, R1, 23   # 0x324c
        SUB              R0, R4, R0, R0   # 0x3250
        MOVI48           R3, 8388607   # 0x3254
        C_AND            R1, R3   # 0x325a
        ADDI             R0, R0, -127   # 0x325c
        ANDI             R4, R0, 1   # 0x3260
        SHLI             R4, R4, 23   # 0x3264
        C_OR             R1, R4   # 0x3268
        C_ADD            R1, R2   # 0x326a
        RSQRT_F32        R4, R1, R0, R0   # 0x326c
        C_MOV            R12, R6   # 0x3270
        FMUL             R6, R1, R4, R0   # 0x3272
        MOVI48           R2, 1056964608   # 0x3276
        C_FMUL           R4, R2   # 0x327c
        C_MOV            R10, R7   # 0x327e
        FNEG_F0          R7, R6, R0, R0   # 0x3280
        FFMA_F0          R7, R7, R4, R2   # 0x3284
        FFMA_ACC_F0      R6, R6, R7   # 0x3288
        C_MOV            R14, R8   # 0x328a
        FNEG_F0          R8, R6, R0, R0   # 0x328c
        FFMA_ACC_F0      R1, R8, R6   # 0x3290
        FFMA_ACC_F0      R4, R4, R7   # 0x3292
        FFMA_F0          R1, R1, R4, R6   # 0x3294
        ANDI             R0, R0, 1022   # 0x3298
        SHLI             R0, R0, 22   # 0x329c
        C_ADD            R0, R1   # 0x32a0
        MOVI48           R13, 2139095040   # 0x32a2
        SETP_EQ_NP       P1, R0, R5, R13   # 0x32a8
        MOV_P            R0, 1, R5, R0, R0   # 0x32ac
        MOVI48           R3, 2147483647   # 0x32b0
        AND              R1, R5, R3, R0   # 0x32b6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x32ba
        MOV_P            R0, 1, R5, R0, R0   # 0x32be
        ST_LOCAL         R5, 84   # 0x32c2
        SETP_LT_NPI      P1, R0, R5, 0   # 0x32c6
        C_MOV            R4, R0   # 0x32ca
        MOV_P            R4, 1, R3, R0, R0   # 0x32cc
        SETP_NE_NPI      P1, R0, R1, 0   # 0x32d0
        MOV_P            R0, 1, R4, R0, R0   # 0x32d4
        MOVI48           R5, 1065353216   # 0x32d8
        LD_LOCAL         R2, 28   # 0x32de
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x32e2
        MOVI48           R2, 1069547520   # 0x32e6
        MOVI48           R4, 1059760811   # 0x32ec
        MOV_P            R2, 1, R4, R0, R0   # 0x32f2
        POR              P2, 1, 1   # 0x32f6
        ST_PRED_LOCAL    4, 228   # 0x32f8
        SETP_LT_U_NP     P1, R0, R13, R1   # 0x32fc
        MOV_P            R0, 1, R3, R0, R0   # 0x3300
        C_FMUL           R9, R2   # 0x3304
        LD_LOCAL         R3, 40   # 0x3306
        C_FMUL           R3, R2   # 0x330a
        C_FMUL           R11, R2   # 0x330c
        LD_LOCAL         R1, 24   # 0x330e
        C_FMUL           R2, R1   # 0x3312
        C_FADD           R2, R0   # 0x3314
        FNEG_F0          R1, R2, R0, R0   # 0x3316
        MOV_P            R1, 2, R2, R0, R0   # 0x331a
        FMUL             R0, R10, R1, R0   # 0x331e
        FSUB             R4, R11, R0, R0   # 0x3322
        ST_LOCAL         R4, 16   # 0x3326
        FMUL             R0, R12, R1, R0   # 0x332a
        FSUB             R3, R3, R0, R0   # 0x332e
        C_FMUL           R1, R14   # 0x3332
        FSUB             R2, R9, R1, R0   # 0x3334
        FMUL             R1, R2, R2, R0   # 0x3338
        FFMA_ACC_F0      R1, R3, R3   # 0x333c
        FFMA_F0          R7, R4, R4, R1   # 0x333e
        MOVI48           R14, 1266679808   # 0x3342
        FMUL             R1, R7, R14, R0   # 0x3348
        MOVI48           R0, 8388608   # 0x334c
        SETP_LT_U_NP     P1, R0, R7, R0   # 0x3352
        C_MOV            R4, R7   # 0x3356
        MOV_P            R4, 1, R1, R0, R0   # 0x3358
        MOVI             R1, 0   # 0x335c
        MOVI             R0, 24   # 0x3360
        MOV_P            R1, 1, R0, R0, R0   # 0x3364
        SHRI             R8, R4, 23   # 0x3368
        SUB              R1, R8, R1, R0   # 0x336c
        MOVI48           R0, 8388607   # 0x3370
        C_AND            R4, R0   # 0x3376
        ADDI             R1, R1, -127   # 0x3378
        ANDI             R8, R1, 1   # 0x337c
        SHLI             R8, R8, 23   # 0x3380
        C_OR             R4, R8   # 0x3384
        C_ADD            R4, R5   # 0x3386
        RSQRT_F32        R8, R4, R0, R0   # 0x3388
        FMUL             R9, R4, R8, R0   # 0x338c
        MOVI48           R6, 1056964608   # 0x3390
        C_FMUL           R8, R6   # 0x3396
        MOVI48           R0, 2147483647   # 0x3398
        FNEG_F0          R10, R9, R0, R0   # 0x339e
        FFMA_F0          R10, R10, R8, R6   # 0x33a2
        FFMA_ACC_F0      R9, R9, R10   # 0x33a6
        MOVI48           R12, 8388608   # 0x33a8
        FNEG_F0          R11, R9, R0, R0   # 0x33ae
        FFMA_ACC_F0      R4, R11, R9   # 0x33b2
        FFMA_ACC_F0      R8, R8, R10   # 0x33b4
        FFMA_F0          R4, R4, R8, R9   # 0x33b6
        ANDI             R1, R1, 1022   # 0x33ba
        SHLI             R1, R1, 22   # 0x33be
        C_ADD            R4, R1   # 0x33c2
        SETP_EQ_NP       P1, R0, R7, R13   # 0x33c4
        MOV_P            R4, 1, R7, R0, R0   # 0x33c8
        AND              R1, R7, R0, R0   # 0x33cc
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x33d0
        MOV_P            R4, 1, R7, R0, R0   # 0x33d4
        SETP_LT_NPI      P1, R0, R7, 0   # 0x33d8
        C_MOV            R7, R4   # 0x33dc
        MOV_P            R7, 1, R0, R0, R0   # 0x33de
        SETP_NE_NPI      P1, R0, R1, 0   # 0x33e2
        MOV_P            R4, 1, R7, R0, R0   # 0x33e6
        SETP_LT_U_NP     P1, R0, R13, R1   # 0x33ea
        MOV_P            R4, 1, R0, R0, R0   # 0x33ee
        AND              R7, R4, R0, R0   # 0x33f2
        MOVI48           R0, 8388607   # 0x33f6
        FMUL             R1, R7, R14, R0   # 0x33fc
        SETP_LT_U_NP     P1, R0, R7, R12   # 0x3400
        ST_PRED_LOCAL    2, 236   # 0x3404
        C_MOV            R9, R7   # 0x3408
        MOV_P            R9, 1, R1, R0, R0   # 0x340a
        AND              R1, R9, R0, R0   # 0x340e
        C_OR             R1, R5   # 0x3412
        RCP_F32          R10, R1, R0, R0   # 0x3414
        FNEG_F0          R8, R1, R0, R0   # 0x3418
        FFMA_F0          R11, R8, R10, R5   # 0x341c
        FFMA_ACC_F0      R10, R10, R11   # 0x3420
        FFMA_F0          R11, R8, R10, R5   # 0x3422
        FFMA_ACC_F0      R10, R10, R11   # 0x3426
        FFMA_F0          R11, R8, R10, R5   # 0x3428
        FFMA_F0          R11, R11, R10, R10   # 0x342c
        ADDI             R10, R11, -1   # 0x3430
        FSUB             R12, R11, R10, R0   # 0x3434
        MOVI48           R0, 1056964608   # 0x3438
        C_FMUL           R12, R0   # 0x343e
        MOVI             R6, 0   # 0x3440
        FFMA_F0          R13, R8, R11, R5   # 0x3444
        FFMA_F0          R1, R1, R12, R13   # 0x3448
        ANDI             R12, R11, 1   # 0x344c
        SETP_NE_NPI      P1, R0, R12, 0   # 0x3450
        C_MOV            R12, R11   # 0x3454
        MOV_P            R12, 1, R10, R0, R0   # 0x3456
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x345a
        C_MOV            R14, R11   # 0x345e
        MOV_P            R14, 2, R12, R0, R0   # 0x3460
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x3464
        MOV_P            R14, 2, R10, R0, R0   # 0x3468
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x346c
        C_MOV            R10, R11   # 0x3470
        MOV_P            R10, 2, R14, R0, R0   # 0x3472
        ADDI             R1, R11, 1   # 0x3476
        FSUB             R11, R1, R11, R0   # 0x347a
        C_MOV            R12, R10   # 0x347e
        MOV_P            R12, 1, R1, R0, R0   # 0x3480
        C_FMUL           R11, R0   # 0x3484
        FFMA_F0          R11, R8, R11, R13   # 0x3486
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x348a
        C_MOV            R14, R10   # 0x348e
        MOV_P            R14, 1, R12, R0, R0   # 0x3490
        SETP_LT_F_NP     P1, R0, R6, R11   # 0x3494
        MOV_P            R14, 1, R1, R0, R0   # 0x3498
        SETP_LT_F_NP     P1, R0, R6, R13   # 0x349c
        MOV_P            R10, 1, R14, R0, R0   # 0x34a0
        SHRI             R1, R9, 23   # 0x34a4
        MOVI             R9, 0   # 0x34a8
        MOVI             R12, 24   # 0x34ac
        LD_PRED_LOCAL    2, 236   # 0x34b0
        MOV_P            R9, 1, R12, R0, R0   # 0x34b4
        SUB              R1, R9, R1, R0   # 0x34b8
        SHRI             R9, R10, 23   # 0x34bc
        ADD              R11, R9, R1, R0   # 0x34c0
        MOVI48           R1, 4294967170   # 0x34c4
        C_SUB            R1, R11   # 0x34ca
        SETP_LT_NP       P1, R0, R12, R1   # 0x34cc
        ST_PRED_LOCAL    2, 236   # 0x34d0
        MOVI             R9, 24   # 0x34d4
        MOV_P            R1, 1, R9, R0, R0   # 0x34d8
        ADDI             R9, R1, -1   # 0x34dc
        MOVI             R13, 1   # 0x34e0
        SHL              R12, R13, R9, R0   # 0x34e4
        C_SHL            R13, R1   # 0x34e8
        MOVI48           R0, 8388607   # 0x34ea
        AND              R14, R10, R0, R0   # 0x34f0
        MOVI48           R0, 8388608   # 0x34f4
        OR               R5, R14, R0, R0   # 0x34fa
        SHR              R9, R5, R1, R0   # 0x34fe
        ADDI             R1, R13, -1   # 0x3502
        MOVI48           R13, 1056964608   # 0x3506
        C_AND            R1, R5   # 0x350c
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x350e
        ST_PRED_LOCAL    2, 240   # 0x3512
        SETP_EQ_NP       P1, R0, R1, R12   # 0x3516
        ST_PRED_LOCAL    2, 244   # 0x351a
        SHLI             R1, R11, 23   # 0x351e
        C_OR             R1, R14   # 0x3522
        MOVI48           R14, 1065353216   # 0x3524
        FFMA_F0          R5, R8, R10, R14   # 0x352a
        MOVI48           R10, 2147483647   # 0x352e
        ANDI             R8, R9, 1   # 0x3534
        SETP_NE_NPI      P1, R0, R8, 0   # 0x3538
        ST_PRED_LOCAL    2, 248   # 0x353c
        SETP_LT_F_NP     P1, R0, R6, R5   # 0x3540
        ST_PRED_LOCAL    2, 252   # 0x3544
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3548
        LD_PRED_LOCAL    4, 244   # 0x354c
        PAND             P1, 1, 2   # 0x3550
        LD_PRED_LOCAL    4, 248   # 0x3552
        POR              P1, 2, 1   # 0x3556
        LD_PRED_LOCAL    4, 240   # 0x3558
        PAND             P1, 2, 1   # 0x355c
        C_ADD            R1, R14   # 0x355e
        LD_PRED_LOCAL    4, 236   # 0x3560
        POR              P1, 2, 1   # 0x3564
        ADDI_P           R9, 1, R9, 1   # 0x3566
        LD_PRED_LOCAL    2, 236   # 0x356a
        MOV_P            R9, 1, R6, R0, R0   # 0x356e
        MOVI48           R5, 4294967169   # 0x3572
        SETP_LT_NP       P1, R0, R5, R11   # 0x3578
        MOV_P            R9, 1, R1, R0, R0   # 0x357c
        MOVI             R1, 127   # 0x3580
        SETP_LT_NP       P1, R0, R1, R11   # 0x3584
        MOVI48           R5, 2139095040   # 0x3588
        MOV_P            R9, 1, R5, R0, R0   # 0x358e
        SETP_EQ_NP       P1, R0, R7, R5   # 0x3592
        MOV_P            R9, 1, R6, R0, R0   # 0x3596
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x359a
        MOV_P            R9, 1, R5, R0, R0   # 0x359e
        SETP_LT_U_NP     P1, R0, R5, R7   # 0x35a2
        MOVI48           R0, 2147483648   # 0x35a6
        AND              R1, R4, R0, R0   # 0x35ac
        OR               R4, R9, R1, R0   # 0x35b0
        MOV_P            R4, 1, R10, R0, R0   # 0x35b4
        C_FMUL           R3, R4   # 0x35b8
        C_FMUL           R2, R4   # 0x35ba
        ST_LOCAL         R2, 40   # 0x35bc
        LD_LOCAL         R0, 120   # 0x35c0
        FMUL             R1, R0, R2, R0   # 0x35c4
        ST_LOCAL         R3, 20   # 0x35c8
        LD_LOCAL         R0, 104   # 0x35cc
        FFMA_ACC_F0      R1, R3, R0   # 0x35d0
        LD_LOCAL         R0, 16   # 0x35d2
        C_FMUL           R4, R0   # 0x35d6
        LD_LOCAL         R0, 108   # 0x35d8
        FFMA_ACC_F0      R1, R4, R0   # 0x35dc
        LD_LOCAL         R0, 24   # 0x35de
        FNEG_F0          R3, R0, R0, R0   # 0x35e2
        LD_PRED_LOCAL    2, 232   # 0x35e6
        MOV_P            R1, 1, R3, R0, R0   # 0x35ea
        LD_LOCAL         R5, 164   # 0x35ee
        SHLI             R3, R5, 13   # 0x35f2
        C_XOR            R3, R5   # 0x35f6
        SHRI             R5, R3, 17   # 0x35f8
        C_XOR            R3, R5   # 0x35fc
        SHLI             R5, R3, 5   # 0x35fe
        C_XOR            R3, R5   # 0x3602
        ST_LOCAL         R3, 164   # 0x3604
        SHRI             R3, R3, 8   # 0x3608
        CVT_F32_U32      R5, R3, R0, R0   # 0x360c
        MOVI48           R3, 864026624   # 0x3610
        C_FMUL           R5, R3   # 0x3616
        FSUB             R1, R14, R1, R0   # 0x3618
        FMUL             R3, R1, R1, R0   # 0x361c
        MOVI48           R6, 1064682127   # 0x3620
        FMUL             R6, R3, R6, R0   # 0x3626
        C_FMUL           R3, R6   # 0x362a
        C_FMUL           R3, R1   # 0x362c
        MOVI48           R1, 1025758986   # 0x362e
        C_FADD           R3, R1   # 0x3634
        FMUL             R6, R3, R13, R0   # 0x3636
        MOVI48           R1, 1048576000   # 0x363a
        C_FADD           R6, R1   # 0x3640
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x3642
        PXOR             P1, 1, 0   # 0x3646
        BRA_PRED         1, L392c   # 0x3648
        MOVI48           R0, 953267991   # 0x364c
        LD_LOCAL         R1, 48   # 0x3652
        LD_LOCAL         R2, 56   # 0x3656
        FFMA_ACC_F0      R1, R2, R0   # 0x365a
        ST_LOCAL         R1, 24   # 0x365c
        LD_LOCAL         R1, 44   # 0x3660
        LD_LOCAL         R2, 52   # 0x3664
        FFMA_ACC_F0      R1, R2, R0   # 0x3668
        ST_LOCAL         R1, 28   # 0x366a
        LD_LOCAL         R1, 12   # 0x366e
        LD_LOCAL         R2, 36   # 0x3672
        FFMA_F0          R0, R2, R0, R1   # 0x3676
        ST_LOCAL         R0, 32   # 0x367a
        FABS_F0          R1, R6, R0, R0   # 0x367e
        MOVI48           R8, 1266679808   # 0x3682
        C_FMUL           R1, R8   # 0x3688
        MOVI48           R5, 8388607   # 0x368a
        AND              R0, R6, R10, R0   # 0x3690
        MOVI48           R2, 8388608   # 0x3694
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x369a
        ST_PRED_LOCAL    2, 232   # 0x369e
        MOVI48           R11, 8388608   # 0x36a2
        C_MOV            R4, R0   # 0x36a8
        MOV_P            R4, 1, R1, R0, R0   # 0x36aa
        AND              R1, R4, R5, R0   # 0x36ae
        MOVI48           R12, 8388607   # 0x36b2
        OR               R5, R1, R14, R0   # 0x36b8
        RCP_F32          R1, R5, R0, R0   # 0x36bc
        FNEG_F0          R2, R5, R0, R0   # 0x36c0
        FFMA_F0          R7, R2, R1, R14   # 0x36c4
        FFMA_ACC_F0      R1, R1, R7   # 0x36c8
        FABS_F0          R7, R3, R0, R0   # 0x36ca
        C_FMUL           R7, R8   # 0x36ce
        FFMA_F0          R8, R2, R1, R14   # 0x36d0
        FFMA_F0          R9, R1, R8, R1   # 0x36d4
        AND              R1, R3, R10, R0   # 0x36d8
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x36dc
        ST_PRED_LOCAL    2, 236   # 0x36e0
        C_MOV            R8, R1   # 0x36e4
        MOV_P            R8, 1, R7, R0, R0   # 0x36e6
        AND              R7, R8, R12, R0   # 0x36ea
        C_OR             R7, R14   # 0x36ee
        FMUL             R10, R7, R9, R0   # 0x36f0
        FFMA_F0          R11, R2, R10, R7   # 0x36f4
        FFMA_ACC_F0      R10, R11, R9   # 0x36f8
        ADDI             R9, R10, -1   # 0x36fa
        FSUB             R11, R10, R9, R0   # 0x36fe
        C_FMUL           R11, R13   # 0x3702
        FFMA_F0          R12, R2, R10, R7   # 0x3704
        FFMA_F0          R5, R5, R11, R12   # 0x3708
        ANDI             R11, R10, 1   # 0x370c
        SETP_NE_NPI      P2, R0, R11, 0   # 0x3710
        C_MOV            R11, R10   # 0x3714
        MOV_P            R11, 2, R9, R0, R0   # 0x3716
        MOVI48           R14, 1056964608   # 0x371a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x3720
        C_MOV            R13, R10   # 0x3724
        MOV_P            R13, 1, R11, R0, R0   # 0x3726
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x372a
        MOV_P            R13, 1, R9, R0, R0   # 0x372e
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x3732
        C_MOV            R9, R10   # 0x3736
        MOV_P            R9, 1, R13, R0, R0   # 0x3738
        ADDI             R5, R10, 1   # 0x373c
        FSUB             R10, R5, R10, R0   # 0x3740
        C_FMUL           R10, R14   # 0x3744
        C_MOV            R11, R9   # 0x3746
        MOV_P            R11, 2, R5, R0, R0   # 0x3748
        FFMA_F0          R10, R2, R10, R12   # 0x374c
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x3750
        C_MOV            R13, R9   # 0x3754
        MOV_P            R13, 1, R11, R0, R0   # 0x3756
        MOVI             R14, 0   # 0x375a
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x375e
        MOV_P            R13, 1, R5, R0, R0   # 0x3762
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x3766
        MOV_P            R9, 1, R13, R0, R0   # 0x376a
        SHRI             R4, R4, 23   # 0x376e
        MOVI             R5, 0   # 0x3772
        MOVI             R10, 24   # 0x3776
        LD_PRED_LOCAL    2, 232   # 0x377a
        MOV_P            R5, 1, R10, R0, R0   # 0x377e
        SUB              R4, R5, R4, R0   # 0x3782
        SHRI             R5, R8, 23   # 0x3786
        MOVI             R8, 0   # 0x378a
        LD_PRED_LOCAL    2, 236   # 0x378e
        MOV_P            R8, 1, R10, R0, R0   # 0x3792
        C_SUB            R5, R8   # 0x3796
        C_ADD            R4, R5   # 0x3798
        SHRI             R5, R9, 23   # 0x379a
        C_ADD            R4, R5   # 0x379e
        MOVI             R11, 1   # 0x37a0
        SUB              R5, R11, R4, R0   # 0x37a4
        SETP_LT_NP       P1, R0, R10, R5   # 0x37a8
        ST_PRED_LOCAL    2, 232   # 0x37ac
        MOV_P            R5, 1, R10, R0, R0   # 0x37b0
        FFMA_ACC_F0      R7, R2, R9   # 0x37b4
        MOVI48           R2, 8388607   # 0x37b6
        AND              R8, R9, R2, R0   # 0x37bc
        ADDI             R2, R5, -1   # 0x37c0
        SHL              R2, R11, R2, R0   # 0x37c4
        SHL              R9, R11, R5, R0   # 0x37c8
        ADDI             R9, R9, -1   # 0x37cc
        MOVI48           R10, 8388608   # 0x37d0
        C_OR             R10, R8   # 0x37d6
        C_AND            R9, R10   # 0x37d8
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x37da
        ST_PRED_LOCAL    2, 236   # 0x37de
        SETP_EQ_NP       P1, R0, R9, R2   # 0x37e2
        ST_PRED_LOCAL    2, 240   # 0x37e6
        SHR              R2, R10, R5, R0   # 0x37ea
        MOVI48           R9, 2147483647   # 0x37ee
        ANDI             R5, R2, 1   # 0x37f4
        SETP_NE_NPI      P1, R0, R5, 0   # 0x37f8
        ST_PRED_LOCAL    2, 244   # 0x37fc
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x3800
        ST_PRED_LOCAL    2, 248   # 0x3804
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x3808
        LD_PRED_LOCAL    4, 240   # 0x380c
        PAND             P1, 1, 2   # 0x3810
        LD_PRED_LOCAL    4, 244   # 0x3812
        POR              P1, 2, 1   # 0x3816
        LD_PRED_LOCAL    4, 236   # 0x3818
        PAND             P1, 2, 1   # 0x381c
        ADDI             R4, R4, -127   # 0x381e
        SHLI             R5, R4, 23   # 0x3822
        C_OR             R5, R8   # 0x3826
        LD_PRED_LOCAL    4, 232   # 0x3828
        POR              P1, 2, 1   # 0x382c
        MOVI48           R7, 1065353216   # 0x382e
        C_ADD            R5, R7   # 0x3834
        ADDI_P           R2, 1, R2, 1   # 0x3836
        LD_PRED_LOCAL    2, 232   # 0x383a
        MOV_P            R2, 1, R14, R0, R0   # 0x383e
        MOVI48           R7, 4294967169   # 0x3842
        SETP_LT_NP       P1, R0, R7, R4   # 0x3848
        MOV_P            R2, 1, R5, R0, R0   # 0x384c
        MOVI             R5, 127   # 0x3850
        SETP_LT_NP       P1, R0, R5, R4   # 0x3854
        MOVI48           R5, 2139095040   # 0x3858
        MOV_P            R2, 1, R5, R0, R0   # 0x385e
        SETP_EQ_NP       P1, R0, R0, R5   # 0x3862
        MOV_P            R2, 1, R14, R0, R0   # 0x3866
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x386a
        MOV_P            R2, 2, R14, R0, R0   # 0x386e
        C_XOR            R3, R6   # 0x3872
        MOVI48           R4, 2147483648   # 0x3874
        C_AND            R3, R4   # 0x387a
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x387c
        MOV_P            R2, 2, R5, R0, R0   # 0x3880
        SETP_EQ_NP       P2, R0, R1, R5   # 0x3884
        MOV_P            R2, 2, R5, R0, R0   # 0x3888
        OR               R6, R2, R3, R0   # 0x388c
        C_MOV            R2, R6   # 0x3890
        MOV_P            R2, 1, R9, R0, R0   # 0x3892
        MOV_P            R6, 2, R2, R0, R0   # 0x3896
        OR               R2, R1, R0, R0   # 0x389a
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x389e
        ST_PRED_LOCAL    2, 232   # 0x38a2
        SETP_LT_U_NP     P2, R0, R5, R0   # 0x38a6
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x38aa
        MOV_P            R6, 1, R9, R0, R0   # 0x38ae
        MOV_P            R6, 2, R9, R0, R0   # 0x38b2
        LD_PRED_LOCAL    2, 232   # 0x38b6
        MOV_P            R6, 1, R9, R0, R0   # 0x38ba
        MOVI             R13, 0   # 0x38be
        LD_LOCAL         R11, 72   # 0x38c2
        LD_LOCAL         R7, 76   # 0x38c6
        LD_LOCAL         R8, 80   # 0x38ca
        BRA              L3bbc   # 0x38ce
L38d2:  MOVI48           R0, 953267991   # 0x38d2
        C_MOV            R2, R1   # 0x38d8
        LD_LOCAL         R1, 48   # 0x38da
        FFMA_ACC_F0      R1, R10, R0   # 0x38de
        ST_LOCAL         R1, 24   # 0x38e0
        LD_LOCAL         R1, 44   # 0x38e4
        FFMA_ACC_F0      R1, R5, R0   # 0x38e8
        ST_LOCAL         R1, 28   # 0x38ea
        LD_LOCAL         R1, 12   # 0x38ee
        LD_LOCAL         R3, 36   # 0x38f2
        FFMA_F0          R0, R3, R0, R1   # 0x38f6
        C_MOV            R1, R2   # 0x38fa
        ST_LOCAL         R0, 32   # 0x38fc
        MOVI             R10, 4   # 0x3900
        LD_LOCAL         R3, 132   # 0x3904
        LD_LOCAL         R5, 60   # 0x3908
        LD_LOCAL         R14, 64   # 0x390c
        LD_LOCAL         R2, 68   # 0x3910
        LD_LOCAL         R11, 72   # 0x3914
        LD_LOCAL         R7, 76   # 0x3918
        LD_LOCAL         R8, 80   # 0x391c
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x3920
        BRA_PRED         5, L3c02   # 0x3924
        BRA              L3c06   # 0x3928
L392c:  MOVI48           R1, 3100751639   # 0x392c
        LD_LOCAL         R5, 48   # 0x3932
        LD_LOCAL         R7, 56   # 0x3936
        FFMA_ACC_F0      R5, R7, R1   # 0x393a
        ST_LOCAL         R5, 24   # 0x393c
        LD_LOCAL         R5, 44   # 0x3940
        LD_LOCAL         R7, 52   # 0x3944
        FFMA_ACC_F0      R5, R7, R1   # 0x3948
        ST_LOCAL         R5, 28   # 0x394a
        LD_LOCAL         R5, 12   # 0x394e
        LD_LOCAL         R7, 36   # 0x3952
        FFMA_F0          R1, R7, R1, R5   # 0x3956
        ST_LOCAL         R1, 32   # 0x395a
        FSUB             R1, R14, R6, R0   # 0x395e
        ST_LOCAL         R1, 12   # 0x3962
        FABS_F0          R6, R1, R0, R0   # 0x3966
        MOVI48           R0, 1266679808   # 0x396a
        C_FMUL           R6, R0   # 0x3970
        C_AND            R1, R10   # 0x3972
        MOVI48           R2, 8388608   # 0x3974
        SETP_LT_U_NP     P1, R0, R1, R2   # 0x397a
        ST_PRED_LOCAL    2, 232   # 0x397e
        MOVI48           R5, 8388608   # 0x3982
        C_MOV            R8, R1   # 0x3988
        MOV_P            R8, 1, R6, R0, R0   # 0x398a
        MOVI48           R2, 8388607   # 0x398e
        AND              R6, R8, R2, R0   # 0x3994
        OR               R11, R6, R14, R0   # 0x3998
        RCP_F32          R6, R11, R0, R0   # 0x399c
        FNEG_F0          R7, R11, R0, R0   # 0x39a0
        FFMA_F0          R9, R7, R6, R14   # 0x39a4
        FFMA_F0          R9, R6, R9, R6   # 0x39a8
        FSUB             R6, R14, R3, R0   # 0x39ac
        FABS_F0          R12, R6, R0, R0   # 0x39b0
        C_FMUL           R12, R0   # 0x39b4
        FFMA_F0          R3, R7, R9, R14   # 0x39b6
        MOVI48           R0, 1056964608   # 0x39ba
        FFMA_F0          R13, R9, R3, R9   # 0x39c0
        AND              R3, R6, R10, R0   # 0x39c4
        SETP_LT_U_NP     P1, R0, R3, R5   # 0x39c8
        ST_PRED_LOCAL    2, 236   # 0x39cc
        C_MOV            R10, R3   # 0x39d0
        MOV_P            R10, 1, R12, R0, R0   # 0x39d2
        AND              R9, R10, R2, R0   # 0x39d6
        C_OR             R9, R14   # 0x39da
        FMUL             R12, R9, R13, R0   # 0x39dc
        FFMA_F0          R14, R7, R12, R9   # 0x39e0
        FFMA_ACC_F0      R12, R14, R13   # 0x39e4
        ADDI             R13, R12, -1   # 0x39e6
        FSUB             R14, R12, R13, R0   # 0x39ea
        C_FMUL           R14, R0   # 0x39ee
        MOVI48           R2, 1056964608   # 0x39f0
        FFMA_F0          R0, R7, R12, R9   # 0x39f6
        FFMA_F0          R11, R11, R14, R0   # 0x39fa
        ANDI             R14, R12, 1   # 0x39fe
        SETP_NE_NPI      P2, R0, R14, 0   # 0x3a02
        C_MOV            R14, R12   # 0x3a06
        MOV_P            R14, 2, R13, R0, R0   # 0x3a08
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x3a0c
        C_MOV            R5, R12   # 0x3a10
        MOV_P            R5, 1, R14, R0, R0   # 0x3a12
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x3a16
        MOV_P            R5, 1, R13, R0, R0   # 0x3a1a
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3a1e
        C_MOV            R11, R12   # 0x3a22
        MOV_P            R11, 1, R5, R0, R0   # 0x3a24
        ADDI             R5, R12, 1   # 0x3a28
        FSUB             R12, R5, R12, R0   # 0x3a2c
        C_FMUL           R12, R2   # 0x3a30
        C_MOV            R13, R11   # 0x3a32
        MOV_P            R13, 2, R5, R0, R0   # 0x3a34
        FFMA_F0          R12, R7, R12, R0   # 0x3a38
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x3a3c
        C_MOV            R14, R11   # 0x3a40
        MOV_P            R14, 1, R13, R0, R0   # 0x3a42
        MOVI             R13, 0   # 0x3a46
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x3a4a
        MOV_P            R14, 1, R5, R0, R0   # 0x3a4e
        SETP_LT_F_NP     P1, R0, R13, R0   # 0x3a52
        MOV_P            R11, 1, R14, R0, R0   # 0x3a56
        SHRI             R0, R8, 23   # 0x3a5a
        MOVI             R5, 0   # 0x3a5e
        MOVI             R12, 24   # 0x3a62
        LD_PRED_LOCAL    2, 232   # 0x3a66
        MOV_P            R5, 1, R12, R0, R0   # 0x3a6a
        SUB              R0, R5, R0, R0   # 0x3a6e
        SHRI             R5, R10, 23   # 0x3a72
        MOVI             R8, 0   # 0x3a76
        LD_PRED_LOCAL    2, 236   # 0x3a7a
        MOV_P            R8, 1, R12, R0, R0   # 0x3a7e
        C_SUB            R5, R8   # 0x3a82
        C_ADD            R0, R5   # 0x3a84
        SHRI             R5, R11, 23   # 0x3a86
        C_ADD            R0, R5   # 0x3a8a
        MOVI             R2, 1   # 0x3a8c
        SUB              R5, R2, R0, R0   # 0x3a90
        SETP_LT_NP       P1, R0, R12, R5   # 0x3a94
        ST_PRED_LOCAL    2, 232   # 0x3a98
        MOV_P            R5, 1, R12, R0, R0   # 0x3a9c
        FFMA_F0          R8, R7, R11, R9   # 0x3aa0
        MOVI48           R7, 8388607   # 0x3aa4
        AND              R9, R11, R7, R0   # 0x3aaa
        ADDI             R7, R5, -1   # 0x3aae
        SHL              R7, R2, R7, R0   # 0x3ab2
        SHL              R10, R2, R5, R0   # 0x3ab6
        ADDI             R10, R10, -1   # 0x3aba
        MOVI48           R2, 8388608   # 0x3abe
        OR               R11, R9, R2, R0   # 0x3ac4
        C_AND            R10, R11   # 0x3ac8
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x3aca
        ST_PRED_LOCAL    2, 236   # 0x3ace
        SETP_EQ_NP       P1, R0, R10, R7   # 0x3ad2
        ST_PRED_LOCAL    2, 240   # 0x3ad6
        MOVI48           R10, 2147483647   # 0x3ada
        SHR              R7, R11, R5, R0   # 0x3ae0
        ANDI             R5, R7, 1   # 0x3ae4
        SETP_NE_NPI      P1, R0, R5, 0   # 0x3ae8
        ST_PRED_LOCAL    2, 244   # 0x3aec
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x3af0
        ST_PRED_LOCAL    2, 248   # 0x3af4
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x3af8
        LD_PRED_LOCAL    4, 240   # 0x3afc
        PAND             P1, 1, 2   # 0x3b00
        LD_PRED_LOCAL    4, 244   # 0x3b02
        POR              P1, 2, 1   # 0x3b06
        LD_PRED_LOCAL    4, 236   # 0x3b08
        PAND             P1, 2, 1   # 0x3b0c
        ADDI             R0, R0, -127   # 0x3b0e
        SHLI             R5, R0, 23   # 0x3b12
        C_OR             R5, R9   # 0x3b16
        LD_PRED_LOCAL    4, 232   # 0x3b18
        POR              P1, 2, 1   # 0x3b1c
        MOVI48           R2, 1065353216   # 0x3b1e
        C_ADD            R5, R2   # 0x3b24
        ADDI_P           R7, 1, R7, 1   # 0x3b26
        LD_PRED_LOCAL    2, 232   # 0x3b2a
        MOV_P            R7, 1, R13, R0, R0   # 0x3b2e
        MOVI48           R2, 4294967169   # 0x3b32
        SETP_LT_NP       P1, R0, R2, R0   # 0x3b38
        MOV_P            R7, 1, R5, R0, R0   # 0x3b3c
        MOVI             R2, 127   # 0x3b40
        SETP_LT_NP       P1, R0, R2, R0   # 0x3b44
        MOVI48           R8, 2139095040   # 0x3b48
        MOV_P            R7, 1, R8, R0, R0   # 0x3b4e
        SETP_EQ_NP       P1, R0, R1, R8   # 0x3b52
        MOV_P            R7, 1, R13, R0, R0   # 0x3b56
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x3b5a
        MOV_P            R7, 2, R13, R0, R0   # 0x3b5e
        LD_LOCAL         R0, 12   # 0x3b62
        C_XOR            R0, R6   # 0x3b66
        MOVI48           R2, 2147483648   # 0x3b68
        C_AND            R0, R2   # 0x3b6e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x3b70
        MOV_P            R7, 2, R8, R0, R0   # 0x3b74
        SETP_EQ_NP       P2, R0, R3, R8   # 0x3b78
        MOV_P            R7, 2, R8, R0, R0   # 0x3b7c
        OR               R6, R7, R0, R0   # 0x3b80
        C_MOV            R0, R6   # 0x3b84
        MOV_P            R0, 1, R10, R0, R0   # 0x3b86
        MOV_P            R6, 2, R0, R0, R0   # 0x3b8a
        OR               R0, R3, R1, R0   # 0x3b8e
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x3b92
        ST_PRED_LOCAL    2, 232   # 0x3b96
        SETP_LT_U_NP     P2, R0, R8, R1   # 0x3b9a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x3b9e
        MOV_P            R6, 1, R10, R0, R0   # 0x3ba2
        MOV_P            R6, 2, R10, R0, R0   # 0x3ba6
        LD_PRED_LOCAL    2, 232   # 0x3baa
        MOV_P            R6, 1, R10, R0, R0   # 0x3bae
        LD_LOCAL         R8, 40   # 0x3bb2
        LD_LOCAL         R7, 20   # 0x3bb6
        C_MOV            R11, R4   # 0x3bba
L3bbc:  LD_LOCAL         R0, 160   # 0x3bbc
        C_FMUL           R0, R6   # 0x3bc0
        ST_LOCAL         R0, 160   # 0x3bc2
        LD_LOCAL         R0, 156   # 0x3bc6
        C_FMUL           R0, R6   # 0x3bca
        ST_LOCAL         R0, 156   # 0x3bcc
        LD_LOCAL         R0, 152   # 0x3bd0
        C_FMUL           R0, R6   # 0x3bd4
        ST_LOCAL         R0, 152   # 0x3bd6
        MOVI             R10, 0   # 0x3bda
        LD_LOCAL         R3, 132   # 0x3bde
        LD_LOCAL         R9, 112   # 0x3be2
        LD_LOCAL         R12, 100   # 0x3be6
        LD_LOCAL         R5, 60   # 0x3bea
        LD_LOCAL         R14, 64   # 0x3bee
        LD_LOCAL         R2, 68   # 0x3bf2
        LD_LOCAL         R1, 84   # 0x3bf6
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x3bfa
        BRA_PRED         1, L3c06   # 0x3bfe
L3c02:  MOVI             R10, 0   # 0x3c02
L3c06:  ST_LOCAL         R8, 16   # 0x3c06
        ST_LOCAL         R7, 40   # 0x3c0a
        BRA              L26b0   # 0x3c0e
L3c12:  LD_LOCAL         R0, 228   # 0x3c12
        SETP_LT_NPI      P1, R0, R0, 2   # 0x3c16
        BRA_PRED         1, L7854   # 0x3c1a
        LD_LOCAL         R2, 232   # 0x3c1e
        SRAI             R0, R2, 5   # 0x3c22
        ST_LOCAL         R0, 224   # 0x3c26
        MOVI             R12, 1   # 0x3c2a
        LD_LOCAL         R0, 204   # 0x3c2e
        C_SRAI           R0, 5   # 0x3c32
        ST_LOCAL         R0, 204   # 0x3c34
        LD_LOCAL         R1, 212   # 0x3c38
        SRAI             R0, R1, 31   # 0x3c3c
        SHRI             R0, R0, 30   # 0x3c40
        C_ADD            R0, R1   # 0x3c44
        CVT_F32_S32      R1, R1, R0, R0   # 0x3c46
        ST_LOCAL         R1, 176   # 0x3c4a
        SRAI             R1, R7, 31   # 0x3c4e
        SHRI             R1, R1, 29   # 0x3c52
        ADD              R3, R7, R1, R0   # 0x3c56
        CVT_F32_S32      R1, R7, R0, R0   # 0x3c5a
        ST_LOCAL         R1, 180   # 0x3c5e
        ANDI             R1, R2, 7   # 0x3c62
        ST_LOCAL         R1, 212   # 0x3c66
        SHRI             R1, R2, 3   # 0x3c6a
        C_ANDI           R1, 3   # 0x3c6e
        ST_LOCAL         R1, 216   # 0x3c70
        C_SRAI           R3, 3   # 0x3c74
        C_SRAI           R0, 2   # 0x3c76
        ST_LOCAL         R3, 208   # 0x3c78
        C_MUL_LO         R0, R3   # 0x3c7c
        ST_LOCAL         R0, 192   # 0x3c7e
        MOVI48           R4, 2147483647   # 0x3c82
        MOVI48           R10, 8388607   # 0x3c88
        MOVI             R0, 1   # 0x3c8e
        ST_LOCAL         R0, 220   # 0x3c92
        LD_LOCAL         R2, 92   # 0x3c96
        C_BRA            L3cbc   # 0x3c9a
L3c9c:  LD_LOCAL         R2, 92   # 0x3c9c
        LD_LOCAL         R0, 44   # 0x3ca0
        C_ADD            R2, R0   # 0x3ca4
        LD_LOCAL         R1, 220   # 0x3ca6
        C_ADDI           R1, 1   # 0x3caa
        LD_LOCAL         R0, 228   # 0x3cac
        ST_LOCAL         R1, 220   # 0x3cb0
        SETP_NE_NP       P1, R0, R1, R0   # 0x3cb4
        BRA_PRED         5, L7858   # 0x3cb8
L3cbc:  ST_LOCAL         R2, 92   # 0x3cbc
        LD_LOCAL         R0, 224   # 0x3cc0
        LD_LOCAL         R1, 192   # 0x3cc4
        SETP_LE_NP       P1, R0, R1, R0   # 0x3cc8
        MOVI             R0, 0   # 0x3ccc
        ST_LOCAL         R0, 44   # 0x3cd0
        BRA_PRED         1, L3c9c   # 0x3cd4
        MOVI             R0, 6271   # 0x3cd8
        LD_LOCAL         R1, 220   # 0x3cdc
        C_MUL_LO         R0, R1   # 0x3ce0
        C_ADDI           R0, 1   # 0x3ce2
        ST_LOCAL         R0, 200   # 0x3ce4
        LD_LOCAL         R9, 224   # 0x3ce8
        MOVI             R0, 0   # 0x3cec
        ST_LOCAL         R0, 44   # 0x3cf0
        C_BRA            L3d56   # 0x3cf4
L3cf6:  MOVI48           R4, 2147483647   # 0x3cf6
        MOVI             R0, 2   # 0x3cfc
        LD_GLOBAL        R0, R0, 36   # 0x3d00
        MOVI             R1, 12   # 0x3d04
        LD_LOCAL         R2, 188   # 0x3d08
        MAD_ACC          R0, R2, R1   # 0x3d0c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3d0e
        LD_LOCAL         R2, 140   # 0x3d12
        C_FADD           R2, R1   # 0x3d16
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x3d18
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3d1c
        LD_LOCAL         R2, 136   # 0x3d20
        C_FADD           R2, R1   # 0x3d24
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 4   # 0x3d26
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3d2a
        LD_LOCAL         R2, 132   # 0x3d2e
        C_FADD           R2, R1   # 0x3d32
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3d34
        LD_LOCAL         R0, 204   # 0x3d38
        LD_LOCAL         R9, 184   # 0x3d3c
        C_ADD            R9, R0   # 0x3d40
        LD_LOCAL         R0, 192   # 0x3d42
        SETP_LT_NP       P1, R0, R9, R0   # 0x3d46
        LD_LOCAL         R7, 196   # 0x3d4a
        MOVI             R12, 1   # 0x3d4e
        BRA_PRED         5, L3c9c   # 0x3d52
L3d56:  LD_LOCAL         R8, 208   # 0x3d56
        SRAI             R0, R8, 31   # 0x3d5a
        XOR              R1, R8, R0, R0   # 0x3d5e
        C_SUB            R1, R0   # 0x3d62
        SRAI             R0, R9, 31   # 0x3d64
        XOR              R2, R9, R0, R0   # 0x3d68
        C_SUB            R2, R0   # 0x3d6c
        RCP_U32          R0, R1, R0, R0   # 0x3d6e
        MUL_LO           R3, R0, R1, R0   # 0x3d72
        C_NEG            R3, R3   # 0x3d76
        MUL_HI_U         R3, R0, R3, R0   # 0x3d78
        C_ADD            R0, R3   # 0x3d7c
        MUL_HI_U         R0, R2, R0, R0   # 0x3d7e
        MUL_LO           R3, R0, R1, R0   # 0x3d82
        C_SUB            R2, R3   # 0x3d86
        SETP_LE_U_NP     P1, R0, R1, R2   # 0x3d88
        ADDI             R3, R0, 1   # 0x3d8c
        MOV_P            R0, 1, R3, R0, R0   # 0x3d90
        SUB              R3, R2, R1, R0   # 0x3d94
        MOV_P            R2, 1, R3, R0, R0   # 0x3d98
        SETP_LE_U_NP     P1, R0, R1, R2   # 0x3d9c
        ADDI             R1, R0, 1   # 0x3da0
        MOV_P            R0, 1, R1, R0, R0   # 0x3da4
        XOR              R1, R9, R8, R0   # 0x3da8
        SETP_LT_NPI      P1, R0, R1, 0   # 0x3dac
        C_NEG            R1, R0   # 0x3db0
        MOV_P            R0, 1, R1, R0, R0   # 0x3db2
        LD_LOCAL         R2, 176   # 0x3db6
        FABS_F0          R1, R2, R0, R0   # 0x3dba
        MOVI48           R13, 1266679808   # 0x3dbe
        C_FMUL           R1, R13   # 0x3dc4
        AND              R3, R2, R4, R0   # 0x3dc6
        ST_LOCAL         R3, 12   # 0x3dca
        MOVI48           R2, 8388608   # 0x3dce
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3dd4
        ST_PRED_LOCAL    2, 232   # 0x3dd8
        MOV_P            R3, 1, R1, R0, R0   # 0x3ddc
        ST_LOCAL         R3, 32   # 0x3de0
        AND              R1, R3, R10, R0   # 0x3de4
        MOVI48           R2, 1065353216   # 0x3de8
        OR               R5, R1, R2, R0   # 0x3dee
        RCP_F32          R1, R5, R0, R0   # 0x3df2
        FNEG_F0          R6, R5, R0, R0   # 0x3df6
        MOVI48           R3, 1065353216   # 0x3dfa
        FFMA_F0          R2, R6, R1, R3   # 0x3e00
        FFMA_ACC_F0      R1, R1, R2   # 0x3e04
        FFMA_F0          R2, R6, R1, R3   # 0x3e06
        FFMA_ACC_F0      R1, R1, R2   # 0x3e0a
        SHLI             R2, R0, 2   # 0x3e0c
        LD_LOCAL         R3, 216   # 0x3e10
        OR               R4, R2, R3, R0   # 0x3e14
        C_MUL_LO         R0, R8   # 0x3e18
        ST_LOCAL         R9, 184   # 0x3e1a
        SUB              R0, R9, R0, R0   # 0x3e1e
        C_SHLI           R0, 3   # 0x3e22
        LD_LOCAL         R2, 212   # 0x3e24
        OR               R11, R0, R2, R0   # 0x3e28
        MADLO            R3, R4, R7, R11   # 0x3e2c
        MOVI             R0, 9781   # 0x3e30
        LD_LOCAL         R2, 200   # 0x3e34
        ST_LOCAL         R3, 188   # 0x3e38
        MADLO            R0, R3, R0, R2   # 0x3e3c
        SHRI             R2, R0, 16   # 0x3e40
        C_XOR            R0, R2   # 0x3e44
        XORI             R0, R0, 61   # 0x3e46
        MULI             R0, R0, 9   # 0x3e4a
        SHRI             R2, R0, 4   # 0x3e4e
        C_XOR            R0, R2   # 0x3e52
        MOVI48           R2, 668265261   # 0x3e54
        C_MUL_LO         R0, R2   # 0x3e5a
        SHRI             R2, R0, 15   # 0x3e5c
        C_XOR            R0, R2   # 0x3e60
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x3e62
        MOVI             R2, 1   # 0x3e66
        MOV_P            R2, 1, R0, R0, R0   # 0x3e6a
        SHLI             R0, R2, 13   # 0x3e6e
        C_XOR            R0, R2   # 0x3e72
        SHRI             R2, R0, 17   # 0x3e74
        C_XOR            R0, R2   # 0x3e78
        SHLI             R2, R0, 5   # 0x3e7a
        C_XOR            R2, R0   # 0x3e7e
        SHLI             R0, R2, 13   # 0x3e80
        C_XOR            R0, R2   # 0x3e84
        SHRI             R7, R0, 17   # 0x3e86
        C_XOR            R0, R7   # 0x3e8a
        SHLI             R7, R0, 5   # 0x3e8c
        XOR              R3, R7, R0, R0   # 0x3e90
        CVT_F32_S32      R0, R4, R0, R0   # 0x3e94
        ST_LOCAL         R3, 172   # 0x3e98
        SHRI             R4, R3, 8   # 0x3e9c
        CVT_F32_U32      R4, R4, R0, R0   # 0x3ea0
        MOVI48           R3, 864026624   # 0x3ea4
        C_FMUL           R4, R3   # 0x3eaa
        C_FADD           R4, R0   # 0x3eac
        FABS_F0          R0, R4, R0, R0   # 0x3eae
        C_FMUL           R0, R13   # 0x3eb2
        MOVI48           R3, 2147483647   # 0x3eb4
        AND              R13, R4, R3, R0   # 0x3eba
        ST_LOCAL         R13, 20   # 0x3ebe
        MOVI48           R14, 8388608   # 0x3ec2
        SETP_LT_U_NP     P1, R0, R13, R14   # 0x3ec8
        ST_PRED_LOCAL    2, 244   # 0x3ecc
        MOVI48           R9, 1266679808   # 0x3ed0
        MOV_P            R13, 1, R0, R0, R0   # 0x3ed6
        AND              R0, R13, R10, R0   # 0x3eda
        MOVI48           R8, 1065353216   # 0x3ede
        OR               R12, R0, R8, R0   # 0x3ee4
        FMUL             R0, R12, R1, R0   # 0x3ee8
        FFMA_F0          R7, R6, R0, R12   # 0x3eec
        FFMA_F0          R1, R7, R1, R0   # 0x3ef0
        LD_LOCAL         R7, 180   # 0x3ef4
        FABS_F0          R0, R7, R0, R0   # 0x3ef8
        C_FMUL           R0, R9   # 0x3efc
        C_AND            R3, R7   # 0x3efe
        ST_LOCAL         R3, 16   # 0x3f00
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x3f04
        ST_PRED_LOCAL    2, 236   # 0x3f08
        MOV_P            R3, 1, R0, R0, R0   # 0x3f0c
        ST_LOCAL         R3, 36   # 0x3f10
        AND              R0, R3, R10, R0   # 0x3f14
        OR               R3, R0, R8, R0   # 0x3f18
        RCP_F32          R7, R3, R0, R0   # 0x3f1c
        FNEG_F0          R8, R3, R0, R0   # 0x3f20
        MOVI48           R0, 1065353216   # 0x3f24
        FFMA_F0          R10, R8, R7, R0   # 0x3f2a
        FFMA_ACC_F0      R7, R7, R10   # 0x3f2e
        FFMA_F0          R10, R8, R7, R0   # 0x3f30
        FFMA_F0          R14, R7, R10, R7   # 0x3f34
        C_SHRI           R2, 8   # 0x3f38
        CVT_F32_U32      R2, R2, R0, R0   # 0x3f3a
        MOVI48           R0, 864026624   # 0x3f3e
        C_FMUL           R2, R0   # 0x3f44
        CVT_F32_S32      R7, R11, R0, R0   # 0x3f46
        C_FADD           R7, R2   # 0x3f4a
        ST_LOCAL         R7, 28   # 0x3f4c
        FABS_F0          R2, R7, R0, R0   # 0x3f50
        C_FMUL           R2, R9   # 0x3f54
        MOVI48           R0, 2147483647   # 0x3f56
        AND              R11, R7, R0, R0   # 0x3f5c
        ST_LOCAL         R11, 24   # 0x3f60
        MOVI48           R0, 8388608   # 0x3f64
        SETP_LT_U_NP     P1, R0, R11, R0   # 0x3f6a
        ST_PRED_LOCAL    2, 240   # 0x3f6e
        MOV_P            R11, 1, R2, R0, R0   # 0x3f72
        MOVI48           R0, 8388607   # 0x3f76
        AND              R2, R11, R0, R0   # 0x3f7c
        MOVI48           R0, 1065353216   # 0x3f80
        C_OR             R0, R2   # 0x3f86
        FMUL             R2, R0, R14, R0   # 0x3f88
        FFMA_F0          R7, R8, R2, R0   # 0x3f8c
        C_MOV            R10, R0   # 0x3f90
        ST_LOCAL         R10, 40   # 0x3f92
        FFMA_F0          R14, R7, R14, R2   # 0x3f96
        ADDI             R7, R1, -1   # 0x3f9a
        FSUB             R0, R1, R7, R0   # 0x3f9e
        MOVI48           R2, 1056964608   # 0x3fa2
        C_FMUL           R0, R2   # 0x3fa8
        FFMA_F0          R2, R6, R1, R12   # 0x3faa
        FFMA_F0          R0, R5, R0, R2   # 0x3fae
        ANDI             R5, R1, 1   # 0x3fb2
        SETP_NE_NPI      P1, R0, R5, 0   # 0x3fb6
        ST_PRED_LOCAL    2, 248   # 0x3fba
        C_MOV            R5, R1   # 0x3fbe
        MOV_P            R5, 1, R7, R0, R0   # 0x3fc0
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x3fc4
        C_MOV            R9, R1   # 0x3fc8
        MOV_P            R9, 2, R5, R0, R0   # 0x3fca
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x3fce
        MOV_P            R9, 2, R7, R0, R0   # 0x3fd2
        ADDI             R0, R14, -1   # 0x3fd6
        FSUB             R7, R14, R0, R0   # 0x3fda
        MOVI48           R5, 1056964608   # 0x3fde
        C_FMUL           R7, R5   # 0x3fe4
        FFMA_F0          R5, R8, R14, R10   # 0x3fe6
        FFMA_F0          R3, R3, R7, R5   # 0x3fea
        ANDI             R7, R14, 1   # 0x3fee
        SETP_NE_NPI      P2, R0, R7, 0   # 0x3ff2
        C_MOV            R7, R14   # 0x3ff6
        MOV_P            R7, 2, R0, R0, R0   # 0x3ff8
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x3ffc
        C_MOV            R10, R14   # 0x4000
        MOV_P            R10, 1, R7, R0, R0   # 0x4002
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x4006
        MOV_P            R10, 1, R0, R0, R0   # 0x400a
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x400e
        C_MOV            R0, R1   # 0x4012
        MOV_P            R0, 1, R9, R0, R0   # 0x4014
        ADDI             R3, R1, 1   # 0x4018
        FSUB             R1, R3, R1, R0   # 0x401c
        C_MOV            R7, R0   # 0x4020
        LD_PRED_LOCAL    2, 248   # 0x4022
        MOV_P            R7, 1, R3, R0, R0   # 0x4026
        MOVI48           R9, 1056964608   # 0x402a
        C_FMUL           R1, R9   # 0x4030
        FFMA_F0          R1, R6, R1, R2   # 0x4032
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4036
        C_MOV            R9, R0   # 0x403a
        MOV_P            R9, 1, R7, R0, R0   # 0x403c
        MOVI             R7, 0   # 0x4040
        SETP_LT_F_NP     P1, R0, R7, R1   # 0x4044
        MOV_P            R9, 1, R3, R0, R0   # 0x4048
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x404c
        C_MOV            R1, R14   # 0x4050
        MOV_P            R1, 1, R10, R0, R0   # 0x4052
        ADDI             R3, R14, 1   # 0x4056
        FSUB             R7, R3, R14, R0   # 0x405a
        C_MOV            R10, R1   # 0x405e
        MOV_P            R10, 2, R3, R0, R0   # 0x4060
        MOVI48           R14, 1056964608   # 0x4064
        C_FMUL           R7, R14   # 0x406a
        FFMA_F0          R7, R8, R7, R5   # 0x406c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x4070
        C_MOV            R14, R1   # 0x4074
        MOV_P            R14, 1, R10, R0, R0   # 0x4076
        MOVI             R10, 0   # 0x407a
        SETP_LT_F_NP     P1, R0, R10, R7   # 0x407e
        MOV_P            R14, 1, R3, R0, R0   # 0x4082
        SETP_LT_F_NP     P1, R0, R10, R2   # 0x4086
        MOV_P            R0, 1, R9, R0, R0   # 0x408a
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x408e
        MOV_P            R1, 1, R14, R0, R0   # 0x4092
        MOVI             R7, 1   # 0x4096
        LD_LOCAL         R2, 32   # 0x409a
        SHRI             R2, R2, 23   # 0x409e
        MOVI             R3, 0   # 0x40a2
        MOVI             R9, 24   # 0x40a6
        LD_PRED_LOCAL    2, 232   # 0x40aa
        MOV_P            R3, 1, R9, R0, R0   # 0x40ae
        SUB              R2, R3, R2, R0   # 0x40b2
        SHRI             R3, R13, 23   # 0x40b6
        MOVI             R5, 0   # 0x40ba
        LD_PRED_LOCAL    2, 244   # 0x40be
        MOV_P            R5, 1, R9, R0, R0   # 0x40c2
        C_SUB            R3, R5   # 0x40c6
        C_ADD            R2, R3   # 0x40c8
        SHRI             R3, R0, 23   # 0x40ca
        C_ADD            R2, R3   # 0x40ce
        FFMA_F0          R3, R6, R0, R12   # 0x40d0
        SUB              R5, R7, R2, R0   # 0x40d4
        SETP_LT_NP       P1, R0, R9, R5   # 0x40d8
        ST_PRED_LOCAL    2, 232   # 0x40dc
        MOV_P            R5, 1, R9, R0, R0   # 0x40e0
        ADDI             R6, R5, -1   # 0x40e4
        SHL              R6, R7, R6, R0   # 0x40e8
        C_SHL            R7, R5   # 0x40ec
        ADDI             R7, R7, -1   # 0x40ee
        MOVI48           R9, 8388607   # 0x40f2
        C_AND            R0, R9   # 0x40f8
        MOVI48           R13, 8388608   # 0x40fa
        OR               R9, R0, R13, R0   # 0x4100
        C_AND            R7, R9   # 0x4104
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x4106
        ST_PRED_LOCAL    2, 244   # 0x410a
        SETP_EQ_NP       P1, R0, R7, R6   # 0x410e
        ST_PRED_LOCAL    2, 248   # 0x4112
        SHR              R6, R9, R5, R0   # 0x4116
        ANDI             R5, R6, 1   # 0x411a
        SETP_NE_NPI      P1, R0, R5, 0   # 0x411e
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4122
        PAND             P1, 2, 1   # 0x4126
        MOVI             R5, 0   # 0x4128
        SETP_LT_F_NP     P2, R0, R5, R3   # 0x412c
        POR              P1, 2, 1   # 0x4130
        LD_PRED_LOCAL    4, 244   # 0x4132
        PAND             P1, 2, 1   # 0x4136
        ADDI             R2, R2, -127   # 0x4138
        SHLI             R3, R2, 23   # 0x413c
        C_OR             R0, R3   # 0x4140
        LD_PRED_LOCAL    4, 240   # 0x4142
        POR              P1, 2, 1   # 0x4146
        ADDI_P           R6, 1, R6, 1   # 0x4148
        LD_PRED_LOCAL    2, 232   # 0x414c
        MOV_P            R6, 1, R5, R0, R0   # 0x4150
        MOVI48           R12, 1065353216   # 0x4154
        C_ADD            R0, R12   # 0x415a
        MOVI48           R3, 4294967169   # 0x415c
        SETP_LT_NP       P1, R0, R3, R2   # 0x4162
        MOVI48           R14, 4294967169   # 0x4166
        MOV_P            R6, 1, R0, R0, R0   # 0x416c
        LD_LOCAL         R0, 36   # 0x4170
        SHRI             R0, R0, 23   # 0x4174
        MOVI             R3, 0   # 0x4178
        MOVI             R9, 24   # 0x417c
        LD_PRED_LOCAL    2, 236   # 0x4180
        MOV_P            R3, 1, R9, R0, R0   # 0x4184
        SUB              R0, R3, R0, R0   # 0x4188
        SHRI             R3, R11, 23   # 0x418c
        MOVI48           R11, 2147483647   # 0x4190
        LD_PRED_LOCAL    2, 240   # 0x4196
        MOV_P            R5, 1, R9, R0, R0   # 0x419a
        C_SUB            R3, R5   # 0x419e
        C_ADD            R0, R3   # 0x41a0
        SHRI             R3, R1, 23   # 0x41a2
        C_ADD            R3, R0   # 0x41a6
        LD_LOCAL         R0, 40   # 0x41a8
        FFMA_F0          R5, R8, R1, R0   # 0x41ac
        MOVI             R8, 1   # 0x41b0
        SUB              R0, R8, R3, R0   # 0x41b4
        SETP_LT_NP       P1, R0, R9, R0   # 0x41b8
        ST_PRED_LOCAL    2, 232   # 0x41bc
        MOV_P            R0, 1, R9, R0, R0   # 0x41c0
        ADDI             R7, R0, -1   # 0x41c4
        SHL              R7, R8, R7, R0   # 0x41c8
        C_SHL            R8, R0   # 0x41cc
        ADDI             R8, R8, -1   # 0x41ce
        MOVI48           R9, 8388607   # 0x41d2
        C_AND            R1, R9   # 0x41d8
        OR               R9, R1, R13, R0   # 0x41da
        C_AND            R8, R9   # 0x41de
        SETP_LT_U_NP     P1, R0, R7, R8   # 0x41e0
        ST_PRED_LOCAL    2, 236   # 0x41e4
        MOVI48           R10, 8388607   # 0x41e8
        SETP_EQ_NP       P1, R0, R8, R7   # 0x41ee
        ST_PRED_LOCAL    2, 240   # 0x41f2
        SHR              R0, R9, R0, R0   # 0x41f6
        ANDI             R7, R0, 1   # 0x41fa
        SETP_NE_NPI      P1, R0, R7, 0   # 0x41fe
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x4202
        PAND             P1, 2, 1   # 0x4206
        MOVI             R8, 0   # 0x4208
        SETP_LT_F_NP     P2, R0, R8, R5   # 0x420c
        POR              P1, 2, 1   # 0x4210
        LD_PRED_LOCAL    4, 236   # 0x4212
        PAND             P1, 2, 1   # 0x4216
        ADDI             R5, R3, -127   # 0x4218
        SHLI             R3, R5, 23   # 0x421c
        C_OR             R1, R3   # 0x4220
        LD_PRED_LOCAL    4, 232   # 0x4222
        POR              P1, 2, 1   # 0x4226
        ADDI_P           R0, 1, R0, 1   # 0x4228
        LD_PRED_LOCAL    2, 232   # 0x422c
        MOV_P            R0, 1, R8, R0, R0   # 0x4230
        C_ADD            R1, R12   # 0x4234
        SETP_LT_NP       P1, R0, R14, R5   # 0x4236
        MOV_P            R0, 1, R1, R0, R0   # 0x423a
        LD_LOCAL         R1, 176   # 0x423e
        C_XOR            R1, R4   # 0x4242
        MOVI             R3, 127   # 0x4244
        SETP_LT_NP       P1, R0, R3, R2   # 0x4248
        MOVI48           R14, 2139095040   # 0x424c
        MOV_P            R6, 1, R14, R0, R0   # 0x4252
        LD_LOCAL         R4, 12   # 0x4256
        SETP_EQ_NP       P1, R0, R4, R14   # 0x425a
        MOV_P            R6, 1, R8, R0, R0   # 0x425e
        LD_LOCAL         R7, 20   # 0x4262
        SETP_EQ_NPI      P2, R0, R7, 0   # 0x4266
        MOV_P            R6, 2, R8, R0, R0   # 0x426a
        MOVI             R9, 0   # 0x426e
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x4272
        MOV_P            R6, 2, R14, R0, R0   # 0x4276
        MOVI48           R2, 2147483648   # 0x427a
        C_AND            R1, R2   # 0x4280
        MOVI48           R8, 2147483648   # 0x4282
        SETP_EQ_NP       P2, R0, R7, R14   # 0x4288
        MOV_P            R6, 2, R14, R0, R0   # 0x428c
        C_OR             R1, R6   # 0x4290
        C_MOV            R2, R1   # 0x4292
        MOV_P            R2, 1, R11, R0, R0   # 0x4294
        MOV_P            R1, 2, R2, R0, R0   # 0x4298
        LD_LOCAL         R2, 180   # 0x429c
        LD_LOCAL         R6, 28   # 0x42a0
        C_XOR            R2, R6   # 0x42a4
        SETP_LT_NP       P1, R0, R3, R5   # 0x42a6
        MOV_P            R0, 1, R14, R0, R0   # 0x42aa
        LD_LOCAL         R5, 16   # 0x42ae
        SETP_EQ_NP       P1, R0, R5, R14   # 0x42b2
        MOV_P            R0, 1, R9, R0, R0   # 0x42b6
        LD_LOCAL         R6, 24   # 0x42ba
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x42be
        MOV_P            R0, 2, R9, R0, R0   # 0x42c2
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x42c6
        MOV_P            R0, 2, R14, R0, R0   # 0x42ca
        C_AND            R2, R8   # 0x42ce
        SETP_EQ_NP       P2, R0, R6, R14   # 0x42d0
        MOV_P            R0, 2, R14, R0, R0   # 0x42d4
        OR               R12, R0, R2, R0   # 0x42d8
        C_MOV            R0, R12   # 0x42dc
        MOV_P            R0, 1, R11, R0, R0   # 0x42de
        MOV_P            R12, 2, R0, R0, R0   # 0x42e2
        OR               R0, R7, R4, R0   # 0x42e6
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x42ea
        MOV_P            R1, 1, R11, R0, R0   # 0x42ee
        OR               R0, R6, R5, R0   # 0x42f2
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x42f6
        MOV_P            R12, 1, R11, R0, R0   # 0x42fa
        SETP_LT_U_NP     P1, R0, R14, R4   # 0x42fe
        MOV_P            R1, 1, R11, R0, R0   # 0x4302
        SETP_LT_U_NP     P1, R0, R14, R5   # 0x4306
        MOV_P            R12, 1, R11, R0, R0   # 0x430a
        SETP_LT_U_NP     P1, R0, R14, R7   # 0x430e
        MOV_P            R1, 1, R11, R0, R0   # 0x4312
        SETP_LT_U_NP     P1, R0, R14, R6   # 0x4316
        MOV_P            R12, 1, R11, R0, R0   # 0x431a
        C_FADD           R12, R12   # 0x431e
        MOVI48           R0, 3212836864   # 0x4320
        C_FADD           R12, R0   # 0x4326
        C_FADD           R1, R1   # 0x4328
        MOVI48           R2, 1065353216   # 0x432a
        FSUB             R13, R2, R1, R0   # 0x4330
        MOVI48           R0, 1056964608   # 0x4334
        C_FMUL           R13, R0   # 0x433a
        C_FMUL           R12, R0   # 0x433c
        FMUL             R0, R12, R12, R0   # 0x433e
        FFMA_F0          R1, R13, R13, R0   # 0x4342
        C_FADD           R1, R2   # 0x4346
        MOVI48           R8, 1266679808   # 0x4348
        FMUL             R0, R1, R8, R0   # 0x434e
        MOVI48           R7, 8388608   # 0x4352
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x4358
        C_MOV            R2, R1   # 0x435c
        MOV_P            R2, 1, R0, R0, R0   # 0x435e
        MOVI             R0, 0   # 0x4362
        MOVI             R3, 24   # 0x4366
        MOV_P            R0, 1, R3, R0, R0   # 0x436a
        SHRI             R3, R2, 23   # 0x436e
        SUB              R0, R3, R0, R0   # 0x4372
        C_AND            R2, R10   # 0x4376
        ADDI             R0, R0, -127   # 0x4378
        ANDI             R3, R0, 1   # 0x437c
        SHLI             R3, R3, 23   # 0x4380
        C_OR             R2, R3   # 0x4384
        MOVI48           R9, 1065353216   # 0x4386
        C_ADD            R2, R9   # 0x438c
        RSQRT_F32        R3, R2, R0, R0   # 0x438e
        FMUL             R4, R2, R3, R0   # 0x4392
        MOVI48           R6, 1056964608   # 0x4396
        C_FMUL           R3, R6   # 0x439c
        FNEG_F0          R5, R4, R0, R0   # 0x439e
        FFMA_F0          R5, R5, R3, R6   # 0x43a2
        FFMA_ACC_F0      R4, R4, R5   # 0x43a6
        FNEG_F0          R6, R4, R0, R0   # 0x43a8
        FFMA_ACC_F0      R2, R6, R4   # 0x43ac
        FFMA_ACC_F0      R3, R3, R5   # 0x43ae
        FFMA_F0          R2, R2, R3, R4   # 0x43b0
        ANDI             R0, R0, 1022   # 0x43b4
        SHLI             R0, R0, 22   # 0x43b8
        C_ADD            R0, R2   # 0x43bc
        SETP_EQ_NP       P1, R0, R1, R14   # 0x43be
        MOV_P            R0, 1, R1, R0, R0   # 0x43c2
        AND              R2, R1, R11, R0   # 0x43c6
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x43ca
        MOV_P            R0, 1, R1, R0, R0   # 0x43ce
        SETP_LT_NPI      P1, R0, R1, 0   # 0x43d2
        C_MOV            R1, R0   # 0x43d6
        MOV_P            R1, 1, R11, R0, R0   # 0x43d8
        SETP_NE_NPI      P1, R0, R2, 0   # 0x43dc
        MOV_P            R0, 1, R1, R0, R0   # 0x43e0
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x43e4
        MOV_P            R0, 1, R11, R0, R0   # 0x43e8
        AND              R1, R0, R11, R0   # 0x43ec
        FMUL             R2, R1, R8, R0   # 0x43f0
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x43f4
        ST_PRED_LOCAL    2, 232   # 0x43f8
        C_MOV            R3, R1   # 0x43fc
        MOV_P            R3, 1, R2, R0, R0   # 0x43fe
        AND              R2, R3, R10, R0   # 0x4402
        OR               R4, R2, R9, R0   # 0x4406
        RCP_F32          R5, R4, R0, R0   # 0x440a
        FNEG_F0          R2, R4, R0, R0   # 0x440e
        MOVI48           R8, 1065353216   # 0x4412
        FFMA_F0          R6, R2, R5, R8   # 0x4418
        FFMA_ACC_F0      R5, R5, R6   # 0x441c
        FFMA_F0          R6, R2, R5, R8   # 0x441e
        FFMA_ACC_F0      R5, R5, R6   # 0x4422
        FFMA_F0          R6, R2, R5, R8   # 0x4424
        FFMA_ACC_F0      R5, R6, R5   # 0x4428
        ADDI             R6, R5, -1   # 0x442a
        FSUB             R7, R5, R6, R0   # 0x442e
        MOVI48           R11, 1056964608   # 0x4432
        C_FMUL           R7, R11   # 0x4438
        FFMA_ACC_F0      R8, R2, R5   # 0x443a
        FFMA_F0          R4, R4, R7, R8   # 0x443c
        ANDI             R7, R5, 1   # 0x4440
        SETP_NE_NPI      P2, R0, R7, 0   # 0x4444
        C_MOV            R7, R5   # 0x4448
        MOV_P            R7, 2, R6, R0, R0   # 0x444a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x444e
        C_MOV            R9, R5   # 0x4452
        MOV_P            R9, 1, R7, R0, R0   # 0x4454
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x4458
        MOV_P            R9, 1, R6, R0, R0   # 0x445c
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x4460
        C_MOV            R4, R5   # 0x4464
        MOV_P            R4, 1, R9, R0, R0   # 0x4466
        ADDI             R6, R5, 1   # 0x446a
        FSUB             R5, R6, R5, R0   # 0x446e
        C_FMUL           R5, R11   # 0x4472
        C_MOV            R7, R4   # 0x4474
        MOV_P            R7, 2, R6, R0, R0   # 0x4476
        FFMA_F0          R5, R2, R5, R8   # 0x447a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x447e
        C_MOV            R9, R4   # 0x4482
        MOV_P            R9, 1, R7, R0, R0   # 0x4484
        MOVI             R7, 0   # 0x4488
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x448c
        MOV_P            R9, 1, R6, R0, R0   # 0x4490
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x4494
        MOVI             R11, 0   # 0x4498
        MOV_P            R4, 1, R9, R0, R0   # 0x449c
        SHRI             R3, R3, 23   # 0x44a0
        MOVI             R5, 0   # 0x44a4
        MOVI             R6, 24   # 0x44a8
        LD_PRED_LOCAL    2, 232   # 0x44ac
        MOV_P            R5, 1, R6, R0, R0   # 0x44b0
        SUB              R3, R5, R3, R0   # 0x44b4
        SHRI             R5, R4, 23   # 0x44b8
        C_ADD            R5, R3   # 0x44bc
        MOVI48           R3, 4294967170   # 0x44be
        C_SUB            R3, R5   # 0x44c4
        SETP_LT_NP       P1, R0, R6, R3   # 0x44c6
        ST_PRED_LOCAL    2, 232   # 0x44ca
        MOVI             R6, 24   # 0x44ce
        MOV_P            R3, 1, R6, R0, R0   # 0x44d2
        ADDI             R6, R3, -1   # 0x44d6
        MOVI             R7, 1   # 0x44da
        SHL              R6, R7, R6, R0   # 0x44de
        C_SHL            R7, R3   # 0x44e2
        AND              R8, R4, R10, R0   # 0x44e4
        MOVI48           R9, 8388608   # 0x44e8
        C_OR             R9, R8   # 0x44ee
        SHR              R3, R9, R3, R0   # 0x44f0
        ADDI             R7, R7, -1   # 0x44f4
        C_AND            R7, R9   # 0x44f8
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x44fa
        ST_PRED_LOCAL    2, 236   # 0x44fe
        SETP_EQ_NP       P1, R0, R7, R6   # 0x4502
        ST_PRED_LOCAL    2, 240   # 0x4506
        SHLI             R6, R5, 23   # 0x450a
        C_OR             R6, R8   # 0x450e
        MOVI48           R7, 1065353216   # 0x4510
        ST_LOCAL         R7, 160   # 0x4516
        FFMA_F0          R2, R2, R4, R7   # 0x451a
        ANDI             R4, R3, 1   # 0x451e
        SETP_NE_NPI      P1, R0, R4, 0   # 0x4522
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4526
        PAND             P1, 2, 1   # 0x452a
        SETP_LT_F_NP     P2, R0, R11, R2   # 0x452c
        POR              P1, 2, 1   # 0x4530
        LD_PRED_LOCAL    4, 236   # 0x4532
        PAND             P1, 2, 1   # 0x4536
        MOVI48           R2, 1065353216   # 0x4538
        C_ADD            R2, R6   # 0x453e
        LD_PRED_LOCAL    4, 232   # 0x4540
        POR              P1, 2, 1   # 0x4544
        ADDI_P           R3, 1, R3, 1   # 0x4546
        LD_PRED_LOCAL    2, 232   # 0x454a
        MOV_P            R3, 1, R11, R0, R0   # 0x454e
        MOVI48           R4, 4294967169   # 0x4552
        SETP_LT_NP       P1, R0, R4, R5   # 0x4558
        MOV_P            R3, 1, R2, R0, R0   # 0x455c
        MOVI             R2, 127   # 0x4560
        SETP_LT_NP       P1, R0, R2, R5   # 0x4564
        MOV_P            R3, 1, R14, R0, R0   # 0x4568
        SETP_EQ_NP       P1, R0, R1, R14   # 0x456c
        MOV_P            R3, 1, R11, R0, R0   # 0x4570
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4574
        MOV_P            R3, 1, R14, R0, R0   # 0x4578
        SETP_LT_U_NP     P1, R0, R14, R1   # 0x457c
        MOVI48           R9, 2147483647   # 0x4580
        MOVI48           R1, 2147483648   # 0x4586
        C_AND            R0, R1   # 0x458c
        C_OR             R0, R3   # 0x458e
        MOV_P            R0, 1, R9, R0, R0   # 0x4590
        MOVI48           R1, 1080452710   # 0x4594
        ST_LOCAL         R1, 28   # 0x459a
        C_FMUL           R13, R0   # 0x459e
        ST_LOCAL         R13, 16   # 0x45a0
        C_FMUL           R12, R0   # 0x45a4
        ST_LOCAL         R12, 20   # 0x45a6
        FNEG_F0          R5, R0, R0, R0   # 0x45aa
        MOVI             R0, 0   # 0x45ae
        ST_LOCAL         R0, 132   # 0x45b2
        ST_LOCAL         R0, 136   # 0x45b6
        ST_LOCAL         R0, 140   # 0x45ba
        ST_LOCAL         R0, 32   # 0x45be
        ST_LOCAL         R0, 36   # 0x45c2
        MOVI48           R0, 1065353216   # 0x45c6
        ST_LOCAL         R0, 164   # 0x45cc
        ST_LOCAL         R0, 168   # 0x45d0
        MOVI             R0, 0   # 0x45d4
        ST_LOCAL         R0, 124   # 0x45d8
L45dc:  ST_LOCAL         R5, 24   # 0x45dc
        FABS_F0          R2, R5, R0, R0   # 0x45e0
        MOVI48           R13, 1266679808   # 0x45e4
        C_FMUL           R2, R13   # 0x45ea
        AND              R3, R5, R9, R0   # 0x45ec
        ST_LOCAL         R3, 96   # 0x45f0
        MOVI48           R1, 8388608   # 0x45f4
        SETP_LT_U_NP     P1, R0, R3, R1   # 0x45fa
        ST_PRED_LOCAL    2, 236   # 0x45fe
        ST_LOCAL         R2, 144   # 0x4602
        MOV_P            R3, 1, R2, R0, R0   # 0x4606
        ST_LOCAL         R3, 48   # 0x460a
        AND              R0, R3, R10, R0   # 0x460e
        MOVI48           R7, 1065353216   # 0x4612
        C_OR             R0, R7   # 0x4618
        RCP_F32          R2, R0, R0, R0   # 0x461a
        FNEG_F0          R5, R0, R0, R0   # 0x461e
        FFMA_F0          R3, R5, R2, R7   # 0x4622
        FFMA_ACC_F0      R2, R2, R3   # 0x4626
        FFMA_F0          R3, R5, R2, R7   # 0x4628
        FFMA_ACC_F0      R2, R2, R3   # 0x462c
        FFMA_F0          R3, R5, R2, R7   # 0x462e
        FFMA_F0          R3, R3, R2, R2   # 0x4632
        ADDI             R4, R3, -1   # 0x4636
        FSUB             R6, R3, R4, R0   # 0x463a
        MOVI48           R2, 1056964608   # 0x463e
        C_FMUL           R6, R2   # 0x4644
        MOVI48           R8, 1056964608   # 0x4646
        FFMA_F0          R2, R5, R3, R7   # 0x464c
        MOVI48           R12, 1065353216   # 0x4650
        FFMA_F0          R0, R0, R6, R2   # 0x4656
        ANDI             R6, R3, 1   # 0x465a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x465e
        C_MOV            R6, R3   # 0x4662
        MOV_P            R6, 1, R4, R0, R0   # 0x4664
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x4668
        C_MOV            R7, R3   # 0x466c
        MOV_P            R7, 2, R6, R0, R0   # 0x466e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4672
        MOV_P            R7, 2, R4, R0, R0   # 0x4676
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x467a
        C_MOV            R6, R3   # 0x467e
        MOV_P            R6, 2, R7, R0, R0   # 0x4680
        ADDI             R0, R3, 1   # 0x4684
        FSUB             R3, R0, R3, R0   # 0x4688
        C_MOV            R4, R6   # 0x468c
        MOV_P            R4, 1, R0, R0, R0   # 0x468e
        C_FMUL           R3, R8   # 0x4692
        MOVI48           R14, 1056964608   # 0x4694
        FFMA_F0          R3, R5, R3, R2   # 0x469a
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x469e
        C_MOV            R7, R6   # 0x46a2
        MOV_P            R7, 1, R4, R0, R0   # 0x46a4
        MOVI             R4, 0   # 0x46a8
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x46ac
        MOV_P            R7, 1, R0, R0, R0   # 0x46b0
        LD_LOCAL         R0, 20   # 0x46b4
        ST_LOCAL         R0, 20   # 0x46b8
        FABS_F0          R3, R0, R0, R0   # 0x46bc
        C_FMUL           R3, R13   # 0x46c0
        AND              R4, R0, R9, R0   # 0x46c2
        ST_LOCAL         R4, 104   # 0x46c6
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x46ca
        ST_PRED_LOCAL    2, 232   # 0x46ce
        ST_LOCAL         R3, 152   # 0x46d2
        MOV_P            R4, 1, R3, R0, R0   # 0x46d6
        ST_LOCAL         R4, 40   # 0x46da
        AND              R0, R4, R10, R0   # 0x46de
        OR               R3, R0, R12, R0   # 0x46e2
        RCP_F32          R8, R3, R0, R0   # 0x46e6
        FNEG_F0          R4, R3, R0, R0   # 0x46ea
        ST_LOCAL         R4, 12   # 0x46ee
        FFMA_F0          R9, R4, R8, R12   # 0x46f2
        FFMA_ACC_F0      R8, R8, R9   # 0x46f6
        FFMA_F0          R9, R4, R8, R12   # 0x46f8
        FFMA_ACC_F0      R8, R8, R9   # 0x46fc
        FFMA_F0          R9, R4, R8, R12   # 0x46fe
        MOVI48           R0, 2147483647   # 0x4702
        FFMA_F0          R11, R9, R8, R8   # 0x4708
        ADDI             R8, R11, -1   # 0x470c
        FSUB             R9, R11, R8, R0   # 0x4710
        C_FMUL           R9, R14   # 0x4714
        FFMA_F0          R10, R4, R11, R12   # 0x4716
        FFMA_F0          R3, R3, R9, R10   # 0x471a
        ANDI             R9, R11, 1   # 0x471e
        SETP_NE_NPI      P1, R0, R9, 0   # 0x4722
        ST_PRED_LOCAL    2, 244   # 0x4726
        C_MOV            R9, R11   # 0x472a
        MOV_P            R9, 1, R8, R0, R0   # 0x472c
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x4730
        C_MOV            R12, R11   # 0x4734
        MOV_P            R12, 1, R9, R0, R0   # 0x4736
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x473a
        MOV_P            R12, 1, R8, R0, R0   # 0x473e
        LD_LOCAL         R3, 16   # 0x4742
        ST_LOCAL         R3, 16   # 0x4746
        FABS_F0          R4, R3, R0, R0   # 0x474a
        C_FMUL           R4, R13   # 0x474e
        AND              R9, R3, R0, R0   # 0x4750
        ST_LOCAL         R9, 100   # 0x4754
        SETP_LT_U_NP     P1, R0, R9, R1   # 0x4758
        ST_PRED_LOCAL    2, 240   # 0x475c
        ST_LOCAL         R4, 148   # 0x4760
        MOV_P            R9, 1, R4, R0, R0   # 0x4764
        ST_LOCAL         R9, 52   # 0x4768
        MOVI48           R0, 8388607   # 0x476c
        AND              R3, R9, R0, R0   # 0x4772
        MOVI48           R4, 1065353216   # 0x4776
        OR               R14, R3, R4, R0   # 0x477c
        RCP_F32          R3, R14, R0, R0   # 0x4780
        FNEG_F0          R9, R14, R0, R0   # 0x4784
        FFMA_F0          R13, R9, R3, R4   # 0x4788
        FFMA_ACC_F0      R3, R3, R13   # 0x478c
        FFMA_F0          R13, R9, R3, R4   # 0x478e
        FFMA_ACC_F0      R3, R3, R13   # 0x4792
        FFMA_F0          R13, R9, R3, R4   # 0x4794
        FFMA_F0          R13, R13, R3, R3   # 0x4798
        ADDI             R1, R13, -1   # 0x479c
        FSUB             R0, R13, R1, R0   # 0x47a0
        MOVI48           R3, 1056964608   # 0x47a4
        C_FMUL           R0, R3   # 0x47aa
        FFMA_F0          R3, R9, R13, R4   # 0x47ac
        FFMA_F0          R0, R14, R0, R3   # 0x47b0
        ANDI             R14, R13, 1   # 0x47b4
        SETP_NE_NPI      P2, R0, R14, 0   # 0x47b8
        C_MOV            R14, R13   # 0x47bc
        MOV_P            R14, 2, R1, R0, R0   # 0x47be
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x47c2
        C_MOV            R4, R13   # 0x47c6
        MOV_P            R4, 1, R14, R0, R0   # 0x47c8
        MOVI48           R14, 8388608   # 0x47cc
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x47d2
        MOV_P            R4, 1, R1, R0, R0   # 0x47d6
        MOVI             R8, 0   # 0x47da
        SETP_LT_F_NP     P1, R0, R8, R2   # 0x47de
        MOV_P            R6, 1, R7, R0, R0   # 0x47e2
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x47e6
        C_MOV            R7, R11   # 0x47ea
        MOV_P            R7, 1, R12, R0, R0   # 0x47ec
        ADDI             R0, R11, 1   # 0x47f0
        FSUB             R1, R0, R11, R0   # 0x47f4
        C_MOV            R2, R7   # 0x47f8
        LD_PRED_LOCAL    2, 244   # 0x47fa
        MOV_P            R2, 1, R0, R0, R0   # 0x47fe
        MOVI48           R12, 1056964608   # 0x4802
        C_FMUL           R1, R12   # 0x4808
        LD_LOCAL         R11, 12   # 0x480a
        FFMA_F0          R1, R11, R1, R10   # 0x480e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4812
        C_MOV            R11, R7   # 0x4816
        MOV_P            R11, 1, R2, R0, R0   # 0x4818
        SETP_LT_F_NP     P1, R0, R8, R1   # 0x481c
        MOV_P            R11, 1, R0, R0, R0   # 0x4820
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x4824
        C_MOV            R2, R13   # 0x4828
        MOV_P            R2, 1, R4, R0, R0   # 0x482a
        ADDI             R0, R13, 1   # 0x482e
        FSUB             R1, R0, R13, R0   # 0x4832
        C_FMUL           R1, R12   # 0x4836
        C_MOV            R4, R2   # 0x4838
        MOV_P            R4, 2, R0, R0, R0   # 0x483a
        FFMA_F0          R1, R9, R1, R3   # 0x483e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4842
        C_MOV            R12, R2   # 0x4846
        MOV_P            R12, 1, R4, R0, R0   # 0x4848
        MOVI             R4, 0   # 0x484c
        SETP_LT_F_NP     P1, R0, R4, R1   # 0x4850
        MOV_P            R12, 1, R0, R0, R0   # 0x4854
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x4858
        MOV_P            R2, 1, R12, R0, R0   # 0x485c
        SETP_LT_F_NP     P1, R0, R4, R10   # 0x4860
        MOV_P            R7, 1, R11, R0, R0   # 0x4864
        LD_LOCAL         R0, 48   # 0x4868
        SHRI             R0, R0, 23   # 0x486c
        MOVI             R12, 0   # 0x4870
        MOVI             R1, 0   # 0x4874
        MOVI             R10, 24   # 0x4878
        LD_PRED_LOCAL    2, 236   # 0x487c
        MOV_P            R1, 1, R10, R0, R0   # 0x4880
        SUB              R0, R1, R0, R0   # 0x4884
        SHRI             R1, R6, 23   # 0x4888
        ADD              R8, R1, R0, R0   # 0x488c
        MOVI48           R0, 4294967170   # 0x4890
        C_SUB            R0, R8   # 0x4896
        SETP_LT_NP       P1, R0, R10, R0   # 0x4898
        ST_PRED_LOCAL    2, 236   # 0x489c
        MOV_P            R0, 1, R10, R0, R0   # 0x48a0
        MOVI             R13, 1   # 0x48a4
        SHL              R3, R13, R0, R0   # 0x48a8
        ADDI             R3, R3, -1   # 0x48ac
        MOVI48           R1, 1065353216   # 0x48b0
        FFMA_F0          R4, R5, R6, R1   # 0x48b6
        MOVI48           R1, 8388607   # 0x48ba
        AND              R5, R6, R1, R0   # 0x48c0
        OR               R6, R5, R14, R0   # 0x48c4
        C_AND            R3, R6   # 0x48c8
        C_SHR            R6, R0   # 0x48ca
        ADDI             R0, R0, -1   # 0x48cc
        SHL              R0, R13, R0, R0   # 0x48d0
        SETP_LT_U_NP     P1, R0, R0, R3   # 0x48d4
        ST_PRED_LOCAL    2, 244   # 0x48d8
        SETP_EQ_NP       P1, R0, R3, R0   # 0x48dc
        ST_PRED_LOCAL    2, 248   # 0x48e0
        ST_LOCAL         R8, 56   # 0x48e4
        SHLI             R0, R8, 23   # 0x48e8
        C_OR             R0, R5   # 0x48ec
        ANDI             R3, R6, 1   # 0x48ee
        SETP_NE_NPI      P1, R0, R3, 0   # 0x48f2
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x48f6
        PAND             P1, 2, 1   # 0x48fa
        MOVI             R11, 0   # 0x48fc
        SETP_LT_F_NP     P2, R0, R11, R4   # 0x4900
        POR              P1, 2, 1   # 0x4904
        LD_PRED_LOCAL    4, 244   # 0x4906
        PAND             P1, 2, 1   # 0x490a
        LD_PRED_LOCAL    4, 240   # 0x490c
        POR              P1, 2, 1   # 0x4910
        ADDI_P           R6, 1, R6, 1   # 0x4912
        LD_PRED_LOCAL    2, 236   # 0x4916
        MOV_P            R6, 1, R12, R0, R0   # 0x491a
        MOVI48           R1, 1065353216   # 0x491e
        C_ADD            R0, R1   # 0x4924
        MOVI48           R3, 4294967169   # 0x4926
        SETP_LT_NP       P1, R0, R3, R8   # 0x492c
        MOV_P            R6, 1, R0, R0, R0   # 0x4930
        LD_LOCAL         R0, 52   # 0x4934
        SHRI             R0, R0, 23   # 0x4938
        MOVI             R3, 0   # 0x493c
        LD_PRED_LOCAL    2, 240   # 0x4940
        MOV_P            R3, 1, R10, R0, R0   # 0x4944
        SUB              R0, R3, R0, R0   # 0x4948
        SHRI             R3, R2, 23   # 0x494c
        C_ADD            R3, R0   # 0x4950
        MOVI48           R0, 4294967170   # 0x4952
        C_SUB            R0, R3   # 0x4958
        C_MOV            R5, R3   # 0x495a
        SETP_LT_NP       P1, R0, R10, R0   # 0x495c
        ST_PRED_LOCAL    2, 236   # 0x4960
        MOV_P            R0, 1, R10, R0, R0   # 0x4964
        SHL              R3, R13, R0, R0   # 0x4968
        ADDI             R3, R3, -1   # 0x496c
        FFMA_F0          R4, R9, R2, R1   # 0x4970
        MOVI48           R1, 8388607   # 0x4974
        AND              R8, R2, R1, R0   # 0x497a
        OR               R2, R8, R14, R0   # 0x497e
        C_AND            R3, R2   # 0x4982
        C_SHR            R2, R0   # 0x4984
        ADDI             R0, R0, -1   # 0x4986
        SHL              R0, R13, R0, R0   # 0x498a
        SETP_LT_U_NP     P1, R0, R0, R3   # 0x498e
        ST_PRED_LOCAL    2, 240   # 0x4992
        SETP_EQ_NP       P1, R0, R3, R0   # 0x4996
        ST_PRED_LOCAL    2, 244   # 0x499a
        ST_LOCAL         R5, 52   # 0x499e
        SHLI             R0, R5, 23   # 0x49a2
        C_OR             R0, R8   # 0x49a6
        ANDI             R3, R2, 1   # 0x49a8
        SETP_NE_NPI      P1, R0, R3, 0   # 0x49ac
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x49b0
        PAND             P1, 2, 1   # 0x49b4
        SETP_LT_F_NP     P2, R0, R11, R4   # 0x49b6
        POR              P1, 2, 1   # 0x49ba
        LD_PRED_LOCAL    4, 240   # 0x49bc
        PAND             P1, 2, 1   # 0x49c0
        LD_PRED_LOCAL    4, 236   # 0x49c2
        POR              P1, 2, 1   # 0x49c6
        ADDI_P           R2, 1, R2, 1   # 0x49c8
        LD_PRED_LOCAL    2, 236   # 0x49cc
        MOV_P            R2, 1, R12, R0, R0   # 0x49d0
        MOVI48           R1, 1065353216   # 0x49d4
        C_ADD            R0, R1   # 0x49da
        MOVI48           R3, 4294967169   # 0x49dc
        SETP_LT_NP       P1, R0, R3, R5   # 0x49e2
        MOV_P            R2, 1, R0, R0, R0   # 0x49e6
        LD_LOCAL         R0, 40   # 0x49ea
        SHRI             R0, R0, 23   # 0x49ee
        MOVI             R3, 0   # 0x49f2
        LD_PRED_LOCAL    2, 232   # 0x49f6
        MOV_P            R3, 1, R10, R0, R0   # 0x49fa
        SUB              R0, R3, R0, R0   # 0x49fe
        SHRI             R3, R7, 23   # 0x4a02
        C_ADD            R3, R0   # 0x4a06
        MOVI48           R0, 4294967170   # 0x4a08
        SUB              R4, R0, R3, R0   # 0x4a0e
        SETP_LT_NP       P1, R0, R10, R4   # 0x4a12
        ST_PRED_LOCAL    2, 232   # 0x4a16
        MOV_P            R4, 1, R10, R0, R0   # 0x4a1a
        LD_LOCAL         R0, 12   # 0x4a1e
        FFMA_F0          R5, R0, R7, R1   # 0x4a22
        MOVI48           R10, 1065353216   # 0x4a26
        MOVI48           R0, 8388607   # 0x4a2c
        C_AND            R7, R0   # 0x4a32
        SHL              R0, R13, R4, R0   # 0x4a34
        ADDI             R0, R0, -1   # 0x4a38
        OR               R9, R7, R14, R0   # 0x4a3c
        AND              R11, R9, R0, R0   # 0x4a40
        SHR              R0, R9, R4, R0   # 0x4a44
        ADDI             R4, R4, -1   # 0x4a48
        MOVI             R1, 1   # 0x4a4c
        ST_LOCAL         R1, 48   # 0x4a50
        SHL              R4, R13, R4, R0   # 0x4a54
        SETP_LT_U_NP     P1, R0, R4, R11   # 0x4a58
        ST_PRED_LOCAL    2, 236   # 0x4a5c
        SETP_EQ_NP       P1, R0, R11, R4   # 0x4a60
        ST_PRED_LOCAL    2, 240   # 0x4a64
        MOVI48           R8, 2147483647   # 0x4a68
        SHLI             R4, R3, 23   # 0x4a6e
        C_OR             R4, R7   # 0x4a72
        ANDI             R7, R0, 1   # 0x4a74
        SETP_NE_NPI      P1, R0, R7, 0   # 0x4a78
        ST_PRED_LOCAL    2, 244   # 0x4a7c
        MOVI             R1, 0   # 0x4a80
        SETP_LT_F_NP     P1, R0, R1, R5   # 0x4a84
        ST_PRED_LOCAL    2, 248   # 0x4a88
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x4a8c
        LD_PRED_LOCAL    4, 240   # 0x4a90
        PAND             P1, 1, 2   # 0x4a94
        LD_PRED_LOCAL    4, 244   # 0x4a96
        POR              P1, 2, 1   # 0x4a9a
        LD_PRED_LOCAL    4, 236   # 0x4a9c
        PAND             P1, 2, 1   # 0x4aa0
        C_ADD            R4, R10   # 0x4aa2
        LD_PRED_LOCAL    4, 232   # 0x4aa4
        POR              P1, 2, 1   # 0x4aa8
        ADDI_P           R0, 1, R0, 1   # 0x4aaa
        LD_PRED_LOCAL    2, 232   # 0x4aae
        MOV_P            R0, 1, R12, R0, R0   # 0x4ab2
        MOVI48           R1, 4294967169   # 0x4ab6
        SETP_LT_NP       P1, R0, R1, R3   # 0x4abc
        MOV_P            R0, 1, R4, R0, R0   # 0x4ac0
        MOVI             R1, 127   # 0x4ac4
        LD_LOCAL         R4, 56   # 0x4ac8
        SETP_LT_NP       P1, R0, R1, R4   # 0x4acc
        ST_PRED_LOCAL    2, 232   # 0x4ad0
        MOVI48           R13, 8388607   # 0x4ad4
        LD_LOCAL         R4, 52   # 0x4ada
        SETP_LT_NP       P2, R0, R1, R4   # 0x4ade
        SETP_LT_NP       P1, R0, R1, R3   # 0x4ae2
        MOVI48           R1, 2139095040   # 0x4ae6
        MOV_P            R0, 1, R1, R0, R0   # 0x4aec
        MOV_P            R2, 2, R1, R0, R0   # 0x4af0
        LD_LOCAL         R7, 100   # 0x4af4
        SETP_EQ_NP       P1, R0, R7, R1   # 0x4af8
        MOV_P            R2, 1, R12, R0, R0   # 0x4afc
        LD_LOCAL         R5, 104   # 0x4b00
        SETP_EQ_NP       P1, R0, R5, R1   # 0x4b04
        MOV_P            R0, 1, R12, R0, R0   # 0x4b08
        LD_PRED_LOCAL    2, 232   # 0x4b0c
        MOV_P            R6, 1, R1, R0, R0   # 0x4b10
        LD_LOCAL         R4, 96   # 0x4b14
        SETP_EQ_NP       P1, R0, R4, R1   # 0x4b18
        MOV_P            R6, 1, R12, R0, R0   # 0x4b1c
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x4b20
        MOV_P            R6, 1, R1, R0, R0   # 0x4b24
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x4b28
        MOV_P            R0, 1, R1, R0, R0   # 0x4b2c
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x4b30
        C_MOV            R3, R7   # 0x4b34
        MOV_P            R2, 1, R1, R0, R0   # 0x4b36
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x4b3a
        ST_PRED_LOCAL    2, 232   # 0x4b3e
        SETP_LT_U_NP     P2, R0, R1, R5   # 0x4b42
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x4b46
        MOVI48           R1, 2147483648   # 0x4b4a
        LD_LOCAL         R3, 24   # 0x4b50
        C_AND            R3, R1   # 0x4b54
        LD_LOCAL         R4, 20   # 0x4b56
        C_AND            R4, R1   # 0x4b5a
        LD_LOCAL         R5, 16   # 0x4b5c
        C_AND            R5, R1   # 0x4b60
        C_OR             R2, R5   # 0x4b62
        C_OR             R4, R0   # 0x4b64
        C_OR             R3, R6   # 0x4b66
        MOVI             R6, 0   # 0x4b68
        MOV_P            R3, 1, R8, R0, R0   # 0x4b6c
        MOV_P            R4, 2, R8, R0, R0   # 0x4b70
        LD_PRED_LOCAL    2, 232   # 0x4b74
        MOV_P            R2, 1, R8, R0, R0   # 0x4b78
        MOVI48           R1, 4294967295   # 0x4b7c
        MOVI48           R0, 4294967295   # 0x4b82
        ST_LOCAL         R0, 40   # 0x4b88
        ST_GLOBAL        R1, R15, 96   # 0x4b8c
        MOVI48           R0, 1900671690   # 0x4b90
        ST_LOCAL         R0, 12   # 0x4b96
        LD_LOCAL         R0, 28   # 0x4b9a
        FNEG_F0          R0, R0, R0, R0   # 0x4b9e
        ST_LOCAL         R3, 76   # 0x4ba2
        C_FMUL           R0, R3   # 0x4ba6
        ST_LOCAL         R0, 80   # 0x4ba8
        LD_LOCAL         R0, 32   # 0x4bac
        FNEG_F0          R0, R0, R0, R0   # 0x4bb0
        ST_LOCAL         R2, 68   # 0x4bb4
        C_FMUL           R0, R2   # 0x4bb8
        ST_LOCAL         R0, 84   # 0x4bba
        LD_LOCAL         R0, 36   # 0x4bbe
        FNEG_F0          R0, R0, R0, R0   # 0x4bc2
        ST_LOCAL         R4, 72   # 0x4bc6
        C_FMUL           R0, R4   # 0x4bca
        ST_LOCAL         R0, 88   # 0x4bcc
        C_BRA            L4c0c   # 0x4bd0
L4bd2:  SETP_LE_F_NP     P1, R0, R14, R7   # 0x4bd2
        LD_LOCAL         R12, 60   # 0x4bd6
        LD_LOCAL         R0, 64   # 0x4bda
        MOV_P            R12, 1, R0, R0, R0   # 0x4bde
L4be2:  MOVI48           R8, 2147483647   # 0x4be2
        MOVI48           R13, 8388607   # 0x4be8
        MOVI48           R10, 1065353216   # 0x4bee
        LD_LOCAL         R0, 44   # 0x4bf4
        C_ADDI           R0, 1   # 0x4bf8
        ST_LOCAL         R0, 44   # 0x4bfa
        SETP_NE_NPI      P1, R0, R12, -1   # 0x4bfe
        MOVI48           R14, 8388608   # 0x4c02
        BRA_PRED         5, L4dd6   # 0x4c08
L4c0c:  MOVI             R0, 32   # 0x4c0c
        C_SUB            R0, R12   # 0x4c10
        MOVI48           R1, 321332815   # 0x4c12
        SHL              R0, R1, R0, R0   # 0x4c18
        MOVI48           R4, 642665631   # 0x4c1c
        SHR              R2, R4, R12, R0   # 0x4c22
        C_OR             R0, R2   # 0x4c26
        ADDI             R2, R12, -32   # 0x4c28
        SHR              R2, R1, R2, R0   # 0x4c2c
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4c30
        MOV_P            R2, 1, R0, R0, R0   # 0x4c34
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4c38
        MOV_P            R2, 1, R4, R0, R0   # 0x4c3c
        ANDI             R0, R2, 1   # 0x4c40
        SETP_NE_NPI      P1, R0, R0, 0   # 0x4c44
        BRA_PRED         5, L4df8   # 0x4c48
        MOVI             R0, 2   # 0x4c4c
        LD_GLOBAL        R7, R0, 28   # 0x4c50
        SHLI             R0, R12, 3   # 0x4c54
        ADDI             R0, R0, 2816   # 0x4c58
        LD_GLOBAL_IDX    R1, R7, R0, 0, 0   # 0x4c5c
        ADDI             R0, R12, 1   # 0x4c60
        ST_LOCAL         R0, 64   # 0x4c64
        MULI             R11, R0, 24   # 0x4c68
        ADDI             R0, R11, 3320   # 0x4c6c
        LD_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x4c70
        ADDI             R0, R11, 3332   # 0x4c74
        LD_GLOBAL_IDX    R0, R7, R0, 0, 0   # 0x4c78
        ST_LOCAL         R1, 60   # 0x4c7c
        MULI             R13, R1, 24   # 0x4c80
        ADDI             R3, R13, 3320   # 0x4c84
        LD_GLOBAL_IDX    R5, R7, R3, 0, 0   # 0x4c88
        ADDI             R3, R13, 3332   # 0x4c8c
        LD_GLOBAL_IDX    R3, R7, R3, 0, 0   # 0x4c90
        LD_LOCAL         R1, 72   # 0x4c94
        LD_LOCAL         R2, 88   # 0x4c98
        FFMA_F0          R3, R3, R1, R2   # 0x4c9c
        ST_LOCAL         R3, 52   # 0x4ca0
        FFMA_F0          R12, R5, R1, R2   # 0x4ca4
        FFMA_F0          R0, R0, R1, R2   # 0x4ca8
        FFMA_F0          R5, R4, R1, R2   # 0x4cac
        ADDI             R4, R11, 3324   # 0x4cb0
        LD_GLOBAL_IDX    R4, R7, R4, 0, 0   # 0x4cb4
        ADDI             R8, R11, 3336   # 0x4cb8
        LD_GLOBAL_IDX    R14, R7, R8, 0, 0   # 0x4cbc
        ADDI             R8, R13, 3324   # 0x4cc0
        LD_GLOBAL_IDX    R10, R7, R8, 0, 0   # 0x4cc4
        ADDI             R8, R13, 3336   # 0x4cc8
        LD_GLOBAL_IDX    R8, R7, R8, 0, 0   # 0x4ccc
        LD_LOCAL         R2, 68   # 0x4cd0
        LD_LOCAL         R6, 84   # 0x4cd4
        FFMA_F0          R1, R8, R2, R6   # 0x4cd8
        ST_LOCAL         R1, 56   # 0x4cdc
        FFMA_F0          R10, R10, R2, R6   # 0x4ce0
        FFMA_F0          R1, R14, R2, R6   # 0x4ce4
        FFMA_F0          R4, R4, R2, R6   # 0x4ce8
        ADDI             R14, R13, 3340   # 0x4cec
        ADDI             R13, R13, 3328   # 0x4cf0
        LD_GLOBAL_IDX    R13, R7, R13, 0, 0   # 0x4cf4
        LD_GLOBAL_IDX    R6, R7, R14, 0, 0   # 0x4cf8
        ADDI             R14, R11, 3328   # 0x4cfc
        LD_GLOBAL_IDX    R14, R7, R14, 0, 0   # 0x4d00
        ADDI             R11, R11, 3340   # 0x4d04
        LD_GLOBAL_IDX    R7, R7, R11, 0, 0   # 0x4d08
        LD_LOCAL         R8, 76   # 0x4d0c
        LD_LOCAL         R9, 80   # 0x4d10
        FFMA_F0          R2, R7, R8, R9   # 0x4d14
        FFMA_F0          R14, R14, R8, R9   # 0x4d18
        FFMA_F0          R3, R6, R8, R9   # 0x4d1c
        FFMA_F0          R13, R13, R8, R9   # 0x4d20
        FMAX             R6, R4, R1, R0   # 0x4d24
        FMAX             R9, R5, R0, R0   # 0x4d28
        C_FMIN           R9, R6   # 0x4d2c
        C_FMIN           R4, R1   # 0x4d2e
        C_FMIN           R5, R0   # 0x4d30
        LD_LOCAL         R11, 56   # 0x4d32
        FMAX             R0, R10, R11, R0   # 0x4d36
        LD_LOCAL         R8, 52   # 0x4d3a
        FMAX             R1, R12, R8, R0   # 0x4d3e
        C_FMIN           R1, R0   # 0x4d42
        FMAX             R7, R14, R2, R0   # 0x4d44
        LD_LOCAL         R6, 12   # 0x4d48
        C_FMIN           R7, R6   # 0x4d4c
        C_FMIN           R7, R9   # 0x4d4e
        C_FMAX           R5, R4   # 0x4d50
        C_FMIN           R14, R2   # 0x4d52
        MOVI             R0, 0   # 0x4d54
        C_FMAX           R14, R0   # 0x4d58
        C_FMAX           R14, R5   # 0x4d5a
        C_FMIN           R10, R11   # 0x4d5c
        C_FMIN           R12, R8   # 0x4d5e
        FMAX             R0, R13, R3, R0   # 0x4d60
        C_FMIN           R0, R6   # 0x4d64
        MOVI             R6, 0   # 0x4d66
        SETP_LE_F_NP     P1, R0, R14, R7   # 0x4d6a
        PXOR             P1, 1, 0   # 0x4d6e
        C_FMIN           R0, R1   # 0x4d70
        C_FMAX           R12, R10   # 0x4d72
        C_FMIN           R13, R3   # 0x4d74
        C_FMAX           R13, R6   # 0x4d76
        C_FMAX           R13, R12   # 0x4d78
        BRA_PRED         1, L4db0   # 0x4d7a
        SETP_LE_F_NP     P1, R0, R13, R0   # 0x4d7e
        PXOR             P1, 1, 0   # 0x4d82
        BRA_PRED         1, L4db0   # 0x4d84
        SETP_LT_F_NP     P1, R0, R13, R14   # 0x4d88
        LD_LOCAL         R0, 64   # 0x4d8c
        C_MOV            R12, R0   # 0x4d90
        LD_LOCAL         R1, 60   # 0x4d92
        MOV_P            R12, 1, R1, R0, R0   # 0x4d96
        MOV_P            R1, 1, R0, R0, R0   # 0x4d9a
        LD_LOCAL         R0, 48   # 0x4d9e
        ST_GLOBAL_IDX    R1, R15, R0, 1, 96   # 0x4da2
        C_ADDI           R0, 1   # 0x4da6
        ST_LOCAL         R0, 48   # 0x4da8
        BRA              L4be2   # 0x4dac
L4db0:  SETP_LE_F_NP     P1, R0, R14, R7   # 0x4db0
        BRA_PRED         1, L4bd2   # 0x4db4
        SETP_LE_F_NP     P1, R0, R13, R0   # 0x4db8
        PXOR             P1, 1, 0   # 0x4dbc
        BRA_PRED         5, L4bd2   # 0x4dbe
        LD_LOCAL         R0, 48   # 0x4dc2
        ADDI             R0, R0, -1   # 0x4dc6
        ST_LOCAL         R0, 48   # 0x4dca
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4dce
        BRA              L4be2   # 0x4dd2
L4dd6:  MOVI48           R12, 4294967295   # 0x4dd6
        C_BRA            L4df8   # 0x4ddc
L4dde:  LD_LOCAL         R0, 44   # 0x4dde
        C_ADDI           R0, 1   # 0x4de2
        ST_LOCAL         R0, 44   # 0x4de4
        LD_LOCAL         R0, 48   # 0x4de8
        ADDI             R0, R0, -1   # 0x4dec
        ST_LOCAL         R0, 48   # 0x4df0
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4df4
L4df8:  SETP_EQ_NPI      P1, R0, R12, -1   # 0x4df8
        BRA_PRED         1, L4fea   # 0x4dfc
        MOVI             R0, 32   # 0x4e00
        C_SUB            R0, R12   # 0x4e04
        MOVI48           R3, 321332815   # 0x4e06
        SHL              R1, R3, R0, R0   # 0x4e0c
        MOVI48           R5, 642665631   # 0x4e10
        SHR              R2, R5, R12, R0   # 0x4e16
        C_OR             R1, R2   # 0x4e1a
        ADDI             R2, R12, -32   # 0x4e1c
        C_SHR            R3, R2   # 0x4e20
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4e22
        MOV_P            R3, 1, R1, R0, R0   # 0x4e26
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4e2a
        MOV_P            R3, 1, R5, R0, R0   # 0x4e2e
        ANDI             R1, R3, 1   # 0x4e32
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4e36
        BRA_PRED         1, L4ff0   # 0x4e3a
        MOVI48           R3, 1826150832   # 0x4e3e
        SHL              R0, R3, R0, R0   # 0x4e44
        MOVI48           R4, 3652301664   # 0x4e48
        SHR              R1, R4, R12, R0   # 0x4e4e
        C_OR             R0, R1   # 0x4e52
        SHR              R1, R3, R2, R0   # 0x4e54
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4e58
        MOV_P            R1, 1, R0, R0, R0   # 0x4e5c
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4e60
        MOV_P            R1, 1, R4, R0, R0   # 0x4e64
        MOVI             R0, 2   # 0x4e68
        LD_GLOBAL        R2, R0, 28   # 0x4e6c
        C_SHLI           R12, 3   # 0x4e70
        ADDI             R0, R12, 2820   # 0x4e72
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x4e76
        ADDI             R3, R12, 2816   # 0x4e7a
        LD_GLOBAL_IDX    R12, R2, R3, 0, 0   # 0x4e7e
        C_ANDI           R1, 1   # 0x4e82
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4e84
        BRA_PRED         5, L4dde   # 0x4e88
        ADD              R9, R12, R0, R0   # 0x4e8c
        C_BRA            L4e9c   # 0x4e90
L4e92:  C_ADDI           R12, 1   # 0x4e92
        SETP_LT_NP       P1, R0, R12, R9   # 0x4e94
        BRA_PRED         5, L4dde   # 0x4e98
L4e9c:  MULI             R0, R12, 40   # 0x4e9c
        MOVI             R1, 2   # 0x4ea0
        LD_GLOBAL        R1, R1, 28   # 0x4ea4
        LD_GLOBAL_IDX    R2, R1, R0, 0, 4   # 0x4ea8
        LD_LOCAL         R3, 32   # 0x4eac
        FSUB             R3, R3, R2, R0   # 0x4eb0
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x4eb4
        LD_LOCAL         R4, 36   # 0x4eb8
        FSUB             R4, R4, R2, R0   # 0x4ebc
        LD_LOCAL         R2, 20   # 0x4ec0
        FMUL             R2, R2, R4, R0   # 0x4ec4
        LD_LOCAL         R5, 16   # 0x4ec8
        FFMA_ACC_F0      R2, R3, R5   # 0x4ecc
        LD_GLOBAL_IDX    R5, R1, R0, 0, 8   # 0x4ece
        LD_LOCAL         R7, 28   # 0x4ed2
        FSUB             R5, R7, R5, R0   # 0x4ed6
        LD_LOCAL         R7, 24   # 0x4eda
        FFMA_ACC_F0      R2, R5, R7   # 0x4ede
        C_FMUL           R4, R4   # 0x4ee0
        FFMA_F0          R3, R3, R3, R4   # 0x4ee2
        FFMA_ACC_F0      R3, R5, R5   # 0x4ee6
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4ee8
        FNEG_F0          R1, R0, R0, R0   # 0x4eec
        FFMA_F0          R0, R0, R1, R3   # 0x4ef0
        FNEG_F0          R0, R0, R0, R0   # 0x4ef4
        FFMA_F0          R3, R2, R2, R0   # 0x4ef8
        SETP_LT_F_NP     P1, R0, R6, R3   # 0x4efc
        PXOR             P1, 1, 0   # 0x4f00
        BRA_PRED         1, L4e92   # 0x4f02
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x4f06
        MOVI             R0, 0   # 0x4f0a
        MOVI             R1, 24   # 0x4f0e
        MOV_P            R0, 1, R1, R0, R0   # 0x4f12
        MOVI48           R1, 1266679808   # 0x4f16
        FMUL             R1, R3, R1, R0   # 0x4f1c
        C_MOV            R4, R3   # 0x4f20
        MOV_P            R4, 1, R1, R0, R0   # 0x4f22
        AND              R1, R4, R13, R0   # 0x4f26
        SHRI             R4, R4, 23   # 0x4f2a
        SUB              R0, R4, R0, R0   # 0x4f2e
        ADDI             R0, R0, -127   # 0x4f32
        ANDI             R4, R0, 1   # 0x4f36
        SHLI             R4, R4, 23   # 0x4f3a
        C_OR             R1, R4   # 0x4f3e
        C_ADD            R1, R10   # 0x4f40
        RSQRT_F32        R4, R1, R0, R0   # 0x4f42
        FMUL             R5, R1, R4, R0   # 0x4f46
        MOVI48           R7, 1056964608   # 0x4f4a
        C_FMUL           R4, R7   # 0x4f50
        FNEG_F0          R6, R5, R0, R0   # 0x4f52
        FFMA_F0          R6, R6, R4, R7   # 0x4f56
        FFMA_ACC_F0      R5, R5, R6   # 0x4f5a
        FNEG_F0          R7, R5, R0, R0   # 0x4f5c
        FFMA_ACC_F0      R1, R7, R5   # 0x4f60
        FFMA_ACC_F0      R4, R4, R6   # 0x4f62
        MOVI             R6, 0   # 0x4f64
        FFMA_F0          R1, R1, R4, R5   # 0x4f68
        ANDI             R0, R0, 1022   # 0x4f6c
        SHLI             R0, R0, 22   # 0x4f70
        C_ADD            R0, R1   # 0x4f74
        MOVI48           R5, 2139095040   # 0x4f76
        SETP_EQ_NP       P1, R0, R3, R5   # 0x4f7c
        MOV_P            R0, 1, R3, R0, R0   # 0x4f80
        AND              R1, R3, R8, R0   # 0x4f84
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x4f88
        MOV_P            R0, 1, R3, R0, R0   # 0x4f8c
        SETP_LT_NPI      P1, R0, R3, 0   # 0x4f90
        C_MOV            R3, R0   # 0x4f94
        MOV_P            R3, 1, R8, R0, R0   # 0x4f96
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4f9a
        MOV_P            R0, 1, R3, R0, R0   # 0x4f9e
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x4fa2
        MOV_P            R0, 1, R8, R0, R0   # 0x4fa6
        FNEG_F0          R1, R2, R0, R0   # 0x4faa
        FSUB             R2, R0, R2, R0   # 0x4fae
        FSUB             R0, R1, R0, R0   # 0x4fb2
        MOVI48           R3, 953267991   # 0x4fb6
        SETP_LE_F_NP     P1, R0, R0, R3   # 0x4fbc
        MOV_P            R0, 1, R2, R0, R0   # 0x4fc0
        SETP_LT_F_NP     P1, R0, R3, R0   # 0x4fc4
        LD_LOCAL         R2, 12   # 0x4fc8
        SETP_LT_F_NP     P2, R0, R0, R2   # 0x4fcc
        PAND             P1, 1, 2   # 0x4fd0
        LD_LOCAL         R1, 40   # 0x4fd2
        MOV_P            R1, 1, R12, R0, R0   # 0x4fd6
        ST_LOCAL         R1, 40   # 0x4fda
        MOV_P            R2, 1, R0, R0, R0   # 0x4fde
        ST_LOCAL         R2, 12   # 0x4fe2
        BRA              L4e92   # 0x4fe6
L4fea:  MOVI48           R12, 4294967295   # 0x4fea
L4ff0:  SETP_NE_NPI      P1, R0, R12, -1   # 0x4ff0
        BRA_PRED         1, L4c0c   # 0x4ff4
        LD_LOCAL         R0, 20   # 0x4ff8
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4ffc
        PXOR             P1, 1, 0   # 0x5000
        BRA_PRED         1, L5264   # 0x5002
        MOVI48           R0, 3212836864   # 0x5006
        LD_LOCAL         R1, 36   # 0x500c
        FSUB             R14, R0, R1, R0   # 0x5010
        MOVI48           R0, 8388608   # 0x5014
        LD_LOCAL         R12, 104   # 0x501a
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x501e
        ST_PRED_LOCAL    2, 232   # 0x5022
        MOVI48           R9, 8388608   # 0x5026
        C_MOV            R0, R12   # 0x502c
        LD_LOCAL         R1, 152   # 0x502e
        MOV_P            R0, 1, R1, R0, R0   # 0x5032
        AND              R1, R0, R13, R0   # 0x5036
        OR               R6, R1, R10, R0   # 0x503a
        RCP_F32          R1, R6, R0, R0   # 0x503e
        FNEG_F0          R4, R6, R0, R0   # 0x5042
        FFMA_F0          R3, R4, R1, R10   # 0x5046
        FFMA_ACC_F0      R1, R1, R3   # 0x504a
        FABS_F0          R3, R14, R0, R0   # 0x504c
        MOVI48           R2, 1266679808   # 0x5050
        C_FMUL           R3, R2   # 0x5056
        FFMA_F0          R5, R4, R1, R10   # 0x5058
        FFMA_F0          R7, R1, R5, R1   # 0x505c
        AND              R1, R14, R8, R0   # 0x5060
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x5064
        ST_PRED_LOCAL    2, 236   # 0x5068
        C_MOV            R5, R1   # 0x506c
        MOV_P            R5, 1, R3, R0, R0   # 0x506e
        AND              R3, R5, R13, R0   # 0x5072
        C_OR             R3, R10   # 0x5076
        FMUL             R8, R3, R7, R0   # 0x5078
        FFMA_F0          R9, R4, R8, R3   # 0x507c
        FFMA_ACC_F0      R8, R9, R7   # 0x5080
        ADDI             R7, R8, -1   # 0x5082
        FSUB             R9, R8, R7, R0   # 0x5086
        MOVI48           R2, 1056964608   # 0x508a
        C_FMUL           R9, R2   # 0x5090
        FFMA_F0          R10, R4, R8, R3   # 0x5092
        FFMA_F0          R6, R6, R9, R10   # 0x5096
        ANDI             R9, R8, 1   # 0x509a
        SETP_NE_NPI      P2, R0, R9, 0   # 0x509e
        C_MOV            R9, R8   # 0x50a2
        MOV_P            R9, 2, R7, R0, R0   # 0x50a4
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x50a8
        C_MOV            R11, R8   # 0x50ac
        MOV_P            R11, 1, R9, R0, R0   # 0x50ae
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x50b2
        MOV_P            R11, 1, R7, R0, R0   # 0x50b6
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x50ba
        C_MOV            R7, R8   # 0x50be
        MOV_P            R7, 1, R11, R0, R0   # 0x50c0
        ADDI             R6, R8, 1   # 0x50c4
        FSUB             R8, R6, R8, R0   # 0x50c8
        C_FMUL           R8, R2   # 0x50cc
        C_MOV            R9, R7   # 0x50ce
        MOV_P            R9, 2, R6, R0, R0   # 0x50d0
        FFMA_F0          R8, R4, R8, R10   # 0x50d4
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x50d8
        C_MOV            R11, R7   # 0x50dc
        MOV_P            R11, 1, R9, R0, R0   # 0x50de
        MOVI             R13, 0   # 0x50e2
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x50e6
        MOV_P            R11, 1, R6, R0, R0   # 0x50ea
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x50ee
        MOV_P            R7, 1, R11, R0, R0   # 0x50f2
        MOVI48           R11, 2147483647   # 0x50f6
        SHRI             R6, R0, 23   # 0x50fc
        MOVI             R0, 0   # 0x5100
        MOVI             R8, 0   # 0x5104
        MOVI             R2, 24   # 0x5108
        LD_PRED_LOCAL    2, 232   # 0x510c
        MOV_P            R8, 1, R2, R0, R0   # 0x5110
        SUB              R6, R8, R6, R0   # 0x5114
        SHRI             R5, R5, 23   # 0x5118
        MOVI             R8, 0   # 0x511c
        LD_PRED_LOCAL    2, 236   # 0x5120
        MOV_P            R8, 1, R2, R0, R0   # 0x5124
        C_SUB            R5, R8   # 0x5128
        C_ADD            R5, R6   # 0x512a
        SHRI             R6, R7, 23   # 0x512c
        C_ADD            R5, R6   # 0x5130
        MOVI             R9, 1   # 0x5132
        SUB              R6, R9, R5, R0   # 0x5136
        SETP_LT_NP       P1, R0, R2, R6   # 0x513a
        ST_PRED_LOCAL    2, 232   # 0x513e
        MOV_P            R6, 1, R2, R0, R0   # 0x5142
        FFMA_F0          R4, R4, R7, R3   # 0x5146
        MOVI48           R2, 8388607   # 0x514a
        C_AND            R7, R2   # 0x5150
        ADDI             R3, R6, -1   # 0x5152
        SHL              R3, R9, R3, R0   # 0x5156
        SHL              R8, R9, R6, R0   # 0x515a
        ADDI             R8, R8, -1   # 0x515e
        MOVI48           R2, 8388608   # 0x5162
        OR               R9, R7, R2, R0   # 0x5168
        C_AND            R8, R9   # 0x516c
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x516e
        ST_PRED_LOCAL    2, 236   # 0x5172
        MOVI48           R10, 1065353216   # 0x5176
        SETP_EQ_NP       P1, R0, R8, R3   # 0x517c
        ST_PRED_LOCAL    2, 240   # 0x5180
        SHR              R3, R9, R6, R0   # 0x5184
        ANDI             R6, R3, 1   # 0x5188
        SETP_NE_NPI      P1, R0, R6, 0   # 0x518c
        ST_PRED_LOCAL    2, 244   # 0x5190
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x5194
        ST_PRED_LOCAL    2, 248   # 0x5198
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x519c
        LD_PRED_LOCAL    4, 240   # 0x51a0
        PAND             P1, 1, 2   # 0x51a4
        LD_PRED_LOCAL    4, 244   # 0x51a6
        POR              P1, 2, 1   # 0x51aa
        LD_PRED_LOCAL    4, 236   # 0x51ac
        PAND             P1, 2, 1   # 0x51b0
        ADDI             R4, R5, -127   # 0x51b2
        SHLI             R5, R4, 23   # 0x51b6
        C_OR             R5, R7   # 0x51ba
        LD_PRED_LOCAL    4, 232   # 0x51bc
        POR              P1, 2, 1   # 0x51c0
        C_ADD            R5, R10   # 0x51c2
        ADDI_P           R3, 1, R3, 1   # 0x51c4
        LD_PRED_LOCAL    2, 232   # 0x51c8
        MOV_P            R3, 1, R0, R0, R0   # 0x51cc
        MOVI48           R2, 4294967169   # 0x51d0
        SETP_LT_NP       P1, R0, R2, R4   # 0x51d6
        MOV_P            R3, 1, R5, R0, R0   # 0x51da
        LD_LOCAL         R2, 20   # 0x51de
        C_XOR            R2, R14   # 0x51e2
        MOVI48           R5, 2147483648   # 0x51e4
        C_AND            R2, R5   # 0x51ea
        MOVI             R5, 127   # 0x51ec
        SETP_LT_NP       P1, R0, R5, R4   # 0x51f0
        MOVI48           R5, 2139095040   # 0x51f4
        MOV_P            R3, 1, R5, R0, R0   # 0x51fa
        SETP_EQ_NP       P1, R0, R12, R5   # 0x51fe
        MOV_P            R3, 1, R0, R0, R0   # 0x5202
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5206
        MOV_P            R3, 2, R0, R0, R0   # 0x520a
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x520e
        MOV_P            R3, 2, R5, R0, R0   # 0x5212
        SETP_EQ_NP       P2, R0, R1, R5   # 0x5216
        MOV_P            R3, 2, R5, R0, R0   # 0x521a
        C_OR             R2, R3   # 0x521e
        C_MOV            R3, R2   # 0x5220
        MOV_P            R3, 1, R11, R0, R0   # 0x5222
        MOV_P            R2, 2, R3, R0, R0   # 0x5226
        OR               R3, R1, R12, R0   # 0x522a
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x522e
        ST_PRED_LOCAL    2, 232   # 0x5232
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x5236
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x523a
        MOV_P            R2, 1, R11, R0, R0   # 0x523e
        MOV_P            R2, 2, R11, R0, R0   # 0x5242
        LD_PRED_LOCAL    2, 232   # 0x5246
        MOV_P            R2, 1, R11, R0, R0   # 0x524a
        MOVI48           R3, 4294967295   # 0x524e
        LD_LOCAL         R1, 12   # 0x5254
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x5258
        BRA_PRED         1, L54b6   # 0x525c
        BRA              L54bc   # 0x5260
L5264:  MOVI48           R0, 8388608   # 0x5264
        LD_LOCAL         R12, 104   # 0x526a
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x526e
        ST_PRED_LOCAL    2, 232   # 0x5272
        MOVI48           R9, 8388608   # 0x5276
        C_MOV            R0, R12   # 0x527c
        LD_LOCAL         R1, 152   # 0x527e
        MOV_P            R0, 1, R1, R0, R0   # 0x5282
        AND              R1, R0, R13, R0   # 0x5286
        OR               R6, R1, R10, R0   # 0x528a
        RCP_F32          R1, R6, R0, R0   # 0x528e
        FNEG_F0          R4, R6, R0, R0   # 0x5292
        FFMA_F0          R2, R4, R1, R10   # 0x5296
        FFMA_ACC_F0      R1, R1, R2   # 0x529a
        LD_LOCAL         R2, 36   # 0x529c
        FSUB             R14, R10, R2, R0   # 0x52a0
        FABS_F0          R3, R14, R0, R0   # 0x52a4
        MOVI48           R2, 1266679808   # 0x52a8
        C_FMUL           R3, R2   # 0x52ae
        FFMA_F0          R5, R4, R1, R10   # 0x52b0
        FFMA_F0          R7, R1, R5, R1   # 0x52b4
        AND              R1, R14, R8, R0   # 0x52b8
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x52bc
        ST_PRED_LOCAL    2, 236   # 0x52c0
        C_MOV            R5, R1   # 0x52c4
        MOV_P            R5, 1, R3, R0, R0   # 0x52c6
        AND              R3, R5, R13, R0   # 0x52ca
        C_OR             R3, R10   # 0x52ce
        FMUL             R8, R3, R7, R0   # 0x52d0
        FFMA_F0          R9, R4, R8, R3   # 0x52d4
        FFMA_ACC_F0      R8, R9, R7   # 0x52d8
        ADDI             R7, R8, -1   # 0x52da
        FSUB             R9, R8, R7, R0   # 0x52de
        MOVI48           R2, 1056964608   # 0x52e2
        C_FMUL           R9, R2   # 0x52e8
        FFMA_F0          R10, R4, R8, R3   # 0x52ea
        FFMA_F0          R6, R6, R9, R10   # 0x52ee
        ANDI             R9, R8, 1   # 0x52f2
        SETP_NE_NPI      P2, R0, R9, 0   # 0x52f6
        C_MOV            R9, R8   # 0x52fa
        MOV_P            R9, 2, R7, R0, R0   # 0x52fc
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x5300
        C_MOV            R11, R8   # 0x5304
        MOV_P            R11, 1, R9, R0, R0   # 0x5306
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x530a
        MOV_P            R11, 1, R7, R0, R0   # 0x530e
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x5312
        C_MOV            R7, R8   # 0x5316
        MOV_P            R7, 1, R11, R0, R0   # 0x5318
        ADDI             R6, R8, 1   # 0x531c
        FSUB             R8, R6, R8, R0   # 0x5320
        C_FMUL           R8, R2   # 0x5324
        C_MOV            R9, R7   # 0x5326
        MOV_P            R9, 2, R6, R0, R0   # 0x5328
        FFMA_F0          R8, R4, R8, R10   # 0x532c
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5330
        C_MOV            R11, R7   # 0x5334
        MOV_P            R11, 1, R9, R0, R0   # 0x5336
        MOVI             R13, 0   # 0x533a
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x533e
        MOV_P            R11, 1, R6, R0, R0   # 0x5342
        SETP_LT_F_NP     P1, R0, R13, R10   # 0x5346
        MOV_P            R7, 1, R11, R0, R0   # 0x534a
        MOVI48           R11, 2147483647   # 0x534e
        SHRI             R0, R0, 23   # 0x5354
        MOVI             R6, 0   # 0x5358
        MOVI             R2, 24   # 0x535c
        LD_PRED_LOCAL    2, 232   # 0x5360
        MOV_P            R6, 1, R2, R0, R0   # 0x5364
        SUB              R0, R6, R0, R0   # 0x5368
        SHRI             R5, R5, 23   # 0x536c
        MOVI             R6, 0   # 0x5370
        LD_PRED_LOCAL    2, 236   # 0x5374
        MOV_P            R6, 1, R2, R0, R0   # 0x5378
        C_SUB            R5, R6   # 0x537c
        C_ADD            R0, R5   # 0x537e
        SHRI             R5, R7, 23   # 0x5380
        C_ADD            R5, R0   # 0x5384
        MOVI             R0, 1   # 0x5386
        SUB              R6, R0, R5, R0   # 0x538a
        SETP_LT_NP       P1, R0, R2, R6   # 0x538e
        ST_PRED_LOCAL    2, 232   # 0x5392
        MOV_P            R6, 1, R2, R0, R0   # 0x5396
        FFMA_F0          R4, R4, R7, R3   # 0x539a
        MOVI48           R2, 8388607   # 0x539e
        C_AND            R7, R2   # 0x53a4
        ADDI             R3, R6, -1   # 0x53a6
        SHL              R3, R0, R3, R0   # 0x53aa
        SHL              R8, R0, R6, R0   # 0x53ae
        ADDI             R8, R8, -1   # 0x53b2
        MOVI48           R2, 8388608   # 0x53b6
        OR               R9, R7, R2, R0   # 0x53bc
        C_AND            R8, R9   # 0x53c0
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x53c2
        ST_PRED_LOCAL    2, 236   # 0x53c6
        MOVI48           R10, 1065353216   # 0x53ca
        SETP_EQ_NP       P1, R0, R8, R3   # 0x53d0
        ST_PRED_LOCAL    2, 240   # 0x53d4
        SHR              R3, R9, R6, R0   # 0x53d8
        ANDI             R6, R3, 1   # 0x53dc
        SETP_NE_NPI      P1, R0, R6, 0   # 0x53e0
        ST_PRED_LOCAL    2, 244   # 0x53e4
        SETP_LT_F_NP     P1, R0, R13, R4   # 0x53e8
        ST_PRED_LOCAL    2, 248   # 0x53ec
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x53f0
        LD_PRED_LOCAL    4, 240   # 0x53f4
        PAND             P1, 1, 2   # 0x53f8
        LD_PRED_LOCAL    4, 244   # 0x53fa
        POR              P1, 2, 1   # 0x53fe
        LD_PRED_LOCAL    4, 236   # 0x5400
        PAND             P1, 2, 1   # 0x5404
        ADDI             R4, R5, -127   # 0x5406
        SHLI             R5, R4, 23   # 0x540a
        C_OR             R5, R7   # 0x540e
        LD_PRED_LOCAL    4, 232   # 0x5410
        POR              P1, 2, 1   # 0x5414
        C_ADD            R5, R10   # 0x5416
        ADDI_P           R3, 1, R3, 1   # 0x5418
        LD_PRED_LOCAL    2, 232   # 0x541c
        MOV_P            R3, 1, R13, R0, R0   # 0x5420
        MOVI48           R2, 4294967169   # 0x5424
        SETP_LT_NP       P1, R0, R2, R4   # 0x542a
        MOV_P            R3, 1, R5, R0, R0   # 0x542e
        MOVI             R2, 127   # 0x5432
        SETP_LT_NP       P1, R0, R2, R4   # 0x5436
        MOVI48           R5, 2139095040   # 0x543a
        MOV_P            R3, 1, R5, R0, R0   # 0x5440
        SETP_EQ_NP       P1, R0, R12, R5   # 0x5444
        MOV_P            R3, 1, R13, R0, R0   # 0x5448
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x544c
        MOV_P            R3, 2, R13, R0, R0   # 0x5450
        LD_LOCAL         R2, 20   # 0x5454
        C_XOR            R2, R14   # 0x5458
        MOVI48           R4, 2147483648   # 0x545a
        C_AND            R2, R4   # 0x5460
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5462
        MOV_P            R3, 2, R5, R0, R0   # 0x5466
        SETP_EQ_NP       P2, R0, R1, R5   # 0x546a
        MOV_P            R3, 2, R5, R0, R0   # 0x546e
        C_OR             R2, R3   # 0x5472
        C_MOV            R3, R2   # 0x5474
        MOV_P            R3, 1, R11, R0, R0   # 0x5476
        MOV_P            R2, 2, R3, R0, R0   # 0x547a
        OR               R3, R1, R12, R0   # 0x547e
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x5482
        ST_PRED_LOCAL    2, 232   # 0x5486
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x548a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x548e
        MOV_P            R2, 1, R11, R0, R0   # 0x5492
        MOV_P            R2, 2, R11, R0, R0   # 0x5496
        LD_PRED_LOCAL    2, 232   # 0x549a
        MOV_P            R2, 1, R11, R0, R0   # 0x549e
        LD_LOCAL         R1, 12   # 0x54a2
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x54a6
        PXOR             P1, 1, 0   # 0x54aa
        MOVI48           R3, 4294967295   # 0x54ac
        BRA_PRED         1, L54bc   # 0x54b2
L54b6:  ST_LOCAL         R2, 12   # 0x54b6
        C_MOV            R3, R0   # 0x54ba
L54bc:  ST_LOCAL         R3, 48   # 0x54bc
        LD_LOCAL         R0, 16   # 0x54c0
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x54c4
        PXOR             P1, 1, 0   # 0x54c8
        BRA_PRED         1, L5736   # 0x54ca
        MOVI48           R0, 3212836864   # 0x54ce
        LD_LOCAL         R1, 32   # 0x54d4
        FSUB             R14, R0, R1, R0   # 0x54d8
        MOVI48           R0, 8388608   # 0x54dc
        LD_LOCAL         R13, 100   # 0x54e2
        SETP_LT_U_NP     P1, R0, R13, R0   # 0x54e6
        ST_PRED_LOCAL    2, 232   # 0x54ea
        MOVI48           R8, 8388608   # 0x54ee
        C_MOV            R4, R13   # 0x54f4
        LD_LOCAL         R0, 148   # 0x54f6
        MOV_P            R4, 1, R0, R0, R0   # 0x54fa
        MOVI48           R0, 8388607   # 0x54fe
        AND              R1, R4, R0, R0   # 0x5504
        MOVI48           R9, 8388607   # 0x5508
        OR               R6, R1, R10, R0   # 0x550e
        RCP_F32          R1, R6, R0, R0   # 0x5512
        FNEG_F0          R2, R6, R0, R0   # 0x5516
        FFMA_F0          R3, R2, R1, R10   # 0x551a
        FFMA_ACC_F0      R1, R1, R3   # 0x551e
        FABS_F0          R3, R14, R0, R0   # 0x5520
        MOVI48           R0, 1266679808   # 0x5524
        C_FMUL           R3, R0   # 0x552a
        FFMA_F0          R5, R2, R1, R10   # 0x552c
        FFMA_F0          R7, R1, R5, R1   # 0x5530
        AND              R1, R14, R11, R0   # 0x5534
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x5538
        ST_PRED_LOCAL    2, 236   # 0x553c
        C_MOV            R5, R1   # 0x5540
        MOV_P            R5, 1, R3, R0, R0   # 0x5542
        AND              R3, R5, R9, R0   # 0x5546
        C_OR             R3, R10   # 0x554a
        FMUL             R8, R3, R7, R0   # 0x554c
        FFMA_F0          R9, R2, R8, R3   # 0x5550
        FFMA_ACC_F0      R8, R9, R7   # 0x5554
        ADDI             R7, R8, -1   # 0x5556
        FSUB             R9, R8, R7, R0   # 0x555a
        MOVI48           R0, 1056964608   # 0x555e
        C_FMUL           R9, R0   # 0x5564
        FFMA_F0          R10, R2, R8, R3   # 0x5566
        FFMA_F0          R6, R6, R9, R10   # 0x556a
        ANDI             R9, R8, 1   # 0x556e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5572
        C_MOV            R9, R8   # 0x5576
        MOV_P            R9, 2, R7, R0, R0   # 0x5578
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x557c
        C_MOV            R11, R8   # 0x5580
        MOV_P            R11, 1, R9, R0, R0   # 0x5582
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5586
        MOV_P            R11, 1, R7, R0, R0   # 0x558a
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x558e
        C_MOV            R7, R8   # 0x5592
        MOV_P            R7, 1, R11, R0, R0   # 0x5594
        ADDI             R6, R8, 1   # 0x5598
        FSUB             R8, R6, R8, R0   # 0x559c
        C_FMUL           R8, R0   # 0x55a0
        C_MOV            R9, R7   # 0x55a2
        MOV_P            R9, 2, R6, R0, R0   # 0x55a4
        FFMA_F0          R8, R2, R8, R10   # 0x55a8
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x55ac
        C_MOV            R11, R7   # 0x55b0
        MOV_P            R11, 1, R9, R0, R0   # 0x55b2
        MOVI             R12, 0   # 0x55b6
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x55ba
        MOV_P            R11, 1, R6, R0, R0   # 0x55be
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x55c2
        MOV_P            R7, 1, R11, R0, R0   # 0x55c6
        MOVI48           R10, 2147483647   # 0x55ca
        SHRI             R4, R4, 23   # 0x55d0
        MOVI             R6, 0   # 0x55d4
        MOVI             R0, 24   # 0x55d8
        LD_PRED_LOCAL    2, 232   # 0x55dc
        MOV_P            R6, 1, R0, R0, R0   # 0x55e0
        SUB              R4, R6, R4, R0   # 0x55e4
        SHRI             R5, R5, 23   # 0x55e8
        MOVI             R6, 0   # 0x55ec
        LD_PRED_LOCAL    2, 236   # 0x55f0
        MOV_P            R6, 1, R0, R0, R0   # 0x55f4
        C_SUB            R5, R6   # 0x55f8
        C_ADD            R4, R5   # 0x55fa
        SHRI             R5, R7, 23   # 0x55fc
        C_ADD            R4, R5   # 0x5600
        MOVI             R8, 1   # 0x5602
        SUB              R5, R8, R4, R0   # 0x5606
        SETP_LT_NP       P1, R0, R0, R5   # 0x560a
        ST_PRED_LOCAL    2, 232   # 0x560e
        MOV_P            R5, 1, R0, R0, R0   # 0x5612
        FFMA_ACC_F0      R3, R2, R7   # 0x5616
        MOVI48           R0, 8388607   # 0x5618
        AND              R6, R7, R0, R0   # 0x561e
        ADDI             R2, R5, -1   # 0x5622
        SHL              R2, R8, R2, R0   # 0x5626
        SHL              R7, R8, R5, R0   # 0x562a
        ADDI             R7, R7, -1   # 0x562e
        MOVI48           R0, 8388608   # 0x5632
        OR               R8, R6, R0, R0   # 0x5638
        C_AND            R7, R8   # 0x563c
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x563e
        ST_PRED_LOCAL    2, 236   # 0x5642
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5646
        ST_PRED_LOCAL    2, 240   # 0x564a
        SHR              R2, R8, R5, R0   # 0x564e
        ANDI             R5, R2, 1   # 0x5652
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5656
        ST_PRED_LOCAL    2, 244   # 0x565a
        SETP_LT_F_NP     P1, R0, R12, R3   # 0x565e
        ST_PRED_LOCAL    2, 248   # 0x5662
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x5666
        LD_PRED_LOCAL    4, 240   # 0x566a
        PAND             P1, 1, 2   # 0x566e
        LD_PRED_LOCAL    4, 244   # 0x5670
        POR              P1, 2, 1   # 0x5674
        LD_PRED_LOCAL    4, 236   # 0x5676
        PAND             P1, 2, 1   # 0x567a
        ADDI             R3, R4, -127   # 0x567c
        SHLI             R4, R3, 23   # 0x5680
        C_OR             R4, R6   # 0x5684
        MOVI             R6, 0   # 0x5686
        LD_PRED_LOCAL    4, 232   # 0x568a
        POR              P1, 2, 1   # 0x568e
        MOVI48           R0, 1065353216   # 0x5690
        C_ADD            R4, R0   # 0x5696
        ADDI_P           R2, 1, R2, 1   # 0x5698
        LD_PRED_LOCAL    2, 232   # 0x569c
        MOV_P            R2, 1, R6, R0, R0   # 0x56a0
        MOVI48           R0, 4294967169   # 0x56a4
        SETP_LT_NP       P1, R0, R0, R3   # 0x56aa
        MOV_P            R2, 1, R4, R0, R0   # 0x56ae
        MOVI             R0, 127   # 0x56b2
        SETP_LT_NP       P1, R0, R0, R3   # 0x56b6
        MOVI48           R4, 2139095040   # 0x56ba
        MOV_P            R2, 1, R4, R0, R0   # 0x56c0
        SETP_EQ_NP       P1, R0, R13, R4   # 0x56c4
        MOV_P            R2, 1, R6, R0, R0   # 0x56c8
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x56cc
        MOV_P            R2, 2, R6, R0, R0   # 0x56d0
        LD_LOCAL         R0, 16   # 0x56d4
        C_XOR            R0, R14   # 0x56d8
        MOVI48           R3, 2147483648   # 0x56da
        C_AND            R0, R3   # 0x56e0
        SETP_EQ_NPI      P2, R0, R13, 0   # 0x56e2
        MOV_P            R2, 2, R4, R0, R0   # 0x56e6
        SETP_EQ_NP       P2, R0, R1, R4   # 0x56ea
        MOV_P            R2, 2, R4, R0, R0   # 0x56ee
        C_OR             R2, R0   # 0x56f2
        C_MOV            R0, R2   # 0x56f4
        MOV_P            R0, 1, R10, R0, R0   # 0x56f6
        MOV_P            R2, 2, R0, R0, R0   # 0x56fa
        OR               R0, R1, R13, R0   # 0x56fe
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5702
        ST_PRED_LOCAL    2, 232   # 0x5706
        SETP_LT_U_NP     P2, R0, R4, R13   # 0x570a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x570e
        MOV_P            R2, 1, R10, R0, R0   # 0x5712
        MOV_P            R2, 2, R10, R0, R0   # 0x5716
        LD_PRED_LOCAL    2, 232   # 0x571a
        MOV_P            R2, 1, R10, R0, R0   # 0x571e
        MOVI             R0, 2   # 0x5722
        LD_LOCAL         R1, 12   # 0x5726
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x572a
        BRA_PRED         1, L5994   # 0x572e
        BRA              L599c   # 0x5732
L5736:  MOVI48           R0, 8388608   # 0x5736
        LD_LOCAL         R13, 100   # 0x573c
        SETP_LT_U_NP     P1, R0, R13, R0   # 0x5740
        ST_PRED_LOCAL    2, 232   # 0x5744
        MOVI48           R8, 8388608   # 0x5748
        C_MOV            R4, R13   # 0x574e
        LD_LOCAL         R0, 148   # 0x5750
        MOV_P            R4, 1, R0, R0, R0   # 0x5754
        MOVI48           R0, 8388607   # 0x5758
        C_AND            R0, R4   # 0x575e
        MOVI48           R9, 8388607   # 0x5760
        OR               R6, R0, R10, R0   # 0x5766
        RCP_F32          R0, R6, R0, R0   # 0x576a
        FNEG_F0          R2, R6, R0, R0   # 0x576e
        FFMA_F0          R1, R2, R0, R10   # 0x5772
        FFMA_ACC_F0      R0, R0, R1   # 0x5776
        LD_LOCAL         R1, 32   # 0x5778
        FSUB             R14, R10, R1, R0   # 0x577c
        FABS_F0          R3, R14, R0, R0   # 0x5780
        MOVI48           R1, 1266679808   # 0x5784
        C_FMUL           R3, R1   # 0x578a
        FFMA_F0          R5, R2, R0, R10   # 0x578c
        FFMA_F0          R7, R0, R5, R0   # 0x5790
        AND              R0, R14, R11, R0   # 0x5794
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x5798
        ST_PRED_LOCAL    2, 236   # 0x579c
        C_MOV            R5, R0   # 0x57a0
        MOV_P            R5, 1, R3, R0, R0   # 0x57a2
        AND              R3, R5, R9, R0   # 0x57a6
        C_OR             R3, R10   # 0x57aa
        FMUL             R8, R3, R7, R0   # 0x57ac
        FFMA_F0          R9, R2, R8, R3   # 0x57b0
        FFMA_ACC_F0      R8, R9, R7   # 0x57b4
        ADDI             R7, R8, -1   # 0x57b6
        FSUB             R9, R8, R7, R0   # 0x57ba
        MOVI48           R1, 1056964608   # 0x57be
        C_FMUL           R9, R1   # 0x57c4
        FFMA_F0          R10, R2, R8, R3   # 0x57c6
        FFMA_F0          R6, R6, R9, R10   # 0x57ca
        ANDI             R9, R8, 1   # 0x57ce
        SETP_NE_NPI      P2, R0, R9, 0   # 0x57d2
        C_MOV            R9, R8   # 0x57d6
        MOV_P            R9, 2, R7, R0, R0   # 0x57d8
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x57dc
        C_MOV            R11, R8   # 0x57e0
        MOV_P            R11, 1, R9, R0, R0   # 0x57e2
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x57e6
        MOV_P            R11, 1, R7, R0, R0   # 0x57ea
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x57ee
        C_MOV            R7, R8   # 0x57f2
        MOV_P            R7, 1, R11, R0, R0   # 0x57f4
        ADDI             R6, R8, 1   # 0x57f8
        FSUB             R8, R6, R8, R0   # 0x57fc
        C_FMUL           R8, R1   # 0x5800
        C_MOV            R9, R7   # 0x5802
        MOV_P            R9, 2, R6, R0, R0   # 0x5804
        FFMA_F0          R8, R2, R8, R10   # 0x5808
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x580c
        C_MOV            R11, R7   # 0x5810
        MOV_P            R11, 1, R9, R0, R0   # 0x5812
        MOVI             R12, 0   # 0x5816
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x581a
        MOV_P            R11, 1, R6, R0, R0   # 0x581e
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x5822
        MOV_P            R7, 1, R11, R0, R0   # 0x5826
        MOVI48           R10, 2147483647   # 0x582a
        SHRI             R4, R4, 23   # 0x5830
        MOVI             R6, 0   # 0x5834
        MOVI             R1, 24   # 0x5838
        LD_PRED_LOCAL    2, 232   # 0x583c
        MOV_P            R6, 1, R1, R0, R0   # 0x5840
        SUB              R4, R6, R4, R0   # 0x5844
        SHRI             R5, R5, 23   # 0x5848
        MOVI             R6, 0   # 0x584c
        LD_PRED_LOCAL    2, 236   # 0x5850
        MOV_P            R6, 1, R1, R0, R0   # 0x5854
        C_SUB            R5, R6   # 0x5858
        C_ADD            R4, R5   # 0x585a
        SHRI             R5, R7, 23   # 0x585c
        C_ADD            R4, R5   # 0x5860
        MOVI             R8, 1   # 0x5862
        SUB              R5, R8, R4, R0   # 0x5866
        SETP_LT_NP       P1, R0, R1, R5   # 0x586a
        ST_PRED_LOCAL    2, 232   # 0x586e
        MOV_P            R5, 1, R1, R0, R0   # 0x5872
        FFMA_ACC_F0      R3, R2, R7   # 0x5876
        MOVI48           R1, 8388607   # 0x5878
        AND              R6, R7, R1, R0   # 0x587e
        ADDI             R2, R5, -1   # 0x5882
        SHL              R2, R8, R2, R0   # 0x5886
        SHL              R7, R8, R5, R0   # 0x588a
        ADDI             R7, R7, -1   # 0x588e
        MOVI48           R1, 8388608   # 0x5892
        OR               R8, R6, R1, R0   # 0x5898
        C_AND            R7, R8   # 0x589c
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x589e
        ST_PRED_LOCAL    2, 236   # 0x58a2
        SETP_EQ_NP       P1, R0, R7, R2   # 0x58a6
        ST_PRED_LOCAL    2, 240   # 0x58aa
        SHR              R2, R8, R5, R0   # 0x58ae
        ANDI             R5, R2, 1   # 0x58b2
        SETP_NE_NPI      P1, R0, R5, 0   # 0x58b6
        ST_PRED_LOCAL    2, 244   # 0x58ba
        SETP_LT_F_NP     P1, R0, R12, R3   # 0x58be
        ST_PRED_LOCAL    2, 248   # 0x58c2
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x58c6
        LD_PRED_LOCAL    4, 240   # 0x58ca
        PAND             P1, 1, 2   # 0x58ce
        LD_PRED_LOCAL    4, 244   # 0x58d0
        POR              P1, 2, 1   # 0x58d4
        LD_PRED_LOCAL    4, 236   # 0x58d6
        PAND             P1, 2, 1   # 0x58da
        ADDI             R3, R4, -127   # 0x58dc
        SHLI             R4, R3, 23   # 0x58e0
        C_OR             R4, R6   # 0x58e4
        MOVI             R6, 0   # 0x58e6
        LD_PRED_LOCAL    4, 232   # 0x58ea
        POR              P1, 2, 1   # 0x58ee
        MOVI48           R1, 1065353216   # 0x58f0
        C_ADD            R4, R1   # 0x58f6
        ADDI_P           R2, 1, R2, 1   # 0x58f8
        LD_PRED_LOCAL    2, 232   # 0x58fc
        MOV_P            R2, 1, R6, R0, R0   # 0x5900
        MOVI48           R1, 4294967169   # 0x5904
        SETP_LT_NP       P1, R0, R1, R3   # 0x590a
        MOV_P            R2, 1, R4, R0, R0   # 0x590e
        MOVI             R1, 127   # 0x5912
        SETP_LT_NP       P1, R0, R1, R3   # 0x5916
        MOVI48           R4, 2139095040   # 0x591a
        MOV_P            R2, 1, R4, R0, R0   # 0x5920
        SETP_EQ_NP       P1, R0, R13, R4   # 0x5924
        MOV_P            R2, 1, R6, R0, R0   # 0x5928
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x592c
        MOV_P            R2, 2, R6, R0, R0   # 0x5930
        LD_LOCAL         R1, 16   # 0x5934
        C_XOR            R1, R14   # 0x5938
        MOVI48           R3, 2147483648   # 0x593a
        C_AND            R1, R3   # 0x5940
        SETP_EQ_NPI      P2, R0, R13, 0   # 0x5942
        MOV_P            R2, 2, R4, R0, R0   # 0x5946
        SETP_EQ_NP       P2, R0, R0, R4   # 0x594a
        MOV_P            R2, 2, R4, R0, R0   # 0x594e
        C_OR             R2, R1   # 0x5952
        C_MOV            R1, R2   # 0x5954
        MOV_P            R1, 1, R10, R0, R0   # 0x5956
        MOV_P            R2, 2, R1, R0, R0   # 0x595a
        OR               R1, R0, R13, R0   # 0x595e
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x5962
        ST_PRED_LOCAL    2, 232   # 0x5966
        SETP_LT_U_NP     P2, R0, R4, R13   # 0x596a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x596e
        MOV_P            R2, 1, R10, R0, R0   # 0x5972
        MOV_P            R2, 2, R10, R0, R0   # 0x5976
        LD_PRED_LOCAL    2, 232   # 0x597a
        MOV_P            R2, 1, R10, R0, R0   # 0x597e
        LD_LOCAL         R0, 12   # 0x5982
        SETP_LT_F_NP     P1, R0, R2, R0   # 0x5986
        PXOR             P1, 1, 0   # 0x598a
        MOVI             R0, 3   # 0x598c
        BRA_PRED         1, L599c   # 0x5990
L5994:  ST_LOCAL         R2, 12   # 0x5994
        ST_LOCAL         R0, 48   # 0x5998
L599c:  LD_LOCAL         R13, 24   # 0x599c
        SETP_LT_F_NPI    P1, R0, R13, 0   # 0x59a0
        PXOR             P1, 1, 0   # 0x59a4
        BRA_PRED         1, L5c1c   # 0x59a6
        MOVI48           R0, 3212836864   # 0x59aa
        LD_LOCAL         R1, 28   # 0x59b0
        FSUB             R9, R0, R1, R0   # 0x59b4
        ST_LOCAL         R9, 52   # 0x59b8
        MOVI48           R0, 8388608   # 0x59bc
        LD_LOCAL         R12, 96   # 0x59c2
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x59c6
        ST_PRED_LOCAL    2, 232   # 0x59ca
        MOVI48           R14, 8388608   # 0x59ce
        C_MOV            R4, R12   # 0x59d4
        LD_LOCAL         R0, 144   # 0x59d6
        MOV_P            R4, 1, R0, R0, R0   # 0x59da
        MOVI48           R8, 8388607   # 0x59de
        AND              R1, R4, R8, R0   # 0x59e4
        MOVI48           R11, 1065353216   # 0x59e8
        OR               R6, R1, R11, R0   # 0x59ee
        RCP_F32          R1, R6, R0, R0   # 0x59f2
        FNEG_F0          R2, R6, R0, R0   # 0x59f6
        FFMA_F0          R3, R2, R1, R11   # 0x59fa
        FFMA_ACC_F0      R1, R1, R3   # 0x59fe
        FABS_F0          R3, R9, R0, R0   # 0x5a00
        MOVI48           R0, 1266679808   # 0x5a04
        C_FMUL           R3, R0   # 0x5a0a
        FFMA_F0          R5, R2, R1, R11   # 0x5a0c
        FFMA_F0          R7, R1, R5, R1   # 0x5a10
        AND              R1, R9, R10, R0   # 0x5a14
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x5a18
        ST_PRED_LOCAL    2, 236   # 0x5a1c
        C_MOV            R5, R1   # 0x5a20
        MOV_P            R5, 1, R3, R0, R0   # 0x5a22
        AND              R3, R5, R8, R0   # 0x5a26
        C_OR             R3, R11   # 0x5a2a
        FMUL             R8, R3, R7, R0   # 0x5a2c
        FFMA_F0          R9, R2, R8, R3   # 0x5a30
        FFMA_ACC_F0      R8, R9, R7   # 0x5a34
        ADDI             R7, R8, -1   # 0x5a36
        FSUB             R9, R8, R7, R0   # 0x5a3a
        MOVI48           R0, 1056964608   # 0x5a3e
        C_FMUL           R9, R0   # 0x5a44
        FFMA_F0          R10, R2, R8, R3   # 0x5a46
        FFMA_F0          R6, R6, R9, R10   # 0x5a4a
        ANDI             R9, R8, 1   # 0x5a4e
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5a52
        C_MOV            R9, R8   # 0x5a56
        MOV_P            R9, 2, R7, R0, R0   # 0x5a58
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x5a5c
        C_MOV            R11, R8   # 0x5a60
        MOV_P            R11, 1, R9, R0, R0   # 0x5a62
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5a66
        MOV_P            R11, 1, R7, R0, R0   # 0x5a6a
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x5a6e
        C_MOV            R7, R8   # 0x5a72
        MOV_P            R7, 1, R11, R0, R0   # 0x5a74
        ADDI             R6, R8, 1   # 0x5a78
        FSUB             R8, R6, R8, R0   # 0x5a7c
        C_FMUL           R8, R0   # 0x5a80
        C_MOV            R9, R7   # 0x5a82
        MOV_P            R9, 2, R6, R0, R0   # 0x5a84
        FFMA_F0          R8, R2, R8, R10   # 0x5a88
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5a8c
        C_MOV            R11, R7   # 0x5a90
        MOV_P            R11, 1, R9, R0, R0   # 0x5a92
        MOVI             R14, 0   # 0x5a96
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x5a9a
        MOV_P            R11, 1, R6, R0, R0   # 0x5a9e
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x5aa2
        MOVI48           R10, 8388607   # 0x5aa6
        MOV_P            R7, 1, R11, R0, R0   # 0x5aac
        MOVI48           R11, 2147483647   # 0x5ab0
        SHRI             R4, R4, 23   # 0x5ab6
        MOVI             R6, 0   # 0x5aba
        MOVI             R0, 24   # 0x5abe
        LD_PRED_LOCAL    2, 232   # 0x5ac2
        MOV_P            R6, 1, R0, R0, R0   # 0x5ac6
        SUB              R4, R6, R4, R0   # 0x5aca
        SHRI             R5, R5, 23   # 0x5ace
        MOVI             R6, 0   # 0x5ad2
        LD_PRED_LOCAL    2, 236   # 0x5ad6
        MOV_P            R6, 1, R0, R0, R0   # 0x5ada
        C_SUB            R5, R6   # 0x5ade
        C_ADD            R4, R5   # 0x5ae0
        SHRI             R5, R7, 23   # 0x5ae2
        C_ADD            R4, R5   # 0x5ae6
        MOVI             R8, 1   # 0x5ae8
        SUB              R5, R8, R4, R0   # 0x5aec
        SETP_LT_NP       P1, R0, R0, R5   # 0x5af0
        ST_PRED_LOCAL    2, 232   # 0x5af4
        MOV_P            R5, 1, R0, R0, R0   # 0x5af8
        FFMA_ACC_F0      R3, R2, R7   # 0x5afc
        AND              R6, R7, R10, R0   # 0x5afe
        ADDI             R2, R5, -1   # 0x5b02
        SHL              R2, R8, R2, R0   # 0x5b06
        SHL              R7, R8, R5, R0   # 0x5b0a
        ADDI             R7, R7, -1   # 0x5b0e
        MOVI48           R0, 8388608   # 0x5b12
        OR               R8, R6, R0, R0   # 0x5b18
        C_AND            R7, R8   # 0x5b1c
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5b1e
        ST_PRED_LOCAL    2, 236   # 0x5b22
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5b26
        ST_PRED_LOCAL    2, 240   # 0x5b2a
        SHR              R2, R8, R5, R0   # 0x5b2e
        ANDI             R5, R2, 1   # 0x5b32
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5b36
        ST_PRED_LOCAL    2, 244   # 0x5b3a
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x5b3e
        ST_PRED_LOCAL    2, 248   # 0x5b42
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x5b46
        LD_PRED_LOCAL    4, 240   # 0x5b4a
        PAND             P1, 1, 2   # 0x5b4e
        LD_PRED_LOCAL    4, 244   # 0x5b50
        POR              P1, 2, 1   # 0x5b54
        LD_PRED_LOCAL    4, 236   # 0x5b56
        PAND             P1, 2, 1   # 0x5b5a
        ADDI             R3, R4, -127   # 0x5b5c
        SHLI             R4, R3, 23   # 0x5b60
        C_OR             R4, R6   # 0x5b64
        MOVI             R6, 0   # 0x5b66
        LD_PRED_LOCAL    4, 232   # 0x5b6a
        POR              P1, 2, 1   # 0x5b6e
        MOVI48           R0, 1065353216   # 0x5b70
        C_ADD            R4, R0   # 0x5b76
        ADDI_P           R2, 1, R2, 1   # 0x5b78
        LD_PRED_LOCAL    2, 232   # 0x5b7c
        MOV_P            R2, 1, R6, R0, R0   # 0x5b80
        MOVI48           R0, 4294967169   # 0x5b84
        SETP_LT_NP       P1, R0, R0, R3   # 0x5b8a
        MOV_P            R2, 1, R4, R0, R0   # 0x5b8e
        MOVI             R0, 127   # 0x5b92
        SETP_LT_NP       P1, R0, R0, R3   # 0x5b96
        MOVI48           R4, 2139095040   # 0x5b9a
        MOV_P            R2, 1, R4, R0, R0   # 0x5ba0
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5ba4
        MOV_P            R2, 1, R6, R0, R0   # 0x5ba8
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5bac
        MOV_P            R2, 2, R6, R0, R0   # 0x5bb0
        LD_LOCAL         R0, 52   # 0x5bb4
        C_XOR            R0, R13   # 0x5bb8
        MOVI48           R3, 2147483648   # 0x5bba
        C_AND            R0, R3   # 0x5bc0
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5bc2
        MOV_P            R2, 2, R4, R0, R0   # 0x5bc6
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5bca
        MOV_P            R2, 2, R4, R0, R0   # 0x5bce
        C_OR             R0, R2   # 0x5bd2
        C_MOV            R2, R0   # 0x5bd4
        MOV_P            R2, 1, R11, R0, R0   # 0x5bd6
        MOV_P            R0, 2, R2, R0, R0   # 0x5bda
        OR               R2, R1, R12, R0   # 0x5bde
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5be2
        ST_PRED_LOCAL    2, 232   # 0x5be6
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5bea
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5bee
        MOV_P            R0, 1, R11, R0, R0   # 0x5bf2
        MOV_P            R0, 2, R11, R0, R0   # 0x5bf6
        LD_PRED_LOCAL    2, 232   # 0x5bfa
        MOV_P            R0, 1, R11, R0, R0   # 0x5bfe
        MOVI             R1, 4   # 0x5c02
        LD_LOCAL         R2, 12   # 0x5c06
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x5c0a
        C_MOV            R5, R13   # 0x5c0e
        LD_LOCAL         R14, 48   # 0x5c10
        BRA_PRED         1, L5e8c   # 0x5c14
        BRA              L5e92   # 0x5c18
L5c1c:  MOVI48           R0, 1082130432   # 0x5c1c
        LD_LOCAL         R1, 28   # 0x5c22
        FSUB             R9, R0, R1, R0   # 0x5c26
        ST_LOCAL         R9, 52   # 0x5c2a
        MOVI48           R0, 8388608   # 0x5c2e
        LD_LOCAL         R12, 96   # 0x5c34
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x5c38
        ST_PRED_LOCAL    2, 232   # 0x5c3c
        MOVI48           R14, 8388608   # 0x5c40
        C_MOV            R4, R12   # 0x5c46
        LD_LOCAL         R0, 144   # 0x5c48
        MOV_P            R4, 1, R0, R0, R0   # 0x5c4c
        MOVI48           R8, 8388607   # 0x5c50
        AND              R1, R4, R8, R0   # 0x5c56
        MOVI48           R11, 1065353216   # 0x5c5a
        OR               R6, R1, R11, R0   # 0x5c60
        RCP_F32          R1, R6, R0, R0   # 0x5c64
        FNEG_F0          R2, R6, R0, R0   # 0x5c68
        FFMA_F0          R3, R2, R1, R11   # 0x5c6c
        FFMA_ACC_F0      R1, R1, R3   # 0x5c70
        FABS_F0          R3, R9, R0, R0   # 0x5c72
        MOVI48           R0, 1266679808   # 0x5c76
        C_FMUL           R3, R0   # 0x5c7c
        FFMA_F0          R5, R2, R1, R11   # 0x5c7e
        FFMA_F0          R7, R1, R5, R1   # 0x5c82
        AND              R1, R9, R10, R0   # 0x5c86
        SETP_LT_U_NP     P1, R0, R1, R14   # 0x5c8a
        ST_PRED_LOCAL    2, 236   # 0x5c8e
        C_MOV            R5, R1   # 0x5c92
        MOV_P            R5, 1, R3, R0, R0   # 0x5c94
        AND              R3, R5, R8, R0   # 0x5c98
        C_OR             R3, R11   # 0x5c9c
        FMUL             R8, R3, R7, R0   # 0x5c9e
        FFMA_F0          R9, R2, R8, R3   # 0x5ca2
        FFMA_ACC_F0      R8, R9, R7   # 0x5ca6
        ADDI             R7, R8, -1   # 0x5ca8
        FSUB             R9, R8, R7, R0   # 0x5cac
        MOVI48           R0, 1056964608   # 0x5cb0
        C_FMUL           R9, R0   # 0x5cb6
        FFMA_F0          R10, R2, R8, R3   # 0x5cb8
        FFMA_F0          R6, R6, R9, R10   # 0x5cbc
        ANDI             R9, R8, 1   # 0x5cc0
        SETP_NE_NPI      P2, R0, R9, 0   # 0x5cc4
        C_MOV            R9, R8   # 0x5cc8
        MOV_P            R9, 2, R7, R0, R0   # 0x5cca
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x5cce
        C_MOV            R11, R8   # 0x5cd2
        MOV_P            R11, 1, R9, R0, R0   # 0x5cd4
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x5cd8
        MOV_P            R11, 1, R7, R0, R0   # 0x5cdc
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x5ce0
        C_MOV            R7, R8   # 0x5ce4
        MOV_P            R7, 1, R11, R0, R0   # 0x5ce6
        ADDI             R6, R8, 1   # 0x5cea
        FSUB             R8, R6, R8, R0   # 0x5cee
        C_FMUL           R8, R0   # 0x5cf2
        C_MOV            R9, R7   # 0x5cf4
        MOV_P            R9, 2, R6, R0, R0   # 0x5cf6
        FFMA_F0          R8, R2, R8, R10   # 0x5cfa
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5cfe
        C_MOV            R11, R7   # 0x5d02
        MOV_P            R11, 1, R9, R0, R0   # 0x5d04
        MOVI             R14, 0   # 0x5d08
        SETP_LT_F_NP     P1, R0, R14, R8   # 0x5d0c
        MOV_P            R11, 1, R6, R0, R0   # 0x5d10
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x5d14
        MOVI48           R10, 8388607   # 0x5d18
        MOV_P            R7, 1, R11, R0, R0   # 0x5d1e
        MOVI48           R11, 2147483647   # 0x5d22
        SHRI             R4, R4, 23   # 0x5d28
        MOVI             R6, 0   # 0x5d2c
        MOVI             R0, 24   # 0x5d30
        LD_PRED_LOCAL    2, 232   # 0x5d34
        MOV_P            R6, 1, R0, R0, R0   # 0x5d38
        SUB              R4, R6, R4, R0   # 0x5d3c
        SHRI             R5, R5, 23   # 0x5d40
        MOVI             R6, 0   # 0x5d44
        LD_PRED_LOCAL    2, 236   # 0x5d48
        MOV_P            R6, 1, R0, R0, R0   # 0x5d4c
        C_SUB            R5, R6   # 0x5d50
        C_ADD            R4, R5   # 0x5d52
        SHRI             R5, R7, 23   # 0x5d54
        C_ADD            R4, R5   # 0x5d58
        MOVI             R8, 1   # 0x5d5a
        SUB              R5, R8, R4, R0   # 0x5d5e
        SETP_LT_NP       P1, R0, R0, R5   # 0x5d62
        ST_PRED_LOCAL    2, 232   # 0x5d66
        MOV_P            R5, 1, R0, R0, R0   # 0x5d6a
        FFMA_ACC_F0      R3, R2, R7   # 0x5d6e
        AND              R6, R7, R10, R0   # 0x5d70
        ADDI             R2, R5, -1   # 0x5d74
        SHL              R2, R8, R2, R0   # 0x5d78
        SHL              R7, R8, R5, R0   # 0x5d7c
        ADDI             R7, R7, -1   # 0x5d80
        MOVI48           R0, 8388608   # 0x5d84
        OR               R8, R6, R0, R0   # 0x5d8a
        C_AND            R7, R8   # 0x5d8e
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5d90
        ST_PRED_LOCAL    2, 236   # 0x5d94
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5d98
        ST_PRED_LOCAL    2, 240   # 0x5d9c
        SHR              R2, R8, R5, R0   # 0x5da0
        ANDI             R5, R2, 1   # 0x5da4
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5da8
        ST_PRED_LOCAL    2, 244   # 0x5dac
        SETP_LT_F_NP     P1, R0, R14, R3   # 0x5db0
        ST_PRED_LOCAL    2, 248   # 0x5db4
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x5db8
        LD_PRED_LOCAL    4, 240   # 0x5dbc
        PAND             P1, 1, 2   # 0x5dc0
        LD_PRED_LOCAL    4, 244   # 0x5dc2
        POR              P1, 2, 1   # 0x5dc6
        LD_PRED_LOCAL    4, 236   # 0x5dc8
        PAND             P1, 2, 1   # 0x5dcc
        ADDI             R3, R4, -127   # 0x5dce
        SHLI             R4, R3, 23   # 0x5dd2
        C_OR             R4, R6   # 0x5dd6
        MOVI             R6, 0   # 0x5dd8
        LD_PRED_LOCAL    4, 232   # 0x5ddc
        POR              P1, 2, 1   # 0x5de0
        MOVI48           R0, 1065353216   # 0x5de2
        C_ADD            R4, R0   # 0x5de8
        ADDI_P           R2, 1, R2, 1   # 0x5dea
        LD_PRED_LOCAL    2, 232   # 0x5dee
        MOV_P            R2, 1, R6, R0, R0   # 0x5df2
        MOVI48           R0, 4294967169   # 0x5df6
        SETP_LT_NP       P1, R0, R0, R3   # 0x5dfc
        MOV_P            R2, 1, R4, R0, R0   # 0x5e00
        MOVI             R0, 127   # 0x5e04
        SETP_LT_NP       P1, R0, R0, R3   # 0x5e08
        MOVI48           R4, 2139095040   # 0x5e0c
        MOV_P            R2, 1, R4, R0, R0   # 0x5e12
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5e16
        MOV_P            R2, 1, R6, R0, R0   # 0x5e1a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5e1e
        MOV_P            R2, 2, R6, R0, R0   # 0x5e22
        LD_LOCAL         R0, 52   # 0x5e26
        C_XOR            R0, R13   # 0x5e2a
        MOVI48           R3, 2147483648   # 0x5e2c
        C_AND            R0, R3   # 0x5e32
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5e34
        MOV_P            R2, 2, R4, R0, R0   # 0x5e38
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5e3c
        MOV_P            R2, 2, R4, R0, R0   # 0x5e40
        C_OR             R0, R2   # 0x5e44
        C_MOV            R2, R0   # 0x5e46
        MOV_P            R2, 1, R11, R0, R0   # 0x5e48
        MOV_P            R0, 2, R2, R0, R0   # 0x5e4c
        OR               R2, R1, R12, R0   # 0x5e50
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5e54
        ST_PRED_LOCAL    2, 232   # 0x5e58
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5e5c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5e60
        MOV_P            R0, 1, R11, R0, R0   # 0x5e64
        MOV_P            R0, 2, R11, R0, R0   # 0x5e68
        LD_PRED_LOCAL    2, 232   # 0x5e6c
        MOV_P            R0, 1, R11, R0, R0   # 0x5e70
        LD_LOCAL         R1, 12   # 0x5e74
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x5e78
        PXOR             P1, 1, 0   # 0x5e7c
        MOVI             R1, 5   # 0x5e7e
        C_MOV            R5, R13   # 0x5e82
        LD_LOCAL         R14, 48   # 0x5e84
        BRA_PRED         1, L5e92   # 0x5e88
L5e8c:  ST_LOCAL         R0, 12   # 0x5e8c
        C_MOV            R14, R1   # 0x5e90
L5e92:  MOVI             R0, 2   # 0x5e92
        SETP_LT_NP       P1, R0, R0, R14   # 0x5e96
        LD_LOCAL         R7, 108   # 0x5e9a
        LD_LOCAL         R9, 112   # 0x5e9e
        LD_LOCAL         R12, 128   # 0x5ea2
        LD_LOCAL         R8, 116   # 0x5ea6
        LD_LOCAL         R11, 120   # 0x5eaa
        LD_LOCAL         R4, 20   # 0x5eae
        BRA_PRED         1, L5ed6   # 0x5eb2
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5eb6
        BRA_PRED         1, L5f0e   # 0x5eba
        SETP_EQ_NPI      P1, R0, R14, 1   # 0x5ebe
        BRA_PRED         1, L5f44   # 0x5ec2
        SETP_EQ_NPI      P1, R0, R14, 2   # 0x5ec6
        BRA_PRED         5, L5f68   # 0x5eca
        MOVI48           R7, 1065353216   # 0x5ece
        C_BRA            L5f2c   # 0x5ed4
L5ed6:  SETP_EQ_NPI      P1, R0, R14, 3   # 0x5ed6
        BRA_PRED         1, L5f26   # 0x5eda
        SETP_EQ_NPI      P1, R0, R14, 4   # 0x5ede
        BRA_PRED         1, L6d56   # 0x5ee2
        SETP_EQ_NPI      P1, R0, R14, 5   # 0x5ee6
        BRA_PRED         5, L5f68   # 0x5eea
        MOVI48           R9, 3212836864   # 0x5eee
        MOVI             R8, 0   # 0x5ef4
        MOVI             R11, 0   # 0x5ef8
        MOVI             R0, 0   # 0x5efc
        ST_LOCAL         R0, 156   # 0x5f00
        MOVI             R12, 0   # 0x5f04
        MOVI             R7, 0   # 0x5f08
        C_BRA            L5f68   # 0x5f0c
L5f0e:  MOVI             R7, 0   # 0x5f0e
        MOVI48           R12, 1065353216   # 0x5f12
        MOVI48           R11, 1048576000   # 0x5f18
        MOVI48           R8, 1061158912   # 0x5f1e
        C_BRA            L5f5a   # 0x5f24
L5f26:  MOVI48           R7, 3212836864   # 0x5f26
L5f2c:  MOVI             R12, 0   # 0x5f2c
        MOVI48           R8, 1061158912   # 0x5f30
        MOVI48           R11, 1061158912   # 0x5f36
        MOVI48           R0, 1061158912   # 0x5f3c
        C_BRA            L5f60   # 0x5f42
L5f44:  MOVI             R7, 0   # 0x5f44
        MOVI48           R12, 3212836864   # 0x5f48
        MOVI48           R11, 1061158912   # 0x5f4e
        MOVI48           R8, 1048576000   # 0x5f54
L5f5a:  MOVI48           R0, 1048576000   # 0x5f5a
L5f60:  ST_LOCAL         R0, 156   # 0x5f60
        MOVI             R9, 0   # 0x5f64
L5f68:  LD_LOCAL         R0, 28   # 0x5f68
        LD_LOCAL         R2, 12   # 0x5f6c
        FFMA_F0          R13, R5, R2, R0   # 0x5f70
        LD_LOCAL         R0, 32   # 0x5f74
        LD_LOCAL         R1, 16   # 0x5f78
        FFMA_F0          R3, R1, R2, R0   # 0x5f7c
        LD_LOCAL         R0, 36   # 0x5f80
        FFMA_F0          R1, R4, R2, R0   # 0x5f84
        MOVI48           R0, 4294967295   # 0x5f88
        SETP_LT_NP       P1, R0, R0, R14   # 0x5f8e
        ST_LOCAL         R1, 48   # 0x5f92
        ST_LOCAL         R3, 52   # 0x5f96
        ST_LOCAL         R13, 56   # 0x5f9a
        BRA_PRED         5, L5fba   # 0x5f9e
        MOVI             R0, 0   # 0x5fa2
        ST_LOCAL         R0, 40   # 0x5fa6
        MOVI             R2, 0   # 0x5faa
        MOVI             R1, 0   # 0x5fae
        MOVI             R3, 0   # 0x5fb2
        BRA              L62aa   # 0x5fb6
L5fba:  MOVI             R0, 2   # 0x5fba
        LD_GLOBAL        R0, R0, 28   # 0x5fbe
        LD_LOCAL         R2, 40   # 0x5fc2
        ST_LOCAL         R2, 40   # 0x5fc6
        MULI             R14, R2, 40   # 0x5fca
        LD_GLOBAL_IDX    R2, R0, R14, 0, 8   # 0x5fce
        FSUB             R4, R13, R2, R0   # 0x5fd2
        ST_LOCAL         R4, 112   # 0x5fd6
        LD_GLOBAL_IDX    R2, R0, R14, 0, 4   # 0x5fda
        FSUB             R3, R3, R2, R0   # 0x5fde
        ST_LOCAL         R3, 108   # 0x5fe2
        LD_GLOBAL_IDX    R2, R0, R14, 0, 0   # 0x5fe6
        FSUB             R13, R1, R2, R0   # 0x5fea
        FMUL             R2, R13, R13, R0   # 0x5fee
        FFMA_ACC_F0      R2, R3, R3   # 0x5ff2
        FFMA_ACC_F0      R2, R4, R4   # 0x5ff4
        MOVI48           R12, 1266679808   # 0x5ff6
        FMUL             R3, R2, R12, R0   # 0x5ffc
        MOVI48           R1, 8388608   # 0x6000
        SETP_LT_U_NP     P1, R0, R2, R1   # 0x6006
        MOVI48           R11, 8388608   # 0x600a
        C_MOV            R5, R2   # 0x6010
        MOV_P            R5, 1, R3, R0, R0   # 0x6012
        MOVI             R3, 0   # 0x6016
        MOVI             R1, 24   # 0x601a
        MOV_P            R3, 1, R1, R0, R0   # 0x601e
        SHRI             R6, R5, 23   # 0x6022
        SUB              R3, R6, R3, R0   # 0x6026
        C_AND            R5, R10   # 0x602a
        ADDI             R3, R3, -127   # 0x602c
        ANDI             R6, R3, 1   # 0x6030
        SHLI             R6, R6, 23   # 0x6034
        C_OR             R5, R6   # 0x6038
        MOVI48           R4, 1065353216   # 0x603a
        C_ADD            R5, R4   # 0x6040
        RSQRT_F32        R6, R5, R0, R0   # 0x6042
        FMUL             R7, R5, R6, R0   # 0x6046
        MOVI48           R1, 1056964608   # 0x604a
        C_FMUL           R6, R1   # 0x6050
        FNEG_F0          R8, R7, R0, R0   # 0x6052
        FFMA_F0          R8, R8, R6, R1   # 0x6056
        FFMA_ACC_F0      R7, R7, R8   # 0x605a
        FNEG_F0          R9, R7, R0, R0   # 0x605c
        FFMA_ACC_F0      R5, R9, R7   # 0x6060
        FFMA_ACC_F0      R6, R6, R8   # 0x6062
        FFMA_F0          R5, R5, R6, R7   # 0x6064
        ANDI             R3, R3, 1022   # 0x6068
        SHLI             R3, R3, 22   # 0x606c
        C_ADD            R5, R3   # 0x6070
        MOVI48           R8, 2139095040   # 0x6072
        SETP_EQ_NP       P1, R0, R2, R8   # 0x6078
        MOV_P            R5, 1, R2, R0, R0   # 0x607c
        MOVI48           R7, 2147483647   # 0x6080
        AND              R3, R2, R7, R0   # 0x6086
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x608a
        MOV_P            R5, 1, R2, R0, R0   # 0x608e
        SETP_LT_NPI      P1, R0, R2, 0   # 0x6092
        C_MOV            R2, R5   # 0x6096
        MOV_P            R2, 1, R7, R0, R0   # 0x6098
        SETP_NE_NPI      P1, R0, R3, 0   # 0x609c
        MOV_P            R5, 1, R2, R0, R0   # 0x60a0
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x60a4
        MOV_P            R5, 1, R7, R0, R0   # 0x60a8
        AND              R2, R5, R7, R0   # 0x60ac
        FMUL             R3, R2, R12, R0   # 0x60b0
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x60b4
        ST_PRED_LOCAL    2, 232   # 0x60b8
        C_MOV            R6, R2   # 0x60bc
        MOV_P            R6, 1, R3, R0, R0   # 0x60be
        AND              R3, R6, R10, R0   # 0x60c2
        OR               R7, R3, R4, R0   # 0x60c6
        RCP_F32          R8, R7, R0, R0   # 0x60ca
        FNEG_F0          R3, R7, R0, R0   # 0x60ce
        FFMA_F0          R9, R3, R8, R4   # 0x60d2
        FFMA_ACC_F0      R8, R8, R9   # 0x60d6
        FFMA_F0          R9, R3, R8, R4   # 0x60d8
        FFMA_ACC_F0      R8, R8, R9   # 0x60dc
        FFMA_F0          R9, R3, R8, R4   # 0x60de
        FFMA_ACC_F0      R8, R9, R8   # 0x60e2
        ADDI             R9, R8, -1   # 0x60e4
        FSUB             R10, R8, R9, R0   # 0x60e8
        C_FMUL           R10, R1   # 0x60ec
        FFMA_F0          R11, R3, R8, R4   # 0x60ee
        FFMA_F0          R7, R7, R10, R11   # 0x60f2
        ANDI             R10, R8, 1   # 0x60f6
        SETP_NE_NPI      P2, R0, R10, 0   # 0x60fa
        C_MOV            R10, R8   # 0x60fe
        MOV_P            R10, 2, R9, R0, R0   # 0x6100
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x6104
        C_MOV            R12, R8   # 0x6108
        MOV_P            R12, 1, R10, R0, R0   # 0x610a
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x610e
        MOV_P            R12, 1, R9, R0, R0   # 0x6112
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x6116
        C_MOV            R7, R8   # 0x611a
        MOV_P            R7, 1, R12, R0, R0   # 0x611c
        ADDI             R9, R8, 1   # 0x6120
        FSUB             R8, R9, R8, R0   # 0x6124
        C_FMUL           R8, R1   # 0x6128
        C_MOV            R10, R7   # 0x612a
        MOV_P            R10, 2, R9, R0, R0   # 0x612c
        FFMA_F0          R8, R3, R8, R11   # 0x6130
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x6134
        C_MOV            R12, R7   # 0x6138
        MOV_P            R12, 1, R10, R0, R0   # 0x613a
        MOVI             R10, 0   # 0x613e
        SETP_LT_F_NP     P1, R0, R10, R8   # 0x6142
        MOV_P            R12, 1, R9, R0, R0   # 0x6146
        MOVI             R8, 0   # 0x614a
        SETP_LT_F_NP     P1, R0, R8, R11   # 0x614e
        MOV_P            R7, 1, R12, R0, R0   # 0x6152
        SHRI             R6, R6, 23   # 0x6156
        MOVI             R8, 0   # 0x615a
        MOVI             R1, 24   # 0x615e
        LD_PRED_LOCAL    2, 232   # 0x6162
        MOV_P            R8, 1, R1, R0, R0   # 0x6166
        SUB              R6, R8, R6, R0   # 0x616a
        SHRI             R8, R7, 23   # 0x616e
        C_ADD            R6, R8   # 0x6172
        MOVI48           R8, 4294967170   # 0x6174
        C_SUB            R8, R6   # 0x617a
        SETP_LT_NP       P1, R0, R1, R8   # 0x617c
        ST_PRED_LOCAL    2, 232   # 0x6180
        MOV_P            R8, 1, R1, R0, R0   # 0x6184
        FFMA_F0          R9, R3, R7, R4   # 0x6188
        MOVI48           R1, 8388607   # 0x618c
        C_AND            R7, R1   # 0x6192
        ADDI             R3, R8, -1   # 0x6194
        MOVI             R11, 1   # 0x6198
        SHL              R10, R11, R3, R0   # 0x619c
        C_SHL            R11, R8   # 0x61a0
        MOVI48           R1, 8388608   # 0x61a2
        OR               R12, R7, R1, R0   # 0x61a8
        SHR              R3, R12, R8, R0   # 0x61ac
        ADDI             R8, R11, -1   # 0x61b0
        C_AND            R8, R12   # 0x61b4
        SETP_LT_U_NP     P1, R0, R10, R8   # 0x61b6
        ST_PRED_LOCAL    2, 236   # 0x61ba
        MOVI48           R1, 2147483647   # 0x61be
        SETP_EQ_NP       P1, R0, R8, R10   # 0x61c4
        ST_PRED_LOCAL    2, 240   # 0x61c8
        SHLI             R8, R6, 23   # 0x61cc
        C_OR             R7, R8   # 0x61d0
        ANDI             R8, R3, 1   # 0x61d2
        SETP_NE_NPI      P1, R0, R8, 0   # 0x61d6
        ST_PRED_LOCAL    2, 244   # 0x61da
        MOVI             R8, 0   # 0x61de
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x61e2
        ST_PRED_LOCAL    2, 248   # 0x61e6
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x61ea
        LD_LOCAL         R9, 112   # 0x61ee
        LD_PRED_LOCAL    4, 240   # 0x61f2
        PAND             P1, 1, 2   # 0x61f6
        LD_PRED_LOCAL    4, 244   # 0x61f8
        POR              P1, 2, 1   # 0x61fc
        LD_PRED_LOCAL    4, 236   # 0x61fe
        PAND             P1, 2, 1   # 0x6202
        C_ADD            R7, R4   # 0x6204
        LD_PRED_LOCAL    4, 232   # 0x6206
        POR              P1, 2, 1   # 0x620a
        ADDI_P           R3, 1, R3, 1   # 0x620c
        MOVI             R4, 0   # 0x6210
        LD_PRED_LOCAL    2, 232   # 0x6214
        MOV_P            R3, 1, R4, R0, R0   # 0x6218
        MOVI48           R4, 4294967169   # 0x621c
        SETP_LT_NP       P1, R0, R4, R6   # 0x6222
        MOV_P            R3, 1, R7, R0, R0   # 0x6226
        LD_LOCAL         R7, 108   # 0x622a
        MOVI             R4, 127   # 0x622e
        SETP_LT_NP       P1, R0, R4, R6   # 0x6232
        MOVI48           R8, 2139095040   # 0x6236
        MOV_P            R3, 1, R8, R0, R0   # 0x623c
        SETP_EQ_NP       P1, R0, R2, R8   # 0x6240
        MOVI             R4, 0   # 0x6244
        MOV_P            R3, 1, R4, R0, R0   # 0x6248
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x624c
        MOVI             R6, 0   # 0x6250
        MOV_P            R3, 1, R8, R0, R0   # 0x6254
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x6258
        MOVI48           R2, 2147483648   # 0x625c
        C_AND            R2, R5   # 0x6262
        LD_LOCAL         R5, 24   # 0x6264
        OR               R12, R3, R2, R0   # 0x6268
        MOV_P            R12, 1, R1, R0, R0   # 0x626c
        LD_LOCAL         R1, 40   # 0x6270
        C_SHLI           R1, 2   # 0x6274
        ADDI             R3, R1, 2560   # 0x6276
        LD_GLOBAL_IDX    R10, R0, R14, 0, 36   # 0x627a
        LD_GLOBAL_IDX    R1, R0, R14, 0, 32   # 0x627e
        LD_GLOBAL_IDX    R2, R0, R14, 0, 28   # 0x6282
        LD_GLOBAL_IDX    R4, R0, R14, 0, 24   # 0x6286
        ST_LOCAL         R4, 156   # 0x628a
        LD_LOCAL         R4, 20   # 0x628e
        LD_GLOBAL_IDX    R11, R0, R14, 0, 20   # 0x6292
        LD_GLOBAL_IDX    R8, R0, R14, 0, 16   # 0x6296
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x629a
        ST_LOCAL         R0, 40   # 0x629e
        C_MOV            R3, R10   # 0x62a2
        C_FMUL           R9, R12   # 0x62a4
        C_FMUL           R7, R12   # 0x62a6
        C_FMUL           R12, R13   # 0x62a8
L62aa:  LD_LOCAL         R0, 164   # 0x62aa
        C_FMUL           R1, R0   # 0x62ae
        LD_LOCAL         R0, 168   # 0x62b0
        FMUL             R13, R0, R2, R0   # 0x62b4
        LD_LOCAL         R0, 160   # 0x62b8
        C_FMUL           R3, R0   # 0x62bc
        SETP_LT_F_NP     P1, R0, R6, R2   # 0x62be
        MOVI             R10, 2   # 0x62c2
        ST_LOCAL         R7, 108   # 0x62c6
        ST_LOCAL         R9, 112   # 0x62ca
        ST_LOCAL         R12, 128   # 0x62ce
        ST_LOCAL         R1, 12   # 0x62d2
        BRA_PRED         5, L6332   # 0x62d6
L62da:  LD_LOCAL         R0, 132   # 0x62da
        LD_LOCAL         R1, 136   # 0x62de
        LD_LOCAL         R2, 140   # 0x62e2
        MOVI48           R9, 2147483647   # 0x62e6
L62ec:  ST_LOCAL         R11, 120   # 0x62ec
        ST_LOCAL         R8, 116   # 0x62f0
        C_FADD           R2, R13   # 0x62f4
        ST_LOCAL         R2, 140   # 0x62f6
        LD_LOCAL         R2, 12   # 0x62fa
        C_FADD           R1, R2   # 0x62fe
        ST_LOCAL         R1, 136   # 0x6300
        C_FADD           R0, R3   # 0x6304
        ST_LOCAL         R0, 132   # 0x6306
        ORI              R0, R10, 4   # 0x630a
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x630e
        MOVI48           R10, 8388607   # 0x6312
        BRA_PRED         5, L3cf6   # 0x6318
        LD_LOCAL         R0, 124   # 0x631c
        C_ADDI           R0, 1   # 0x6320
        ST_LOCAL         R0, 124   # 0x6322
        SETP_NE_NPI      P1, R0, R0, 8   # 0x6326
        BRA_PRED         1, L45dc   # 0x632a
        BRA              L3cf6   # 0x632e
L6332:  FMUL             R0, R4, R12, R0   # 0x6332
        LD_LOCAL         R6, 16   # 0x6336
        FFMA_ACC_F0      R0, R7, R6   # 0x633a
        FFMA_ACC_F0      R0, R9, R5   # 0x633c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x633e
        FNEG_F0          R2, R9, R0, R0   # 0x6342
        MOV_P            R2, 1, R9, R0, R0   # 0x6346
        ST_LOCAL         R2, 64   # 0x634a
        FNEG_F0          R2, R7, R0, R0   # 0x634e
        MOV_P            R2, 1, R7, R0, R0   # 0x6352
        ST_LOCAL         R2, 60   # 0x6356
        FNEG_F0          R14, R12, R0, R0   # 0x635a
        MOV_P            R14, 1, R12, R0, R0   # 0x635e
        LD_LOCAL         R2, 124   # 0x6362
        SETP_LT_U_NPI    P1, R0, R2, 3   # 0x6366
        ST_LOCAL         R3, 68   # 0x636a
        BRA_PRED         1, L65ee   # 0x636e
        ST_LOCAL         R0, 72   # 0x6372
        LD_LOCAL         R1, 156   # 0x6376
        C_MOV            R0, R11   # 0x637a
        SETP_LT_F_NP     P1, R0, R1, R0   # 0x637c
        C_MOV            R4, R1   # 0x6380
        MOV_P            R4, 1, R0, R0, R0   # 0x6382
        SETP_LT_F_NP     P1, R0, R1, R8   # 0x6386
        C_MOV            R2, R4   # 0x638a
        MOV_P            R2, 1, R8, R0, R0   # 0x638c
        SETP_LT_F_NP     P1, R0, R0, R8   # 0x6390
        MOV_P            R4, 1, R2, R0, R0   # 0x6394
        LD_LOCAL         R3, 172   # 0x6398
        SHLI             R2, R3, 13   # 0x639c
        C_XOR            R2, R3   # 0x63a0
        SHRI             R3, R2, 17   # 0x63a2
        C_XOR            R2, R3   # 0x63a6
        SHLI             R3, R2, 5   # 0x63a8
        C_XOR            R2, R3   # 0x63ac
        ST_LOCAL         R2, 172   # 0x63ae
        SHRI             R2, R2, 8   # 0x63b2
        CVT_F32_U32      R5, R2, R0, R0   # 0x63b6
        MOVI48           R2, 864026624   # 0x63ba
        C_FMUL           R5, R2   # 0x63c0
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x63c2
        BRA_PRED         1, L65d6   # 0x63c6
        FABS_F0          R3, R4, R0, R0   # 0x63ca
        MOVI48           R2, 1266679808   # 0x63ce
        C_FMUL           R3, R2   # 0x63d4
        MOVI48           R2, 2147483647   # 0x63d6
        C_AND            R2, R4   # 0x63dc
        MOVI48           R6, 8388608   # 0x63de
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x63e4
        ST_PRED_LOCAL    2, 232   # 0x63e8
        C_MOV            R7, R2   # 0x63ec
        MOV_P            R7, 1, R3, R0, R0   # 0x63ee
        MOVI48           R3, 8388607   # 0x63f2
        C_AND            R3, R7   # 0x63f8
        MOVI48           R6, 1065353216   # 0x63fa
        ST_LOCAL         R8, 116   # 0x6400
        OR               R8, R3, R6, R0   # 0x6404
        RCP_F32          R9, R8, R0, R0   # 0x6408
        FNEG_F0          R3, R8, R0, R0   # 0x640c
        FFMA_F0          R10, R3, R9, R6   # 0x6410
        FFMA_ACC_F0      R9, R9, R10   # 0x6414
        FFMA_F0          R10, R3, R9, R6   # 0x6416
        FFMA_ACC_F0      R9, R9, R10   # 0x641a
        FFMA_F0          R10, R3, R9, R6   # 0x641c
        FFMA_ACC_F0      R9, R10, R9   # 0x6420
        ADDI             R10, R9, -1   # 0x6422
        FSUB             R11, R9, R10, R0   # 0x6426
        ST_LOCAL         R0, 120   # 0x642a
        ST_LOCAL         R14, 80   # 0x642e
        MOVI48           R14, 1056964608   # 0x6432
        C_FMUL           R11, R14   # 0x6438
        FFMA_F0          R12, R3, R9, R6   # 0x643a
        FFMA_F0          R8, R8, R11, R12   # 0x643e
        ANDI             R11, R9, 1   # 0x6442
        SETP_NE_NPI      P2, R0, R11, 0   # 0x6446
        C_MOV            R11, R9   # 0x644a
        MOV_P            R11, 2, R10, R0, R0   # 0x644c
        ST_LOCAL         R13, 76   # 0x6450
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x6454
        C_MOV            R13, R9   # 0x6458
        MOV_P            R13, 1, R11, R0, R0   # 0x645a
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x645e
        MOV_P            R13, 1, R10, R0, R0   # 0x6462
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6466
        C_MOV            R8, R9   # 0x646a
        MOV_P            R8, 1, R13, R0, R0   # 0x646c
        ADDI             R10, R9, 1   # 0x6470
        FSUB             R9, R10, R9, R0   # 0x6474
        C_FMUL           R9, R14   # 0x6478
        C_MOV            R11, R8   # 0x647a
        MOV_P            R11, 2, R10, R0, R0   # 0x647c
        FFMA_F0          R9, R3, R9, R12   # 0x6480
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x6484
        C_MOV            R13, R8   # 0x6488
        MOV_P            R13, 1, R11, R0, R0   # 0x648a
        MOVI             R11, 0   # 0x648e
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x6492
        MOV_P            R13, 1, R10, R0, R0   # 0x6496
        MOVI             R9, 0   # 0x649a
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x649e
        MOV_P            R8, 1, R13, R0, R0   # 0x64a2
        SHRI             R7, R7, 23   # 0x64a6
        MOVI             R10, 0   # 0x64aa
        MOVI             R9, 0   # 0x64ae
        MOVI             R12, 24   # 0x64b2
        LD_PRED_LOCAL    2, 232   # 0x64b6
        MOV_P            R9, 1, R12, R0, R0   # 0x64ba
        SUB              R7, R9, R7, R0   # 0x64be
        SHRI             R9, R8, 23   # 0x64c2
        C_ADD            R7, R9   # 0x64c6
        MOVI48           R9, 4294967170   # 0x64c8
        C_SUB            R9, R7   # 0x64ce
        SETP_LT_NP       P1, R0, R12, R9   # 0x64d0
        ST_PRED_LOCAL    2, 232   # 0x64d4
        MOV_P            R9, 1, R12, R0, R0   # 0x64d8
        FFMA_F0          R11, R3, R8, R6   # 0x64dc
        MOVI48           R0, 8388607   # 0x64e0
        C_AND            R8, R0   # 0x64e6
        ADDI             R3, R9, -1   # 0x64e8
        MOVI             R13, 1   # 0x64ec
        SHL              R12, R13, R3, R0   # 0x64f0
        C_SHL            R13, R9   # 0x64f4
        MOVI48           R0, 8388608   # 0x64f6
        OR               R14, R8, R0, R0   # 0x64fc
        SHR              R3, R14, R9, R0   # 0x6500
        ADDI             R9, R13, -1   # 0x6504
        C_AND            R9, R14   # 0x6508
        LD_LOCAL         R14, 80   # 0x650a
        LD_LOCAL         R0, 120   # 0x650e
        SETP_LT_U_NP     P1, R0, R12, R9   # 0x6512
        ST_PRED_LOCAL    2, 236   # 0x6516
        LD_LOCAL         R13, 76   # 0x651a
        SETP_EQ_NP       P1, R0, R9, R12   # 0x651e
        ST_PRED_LOCAL    2, 240   # 0x6522
        LD_LOCAL         R12, 128   # 0x6526
        SHLI             R9, R7, 23   # 0x652a
        C_OR             R8, R9   # 0x652e
        ANDI             R9, R3, 1   # 0x6530
        SETP_NE_NPI      P1, R0, R9, 0   # 0x6534
        ST_PRED_LOCAL    2, 244   # 0x6538
        MOVI             R9, 0   # 0x653c
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x6540
        ST_PRED_LOCAL    2, 248   # 0x6544
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x6548
        MOVI48           R11, 2147483647   # 0x654c
        LD_PRED_LOCAL    4, 240   # 0x6552
        PAND             P1, 1, 2   # 0x6556
        LD_PRED_LOCAL    4, 244   # 0x6558
        POR              P1, 2, 1   # 0x655c
        LD_PRED_LOCAL    4, 236   # 0x655e
        PAND             P1, 2, 1   # 0x6562
        C_ADD            R8, R6   # 0x6564
        LD_PRED_LOCAL    4, 232   # 0x6566
        POR              P1, 2, 1   # 0x656a
        ADDI_P           R3, 1, R3, 1   # 0x656c
        LD_PRED_LOCAL    2, 232   # 0x6570
        MOV_P            R3, 1, R10, R0, R0   # 0x6574
        MOVI48           R6, 4294967169   # 0x6578
        SETP_LT_NP       P1, R0, R6, R7   # 0x657e
        LD_LOCAL         R9, 112   # 0x6582
        MOV_P            R3, 1, R8, R0, R0   # 0x6586
        LD_LOCAL         R8, 116   # 0x658a
        MOVI             R6, 127   # 0x658e
        SETP_LT_NP       P1, R0, R6, R7   # 0x6592
        MOVI48           R6, 2139095040   # 0x6596
        MOV_P            R3, 1, R6, R0, R0   # 0x659c
        SETP_EQ_NP       P1, R0, R2, R6   # 0x65a0
        MOV_P            R3, 1, R10, R0, R0   # 0x65a4
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x65a8
        LD_LOCAL         R7, 108   # 0x65ac
        MOV_P            R3, 1, R6, R0, R0   # 0x65b0
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x65b4
        LD_LOCAL         R6, 16   # 0x65b8
        MOVI48           R2, 2147483648   # 0x65bc
        C_AND            R2, R4   # 0x65c2
        C_OR             R2, R3   # 0x65c4
        MOV_P            R2, 1, R11, R0, R0   # 0x65c6
        C_FMUL           R8, R2   # 0x65ca
        C_FMUL           R0, R2   # 0x65cc
        C_MOV            R11, R0   # 0x65ce
        C_FMUL           R1, R2   # 0x65d0
        ST_LOCAL         R1, 156   # 0x65d2
L65d6:  SETP_LE_F_NP     P1, R0, R4, R5   # 0x65d6
        LD_LOCAL         R4, 20   # 0x65da
        LD_LOCAL         R5, 24   # 0x65de
        LD_LOCAL         R3, 68   # 0x65e2
        LD_LOCAL         R0, 72   # 0x65e6
        BRA_PRED         1, L62da   # 0x65ea
L65ee:  LD_LOCAL         R2, 160   # 0x65ee
        LD_LOCAL         R1, 156   # 0x65f2
        C_FMUL           R2, R1   # 0x65f6
        ST_LOCAL         R2, 160   # 0x65f8
        LD_LOCAL         R2, 164   # 0x65fc
        C_FMUL           R2, R11   # 0x6600
        ST_LOCAL         R2, 164   # 0x6602
        LD_LOCAL         R2, 168   # 0x6606
        C_FMUL           R2, R8   # 0x660a
        ST_LOCAL         R2, 168   # 0x660c
        LD_LOCAL         R1, 40   # 0x6610
        SETP_EQ_NPI      P1, R0, R1, 1   # 0x6614
        BRA_PRED         1, L6d7e   # 0x6618
        SETP_NE_NPI      P1, R0, R1, 0   # 0x661c
        LD_LOCAL         R10, 60   # 0x6620
        BRA_PRED         1, L6dca   # 0x6624
        ST_LOCAL         R13, 76   # 0x6628
        ST_LOCAL         R11, 120   # 0x662c
        ST_LOCAL         R8, 116   # 0x6630
        MOVI48           R4, 1065353216   # 0x6634
        MOVI48           R5, 864026624   # 0x663a
        MOVI48           R6, 3212836864   # 0x6640
        LD_LOCAL         R7, 172   # 0x6646
L664a:  SHLI             R0, R7, 13   # 0x664a
        C_XOR            R0, R7   # 0x664e
        SHRI             R1, R0, 17   # 0x6650
        C_XOR            R0, R1   # 0x6654
        SHLI             R1, R0, 5   # 0x6656
        C_XOR            R1, R0   # 0x665a
        SHLI             R0, R1, 13   # 0x665c
        C_XOR            R0, R1   # 0x6660
        SHRI             R2, R0, 17   # 0x6662
        C_XOR            R0, R2   # 0x6666
        SHLI             R2, R0, 5   # 0x6668
        XOR              R7, R2, R0, R0   # 0x666c
        C_SHRI           R1, 8   # 0x6670
        SHRI             R0, R7, 8   # 0x6672
        CVT_F32_U32      R0, R0, R0, R0   # 0x6676
        CVT_F32_U32      R1, R1, R0, R0   # 0x667a
        C_FMUL           R0, R5   # 0x667e
        C_FMUL           R1, R5   # 0x6680
        C_FADD           R0, R0   # 0x6682
        C_FADD           R1, R1   # 0x6684
        C_FADD           R0, R6   # 0x6686
        C_FADD           R1, R6   # 0x6688
        FMUL             R2, R0, R0, R0   # 0x668a
        FFMA_ACC_F0      R2, R1, R1   # 0x668e
        SETP_LE_F_NP     P1, R0, R4, R2   # 0x6690
        BRA_PRED         1, L664a   # 0x6694
        ST_LOCAL         R7, 172   # 0x6698
        FSUB             R8, R4, R2, R0   # 0x669c
        MOVI48           R11, 1266679808   # 0x66a0
        FMUL             R2, R8, R11, R0   # 0x66a6
        MOVI48           R3, 8388608   # 0x66aa
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x66b0
        C_MOV            R3, R8   # 0x66b4
        MOV_P            R3, 1, R2, R0, R0   # 0x66b6
        MOVI48           R6, 1065353216   # 0x66ba
        MOVI             R2, 0   # 0x66c0
        MOVI             R13, 24   # 0x66c4
        MOV_P            R2, 1, R13, R0, R0   # 0x66c8
        SHRI             R4, R3, 23   # 0x66cc
        SUB              R2, R4, R2, R0   # 0x66d0
        MOVI48           R4, 8388607   # 0x66d4
        C_AND            R3, R4   # 0x66da
        ADDI             R5, R2, -127   # 0x66dc
        ANDI             R2, R5, 1   # 0x66e0
        SHLI             R2, R2, 23   # 0x66e4
        C_OR             R2, R3   # 0x66e8
        C_ADD            R2, R6   # 0x66ea
        RSQRT_F32        R3, R2, R0, R0   # 0x66ec
        FMUL             R4, R2, R3, R0   # 0x66f0
        MOVI48           R9, 1056964608   # 0x66f4
        C_FMUL           R3, R9   # 0x66fa
        FNEG_F0          R7, R4, R0, R0   # 0x66fc
        FFMA_F0          R7, R7, R3, R9   # 0x6700
        FFMA_ACC_F0      R4, R4, R7   # 0x6704
        FNEG_F0          R9, R4, R0, R0   # 0x6706
        FFMA_ACC_F0      R2, R9, R4   # 0x670a
        FFMA_ACC_F0      R3, R3, R7   # 0x670c
        FFMA_F0          R2, R2, R3, R4   # 0x670e
        ST_LOCAL         R2, 24   # 0x6712
        FABS_F0          R2, R12, R0, R0   # 0x6716
        MOVI48           R3, 1036831949   # 0x671a
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x6720
        MOVI48           R3, 1065353216   # 0x6724
        MOVI             R12, 0   # 0x672a
        MOV_P            R3, 1, R12, R0, R0   # 0x672e
        MOVI             R4, 0   # 0x6732
        MOV_P            R4, 1, R6, R0, R0   # 0x6736
        FMUL             R2, R4, R14, R0   # 0x673a
        LD_LOCAL         R7, 60   # 0x673e
        FMUL             R9, R3, R7, R0   # 0x6742
        FSUB             R10, R9, R2, R0   # 0x6746
        ST_LOCAL         R10, 20   # 0x674a
        LD_LOCAL         R2, 64   # 0x674e
        C_FMUL           R3, R2   # 0x6752
        FMUL             R9, R14, R12, R0   # 0x6754
        FSUB             R3, R9, R3, R0   # 0x6758
        C_FMUL           R4, R2   # 0x675c
        FMUL             R9, R7, R12, R0   # 0x675e
        FSUB             R2, R4, R9, R0   # 0x6762
        ST_LOCAL         R2, 16   # 0x6766
        FMUL             R9, R2, R2, R0   # 0x676a
        FFMA_ACC_F0      R9, R3, R3   # 0x676e
        FFMA_ACC_F0      R9, R10, R10   # 0x6770
        FMUL             R11, R9, R11, R0   # 0x6772
        MOVI48           R10, 8388608   # 0x6776
        SETP_LT_U_NP     P1, R0, R9, R10   # 0x677c
        C_MOV            R12, R9   # 0x6780
        MOV_P            R12, 1, R11, R0, R0   # 0x6782
        MOVI             R11, 0   # 0x6786
        MOV_P            R11, 1, R13, R0, R0   # 0x678a
        SHRI             R13, R12, 23   # 0x678e
        SUB              R11, R13, R11, R0   # 0x6792
        MOVI48           R2, 8388607   # 0x6796
        C_AND            R12, R2   # 0x679c
        ADDI             R11, R11, -127   # 0x679e
        ANDI             R13, R11, 1   # 0x67a2
        SHLI             R13, R13, 23   # 0x67a6
        C_OR             R12, R13   # 0x67aa
        C_ADD            R12, R6   # 0x67ac
        RSQRT_F32        R13, R12, R0, R0   # 0x67ae
        ST_LOCAL         R14, 80   # 0x67b2
        FMUL             R14, R12, R13, R0   # 0x67b6
        MOVI48           R6, 1056964608   # 0x67ba
        C_FMUL           R13, R6   # 0x67c0
        FNEG_F0          R4, R14, R0, R0   # 0x67c2
        FFMA_F0          R4, R4, R13, R6   # 0x67c6
        FFMA_ACC_F0      R14, R14, R4   # 0x67ca
        FNEG_F0          R6, R14, R0, R0   # 0x67cc
        FFMA_F0          R6, R6, R14, R12   # 0x67d0
        FFMA_F0          R4, R13, R4, R13   # 0x67d4
        FFMA_F0          R4, R6, R4, R14   # 0x67d8
        ANDI             R5, R5, 1022   # 0x67dc
        SHLI             R5, R5, 22   # 0x67e0
        LD_LOCAL         R6, 24   # 0x67e4
        C_ADD            R5, R6   # 0x67e8
        MOVI48           R7, 2139095040   # 0x67ea
        SETP_EQ_NP       P1, R0, R8, R7   # 0x67f0
        MOV_P            R5, 1, R8, R0, R0   # 0x67f4
        MOVI48           R12, 2147483647   # 0x67f8
        AND              R13, R8, R12, R0   # 0x67fe
        ST_LOCAL         R13, 24   # 0x6802
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x6806
        MOV_P            R5, 1, R8, R0, R0   # 0x680a
        SETP_LT_NPI      P1, R0, R8, 0   # 0x680e
        C_MOV            R6, R5   # 0x6812
        MOV_P            R6, 1, R12, R0, R0   # 0x6814
        SETP_NE_NPI      P1, R0, R13, 0   # 0x6818
        MOV_P            R5, 1, R6, R0, R0   # 0x681c
        ANDI             R6, R11, 1022   # 0x6820
        SHLI             R6, R6, 22   # 0x6824
        ADD              R8, R4, R6, R0   # 0x6828
        SETP_EQ_NP       P1, R0, R9, R7   # 0x682c
        MOV_P            R8, 1, R9, R0, R0   # 0x6830
        AND              R4, R9, R12, R0   # 0x6834
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6838
        MOV_P            R8, 1, R9, R0, R0   # 0x683c
        SETP_LT_NPI      P1, R0, R9, 0   # 0x6840
        C_MOV            R6, R8   # 0x6844
        MOV_P            R6, 1, R12, R0, R0   # 0x6846
        SETP_NE_NPI      P1, R0, R4, 0   # 0x684a
        MOV_P            R8, 1, R6, R0, R0   # 0x684e
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x6852
        MOV_P            R8, 1, R12, R0, R0   # 0x6856
        AND              R9, R8, R12, R0   # 0x685a
        MOVI48           R4, 1266679808   # 0x685e
        FMUL             R4, R9, R4, R0   # 0x6864
        SETP_LT_U_NP     P1, R0, R9, R10   # 0x6868
        ST_PRED_LOCAL    2, 232   # 0x686c
        C_MOV            R12, R9   # 0x6870
        MOV_P            R12, 1, R4, R0, R0   # 0x6872
        AND              R4, R12, R2, R0   # 0x6876
        MOVI48           R2, 1065353216   # 0x687a
        C_OR             R4, R2   # 0x6880
        RCP_F32          R6, R4, R0, R0   # 0x6882
        FNEG_F0          R11, R4, R0, R0   # 0x6886
        FFMA_F0          R13, R11, R6, R2   # 0x688a
        FFMA_ACC_F0      R6, R6, R13   # 0x688e
        FFMA_F0          R13, R11, R6, R2   # 0x6890
        FFMA_ACC_F0      R6, R6, R13   # 0x6894
        FFMA_F0          R13, R11, R6, R2   # 0x6896
        FFMA_ACC_F0      R6, R13, R6   # 0x689a
        ADDI             R13, R6, -1   # 0x689c
        FSUB             R14, R6, R13, R0   # 0x68a0
        MOVI48           R10, 1056964608   # 0x68a4
        C_FMUL           R14, R10   # 0x68aa
        FFMA_ACC_F0      R2, R11, R6   # 0x68ac
        FFMA_F0          R4, R4, R14, R2   # 0x68ae
        ANDI             R14, R6, 1   # 0x68b2
        SETP_NE_NPI      P2, R0, R14, 0   # 0x68b6
        C_MOV            R14, R6   # 0x68ba
        MOV_P            R14, 2, R13, R0, R0   # 0x68bc
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x68c0
        C_MOV            R7, R6   # 0x68c4
        MOV_P            R7, 1, R14, R0, R0   # 0x68c6
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x68ca
        MOV_P            R7, 1, R13, R0, R0   # 0x68ce
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x68d2
        C_MOV            R13, R6   # 0x68d6
        MOV_P            R13, 1, R7, R0, R0   # 0x68d8
        ADDI             R4, R6, 1   # 0x68dc
        FSUB             R6, R4, R6, R0   # 0x68e0
        C_MOV            R7, R13   # 0x68e4
        MOV_P            R7, 2, R4, R0, R0   # 0x68e6
        C_FMUL           R6, R10   # 0x68ea
        FFMA_F0          R6, R11, R6, R2   # 0x68ec
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x68f0
        C_MOV            R14, R13   # 0x68f4
        MOV_P            R14, 1, R7, R0, R0   # 0x68f6
        MOVI             R7, 0   # 0x68fa
        SETP_LT_F_NP     P1, R0, R7, R6   # 0x68fe
        MOV_P            R14, 1, R4, R0, R0   # 0x6902
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x6906
        MOV_P            R13, 1, R14, R0, R0   # 0x690a
        SHRI             R2, R12, 23   # 0x690e
        MOVI             R4, 0   # 0x6912
        MOVI             R6, 24   # 0x6916
        LD_PRED_LOCAL    2, 232   # 0x691a
        MOV_P            R4, 1, R6, R0, R0   # 0x691e
        SUB              R2, R4, R2, R0   # 0x6922
        SHRI             R4, R13, 23   # 0x6926
        ADD              R12, R4, R2, R0   # 0x692a
        MOVI48           R2, 4294967170   # 0x692e
        C_SUB            R2, R12   # 0x6934
        SETP_LT_NP       P1, R0, R6, R2   # 0x6936
        ST_PRED_LOCAL    2, 232   # 0x693a
        MOV_P            R2, 1, R6, R0, R0   # 0x693e
        MOVI             R14, 1   # 0x6942
        SHL              R4, R14, R2, R0   # 0x6946
        ADDI             R4, R4, -1   # 0x694a
        MOVI48           R10, 1065353216   # 0x694e
        FFMA_F0          R6, R11, R13, R10   # 0x6954
        MOVI48           R7, 8388607   # 0x6958
        C_AND            R7, R13   # 0x695e
        MOVI48           R11, 8388608   # 0x6960
        C_OR             R11, R7   # 0x6966
        C_AND            R4, R11   # 0x6968
        C_SHR            R11, R2   # 0x696a
        ADDI             R2, R2, -1   # 0x696c
        SHL              R2, R14, R2, R0   # 0x6970
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x6974
        ST_PRED_LOCAL    2, 236   # 0x6978
        SETP_EQ_NP       P1, R0, R4, R2   # 0x697c
        ST_PRED_LOCAL    2, 240   # 0x6980
        SHLI             R2, R12, 23   # 0x6984
        C_OR             R2, R7   # 0x6988
        ANDI             R4, R11, 1   # 0x698a
        SETP_NE_NPI      P1, R0, R4, 0   # 0x698e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6992
        PAND             P1, 2, 1   # 0x6996
        MOVI             R4, 0   # 0x6998
        SETP_LT_F_NP     P2, R0, R4, R6   # 0x699c
        POR              P1, 2, 1   # 0x69a0
        LD_PRED_LOCAL    4, 236   # 0x69a2
        PAND             P1, 2, 1   # 0x69a6
        LD_PRED_LOCAL    4, 232   # 0x69a8
        POR              P1, 2, 1   # 0x69ac
        ADDI_P           R11, 1, R11, 1   # 0x69ae
        MOVI             R6, 0   # 0x69b2
        LD_PRED_LOCAL    2, 232   # 0x69b6
        MOV_P            R11, 1, R6, R0, R0   # 0x69ba
        C_ADD            R2, R10   # 0x69be
        MOVI48           R4, 4294967169   # 0x69c0
        SETP_LT_NP       P1, R0, R4, R12   # 0x69c6
        MOV_P            R11, 1, R2, R0, R0   # 0x69ca
        MOVI             R2, 127   # 0x69ce
        SETP_LT_NP       P1, R0, R2, R12   # 0x69d2
        MOVI48           R4, 2139095040   # 0x69d6
        MOV_P            R11, 1, R4, R0, R0   # 0x69dc
        SETP_EQ_NP       P1, R0, R9, R4   # 0x69e0
        MOV_P            R11, 1, R6, R0, R0   # 0x69e4
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x69e8
        MOV_P            R11, 1, R4, R0, R0   # 0x69ec
        MOVI48           R2, 2147483648   # 0x69f0
        C_AND            R2, R8   # 0x69f6
        C_OR             R2, R11   # 0x69f8
        SETP_LT_U_NP     P1, R0, R4, R9   # 0x69fa
        MOVI48           R12, 2139095040   # 0x69fe
        MOVI48           R14, 2147483647   # 0x6a04
        MOV_P            R2, 1, R14, R0, R0   # 0x6a0a
        LD_LOCAL         R13, 20   # 0x6a0e
        C_FMUL           R13, R2   # 0x6a12
        C_FMUL           R3, R2   # 0x6a14
        LD_LOCAL         R4, 16   # 0x6a16
        C_FMUL           R2, R4   # 0x6a1a
        LD_LOCAL         R9, 60   # 0x6a1c
        FMUL             R4, R9, R2, R0   # 0x6a20
        LD_LOCAL         R10, 80   # 0x6a24
        FMUL             R6, R10, R3, R0   # 0x6a28
        FSUB             R4, R6, R4, R0   # 0x6a2c
        FMUL             R6, R10, R13, R0   # 0x6a30
        LD_LOCAL         R8, 64   # 0x6a34
        FMUL             R7, R8, R2, R0   # 0x6a38
        FSUB             R6, R7, R6, R0   # 0x6a3c
        FMUL             R7, R8, R3, R0   # 0x6a40
        C_MOV            R11, R8   # 0x6a44
        FMUL             R8, R9, R13, R0   # 0x6a46
        FSUB             R7, R8, R7, R0   # 0x6a4a
        C_FMUL           R13, R1   # 0x6a4e
        C_FMUL           R3, R1   # 0x6a50
        C_FMUL           R2, R1   # 0x6a52
        FFMA_F0          R1, R7, R0, R2   # 0x6a54
        FFMA_F0          R2, R6, R0, R3   # 0x6a58
        FFMA_F0          R0, R4, R0, R13   # 0x6a5c
        MOVI48           R3, 953267991   # 0x6a60
        LD_LOCAL         R4, 56   # 0x6a66
        FFMA_ACC_F0      R4, R11, R3   # 0x6a6a
        ST_LOCAL         R4, 28   # 0x6a6c
        LD_LOCAL         R4, 52   # 0x6a70
        FFMA_ACC_F0      R4, R9, R3   # 0x6a74
        ST_LOCAL         R4, 32   # 0x6a76
        LD_LOCAL         R4, 48   # 0x6a7a
        FFMA_F0          R3, R10, R3, R4   # 0x6a7e
        ST_LOCAL         R3, 36   # 0x6a82
        LD_LOCAL         R3, 24   # 0x6a86
        SETP_LT_U_NP     P1, R0, R12, R3   # 0x6a8a
        MOV_P            R5, 1, R14, R0, R0   # 0x6a8e
        FFMA_F0          R14, R11, R5, R0   # 0x6a92
        FFMA_F0          R0, R9, R5, R2   # 0x6a96
        FFMA_ACC_F0      R1, R10, R5   # 0x6a9a
        ST_LOCAL         R1, 20   # 0x6a9c
        MOVI             R10, 0   # 0x6aa0
        FMUL             R1, R1, R1, R0   # 0x6aa4
        FFMA_ACC_F0      R1, R0, R0   # 0x6aa8
        FFMA_F0          R2, R14, R14, R1   # 0x6aaa
        MOVI48           R11, 1266679808   # 0x6aae
        FMUL             R1, R2, R11, R0   # 0x6ab4
        MOVI48           R8, 8388608   # 0x6ab8
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x6abe
        C_MOV            R3, R2   # 0x6ac2
        MOV_P            R3, 1, R1, R0, R0   # 0x6ac4
        MOVI             R1, 0   # 0x6ac8
        MOVI             R4, 24   # 0x6acc
        MOV_P            R1, 1, R4, R0, R0   # 0x6ad0
        SHRI             R4, R3, 23   # 0x6ad4
        SUB              R1, R4, R1, R0   # 0x6ad8
        MOVI48           R9, 8388607   # 0x6adc
        C_AND            R3, R9   # 0x6ae2
        ADDI             R1, R1, -127   # 0x6ae4
        ANDI             R4, R1, 1   # 0x6ae8
        SHLI             R4, R4, 23   # 0x6aec
        C_OR             R3, R4   # 0x6af0
        MOVI48           R4, 1065353216   # 0x6af2
        C_ADD            R3, R4   # 0x6af8
        RSQRT_F32        R4, R3, R0, R0   # 0x6afa
        FMUL             R5, R3, R4, R0   # 0x6afe
        MOVI48           R7, 1056964608   # 0x6b02
        C_FMUL           R4, R7   # 0x6b08
        FNEG_F0          R6, R5, R0, R0   # 0x6b0a
        FFMA_F0          R6, R6, R4, R7   # 0x6b0e
        MOVI48           R13, 1056964608   # 0x6b12
        FFMA_ACC_F0      R5, R5, R6   # 0x6b18
        FNEG_F0          R7, R5, R0, R0   # 0x6b1a
        FFMA_ACC_F0      R3, R7, R5   # 0x6b1e
        FFMA_ACC_F0      R4, R4, R6   # 0x6b20
        FFMA_F0          R3, R3, R4, R5   # 0x6b22
        ANDI             R1, R1, 1022   # 0x6b26
        SHLI             R1, R1, 22   # 0x6b2a
        C_ADD            R1, R3   # 0x6b2e
        SETP_EQ_NP       P1, R0, R2, R12   # 0x6b30
        MOV_P            R1, 1, R2, R0, R0   # 0x6b34
        MOVI48           R5, 2147483647   # 0x6b38
        AND              R3, R2, R5, R0   # 0x6b3e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x6b42
        MOV_P            R1, 1, R2, R0, R0   # 0x6b46
        SETP_LT_NPI      P1, R0, R2, 0   # 0x6b4a
        C_MOV            R2, R1   # 0x6b4e
        MOV_P            R2, 1, R5, R0, R0   # 0x6b50
        SETP_NE_NPI      P1, R0, R3, 0   # 0x6b54
        MOV_P            R1, 1, R2, R0, R0   # 0x6b58
        SETP_LT_U_NP     P1, R0, R12, R3   # 0x6b5c
        MOV_P            R1, 1, R5, R0, R0   # 0x6b60
        AND              R2, R1, R5, R0   # 0x6b64
        FMUL             R3, R2, R11, R0   # 0x6b68
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x6b6c
        ST_PRED_LOCAL    2, 232   # 0x6b70
        C_MOV            R4, R2   # 0x6b74
        MOV_P            R4, 1, R3, R0, R0   # 0x6b76
        AND              R3, R4, R9, R0   # 0x6b7a
        MOVI48           R9, 1065353216   # 0x6b7e
        OR               R5, R3, R9, R0   # 0x6b84
        RCP_F32          R6, R5, R0, R0   # 0x6b88
        FNEG_F0          R3, R5, R0, R0   # 0x6b8c
        FFMA_F0          R7, R3, R6, R9   # 0x6b90
        FFMA_ACC_F0      R6, R6, R7   # 0x6b94
        FFMA_F0          R7, R3, R6, R9   # 0x6b96
        FFMA_ACC_F0      R6, R6, R7   # 0x6b9a
        FFMA_F0          R7, R3, R6, R9   # 0x6b9c
        FFMA_ACC_F0      R6, R7, R6   # 0x6ba0
        ADDI             R7, R6, -1   # 0x6ba2
        FSUB             R8, R6, R7, R0   # 0x6ba6
        C_FMUL           R8, R13   # 0x6baa
        FFMA_ACC_F0      R9, R3, R6   # 0x6bac
        FFMA_F0          R5, R5, R8, R9   # 0x6bae
        ANDI             R8, R6, 1   # 0x6bb2
        SETP_NE_NPI      P2, R0, R8, 0   # 0x6bb6
        C_MOV            R8, R6   # 0x6bba
        MOV_P            R8, 2, R7, R0, R0   # 0x6bbc
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x6bc0
        C_MOV            R11, R6   # 0x6bc4
        MOV_P            R11, 1, R8, R0, R0   # 0x6bc6
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x6bca
        MOV_P            R11, 1, R7, R0, R0   # 0x6bce
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x6bd2
        C_MOV            R5, R6   # 0x6bd6
        MOV_P            R5, 1, R11, R0, R0   # 0x6bd8
        ADDI             R7, R6, 1   # 0x6bdc
        FSUB             R6, R7, R6, R0   # 0x6be0
        C_FMUL           R6, R13   # 0x6be4
        C_MOV            R8, R5   # 0x6be6
        MOV_P            R8, 2, R7, R0, R0   # 0x6be8
        FFMA_F0          R6, R3, R6, R9   # 0x6bec
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6bf0
        C_MOV            R11, R5   # 0x6bf4
        MOV_P            R11, 1, R8, R0, R0   # 0x6bf6
        MOVI             R8, 0   # 0x6bfa
        SETP_LT_F_NP     P1, R0, R8, R6   # 0x6bfe
        MOV_P            R11, 1, R7, R0, R0   # 0x6c02
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x6c06
        MOVI             R13, 0   # 0x6c0a
        MOV_P            R5, 1, R11, R0, R0   # 0x6c0e
        SHRI             R4, R4, 23   # 0x6c12
        MOVI             R6, 0   # 0x6c16
        MOVI             R7, 24   # 0x6c1a
        LD_PRED_LOCAL    2, 232   # 0x6c1e
        MOV_P            R6, 1, R7, R0, R0   # 0x6c22
        SUB              R4, R6, R4, R0   # 0x6c26
        SHRI             R6, R5, 23   # 0x6c2a
        C_ADD            R4, R6   # 0x6c2e
        MOVI48           R6, 4294967170   # 0x6c30
        C_SUB            R6, R4   # 0x6c36
        SETP_LT_NP       P1, R0, R7, R6   # 0x6c38
        ST_PRED_LOCAL    2, 232   # 0x6c3c
        MOVI             R7, 24   # 0x6c40
        MOV_P            R6, 1, R7, R0, R0   # 0x6c44
        MOVI48           R7, 1065353216   # 0x6c48
        FFMA_ACC_F0      R7, R3, R5   # 0x6c4e
        MOVI48           R12, 1065353216   # 0x6c50
        MOVI48           R3, 8388607   # 0x6c56
        C_AND            R5, R3   # 0x6c5c
        ADDI             R3, R6, -1   # 0x6c5e
        MOVI             R9, 1   # 0x6c62
        SHL              R8, R9, R3, R0   # 0x6c66
        C_SHL            R9, R6   # 0x6c6a
        MOVI48           R3, 8388608   # 0x6c6c
        OR               R11, R5, R3, R0   # 0x6c72
        SHR              R3, R11, R6, R0   # 0x6c76
        ADDI             R6, R9, -1   # 0x6c7a
        C_AND            R6, R11   # 0x6c7e
        MOVI48           R11, 2147483647   # 0x6c80
        SETP_LT_U_NP     P1, R0, R8, R6   # 0x6c86
        ST_PRED_LOCAL    2, 236   # 0x6c8a
        SETP_EQ_NP       P1, R0, R6, R8   # 0x6c8e
        ST_PRED_LOCAL    2, 240   # 0x6c92
        SHLI             R6, R4, 23   # 0x6c96
        C_OR             R5, R6   # 0x6c9a
        ANDI             R6, R3, 1   # 0x6c9c
        SETP_NE_NPI      P1, R0, R6, 0   # 0x6ca0
        ST_PRED_LOCAL    2, 244   # 0x6ca4
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x6ca8
        ST_PRED_LOCAL    2, 248   # 0x6cac
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x6cb0
        LD_PRED_LOCAL    4, 240   # 0x6cb4
        PAND             P1, 1, 2   # 0x6cb8
        LD_PRED_LOCAL    4, 244   # 0x6cba
        POR              P1, 2, 1   # 0x6cbe
        LD_PRED_LOCAL    4, 236   # 0x6cc0
        PAND             P1, 2, 1   # 0x6cc4
        C_ADD            R5, R12   # 0x6cc6
        LD_PRED_LOCAL    4, 232   # 0x6cc8
        POR              P1, 2, 1   # 0x6ccc
        ADDI_P           R3, 1, R3, 1   # 0x6cce
        LD_PRED_LOCAL    2, 232   # 0x6cd2
        MOV_P            R3, 1, R10, R0, R0   # 0x6cd6
        MOVI48           R6, 4294967169   # 0x6cda
        SETP_LT_NP       P1, R0, R6, R4   # 0x6ce0
        MOV_P            R3, 1, R5, R0, R0   # 0x6ce4
        C_MOV            R5, R14   # 0x6ce8
        MOVI             R6, 127   # 0x6cea
        SETP_LT_NP       P1, R0, R6, R4   # 0x6cee
        MOVI48           R6, 2139095040   # 0x6cf2
        MOV_P            R3, 1, R6, R0, R0   # 0x6cf8
        SETP_EQ_NP       P1, R0, R2, R6   # 0x6cfc
        MOV_P            R3, 1, R10, R0, R0   # 0x6d00
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6d04
        MOV_P            R3, 1, R6, R0, R0   # 0x6d08
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x6d0c
        MOVI48           R2, 2147483648   # 0x6d10
        C_AND            R1, R2   # 0x6d16
        C_OR             R1, R3   # 0x6d18
        MOV_P            R1, 1, R11, R0, R0   # 0x6d1a
        C_FMUL           R5, R1   # 0x6d1e
        C_FMUL           R0, R1   # 0x6d20
        ST_LOCAL         R0, 16   # 0x6d22
        LD_LOCAL         R0, 20   # 0x6d26
        C_FMUL           R1, R0   # 0x6d2a
        MOVI48           R9, 2147483647   # 0x6d2c
        ST_LOCAL         R1, 20   # 0x6d32
        LD_LOCAL         R0, 132   # 0x6d36
        LD_LOCAL         R1, 136   # 0x6d3a
        LD_LOCAL         R2, 140   # 0x6d3e
        LD_LOCAL         R8, 116   # 0x6d42
        LD_LOCAL         R11, 120   # 0x6d46
        LD_LOCAL         R3, 68   # 0x6d4a
        LD_LOCAL         R13, 76   # 0x6d4e
        BRA              L62ec   # 0x6d52
L6d56:  MOVI48           R9, 1065353216   # 0x6d56
        MOVI             R12, 0   # 0x6d5c
        MOVI48           R8, 1061158912   # 0x6d60
        MOVI48           R11, 1061158912   # 0x6d66
        MOVI48           R0, 1061158912   # 0x6d6c
        ST_LOCAL         R0, 156   # 0x6d72
        MOVI             R7, 0   # 0x6d76
        BRA              L5f68   # 0x6d7a
L6d7e:  MOVI48           R1, 953267991   # 0x6d7e
        LD_LOCAL         R2, 56   # 0x6d84
        LD_LOCAL         R10, 64   # 0x6d88
        FFMA_ACC_F0      R2, R10, R1   # 0x6d8c
        ST_LOCAL         R2, 28   # 0x6d8e
        LD_LOCAL         R2, 52   # 0x6d92
        LD_LOCAL         R10, 60   # 0x6d96
        FFMA_ACC_F0      R2, R10, R1   # 0x6d9a
        ST_LOCAL         R2, 32   # 0x6d9c
        LD_LOCAL         R2, 48   # 0x6da0
        FFMA_F0          R1, R14, R1, R2   # 0x6da4
        ST_LOCAL         R1, 36   # 0x6da8
        MOVI48           R1, 3221225472   # 0x6dac
        C_FMUL           R0, R1   # 0x6db2
        FFMA_ACC_F0      R5, R9, R0   # 0x6db4
        FFMA_ACC_F0      R6, R7, R0   # 0x6db6
        ST_LOCAL         R6, 16   # 0x6db8
        FFMA_ACC_F0      R4, R12, R0   # 0x6dbc
        ST_LOCAL         R4, 20   # 0x6dbe
        MOVI             R10, 0   # 0x6dc2
        BRA              L62da   # 0x6dc6
L6dca:  SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6dca
        MOVI48           R3, 1074790400   # 0x6dce
        MOVI48           R1, 1055100474   # 0x6dd4
        MOV_P            R3, 1, R1, R0, R0   # 0x6dda
        FMUL             R1, R4, R14, R0   # 0x6dde
        FFMA_ACC_F0      R1, R6, R10   # 0x6de2
        LD_LOCAL         R2, 64   # 0x6de4
        FFMA_F0          R2, R5, R2, R1   # 0x6de8
        MOVI48           R1, 3221225472   # 0x6dec
        FMUL             R1, R0, R1, R0   # 0x6df2
        ST_LOCAL         R0, 72   # 0x6df6
        FFMA_F0          R0, R9, R1, R5   # 0x6dfa
        ST_LOCAL         R0, 40   # 0x6dfe
        FFMA_F0          R0, R7, R1, R6   # 0x6e02
        ST_LOCAL         R0, 84   # 0x6e06
        FFMA_F0          R0, R12, R1, R4   # 0x6e0a
        ST_LOCAL         R0, 88   # 0x6e0e
        C_MOV            R1, R4   # 0x6e12
        ST_LOCAL         R2, 28   # 0x6e14
        FMUL             R4, R2, R2, R0   # 0x6e18
        MOVI48           R0, 1065353216   # 0x6e1c
        FSUB             R4, R0, R4, R0   # 0x6e22
        C_FMUL           R4, R3   # 0x6e26
        FSUB             R4, R0, R4, R0   # 0x6e28
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x6e2c
        PXOR             P1, 1, 0   # 0x6e30
        BRA_PRED         5, L7508   # 0x6e32
        ST_LOCAL         R14, 80   # 0x6e36
        ST_LOCAL         R13, 76   # 0x6e3a
        ST_LOCAL         R11, 120   # 0x6e3e
        ST_LOCAL         R8, 116   # 0x6e42
        MOVI48           R8, 1065353216   # 0x6e46
        MOVI48           R0, 1266679808   # 0x6e4c
        FMUL             R3, R4, R0, R0   # 0x6e52
        MOVI48           R0, 8388608   # 0x6e56
        C_MOV            R2, R4   # 0x6e5c
        SETP_LT_U_NP     P1, R0, R2, R0   # 0x6e5e
        C_MOV            R4, R2   # 0x6e62
        MOV_P            R4, 1, R3, R0, R0   # 0x6e64
        MOVI             R3, 0   # 0x6e68
        MOVI             R0, 24   # 0x6e6c
        MOV_P            R3, 1, R0, R0, R0   # 0x6e70
        C_MOV            R14, R5   # 0x6e74
        SHRI             R5, R4, 23   # 0x6e76
        SUB              R3, R5, R3, R0   # 0x6e7a
        MOVI48           R0, 8388607   # 0x6e7e
        C_AND            R4, R0   # 0x6e84
        ADDI             R3, R3, -127   # 0x6e86
        ANDI             R5, R3, 1   # 0x6e8a
        SHLI             R5, R5, 23   # 0x6e8e
        C_OR             R4, R5   # 0x6e92
        C_ADD            R4, R8   # 0x6e94
        RSQRT_F32        R5, R4, R0, R0   # 0x6e96
        C_MOV            R10, R6   # 0x6e9a
        FMUL             R6, R4, R5, R0   # 0x6e9c
        MOVI48           R0, 1056964608   # 0x6ea0
        C_FMUL           R5, R0   # 0x6ea6
        C_MOV            R11, R7   # 0x6ea8
        FNEG_F0          R7, R6, R0, R0   # 0x6eaa
        FFMA_F0          R7, R7, R5, R0   # 0x6eae
        FFMA_ACC_F0      R6, R6, R7   # 0x6eb2
        FNEG_F0          R8, R6, R0, R0   # 0x6eb4
        FFMA_ACC_F0      R4, R8, R6   # 0x6eb8
        FFMA_ACC_F0      R5, R5, R7   # 0x6eba
        FFMA_F0          R4, R4, R5, R6   # 0x6ebc
        ANDI             R3, R3, 1022   # 0x6ec0
        SHLI             R3, R3, 22   # 0x6ec4
        C_ADD            R3, R4   # 0x6ec8
        MOVI48           R13, 2139095040   # 0x6eca
        SETP_EQ_NP       P1, R0, R2, R13   # 0x6ed0
        MOV_P            R3, 1, R2, R0, R0   # 0x6ed4
        MOVI48           R7, 2147483647   # 0x6ed8
        AND              R4, R2, R7, R0   # 0x6ede
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6ee2
        MOV_P            R3, 1, R2, R0, R0   # 0x6ee6
        ST_LOCAL         R2, 96   # 0x6eea
        SETP_LT_NPI      P1, R0, R2, 0   # 0x6eee
        C_MOV            R5, R3   # 0x6ef2
        MOV_P            R5, 1, R7, R0, R0   # 0x6ef4
        SETP_NE_NPI      P1, R0, R4, 0   # 0x6ef8
        MOV_P            R3, 1, R5, R0, R0   # 0x6efc
        LD_LOCAL         R0, 72   # 0x6f00
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6f04
        MOVI48           R0, 1069547520   # 0x6f08
        MOVI48           R5, 1059760811   # 0x6f0e
        MOV_P            R0, 1, R5, R0, R0   # 0x6f14
        POR              P2, 1, 1   # 0x6f18
        ST_PRED_LOCAL    4, 228   # 0x6f1a
        SETP_LT_U_NP     P1, R0, R13, R4   # 0x6f1e
        MOV_P            R3, 1, R7, R0, R0   # 0x6f22
        C_FMUL           R1, R0   # 0x6f26
        C_FMUL           R10, R0   # 0x6f28
        C_FMUL           R14, R0   # 0x6f2a
        LD_LOCAL         R2, 28   # 0x6f2c
        C_FMUL           R0, R2   # 0x6f30
        C_FADD           R0, R3   # 0x6f32
        FNEG_F0          R3, R0, R0, R0   # 0x6f34
        MOV_P            R3, 2, R0, R0, R0   # 0x6f38
        FMUL             R0, R9, R3, R0   # 0x6f3c
        FSUB             R6, R14, R0, R0   # 0x6f40
        ST_LOCAL         R6, 16   # 0x6f44
        FMUL             R0, R11, R3, R0   # 0x6f48
        FSUB             R5, R10, R0, R0   # 0x6f4c
        C_FMUL           R3, R12   # 0x6f50
        FSUB             R2, R1, R3, R0   # 0x6f52
        FMUL             R4, R2, R2, R0   # 0x6f56
        FFMA_ACC_F0      R4, R5, R5   # 0x6f5a
        FFMA_F0          R7, R6, R6, R4   # 0x6f5c
        MOVI48           R14, 1266679808   # 0x6f60
        FMUL             R4, R7, R14, R0   # 0x6f66
        MOVI48           R1, 8388608   # 0x6f6a
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x6f70
        C_MOV            R6, R7   # 0x6f74
        MOV_P            R6, 1, R4, R0, R0   # 0x6f76
        MOVI             R4, 0   # 0x6f7a
        MOVI             R0, 24   # 0x6f7e
        MOV_P            R4, 1, R0, R0, R0   # 0x6f82
        SHRI             R8, R6, 23   # 0x6f86
        SUB              R4, R8, R4, R0   # 0x6f8a
        MOVI48           R3, 8388607   # 0x6f8e
        C_AND            R6, R3   # 0x6f94
        ADDI             R4, R4, -127   # 0x6f96
        ANDI             R8, R4, 1   # 0x6f9a
        SHLI             R8, R8, 23   # 0x6f9e
        C_OR             R6, R8   # 0x6fa2
        MOVI48           R0, 1065353216   # 0x6fa4
        C_ADD            R6, R0   # 0x6faa
        RSQRT_F32        R8, R6, R0, R0   # 0x6fac
        FMUL             R9, R6, R8, R0   # 0x6fb0
        MOVI48           R0, 1056964608   # 0x6fb4
        C_FMUL           R8, R0   # 0x6fba
        FNEG_F0          R10, R9, R0, R0   # 0x6fbc
        FFMA_F0          R10, R10, R8, R0   # 0x6fc0
        FFMA_ACC_F0      R9, R9, R10   # 0x6fc4
        MOVI48           R0, 2147483647   # 0x6fc6
        FNEG_F0          R11, R9, R0, R0   # 0x6fcc
        FFMA_ACC_F0      R6, R11, R9   # 0x6fd0
        FFMA_ACC_F0      R8, R8, R10   # 0x6fd2
        FFMA_F0          R6, R6, R8, R9   # 0x6fd4
        ANDI             R4, R4, 1022   # 0x6fd8
        SHLI             R4, R4, 22   # 0x6fdc
        C_ADD            R4, R6   # 0x6fe0
        SETP_EQ_NP       P1, R0, R7, R13   # 0x6fe2
        MOV_P            R4, 1, R7, R0, R0   # 0x6fe6
        AND              R6, R7, R0, R0   # 0x6fea
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x6fee
        MOV_P            R4, 1, R7, R0, R0   # 0x6ff2
        SETP_LT_NPI      P1, R0, R7, 0   # 0x6ff6
        C_MOV            R7, R4   # 0x6ffa
        MOV_P            R7, 1, R0, R0, R0   # 0x6ffc
        SETP_NE_NPI      P1, R0, R6, 0   # 0x7000
        MOV_P            R4, 1, R7, R0, R0   # 0x7004
        SETP_LT_U_NP     P1, R0, R13, R6   # 0x7008
        MOV_P            R4, 1, R0, R0, R0   # 0x700c
        AND              R7, R4, R0, R0   # 0x7010
        FMUL             R6, R7, R14, R0   # 0x7014
        SETP_LT_U_NP     P1, R0, R7, R1   # 0x7018
        ST_PRED_LOCAL    2, 236   # 0x701c
        C_MOV            R9, R7   # 0x7020
        MOV_P            R9, 1, R6, R0, R0   # 0x7022
        AND              R6, R9, R3, R0   # 0x7026
        MOVI48           R0, 1065353216   # 0x702a
        C_OR             R6, R0   # 0x7030
        RCP_F32          R10, R6, R0, R0   # 0x7032
        FNEG_F0          R8, R6, R0, R0   # 0x7036
        FFMA_F0          R11, R8, R10, R0   # 0x703a
        FFMA_ACC_F0      R10, R10, R11   # 0x703e
        FFMA_F0          R11, R8, R10, R0   # 0x7040
        FFMA_ACC_F0      R10, R10, R11   # 0x7044
        FFMA_F0          R11, R8, R10, R0   # 0x7046
        FFMA_F0          R11, R11, R10, R10   # 0x704a
        ADDI             R10, R11, -1   # 0x704e
        FSUB             R12, R11, R10, R0   # 0x7052
        MOVI48           R1, 1056964608   # 0x7056
        C_FMUL           R12, R1   # 0x705c
        MOVI48           R3, 1056964608   # 0x705e
        FFMA_F0          R13, R8, R11, R0   # 0x7064
        FFMA_F0          R6, R6, R12, R13   # 0x7068
        ANDI             R12, R11, 1   # 0x706c
        SETP_NE_NPI      P1, R0, R12, 0   # 0x7070
        C_MOV            R12, R11   # 0x7074
        MOV_P            R12, 1, R10, R0, R0   # 0x7076
        MOVI             R1, 1   # 0x707a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x707e
        C_MOV            R14, R11   # 0x7082
        MOV_P            R14, 2, R12, R0, R0   # 0x7084
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x7088
        MOV_P            R14, 2, R10, R0, R0   # 0x708c
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x7090
        C_MOV            R10, R11   # 0x7094
        MOV_P            R10, 2, R14, R0, R0   # 0x7096
        ADDI             R6, R11, 1   # 0x709a
        FSUB             R11, R6, R11, R0   # 0x709e
        C_MOV            R12, R10   # 0x70a2
        MOV_P            R12, 1, R6, R0, R0   # 0x70a4
        C_FMUL           R11, R3   # 0x70a8
        FFMA_F0          R11, R8, R11, R13   # 0x70aa
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x70ae
        C_MOV            R14, R10   # 0x70b2
        MOV_P            R14, 1, R12, R0, R0   # 0x70b4
        MOVI             R0, 0   # 0x70b8
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x70bc
        MOV_P            R14, 1, R6, R0, R0   # 0x70c0
        SETP_LT_F_NP     P1, R0, R0, R13   # 0x70c4
        MOVI             R3, 0   # 0x70c8
        MOV_P            R10, 1, R14, R0, R0   # 0x70cc
        SHRI             R6, R9, 23   # 0x70d0
        MOVI             R9, 0   # 0x70d4
        MOVI             R12, 24   # 0x70d8
        LD_PRED_LOCAL    2, 236   # 0x70dc
        MOV_P            R9, 1, R12, R0, R0   # 0x70e0
        SUB              R6, R9, R6, R0   # 0x70e4
        SHRI             R9, R10, 23   # 0x70e8
        ADD              R11, R9, R6, R0   # 0x70ec
        MOVI48           R0, 4294967170   # 0x70f0
        SUB              R6, R0, R11, R0   # 0x70f6
        SETP_LT_NP       P1, R0, R12, R6   # 0x70fa
        ST_PRED_LOCAL    2, 236   # 0x70fe
        MOVI             R0, 24   # 0x7102
        MOV_P            R6, 1, R0, R0, R0   # 0x7106
        ADDI             R9, R6, -1   # 0x710a
        SHL              R12, R1, R9, R0   # 0x710e
        SHL              R13, R1, R6, R0   # 0x7112
        MOVI48           R0, 8388607   # 0x7116
        AND              R14, R10, R0, R0   # 0x711c
        MOVI48           R0, 8388608   # 0x7120
        OR               R1, R14, R0, R0   # 0x7126
        SHR              R9, R1, R6, R0   # 0x712a
        ADDI             R6, R13, -1   # 0x712e
        MOVI48           R13, 1056964608   # 0x7132
        C_AND            R1, R6   # 0x7138
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x713a
        ST_PRED_LOCAL    2, 240   # 0x713e
        SETP_EQ_NP       P1, R0, R1, R12   # 0x7142
        ST_PRED_LOCAL    2, 244   # 0x7146
        SHLI             R1, R11, 23   # 0x714a
        C_OR             R1, R14   # 0x714e
        MOVI48           R0, 1065353216   # 0x7150
        FFMA_F0          R6, R8, R10, R0   # 0x7156
        ANDI             R8, R9, 1   # 0x715a
        SETP_NE_NPI      P1, R0, R8, 0   # 0x715e
        ST_PRED_LOCAL    2, 248   # 0x7162
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x7166
        ST_PRED_LOCAL    2, 252   # 0x716a
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x716e
        LD_PRED_LOCAL    4, 244   # 0x7172
        PAND             P1, 1, 2   # 0x7176
        LD_PRED_LOCAL    4, 248   # 0x7178
        POR              P1, 2, 1   # 0x717c
        LD_PRED_LOCAL    4, 240   # 0x717e
        PAND             P1, 2, 1   # 0x7182
        C_ADD            R1, R0   # 0x7184
        MOVI48           R8, 1065353216   # 0x7186
        LD_PRED_LOCAL    4, 236   # 0x718c
        POR              P1, 2, 1   # 0x7190
        ADDI_P           R9, 1, R9, 1   # 0x7192
        LD_PRED_LOCAL    2, 236   # 0x7196
        MOV_P            R9, 1, R3, R0, R0   # 0x719a
        MOVI48           R0, 4294967169   # 0x719e
        SETP_LT_NP       P1, R0, R0, R11   # 0x71a4
        MOV_P            R9, 1, R1, R0, R0   # 0x71a8
        MOVI             R0, 127   # 0x71ac
        SETP_LT_NP       P1, R0, R0, R11   # 0x71b0
        MOVI48           R10, 2147483647   # 0x71b4
        MOVI48           R0, 2139095040   # 0x71ba
        MOV_P            R9, 1, R0, R0, R0   # 0x71c0
        SETP_EQ_NP       P1, R0, R7, R0   # 0x71c4
        MOV_P            R9, 1, R3, R0, R0   # 0x71c8
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x71cc
        MOV_P            R9, 1, R0, R0, R0   # 0x71d0
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x71d4
        MOVI48           R0, 2147483648   # 0x71d8
        AND              R1, R4, R0, R0   # 0x71de
        OR               R4, R9, R1, R0   # 0x71e2
        MOV_P            R4, 1, R10, R0, R0   # 0x71e6
        C_FMUL           R5, R4   # 0x71ea
        C_FMUL           R2, R4   # 0x71ec
        ST_LOCAL         R2, 24   # 0x71ee
        LD_LOCAL         R0, 128   # 0x71f2
        FMUL             R1, R0, R2, R0   # 0x71f6
        ST_LOCAL         R5, 20   # 0x71fa
        LD_LOCAL         R0, 108   # 0x71fe
        FFMA_ACC_F0      R1, R5, R0   # 0x7202
        LD_LOCAL         R0, 16   # 0x7204
        C_FMUL           R4, R0   # 0x7208
        LD_LOCAL         R0, 112   # 0x720a
        FFMA_ACC_F0      R1, R4, R0   # 0x720e
        LD_LOCAL         R0, 28   # 0x7210
        FNEG_F0          R2, R0, R0, R0   # 0x7214
        LD_PRED_LOCAL    2, 232   # 0x7218
        MOV_P            R1, 1, R2, R0, R0   # 0x721c
        LD_LOCAL         R0, 172   # 0x7220
        SHLI             R2, R0, 13   # 0x7224
        C_XOR            R2, R0   # 0x7228
        SHRI             R5, R2, 17   # 0x722a
        C_XOR            R2, R5   # 0x722e
        SHLI             R5, R2, 5   # 0x7230
        XOR              R0, R5, R2, R0   # 0x7234
        ST_LOCAL         R0, 172   # 0x7238
        SHRI             R2, R0, 8   # 0x723c
        CVT_F32_U32      R2, R2, R0, R0   # 0x7240
        MOVI48           R0, 864026624   # 0x7244
        C_FMUL           R2, R0   # 0x724a
        FSUB             R1, R8, R1, R0   # 0x724c
        FMUL             R5, R1, R1, R0   # 0x7250
        MOVI48           R0, 1064682127   # 0x7254
        FMUL             R6, R5, R0, R0   # 0x725a
        C_FMUL           R5, R6   # 0x725e
        C_FMUL           R5, R1   # 0x7260
        MOVI48           R0, 1025758986   # 0x7262
        C_FADD           R5, R0   # 0x7268
        FMUL             R7, R5, R13, R0   # 0x726a
        MOVI48           R0, 1048576000   # 0x726e
        C_FADD           R7, R0   # 0x7274
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x7276
        PXOR             P1, 1, 0   # 0x727a
        BRA_PRED         1, L7560   # 0x727c
        MOVI48           R0, 953267991   # 0x7280
        LD_LOCAL         R1, 56   # 0x7286
        LD_LOCAL         R2, 64   # 0x728a
        FFMA_ACC_F0      R1, R2, R0   # 0x728e
        ST_LOCAL         R1, 28   # 0x7290
        LD_LOCAL         R1, 52   # 0x7294
        LD_LOCAL         R2, 60   # 0x7298
        FFMA_ACC_F0      R1, R2, R0   # 0x729c
        ST_LOCAL         R1, 32   # 0x729e
        LD_LOCAL         R1, 48   # 0x72a2
        LD_LOCAL         R2, 80   # 0x72a6
        FFMA_F0          R0, R2, R0, R1   # 0x72aa
        ST_LOCAL         R0, 36   # 0x72ae
        FABS_F0          R1, R7, R0, R0   # 0x72b2
        MOVI48           R8, 1266679808   # 0x72b6
        C_FMUL           R1, R8   # 0x72bc
        AND              R0, R7, R10, R0   # 0x72be
        MOVI48           R2, 8388608   # 0x72c2
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x72c8
        ST_PRED_LOCAL    2, 232   # 0x72cc
        MOVI48           R12, 8388608   # 0x72d0
        C_MOV            R4, R0   # 0x72d6
        MOV_P            R4, 1, R1, R0, R0   # 0x72d8
        MOVI48           R1, 8388607   # 0x72dc
        C_AND            R1, R4   # 0x72e2
        MOVI48           R14, 8388607   # 0x72e4
        MOVI48           R11, 1065353216   # 0x72ea
        C_OR             R1, R11   # 0x72f0
        RCP_F32          R3, R1, R0, R0   # 0x72f2
        FNEG_F0          R2, R1, R0, R0   # 0x72f6
        FFMA_F0          R6, R2, R3, R11   # 0x72fa
        FFMA_ACC_F0      R3, R3, R6   # 0x72fe
        FABS_F0          R6, R5, R0, R0   # 0x7300
        C_FMUL           R6, R8   # 0x7304
        FFMA_F0          R8, R2, R3, R11   # 0x7306
        FFMA_F0          R9, R3, R8, R3   # 0x730a
        AND              R3, R5, R10, R0   # 0x730e
        SETP_LT_U_NP     P1, R0, R3, R12   # 0x7312
        ST_PRED_LOCAL    2, 236   # 0x7316
        C_MOV            R8, R3   # 0x731a
        MOV_P            R8, 1, R6, R0, R0   # 0x731c
        AND              R6, R8, R14, R0   # 0x7320
        C_OR             R6, R11   # 0x7324
        FMUL             R10, R6, R9, R0   # 0x7326
        FFMA_F0          R11, R2, R10, R6   # 0x732a
        FFMA_ACC_F0      R10, R11, R9   # 0x732e
        ADDI             R9, R10, -1   # 0x7330
        FSUB             R11, R10, R9, R0   # 0x7334
        C_FMUL           R11, R13   # 0x7338
        FFMA_F0          R12, R2, R10, R6   # 0x733a
        FFMA_F0          R1, R1, R11, R12   # 0x733e
        ANDI             R11, R10, 1   # 0x7342
        SETP_NE_NPI      P2, R0, R11, 0   # 0x7346
        C_MOV            R11, R10   # 0x734a
        MOV_P            R11, 2, R9, R0, R0   # 0x734c
        MOVI48           R14, 1056964608   # 0x7350
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x7356
        C_MOV            R13, R10   # 0x735a
        MOV_P            R13, 1, R11, R0, R0   # 0x735c
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x7360
        MOV_P            R13, 1, R9, R0, R0   # 0x7364
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x7368
        C_MOV            R9, R10   # 0x736c
        MOV_P            R9, 1, R13, R0, R0   # 0x736e
        ADDI             R1, R10, 1   # 0x7372
        FSUB             R10, R1, R10, R0   # 0x7376
        C_FMUL           R10, R14   # 0x737a
        C_MOV            R11, R9   # 0x737c
        MOV_P            R11, 2, R1, R0, R0   # 0x737e
        FFMA_F0          R10, R2, R10, R12   # 0x7382
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x7386
        C_MOV            R13, R9   # 0x738a
        MOV_P            R13, 1, R11, R0, R0   # 0x738c
        MOVI             R14, 0   # 0x7390
        SETP_LT_F_NP     P1, R0, R14, R10   # 0x7394
        MOV_P            R13, 1, R1, R0, R0   # 0x7398
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x739c
        MOV_P            R9, 1, R13, R0, R0   # 0x73a0
        SHRI             R1, R4, 23   # 0x73a4
        MOVI             R4, 0   # 0x73a8
        MOVI             R10, 24   # 0x73ac
        LD_PRED_LOCAL    2, 232   # 0x73b0
        MOV_P            R4, 1, R10, R0, R0   # 0x73b4
        SUB              R1, R4, R1, R0   # 0x73b8
        SHRI             R4, R8, 23   # 0x73bc
        MOVI             R8, 0   # 0x73c0
        LD_PRED_LOCAL    2, 236   # 0x73c4
        MOV_P            R8, 1, R10, R0, R0   # 0x73c8
        C_SUB            R4, R8   # 0x73cc
        C_ADD            R1, R4   # 0x73ce
        SHRI             R4, R9, 23   # 0x73d0
        C_ADD            R1, R4   # 0x73d4
        MOVI             R11, 1   # 0x73d6
        SUB              R4, R11, R1, R0   # 0x73da
        SETP_LT_NP       P1, R0, R10, R4   # 0x73de
        ST_PRED_LOCAL    2, 232   # 0x73e2
        MOV_P            R4, 1, R10, R0, R0   # 0x73e6
        FFMA_ACC_F0      R6, R2, R9   # 0x73ea
        MOVI48           R2, 8388607   # 0x73ec
        AND              R8, R9, R2, R0   # 0x73f2
        ADDI             R2, R4, -1   # 0x73f6
        SHL              R2, R11, R2, R0   # 0x73fa
        SHL              R9, R11, R4, R0   # 0x73fe
        ADDI             R9, R9, -1   # 0x7402
        MOVI48           R10, 8388608   # 0x7406
        C_OR             R10, R8   # 0x740c
        C_AND            R9, R10   # 0x740e
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x7410
        ST_PRED_LOCAL    2, 236   # 0x7414
        SETP_EQ_NP       P1, R0, R9, R2   # 0x7418
        ST_PRED_LOCAL    2, 240   # 0x741c
        SHR              R2, R10, R4, R0   # 0x7420
        ANDI             R4, R2, 1   # 0x7424
        SETP_NE_NPI      P1, R0, R4, 0   # 0x7428
        ST_PRED_LOCAL    2, 244   # 0x742c
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x7430
        ST_PRED_LOCAL    2, 248   # 0x7434
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x7438
        LD_PRED_LOCAL    4, 240   # 0x743c
        PAND             P1, 1, 2   # 0x7440
        LD_PRED_LOCAL    4, 244   # 0x7442
        POR              P1, 2, 1   # 0x7446
        LD_PRED_LOCAL    4, 236   # 0x7448
        PAND             P1, 2, 1   # 0x744c
        ADDI             R1, R1, -127   # 0x744e
        SHLI             R4, R1, 23   # 0x7452
        C_OR             R4, R8   # 0x7456
        LD_PRED_LOCAL    4, 232   # 0x7458
        POR              P1, 2, 1   # 0x745c
        MOVI48           R6, 1065353216   # 0x745e
        C_ADD            R4, R6   # 0x7464
        ADDI_P           R2, 1, R2, 1   # 0x7466
        LD_PRED_LOCAL    2, 232   # 0x746a
        MOV_P            R2, 1, R14, R0, R0   # 0x746e
        MOVI48           R6, 4294967169   # 0x7472
        SETP_LT_NP       P1, R0, R6, R1   # 0x7478
        MOV_P            R2, 1, R4, R0, R0   # 0x747c
        MOVI             R4, 127   # 0x7480
        SETP_LT_NP       P1, R0, R4, R1   # 0x7484
        MOVI48           R6, 2139095040   # 0x7488
        MOV_P            R2, 1, R6, R0, R0   # 0x748e
        SETP_EQ_NP       P1, R0, R0, R6   # 0x7492
        MOV_P            R2, 1, R14, R0, R0   # 0x7496
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x749a
        MOV_P            R2, 2, R14, R0, R0   # 0x749e
        MOVI48           R9, 2147483647   # 0x74a2
        XOR              R1, R5, R7, R0   # 0x74a8
        MOVI48           R4, 2147483648   # 0x74ac
        C_AND            R1, R4   # 0x74b2
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x74b4
        MOV_P            R2, 2, R6, R0, R0   # 0x74b8
        SETP_EQ_NP       P2, R0, R3, R6   # 0x74bc
        MOV_P            R2, 2, R6, R0, R0   # 0x74c0
        C_OR             R2, R1   # 0x74c4
        C_MOV            R1, R2   # 0x74c6
        MOV_P            R1, 1, R9, R0, R0   # 0x74c8
        MOV_P            R2, 2, R1, R0, R0   # 0x74cc
        OR               R1, R3, R0, R0   # 0x74d0
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x74d4
        ST_PRED_LOCAL    2, 232   # 0x74d8
        SETP_LT_U_NP     P2, R0, R6, R0   # 0x74dc
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x74e0
        MOV_P            R2, 1, R9, R0, R0   # 0x74e4
        MOV_P            R2, 2, R9, R0, R0   # 0x74e8
        LD_PRED_LOCAL    2, 232   # 0x74ec
        MOV_P            R2, 1, R9, R0, R0   # 0x74f0
        LD_LOCAL         R3, 68   # 0x74f4
        LD_LOCAL         R5, 40   # 0x74f8
        LD_LOCAL         R6, 84   # 0x74fc
        LD_LOCAL         R7, 88   # 0x7500
        BRA              L77fe   # 0x7504
L7508:  MOVI48           R0, 953267991   # 0x7508
        LD_LOCAL         R1, 56   # 0x750e
        LD_LOCAL         R2, 64   # 0x7512
        FFMA_ACC_F0      R1, R2, R0   # 0x7516
        ST_LOCAL         R1, 28   # 0x7518
        LD_LOCAL         R1, 52   # 0x751c
        FFMA_ACC_F0      R1, R10, R0   # 0x7520
        ST_LOCAL         R1, 32   # 0x7522
        LD_LOCAL         R1, 48   # 0x7526
        FFMA_F0          R0, R14, R0, R1   # 0x752a
        ST_LOCAL         R0, 36   # 0x752e
        MOVI             R10, 4   # 0x7532
        LD_LOCAL         R1, 136   # 0x7536
        LD_LOCAL         R2, 140   # 0x753a
        LD_LOCAL         R3, 68   # 0x753e
        LD_LOCAL         R5, 40   # 0x7542
        LD_LOCAL         R6, 84   # 0x7546
        LD_LOCAL         R7, 88   # 0x754a
        MOVI48           R9, 2147483647   # 0x754e
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x7554
        BRA_PRED         5, L7840   # 0x7558
        BRA              L7844   # 0x755c
L7560:  MOVI48           R0, 3100751639   # 0x7560
        LD_LOCAL         R1, 56   # 0x7566
        LD_LOCAL         R2, 64   # 0x756a
        FFMA_ACC_F0      R1, R2, R0   # 0x756e
        ST_LOCAL         R1, 28   # 0x7570
        LD_LOCAL         R1, 52   # 0x7574
        LD_LOCAL         R2, 60   # 0x7578
        FFMA_ACC_F0      R1, R2, R0   # 0x757c
        ST_LOCAL         R1, 32   # 0x757e
        LD_LOCAL         R1, 48   # 0x7582
        LD_LOCAL         R2, 80   # 0x7586
        FFMA_F0          R0, R2, R0, R1   # 0x758a
        ST_LOCAL         R0, 36   # 0x758e
        MOVI48           R3, 1065353216   # 0x7592
        FSUB             R0, R3, R7, R0   # 0x7598
        ST_LOCAL         R0, 16   # 0x759c
        FABS_F0          R2, R0, R0, R0   # 0x75a0
        MOVI48           R6, 1266679808   # 0x75a4
        C_FMUL           R2, R6   # 0x75aa
        AND              R1, R0, R10, R0   # 0x75ac
        MOVI48           R0, 8388608   # 0x75b0
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x75b6
        ST_PRED_LOCAL    2, 232   # 0x75ba
        MOVI48           R10, 8388608   # 0x75be
        C_MOV            R8, R1   # 0x75c4
        MOV_P            R8, 1, R2, R0, R0   # 0x75c6
        MOVI48           R0, 8388607   # 0x75ca
        AND              R2, R8, R0, R0   # 0x75d0
        MOVI48           R14, 8388607   # 0x75d4
        MOVI48           R0, 2147483647   # 0x75da
        OR               R11, R2, R3, R0   # 0x75e0
        RCP_F32          R2, R11, R0, R0   # 0x75e4
        FNEG_F0          R7, R11, R0, R0   # 0x75e8
        FFMA_F0          R9, R7, R2, R3   # 0x75ec
        FFMA_F0          R9, R2, R9, R2   # 0x75f0
        FSUB             R2, R3, R5, R0   # 0x75f4
        FABS_F0          R12, R2, R0, R0   # 0x75f8
        C_FMUL           R12, R6   # 0x75fc
        FFMA_F0          R5, R7, R9, R3   # 0x75fe
        MOVI48           R6, 1056964608   # 0x7602
        FFMA_F0          R13, R9, R5, R9   # 0x7608
        AND              R5, R2, R0, R0   # 0x760c
        SETP_LT_U_NP     P1, R0, R5, R10   # 0x7610
        ST_PRED_LOCAL    2, 236   # 0x7614
        C_MOV            R10, R5   # 0x7618
        MOV_P            R10, 1, R12, R0, R0   # 0x761a
        AND              R9, R10, R14, R0   # 0x761e
        C_OR             R9, R3   # 0x7622
        FMUL             R12, R9, R13, R0   # 0x7624
        FFMA_F0          R14, R7, R12, R9   # 0x7628
        FFMA_ACC_F0      R12, R14, R13   # 0x762c
        ADDI             R13, R12, -1   # 0x762e
        FSUB             R14, R12, R13, R0   # 0x7632
        C_FMUL           R14, R6   # 0x7636
        FFMA_F0          R0, R7, R12, R9   # 0x7638
        FFMA_F0          R11, R11, R14, R0   # 0x763c
        ANDI             R14, R12, 1   # 0x7640
        SETP_NE_NPI      P2, R0, R14, 0   # 0x7644
        C_MOV            R14, R12   # 0x7648
        MOV_P            R14, 2, R13, R0, R0   # 0x764a
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x764e
        C_MOV            R6, R12   # 0x7652
        MOV_P            R6, 1, R14, R0, R0   # 0x7654
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x7658
        MOV_P            R6, 1, R13, R0, R0   # 0x765c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x7660
        C_MOV            R11, R12   # 0x7664
        MOV_P            R11, 1, R6, R0, R0   # 0x7666
        ADDI             R6, R12, 1   # 0x766a
        FSUB             R12, R6, R12, R0   # 0x766e
        MOVI48           R13, 1056964608   # 0x7672
        C_FMUL           R12, R13   # 0x7678
        C_MOV            R13, R11   # 0x767a
        MOV_P            R13, 2, R6, R0, R0   # 0x767c
        FFMA_F0          R12, R7, R12, R0   # 0x7680
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x7684
        C_MOV            R14, R11   # 0x7688
        MOV_P            R14, 1, R13, R0, R0   # 0x768a
        MOVI             R13, 0   # 0x768e
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x7692
        MOV_P            R14, 1, R6, R0, R0   # 0x7696
        SETP_LT_F_NP     P1, R0, R13, R0   # 0x769a
        MOV_P            R11, 1, R14, R0, R0   # 0x769e
        SHRI             R0, R8, 23   # 0x76a2
        MOVI             R6, 0   # 0x76a6
        MOVI             R12, 24   # 0x76aa
        LD_PRED_LOCAL    2, 232   # 0x76ae
        MOV_P            R6, 1, R12, R0, R0   # 0x76b2
        SUB              R0, R6, R0, R0   # 0x76b6
        SHRI             R6, R10, 23   # 0x76ba
        MOVI             R8, 0   # 0x76be
        LD_PRED_LOCAL    2, 236   # 0x76c2
        MOV_P            R8, 1, R12, R0, R0   # 0x76c6
        C_SUB            R6, R8   # 0x76ca
        C_ADD            R0, R6   # 0x76cc
        SHRI             R6, R11, 23   # 0x76ce
        C_ADD            R0, R6   # 0x76d2
        MOVI             R10, 1   # 0x76d4
        SUB              R6, R10, R0, R0   # 0x76d8
        SETP_LT_NP       P1, R0, R12, R6   # 0x76dc
        ST_PRED_LOCAL    2, 232   # 0x76e0
        MOV_P            R6, 1, R12, R0, R0   # 0x76e4
        FFMA_F0          R8, R7, R11, R9   # 0x76e8
        MOVI48           R7, 8388607   # 0x76ec
        AND              R9, R11, R7, R0   # 0x76f2
        ADDI             R7, R6, -1   # 0x76f6
        SHL              R7, R10, R7, R0   # 0x76fa
        C_SHL            R10, R6   # 0x76fe
        ADDI             R10, R10, -1   # 0x7700
        MOVI48           R11, 8388608   # 0x7704
        C_OR             R11, R9   # 0x770a
        C_AND            R10, R11   # 0x770c
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x770e
        ST_PRED_LOCAL    2, 236   # 0x7712
        SETP_EQ_NP       P1, R0, R10, R7   # 0x7716
        ST_PRED_LOCAL    2, 240   # 0x771a
        SHR              R7, R11, R6, R0   # 0x771e
        ANDI             R6, R7, 1   # 0x7722
        SETP_NE_NPI      P1, R0, R6, 0   # 0x7726
        ST_PRED_LOCAL    2, 244   # 0x772a
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x772e
        ST_PRED_LOCAL    2, 248   # 0x7732
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x7736
        LD_PRED_LOCAL    4, 240   # 0x773a
        PAND             P1, 1, 2   # 0x773e
        LD_PRED_LOCAL    4, 244   # 0x7740
        POR              P1, 2, 1   # 0x7744
        LD_PRED_LOCAL    4, 236   # 0x7746
        PAND             P1, 2, 1   # 0x774a
        ADDI             R0, R0, -127   # 0x774c
        SHLI             R6, R0, 23   # 0x7750
        C_OR             R6, R9   # 0x7754
        MOVI48           R9, 2147483647   # 0x7756
        LD_PRED_LOCAL    4, 232   # 0x775c
        POR              P1, 2, 1   # 0x7760
        C_ADD            R6, R3   # 0x7762
        ADDI_P           R7, 1, R7, 1   # 0x7764
        LD_PRED_LOCAL    2, 232   # 0x7768
        MOV_P            R7, 1, R13, R0, R0   # 0x776c
        MOVI48           R3, 4294967169   # 0x7770
        SETP_LT_NP       P1, R0, R3, R0   # 0x7776
        MOV_P            R7, 1, R6, R0, R0   # 0x777a
        MOVI             R3, 127   # 0x777e
        SETP_LT_NP       P1, R0, R3, R0   # 0x7782
        MOVI48           R3, 2139095040   # 0x7786
        MOV_P            R7, 1, R3, R0, R0   # 0x778c
        SETP_EQ_NP       P1, R0, R1, R3   # 0x7790
        MOV_P            R7, 1, R13, R0, R0   # 0x7794
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x7798
        MOV_P            R7, 2, R13, R0, R0   # 0x779c
        LD_LOCAL         R0, 16   # 0x77a0
        C_XOR            R0, R2   # 0x77a4
        MOVI48           R2, 2147483648   # 0x77a6
        C_AND            R0, R2   # 0x77ac
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x77ae
        MOV_P            R7, 2, R3, R0, R0   # 0x77b2
        SETP_EQ_NP       P2, R0, R5, R3   # 0x77b6
        MOV_P            R7, 2, R3, R0, R0   # 0x77ba
        OR               R2, R7, R0, R0   # 0x77be
        C_MOV            R0, R2   # 0x77c2
        MOV_P            R0, 1, R9, R0, R0   # 0x77c4
        MOV_P            R2, 2, R0, R0, R0   # 0x77c8
        OR               R0, R5, R1, R0   # 0x77cc
        SETP_LT_U_NP     P1, R0, R3, R5   # 0x77d0
        ST_PRED_LOCAL    2, 232   # 0x77d4
        SETP_LT_U_NP     P2, R0, R3, R1   # 0x77d8
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x77dc
        MOV_P            R2, 1, R9, R0, R0   # 0x77e0
        MOV_P            R2, 2, R9, R0, R0   # 0x77e4
        LD_PRED_LOCAL    2, 232   # 0x77e8
        MOV_P            R2, 1, R9, R0, R0   # 0x77ec
        LD_LOCAL         R7, 24   # 0x77f0
        LD_LOCAL         R6, 20   # 0x77f4
        C_MOV            R5, R4   # 0x77f8
        LD_LOCAL         R3, 68   # 0x77fa
L77fe:  LD_LOCAL         R0, 168   # 0x77fe
        C_FMUL           R0, R2   # 0x7802
        ST_LOCAL         R0, 168   # 0x7804
        LD_LOCAL         R0, 164   # 0x7808
        C_FMUL           R0, R2   # 0x780c
        ST_LOCAL         R0, 164   # 0x780e
        LD_LOCAL         R0, 160   # 0x7812
        C_FMUL           R0, R2   # 0x7816
        ST_LOCAL         R0, 160   # 0x7818
        MOVI             R10, 0   # 0x781c
        LD_LOCAL         R1, 136   # 0x7820
        LD_LOCAL         R2, 140   # 0x7824
        LD_LOCAL         R8, 116   # 0x7828
        LD_LOCAL         R11, 120   # 0x782c
        LD_LOCAL         R13, 76   # 0x7830
        LD_LOCAL         R4, 96   # 0x7834
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x7838
        BRA_PRED         1, L7844   # 0x783c
L7840:  MOVI             R10, 0   # 0x7840
L7844:  ST_LOCAL         R7, 20   # 0x7844
        ST_LOCAL         R6, 16   # 0x7848
        LD_LOCAL         R0, 132   # 0x784c
        BRA              L62ec   # 0x7850
L7854:  LD_LOCAL         R2, 92   # 0x7854
L7858:  LD_LOCAL         R1, 232   # 0x7858
        C_SHLI           R1, 2   # 0x785c
        MOVI             R0, 2   # 0x785e
        LD_GLOBAL        R0, R0, 44   # 0x7862
        C_ADD            R0, R1   # 0x7866
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x7868
        C_EXIT           0   # 0x786c

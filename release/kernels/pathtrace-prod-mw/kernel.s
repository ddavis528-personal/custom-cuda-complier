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
        SETP_LT_NPI      P1, R0, R0, 1   # 0x0048
        PMOV_IMM         P0, 4294967295   # 0x004c
        ST_LOCAL         R2, 224   # 0x0052
        ST_LOCAL         R4, 188   # 0x0056
        ST_LOCAL         R3, 212   # 0x005a
        BRA_PRED         1, L3b42   # 0x005e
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
        ST_LOCAL         R1, 184   # 0x0086
        C_MUL_LO         R0, R1   # 0x008a
        SRAI             R7, R2, 5   # 0x008c
        ST_LOCAL         R0, 192   # 0x0090
        SETP_LE_NP       P1, R0, R0, R7   # 0x0094
        BRA_PRED         1, L3b42   # 0x0098
        LD_LOCAL         R0, 196   # 0x009c
        SRAI             R0, R0, 5   # 0x00a0
        ST_LOCAL         R0, 200   # 0x00a4
        LD_LOCAL         R0, 212   # 0x00a8
        CVT_F32_S32      R0, R0, R0, R0   # 0x00ac
        ST_LOCAL         R0, 168   # 0x00b0
        CVT_F32_S32      R0, R4, R0, R0   # 0x00b4
        ST_LOCAL         R0, 172   # 0x00b8
        LD_LOCAL         R0, 224   # 0x00bc
        ANDI             R1, R0, 7   # 0x00c0
        ST_LOCAL         R1, 204   # 0x00c4
        SHRI             R0, R0, 3   # 0x00c8
        C_ANDI           R0, 3   # 0x00cc
        ST_LOCAL         R0, 208   # 0x00ce
        MOVI48           R13, 1266679808   # 0x00d2
        MOVI48           R10, 2147483647   # 0x00d8
        MOVI48           R14, 8388608   # 0x00de
        MOVI             R8, 1   # 0x00e4
        MOVI             R0, 0   # 0x00e8
        ST_LOCAL         R0, 84   # 0x00ec
L00f0:  LD_LOCAL         R5, 184   # 0x00f0
        SRAI             R0, R5, 31   # 0x00f4
        XOR              R1, R5, R0, R0   # 0x00f8
        SUB              R0, R1, R0, R0   # 0x00fc
        SRAI             R1, R7, 31   # 0x0100
        XOR              R2, R7, R1, R0   # 0x0104
        C_SUB            R2, R1   # 0x0108
        RCP_U32          R1, R0, R0, R0   # 0x010a
        MUL_LO           R3, R1, R0, R0   # 0x010e
        C_NEG            R3, R3   # 0x0112
        MUL_HI_U         R3, R1, R3, R0   # 0x0114
        C_ADD            R1, R3   # 0x0118
        MUL_HI_U         R1, R2, R1, R0   # 0x011a
        MUL_LO           R3, R1, R0, R0   # 0x011e
        C_SUB            R2, R3   # 0x0122
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x0124
        ADDI             R3, R1, 1   # 0x0128
        MOV_P            R1, 1, R3, R0, R0   # 0x012c
        SUB              R3, R2, R0, R0   # 0x0130
        MOV_P            R2, 1, R3, R0, R0   # 0x0134
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x0138
        ADDI             R0, R1, 1   # 0x013c
        MOV_P            R1, 1, R0, R0, R0   # 0x0140
        XOR              R0, R7, R5, R0   # 0x0144
        SETP_LT_NPI      P1, R0, R0, 0   # 0x0148
        C_NEG            R0, R1   # 0x014c
        MOV_P            R1, 1, R0, R0, R0   # 0x014e
        LD_LOCAL         R2, 168   # 0x0152
        FABS_F0          R0, R2, R0, R0   # 0x0156
        C_FMUL           R0, R13   # 0x015a
        AND              R3, R2, R10, R0   # 0x015c
        ST_LOCAL         R3, 12   # 0x0160
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x0164
        ST_PRED_LOCAL    2, 224   # 0x0168
        SEL              R2, 1, R0, R3, R0   # 0x016c
        ST_LOCAL         R2, 32   # 0x0170
        MOVI48           R0, 8388607   # 0x0174
        C_AND            R0, R2   # 0x017a
        MOVI48           R3, 1065353216   # 0x017c
        OR               R14, R0, R3, R0   # 0x0182
        RCP_F32          R0, R14, R0, R0   # 0x0186
        FNEG_F0          R6, R14, R0, R0   # 0x018a
        FFMA_F0          R2, R6, R0, R3   # 0x018e
        FFMA_ACC_F0      R0, R0, R2   # 0x0192
        FFMA_F0          R2, R6, R0, R3   # 0x0194
        MOVI48           R12, 1065353216   # 0x0198
        FFMA_ACC_F0      R0, R0, R2   # 0x019e
        SHLI             R2, R1, 2   # 0x01a0
        LD_LOCAL         R3, 208   # 0x01a4
        C_OR             R2, R3   # 0x01a8
        C_MUL_LO         R1, R5   # 0x01aa
        ST_LOCAL         R7, 176   # 0x01ac
        SUB              R1, R7, R1, R0   # 0x01b0
        C_SHLI           R1, 3   # 0x01b4
        LD_LOCAL         R3, 204   # 0x01b6
        C_OR             R3, R1   # 0x01ba
        MADLO            R4, R2, R4, R3   # 0x01bc
        MOVI             R1, 9781   # 0x01c0
        ST_LOCAL         R4, 180   # 0x01c4
        C_MUL_LO         R1, R4   # 0x01c8
        C_ADDI           R1, 1   # 0x01ca
        SHRI             R4, R1, 16   # 0x01cc
        C_XOR            R1, R4   # 0x01d0
        XORI             R1, R1, 61   # 0x01d2
        MULI             R1, R1, 9   # 0x01d6
        SHRI             R4, R1, 4   # 0x01da
        C_XOR            R1, R4   # 0x01de
        MOVI48           R4, 668265261   # 0x01e0
        C_MUL_LO         R1, R4   # 0x01e6
        SHRI             R4, R1, 15   # 0x01e8
        C_XOR            R1, R4   # 0x01ec
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x01ee
        SEL              R1, 1, R1, R8, R0   # 0x01f2
        SHLI             R4, R1, 13   # 0x01f6
        C_XOR            R1, R4   # 0x01fa
        SHRI             R4, R1, 17   # 0x01fc
        C_XOR            R1, R4   # 0x0200
        SHLI             R4, R1, 5   # 0x0202
        XOR              R9, R4, R1, R0   # 0x0206
        SHLI             R1, R9, 13   # 0x020a
        C_XOR            R1, R9   # 0x020e
        SHRI             R4, R1, 17   # 0x0210
        C_XOR            R1, R4   # 0x0214
        SHLI             R4, R1, 5   # 0x0216
        C_XOR            R4, R1   # 0x021a
        CVT_F32_S32      R1, R2, R0, R0   # 0x021c
        ST_LOCAL         R4, 164   # 0x0220
        SHRI             R2, R4, 8   # 0x0224
        CVT_F32_U32      R7, R2, R0, R0   # 0x0228
        MOVI48           R2, 864026624   # 0x022c
        C_FMUL           R7, R2   # 0x0232
        C_FADD           R7, R1   # 0x0234
        FABS_F0          R1, R7, R0, R0   # 0x0236
        C_FMUL           R1, R13   # 0x023a
        AND              R4, R7, R10, R0   # 0x023c
        ST_LOCAL         R4, 20   # 0x0240
        MOVI48           R8, 8388608   # 0x0244
        SETP_LT_U_NP     P1, R0, R4, R8   # 0x024a
        ST_PRED_LOCAL    2, 236   # 0x024e
        SEL              R1, 1, R1, R4, R0   # 0x0252
        ST_LOCAL         R1, 44   # 0x0256
        MOVI48           R4, 8388607   # 0x025a
        C_AND            R1, R4   # 0x0260
        C_OR             R12, R1   # 0x0262
        FMUL             R1, R12, R0, R0   # 0x0264
        FFMA_F0          R2, R6, R1, R12   # 0x0268
        FFMA_F0          R5, R2, R0, R1   # 0x026c
        LD_LOCAL         R1, 172   # 0x0270
        FABS_F0          R0, R1, R0, R0   # 0x0274
        C_FMUL           R0, R13   # 0x0278
        C_AND            R1, R10   # 0x027a
        ST_LOCAL         R1, 16   # 0x027c
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x0280
        ST_PRED_LOCAL    2, 228   # 0x0284
        SEL              R0, 1, R0, R1, R0   # 0x0288
        ST_LOCAL         R0, 36   # 0x028c
        C_AND            R0, R4   # 0x0290
        MOVI48           R1, 1065353216   # 0x0292
        OR               R2, R0, R1, R0   # 0x0298
        RCP_F32          R0, R2, R0, R0   # 0x029c
        FNEG_F0          R8, R2, R0, R0   # 0x02a0
        FFMA_F0          R4, R8, R0, R1   # 0x02a4
        FFMA_ACC_F0      R0, R0, R4   # 0x02a8
        FFMA_F0          R4, R8, R0, R1   # 0x02aa
        MOVI48           R11, 1065353216   # 0x02ae
        FFMA_ACC_F0      R0, R0, R4   # 0x02b4
        C_SHRI           R9, 8   # 0x02b6
        CVT_F32_U32      R4, R9, R0, R0   # 0x02b8
        MOVI48           R1, 864026624   # 0x02bc
        C_FMUL           R4, R1   # 0x02c2
        CVT_F32_S32      R1, R3, R0, R0   # 0x02c4
        C_FADD           R1, R4   # 0x02c8
        ST_LOCAL         R1, 28   # 0x02ca
        FABS_F0          R3, R1, R0, R0   # 0x02ce
        C_FMUL           R3, R13   # 0x02d2
        C_AND            R1, R10   # 0x02d4
        ST_LOCAL         R1, 24   # 0x02d6
        MOVI48           R4, 8388608   # 0x02da
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x02e0
        ST_PRED_LOCAL    2, 232   # 0x02e4
        SEL              R1, 1, R3, R1, R0   # 0x02e8
        ST_LOCAL         R1, 40   # 0x02ec
        MOVI48           R3, 8388607   # 0x02f0
        C_AND            R3, R1   # 0x02f6
        OR               R10, R3, R11, R0   # 0x02f8
        FMUL             R3, R10, R0, R0   # 0x02fc
        FFMA_F0          R4, R8, R3, R10   # 0x0300
        FFMA_F0          R0, R4, R0, R3   # 0x0304
        ADDI             R3, R5, -1   # 0x0308
        FSUB             R1, R5, R3, R0   # 0x030c
        MOVI48           R9, 1056964608   # 0x0310
        C_FMUL           R1, R9   # 0x0316
        FFMA_F0          R4, R6, R5, R12   # 0x0318
        FFMA_F0          R1, R14, R1, R4   # 0x031c
        ANDI             R14, R5, 1   # 0x0320
        SETP_NE_NPI      P1, R0, R14, 0   # 0x0324
        ST_PRED_LOCAL    2, 240   # 0x0328
        SEL              R14, 1, R3, R5, R0   # 0x032c
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0330
        SEL              R13, 1, R14, R5, R0   # 0x0334
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x0338
        MOV_P            R13, 1, R3, R0, R0   # 0x033c
        ADDI             R1, R0, -1   # 0x0340
        FSUB             R14, R0, R1, R0   # 0x0344
        C_FMUL           R14, R9   # 0x0348
        FFMA_F0          R3, R8, R0, R10   # 0x034a
        FFMA_F0          R2, R2, R14, R3   # 0x034e
        ANDI             R14, R0, 1   # 0x0352
        SETP_NE_NPI      P1, R0, R14, 0   # 0x0356
        SEL              R14, 1, R1, R0, R0   # 0x035a
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x035e
        SEL              R11, 2, R14, R0, R0   # 0x0362
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x0366
        MOV_P            R11, 2, R1, R0, R0   # 0x036a
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x036e
        SEL              R2, 2, R13, R5, R0   # 0x0372
        ADDI             R1, R5, 1   # 0x0376
        FSUB             R5, R1, R5, R0   # 0x037a
        LD_PRED_LOCAL    4, 236   # 0x037e
        SEL              R13, 2, R1, R2, R0   # 0x0382
        C_FMUL           R5, R9   # 0x0386
        FFMA_F0          R5, R6, R5, R4   # 0x0388
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x038c
        SEL              R13, 2, R13, R2, R0   # 0x0390
        MOVI             R14, 0   # 0x0394
        SETP_LT_F_NP     P2, R0, R14, R5   # 0x0398
        MOV_P            R13, 2, R1, R0, R0   # 0x039c
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x03a0
        SEL              R14, 2, R11, R0, R0   # 0x03a4
        ADDI             R1, R0, 1   # 0x03a8
        FSUB             R0, R1, R0, R0   # 0x03ac
        SEL              R5, 1, R1, R14, R0   # 0x03b0
        C_FMUL           R0, R9   # 0x03b4
        FFMA_F0          R0, R8, R0, R3   # 0x03b6
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x03ba
        SEL              R5, 1, R5, R14, R0   # 0x03be
        MOVI             R11, 0   # 0x03c2
        SETP_LT_F_NP     P1, R0, R11, R0   # 0x03c6
        MOV_P            R5, 1, R1, R0, R0   # 0x03ca
        MOVI             R0, 0   # 0x03ce
        SETP_LT_F_NP     P1, R0, R0, R4   # 0x03d2
        MOV_P            R2, 1, R13, R0, R0   # 0x03d6
        MOVI48           R13, 1266679808   # 0x03da
        MOVI             R0, 0   # 0x03e0
        SETP_LT_F_NP     P1, R0, R0, R3   # 0x03e4
        MOV_P            R14, 1, R5, R0, R0   # 0x03e8
        LD_LOCAL         R0, 32   # 0x03ec
        SHRI             R0, R0, 23   # 0x03f0
        MOVI             R1, 0   # 0x03f4
        MOVI             R9, 24   # 0x03f8
        LD_PRED_LOCAL    2, 224   # 0x03fc
        SEL              R1, 1, R9, R1, R0   # 0x0400
        SUB              R0, R1, R0, R0   # 0x0404
        LD_LOCAL         R1, 44   # 0x0408
        SHRI             R1, R1, 23   # 0x040c
        MOVI             R3, 0   # 0x0410
        LD_PRED_LOCAL    2, 236   # 0x0414
        SEL              R3, 1, R9, R3, R0   # 0x0418
        C_SUB            R1, R3   # 0x041c
        C_ADD            R0, R1   # 0x041e
        SHRI             R1, R2, 23   # 0x0420
        C_ADD            R0, R1   # 0x0424
        FFMA_F0          R1, R6, R2, R12   # 0x0426
        MOVI             R5, 1   # 0x042a
        SUB              R3, R5, R0, R0   # 0x042e
        SETP_LT_NP       P1, R0, R9, R3   # 0x0432
        ST_PRED_LOCAL    2, 224   # 0x0436
        MOV_P            R3, 1, R9, R0, R0   # 0x043a
        ADDI             R4, R3, -1   # 0x043e
        SHL              R4, R5, R4, R0   # 0x0442
        C_SHL            R5, R3   # 0x0446
        ADDI             R5, R5, -1   # 0x0448
        MOVI48           R6, 8388607   # 0x044c
        C_AND            R2, R6   # 0x0452
        MOVI48           R6, 8388608   # 0x0454
        C_OR             R6, R2   # 0x045a
        C_AND            R5, R6   # 0x045c
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x045e
        ST_PRED_LOCAL    2, 236   # 0x0462
        MOVI48           R11, 8388608   # 0x0466
        SETP_EQ_NP       P1, R0, R5, R4   # 0x046c
        ST_PRED_LOCAL    2, 240   # 0x0470
        C_SHR            R6, R3   # 0x0474
        ANDI             R3, R6, 1   # 0x0476
        SETP_NE_NPI      P1, R0, R3, 0   # 0x047a
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x047e
        PAND             P1, 2, 1   # 0x0482
        MOVI             R3, 0   # 0x0484
        SETP_LT_F_NP     P2, R0, R3, R1   # 0x0488
        POR              P1, 2, 1   # 0x048c
        LD_PRED_LOCAL    4, 236   # 0x048e
        PAND             P1, 2, 1   # 0x0492
        ADDI             R12, R0, -127   # 0x0494
        SHLI             R0, R12, 23   # 0x0498
        C_OR             R0, R2   # 0x049c
        LD_PRED_LOCAL    4, 232   # 0x049e
        POR              P1, 2, 1   # 0x04a2
        ADDI_P           R6, 1, R6, 1   # 0x04a4
        MOVI             R1, 0   # 0x04a8
        LD_PRED_LOCAL    2, 224   # 0x04ac
        MOV_P            R6, 1, R1, R0, R0   # 0x04b0
        MOVI48           R9, 1065353216   # 0x04b4
        C_ADD            R0, R9   # 0x04ba
        MOVI48           R1, 4294967169   # 0x04bc
        SETP_LT_NP       P1, R0, R1, R12   # 0x04c2
        MOV_P            R6, 1, R0, R0, R0   # 0x04c6
        LD_LOCAL         R0, 36   # 0x04ca
        SHRI             R0, R0, 23   # 0x04ce
        MOVI             R1, 0   # 0x04d2
        MOVI             R4, 24   # 0x04d6
        LD_PRED_LOCAL    2, 228   # 0x04da
        SEL              R1, 1, R4, R1, R0   # 0x04de
        SUB              R0, R1, R0, R0   # 0x04e2
        LD_LOCAL         R1, 40   # 0x04e6
        SHRI             R1, R1, 23   # 0x04ea
        MOVI             R2, 0   # 0x04ee
        LD_PRED_LOCAL    2, 232   # 0x04f2
        SEL              R2, 1, R4, R2, R0   # 0x04f6
        C_SUB            R1, R2   # 0x04fa
        C_ADD            R0, R1   # 0x04fc
        SHRI             R1, R14, 23   # 0x04fe
        C_ADD            R1, R0   # 0x0502
        FFMA_F0          R2, R8, R14, R10   # 0x0504
        MOVI             R5, 1   # 0x0508
        SUB              R0, R5, R1, R0   # 0x050c
        SETP_LT_NP       P1, R0, R4, R0   # 0x0510
        ST_PRED_LOCAL    2, 224   # 0x0514
        MOV_P            R0, 1, R4, R0, R0   # 0x0518
        ADDI             R3, R0, -1   # 0x051c
        SHL              R3, R5, R3, R0   # 0x0520
        SHL              R4, R5, R0, R0   # 0x0524
        ADDI             R4, R4, -1   # 0x0528
        MOVI48           R5, 8388607   # 0x052c
        C_AND            R5, R14   # 0x0532
        OR               R8, R5, R11, R0   # 0x0534
        C_AND            R4, R8   # 0x0538
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x053a
        ST_PRED_LOCAL    2, 228   # 0x053e
        MOVI48           R10, 2147483647   # 0x0542
        SETP_EQ_NP       P1, R0, R4, R3   # 0x0548
        ST_PRED_LOCAL    2, 232   # 0x054c
        SHR              R0, R8, R0, R0   # 0x0550
        ANDI             R3, R0, 1   # 0x0554
        SETP_NE_NPI      P1, R0, R3, 0   # 0x0558
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x055c
        PAND             P1, 2, 1   # 0x0560
        MOVI             R3, 0   # 0x0562
        SETP_LT_F_NP     P2, R0, R3, R2   # 0x0566
        POR              P1, 2, 1   # 0x056a
        LD_PRED_LOCAL    4, 228   # 0x056c
        PAND             P1, 2, 1   # 0x0570
        ADDI             R1, R1, -127   # 0x0572
        SHLI             R2, R1, 23   # 0x0576
        C_OR             R2, R5   # 0x057a
        LD_PRED_LOCAL    4, 224   # 0x057c
        POR              P1, 2, 1   # 0x0580
        ADDI_P           R0, 1, R0, 1   # 0x0582
        LD_PRED_LOCAL    2, 224   # 0x0586
        MOV_P            R0, 1, R3, R0, R0   # 0x058a
        C_ADD            R2, R9   # 0x058e
        MOVI48           R3, 4294967169   # 0x0590
        SETP_LT_NP       P1, R0, R3, R1   # 0x0596
        MOV_P            R0, 1, R2, R0, R0   # 0x059a
        LD_LOCAL         R2, 168   # 0x059e
        C_XOR            R2, R7   # 0x05a2
        MOVI             R3, 127   # 0x05a4
        SETP_LT_NP       P1, R0, R3, R12   # 0x05a8
        MOVI             R7, 127   # 0x05ac
        MOVI             R12, 0   # 0x05b0
        MOVI48           R14, 2139095040   # 0x05b4
        MOV_P            R6, 1, R14, R0, R0   # 0x05ba
        LD_LOCAL         R5, 12   # 0x05be
        SETP_EQ_NP       P1, R0, R5, R14   # 0x05c2
        MOV_P            R6, 1, R12, R0, R0   # 0x05c6
        LD_LOCAL         R4, 20   # 0x05ca
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x05ce
        MOV_P            R6, 2, R12, R0, R0   # 0x05d2
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x05d6
        MOV_P            R6, 2, R14, R0, R0   # 0x05da
        MOVI48           R3, 2147483648   # 0x05de
        C_AND            R2, R3   # 0x05e4
        MOVI48           R8, 2147483648   # 0x05e6
        SETP_EQ_NP       P2, R0, R4, R14   # 0x05ec
        C_MOV            R3, R4   # 0x05f0
        MOV_P            R6, 2, R14, R0, R0   # 0x05f2
        OR               R4, R6, R2, R0   # 0x05f6
        SEL              R2, 1, R10, R4, R0   # 0x05fa
        MOV_P            R4, 2, R2, R0, R0   # 0x05fe
        LD_LOCAL         R2, 172   # 0x0602
        LD_LOCAL         R6, 28   # 0x0606
        C_XOR            R2, R6   # 0x060a
        SETP_LT_NP       P1, R0, R7, R1   # 0x060c
        MOV_P            R0, 1, R14, R0, R0   # 0x0610
        LD_LOCAL         R6, 16   # 0x0614
        SETP_EQ_NP       P1, R0, R6, R14   # 0x0618
        MOV_P            R0, 1, R12, R0, R0   # 0x061c
        LD_LOCAL         R7, 24   # 0x0620
        SETP_EQ_NPI      P2, R0, R7, 0   # 0x0624
        MOV_P            R0, 2, R12, R0, R0   # 0x0628
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x062c
        MOV_P            R0, 2, R14, R0, R0   # 0x0630
        AND              R1, R2, R8, R0   # 0x0634
        SETP_EQ_NP       P2, R0, R7, R14   # 0x0638
        MOV_P            R0, 2, R14, R0, R0   # 0x063c
        OR               R11, R0, R1, R0   # 0x0640
        SEL              R0, 1, R10, R11, R0   # 0x0644
        MOV_P            R11, 2, R0, R0, R0   # 0x0648
        OR               R0, R3, R5, R0   # 0x064c
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x0650
        MOV_P            R4, 1, R10, R0, R0   # 0x0654
        OR               R0, R7, R6, R0   # 0x0658
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x065c
        MOV_P            R11, 1, R10, R0, R0   # 0x0660
        SETP_LT_U_NP     P1, R0, R14, R5   # 0x0664
        MOV_P            R4, 1, R10, R0, R0   # 0x0668
        SETP_LT_U_NP     P1, R0, R14, R6   # 0x066c
        MOV_P            R11, 1, R10, R0, R0   # 0x0670
        SETP_LT_U_NP     P1, R0, R14, R3   # 0x0674
        MOV_P            R4, 1, R10, R0, R0   # 0x0678
        SETP_LT_U_NP     P1, R0, R14, R7   # 0x067c
        MOV_P            R11, 1, R10, R0, R0   # 0x0680
        C_FADD           R11, R11   # 0x0684
        MOVI48           R0, 3212836864   # 0x0686
        C_FADD           R11, R0   # 0x068c
        C_FADD           R4, R4   # 0x068e
        MOVI48           R1, 1065353216   # 0x0690
        FSUB             R2, R1, R4, R0   # 0x0696
        MOVI48           R0, 1056964608   # 0x069a
        C_FMUL           R2, R0   # 0x06a0
        ST_LOCAL         R2, 40   # 0x06a2
        C_FMUL           R11, R0   # 0x06a6
        MOVI48           R6, 1056964608   # 0x06a8
        FMUL             R0, R11, R11, R0   # 0x06ae
        FFMA_ACC_F0      R0, R2, R2   # 0x06b2
        C_FADD           R0, R1   # 0x06b4
        MOVI48           R4, 1065353216   # 0x06b6
        FMUL             R1, R0, R13, R0   # 0x06bc
        MOVI48           R8, 8388608   # 0x06c0
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x06c6
        SEL              R1, 1, R1, R0, R0   # 0x06ca
        MOVI             R2, 24   # 0x06ce
        SEL              R2, 1, R2, R12, R0   # 0x06d2
        SHRI             R3, R1, 23   # 0x06d6
        SUB              R2, R3, R2, R0   # 0x06da
        MOVI48           R7, 8388607   # 0x06de
        C_AND            R1, R7   # 0x06e4
        ADDI             R2, R2, -127   # 0x06e6
        ANDI             R3, R2, 1   # 0x06ea
        SHLI             R3, R3, 23   # 0x06ee
        C_OR             R1, R3   # 0x06f2
        C_ADD            R1, R4   # 0x06f4
        RSQRT_F32        R3, R1, R0, R0   # 0x06f6
        FMUL             R4, R1, R3, R0   # 0x06fa
        C_FMUL           R3, R6   # 0x06fe
        FNEG_F0          R5, R4, R0, R0   # 0x0700
        FFMA_F0          R5, R5, R3, R6   # 0x0704
        MOVI48           R9, 1056964608   # 0x0708
        FFMA_ACC_F0      R4, R4, R5   # 0x070e
        FNEG_F0          R6, R4, R0, R0   # 0x0710
        FFMA_ACC_F0      R1, R6, R4   # 0x0714
        FFMA_ACC_F0      R3, R3, R5   # 0x0716
        FFMA_F0          R1, R1, R3, R4   # 0x0718
        ANDI             R2, R2, 1022   # 0x071c
        SHLI             R2, R2, 22   # 0x0720
        C_ADD            R1, R2   # 0x0724
        SETP_EQ_NP       P1, R0, R0, R14   # 0x0726
        MOV_P            R1, 1, R0, R0, R0   # 0x072a
        AND              R2, R0, R10, R0   # 0x072e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x0732
        MOV_P            R1, 1, R0, R0, R0   # 0x0736
        SETP_LT_NPI      P1, R0, R0, 0   # 0x073a
        SEL              R0, 1, R10, R1, R0   # 0x073e
        SETP_NE_NPI      P1, R0, R2, 0   # 0x0742
        MOV_P            R1, 1, R0, R0, R0   # 0x0746
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x074a
        MOV_P            R1, 1, R10, R0, R0   # 0x074e
        AND              R2, R1, R10, R0   # 0x0752
        FMUL             R0, R2, R13, R0   # 0x0756
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x075a
        ST_PRED_LOCAL    2, 224   # 0x075e
        SEL              R3, 1, R0, R2, R0   # 0x0762
        AND              R0, R3, R7, R0   # 0x0766
        MOVI48           R8, 1065353216   # 0x076a
        OR               R4, R0, R8, R0   # 0x0770
        RCP_F32          R5, R4, R0, R0   # 0x0774
        FNEG_F0          R0, R4, R0, R0   # 0x0778
        FFMA_F0          R6, R0, R5, R8   # 0x077c
        FFMA_ACC_F0      R5, R5, R6   # 0x0780
        FFMA_F0          R6, R0, R5, R8   # 0x0782
        FFMA_ACC_F0      R5, R5, R6   # 0x0786
        FFMA_F0          R6, R0, R5, R8   # 0x0788
        FFMA_ACC_F0      R5, R6, R5   # 0x078c
        ADDI             R6, R5, -1   # 0x078e
        FSUB             R7, R5, R6, R0   # 0x0792
        C_FMUL           R7, R9   # 0x0796
        FFMA_ACC_F0      R8, R0, R5   # 0x0798
        FFMA_F0          R4, R4, R7, R8   # 0x079a
        ANDI             R7, R5, 1   # 0x079e
        SETP_NE_NPI      P2, R0, R7, 0   # 0x07a2
        SEL              R7, 2, R6, R5, R0   # 0x07a6
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x07aa
        SEL              R7, 1, R7, R5, R0   # 0x07ae
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x07b2
        MOV_P            R7, 1, R6, R0, R0   # 0x07b6
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x07ba
        SEL              R4, 1, R7, R5, R0   # 0x07be
        ADDI             R6, R5, 1   # 0x07c2
        FSUB             R5, R6, R5, R0   # 0x07c6
        MOVI48           R7, 1056964608   # 0x07ca
        C_FMUL           R5, R7   # 0x07d0
        SEL              R7, 2, R6, R4, R0   # 0x07d2
        FFMA_F0          R5, R0, R5, R8   # 0x07d6
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x07da
        SEL              R7, 1, R7, R4, R0   # 0x07de
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x07e2
        MOV_P            R7, 1, R6, R0, R0   # 0x07e6
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x07ea
        MOV_P            R4, 1, R7, R0, R0   # 0x07ee
        SHRI             R3, R3, 23   # 0x07f2
        MOVI             R6, 24   # 0x07f6
        LD_PRED_LOCAL    2, 224   # 0x07fa
        SEL              R5, 1, R6, R12, R0   # 0x07fe
        SUB              R3, R5, R3, R0   # 0x0802
        SHRI             R5, R4, 23   # 0x0806
        C_ADD            R5, R3   # 0x080a
        MOVI48           R3, 4294967170   # 0x080c
        C_SUB            R3, R5   # 0x0812
        SETP_LT_NP       P1, R0, R6, R3   # 0x0814
        ST_PRED_LOCAL    2, 224   # 0x0818
        MOVI             R6, 24   # 0x081c
        MOV_P            R3, 1, R6, R0, R0   # 0x0820
        ADDI             R6, R3, -1   # 0x0824
        MOVI             R7, 1   # 0x0828
        SHL              R6, R7, R6, R0   # 0x082c
        C_SHL            R7, R3   # 0x0830
        MOVI48           R8, 8388607   # 0x0832
        C_AND            R8, R4   # 0x0838
        MOVI48           R9, 8388608   # 0x083a
        C_OR             R9, R8   # 0x0840
        SHR              R3, R9, R3, R0   # 0x0842
        ADDI             R7, R7, -1   # 0x0846
        C_AND            R7, R9   # 0x084a
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x084c
        ST_PRED_LOCAL    2, 228   # 0x0850
        SETP_EQ_NP       P1, R0, R7, R6   # 0x0854
        ST_PRED_LOCAL    2, 232   # 0x0858
        SHLI             R6, R5, 23   # 0x085c
        C_OR             R6, R8   # 0x0860
        MOVI48           R7, 1065353216   # 0x0862
        FFMA_F0          R0, R0, R4, R7   # 0x0868
        ANDI             R4, R3, 1   # 0x086c
        SETP_NE_NPI      P1, R0, R4, 0   # 0x0870
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0874
        PAND             P1, 2, 1   # 0x0878
        SETP_LT_F_NP     P2, R0, R12, R0   # 0x087a
        POR              P1, 2, 1   # 0x087e
        LD_PRED_LOCAL    4, 228   # 0x0880
        PAND             P1, 2, 1   # 0x0884
        ADD              R0, R6, R7, R0   # 0x0886
        LD_PRED_LOCAL    4, 224   # 0x088a
        POR              P1, 2, 1   # 0x088e
        ADDI_P           R3, 1, R3, 1   # 0x0890
        LD_PRED_LOCAL    2, 224   # 0x0894
        MOV_P            R3, 1, R12, R0, R0   # 0x0898
        MOVI48           R4, 4294967169   # 0x089c
        SETP_LT_NP       P1, R0, R4, R5   # 0x08a2
        MOV_P            R3, 1, R0, R0, R0   # 0x08a6
        MOVI             R0, 127   # 0x08aa
        SETP_LT_NP       P1, R0, R0, R5   # 0x08ae
        MOV_P            R3, 1, R14, R0, R0   # 0x08b2
        SETP_EQ_NP       P1, R0, R2, R14   # 0x08b6
        MOV_P            R3, 1, R12, R0, R0   # 0x08ba
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x08be
        MOV_P            R3, 1, R14, R0, R0   # 0x08c2
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x08c6
        MOVI48           R14, 8388608   # 0x08ca
        MOVI48           R0, 2147483648   # 0x08d0
        C_AND            R0, R1   # 0x08d6
        C_OR             R0, R3   # 0x08d8
        MOV_P            R0, 1, R10, R0, R0   # 0x08da
        MOVI48           R1, 1080452710   # 0x08de
        ST_LOCAL         R1, 24   # 0x08e4
        LD_LOCAL         R1, 40   # 0x08e8
        C_FMUL           R1, R0   # 0x08ec
        ST_LOCAL         R1, 40   # 0x08ee
        C_FMUL           R11, R0   # 0x08f2
        ST_LOCAL         R11, 16   # 0x08f4
        FNEG_F0          R7, R0, R0, R0   # 0x08f8
        MOVI             R3, 0   # 0x08fc
        MOVI             R4, 0   # 0x0900
        MOVI             R5, 0   # 0x0904
        MOVI             R0, 0   # 0x0908
        ST_LOCAL         R0, 28   # 0x090c
        ST_LOCAL         R0, 32   # 0x0910
        MOVI48           R0, 1065353216   # 0x0914
        ST_LOCAL         R0, 152   # 0x091a
        ST_LOCAL         R0, 156   # 0x091e
        ST_LOCAL         R0, 160   # 0x0922
        MOVI             R0, 0   # 0x0926
        ST_LOCAL         R0, 120   # 0x092a
L092e:  ST_LOCAL         R7, 20   # 0x092e
        ST_LOCAL         R5, 136   # 0x0932
        ST_LOCAL         R4, 132   # 0x0936
        ST_LOCAL         R3, 128   # 0x093a
        FABS_F0          R1, R7, R0, R0   # 0x093e
        C_FMUL           R1, R13   # 0x0942
        AND              R2, R7, R10, R0   # 0x0944
        ST_LOCAL         R2, 100   # 0x0948
        SETP_LT_U_NP     P1, R0, R2, R14   # 0x094c
        ST_PRED_LOCAL    2, 228   # 0x0950
        ST_LOCAL         R1, 140   # 0x0954
        SEL              R1, 1, R1, R2, R0   # 0x0958
        ST_LOCAL         R1, 44   # 0x095c
        MOVI48           R0, 8388607   # 0x0960
        C_AND            R0, R1   # 0x0966
        MOVI48           R8, 8388608   # 0x0968
        MOVI48           R11, 8388607   # 0x096e
        MOVI48           R4, 1065353216   # 0x0974
        C_OR             R0, R4   # 0x097a
        RCP_F32          R1, R0, R0, R0   # 0x097c
        FNEG_F0          R3, R0, R0, R0   # 0x0980
        FFMA_F0          R2, R3, R1, R4   # 0x0984
        FFMA_ACC_F0      R1, R1, R2   # 0x0988
        FFMA_F0          R2, R3, R1, R4   # 0x098a
        FFMA_ACC_F0      R1, R1, R2   # 0x098e
        FFMA_F0          R2, R3, R1, R4   # 0x0990
        FFMA_ACC_F0      R1, R2, R1   # 0x0994
        ADDI             R2, R1, -1   # 0x0996
        FSUB             R6, R1, R2, R0   # 0x099a
        MOVI48           R5, 1056964608   # 0x099e
        C_FMUL           R6, R5   # 0x09a4
        MOVI48           R10, 1056964608   # 0x09a6
        FFMA_F0          R5, R3, R1, R4   # 0x09ac
        FFMA_F0          R0, R0, R6, R5   # 0x09b0
        ANDI             R6, R1, 1   # 0x09b4
        SETP_NE_NPI      P1, R0, R6, 0   # 0x09b8
        SEL              R6, 1, R2, R1, R0   # 0x09bc
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x09c0
        SEL              R6, 2, R6, R1, R0   # 0x09c4
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x09c8
        MOV_P            R6, 2, R2, R0, R0   # 0x09cc
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x09d0
        SEL              R9, 2, R6, R1, R0   # 0x09d4
        ADDI             R0, R1, 1   # 0x09d8
        FSUB             R1, R0, R1, R0   # 0x09dc
        SEL              R2, 1, R0, R9, R0   # 0x09e0
        C_FMUL           R1, R10   # 0x09e4
        MOVI48           R14, 1056964608   # 0x09e6
        FFMA_F0          R1, R3, R1, R5   # 0x09ec
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x09f0
        MOVI48           R4, 2147483647   # 0x09f4
        SEL              R10, 1, R2, R9, R0   # 0x09fa
        SETP_LT_F_NP     P1, R0, R12, R1   # 0x09fe
        MOV_P            R10, 1, R0, R0, R0   # 0x0a02
        LD_LOCAL         R0, 16   # 0x0a06
        ST_LOCAL         R0, 16   # 0x0a0a
        FABS_F0          R1, R0, R0, R0   # 0x0a0e
        C_FMUL           R1, R13   # 0x0a12
        AND              R2, R0, R4, R0   # 0x0a14
        ST_LOCAL         R2, 108   # 0x0a18
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x0a1c
        ST_PRED_LOCAL    2, 224   # 0x0a20
        ST_LOCAL         R1, 148   # 0x0a24
        SEL              R0, 1, R1, R2, R0   # 0x0a28
        ST_LOCAL         R0, 36   # 0x0a2c
        C_AND            R0, R11   # 0x0a30
        MOVI48           R2, 1065353216   # 0x0a32
        OR               R7, R0, R2, R0   # 0x0a38
        RCP_F32          R0, R7, R0, R0   # 0x0a3c
        FNEG_F0          R12, R7, R0, R0   # 0x0a40
        ST_LOCAL         R12, 12   # 0x0a44
        FFMA_F0          R6, R12, R0, R2   # 0x0a48
        FFMA_ACC_F0      R0, R0, R6   # 0x0a4c
        FFMA_F0          R6, R12, R0, R2   # 0x0a4e
        FFMA_ACC_F0      R0, R0, R6   # 0x0a52
        FFMA_F0          R6, R12, R0, R2   # 0x0a54
        FFMA_F0          R1, R6, R0, R0   # 0x0a58
        ADDI             R8, R1, -1   # 0x0a5c
        FSUB             R11, R1, R8, R0   # 0x0a60
        C_FMUL           R11, R14   # 0x0a64
        FFMA_F0          R6, R12, R1, R2   # 0x0a66
        FFMA_F0          R7, R7, R11, R6   # 0x0a6a
        ANDI             R11, R1, 1   # 0x0a6e
        SETP_NE_NPI      P1, R0, R11, 0   # 0x0a72
        ST_PRED_LOCAL    2, 236   # 0x0a76
        SEL              R11, 1, R8, R1, R0   # 0x0a7a
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x0a7e
        SEL              R12, 1, R11, R1, R0   # 0x0a82
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x0a86
        MOV_P            R12, 1, R8, R0, R0   # 0x0a8a
        LD_LOCAL         R0, 40   # 0x0a8e
        ST_LOCAL         R0, 40   # 0x0a92
        FABS_F0          R2, R0, R0, R0   # 0x0a96
        C_FMUL           R2, R13   # 0x0a9a
        C_AND            R4, R0   # 0x0a9c
        ST_LOCAL         R4, 104   # 0x0a9e
        MOVI48           R0, 8388608   # 0x0aa2
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x0aa8
        ST_PRED_LOCAL    2, 232   # 0x0aac
        ST_LOCAL         R2, 144   # 0x0ab0
        SEL              R8, 1, R2, R4, R0   # 0x0ab4
        MOVI48           R0, 8388607   # 0x0ab8
        AND              R7, R8, R0, R0   # 0x0abe
        MOVI48           R4, 1065353216   # 0x0ac2
        OR               R14, R7, R4, R0   # 0x0ac8
        RCP_F32          R11, R14, R0, R0   # 0x0acc
        FNEG_F0          R7, R14, R0, R0   # 0x0ad0
        FFMA_F0          R13, R7, R11, R4   # 0x0ad4
        FFMA_ACC_F0      R11, R11, R13   # 0x0ad8
        FFMA_F0          R13, R7, R11, R4   # 0x0ada
        FFMA_ACC_F0      R11, R11, R13   # 0x0ade
        FFMA_F0          R13, R7, R11, R4   # 0x0ae0
        FFMA_F0          R13, R13, R11, R11   # 0x0ae4
        ADDI             R2, R13, -1   # 0x0ae8
        FSUB             R0, R13, R2, R0   # 0x0aec
        MOVI48           R11, 1056964608   # 0x0af0
        C_FMUL           R0, R11   # 0x0af6
        FFMA_F0          R11, R7, R13, R4   # 0x0af8
        FFMA_F0          R0, R14, R0, R11   # 0x0afc
        ANDI             R14, R13, 1   # 0x0b00
        SETP_NE_NPI      P1, R0, R14, 0   # 0x0b04
        SEL              R14, 1, R2, R13, R0   # 0x0b08
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0b0c
        SEL              R4, 2, R14, R13, R0   # 0x0b10
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0b14
        MOV_P            R4, 2, R2, R0, R0   # 0x0b18
        MOVI             R0, 0   # 0x0b1c
        SETP_LT_F_NP     P2, R0, R0, R5   # 0x0b20
        MOV_P            R9, 2, R10, R0, R0   # 0x0b24
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x0b28
        SEL              R10, 2, R12, R1, R0   # 0x0b2c
        ADDI             R0, R1, 1   # 0x0b30
        FSUB             R1, R0, R1, R0   # 0x0b34
        LD_PRED_LOCAL    4, 232   # 0x0b38
        SEL              R2, 2, R0, R10, R0   # 0x0b3c
        MOVI48           R14, 1056964608   # 0x0b40
        C_FMUL           R1, R14   # 0x0b46
        LD_LOCAL         R5, 12   # 0x0b48
        FFMA_F0          R1, R5, R1, R6   # 0x0b4c
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x0b50
        SEL              R2, 2, R2, R10, R0   # 0x0b54
        MOVI             R5, 0   # 0x0b58
        SETP_LT_F_NP     P2, R0, R5, R1   # 0x0b5c
        MOV_P            R2, 2, R0, R0, R0   # 0x0b60
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x0b64
        SEL              R12, 2, R4, R13, R0   # 0x0b68
        ADDI             R0, R13, 1   # 0x0b6c
        FSUB             R1, R0, R13, R0   # 0x0b70
        MOVI48           R13, 1266679808   # 0x0b74
        C_FMUL           R1, R14   # 0x0b7a
        SEL              R4, 1, R0, R12, R0   # 0x0b7c
        FFMA_F0          R1, R7, R1, R11   # 0x0b80
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0b84
        SEL              R4, 1, R4, R12, R0   # 0x0b88
        MOVI             R5, 0   # 0x0b8c
        SETP_LT_F_NP     P1, R0, R5, R1   # 0x0b90
        MOV_P            R4, 1, R0, R0, R0   # 0x0b94
        MOVI             R0, 0   # 0x0b98
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x0b9c
        MOV_P            R12, 1, R4, R0, R0   # 0x0ba0
        MOVI             R0, 0   # 0x0ba4
        SETP_LT_F_NP     P1, R0, R0, R6   # 0x0ba8
        MOV_P            R10, 1, R2, R0, R0   # 0x0bac
        LD_LOCAL         R0, 44   # 0x0bb0
        SHRI             R0, R0, 23   # 0x0bb4
        MOVI             R6, 0   # 0x0bb8
        MOVI             R14, 24   # 0x0bbc
        LD_PRED_LOCAL    2, 228   # 0x0bc0
        SEL              R1, 1, R14, R6, R0   # 0x0bc4
        SUB              R0, R1, R0, R0   # 0x0bc8
        SHRI             R1, R9, 23   # 0x0bcc
        ADD              R4, R1, R0, R0   # 0x0bd0
        MOVI48           R0, 4294967170   # 0x0bd4
        C_SUB            R0, R4   # 0x0bda
        SETP_LT_NP       P1, R0, R14, R0   # 0x0bdc
        ST_PRED_LOCAL    2, 228   # 0x0be0
        MOV_P            R0, 1, R14, R0, R0   # 0x0be4
        MOVI             R11, 1   # 0x0be8
        SHL              R1, R11, R0, R0   # 0x0bec
        ADDI             R1, R1, -1   # 0x0bf0
        MOVI48           R2, 1065353216   # 0x0bf4
        FFMA_ACC_F0      R2, R3, R9   # 0x0bfa
        MOVI48           R5, 8388607   # 0x0bfc
        C_AND            R9, R5   # 0x0c02
        MOVI48           R3, 8388608   # 0x0c04
        C_OR             R3, R9   # 0x0c0a
        C_AND            R1, R3   # 0x0c0c
        C_SHR            R3, R0   # 0x0c0e
        ADDI             R0, R0, -1   # 0x0c10
        SHL              R0, R11, R0, R0   # 0x0c14
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0c18
        ST_PRED_LOCAL    2, 236   # 0x0c1c
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0c20
        ST_PRED_LOCAL    2, 240   # 0x0c24
        SHLI             R0, R4, 23   # 0x0c28
        C_OR             R0, R9   # 0x0c2c
        ANDI             R1, R3, 1   # 0x0c2e
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0c32
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0c36
        PAND             P1, 2, 1   # 0x0c3a
        MOVI             R1, 0   # 0x0c3c
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x0c40
        POR              P1, 2, 1   # 0x0c44
        LD_PRED_LOCAL    4, 236   # 0x0c46
        PAND             P1, 2, 1   # 0x0c4a
        LD_PRED_LOCAL    4, 232   # 0x0c4c
        POR              P1, 2, 1   # 0x0c50
        ADDI_P           R3, 1, R3, 1   # 0x0c52
        LD_PRED_LOCAL    2, 228   # 0x0c56
        MOV_P            R3, 1, R6, R0, R0   # 0x0c5a
        MOVI48           R2, 1065353216   # 0x0c5e
        C_ADD            R0, R2   # 0x0c64
        MOVI48           R1, 4294967169   # 0x0c66
        SETP_LT_NP       P1, R0, R1, R4   # 0x0c6c
        MOV_P            R3, 1, R0, R0, R0   # 0x0c70
        SHRI             R0, R8, 23   # 0x0c74
        LD_PRED_LOCAL    2, 232   # 0x0c78
        SEL              R1, 1, R14, R6, R0   # 0x0c7c
        SUB              R0, R1, R0, R0   # 0x0c80
        SHRI             R1, R12, 23   # 0x0c84
        ADD              R8, R1, R0, R0   # 0x0c88
        MOVI48           R0, 4294967170   # 0x0c8c
        C_SUB            R0, R8   # 0x0c92
        SETP_LT_NP       P1, R0, R14, R0   # 0x0c94
        ST_PRED_LOCAL    2, 228   # 0x0c98
        MOV_P            R0, 1, R14, R0, R0   # 0x0c9c
        MOVI             R11, 1   # 0x0ca0
        SHL              R1, R11, R0, R0   # 0x0ca4
        ADDI             R1, R1, -1   # 0x0ca8
        FFMA_ACC_F0      R2, R7, R12   # 0x0cac
        AND              R9, R12, R5, R0   # 0x0cae
        MOVI48           R5, 8388608   # 0x0cb2
        OR               R7, R9, R5, R0   # 0x0cb8
        C_AND            R1, R7   # 0x0cbc
        C_SHR            R7, R0   # 0x0cbe
        ADDI             R0, R0, -1   # 0x0cc0
        SHL              R0, R11, R0, R0   # 0x0cc4
        MOVI             R12, 1   # 0x0cc8
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0ccc
        ST_PRED_LOCAL    2, 232   # 0x0cd0
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0cd4
        ST_PRED_LOCAL    2, 236   # 0x0cd8
        SHLI             R0, R8, 23   # 0x0cdc
        C_OR             R0, R9   # 0x0ce0
        ANDI             R1, R7, 1   # 0x0ce2
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0ce6
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0cea
        PAND             P1, 2, 1   # 0x0cee
        MOVI             R1, 0   # 0x0cf0
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x0cf4
        POR              P1, 2, 1   # 0x0cf8
        LD_PRED_LOCAL    4, 232   # 0x0cfa
        PAND             P1, 2, 1   # 0x0cfe
        LD_PRED_LOCAL    4, 228   # 0x0d00
        POR              P1, 2, 1   # 0x0d04
        ADDI_P           R7, 1, R7, 1   # 0x0d06
        LD_PRED_LOCAL    2, 228   # 0x0d0a
        MOV_P            R7, 1, R6, R0, R0   # 0x0d0e
        MOVI48           R5, 1065353216   # 0x0d12
        C_ADD            R0, R5   # 0x0d18
        MOVI48           R1, 4294967169   # 0x0d1a
        SETP_LT_NP       P1, R0, R1, R8   # 0x0d20
        MOV_P            R7, 1, R0, R0, R0   # 0x0d24
        LD_LOCAL         R0, 36   # 0x0d28
        SHRI             R0, R0, 23   # 0x0d2c
        LD_PRED_LOCAL    2, 224   # 0x0d30
        SEL              R1, 1, R14, R6, R0   # 0x0d34
        SUB              R0, R1, R0, R0   # 0x0d38
        SHRI             R1, R10, 23   # 0x0d3c
        ADD              R2, R1, R0, R0   # 0x0d40
        MOVI48           R0, 4294967170   # 0x0d44
        SUB              R1, R0, R2, R0   # 0x0d4a
        SETP_LT_NP       P1, R0, R14, R1   # 0x0d4e
        ST_PRED_LOCAL    2, 224   # 0x0d52
        MOV_P            R1, 1, R14, R0, R0   # 0x0d56
        LD_LOCAL         R0, 12   # 0x0d5a
        FFMA_F0          R9, R0, R10, R5   # 0x0d5e
        MOVI48           R0, 8388607   # 0x0d62
        C_AND            R10, R0   # 0x0d68
        SHL              R0, R12, R1, R0   # 0x0d6a
        MOVI             R14, 1   # 0x0d6e
        ADDI             R0, R0, -1   # 0x0d72
        MOVI48           R5, 8388608   # 0x0d76
        OR               R11, R10, R5, R0   # 0x0d7c
        AND              R12, R11, R0, R0   # 0x0d80
        SHR              R0, R11, R1, R0   # 0x0d84
        ADDI             R1, R1, -1   # 0x0d88
        MOVI             R5, 1   # 0x0d8c
        ST_LOCAL         R5, 44   # 0x0d90
        SHL              R1, R14, R1, R0   # 0x0d94
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x0d98
        ST_PRED_LOCAL    2, 228   # 0x0d9c
        MOVI48           R11, 8388608   # 0x0da0
        SETP_EQ_NP       P1, R0, R12, R1   # 0x0da6
        ST_PRED_LOCAL    2, 232   # 0x0daa
        MOVI             R12, 0   # 0x0dae
        SHLI             R1, R2, 23   # 0x0db2
        C_OR             R1, R10   # 0x0db6
        ANDI             R10, R0, 1   # 0x0db8
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0dbc
        ST_PRED_LOCAL    2, 236   # 0x0dc0
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x0dc4
        ST_PRED_LOCAL    2, 240   # 0x0dc8
        MOVI48           R10, 2147483647   # 0x0dcc
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x0dd2
        LD_PRED_LOCAL    4, 232   # 0x0dd6
        PAND             P1, 1, 2   # 0x0dda
        LD_PRED_LOCAL    4, 236   # 0x0ddc
        POR              P1, 2, 1   # 0x0de0
        LD_PRED_LOCAL    4, 228   # 0x0de2
        PAND             P1, 2, 1   # 0x0de6
        MOVI48           R5, 1065353216   # 0x0de8
        C_ADD            R1, R5   # 0x0dee
        LD_PRED_LOCAL    4, 224   # 0x0df0
        POR              P1, 2, 1   # 0x0df4
        ADDI_P           R0, 1, R0, 1   # 0x0df6
        LD_PRED_LOCAL    2, 224   # 0x0dfa
        MOV_P            R0, 1, R6, R0, R0   # 0x0dfe
        MOVI48           R5, 4294967169   # 0x0e02
        SETP_LT_NP       P1, R0, R5, R2   # 0x0e08
        LD_LOCAL         R9, 40   # 0x0e0c
        MOV_P            R0, 1, R1, R0, R0   # 0x0e10
        MOVI             R5, 127   # 0x0e14
        SETP_LT_NP       P1, R0, R5, R4   # 0x0e18
        ST_PRED_LOCAL    2, 224   # 0x0e1c
        SETP_LT_NP       P2, R0, R5, R8   # 0x0e20
        SETP_LT_NP       P1, R0, R5, R2   # 0x0e24
        MOVI48           R2, 2139095040   # 0x0e28
        MOV_P            R0, 1, R2, R0, R0   # 0x0e2e
        MOV_P            R7, 2, R2, R0, R0   # 0x0e32
        LD_LOCAL         R8, 104   # 0x0e36
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0e3a
        MOV_P            R7, 1, R6, R0, R0   # 0x0e3e
        LD_LOCAL         R5, 108   # 0x0e42
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0e46
        MOV_P            R0, 1, R6, R0, R0   # 0x0e4a
        LD_PRED_LOCAL    2, 224   # 0x0e4e
        MOV_P            R3, 1, R2, R0, R0   # 0x0e52
        LD_LOCAL         R4, 100   # 0x0e56
        SETP_EQ_NP       P1, R0, R4, R2   # 0x0e5a
        MOV_P            R3, 1, R6, R0, R0   # 0x0e5e
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x0e62
        MOV_P            R3, 1, R2, R0, R0   # 0x0e66
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x0e6a
        MOV_P            R0, 1, R2, R0, R0   # 0x0e6e
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x0e72
        C_MOV            R1, R8   # 0x0e76
        MOV_P            R7, 1, R2, R0, R0   # 0x0e78
        SETP_LT_U_NP     P1, R0, R2, R1   # 0x0e7c
        ST_PRED_LOCAL    2, 224   # 0x0e80
        SETP_LT_U_NP     P2, R0, R2, R5   # 0x0e84
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x0e88
        MOVI48           R4, 2147483648   # 0x0e8c
        LD_LOCAL         R1, 20   # 0x0e92
        C_AND            R1, R4   # 0x0e96
        LD_LOCAL         R2, 16   # 0x0e98
        C_AND            R2, R4   # 0x0e9c
        C_AND            R4, R9   # 0x0e9e
        C_OR             R4, R7   # 0x0ea0
        C_OR             R2, R0   # 0x0ea2
        C_OR             R3, R1   # 0x0ea4
        MOV_P            R3, 1, R10, R0, R0   # 0x0ea6
        MOV_P            R2, 2, R10, R0, R0   # 0x0eaa
        LD_PRED_LOCAL    2, 224   # 0x0eae
        MOV_P            R4, 1, R10, R0, R0   # 0x0eb2
        MOVI48           R1, 4294967295   # 0x0eb6
        MOVI48           R0, 4294967295   # 0x0ebc
        ST_LOCAL         R0, 36   # 0x0ec2
        C_ST_GLOBAL      R1, R15   # 0x0ec6
        MOVI48           R0, 1900671690   # 0x0ec8
        ST_LOCAL         R0, 12   # 0x0ece
        LD_LOCAL         R0, 24   # 0x0ed2
        FNEG_F0          R0, R0, R0, R0   # 0x0ed6
        ST_LOCAL         R3, 68   # 0x0eda
        C_FMUL           R0, R3   # 0x0ede
        ST_LOCAL         R0, 72   # 0x0ee0
        LD_LOCAL         R0, 28   # 0x0ee4
        FNEG_F0          R0, R0, R0, R0   # 0x0ee8
        ST_LOCAL         R4, 60   # 0x0eec
        C_FMUL           R0, R4   # 0x0ef0
        ST_LOCAL         R0, 76   # 0x0ef2
        LD_LOCAL         R0, 32   # 0x0ef6
        FNEG_F0          R0, R0, R0, R0   # 0x0efa
        ST_LOCAL         R2, 64   # 0x0efe
        C_FMUL           R0, R2   # 0x0f02
        ST_LOCAL         R0, 80   # 0x0f04
        LD_LOCAL         R14, 84   # 0x0f08
L0f0c:  MOVI             R0, 32   # 0x0f0c
        C_SUB            R0, R6   # 0x0f10
        MOVI48           R1, 321332815   # 0x0f12
        SHL              R0, R1, R0, R0   # 0x0f18
        MOVI48           R3, 642665631   # 0x0f1c
        SHR              R2, R3, R6, R0   # 0x0f22
        C_OR             R0, R2   # 0x0f26
        ADDI             R2, R6, -32   # 0x0f28
        SHR              R2, R1, R2, R0   # 0x0f2c
        SETP_LT_U_NPI    P1, R0, R6, 32   # 0x0f30
        MOV_P            R2, 1, R0, R0, R0   # 0x0f34
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0f38
        MOV_P            R2, 1, R3, R0, R0   # 0x0f3c
        ANDI             R0, R2, 1   # 0x0f40
        SETP_NE_NPI      P1, R0, R0, 0   # 0x0f44
        BRA_PRED         5, L1106   # 0x0f48
        ST_LOCAL         R14, 84   # 0x0f4c
        MOVI             R0, 2   # 0x0f50
        LD_GLOBAL        R0, R0, 28   # 0x0f54
        SHLI             R2, R6, 3   # 0x0f58
        ADDI             R2, R2, 2816   # 0x0f5c
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x0f60
        ADDI             R2, R6, 1   # 0x0f64
        ST_LOCAL         R2, 56   # 0x0f68
        MULI             R9, R2, 24   # 0x0f6c
        ADDI             R2, R9, 3320   # 0x0f70
        LD_GLOBAL_IDX    R2, R0, R2, 0, 0   # 0x0f74
        ADDI             R4, R9, 3332   # 0x0f78
        LD_GLOBAL_IDX    R4, R0, R4, 0, 0   # 0x0f7c
        ST_LOCAL         R1, 52   # 0x0f80
        MULI             R11, R1, 24   # 0x0f84
        ADDI             R6, R11, 3320   # 0x0f88
        LD_GLOBAL_IDX    R6, R0, R6, 0, 0   # 0x0f8c
        ADDI             R10, R11, 3332   # 0x0f90
        LD_GLOBAL_IDX    R10, R0, R10, 0, 0   # 0x0f94
        LD_LOCAL         R1, 64   # 0x0f98
        LD_LOCAL         R3, 80   # 0x0f9c
        FFMA_F0          R5, R10, R1, R3   # 0x0fa0
        ST_LOCAL         R5, 48   # 0x0fa4
        FFMA_F0          R6, R6, R1, R3   # 0x0fa8
        FFMA_F0          R10, R4, R1, R3   # 0x0fac
        FFMA_F0          R2, R2, R1, R3   # 0x0fb0
        ADDI             R4, R9, 3324   # 0x0fb4
        LD_GLOBAL_IDX    R12, R0, R4, 0, 0   # 0x0fb8
        ADDI             R4, R9, 3336   # 0x0fbc
        LD_GLOBAL_IDX    R3, R0, R4, 0, 0   # 0x0fc0
        ADDI             R4, R11, 3324   # 0x0fc4
        LD_GLOBAL_IDX    R14, R0, R4, 0, 0   # 0x0fc8
        ADDI             R4, R11, 3336   # 0x0fcc
        LD_GLOBAL_IDX    R4, R0, R4, 0, 0   # 0x0fd0
        LD_LOCAL         R1, 60   # 0x0fd4
        LD_LOCAL         R5, 76   # 0x0fd8
        FFMA_F0          R13, R4, R1, R5   # 0x0fdc
        FFMA_F0          R14, R14, R1, R5   # 0x0fe0
        FFMA_F0          R4, R3, R1, R5   # 0x0fe4
        FFMA_F0          R12, R12, R1, R5   # 0x0fe8
        ADDI             R5, R11, 3340   # 0x0fec
        ADDI             R11, R11, 3328   # 0x0ff0
        LD_GLOBAL_IDX    R11, R0, R11, 0, 0   # 0x0ff4
        LD_GLOBAL_IDX    R5, R0, R5, 0, 0   # 0x0ff8
        ADDI             R1, R9, 3328   # 0x0ffc
        LD_GLOBAL_IDX    R3, R0, R1, 0, 0   # 0x1000
        ADDI             R9, R9, 3340   # 0x1004
        LD_GLOBAL_IDX    R0, R0, R9, 0, 0   # 0x1008
        LD_LOCAL         R7, 68   # 0x100c
        LD_LOCAL         R1, 72   # 0x1010
        FFMA_F0          R8, R0, R7, R1   # 0x1014
        FFMA_F0          R0, R3, R7, R1   # 0x1018
        FFMA_F0          R9, R5, R7, R1   # 0x101c
        FFMA_F0          R11, R11, R7, R1   # 0x1020
        FMAX             R1, R12, R4, R0   # 0x1024
        FMAX             R5, R2, R10, R0   # 0x1028
        C_FMIN           R5, R1   # 0x102c
        C_FMIN           R12, R4   # 0x102e
        C_FMIN           R2, R10   # 0x1030
        FMAX             R1, R14, R13, R0   # 0x1032
        LD_LOCAL         R4, 48   # 0x1036
        FMAX             R3, R6, R4, R0   # 0x103a
        C_FMIN           R3, R1   # 0x103e
        FMAX             R10, R0, R8, R0   # 0x1040
        LD_LOCAL         R1, 12   # 0x1044
        C_FMIN           R10, R1   # 0x1048
        C_FMIN           R10, R5   # 0x104a
        C_FMAX           R2, R12   # 0x104c
        MOVI             R12, 0   # 0x104e
        C_FMIN           R0, R8   # 0x1052
        C_FMAX           R0, R12   # 0x1054
        C_FMAX           R0, R2   # 0x1056
        C_FMIN           R14, R13   # 0x1058
        C_FMIN           R6, R4   # 0x105a
        FMAX             R2, R11, R9, R0   # 0x105c
        C_FMIN           R2, R1   # 0x1060
        SETP_LE_F_NP     P1, R0, R0, R10   # 0x1062
        PXOR             P1, 1, 0   # 0x1066
        C_FMIN           R2, R3   # 0x1068
        C_FMAX           R6, R14   # 0x106a
        C_FMIN           R11, R9   # 0x106c
        C_FMAX           R11, R12   # 0x106e
        C_FMAX           R11, R6   # 0x1070
        BRA_PRED         1, L10a8   # 0x1072
        SETP_LE_F_NP     P1, R0, R11, R2   # 0x1076
        PXOR             P1, 1, 0   # 0x107a
        BRA_PRED         1, L10a8   # 0x107c
        SETP_LT_F_NP     P1, R0, R11, R0   # 0x1080
        LD_LOCAL         R1, 52   # 0x1084
        LD_LOCAL         R0, 56   # 0x1088
        SEL              R6, 1, R1, R0, R0   # 0x108c
        MOV_P            R1, 1, R0, R0, R0   # 0x1090
        LD_LOCAL         R0, 44   # 0x1094
        ST_GLOBAL_IDX    R1, R15, R0, 1, 0   # 0x1098
        C_ADDI           R0, 1   # 0x109c
        ST_LOCAL         R0, 44   # 0x109e
        LD_LOCAL         R14, 84   # 0x10a2
        C_BRA            L10e0   # 0x10a6
L10a8:  SETP_LE_F_NP     P1, R0, R0, R10   # 0x10a8
        LD_LOCAL         R14, 84   # 0x10ac
        BRA_PRED         1, L10be   # 0x10b0
        SETP_LE_F_NP     P1, R0, R11, R2   # 0x10b4
        PXOR             P1, 1, 0   # 0x10b8
        BRA_PRED         1, L10d0   # 0x10ba
L10be:  SETP_LE_F_NP     P1, R0, R0, R10   # 0x10be
        LD_LOCAL         R6, 52   # 0x10c2
        LD_LOCAL         R0, 56   # 0x10c6
        MOV_P            R6, 1, R0, R0, R0   # 0x10ca
        C_BRA            L10e0   # 0x10ce
L10d0:  LD_LOCAL         R0, 44   # 0x10d0
        ADDI             R0, R0, -1   # 0x10d4
        ST_LOCAL         R0, 44   # 0x10d8
        LD_GLOBAL_IDX    R6, R15, R0, 1, 0   # 0x10dc
L10e0:  MOVI48           R13, 1266679808   # 0x10e0
        MOVI48           R10, 2147483647   # 0x10e6
        LD_LOCAL         R9, 40   # 0x10ec
        C_ADDI           R14, 1   # 0x10f0
        SETP_NE_NPI      P1, R0, R6, -1   # 0x10f2
        MOVI48           R11, 8388608   # 0x10f6
        BRA_PRED         1, L130e   # 0x10fc
        MOVI48           R6, 4294967295   # 0x1100
L1106:  SETP_EQ_NPI      P1, R0, R6, -1   # 0x1106
        BRA_PRED         1, L1300   # 0x110a
        MOVI             R0, 32   # 0x110e
        C_SUB            R0, R6   # 0x1112
        MOVI48           R3, 321332815   # 0x1114
        SHL              R1, R3, R0, R0   # 0x111a
        MOVI48           R5, 642665631   # 0x111e
        SHR              R2, R5, R6, R0   # 0x1124
        C_OR             R1, R2   # 0x1128
        ADDI             R2, R6, -32   # 0x112a
        C_SHR            R3, R2   # 0x112e
        SETP_LT_U_NPI    P1, R0, R6, 32   # 0x1130
        MOV_P            R3, 1, R1, R0, R0   # 0x1134
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x1138
        MOV_P            R3, 1, R5, R0, R0   # 0x113c
        ANDI             R1, R3, 1   # 0x1140
        SETP_NE_NPI      P1, R0, R1, 0   # 0x1144
        BRA_PRED         1, L1306   # 0x1148
        MOVI48           R3, 1826150832   # 0x114c
        SHL              R0, R3, R0, R0   # 0x1152
        MOVI48           R4, 3652301664   # 0x1156
        SHR              R1, R4, R6, R0   # 0x115c
        C_OR             R0, R1   # 0x1160
        SHR              R1, R3, R2, R0   # 0x1162
        SETP_LT_U_NPI    P1, R0, R6, 32   # 0x1166
        MOV_P            R1, 1, R0, R0, R0   # 0x116a
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x116e
        MOV_P            R1, 1, R4, R0, R0   # 0x1172
        MOVI             R0, 2   # 0x1176
        LD_GLOBAL        R2, R0, 28   # 0x117a
        C_SHLI           R6, 3   # 0x117e
        ADDI             R0, R6, 2820   # 0x1180
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x1184
        ADDI             R3, R6, 2816   # 0x1188
        LD_GLOBAL_IDX    R6, R2, R3, 0, 0   # 0x118c
        C_ANDI           R1, 1   # 0x1190
        SETP_NE_NPI      P1, R0, R1, 0   # 0x1192
        BRA_PRED         5, L12ea   # 0x1196
        ADD              R7, R6, R0, R0   # 0x119a
L119e:  MULI             R1, R6, 40   # 0x119e
        MOVI             R0, 2   # 0x11a2
        LD_GLOBAL        R2, R0, 28   # 0x11a6
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x11aa
        LD_LOCAL         R3, 28   # 0x11ae
        FSUB             R3, R3, R0, R0   # 0x11b2
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x11b6
        LD_LOCAL         R4, 32   # 0x11ba
        FSUB             R4, R4, R0, R0   # 0x11be
        LD_LOCAL         R0, 16   # 0x11c2
        FMUL             R0, R0, R4, R0   # 0x11c6
        FFMA_ACC_F0      R0, R3, R9   # 0x11ca
        LD_GLOBAL_IDX    R5, R2, R1, 0, 8   # 0x11cc
        LD_LOCAL         R8, 24   # 0x11d0
        FSUB             R5, R8, R5, R0   # 0x11d4
        LD_LOCAL         R8, 20   # 0x11d8
        FFMA_ACC_F0      R0, R5, R8   # 0x11dc
        C_FMUL           R4, R4   # 0x11de
        FFMA_F0          R3, R3, R3, R4   # 0x11e0
        FFMA_ACC_F0      R3, R5, R5   # 0x11e4
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x11e6
        FNEG_F0          R2, R1, R0, R0   # 0x11ea
        FFMA_F0          R1, R1, R2, R3   # 0x11ee
        FNEG_F0          R1, R1, R0, R0   # 0x11f2
        FFMA_F0          R2, R0, R0, R1   # 0x11f6
        SETP_LT_F_NP     P1, R0, R12, R2   # 0x11fa
        PXOR             P1, 1, 0   # 0x11fe
        BRA_PRED         1, L12e0   # 0x1200
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1204
        MOVI             R1, 24   # 0x1208
        SEL              R1, 1, R1, R12, R0   # 0x120c
        FMUL             R3, R2, R13, R0   # 0x1210
        SEL              R3, 1, R3, R2, R0   # 0x1214
        MOVI48           R4, 8388607   # 0x1218
        C_AND            R4, R3   # 0x121e
        SHRI             R3, R3, 23   # 0x1220
        SUB              R1, R3, R1, R0   # 0x1224
        ADDI             R1, R1, -127   # 0x1228
        ANDI             R3, R1, 1   # 0x122c
        SHLI             R3, R3, 23   # 0x1230
        C_OR             R3, R4   # 0x1234
        MOVI48           R4, 1065353216   # 0x1236
        C_ADD            R3, R4   # 0x123c
        RSQRT_F32        R4, R3, R0, R0   # 0x123e
        FMUL             R5, R3, R4, R0   # 0x1242
        MOVI48           R9, 1056964608   # 0x1246
        C_FMUL           R4, R9   # 0x124c
        FNEG_F0          R8, R5, R0, R0   # 0x124e
        FFMA_F0          R8, R8, R4, R9   # 0x1252
        FFMA_ACC_F0      R5, R5, R8   # 0x1256
        FNEG_F0          R9, R5, R0, R0   # 0x1258
        FFMA_ACC_F0      R3, R9, R5   # 0x125c
        LD_LOCAL         R9, 40   # 0x125e
        FFMA_ACC_F0      R4, R4, R8   # 0x1262
        FFMA_F0          R3, R3, R4, R5   # 0x1264
        ANDI             R1, R1, 1022   # 0x1268
        SHLI             R1, R1, 22   # 0x126c
        C_ADD            R1, R3   # 0x1270
        MOVI48           R5, 2139095040   # 0x1272
        SETP_EQ_NP       P1, R0, R2, R5   # 0x1278
        MOV_P            R1, 1, R2, R0, R0   # 0x127c
        AND              R3, R2, R10, R0   # 0x1280
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x1284
        MOV_P            R1, 1, R2, R0, R0   # 0x1288
        SETP_LT_NPI      P1, R0, R2, 0   # 0x128c
        SEL              R2, 1, R10, R1, R0   # 0x1290
        SETP_NE_NPI      P1, R0, R3, 0   # 0x1294
        MOV_P            R1, 1, R2, R0, R0   # 0x1298
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x129c
        MOV_P            R1, 1, R10, R0, R0   # 0x12a0
        FNEG_F0          R2, R0, R0, R0   # 0x12a4
        FSUB             R0, R1, R0, R0   # 0x12a8
        FSUB             R1, R2, R1, R0   # 0x12ac
        MOVI48           R3, 953267991   # 0x12b0
        SETP_LE_F_NP     P1, R0, R1, R3   # 0x12b6
        MOV_P            R1, 1, R0, R0, R0   # 0x12ba
        SETP_LT_F_NP     P1, R0, R3, R1   # 0x12be
        LD_LOCAL         R2, 12   # 0x12c2
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x12c6
        PAND             P1, 1, 2   # 0x12ca
        LD_LOCAL         R0, 36   # 0x12cc
        MOV_P            R0, 1, R6, R0, R0   # 0x12d0
        ST_LOCAL         R0, 36   # 0x12d4
        MOV_P            R2, 1, R1, R0, R0   # 0x12d8
        ST_LOCAL         R2, 12   # 0x12dc
L12e0:  C_ADDI           R6, 1   # 0x12e0
        SETP_LT_NP       P1, R0, R6, R7   # 0x12e2
        BRA_PRED         1, L119e   # 0x12e6
L12ea:  C_ADDI           R14, 1   # 0x12ea
        LD_LOCAL         R0, 44   # 0x12ec
        ADDI             R0, R0, -1   # 0x12f0
        ST_LOCAL         R0, 44   # 0x12f4
        LD_GLOBAL_IDX    R6, R15, R0, 1, 0   # 0x12f8
        BRA              L1106   # 0x12fc
L1300:  MOVI48           R6, 4294967295   # 0x1300
L1306:  SETP_NE_NPI      P1, R0, R6, -1   # 0x1306
        BRA_PRED         5, L1312   # 0x130a
L130e:  BRA              L0f0c   # 0x130e
L1312:  LD_LOCAL         R0, 16   # 0x1312
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1316
        PXOR             P1, 1, 0   # 0x131a
        BRA_PRED         1, L156c   # 0x131c
        MOVI48           R0, 3212836864   # 0x1320
        LD_LOCAL         R1, 32   # 0x1326
        FSUB             R4, R0, R1, R0   # 0x132a
        ST_LOCAL         R4, 44   # 0x132e
        LD_LOCAL         R1, 108   # 0x1332
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1336
        ST_PRED_LOCAL    2, 224   # 0x133a
        LD_LOCAL         R0, 148   # 0x133e
        SEL              R2, 1, R0, R1, R0   # 0x1342
        MOVI48           R0, 8388607   # 0x1346
        C_AND            R0, R2   # 0x134c
        MOVI48           R9, 8388607   # 0x134e
        MOVI48           R8, 1065353216   # 0x1354
        OR               R1, R0, R8, R0   # 0x135a
        RCP_F32          R3, R1, R0, R0   # 0x135e
        FNEG_F0          R0, R1, R0, R0   # 0x1362
        FFMA_F0          R5, R0, R3, R8   # 0x1366
        FFMA_ACC_F0      R3, R3, R5   # 0x136a
        FABS_F0          R5, R4, R0, R0   # 0x136c
        C_FMUL           R5, R13   # 0x1370
        FFMA_F0          R6, R0, R3, R8   # 0x1372
        FFMA_F0          R7, R3, R6, R3   # 0x1376
        AND              R3, R4, R10, R0   # 0x137a
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x137e
        ST_PRED_LOCAL    2, 228   # 0x1382
        SEL              R6, 1, R5, R3, R0   # 0x1386
        AND              R5, R6, R9, R0   # 0x138a
        C_OR             R5, R8   # 0x138e
        FMUL             R8, R5, R7, R0   # 0x1390
        FFMA_F0          R9, R0, R8, R5   # 0x1394
        FFMA_F0          R7, R9, R7, R8   # 0x1398
        ADDI             R8, R7, -1   # 0x139c
        FSUB             R9, R7, R8, R0   # 0x13a0
        MOVI48           R4, 1056964608   # 0x13a4
        C_FMUL           R9, R4   # 0x13aa
        FFMA_F0          R10, R0, R7, R5   # 0x13ac
        FFMA_F0          R1, R1, R9, R10   # 0x13b0
        ANDI             R9, R7, 1   # 0x13b4
        SETP_NE_NPI      P1, R0, R9, 0   # 0x13b8
        SEL              R9, 1, R8, R7, R0   # 0x13bc
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x13c0
        SEL              R9, 2, R9, R7, R0   # 0x13c4
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x13c8
        MOV_P            R9, 2, R8, R0, R0   # 0x13cc
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x13d0
        SEL              R1, 2, R9, R7, R0   # 0x13d4
        ADDI             R8, R7, 1   # 0x13d8
        FSUB             R7, R8, R7, R0   # 0x13dc
        C_FMUL           R7, R4   # 0x13e0
        SEL              R9, 1, R8, R1, R0   # 0x13e2
        FFMA_F0          R7, R0, R7, R10   # 0x13e6
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x13ea
        MOVI48           R11, 8388608   # 0x13ee
        SEL              R9, 1, R9, R1, R0   # 0x13f4
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x13f8
        MOV_P            R9, 1, R8, R0, R0   # 0x13fc
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1400
        MOV_P            R1, 1, R9, R0, R0   # 0x1404
        SHRI             R7, R2, 23   # 0x1408
        MOVI             R2, 0   # 0x140c
        MOVI             R4, 24   # 0x1410
        LD_PRED_LOCAL    2, 224   # 0x1414
        SEL              R8, 1, R4, R2, R0   # 0x1418
        SUB              R7, R8, R7, R0   # 0x141c
        SHRI             R6, R6, 23   # 0x1420
        LD_PRED_LOCAL    2, 228   # 0x1424
        SEL              R8, 1, R4, R2, R0   # 0x1428
        C_SUB            R6, R8   # 0x142c
        C_ADD            R6, R7   # 0x142e
        SHRI             R7, R1, 23   # 0x1430
        C_ADD            R6, R7   # 0x1434
        MOVI             R9, 1   # 0x1436
        SUB              R7, R9, R6, R0   # 0x143a
        SETP_LT_NP       P1, R0, R4, R7   # 0x143e
        ST_PRED_LOCAL    2, 224   # 0x1442
        MOV_P            R7, 1, R4, R0, R0   # 0x1446
        FFMA_ACC_F0      R5, R0, R1   # 0x144a
        MOVI48           R0, 8388607   # 0x144c
        C_AND            R1, R0   # 0x1452
        ADDI             R0, R7, -1   # 0x1454
        SHL              R0, R9, R0, R0   # 0x1458
        SHL              R8, R9, R7, R0   # 0x145c
        ADDI             R8, R8, -1   # 0x1460
        OR               R9, R1, R11, R0   # 0x1464
        C_AND            R8, R9   # 0x1468
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x146a
        ST_PRED_LOCAL    2, 228   # 0x146e
        MOVI48           R10, 2147483647   # 0x1472
        SETP_EQ_NP       P1, R0, R8, R0   # 0x1478
        ST_PRED_LOCAL    2, 232   # 0x147c
        SHR              R0, R9, R7, R0   # 0x1480
        ANDI             R7, R0, 1   # 0x1484
        SETP_NE_NPI      P1, R0, R7, 0   # 0x1488
        ST_PRED_LOCAL    2, 236   # 0x148c
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1490
        ST_PRED_LOCAL    2, 240   # 0x1494
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1498
        LD_PRED_LOCAL    4, 232   # 0x149c
        PAND             P1, 1, 2   # 0x14a0
        LD_PRED_LOCAL    4, 236   # 0x14a2
        POR              P1, 2, 1   # 0x14a6
        LD_PRED_LOCAL    4, 228   # 0x14a8
        PAND             P1, 2, 1   # 0x14ac
        ADDI             R5, R6, -127   # 0x14ae
        SHLI             R6, R5, 23   # 0x14b2
        C_OR             R1, R6   # 0x14b6
        LD_PRED_LOCAL    4, 224   # 0x14b8
        POR              P1, 2, 1   # 0x14bc
        MOVI48           R4, 1065353216   # 0x14be
        C_ADD            R1, R4   # 0x14c4
        ADDI_P           R0, 1, R0, 1   # 0x14c6
        LD_PRED_LOCAL    2, 224   # 0x14ca
        MOV_P            R0, 1, R2, R0, R0   # 0x14ce
        MOVI48           R4, 4294967169   # 0x14d2
        SETP_LT_NP       P1, R0, R4, R5   # 0x14d8
        MOV_P            R0, 1, R1, R0, R0   # 0x14dc
        LD_LOCAL         R1, 16   # 0x14e0
        LD_LOCAL         R4, 44   # 0x14e4
        C_XOR            R1, R4   # 0x14e8
        MOVI48           R4, 2147483648   # 0x14ea
        C_AND            R1, R4   # 0x14f0
        MOVI             R4, 127   # 0x14f2
        SETP_LT_NP       P1, R0, R4, R5   # 0x14f6
        MOVI48           R5, 2139095040   # 0x14fa
        MOV_P            R0, 1, R5, R0, R0   # 0x1500
        LD_LOCAL         R6, 108   # 0x1504
        SETP_EQ_NP       P1, R0, R6, R5   # 0x1508
        MOV_P            R0, 1, R2, R0, R0   # 0x150c
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1510
        MOV_P            R0, 2, R2, R0, R0   # 0x1514
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1518
        MOV_P            R0, 2, R5, R0, R0   # 0x151c
        SETP_EQ_NP       P2, R0, R3, R5   # 0x1520
        MOV_P            R0, 2, R5, R0, R0   # 0x1524
        C_OR             R0, R1   # 0x1528
        SEL              R1, 1, R10, R0, R0   # 0x152a
        MOV_P            R0, 2, R1, R0, R0   # 0x152e
        OR               R1, R3, R6, R0   # 0x1532
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x1536
        ST_PRED_LOCAL    2, 224   # 0x153a
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x153e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1542
        MOV_P            R0, 1, R10, R0, R0   # 0x1546
        MOV_P            R0, 2, R10, R0, R0   # 0x154a
        LD_PRED_LOCAL    2, 224   # 0x154e
        MOV_P            R0, 1, R10, R0, R0   # 0x1552
        MOVI48           R3, 4294967295   # 0x1556
        LD_LOCAL         R1, 12   # 0x155c
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1560
        BRA_PRED         1, L17ac   # 0x1564
        BRA              L17b2   # 0x1568
L156c:  LD_LOCAL         R1, 108   # 0x156c
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1570
        ST_PRED_LOCAL    2, 224   # 0x1574
        LD_LOCAL         R0, 148   # 0x1578
        SEL              R2, 1, R0, R1, R0   # 0x157c
        MOVI48           R0, 8388607   # 0x1580
        C_AND            R0, R2   # 0x1586
        MOVI48           R9, 8388607   # 0x1588
        MOVI48           R8, 1065353216   # 0x158e
        OR               R1, R0, R8, R0   # 0x1594
        RCP_F32          R3, R1, R0, R0   # 0x1598
        FNEG_F0          R0, R1, R0, R0   # 0x159c
        FFMA_F0          R4, R0, R3, R8   # 0x15a0
        FFMA_ACC_F0      R3, R3, R4   # 0x15a4
        LD_LOCAL         R4, 32   # 0x15a6
        FSUB             R4, R8, R4, R0   # 0x15aa
        ST_LOCAL         R4, 44   # 0x15ae
        FABS_F0          R5, R4, R0, R0   # 0x15b2
        C_FMUL           R5, R13   # 0x15b6
        FFMA_F0          R6, R0, R3, R8   # 0x15b8
        FFMA_F0          R7, R3, R6, R3   # 0x15bc
        AND              R3, R4, R10, R0   # 0x15c0
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x15c4
        ST_PRED_LOCAL    2, 228   # 0x15c8
        SEL              R6, 1, R5, R3, R0   # 0x15cc
        AND              R5, R6, R9, R0   # 0x15d0
        C_OR             R5, R8   # 0x15d4
        FMUL             R8, R5, R7, R0   # 0x15d6
        FFMA_F0          R9, R0, R8, R5   # 0x15da
        FFMA_F0          R7, R9, R7, R8   # 0x15de
        ADDI             R8, R7, -1   # 0x15e2
        FSUB             R9, R7, R8, R0   # 0x15e6
        MOVI48           R4, 1056964608   # 0x15ea
        C_FMUL           R9, R4   # 0x15f0
        FFMA_F0          R10, R0, R7, R5   # 0x15f2
        FFMA_F0          R1, R1, R9, R10   # 0x15f6
        ANDI             R9, R7, 1   # 0x15fa
        SETP_NE_NPI      P1, R0, R9, 0   # 0x15fe
        SEL              R9, 1, R8, R7, R0   # 0x1602
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1606
        SEL              R9, 2, R9, R7, R0   # 0x160a
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x160e
        MOV_P            R9, 2, R8, R0, R0   # 0x1612
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1616
        SEL              R1, 2, R9, R7, R0   # 0x161a
        ADDI             R8, R7, 1   # 0x161e
        FSUB             R7, R8, R7, R0   # 0x1622
        C_FMUL           R7, R4   # 0x1626
        SEL              R9, 1, R8, R1, R0   # 0x1628
        FFMA_F0          R7, R0, R7, R10   # 0x162c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1630
        MOVI48           R11, 8388608   # 0x1634
        SEL              R9, 1, R9, R1, R0   # 0x163a
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x163e
        MOV_P            R9, 1, R8, R0, R0   # 0x1642
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1646
        MOV_P            R1, 1, R9, R0, R0   # 0x164a
        SHRI             R2, R2, 23   # 0x164e
        MOVI             R4, 24   # 0x1652
        LD_PRED_LOCAL    2, 224   # 0x1656
        SEL              R7, 1, R4, R12, R0   # 0x165a
        SUB              R2, R7, R2, R0   # 0x165e
        SHRI             R6, R6, 23   # 0x1662
        LD_PRED_LOCAL    2, 228   # 0x1666
        SEL              R7, 1, R4, R12, R0   # 0x166a
        C_SUB            R6, R7   # 0x166e
        C_ADD            R2, R6   # 0x1670
        SHRI             R6, R1, 23   # 0x1672
        C_ADD            R6, R2   # 0x1676
        MOVI             R2, 1   # 0x1678
        SUB              R7, R2, R6, R0   # 0x167c
        SETP_LT_NP       P1, R0, R4, R7   # 0x1680
        ST_PRED_LOCAL    2, 224   # 0x1684
        MOV_P            R7, 1, R4, R0, R0   # 0x1688
        FFMA_ACC_F0      R5, R0, R1   # 0x168c
        MOVI48           R0, 8388607   # 0x168e
        C_AND            R1, R0   # 0x1694
        ADDI             R0, R7, -1   # 0x1696
        SHL              R0, R2, R0, R0   # 0x169a
        SHL              R8, R2, R7, R0   # 0x169e
        ADDI             R8, R8, -1   # 0x16a2
        OR               R9, R1, R11, R0   # 0x16a6
        C_AND            R8, R9   # 0x16aa
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x16ac
        ST_PRED_LOCAL    2, 228   # 0x16b0
        MOVI48           R10, 2147483647   # 0x16b4
        SETP_EQ_NP       P1, R0, R8, R0   # 0x16ba
        ST_PRED_LOCAL    2, 232   # 0x16be
        SHR              R0, R9, R7, R0   # 0x16c2
        ANDI             R7, R0, 1   # 0x16c6
        SETP_NE_NPI      P1, R0, R7, 0   # 0x16ca
        ST_PRED_LOCAL    2, 236   # 0x16ce
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x16d2
        ST_PRED_LOCAL    2, 240   # 0x16d6
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x16da
        LD_PRED_LOCAL    4, 232   # 0x16de
        PAND             P1, 1, 2   # 0x16e2
        LD_PRED_LOCAL    4, 236   # 0x16e4
        POR              P1, 2, 1   # 0x16e8
        LD_PRED_LOCAL    4, 228   # 0x16ea
        PAND             P1, 2, 1   # 0x16ee
        ADDI             R5, R6, -127   # 0x16f0
        SHLI             R6, R5, 23   # 0x16f4
        C_OR             R1, R6   # 0x16f8
        LD_PRED_LOCAL    4, 224   # 0x16fa
        POR              P1, 2, 1   # 0x16fe
        MOVI48           R4, 1065353216   # 0x1700
        C_ADD            R1, R4   # 0x1706
        ADDI_P           R0, 1, R0, 1   # 0x1708
        LD_PRED_LOCAL    2, 224   # 0x170c
        MOV_P            R0, 1, R12, R0, R0   # 0x1710
        MOVI48           R4, 4294967169   # 0x1714
        SETP_LT_NP       P1, R0, R4, R5   # 0x171a
        MOV_P            R0, 1, R1, R0, R0   # 0x171e
        MOVI             R1, 127   # 0x1722
        SETP_LT_NP       P1, R0, R1, R5   # 0x1726
        MOVI48           R5, 2139095040   # 0x172a
        MOV_P            R0, 1, R5, R0, R0   # 0x1730
        LD_LOCAL         R6, 108   # 0x1734
        SETP_EQ_NP       P1, R0, R6, R5   # 0x1738
        MOV_P            R0, 1, R12, R0, R0   # 0x173c
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1740
        MOV_P            R0, 2, R12, R0, R0   # 0x1744
        LD_LOCAL         R1, 16   # 0x1748
        LD_LOCAL         R4, 44   # 0x174c
        C_XOR            R1, R4   # 0x1750
        MOVI48           R4, 2147483648   # 0x1752
        C_AND            R1, R4   # 0x1758
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x175a
        MOV_P            R0, 2, R5, R0, R0   # 0x175e
        SETP_EQ_NP       P2, R0, R3, R5   # 0x1762
        MOV_P            R0, 2, R5, R0, R0   # 0x1766
        C_OR             R0, R1   # 0x176a
        SEL              R1, 1, R10, R0, R0   # 0x176c
        MOV_P            R0, 2, R1, R0, R0   # 0x1770
        OR               R1, R3, R6, R0   # 0x1774
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x1778
        ST_PRED_LOCAL    2, 224   # 0x177c
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x1780
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1784
        MOV_P            R0, 1, R10, R0, R0   # 0x1788
        MOV_P            R0, 2, R10, R0, R0   # 0x178c
        LD_PRED_LOCAL    2, 224   # 0x1790
        MOV_P            R0, 1, R10, R0, R0   # 0x1794
        LD_LOCAL         R1, 12   # 0x1798
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x179c
        PXOR             P1, 1, 0   # 0x17a0
        MOVI48           R3, 4294967295   # 0x17a2
        BRA_PRED         1, L17b2   # 0x17a8
L17ac:  ST_LOCAL         R0, 12   # 0x17ac
        C_MOV            R3, R2   # 0x17b0
L17b2:  ST_LOCAL         R3, 44   # 0x17b2
        LD_LOCAL         R0, 40   # 0x17b6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x17ba
        PXOR             P1, 1, 0   # 0x17be
        BRA_PRED         1, L1a0a   # 0x17c0
        MOVI48           R0, 3212836864   # 0x17c4
        LD_LOCAL         R1, 28   # 0x17ca
        FSUB             R2, R0, R1, R0   # 0x17ce
        ST_LOCAL         R2, 48   # 0x17d2
        LD_LOCAL         R1, 104   # 0x17d6
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x17da
        ST_PRED_LOCAL    2, 224   # 0x17de
        LD_LOCAL         R0, 144   # 0x17e2
        SEL              R4, 1, R0, R1, R0   # 0x17e6
        MOVI48           R0, 8388607   # 0x17ea
        C_AND            R0, R4   # 0x17f0
        MOVI48           R9, 8388607   # 0x17f2
        MOVI48           R8, 1065353216   # 0x17f8
        OR               R1, R0, R8, R0   # 0x17fe
        RCP_F32          R3, R1, R0, R0   # 0x1802
        FNEG_F0          R0, R1, R0, R0   # 0x1806
        FFMA_F0          R5, R0, R3, R8   # 0x180a
        FFMA_ACC_F0      R3, R3, R5   # 0x180e
        FABS_F0          R5, R2, R0, R0   # 0x1810
        C_FMUL           R5, R13   # 0x1814
        FFMA_F0          R6, R0, R3, R8   # 0x1816
        FFMA_F0          R7, R3, R6, R3   # 0x181a
        AND              R3, R2, R10, R0   # 0x181e
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1822
        ST_PRED_LOCAL    2, 228   # 0x1826
        SEL              R6, 1, R5, R3, R0   # 0x182a
        AND              R5, R6, R9, R0   # 0x182e
        C_OR             R5, R8   # 0x1832
        FMUL             R8, R5, R7, R0   # 0x1834
        FFMA_F0          R9, R0, R8, R5   # 0x1838
        FFMA_F0          R7, R9, R7, R8   # 0x183c
        ADDI             R8, R7, -1   # 0x1840
        FSUB             R9, R7, R8, R0   # 0x1844
        MOVI48           R2, 1056964608   # 0x1848
        C_FMUL           R9, R2   # 0x184e
        FFMA_F0          R10, R0, R7, R5   # 0x1850
        FFMA_F0          R1, R1, R9, R10   # 0x1854
        ANDI             R9, R7, 1   # 0x1858
        SETP_NE_NPI      P1, R0, R9, 0   # 0x185c
        SEL              R9, 1, R8, R7, R0   # 0x1860
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1864
        SEL              R9, 2, R9, R7, R0   # 0x1868
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x186c
        MOV_P            R9, 2, R8, R0, R0   # 0x1870
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1874
        SEL              R1, 2, R9, R7, R0   # 0x1878
        ADDI             R8, R7, 1   # 0x187c
        FSUB             R7, R8, R7, R0   # 0x1880
        C_FMUL           R7, R2   # 0x1884
        SEL              R9, 1, R8, R1, R0   # 0x1886
        FFMA_F0          R7, R0, R7, R10   # 0x188a
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x188e
        MOVI48           R11, 8388608   # 0x1892
        SEL              R9, 1, R9, R1, R0   # 0x1898
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x189c
        MOV_P            R9, 1, R8, R0, R0   # 0x18a0
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x18a4
        MOVI48           R10, 2147483647   # 0x18a8
        MOV_P            R1, 1, R9, R0, R0   # 0x18ae
        SHRI             R4, R4, 23   # 0x18b2
        MOVI             R2, 24   # 0x18b6
        LD_PRED_LOCAL    2, 224   # 0x18ba
        SEL              R7, 1, R2, R12, R0   # 0x18be
        SUB              R4, R7, R4, R0   # 0x18c2
        SHRI             R6, R6, 23   # 0x18c6
        LD_PRED_LOCAL    2, 228   # 0x18ca
        SEL              R7, 1, R2, R12, R0   # 0x18ce
        C_SUB            R6, R7   # 0x18d2
        C_ADD            R4, R6   # 0x18d4
        SHRI             R6, R1, 23   # 0x18d6
        C_ADD            R4, R6   # 0x18da
        MOVI             R8, 1   # 0x18dc
        SUB              R6, R8, R4, R0   # 0x18e0
        SETP_LT_NP       P1, R0, R2, R6   # 0x18e4
        ST_PRED_LOCAL    2, 224   # 0x18e8
        MOV_P            R6, 1, R2, R0, R0   # 0x18ec
        FFMA_ACC_F0      R5, R0, R1   # 0x18f0
        MOVI48           R0, 8388607   # 0x18f2
        C_AND            R1, R0   # 0x18f8
        ADDI             R0, R6, -1   # 0x18fa
        SHL              R0, R8, R0, R0   # 0x18fe
        SHL              R7, R8, R6, R0   # 0x1902
        ADDI             R7, R7, -1   # 0x1906
        OR               R8, R1, R11, R0   # 0x190a
        C_AND            R7, R8   # 0x190e
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1910
        ST_PRED_LOCAL    2, 228   # 0x1914
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1918
        ST_PRED_LOCAL    2, 232   # 0x191c
        SHR              R0, R8, R6, R0   # 0x1920
        ANDI             R6, R0, 1   # 0x1924
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1928
        ST_PRED_LOCAL    2, 236   # 0x192c
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1930
        ST_PRED_LOCAL    2, 240   # 0x1934
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1938
        LD_PRED_LOCAL    4, 232   # 0x193c
        PAND             P1, 1, 2   # 0x1940
        LD_PRED_LOCAL    4, 236   # 0x1942
        POR              P1, 2, 1   # 0x1946
        LD_PRED_LOCAL    4, 228   # 0x1948
        PAND             P1, 2, 1   # 0x194c
        ADDI             R4, R4, -127   # 0x194e
        SHLI             R5, R4, 23   # 0x1952
        C_OR             R1, R5   # 0x1956
        LD_PRED_LOCAL    4, 224   # 0x1958
        POR              P1, 2, 1   # 0x195c
        MOVI48           R2, 1065353216   # 0x195e
        C_ADD            R1, R2   # 0x1964
        ADDI_P           R0, 1, R0, 1   # 0x1966
        LD_PRED_LOCAL    2, 224   # 0x196a
        MOV_P            R0, 1, R12, R0, R0   # 0x196e
        MOVI48           R2, 4294967169   # 0x1972
        SETP_LT_NP       P1, R0, R2, R4   # 0x1978
        MOV_P            R0, 1, R1, R0, R0   # 0x197c
        MOVI             R1, 127   # 0x1980
        SETP_LT_NP       P1, R0, R1, R4   # 0x1984
        MOVI48           R4, 2139095040   # 0x1988
        MOV_P            R0, 1, R4, R0, R0   # 0x198e
        LD_LOCAL         R5, 104   # 0x1992
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1996
        MOV_P            R0, 1, R12, R0, R0   # 0x199a
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x199e
        MOV_P            R0, 2, R12, R0, R0   # 0x19a2
        LD_LOCAL         R1, 40   # 0x19a6
        LD_LOCAL         R2, 48   # 0x19aa
        C_XOR            R1, R2   # 0x19ae
        MOVI48           R2, 2147483648   # 0x19b0
        C_AND            R1, R2   # 0x19b6
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x19b8
        MOV_P            R0, 2, R4, R0, R0   # 0x19bc
        SETP_EQ_NP       P2, R0, R3, R4   # 0x19c0
        MOV_P            R0, 2, R4, R0, R0   # 0x19c4
        C_OR             R0, R1   # 0x19c8
        SEL              R1, 1, R10, R0, R0   # 0x19ca
        MOV_P            R0, 2, R1, R0, R0   # 0x19ce
        OR               R1, R3, R5, R0   # 0x19d2
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x19d6
        ST_PRED_LOCAL    2, 224   # 0x19da
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x19de
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x19e2
        MOV_P            R0, 1, R10, R0, R0   # 0x19e6
        MOV_P            R0, 2, R10, R0, R0   # 0x19ea
        LD_PRED_LOCAL    2, 224   # 0x19ee
        MOV_P            R0, 1, R10, R0, R0   # 0x19f2
        MOVI             R2, 2   # 0x19f6
        LD_LOCAL         R1, 12   # 0x19fa
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x19fe
        BRA_PRED         1, L1c48   # 0x1a02
        BRA              L1c50   # 0x1a06
L1a0a:  LD_LOCAL         R1, 104   # 0x1a0a
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1a0e
        ST_PRED_LOCAL    2, 224   # 0x1a12
        LD_LOCAL         R0, 144   # 0x1a16
        SEL              R4, 1, R0, R1, R0   # 0x1a1a
        MOVI48           R0, 8388607   # 0x1a1e
        C_AND            R0, R4   # 0x1a24
        MOVI48           R9, 8388607   # 0x1a26
        MOVI48           R8, 1065353216   # 0x1a2c
        OR               R1, R0, R8, R0   # 0x1a32
        RCP_F32          R2, R1, R0, R0   # 0x1a36
        FNEG_F0          R0, R1, R0, R0   # 0x1a3a
        FFMA_F0          R3, R0, R2, R8   # 0x1a3e
        FFMA_ACC_F0      R2, R2, R3   # 0x1a42
        LD_LOCAL         R3, 28   # 0x1a44
        FSUB             R3, R8, R3, R0   # 0x1a48
        ST_LOCAL         R3, 48   # 0x1a4c
        FABS_F0          R5, R3, R0, R0   # 0x1a50
        C_FMUL           R5, R13   # 0x1a54
        FFMA_F0          R6, R0, R2, R8   # 0x1a56
        FFMA_F0          R7, R2, R6, R2   # 0x1a5a
        AND              R2, R3, R10, R0   # 0x1a5e
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1a62
        ST_PRED_LOCAL    2, 228   # 0x1a66
        SEL              R6, 1, R5, R2, R0   # 0x1a6a
        AND              R5, R6, R9, R0   # 0x1a6e
        C_OR             R5, R8   # 0x1a72
        FMUL             R8, R5, R7, R0   # 0x1a74
        FFMA_F0          R9, R0, R8, R5   # 0x1a78
        FFMA_F0          R7, R9, R7, R8   # 0x1a7c
        ADDI             R8, R7, -1   # 0x1a80
        FSUB             R9, R7, R8, R0   # 0x1a84
        MOVI48           R3, 1056964608   # 0x1a88
        C_FMUL           R9, R3   # 0x1a8e
        FFMA_F0          R10, R0, R7, R5   # 0x1a90
        FFMA_F0          R1, R1, R9, R10   # 0x1a94
        ANDI             R9, R7, 1   # 0x1a98
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1a9c
        SEL              R9, 1, R8, R7, R0   # 0x1aa0
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1aa4
        SEL              R9, 2, R9, R7, R0   # 0x1aa8
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1aac
        MOV_P            R9, 2, R8, R0, R0   # 0x1ab0
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1ab4
        SEL              R1, 2, R9, R7, R0   # 0x1ab8
        ADDI             R8, R7, 1   # 0x1abc
        FSUB             R7, R8, R7, R0   # 0x1ac0
        C_FMUL           R7, R3   # 0x1ac4
        SEL              R9, 1, R8, R1, R0   # 0x1ac6
        FFMA_F0          R7, R0, R7, R10   # 0x1aca
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1ace
        MOVI48           R11, 8388608   # 0x1ad2
        SEL              R9, 1, R9, R1, R0   # 0x1ad8
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1adc
        MOV_P            R9, 1, R8, R0, R0   # 0x1ae0
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1ae4
        MOVI48           R10, 2147483647   # 0x1ae8
        MOV_P            R1, 1, R9, R0, R0   # 0x1aee
        SHRI             R4, R4, 23   # 0x1af2
        MOVI             R3, 24   # 0x1af6
        LD_PRED_LOCAL    2, 224   # 0x1afa
        SEL              R7, 1, R3, R12, R0   # 0x1afe
        SUB              R4, R7, R4, R0   # 0x1b02
        SHRI             R6, R6, 23   # 0x1b06
        LD_PRED_LOCAL    2, 228   # 0x1b0a
        SEL              R7, 1, R3, R12, R0   # 0x1b0e
        C_SUB            R6, R7   # 0x1b12
        C_ADD            R4, R6   # 0x1b14
        SHRI             R6, R1, 23   # 0x1b16
        C_ADD            R4, R6   # 0x1b1a
        MOVI             R8, 1   # 0x1b1c
        SUB              R6, R8, R4, R0   # 0x1b20
        SETP_LT_NP       P1, R0, R3, R6   # 0x1b24
        ST_PRED_LOCAL    2, 224   # 0x1b28
        MOV_P            R6, 1, R3, R0, R0   # 0x1b2c
        FFMA_ACC_F0      R5, R0, R1   # 0x1b30
        MOVI48           R0, 8388607   # 0x1b32
        C_AND            R1, R0   # 0x1b38
        ADDI             R0, R6, -1   # 0x1b3a
        SHL              R0, R8, R0, R0   # 0x1b3e
        SHL              R7, R8, R6, R0   # 0x1b42
        ADDI             R7, R7, -1   # 0x1b46
        OR               R8, R1, R11, R0   # 0x1b4a
        C_AND            R7, R8   # 0x1b4e
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1b50
        ST_PRED_LOCAL    2, 228   # 0x1b54
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1b58
        ST_PRED_LOCAL    2, 232   # 0x1b5c
        SHR              R0, R8, R6, R0   # 0x1b60
        ANDI             R6, R0, 1   # 0x1b64
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1b68
        ST_PRED_LOCAL    2, 236   # 0x1b6c
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1b70
        ST_PRED_LOCAL    2, 240   # 0x1b74
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1b78
        LD_PRED_LOCAL    4, 232   # 0x1b7c
        PAND             P1, 1, 2   # 0x1b80
        LD_PRED_LOCAL    4, 236   # 0x1b82
        POR              P1, 2, 1   # 0x1b86
        LD_PRED_LOCAL    4, 228   # 0x1b88
        PAND             P1, 2, 1   # 0x1b8c
        ADDI             R4, R4, -127   # 0x1b8e
        SHLI             R5, R4, 23   # 0x1b92
        C_OR             R1, R5   # 0x1b96
        LD_PRED_LOCAL    4, 224   # 0x1b98
        POR              P1, 2, 1   # 0x1b9c
        MOVI48           R3, 1065353216   # 0x1b9e
        C_ADD            R1, R3   # 0x1ba4
        ADDI_P           R0, 1, R0, 1   # 0x1ba6
        LD_PRED_LOCAL    2, 224   # 0x1baa
        MOV_P            R0, 1, R12, R0, R0   # 0x1bae
        MOVI48           R3, 4294967169   # 0x1bb2
        SETP_LT_NP       P1, R0, R3, R4   # 0x1bb8
        MOV_P            R0, 1, R1, R0, R0   # 0x1bbc
        MOVI             R1, 127   # 0x1bc0
        SETP_LT_NP       P1, R0, R1, R4   # 0x1bc4
        MOVI48           R4, 2139095040   # 0x1bc8
        MOV_P            R0, 1, R4, R0, R0   # 0x1bce
        LD_LOCAL         R5, 104   # 0x1bd2
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1bd6
        MOV_P            R0, 1, R12, R0, R0   # 0x1bda
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1bde
        MOV_P            R0, 2, R12, R0, R0   # 0x1be2
        LD_LOCAL         R1, 40   # 0x1be6
        LD_LOCAL         R3, 48   # 0x1bea
        C_XOR            R1, R3   # 0x1bee
        MOVI48           R3, 2147483648   # 0x1bf0
        C_AND            R1, R3   # 0x1bf6
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1bf8
        MOV_P            R0, 2, R4, R0, R0   # 0x1bfc
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1c00
        MOV_P            R0, 2, R4, R0, R0   # 0x1c04
        C_OR             R0, R1   # 0x1c08
        SEL              R1, 1, R10, R0, R0   # 0x1c0a
        MOV_P            R0, 2, R1, R0, R0   # 0x1c0e
        OR               R1, R2, R5, R0   # 0x1c12
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1c16
        ST_PRED_LOCAL    2, 224   # 0x1c1a
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1c1e
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1c22
        MOV_P            R0, 1, R10, R0, R0   # 0x1c26
        MOV_P            R0, 2, R10, R0, R0   # 0x1c2a
        LD_PRED_LOCAL    2, 224   # 0x1c2e
        MOV_P            R0, 1, R10, R0, R0   # 0x1c32
        LD_LOCAL         R1, 12   # 0x1c36
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1c3a
        PXOR             P1, 1, 0   # 0x1c3e
        MOVI             R2, 3   # 0x1c40
        BRA_PRED         1, L1c50   # 0x1c44
L1c48:  ST_LOCAL         R0, 12   # 0x1c48
        ST_LOCAL         R2, 44   # 0x1c4c
L1c50:  LD_LOCAL         R0, 20   # 0x1c50
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1c54
        PXOR             P1, 1, 0   # 0x1c58
        BRA_PRED         1, L1eaa   # 0x1c5a
        MOVI48           R0, 3212836864   # 0x1c5e
        LD_LOCAL         R1, 24   # 0x1c64
        FSUB             R2, R0, R1, R0   # 0x1c68
        ST_LOCAL         R2, 48   # 0x1c6c
        LD_LOCAL         R1, 100   # 0x1c70
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1c74
        ST_PRED_LOCAL    2, 224   # 0x1c78
        LD_LOCAL         R0, 140   # 0x1c7c
        SEL              R4, 1, R0, R1, R0   # 0x1c80
        MOVI48           R0, 8388607   # 0x1c84
        C_AND            R0, R4   # 0x1c8a
        MOVI48           R9, 8388607   # 0x1c8c
        MOVI48           R8, 1065353216   # 0x1c92
        OR               R1, R0, R8, R0   # 0x1c98
        RCP_F32          R3, R1, R0, R0   # 0x1c9c
        FNEG_F0          R0, R1, R0, R0   # 0x1ca0
        FFMA_F0          R5, R0, R3, R8   # 0x1ca4
        FFMA_ACC_F0      R3, R3, R5   # 0x1ca8
        FABS_F0          R5, R2, R0, R0   # 0x1caa
        C_FMUL           R5, R13   # 0x1cae
        FFMA_F0          R6, R0, R3, R8   # 0x1cb0
        FFMA_F0          R7, R3, R6, R3   # 0x1cb4
        AND              R3, R2, R10, R0   # 0x1cb8
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1cbc
        ST_PRED_LOCAL    2, 228   # 0x1cc0
        SEL              R6, 1, R5, R3, R0   # 0x1cc4
        AND              R5, R6, R9, R0   # 0x1cc8
        C_OR             R5, R8   # 0x1ccc
        FMUL             R8, R5, R7, R0   # 0x1cce
        FFMA_F0          R9, R0, R8, R5   # 0x1cd2
        FFMA_F0          R7, R9, R7, R8   # 0x1cd6
        ADDI             R8, R7, -1   # 0x1cda
        FSUB             R9, R7, R8, R0   # 0x1cde
        MOVI48           R2, 1056964608   # 0x1ce2
        C_FMUL           R9, R2   # 0x1ce8
        FFMA_F0          R10, R0, R7, R5   # 0x1cea
        FFMA_F0          R1, R1, R9, R10   # 0x1cee
        ANDI             R9, R7, 1   # 0x1cf2
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1cf6
        SEL              R9, 1, R8, R7, R0   # 0x1cfa
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1cfe
        SEL              R9, 2, R9, R7, R0   # 0x1d02
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1d06
        MOV_P            R9, 2, R8, R0, R0   # 0x1d0a
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1d0e
        SEL              R1, 2, R9, R7, R0   # 0x1d12
        ADDI             R8, R7, 1   # 0x1d16
        FSUB             R7, R8, R7, R0   # 0x1d1a
        C_FMUL           R7, R2   # 0x1d1e
        SEL              R9, 1, R8, R1, R0   # 0x1d20
        FFMA_F0          R7, R0, R7, R10   # 0x1d24
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1d28
        MOVI48           R11, 8388608   # 0x1d2c
        SEL              R9, 1, R9, R1, R0   # 0x1d32
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1d36
        MOV_P            R9, 1, R8, R0, R0   # 0x1d3a
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1d3e
        MOVI48           R10, 2147483647   # 0x1d42
        MOV_P            R1, 1, R9, R0, R0   # 0x1d48
        SHRI             R4, R4, 23   # 0x1d4c
        MOVI             R2, 24   # 0x1d50
        LD_PRED_LOCAL    2, 224   # 0x1d54
        SEL              R7, 1, R2, R12, R0   # 0x1d58
        SUB              R4, R7, R4, R0   # 0x1d5c
        SHRI             R6, R6, 23   # 0x1d60
        LD_PRED_LOCAL    2, 228   # 0x1d64
        SEL              R7, 1, R2, R12, R0   # 0x1d68
        C_SUB            R6, R7   # 0x1d6c
        C_ADD            R4, R6   # 0x1d6e
        SHRI             R6, R1, 23   # 0x1d70
        C_ADD            R4, R6   # 0x1d74
        MOVI             R8, 1   # 0x1d76
        SUB              R6, R8, R4, R0   # 0x1d7a
        SETP_LT_NP       P1, R0, R2, R6   # 0x1d7e
        ST_PRED_LOCAL    2, 224   # 0x1d82
        MOV_P            R6, 1, R2, R0, R0   # 0x1d86
        FFMA_ACC_F0      R5, R0, R1   # 0x1d8a
        MOVI48           R0, 8388607   # 0x1d8c
        C_AND            R1, R0   # 0x1d92
        ADDI             R0, R6, -1   # 0x1d94
        SHL              R0, R8, R0, R0   # 0x1d98
        SHL              R7, R8, R6, R0   # 0x1d9c
        ADDI             R7, R7, -1   # 0x1da0
        OR               R8, R1, R11, R0   # 0x1da4
        C_AND            R7, R8   # 0x1da8
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1daa
        ST_PRED_LOCAL    2, 228   # 0x1dae
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1db2
        ST_PRED_LOCAL    2, 232   # 0x1db6
        SHR              R0, R8, R6, R0   # 0x1dba
        ANDI             R6, R0, 1   # 0x1dbe
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1dc2
        ST_PRED_LOCAL    2, 236   # 0x1dc6
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1dca
        ST_PRED_LOCAL    2, 240   # 0x1dce
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1dd2
        LD_PRED_LOCAL    4, 232   # 0x1dd6
        PAND             P1, 1, 2   # 0x1dda
        LD_PRED_LOCAL    4, 236   # 0x1ddc
        POR              P1, 2, 1   # 0x1de0
        LD_PRED_LOCAL    4, 228   # 0x1de2
        PAND             P1, 2, 1   # 0x1de6
        ADDI             R4, R4, -127   # 0x1de8
        SHLI             R5, R4, 23   # 0x1dec
        C_OR             R1, R5   # 0x1df0
        LD_PRED_LOCAL    4, 224   # 0x1df2
        POR              P1, 2, 1   # 0x1df6
        MOVI48           R2, 1065353216   # 0x1df8
        C_ADD            R1, R2   # 0x1dfe
        ADDI_P           R0, 1, R0, 1   # 0x1e00
        LD_PRED_LOCAL    2, 224   # 0x1e04
        MOV_P            R0, 1, R12, R0, R0   # 0x1e08
        MOVI48           R2, 4294967169   # 0x1e0c
        SETP_LT_NP       P1, R0, R2, R4   # 0x1e12
        MOV_P            R0, 1, R1, R0, R0   # 0x1e16
        MOVI             R1, 127   # 0x1e1a
        SETP_LT_NP       P1, R0, R1, R4   # 0x1e1e
        MOVI48           R4, 2139095040   # 0x1e22
        MOV_P            R0, 1, R4, R0, R0   # 0x1e28
        LD_LOCAL         R6, 100   # 0x1e2c
        SETP_EQ_NP       P1, R0, R6, R4   # 0x1e30
        MOV_P            R0, 1, R12, R0, R0   # 0x1e34
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1e38
        MOV_P            R0, 2, R12, R0, R0   # 0x1e3c
        LD_LOCAL         R5, 20   # 0x1e40
        LD_LOCAL         R1, 48   # 0x1e44
        C_XOR            R1, R5   # 0x1e48
        MOVI48           R2, 2147483648   # 0x1e4a
        C_AND            R1, R2   # 0x1e50
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1e52
        MOV_P            R0, 2, R4, R0, R0   # 0x1e56
        SETP_EQ_NP       P2, R0, R3, R4   # 0x1e5a
        MOV_P            R0, 2, R4, R0, R0   # 0x1e5e
        C_OR             R0, R1   # 0x1e62
        SEL              R1, 1, R10, R0, R0   # 0x1e64
        MOV_P            R0, 2, R1, R0, R0   # 0x1e68
        OR               R1, R3, R6, R0   # 0x1e6c
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1e70
        ST_PRED_LOCAL    2, 224   # 0x1e74
        SETP_LT_U_NP     P2, R0, R4, R6   # 0x1e78
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e7c
        MOV_P            R0, 1, R10, R0, R0   # 0x1e80
        MOV_P            R0, 2, R10, R0, R0   # 0x1e84
        LD_PRED_LOCAL    2, 224   # 0x1e88
        MOV_P            R0, 1, R10, R0, R0   # 0x1e8c
        MOVI             R2, 4   # 0x1e90
        LD_LOCAL         R1, 12   # 0x1e94
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1e98
        C_MOV            R1, R5   # 0x1e9c
        LD_LOCAL         R3, 44   # 0x1e9e
        BRA_PRED         1, L20f4   # 0x1ea2
        BRA              L20fa   # 0x1ea6
L1eaa:  MOVI48           R0, 1082130432   # 0x1eaa
        LD_LOCAL         R1, 24   # 0x1eb0
        FSUB             R2, R0, R1, R0   # 0x1eb4
        ST_LOCAL         R2, 48   # 0x1eb8
        LD_LOCAL         R1, 100   # 0x1ebc
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1ec0
        ST_PRED_LOCAL    2, 224   # 0x1ec4
        LD_LOCAL         R0, 140   # 0x1ec8
        SEL              R4, 1, R0, R1, R0   # 0x1ecc
        MOVI48           R0, 8388607   # 0x1ed0
        C_AND            R0, R4   # 0x1ed6
        MOVI48           R9, 8388607   # 0x1ed8
        MOVI48           R8, 1065353216   # 0x1ede
        OR               R1, R0, R8, R0   # 0x1ee4
        RCP_F32          R3, R1, R0, R0   # 0x1ee8
        FNEG_F0          R0, R1, R0, R0   # 0x1eec
        FFMA_F0          R5, R0, R3, R8   # 0x1ef0
        FFMA_ACC_F0      R3, R3, R5   # 0x1ef4
        FABS_F0          R5, R2, R0, R0   # 0x1ef6
        C_FMUL           R5, R13   # 0x1efa
        FFMA_F0          R6, R0, R3, R8   # 0x1efc
        FFMA_F0          R7, R3, R6, R3   # 0x1f00
        AND              R3, R2, R10, R0   # 0x1f04
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1f08
        ST_PRED_LOCAL    2, 228   # 0x1f0c
        SEL              R6, 1, R5, R3, R0   # 0x1f10
        AND              R5, R6, R9, R0   # 0x1f14
        C_OR             R5, R8   # 0x1f18
        FMUL             R8, R5, R7, R0   # 0x1f1a
        FFMA_F0          R9, R0, R8, R5   # 0x1f1e
        FFMA_F0          R7, R9, R7, R8   # 0x1f22
        ADDI             R8, R7, -1   # 0x1f26
        FSUB             R9, R7, R8, R0   # 0x1f2a
        MOVI48           R2, 1056964608   # 0x1f2e
        C_FMUL           R9, R2   # 0x1f34
        FFMA_F0          R10, R0, R7, R5   # 0x1f36
        FFMA_F0          R1, R1, R9, R10   # 0x1f3a
        ANDI             R9, R7, 1   # 0x1f3e
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1f42
        SEL              R9, 1, R8, R7, R0   # 0x1f46
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1f4a
        SEL              R9, 2, R9, R7, R0   # 0x1f4e
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1f52
        MOV_P            R9, 2, R8, R0, R0   # 0x1f56
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1f5a
        SEL              R1, 2, R9, R7, R0   # 0x1f5e
        ADDI             R8, R7, 1   # 0x1f62
        FSUB             R7, R8, R7, R0   # 0x1f66
        C_FMUL           R7, R2   # 0x1f6a
        SEL              R9, 1, R8, R1, R0   # 0x1f6c
        FFMA_F0          R7, R0, R7, R10   # 0x1f70
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1f74
        MOVI48           R11, 8388608   # 0x1f78
        SEL              R9, 1, R9, R1, R0   # 0x1f7e
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1f82
        MOV_P            R9, 1, R8, R0, R0   # 0x1f86
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1f8a
        MOVI48           R10, 2147483647   # 0x1f8e
        MOV_P            R1, 1, R9, R0, R0   # 0x1f94
        SHRI             R4, R4, 23   # 0x1f98
        MOVI             R2, 24   # 0x1f9c
        LD_PRED_LOCAL    2, 224   # 0x1fa0
        SEL              R7, 1, R2, R12, R0   # 0x1fa4
        SUB              R4, R7, R4, R0   # 0x1fa8
        SHRI             R6, R6, 23   # 0x1fac
        LD_PRED_LOCAL    2, 228   # 0x1fb0
        SEL              R7, 1, R2, R12, R0   # 0x1fb4
        C_SUB            R6, R7   # 0x1fb8
        C_ADD            R4, R6   # 0x1fba
        SHRI             R6, R1, 23   # 0x1fbc
        C_ADD            R4, R6   # 0x1fc0
        MOVI             R8, 1   # 0x1fc2
        SUB              R6, R8, R4, R0   # 0x1fc6
        SETP_LT_NP       P1, R0, R2, R6   # 0x1fca
        ST_PRED_LOCAL    2, 224   # 0x1fce
        MOV_P            R6, 1, R2, R0, R0   # 0x1fd2
        FFMA_ACC_F0      R5, R0, R1   # 0x1fd6
        MOVI48           R0, 8388607   # 0x1fd8
        C_AND            R1, R0   # 0x1fde
        ADDI             R0, R6, -1   # 0x1fe0
        SHL              R0, R8, R0, R0   # 0x1fe4
        SHL              R7, R8, R6, R0   # 0x1fe8
        ADDI             R7, R7, -1   # 0x1fec
        OR               R8, R1, R11, R0   # 0x1ff0
        C_AND            R7, R8   # 0x1ff4
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1ff6
        ST_PRED_LOCAL    2, 228   # 0x1ffa
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1ffe
        ST_PRED_LOCAL    2, 232   # 0x2002
        SHR              R0, R8, R6, R0   # 0x2006
        ANDI             R6, R0, 1   # 0x200a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x200e
        ST_PRED_LOCAL    2, 236   # 0x2012
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x2016
        ST_PRED_LOCAL    2, 240   # 0x201a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x201e
        LD_PRED_LOCAL    4, 232   # 0x2022
        PAND             P1, 1, 2   # 0x2026
        LD_PRED_LOCAL    4, 236   # 0x2028
        POR              P1, 2, 1   # 0x202c
        LD_PRED_LOCAL    4, 228   # 0x202e
        PAND             P1, 2, 1   # 0x2032
        ADDI             R4, R4, -127   # 0x2034
        SHLI             R5, R4, 23   # 0x2038
        C_OR             R1, R5   # 0x203c
        LD_PRED_LOCAL    4, 224   # 0x203e
        POR              P1, 2, 1   # 0x2042
        MOVI48           R2, 1065353216   # 0x2044
        C_ADD            R1, R2   # 0x204a
        ADDI_P           R0, 1, R0, 1   # 0x204c
        LD_PRED_LOCAL    2, 224   # 0x2050
        MOV_P            R0, 1, R12, R0, R0   # 0x2054
        MOVI48           R2, 4294967169   # 0x2058
        SETP_LT_NP       P1, R0, R2, R4   # 0x205e
        MOV_P            R0, 1, R1, R0, R0   # 0x2062
        MOVI             R1, 127   # 0x2066
        SETP_LT_NP       P1, R0, R1, R4   # 0x206a
        MOVI48           R4, 2139095040   # 0x206e
        MOV_P            R0, 1, R4, R0, R0   # 0x2074
        LD_LOCAL         R6, 100   # 0x2078
        SETP_EQ_NP       P1, R0, R6, R4   # 0x207c
        MOV_P            R0, 1, R12, R0, R0   # 0x2080
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x2084
        MOV_P            R0, 2, R12, R0, R0   # 0x2088
        LD_LOCAL         R5, 20   # 0x208c
        LD_LOCAL         R1, 48   # 0x2090
        C_XOR            R1, R5   # 0x2094
        MOVI48           R2, 2147483648   # 0x2096
        C_AND            R1, R2   # 0x209c
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x209e
        MOV_P            R0, 2, R4, R0, R0   # 0x20a2
        SETP_EQ_NP       P2, R0, R3, R4   # 0x20a6
        MOV_P            R0, 2, R4, R0, R0   # 0x20aa
        C_OR             R0, R1   # 0x20ae
        SEL              R1, 1, R10, R0, R0   # 0x20b0
        MOV_P            R0, 2, R1, R0, R0   # 0x20b4
        OR               R1, R3, R6, R0   # 0x20b8
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x20bc
        ST_PRED_LOCAL    2, 224   # 0x20c0
        SETP_LT_U_NP     P2, R0, R4, R6   # 0x20c4
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x20c8
        MOV_P            R0, 1, R10, R0, R0   # 0x20cc
        MOV_P            R0, 2, R10, R0, R0   # 0x20d0
        LD_PRED_LOCAL    2, 224   # 0x20d4
        MOV_P            R0, 1, R10, R0, R0   # 0x20d8
        LD_LOCAL         R1, 12   # 0x20dc
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x20e0
        PXOR             P1, 1, 0   # 0x20e4
        MOVI             R2, 5   # 0x20e6
        C_MOV            R1, R5   # 0x20ea
        LD_LOCAL         R3, 44   # 0x20ec
        BRA_PRED         1, L20fa   # 0x20f0
L20f4:  ST_LOCAL         R0, 12   # 0x20f4
        C_MOV            R3, R2   # 0x20f8
L20fa:  MOVI             R0, 2   # 0x20fa
        SETP_LT_NP       P1, R0, R0, R3   # 0x20fe
        LD_LOCAL         R4, 112   # 0x2102
        LD_LOCAL         R5, 116   # 0x2106
        LD_LOCAL         R6, 124   # 0x210a
        LD_LOCAL         R9, 92   # 0x210e
        LD_LOCAL         R7, 96   # 0x2112
        LD_LOCAL         R8, 88   # 0x2116
        ST_LOCAL         R3, 44   # 0x211a
        BRA_PRED         1, L2146   # 0x211e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x2122
        LD_LOCAL         R11, 16   # 0x2126
        BRA_PRED         1, L217e   # 0x212a
        SETP_EQ_NPI      P1, R0, R3, 1   # 0x212e
        BRA_PRED         1, L21b4   # 0x2132
        SETP_EQ_NPI      P1, R0, R3, 2   # 0x2136
        BRA_PRED         5, L21f6   # 0x213a
        MOVI48           R4, 1065353216   # 0x213e
        C_BRA            L219c   # 0x2144
L2146:  SETP_EQ_NPI      P1, R0, R3, 3   # 0x2146
        LD_LOCAL         R11, 16   # 0x214a
        BRA_PRED         1, L2196   # 0x214e
        SETP_EQ_NPI      P1, R0, R3, 4   # 0x2152
        BRA_PRED         1, L21d6   # 0x2156
        SETP_EQ_NPI      P1, R0, R3, 5   # 0x215a
        BRA_PRED         5, L21f6   # 0x215e
        MOVI48           R5, 3212836864   # 0x2162
        MOVI             R9, 0   # 0x2168
        MOVI             R7, 0   # 0x216c
        MOVI             R8, 0   # 0x2170
        MOVI             R6, 0   # 0x2174
        MOVI             R4, 0   # 0x2178
        C_BRA            L21f6   # 0x217c
L217e:  MOVI             R4, 0   # 0x217e
        MOVI48           R6, 1065353216   # 0x2182
        MOVI48           R7, 1048576000   # 0x2188
        MOVI48           R9, 1061158912   # 0x218e
        C_BRA            L21ca   # 0x2194
L2196:  MOVI48           R4, 3212836864   # 0x2196
L219c:  MOVI             R6, 0   # 0x219c
        MOVI48           R9, 1061158912   # 0x21a0
        MOVI48           R7, 1061158912   # 0x21a6
        MOVI48           R8, 1061158912   # 0x21ac
        C_BRA            L21d0   # 0x21b2
L21b4:  MOVI             R4, 0   # 0x21b4
        MOVI48           R6, 3212836864   # 0x21b8
        MOVI48           R7, 1061158912   # 0x21be
        MOVI48           R9, 1048576000   # 0x21c4
L21ca:  MOVI48           R8, 1048576000   # 0x21ca
L21d0:  MOVI             R5, 0   # 0x21d0
        C_BRA            L21f6   # 0x21d4
L21d6:  MOVI48           R5, 1065353216   # 0x21d6
        MOVI             R6, 0   # 0x21dc
        MOVI48           R9, 1061158912   # 0x21e0
        MOVI48           R7, 1061158912   # 0x21e6
        MOVI48           R8, 1061158912   # 0x21ec
        MOVI             R4, 0   # 0x21f2
L21f6:  ST_LOCAL         R8, 88   # 0x21f6
        C_MOV            R2, R7   # 0x21fa
        LD_LOCAL         R0, 24   # 0x21fc
        LD_LOCAL         R3, 12   # 0x2200
        FFMA_F0          R7, R1, R3, R0   # 0x2204
        LD_LOCAL         R0, 28   # 0x2208
        LD_LOCAL         R1, 40   # 0x220c
        FFMA_F0          R8, R1, R3, R0   # 0x2210
        LD_LOCAL         R0, 32   # 0x2214
        FFMA_F0          R11, R11, R3, R0   # 0x2218
        MOVI48           R0, 4294967295   # 0x221c
        LD_LOCAL         R1, 44   # 0x2222
        SETP_LT_NP       P1, R0, R0, R1   # 0x2226
        ST_LOCAL         R11, 52   # 0x222a
        ST_LOCAL         R8, 56   # 0x222e
        ST_LOCAL         R7, 48   # 0x2232
        BRA_PRED         5, L2252   # 0x2236
        MOVI             R3, 0   # 0x223a
        MOVI             R0, 0   # 0x223e
        MOVI             R11, 0   # 0x2242
        MOVI             R10, 0   # 0x2246
        C_MOV            R8, R2   # 0x224a
        C_MOV            R2, R9   # 0x224c
        BRA              L2530   # 0x224e
L2252:  MOVI             R0, 2   # 0x2252
        LD_GLOBAL        R1, R0, 28   # 0x2256
        LD_LOCAL         R0, 36   # 0x225a
        ST_LOCAL         R0, 36   # 0x225e
        MULI             R3, R0, 40   # 0x2262
        LD_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x2266
        FSUB             R4, R7, R0, R0   # 0x226a
        ST_LOCAL         R4, 116   # 0x226e
        LD_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x2272
        FSUB             R2, R8, R0, R0   # 0x2276
        ST_LOCAL         R2, 112   # 0x227a
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x227e
        FSUB             R0, R11, R0, R0   # 0x2282
        ST_LOCAL         R0, 12   # 0x2286
        FMUL             R0, R0, R0, R0   # 0x228a
        FFMA_ACC_F0      R0, R2, R2   # 0x228e
        FFMA_ACC_F0      R0, R4, R4   # 0x2290
        FMUL             R4, R0, R13, R0   # 0x2292
        MOVI48           R11, 8388608   # 0x2296
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x229c
        SEL              R4, 1, R4, R0, R0   # 0x22a0
        MOVI             R2, 24   # 0x22a4
        SEL              R5, 1, R2, R12, R0   # 0x22a8
        SHRI             R6, R4, 23   # 0x22ac
        SUB              R5, R6, R5, R0   # 0x22b0
        MOVI48           R2, 8388607   # 0x22b4
        C_AND            R4, R2   # 0x22ba
        MOVI48           R12, 8388607   # 0x22bc
        ADDI             R5, R5, -127   # 0x22c2
        ANDI             R6, R5, 1   # 0x22c6
        SHLI             R6, R6, 23   # 0x22ca
        C_OR             R4, R6   # 0x22ce
        MOVI48           R2, 1065353216   # 0x22d0
        C_ADD            R4, R2   # 0x22d6
        RSQRT_F32        R6, R4, R0, R0   # 0x22d8
        FMUL             R7, R4, R6, R0   # 0x22dc
        MOVI48           R9, 1056964608   # 0x22e0
        C_FMUL           R6, R9   # 0x22e6
        FNEG_F0          R8, R7, R0, R0   # 0x22e8
        FFMA_F0          R8, R8, R6, R9   # 0x22ec
        FFMA_ACC_F0      R7, R7, R8   # 0x22f0
        FNEG_F0          R9, R7, R0, R0   # 0x22f2
        FFMA_ACC_F0      R4, R9, R7   # 0x22f6
        FFMA_ACC_F0      R6, R6, R8   # 0x22f8
        FFMA_F0          R4, R4, R6, R7   # 0x22fa
        ANDI             R5, R5, 1022   # 0x22fe
        SHLI             R5, R5, 22   # 0x2302
        C_ADD            R4, R5   # 0x2306
        MOVI48           R7, 2139095040   # 0x2308
        SETP_EQ_NP       P1, R0, R0, R7   # 0x230e
        MOV_P            R4, 1, R0, R0, R0   # 0x2312
        AND              R5, R0, R10, R0   # 0x2316
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x231a
        MOV_P            R4, 1, R0, R0, R0   # 0x231e
        SETP_LT_NPI      P1, R0, R0, 0   # 0x2322
        SEL              R0, 1, R10, R4, R0   # 0x2326
        SETP_NE_NPI      P1, R0, R5, 0   # 0x232a
        MOV_P            R4, 1, R0, R0, R0   # 0x232e
        SETP_LT_U_NP     P1, R0, R7, R5   # 0x2332
        MOV_P            R4, 1, R10, R0, R0   # 0x2336
        AND              R5, R4, R10, R0   # 0x233a
        FMUL             R0, R5, R13, R0   # 0x233e
        SETP_LT_U_NP     P1, R0, R5, R11   # 0x2342
        ST_PRED_LOCAL    2, 224   # 0x2346
        SEL              R6, 1, R0, R5, R0   # 0x234a
        AND              R0, R6, R12, R0   # 0x234e
        MOVI48           R11, 1065353216   # 0x2352
        OR               R7, R0, R11, R0   # 0x2358
        RCP_F32          R8, R7, R0, R0   # 0x235c
        FNEG_F0          R0, R7, R0, R0   # 0x2360
        FFMA_F0          R9, R0, R8, R11   # 0x2364
        FFMA_ACC_F0      R8, R8, R9   # 0x2368
        FFMA_F0          R9, R0, R8, R11   # 0x236a
        FFMA_ACC_F0      R8, R8, R9   # 0x236e
        FFMA_F0          R9, R0, R8, R11   # 0x2370
        FFMA_ACC_F0      R8, R9, R8   # 0x2374
        ADDI             R9, R8, -1   # 0x2376
        FSUB             R10, R8, R9, R0   # 0x237a
        MOVI48           R2, 1056964608   # 0x237e
        C_FMUL           R10, R2   # 0x2384
        FFMA_ACC_F0      R11, R0, R8   # 0x2386
        FFMA_F0          R7, R7, R10, R11   # 0x2388
        ANDI             R10, R8, 1   # 0x238c
        SETP_NE_NPI      P2, R0, R10, 0   # 0x2390
        SEL              R10, 2, R9, R8, R0   # 0x2394
        MOVI             R13, 0   # 0x2398
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x239c
        SEL              R10, 1, R10, R8, R0   # 0x23a0
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x23a4
        MOV_P            R10, 1, R9, R0, R0   # 0x23a8
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x23ac
        SEL              R7, 1, R10, R8, R0   # 0x23b0
        ADDI             R9, R8, 1   # 0x23b4
        FSUB             R8, R9, R8, R0   # 0x23b8
        C_FMUL           R8, R2   # 0x23bc
        SEL              R10, 2, R9, R7, R0   # 0x23be
        FFMA_F0          R8, R0, R8, R11   # 0x23c2
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x23c6
        SEL              R10, 1, R10, R7, R0   # 0x23ca
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x23ce
        MOV_P            R10, 1, R9, R0, R0   # 0x23d2
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x23d6
        MOV_P            R7, 1, R10, R0, R0   # 0x23da
        SHRI             R6, R6, 23   # 0x23de
        MOVI             R9, 24   # 0x23e2
        LD_PRED_LOCAL    2, 224   # 0x23e6
        SEL              R8, 1, R9, R13, R0   # 0x23ea
        MOVI48           R13, 1266679808   # 0x23ee
        SUB              R6, R8, R6, R0   # 0x23f4
        SHRI             R8, R7, 23   # 0x23f8
        C_ADD            R6, R8   # 0x23fc
        MOVI48           R8, 4294967170   # 0x23fe
        C_SUB            R8, R6   # 0x2404
        SETP_LT_NP       P1, R0, R9, R8   # 0x2406
        ST_PRED_LOCAL    2, 224   # 0x240a
        MOVI             R9, 24   # 0x240e
        MOV_P            R8, 1, R9, R0, R0   # 0x2412
        MOVI48           R2, 1065353216   # 0x2416
        FFMA_F0          R9, R0, R7, R2   # 0x241c
        MOVI48           R0, 8388607   # 0x2420
        C_AND            R7, R0   # 0x2426
        ADDI             R0, R8, -1   # 0x2428
        MOVI             R11, 1   # 0x242c
        SHL              R10, R11, R0, R0   # 0x2430
        C_SHL            R11, R8   # 0x2434
        MOVI48           R0, 8388608   # 0x2436
        OR               R12, R7, R0, R0   # 0x243c
        SHR              R0, R12, R8, R0   # 0x2440
        ADDI             R8, R11, -1   # 0x2444
        C_AND            R8, R12   # 0x2448
        MOVI             R12, 0   # 0x244a
        SETP_LT_U_NP     P1, R0, R10, R8   # 0x244e
        ST_PRED_LOCAL    2, 228   # 0x2452
        LD_LOCAL         R11, 20   # 0x2456
        SETP_EQ_NP       P1, R0, R8, R10   # 0x245a
        ST_PRED_LOCAL    2, 232   # 0x245e
        MOVI48           R10, 2147483647   # 0x2462
        SHLI             R8, R6, 23   # 0x2468
        C_OR             R7, R8   # 0x246c
        ANDI             R8, R0, 1   # 0x246e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x2472
        ST_PRED_LOCAL    2, 236   # 0x2476
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x247a
        ST_PRED_LOCAL    2, 240   # 0x247e
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x2482
        LD_PRED_LOCAL    4, 232   # 0x2486
        PAND             P1, 1, 2   # 0x248a
        LD_PRED_LOCAL    4, 236   # 0x248c
        POR              P1, 2, 1   # 0x2490
        LD_PRED_LOCAL    4, 228   # 0x2492
        PAND             P1, 2, 1   # 0x2496
        C_ADD            R7, R2   # 0x2498
        LD_PRED_LOCAL    4, 224   # 0x249a
        POR              P1, 2, 1   # 0x249e
        ADDI_P           R0, 1, R0, 1   # 0x24a0
        LD_PRED_LOCAL    2, 224   # 0x24a4
        MOV_P            R0, 1, R12, R0, R0   # 0x24a8
        MOVI48           R2, 4294967169   # 0x24ac
        SETP_LT_NP       P1, R0, R2, R6   # 0x24b2
        MOV_P            R0, 1, R7, R0, R0   # 0x24b6
        MOVI48           R7, 2147483648   # 0x24ba
        MOVI             R2, 127   # 0x24c0
        SETP_LT_NP       P1, R0, R2, R6   # 0x24c4
        LD_LOCAL         R2, 16   # 0x24c8
        MOVI48           R2, 2139095040   # 0x24cc
        MOV_P            R0, 1, R2, R0, R0   # 0x24d2
        SETP_EQ_NP       P1, R0, R5, R2   # 0x24d6
        MOV_P            R0, 1, R12, R0, R0   # 0x24da
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x24de
        MOV_P            R0, 1, R2, R0, R0   # 0x24e2
        SETP_LT_U_NP     P1, R0, R2, R5   # 0x24e6
        LD_LOCAL         R5, 116   # 0x24ea
        C_AND            R4, R7   # 0x24ee
        OR               R6, R0, R4, R0   # 0x24f0
        MOV_P            R6, 1, R10, R0, R0   # 0x24f4
        LD_LOCAL         R0, 36   # 0x24f8
        C_SHLI           R0, 2   # 0x24fc
        ADDI             R4, R0, 2560   # 0x24fe
        LD_GLOBAL_IDX    R10, R1, R3, 0, 36   # 0x2502
        LD_GLOBAL_IDX    R11, R1, R3, 0, 32   # 0x2506
        LD_GLOBAL_IDX    R0, R1, R3, 0, 28   # 0x250a
        LD_GLOBAL_IDX    R2, R1, R3, 0, 24   # 0x250e
        ST_LOCAL         R2, 88   # 0x2512
        LD_GLOBAL_IDX    R8, R1, R3, 0, 20   # 0x2516
        LD_GLOBAL_IDX    R2, R1, R3, 0, 16   # 0x251a
        LD_GLOBAL_IDX    R3, R1, R4, 0, 0   # 0x251e
        LD_LOCAL         R4, 112   # 0x2522
        C_FMUL           R5, R6   # 0x2526
        C_FMUL           R4, R6   # 0x2528
        LD_LOCAL         R1, 12   # 0x252a
        C_FMUL           R6, R1   # 0x252e
L2530:  LD_LOCAL         R1, 156   # 0x2530
        C_FMUL           R11, R1   # 0x2534
        ST_LOCAL         R11, 12   # 0x2536
        LD_LOCAL         R1, 160   # 0x253a
        FMUL             R11, R1, R0, R0   # 0x253e
        LD_LOCAL         R1, 152   # 0x2542
        C_FMUL           R10, R1   # 0x2546
        SETP_LT_F_NP     P1, R0, R12, R0   # 0x2548
        MOVI             R9, 2   # 0x254c
        ST_LOCAL         R4, 112   # 0x2550
        ST_LOCAL         R5, 116   # 0x2554
        ST_LOCAL         R6, 124   # 0x2558
        C_MOV            R1, R10   # 0x255c
        ST_LOCAL         R14, 84   # 0x255e
        BRA_PRED         5, L258a   # 0x2562
        LD_LOCAL         R3, 128   # 0x2566
        LD_LOCAL         R4, 132   # 0x256a
        LD_LOCAL         R5, 136   # 0x256e
        MOVI48           R14, 8388608   # 0x2572
        MOVI48           R10, 2147483647   # 0x2578
        LD_LOCAL         R0, 12   # 0x257e
        LD_LOCAL         R7, 20   # 0x2582
        BRA              L3ac0   # 0x2586
L258a:  ST_LOCAL         R2, 92   # 0x258a
        ST_LOCAL         R8, 96   # 0x258e
        ST_LOCAL         R1, 44   # 0x2592
        LD_LOCAL         R0, 16   # 0x2596
        FMUL             R0, R0, R6, R0   # 0x259a
        LD_LOCAL         R1, 40   # 0x259e
        FFMA_ACC_F0      R0, R4, R1   # 0x25a2
        LD_LOCAL         R7, 20   # 0x25a4
        FFMA_ACC_F0      R0, R5, R7   # 0x25a8
        ST_LOCAL         R0, 68   # 0x25aa
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x25ae
        FNEG_F0          R8, R5, R0, R0   # 0x25b2
        MOV_P            R8, 1, R5, R0, R0   # 0x25b6
        FNEG_F0          R1, R4, R0, R0   # 0x25ba
        MOV_P            R1, 1, R4, R0, R0   # 0x25be
        FNEG_F0          R0, R6, R0, R0   # 0x25c2
        MOV_P            R0, 1, R6, R0, R0   # 0x25c6
        ST_LOCAL         R0, 36   # 0x25ca
        LD_LOCAL         R0, 120   # 0x25ce
        SETP_LT_U_NPI    P1, R0, R0, 3   # 0x25d2
        MOVI48           R10, 2147483647   # 0x25d6
        ST_LOCAL         R1, 60   # 0x25dc
        ST_LOCAL         R8, 64   # 0x25e0
        BRA_PRED         1, L2850   # 0x25e4
        LD_LOCAL         R8, 96   # 0x25e8
        LD_LOCAL         R10, 88   # 0x25ec
        SETP_LT_F_NP     P1, R0, R10, R8   # 0x25f0
        SEL              R4, 1, R8, R10, R0   # 0x25f4
        LD_LOCAL         R2, 92   # 0x25f8
        SETP_LT_F_NP     P1, R0, R10, R2   # 0x25fc
        SEL              R0, 1, R2, R4, R0   # 0x2600
        SETP_LT_F_NP     P1, R0, R8, R2   # 0x2604
        MOV_P            R4, 1, R0, R0, R0   # 0x2608
        LD_LOCAL         R1, 164   # 0x260c
        SHLI             R0, R1, 13   # 0x2610
        C_XOR            R0, R1   # 0x2614
        SHRI             R5, R0, 17   # 0x2616
        C_XOR            R0, R5   # 0x261a
        SHLI             R5, R0, 5   # 0x261c
        C_XOR            R0, R5   # 0x2620
        ST_LOCAL         R0, 164   # 0x2622
        SHRI             R0, R0, 8   # 0x2626
        CVT_F32_U32      R5, R0, R0, R0   # 0x262a
        MOVI48           R0, 864026624   # 0x262e
        C_FMUL           R5, R0   # 0x2634
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x2636
        BRA_PRED         1, L2856   # 0x263a
        FABS_F0          R0, R4, R0, R0   # 0x263e
        C_FMUL           R0, R13   # 0x2642
        MOVI48           R1, 2147483647   # 0x2644
        AND              R6, R4, R1, R0   # 0x264a
        MOVI48           R1, 8388608   # 0x264e
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x2654
        ST_PRED_LOCAL    2, 224   # 0x2658
        SEL              R7, 1, R0, R6, R0   # 0x265c
        MOVI48           R0, 8388607   # 0x2660
        C_AND            R0, R7   # 0x2666
        MOVI48           R1, 1065353216   # 0x2668
        OR               R8, R0, R1, R0   # 0x266e
        ST_LOCAL         R10, 88   # 0x2672
        RCP_F32          R9, R8, R0, R0   # 0x2676
        FNEG_F0          R0, R8, R0, R0   # 0x267a
        FFMA_F0          R10, R0, R9, R1   # 0x267e
        FFMA_ACC_F0      R9, R9, R10   # 0x2682
        FFMA_F0          R10, R0, R9, R1   # 0x2684
        FFMA_ACC_F0      R9, R9, R10   # 0x2688
        FFMA_F0          R10, R0, R9, R1   # 0x268a
        FFMA_ACC_F0      R9, R10, R9   # 0x268e
        ADDI             R10, R9, -1   # 0x2690
        ST_LOCAL         R11, 72   # 0x2694
        FSUB             R11, R9, R10, R0   # 0x2698
        MOVI48           R12, 1056964608   # 0x269c
        C_FMUL           R11, R12   # 0x26a2
        MOVI48           R2, 1056964608   # 0x26a4
        FFMA_F0          R12, R0, R9, R1   # 0x26aa
        FFMA_F0          R8, R8, R11, R12   # 0x26ae
        ANDI             R11, R9, 1   # 0x26b2
        SETP_NE_NPI      P2, R0, R11, 0   # 0x26b6
        SEL              R11, 2, R10, R9, R0   # 0x26ba
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x26be
        SEL              R11, 1, R11, R9, R0   # 0x26c2
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x26c6
        MOV_P            R11, 1, R10, R0, R0   # 0x26ca
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x26ce
        SEL              R8, 1, R11, R9, R0   # 0x26d2
        ADDI             R10, R9, 1   # 0x26d6
        FSUB             R9, R10, R9, R0   # 0x26da
        C_FMUL           R9, R2   # 0x26de
        SEL              R11, 2, R10, R8, R0   # 0x26e0
        FFMA_F0          R9, R0, R9, R12   # 0x26e4
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x26e8
        SEL              R11, 1, R11, R8, R0   # 0x26ec
        MOVI             R13, 0   # 0x26f0
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x26f4
        MOV_P            R11, 1, R10, R0, R0   # 0x26f8
        MOVI             R9, 0   # 0x26fc
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x2700
        MOV_P            R8, 1, R11, R0, R0   # 0x2704
        SHRI             R7, R7, 23   # 0x2708
        MOVI             R9, 0   # 0x270c
        MOVI             R11, 24   # 0x2710
        LD_PRED_LOCAL    2, 224   # 0x2714
        SEL              R9, 1, R11, R9, R0   # 0x2718
        SUB              R7, R9, R7, R0   # 0x271c
        SHRI             R9, R8, 23   # 0x2720
        C_ADD            R7, R9   # 0x2724
        MOVI48           R9, 4294967170   # 0x2726
        C_SUB            R9, R7   # 0x272c
        SETP_LT_NP       P1, R0, R11, R9   # 0x272e
        ST_PRED_LOCAL    2, 224   # 0x2732
        MOV_P            R9, 1, R11, R0, R0   # 0x2736
        FFMA_F0          R10, R0, R8, R1   # 0x273a
        MOVI48           R0, 8388607   # 0x273e
        C_AND            R8, R0   # 0x2744
        ADDI             R0, R9, -1   # 0x2746
        MOVI             R12, 1   # 0x274a
        SHL              R11, R12, R0, R0   # 0x274e
        C_SHL            R12, R9   # 0x2752
        MOVI48           R0, 8388608   # 0x2754
        OR               R13, R8, R0, R0   # 0x275a
        SHR              R0, R13, R9, R0   # 0x275e
        ADDI             R9, R12, -1   # 0x2762
        C_AND            R9, R13   # 0x2766
        MOVI48           R13, 1266679808   # 0x2768
        SETP_LT_U_NP     P1, R0, R11, R9   # 0x276e
        ST_PRED_LOCAL    2, 228   # 0x2772
        MOVI             R12, 0   # 0x2776
        SETP_EQ_NP       P1, R0, R9, R11   # 0x277a
        ST_PRED_LOCAL    2, 232   # 0x277e
        LD_LOCAL         R11, 72   # 0x2782
        LD_LOCAL         R2, 20   # 0x2786
        SHLI             R9, R7, 23   # 0x278a
        C_OR             R8, R9   # 0x278e
        ANDI             R9, R0, 1   # 0x2790
        SETP_NE_NPI      P1, R0, R9, 0   # 0x2794
        ST_PRED_LOCAL    2, 236   # 0x2798
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x279c
        ST_PRED_LOCAL    2, 240   # 0x27a0
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x27a4
        MOVI48           R10, 2147483647   # 0x27a8
        LD_PRED_LOCAL    4, 232   # 0x27ae
        PAND             P1, 1, 2   # 0x27b2
        LD_PRED_LOCAL    4, 236   # 0x27b4
        POR              P1, 2, 1   # 0x27b8
        LD_PRED_LOCAL    4, 228   # 0x27ba
        PAND             P1, 2, 1   # 0x27be
        C_ADD            R8, R1   # 0x27c0
        LD_PRED_LOCAL    4, 224   # 0x27c2
        POR              P1, 2, 1   # 0x27c6
        ADDI_P           R0, 1, R0, 1   # 0x27c8
        MOVI             R1, 0   # 0x27cc
        LD_PRED_LOCAL    2, 224   # 0x27d0
        MOV_P            R0, 1, R1, R0, R0   # 0x27d4
        MOVI48           R1, 4294967169   # 0x27d8
        SETP_LT_NP       P1, R0, R1, R7   # 0x27de
        MOVI             R9, 0   # 0x27e2
        LD_LOCAL         R2, 88   # 0x27e6
        MOV_P            R0, 1, R8, R0, R0   # 0x27ea
        LD_LOCAL         R8, 96   # 0x27ee
        MOVI             R1, 127   # 0x27f2
        SETP_LT_NP       P1, R0, R1, R7   # 0x27f6
        MOVI48           R1, 2139095040   # 0x27fa
        MOV_P            R0, 1, R1, R0, R0   # 0x2800
        SETP_EQ_NP       P1, R0, R6, R1   # 0x2804
        MOV_P            R0, 1, R9, R0, R0   # 0x2808
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x280c
        MOVI48           R7, 2147483648   # 0x2810
        MOV_P            R0, 1, R1, R0, R0   # 0x2816
        SETP_LT_U_NP     P1, R0, R1, R6   # 0x281a
        AND              R6, R4, R7, R0   # 0x281e
        LD_LOCAL         R7, 20   # 0x2822
        LD_LOCAL         R1, 92   # 0x2826
        C_OR             R0, R6   # 0x282a
        LD_LOCAL         R6, 124   # 0x282c
        MOV_P            R0, 1, R10, R0, R0   # 0x2830
        C_FMUL           R1, R0   # 0x2834
        ST_LOCAL         R1, 92   # 0x2836
        C_FMUL           R8, R0   # 0x283a
        ST_LOCAL         R8, 96   # 0x283c
        C_FMUL           R2, R0   # 0x2840
        ST_LOCAL         R2, 88   # 0x2842
        LD_LOCAL         R1, 44   # 0x2846
        LD_LOCAL         R8, 48   # 0x284a
        C_BRA            L2864   # 0x284e
L2850:  LD_LOCAL         R8, 48   # 0x2850
        C_BRA            L2874   # 0x2854
L2856:  LD_LOCAL         R1, 44   # 0x2856
        LD_LOCAL         R8, 48   # 0x285a
        MOVI48           R10, 2147483647   # 0x285e
L2864:  SETP_LE_F_NP     P1, R0, R4, R5   # 0x2864
        LD_LOCAL         R4, 112   # 0x2868
        LD_LOCAL         R5, 116   # 0x286c
        BRA_PRED         1, L302c   # 0x2870
L2874:  LD_LOCAL         R0, 152   # 0x2874
        LD_LOCAL         R2, 88   # 0x2878
        C_FMUL           R0, R2   # 0x287c
        ST_LOCAL         R0, 152   # 0x287e
        LD_LOCAL         R0, 156   # 0x2882
        LD_LOCAL         R1, 96   # 0x2886
        C_FMUL           R0, R1   # 0x288a
        ST_LOCAL         R0, 156   # 0x288c
        LD_LOCAL         R0, 160   # 0x2890
        LD_LOCAL         R1, 92   # 0x2894
        C_FMUL           R0, R1   # 0x2898
        ST_LOCAL         R0, 160   # 0x289a
        SETP_EQ_NPI      P1, R0, R3, 1   # 0x289e
        BRA_PRED         1, L2fd2   # 0x28a2
        SETP_NE_NPI      P1, R0, R3, 0   # 0x28a6
        ST_LOCAL         R11, 72   # 0x28aa
        BRA_PRED         1, L3042   # 0x28ae
        ST_LOCAL         R2, 88   # 0x28b2
        LD_LOCAL         R0, 96   # 0x28b6
        ST_LOCAL         R0, 96   # 0x28ba
        LD_LOCAL         R0, 92   # 0x28be
        ST_LOCAL         R0, 92   # 0x28c2
        MOVI48           R1, 1065353216   # 0x28c6
        MOVI48           R5, 864026624   # 0x28cc
        MOVI             R8, 24   # 0x28d2
        MOVI48           R6, 3212836864   # 0x28d6
        LD_LOCAL         R7, 164   # 0x28dc
L28e0:  SHLI             R0, R7, 13   # 0x28e0
        C_XOR            R0, R7   # 0x28e4
        SHRI             R2, R0, 17   # 0x28e6
        C_XOR            R0, R2   # 0x28ea
        SHLI             R2, R0, 5   # 0x28ec
        C_XOR            R2, R0   # 0x28f0
        SHLI             R0, R2, 13   # 0x28f2
        C_XOR            R0, R2   # 0x28f6
        SHRI             R3, R0, 17   # 0x28f8
        C_XOR            R0, R3   # 0x28fc
        SHLI             R3, R0, 5   # 0x28fe
        XOR              R7, R3, R0, R0   # 0x2902
        C_SHRI           R2, 8   # 0x2906
        SHRI             R0, R7, 8   # 0x2908
        CVT_F32_U32      R0, R0, R0, R0   # 0x290c
        CVT_F32_U32      R2, R2, R0, R0   # 0x2910
        C_FMUL           R0, R5   # 0x2914
        C_FMUL           R2, R5   # 0x2916
        C_FADD           R0, R0   # 0x2918
        C_FADD           R2, R2   # 0x291a
        C_FADD           R0, R6   # 0x291c
        C_FADD           R2, R6   # 0x291e
        FMUL             R3, R0, R0, R0   # 0x2920
        FFMA_ACC_F0      R3, R2, R2   # 0x2924
        SETP_LE_F_NP     P1, R0, R1, R3   # 0x2926
        BRA_PRED         1, L28e0   # 0x292a
        ST_LOCAL         R7, 164   # 0x292e
        FSUB             R7, R1, R3, R0   # 0x2932
        FMUL             R3, R7, R13, R0   # 0x2936
        MOVI48           R4, 8388608   # 0x293a
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x2940
        SEL              R3, 1, R3, R7, R0   # 0x2944
        MOVI             R4, 0   # 0x2948
        SEL              R4, 1, R8, R4, R0   # 0x294c
        SHRI             R5, R3, 23   # 0x2950
        SUB              R4, R5, R4, R0   # 0x2954
        MOVI48           R5, 8388607   # 0x2958
        C_AND            R3, R5   # 0x295e
        ADDI             R6, R4, -127   # 0x2960
        ANDI             R4, R6, 1   # 0x2964
        SHLI             R4, R4, 23   # 0x2968
        C_OR             R3, R4   # 0x296c
        C_ADD            R3, R1   # 0x296e
        RSQRT_F32        R4, R3, R0, R0   # 0x2970
        FMUL             R5, R3, R4, R0   # 0x2974
        MOVI48           R9, 1056964608   # 0x2978
        C_FMUL           R4, R9   # 0x297e
        MOVI             R14, 24   # 0x2980
        FNEG_F0          R8, R5, R0, R0   # 0x2984
        FFMA_F0          R8, R8, R4, R9   # 0x2988
        FFMA_ACC_F0      R5, R5, R8   # 0x298c
        FNEG_F0          R9, R5, R0, R0   # 0x298e
        FFMA_ACC_F0      R3, R9, R5   # 0x2992
        FFMA_ACC_F0      R4, R4, R8   # 0x2994
        FFMA_F0          R9, R3, R4, R5   # 0x2996
        LD_LOCAL         R3, 124   # 0x299a
        FABS_F0          R3, R3, R0, R0   # 0x299e
        MOVI48           R4, 1036831949   # 0x29a2
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x29a8
        SEL              R4, 1, R12, R1, R0   # 0x29ac
        SEL              R5, 1, R1, R12, R0   # 0x29b0
        LD_LOCAL         R1, 36   # 0x29b4
        FMUL             R3, R5, R1, R0   # 0x29b8
        LD_LOCAL         R11, 60   # 0x29bc
        FMUL             R8, R4, R11, R0   # 0x29c0
        FSUB             R3, R8, R3, R0   # 0x29c4
        ST_LOCAL         R3, 20   # 0x29c8
        LD_LOCAL         R10, 64   # 0x29cc
        C_FMUL           R4, R10   # 0x29d0
        FMUL             R8, R1, R12, R0   # 0x29d2
        FSUB             R4, R8, R4, R0   # 0x29d6
        C_FMUL           R5, R10   # 0x29da
        FMUL             R8, R11, R12, R0   # 0x29dc
        FSUB             R1, R5, R8, R0   # 0x29e0
        ST_LOCAL         R1, 16   # 0x29e4
        FMUL             R8, R1, R1, R0   # 0x29e8
        FFMA_ACC_F0      R8, R4, R4   # 0x29ec
        FFMA_ACC_F0      R8, R3, R3   # 0x29ee
        MOVI48           R5, 1065353216   # 0x29f0
        FMUL             R10, R8, R13, R0   # 0x29f6
        MOVI48           R1, 8388608   # 0x29fa
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x2a00
        SEL              R10, 1, R10, R8, R0   # 0x2a04
        MOVI             R1, 0   # 0x2a08
        SEL              R11, 1, R14, R1, R0   # 0x2a0c
        SHRI             R12, R10, 23   # 0x2a10
        SUB              R11, R12, R11, R0   # 0x2a14
        MOVI48           R3, 8388607   # 0x2a18
        AND              R12, R10, R3, R0   # 0x2a1e
        ADDI             R10, R11, -127   # 0x2a22
        ANDI             R11, R10, 1   # 0x2a26
        SHLI             R11, R11, 23   # 0x2a2a
        C_OR             R11, R12   # 0x2a2e
        C_ADD            R11, R5   # 0x2a30
        RSQRT_F32        R12, R11, R0, R0   # 0x2a32
        MOVI48           R14, 1266679808   # 0x2a36
        FMUL             R13, R11, R12, R0   # 0x2a3c
        MOVI48           R1, 1056964608   # 0x2a40
        C_FMUL           R12, R1   # 0x2a46
        FNEG_F0          R5, R13, R0, R0   # 0x2a48
        FFMA_F0          R5, R5, R12, R1   # 0x2a4c
        FFMA_ACC_F0      R13, R13, R5   # 0x2a50
        FNEG_F0          R1, R13, R0, R0   # 0x2a52
        FFMA_F0          R1, R1, R13, R11   # 0x2a56
        FFMA_F0          R5, R12, R5, R12   # 0x2a5a
        FFMA_F0          R1, R1, R5, R13   # 0x2a5e
        ANDI             R5, R6, 1022   # 0x2a62
        SHLI             R5, R5, 22   # 0x2a66
        ADD              R6, R9, R5, R0   # 0x2a6a
        MOVI48           R9, 2139095040   # 0x2a6e
        SETP_EQ_NP       P1, R0, R7, R9   # 0x2a74
        MOV_P            R6, 1, R7, R0, R0   # 0x2a78
        MOVI48           R11, 2147483647   # 0x2a7c
        AND              R12, R7, R11, R0   # 0x2a82
        ST_LOCAL         R12, 40   # 0x2a86
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x2a8a
        MOV_P            R6, 1, R7, R0, R0   # 0x2a8e
        SETP_LT_NPI      P1, R0, R7, 0   # 0x2a92
        SEL              R5, 1, R11, R6, R0   # 0x2a96
        SETP_NE_NPI      P1, R0, R12, 0   # 0x2a9a
        MOV_P            R6, 1, R5, R0, R0   # 0x2a9e
        ANDI             R5, R10, 1022   # 0x2aa2
        SHLI             R5, R5, 22   # 0x2aa6
        ADD              R7, R1, R5, R0   # 0x2aaa
        SETP_EQ_NP       P1, R0, R8, R9   # 0x2aae
        MOV_P            R7, 1, R8, R0, R0   # 0x2ab2
        AND              R1, R8, R11, R0   # 0x2ab6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x2aba
        MOV_P            R7, 1, R8, R0, R0   # 0x2abe
        SETP_LT_NPI      P1, R0, R8, 0   # 0x2ac2
        SEL              R5, 1, R11, R7, R0   # 0x2ac6
        SETP_NE_NPI      P1, R0, R1, 0   # 0x2aca
        MOV_P            R7, 1, R5, R0, R0   # 0x2ace
        SETP_LT_U_NP     P1, R0, R9, R1   # 0x2ad2
        MOV_P            R7, 1, R11, R0, R0   # 0x2ad6
        AND              R8, R7, R11, R0   # 0x2ada
        FMUL             R1, R8, R14, R0   # 0x2ade
        MOVI48           R5, 8388608   # 0x2ae2
        SETP_LT_U_NP     P1, R0, R8, R5   # 0x2ae8
        ST_PRED_LOCAL    2, 224   # 0x2aec
        SEL              R11, 1, R1, R8, R0   # 0x2af0
        AND              R1, R11, R3, R0   # 0x2af4
        MOVI48           R9, 1065353216   # 0x2af8
        C_OR             R1, R9   # 0x2afe
        RCP_F32          R5, R1, R0, R0   # 0x2b00
        FNEG_F0          R10, R1, R0, R0   # 0x2b04
        FFMA_F0          R12, R10, R5, R9   # 0x2b08
        FFMA_ACC_F0      R5, R5, R12   # 0x2b0c
        FFMA_F0          R12, R10, R5, R9   # 0x2b0e
        FFMA_ACC_F0      R5, R5, R12   # 0x2b12
        FFMA_F0          R12, R10, R5, R9   # 0x2b14
        FFMA_ACC_F0      R5, R12, R5   # 0x2b18
        ADDI             R12, R5, -1   # 0x2b1a
        FSUB             R13, R5, R12, R0   # 0x2b1e
        MOVI48           R3, 1056964608   # 0x2b22
        C_FMUL           R13, R3   # 0x2b28
        FFMA_F0          R14, R10, R5, R9   # 0x2b2a
        FFMA_F0          R1, R1, R13, R14   # 0x2b2e
        ANDI             R13, R5, 1   # 0x2b32
        SETP_NE_NPI      P2, R0, R13, 0   # 0x2b36
        SEL              R13, 2, R12, R5, R0   # 0x2b3a
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x2b3e
        SEL              R9, 1, R13, R5, R0   # 0x2b42
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x2b46
        MOV_P            R9, 1, R12, R0, R0   # 0x2b4a
        SETP_LT_F_NPI    P1, R0, R14, 0   # 0x2b4e
        SEL              R1, 1, R9, R5, R0   # 0x2b52
        ADDI             R9, R5, 1   # 0x2b56
        FSUB             R5, R9, R5, R0   # 0x2b5a
        SEL              R12, 2, R9, R1, R0   # 0x2b5e
        C_FMUL           R5, R3   # 0x2b62
        FFMA_F0          R5, R10, R5, R14   # 0x2b64
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2b68
        SEL              R12, 1, R12, R1, R0   # 0x2b6c
        MOVI             R13, 0   # 0x2b70
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x2b74
        MOV_P            R12, 1, R9, R0, R0   # 0x2b78
        MOVI             R5, 0   # 0x2b7c
        SETP_LT_F_NP     P1, R0, R5, R14   # 0x2b80
        MOV_P            R1, 1, R12, R0, R0   # 0x2b84
        SHRI             R5, R11, 23   # 0x2b88
        MOVI             R12, 24   # 0x2b8c
        MOVI             R9, 0   # 0x2b90
        LD_PRED_LOCAL    2, 224   # 0x2b94
        SEL              R9, 1, R12, R9, R0   # 0x2b98
        SUB              R5, R9, R5, R0   # 0x2b9c
        SHRI             R9, R1, 23   # 0x2ba0
        ADD              R11, R9, R5, R0   # 0x2ba4
        MOVI48           R5, 4294967170   # 0x2ba8
        C_SUB            R5, R11   # 0x2bae
        SETP_LT_NP       P1, R0, R12, R5   # 0x2bb0
        ST_PRED_LOCAL    2, 224   # 0x2bb4
        MOV_P            R5, 1, R12, R0, R0   # 0x2bb8
        MOVI             R13, 1   # 0x2bbc
        SHL              R9, R13, R5, R0   # 0x2bc0
        ADDI             R9, R9, -1   # 0x2bc4
        MOVI48           R14, 1065353216   # 0x2bc8
        FFMA_F0          R12, R10, R1, R14   # 0x2bce
        MOVI48           R3, 8388607   # 0x2bd2
        C_AND            R1, R3   # 0x2bd8
        MOVI48           R10, 8388608   # 0x2bda
        C_OR             R10, R1   # 0x2be0
        C_AND            R9, R10   # 0x2be2
        C_SHR            R10, R5   # 0x2be4
        ADDI             R5, R5, -1   # 0x2be6
        SHL              R5, R13, R5, R0   # 0x2bea
        SETP_LT_U_NP     P1, R0, R5, R9   # 0x2bee
        ST_PRED_LOCAL    2, 228   # 0x2bf2
        MOVI48           R13, 1266679808   # 0x2bf6
        SETP_EQ_NP       P1, R0, R9, R5   # 0x2bfc
        ST_PRED_LOCAL    2, 232   # 0x2c00
        SHLI             R5, R11, 23   # 0x2c04
        C_OR             R1, R5   # 0x2c08
        ANDI             R5, R10, 1   # 0x2c0a
        SETP_NE_NPI      P1, R0, R5, 0   # 0x2c0e
        SETP_EQ_F_NPI    P2, R0, R12, 0   # 0x2c12
        PAND             P1, 2, 1   # 0x2c16
        MOVI             R5, 0   # 0x2c18
        SETP_LT_F_NP     P2, R0, R5, R12   # 0x2c1c
        MOVI             R12, 0   # 0x2c20
        POR              P1, 2, 1   # 0x2c24
        LD_PRED_LOCAL    4, 228   # 0x2c26
        PAND             P1, 2, 1   # 0x2c2a
        LD_PRED_LOCAL    4, 224   # 0x2c2c
        POR              P1, 2, 1   # 0x2c30
        ADDI_P           R10, 1, R10, 1   # 0x2c32
        MOVI             R9, 0   # 0x2c36
        LD_PRED_LOCAL    2, 224   # 0x2c3a
        MOV_P            R10, 1, R9, R0, R0   # 0x2c3e
        C_ADD            R1, R14   # 0x2c42
        MOVI48           R5, 4294967169   # 0x2c44
        SETP_LT_NP       P1, R0, R5, R11   # 0x2c4a
        MOV_P            R10, 1, R1, R0, R0   # 0x2c4e
        MOVI             R1, 127   # 0x2c52
        SETP_LT_NP       P1, R0, R1, R11   # 0x2c56
        MOVI48           R5, 2139095040   # 0x2c5a
        MOV_P            R10, 1, R5, R0, R0   # 0x2c60
        SETP_EQ_NP       P1, R0, R8, R5   # 0x2c64
        MOV_P            R10, 1, R9, R0, R0   # 0x2c68
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x2c6c
        MOV_P            R10, 1, R5, R0, R0   # 0x2c70
        MOVI48           R1, 2147483648   # 0x2c74
        C_AND            R1, R7   # 0x2c7a
        C_OR             R1, R10   # 0x2c7c
        SETP_LT_U_NP     P1, R0, R5, R8   # 0x2c7e
        MOVI48           R3, 2147483647   # 0x2c82
        MOV_P            R1, 1, R3, R0, R0   # 0x2c88
        LD_LOCAL         R14, 20   # 0x2c8c
        C_FMUL           R14, R1   # 0x2c90
        C_FMUL           R4, R1   # 0x2c92
        LD_LOCAL         R3, 16   # 0x2c94
        C_FMUL           R1, R3   # 0x2c98
        LD_LOCAL         R11, 60   # 0x2c9a
        FMUL             R5, R11, R1, R0   # 0x2c9e
        LD_LOCAL         R8, 36   # 0x2ca2
        FMUL             R7, R8, R4, R0   # 0x2ca6
        FSUB             R3, R7, R5, R0   # 0x2caa
        FMUL             R7, R8, R14, R0   # 0x2cae
        C_MOV            R10, R8   # 0x2cb2
        LD_LOCAL         R5, 64   # 0x2cb4
        FMUL             R8, R5, R1, R0   # 0x2cb8
        FSUB             R7, R8, R7, R0   # 0x2cbc
        FMUL             R8, R5, R4, R0   # 0x2cc0
        FMUL             R9, R11, R14, R0   # 0x2cc4
        FSUB             R8, R9, R8, R0   # 0x2cc8
        C_FMUL           R14, R2   # 0x2ccc
        C_FMUL           R4, R2   # 0x2cce
        C_FMUL           R1, R2   # 0x2cd0
        FFMA_ACC_F0      R1, R8, R0   # 0x2cd2
        FFMA_F0          R2, R7, R0, R4   # 0x2cd4
        FFMA_F0          R0, R3, R0, R14   # 0x2cd8
        MOVI48           R3, 953267991   # 0x2cdc
        LD_LOCAL         R4, 48   # 0x2ce2
        FFMA_ACC_F0      R4, R5, R3   # 0x2ce6
        ST_LOCAL         R4, 24   # 0x2ce8
        LD_LOCAL         R4, 56   # 0x2cec
        FFMA_ACC_F0      R4, R11, R3   # 0x2cf0
        ST_LOCAL         R4, 28   # 0x2cf2
        LD_LOCAL         R4, 52   # 0x2cf6
        FFMA_F0          R3, R10, R3, R4   # 0x2cfa
        ST_LOCAL         R3, 32   # 0x2cfe
        LD_LOCAL         R3, 40   # 0x2d02
        MOVI48           R4, 2139095040   # 0x2d06
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x2d0c
        MOVI48           R3, 2147483647   # 0x2d10
        MOV_P            R6, 1, R3, R0, R0   # 0x2d16
        FFMA_F0          R3, R5, R6, R0   # 0x2d1a
        ST_LOCAL         R3, 20   # 0x2d1e
        FFMA_F0          R14, R11, R6, R2   # 0x2d22
        FFMA_F0          R0, R10, R6, R1   # 0x2d26
        ST_LOCAL         R0, 16   # 0x2d2a
        FMUL             R0, R0, R0, R0   # 0x2d2e
        FFMA_ACC_F0      R0, R14, R14   # 0x2d32
        FFMA_ACC_F0      R0, R3, R3   # 0x2d34
        FMUL             R2, R0, R13, R0   # 0x2d36
        MOVI48           R9, 8388608   # 0x2d3a
        SETP_LT_U_NP     P1, R0, R0, R9   # 0x2d40
        SEL              R2, 1, R2, R0, R0   # 0x2d44
        MOVI             R1, 0   # 0x2d48
        MOVI             R3, 24   # 0x2d4c
        SEL              R3, 1, R3, R1, R0   # 0x2d50
        SHRI             R4, R2, 23   # 0x2d54
        SUB              R3, R4, R3, R0   # 0x2d58
        MOVI48           R8, 8388607   # 0x2d5c
        C_AND            R2, R8   # 0x2d62
        ADDI             R3, R3, -127   # 0x2d64
        ANDI             R4, R3, 1   # 0x2d68
        SHLI             R4, R4, 23   # 0x2d6c
        C_OR             R2, R4   # 0x2d70
        MOVI48           R1, 1065353216   # 0x2d72
        C_ADD            R2, R1   # 0x2d78
        RSQRT_F32        R4, R2, R0, R0   # 0x2d7a
        FMUL             R5, R2, R4, R0   # 0x2d7e
        MOVI48           R1, 1056964608   # 0x2d82
        C_FMUL           R4, R1   # 0x2d88
        FNEG_F0          R6, R5, R0, R0   # 0x2d8a
        FFMA_F0          R6, R6, R4, R1   # 0x2d8e
        MOVI48           R10, 1056964608   # 0x2d92
        FFMA_ACC_F0      R5, R5, R6   # 0x2d98
        FNEG_F0          R7, R5, R0, R0   # 0x2d9a
        FFMA_ACC_F0      R2, R7, R5   # 0x2d9e
        FFMA_ACC_F0      R4, R4, R6   # 0x2da0
        FFMA_F0          R2, R2, R4, R5   # 0x2da2
        ANDI             R3, R3, 1022   # 0x2da6
        SHLI             R3, R3, 22   # 0x2daa
        C_ADD            R2, R3   # 0x2dae
        MOVI48           R5, 2139095040   # 0x2db0
        SETP_EQ_NP       P1, R0, R0, R5   # 0x2db6
        MOV_P            R2, 1, R0, R0, R0   # 0x2dba
        MOVI48           R1, 2147483647   # 0x2dbe
        AND              R3, R0, R1, R0   # 0x2dc4
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x2dc8
        MOV_P            R2, 1, R0, R0, R0   # 0x2dcc
        SETP_LT_NPI      P1, R0, R0, 0   # 0x2dd0
        SEL              R0, 1, R1, R2, R0   # 0x2dd4
        SETP_NE_NPI      P1, R0, R3, 0   # 0x2dd8
        MOV_P            R2, 1, R0, R0, R0   # 0x2ddc
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x2de0
        MOV_P            R2, 1, R1, R0, R0   # 0x2de4
        AND              R3, R2, R1, R0   # 0x2de8
        FMUL             R0, R3, R13, R0   # 0x2dec
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x2df0
        ST_PRED_LOCAL    2, 224   # 0x2df4
        SEL              R4, 1, R0, R3, R0   # 0x2df8
        AND              R0, R4, R8, R0   # 0x2dfc
        MOVI48           R1, 1065353216   # 0x2e00
        OR               R5, R0, R1, R0   # 0x2e06
        RCP_F32          R6, R5, R0, R0   # 0x2e0a
        FNEG_F0          R0, R5, R0, R0   # 0x2e0e
        FFMA_F0          R7, R0, R6, R1   # 0x2e12
        FFMA_ACC_F0      R6, R6, R7   # 0x2e16
        FFMA_F0          R7, R0, R6, R1   # 0x2e18
        FFMA_ACC_F0      R6, R6, R7   # 0x2e1c
        FFMA_F0          R7, R0, R6, R1   # 0x2e1e
        FFMA_ACC_F0      R6, R7, R6   # 0x2e22
        ADDI             R7, R6, -1   # 0x2e24
        FSUB             R8, R6, R7, R0   # 0x2e28
        C_FMUL           R8, R10   # 0x2e2c
        MOVI48           R11, 1056964608   # 0x2e2e
        FFMA_F0          R9, R0, R6, R1   # 0x2e34
        FFMA_F0          R5, R5, R8, R9   # 0x2e38
        ANDI             R8, R6, 1   # 0x2e3c
        SETP_NE_NPI      P2, R0, R8, 0   # 0x2e40
        SEL              R8, 2, R7, R6, R0   # 0x2e44
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2e48
        SEL              R8, 1, R8, R6, R0   # 0x2e4c
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x2e50
        MOV_P            R8, 1, R7, R0, R0   # 0x2e54
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x2e58
        SEL              R5, 1, R8, R6, R0   # 0x2e5c
        ADDI             R7, R6, 1   # 0x2e60
        FSUB             R6, R7, R6, R0   # 0x2e64
        C_FMUL           R6, R11   # 0x2e68
        SEL              R8, 2, R7, R5, R0   # 0x2e6a
        FFMA_F0          R6, R0, R6, R9   # 0x2e6e
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2e72
        SEL              R8, 1, R8, R5, R0   # 0x2e76
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x2e7a
        MOV_P            R8, 1, R7, R0, R0   # 0x2e7e
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x2e82
        MOV_P            R5, 1, R8, R0, R0   # 0x2e86
        SHRI             R4, R4, 23   # 0x2e8a
        MOVI             R7, 24   # 0x2e8e
        MOVI             R6, 0   # 0x2e92
        LD_PRED_LOCAL    2, 224   # 0x2e96
        SEL              R6, 1, R7, R6, R0   # 0x2e9a
        SUB              R4, R6, R4, R0   # 0x2e9e
        SHRI             R6, R5, 23   # 0x2ea2
        C_ADD            R4, R6   # 0x2ea6
        MOVI48           R6, 4294967170   # 0x2ea8
        C_SUB            R6, R4   # 0x2eae
        SETP_LT_NP       P1, R0, R7, R6   # 0x2eb0
        ST_PRED_LOCAL    2, 224   # 0x2eb4
        MOVI             R7, 24   # 0x2eb8
        MOV_P            R6, 1, R7, R0, R0   # 0x2ebc
        FFMA_F0          R7, R0, R5, R1   # 0x2ec0
        MOVI48           R0, 8388607   # 0x2ec4
        C_AND            R5, R0   # 0x2eca
        ADDI             R0, R6, -1   # 0x2ecc
        MOVI             R9, 1   # 0x2ed0
        SHL              R8, R9, R0, R0   # 0x2ed4
        C_SHL            R9, R6   # 0x2ed8
        MOVI48           R0, 8388608   # 0x2eda
        OR               R10, R5, R0, R0   # 0x2ee0
        SHR              R0, R10, R6, R0   # 0x2ee4
        ADDI             R6, R9, -1   # 0x2ee8
        C_AND            R6, R10   # 0x2eec
        MOVI48           R10, 2147483647   # 0x2eee
        SETP_LT_U_NP     P1, R0, R8, R6   # 0x2ef4
        ST_PRED_LOCAL    2, 228   # 0x2ef8
        MOVI             R9, 0   # 0x2efc
        SETP_EQ_NP       P1, R0, R6, R8   # 0x2f00
        ST_PRED_LOCAL    2, 232   # 0x2f04
        SHLI             R6, R4, 23   # 0x2f08
        C_OR             R5, R6   # 0x2f0c
        ANDI             R6, R0, 1   # 0x2f0e
        SETP_NE_NPI      P1, R0, R6, 0   # 0x2f12
        ST_PRED_LOCAL    2, 236   # 0x2f16
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x2f1a
        ST_PRED_LOCAL    2, 240   # 0x2f1e
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x2f22
        LD_LOCAL         R7, 20   # 0x2f26
        LD_PRED_LOCAL    4, 232   # 0x2f2a
        PAND             P1, 1, 2   # 0x2f2e
        LD_PRED_LOCAL    4, 236   # 0x2f30
        POR              P1, 2, 1   # 0x2f34
        LD_PRED_LOCAL    4, 228   # 0x2f36
        PAND             P1, 2, 1   # 0x2f3a
        C_ADD            R5, R1   # 0x2f3c
        LD_PRED_LOCAL    4, 224   # 0x2f3e
        POR              P1, 2, 1   # 0x2f42
        ADDI_P           R0, 1, R0, 1   # 0x2f44
        LD_PRED_LOCAL    2, 224   # 0x2f48
        MOV_P            R0, 1, R9, R0, R0   # 0x2f4c
        MOVI48           R1, 4294967169   # 0x2f50
        SETP_LT_NP       P1, R0, R1, R4   # 0x2f56
        MOV_P            R0, 1, R5, R0, R0   # 0x2f5a
        MOVI             R1, 127   # 0x2f5e
        SETP_LT_NP       P1, R0, R1, R4   # 0x2f62
        MOVI48           R1, 2139095040   # 0x2f66
        MOV_P            R0, 1, R1, R0, R0   # 0x2f6c
        SETP_EQ_NP       P1, R0, R3, R1   # 0x2f70
        MOV_P            R0, 1, R9, R0, R0   # 0x2f74
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x2f78
        MOV_P            R0, 1, R1, R0, R0   # 0x2f7c
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x2f80
        MOVI48           R1, 2147483648   # 0x2f84
        C_AND            R2, R1   # 0x2f8a
        C_OR             R0, R2   # 0x2f8c
        MOV_P            R0, 1, R10, R0, R0   # 0x2f8e
        C_FMUL           R7, R0   # 0x2f92
        C_FMUL           R14, R0   # 0x2f94
        ST_LOCAL         R14, 40   # 0x2f96
        MOVI48           R14, 8388608   # 0x2f9a
        LD_LOCAL         R1, 16   # 0x2fa0
        C_FMUL           R0, R1   # 0x2fa4
        ST_LOCAL         R0, 16   # 0x2fa6
        LD_LOCAL         R3, 128   # 0x2faa
        LD_LOCAL         R4, 132   # 0x2fae
        LD_LOCAL         R5, 136   # 0x2fb2
        LD_LOCAL         R2, 92   # 0x2fb6
        LD_LOCAL         R8, 96   # 0x2fba
        LD_LOCAL         R0, 88   # 0x2fbe
        LD_LOCAL         R1, 44   # 0x2fc2
        LD_LOCAL         R0, 12   # 0x2fc6
        LD_LOCAL         R11, 72   # 0x2fca
        BRA              L3ac0   # 0x2fce
L2fd2:  MOVI48           R0, 953267991   # 0x2fd2
        LD_LOCAL         R1, 64   # 0x2fd8
        FFMA_F0          R1, R1, R0, R8   # 0x2fdc
        ST_LOCAL         R1, 24   # 0x2fe0
        LD_LOCAL         R1, 56   # 0x2fe4
        LD_LOCAL         R3, 60   # 0x2fe8
        FFMA_ACC_F0      R1, R3, R0   # 0x2fec
        ST_LOCAL         R1, 28   # 0x2fee
        LD_LOCAL         R1, 44   # 0x2ff2
        LD_LOCAL         R3, 52   # 0x2ff6
        LD_LOCAL         R8, 36   # 0x2ffa
        FFMA_F0          R0, R8, R0, R3   # 0x2ffe
        ST_LOCAL         R0, 32   # 0x3002
        MOVI48           R0, 3221225472   # 0x3006
        LD_LOCAL         R2, 68   # 0x300c
        C_FMUL           R2, R0   # 0x3010
        FFMA_ACC_F0      R7, R5, R2   # 0x3012
        LD_LOCAL         R0, 40   # 0x3014
        FFMA_ACC_F0      R0, R4, R2   # 0x3018
        ST_LOCAL         R0, 40   # 0x301a
        LD_LOCAL         R0, 16   # 0x301e
        FFMA_ACC_F0      R0, R6, R2   # 0x3022
        ST_LOCAL         R0, 16   # 0x3024
        MOVI             R9, 0   # 0x3028
L302c:  LD_LOCAL         R3, 128   # 0x302c
        LD_LOCAL         R4, 132   # 0x3030
        LD_LOCAL         R5, 136   # 0x3034
        MOVI48           R14, 8388608   # 0x3038
        BRA              L3ab4   # 0x303e
L3042:  LD_LOCAL         R10, 68   # 0x3042
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x3046
        MOVI48           R0, 1055100474   # 0x304a
        MOVI48           R1, 1074790400   # 0x3050
        SEL              R0, 1, R0, R1, R0   # 0x3056
        C_MOV            R9, R7   # 0x305a
        LD_LOCAL         R14, 16   # 0x305c
        LD_LOCAL         R1, 36   # 0x3060
        FMUL             R1, R14, R1, R0   # 0x3064
        LD_LOCAL         R11, 40   # 0x3068
        LD_LOCAL         R7, 60   # 0x306c
        FFMA_ACC_F0      R1, R11, R7   # 0x3070
        LD_LOCAL         R3, 64   # 0x3072
        FFMA_F0          R2, R9, R3, R1   # 0x3076
        MOVI48           R1, 3221225472   # 0x307a
        FMUL             R1, R10, R1, R0   # 0x3080
        FFMA_ACC_F0      R9, R5, R1   # 0x3084
        ST_LOCAL         R9, 80   # 0x3086
        FFMA_F0          R9, R4, R1, R11   # 0x308a
        ST_LOCAL         R9, 100   # 0x308e
        FFMA_F0          R1, R6, R1, R14   # 0x3092
        ST_LOCAL         R1, 104   # 0x3096
        ST_LOCAL         R2, 24   # 0x309a
        FMUL             R1, R2, R2, R0   # 0x309e
        MOVI48           R9, 1065353216   # 0x30a2
        FSUB             R1, R9, R1, R0   # 0x30a8
        C_FMUL           R1, R0   # 0x30ac
        FSUB             R1, R9, R1, R0   # 0x30ae
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x30b2
        PXOR             P1, 1, 0   # 0x30b6
        MOVI             R14, 24   # 0x30b8
        ST_LOCAL         R1, 76   # 0x30bc
        BRA_PRED         5, L3762   # 0x30c0
        LD_LOCAL         R0, 88   # 0x30c4
        ST_LOCAL         R0, 88   # 0x30c8
        LD_LOCAL         R0, 96   # 0x30cc
        ST_LOCAL         R0, 96   # 0x30d0
        LD_LOCAL         R0, 92   # 0x30d4
        ST_LOCAL         R0, 92   # 0x30d8
        FMUL             R0, R1, R13, R0   # 0x30dc
        MOVI48           R2, 8388608   # 0x30e0
        C_MOV            R3, R1   # 0x30e6
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x30e8
        SEL              R0, 1, R0, R3, R0   # 0x30ec
        SEL              R1, 1, R14, R12, R0   # 0x30f0
        C_MOV            R10, R4   # 0x30f4
        SHRI             R4, R0, 23   # 0x30f6
        SUB              R1, R4, R1, R0   # 0x30fa
        MOVI48           R11, 8388607   # 0x30fe
        C_AND            R0, R11   # 0x3104
        ADDI             R1, R1, -127   # 0x3106
        ANDI             R4, R1, 1   # 0x310a
        SHLI             R4, R4, 23   # 0x310e
        C_OR             R0, R4   # 0x3112
        MOVI48           R4, 1065353216   # 0x3114
        C_ADD            R0, R4   # 0x311a
        RSQRT_F32        R4, R0, R0, R0   # 0x311c
        C_MOV            R9, R6   # 0x3120
        FMUL             R6, R0, R4, R0   # 0x3122
        MOVI48           R2, 1056964608   # 0x3126
        C_FMUL           R4, R2   # 0x312c
        FNEG_F0          R7, R6, R0, R0   # 0x312e
        FFMA_F0          R7, R7, R4, R2   # 0x3132
        FFMA_ACC_F0      R6, R6, R7   # 0x3136
        FNEG_F0          R8, R6, R0, R0   # 0x3138
        FFMA_ACC_F0      R0, R8, R6   # 0x313c
        FFMA_ACC_F0      R4, R4, R7   # 0x313e
        FFMA_F0          R0, R0, R4, R6   # 0x3140
        ANDI             R1, R1, 1022   # 0x3144
        SHLI             R1, R1, 22   # 0x3148
        C_ADD            R0, R1   # 0x314c
        MOVI48           R1, 2139095040   # 0x314e
        SETP_EQ_NP       P1, R0, R3, R1   # 0x3154
        MOVI48           R8, 2139095040   # 0x3158
        MOV_P            R0, 1, R3, R0, R0   # 0x315e
        MOVI48           R7, 2147483647   # 0x3162
        AND              R1, R3, R7, R0   # 0x3168
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x316c
        MOV_P            R0, 1, R3, R0, R0   # 0x3170
        SETP_LT_NPI      P1, R0, R3, 0   # 0x3174
        SEL              R4, 1, R7, R0, R0   # 0x3178
        SETP_NE_NPI      P1, R0, R1, 0   # 0x317c
        MOV_P            R0, 1, R4, R0, R0   # 0x3180
        LD_LOCAL         R2, 68   # 0x3184
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x3188
        MOVI48           R2, 1059760811   # 0x318c
        MOVI48           R4, 1069547520   # 0x3192
        SEL              R2, 1, R2, R4, R0   # 0x3198
        POR              P2, 1, 1   # 0x319c
        ST_PRED_LOCAL    4, 220   # 0x319e
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x31a2
        MOV_P            R0, 1, R7, R0, R0   # 0x31a6
        LD_LOCAL         R4, 16   # 0x31aa
        C_FMUL           R4, R2   # 0x31ae
        LD_LOCAL         R6, 40   # 0x31b0
        C_FMUL           R6, R2   # 0x31b4
        LD_LOCAL         R3, 20   # 0x31b6
        C_FMUL           R3, R2   # 0x31ba
        LD_LOCAL         R1, 24   # 0x31bc
        C_FMUL           R2, R1   # 0x31c0
        C_FADD           R2, R0   # 0x31c2
        FNEG_F0          R1, R2, R0, R0   # 0x31c4
        MOV_P            R1, 2, R2, R0, R0   # 0x31c8
        FMUL             R0, R5, R1, R0   # 0x31cc
        FSUB             R3, R3, R0, R0   # 0x31d0
        ST_LOCAL         R3, 16   # 0x31d4
        FMUL             R0, R10, R1, R0   # 0x31d8
        FSUB             R6, R6, R0, R0   # 0x31dc
        C_FMUL           R1, R9   # 0x31e0
        FSUB             R2, R4, R1, R0   # 0x31e2
        FMUL             R1, R2, R2, R0   # 0x31e6
        FFMA_ACC_F0      R1, R6, R6   # 0x31ea
        FFMA_F0          R7, R3, R3, R1   # 0x31ec
        FMUL             R1, R7, R13, R0   # 0x31f0
        MOVI48           R0, 8388608   # 0x31f4
        SETP_LT_U_NP     P1, R0, R7, R0   # 0x31fa
        SEL              R1, 1, R1, R7, R0   # 0x31fe
        SEL              R4, 1, R14, R12, R0   # 0x3202
        SHRI             R8, R1, 23   # 0x3206
        SUB              R4, R8, R4, R0   # 0x320a
        C_AND            R1, R11   # 0x320e
        ADDI             R4, R4, -127   # 0x3210
        ANDI             R8, R4, 1   # 0x3214
        SHLI             R8, R8, 23   # 0x3218
        C_OR             R1, R8   # 0x321c
        MOVI48           R0, 1065353216   # 0x321e
        C_ADD            R1, R0   # 0x3224
        RSQRT_F32        R8, R1, R0, R0   # 0x3226
        FMUL             R9, R1, R8, R0   # 0x322a
        MOVI48           R3, 1056964608   # 0x322e
        C_FMUL           R8, R3   # 0x3234
        MOVI48           R0, 2147483647   # 0x3236
        FNEG_F0          R10, R9, R0, R0   # 0x323c
        FFMA_F0          R10, R10, R8, R3   # 0x3240
        MOVI48           R14, 1056964608   # 0x3244
        FFMA_ACC_F0      R9, R9, R10   # 0x324a
        MOVI48           R3, 8388608   # 0x324c
        FNEG_F0          R11, R9, R0, R0   # 0x3252
        FFMA_ACC_F0      R1, R11, R9   # 0x3256
        FFMA_ACC_F0      R8, R8, R10   # 0x3258
        FFMA_F0          R1, R1, R8, R9   # 0x325a
        ANDI             R4, R4, 1022   # 0x325e
        SHLI             R4, R4, 22   # 0x3262
        C_ADD            R4, R1   # 0x3266
        MOVI48           R5, 2139095040   # 0x3268
        SETP_EQ_NP       P1, R0, R7, R5   # 0x326e
        MOV_P            R4, 1, R7, R0, R0   # 0x3272
        AND              R1, R7, R0, R0   # 0x3276
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x327a
        MOV_P            R4, 1, R7, R0, R0   # 0x327e
        SETP_LT_NPI      P1, R0, R7, 0   # 0x3282
        SEL              R7, 1, R0, R4, R0   # 0x3286
        SETP_NE_NPI      P1, R0, R1, 0   # 0x328a
        MOV_P            R4, 1, R7, R0, R0   # 0x328e
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x3292
        MOV_P            R4, 1, R0, R0, R0   # 0x3296
        AND              R7, R4, R0, R0   # 0x329a
        MOVI48           R0, 8388607   # 0x329e
        FMUL             R1, R7, R13, R0   # 0x32a4
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x32a8
        ST_PRED_LOCAL    2, 228   # 0x32ac
        SEL              R9, 1, R1, R7, R0   # 0x32b0
        AND              R1, R9, R0, R0   # 0x32b4
        MOVI48           R3, 1065353216   # 0x32b8
        C_OR             R1, R3   # 0x32be
        RCP_F32          R10, R1, R0, R0   # 0x32c0
        FNEG_F0          R8, R1, R0, R0   # 0x32c4
        FFMA_F0          R11, R8, R10, R3   # 0x32c8
        FFMA_ACC_F0      R10, R10, R11   # 0x32cc
        FFMA_F0          R11, R8, R10, R3   # 0x32ce
        FFMA_ACC_F0      R10, R10, R11   # 0x32d2
        FFMA_F0          R11, R8, R10, R3   # 0x32d4
        FFMA_F0          R11, R11, R10, R10   # 0x32d8
        ADDI             R10, R11, -1   # 0x32dc
        MOVI             R0, 0   # 0x32e0
        FSUB             R12, R11, R10, R0   # 0x32e4
        C_FMUL           R12, R14   # 0x32e8
        MOVI48           R5, 1056964608   # 0x32ea
        FFMA_F0          R13, R8, R11, R3   # 0x32f0
        FFMA_F0          R1, R1, R12, R13   # 0x32f4
        ANDI             R12, R11, 1   # 0x32f8
        SETP_NE_NPI      P1, R0, R12, 0   # 0x32fc
        SEL              R12, 1, R10, R11, R0   # 0x3300
        MOVI             R3, 24   # 0x3304
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x3308
        SEL              R12, 2, R12, R11, R0   # 0x330c
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x3310
        MOV_P            R12, 2, R10, R0, R0   # 0x3314
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x3318
        SEL              R10, 2, R12, R11, R0   # 0x331c
        ADDI             R1, R11, 1   # 0x3320
        FSUB             R11, R1, R11, R0   # 0x3324
        SEL              R12, 1, R1, R10, R0   # 0x3328
        C_FMUL           R11, R5   # 0x332c
        FFMA_F0          R11, R8, R11, R13   # 0x332e
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x3332
        SEL              R12, 1, R12, R10, R0   # 0x3336
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x333a
        MOV_P            R12, 1, R1, R0, R0   # 0x333e
        SETP_LT_F_NP     P1, R0, R0, R13   # 0x3342
        MOV_P            R10, 1, R12, R0, R0   # 0x3346
        SHRI             R1, R9, 23   # 0x334a
        LD_PRED_LOCAL    2, 228   # 0x334e
        SEL              R9, 1, R3, R0, R0   # 0x3352
        SUB              R1, R9, R1, R0   # 0x3356
        SHRI             R9, R10, 23   # 0x335a
        ADD              R11, R9, R1, R0   # 0x335e
        MOVI48           R1, 4294967170   # 0x3362
        C_SUB            R1, R11   # 0x3368
        SETP_LT_NP       P1, R0, R3, R1   # 0x336a
        ST_PRED_LOCAL    2, 228   # 0x336e
        MOV_P            R1, 1, R3, R0, R0   # 0x3372
        ADDI             R9, R1, -1   # 0x3376
        MOVI             R3, 1   # 0x337a
        SHL              R12, R3, R9, R0   # 0x337e
        SHL              R13, R3, R1, R0   # 0x3382
        MOVI48           R3, 8388607   # 0x3386
        AND              R14, R10, R3, R0   # 0x338c
        MOVI48           R3, 8388608   # 0x3390
        OR               R5, R14, R3, R0   # 0x3396
        SHR              R9, R5, R1, R0   # 0x339a
        ADDI             R1, R13, -1   # 0x339e
        MOVI48           R13, 1056964608   # 0x33a2
        C_AND            R1, R5   # 0x33a8
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x33aa
        ST_PRED_LOCAL    2, 232   # 0x33ae
        SETP_EQ_NP       P1, R0, R1, R12   # 0x33b2
        ST_PRED_LOCAL    2, 236   # 0x33b6
        SHLI             R1, R11, 23   # 0x33ba
        C_OR             R1, R14   # 0x33be
        MOVI48           R3, 1065353216   # 0x33c0
        FFMA_F0          R5, R8, R10, R3   # 0x33c6
        MOVI48           R10, 2147483647   # 0x33ca
        ANDI             R8, R9, 1   # 0x33d0
        SETP_NE_NPI      P1, R0, R8, 0   # 0x33d4
        ST_PRED_LOCAL    2, 240   # 0x33d8
        SETP_LT_F_NP     P1, R0, R0, R5   # 0x33dc
        ST_PRED_LOCAL    2, 244   # 0x33e0
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x33e4
        LD_PRED_LOCAL    4, 236   # 0x33e8
        PAND             P1, 1, 2   # 0x33ec
        LD_PRED_LOCAL    4, 240   # 0x33ee
        POR              P1, 2, 1   # 0x33f2
        LD_PRED_LOCAL    4, 232   # 0x33f4
        PAND             P1, 2, 1   # 0x33f8
        C_ADD            R1, R3   # 0x33fa
        LD_PRED_LOCAL    4, 228   # 0x33fc
        POR              P1, 2, 1   # 0x3400
        ADDI_P           R9, 1, R9, 1   # 0x3402
        LD_PRED_LOCAL    2, 228   # 0x3406
        MOV_P            R9, 1, R0, R0, R0   # 0x340a
        MOVI48           R3, 4294967169   # 0x340e
        SETP_LT_NP       P1, R0, R3, R11   # 0x3414
        MOV_P            R9, 1, R1, R0, R0   # 0x3418
        MOVI             R1, 127   # 0x341c
        SETP_LT_NP       P1, R0, R1, R11   # 0x3420
        MOVI48           R3, 2139095040   # 0x3424
        MOV_P            R9, 1, R3, R0, R0   # 0x342a
        SETP_EQ_NP       P1, R0, R7, R3   # 0x342e
        MOV_P            R9, 1, R0, R0, R0   # 0x3432
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3436
        MOV_P            R9, 1, R3, R0, R0   # 0x343a
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x343e
        MOVI48           R0, 2147483648   # 0x3442
        AND              R1, R4, R0, R0   # 0x3448
        OR               R4, R9, R1, R0   # 0x344c
        MOVI48           R9, 1065353216   # 0x3450
        MOV_P            R4, 1, R10, R0, R0   # 0x3456
        C_FMUL           R6, R4   # 0x345a
        C_FMUL           R2, R4   # 0x345c
        ST_LOCAL         R2, 40   # 0x345e
        LD_LOCAL         R0, 124   # 0x3462
        FMUL             R1, R0, R2, R0   # 0x3466
        ST_LOCAL         R6, 20   # 0x346a
        LD_LOCAL         R0, 112   # 0x346e
        FFMA_ACC_F0      R1, R6, R0   # 0x3472
        LD_LOCAL         R0, 16   # 0x3474
        C_FMUL           R4, R0   # 0x3478
        LD_LOCAL         R0, 116   # 0x347a
        FFMA_ACC_F0      R1, R4, R0   # 0x347e
        LD_LOCAL         R0, 24   # 0x3480
        FNEG_F0          R3, R0, R0, R0   # 0x3484
        LD_PRED_LOCAL    2, 224   # 0x3488
        MOV_P            R1, 1, R3, R0, R0   # 0x348c
        LD_LOCAL         R5, 164   # 0x3490
        SHLI             R3, R5, 13   # 0x3494
        C_XOR            R3, R5   # 0x3498
        SHRI             R5, R3, 17   # 0x349a
        C_XOR            R3, R5   # 0x349e
        SHLI             R5, R3, 5   # 0x34a0
        C_XOR            R3, R5   # 0x34a4
        ST_LOCAL         R3, 164   # 0x34a6
        SHRI             R3, R3, 8   # 0x34aa
        CVT_F32_U32      R5, R3, R0, R0   # 0x34ae
        MOVI48           R3, 864026624   # 0x34b2
        C_FMUL           R5, R3   # 0x34b8
        FSUB             R1, R9, R1, R0   # 0x34ba
        FMUL             R3, R1, R1, R0   # 0x34be
        MOVI48           R6, 1064682127   # 0x34c2
        FMUL             R6, R3, R6, R0   # 0x34c8
        C_FMUL           R3, R6   # 0x34cc
        C_FMUL           R3, R1   # 0x34ce
        MOVI48           R1, 1025758986   # 0x34d0
        C_FADD           R3, R1   # 0x34d6
        FMUL             R6, R3, R13, R0   # 0x34d8
        MOVI48           R1, 1048576000   # 0x34dc
        C_FADD           R6, R1   # 0x34e2
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x34e4
        PXOR             P1, 1, 0   # 0x34e8
        BRA_PRED         1, L37be   # 0x34ea
        MOVI48           R0, 953267991   # 0x34ee
        LD_LOCAL         R1, 48   # 0x34f4
        LD_LOCAL         R2, 64   # 0x34f8
        FFMA_ACC_F0      R1, R2, R0   # 0x34fc
        ST_LOCAL         R1, 24   # 0x34fe
        LD_LOCAL         R1, 56   # 0x3502
        LD_LOCAL         R2, 60   # 0x3506
        FFMA_ACC_F0      R1, R2, R0   # 0x350a
        ST_LOCAL         R1, 28   # 0x350c
        LD_LOCAL         R1, 52   # 0x3510
        LD_LOCAL         R2, 36   # 0x3514
        FFMA_F0          R0, R2, R0, R1   # 0x3518
        ST_LOCAL         R0, 32   # 0x351c
        FABS_F0          R1, R6, R0, R0   # 0x3520
        MOVI48           R8, 1266679808   # 0x3524
        C_FMUL           R1, R8   # 0x352a
        MOVI48           R5, 8388607   # 0x352c
        AND              R0, R6, R10, R0   # 0x3532
        MOVI48           R2, 8388608   # 0x3536
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x353c
        ST_PRED_LOCAL    2, 224   # 0x3540
        MOVI48           R12, 8388608   # 0x3544
        SEL              R4, 1, R1, R0, R0   # 0x354a
        AND              R1, R4, R5, R0   # 0x354e
        MOVI48           R14, 8388607   # 0x3552
        OR               R5, R1, R9, R0   # 0x3558
        RCP_F32          R1, R5, R0, R0   # 0x355c
        FNEG_F0          R2, R5, R0, R0   # 0x3560
        FFMA_F0          R7, R2, R1, R9   # 0x3564
        FFMA_ACC_F0      R1, R1, R7   # 0x3568
        FABS_F0          R7, R3, R0, R0   # 0x356a
        C_FMUL           R7, R8   # 0x356e
        FFMA_F0          R8, R2, R1, R9   # 0x3570
        MOVI48           R11, 1065353216   # 0x3574
        FFMA_F0          R9, R1, R8, R1   # 0x357a
        AND              R1, R3, R10, R0   # 0x357e
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x3582
        ST_PRED_LOCAL    2, 228   # 0x3586
        SEL              R8, 1, R7, R1, R0   # 0x358a
        AND              R7, R8, R14, R0   # 0x358e
        C_OR             R7, R11   # 0x3592
        FMUL             R10, R7, R9, R0   # 0x3594
        FFMA_F0          R11, R2, R10, R7   # 0x3598
        FFMA_F0          R9, R11, R9, R10   # 0x359c
        ADDI             R10, R9, -1   # 0x35a0
        FSUB             R11, R9, R10, R0   # 0x35a4
        C_FMUL           R11, R13   # 0x35a8
        FFMA_F0          R12, R2, R9, R7   # 0x35aa
        FFMA_F0          R5, R5, R11, R12   # 0x35ae
        ANDI             R11, R9, 1   # 0x35b2
        SETP_NE_NPI      P1, R0, R11, 0   # 0x35b6
        SEL              R11, 1, R10, R9, R0   # 0x35ba
        MOVI48           R14, 1056964608   # 0x35be
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x35c4
        SEL              R11, 2, R11, R9, R0   # 0x35c8
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x35cc
        MOV_P            R11, 2, R10, R0, R0   # 0x35d0
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x35d4
        SEL              R5, 2, R11, R9, R0   # 0x35d8
        ADDI             R10, R9, 1   # 0x35dc
        FSUB             R9, R10, R9, R0   # 0x35e0
        C_FMUL           R9, R14   # 0x35e4
        SEL              R11, 1, R10, R5, R0   # 0x35e6
        FFMA_F0          R9, R2, R9, R12   # 0x35ea
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x35ee
        SEL              R11, 1, R11, R5, R0   # 0x35f2
        MOVI             R13, 0   # 0x35f6
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x35fa
        MOV_P            R11, 1, R10, R0, R0   # 0x35fe
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x3602
        MOV_P            R5, 1, R11, R0, R0   # 0x3606
        SHRI             R4, R4, 23   # 0x360a
        MOVI             R10, 24   # 0x360e
        LD_PRED_LOCAL    2, 224   # 0x3612
        SEL              R9, 1, R10, R13, R0   # 0x3616
        SUB              R4, R9, R4, R0   # 0x361a
        SHRI             R8, R8, 23   # 0x361e
        LD_PRED_LOCAL    2, 228   # 0x3622
        SEL              R9, 1, R10, R13, R0   # 0x3626
        C_SUB            R8, R9   # 0x362a
        C_ADD            R4, R8   # 0x362c
        SHRI             R8, R5, 23   # 0x362e
        C_ADD            R4, R8   # 0x3632
        MOVI             R11, 1   # 0x3634
        SUB              R8, R11, R4, R0   # 0x3638
        SETP_LT_NP       P1, R0, R10, R8   # 0x363c
        ST_PRED_LOCAL    2, 224   # 0x3640
        MOV_P            R8, 1, R10, R0, R0   # 0x3644
        FFMA_ACC_F0      R7, R2, R5   # 0x3648
        MOVI48           R2, 8388607   # 0x364a
        C_AND            R5, R2   # 0x3650
        ADDI             R2, R8, -1   # 0x3652
        SHL              R2, R11, R2, R0   # 0x3656
        SHL              R9, R11, R8, R0   # 0x365a
        ADDI             R9, R9, -1   # 0x365e
        MOVI48           R10, 8388608   # 0x3662
        C_OR             R10, R5   # 0x3668
        C_AND            R9, R10   # 0x366a
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x366c
        ST_PRED_LOCAL    2, 228   # 0x3670
        SETP_EQ_NP       P1, R0, R9, R2   # 0x3674
        ST_PRED_LOCAL    2, 232   # 0x3678
        SHR              R2, R10, R8, R0   # 0x367c
        MOVI48           R10, 2147483647   # 0x3680
        ANDI             R8, R2, 1   # 0x3686
        SETP_NE_NPI      P1, R0, R8, 0   # 0x368a
        ST_PRED_LOCAL    2, 236   # 0x368e
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x3692
        ST_PRED_LOCAL    2, 240   # 0x3696
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x369a
        LD_PRED_LOCAL    4, 232   # 0x369e
        PAND             P1, 1, 2   # 0x36a2
        LD_PRED_LOCAL    4, 236   # 0x36a4
        POR              P1, 2, 1   # 0x36a8
        LD_PRED_LOCAL    4, 228   # 0x36aa
        PAND             P1, 2, 1   # 0x36ae
        ADDI             R4, R4, -127   # 0x36b0
        SHLI             R7, R4, 23   # 0x36b4
        C_OR             R5, R7   # 0x36b8
        LD_PRED_LOCAL    4, 224   # 0x36ba
        POR              P1, 2, 1   # 0x36be
        MOVI48           R7, 1065353216   # 0x36c0
        C_ADD            R5, R7   # 0x36c6
        ADDI_P           R2, 1, R2, 1   # 0x36c8
        LD_PRED_LOCAL    2, 224   # 0x36cc
        MOV_P            R2, 1, R13, R0, R0   # 0x36d0
        MOVI48           R7, 4294967169   # 0x36d4
        SETP_LT_NP       P1, R0, R7, R4   # 0x36da
        MOV_P            R2, 1, R5, R0, R0   # 0x36de
        MOVI             R5, 127   # 0x36e2
        SETP_LT_NP       P1, R0, R5, R4   # 0x36e6
        MOVI48           R5, 2139095040   # 0x36ea
        MOV_P            R2, 1, R5, R0, R0   # 0x36f0
        SETP_EQ_NP       P1, R0, R0, R5   # 0x36f4
        MOV_P            R2, 1, R13, R0, R0   # 0x36f8
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x36fc
        MOV_P            R2, 2, R13, R0, R0   # 0x3700
        C_XOR            R3, R6   # 0x3704
        MOVI48           R4, 2147483648   # 0x3706
        C_AND            R3, R4   # 0x370c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x370e
        MOV_P            R2, 2, R5, R0, R0   # 0x3712
        SETP_EQ_NP       P2, R0, R1, R5   # 0x3716
        MOV_P            R2, 2, R5, R0, R0   # 0x371a
        OR               R6, R2, R3, R0   # 0x371e
        SEL              R2, 1, R10, R6, R0   # 0x3722
        MOV_P            R6, 2, R2, R0, R0   # 0x3726
        OR               R2, R1, R0, R0   # 0x372a
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x372e
        ST_PRED_LOCAL    2, 224   # 0x3732
        SETP_LT_U_NP     P2, R0, R5, R0   # 0x3736
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x373a
        MOV_P            R6, 1, R10, R0, R0   # 0x373e
        MOV_P            R6, 2, R10, R0, R0   # 0x3742
        LD_PRED_LOCAL    2, 224   # 0x3746
        MOV_P            R6, 1, R10, R0, R0   # 0x374a
        MOVI             R12, 0   # 0x374e
        LD_LOCAL         R2, 80   # 0x3752
        LD_LOCAL         R7, 100   # 0x3756
        LD_LOCAL         R8, 104   # 0x375a
        BRA              L3a4c   # 0x375e
L3762:  MOVI48           R0, 953267991   # 0x3762
        FFMA_F0          R1, R3, R0, R8   # 0x3768
        ST_LOCAL         R1, 24   # 0x376c
        LD_LOCAL         R1, 56   # 0x3770
        FFMA_ACC_F0      R1, R7, R0   # 0x3774
        ST_LOCAL         R1, 28   # 0x3776
        LD_LOCAL         R1, 52   # 0x377a
        LD_LOCAL         R2, 36   # 0x377e
        FFMA_F0          R0, R2, R0, R1   # 0x3782
        ST_LOCAL         R0, 32   # 0x3786
        MOVI             R9, 4   # 0x378a
        LD_LOCAL         R3, 128   # 0x378e
        LD_LOCAL         R4, 132   # 0x3792
        LD_LOCAL         R5, 136   # 0x3796
        MOVI48           R14, 8388608   # 0x379a
        LD_LOCAL         R1, 44   # 0x37a0
        LD_LOCAL         R11, 72   # 0x37a4
        MOVI48           R10, 2147483647   # 0x37a8
        LD_LOCAL         R2, 80   # 0x37ae
        LD_LOCAL         R7, 100   # 0x37b2
        LD_LOCAL         R8, 104   # 0x37b6
        BRA              L3a9a   # 0x37ba
L37be:  MOVI48           R1, 3100751639   # 0x37be
        LD_LOCAL         R5, 48   # 0x37c4
        LD_LOCAL         R7, 64   # 0x37c8
        FFMA_ACC_F0      R5, R7, R1   # 0x37cc
        ST_LOCAL         R5, 24   # 0x37ce
        LD_LOCAL         R5, 56   # 0x37d2
        LD_LOCAL         R7, 60   # 0x37d6
        FFMA_ACC_F0      R5, R7, R1   # 0x37da
        ST_LOCAL         R5, 28   # 0x37dc
        LD_LOCAL         R5, 52   # 0x37e0
        LD_LOCAL         R7, 36   # 0x37e4
        FFMA_F0          R1, R7, R1, R5   # 0x37e8
        ST_LOCAL         R1, 32   # 0x37ec
        FSUB             R0, R9, R6, R0   # 0x37f0
        ST_LOCAL         R0, 16   # 0x37f4
        FABS_F0          R6, R0, R0, R0   # 0x37f8
        MOVI48           R5, 1266679808   # 0x37fc
        C_FMUL           R6, R5   # 0x3802
        AND              R1, R0, R10, R0   # 0x3804
        MOVI48           R0, 8388608   # 0x3808
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x380e
        MOVI48           R2, 8388608   # 0x3812
        ST_PRED_LOCAL    2, 224   # 0x3818
        SEL              R8, 1, R6, R1, R0   # 0x381c
        MOVI48           R0, 8388607   # 0x3820
        AND              R6, R8, R0, R0   # 0x3826
        OR               R11, R6, R9, R0   # 0x382a
        RCP_F32          R6, R11, R0, R0   # 0x382e
        FNEG_F0          R7, R11, R0, R0   # 0x3832
        MOVI48           R13, 1065353216   # 0x3836
        FFMA_F0          R9, R7, R6, R13   # 0x383c
        FFMA_F0          R9, R6, R9, R6   # 0x3840
        FSUB             R6, R13, R3, R0   # 0x3844
        MOVI48           R14, 8388607   # 0x3848
        MOVI48           R0, 2147483647   # 0x384e
        FABS_F0          R10, R6, R0, R0   # 0x3854
        C_FMUL           R10, R5   # 0x3858
        FFMA_F0          R3, R7, R9, R13   # 0x385a
        FFMA_F0          R12, R9, R3, R9   # 0x385e
        AND              R3, R6, R0, R0   # 0x3862
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3866
        ST_PRED_LOCAL    2, 228   # 0x386a
        SEL              R10, 1, R10, R3, R0   # 0x386e
        AND              R9, R10, R14, R0   # 0x3872
        C_OR             R9, R13   # 0x3876
        MOVI48           R0, 1056964608   # 0x3878
        FMUL             R13, R9, R12, R0   # 0x387e
        FFMA_F0          R14, R7, R13, R9   # 0x3882
        FFMA_F0          R12, R14, R12, R13   # 0x3886
        ADDI             R13, R12, -1   # 0x388a
        FSUB             R14, R12, R13, R0   # 0x388e
        C_FMUL           R14, R0   # 0x3892
        MOVI48           R2, 1056964608   # 0x3894
        FFMA_F0          R0, R7, R12, R9   # 0x389a
        FFMA_F0          R11, R11, R14, R0   # 0x389e
        ANDI             R14, R12, 1   # 0x38a2
        SETP_NE_NPI      P1, R0, R14, 0   # 0x38a6
        SEL              R14, 1, R13, R12, R0   # 0x38aa
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x38ae
        SEL              R5, 2, R14, R12, R0   # 0x38b2
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x38b6
        MOV_P            R5, 2, R13, R0, R0   # 0x38ba
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x38be
        SEL              R5, 2, R5, R12, R0   # 0x38c2
        ADDI             R11, R12, 1   # 0x38c6
        FSUB             R12, R11, R12, R0   # 0x38ca
        C_FMUL           R12, R2   # 0x38ce
        SEL              R13, 1, R11, R5, R0   # 0x38d0
        FFMA_F0          R12, R7, R12, R0   # 0x38d4
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x38d8
        SEL              R13, 1, R13, R5, R0   # 0x38dc
        MOVI             R14, 0   # 0x38e0
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x38e4
        MOV_P            R13, 1, R11, R0, R0   # 0x38e8
        SETP_LT_F_NP     P1, R0, R14, R0   # 0x38ec
        MOV_P            R5, 1, R13, R0, R0   # 0x38f0
        SHRI             R0, R8, 23   # 0x38f4
        MOVI             R11, 24   # 0x38f8
        LD_PRED_LOCAL    2, 224   # 0x38fc
        SEL              R8, 1, R11, R14, R0   # 0x3900
        SUB              R0, R8, R0, R0   # 0x3904
        SHRI             R8, R10, 23   # 0x3908
        LD_PRED_LOCAL    2, 228   # 0x390c
        SEL              R10, 1, R11, R14, R0   # 0x3910
        C_SUB            R8, R10   # 0x3914
        C_ADD            R0, R8   # 0x3916
        SHRI             R8, R5, 23   # 0x3918
        C_ADD            R0, R8   # 0x391c
        MOVI             R12, 1   # 0x391e
        SUB              R8, R12, R0, R0   # 0x3922
        SETP_LT_NP       P1, R0, R11, R8   # 0x3926
        ST_PRED_LOCAL    2, 224   # 0x392a
        MOV_P            R8, 1, R11, R0, R0   # 0x392e
        FFMA_ACC_F0      R9, R7, R5   # 0x3932
        MOVI48           R7, 8388607   # 0x3934
        C_AND            R5, R7   # 0x393a
        ADDI             R7, R8, -1   # 0x393c
        SHL              R7, R12, R7, R0   # 0x3940
        SHL              R10, R12, R8, R0   # 0x3944
        ADDI             R10, R10, -1   # 0x3948
        MOVI48           R2, 8388608   # 0x394c
        OR               R11, R5, R2, R0   # 0x3952
        C_AND            R10, R11   # 0x3956
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x3958
        ST_PRED_LOCAL    2, 228   # 0x395c
        SETP_EQ_NP       P1, R0, R10, R7   # 0x3960
        ST_PRED_LOCAL    2, 232   # 0x3964
        MOVI48           R10, 2147483647   # 0x3968
        SHR              R7, R11, R8, R0   # 0x396e
        ANDI             R8, R7, 1   # 0x3972
        SETP_NE_NPI      P1, R0, R8, 0   # 0x3976
        ST_PRED_LOCAL    2, 236   # 0x397a
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x397e
        ST_PRED_LOCAL    2, 240   # 0x3982
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x3986
        LD_PRED_LOCAL    4, 232   # 0x398a
        PAND             P1, 1, 2   # 0x398e
        LD_PRED_LOCAL    4, 236   # 0x3990
        POR              P1, 2, 1   # 0x3994
        LD_PRED_LOCAL    4, 228   # 0x3996
        PAND             P1, 2, 1   # 0x399a
        ADDI             R0, R0, -127   # 0x399c
        SHLI             R8, R0, 23   # 0x39a0
        C_OR             R5, R8   # 0x39a4
        LD_PRED_LOCAL    4, 224   # 0x39a6
        POR              P1, 2, 1   # 0x39aa
        MOVI48           R2, 1065353216   # 0x39ac
        C_ADD            R5, R2   # 0x39b2
        ADDI_P           R7, 1, R7, 1   # 0x39b4
        LD_PRED_LOCAL    2, 224   # 0x39b8
        MOV_P            R7, 1, R14, R0, R0   # 0x39bc
        MOVI48           R2, 4294967169   # 0x39c0
        SETP_LT_NP       P1, R0, R2, R0   # 0x39c6
        MOV_P            R7, 1, R5, R0, R0   # 0x39ca
        MOVI             R2, 127   # 0x39ce
        SETP_LT_NP       P1, R0, R2, R0   # 0x39d2
        MOVI48           R8, 2139095040   # 0x39d6
        MOV_P            R7, 1, R8, R0, R0   # 0x39dc
        SETP_EQ_NP       P1, R0, R1, R8   # 0x39e0
        MOV_P            R7, 1, R14, R0, R0   # 0x39e4
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x39e8
        MOV_P            R7, 2, R14, R0, R0   # 0x39ec
        LD_LOCAL         R0, 16   # 0x39f0
        C_XOR            R0, R6   # 0x39f4
        MOVI48           R2, 2147483648   # 0x39f6
        C_AND            R0, R2   # 0x39fc
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x39fe
        MOV_P            R7, 2, R8, R0, R0   # 0x3a02
        SETP_EQ_NP       P2, R0, R3, R8   # 0x3a06
        MOV_P            R7, 2, R8, R0, R0   # 0x3a0a
        OR               R6, R7, R0, R0   # 0x3a0e
        SEL              R0, 1, R10, R6, R0   # 0x3a12
        MOV_P            R6, 2, R0, R0, R0   # 0x3a16
        OR               R0, R3, R1, R0   # 0x3a1a
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x3a1e
        ST_PRED_LOCAL    2, 224   # 0x3a22
        SETP_LT_U_NP     P2, R0, R8, R1   # 0x3a26
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x3a2a
        MOV_P            R6, 1, R10, R0, R0   # 0x3a2e
        MOV_P            R6, 2, R10, R0, R0   # 0x3a32
        LD_PRED_LOCAL    2, 224   # 0x3a36
        MOV_P            R6, 1, R10, R0, R0   # 0x3a3a
        LD_LOCAL         R8, 40   # 0x3a3e
        LD_LOCAL         R7, 20   # 0x3a42
        C_MOV            R2, R4   # 0x3a46
        MOVI             R12, 0   # 0x3a48
L3a4c:  LD_LOCAL         R0, 160   # 0x3a4c
        C_FMUL           R0, R6   # 0x3a50
        ST_LOCAL         R0, 160   # 0x3a52
        LD_LOCAL         R0, 156   # 0x3a56
        C_FMUL           R0, R6   # 0x3a5a
        ST_LOCAL         R0, 156   # 0x3a5c
        LD_LOCAL         R0, 152   # 0x3a60
        C_FMUL           R0, R6   # 0x3a64
        ST_LOCAL         R0, 152   # 0x3a66
        MOVI             R9, 0   # 0x3a6a
        MOVI48           R13, 1266679808   # 0x3a6e
        MOVI48           R14, 8388608   # 0x3a74
        LD_LOCAL         R3, 128   # 0x3a7a
        LD_LOCAL         R4, 132   # 0x3a7e
        LD_LOCAL         R5, 136   # 0x3a82
        LD_LOCAL         R0, 92   # 0x3a86
        LD_LOCAL         R0, 96   # 0x3a8a
        LD_LOCAL         R0, 88   # 0x3a8e
        LD_LOCAL         R1, 44   # 0x3a92
        LD_LOCAL         R11, 72   # 0x3a96
L3a9a:  LD_LOCAL         R0, 76   # 0x3a9a
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3a9e
        BRA_PRED         1, L3aaa   # 0x3aa2
        MOVI             R9, 0   # 0x3aa6
L3aaa:  ST_LOCAL         R8, 16   # 0x3aaa
        ST_LOCAL         R7, 40   # 0x3aae
        C_MOV            R7, R2   # 0x3ab2
L3ab4:  LD_LOCAL         R0, 12   # 0x3ab4
        LD_LOCAL         R8, 96   # 0x3ab8
        LD_LOCAL         R2, 92   # 0x3abc
L3ac0:  LD_LOCAL         R6, 88   # 0x3ac0
        ST_LOCAL         R6, 88   # 0x3ac4
        ST_LOCAL         R8, 96   # 0x3ac8
        ST_LOCAL         R2, 92   # 0x3acc
        C_FADD           R5, R11   # 0x3ad0
        C_FADD           R4, R0   # 0x3ad2
        C_FADD           R3, R1   # 0x3ad4
        ORI              R0, R9, 4   # 0x3ad6
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x3ada
        BRA_PRED         5, L3af4   # 0x3ade
        LD_LOCAL         R0, 120   # 0x3ae2
        C_ADDI           R0, 1   # 0x3ae6
        ST_LOCAL         R0, 120   # 0x3ae8
        SETP_NE_NPI      P1, R0, R0, 8   # 0x3aec
        BRA_PRED         1, L092e   # 0x3af0
L3af4:  MOVI             R0, 2   # 0x3af4
        LD_GLOBAL        R0, R0, 36   # 0x3af8
        MOVI             R1, 12   # 0x3afc
        LD_LOCAL         R2, 180   # 0x3b00
        MAD_ACC          R0, R2, R1   # 0x3b04
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3b06
        C_FADD           R5, R1   # 0x3b0a
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x3b0c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3b10
        C_FADD           R4, R1   # 0x3b14
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x3b16
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3b1a
        C_FADD           R3, R1   # 0x3b1e
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x3b20
        LD_LOCAL         R7, 176   # 0x3b24
        LD_LOCAL         R0, 200   # 0x3b28
        C_ADD            R7, R0   # 0x3b2c
        LD_LOCAL         R0, 192   # 0x3b2e
        SETP_LT_NP       P1, R0, R7, R0   # 0x3b32
        LD_LOCAL         R4, 188   # 0x3b36
        MOVI             R8, 1   # 0x3b3a
        BRA_PRED         1, L00f0   # 0x3b3e
L3b42:  LD_LOCAL         R0, 220   # 0x3b42
        SETP_LT_NPI      P1, R0, R0, 2   # 0x3b46
        BRA_PRED         1, L7652   # 0x3b4a
        LD_LOCAL         R2, 224   # 0x3b4e
        SRAI             R0, R2, 5   # 0x3b52
        ST_LOCAL         R0, 216   # 0x3b56
        LD_LOCAL         R0, 196   # 0x3b5a
        C_SRAI           R0, 5   # 0x3b5e
        ST_LOCAL         R0, 196   # 0x3b60
        LD_LOCAL         R1, 212   # 0x3b64
        SRAI             R0, R1, 31   # 0x3b68
        SHRI             R0, R0, 30   # 0x3b6c
        C_ADD            R0, R1   # 0x3b70
        CVT_F32_S32      R1, R1, R0, R0   # 0x3b72
        ST_LOCAL         R1, 168   # 0x3b76
        SRAI             R1, R4, 31   # 0x3b7a
        SHRI             R1, R1, 29   # 0x3b7e
        ADD              R3, R4, R1, R0   # 0x3b82
        CVT_F32_S32      R1, R4, R0, R0   # 0x3b86
        ST_LOCAL         R1, 172   # 0x3b8a
        ANDI             R1, R2, 7   # 0x3b8e
        ST_LOCAL         R1, 204   # 0x3b92
        SHRI             R1, R2, 3   # 0x3b96
        C_ANDI           R1, 3   # 0x3b9a
        ST_LOCAL         R1, 208   # 0x3b9c
        C_SRAI           R3, 3   # 0x3ba0
        C_SRAI           R0, 2   # 0x3ba2
        ST_LOCAL         R3, 200   # 0x3ba4
        C_MUL_LO         R0, R3   # 0x3ba8
        ST_LOCAL         R0, 184   # 0x3baa
        MOVI48           R13, 1266679808   # 0x3bae
        MOVI48           R11, 2147483647   # 0x3bb4
        MOVI48           R14, 8388607   # 0x3bba
        MOVI48           R8, 1065353216   # 0x3bc0
        MOVI48           R10, 864026624   # 0x3bc6
        MOVI             R0, 1   # 0x3bcc
        ST_LOCAL         R0, 212   # 0x3bd0
        LD_LOCAL         R2, 84   # 0x3bd4
L3bd8:  ST_LOCAL         R2, 84   # 0x3bd8
        LD_LOCAL         R0, 216   # 0x3bdc
        LD_LOCAL         R1, 184   # 0x3be0
        SETP_LE_NP       P1, R0, R1, R0   # 0x3be4
        MOVI             R0, 0   # 0x3be8
        ST_LOCAL         R0, 44   # 0x3bec
        BRA_PRED         1, L762e   # 0x3bf0
        MOVI             R0, 6271   # 0x3bf4
        LD_LOCAL         R1, 212   # 0x3bf8
        C_MUL_LO         R0, R1   # 0x3bfc
        C_ADDI           R0, 1   # 0x3bfe
        ST_LOCAL         R0, 192   # 0x3c00
        LD_LOCAL         R7, 216   # 0x3c04
        MOVI             R0, 0   # 0x3c08
        ST_LOCAL         R0, 44   # 0x3c0c
L3c10:  LD_LOCAL         R5, 200   # 0x3c10
        SRAI             R0, R5, 31   # 0x3c14
        XOR              R1, R5, R0, R0   # 0x3c18
        SUB              R0, R1, R0, R0   # 0x3c1c
        SRAI             R1, R7, 31   # 0x3c20
        XOR              R2, R7, R1, R0   # 0x3c24
        C_SUB            R2, R1   # 0x3c28
        RCP_U32          R1, R0, R0, R0   # 0x3c2a
        MUL_LO           R3, R1, R0, R0   # 0x3c2e
        C_NEG            R3, R3   # 0x3c32
        MUL_HI_U         R3, R1, R3, R0   # 0x3c34
        C_ADD            R1, R3   # 0x3c38
        MUL_HI_U         R1, R2, R1, R0   # 0x3c3a
        MUL_LO           R3, R1, R0, R0   # 0x3c3e
        C_SUB            R2, R3   # 0x3c42
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x3c44
        ADDI             R3, R1, 1   # 0x3c48
        MOV_P            R1, 1, R3, R0, R0   # 0x3c4c
        SUB              R3, R2, R0, R0   # 0x3c50
        MOV_P            R2, 1, R3, R0, R0   # 0x3c54
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x3c58
        ADDI             R0, R1, 1   # 0x3c5c
        MOV_P            R1, 1, R0, R0, R0   # 0x3c60
        XOR              R0, R7, R5, R0   # 0x3c64
        SETP_LT_NPI      P1, R0, R0, 0   # 0x3c68
        C_NEG            R0, R1   # 0x3c6c
        MOV_P            R1, 1, R0, R0, R0   # 0x3c6e
        LD_LOCAL         R2, 168   # 0x3c72
        FABS_F0          R0, R2, R0, R0   # 0x3c76
        C_FMUL           R0, R13   # 0x3c7a
        AND              R3, R2, R11, R0   # 0x3c7c
        ST_LOCAL         R3, 12   # 0x3c80
        MOVI48           R2, 8388608   # 0x3c84
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3c8a
        ST_PRED_LOCAL    2, 224   # 0x3c8e
        SEL              R0, 1, R0, R3, R0   # 0x3c92
        ST_LOCAL         R0, 32   # 0x3c96
        C_AND            R0, R14   # 0x3c9a
        OR               R14, R0, R8, R0   # 0x3c9c
        RCP_F32          R0, R14, R0, R0   # 0x3ca0
        FNEG_F0          R6, R14, R0, R0   # 0x3ca4
        MOVI48           R3, 1065353216   # 0x3ca8
        FFMA_F0          R2, R6, R0, R3   # 0x3cae
        FFMA_ACC_F0      R0, R0, R2   # 0x3cb2
        FFMA_F0          R2, R6, R0, R3   # 0x3cb4
        FFMA_ACC_F0      R0, R0, R2   # 0x3cb8
        SHLI             R2, R1, 2   # 0x3cba
        LD_LOCAL         R3, 208   # 0x3cbe
        C_OR             R2, R3   # 0x3cc2
        C_MUL_LO         R1, R5   # 0x3cc4
        ST_LOCAL         R7, 176   # 0x3cc6
        SUB              R1, R7, R1, R0   # 0x3cca
        C_SHLI           R1, 3   # 0x3cce
        LD_LOCAL         R3, 204   # 0x3cd0
        C_OR             R3, R1   # 0x3cd4
        MADLO            R5, R2, R4, R3   # 0x3cd6
        MOVI             R1, 9781   # 0x3cda
        LD_LOCAL         R4, 192   # 0x3cde
        ST_LOCAL         R5, 180   # 0x3ce2
        MADLO            R1, R5, R1, R4   # 0x3ce6
        SHRI             R4, R1, 16   # 0x3cea
        C_XOR            R1, R4   # 0x3cee
        XORI             R1, R1, 61   # 0x3cf0
        MULI             R1, R1, 9   # 0x3cf4
        SHRI             R4, R1, 4   # 0x3cf8
        C_XOR            R1, R4   # 0x3cfc
        MOVI48           R4, 668265261   # 0x3cfe
        C_MUL_LO         R1, R4   # 0x3d04
        SHRI             R4, R1, 15   # 0x3d06
        C_XOR            R1, R4   # 0x3d0a
        MOVI             R5, 1   # 0x3d0c
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x3d10
        SEL              R1, 1, R1, R5, R0   # 0x3d14
        SHLI             R4, R1, 13   # 0x3d18
        C_XOR            R1, R4   # 0x3d1c
        SHRI             R4, R1, 17   # 0x3d1e
        C_XOR            R1, R4   # 0x3d22
        SHLI             R4, R1, 5   # 0x3d24
        XOR              R9, R4, R1, R0   # 0x3d28
        SHLI             R1, R9, 13   # 0x3d2c
        C_XOR            R1, R9   # 0x3d30
        SHRI             R4, R1, 17   # 0x3d32
        C_XOR            R1, R4   # 0x3d36
        SHLI             R4, R1, 5   # 0x3d38
        C_XOR            R4, R1   # 0x3d3c
        CVT_F32_S32      R1, R2, R0, R0   # 0x3d3e
        ST_LOCAL         R4, 164   # 0x3d42
        SHRI             R2, R4, 8   # 0x3d46
        CVT_F32_U32      R7, R2, R0, R0   # 0x3d4a
        C_FMUL           R7, R10   # 0x3d4e
        C_FADD           R7, R1   # 0x3d50
        FABS_F0          R1, R7, R0, R0   # 0x3d52
        C_FMUL           R1, R13   # 0x3d56
        AND              R5, R7, R11, R0   # 0x3d58
        ST_LOCAL         R5, 20   # 0x3d5c
        MOVI48           R4, 8388608   # 0x3d60
        SETP_LT_U_NP     P1, R0, R5, R4   # 0x3d66
        ST_PRED_LOCAL    2, 236   # 0x3d6a
        SEL              R2, 1, R1, R5, R0   # 0x3d6e
        ST_LOCAL         R2, 48   # 0x3d72
        MOVI48           R1, 8388607   # 0x3d76
        C_AND            R1, R2   # 0x3d7c
        OR               R12, R1, R8, R0   # 0x3d7e
        FMUL             R1, R12, R0, R0   # 0x3d82
        FFMA_F0          R2, R6, R1, R12   # 0x3d86
        FFMA_F0          R5, R2, R0, R1   # 0x3d8a
        LD_LOCAL         R1, 172   # 0x3d8e
        FABS_F0          R0, R1, R0, R0   # 0x3d92
        C_FMUL           R0, R13   # 0x3d96
        C_AND            R1, R11   # 0x3d98
        ST_LOCAL         R1, 16   # 0x3d9a
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x3d9e
        ST_PRED_LOCAL    2, 228   # 0x3da2
        SEL              R1, 1, R0, R1, R0   # 0x3da6
        ST_LOCAL         R1, 36   # 0x3daa
        MOVI48           R0, 8388607   # 0x3dae
        C_AND            R0, R1   # 0x3db4
        OR               R2, R0, R8, R0   # 0x3db6
        RCP_F32          R0, R2, R0, R0   # 0x3dba
        FNEG_F0          R8, R2, R0, R0   # 0x3dbe
        MOVI48           R1, 1065353216   # 0x3dc2
        FFMA_F0          R4, R8, R0, R1   # 0x3dc8
        FFMA_ACC_F0      R0, R0, R4   # 0x3dcc
        FFMA_F0          R4, R8, R0, R1   # 0x3dce
        FFMA_ACC_F0      R0, R0, R4   # 0x3dd2
        C_SHRI           R9, 8   # 0x3dd4
        CVT_F32_U32      R4, R9, R0, R0   # 0x3dd6
        C_FMUL           R4, R10   # 0x3dda
        CVT_F32_S32      R1, R3, R0, R0   # 0x3ddc
        C_FADD           R1, R4   # 0x3de0
        ST_LOCAL         R1, 28   # 0x3de2
        FABS_F0          R3, R1, R0, R0   # 0x3de6
        C_FMUL           R3, R13   # 0x3dea
        C_AND            R1, R11   # 0x3dec
        ST_LOCAL         R1, 24   # 0x3dee
        MOVI48           R4, 8388608   # 0x3df2
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x3df8
        ST_PRED_LOCAL    2, 232   # 0x3dfc
        SEL              R3, 1, R3, R1, R0   # 0x3e00
        ST_LOCAL         R3, 40   # 0x3e04
        MOVI48           R1, 8388607   # 0x3e08
        C_AND            R3, R1   # 0x3e0e
        MOVI48           R1, 1065353216   # 0x3e10
        OR               R10, R3, R1, R0   # 0x3e16
        FMUL             R3, R10, R0, R0   # 0x3e1a
        FFMA_F0          R4, R8, R3, R10   # 0x3e1e
        FFMA_F0          R0, R4, R0, R3   # 0x3e22
        ADDI             R3, R5, -1   # 0x3e26
        FSUB             R1, R5, R3, R0   # 0x3e2a
        MOVI48           R9, 1056964608   # 0x3e2e
        C_FMUL           R1, R9   # 0x3e34
        FFMA_F0          R4, R6, R5, R12   # 0x3e36
        FFMA_F0          R1, R14, R1, R4   # 0x3e3a
        ANDI             R14, R5, 1   # 0x3e3e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3e42
        ST_PRED_LOCAL    2, 240   # 0x3e46
        SEL              R14, 1, R3, R5, R0   # 0x3e4a
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3e4e
        SEL              R13, 1, R14, R5, R0   # 0x3e52
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x3e56
        MOV_P            R13, 1, R3, R0, R0   # 0x3e5a
        ADDI             R1, R0, -1   # 0x3e5e
        FSUB             R14, R0, R1, R0   # 0x3e62
        C_FMUL           R14, R9   # 0x3e66
        FFMA_F0          R3, R8, R0, R10   # 0x3e68
        FFMA_F0          R2, R2, R14, R3   # 0x3e6c
        ANDI             R14, R0, 1   # 0x3e70
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3e74
        SEL              R14, 1, R1, R0, R0   # 0x3e78
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3e7c
        SEL              R11, 2, R14, R0, R0   # 0x3e80
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3e84
        MOV_P            R11, 2, R1, R0, R0   # 0x3e88
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3e8c
        SEL              R2, 2, R13, R5, R0   # 0x3e90
        ADDI             R1, R5, 1   # 0x3e94
        FSUB             R5, R1, R5, R0   # 0x3e98
        LD_PRED_LOCAL    4, 236   # 0x3e9c
        SEL              R13, 2, R1, R2, R0   # 0x3ea0
        C_FMUL           R5, R9   # 0x3ea4
        FFMA_F0          R5, R6, R5, R4   # 0x3ea6
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x3eaa
        SEL              R13, 2, R13, R2, R0   # 0x3eae
        MOVI             R14, 0   # 0x3eb2
        SETP_LT_F_NP     P2, R0, R14, R5   # 0x3eb6
        MOV_P            R13, 2, R1, R0, R0   # 0x3eba
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x3ebe
        SEL              R14, 2, R11, R0, R0   # 0x3ec2
        ADDI             R1, R0, 1   # 0x3ec6
        FSUB             R0, R1, R0, R0   # 0x3eca
        SEL              R5, 1, R1, R14, R0   # 0x3ece
        C_FMUL           R0, R9   # 0x3ed2
        FFMA_F0          R0, R8, R0, R3   # 0x3ed4
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x3ed8
        SEL              R5, 1, R5, R14, R0   # 0x3edc
        MOVI             R11, 0   # 0x3ee0
        SETP_LT_F_NP     P1, R0, R11, R0   # 0x3ee4
        MOV_P            R5, 1, R1, R0, R0   # 0x3ee8
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x3eec
        MOV_P            R2, 1, R13, R0, R0   # 0x3ef0
        MOVI48           R13, 1266679808   # 0x3ef4
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x3efa
        MOV_P            R14, 1, R5, R0, R0   # 0x3efe
        LD_LOCAL         R0, 32   # 0x3f02
        SHRI             R0, R0, 23   # 0x3f06
        MOVI             R5, 24   # 0x3f0a
        LD_PRED_LOCAL    2, 224   # 0x3f0e
        SEL              R1, 1, R5, R11, R0   # 0x3f12
        SUB              R0, R1, R0, R0   # 0x3f16
        LD_LOCAL         R1, 48   # 0x3f1a
        SHRI             R1, R1, 23   # 0x3f1e
        LD_PRED_LOCAL    2, 236   # 0x3f22
        SEL              R3, 1, R5, R11, R0   # 0x3f26
        MOVI             R9, 0   # 0x3f2a
        C_SUB            R1, R3   # 0x3f2e
        C_ADD            R0, R1   # 0x3f30
        SHRI             R1, R2, 23   # 0x3f32
        C_ADD            R0, R1   # 0x3f36
        FFMA_F0          R1, R6, R2, R12   # 0x3f38
        MOVI             R6, 1   # 0x3f3c
        SUB              R3, R6, R0, R0   # 0x3f40
        SETP_LT_NP       P1, R0, R5, R3   # 0x3f44
        ST_PRED_LOCAL    2, 224   # 0x3f48
        MOV_P            R3, 1, R5, R0, R0   # 0x3f4c
        ADDI             R4, R3, -1   # 0x3f50
        SHL              R4, R6, R4, R0   # 0x3f54
        SHL              R5, R6, R3, R0   # 0x3f58
        ADDI             R5, R5, -1   # 0x3f5c
        MOVI48           R6, 8388607   # 0x3f60
        C_AND            R2, R6   # 0x3f66
        MOVI48           R6, 8388608   # 0x3f68
        C_OR             R6, R2   # 0x3f6e
        C_AND            R5, R6   # 0x3f70
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x3f72
        ST_PRED_LOCAL    2, 236   # 0x3f76
        MOVI48           R11, 2147483647   # 0x3f7a
        SETP_EQ_NP       P1, R0, R5, R4   # 0x3f80
        ST_PRED_LOCAL    2, 240   # 0x3f84
        C_SHR            R6, R3   # 0x3f88
        ANDI             R3, R6, 1   # 0x3f8a
        SETP_NE_NPI      P1, R0, R3, 0   # 0x3f8e
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x3f92
        PAND             P1, 2, 1   # 0x3f96
        SETP_LT_F_NP     P2, R0, R9, R1   # 0x3f98
        POR              P1, 2, 1   # 0x3f9c
        LD_PRED_LOCAL    4, 236   # 0x3f9e
        PAND             P1, 2, 1   # 0x3fa2
        ADDI             R12, R0, -127   # 0x3fa4
        SHLI             R0, R12, 23   # 0x3fa8
        C_OR             R0, R2   # 0x3fac
        LD_PRED_LOCAL    4, 232   # 0x3fae
        POR              P1, 2, 1   # 0x3fb2
        ADDI_P           R6, 1, R6, 1   # 0x3fb4
        LD_PRED_LOCAL    2, 224   # 0x3fb8
        MOV_P            R6, 1, R9, R0, R0   # 0x3fbc
        MOVI48           R1, 1065353216   # 0x3fc0
        C_ADD            R0, R1   # 0x3fc6
        MOVI48           R1, 4294967169   # 0x3fc8
        SETP_LT_NP       P1, R0, R1, R12   # 0x3fce
        MOV_P            R6, 1, R0, R0, R0   # 0x3fd2
        LD_LOCAL         R0, 36   # 0x3fd6
        SHRI             R0, R0, 23   # 0x3fda
        MOVI             R4, 24   # 0x3fde
        LD_PRED_LOCAL    2, 228   # 0x3fe2
        SEL              R1, 1, R4, R9, R0   # 0x3fe6
        SUB              R0, R1, R0, R0   # 0x3fea
        LD_LOCAL         R1, 40   # 0x3fee
        SHRI             R1, R1, 23   # 0x3ff2
        LD_PRED_LOCAL    2, 232   # 0x3ff6
        SEL              R2, 1, R4, R9, R0   # 0x3ffa
        C_SUB            R1, R2   # 0x3ffe
        C_ADD            R0, R1   # 0x4000
        SHRI             R1, R14, 23   # 0x4002
        C_ADD            R1, R0   # 0x4006
        FFMA_F0          R2, R8, R14, R10   # 0x4008
        MOVI             R5, 1   # 0x400c
        SUB              R0, R5, R1, R0   # 0x4010
        SETP_LT_NP       P1, R0, R4, R0   # 0x4014
        ST_PRED_LOCAL    2, 224   # 0x4018
        MOV_P            R0, 1, R4, R0, R0   # 0x401c
        ADDI             R3, R0, -1   # 0x4020
        SHL              R3, R5, R3, R0   # 0x4024
        SHL              R4, R5, R0, R0   # 0x4028
        ADDI             R4, R4, -1   # 0x402c
        MOVI48           R5, 8388607   # 0x4030
        C_AND            R5, R14   # 0x4036
        MOVI48           R14, 8388607   # 0x4038
        MOVI48           R8, 8388608   # 0x403e
        C_OR             R8, R5   # 0x4044
        C_AND            R4, R8   # 0x4046
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x4048
        ST_PRED_LOCAL    2, 228   # 0x404c
        SETP_EQ_NP       P1, R0, R4, R3   # 0x4050
        ST_PRED_LOCAL    2, 232   # 0x4054
        SHR              R0, R8, R0, R0   # 0x4058
        ANDI             R3, R0, 1   # 0x405c
        SETP_NE_NPI      P1, R0, R3, 0   # 0x4060
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4064
        PAND             P1, 2, 1   # 0x4068
        SETP_LT_F_NP     P2, R0, R9, R2   # 0x406a
        POR              P1, 2, 1   # 0x406e
        LD_PRED_LOCAL    4, 228   # 0x4070
        PAND             P1, 2, 1   # 0x4074
        ADDI             R1, R1, -127   # 0x4076
        SHLI             R2, R1, 23   # 0x407a
        C_OR             R2, R5   # 0x407e
        LD_PRED_LOCAL    4, 224   # 0x4080
        POR              P1, 2, 1   # 0x4084
        ADDI_P           R0, 1, R0, 1   # 0x4086
        LD_PRED_LOCAL    2, 224   # 0x408a
        MOV_P            R0, 1, R9, R0, R0   # 0x408e
        MOVI48           R3, 1065353216   # 0x4092
        C_ADD            R2, R3   # 0x4098
        MOVI48           R3, 4294967169   # 0x409a
        SETP_LT_NP       P1, R0, R3, R1   # 0x40a0
        MOV_P            R0, 1, R2, R0, R0   # 0x40a4
        LD_LOCAL         R2, 168   # 0x40a8
        C_XOR            R2, R7   # 0x40ac
        MOVI             R3, 127   # 0x40ae
        SETP_LT_NP       P1, R0, R3, R12   # 0x40b2
        MOVI             R7, 127   # 0x40b6
        MOVI48           R12, 2139095040   # 0x40ba
        MOV_P            R6, 1, R12, R0, R0   # 0x40c0
        LD_LOCAL         R5, 12   # 0x40c4
        SETP_EQ_NP       P1, R0, R5, R12   # 0x40c8
        MOV_P            R6, 1, R9, R0, R0   # 0x40cc
        LD_LOCAL         R4, 20   # 0x40d0
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x40d4
        MOV_P            R6, 2, R9, R0, R0   # 0x40d8
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x40dc
        MOV_P            R6, 2, R12, R0, R0   # 0x40e0
        MOVI48           R3, 2147483648   # 0x40e4
        C_AND            R2, R3   # 0x40ea
        MOVI48           R8, 2147483648   # 0x40ec
        SETP_EQ_NP       P2, R0, R4, R12   # 0x40f2
        C_MOV            R3, R4   # 0x40f6
        MOV_P            R6, 2, R12, R0, R0   # 0x40f8
        OR               R4, R6, R2, R0   # 0x40fc
        SEL              R2, 1, R11, R4, R0   # 0x4100
        MOV_P            R4, 2, R2, R0, R0   # 0x4104
        LD_LOCAL         R2, 172   # 0x4108
        LD_LOCAL         R6, 28   # 0x410c
        C_XOR            R2, R6   # 0x4110
        SETP_LT_NP       P1, R0, R7, R1   # 0x4112
        MOV_P            R0, 1, R12, R0, R0   # 0x4116
        LD_LOCAL         R6, 16   # 0x411a
        SETP_EQ_NP       P1, R0, R6, R12   # 0x411e
        MOV_P            R0, 1, R9, R0, R0   # 0x4122
        LD_LOCAL         R7, 24   # 0x4126
        SETP_EQ_NPI      P2, R0, R7, 0   # 0x412a
        MOV_P            R0, 2, R9, R0, R0   # 0x412e
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x4132
        MOV_P            R0, 2, R12, R0, R0   # 0x4136
        AND              R1, R2, R8, R0   # 0x413a
        SETP_EQ_NP       P2, R0, R7, R12   # 0x413e
        MOV_P            R0, 2, R12, R0, R0   # 0x4142
        OR               R10, R0, R1, R0   # 0x4146
        SEL              R0, 1, R11, R10, R0   # 0x414a
        MOV_P            R10, 2, R0, R0, R0   # 0x414e
        OR               R0, R3, R5, R0   # 0x4152
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x4156
        MOV_P            R4, 1, R11, R0, R0   # 0x415a
        OR               R0, R7, R6, R0   # 0x415e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x4162
        MOV_P            R10, 1, R11, R0, R0   # 0x4166
        SETP_LT_U_NP     P1, R0, R12, R5   # 0x416a
        MOV_P            R4, 1, R11, R0, R0   # 0x416e
        SETP_LT_U_NP     P1, R0, R12, R6   # 0x4172
        MOV_P            R10, 1, R11, R0, R0   # 0x4176
        SETP_LT_U_NP     P1, R0, R12, R3   # 0x417a
        MOV_P            R4, 1, R11, R0, R0   # 0x417e
        SETP_LT_U_NP     P1, R0, R12, R7   # 0x4182
        MOV_P            R10, 1, R11, R0, R0   # 0x4186
        C_FADD           R10, R10   # 0x418a
        MOVI48           R0, 3212836864   # 0x418c
        C_FADD           R10, R0   # 0x4192
        C_FADD           R4, R4   # 0x4194
        MOVI48           R2, 1065353216   # 0x4196
        FSUB             R1, R2, R4, R0   # 0x419c
        MOVI48           R0, 1056964608   # 0x41a0
        C_FMUL           R1, R0   # 0x41a6
        ST_LOCAL         R1, 24   # 0x41a8
        C_FMUL           R10, R0   # 0x41ac
        MOVI48           R6, 1056964608   # 0x41ae
        FMUL             R0, R10, R10, R0   # 0x41b4
        FFMA_F0          R1, R1, R1, R0   # 0x41b8
        C_FADD           R1, R2   # 0x41bc
        FMUL             R0, R1, R13, R0   # 0x41be
        MOVI48           R7, 8388608   # 0x41c2
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x41c8
        SEL              R0, 1, R0, R1, R0   # 0x41cc
        MOVI             R2, 24   # 0x41d0
        SEL              R2, 1, R2, R9, R0   # 0x41d4
        SHRI             R3, R0, 23   # 0x41d8
        SUB              R2, R3, R2, R0   # 0x41dc
        C_AND            R0, R14   # 0x41e0
        ADDI             R2, R2, -127   # 0x41e2
        ANDI             R3, R2, 1   # 0x41e6
        SHLI             R3, R3, 23   # 0x41ea
        C_OR             R0, R3   # 0x41ee
        MOVI48           R3, 1065353216   # 0x41f0
        C_ADD            R0, R3   # 0x41f6
        RSQRT_F32        R3, R0, R0, R0   # 0x41f8
        FMUL             R4, R0, R3, R0   # 0x41fc
        C_FMUL           R3, R6   # 0x4200
        FNEG_F0          R5, R4, R0, R0   # 0x4202
        FFMA_F0          R5, R5, R3, R6   # 0x4206
        MOVI48           R9, 1056964608   # 0x420a
        FFMA_ACC_F0      R4, R4, R5   # 0x4210
        FNEG_F0          R6, R4, R0, R0   # 0x4212
        FFMA_ACC_F0      R0, R6, R4   # 0x4216
        FFMA_ACC_F0      R3, R3, R5   # 0x4218
        FFMA_F0          R0, R0, R3, R4   # 0x421a
        ANDI             R2, R2, 1022   # 0x421e
        SHLI             R2, R2, 22   # 0x4222
        C_ADD            R0, R2   # 0x4226
        SETP_EQ_NP       P1, R0, R1, R12   # 0x4228
        MOV_P            R0, 1, R1, R0, R0   # 0x422c
        AND              R2, R1, R11, R0   # 0x4230
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4234
        MOV_P            R0, 1, R1, R0, R0   # 0x4238
        SETP_LT_NPI      P1, R0, R1, 0   # 0x423c
        SEL              R1, 1, R11, R0, R0   # 0x4240
        SETP_NE_NPI      P1, R0, R2, 0   # 0x4244
        MOV_P            R0, 1, R1, R0, R0   # 0x4248
        SETP_LT_U_NP     P1, R0, R12, R2   # 0x424c
        MOV_P            R0, 1, R11, R0, R0   # 0x4250
        AND              R1, R0, R11, R0   # 0x4254
        FMUL             R2, R1, R13, R0   # 0x4258
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x425c
        ST_PRED_LOCAL    2, 224   # 0x4260
        SEL              R3, 1, R2, R1, R0   # 0x4264
        AND              R2, R3, R14, R0   # 0x4268
        MOVI48           R4, 1065353216   # 0x426c
        C_OR             R4, R2   # 0x4272
        RCP_F32          R5, R4, R0, R0   # 0x4274
        FNEG_F0          R2, R4, R0, R0   # 0x4278
        MOVI48           R8, 1065353216   # 0x427c
        FFMA_F0          R6, R2, R5, R8   # 0x4282
        FFMA_ACC_F0      R5, R5, R6   # 0x4286
        FFMA_F0          R6, R2, R5, R8   # 0x4288
        FFMA_ACC_F0      R5, R5, R6   # 0x428c
        FFMA_F0          R6, R2, R5, R8   # 0x428e
        FFMA_ACC_F0      R5, R6, R5   # 0x4292
        ADDI             R6, R5, -1   # 0x4294
        FSUB             R7, R5, R6, R0   # 0x4298
        C_FMUL           R7, R9   # 0x429c
        FFMA_ACC_F0      R8, R2, R5   # 0x429e
        FFMA_F0          R4, R4, R7, R8   # 0x42a0
        ANDI             R7, R5, 1   # 0x42a4
        SETP_NE_NPI      P2, R0, R7, 0   # 0x42a8
        SEL              R7, 2, R6, R5, R0   # 0x42ac
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x42b0
        SEL              R7, 1, R7, R5, R0   # 0x42b4
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x42b8
        MOV_P            R7, 1, R6, R0, R0   # 0x42bc
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x42c0
        SEL              R4, 1, R7, R5, R0   # 0x42c4
        ADDI             R6, R5, 1   # 0x42c8
        FSUB             R5, R6, R5, R0   # 0x42cc
        MOVI48           R7, 1056964608   # 0x42d0
        C_FMUL           R5, R7   # 0x42d6
        SEL              R7, 2, R6, R4, R0   # 0x42d8
        FFMA_F0          R5, R2, R5, R8   # 0x42dc
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x42e0
        SEL              R7, 1, R7, R4, R0   # 0x42e4
        MOVI             R9, 0   # 0x42e8
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x42ec
        MOV_P            R7, 1, R6, R0, R0   # 0x42f0
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x42f4
        MOV_P            R4, 1, R7, R0, R0   # 0x42f8
        SHRI             R3, R3, 23   # 0x42fc
        MOVI             R6, 24   # 0x4300
        LD_PRED_LOCAL    2, 224   # 0x4304
        SEL              R5, 1, R6, R9, R0   # 0x4308
        SUB              R3, R5, R3, R0   # 0x430c
        SHRI             R5, R4, 23   # 0x4310
        C_ADD            R5, R3   # 0x4314
        MOVI48           R3, 4294967170   # 0x4316
        C_SUB            R3, R5   # 0x431c
        SETP_LT_NP       P1, R0, R6, R3   # 0x431e
        ST_PRED_LOCAL    2, 224   # 0x4322
        MOVI             R6, 24   # 0x4326
        MOV_P            R3, 1, R6, R0, R0   # 0x432a
        ADDI             R6, R3, -1   # 0x432e
        MOVI             R7, 1   # 0x4332
        SHL              R6, R7, R6, R0   # 0x4336
        C_SHL            R7, R3   # 0x433a
        AND              R8, R4, R14, R0   # 0x433c
        MOVI48           R9, 8388608   # 0x4340
        C_OR             R9, R8   # 0x4346
        SHR              R3, R9, R3, R0   # 0x4348
        ADDI             R7, R7, -1   # 0x434c
        C_AND            R7, R9   # 0x4350
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x4352
        ST_PRED_LOCAL    2, 228   # 0x4356
        SETP_EQ_NP       P1, R0, R7, R6   # 0x435a
        ST_PRED_LOCAL    2, 232   # 0x435e
        SHLI             R6, R5, 23   # 0x4362
        C_OR             R6, R8   # 0x4366
        MOVI48           R8, 1065353216   # 0x4368
        MOVI48           R7, 1065353216   # 0x436e
        ST_LOCAL         R7, 152   # 0x4374
        FFMA_F0          R2, R2, R4, R7   # 0x4378
        ANDI             R4, R3, 1   # 0x437c
        SETP_NE_NPI      P1, R0, R4, 0   # 0x4380
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4384
        PAND             P1, 2, 1   # 0x4388
        MOVI             R4, 0   # 0x438a
        SETP_LT_F_NP     P2, R0, R4, R2   # 0x438e
        POR              P1, 2, 1   # 0x4392
        LD_PRED_LOCAL    4, 228   # 0x4394
        PAND             P1, 2, 1   # 0x4398
        ADD              R2, R6, R8, R0   # 0x439a
        LD_PRED_LOCAL    4, 224   # 0x439e
        POR              P1, 2, 1   # 0x43a2
        ADDI_P           R3, 1, R3, 1   # 0x43a4
        LD_PRED_LOCAL    2, 224   # 0x43a8
        MOV_P            R3, 1, R4, R0, R0   # 0x43ac
        MOVI             R6, 0   # 0x43b0
        MOVI48           R4, 4294967169   # 0x43b4
        SETP_LT_NP       P1, R0, R4, R5   # 0x43ba
        MOV_P            R3, 1, R2, R0, R0   # 0x43be
        MOVI             R2, 127   # 0x43c2
        SETP_LT_NP       P1, R0, R2, R5   # 0x43c6
        MOV_P            R3, 1, R12, R0, R0   # 0x43ca
        SETP_EQ_NP       P1, R0, R1, R12   # 0x43ce
        MOV_P            R3, 1, R6, R0, R0   # 0x43d2
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x43d6
        MOV_P            R3, 1, R12, R0, R0   # 0x43da
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x43de
        MOVI48           R1, 2147483648   # 0x43e2
        C_AND            R0, R1   # 0x43e8
        C_OR             R0, R3   # 0x43ea
        MOV_P            R0, 1, R11, R0, R0   # 0x43ec
        MOVI48           R1, 1080452710   # 0x43f0
        ST_LOCAL         R1, 28   # 0x43f6
        C_MOV            R1, R10   # 0x43fa
        LD_LOCAL         R2, 24   # 0x43fc
        C_FMUL           R2, R0   # 0x4400
        ST_LOCAL         R2, 24   # 0x4402
        C_FMUL           R1, R0   # 0x4406
        FNEG_F0          R0, R0, R0, R0   # 0x4408
        ST_LOCAL         R0, 20   # 0x440c
        MOVI             R3, 0   # 0x4410
        MOVI             R4, 0   # 0x4414
        MOVI             R5, 0   # 0x4418
        MOVI             R0, 0   # 0x441c
        ST_LOCAL         R0, 32   # 0x4420
        ST_LOCAL         R0, 36   # 0x4424
        MOVI48           R0, 1065353216   # 0x4428
        ST_LOCAL         R0, 156   # 0x442e
        ST_LOCAL         R0, 160   # 0x4432
        MOVI             R0, 0   # 0x4436
        ST_LOCAL         R0, 116   # 0x443a
L443e:  ST_LOCAL         R1, 16   # 0x443e
        ST_LOCAL         R5, 132   # 0x4442
        ST_LOCAL         R4, 128   # 0x4446
        ST_LOCAL         R3, 124   # 0x444a
        LD_LOCAL         R0, 20   # 0x444e
        ST_LOCAL         R0, 20   # 0x4452
        FABS_F0          R2, R0, R0, R0   # 0x4456
        C_FMUL           R2, R13   # 0x445a
        AND              R3, R0, R11, R0   # 0x445c
        ST_LOCAL         R3, 104   # 0x4460
        MOVI48           R0, 8388608   # 0x4464
        SETP_LT_U_NP     P1, R0, R3, R0   # 0x446a
        ST_PRED_LOCAL    2, 228   # 0x446e
        ST_LOCAL         R2, 136   # 0x4472
        SEL              R0, 1, R2, R3, R0   # 0x4476
        ST_LOCAL         R0, 40   # 0x447a
        C_AND            R0, R14   # 0x447e
        C_OR             R0, R8   # 0x4480
        RCP_F32          R2, R0, R0, R0   # 0x4482
        FNEG_F0          R5, R0, R0, R0   # 0x4486
        FFMA_F0          R3, R5, R2, R8   # 0x448a
        FFMA_ACC_F0      R2, R2, R3   # 0x448e
        FFMA_F0          R3, R5, R2, R8   # 0x4490
        FFMA_ACC_F0      R2, R2, R3   # 0x4494
        FFMA_F0          R3, R5, R2, R8   # 0x4496
        FFMA_ACC_F0      R2, R3, R2   # 0x449a
        ADDI             R3, R2, -1   # 0x449c
        FSUB             R4, R2, R3, R0   # 0x44a0
        MOVI48           R6, 1056964608   # 0x44a4
        C_FMUL           R4, R6   # 0x44aa
        MOVI48           R9, 1056964608   # 0x44ac
        FFMA_F0          R7, R5, R2, R8   # 0x44b2
        FFMA_F0          R0, R0, R4, R7   # 0x44b6
        ANDI             R4, R2, 1   # 0x44ba
        SETP_NE_NPI      P1, R0, R4, 0   # 0x44be
        SEL              R4, 1, R3, R2, R0   # 0x44c2
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x44c6
        SEL              R4, 2, R4, R2, R0   # 0x44ca
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x44ce
        MOV_P            R4, 2, R3, R0, R0   # 0x44d2
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x44d6
        SEL              R6, 2, R4, R2, R0   # 0x44da
        ADDI             R0, R2, 1   # 0x44de
        FSUB             R2, R0, R2, R0   # 0x44e2
        SEL              R3, 1, R0, R6, R0   # 0x44e6
        C_FMUL           R2, R9   # 0x44ea
        FFMA_F0          R2, R5, R2, R7   # 0x44ec
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x44f0
        SEL              R10, 1, R3, R6, R0   # 0x44f4
        MOVI             R3, 0   # 0x44f8
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x44fc
        MOV_P            R10, 1, R0, R0, R0   # 0x4500
        FABS_F0          R2, R1, R0, R0   # 0x4504
        C_FMUL           R2, R13   # 0x4508
        C_AND            R1, R11   # 0x450a
        ST_LOCAL         R1, 108   # 0x450c
        MOVI48           R0, 8388608   # 0x4510
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x4516
        ST_PRED_LOCAL    2, 224   # 0x451a
        ST_LOCAL         R2, 144   # 0x451e
        SEL              R0, 1, R2, R1, R0   # 0x4522
        ST_LOCAL         R0, 12   # 0x4526
        C_AND            R0, R14   # 0x452a
        OR               R2, R0, R8, R0   # 0x452c
        RCP_F32          R3, R2, R0, R0   # 0x4530
        FNEG_F0          R4, R2, R0, R0   # 0x4534
        MOVI48           R0, 1065353216   # 0x4538
        FFMA_F0          R8, R4, R3, R0   # 0x453e
        FFMA_ACC_F0      R3, R3, R8   # 0x4542
        FFMA_F0          R8, R4, R3, R0   # 0x4544
        FFMA_ACC_F0      R3, R3, R8   # 0x4548
        FFMA_F0          R8, R4, R3, R0   # 0x454a
        FFMA_ACC_F0      R3, R8, R3   # 0x454e
        ADDI             R9, R3, -1   # 0x4550
        MOVI48           R0, 2147483647   # 0x4554
        FSUB             R11, R3, R9, R0   # 0x455a
        MOVI48           R1, 1056964608   # 0x455e
        C_FMUL           R11, R1   # 0x4564
        MOVI48           R1, 1065353216   # 0x4566
        FFMA_F0          R8, R4, R3, R1   # 0x456c
        ST_LOCAL         R4, 48   # 0x4570
        FFMA_F0          R2, R2, R11, R8   # 0x4574
        ANDI             R11, R3, 1   # 0x4578
        SETP_NE_NPI      P1, R0, R11, 0   # 0x457c
        ST_PRED_LOCAL    2, 236   # 0x4580
        SEL              R11, 1, R9, R3, R0   # 0x4584
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4588
        SEL              R12, 1, R11, R3, R0   # 0x458c
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x4590
        MOV_P            R12, 1, R9, R0, R0   # 0x4594
        LD_LOCAL         R2, 24   # 0x4598
        ST_LOCAL         R2, 24   # 0x459c
        FABS_F0          R1, R2, R0, R0   # 0x45a0
        C_FMUL           R1, R13   # 0x45a4
        C_AND            R0, R2   # 0x45a6
        ST_LOCAL         R0, 92   # 0x45a8
        MOVI48           R2, 8388608   # 0x45ac
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x45b2
        ST_PRED_LOCAL    2, 232   # 0x45b6
        ST_LOCAL         R1, 140   # 0x45ba
        SEL              R0, 1, R1, R0, R0   # 0x45be
        ST_LOCAL         R0, 52   # 0x45c2
        AND              R9, R0, R14, R0   # 0x45c6
        MOVI48           R0, 1065353216   # 0x45ca
        OR               R14, R9, R0, R0   # 0x45d0
        RCP_F32          R11, R14, R0, R0   # 0x45d4
        FNEG_F0          R9, R14, R0, R0   # 0x45d8
        FFMA_F0          R13, R9, R11, R0   # 0x45dc
        FFMA_ACC_F0      R11, R11, R13   # 0x45e0
        FFMA_F0          R13, R9, R11, R0   # 0x45e2
        FFMA_ACC_F0      R11, R11, R13   # 0x45e6
        FFMA_F0          R13, R9, R11, R0   # 0x45e8
        FFMA_F0          R13, R13, R11, R11   # 0x45ec
        ADDI             R1, R13, -1   # 0x45f0
        FSUB             R0, R13, R1, R0   # 0x45f4
        MOVI48           R2, 1056964608   # 0x45f8
        C_FMUL           R0, R2   # 0x45fe
        MOVI48           R2, 1065353216   # 0x4600
        FFMA_F0          R11, R9, R13, R2   # 0x4606
        FFMA_F0          R0, R14, R0, R11   # 0x460a
        ANDI             R14, R13, 1   # 0x460e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x4612
        SEL              R14, 1, R1, R13, R0   # 0x4616
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x461a
        SEL              R2, 2, R14, R13, R0   # 0x461e
        MOVI48           R14, 8388607   # 0x4622
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4628
        MOV_P            R2, 2, R1, R0, R0   # 0x462c
        MOVI             R0, 0   # 0x4630
        SETP_LT_F_NP     P2, R0, R0, R7   # 0x4634
        MOV_P            R6, 2, R10, R0, R0   # 0x4638
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x463c
        SEL              R7, 2, R12, R3, R0   # 0x4640
        ADDI             R0, R3, 1   # 0x4644
        FSUB             R1, R0, R3, R0   # 0x4648
        LD_PRED_LOCAL    4, 232   # 0x464c
        SEL              R3, 2, R0, R7, R0   # 0x4650
        MOVI48           R10, 1056964608   # 0x4654
        C_FMUL           R1, R10   # 0x465a
        MOVI48           R12, 1056964608   # 0x465c
        FFMA_F0          R1, R4, R1, R8   # 0x4662
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x4666
        SEL              R3, 2, R3, R7, R0   # 0x466a
        MOVI             R4, 0   # 0x466e
        SETP_LT_F_NP     P2, R0, R4, R1   # 0x4672
        MOV_P            R3, 2, R0, R0, R0   # 0x4676
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x467a
        SEL              R10, 2, R2, R13, R0   # 0x467e
        ADDI             R0, R13, 1   # 0x4682
        FSUB             R1, R0, R13, R0   # 0x4686
        MOVI48           R13, 1266679808   # 0x468a
        C_FMUL           R1, R12   # 0x4690
        SEL              R2, 1, R0, R10, R0   # 0x4692
        FFMA_F0          R1, R9, R1, R11   # 0x4696
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x469a
        SEL              R2, 1, R2, R10, R0   # 0x469e
        SETP_LT_F_NP     P1, R0, R4, R1   # 0x46a2
        MOV_P            R2, 1, R0, R0, R0   # 0x46a6
        SETP_LT_F_NP     P1, R0, R4, R11   # 0x46aa
        MOV_P            R10, 1, R2, R0, R0   # 0x46ae
        SETP_LT_F_NP     P1, R0, R4, R8   # 0x46b2
        MOV_P            R7, 1, R3, R0, R0   # 0x46b6
        LD_LOCAL         R0, 40   # 0x46ba
        SHRI             R0, R0, 23   # 0x46be
        MOVI             R12, 0   # 0x46c2
        MOVI             R4, 24   # 0x46c6
        LD_PRED_LOCAL    2, 228   # 0x46ca
        SEL              R1, 1, R4, R12, R0   # 0x46ce
        SUB              R0, R1, R0, R0   # 0x46d2
        SHRI             R1, R6, 23   # 0x46d6
        C_ADD            R1, R0   # 0x46da
        MOVI48           R0, 4294967170   # 0x46dc
        C_SUB            R0, R1   # 0x46e2
        C_MOV            R8, R1   # 0x46e4
        SETP_LT_NP       P1, R0, R4, R0   # 0x46e6
        ST_PRED_LOCAL    2, 228   # 0x46ea
        MOV_P            R0, 1, R4, R0, R0   # 0x46ee
        MOVI             R11, 1   # 0x46f2
        SHL              R2, R11, R0, R0   # 0x46f6
        ADDI             R2, R2, -1   # 0x46fa
        MOVI48           R1, 1065353216   # 0x46fe
        FFMA_F0          R3, R5, R6, R1   # 0x4704
        AND              R5, R6, R14, R0   # 0x4708
        MOVI48           R1, 8388608   # 0x470c
        OR               R6, R5, R1, R0   # 0x4712
        C_AND            R2, R6   # 0x4716
        C_SHR            R6, R0   # 0x4718
        ADDI             R0, R0, -1   # 0x471a
        SHL              R0, R11, R0, R0   # 0x471e
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x4722
        ST_PRED_LOCAL    2, 236   # 0x4726
        SETP_EQ_NP       P1, R0, R2, R0   # 0x472a
        ST_PRED_LOCAL    2, 240   # 0x472e
        ST_LOCAL         R8, 40   # 0x4732
        SHLI             R0, R8, 23   # 0x4736
        C_OR             R0, R5   # 0x473a
        ANDI             R2, R6, 1   # 0x473c
        SETP_NE_NPI      P1, R0, R2, 0   # 0x4740
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4744
        PAND             P1, 2, 1   # 0x4748
        MOVI             R1, 0   # 0x474a
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x474e
        POR              P1, 2, 1   # 0x4752
        LD_PRED_LOCAL    4, 236   # 0x4754
        PAND             P1, 2, 1   # 0x4758
        LD_PRED_LOCAL    4, 232   # 0x475a
        POR              P1, 2, 1   # 0x475e
        ADDI_P           R6, 1, R6, 1   # 0x4760
        LD_PRED_LOCAL    2, 228   # 0x4764
        MOV_P            R6, 1, R12, R0, R0   # 0x4768
        MOVI48           R1, 1065353216   # 0x476c
        C_ADD            R0, R1   # 0x4772
        MOVI48           R1, 4294967169   # 0x4774
        SETP_LT_NP       P1, R0, R1, R8   # 0x477a
        MOV_P            R6, 1, R0, R0, R0   # 0x477e
        LD_LOCAL         R0, 52   # 0x4782
        SHRI             R0, R0, 23   # 0x4786
        LD_PRED_LOCAL    2, 232   # 0x478a
        SEL              R2, 1, R4, R12, R0   # 0x478e
        SUB              R0, R2, R0, R0   # 0x4792
        SHRI             R2, R10, 23   # 0x4796
        ADD              R5, R2, R0, R0   # 0x479a
        MOVI48           R0, 4294967170   # 0x479e
        C_SUB            R0, R5   # 0x47a4
        SETP_LT_NP       P1, R0, R4, R0   # 0x47a6
        ST_PRED_LOCAL    2, 228   # 0x47aa
        MOV_P            R0, 1, R4, R0, R0   # 0x47ae
        MOVI             R8, 1   # 0x47b2
        SHL              R2, R8, R0, R0   # 0x47b6
        ADDI             R2, R2, -1   # 0x47ba
        MOVI48           R1, 1065353216   # 0x47be
        FFMA_F0          R3, R9, R10, R1   # 0x47c4
        AND              R9, R10, R14, R0   # 0x47c8
        MOVI48           R1, 8388608   # 0x47cc
        OR               R10, R9, R1, R0   # 0x47d2
        AND              R11, R10, R2, R0   # 0x47d6
        SHR              R2, R10, R0, R0   # 0x47da
        ADDI             R0, R0, -1   # 0x47de
        SHL              R0, R8, R0, R0   # 0x47e2
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x47e6
        ST_PRED_LOCAL    2, 232   # 0x47ea
        SETP_EQ_NP       P1, R0, R11, R0   # 0x47ee
        ST_PRED_LOCAL    2, 236   # 0x47f2
        SHLI             R0, R5, 23   # 0x47f6
        C_OR             R0, R9   # 0x47fa
        ANDI             R9, R2, 1   # 0x47fc
        SETP_NE_NPI      P1, R0, R9, 0   # 0x4800
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4804
        PAND             P1, 2, 1   # 0x4808
        MOVI             R1, 0   # 0x480a
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x480e
        POR              P1, 2, 1   # 0x4812
        LD_PRED_LOCAL    4, 232   # 0x4814
        PAND             P1, 2, 1   # 0x4818
        LD_PRED_LOCAL    4, 228   # 0x481a
        POR              P1, 2, 1   # 0x481e
        ADDI_P           R2, 1, R2, 1   # 0x4820
        LD_PRED_LOCAL    2, 228   # 0x4824
        MOV_P            R2, 1, R12, R0, R0   # 0x4828
        MOVI48           R1, 1065353216   # 0x482c
        C_ADD            R0, R1   # 0x4832
        MOVI48           R1, 4294967169   # 0x4834
        SETP_LT_NP       P1, R0, R1, R5   # 0x483a
        MOV_P            R2, 1, R0, R0, R0   # 0x483e
        LD_LOCAL         R0, 12   # 0x4842
        SHRI             R0, R0, 23   # 0x4846
        LD_PRED_LOCAL    2, 224   # 0x484a
        SEL              R3, 1, R4, R12, R0   # 0x484e
        SUB              R0, R3, R0, R0   # 0x4852
        SHRI             R3, R7, 23   # 0x4856
        C_ADD            R3, R0   # 0x485a
        MOVI48           R0, 4294967170   # 0x485c
        SUB              R9, R0, R3, R0   # 0x4862
        SETP_LT_NP       P1, R0, R4, R9   # 0x4866
        ST_PRED_LOCAL    2, 224   # 0x486a
        MOV_P            R9, 1, R4, R0, R0   # 0x486e
        MOVI48           R0, 1065353216   # 0x4872
        LD_LOCAL         R1, 48   # 0x4878
        FFMA_F0          R4, R1, R7, R0   # 0x487c
        C_AND            R7, R14   # 0x4880
        MOVI             R0, 1   # 0x4882
        C_SHL            R0, R9   # 0x4886
        ADDI             R0, R0, -1   # 0x4888
        MOVI48           R1, 8388608   # 0x488c
        OR               R10, R7, R1, R0   # 0x4892
        AND              R11, R10, R0, R0   # 0x4896
        SHR              R0, R10, R9, R0   # 0x489a
        ADDI             R9, R9, -1   # 0x489e
        MOVI             R1, 1   # 0x48a2
        ST_LOCAL         R1, 48   # 0x48a6
        SHL              R9, R8, R9, R0   # 0x48aa
        SETP_LT_U_NP     P1, R0, R9, R11   # 0x48ae
        ST_PRED_LOCAL    2, 228   # 0x48b2
        SETP_EQ_NP       P1, R0, R11, R9   # 0x48b6
        ST_PRED_LOCAL    2, 232   # 0x48ba
        MOVI48           R11, 8388608   # 0x48be
        MOVI48           R10, 2147483647   # 0x48c4
        SHLI             R9, R3, 23   # 0x48ca
        C_OR             R7, R9   # 0x48ce
        ANDI             R9, R0, 1   # 0x48d0
        SETP_NE_NPI      P1, R0, R9, 0   # 0x48d4
        ST_PRED_LOCAL    2, 236   # 0x48d8
        MOVI             R1, 0   # 0x48dc
        SETP_LT_F_NP     P1, R0, R1, R4   # 0x48e0
        ST_PRED_LOCAL    2, 240   # 0x48e4
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x48e8
        LD_PRED_LOCAL    4, 232   # 0x48ec
        PAND             P1, 1, 2   # 0x48f0
        LD_PRED_LOCAL    4, 236   # 0x48f2
        POR              P1, 2, 1   # 0x48f6
        LD_PRED_LOCAL    4, 228   # 0x48f8
        PAND             P1, 2, 1   # 0x48fc
        MOVI48           R1, 1065353216   # 0x48fe
        ADD              R4, R7, R1, R0   # 0x4904
        LD_PRED_LOCAL    4, 224   # 0x4908
        POR              P1, 2, 1   # 0x490c
        ADDI_P           R0, 1, R0, 1   # 0x490e
        LD_PRED_LOCAL    2, 224   # 0x4912
        MOV_P            R0, 1, R12, R0, R0   # 0x4916
        MOVI48           R1, 4294967169   # 0x491a
        SETP_LT_NP       P1, R0, R1, R3   # 0x4920
        MOVI             R7, 0   # 0x4924
        MOV_P            R0, 1, R4, R0, R0   # 0x4928
        MOVI             R1, 127   # 0x492c
        LD_LOCAL         R4, 40   # 0x4930
        SETP_LT_NP       P1, R0, R1, R4   # 0x4934
        ST_PRED_LOCAL    2, 224   # 0x4938
        MOVI48           R8, 1065353216   # 0x493c
        SETP_LT_NP       P2, R0, R1, R5   # 0x4942
        SETP_LT_NP       P1, R0, R1, R3   # 0x4946
        MOVI48           R1, 2139095040   # 0x494a
        MOV_P            R0, 1, R1, R0, R0   # 0x4950
        MOV_P            R2, 2, R1, R0, R0   # 0x4954
        LD_LOCAL         R9, 92   # 0x4958
        SETP_EQ_NP       P1, R0, R9, R1   # 0x495c
        MOV_P            R2, 1, R12, R0, R0   # 0x4960
        LD_LOCAL         R5, 108   # 0x4964
        SETP_EQ_NP       P1, R0, R5, R1   # 0x4968
        MOV_P            R0, 1, R12, R0, R0   # 0x496c
        LD_PRED_LOCAL    2, 224   # 0x4970
        MOV_P            R6, 1, R1, R0, R0   # 0x4974
        LD_LOCAL         R4, 104   # 0x4978
        SETP_EQ_NP       P1, R0, R4, R1   # 0x497c
        MOV_P            R6, 1, R12, R0, R0   # 0x4980
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x4984
        MOV_P            R6, 1, R1, R0, R0   # 0x4988
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x498c
        MOV_P            R0, 1, R1, R0, R0   # 0x4990
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x4994
        C_MOV            R3, R9   # 0x4998
        MOV_P            R2, 1, R1, R0, R0   # 0x499a
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x499e
        ST_PRED_LOCAL    2, 224   # 0x49a2
        SETP_LT_U_NP     P2, R0, R1, R5   # 0x49a6
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x49aa
        MOVI48           R1, 2147483648   # 0x49ae
        LD_LOCAL         R3, 20   # 0x49b4
        C_AND            R3, R1   # 0x49b8
        LD_LOCAL         R4, 16   # 0x49ba
        C_AND            R4, R1   # 0x49be
        LD_LOCAL         R5, 24   # 0x49c0
        C_AND            R5, R1   # 0x49c4
        C_OR             R2, R5   # 0x49c6
        C_OR             R4, R0   # 0x49c8
        C_OR             R3, R6   # 0x49ca
        MOV_P            R3, 1, R10, R0, R0   # 0x49cc
        MOV_P            R4, 2, R10, R0, R0   # 0x49d0
        LD_PRED_LOCAL    2, 224   # 0x49d4
        MOV_P            R2, 1, R10, R0, R0   # 0x49d8
        MOVI48           R1, 4294967295   # 0x49dc
        MOVI48           R0, 4294967295   # 0x49e2
        ST_LOCAL         R0, 40   # 0x49e8
        ST_GLOBAL        R1, R15, 96   # 0x49ec
        MOVI48           R0, 1900671690   # 0x49f0
        ST_LOCAL         R0, 12   # 0x49f6
        LD_LOCAL         R0, 28   # 0x49fa
        FNEG_F0          R0, R0, R0, R0   # 0x49fe
        ST_LOCAL         R3, 68   # 0x4a02
        C_FMUL           R0, R3   # 0x4a06
        ST_LOCAL         R0, 72   # 0x4a08
        LD_LOCAL         R0, 32   # 0x4a0c
        FNEG_F0          R0, R0, R0, R0   # 0x4a10
        ST_LOCAL         R2, 60   # 0x4a14
        C_FMUL           R0, R2   # 0x4a18
        ST_LOCAL         R0, 76   # 0x4a1a
        LD_LOCAL         R0, 36   # 0x4a1e
        FNEG_F0          R0, R0, R0, R0   # 0x4a22
        ST_LOCAL         R4, 64   # 0x4a26
        C_FMUL           R0, R4   # 0x4a2a
        ST_LOCAL         R0, 80   # 0x4a2c
L4a30:  MOVI             R0, 32   # 0x4a30
        C_SUB            R0, R12   # 0x4a34
        MOVI48           R1, 321332815   # 0x4a36
        SHL              R0, R1, R0, R0   # 0x4a3c
        MOVI48           R4, 642665631   # 0x4a40
        SHR              R2, R4, R12, R0   # 0x4a46
        C_OR             R0, R2   # 0x4a4a
        ADDI             R2, R12, -32   # 0x4a4c
        SHR              R2, R1, R2, R0   # 0x4a50
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4a54
        MOV_P            R2, 1, R0, R0, R0   # 0x4a58
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4a5c
        MOV_P            R2, 1, R4, R0, R0   # 0x4a60
        ANDI             R0, R2, 1   # 0x4a64
        SETP_NE_NPI      P1, R0, R0, 0   # 0x4a68
        BRA_PRED         5, L4c2a   # 0x4a6c
        MOVI             R0, 2   # 0x4a70
        LD_GLOBAL        R0, R0, 28   # 0x4a74
        SHLI             R2, R12, 3   # 0x4a78
        ADDI             R2, R2, 2816   # 0x4a7c
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x4a80
        ADDI             R2, R12, 1   # 0x4a84
        ST_LOCAL         R2, 56   # 0x4a88
        MULI             R13, R2, 24   # 0x4a8c
        ADDI             R3, R13, 3320   # 0x4a90
        LD_GLOBAL_IDX    R5, R0, R3, 0, 0   # 0x4a94
        ADDI             R3, R13, 3332   # 0x4a98
        LD_GLOBAL_IDX    R7, R0, R3, 0, 0   # 0x4a9c
        ST_LOCAL         R1, 52   # 0x4aa0
        MULI             R14, R1, 24   # 0x4aa4
        ADDI             R3, R14, 3320   # 0x4aa8
        LD_GLOBAL_IDX    R8, R0, R3, 0, 0   # 0x4aac
        ADDI             R3, R14, 3332   # 0x4ab0
        LD_GLOBAL_IDX    R3, R0, R3, 0, 0   # 0x4ab4
        LD_LOCAL         R1, 64   # 0x4ab8
        LD_LOCAL         R2, 80   # 0x4abc
        FFMA_F0          R3, R3, R1, R2   # 0x4ac0
        FFMA_F0          R12, R8, R1, R2   # 0x4ac4
        FFMA_F0          R7, R7, R1, R2   # 0x4ac8
        FFMA_F0          R5, R5, R1, R2   # 0x4acc
        ADDI             R8, R13, 3324   # 0x4ad0
        LD_GLOBAL_IDX    R11, R0, R8, 0, 0   # 0x4ad4
        ADDI             R8, R13, 3336   # 0x4ad8
        LD_GLOBAL_IDX    R4, R0, R8, 0, 0   # 0x4adc
        ADDI             R8, R14, 3324   # 0x4ae0
        LD_GLOBAL_IDX    R10, R0, R8, 0, 0   # 0x4ae4
        ADDI             R8, R14, 3336   # 0x4ae8
        LD_GLOBAL_IDX    R8, R0, R8, 0, 0   # 0x4aec
        LD_LOCAL         R1, 60   # 0x4af0
        LD_LOCAL         R2, 76   # 0x4af4
        FFMA_F0          R8, R8, R1, R2   # 0x4af8
        FFMA_F0          R10, R10, R1, R2   # 0x4afc
        FFMA_F0          R4, R4, R1, R2   # 0x4b00
        FFMA_F0          R11, R11, R1, R2   # 0x4b04
        ADDI             R1, R14, 3340   # 0x4b08
        ADDI             R14, R14, 3328   # 0x4b0c
        LD_GLOBAL_IDX    R6, R0, R14, 0, 0   # 0x4b10
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x4b14
        ADDI             R14, R13, 3328   # 0x4b18
        LD_GLOBAL_IDX    R14, R0, R14, 0, 0   # 0x4b1c
        ADDI             R13, R13, 3340   # 0x4b20
        LD_GLOBAL_IDX    R0, R0, R13, 0, 0   # 0x4b24
        LD_LOCAL         R13, 68   # 0x4b28
        LD_LOCAL         R9, 72   # 0x4b2c
        FFMA_F0          R2, R0, R13, R9   # 0x4b30
        FFMA_F0          R14, R14, R13, R9   # 0x4b34
        FFMA_F0          R0, R1, R13, R9   # 0x4b38
        FFMA_F0          R13, R6, R13, R9   # 0x4b3c
        FMAX             R1, R11, R4, R0   # 0x4b40
        FMAX             R6, R5, R7, R0   # 0x4b44
        C_FMIN           R6, R1   # 0x4b48
        C_FMIN           R11, R4   # 0x4b4a
        C_FMIN           R5, R7   # 0x4b4c
        FMAX             R1, R10, R8, R0   # 0x4b4e
        FMAX             R4, R12, R3, R0   # 0x4b52
        C_FMIN           R4, R1   # 0x4b56
        FMAX             R7, R14, R2, R0   # 0x4b58
        LD_LOCAL         R1, 12   # 0x4b5c
        C_FMIN           R7, R1   # 0x4b60
        C_FMIN           R7, R6   # 0x4b62
        C_FMAX           R5, R11   # 0x4b64
        C_FMIN           R14, R2   # 0x4b66
        MOVI             R2, 0   # 0x4b68
        C_FMAX           R14, R2   # 0x4b6c
        C_FMAX           R14, R5   # 0x4b6e
        C_FMIN           R10, R8   # 0x4b70
        C_FMIN           R12, R3   # 0x4b72
        FMAX             R3, R13, R0, R0   # 0x4b74
        C_FMIN           R3, R1   # 0x4b78
        SETP_LE_F_NP     P1, R0, R14, R7   # 0x4b7a
        PXOR             P1, 1, 0   # 0x4b7e
        C_FMIN           R3, R4   # 0x4b80
        C_FMAX           R12, R10   # 0x4b82
        C_FMIN           R13, R0   # 0x4b84
        C_FMAX           R13, R2   # 0x4b86
        C_FMAX           R13, R12   # 0x4b88
        BRA_PRED         1, L4bbc   # 0x4b8a
        SETP_LE_F_NP     P1, R0, R13, R3   # 0x4b8e
        PXOR             P1, 1, 0   # 0x4b92
        BRA_PRED         1, L4bbc   # 0x4b94
        SETP_LT_F_NP     P1, R0, R13, R14   # 0x4b98
        LD_LOCAL         R1, 52   # 0x4b9c
        LD_LOCAL         R0, 56   # 0x4ba0
        SEL              R12, 1, R1, R0, R0   # 0x4ba4
        MOV_P            R1, 1, R0, R0, R0   # 0x4ba8
        LD_LOCAL         R0, 48   # 0x4bac
        ST_GLOBAL_IDX    R1, R15, R0, 1, 96   # 0x4bb0
        C_ADDI           R0, 1   # 0x4bb4
        ST_LOCAL         R0, 48   # 0x4bb6
        C_BRA            L4bf0   # 0x4bba
L4bbc:  SETP_LE_F_NP     P1, R0, R14, R7   # 0x4bbc
        BRA_PRED         1, L4bce   # 0x4bc0
        SETP_LE_F_NP     P1, R0, R13, R3   # 0x4bc4
        PXOR             P1, 1, 0   # 0x4bc8
        BRA_PRED         1, L4be0   # 0x4bca
L4bce:  SETP_LE_F_NP     P1, R0, R14, R7   # 0x4bce
        LD_LOCAL         R12, 52   # 0x4bd2
        LD_LOCAL         R0, 56   # 0x4bd6
        MOV_P            R12, 1, R0, R0, R0   # 0x4bda
        C_BRA            L4bf0   # 0x4bde
L4be0:  LD_LOCAL         R0, 48   # 0x4be0
        ADDI             R0, R0, -1   # 0x4be4
        ST_LOCAL         R0, 48   # 0x4be8
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4bec
L4bf0:  MOVI48           R10, 2147483647   # 0x4bf0
        MOVI48           R11, 8388608   # 0x4bf6
        MOVI48           R14, 8388607   # 0x4bfc
        MOVI48           R8, 1065353216   # 0x4c02
        MOVI             R7, 0   # 0x4c08
        LD_LOCAL         R0, 44   # 0x4c0c
        C_ADDI           R0, 1   # 0x4c10
        ST_LOCAL         R0, 44   # 0x4c12
        SETP_NE_NPI      P1, R0, R12, -1   # 0x4c16
        MOVI48           R13, 1266679808   # 0x4c1a
        BRA_PRED         1, L4e34   # 0x4c20
        MOVI48           R12, 4294967295   # 0x4c24
L4c2a:  SETP_EQ_NPI      P1, R0, R12, -1   # 0x4c2a
        BRA_PRED         1, L4e26   # 0x4c2e
        MOVI             R0, 32   # 0x4c32
        C_SUB            R0, R12   # 0x4c36
        MOVI48           R3, 321332815   # 0x4c38
        SHL              R1, R3, R0, R0   # 0x4c3e
        MOVI48           R5, 642665631   # 0x4c42
        SHR              R2, R5, R12, R0   # 0x4c48
        C_OR             R1, R2   # 0x4c4c
        ADDI             R2, R12, -32   # 0x4c4e
        C_SHR            R3, R2   # 0x4c52
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4c54
        MOV_P            R3, 1, R1, R0, R0   # 0x4c58
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4c5c
        MOV_P            R3, 1, R5, R0, R0   # 0x4c60
        ANDI             R1, R3, 1   # 0x4c64
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4c68
        BRA_PRED         1, L4e2c   # 0x4c6c
        MOVI48           R3, 1826150832   # 0x4c70
        SHL              R0, R3, R0, R0   # 0x4c76
        MOVI48           R4, 3652301664   # 0x4c7a
        SHR              R1, R4, R12, R0   # 0x4c80
        C_OR             R0, R1   # 0x4c84
        SHR              R1, R3, R2, R0   # 0x4c86
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4c8a
        MOV_P            R1, 1, R0, R0, R0   # 0x4c8e
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4c92
        MOV_P            R1, 1, R4, R0, R0   # 0x4c96
        MOVI             R0, 2   # 0x4c9a
        LD_GLOBAL        R2, R0, 28   # 0x4c9e
        C_SHLI           R12, 3   # 0x4ca2
        ADDI             R0, R12, 2820   # 0x4ca4
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x4ca8
        ADDI             R3, R12, 2816   # 0x4cac
        LD_GLOBAL_IDX    R12, R2, R3, 0, 0   # 0x4cb0
        C_ANDI           R1, 1   # 0x4cb4
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4cb6
        BRA_PRED         5, L4e08   # 0x4cba
        ADD              R2, R12, R0, R0   # 0x4cbe
L4cc2:  MULI             R0, R12, 40   # 0x4cc2
        MOVI             R1, 2   # 0x4cc6
        LD_GLOBAL        R1, R1, 28   # 0x4cca
        LD_GLOBAL_IDX    R3, R1, R0, 0, 4   # 0x4cce
        LD_LOCAL         R4, 32   # 0x4cd2
        FSUB             R3, R4, R3, R0   # 0x4cd6
        LD_GLOBAL_IDX    R4, R1, R0, 0, 0   # 0x4cda
        LD_LOCAL         R5, 36   # 0x4cde
        FSUB             R4, R5, R4, R0   # 0x4ce2
        LD_LOCAL         R5, 16   # 0x4ce6
        FMUL             R5, R5, R4, R0   # 0x4cea
        LD_LOCAL         R6, 24   # 0x4cee
        FFMA_ACC_F0      R5, R3, R6   # 0x4cf2
        LD_GLOBAL_IDX    R6, R1, R0, 0, 8   # 0x4cf4
        LD_LOCAL         R9, 28   # 0x4cf8
        FSUB             R6, R9, R6, R0   # 0x4cfc
        LD_LOCAL         R9, 20   # 0x4d00
        FFMA_F0          R9, R6, R9, R5   # 0x4d04
        C_FMUL           R4, R4   # 0x4d08
        FFMA_F0          R3, R3, R3, R4   # 0x4d0a
        FFMA_ACC_F0      R3, R6, R6   # 0x4d0e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4d10
        FNEG_F0          R1, R0, R0, R0   # 0x4d14
        FFMA_F0          R0, R0, R1, R3   # 0x4d18
        FNEG_F0          R0, R0, R0, R0   # 0x4d1c
        FFMA_ACC_F0      R0, R9, R9   # 0x4d20
        SETP_LT_F_NP     P1, R0, R7, R0   # 0x4d22
        PXOR             P1, 1, 0   # 0x4d26
        BRA_PRED         1, L4dfe   # 0x4d28
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x4d2c
        MOVI             R1, 24   # 0x4d30
        SEL              R1, 1, R1, R7, R0   # 0x4d34
        FMUL             R3, R0, R13, R0   # 0x4d38
        SEL              R3, 1, R3, R0, R0   # 0x4d3c
        AND              R4, R3, R14, R0   # 0x4d40
        SHRI             R3, R3, 23   # 0x4d44
        SUB              R1, R3, R1, R0   # 0x4d48
        ADDI             R1, R1, -127   # 0x4d4c
        ANDI             R3, R1, 1   # 0x4d50
        SHLI             R3, R3, 23   # 0x4d54
        C_OR             R3, R4   # 0x4d58
        C_ADD            R3, R8   # 0x4d5a
        RSQRT_F32        R4, R3, R0, R0   # 0x4d5c
        FMUL             R5, R3, R4, R0   # 0x4d60
        MOVI48           R7, 1056964608   # 0x4d64
        C_FMUL           R4, R7   # 0x4d6a
        FNEG_F0          R6, R5, R0, R0   # 0x4d6c
        FFMA_F0          R6, R6, R4, R7   # 0x4d70
        FFMA_ACC_F0      R5, R5, R6   # 0x4d74
        FNEG_F0          R7, R5, R0, R0   # 0x4d76
        FFMA_ACC_F0      R3, R7, R5   # 0x4d7a
        MOVI             R7, 0   # 0x4d7c
        FFMA_ACC_F0      R4, R4, R6   # 0x4d80
        FFMA_F0          R3, R3, R4, R5   # 0x4d82
        ANDI             R1, R1, 1022   # 0x4d86
        SHLI             R1, R1, 22   # 0x4d8a
        C_ADD            R1, R3   # 0x4d8e
        MOVI48           R5, 2139095040   # 0x4d90
        SETP_EQ_NP       P1, R0, R0, R5   # 0x4d96
        MOV_P            R1, 1, R0, R0, R0   # 0x4d9a
        AND              R3, R0, R10, R0   # 0x4d9e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x4da2
        MOV_P            R1, 1, R0, R0, R0   # 0x4da6
        SETP_LT_NPI      P1, R0, R0, 0   # 0x4daa
        SEL              R0, 1, R10, R1, R0   # 0x4dae
        SETP_NE_NPI      P1, R0, R3, 0   # 0x4db2
        MOV_P            R1, 1, R0, R0, R0   # 0x4db6
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x4dba
        MOV_P            R1, 1, R10, R0, R0   # 0x4dbe
        FNEG_F0          R0, R9, R0, R0   # 0x4dc2
        FSUB             R3, R1, R9, R0   # 0x4dc6
        FSUB             R0, R0, R1, R0   # 0x4dca
        MOVI48           R4, 953267991   # 0x4dce
        SETP_LE_F_NP     P1, R0, R0, R4   # 0x4dd4
        MOV_P            R0, 1, R3, R0, R0   # 0x4dd8
        SETP_LT_F_NP     P1, R0, R4, R0   # 0x4ddc
        LD_LOCAL         R3, 12   # 0x4de0
        SETP_LT_F_NP     P2, R0, R0, R3   # 0x4de4
        PAND             P1, 1, 2   # 0x4de8
        LD_LOCAL         R1, 40   # 0x4dea
        MOV_P            R1, 1, R12, R0, R0   # 0x4dee
        ST_LOCAL         R1, 40   # 0x4df2
        MOV_P            R3, 1, R0, R0, R0   # 0x4df6
        ST_LOCAL         R3, 12   # 0x4dfa
L4dfe:  C_ADDI           R12, 1   # 0x4dfe
        SETP_LT_NP       P1, R0, R12, R2   # 0x4e00
        BRA_PRED         1, L4cc2   # 0x4e04
L4e08:  LD_LOCAL         R0, 44   # 0x4e08
        C_ADDI           R0, 1   # 0x4e0c
        ST_LOCAL         R0, 44   # 0x4e0e
        LD_LOCAL         R0, 48   # 0x4e12
        ADDI             R0, R0, -1   # 0x4e16
        ST_LOCAL         R0, 48   # 0x4e1a
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4e1e
        BRA              L4c2a   # 0x4e22
L4e26:  MOVI48           R12, 4294967295   # 0x4e26
L4e2c:  SETP_NE_NPI      P1, R0, R12, -1   # 0x4e2c
        BRA_PRED         5, L4e38   # 0x4e30
L4e34:  BRA              L4a30   # 0x4e34
L4e38:  LD_LOCAL         R0, 16   # 0x4e38
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4e3c
        PXOR             P1, 1, 0   # 0x4e40
        BRA_PRED         1, L507e   # 0x4e42
        MOVI48           R0, 3212836864   # 0x4e46
        LD_LOCAL         R1, 36   # 0x4e4c
        FSUB             R2, R0, R1, R0   # 0x4e50
        ST_LOCAL         R2, 48   # 0x4e54
        LD_LOCAL         R12, 108   # 0x4e58
        SETP_LT_U_NP     P1, R0, R12, R11   # 0x4e5c
        ST_PRED_LOCAL    2, 224   # 0x4e60
        LD_LOCAL         R0, 144   # 0x4e64
        SEL              R0, 1, R0, R12, R0   # 0x4e68
        AND              R1, R0, R14, R0   # 0x4e6c
        OR               R6, R1, R8, R0   # 0x4e70
        RCP_F32          R1, R6, R0, R0   # 0x4e74
        FNEG_F0          R4, R6, R0, R0   # 0x4e78
        FFMA_F0          R3, R4, R1, R8   # 0x4e7c
        FFMA_ACC_F0      R1, R1, R3   # 0x4e80
        FABS_F0          R3, R2, R0, R0   # 0x4e82
        C_FMUL           R3, R13   # 0x4e86
        FFMA_F0          R5, R4, R1, R8   # 0x4e88
        FFMA_F0          R7, R1, R5, R1   # 0x4e8c
        AND              R1, R2, R10, R0   # 0x4e90
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x4e94
        ST_PRED_LOCAL    2, 228   # 0x4e98
        SEL              R5, 1, R3, R1, R0   # 0x4e9c
        AND              R3, R5, R14, R0   # 0x4ea0
        C_OR             R3, R8   # 0x4ea4
        FMUL             R8, R3, R7, R0   # 0x4ea6
        FFMA_F0          R9, R4, R8, R3   # 0x4eaa
        FFMA_F0          R7, R9, R7, R8   # 0x4eae
        ADDI             R8, R7, -1   # 0x4eb2
        FSUB             R9, R7, R8, R0   # 0x4eb6
        MOVI48           R2, 1056964608   # 0x4eba
        C_FMUL           R9, R2   # 0x4ec0
        FFMA_F0          R10, R4, R7, R3   # 0x4ec2
        FFMA_F0          R6, R6, R9, R10   # 0x4ec6
        ANDI             R9, R7, 1   # 0x4eca
        SETP_NE_NPI      P1, R0, R9, 0   # 0x4ece
        SEL              R9, 1, R8, R7, R0   # 0x4ed2
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4ed6
        SEL              R9, 2, R9, R7, R0   # 0x4eda
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x4ede
        MOV_P            R9, 2, R8, R0, R0   # 0x4ee2
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x4ee6
        SEL              R6, 2, R9, R7, R0   # 0x4eea
        ADDI             R8, R7, 1   # 0x4eee
        FSUB             R7, R8, R7, R0   # 0x4ef2
        C_FMUL           R7, R2   # 0x4ef6
        SEL              R9, 1, R8, R6, R0   # 0x4ef8
        FFMA_F0          R7, R4, R7, R10   # 0x4efc
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x4f00
        SEL              R9, 1, R9, R6, R0   # 0x4f04
        MOVI             R11, 0   # 0x4f08
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x4f0c
        MOV_P            R9, 1, R8, R0, R0   # 0x4f10
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x4f14
        MOV_P            R6, 1, R9, R0, R0   # 0x4f18
        SHRI             R7, R0, 23   # 0x4f1c
        MOVI             R0, 0   # 0x4f20
        MOVI             R2, 24   # 0x4f24
        LD_PRED_LOCAL    2, 224   # 0x4f28
        SEL              R8, 1, R2, R0, R0   # 0x4f2c
        SUB              R7, R8, R7, R0   # 0x4f30
        SHRI             R5, R5, 23   # 0x4f34
        LD_PRED_LOCAL    2, 228   # 0x4f38
        SEL              R8, 1, R2, R0, R0   # 0x4f3c
        C_SUB            R5, R8   # 0x4f40
        C_ADD            R5, R7   # 0x4f42
        SHRI             R7, R6, 23   # 0x4f44
        C_ADD            R5, R7   # 0x4f48
        MOVI             R9, 1   # 0x4f4a
        SUB              R7, R9, R5, R0   # 0x4f4e
        SETP_LT_NP       P1, R0, R2, R7   # 0x4f52
        ST_PRED_LOCAL    2, 224   # 0x4f56
        MOV_P            R7, 1, R2, R0, R0   # 0x4f5a
        FFMA_F0          R4, R4, R6, R3   # 0x4f5e
        C_AND            R6, R14   # 0x4f62
        ADDI             R3, R7, -1   # 0x4f64
        SHL              R3, R9, R3, R0   # 0x4f68
        SHL              R8, R9, R7, R0   # 0x4f6c
        ADDI             R8, R8, -1   # 0x4f70
        MOVI48           R2, 8388608   # 0x4f74
        OR               R9, R6, R2, R0   # 0x4f7a
        C_AND            R8, R9   # 0x4f7e
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x4f80
        ST_PRED_LOCAL    2, 228   # 0x4f84
        SETP_EQ_NP       P1, R0, R8, R3   # 0x4f88
        ST_PRED_LOCAL    2, 232   # 0x4f8c
        MOVI48           R8, 1065353216   # 0x4f90
        SHR              R3, R9, R7, R0   # 0x4f96
        MOVI48           R9, 2147483647   # 0x4f9a
        ANDI             R7, R3, 1   # 0x4fa0
        SETP_NE_NPI      P1, R0, R7, 0   # 0x4fa4
        ST_PRED_LOCAL    2, 236   # 0x4fa8
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x4fac
        ST_PRED_LOCAL    2, 240   # 0x4fb0
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x4fb4
        LD_PRED_LOCAL    4, 232   # 0x4fb8
        PAND             P1, 1, 2   # 0x4fbc
        LD_PRED_LOCAL    4, 236   # 0x4fbe
        POR              P1, 2, 1   # 0x4fc2
        LD_PRED_LOCAL    4, 228   # 0x4fc4
        PAND             P1, 2, 1   # 0x4fc8
        ADDI             R4, R5, -127   # 0x4fca
        SHLI             R5, R4, 23   # 0x4fce
        C_OR             R5, R6   # 0x4fd2
        LD_PRED_LOCAL    4, 224   # 0x4fd4
        POR              P1, 2, 1   # 0x4fd8
        C_ADD            R5, R8   # 0x4fda
        ADDI_P           R3, 1, R3, 1   # 0x4fdc
        LD_PRED_LOCAL    2, 224   # 0x4fe0
        MOV_P            R3, 1, R0, R0, R0   # 0x4fe4
        MOVI48           R2, 4294967169   # 0x4fe8
        SETP_LT_NP       P1, R0, R2, R4   # 0x4fee
        MOV_P            R3, 1, R5, R0, R0   # 0x4ff2
        LD_LOCAL         R2, 16   # 0x4ff6
        LD_LOCAL         R5, 48   # 0x4ffa
        C_XOR            R2, R5   # 0x4ffe
        MOVI48           R5, 2147483648   # 0x5000
        C_AND            R2, R5   # 0x5006
        MOVI             R5, 127   # 0x5008
        SETP_LT_NP       P1, R0, R5, R4   # 0x500c
        MOVI48           R5, 2139095040   # 0x5010
        MOV_P            R3, 1, R5, R0, R0   # 0x5016
        SETP_EQ_NP       P1, R0, R12, R5   # 0x501a
        MOV_P            R3, 1, R0, R0, R0   # 0x501e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5022
        MOV_P            R3, 2, R0, R0, R0   # 0x5026
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x502a
        MOV_P            R3, 2, R5, R0, R0   # 0x502e
        SETP_EQ_NP       P2, R0, R1, R5   # 0x5032
        MOV_P            R3, 2, R5, R0, R0   # 0x5036
        C_OR             R2, R3   # 0x503a
        SEL              R3, 1, R9, R2, R0   # 0x503c
        MOV_P            R2, 2, R3, R0, R0   # 0x5040
        OR               R3, R1, R12, R0   # 0x5044
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x5048
        ST_PRED_LOCAL    2, 224   # 0x504c
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x5050
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x5054
        MOV_P            R2, 1, R9, R0, R0   # 0x5058
        MOV_P            R2, 2, R9, R0, R0   # 0x505c
        LD_PRED_LOCAL    2, 224   # 0x5060
        MOV_P            R2, 1, R9, R0, R0   # 0x5064
        MOVI48           R3, 4294967295   # 0x5068
        LD_LOCAL         R1, 12   # 0x506e
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x5072
        BRA_PRED         1, L52aa   # 0x5076
        BRA              L52b0   # 0x507a
L507e:  LD_LOCAL         R12, 108   # 0x507e
        SETP_LT_U_NP     P1, R0, R12, R11   # 0x5082
        ST_PRED_LOCAL    2, 224   # 0x5086
        LD_LOCAL         R0, 144   # 0x508a
        SEL              R0, 1, R0, R12, R0   # 0x508e
        AND              R1, R0, R14, R0   # 0x5092
        OR               R6, R1, R8, R0   # 0x5096
        RCP_F32          R1, R6, R0, R0   # 0x509a
        FNEG_F0          R4, R6, R0, R0   # 0x509e
        FFMA_F0          R2, R4, R1, R8   # 0x50a2
        FFMA_ACC_F0      R1, R1, R2   # 0x50a6
        LD_LOCAL         R2, 36   # 0x50a8
        FSUB             R2, R8, R2, R0   # 0x50ac
        ST_LOCAL         R2, 48   # 0x50b0
        FABS_F0          R3, R2, R0, R0   # 0x50b4
        C_FMUL           R3, R13   # 0x50b8
        FFMA_F0          R5, R4, R1, R8   # 0x50ba
        FFMA_F0          R7, R1, R5, R1   # 0x50be
        AND              R1, R2, R10, R0   # 0x50c2
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x50c6
        ST_PRED_LOCAL    2, 228   # 0x50ca
        SEL              R5, 1, R3, R1, R0   # 0x50ce
        AND              R3, R5, R14, R0   # 0x50d2
        C_OR             R3, R8   # 0x50d6
        FMUL             R8, R3, R7, R0   # 0x50d8
        FFMA_F0          R9, R4, R8, R3   # 0x50dc
        FFMA_F0          R7, R9, R7, R8   # 0x50e0
        ADDI             R8, R7, -1   # 0x50e4
        FSUB             R9, R7, R8, R0   # 0x50e8
        MOVI48           R2, 1056964608   # 0x50ec
        C_FMUL           R9, R2   # 0x50f2
        FFMA_F0          R10, R4, R7, R3   # 0x50f4
        FFMA_F0          R6, R6, R9, R10   # 0x50f8
        ANDI             R9, R7, 1   # 0x50fc
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5100
        SEL              R9, 1, R8, R7, R0   # 0x5104
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5108
        SEL              R9, 2, R9, R7, R0   # 0x510c
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5110
        MOV_P            R9, 2, R8, R0, R0   # 0x5114
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5118
        SEL              R6, 2, R9, R7, R0   # 0x511c
        ADDI             R8, R7, 1   # 0x5120
        FSUB             R7, R8, R7, R0   # 0x5124
        C_FMUL           R7, R2   # 0x5128
        SEL              R9, 1, R8, R6, R0   # 0x512a
        FFMA_F0          R7, R4, R7, R10   # 0x512e
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5132
        SEL              R9, 1, R9, R6, R0   # 0x5136
        MOVI             R11, 0   # 0x513a
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x513e
        MOV_P            R9, 1, R8, R0, R0   # 0x5142
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x5146
        MOV_P            R6, 1, R9, R0, R0   # 0x514a
        SHRI             R0, R0, 23   # 0x514e
        MOVI             R2, 24   # 0x5152
        LD_PRED_LOCAL    2, 224   # 0x5156
        SEL              R7, 1, R2, R11, R0   # 0x515a
        SUB              R0, R7, R0, R0   # 0x515e
        SHRI             R5, R5, 23   # 0x5162
        LD_PRED_LOCAL    2, 228   # 0x5166
        SEL              R7, 1, R2, R11, R0   # 0x516a
        C_SUB            R5, R7   # 0x516e
        C_ADD            R0, R5   # 0x5170
        SHRI             R5, R6, 23   # 0x5172
        C_ADD            R5, R0   # 0x5176
        MOVI             R0, 1   # 0x5178
        SUB              R7, R0, R5, R0   # 0x517c
        SETP_LT_NP       P1, R0, R2, R7   # 0x5180
        ST_PRED_LOCAL    2, 224   # 0x5184
        MOV_P            R7, 1, R2, R0, R0   # 0x5188
        FFMA_F0          R4, R4, R6, R3   # 0x518c
        C_AND            R6, R14   # 0x5190
        ADDI             R3, R7, -1   # 0x5192
        SHL              R3, R0, R3, R0   # 0x5196
        SHL              R8, R0, R7, R0   # 0x519a
        ADDI             R8, R8, -1   # 0x519e
        MOVI48           R2, 8388608   # 0x51a2
        OR               R9, R6, R2, R0   # 0x51a8
        C_AND            R8, R9   # 0x51ac
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x51ae
        ST_PRED_LOCAL    2, 228   # 0x51b2
        SETP_EQ_NP       P1, R0, R8, R3   # 0x51b6
        ST_PRED_LOCAL    2, 232   # 0x51ba
        MOVI48           R8, 1065353216   # 0x51be
        SHR              R3, R9, R7, R0   # 0x51c4
        MOVI48           R9, 2147483647   # 0x51c8
        ANDI             R7, R3, 1   # 0x51ce
        SETP_NE_NPI      P1, R0, R7, 0   # 0x51d2
        ST_PRED_LOCAL    2, 236   # 0x51d6
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x51da
        ST_PRED_LOCAL    2, 240   # 0x51de
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x51e2
        LD_PRED_LOCAL    4, 232   # 0x51e6
        PAND             P1, 1, 2   # 0x51ea
        LD_PRED_LOCAL    4, 236   # 0x51ec
        POR              P1, 2, 1   # 0x51f0
        LD_PRED_LOCAL    4, 228   # 0x51f2
        PAND             P1, 2, 1   # 0x51f6
        ADDI             R4, R5, -127   # 0x51f8
        SHLI             R5, R4, 23   # 0x51fc
        C_OR             R5, R6   # 0x5200
        LD_PRED_LOCAL    4, 224   # 0x5202
        POR              P1, 2, 1   # 0x5206
        C_ADD            R5, R8   # 0x5208
        ADDI_P           R3, 1, R3, 1   # 0x520a
        LD_PRED_LOCAL    2, 224   # 0x520e
        MOV_P            R3, 1, R11, R0, R0   # 0x5212
        MOVI48           R2, 4294967169   # 0x5216
        SETP_LT_NP       P1, R0, R2, R4   # 0x521c
        MOV_P            R3, 1, R5, R0, R0   # 0x5220
        MOVI             R2, 127   # 0x5224
        SETP_LT_NP       P1, R0, R2, R4   # 0x5228
        MOVI48           R5, 2139095040   # 0x522c
        MOV_P            R3, 1, R5, R0, R0   # 0x5232
        SETP_EQ_NP       P1, R0, R12, R5   # 0x5236
        MOV_P            R3, 1, R11, R0, R0   # 0x523a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x523e
        MOV_P            R3, 2, R11, R0, R0   # 0x5242
        LD_LOCAL         R2, 16   # 0x5246
        LD_LOCAL         R4, 48   # 0x524a
        C_XOR            R2, R4   # 0x524e
        MOVI48           R4, 2147483648   # 0x5250
        C_AND            R2, R4   # 0x5256
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5258
        MOV_P            R3, 2, R5, R0, R0   # 0x525c
        SETP_EQ_NP       P2, R0, R1, R5   # 0x5260
        MOV_P            R3, 2, R5, R0, R0   # 0x5264
        C_OR             R2, R3   # 0x5268
        SEL              R3, 1, R9, R2, R0   # 0x526a
        MOV_P            R2, 2, R3, R0, R0   # 0x526e
        OR               R3, R1, R12, R0   # 0x5272
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x5276
        ST_PRED_LOCAL    2, 224   # 0x527a
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x527e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x5282
        MOV_P            R2, 1, R9, R0, R0   # 0x5286
        MOV_P            R2, 2, R9, R0, R0   # 0x528a
        LD_PRED_LOCAL    2, 224   # 0x528e
        MOV_P            R2, 1, R9, R0, R0   # 0x5292
        LD_LOCAL         R1, 12   # 0x5296
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x529a
        PXOR             P1, 1, 0   # 0x529e
        MOVI48           R3, 4294967295   # 0x52a0
        BRA_PRED         1, L52b0   # 0x52a6
L52aa:  ST_LOCAL         R2, 12   # 0x52aa
        C_MOV            R3, R0   # 0x52ae
L52b0:  ST_LOCAL         R3, 48   # 0x52b0
        LD_LOCAL         R0, 24   # 0x52b4
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x52b8
        PXOR             P1, 1, 0   # 0x52bc
        BRA_PRED         1, L5508   # 0x52be
        MOVI48           R0, 3212836864   # 0x52c2
        LD_LOCAL         R1, 32   # 0x52c8
        FSUB             R5, R0, R1, R0   # 0x52cc
        MOVI48           R0, 8388608   # 0x52d0
        LD_LOCAL         R2, 92   # 0x52d6
        SETP_LT_U_NP     P1, R0, R2, R0   # 0x52da
        ST_PRED_LOCAL    2, 224   # 0x52de
        MOVI48           R10, 8388608   # 0x52e2
        LD_LOCAL         R0, 140   # 0x52e8
        SEL              R3, 1, R0, R2, R0   # 0x52ec
        AND              R1, R3, R14, R0   # 0x52f0
        OR               R6, R1, R8, R0   # 0x52f4
        RCP_F32          R1, R6, R0, R0   # 0x52f8
        FNEG_F0          R2, R6, R0, R0   # 0x52fc
        FFMA_F0          R4, R2, R1, R8   # 0x5300
        FFMA_ACC_F0      R1, R1, R4   # 0x5304
        C_MOV            R0, R5   # 0x5306
        ST_LOCAL         R0, 52   # 0x5308
        FABS_F0          R4, R0, R0, R0   # 0x530c
        C_FMUL           R4, R13   # 0x5310
        FFMA_F0          R5, R2, R1, R8   # 0x5312
        FFMA_F0          R7, R1, R5, R1   # 0x5316
        AND              R1, R0, R9, R0   # 0x531a
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x531e
        ST_PRED_LOCAL    2, 228   # 0x5322
        SEL              R5, 1, R4, R1, R0   # 0x5326
        AND              R4, R5, R14, R0   # 0x532a
        C_OR             R4, R8   # 0x532e
        FMUL             R8, R4, R7, R0   # 0x5330
        FFMA_F0          R9, R2, R8, R4   # 0x5334
        FFMA_F0          R7, R9, R7, R8   # 0x5338
        ADDI             R8, R7, -1   # 0x533c
        FSUB             R9, R7, R8, R0   # 0x5340
        MOVI48           R0, 1056964608   # 0x5344
        C_FMUL           R9, R0   # 0x534a
        FFMA_F0          R10, R2, R7, R4   # 0x534c
        FFMA_F0          R6, R6, R9, R10   # 0x5350
        ANDI             R9, R7, 1   # 0x5354
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5358
        SEL              R9, 1, R8, R7, R0   # 0x535c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5360
        SEL              R9, 2, R9, R7, R0   # 0x5364
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5368
        MOV_P            R9, 2, R8, R0, R0   # 0x536c
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5370
        SEL              R6, 2, R9, R7, R0   # 0x5374
        ADDI             R8, R7, 1   # 0x5378
        FSUB             R7, R8, R7, R0   # 0x537c
        C_FMUL           R7, R0   # 0x5380
        SEL              R9, 1, R8, R6, R0   # 0x5382
        FFMA_F0          R7, R2, R7, R10   # 0x5386
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x538a
        MOVI48           R11, 2147483647   # 0x538e
        SEL              R9, 1, R9, R6, R0   # 0x5394
        MOVI             R12, 0   # 0x5398
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x539c
        MOV_P            R9, 1, R8, R0, R0   # 0x53a0
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x53a4
        MOV_P            R6, 1, R9, R0, R0   # 0x53a8
        SHRI             R3, R3, 23   # 0x53ac
        MOVI             R0, 24   # 0x53b0
        LD_PRED_LOCAL    2, 224   # 0x53b4
        SEL              R7, 1, R0, R12, R0   # 0x53b8
        SUB              R3, R7, R3, R0   # 0x53bc
        SHRI             R5, R5, 23   # 0x53c0
        LD_PRED_LOCAL    2, 228   # 0x53c4
        SEL              R7, 1, R0, R12, R0   # 0x53c8
        C_SUB            R5, R7   # 0x53cc
        C_ADD            R3, R5   # 0x53ce
        SHRI             R5, R6, 23   # 0x53d0
        C_ADD            R3, R5   # 0x53d4
        MOVI             R8, 1   # 0x53d6
        SUB              R5, R8, R3, R0   # 0x53da
        SETP_LT_NP       P1, R0, R0, R5   # 0x53de
        ST_PRED_LOCAL    2, 224   # 0x53e2
        MOV_P            R5, 1, R0, R0, R0   # 0x53e6
        FFMA_ACC_F0      R4, R2, R6   # 0x53ea
        C_AND            R6, R14   # 0x53ec
        ADDI             R2, R5, -1   # 0x53ee
        SHL              R2, R8, R2, R0   # 0x53f2
        SHL              R7, R8, R5, R0   # 0x53f6
        ADDI             R7, R7, -1   # 0x53fa
        MOVI48           R0, 8388608   # 0x53fe
        OR               R8, R6, R0, R0   # 0x5404
        C_AND            R7, R8   # 0x5408
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x540a
        ST_PRED_LOCAL    2, 228   # 0x540e
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5412
        ST_PRED_LOCAL    2, 232   # 0x5416
        MOVI             R7, 0   # 0x541a
        SHR              R2, R8, R5, R0   # 0x541e
        MOVI48           R8, 1065353216   # 0x5422
        ANDI             R5, R2, 1   # 0x5428
        SETP_NE_NPI      P1, R0, R5, 0   # 0x542c
        ST_PRED_LOCAL    2, 236   # 0x5430
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5434
        ST_PRED_LOCAL    2, 240   # 0x5438
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x543c
        LD_PRED_LOCAL    4, 232   # 0x5440
        PAND             P1, 1, 2   # 0x5444
        LD_PRED_LOCAL    4, 236   # 0x5446
        POR              P1, 2, 1   # 0x544a
        LD_PRED_LOCAL    4, 228   # 0x544c
        PAND             P1, 2, 1   # 0x5450
        ADDI             R3, R3, -127   # 0x5452
        SHLI             R4, R3, 23   # 0x5456
        C_OR             R4, R6   # 0x545a
        LD_PRED_LOCAL    4, 224   # 0x545c
        POR              P1, 2, 1   # 0x5460
        C_ADD            R4, R8   # 0x5462
        ADDI_P           R2, 1, R2, 1   # 0x5464
        LD_PRED_LOCAL    2, 224   # 0x5468
        MOV_P            R2, 1, R7, R0, R0   # 0x546c
        MOVI48           R0, 4294967169   # 0x5470
        SETP_LT_NP       P1, R0, R0, R3   # 0x5476
        MOV_P            R2, 1, R4, R0, R0   # 0x547a
        MOVI             R0, 127   # 0x547e
        SETP_LT_NP       P1, R0, R0, R3   # 0x5482
        MOVI48           R4, 2139095040   # 0x5486
        MOV_P            R2, 1, R4, R0, R0   # 0x548c
        LD_LOCAL         R5, 92   # 0x5490
        SETP_EQ_NP       P1, R0, R5, R4   # 0x5494
        MOV_P            R2, 1, R7, R0, R0   # 0x5498
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x549c
        MOV_P            R2, 2, R7, R0, R0   # 0x54a0
        LD_LOCAL         R0, 24   # 0x54a4
        LD_LOCAL         R3, 52   # 0x54a8
        C_XOR            R0, R3   # 0x54ac
        MOVI48           R3, 2147483648   # 0x54ae
        C_AND            R0, R3   # 0x54b4
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x54b6
        MOV_P            R2, 2, R4, R0, R0   # 0x54ba
        SETP_EQ_NP       P2, R0, R1, R4   # 0x54be
        MOV_P            R2, 2, R4, R0, R0   # 0x54c2
        C_OR             R2, R0   # 0x54c6
        SEL              R0, 1, R11, R2, R0   # 0x54c8
        MOV_P            R2, 2, R0, R0, R0   # 0x54cc
        OR               R0, R1, R5, R0   # 0x54d0
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x54d4
        ST_PRED_LOCAL    2, 224   # 0x54d8
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x54dc
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x54e0
        MOV_P            R2, 1, R11, R0, R0   # 0x54e4
        MOV_P            R2, 2, R11, R0, R0   # 0x54e8
        LD_PRED_LOCAL    2, 224   # 0x54ec
        MOV_P            R2, 1, R11, R0, R0   # 0x54f0
        MOVI             R0, 2   # 0x54f4
        LD_LOCAL         R1, 12   # 0x54f8
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x54fc
        BRA_PRED         1, L5744   # 0x5500
        BRA              L574c   # 0x5504
L5508:  MOVI48           R0, 8388608   # 0x5508
        LD_LOCAL         R1, 92   # 0x550e
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x5512
        ST_PRED_LOCAL    2, 224   # 0x5516
        MOVI48           R10, 8388608   # 0x551a
        LD_LOCAL         R0, 140   # 0x5520
        SEL              R3, 1, R0, R1, R0   # 0x5524
        AND              R0, R3, R14, R0   # 0x5528
        OR               R6, R0, R8, R0   # 0x552c
        RCP_F32          R0, R6, R0, R0   # 0x5530
        FNEG_F0          R2, R6, R0, R0   # 0x5534
        FFMA_F0          R1, R2, R0, R8   # 0x5538
        FFMA_ACC_F0      R0, R0, R1   # 0x553c
        LD_LOCAL         R1, 32   # 0x553e
        FSUB             R1, R8, R1, R0   # 0x5542
        ST_LOCAL         R1, 52   # 0x5546
        FABS_F0          R4, R1, R0, R0   # 0x554a
        C_FMUL           R4, R13   # 0x554e
        FFMA_F0          R5, R2, R0, R8   # 0x5550
        FFMA_F0          R7, R0, R5, R0   # 0x5554
        AND              R0, R1, R9, R0   # 0x5558
        SETP_LT_U_NP     P1, R0, R0, R10   # 0x555c
        ST_PRED_LOCAL    2, 228   # 0x5560
        SEL              R5, 1, R4, R0, R0   # 0x5564
        AND              R4, R5, R14, R0   # 0x5568
        C_OR             R4, R8   # 0x556c
        FMUL             R8, R4, R7, R0   # 0x556e
        FFMA_F0          R9, R2, R8, R4   # 0x5572
        FFMA_F0          R7, R9, R7, R8   # 0x5576
        ADDI             R8, R7, -1   # 0x557a
        FSUB             R9, R7, R8, R0   # 0x557e
        MOVI48           R1, 1056964608   # 0x5582
        C_FMUL           R9, R1   # 0x5588
        FFMA_F0          R10, R2, R7, R4   # 0x558a
        FFMA_F0          R6, R6, R9, R10   # 0x558e
        ANDI             R9, R7, 1   # 0x5592
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5596
        SEL              R9, 1, R8, R7, R0   # 0x559a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x559e
        SEL              R9, 2, R9, R7, R0   # 0x55a2
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x55a6
        MOV_P            R9, 2, R8, R0, R0   # 0x55aa
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x55ae
        SEL              R6, 2, R9, R7, R0   # 0x55b2
        ADDI             R8, R7, 1   # 0x55b6
        FSUB             R7, R8, R7, R0   # 0x55ba
        C_FMUL           R7, R1   # 0x55be
        SEL              R9, 1, R8, R6, R0   # 0x55c0
        FFMA_F0          R7, R2, R7, R10   # 0x55c4
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x55c8
        MOVI48           R11, 2147483647   # 0x55cc
        SEL              R9, 1, R9, R6, R0   # 0x55d2
        MOVI             R12, 0   # 0x55d6
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x55da
        MOV_P            R9, 1, R8, R0, R0   # 0x55de
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x55e2
        MOV_P            R6, 1, R9, R0, R0   # 0x55e6
        SHRI             R3, R3, 23   # 0x55ea
        MOVI             R1, 24   # 0x55ee
        LD_PRED_LOCAL    2, 224   # 0x55f2
        SEL              R7, 1, R1, R12, R0   # 0x55f6
        SUB              R3, R7, R3, R0   # 0x55fa
        SHRI             R5, R5, 23   # 0x55fe
        LD_PRED_LOCAL    2, 228   # 0x5602
        SEL              R7, 1, R1, R12, R0   # 0x5606
        C_SUB            R5, R7   # 0x560a
        C_ADD            R3, R5   # 0x560c
        SHRI             R5, R6, 23   # 0x560e
        C_ADD            R3, R5   # 0x5612
        MOVI             R8, 1   # 0x5614
        SUB              R5, R8, R3, R0   # 0x5618
        SETP_LT_NP       P1, R0, R1, R5   # 0x561c
        ST_PRED_LOCAL    2, 224   # 0x5620
        MOV_P            R5, 1, R1, R0, R0   # 0x5624
        FFMA_ACC_F0      R4, R2, R6   # 0x5628
        C_AND            R6, R14   # 0x562a
        ADDI             R2, R5, -1   # 0x562c
        SHL              R2, R8, R2, R0   # 0x5630
        SHL              R7, R8, R5, R0   # 0x5634
        ADDI             R7, R7, -1   # 0x5638
        MOVI48           R1, 8388608   # 0x563c
        OR               R8, R6, R1, R0   # 0x5642
        C_AND            R7, R8   # 0x5646
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5648
        ST_PRED_LOCAL    2, 228   # 0x564c
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5650
        ST_PRED_LOCAL    2, 232   # 0x5654
        MOVI             R7, 0   # 0x5658
        SHR              R2, R8, R5, R0   # 0x565c
        MOVI48           R8, 1065353216   # 0x5660
        ANDI             R5, R2, 1   # 0x5666
        SETP_NE_NPI      P1, R0, R5, 0   # 0x566a
        ST_PRED_LOCAL    2, 236   # 0x566e
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5672
        ST_PRED_LOCAL    2, 240   # 0x5676
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x567a
        LD_PRED_LOCAL    4, 232   # 0x567e
        PAND             P1, 1, 2   # 0x5682
        LD_PRED_LOCAL    4, 236   # 0x5684
        POR              P1, 2, 1   # 0x5688
        LD_PRED_LOCAL    4, 228   # 0x568a
        PAND             P1, 2, 1   # 0x568e
        ADDI             R3, R3, -127   # 0x5690
        SHLI             R4, R3, 23   # 0x5694
        C_OR             R4, R6   # 0x5698
        LD_PRED_LOCAL    4, 224   # 0x569a
        POR              P1, 2, 1   # 0x569e
        C_ADD            R4, R8   # 0x56a0
        ADDI_P           R2, 1, R2, 1   # 0x56a2
        LD_PRED_LOCAL    2, 224   # 0x56a6
        MOV_P            R2, 1, R7, R0, R0   # 0x56aa
        MOVI48           R1, 4294967169   # 0x56ae
        SETP_LT_NP       P1, R0, R1, R3   # 0x56b4
        MOV_P            R2, 1, R4, R0, R0   # 0x56b8
        MOVI             R1, 127   # 0x56bc
        SETP_LT_NP       P1, R0, R1, R3   # 0x56c0
        MOVI48           R4, 2139095040   # 0x56c4
        MOV_P            R2, 1, R4, R0, R0   # 0x56ca
        LD_LOCAL         R5, 92   # 0x56ce
        SETP_EQ_NP       P1, R0, R5, R4   # 0x56d2
        MOV_P            R2, 1, R7, R0, R0   # 0x56d6
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x56da
        MOV_P            R2, 2, R7, R0, R0   # 0x56de
        LD_LOCAL         R1, 24   # 0x56e2
        LD_LOCAL         R3, 52   # 0x56e6
        C_XOR            R1, R3   # 0x56ea
        MOVI48           R3, 2147483648   # 0x56ec
        C_AND            R1, R3   # 0x56f2
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x56f4
        MOV_P            R2, 2, R4, R0, R0   # 0x56f8
        SETP_EQ_NP       P2, R0, R0, R4   # 0x56fc
        MOV_P            R2, 2, R4, R0, R0   # 0x5700
        C_OR             R2, R1   # 0x5704
        SEL              R1, 1, R11, R2, R0   # 0x5706
        MOV_P            R2, 2, R1, R0, R0   # 0x570a
        OR               R1, R0, R5, R0   # 0x570e
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x5712
        ST_PRED_LOCAL    2, 224   # 0x5716
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x571a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x571e
        MOV_P            R2, 1, R11, R0, R0   # 0x5722
        MOV_P            R2, 2, R11, R0, R0   # 0x5726
        LD_PRED_LOCAL    2, 224   # 0x572a
        MOV_P            R2, 1, R11, R0, R0   # 0x572e
        LD_LOCAL         R0, 12   # 0x5732
        SETP_LT_F_NP     P1, R0, R2, R0   # 0x5736
        PXOR             P1, 1, 0   # 0x573a
        MOVI             R0, 3   # 0x573c
        BRA_PRED         1, L574c   # 0x5740
L5744:  ST_LOCAL         R2, 12   # 0x5744
        ST_LOCAL         R0, 48   # 0x5748
L574c:  LD_LOCAL         R0, 20   # 0x574c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5750
        PXOR             P1, 1, 0   # 0x5754
        BRA_PRED         1, L59a0   # 0x5756
        MOVI48           R0, 3212836864   # 0x575a
        LD_LOCAL         R1, 28   # 0x5760
        FSUB             R5, R0, R1, R0   # 0x5764
        MOVI48           R0, 8388608   # 0x5768
        LD_LOCAL         R12, 104   # 0x576e
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x5772
        ST_PRED_LOCAL    2, 224   # 0x5776
        MOVI48           R9, 8388608   # 0x577a
        LD_LOCAL         R0, 136   # 0x5780
        SEL              R3, 1, R0, R12, R0   # 0x5784
        AND              R1, R3, R14, R0   # 0x5788
        OR               R6, R1, R8, R0   # 0x578c
        RCP_F32          R1, R6, R0, R0   # 0x5790
        FNEG_F0          R2, R6, R0, R0   # 0x5794
        FFMA_F0          R4, R2, R1, R8   # 0x5798
        FFMA_ACC_F0      R1, R1, R4   # 0x579c
        C_MOV            R0, R5   # 0x579e
        ST_LOCAL         R0, 52   # 0x57a0
        FABS_F0          R4, R0, R0, R0   # 0x57a4
        C_FMUL           R4, R13   # 0x57a8
        FFMA_F0          R5, R2, R1, R8   # 0x57aa
        FFMA_F0          R7, R1, R5, R1   # 0x57ae
        AND              R1, R0, R11, R0   # 0x57b2
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x57b6
        ST_PRED_LOCAL    2, 228   # 0x57ba
        SEL              R5, 1, R4, R1, R0   # 0x57be
        AND              R4, R5, R14, R0   # 0x57c2
        C_OR             R4, R8   # 0x57c6
        FMUL             R8, R4, R7, R0   # 0x57c8
        FFMA_F0          R9, R2, R8, R4   # 0x57cc
        FFMA_F0          R7, R9, R7, R8   # 0x57d0
        ADDI             R8, R7, -1   # 0x57d4
        FSUB             R9, R7, R8, R0   # 0x57d8
        MOVI48           R0, 1056964608   # 0x57dc
        C_FMUL           R9, R0   # 0x57e2
        FFMA_F0          R10, R2, R7, R4   # 0x57e4
        FFMA_F0          R6, R6, R9, R10   # 0x57e8
        ANDI             R9, R7, 1   # 0x57ec
        SETP_NE_NPI      P1, R0, R9, 0   # 0x57f0
        SEL              R9, 1, R8, R7, R0   # 0x57f4
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x57f8
        SEL              R9, 2, R9, R7, R0   # 0x57fc
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5800
        MOV_P            R9, 2, R8, R0, R0   # 0x5804
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5808
        SEL              R6, 2, R9, R7, R0   # 0x580c
        ADDI             R8, R7, 1   # 0x5810
        FSUB             R7, R8, R7, R0   # 0x5814
        C_FMUL           R7, R0   # 0x5818
        SEL              R9, 1, R8, R6, R0   # 0x581a
        FFMA_F0          R7, R2, R7, R10   # 0x581e
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5822
        MOVI48           R11, 2147483647   # 0x5826
        SEL              R9, 1, R9, R6, R0   # 0x582c
        MOVI             R0, 0   # 0x5830
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x5834
        MOV_P            R9, 1, R8, R0, R0   # 0x5838
        SETP_LT_F_NP     P1, R0, R0, R10   # 0x583c
        MOV_P            R6, 1, R9, R0, R0   # 0x5840
        SHRI             R3, R3, 23   # 0x5844
        MOVI             R10, 24   # 0x5848
        LD_PRED_LOCAL    2, 224   # 0x584c
        SEL              R7, 1, R10, R0, R0   # 0x5850
        SUB              R3, R7, R3, R0   # 0x5854
        SHRI             R5, R5, 23   # 0x5858
        LD_PRED_LOCAL    2, 228   # 0x585c
        SEL              R7, 1, R10, R0, R0   # 0x5860
        C_SUB            R5, R7   # 0x5864
        C_ADD            R3, R5   # 0x5866
        SHRI             R5, R6, 23   # 0x5868
        C_ADD            R3, R5   # 0x586c
        MOVI             R0, 1   # 0x586e
        SUB              R5, R0, R3, R0   # 0x5872
        SETP_LT_NP       P1, R0, R10, R5   # 0x5876
        ST_PRED_LOCAL    2, 224   # 0x587a
        MOV_P            R5, 1, R10, R0, R0   # 0x587e
        FFMA_ACC_F0      R4, R2, R6   # 0x5882
        C_AND            R6, R14   # 0x5884
        ADDI             R2, R5, -1   # 0x5886
        SHL              R2, R0, R2, R0   # 0x588a
        SHL              R7, R0, R5, R0   # 0x588e
        ADDI             R7, R7, -1   # 0x5892
        MOVI48           R0, 8388608   # 0x5896
        OR               R8, R6, R0, R0   # 0x589c
        C_AND            R7, R8   # 0x58a0
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x58a2
        ST_PRED_LOCAL    2, 228   # 0x58a6
        SETP_EQ_NP       P1, R0, R7, R2   # 0x58aa
        ST_PRED_LOCAL    2, 232   # 0x58ae
        MOVI             R7, 0   # 0x58b2
        SHR              R2, R8, R5, R0   # 0x58b6
        MOVI48           R0, 1065353216   # 0x58ba
        ANDI             R5, R2, 1   # 0x58c0
        SETP_NE_NPI      P1, R0, R5, 0   # 0x58c4
        ST_PRED_LOCAL    2, 236   # 0x58c8
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x58cc
        ST_PRED_LOCAL    2, 240   # 0x58d0
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x58d4
        LD_PRED_LOCAL    4, 232   # 0x58d8
        PAND             P1, 1, 2   # 0x58dc
        LD_PRED_LOCAL    4, 236   # 0x58de
        POR              P1, 2, 1   # 0x58e2
        LD_PRED_LOCAL    4, 228   # 0x58e4
        PAND             P1, 2, 1   # 0x58e8
        ADDI             R3, R3, -127   # 0x58ea
        SHLI             R4, R3, 23   # 0x58ee
        C_OR             R4, R6   # 0x58f2
        LD_PRED_LOCAL    4, 224   # 0x58f4
        POR              P1, 2, 1   # 0x58f8
        C_ADD            R4, R0   # 0x58fa
        ADDI_P           R2, 1, R2, 1   # 0x58fc
        LD_PRED_LOCAL    2, 224   # 0x5900
        MOV_P            R2, 1, R7, R0, R0   # 0x5904
        MOVI48           R0, 4294967169   # 0x5908
        SETP_LT_NP       P1, R0, R0, R3   # 0x590e
        MOV_P            R2, 1, R4, R0, R0   # 0x5912
        MOVI             R0, 127   # 0x5916
        SETP_LT_NP       P1, R0, R0, R3   # 0x591a
        MOVI48           R4, 2139095040   # 0x591e
        MOV_P            R2, 1, R4, R0, R0   # 0x5924
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5928
        MOV_P            R2, 1, R7, R0, R0   # 0x592c
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5930
        MOV_P            R2, 2, R7, R0, R0   # 0x5934
        LD_LOCAL         R0, 20   # 0x5938
        LD_LOCAL         R3, 52   # 0x593c
        C_XOR            R0, R3   # 0x5940
        MOVI48           R3, 2147483648   # 0x5942
        C_AND            R0, R3   # 0x5948
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x594a
        MOV_P            R2, 2, R4, R0, R0   # 0x594e
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5952
        MOV_P            R2, 2, R4, R0, R0   # 0x5956
        C_OR             R0, R2   # 0x595a
        SEL              R2, 1, R11, R0, R0   # 0x595c
        MOV_P            R0, 2, R2, R0, R0   # 0x5960
        OR               R2, R1, R12, R0   # 0x5964
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5968
        ST_PRED_LOCAL    2, 224   # 0x596c
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5970
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5974
        MOV_P            R0, 1, R11, R0, R0   # 0x5978
        MOV_P            R0, 2, R11, R0, R0   # 0x597c
        LD_PRED_LOCAL    2, 224   # 0x5980
        MOV_P            R0, 1, R11, R0, R0   # 0x5984
        MOVI             R1, 4   # 0x5988
        LD_LOCAL         R2, 12   # 0x598c
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x5990
        LD_LOCAL         R2, 48   # 0x5994
        BRA_PRED         1, L5be4   # 0x5998
        BRA              L5bea   # 0x599c
L59a0:  MOVI48           R0, 1082130432   # 0x59a0
        LD_LOCAL         R1, 28   # 0x59a6
        FSUB             R5, R0, R1, R0   # 0x59aa
        MOVI48           R0, 8388608   # 0x59ae
        LD_LOCAL         R12, 104   # 0x59b4
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x59b8
        ST_PRED_LOCAL    2, 224   # 0x59bc
        MOVI48           R9, 8388608   # 0x59c0
        LD_LOCAL         R0, 136   # 0x59c6
        SEL              R3, 1, R0, R12, R0   # 0x59ca
        AND              R1, R3, R14, R0   # 0x59ce
        OR               R6, R1, R8, R0   # 0x59d2
        RCP_F32          R1, R6, R0, R0   # 0x59d6
        FNEG_F0          R2, R6, R0, R0   # 0x59da
        FFMA_F0          R4, R2, R1, R8   # 0x59de
        FFMA_ACC_F0      R1, R1, R4   # 0x59e2
        C_MOV            R0, R5   # 0x59e4
        ST_LOCAL         R0, 52   # 0x59e6
        FABS_F0          R4, R0, R0, R0   # 0x59ea
        C_FMUL           R4, R13   # 0x59ee
        FFMA_F0          R5, R2, R1, R8   # 0x59f0
        FFMA_F0          R7, R1, R5, R1   # 0x59f4
        AND              R1, R0, R11, R0   # 0x59f8
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x59fc
        ST_PRED_LOCAL    2, 228   # 0x5a00
        SEL              R5, 1, R4, R1, R0   # 0x5a04
        AND              R4, R5, R14, R0   # 0x5a08
        C_OR             R4, R8   # 0x5a0c
        FMUL             R8, R4, R7, R0   # 0x5a0e
        FFMA_F0          R9, R2, R8, R4   # 0x5a12
        FFMA_F0          R7, R9, R7, R8   # 0x5a16
        ADDI             R8, R7, -1   # 0x5a1a
        FSUB             R9, R7, R8, R0   # 0x5a1e
        MOVI48           R0, 1056964608   # 0x5a22
        C_FMUL           R9, R0   # 0x5a28
        FFMA_F0          R10, R2, R7, R4   # 0x5a2a
        FFMA_F0          R6, R6, R9, R10   # 0x5a2e
        ANDI             R9, R7, 1   # 0x5a32
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5a36
        SEL              R9, 1, R8, R7, R0   # 0x5a3a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5a3e
        SEL              R9, 2, R9, R7, R0   # 0x5a42
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5a46
        MOV_P            R9, 2, R8, R0, R0   # 0x5a4a
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5a4e
        SEL              R6, 2, R9, R7, R0   # 0x5a52
        ADDI             R8, R7, 1   # 0x5a56
        FSUB             R7, R8, R7, R0   # 0x5a5a
        C_FMUL           R7, R0   # 0x5a5e
        SEL              R9, 1, R8, R6, R0   # 0x5a60
        FFMA_F0          R7, R2, R7, R10   # 0x5a64
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5a68
        MOVI48           R11, 2147483647   # 0x5a6c
        SEL              R9, 1, R9, R6, R0   # 0x5a72
        MOVI             R0, 0   # 0x5a76
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x5a7a
        MOV_P            R9, 1, R8, R0, R0   # 0x5a7e
        SETP_LT_F_NP     P1, R0, R0, R10   # 0x5a82
        MOV_P            R6, 1, R9, R0, R0   # 0x5a86
        SHRI             R3, R3, 23   # 0x5a8a
        MOVI             R10, 24   # 0x5a8e
        LD_PRED_LOCAL    2, 224   # 0x5a92
        SEL              R7, 1, R10, R0, R0   # 0x5a96
        SUB              R3, R7, R3, R0   # 0x5a9a
        SHRI             R5, R5, 23   # 0x5a9e
        LD_PRED_LOCAL    2, 228   # 0x5aa2
        SEL              R7, 1, R10, R0, R0   # 0x5aa6
        C_SUB            R5, R7   # 0x5aaa
        C_ADD            R3, R5   # 0x5aac
        SHRI             R5, R6, 23   # 0x5aae
        C_ADD            R3, R5   # 0x5ab2
        MOVI             R0, 1   # 0x5ab4
        SUB              R5, R0, R3, R0   # 0x5ab8
        SETP_LT_NP       P1, R0, R10, R5   # 0x5abc
        ST_PRED_LOCAL    2, 224   # 0x5ac0
        MOV_P            R5, 1, R10, R0, R0   # 0x5ac4
        FFMA_ACC_F0      R4, R2, R6   # 0x5ac8
        C_AND            R6, R14   # 0x5aca
        ADDI             R2, R5, -1   # 0x5acc
        SHL              R2, R0, R2, R0   # 0x5ad0
        SHL              R7, R0, R5, R0   # 0x5ad4
        ADDI             R7, R7, -1   # 0x5ad8
        MOVI48           R0, 8388608   # 0x5adc
        OR               R8, R6, R0, R0   # 0x5ae2
        C_AND            R7, R8   # 0x5ae6
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5ae8
        ST_PRED_LOCAL    2, 228   # 0x5aec
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5af0
        ST_PRED_LOCAL    2, 232   # 0x5af4
        MOVI             R7, 0   # 0x5af8
        SHR              R2, R8, R5, R0   # 0x5afc
        MOVI48           R0, 1065353216   # 0x5b00
        ANDI             R5, R2, 1   # 0x5b06
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5b0a
        ST_PRED_LOCAL    2, 236   # 0x5b0e
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5b12
        ST_PRED_LOCAL    2, 240   # 0x5b16
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5b1a
        LD_PRED_LOCAL    4, 232   # 0x5b1e
        PAND             P1, 1, 2   # 0x5b22
        LD_PRED_LOCAL    4, 236   # 0x5b24
        POR              P1, 2, 1   # 0x5b28
        LD_PRED_LOCAL    4, 228   # 0x5b2a
        PAND             P1, 2, 1   # 0x5b2e
        ADDI             R3, R3, -127   # 0x5b30
        SHLI             R4, R3, 23   # 0x5b34
        C_OR             R4, R6   # 0x5b38
        LD_PRED_LOCAL    4, 224   # 0x5b3a
        POR              P1, 2, 1   # 0x5b3e
        C_ADD            R4, R0   # 0x5b40
        ADDI_P           R2, 1, R2, 1   # 0x5b42
        LD_PRED_LOCAL    2, 224   # 0x5b46
        MOV_P            R2, 1, R7, R0, R0   # 0x5b4a
        MOVI48           R0, 4294967169   # 0x5b4e
        SETP_LT_NP       P1, R0, R0, R3   # 0x5b54
        MOV_P            R2, 1, R4, R0, R0   # 0x5b58
        MOVI             R0, 127   # 0x5b5c
        SETP_LT_NP       P1, R0, R0, R3   # 0x5b60
        MOVI48           R4, 2139095040   # 0x5b64
        MOV_P            R2, 1, R4, R0, R0   # 0x5b6a
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5b6e
        MOV_P            R2, 1, R7, R0, R0   # 0x5b72
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5b76
        MOV_P            R2, 2, R7, R0, R0   # 0x5b7a
        LD_LOCAL         R0, 20   # 0x5b7e
        LD_LOCAL         R3, 52   # 0x5b82
        C_XOR            R0, R3   # 0x5b86
        MOVI48           R3, 2147483648   # 0x5b88
        C_AND            R0, R3   # 0x5b8e
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5b90
        MOV_P            R2, 2, R4, R0, R0   # 0x5b94
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5b98
        MOV_P            R2, 2, R4, R0, R0   # 0x5b9c
        C_OR             R0, R2   # 0x5ba0
        SEL              R2, 1, R11, R0, R0   # 0x5ba2
        MOV_P            R0, 2, R2, R0, R0   # 0x5ba6
        OR               R2, R1, R12, R0   # 0x5baa
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5bae
        ST_PRED_LOCAL    2, 224   # 0x5bb2
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5bb6
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5bba
        MOV_P            R0, 1, R11, R0, R0   # 0x5bbe
        MOV_P            R0, 2, R11, R0, R0   # 0x5bc2
        LD_PRED_LOCAL    2, 224   # 0x5bc6
        MOV_P            R0, 1, R11, R0, R0   # 0x5bca
        LD_LOCAL         R1, 12   # 0x5bce
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x5bd2
        PXOR             P1, 1, 0   # 0x5bd6
        MOVI             R1, 5   # 0x5bd8
        LD_LOCAL         R2, 48   # 0x5bdc
        BRA_PRED         1, L5bea   # 0x5be0
L5be4:  ST_LOCAL         R0, 12   # 0x5be4
        C_MOV            R2, R1   # 0x5be8
L5bea:  MOVI             R0, 2   # 0x5bea
        SETP_LT_NP       P1, R0, R0, R2   # 0x5bee
        LD_LOCAL         R4, 96   # 0x5bf2
        LD_LOCAL         R5, 100   # 0x5bf6
        LD_LOCAL         R7, 120   # 0x5bfa
        LD_LOCAL         R0, 88   # 0x5bfe
        ST_LOCAL         R0, 88   # 0x5c02
        LD_LOCAL         R1, 112   # 0x5c06
        LD_LOCAL         R9, 24   # 0x5c0a
        BRA_PRED         1, L5c38   # 0x5c0e
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5c12
        LD_LOCAL         R0, 16   # 0x5c16
        BRA_PRED         1, L5c76   # 0x5c1a
        SETP_EQ_NPI      P1, R0, R2, 1   # 0x5c1e
        BRA_PRED         1, L5cb8   # 0x5c22
        C_MOV            R12, R2   # 0x5c26
        SETP_EQ_NPI      P1, R0, R2, 2   # 0x5c28
        BRA_PRED         5, L5d02   # 0x5c2c
        MOVI48           R4, 1065353216   # 0x5c30
        C_BRA            L5ca2   # 0x5c36
L5c38:  SETP_EQ_NPI      P1, R0, R2, 3   # 0x5c38
        LD_LOCAL         R0, 16   # 0x5c3c
        BRA_PRED         1, L5c9a   # 0x5c40
        SETP_EQ_NPI      P1, R0, R2, 4   # 0x5c44
        BRA_PRED         1, L5cde   # 0x5c48
        C_MOV            R12, R2   # 0x5c4c
        SETP_EQ_NPI      P1, R0, R2, 5   # 0x5c4e
        BRA_PRED         5, L5d02   # 0x5c52
        MOVI48           R5, 3212836864   # 0x5c56
        MOVI             R0, 0   # 0x5c5c
        ST_LOCAL         R0, 88   # 0x5c60
        MOVI             R1, 0   # 0x5c64
        ST_LOCAL         R0, 148   # 0x5c68
        MOVI             R7, 0   # 0x5c6c
        MOVI             R4, 0   # 0x5c70
        C_BRA            L5d02   # 0x5c74
L5c76:  C_MOV            R12, R2   # 0x5c76
        MOVI             R4, 0   # 0x5c78
        MOVI48           R7, 1065353216   # 0x5c7c
        MOVI48           R1, 1048576000   # 0x5c82
        MOVI48           R0, 1061158912   # 0x5c88
        ST_LOCAL         R0, 88   # 0x5c8e
        MOVI48           R0, 1048576000   # 0x5c92
        C_BRA            L5cd4   # 0x5c98
L5c9a:  C_MOV            R12, R2   # 0x5c9a
        MOVI48           R4, 3212836864   # 0x5c9c
L5ca2:  MOVI             R7, 0   # 0x5ca2
        MOVI48           R0, 1061158912   # 0x5ca6
        ST_LOCAL         R0, 88   # 0x5cac
        MOVI48           R1, 1061158912   # 0x5cb0
        C_BRA            L5cd4   # 0x5cb6
L5cb8:  C_MOV            R12, R2   # 0x5cb8
        MOVI             R4, 0   # 0x5cba
        MOVI48           R7, 3212836864   # 0x5cbe
        MOVI48           R1, 1061158912   # 0x5cc4
        MOVI48           R0, 1048576000   # 0x5cca
        ST_LOCAL         R0, 88   # 0x5cd0
L5cd4:  ST_LOCAL         R0, 148   # 0x5cd4
        MOVI             R5, 0   # 0x5cd8
        C_BRA            L5d02   # 0x5cdc
L5cde:  C_MOV            R12, R2   # 0x5cde
        MOVI48           R5, 1065353216   # 0x5ce0
        MOVI             R7, 0   # 0x5ce6
        MOVI48           R0, 1061158912   # 0x5cea
        ST_LOCAL         R0, 88   # 0x5cf0
        MOVI48           R1, 1061158912   # 0x5cf4
        ST_LOCAL         R0, 148   # 0x5cfa
        MOVI             R4, 0   # 0x5cfe
L5d02:  LD_LOCAL         R0, 28   # 0x5d02
        LD_LOCAL         R2, 20   # 0x5d06
        LD_LOCAL         R8, 12   # 0x5d0a
        FFMA_F0          R6, R2, R8, R0   # 0x5d0e
        LD_LOCAL         R0, 32   # 0x5d12
        C_MOV            R3, R9   # 0x5d16
        FFMA_F0          R9, R9, R8, R0   # 0x5d18
        LD_LOCAL         R0, 36   # 0x5d1c
        LD_LOCAL         R2, 16   # 0x5d20
        FFMA_F0          R8, R2, R8, R0   # 0x5d24
        MOVI48           R0, 4294967295   # 0x5d28
        SETP_LT_NP       P1, R0, R0, R12   # 0x5d2e
        ST_LOCAL         R8, 52   # 0x5d32
        ST_LOCAL         R9, 56   # 0x5d36
        ST_LOCAL         R6, 48   # 0x5d3a
        BRA_PRED         5, L5d66   # 0x5d3e
        MOVI             R0, 0   # 0x5d42
        ST_LOCAL         R0, 60   # 0x5d46
        MOVI             R2, 0   # 0x5d4a
        MOVI             R11, 0   # 0x5d4e
        MOVI             R10, 0   # 0x5d52
        C_MOV            R12, R7   # 0x5d56
        MOVI             R7, 0   # 0x5d58
        C_MOV            R6, R1   # 0x5d5c
        LD_LOCAL         R1, 16   # 0x5d5e
        BRA              L6058   # 0x5d62
L5d66:  MOVI             R0, 2   # 0x5d66
        LD_GLOBAL        R0, R0, 28   # 0x5d6a
        LD_LOCAL         R1, 40   # 0x5d6e
        ST_LOCAL         R1, 40   # 0x5d72
        MULI             R1, R1, 40   # 0x5d76
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x5d7a
        FSUB             R3, R6, R2, R0   # 0x5d7e
        ST_LOCAL         R3, 100   # 0x5d82
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x5d86
        FSUB             R4, R9, R2, R0   # 0x5d8a
        ST_LOCAL         R4, 96   # 0x5d8e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x5d92
        FSUB             R2, R8, R2, R0   # 0x5d96
        ST_LOCAL         R2, 12   # 0x5d9a
        FMUL             R2, R2, R2, R0   # 0x5d9e
        FFMA_ACC_F0      R2, R4, R4   # 0x5da2
        FFMA_ACC_F0      R2, R3, R3   # 0x5da4
        FMUL             R3, R2, R13, R0   # 0x5da6
        MOVI48           R4, 8388608   # 0x5daa
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x5db0
        MOVI48           R14, 8388608   # 0x5db4
        SEL              R3, 1, R3, R2, R0   # 0x5dba
        MOVI             R4, 0   # 0x5dbe
        SEL              R5, 1, R10, R4, R0   # 0x5dc2
        SHRI             R6, R3, 23   # 0x5dc6
        SUB              R5, R6, R5, R0   # 0x5dca
        MOVI48           R4, 8388607   # 0x5dce
        C_AND            R3, R4   # 0x5dd4
        ADDI             R5, R5, -127   # 0x5dd6
        ANDI             R6, R5, 1   # 0x5dda
        SHLI             R6, R6, 23   # 0x5dde
        C_OR             R3, R6   # 0x5de2
        MOVI48           R4, 1065353216   # 0x5de4
        C_ADD            R3, R4   # 0x5dea
        RSQRT_F32        R6, R3, R0, R0   # 0x5dec
        FMUL             R7, R3, R6, R0   # 0x5df0
        MOVI48           R9, 1056964608   # 0x5df4
        C_FMUL           R6, R9   # 0x5dfa
        FNEG_F0          R8, R7, R0, R0   # 0x5dfc
        FFMA_F0          R8, R8, R6, R9   # 0x5e00
        MOVI48           R12, 1056964608   # 0x5e04
        FFMA_ACC_F0      R7, R7, R8   # 0x5e0a
        FNEG_F0          R9, R7, R0, R0   # 0x5e0c
        FFMA_ACC_F0      R3, R9, R7   # 0x5e10
        FFMA_ACC_F0      R6, R6, R8   # 0x5e12
        FFMA_F0          R3, R3, R6, R7   # 0x5e14
        ANDI             R5, R5, 1022   # 0x5e18
        SHLI             R5, R5, 22   # 0x5e1c
        C_ADD            R5, R3   # 0x5e20
        MOVI48           R7, 2139095040   # 0x5e22
        SETP_EQ_NP       P1, R0, R2, R7   # 0x5e28
        MOV_P            R5, 1, R2, R0, R0   # 0x5e2c
        AND              R3, R2, R11, R0   # 0x5e30
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x5e34
        MOV_P            R5, 1, R2, R0, R0   # 0x5e38
        SETP_LT_NPI      P1, R0, R2, 0   # 0x5e3c
        SEL              R2, 1, R11, R5, R0   # 0x5e40
        SETP_NE_NPI      P1, R0, R3, 0   # 0x5e44
        MOV_P            R5, 1, R2, R0, R0   # 0x5e48
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x5e4c
        MOV_P            R5, 1, R11, R0, R0   # 0x5e50
        AND              R2, R5, R11, R0   # 0x5e54
        FMUL             R3, R2, R13, R0   # 0x5e58
        SETP_LT_U_NP     P1, R0, R2, R14   # 0x5e5c
        ST_PRED_LOCAL    2, 224   # 0x5e60
        SEL              R6, 1, R3, R2, R0   # 0x5e64
        MOVI48           R3, 8388607   # 0x5e68
        C_AND            R3, R6   # 0x5e6e
        OR               R7, R3, R4, R0   # 0x5e70
        RCP_F32          R8, R7, R0, R0   # 0x5e74
        FNEG_F0          R3, R7, R0, R0   # 0x5e78
        FFMA_F0          R9, R3, R8, R4   # 0x5e7c
        FFMA_ACC_F0      R8, R8, R9   # 0x5e80
        FFMA_F0          R9, R3, R8, R4   # 0x5e82
        FFMA_ACC_F0      R8, R8, R9   # 0x5e86
        FFMA_F0          R9, R3, R8, R4   # 0x5e88
        FFMA_ACC_F0      R8, R9, R8   # 0x5e8c
        ADDI             R9, R8, -1   # 0x5e8e
        MOVI             R14, 24   # 0x5e92
        FSUB             R10, R8, R9, R0   # 0x5e96
        C_FMUL           R10, R12   # 0x5e9a
        FFMA_F0          R11, R3, R8, R4   # 0x5e9c
        FFMA_F0          R7, R7, R10, R11   # 0x5ea0
        ANDI             R10, R8, 1   # 0x5ea4
        SETP_NE_NPI      P2, R0, R10, 0   # 0x5ea8
        SEL              R10, 2, R9, R8, R0   # 0x5eac
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5eb0
        SEL              R10, 1, R10, R8, R0   # 0x5eb4
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x5eb8
        MOV_P            R10, 1, R9, R0, R0   # 0x5ebc
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x5ec0
        SEL              R7, 1, R10, R8, R0   # 0x5ec4
        ADDI             R9, R8, 1   # 0x5ec8
        FSUB             R8, R9, R8, R0   # 0x5ecc
        MOVI48           R10, 1056964608   # 0x5ed0
        C_FMUL           R8, R10   # 0x5ed6
        SEL              R10, 2, R9, R7, R0   # 0x5ed8
        FFMA_F0          R8, R3, R8, R11   # 0x5edc
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5ee0
        SEL              R10, 1, R10, R7, R0   # 0x5ee4
        MOVI             R12, 0   # 0x5ee8
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x5eec
        MOV_P            R10, 1, R9, R0, R0   # 0x5ef0
        MOVI             R8, 0   # 0x5ef4
        SETP_LT_F_NP     P1, R0, R8, R11   # 0x5ef8
        MOV_P            R7, 1, R10, R0, R0   # 0x5efc
        SHRI             R6, R6, 23   # 0x5f00
        MOVI             R8, 0   # 0x5f04
        LD_PRED_LOCAL    2, 224   # 0x5f08
        SEL              R8, 1, R14, R8, R0   # 0x5f0c
        SUB              R6, R8, R6, R0   # 0x5f10
        SHRI             R8, R7, 23   # 0x5f14
        C_ADD            R6, R8   # 0x5f18
        MOVI48           R8, 4294967170   # 0x5f1a
        C_SUB            R8, R6   # 0x5f20
        SETP_LT_NP       P1, R0, R14, R8   # 0x5f22
        ST_PRED_LOCAL    2, 224   # 0x5f26
        MOV_P            R8, 1, R14, R0, R0   # 0x5f2a
        FFMA_F0          R9, R3, R7, R4   # 0x5f2e
        MOVI48           R3, 8388607   # 0x5f32
        C_AND            R7, R3   # 0x5f38
        ADDI             R3, R8, -1   # 0x5f3a
        MOVI             R11, 1   # 0x5f3e
        SHL              R10, R11, R3, R0   # 0x5f42
        C_SHL            R11, R8   # 0x5f46
        MOVI48           R3, 8388608   # 0x5f48
        OR               R12, R7, R3, R0   # 0x5f4e
        MOVI48           R14, 8388607   # 0x5f52
        SHR              R3, R12, R8, R0   # 0x5f58
        ADDI             R8, R11, -1   # 0x5f5c
        C_AND            R8, R12   # 0x5f60
        SETP_LT_U_NP     P1, R0, R10, R8   # 0x5f62
        ST_PRED_LOCAL    2, 228   # 0x5f66
        MOVI48           R11, 2147483647   # 0x5f6a
        SETP_EQ_NP       P1, R0, R8, R10   # 0x5f70
        ST_PRED_LOCAL    2, 232   # 0x5f74
        SHLI             R8, R6, 23   # 0x5f78
        C_OR             R7, R8   # 0x5f7c
        ANDI             R8, R3, 1   # 0x5f7e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5f82
        ST_PRED_LOCAL    2, 236   # 0x5f86
        MOVI             R8, 0   # 0x5f8a
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x5f8e
        ST_PRED_LOCAL    2, 240   # 0x5f92
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x5f96
        LD_PRED_LOCAL    4, 232   # 0x5f9a
        PAND             P1, 1, 2   # 0x5f9e
        LD_PRED_LOCAL    4, 236   # 0x5fa0
        POR              P1, 2, 1   # 0x5fa4
        LD_PRED_LOCAL    4, 228   # 0x5fa6
        PAND             P1, 2, 1   # 0x5faa
        C_ADD            R7, R4   # 0x5fac
        LD_PRED_LOCAL    4, 224   # 0x5fae
        POR              P1, 2, 1   # 0x5fb2
        ADDI_P           R3, 1, R3, 1   # 0x5fb4
        MOVI             R4, 0   # 0x5fb8
        LD_PRED_LOCAL    2, 224   # 0x5fbc
        MOV_P            R3, 1, R4, R0, R0   # 0x5fc0
        MOVI48           R4, 4294967169   # 0x5fc4
        SETP_LT_NP       P1, R0, R4, R6   # 0x5fca
        MOV_P            R3, 1, R7, R0, R0   # 0x5fce
        MOVI             R7, 0   # 0x5fd2
        MOVI             R4, 127   # 0x5fd6
        SETP_LT_NP       P1, R0, R4, R6   # 0x5fda
        LD_LOCAL         R4, 96   # 0x5fde
        MOVI48           R8, 2139095040   # 0x5fe2
        MOV_P            R3, 1, R8, R0, R0   # 0x5fe8
        SETP_EQ_NP       P1, R0, R2, R8   # 0x5fec
        MOV_P            R3, 1, R7, R0, R0   # 0x5ff0
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5ff4
        MOV_P            R3, 1, R8, R0, R0   # 0x5ff8
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x5ffc
        MOVI48           R2, 2147483648   # 0x6000
        C_AND            R2, R5   # 0x6006
        LD_LOCAL         R5, 100   # 0x6008
        OR               R12, R3, R2, R0   # 0x600c
        MOV_P            R12, 1, R11, R0, R0   # 0x6010
        LD_LOCAL         R2, 40   # 0x6014
        C_SHLI           R2, 2   # 0x6018
        ADDI             R3, R2, 2560   # 0x601a
        LD_GLOBAL_IDX    R10, R0, R1, 0, 36   # 0x601e
        LD_GLOBAL_IDX    R11, R0, R1, 0, 32   # 0x6022
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x6026
        LD_GLOBAL_IDX    R6, R0, R1, 0, 24   # 0x602a
        ST_LOCAL         R6, 148   # 0x602e
        LD_GLOBAL_IDX    R6, R0, R1, 0, 20   # 0x6032
        LD_GLOBAL_IDX    R1, R0, R1, 0, 16   # 0x6036
        ST_LOCAL         R1, 88   # 0x603a
        LD_LOCAL         R1, 16   # 0x603e
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x6042
        ST_LOCAL         R0, 60   # 0x6046
        LD_LOCAL         R3, 24   # 0x604a
        C_FMUL           R5, R12   # 0x604e
        C_FMUL           R4, R12   # 0x6050
        LD_LOCAL         R0, 12   # 0x6052
        C_FMUL           R12, R0   # 0x6056
L6058:  LD_LOCAL         R0, 156   # 0x6058
        C_FMUL           R11, R0   # 0x605c
        ST_LOCAL         R11, 40   # 0x605e
        LD_LOCAL         R0, 160   # 0x6062
        FMUL             R8, R0, R2, R0   # 0x6066
        LD_LOCAL         R0, 152   # 0x606a
        C_FMUL           R10, R0   # 0x606e
        ST_LOCAL         R10, 12   # 0x6070
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x6074
        MOVI             R10, 2   # 0x6078
        ST_LOCAL         R4, 96   # 0x607c
        ST_LOCAL         R5, 100   # 0x6080
        ST_LOCAL         R12, 120   # 0x6084
        BRA_PRED         5, L609c   # 0x6088
        LD_LOCAL         R3, 124   # 0x608c
        LD_LOCAL         R4, 128   # 0x6090
        LD_LOCAL         R5, 132   # 0x6094
        BRA              L759a   # 0x6098
L609c:  C_MOV            R11, R6   # 0x609c
        FMUL             R0, R1, R12, R0   # 0x609e
        C_MOV            R10, R3   # 0x60a2
        FFMA_ACC_F0      R0, R4, R3   # 0x60a4
        LD_LOCAL         R1, 20   # 0x60a6
        FFMA_F0          R3, R5, R1, R0   # 0x60aa
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x60ae
        FNEG_F0          R9, R5, R0, R0   # 0x60b2
        MOV_P            R9, 1, R5, R0, R0   # 0x60b6
        FNEG_F0          R1, R4, R0, R0   # 0x60ba
        MOV_P            R1, 1, R4, R0, R0   # 0x60be
        FNEG_F0          R6, R12, R0, R0   # 0x60c2
        MOV_P            R6, 1, R12, R0, R0   # 0x60c6
        LD_LOCAL         R2, 116   # 0x60ca
        SETP_LT_U_NPI    P1, R0, R2, 3   # 0x60ce
        MOVI48           R0, 2147483647   # 0x60d2
        LD_LOCAL         R7, 88   # 0x60d8
        ST_LOCAL         R1, 64   # 0x60dc
        ST_LOCAL         R9, 68   # 0x60e0
        BRA_PRED         1, L632e   # 0x60e4
        ST_LOCAL         R3, 80   # 0x60e8
        LD_LOCAL         R1, 148   # 0x60ec
        C_MOV            R9, R11   # 0x60f0
        SETP_LT_F_NP     P1, R0, R1, R9   # 0x60f2
        SEL              R4, 1, R9, R1, R0   # 0x60f6
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x60fa
        SEL              R2, 1, R7, R4, R0   # 0x60fe
        SETP_LT_F_NP     P1, R0, R9, R7   # 0x6102
        MOV_P            R4, 1, R2, R0, R0   # 0x6106
        LD_LOCAL         R3, 164   # 0x610a
        SHLI             R2, R3, 13   # 0x610e
        C_XOR            R2, R3   # 0x6112
        SHRI             R3, R2, 17   # 0x6114
        C_XOR            R2, R3   # 0x6118
        SHLI             R3, R2, 5   # 0x611a
        C_XOR            R2, R3   # 0x611e
        ST_LOCAL         R2, 164   # 0x6120
        SHRI             R2, R2, 8   # 0x6124
        CVT_F32_U32      R5, R2, R0, R0   # 0x6128
        MOVI48           R2, 864026624   # 0x612c
        C_FMUL           R5, R2   # 0x6132
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x6134
        BRA_PRED         1, L6334   # 0x6138
        FABS_F0          R3, R4, R0, R0   # 0x613c
        C_FMUL           R3, R13   # 0x6140
        AND              R2, R4, R0, R0   # 0x6142
        MOVI48           R10, 8388608   # 0x6146
        C_MOV            R0, R7   # 0x614c
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x614e
        ST_PRED_LOCAL    2, 224   # 0x6152
        SEL              R7, 1, R3, R2, R0   # 0x6156
        AND              R3, R7, R14, R0   # 0x615a
        ST_LOCAL         R0, 88   # 0x615e
        ST_LOCAL         R6, 76   # 0x6162
        MOVI48           R6, 1065353216   # 0x6166
        ST_LOCAL         R8, 72   # 0x616c
        OR               R8, R3, R6, R0   # 0x6170
        ST_LOCAL         R9, 112   # 0x6174
        RCP_F32          R9, R8, R0, R0   # 0x6178
        FNEG_F0          R3, R8, R0, R0   # 0x617c
        FFMA_F0          R10, R3, R9, R6   # 0x6180
        FFMA_ACC_F0      R9, R9, R10   # 0x6184
        FFMA_F0          R10, R3, R9, R6   # 0x6186
        FFMA_ACC_F0      R9, R9, R10   # 0x618a
        FFMA_F0          R10, R3, R9, R6   # 0x618c
        FFMA_ACC_F0      R9, R10, R9   # 0x6190
        ADDI             R10, R9, -1   # 0x6192
        FSUB             R11, R9, R10, R0   # 0x6196
        MOVI48           R0, 1056964608   # 0x619a
        C_FMUL           R11, R0   # 0x61a0
        FFMA_F0          R12, R3, R9, R6   # 0x61a2
        FFMA_F0          R8, R8, R11, R12   # 0x61a6
        ANDI             R11, R9, 1   # 0x61aa
        SETP_NE_NPI      P2, R0, R11, 0   # 0x61ae
        SEL              R11, 2, R10, R9, R0   # 0x61b2
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x61b6
        SEL              R11, 1, R11, R9, R0   # 0x61ba
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x61be
        MOV_P            R11, 1, R10, R0, R0   # 0x61c2
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x61c6
        SEL              R8, 1, R11, R9, R0   # 0x61ca
        ADDI             R10, R9, 1   # 0x61ce
        FSUB             R9, R10, R9, R0   # 0x61d2
        C_FMUL           R9, R0   # 0x61d6
        SEL              R11, 2, R10, R8, R0   # 0x61d8
        FFMA_F0          R9, R3, R9, R12   # 0x61dc
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x61e0
        SEL              R11, 1, R11, R8, R0   # 0x61e4
        MOVI             R13, 0   # 0x61e8
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x61ec
        MOV_P            R11, 1, R10, R0, R0   # 0x61f0
        MOVI             R9, 0   # 0x61f4
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x61f8
        MOV_P            R8, 1, R11, R0, R0   # 0x61fc
        SHRI             R7, R7, 23   # 0x6200
        MOVI             R10, 0   # 0x6204
        MOVI             R12, 24   # 0x6208
        LD_PRED_LOCAL    2, 224   # 0x620c
        SEL              R9, 1, R12, R10, R0   # 0x6210
        SUB              R7, R9, R7, R0   # 0x6214
        SHRI             R9, R8, 23   # 0x6218
        C_ADD            R7, R9   # 0x621c
        MOVI48           R9, 4294967170   # 0x621e
        C_SUB            R9, R7   # 0x6224
        SETP_LT_NP       P1, R0, R12, R9   # 0x6226
        ST_PRED_LOCAL    2, 224   # 0x622a
        MOV_P            R9, 1, R12, R0, R0   # 0x622e
        FFMA_F0          R11, R3, R8, R6   # 0x6232
        C_AND            R8, R14   # 0x6236
        ADDI             R3, R9, -1   # 0x6238
        MOVI             R13, 1   # 0x623c
        SHL              R12, R13, R3, R0   # 0x6240
        C_SHL            R13, R9   # 0x6244
        MOVI48           R0, 8388608   # 0x6246
        OR               R14, R8, R0, R0   # 0x624c
        SHR              R3, R14, R9, R0   # 0x6250
        ADDI             R9, R13, -1   # 0x6254
        C_AND            R9, R14   # 0x6258
        MOVI48           R14, 8388607   # 0x625a
        SETP_LT_U_NP     P1, R0, R12, R9   # 0x6260
        ST_PRED_LOCAL    2, 228   # 0x6264
        MOVI48           R13, 1266679808   # 0x6268
        SETP_EQ_NP       P1, R0, R9, R12   # 0x626e
        ST_PRED_LOCAL    2, 232   # 0x6272
        LD_LOCAL         R12, 120   # 0x6276
        SHLI             R9, R7, 23   # 0x627a
        C_OR             R8, R9   # 0x627e
        ANDI             R9, R3, 1   # 0x6280
        SETP_NE_NPI      P1, R0, R9, 0   # 0x6284
        ST_PRED_LOCAL    2, 236   # 0x6288
        MOVI             R9, 0   # 0x628c
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x6290
        ST_PRED_LOCAL    2, 240   # 0x6294
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x6298
        MOVI48           R0, 2147483647   # 0x629c
        LD_PRED_LOCAL    4, 232   # 0x62a2
        PAND             P1, 1, 2   # 0x62a6
        LD_PRED_LOCAL    4, 236   # 0x62a8
        POR              P1, 2, 1   # 0x62ac
        LD_PRED_LOCAL    4, 228   # 0x62ae
        PAND             P1, 2, 1   # 0x62b2
        C_ADD            R8, R6   # 0x62b4
        LD_PRED_LOCAL    4, 224   # 0x62b6
        POR              P1, 2, 1   # 0x62ba
        ADDI_P           R3, 1, R3, 1   # 0x62bc
        LD_PRED_LOCAL    2, 224   # 0x62c0
        MOV_P            R3, 1, R10, R0, R0   # 0x62c4
        MOVI48           R6, 4294967169   # 0x62c8
        SETP_LT_NP       P1, R0, R6, R7   # 0x62ce
        LD_LOCAL         R11, 112   # 0x62d2
        MOV_P            R3, 1, R8, R0, R0   # 0x62d6
        LD_LOCAL         R8, 72   # 0x62da
        MOVI             R6, 127   # 0x62de
        SETP_LT_NP       P1, R0, R6, R7   # 0x62e2
        MOVI48           R6, 2139095040   # 0x62e6
        MOV_P            R3, 1, R6, R0, R0   # 0x62ec
        SETP_EQ_NP       P1, R0, R2, R6   # 0x62f0
        MOVI             R7, 0   # 0x62f4
        ST_LOCAL         R7, 92   # 0x62f8
        MOV_P            R3, 1, R10, R0, R0   # 0x62fc
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6300
        MOV_P            R3, 1, R6, R0, R0   # 0x6304
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x6308
        LD_LOCAL         R6, 76   # 0x630c
        LD_LOCAL         R7, 88   # 0x6310
        MOVI48           R2, 2147483648   # 0x6314
        C_AND            R2, R4   # 0x631a
        C_OR             R2, R3   # 0x631c
        MOV_P            R2, 1, R0, R0, R0   # 0x631e
        C_FMUL           R7, R2   # 0x6322
        C_FMUL           R11, R2   # 0x6324
        C_FMUL           R1, R2   # 0x6326
        ST_LOCAL         R1, 148   # 0x6328
        C_BRA            L633c   # 0x632c
L632e:  LD_LOCAL         R9, 48   # 0x632e
        C_BRA            L6358   # 0x6332
L6334:  MOVI             R0, 2   # 0x6334
        ST_LOCAL         R0, 92   # 0x6338
L633c:  LD_LOCAL         R9, 48   # 0x633c
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x6340
        LD_LOCAL         R4, 96   # 0x6344
        LD_LOCAL         R5, 100   # 0x6348
        LD_LOCAL         R10, 24   # 0x634c
        LD_LOCAL         R3, 80   # 0x6350
        BRA_PRED         1, L6b20   # 0x6354
L6358:  LD_LOCAL         R2, 152   # 0x6358
        LD_LOCAL         R1, 148   # 0x635c
        C_FMUL           R2, R1   # 0x6360
        ST_LOCAL         R2, 152   # 0x6362
        LD_LOCAL         R2, 156   # 0x6366
        C_FMUL           R2, R11   # 0x636a
        ST_LOCAL         R2, 156   # 0x636c
        LD_LOCAL         R2, 160   # 0x6370
        C_FMUL           R2, R7   # 0x6374
        ST_LOCAL         R2, 160   # 0x6376
        LD_LOCAL         R0, 60   # 0x637a
        SETP_EQ_NPI      P1, R0, R0, 1   # 0x637e
        BRA_PRED         1, L6ab2   # 0x6382
        SETP_NE_NPI      P1, R0, R0, 0   # 0x6386
        ST_LOCAL         R7, 88   # 0x638a
        ST_LOCAL         R8, 72   # 0x638e
        BRA_PRED         1, L6b44   # 0x6392
        ST_LOCAL         R6, 76   # 0x6396
        ST_LOCAL         R11, 112   # 0x639a
        MOVI48           R4, 864026624   # 0x639e
        MOVI48           R5, 3212836864   # 0x63a4
        LD_LOCAL         R6, 164   # 0x63aa
        MOVI48           R7, 1065353216   # 0x63ae
L63b4:  SHLI             R0, R6, 13   # 0x63b4
        C_XOR            R0, R6   # 0x63b8
        SHRI             R1, R0, 17   # 0x63ba
        C_XOR            R0, R1   # 0x63be
        SHLI             R1, R0, 5   # 0x63c0
        C_XOR            R1, R0   # 0x63c4
        SHLI             R0, R1, 13   # 0x63c6
        C_XOR            R0, R1   # 0x63ca
        SHRI             R2, R0, 17   # 0x63cc
        C_XOR            R0, R2   # 0x63d0
        SHLI             R2, R0, 5   # 0x63d2
        XOR              R6, R2, R0, R0   # 0x63d6
        C_SHRI           R1, 8   # 0x63da
        SHRI             R0, R6, 8   # 0x63dc
        CVT_F32_U32      R0, R0, R0, R0   # 0x63e0
        CVT_F32_U32      R1, R1, R0, R0   # 0x63e4
        C_FMUL           R0, R4   # 0x63e8
        C_FMUL           R1, R4   # 0x63ea
        C_FADD           R0, R0   # 0x63ec
        C_FADD           R1, R1   # 0x63ee
        C_FADD           R0, R5   # 0x63f0
        C_FADD           R1, R5   # 0x63f2
        FMUL             R2, R0, R0, R0   # 0x63f4
        FFMA_ACC_F0      R2, R1, R1   # 0x63f8
        SETP_LE_F_NP     P1, R0, R7, R2   # 0x63fa
        BRA_PRED         1, L63b4   # 0x63fe
        ST_LOCAL         R6, 164   # 0x6402
        MOVI48           R3, 1065353216   # 0x6406
        FSUB             R8, R3, R2, R0   # 0x640c
        FMUL             R2, R8, R13, R0   # 0x6410
        MOVI48           R3, 8388608   # 0x6414
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x641a
        SEL              R2, 1, R2, R8, R0   # 0x641e
        MOVI             R10, 0   # 0x6422
        MOVI             R6, 24   # 0x6426
        SEL              R3, 1, R6, R10, R0   # 0x642a
        SHRI             R4, R2, 23   # 0x642e
        SUB              R3, R4, R3, R0   # 0x6432
        C_AND            R2, R14   # 0x6436
        ADDI             R3, R3, -127   # 0x6438
        ST_LOCAL         R3, 24   # 0x643c
        C_ANDI           R3, 1   # 0x6440
        SHLI             R3, R3, 23   # 0x6442
        C_OR             R2, R3   # 0x6446
        MOVI48           R3, 1065353216   # 0x6448
        C_ADD            R2, R3   # 0x644e
        RSQRT_F32        R3, R2, R0, R0   # 0x6450
        FMUL             R4, R2, R3, R0   # 0x6454
        MOVI48           R5, 1056964608   # 0x6458
        C_FMUL           R3, R5   # 0x645e
        FNEG_F0          R7, R4, R0, R0   # 0x6460
        FFMA_F0          R7, R7, R3, R5   # 0x6464
        FFMA_ACC_F0      R4, R4, R7   # 0x6468
        FNEG_F0          R9, R4, R0, R0   # 0x646a
        FFMA_ACC_F0      R2, R9, R4   # 0x646e
        FFMA_ACC_F0      R3, R3, R7   # 0x6470
        FFMA_F0          R2, R2, R3, R4   # 0x6472
        ST_LOCAL         R2, 28   # 0x6476
        FABS_F0          R2, R12, R0, R0   # 0x647a
        MOVI48           R3, 1036831949   # 0x647e
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x6484
        MOVI48           R2, 1065353216   # 0x6488
        MOVI             R7, 0   # 0x648e
        SEL              R3, 1, R7, R2, R0   # 0x6492
        SEL              R4, 1, R2, R7, R0   # 0x6496
        LD_LOCAL         R11, 76   # 0x649a
        FMUL             R2, R4, R11, R0   # 0x649e
        LD_LOCAL         R12, 64   # 0x64a2
        FMUL             R9, R3, R12, R0   # 0x64a6
        FSUB             R5, R9, R2, R0   # 0x64aa
        ST_LOCAL         R5, 20   # 0x64ae
        LD_LOCAL         R2, 68   # 0x64b2
        C_FMUL           R3, R2   # 0x64b6
        FMUL             R9, R11, R7, R0   # 0x64b8
        FSUB             R3, R9, R3, R0   # 0x64bc
        C_FMUL           R4, R2   # 0x64c0
        FMUL             R9, R12, R7, R0   # 0x64c2
        FSUB             R2, R4, R9, R0   # 0x64c6
        ST_LOCAL         R2, 16   # 0x64ca
        FMUL             R9, R2, R2, R0   # 0x64ce
        FFMA_ACC_F0      R9, R3, R3   # 0x64d2
        FFMA_ACC_F0      R9, R5, R5   # 0x64d4
        FMUL             R11, R9, R13, R0   # 0x64d6
        MOVI48           R2, 8388608   # 0x64da
        SETP_LT_U_NP     P1, R0, R9, R2   # 0x64e0
        SEL              R11, 1, R11, R9, R0   # 0x64e4
        SEL              R12, 1, R6, R10, R0   # 0x64e8
        SHRI             R13, R11, 23   # 0x64ec
        SUB              R12, R13, R12, R0   # 0x64f0
        AND              R13, R11, R14, R0   # 0x64f4
        ADDI             R11, R12, -127   # 0x64f8
        ANDI             R12, R11, 1   # 0x64fc
        SHLI             R12, R12, 23   # 0x6500
        C_OR             R12, R13   # 0x6504
        MOVI48           R4, 1065353216   # 0x6506
        C_ADD            R12, R4   # 0x650c
        RSQRT_F32        R13, R12, R0, R0   # 0x650e
        FMUL             R14, R12, R13, R0   # 0x6512
        MOVI48           R5, 1056964608   # 0x6516
        C_FMUL           R13, R5   # 0x651c
        FNEG_F0          R4, R14, R0, R0   # 0x651e
        FFMA_F0          R4, R4, R13, R5   # 0x6522
        FFMA_ACC_F0      R14, R14, R4   # 0x6526
        FNEG_F0          R6, R14, R0, R0   # 0x6528
        FFMA_F0          R6, R6, R14, R12   # 0x652c
        FFMA_F0          R4, R13, R4, R13   # 0x6530
        FFMA_F0          R4, R6, R4, R14   # 0x6534
        LD_LOCAL         R5, 24   # 0x6538
        ANDI             R5, R5, 1022   # 0x653c
        SHLI             R5, R5, 22   # 0x6540
        LD_LOCAL         R6, 28   # 0x6544
        C_ADD            R5, R6   # 0x6548
        MOVI48           R7, 2139095040   # 0x654a
        SETP_EQ_NP       P1, R0, R8, R7   # 0x6550
        MOV_P            R5, 1, R8, R0, R0   # 0x6554
        MOVI48           R12, 2147483647   # 0x6558
        AND              R13, R8, R12, R0   # 0x655e
        ST_LOCAL         R13, 24   # 0x6562
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x6566
        MOV_P            R5, 1, R8, R0, R0   # 0x656a
        SETP_LT_NPI      P1, R0, R8, 0   # 0x656e
        SEL              R6, 1, R12, R5, R0   # 0x6572
        SETP_NE_NPI      P1, R0, R13, 0   # 0x6576
        MOV_P            R5, 1, R6, R0, R0   # 0x657a
        ANDI             R6, R11, 1022   # 0x657e
        SHLI             R6, R6, 22   # 0x6582
        ADD              R8, R4, R6, R0   # 0x6586
        SETP_EQ_NP       P1, R0, R9, R7   # 0x658a
        MOV_P            R8, 1, R9, R0, R0   # 0x658e
        AND              R4, R9, R12, R0   # 0x6592
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6596
        MOV_P            R8, 1, R9, R0, R0   # 0x659a
        SETP_LT_NPI      P1, R0, R9, 0   # 0x659e
        SEL              R6, 1, R12, R8, R0   # 0x65a2
        SETP_NE_NPI      P1, R0, R4, 0   # 0x65a6
        MOV_P            R8, 1, R6, R0, R0   # 0x65aa
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x65ae
        MOV_P            R8, 1, R12, R0, R0   # 0x65b2
        AND              R9, R8, R12, R0   # 0x65b6
        MOVI48           R4, 1266679808   # 0x65ba
        FMUL             R4, R9, R4, R0   # 0x65c0
        SETP_LT_U_NP     P1, R0, R9, R2   # 0x65c4
        ST_PRED_LOCAL    2, 224   # 0x65c8
        SEL              R12, 1, R4, R9, R0   # 0x65cc
        MOVI48           R2, 8388607   # 0x65d0
        AND              R4, R12, R2, R0   # 0x65d6
        MOVI48           R2, 1065353216   # 0x65da
        C_OR             R4, R2   # 0x65e0
        RCP_F32          R6, R4, R0, R0   # 0x65e2
        FNEG_F0          R11, R4, R0, R0   # 0x65e6
        FFMA_F0          R13, R11, R6, R2   # 0x65ea
        FFMA_ACC_F0      R6, R6, R13   # 0x65ee
        FFMA_F0          R13, R11, R6, R2   # 0x65f0
        FFMA_ACC_F0      R6, R6, R13   # 0x65f4
        FFMA_F0          R13, R11, R6, R2   # 0x65f6
        FFMA_ACC_F0      R6, R13, R6   # 0x65fa
        ADDI             R13, R6, -1   # 0x65fc
        FSUB             R14, R6, R13, R0   # 0x6600
        MOVI48           R2, 1056964608   # 0x6604
        C_FMUL           R14, R2   # 0x660a
        MOVI48           R2, 1065353216   # 0x660c
        FFMA_ACC_F0      R2, R11, R6   # 0x6612
        FFMA_F0          R4, R4, R14, R2   # 0x6614
        ANDI             R14, R6, 1   # 0x6618
        SETP_NE_NPI      P2, R0, R14, 0   # 0x661c
        SEL              R14, 2, R13, R6, R0   # 0x6620
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x6624
        SEL              R7, 1, R14, R6, R0   # 0x6628
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x662c
        MOV_P            R7, 1, R13, R0, R0   # 0x6630
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x6634
        SEL              R4, 1, R7, R6, R0   # 0x6638
        ADDI             R7, R6, 1   # 0x663c
        FSUB             R6, R7, R6, R0   # 0x6640
        SEL              R13, 2, R7, R4, R0   # 0x6644
        MOVI48           R14, 1056964608   # 0x6648
        C_FMUL           R6, R14   # 0x664e
        FFMA_F0          R6, R11, R6, R2   # 0x6650
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6654
        SEL              R13, 1, R13, R4, R0   # 0x6658
        MOVI             R14, 0   # 0x665c
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x6660
        MOV_P            R13, 1, R7, R0, R0   # 0x6664
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x6668
        MOV_P            R4, 1, R13, R0, R0   # 0x666c
        SHRI             R2, R12, 23   # 0x6670
        MOVI             R7, 24   # 0x6674
        LD_PRED_LOCAL    2, 224   # 0x6678
        SEL              R6, 1, R7, R10, R0   # 0x667c
        SUB              R2, R6, R2, R0   # 0x6680
        SHRI             R6, R4, 23   # 0x6684
        ADD              R12, R6, R2, R0   # 0x6688
        MOVI48           R2, 4294967170   # 0x668c
        C_SUB            R2, R12   # 0x6692
        SETP_LT_NP       P1, R0, R7, R2   # 0x6694
        ST_PRED_LOCAL    2, 224   # 0x6698
        MOV_P            R2, 1, R7, R0, R0   # 0x669c
        MOVI             R13, 1   # 0x66a0
        SHL              R6, R13, R2, R0   # 0x66a4
        ADDI             R6, R6, -1   # 0x66a8
        MOVI48           R7, 1065353216   # 0x66ac
        FFMA_ACC_F0      R7, R11, R4   # 0x66b2
        MOVI48           R11, 8388607   # 0x66b4
        C_AND            R4, R11   # 0x66ba
        MOVI48           R11, 8388608   # 0x66bc
        C_OR             R11, R4   # 0x66c2
        C_AND            R6, R11   # 0x66c4
        C_SHR            R11, R2   # 0x66c6
        ADDI             R2, R2, -1   # 0x66c8
        SHL              R2, R13, R2, R0   # 0x66cc
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x66d0
        ST_PRED_LOCAL    2, 228   # 0x66d4
        MOVI48           R13, 1266679808   # 0x66d8
        SETP_EQ_NP       P1, R0, R6, R2   # 0x66de
        ST_PRED_LOCAL    2, 232   # 0x66e2
        SHLI             R2, R12, 23   # 0x66e6
        C_OR             R2, R4   # 0x66ea
        ANDI             R4, R11, 1   # 0x66ec
        SETP_NE_NPI      P1, R0, R4, 0   # 0x66f0
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x66f4
        PAND             P1, 2, 1   # 0x66f8
        SETP_LT_F_NP     P2, R0, R14, R7   # 0x66fa
        POR              P1, 2, 1   # 0x66fe
        LD_PRED_LOCAL    4, 228   # 0x6700
        PAND             P1, 2, 1   # 0x6704
        LD_PRED_LOCAL    4, 224   # 0x6706
        POR              P1, 2, 1   # 0x670a
        ADDI_P           R11, 1, R11, 1   # 0x670c
        LD_PRED_LOCAL    2, 224   # 0x6710
        MOV_P            R11, 1, R10, R0, R0   # 0x6714
        MOVI48           R4, 1065353216   # 0x6718
        C_ADD            R2, R4   # 0x671e
        MOVI48           R4, 4294967169   # 0x6720
        SETP_LT_NP       P1, R0, R4, R12   # 0x6726
        MOV_P            R11, 1, R2, R0, R0   # 0x672a
        MOVI             R2, 127   # 0x672e
        SETP_LT_NP       P1, R0, R2, R12   # 0x6732
        MOVI48           R4, 2139095040   # 0x6736
        MOV_P            R11, 1, R4, R0, R0   # 0x673c
        SETP_EQ_NP       P1, R0, R9, R4   # 0x6740
        MOV_P            R11, 1, R10, R0, R0   # 0x6744
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x6748
        MOV_P            R11, 1, R4, R0, R0   # 0x674c
        MOVI48           R2, 2147483648   # 0x6750
        C_AND            R2, R8   # 0x6756
        C_OR             R2, R11   # 0x6758
        SETP_LT_U_NP     P1, R0, R4, R9   # 0x675a
        MOVI48           R4, 2147483647   # 0x675e
        MOV_P            R2, 1, R4, R0, R0   # 0x6764
        LD_LOCAL         R14, 20   # 0x6768
        C_FMUL           R14, R2   # 0x676c
        C_FMUL           R3, R2   # 0x676e
        LD_LOCAL         R4, 16   # 0x6770
        C_FMUL           R2, R4   # 0x6774
        LD_LOCAL         R11, 64   # 0x6776
        FMUL             R4, R11, R2, R0   # 0x677a
        LD_LOCAL         R7, 76   # 0x677e
        FMUL             R6, R7, R3, R0   # 0x6782
        FSUB             R4, R6, R4, R0   # 0x6786
        FMUL             R6, R7, R14, R0   # 0x678a
        C_MOV            R9, R7   # 0x678e
        LD_LOCAL         R8, 68   # 0x6790
        FMUL             R7, R8, R2, R0   # 0x6794
        FSUB             R6, R7, R6, R0   # 0x6798
        FMUL             R7, R8, R3, R0   # 0x679c
        C_MOV            R12, R8   # 0x67a0
        FMUL             R8, R11, R14, R0   # 0x67a2
        FSUB             R7, R8, R7, R0   # 0x67a6
        C_FMUL           R14, R1   # 0x67aa
        C_FMUL           R3, R1   # 0x67ac
        C_FMUL           R2, R1   # 0x67ae
        FFMA_F0          R1, R7, R0, R2   # 0x67b0
        FFMA_F0          R2, R6, R0, R3   # 0x67b4
        FFMA_F0          R0, R4, R0, R14   # 0x67b8
        MOVI48           R3, 953267991   # 0x67bc
        LD_LOCAL         R4, 48   # 0x67c2
        FFMA_ACC_F0      R4, R12, R3   # 0x67c6
        ST_LOCAL         R4, 28   # 0x67c8
        LD_LOCAL         R4, 56   # 0x67cc
        FFMA_ACC_F0      R4, R11, R3   # 0x67d0
        ST_LOCAL         R4, 32   # 0x67d2
        LD_LOCAL         R4, 52   # 0x67d6
        FFMA_F0          R3, R9, R3, R4   # 0x67da
        ST_LOCAL         R3, 36   # 0x67de
        LD_LOCAL         R3, 24   # 0x67e2
        MOVI48           R4, 2139095040   # 0x67e6
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x67ec
        MOVI48           R3, 2147483647   # 0x67f0
        MOV_P            R5, 1, R3, R0, R0   # 0x67f6
        FFMA_ACC_F0      R0, R12, R5   # 0x67fa
        FFMA_F0          R12, R11, R5, R2   # 0x67fc
        FFMA_ACC_F0      R1, R9, R5   # 0x6800
        ST_LOCAL         R1, 16   # 0x6802
        FMUL             R1, R1, R1, R0   # 0x6806
        FFMA_ACC_F0      R1, R12, R12   # 0x680a
        FFMA_F0          R2, R0, R0, R1   # 0x680c
        FMUL             R1, R2, R13, R0   # 0x6810
        MOVI48           R8, 8388608   # 0x6814
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x681a
        SEL              R1, 1, R1, R2, R0   # 0x681e
        MOVI             R3, 24   # 0x6822
        SEL              R3, 1, R3, R10, R0   # 0x6826
        SHRI             R4, R1, 23   # 0x682a
        SUB              R3, R4, R3, R0   # 0x682e
        MOVI48           R4, 8388607   # 0x6832
        C_AND            R1, R4   # 0x6838
        ADDI             R3, R3, -127   # 0x683a
        ANDI             R4, R3, 1   # 0x683e
        SHLI             R4, R4, 23   # 0x6842
        C_OR             R1, R4   # 0x6846
        MOVI48           R4, 1065353216   # 0x6848
        C_ADD            R1, R4   # 0x684e
        RSQRT_F32        R4, R1, R0, R0   # 0x6850
        FMUL             R5, R1, R4, R0   # 0x6854
        MOVI48           R7, 1056964608   # 0x6858
        C_FMUL           R4, R7   # 0x685e
        FNEG_F0          R6, R5, R0, R0   # 0x6860
        FFMA_F0          R6, R6, R4, R7   # 0x6864
        MOVI48           R14, 1056964608   # 0x6868
        FFMA_ACC_F0      R5, R5, R6   # 0x686e
        FNEG_F0          R7, R5, R0, R0   # 0x6870
        FFMA_ACC_F0      R1, R7, R5   # 0x6874
        FFMA_ACC_F0      R4, R4, R6   # 0x6876
        FFMA_F0          R1, R1, R4, R5   # 0x6878
        ANDI             R3, R3, 1022   # 0x687c
        SHLI             R3, R3, 22   # 0x6880
        C_ADD            R1, R3   # 0x6884
        MOVI48           R6, 2139095040   # 0x6886
        SETP_EQ_NP       P1, R0, R2, R6   # 0x688c
        MOV_P            R1, 1, R2, R0, R0   # 0x6890
        MOVI48           R5, 2147483647   # 0x6894
        AND              R3, R2, R5, R0   # 0x689a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x689e
        MOV_P            R1, 1, R2, R0, R0   # 0x68a2
        SETP_LT_NPI      P1, R0, R2, 0   # 0x68a6
        SEL              R2, 1, R5, R1, R0   # 0x68aa
        SETP_NE_NPI      P1, R0, R3, 0   # 0x68ae
        MOV_P            R1, 1, R2, R0, R0   # 0x68b2
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x68b6
        MOV_P            R1, 1, R5, R0, R0   # 0x68ba
        AND              R2, R1, R5, R0   # 0x68be
        FMUL             R3, R2, R13, R0   # 0x68c2
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x68c6
        ST_PRED_LOCAL    2, 224   # 0x68ca
        SEL              R4, 1, R3, R2, R0   # 0x68ce
        MOVI48           R3, 8388607   # 0x68d2
        C_AND            R3, R4   # 0x68d8
        MOVI48           R5, 1065353216   # 0x68da
        C_OR             R5, R3   # 0x68e0
        RCP_F32          R6, R5, R0, R0   # 0x68e2
        FNEG_F0          R3, R5, R0, R0   # 0x68e6
        MOVI48           R7, 1065353216   # 0x68ea
        FFMA_ACC_F0      R7, R3, R6   # 0x68f0
        FFMA_ACC_F0      R6, R6, R7   # 0x68f2
        MOVI48           R7, 1065353216   # 0x68f4
        FFMA_ACC_F0      R7, R3, R6   # 0x68fa
        FFMA_ACC_F0      R6, R6, R7   # 0x68fc
        MOVI48           R7, 1065353216   # 0x68fe
        FFMA_ACC_F0      R7, R3, R6   # 0x6904
        FFMA_ACC_F0      R6, R7, R6   # 0x6906
        ADDI             R7, R6, -1   # 0x6908
        FSUB             R8, R6, R7, R0   # 0x690c
        C_FMUL           R8, R14   # 0x6910
        MOVI48           R9, 1065353216   # 0x6912
        FFMA_ACC_F0      R9, R3, R6   # 0x6918
        FFMA_F0          R5, R5, R8, R9   # 0x691a
        ANDI             R8, R6, 1   # 0x691e
        SETP_NE_NPI      P2, R0, R8, 0   # 0x6922
        SEL              R8, 2, R7, R6, R0   # 0x6926
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x692a
        SEL              R8, 1, R8, R6, R0   # 0x692e
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x6932
        MOV_P            R8, 1, R7, R0, R0   # 0x6936
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x693a
        SEL              R5, 1, R8, R6, R0   # 0x693e
        ADDI             R7, R6, 1   # 0x6942
        FSUB             R6, R7, R6, R0   # 0x6946
        C_FMUL           R6, R14   # 0x694a
        SEL              R8, 2, R7, R5, R0   # 0x694c
        FFMA_F0          R6, R3, R6, R9   # 0x6950
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6954
        SEL              R8, 1, R8, R5, R0   # 0x6958
        MOVI             R11, 0   # 0x695c
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x6960
        MOV_P            R8, 1, R7, R0, R0   # 0x6964
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x6968
        MOV_P            R5, 1, R8, R0, R0   # 0x696c
        SHRI             R4, R4, 23   # 0x6970
        MOVI             R7, 24   # 0x6974
        LD_PRED_LOCAL    2, 224   # 0x6978
        SEL              R6, 1, R7, R10, R0   # 0x697c
        SUB              R4, R6, R4, R0   # 0x6980
        SHRI             R6, R5, 23   # 0x6984
        C_ADD            R4, R6   # 0x6988
        MOVI48           R6, 4294967170   # 0x698a
        C_SUB            R6, R4   # 0x6990
        SETP_LT_NP       P1, R0, R7, R6   # 0x6992
        ST_PRED_LOCAL    2, 224   # 0x6996
        MOVI             R7, 24   # 0x699a
        MOV_P            R6, 1, R7, R0, R0   # 0x699e
        MOVI48           R7, 1065353216   # 0x69a2
        FFMA_ACC_F0      R7, R3, R5   # 0x69a8
        MOVI48           R3, 8388607   # 0x69aa
        C_AND            R5, R3   # 0x69b0
        ADDI             R3, R6, -1   # 0x69b2
        MOVI             R9, 1   # 0x69b6
        SHL              R8, R9, R3, R0   # 0x69ba
        C_SHL            R9, R6   # 0x69be
        MOVI48           R14, 8388607   # 0x69c0
        MOVI48           R3, 8388608   # 0x69c6
        OR               R11, R5, R3, R0   # 0x69cc
        SHR              R3, R11, R6, R0   # 0x69d0
        ADDI             R6, R9, -1   # 0x69d4
        C_AND            R6, R11   # 0x69d8
        MOVI48           R11, 2147483647   # 0x69da
        SETP_LT_U_NP     P1, R0, R8, R6   # 0x69e0
        ST_PRED_LOCAL    2, 228   # 0x69e4
        SETP_EQ_NP       P1, R0, R6, R8   # 0x69e8
        ST_PRED_LOCAL    2, 232   # 0x69ec
        MOVI48           R8, 1065353216   # 0x69f0
        SHLI             R6, R4, 23   # 0x69f6
        C_OR             R5, R6   # 0x69fa
        ANDI             R6, R3, 1   # 0x69fc
        SETP_NE_NPI      P1, R0, R6, 0   # 0x6a00
        ST_PRED_LOCAL    2, 236   # 0x6a04
        MOVI             R6, 0   # 0x6a08
        SETP_LT_F_NP     P1, R0, R6, R7   # 0x6a0c
        ST_PRED_LOCAL    2, 240   # 0x6a10
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x6a14
        LD_PRED_LOCAL    4, 232   # 0x6a18
        PAND             P1, 1, 2   # 0x6a1c
        LD_PRED_LOCAL    4, 236   # 0x6a1e
        POR              P1, 2, 1   # 0x6a22
        LD_PRED_LOCAL    4, 228   # 0x6a24
        PAND             P1, 2, 1   # 0x6a28
        C_ADD            R5, R8   # 0x6a2a
        LD_PRED_LOCAL    4, 224   # 0x6a2c
        POR              P1, 2, 1   # 0x6a30
        ADDI_P           R3, 1, R3, 1   # 0x6a32
        LD_PRED_LOCAL    2, 224   # 0x6a36
        MOV_P            R3, 1, R10, R0, R0   # 0x6a3a
        MOVI48           R6, 4294967169   # 0x6a3e
        SETP_LT_NP       P1, R0, R6, R4   # 0x6a44
        MOV_P            R3, 1, R5, R0, R0   # 0x6a48
        MOVI             R5, 127   # 0x6a4c
        SETP_LT_NP       P1, R0, R5, R4   # 0x6a50
        MOVI48           R5, 2139095040   # 0x6a54
        MOV_P            R3, 1, R5, R0, R0   # 0x6a5a
        SETP_EQ_NP       P1, R0, R2, R5   # 0x6a5e
        MOV_P            R3, 1, R10, R0, R0   # 0x6a62
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6a66
        MOV_P            R3, 1, R5, R0, R0   # 0x6a6a
        SETP_LT_U_NP     P1, R0, R5, R2   # 0x6a6e
        MOVI48           R2, 2147483648   # 0x6a72
        C_AND            R1, R2   # 0x6a78
        C_OR             R1, R3   # 0x6a7a
        MOV_P            R1, 1, R11, R0, R0   # 0x6a7c
        C_FMUL           R0, R1   # 0x6a80
        ST_LOCAL         R0, 20   # 0x6a82
        C_FMUL           R12, R1   # 0x6a86
        ST_LOCAL         R12, 24   # 0x6a88
        LD_LOCAL         R0, 16   # 0x6a8c
        C_FMUL           R1, R0   # 0x6a90
        LD_LOCAL         R3, 124   # 0x6a92
        LD_LOCAL         R4, 128   # 0x6a96
        LD_LOCAL         R5, 132   # 0x6a9a
        LD_LOCAL         R7, 88   # 0x6a9e
        LD_LOCAL         R6, 112   # 0x6aa2
        LD_LOCAL         R0, 40   # 0x6aa6
        LD_LOCAL         R8, 72   # 0x6aaa
        BRA              L75a8   # 0x6aae
L6ab2:  MOVI48           R1, 953267991   # 0x6ab2
        LD_LOCAL         R2, 68   # 0x6ab8
        FFMA_F0          R2, R2, R1, R9   # 0x6abc
        ST_LOCAL         R2, 28   # 0x6ac0
        LD_LOCAL         R2, 56   # 0x6ac4
        C_MOV            R0, R7   # 0x6ac8
        LD_LOCAL         R7, 64   # 0x6aca
        FFMA_ACC_F0      R2, R7, R1   # 0x6ace
        C_MOV            R7, R0   # 0x6ad0
        ST_LOCAL         R2, 32   # 0x6ad2
        LD_LOCAL         R2, 52   # 0x6ad6
        FFMA_F0          R1, R6, R1, R2   # 0x6ada
        ST_LOCAL         R1, 36   # 0x6ade
        MOVI48           R1, 3221225472   # 0x6ae2
        C_FMUL           R3, R1   # 0x6ae8
        LD_LOCAL         R1, 20   # 0x6aea
        FFMA_ACC_F0      R1, R5, R3   # 0x6aee
        ST_LOCAL         R1, 20   # 0x6af0
        FFMA_ACC_F0      R10, R4, R3   # 0x6af4
        ST_LOCAL         R10, 24   # 0x6af6
        LD_LOCAL         R1, 16   # 0x6afa
        FFMA_ACC_F0      R1, R12, R3   # 0x6afe
        MOVI             R10, 0   # 0x6b00
        LD_LOCAL         R3, 124   # 0x6b04
        LD_LOCAL         R4, 128   # 0x6b08
        LD_LOCAL         R5, 132   # 0x6b0c
        LD_LOCAL         R0, 40   # 0x6b10
        C_MOV            R6, R11   # 0x6b14
        MOVI48           R11, 2147483647   # 0x6b16
        BRA              L75a8   # 0x6b1c
L6b20:  LD_LOCAL         R3, 124   # 0x6b20
        LD_LOCAL         R4, 128   # 0x6b24
        LD_LOCAL         R5, 132   # 0x6b28
        LD_LOCAL         R1, 16   # 0x6b2c
        LD_LOCAL         R0, 40   # 0x6b30
        C_MOV            R6, R11   # 0x6b34
        MOVI48           R11, 2147483647   # 0x6b36
        LD_LOCAL         R10, 92   # 0x6b3c
        BRA              L75a8   # 0x6b40
L6b44:  SETP_LT_F_NPI    P1, R0, R3, 0   # 0x6b44
        MOVI48           R1, 1055100474   # 0x6b48
        MOVI48           R2, 1074790400   # 0x6b4e
        SEL              R0, 1, R1, R2, R0   # 0x6b54
        ST_LOCAL         R0, 32   # 0x6b58
        LD_LOCAL         R2, 16   # 0x6b5c
        FMUL             R1, R2, R6, R0   # 0x6b60
        LD_LOCAL         R0, 64   # 0x6b64
        FFMA_ACC_F0      R1, R10, R0   # 0x6b68
        LD_LOCAL         R7, 20   # 0x6b6a
        LD_LOCAL         R8, 68   # 0x6b6e
        FFMA_F0          R0, R7, R8, R1   # 0x6b72
        MOVI48           R1, 3221225472   # 0x6b76
        ST_LOCAL         R3, 80   # 0x6b7c
        FMUL             R1, R3, R1, R0   # 0x6b80
        FFMA_ACC_F0      R7, R5, R1   # 0x6b84
        ST_LOCAL         R7, 60   # 0x6b86
        FFMA_F0          R7, R4, R1, R10   # 0x6b8a
        ST_LOCAL         R7, 92   # 0x6b8e
        FFMA_F0          R7, R12, R1, R2   # 0x6b92
        C_MOV            R1, R2   # 0x6b96
        ST_LOCAL         R0, 28   # 0x6b98
        FMUL             R4, R0, R0, R0   # 0x6b9c
        MOVI48           R2, 1065353216   # 0x6ba0
        FSUB             R4, R2, R4, R0   # 0x6ba6
        LD_LOCAL         R0, 32   # 0x6baa
        C_FMUL           R4, R0   # 0x6bae
        C_MOV            R0, R12   # 0x6bb0
        FSUB             R12, R2, R4, R0   # 0x6bb2
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6bb6
        PXOR             P1, 1, 0   # 0x6bba
        BRA_PRED         5, L7258   # 0x6bbc
        ST_LOCAL         R7, 108   # 0x6bc0
        LD_LOCAL         R3, 60   # 0x6bc4
        LD_LOCAL         R3, 64   # 0x6bc8
        ST_LOCAL         R6, 76   # 0x6bcc
        LD_LOCAL         R3, 72   # 0x6bd0
        ST_LOCAL         R11, 112   # 0x6bd4
        C_MOV            R11, R0   # 0x6bd8
        LD_LOCAL         R0, 88   # 0x6bda
        FMUL             R3, R12, R13, R0   # 0x6bde
        MOVI48           R0, 8388608   # 0x6be2
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x6be8
        SEL              R3, 1, R3, R12, R0   # 0x6bec
        MOVI             R0, 24   # 0x6bf0
        MOVI             R4, 0   # 0x6bf4
        SEL              R4, 1, R0, R4, R0   # 0x6bf8
        C_MOV            R10, R5   # 0x6bfc
        SHRI             R5, R3, 23   # 0x6bfe
        SUB              R4, R5, R4, R0   # 0x6c02
        C_AND            R3, R14   # 0x6c06
        ADDI             R4, R4, -127   # 0x6c08
        ANDI             R5, R4, 1   # 0x6c0c
        SHLI             R5, R5, 23   # 0x6c10
        C_OR             R3, R5   # 0x6c14
        C_ADD            R3, R2   # 0x6c16
        RSQRT_F32        R5, R3, R0, R0   # 0x6c18
        FMUL             R6, R3, R5, R0   # 0x6c1c
        C_MOV            R9, R1   # 0x6c20
        MOVI48           R0, 1056964608   # 0x6c22
        C_FMUL           R5, R0   # 0x6c28
        FNEG_F0          R7, R6, R0, R0   # 0x6c2a
        FFMA_F0          R7, R7, R5, R0   # 0x6c2e
        FFMA_ACC_F0      R6, R6, R7   # 0x6c32
        FNEG_F0          R8, R6, R0, R0   # 0x6c34
        FFMA_ACC_F0      R3, R8, R6   # 0x6c38
        FFMA_ACC_F0      R5, R5, R7   # 0x6c3a
        FFMA_F0          R3, R3, R5, R6   # 0x6c3c
        ANDI             R4, R4, 1022   # 0x6c40
        SHLI             R4, R4, 22   # 0x6c44
        C_ADD            R3, R4   # 0x6c48
        MOVI48           R1, 2139095040   # 0x6c4a
        SETP_EQ_NP       P1, R0, R12, R1   # 0x6c50
        MOV_P            R3, 1, R12, R0, R0   # 0x6c54
        MOVI48           R2, 2147483647   # 0x6c58
        AND              R4, R12, R2, R0   # 0x6c5e
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6c62
        MOV_P            R3, 1, R12, R0, R0   # 0x6c66
        ST_LOCAL         R12, 104   # 0x6c6a
        SETP_LT_NPI      P1, R0, R12, 0   # 0x6c6e
        SEL              R5, 1, R2, R3, R0   # 0x6c72
        SETP_NE_NPI      P1, R0, R4, 0   # 0x6c76
        MOV_P            R3, 1, R5, R0, R0   # 0x6c7a
        LD_LOCAL         R0, 80   # 0x6c7e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6c82
        MOVI48           R0, 1059760811   # 0x6c86
        MOVI48           R5, 1069547520   # 0x6c8c
        SEL              R0, 1, R0, R5, R0   # 0x6c92
        POR              P2, 1, 1   # 0x6c96
        ST_PRED_LOCAL    4, 220   # 0x6c98
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x6c9c
        MOV_P            R3, 1, R2, R0, R0   # 0x6ca0
        C_FMUL           R9, R0   # 0x6ca4
        LD_LOCAL         R4, 24   # 0x6ca6
        C_FMUL           R4, R0   # 0x6caa
        LD_LOCAL         R5, 20   # 0x6cac
        C_FMUL           R5, R0   # 0x6cb0
        LD_LOCAL         R2, 28   # 0x6cb2
        C_FMUL           R0, R2   # 0x6cb6
        C_FADD           R0, R3   # 0x6cb8
        FNEG_F0          R3, R0, R0, R0   # 0x6cba
        MOV_P            R3, 2, R0, R0, R0   # 0x6cbe
        FMUL             R0, R10, R3, R0   # 0x6cc2
        FSUB             R6, R5, R0, R0   # 0x6cc6
        ST_LOCAL         R6, 16   # 0x6cca
        LD_LOCAL         R0, 96   # 0x6cce
        FMUL             R0, R0, R3, R0   # 0x6cd2
        FSUB             R5, R4, R0, R0   # 0x6cd6
        C_FMUL           R3, R11   # 0x6cda
        FSUB             R2, R9, R3, R0   # 0x6cdc
        FMUL             R4, R2, R2, R0   # 0x6ce0
        FFMA_ACC_F0      R4, R5, R5   # 0x6ce4
        FFMA_F0          R7, R6, R6, R4   # 0x6ce6
        FMUL             R4, R7, R13, R0   # 0x6cea
        MOVI48           R3, 8388608   # 0x6cee
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x6cf4
        SEL              R4, 1, R4, R7, R0   # 0x6cf8
        MOVI             R0, 24   # 0x6cfc
        MOVI             R6, 0   # 0x6d00
        SEL              R6, 1, R0, R6, R0   # 0x6d04
        SHRI             R8, R4, 23   # 0x6d08
        SUB              R6, R8, R6, R0   # 0x6d0c
        C_AND            R4, R14   # 0x6d10
        ADDI             R6, R6, -127   # 0x6d12
        ANDI             R8, R6, 1   # 0x6d16
        SHLI             R8, R8, 23   # 0x6d1a
        C_OR             R4, R8   # 0x6d1e
        MOVI48           R0, 1065353216   # 0x6d20
        C_ADD            R4, R0   # 0x6d26
        RSQRT_F32        R8, R4, R0, R0   # 0x6d28
        FMUL             R9, R4, R8, R0   # 0x6d2c
        MOVI48           R0, 1056964608   # 0x6d30
        C_FMUL           R8, R0   # 0x6d36
        FNEG_F0          R10, R9, R0, R0   # 0x6d38
        FFMA_F0          R10, R10, R8, R0   # 0x6d3c
        FFMA_ACC_F0      R9, R9, R10   # 0x6d40
        MOVI48           R0, 2147483647   # 0x6d42
        FNEG_F0          R11, R9, R0, R0   # 0x6d48
        FFMA_ACC_F0      R4, R11, R9   # 0x6d4c
        FFMA_ACC_F0      R8, R8, R10   # 0x6d4e
        FFMA_F0          R4, R4, R8, R9   # 0x6d50
        ANDI             R6, R6, 1022   # 0x6d54
        SHLI             R6, R6, 22   # 0x6d58
        C_ADD            R4, R6   # 0x6d5c
        SETP_EQ_NP       P1, R0, R7, R1   # 0x6d5e
        MOV_P            R4, 1, R7, R0, R0   # 0x6d62
        AND              R6, R7, R0, R0   # 0x6d66
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x6d6a
        MOV_P            R4, 1, R7, R0, R0   # 0x6d6e
        SETP_LT_NPI      P1, R0, R7, 0   # 0x6d72
        SEL              R7, 1, R0, R4, R0   # 0x6d76
        SETP_NE_NPI      P1, R0, R6, 0   # 0x6d7a
        MOV_P            R4, 1, R7, R0, R0   # 0x6d7e
        SETP_LT_U_NP     P1, R0, R1, R6   # 0x6d82
        MOV_P            R4, 1, R0, R0, R0   # 0x6d86
        AND              R7, R4, R0, R0   # 0x6d8a
        FMUL             R6, R7, R13, R0   # 0x6d8e
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x6d92
        ST_PRED_LOCAL    2, 228   # 0x6d96
        SEL              R9, 1, R6, R7, R0   # 0x6d9a
        AND              R6, R9, R14, R0   # 0x6d9e
        MOVI48           R0, 1065353216   # 0x6da2
        C_OR             R6, R0   # 0x6da8
        RCP_F32          R10, R6, R0, R0   # 0x6daa
        FNEG_F0          R8, R6, R0, R0   # 0x6dae
        FFMA_F0          R11, R8, R10, R0   # 0x6db2
        FFMA_ACC_F0      R10, R10, R11   # 0x6db6
        FFMA_F0          R11, R8, R10, R0   # 0x6db8
        FFMA_ACC_F0      R10, R10, R11   # 0x6dbc
        FFMA_F0          R11, R8, R10, R0   # 0x6dbe
        FFMA_F0          R11, R11, R10, R10   # 0x6dc2
        ADDI             R10, R11, -1   # 0x6dc6
        FSUB             R12, R11, R10, R0   # 0x6dca
        MOVI48           R3, 1056964608   # 0x6dce
        C_FMUL           R12, R3   # 0x6dd4
        FFMA_F0          R13, R8, R11, R0   # 0x6dd6
        FFMA_F0          R6, R6, R12, R13   # 0x6dda
        ANDI             R12, R11, 1   # 0x6dde
        SETP_NE_NPI      P1, R0, R12, 0   # 0x6de2
        SEL              R12, 1, R10, R11, R0   # 0x6de6
        MOVI             R1, 1   # 0x6dea
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6dee
        SEL              R12, 2, R12, R11, R0   # 0x6df2
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x6df6
        MOV_P            R12, 2, R10, R0, R0   # 0x6dfa
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x6dfe
        SEL              R10, 2, R12, R11, R0   # 0x6e02
        ADDI             R6, R11, 1   # 0x6e06
        FSUB             R11, R6, R11, R0   # 0x6e0a
        SEL              R12, 1, R6, R10, R0   # 0x6e0e
        C_FMUL           R11, R3   # 0x6e12
        FFMA_F0          R11, R8, R11, R13   # 0x6e14
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x6e18
        SEL              R12, 1, R12, R10, R0   # 0x6e1c
        MOVI             R0, 0   # 0x6e20
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x6e24
        MOV_P            R12, 1, R6, R0, R0   # 0x6e28
        SETP_LT_F_NP     P1, R0, R0, R13   # 0x6e2c
        MOV_P            R10, 1, R12, R0, R0   # 0x6e30
        SHRI             R6, R9, 23   # 0x6e34
        MOVI             R12, 24   # 0x6e38
        LD_PRED_LOCAL    2, 228   # 0x6e3c
        SEL              R9, 1, R12, R0, R0   # 0x6e40
        MOVI             R3, 0   # 0x6e44
        SUB              R6, R9, R6, R0   # 0x6e48
        SHRI             R9, R10, 23   # 0x6e4c
        ADD              R11, R9, R6, R0   # 0x6e50
        MOVI48           R0, 4294967170   # 0x6e54
        SUB              R6, R0, R11, R0   # 0x6e5a
        SETP_LT_NP       P1, R0, R12, R6   # 0x6e5e
        ST_PRED_LOCAL    2, 228   # 0x6e62
        MOVI             R0, 24   # 0x6e66
        MOV_P            R6, 1, R0, R0, R0   # 0x6e6a
        ADDI             R9, R6, -1   # 0x6e6e
        SHL              R12, R1, R9, R0   # 0x6e72
        SHL              R13, R1, R6, R0   # 0x6e76
        MOVI48           R0, 8388607   # 0x6e7a
        AND              R14, R10, R0, R0   # 0x6e80
        MOVI48           R0, 8388608   # 0x6e84
        OR               R1, R14, R0, R0   # 0x6e8a
        SHR              R9, R1, R6, R0   # 0x6e8e
        ADDI             R6, R13, -1   # 0x6e92
        C_AND            R1, R6   # 0x6e96
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x6e98
        ST_PRED_LOCAL    2, 232   # 0x6e9c
        SETP_EQ_NP       P1, R0, R1, R12   # 0x6ea0
        ST_PRED_LOCAL    2, 236   # 0x6ea4
        SHLI             R1, R11, 23   # 0x6ea8
        C_OR             R1, R14   # 0x6eac
        MOVI48           R12, 1056964608   # 0x6eae
        MOVI48           R0, 1065353216   # 0x6eb4
        FFMA_F0          R6, R8, R10, R0   # 0x6eba
        ANDI             R8, R9, 1   # 0x6ebe
        SETP_NE_NPI      P1, R0, R8, 0   # 0x6ec2
        ST_PRED_LOCAL    2, 240   # 0x6ec6
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x6eca
        ST_PRED_LOCAL    2, 244   # 0x6ece
        MOVI48           R8, 1065353216   # 0x6ed2
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6ed8
        LD_PRED_LOCAL    4, 236   # 0x6edc
        PAND             P1, 1, 2   # 0x6ee0
        LD_PRED_LOCAL    4, 240   # 0x6ee2
        POR              P1, 2, 1   # 0x6ee6
        LD_PRED_LOCAL    4, 232   # 0x6ee8
        PAND             P1, 2, 1   # 0x6eec
        C_ADD            R1, R8   # 0x6eee
        LD_PRED_LOCAL    4, 228   # 0x6ef0
        POR              P1, 2, 1   # 0x6ef4
        ADDI_P           R9, 1, R9, 1   # 0x6ef6
        LD_PRED_LOCAL    2, 228   # 0x6efa
        MOV_P            R9, 1, R3, R0, R0   # 0x6efe
        MOVI48           R0, 4294967169   # 0x6f02
        SETP_LT_NP       P1, R0, R0, R11   # 0x6f08
        MOV_P            R9, 1, R1, R0, R0   # 0x6f0c
        MOVI             R0, 127   # 0x6f10
        SETP_LT_NP       P1, R0, R0, R11   # 0x6f14
        MOVI48           R10, 2147483647   # 0x6f18
        MOVI48           R0, 2139095040   # 0x6f1e
        MOV_P            R9, 1, R0, R0, R0   # 0x6f24
        SETP_EQ_NP       P1, R0, R7, R0   # 0x6f28
        MOV_P            R9, 1, R3, R0, R0   # 0x6f2c
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x6f30
        MOV_P            R9, 1, R0, R0, R0   # 0x6f34
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x6f38
        MOVI48           R0, 2147483648   # 0x6f3c
        AND              R1, R4, R0, R0   # 0x6f42
        OR               R4, R9, R1, R0   # 0x6f46
        MOV_P            R4, 1, R10, R0, R0   # 0x6f4a
        C_FMUL           R5, R4   # 0x6f4e
        C_FMUL           R2, R4   # 0x6f50
        ST_LOCAL         R2, 24   # 0x6f52
        LD_LOCAL         R0, 120   # 0x6f56
        FMUL             R1, R0, R2, R0   # 0x6f5a
        ST_LOCAL         R5, 20   # 0x6f5e
        LD_LOCAL         R0, 96   # 0x6f62
        FFMA_ACC_F0      R1, R5, R0   # 0x6f66
        LD_LOCAL         R0, 16   # 0x6f68
        C_FMUL           R4, R0   # 0x6f6c
        LD_LOCAL         R0, 100   # 0x6f6e
        FFMA_ACC_F0      R1, R4, R0   # 0x6f72
        LD_LOCAL         R0, 28   # 0x6f74
        FNEG_F0          R2, R0, R0, R0   # 0x6f78
        LD_PRED_LOCAL    2, 224   # 0x6f7c
        MOV_P            R1, 1, R2, R0, R0   # 0x6f80
        LD_LOCAL         R0, 164   # 0x6f84
        SHLI             R2, R0, 13   # 0x6f88
        C_XOR            R2, R0   # 0x6f8c
        SHRI             R5, R2, 17   # 0x6f8e
        C_XOR            R2, R5   # 0x6f92
        SHLI             R5, R2, 5   # 0x6f94
        XOR              R0, R5, R2, R0   # 0x6f98
        ST_LOCAL         R0, 164   # 0x6f9c
        SHRI             R2, R0, 8   # 0x6fa0
        CVT_F32_U32      R2, R2, R0, R0   # 0x6fa4
        MOVI48           R0, 864026624   # 0x6fa8
        C_FMUL           R2, R0   # 0x6fae
        FSUB             R1, R8, R1, R0   # 0x6fb0
        FMUL             R5, R1, R1, R0   # 0x6fb4
        MOVI48           R0, 1064682127   # 0x6fb8
        FMUL             R6, R5, R0, R0   # 0x6fbe
        C_FMUL           R5, R6   # 0x6fc2
        C_FMUL           R5, R1   # 0x6fc4
        MOVI48           R0, 1025758986   # 0x6fc6
        C_FADD           R5, R0   # 0x6fcc
        FMUL             R7, R5, R12, R0   # 0x6fce
        MOVI48           R0, 1048576000   # 0x6fd2
        C_FADD           R7, R0   # 0x6fd8
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x6fda
        PXOR             P1, 1, 0   # 0x6fde
        BRA_PRED         1, L72a6   # 0x6fe0
        MOVI48           R0, 953267991   # 0x6fe4
        LD_LOCAL         R1, 48   # 0x6fea
        LD_LOCAL         R2, 68   # 0x6fee
        FFMA_ACC_F0      R1, R2, R0   # 0x6ff2
        ST_LOCAL         R1, 28   # 0x6ff4
        LD_LOCAL         R1, 56   # 0x6ff8
        LD_LOCAL         R2, 64   # 0x6ffc
        FFMA_ACC_F0      R1, R2, R0   # 0x7000
        ST_LOCAL         R1, 32   # 0x7002
        LD_LOCAL         R1, 52   # 0x7006
        LD_LOCAL         R2, 76   # 0x700a
        FFMA_F0          R0, R2, R0, R1   # 0x700e
        ST_LOCAL         R0, 36   # 0x7012
        FABS_F0          R1, R7, R0, R0   # 0x7016
        MOVI48           R9, 1266679808   # 0x701a
        C_FMUL           R1, R9   # 0x7020
        AND              R0, R7, R10, R0   # 0x7022
        MOVI48           R2, 8388608   # 0x7026
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x702c
        ST_PRED_LOCAL    2, 224   # 0x7030
        MOVI48           R13, 8388608   # 0x7034
        SEL              R4, 1, R1, R0, R0   # 0x703a
        MOVI48           R1, 8388607   # 0x703e
        C_AND            R1, R4   # 0x7044
        MOVI48           R14, 8388607   # 0x7046
        C_OR             R1, R8   # 0x704c
        RCP_F32          R2, R1, R0, R0   # 0x704e
        FNEG_F0          R3, R1, R0, R0   # 0x7052
        FFMA_F0          R6, R3, R2, R8   # 0x7056
        FFMA_ACC_F0      R2, R2, R6   # 0x705a
        FABS_F0          R6, R5, R0, R0   # 0x705c
        C_FMUL           R6, R9   # 0x7060
        MOVI48           R11, 1065353216   # 0x7062
        FFMA_F0          R8, R3, R2, R11   # 0x7068
        FFMA_F0          R9, R2, R8, R2   # 0x706c
        AND              R2, R5, R10, R0   # 0x7070
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x7074
        ST_PRED_LOCAL    2, 228   # 0x7078
        SEL              R8, 1, R6, R2, R0   # 0x707c
        AND              R6, R8, R14, R0   # 0x7080
        C_OR             R6, R11   # 0x7084
        FMUL             R10, R6, R9, R0   # 0x7086
        FFMA_F0          R11, R3, R10, R6   # 0x708a
        FFMA_F0          R9, R11, R9, R10   # 0x708e
        ADDI             R10, R9, -1   # 0x7092
        FSUB             R11, R9, R10, R0   # 0x7096
        C_FMUL           R11, R12   # 0x709a
        MOVI48           R14, 1056964608   # 0x709c
        FFMA_F0          R12, R3, R9, R6   # 0x70a2
        FFMA_F0          R1, R1, R11, R12   # 0x70a6
        ANDI             R11, R9, 1   # 0x70aa
        SETP_NE_NPI      P1, R0, R11, 0   # 0x70ae
        SEL              R11, 1, R10, R9, R0   # 0x70b2
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x70b6
        SEL              R11, 2, R11, R9, R0   # 0x70ba
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x70be
        MOV_P            R11, 2, R10, R0, R0   # 0x70c2
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x70c6
        SEL              R1, 2, R11, R9, R0   # 0x70ca
        ADDI             R10, R9, 1   # 0x70ce
        FSUB             R9, R10, R9, R0   # 0x70d2
        C_FMUL           R9, R14   # 0x70d6
        SEL              R11, 1, R10, R1, R0   # 0x70d8
        FFMA_F0          R9, R3, R9, R12   # 0x70dc
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x70e0
        SEL              R11, 1, R11, R1, R0   # 0x70e4
        MOVI             R13, 0   # 0x70e8
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x70ec
        MOV_P            R11, 1, R10, R0, R0   # 0x70f0
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x70f4
        MOV_P            R1, 1, R11, R0, R0   # 0x70f8
        SHRI             R4, R4, 23   # 0x70fc
        MOVI             R10, 24   # 0x7100
        LD_PRED_LOCAL    2, 224   # 0x7104
        SEL              R9, 1, R10, R13, R0   # 0x7108
        SUB              R4, R9, R4, R0   # 0x710c
        SHRI             R8, R8, 23   # 0x7110
        LD_PRED_LOCAL    2, 228   # 0x7114
        SEL              R9, 1, R10, R13, R0   # 0x7118
        C_SUB            R8, R9   # 0x711c
        C_ADD            R4, R8   # 0x711e
        SHRI             R8, R1, 23   # 0x7120
        C_ADD            R4, R8   # 0x7124
        MOVI             R11, 1   # 0x7126
        SUB              R8, R11, R4, R0   # 0x712a
        SETP_LT_NP       P1, R0, R10, R8   # 0x712e
        ST_PRED_LOCAL    2, 224   # 0x7132
        MOV_P            R8, 1, R10, R0, R0   # 0x7136
        FFMA_ACC_F0      R6, R3, R1   # 0x713a
        MOVI48           R3, 8388607   # 0x713c
        C_AND            R1, R3   # 0x7142
        ADDI             R3, R8, -1   # 0x7144
        SHL              R3, R11, R3, R0   # 0x7148
        SHL              R9, R11, R8, R0   # 0x714c
        ADDI             R9, R9, -1   # 0x7150
        MOVI48           R10, 8388608   # 0x7154
        C_OR             R10, R1   # 0x715a
        C_AND            R9, R10   # 0x715c
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x715e
        ST_PRED_LOCAL    2, 228   # 0x7162
        MOVI48           R11, 2147483647   # 0x7166
        SETP_EQ_NP       P1, R0, R9, R3   # 0x716c
        ST_PRED_LOCAL    2, 232   # 0x7170
        SHR              R3, R10, R8, R0   # 0x7174
        ANDI             R8, R3, 1   # 0x7178
        SETP_NE_NPI      P1, R0, R8, 0   # 0x717c
        ST_PRED_LOCAL    2, 236   # 0x7180
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x7184
        ST_PRED_LOCAL    2, 240   # 0x7188
        MOVI48           R8, 1065353216   # 0x718c
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x7192
        LD_PRED_LOCAL    4, 232   # 0x7196
        PAND             P1, 1, 2   # 0x719a
        LD_PRED_LOCAL    4, 236   # 0x719c
        POR              P1, 2, 1   # 0x71a0
        LD_PRED_LOCAL    4, 228   # 0x71a2
        PAND             P1, 2, 1   # 0x71a6
        ADDI             R4, R4, -127   # 0x71a8
        SHLI             R6, R4, 23   # 0x71ac
        C_OR             R1, R6   # 0x71b0
        LD_PRED_LOCAL    4, 224   # 0x71b2
        POR              P1, 2, 1   # 0x71b6
        C_ADD            R1, R8   # 0x71b8
        ADDI_P           R3, 1, R3, 1   # 0x71ba
        LD_PRED_LOCAL    2, 224   # 0x71be
        MOV_P            R3, 1, R13, R0, R0   # 0x71c2
        MOVI48           R6, 4294967169   # 0x71c6
        SETP_LT_NP       P1, R0, R6, R4   # 0x71cc
        MOV_P            R3, 1, R1, R0, R0   # 0x71d0
        MOVI             R1, 127   # 0x71d4
        SETP_LT_NP       P1, R0, R1, R4   # 0x71d8
        MOVI48           R6, 2139095040   # 0x71dc
        MOV_P            R3, 1, R6, R0, R0   # 0x71e2
        SETP_EQ_NP       P1, R0, R0, R6   # 0x71e6
        MOV_P            R3, 1, R13, R0, R0   # 0x71ea
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x71ee
        MOV_P            R3, 2, R13, R0, R0   # 0x71f2
        XOR              R1, R5, R7, R0   # 0x71f6
        MOVI48           R4, 2147483648   # 0x71fa
        C_AND            R1, R4   # 0x7200
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x7202
        MOV_P            R3, 2, R6, R0, R0   # 0x7206
        SETP_EQ_NP       P2, R0, R2, R6   # 0x720a
        MOV_P            R3, 2, R6, R0, R0   # 0x720e
        OR               R5, R3, R1, R0   # 0x7212
        SEL              R1, 1, R11, R5, R0   # 0x7216
        MOV_P            R5, 2, R1, R0, R0   # 0x721a
        OR               R1, R2, R0, R0   # 0x721e
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x7222
        ST_PRED_LOCAL    2, 224   # 0x7226
        SETP_LT_U_NP     P2, R0, R6, R0   # 0x722a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x722e
        MOV_P            R5, 1, R11, R0, R0   # 0x7232
        MOV_P            R5, 2, R11, R0, R0   # 0x7236
        LD_PRED_LOCAL    2, 224   # 0x723a
        MOV_P            R5, 1, R11, R0, R0   # 0x723e
        MOVI48           R14, 8388607   # 0x7242
        LD_LOCAL         R0, 60   # 0x7248
        LD_LOCAL         R2, 92   # 0x724c
        LD_LOCAL         R7, 108   # 0x7250
        BRA              L753c   # 0x7254
L7258:  MOVI48           R2, 953267991   # 0x7258
        FFMA_F0          R1, R8, R2, R9   # 0x725e
        ST_LOCAL         R1, 28   # 0x7262
        LD_LOCAL         R1, 56   # 0x7266
        LD_LOCAL         R0, 64   # 0x726a
        FFMA_ACC_F0      R1, R0, R2   # 0x726e
        ST_LOCAL         R1, 32   # 0x7270
        LD_LOCAL         R1, 52   # 0x7274
        FFMA_F0          R0, R6, R2, R1   # 0x7278
        ST_LOCAL         R0, 36   # 0x727c
        MOVI             R10, 4   # 0x7280
        LD_LOCAL         R3, 124   # 0x7284
        LD_LOCAL         R4, 128   # 0x7288
        LD_LOCAL         R5, 132   # 0x728c
        LD_LOCAL         R2, 92   # 0x7290
        C_MOV            R6, R11   # 0x7294
        LD_LOCAL         R8, 72   # 0x7296
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x729a
        BRA_PRED         5, L7588   # 0x729e
        BRA              L758c   # 0x72a2
L72a6:  MOVI48           R0, 3100751639   # 0x72a6
        LD_LOCAL         R1, 48   # 0x72ac
        LD_LOCAL         R2, 68   # 0x72b0
        FFMA_ACC_F0      R1, R2, R0   # 0x72b4
        ST_LOCAL         R1, 28   # 0x72b6
        LD_LOCAL         R1, 56   # 0x72ba
        LD_LOCAL         R2, 64   # 0x72be
        FFMA_ACC_F0      R1, R2, R0   # 0x72c2
        ST_LOCAL         R1, 32   # 0x72c4
        LD_LOCAL         R1, 52   # 0x72c8
        LD_LOCAL         R2, 76   # 0x72cc
        FFMA_F0          R0, R2, R0, R1   # 0x72d0
        ST_LOCAL         R0, 36   # 0x72d4
        FSUB             R0, R8, R7, R0   # 0x72d8
        ST_LOCAL         R0, 16   # 0x72dc
        FABS_F0          R2, R0, R0, R0   # 0x72e0
        MOVI48           R12, 1266679808   # 0x72e4
        C_FMUL           R2, R12   # 0x72ea
        AND              R1, R0, R10, R0   # 0x72ec
        MOVI48           R0, 8388608   # 0x72f0
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x72f6
        ST_PRED_LOCAL    2, 224   # 0x72fa
        MOVI48           R13, 8388608   # 0x72fe
        SEL              R8, 1, R2, R1, R0   # 0x7304
        MOVI48           R0, 8388607   # 0x7308
        AND              R2, R8, R0, R0   # 0x730e
        MOVI48           R3, 8388607   # 0x7312
        MOVI48           R0, 2147483647   # 0x7318
        MOVI48           R6, 1065353216   # 0x731e
        OR               R11, R2, R6, R0   # 0x7324
        RCP_F32          R2, R11, R0, R0   # 0x7328
        FNEG_F0          R7, R11, R0, R0   # 0x732c
        FFMA_F0          R9, R7, R2, R6   # 0x7330
        FFMA_ACC_F0      R2, R2, R9   # 0x7334
        FSUB             R5, R6, R5, R0   # 0x7336
        FABS_F0          R9, R5, R0, R0   # 0x733a
        C_FMUL           R9, R12   # 0x733e
        FFMA_F0          R10, R7, R2, R6   # 0x7340
        FFMA_F0          R12, R2, R10, R2   # 0x7344
        AND              R2, R5, R0, R0   # 0x7348
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x734c
        ST_PRED_LOCAL    2, 228   # 0x7350
        SEL              R10, 1, R9, R2, R0   # 0x7354
        AND              R9, R10, R3, R0   # 0x7358
        MOVI48           R0, 1065353216   # 0x735c
        C_OR             R9, R0   # 0x7362
        FMUL             R13, R9, R12, R0   # 0x7364
        MOVI48           R0, 1056964608   # 0x7368
        FFMA_F0          R14, R7, R13, R9   # 0x736e
        FFMA_F0          R12, R14, R12, R13   # 0x7372
        ADDI             R13, R12, -1   # 0x7376
        FSUB             R14, R12, R13, R0   # 0x737a
        C_FMUL           R14, R0   # 0x737e
        MOVI48           R3, 1056964608   # 0x7380
        FFMA_F0          R0, R7, R12, R9   # 0x7386
        FFMA_F0          R11, R11, R14, R0   # 0x738a
        ANDI             R14, R12, 1   # 0x738e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x7392
        SEL              R14, 1, R13, R12, R0   # 0x7396
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x739a
        SEL              R6, 2, R14, R12, R0   # 0x739e
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x73a2
        MOV_P            R6, 2, R13, R0, R0   # 0x73a6
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x73aa
        SEL              R6, 2, R6, R12, R0   # 0x73ae
        ADDI             R11, R12, 1   # 0x73b2
        FSUB             R12, R11, R12, R0   # 0x73b6
        C_FMUL           R12, R3   # 0x73ba
        SEL              R13, 1, R11, R6, R0   # 0x73bc
        FFMA_F0          R12, R7, R12, R0   # 0x73c0
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x73c4
        SEL              R13, 1, R13, R6, R0   # 0x73c8
        MOVI             R14, 0   # 0x73cc
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x73d0
        MOV_P            R13, 1, R11, R0, R0   # 0x73d4
        SETP_LT_F_NP     P1, R0, R14, R0   # 0x73d8
        MOV_P            R6, 1, R13, R0, R0   # 0x73dc
        SHRI             R0, R8, 23   # 0x73e0
        MOVI             R11, 24   # 0x73e4
        LD_PRED_LOCAL    2, 224   # 0x73e8
        SEL              R8, 1, R11, R14, R0   # 0x73ec
        SUB              R0, R8, R0, R0   # 0x73f0
        SHRI             R8, R10, 23   # 0x73f4
        LD_PRED_LOCAL    2, 228   # 0x73f8
        SEL              R10, 1, R11, R14, R0   # 0x73fc
        C_SUB            R8, R10   # 0x7400
        C_ADD            R0, R8   # 0x7402
        SHRI             R8, R6, 23   # 0x7404
        C_ADD            R0, R8   # 0x7408
        MOVI             R12, 1   # 0x740a
        SUB              R8, R12, R0, R0   # 0x740e
        SETP_LT_NP       P1, R0, R11, R8   # 0x7412
        ST_PRED_LOCAL    2, 224   # 0x7416
        MOV_P            R8, 1, R11, R0, R0   # 0x741a
        FFMA_ACC_F0      R9, R7, R6   # 0x741e
        MOVI48           R3, 8388607   # 0x7420
        C_AND            R6, R3   # 0x7426
        ADDI             R7, R8, -1   # 0x7428
        SHL              R7, R12, R7, R0   # 0x742c
        SHL              R10, R12, R8, R0   # 0x7430
        ADDI             R10, R10, -1   # 0x7434
        MOVI48           R3, 8388608   # 0x7438
        OR               R11, R6, R3, R0   # 0x743e
        C_AND            R10, R11   # 0x7442
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x7444
        ST_PRED_LOCAL    2, 228   # 0x7448
        SETP_EQ_NP       P1, R0, R10, R7   # 0x744c
        ST_PRED_LOCAL    2, 232   # 0x7450
        SHR              R7, R11, R8, R0   # 0x7454
        MOVI48           R10, 2147483647   # 0x7458
        ANDI             R8, R7, 1   # 0x745e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x7462
        ST_PRED_LOCAL    2, 236   # 0x7466
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x746a
        ST_PRED_LOCAL    2, 240   # 0x746e
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x7472
        LD_PRED_LOCAL    4, 232   # 0x7476
        PAND             P1, 1, 2   # 0x747a
        LD_PRED_LOCAL    4, 236   # 0x747c
        POR              P1, 2, 1   # 0x7480
        LD_PRED_LOCAL    4, 228   # 0x7482
        PAND             P1, 2, 1   # 0x7486
        ADDI             R0, R0, -127   # 0x7488
        SHLI             R8, R0, 23   # 0x748c
        C_OR             R6, R8   # 0x7490
        LD_PRED_LOCAL    4, 224   # 0x7492
        POR              P1, 2, 1   # 0x7496
        MOVI48           R8, 1065353216   # 0x7498
        C_ADD            R6, R8   # 0x749e
        ADDI_P           R7, 1, R7, 1   # 0x74a0
        LD_PRED_LOCAL    2, 224   # 0x74a4
        MOV_P            R7, 1, R14, R0, R0   # 0x74a8
        MOVI48           R3, 4294967169   # 0x74ac
        SETP_LT_NP       P1, R0, R3, R0   # 0x74b2
        MOV_P            R7, 1, R6, R0, R0   # 0x74b6
        MOVI             R3, 127   # 0x74ba
        SETP_LT_NP       P1, R0, R3, R0   # 0x74be
        MOVI48           R3, 2139095040   # 0x74c2
        MOV_P            R7, 1, R3, R0, R0   # 0x74c8
        SETP_EQ_NP       P1, R0, R1, R3   # 0x74cc
        MOV_P            R7, 1, R14, R0, R0   # 0x74d0
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x74d4
        MOV_P            R7, 2, R14, R0, R0   # 0x74d8
        LD_LOCAL         R0, 16   # 0x74dc
        C_XOR            R0, R5   # 0x74e0
        MOVI48           R5, 2147483648   # 0x74e2
        C_AND            R0, R5   # 0x74e8
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x74ea
        MOV_P            R7, 2, R3, R0, R0   # 0x74ee
        SETP_EQ_NP       P2, R0, R2, R3   # 0x74f2
        MOV_P            R7, 2, R3, R0, R0   # 0x74f6
        OR               R5, R7, R0, R0   # 0x74fa
        SEL              R0, 1, R10, R5, R0   # 0x74fe
        MOV_P            R5, 2, R0, R0, R0   # 0x7502
        OR               R0, R2, R1, R0   # 0x7506
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x750a
        ST_PRED_LOCAL    2, 224   # 0x750e
        SETP_LT_U_NP     P2, R0, R3, R1   # 0x7512
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x7516
        MOV_P            R5, 1, R10, R0, R0   # 0x751a
        MOV_P            R5, 2, R10, R0, R0   # 0x751e
        LD_PRED_LOCAL    2, 224   # 0x7522
        MOV_P            R5, 1, R10, R0, R0   # 0x7526
        LD_LOCAL         R7, 24   # 0x752a
        LD_LOCAL         R2, 20   # 0x752e
        ST_LOCAL         R4, 60   # 0x7532
        MOVI48           R14, 8388607   # 0x7536
L753c:  LD_LOCAL         R0, 160   # 0x753c
        C_FMUL           R0, R5   # 0x7540
        ST_LOCAL         R0, 160   # 0x7542
        LD_LOCAL         R0, 156   # 0x7546
        C_FMUL           R0, R5   # 0x754a
        ST_LOCAL         R0, 156   # 0x754c
        LD_LOCAL         R0, 152   # 0x7550
        C_FMUL           R0, R5   # 0x7554
        ST_LOCAL         R0, 152   # 0x7556
        MOVI             R10, 0   # 0x755a
        MOVI48           R13, 1266679808   # 0x755e
        LD_LOCAL         R3, 124   # 0x7564
        LD_LOCAL         R4, 128   # 0x7568
        LD_LOCAL         R5, 132   # 0x756c
        LD_LOCAL         R0, 88   # 0x7570
        LD_LOCAL         R6, 112   # 0x7574
        LD_LOCAL         R8, 72   # 0x7578
        LD_LOCAL         R12, 104   # 0x757c
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x7580
        BRA_PRED         1, L758c   # 0x7584
L7588:  MOVI             R10, 0   # 0x7588
L758c:  C_MOV            R1, R7   # 0x758c
        ST_LOCAL         R2, 24   # 0x758e
        LD_LOCAL         R0, 60   # 0x7592
        ST_LOCAL         R0, 20   # 0x7596
L759a:  LD_LOCAL         R0, 40   # 0x759a
        MOVI48           R11, 2147483647   # 0x759e
        LD_LOCAL         R7, 88   # 0x75a4
L75a8:  ST_LOCAL         R6, 112   # 0x75a8
        ST_LOCAL         R7, 88   # 0x75ac
        C_FADD           R5, R8   # 0x75b0
        C_FADD           R4, R0   # 0x75b2
        LD_LOCAL         R0, 12   # 0x75b4
        C_FADD           R3, R0   # 0x75b8
        ORI              R0, R10, 4   # 0x75ba
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x75be
        MOVI48           R8, 1065353216   # 0x75c2
        BRA_PRED         5, L75de   # 0x75c8
        LD_LOCAL         R0, 116   # 0x75cc
        C_ADDI           R0, 1   # 0x75d0
        ST_LOCAL         R0, 116   # 0x75d2
        SETP_NE_NPI      P1, R0, R0, 8   # 0x75d6
        BRA_PRED         1, L443e   # 0x75da
L75de:  MOVI             R0, 2   # 0x75de
        LD_GLOBAL        R0, R0, 36   # 0x75e2
        MOVI             R1, 12   # 0x75e6
        LD_LOCAL         R2, 180   # 0x75ea
        MAD_ACC          R0, R2, R1   # 0x75ee
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x75f0
        C_FADD           R5, R1   # 0x75f4
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x75f6
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x75fa
        C_FADD           R4, R1   # 0x75fe
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x7600
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x7604
        C_FADD           R3, R1   # 0x7608
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x760a
        LD_LOCAL         R0, 196   # 0x760e
        LD_LOCAL         R7, 176   # 0x7612
        C_ADD            R7, R0   # 0x7616
        LD_LOCAL         R0, 184   # 0x7618
        SETP_LT_NP       P1, R0, R7, R0   # 0x761c
        LD_LOCAL         R4, 188   # 0x7620
        MOVI48           R10, 864026624   # 0x7624
        BRA_PRED         1, L3c10   # 0x762a
L762e:  LD_LOCAL         R2, 84   # 0x762e
        LD_LOCAL         R0, 44   # 0x7632
        C_ADD            R2, R0   # 0x7636
        LD_LOCAL         R1, 212   # 0x7638
        C_ADDI           R1, 1   # 0x763c
        LD_LOCAL         R0, 220   # 0x763e
        ST_LOCAL         R1, 212   # 0x7642
        SETP_NE_NP       P1, R0, R1, R0   # 0x7646
        BRA_PRED         5, L7656   # 0x764a
        BRA              L3bd8   # 0x764e
L7652:  LD_LOCAL         R2, 84   # 0x7652
L7656:  LD_LOCAL         R1, 224   # 0x7656
        C_SHLI           R1, 2   # 0x765a
        MOVI             R0, 2   # 0x765c
        LD_GLOBAL        R0, R0, 44   # 0x7660
        C_ADD            R0, R1   # 0x7664
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x7666
        C_EXIT           0   # 0x766a

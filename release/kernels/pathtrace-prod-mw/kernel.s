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
        BRA_PRED         1, L3b3e   # 0x005e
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
        BRA_PRED         1, L3b3e   # 0x0098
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
        BRA_PRED         1, L0f0c   # 0x10fc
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
        BRA_PRED         1, L0f0c   # 0x130a
        LD_LOCAL         R0, 16   # 0x130e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1312
        PXOR             P1, 1, 0   # 0x1316
        BRA_PRED         1, L1568   # 0x1318
        MOVI48           R0, 3212836864   # 0x131c
        LD_LOCAL         R1, 32   # 0x1322
        FSUB             R4, R0, R1, R0   # 0x1326
        ST_LOCAL         R4, 44   # 0x132a
        LD_LOCAL         R1, 108   # 0x132e
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1332
        ST_PRED_LOCAL    2, 224   # 0x1336
        LD_LOCAL         R0, 148   # 0x133a
        SEL              R2, 1, R0, R1, R0   # 0x133e
        MOVI48           R0, 8388607   # 0x1342
        C_AND            R0, R2   # 0x1348
        MOVI48           R9, 8388607   # 0x134a
        MOVI48           R8, 1065353216   # 0x1350
        OR               R1, R0, R8, R0   # 0x1356
        RCP_F32          R3, R1, R0, R0   # 0x135a
        FNEG_F0          R0, R1, R0, R0   # 0x135e
        FFMA_F0          R5, R0, R3, R8   # 0x1362
        FFMA_ACC_F0      R3, R3, R5   # 0x1366
        FABS_F0          R5, R4, R0, R0   # 0x1368
        C_FMUL           R5, R13   # 0x136c
        FFMA_F0          R6, R0, R3, R8   # 0x136e
        FFMA_F0          R7, R3, R6, R3   # 0x1372
        AND              R3, R4, R10, R0   # 0x1376
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x137a
        ST_PRED_LOCAL    2, 228   # 0x137e
        SEL              R6, 1, R5, R3, R0   # 0x1382
        AND              R5, R6, R9, R0   # 0x1386
        C_OR             R5, R8   # 0x138a
        FMUL             R8, R5, R7, R0   # 0x138c
        FFMA_F0          R9, R0, R8, R5   # 0x1390
        FFMA_F0          R7, R9, R7, R8   # 0x1394
        ADDI             R8, R7, -1   # 0x1398
        FSUB             R9, R7, R8, R0   # 0x139c
        MOVI48           R4, 1056964608   # 0x13a0
        C_FMUL           R9, R4   # 0x13a6
        FFMA_F0          R10, R0, R7, R5   # 0x13a8
        FFMA_F0          R1, R1, R9, R10   # 0x13ac
        ANDI             R9, R7, 1   # 0x13b0
        SETP_NE_NPI      P1, R0, R9, 0   # 0x13b4
        SEL              R9, 1, R8, R7, R0   # 0x13b8
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x13bc
        SEL              R9, 2, R9, R7, R0   # 0x13c0
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x13c4
        MOV_P            R9, 2, R8, R0, R0   # 0x13c8
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x13cc
        SEL              R1, 2, R9, R7, R0   # 0x13d0
        ADDI             R8, R7, 1   # 0x13d4
        FSUB             R7, R8, R7, R0   # 0x13d8
        C_FMUL           R7, R4   # 0x13dc
        SEL              R9, 1, R8, R1, R0   # 0x13de
        FFMA_F0          R7, R0, R7, R10   # 0x13e2
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x13e6
        MOVI48           R11, 8388608   # 0x13ea
        SEL              R9, 1, R9, R1, R0   # 0x13f0
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x13f4
        MOV_P            R9, 1, R8, R0, R0   # 0x13f8
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x13fc
        MOV_P            R1, 1, R9, R0, R0   # 0x1400
        SHRI             R7, R2, 23   # 0x1404
        MOVI             R2, 0   # 0x1408
        MOVI             R4, 24   # 0x140c
        LD_PRED_LOCAL    2, 224   # 0x1410
        SEL              R8, 1, R4, R2, R0   # 0x1414
        SUB              R7, R8, R7, R0   # 0x1418
        SHRI             R6, R6, 23   # 0x141c
        LD_PRED_LOCAL    2, 228   # 0x1420
        SEL              R8, 1, R4, R2, R0   # 0x1424
        C_SUB            R6, R8   # 0x1428
        C_ADD            R6, R7   # 0x142a
        SHRI             R7, R1, 23   # 0x142c
        C_ADD            R6, R7   # 0x1430
        MOVI             R9, 1   # 0x1432
        SUB              R7, R9, R6, R0   # 0x1436
        SETP_LT_NP       P1, R0, R4, R7   # 0x143a
        ST_PRED_LOCAL    2, 224   # 0x143e
        MOV_P            R7, 1, R4, R0, R0   # 0x1442
        FFMA_ACC_F0      R5, R0, R1   # 0x1446
        MOVI48           R0, 8388607   # 0x1448
        C_AND            R1, R0   # 0x144e
        ADDI             R0, R7, -1   # 0x1450
        SHL              R0, R9, R0, R0   # 0x1454
        SHL              R8, R9, R7, R0   # 0x1458
        ADDI             R8, R8, -1   # 0x145c
        OR               R9, R1, R11, R0   # 0x1460
        C_AND            R8, R9   # 0x1464
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x1466
        ST_PRED_LOCAL    2, 228   # 0x146a
        MOVI48           R10, 2147483647   # 0x146e
        SETP_EQ_NP       P1, R0, R8, R0   # 0x1474
        ST_PRED_LOCAL    2, 232   # 0x1478
        SHR              R0, R9, R7, R0   # 0x147c
        ANDI             R7, R0, 1   # 0x1480
        SETP_NE_NPI      P1, R0, R7, 0   # 0x1484
        ST_PRED_LOCAL    2, 236   # 0x1488
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x148c
        ST_PRED_LOCAL    2, 240   # 0x1490
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1494
        LD_PRED_LOCAL    4, 232   # 0x1498
        PAND             P1, 1, 2   # 0x149c
        LD_PRED_LOCAL    4, 236   # 0x149e
        POR              P1, 2, 1   # 0x14a2
        LD_PRED_LOCAL    4, 228   # 0x14a4
        PAND             P1, 2, 1   # 0x14a8
        ADDI             R5, R6, -127   # 0x14aa
        SHLI             R6, R5, 23   # 0x14ae
        C_OR             R1, R6   # 0x14b2
        LD_PRED_LOCAL    4, 224   # 0x14b4
        POR              P1, 2, 1   # 0x14b8
        MOVI48           R4, 1065353216   # 0x14ba
        C_ADD            R1, R4   # 0x14c0
        ADDI_P           R0, 1, R0, 1   # 0x14c2
        LD_PRED_LOCAL    2, 224   # 0x14c6
        MOV_P            R0, 1, R2, R0, R0   # 0x14ca
        MOVI48           R4, 4294967169   # 0x14ce
        SETP_LT_NP       P1, R0, R4, R5   # 0x14d4
        MOV_P            R0, 1, R1, R0, R0   # 0x14d8
        LD_LOCAL         R1, 16   # 0x14dc
        LD_LOCAL         R4, 44   # 0x14e0
        C_XOR            R1, R4   # 0x14e4
        MOVI48           R4, 2147483648   # 0x14e6
        C_AND            R1, R4   # 0x14ec
        MOVI             R4, 127   # 0x14ee
        SETP_LT_NP       P1, R0, R4, R5   # 0x14f2
        MOVI48           R5, 2139095040   # 0x14f6
        MOV_P            R0, 1, R5, R0, R0   # 0x14fc
        LD_LOCAL         R6, 108   # 0x1500
        SETP_EQ_NP       P1, R0, R6, R5   # 0x1504
        MOV_P            R0, 1, R2, R0, R0   # 0x1508
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x150c
        MOV_P            R0, 2, R2, R0, R0   # 0x1510
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1514
        MOV_P            R0, 2, R5, R0, R0   # 0x1518
        SETP_EQ_NP       P2, R0, R3, R5   # 0x151c
        MOV_P            R0, 2, R5, R0, R0   # 0x1520
        C_OR             R0, R1   # 0x1524
        SEL              R1, 1, R10, R0, R0   # 0x1526
        MOV_P            R0, 2, R1, R0, R0   # 0x152a
        OR               R1, R3, R6, R0   # 0x152e
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x1532
        ST_PRED_LOCAL    2, 224   # 0x1536
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x153a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x153e
        MOV_P            R0, 1, R10, R0, R0   # 0x1542
        MOV_P            R0, 2, R10, R0, R0   # 0x1546
        LD_PRED_LOCAL    2, 224   # 0x154a
        MOV_P            R0, 1, R10, R0, R0   # 0x154e
        MOVI48           R3, 4294967295   # 0x1552
        LD_LOCAL         R1, 12   # 0x1558
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x155c
        BRA_PRED         1, L17a8   # 0x1560
        BRA              L17ae   # 0x1564
L1568:  LD_LOCAL         R1, 108   # 0x1568
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x156c
        ST_PRED_LOCAL    2, 224   # 0x1570
        LD_LOCAL         R0, 148   # 0x1574
        SEL              R2, 1, R0, R1, R0   # 0x1578
        MOVI48           R0, 8388607   # 0x157c
        C_AND            R0, R2   # 0x1582
        MOVI48           R9, 8388607   # 0x1584
        MOVI48           R8, 1065353216   # 0x158a
        OR               R1, R0, R8, R0   # 0x1590
        RCP_F32          R3, R1, R0, R0   # 0x1594
        FNEG_F0          R0, R1, R0, R0   # 0x1598
        FFMA_F0          R4, R0, R3, R8   # 0x159c
        FFMA_ACC_F0      R3, R3, R4   # 0x15a0
        LD_LOCAL         R4, 32   # 0x15a2
        FSUB             R4, R8, R4, R0   # 0x15a6
        ST_LOCAL         R4, 44   # 0x15aa
        FABS_F0          R5, R4, R0, R0   # 0x15ae
        C_FMUL           R5, R13   # 0x15b2
        FFMA_F0          R6, R0, R3, R8   # 0x15b4
        FFMA_F0          R7, R3, R6, R3   # 0x15b8
        AND              R3, R4, R10, R0   # 0x15bc
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x15c0
        ST_PRED_LOCAL    2, 228   # 0x15c4
        SEL              R6, 1, R5, R3, R0   # 0x15c8
        AND              R5, R6, R9, R0   # 0x15cc
        C_OR             R5, R8   # 0x15d0
        FMUL             R8, R5, R7, R0   # 0x15d2
        FFMA_F0          R9, R0, R8, R5   # 0x15d6
        FFMA_F0          R7, R9, R7, R8   # 0x15da
        ADDI             R8, R7, -1   # 0x15de
        FSUB             R9, R7, R8, R0   # 0x15e2
        MOVI48           R4, 1056964608   # 0x15e6
        C_FMUL           R9, R4   # 0x15ec
        FFMA_F0          R10, R0, R7, R5   # 0x15ee
        FFMA_F0          R1, R1, R9, R10   # 0x15f2
        ANDI             R9, R7, 1   # 0x15f6
        SETP_NE_NPI      P1, R0, R9, 0   # 0x15fa
        SEL              R9, 1, R8, R7, R0   # 0x15fe
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1602
        SEL              R9, 2, R9, R7, R0   # 0x1606
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x160a
        MOV_P            R9, 2, R8, R0, R0   # 0x160e
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1612
        SEL              R1, 2, R9, R7, R0   # 0x1616
        ADDI             R8, R7, 1   # 0x161a
        FSUB             R7, R8, R7, R0   # 0x161e
        C_FMUL           R7, R4   # 0x1622
        SEL              R9, 1, R8, R1, R0   # 0x1624
        FFMA_F0          R7, R0, R7, R10   # 0x1628
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x162c
        MOVI48           R11, 8388608   # 0x1630
        SEL              R9, 1, R9, R1, R0   # 0x1636
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x163a
        MOV_P            R9, 1, R8, R0, R0   # 0x163e
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1642
        MOV_P            R1, 1, R9, R0, R0   # 0x1646
        SHRI             R2, R2, 23   # 0x164a
        MOVI             R4, 24   # 0x164e
        LD_PRED_LOCAL    2, 224   # 0x1652
        SEL              R7, 1, R4, R12, R0   # 0x1656
        SUB              R2, R7, R2, R0   # 0x165a
        SHRI             R6, R6, 23   # 0x165e
        LD_PRED_LOCAL    2, 228   # 0x1662
        SEL              R7, 1, R4, R12, R0   # 0x1666
        C_SUB            R6, R7   # 0x166a
        C_ADD            R2, R6   # 0x166c
        SHRI             R6, R1, 23   # 0x166e
        C_ADD            R6, R2   # 0x1672
        MOVI             R2, 1   # 0x1674
        SUB              R7, R2, R6, R0   # 0x1678
        SETP_LT_NP       P1, R0, R4, R7   # 0x167c
        ST_PRED_LOCAL    2, 224   # 0x1680
        MOV_P            R7, 1, R4, R0, R0   # 0x1684
        FFMA_ACC_F0      R5, R0, R1   # 0x1688
        MOVI48           R0, 8388607   # 0x168a
        C_AND            R1, R0   # 0x1690
        ADDI             R0, R7, -1   # 0x1692
        SHL              R0, R2, R0, R0   # 0x1696
        SHL              R8, R2, R7, R0   # 0x169a
        ADDI             R8, R8, -1   # 0x169e
        OR               R9, R1, R11, R0   # 0x16a2
        C_AND            R8, R9   # 0x16a6
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x16a8
        ST_PRED_LOCAL    2, 228   # 0x16ac
        MOVI48           R10, 2147483647   # 0x16b0
        SETP_EQ_NP       P1, R0, R8, R0   # 0x16b6
        ST_PRED_LOCAL    2, 232   # 0x16ba
        SHR              R0, R9, R7, R0   # 0x16be
        ANDI             R7, R0, 1   # 0x16c2
        SETP_NE_NPI      P1, R0, R7, 0   # 0x16c6
        ST_PRED_LOCAL    2, 236   # 0x16ca
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x16ce
        ST_PRED_LOCAL    2, 240   # 0x16d2
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x16d6
        LD_PRED_LOCAL    4, 232   # 0x16da
        PAND             P1, 1, 2   # 0x16de
        LD_PRED_LOCAL    4, 236   # 0x16e0
        POR              P1, 2, 1   # 0x16e4
        LD_PRED_LOCAL    4, 228   # 0x16e6
        PAND             P1, 2, 1   # 0x16ea
        ADDI             R5, R6, -127   # 0x16ec
        SHLI             R6, R5, 23   # 0x16f0
        C_OR             R1, R6   # 0x16f4
        LD_PRED_LOCAL    4, 224   # 0x16f6
        POR              P1, 2, 1   # 0x16fa
        MOVI48           R4, 1065353216   # 0x16fc
        C_ADD            R1, R4   # 0x1702
        ADDI_P           R0, 1, R0, 1   # 0x1704
        LD_PRED_LOCAL    2, 224   # 0x1708
        MOV_P            R0, 1, R12, R0, R0   # 0x170c
        MOVI48           R4, 4294967169   # 0x1710
        SETP_LT_NP       P1, R0, R4, R5   # 0x1716
        MOV_P            R0, 1, R1, R0, R0   # 0x171a
        MOVI             R1, 127   # 0x171e
        SETP_LT_NP       P1, R0, R1, R5   # 0x1722
        MOVI48           R5, 2139095040   # 0x1726
        MOV_P            R0, 1, R5, R0, R0   # 0x172c
        LD_LOCAL         R6, 108   # 0x1730
        SETP_EQ_NP       P1, R0, R6, R5   # 0x1734
        MOV_P            R0, 1, R12, R0, R0   # 0x1738
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x173c
        MOV_P            R0, 2, R12, R0, R0   # 0x1740
        LD_LOCAL         R1, 16   # 0x1744
        LD_LOCAL         R4, 44   # 0x1748
        C_XOR            R1, R4   # 0x174c
        MOVI48           R4, 2147483648   # 0x174e
        C_AND            R1, R4   # 0x1754
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1756
        MOV_P            R0, 2, R5, R0, R0   # 0x175a
        SETP_EQ_NP       P2, R0, R3, R5   # 0x175e
        MOV_P            R0, 2, R5, R0, R0   # 0x1762
        C_OR             R0, R1   # 0x1766
        SEL              R1, 1, R10, R0, R0   # 0x1768
        MOV_P            R0, 2, R1, R0, R0   # 0x176c
        OR               R1, R3, R6, R0   # 0x1770
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x1774
        ST_PRED_LOCAL    2, 224   # 0x1778
        SETP_LT_U_NP     P2, R0, R5, R6   # 0x177c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1780
        MOV_P            R0, 1, R10, R0, R0   # 0x1784
        MOV_P            R0, 2, R10, R0, R0   # 0x1788
        LD_PRED_LOCAL    2, 224   # 0x178c
        MOV_P            R0, 1, R10, R0, R0   # 0x1790
        LD_LOCAL         R1, 12   # 0x1794
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1798
        PXOR             P1, 1, 0   # 0x179c
        MOVI48           R3, 4294967295   # 0x179e
        BRA_PRED         1, L17ae   # 0x17a4
L17a8:  ST_LOCAL         R0, 12   # 0x17a8
        C_MOV            R3, R2   # 0x17ac
L17ae:  ST_LOCAL         R3, 44   # 0x17ae
        LD_LOCAL         R0, 40   # 0x17b2
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x17b6
        PXOR             P1, 1, 0   # 0x17ba
        BRA_PRED         1, L1a06   # 0x17bc
        MOVI48           R0, 3212836864   # 0x17c0
        LD_LOCAL         R1, 28   # 0x17c6
        FSUB             R2, R0, R1, R0   # 0x17ca
        ST_LOCAL         R2, 48   # 0x17ce
        LD_LOCAL         R1, 104   # 0x17d2
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x17d6
        ST_PRED_LOCAL    2, 224   # 0x17da
        LD_LOCAL         R0, 144   # 0x17de
        SEL              R4, 1, R0, R1, R0   # 0x17e2
        MOVI48           R0, 8388607   # 0x17e6
        C_AND            R0, R4   # 0x17ec
        MOVI48           R9, 8388607   # 0x17ee
        MOVI48           R8, 1065353216   # 0x17f4
        OR               R1, R0, R8, R0   # 0x17fa
        RCP_F32          R3, R1, R0, R0   # 0x17fe
        FNEG_F0          R0, R1, R0, R0   # 0x1802
        FFMA_F0          R5, R0, R3, R8   # 0x1806
        FFMA_ACC_F0      R3, R3, R5   # 0x180a
        FABS_F0          R5, R2, R0, R0   # 0x180c
        C_FMUL           R5, R13   # 0x1810
        FFMA_F0          R6, R0, R3, R8   # 0x1812
        FFMA_F0          R7, R3, R6, R3   # 0x1816
        AND              R3, R2, R10, R0   # 0x181a
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x181e
        ST_PRED_LOCAL    2, 228   # 0x1822
        SEL              R6, 1, R5, R3, R0   # 0x1826
        AND              R5, R6, R9, R0   # 0x182a
        C_OR             R5, R8   # 0x182e
        FMUL             R8, R5, R7, R0   # 0x1830
        FFMA_F0          R9, R0, R8, R5   # 0x1834
        FFMA_F0          R7, R9, R7, R8   # 0x1838
        ADDI             R8, R7, -1   # 0x183c
        FSUB             R9, R7, R8, R0   # 0x1840
        MOVI48           R2, 1056964608   # 0x1844
        C_FMUL           R9, R2   # 0x184a
        FFMA_F0          R10, R0, R7, R5   # 0x184c
        FFMA_F0          R1, R1, R9, R10   # 0x1850
        ANDI             R9, R7, 1   # 0x1854
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1858
        SEL              R9, 1, R8, R7, R0   # 0x185c
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1860
        SEL              R9, 2, R9, R7, R0   # 0x1864
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1868
        MOV_P            R9, 2, R8, R0, R0   # 0x186c
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1870
        SEL              R1, 2, R9, R7, R0   # 0x1874
        ADDI             R8, R7, 1   # 0x1878
        FSUB             R7, R8, R7, R0   # 0x187c
        C_FMUL           R7, R2   # 0x1880
        SEL              R9, 1, R8, R1, R0   # 0x1882
        FFMA_F0          R7, R0, R7, R10   # 0x1886
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x188a
        MOVI48           R11, 8388608   # 0x188e
        SEL              R9, 1, R9, R1, R0   # 0x1894
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1898
        MOV_P            R9, 1, R8, R0, R0   # 0x189c
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x18a0
        MOVI48           R10, 2147483647   # 0x18a4
        MOV_P            R1, 1, R9, R0, R0   # 0x18aa
        SHRI             R4, R4, 23   # 0x18ae
        MOVI             R2, 24   # 0x18b2
        LD_PRED_LOCAL    2, 224   # 0x18b6
        SEL              R7, 1, R2, R12, R0   # 0x18ba
        SUB              R4, R7, R4, R0   # 0x18be
        SHRI             R6, R6, 23   # 0x18c2
        LD_PRED_LOCAL    2, 228   # 0x18c6
        SEL              R7, 1, R2, R12, R0   # 0x18ca
        C_SUB            R6, R7   # 0x18ce
        C_ADD            R4, R6   # 0x18d0
        SHRI             R6, R1, 23   # 0x18d2
        C_ADD            R4, R6   # 0x18d6
        MOVI             R8, 1   # 0x18d8
        SUB              R6, R8, R4, R0   # 0x18dc
        SETP_LT_NP       P1, R0, R2, R6   # 0x18e0
        ST_PRED_LOCAL    2, 224   # 0x18e4
        MOV_P            R6, 1, R2, R0, R0   # 0x18e8
        FFMA_ACC_F0      R5, R0, R1   # 0x18ec
        MOVI48           R0, 8388607   # 0x18ee
        C_AND            R1, R0   # 0x18f4
        ADDI             R0, R6, -1   # 0x18f6
        SHL              R0, R8, R0, R0   # 0x18fa
        SHL              R7, R8, R6, R0   # 0x18fe
        ADDI             R7, R7, -1   # 0x1902
        OR               R8, R1, R11, R0   # 0x1906
        C_AND            R7, R8   # 0x190a
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x190c
        ST_PRED_LOCAL    2, 228   # 0x1910
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1914
        ST_PRED_LOCAL    2, 232   # 0x1918
        SHR              R0, R8, R6, R0   # 0x191c
        ANDI             R6, R0, 1   # 0x1920
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1924
        ST_PRED_LOCAL    2, 236   # 0x1928
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x192c
        ST_PRED_LOCAL    2, 240   # 0x1930
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1934
        LD_PRED_LOCAL    4, 232   # 0x1938
        PAND             P1, 1, 2   # 0x193c
        LD_PRED_LOCAL    4, 236   # 0x193e
        POR              P1, 2, 1   # 0x1942
        LD_PRED_LOCAL    4, 228   # 0x1944
        PAND             P1, 2, 1   # 0x1948
        ADDI             R4, R4, -127   # 0x194a
        SHLI             R5, R4, 23   # 0x194e
        C_OR             R1, R5   # 0x1952
        LD_PRED_LOCAL    4, 224   # 0x1954
        POR              P1, 2, 1   # 0x1958
        MOVI48           R2, 1065353216   # 0x195a
        C_ADD            R1, R2   # 0x1960
        ADDI_P           R0, 1, R0, 1   # 0x1962
        LD_PRED_LOCAL    2, 224   # 0x1966
        MOV_P            R0, 1, R12, R0, R0   # 0x196a
        MOVI48           R2, 4294967169   # 0x196e
        SETP_LT_NP       P1, R0, R2, R4   # 0x1974
        MOV_P            R0, 1, R1, R0, R0   # 0x1978
        MOVI             R1, 127   # 0x197c
        SETP_LT_NP       P1, R0, R1, R4   # 0x1980
        MOVI48           R4, 2139095040   # 0x1984
        MOV_P            R0, 1, R4, R0, R0   # 0x198a
        LD_LOCAL         R5, 104   # 0x198e
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1992
        MOV_P            R0, 1, R12, R0, R0   # 0x1996
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x199a
        MOV_P            R0, 2, R12, R0, R0   # 0x199e
        LD_LOCAL         R1, 40   # 0x19a2
        LD_LOCAL         R2, 48   # 0x19a6
        C_XOR            R1, R2   # 0x19aa
        MOVI48           R2, 2147483648   # 0x19ac
        C_AND            R1, R2   # 0x19b2
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x19b4
        MOV_P            R0, 2, R4, R0, R0   # 0x19b8
        SETP_EQ_NP       P2, R0, R3, R4   # 0x19bc
        MOV_P            R0, 2, R4, R0, R0   # 0x19c0
        C_OR             R0, R1   # 0x19c4
        SEL              R1, 1, R10, R0, R0   # 0x19c6
        MOV_P            R0, 2, R1, R0, R0   # 0x19ca
        OR               R1, R3, R5, R0   # 0x19ce
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x19d2
        ST_PRED_LOCAL    2, 224   # 0x19d6
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x19da
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x19de
        MOV_P            R0, 1, R10, R0, R0   # 0x19e2
        MOV_P            R0, 2, R10, R0, R0   # 0x19e6
        LD_PRED_LOCAL    2, 224   # 0x19ea
        MOV_P            R0, 1, R10, R0, R0   # 0x19ee
        MOVI             R2, 2   # 0x19f2
        LD_LOCAL         R1, 12   # 0x19f6
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x19fa
        BRA_PRED         1, L1c44   # 0x19fe
        BRA              L1c4c   # 0x1a02
L1a06:  LD_LOCAL         R1, 104   # 0x1a06
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1a0a
        ST_PRED_LOCAL    2, 224   # 0x1a0e
        LD_LOCAL         R0, 144   # 0x1a12
        SEL              R4, 1, R0, R1, R0   # 0x1a16
        MOVI48           R0, 8388607   # 0x1a1a
        C_AND            R0, R4   # 0x1a20
        MOVI48           R9, 8388607   # 0x1a22
        MOVI48           R8, 1065353216   # 0x1a28
        OR               R1, R0, R8, R0   # 0x1a2e
        RCP_F32          R2, R1, R0, R0   # 0x1a32
        FNEG_F0          R0, R1, R0, R0   # 0x1a36
        FFMA_F0          R3, R0, R2, R8   # 0x1a3a
        FFMA_ACC_F0      R2, R2, R3   # 0x1a3e
        LD_LOCAL         R3, 28   # 0x1a40
        FSUB             R3, R8, R3, R0   # 0x1a44
        ST_LOCAL         R3, 48   # 0x1a48
        FABS_F0          R5, R3, R0, R0   # 0x1a4c
        C_FMUL           R5, R13   # 0x1a50
        FFMA_F0          R6, R0, R2, R8   # 0x1a52
        FFMA_F0          R7, R2, R6, R2   # 0x1a56
        AND              R2, R3, R10, R0   # 0x1a5a
        SETP_LT_U_NP     P1, R0, R2, R11   # 0x1a5e
        ST_PRED_LOCAL    2, 228   # 0x1a62
        SEL              R6, 1, R5, R2, R0   # 0x1a66
        AND              R5, R6, R9, R0   # 0x1a6a
        C_OR             R5, R8   # 0x1a6e
        FMUL             R8, R5, R7, R0   # 0x1a70
        FFMA_F0          R9, R0, R8, R5   # 0x1a74
        FFMA_F0          R7, R9, R7, R8   # 0x1a78
        ADDI             R8, R7, -1   # 0x1a7c
        FSUB             R9, R7, R8, R0   # 0x1a80
        MOVI48           R3, 1056964608   # 0x1a84
        C_FMUL           R9, R3   # 0x1a8a
        FFMA_F0          R10, R0, R7, R5   # 0x1a8c
        FFMA_F0          R1, R1, R9, R10   # 0x1a90
        ANDI             R9, R7, 1   # 0x1a94
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1a98
        SEL              R9, 1, R8, R7, R0   # 0x1a9c
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1aa0
        SEL              R9, 2, R9, R7, R0   # 0x1aa4
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1aa8
        MOV_P            R9, 2, R8, R0, R0   # 0x1aac
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1ab0
        SEL              R1, 2, R9, R7, R0   # 0x1ab4
        ADDI             R8, R7, 1   # 0x1ab8
        FSUB             R7, R8, R7, R0   # 0x1abc
        C_FMUL           R7, R3   # 0x1ac0
        SEL              R9, 1, R8, R1, R0   # 0x1ac2
        FFMA_F0          R7, R0, R7, R10   # 0x1ac6
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1aca
        MOVI48           R11, 8388608   # 0x1ace
        SEL              R9, 1, R9, R1, R0   # 0x1ad4
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1ad8
        MOV_P            R9, 1, R8, R0, R0   # 0x1adc
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1ae0
        MOVI48           R10, 2147483647   # 0x1ae4
        MOV_P            R1, 1, R9, R0, R0   # 0x1aea
        SHRI             R4, R4, 23   # 0x1aee
        MOVI             R3, 24   # 0x1af2
        LD_PRED_LOCAL    2, 224   # 0x1af6
        SEL              R7, 1, R3, R12, R0   # 0x1afa
        SUB              R4, R7, R4, R0   # 0x1afe
        SHRI             R6, R6, 23   # 0x1b02
        LD_PRED_LOCAL    2, 228   # 0x1b06
        SEL              R7, 1, R3, R12, R0   # 0x1b0a
        C_SUB            R6, R7   # 0x1b0e
        C_ADD            R4, R6   # 0x1b10
        SHRI             R6, R1, 23   # 0x1b12
        C_ADD            R4, R6   # 0x1b16
        MOVI             R8, 1   # 0x1b18
        SUB              R6, R8, R4, R0   # 0x1b1c
        SETP_LT_NP       P1, R0, R3, R6   # 0x1b20
        ST_PRED_LOCAL    2, 224   # 0x1b24
        MOV_P            R6, 1, R3, R0, R0   # 0x1b28
        FFMA_ACC_F0      R5, R0, R1   # 0x1b2c
        MOVI48           R0, 8388607   # 0x1b2e
        C_AND            R1, R0   # 0x1b34
        ADDI             R0, R6, -1   # 0x1b36
        SHL              R0, R8, R0, R0   # 0x1b3a
        SHL              R7, R8, R6, R0   # 0x1b3e
        ADDI             R7, R7, -1   # 0x1b42
        OR               R8, R1, R11, R0   # 0x1b46
        C_AND            R7, R8   # 0x1b4a
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1b4c
        ST_PRED_LOCAL    2, 228   # 0x1b50
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1b54
        ST_PRED_LOCAL    2, 232   # 0x1b58
        SHR              R0, R8, R6, R0   # 0x1b5c
        ANDI             R6, R0, 1   # 0x1b60
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1b64
        ST_PRED_LOCAL    2, 236   # 0x1b68
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1b6c
        ST_PRED_LOCAL    2, 240   # 0x1b70
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1b74
        LD_PRED_LOCAL    4, 232   # 0x1b78
        PAND             P1, 1, 2   # 0x1b7c
        LD_PRED_LOCAL    4, 236   # 0x1b7e
        POR              P1, 2, 1   # 0x1b82
        LD_PRED_LOCAL    4, 228   # 0x1b84
        PAND             P1, 2, 1   # 0x1b88
        ADDI             R4, R4, -127   # 0x1b8a
        SHLI             R5, R4, 23   # 0x1b8e
        C_OR             R1, R5   # 0x1b92
        LD_PRED_LOCAL    4, 224   # 0x1b94
        POR              P1, 2, 1   # 0x1b98
        MOVI48           R3, 1065353216   # 0x1b9a
        C_ADD            R1, R3   # 0x1ba0
        ADDI_P           R0, 1, R0, 1   # 0x1ba2
        LD_PRED_LOCAL    2, 224   # 0x1ba6
        MOV_P            R0, 1, R12, R0, R0   # 0x1baa
        MOVI48           R3, 4294967169   # 0x1bae
        SETP_LT_NP       P1, R0, R3, R4   # 0x1bb4
        MOV_P            R0, 1, R1, R0, R0   # 0x1bb8
        MOVI             R1, 127   # 0x1bbc
        SETP_LT_NP       P1, R0, R1, R4   # 0x1bc0
        MOVI48           R4, 2139095040   # 0x1bc4
        MOV_P            R0, 1, R4, R0, R0   # 0x1bca
        LD_LOCAL         R5, 104   # 0x1bce
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1bd2
        MOV_P            R0, 1, R12, R0, R0   # 0x1bd6
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1bda
        MOV_P            R0, 2, R12, R0, R0   # 0x1bde
        LD_LOCAL         R1, 40   # 0x1be2
        LD_LOCAL         R3, 48   # 0x1be6
        C_XOR            R1, R3   # 0x1bea
        MOVI48           R3, 2147483648   # 0x1bec
        C_AND            R1, R3   # 0x1bf2
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x1bf4
        MOV_P            R0, 2, R4, R0, R0   # 0x1bf8
        SETP_EQ_NP       P2, R0, R2, R4   # 0x1bfc
        MOV_P            R0, 2, R4, R0, R0   # 0x1c00
        C_OR             R0, R1   # 0x1c04
        SEL              R1, 1, R10, R0, R0   # 0x1c06
        MOV_P            R0, 2, R1, R0, R0   # 0x1c0a
        OR               R1, R2, R5, R0   # 0x1c0e
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1c12
        ST_PRED_LOCAL    2, 224   # 0x1c16
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1c1a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1c1e
        MOV_P            R0, 1, R10, R0, R0   # 0x1c22
        MOV_P            R0, 2, R10, R0, R0   # 0x1c26
        LD_PRED_LOCAL    2, 224   # 0x1c2a
        MOV_P            R0, 1, R10, R0, R0   # 0x1c2e
        LD_LOCAL         R1, 12   # 0x1c32
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1c36
        PXOR             P1, 1, 0   # 0x1c3a
        MOVI             R2, 3   # 0x1c3c
        BRA_PRED         1, L1c4c   # 0x1c40
L1c44:  ST_LOCAL         R0, 12   # 0x1c44
        ST_LOCAL         R2, 44   # 0x1c48
L1c4c:  LD_LOCAL         R0, 20   # 0x1c4c
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x1c50
        PXOR             P1, 1, 0   # 0x1c54
        BRA_PRED         1, L1ea6   # 0x1c56
        MOVI48           R0, 3212836864   # 0x1c5a
        LD_LOCAL         R1, 24   # 0x1c60
        FSUB             R2, R0, R1, R0   # 0x1c64
        ST_LOCAL         R2, 48   # 0x1c68
        LD_LOCAL         R1, 100   # 0x1c6c
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1c70
        ST_PRED_LOCAL    2, 224   # 0x1c74
        LD_LOCAL         R0, 140   # 0x1c78
        SEL              R4, 1, R0, R1, R0   # 0x1c7c
        MOVI48           R0, 8388607   # 0x1c80
        C_AND            R0, R4   # 0x1c86
        MOVI48           R9, 8388607   # 0x1c88
        MOVI48           R8, 1065353216   # 0x1c8e
        OR               R1, R0, R8, R0   # 0x1c94
        RCP_F32          R3, R1, R0, R0   # 0x1c98
        FNEG_F0          R0, R1, R0, R0   # 0x1c9c
        FFMA_F0          R5, R0, R3, R8   # 0x1ca0
        FFMA_ACC_F0      R3, R3, R5   # 0x1ca4
        FABS_F0          R5, R2, R0, R0   # 0x1ca6
        C_FMUL           R5, R13   # 0x1caa
        FFMA_F0          R6, R0, R3, R8   # 0x1cac
        FFMA_F0          R7, R3, R6, R3   # 0x1cb0
        AND              R3, R2, R10, R0   # 0x1cb4
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1cb8
        ST_PRED_LOCAL    2, 228   # 0x1cbc
        SEL              R6, 1, R5, R3, R0   # 0x1cc0
        AND              R5, R6, R9, R0   # 0x1cc4
        C_OR             R5, R8   # 0x1cc8
        FMUL             R8, R5, R7, R0   # 0x1cca
        FFMA_F0          R9, R0, R8, R5   # 0x1cce
        FFMA_F0          R7, R9, R7, R8   # 0x1cd2
        ADDI             R8, R7, -1   # 0x1cd6
        FSUB             R9, R7, R8, R0   # 0x1cda
        MOVI48           R2, 1056964608   # 0x1cde
        C_FMUL           R9, R2   # 0x1ce4
        FFMA_F0          R10, R0, R7, R5   # 0x1ce6
        FFMA_F0          R1, R1, R9, R10   # 0x1cea
        ANDI             R9, R7, 1   # 0x1cee
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1cf2
        SEL              R9, 1, R8, R7, R0   # 0x1cf6
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1cfa
        SEL              R9, 2, R9, R7, R0   # 0x1cfe
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1d02
        MOV_P            R9, 2, R8, R0, R0   # 0x1d06
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1d0a
        SEL              R1, 2, R9, R7, R0   # 0x1d0e
        ADDI             R8, R7, 1   # 0x1d12
        FSUB             R7, R8, R7, R0   # 0x1d16
        C_FMUL           R7, R2   # 0x1d1a
        SEL              R9, 1, R8, R1, R0   # 0x1d1c
        FFMA_F0          R7, R0, R7, R10   # 0x1d20
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1d24
        MOVI48           R11, 8388608   # 0x1d28
        SEL              R9, 1, R9, R1, R0   # 0x1d2e
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1d32
        MOV_P            R9, 1, R8, R0, R0   # 0x1d36
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1d3a
        MOVI48           R10, 2147483647   # 0x1d3e
        MOV_P            R1, 1, R9, R0, R0   # 0x1d44
        SHRI             R4, R4, 23   # 0x1d48
        MOVI             R2, 24   # 0x1d4c
        LD_PRED_LOCAL    2, 224   # 0x1d50
        SEL              R7, 1, R2, R12, R0   # 0x1d54
        SUB              R4, R7, R4, R0   # 0x1d58
        SHRI             R6, R6, 23   # 0x1d5c
        LD_PRED_LOCAL    2, 228   # 0x1d60
        SEL              R7, 1, R2, R12, R0   # 0x1d64
        C_SUB            R6, R7   # 0x1d68
        C_ADD            R4, R6   # 0x1d6a
        SHRI             R6, R1, 23   # 0x1d6c
        C_ADD            R4, R6   # 0x1d70
        MOVI             R8, 1   # 0x1d72
        SUB              R6, R8, R4, R0   # 0x1d76
        SETP_LT_NP       P1, R0, R2, R6   # 0x1d7a
        ST_PRED_LOCAL    2, 224   # 0x1d7e
        MOV_P            R6, 1, R2, R0, R0   # 0x1d82
        FFMA_ACC_F0      R5, R0, R1   # 0x1d86
        MOVI48           R0, 8388607   # 0x1d88
        C_AND            R1, R0   # 0x1d8e
        ADDI             R0, R6, -1   # 0x1d90
        SHL              R0, R8, R0, R0   # 0x1d94
        SHL              R7, R8, R6, R0   # 0x1d98
        ADDI             R7, R7, -1   # 0x1d9c
        OR               R8, R1, R11, R0   # 0x1da0
        C_AND            R7, R8   # 0x1da4
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1da6
        ST_PRED_LOCAL    2, 228   # 0x1daa
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1dae
        ST_PRED_LOCAL    2, 232   # 0x1db2
        SHR              R0, R8, R6, R0   # 0x1db6
        ANDI             R6, R0, 1   # 0x1dba
        SETP_NE_NPI      P1, R0, R6, 0   # 0x1dbe
        ST_PRED_LOCAL    2, 236   # 0x1dc2
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1dc6
        ST_PRED_LOCAL    2, 240   # 0x1dca
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x1dce
        LD_PRED_LOCAL    4, 232   # 0x1dd2
        PAND             P1, 1, 2   # 0x1dd6
        LD_PRED_LOCAL    4, 236   # 0x1dd8
        POR              P1, 2, 1   # 0x1ddc
        LD_PRED_LOCAL    4, 228   # 0x1dde
        PAND             P1, 2, 1   # 0x1de2
        ADDI             R4, R4, -127   # 0x1de4
        SHLI             R5, R4, 23   # 0x1de8
        C_OR             R1, R5   # 0x1dec
        LD_PRED_LOCAL    4, 224   # 0x1dee
        POR              P1, 2, 1   # 0x1df2
        MOVI48           R2, 1065353216   # 0x1df4
        C_ADD            R1, R2   # 0x1dfa
        ADDI_P           R0, 1, R0, 1   # 0x1dfc
        LD_PRED_LOCAL    2, 224   # 0x1e00
        MOV_P            R0, 1, R12, R0, R0   # 0x1e04
        MOVI48           R2, 4294967169   # 0x1e08
        SETP_LT_NP       P1, R0, R2, R4   # 0x1e0e
        MOV_P            R0, 1, R1, R0, R0   # 0x1e12
        MOVI             R1, 127   # 0x1e16
        SETP_LT_NP       P1, R0, R1, R4   # 0x1e1a
        MOVI48           R4, 2139095040   # 0x1e1e
        MOV_P            R0, 1, R4, R0, R0   # 0x1e24
        LD_LOCAL         R6, 100   # 0x1e28
        SETP_EQ_NP       P1, R0, R6, R4   # 0x1e2c
        MOV_P            R0, 1, R12, R0, R0   # 0x1e30
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x1e34
        MOV_P            R0, 2, R12, R0, R0   # 0x1e38
        LD_LOCAL         R5, 20   # 0x1e3c
        LD_LOCAL         R1, 48   # 0x1e40
        C_XOR            R1, R5   # 0x1e44
        MOVI48           R2, 2147483648   # 0x1e46
        C_AND            R1, R2   # 0x1e4c
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x1e4e
        MOV_P            R0, 2, R4, R0, R0   # 0x1e52
        SETP_EQ_NP       P2, R0, R3, R4   # 0x1e56
        MOV_P            R0, 2, R4, R0, R0   # 0x1e5a
        C_OR             R0, R1   # 0x1e5e
        SEL              R1, 1, R10, R0, R0   # 0x1e60
        MOV_P            R0, 2, R1, R0, R0   # 0x1e64
        OR               R1, R3, R6, R0   # 0x1e68
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1e6c
        ST_PRED_LOCAL    2, 224   # 0x1e70
        SETP_LT_U_NP     P2, R0, R4, R6   # 0x1e74
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e78
        MOV_P            R0, 1, R10, R0, R0   # 0x1e7c
        MOV_P            R0, 2, R10, R0, R0   # 0x1e80
        LD_PRED_LOCAL    2, 224   # 0x1e84
        MOV_P            R0, 1, R10, R0, R0   # 0x1e88
        MOVI             R2, 4   # 0x1e8c
        LD_LOCAL         R1, 12   # 0x1e90
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x1e94
        C_MOV            R1, R5   # 0x1e98
        LD_LOCAL         R3, 44   # 0x1e9a
        BRA_PRED         1, L20f0   # 0x1e9e
        BRA              L20f6   # 0x1ea2
L1ea6:  MOVI48           R0, 1082130432   # 0x1ea6
        LD_LOCAL         R1, 24   # 0x1eac
        FSUB             R2, R0, R1, R0   # 0x1eb0
        ST_LOCAL         R2, 48   # 0x1eb4
        LD_LOCAL         R1, 100   # 0x1eb8
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x1ebc
        ST_PRED_LOCAL    2, 224   # 0x1ec0
        LD_LOCAL         R0, 140   # 0x1ec4
        SEL              R4, 1, R0, R1, R0   # 0x1ec8
        MOVI48           R0, 8388607   # 0x1ecc
        C_AND            R0, R4   # 0x1ed2
        MOVI48           R9, 8388607   # 0x1ed4
        MOVI48           R8, 1065353216   # 0x1eda
        OR               R1, R0, R8, R0   # 0x1ee0
        RCP_F32          R3, R1, R0, R0   # 0x1ee4
        FNEG_F0          R0, R1, R0, R0   # 0x1ee8
        FFMA_F0          R5, R0, R3, R8   # 0x1eec
        FFMA_ACC_F0      R3, R3, R5   # 0x1ef0
        FABS_F0          R5, R2, R0, R0   # 0x1ef2
        C_FMUL           R5, R13   # 0x1ef6
        FFMA_F0          R6, R0, R3, R8   # 0x1ef8
        FFMA_F0          R7, R3, R6, R3   # 0x1efc
        AND              R3, R2, R10, R0   # 0x1f00
        SETP_LT_U_NP     P1, R0, R3, R11   # 0x1f04
        ST_PRED_LOCAL    2, 228   # 0x1f08
        SEL              R6, 1, R5, R3, R0   # 0x1f0c
        AND              R5, R6, R9, R0   # 0x1f10
        C_OR             R5, R8   # 0x1f14
        FMUL             R8, R5, R7, R0   # 0x1f16
        FFMA_F0          R9, R0, R8, R5   # 0x1f1a
        FFMA_F0          R7, R9, R7, R8   # 0x1f1e
        ADDI             R8, R7, -1   # 0x1f22
        FSUB             R9, R7, R8, R0   # 0x1f26
        MOVI48           R2, 1056964608   # 0x1f2a
        C_FMUL           R9, R2   # 0x1f30
        FFMA_F0          R10, R0, R7, R5   # 0x1f32
        FFMA_F0          R1, R1, R9, R10   # 0x1f36
        ANDI             R9, R7, 1   # 0x1f3a
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1f3e
        SEL              R9, 1, R8, R7, R0   # 0x1f42
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x1f46
        SEL              R9, 2, R9, R7, R0   # 0x1f4a
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x1f4e
        MOV_P            R9, 2, R8, R0, R0   # 0x1f52
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x1f56
        SEL              R1, 2, R9, R7, R0   # 0x1f5a
        ADDI             R8, R7, 1   # 0x1f5e
        FSUB             R7, R8, R7, R0   # 0x1f62
        C_FMUL           R7, R2   # 0x1f66
        SEL              R9, 1, R8, R1, R0   # 0x1f68
        FFMA_F0          R7, R0, R7, R10   # 0x1f6c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x1f70
        MOVI48           R11, 8388608   # 0x1f74
        SEL              R9, 1, R9, R1, R0   # 0x1f7a
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x1f7e
        MOV_P            R9, 1, R8, R0, R0   # 0x1f82
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x1f86
        MOVI48           R10, 2147483647   # 0x1f8a
        MOV_P            R1, 1, R9, R0, R0   # 0x1f90
        SHRI             R4, R4, 23   # 0x1f94
        MOVI             R2, 24   # 0x1f98
        LD_PRED_LOCAL    2, 224   # 0x1f9c
        SEL              R7, 1, R2, R12, R0   # 0x1fa0
        SUB              R4, R7, R4, R0   # 0x1fa4
        SHRI             R6, R6, 23   # 0x1fa8
        LD_PRED_LOCAL    2, 228   # 0x1fac
        SEL              R7, 1, R2, R12, R0   # 0x1fb0
        C_SUB            R6, R7   # 0x1fb4
        C_ADD            R4, R6   # 0x1fb6
        SHRI             R6, R1, 23   # 0x1fb8
        C_ADD            R4, R6   # 0x1fbc
        MOVI             R8, 1   # 0x1fbe
        SUB              R6, R8, R4, R0   # 0x1fc2
        SETP_LT_NP       P1, R0, R2, R6   # 0x1fc6
        ST_PRED_LOCAL    2, 224   # 0x1fca
        MOV_P            R6, 1, R2, R0, R0   # 0x1fce
        FFMA_ACC_F0      R5, R0, R1   # 0x1fd2
        MOVI48           R0, 8388607   # 0x1fd4
        C_AND            R1, R0   # 0x1fda
        ADDI             R0, R6, -1   # 0x1fdc
        SHL              R0, R8, R0, R0   # 0x1fe0
        SHL              R7, R8, R6, R0   # 0x1fe4
        ADDI             R7, R7, -1   # 0x1fe8
        OR               R8, R1, R11, R0   # 0x1fec
        C_AND            R7, R8   # 0x1ff0
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x1ff2
        ST_PRED_LOCAL    2, 228   # 0x1ff6
        SETP_EQ_NP       P1, R0, R7, R0   # 0x1ffa
        ST_PRED_LOCAL    2, 232   # 0x1ffe
        SHR              R0, R8, R6, R0   # 0x2002
        ANDI             R6, R0, 1   # 0x2006
        SETP_NE_NPI      P1, R0, R6, 0   # 0x200a
        ST_PRED_LOCAL    2, 236   # 0x200e
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x2012
        ST_PRED_LOCAL    2, 240   # 0x2016
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x201a
        LD_PRED_LOCAL    4, 232   # 0x201e
        PAND             P1, 1, 2   # 0x2022
        LD_PRED_LOCAL    4, 236   # 0x2024
        POR              P1, 2, 1   # 0x2028
        LD_PRED_LOCAL    4, 228   # 0x202a
        PAND             P1, 2, 1   # 0x202e
        ADDI             R4, R4, -127   # 0x2030
        SHLI             R5, R4, 23   # 0x2034
        C_OR             R1, R5   # 0x2038
        LD_PRED_LOCAL    4, 224   # 0x203a
        POR              P1, 2, 1   # 0x203e
        MOVI48           R2, 1065353216   # 0x2040
        C_ADD            R1, R2   # 0x2046
        ADDI_P           R0, 1, R0, 1   # 0x2048
        LD_PRED_LOCAL    2, 224   # 0x204c
        MOV_P            R0, 1, R12, R0, R0   # 0x2050
        MOVI48           R2, 4294967169   # 0x2054
        SETP_LT_NP       P1, R0, R2, R4   # 0x205a
        MOV_P            R0, 1, R1, R0, R0   # 0x205e
        MOVI             R1, 127   # 0x2062
        SETP_LT_NP       P1, R0, R1, R4   # 0x2066
        MOVI48           R4, 2139095040   # 0x206a
        MOV_P            R0, 1, R4, R0, R0   # 0x2070
        LD_LOCAL         R6, 100   # 0x2074
        SETP_EQ_NP       P1, R0, R6, R4   # 0x2078
        MOV_P            R0, 1, R12, R0, R0   # 0x207c
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x2080
        MOV_P            R0, 2, R12, R0, R0   # 0x2084
        LD_LOCAL         R5, 20   # 0x2088
        LD_LOCAL         R1, 48   # 0x208c
        C_XOR            R1, R5   # 0x2090
        MOVI48           R2, 2147483648   # 0x2092
        C_AND            R1, R2   # 0x2098
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x209a
        MOV_P            R0, 2, R4, R0, R0   # 0x209e
        SETP_EQ_NP       P2, R0, R3, R4   # 0x20a2
        MOV_P            R0, 2, R4, R0, R0   # 0x20a6
        C_OR             R0, R1   # 0x20aa
        SEL              R1, 1, R10, R0, R0   # 0x20ac
        MOV_P            R0, 2, R1, R0, R0   # 0x20b0
        OR               R1, R3, R6, R0   # 0x20b4
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x20b8
        ST_PRED_LOCAL    2, 224   # 0x20bc
        SETP_LT_U_NP     P2, R0, R4, R6   # 0x20c0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x20c4
        MOV_P            R0, 1, R10, R0, R0   # 0x20c8
        MOV_P            R0, 2, R10, R0, R0   # 0x20cc
        LD_PRED_LOCAL    2, 224   # 0x20d0
        MOV_P            R0, 1, R10, R0, R0   # 0x20d4
        LD_LOCAL         R1, 12   # 0x20d8
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x20dc
        PXOR             P1, 1, 0   # 0x20e0
        MOVI             R2, 5   # 0x20e2
        C_MOV            R1, R5   # 0x20e6
        LD_LOCAL         R3, 44   # 0x20e8
        BRA_PRED         1, L20f6   # 0x20ec
L20f0:  ST_LOCAL         R0, 12   # 0x20f0
        C_MOV            R3, R2   # 0x20f4
L20f6:  MOVI             R0, 2   # 0x20f6
        SETP_LT_NP       P1, R0, R0, R3   # 0x20fa
        LD_LOCAL         R4, 112   # 0x20fe
        LD_LOCAL         R5, 116   # 0x2102
        LD_LOCAL         R6, 124   # 0x2106
        LD_LOCAL         R9, 92   # 0x210a
        LD_LOCAL         R7, 96   # 0x210e
        LD_LOCAL         R8, 88   # 0x2112
        ST_LOCAL         R3, 44   # 0x2116
        BRA_PRED         1, L2142   # 0x211a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x211e
        LD_LOCAL         R11, 16   # 0x2122
        BRA_PRED         1, L217a   # 0x2126
        SETP_EQ_NPI      P1, R0, R3, 1   # 0x212a
        BRA_PRED         1, L21b0   # 0x212e
        SETP_EQ_NPI      P1, R0, R3, 2   # 0x2132
        BRA_PRED         5, L21f2   # 0x2136
        MOVI48           R4, 1065353216   # 0x213a
        C_BRA            L2198   # 0x2140
L2142:  SETP_EQ_NPI      P1, R0, R3, 3   # 0x2142
        LD_LOCAL         R11, 16   # 0x2146
        BRA_PRED         1, L2192   # 0x214a
        SETP_EQ_NPI      P1, R0, R3, 4   # 0x214e
        BRA_PRED         1, L21d2   # 0x2152
        SETP_EQ_NPI      P1, R0, R3, 5   # 0x2156
        BRA_PRED         5, L21f2   # 0x215a
        MOVI48           R5, 3212836864   # 0x215e
        MOVI             R9, 0   # 0x2164
        MOVI             R7, 0   # 0x2168
        MOVI             R8, 0   # 0x216c
        MOVI             R6, 0   # 0x2170
        MOVI             R4, 0   # 0x2174
        C_BRA            L21f2   # 0x2178
L217a:  MOVI             R4, 0   # 0x217a
        MOVI48           R6, 1065353216   # 0x217e
        MOVI48           R7, 1048576000   # 0x2184
        MOVI48           R9, 1061158912   # 0x218a
        C_BRA            L21c6   # 0x2190
L2192:  MOVI48           R4, 3212836864   # 0x2192
L2198:  MOVI             R6, 0   # 0x2198
        MOVI48           R9, 1061158912   # 0x219c
        MOVI48           R7, 1061158912   # 0x21a2
        MOVI48           R8, 1061158912   # 0x21a8
        C_BRA            L21cc   # 0x21ae
L21b0:  MOVI             R4, 0   # 0x21b0
        MOVI48           R6, 3212836864   # 0x21b4
        MOVI48           R7, 1061158912   # 0x21ba
        MOVI48           R9, 1048576000   # 0x21c0
L21c6:  MOVI48           R8, 1048576000   # 0x21c6
L21cc:  MOVI             R5, 0   # 0x21cc
        C_BRA            L21f2   # 0x21d0
L21d2:  MOVI48           R5, 1065353216   # 0x21d2
        MOVI             R6, 0   # 0x21d8
        MOVI48           R9, 1061158912   # 0x21dc
        MOVI48           R7, 1061158912   # 0x21e2
        MOVI48           R8, 1061158912   # 0x21e8
        MOVI             R4, 0   # 0x21ee
L21f2:  ST_LOCAL         R8, 88   # 0x21f2
        C_MOV            R2, R7   # 0x21f6
        LD_LOCAL         R0, 24   # 0x21f8
        LD_LOCAL         R3, 12   # 0x21fc
        FFMA_F0          R7, R1, R3, R0   # 0x2200
        LD_LOCAL         R0, 28   # 0x2204
        LD_LOCAL         R1, 40   # 0x2208
        FFMA_F0          R8, R1, R3, R0   # 0x220c
        LD_LOCAL         R0, 32   # 0x2210
        FFMA_F0          R11, R11, R3, R0   # 0x2214
        MOVI48           R0, 4294967295   # 0x2218
        LD_LOCAL         R1, 44   # 0x221e
        SETP_LT_NP       P1, R0, R0, R1   # 0x2222
        ST_LOCAL         R11, 52   # 0x2226
        ST_LOCAL         R8, 56   # 0x222a
        ST_LOCAL         R7, 48   # 0x222e
        BRA_PRED         5, L224e   # 0x2232
        MOVI             R3, 0   # 0x2236
        MOVI             R0, 0   # 0x223a
        MOVI             R11, 0   # 0x223e
        MOVI             R10, 0   # 0x2242
        C_MOV            R8, R2   # 0x2246
        C_MOV            R2, R9   # 0x2248
        BRA              L252c   # 0x224a
L224e:  MOVI             R0, 2   # 0x224e
        LD_GLOBAL        R1, R0, 28   # 0x2252
        LD_LOCAL         R0, 36   # 0x2256
        ST_LOCAL         R0, 36   # 0x225a
        MULI             R3, R0, 40   # 0x225e
        LD_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x2262
        FSUB             R4, R7, R0, R0   # 0x2266
        ST_LOCAL         R4, 116   # 0x226a
        LD_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x226e
        FSUB             R2, R8, R0, R0   # 0x2272
        ST_LOCAL         R2, 112   # 0x2276
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x227a
        FSUB             R0, R11, R0, R0   # 0x227e
        ST_LOCAL         R0, 12   # 0x2282
        FMUL             R0, R0, R0, R0   # 0x2286
        FFMA_ACC_F0      R0, R2, R2   # 0x228a
        FFMA_ACC_F0      R0, R4, R4   # 0x228c
        FMUL             R4, R0, R13, R0   # 0x228e
        MOVI48           R11, 8388608   # 0x2292
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x2298
        SEL              R4, 1, R4, R0, R0   # 0x229c
        MOVI             R2, 24   # 0x22a0
        SEL              R5, 1, R2, R12, R0   # 0x22a4
        SHRI             R6, R4, 23   # 0x22a8
        SUB              R5, R6, R5, R0   # 0x22ac
        MOVI48           R2, 8388607   # 0x22b0
        C_AND            R4, R2   # 0x22b6
        MOVI48           R12, 8388607   # 0x22b8
        ADDI             R5, R5, -127   # 0x22be
        ANDI             R6, R5, 1   # 0x22c2
        SHLI             R6, R6, 23   # 0x22c6
        C_OR             R4, R6   # 0x22ca
        MOVI48           R2, 1065353216   # 0x22cc
        C_ADD            R4, R2   # 0x22d2
        RSQRT_F32        R6, R4, R0, R0   # 0x22d4
        FMUL             R7, R4, R6, R0   # 0x22d8
        MOVI48           R9, 1056964608   # 0x22dc
        C_FMUL           R6, R9   # 0x22e2
        FNEG_F0          R8, R7, R0, R0   # 0x22e4
        FFMA_F0          R8, R8, R6, R9   # 0x22e8
        FFMA_ACC_F0      R7, R7, R8   # 0x22ec
        FNEG_F0          R9, R7, R0, R0   # 0x22ee
        FFMA_ACC_F0      R4, R9, R7   # 0x22f2
        FFMA_ACC_F0      R6, R6, R8   # 0x22f4
        FFMA_F0          R4, R4, R6, R7   # 0x22f6
        ANDI             R5, R5, 1022   # 0x22fa
        SHLI             R5, R5, 22   # 0x22fe
        C_ADD            R4, R5   # 0x2302
        MOVI48           R7, 2139095040   # 0x2304
        SETP_EQ_NP       P1, R0, R0, R7   # 0x230a
        MOV_P            R4, 1, R0, R0, R0   # 0x230e
        AND              R5, R0, R10, R0   # 0x2312
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x2316
        MOV_P            R4, 1, R0, R0, R0   # 0x231a
        SETP_LT_NPI      P1, R0, R0, 0   # 0x231e
        SEL              R0, 1, R10, R4, R0   # 0x2322
        SETP_NE_NPI      P1, R0, R5, 0   # 0x2326
        MOV_P            R4, 1, R0, R0, R0   # 0x232a
        SETP_LT_U_NP     P1, R0, R7, R5   # 0x232e
        MOV_P            R4, 1, R10, R0, R0   # 0x2332
        AND              R5, R4, R10, R0   # 0x2336
        FMUL             R0, R5, R13, R0   # 0x233a
        SETP_LT_U_NP     P1, R0, R5, R11   # 0x233e
        ST_PRED_LOCAL    2, 224   # 0x2342
        SEL              R6, 1, R0, R5, R0   # 0x2346
        AND              R0, R6, R12, R0   # 0x234a
        MOVI48           R11, 1065353216   # 0x234e
        OR               R7, R0, R11, R0   # 0x2354
        RCP_F32          R8, R7, R0, R0   # 0x2358
        FNEG_F0          R0, R7, R0, R0   # 0x235c
        FFMA_F0          R9, R0, R8, R11   # 0x2360
        FFMA_ACC_F0      R8, R8, R9   # 0x2364
        FFMA_F0          R9, R0, R8, R11   # 0x2366
        FFMA_ACC_F0      R8, R8, R9   # 0x236a
        FFMA_F0          R9, R0, R8, R11   # 0x236c
        FFMA_ACC_F0      R8, R9, R8   # 0x2370
        ADDI             R9, R8, -1   # 0x2372
        FSUB             R10, R8, R9, R0   # 0x2376
        MOVI48           R2, 1056964608   # 0x237a
        C_FMUL           R10, R2   # 0x2380
        FFMA_ACC_F0      R11, R0, R8   # 0x2382
        FFMA_F0          R7, R7, R10, R11   # 0x2384
        ANDI             R10, R8, 1   # 0x2388
        SETP_NE_NPI      P2, R0, R10, 0   # 0x238c
        SEL              R10, 2, R9, R8, R0   # 0x2390
        MOVI             R13, 0   # 0x2394
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x2398
        SEL              R10, 1, R10, R8, R0   # 0x239c
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x23a0
        MOV_P            R10, 1, R9, R0, R0   # 0x23a4
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x23a8
        SEL              R7, 1, R10, R8, R0   # 0x23ac
        ADDI             R9, R8, 1   # 0x23b0
        FSUB             R8, R9, R8, R0   # 0x23b4
        C_FMUL           R8, R2   # 0x23b8
        SEL              R10, 2, R9, R7, R0   # 0x23ba
        FFMA_F0          R8, R0, R8, R11   # 0x23be
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x23c2
        SEL              R10, 1, R10, R7, R0   # 0x23c6
        SETP_LT_F_NP     P1, R0, R13, R8   # 0x23ca
        MOV_P            R10, 1, R9, R0, R0   # 0x23ce
        SETP_LT_F_NP     P1, R0, R13, R11   # 0x23d2
        MOV_P            R7, 1, R10, R0, R0   # 0x23d6
        SHRI             R6, R6, 23   # 0x23da
        MOVI             R9, 24   # 0x23de
        LD_PRED_LOCAL    2, 224   # 0x23e2
        SEL              R8, 1, R9, R13, R0   # 0x23e6
        MOVI48           R13, 1266679808   # 0x23ea
        SUB              R6, R8, R6, R0   # 0x23f0
        SHRI             R8, R7, 23   # 0x23f4
        C_ADD            R6, R8   # 0x23f8
        MOVI48           R8, 4294967170   # 0x23fa
        C_SUB            R8, R6   # 0x2400
        SETP_LT_NP       P1, R0, R9, R8   # 0x2402
        ST_PRED_LOCAL    2, 224   # 0x2406
        MOVI             R9, 24   # 0x240a
        MOV_P            R8, 1, R9, R0, R0   # 0x240e
        MOVI48           R2, 1065353216   # 0x2412
        FFMA_F0          R9, R0, R7, R2   # 0x2418
        MOVI48           R0, 8388607   # 0x241c
        C_AND            R7, R0   # 0x2422
        ADDI             R0, R8, -1   # 0x2424
        MOVI             R11, 1   # 0x2428
        SHL              R10, R11, R0, R0   # 0x242c
        C_SHL            R11, R8   # 0x2430
        MOVI48           R0, 8388608   # 0x2432
        OR               R12, R7, R0, R0   # 0x2438
        SHR              R0, R12, R8, R0   # 0x243c
        ADDI             R8, R11, -1   # 0x2440
        C_AND            R8, R12   # 0x2444
        MOVI             R12, 0   # 0x2446
        SETP_LT_U_NP     P1, R0, R10, R8   # 0x244a
        ST_PRED_LOCAL    2, 228   # 0x244e
        LD_LOCAL         R11, 20   # 0x2452
        SETP_EQ_NP       P1, R0, R8, R10   # 0x2456
        ST_PRED_LOCAL    2, 232   # 0x245a
        MOVI48           R10, 2147483647   # 0x245e
        SHLI             R8, R6, 23   # 0x2464
        C_OR             R7, R8   # 0x2468
        ANDI             R8, R0, 1   # 0x246a
        SETP_NE_NPI      P1, R0, R8, 0   # 0x246e
        ST_PRED_LOCAL    2, 236   # 0x2472
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x2476
        ST_PRED_LOCAL    2, 240   # 0x247a
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x247e
        LD_PRED_LOCAL    4, 232   # 0x2482
        PAND             P1, 1, 2   # 0x2486
        LD_PRED_LOCAL    4, 236   # 0x2488
        POR              P1, 2, 1   # 0x248c
        LD_PRED_LOCAL    4, 228   # 0x248e
        PAND             P1, 2, 1   # 0x2492
        C_ADD            R7, R2   # 0x2494
        LD_PRED_LOCAL    4, 224   # 0x2496
        POR              P1, 2, 1   # 0x249a
        ADDI_P           R0, 1, R0, 1   # 0x249c
        LD_PRED_LOCAL    2, 224   # 0x24a0
        MOV_P            R0, 1, R12, R0, R0   # 0x24a4
        MOVI48           R2, 4294967169   # 0x24a8
        SETP_LT_NP       P1, R0, R2, R6   # 0x24ae
        MOV_P            R0, 1, R7, R0, R0   # 0x24b2
        MOVI48           R7, 2147483648   # 0x24b6
        MOVI             R2, 127   # 0x24bc
        SETP_LT_NP       P1, R0, R2, R6   # 0x24c0
        LD_LOCAL         R2, 16   # 0x24c4
        MOVI48           R2, 2139095040   # 0x24c8
        MOV_P            R0, 1, R2, R0, R0   # 0x24ce
        SETP_EQ_NP       P1, R0, R5, R2   # 0x24d2
        MOV_P            R0, 1, R12, R0, R0   # 0x24d6
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x24da
        MOV_P            R0, 1, R2, R0, R0   # 0x24de
        SETP_LT_U_NP     P1, R0, R2, R5   # 0x24e2
        LD_LOCAL         R5, 116   # 0x24e6
        C_AND            R4, R7   # 0x24ea
        OR               R6, R0, R4, R0   # 0x24ec
        MOV_P            R6, 1, R10, R0, R0   # 0x24f0
        LD_LOCAL         R0, 36   # 0x24f4
        C_SHLI           R0, 2   # 0x24f8
        ADDI             R4, R0, 2560   # 0x24fa
        LD_GLOBAL_IDX    R10, R1, R3, 0, 36   # 0x24fe
        LD_GLOBAL_IDX    R11, R1, R3, 0, 32   # 0x2502
        LD_GLOBAL_IDX    R0, R1, R3, 0, 28   # 0x2506
        LD_GLOBAL_IDX    R2, R1, R3, 0, 24   # 0x250a
        ST_LOCAL         R2, 88   # 0x250e
        LD_GLOBAL_IDX    R8, R1, R3, 0, 20   # 0x2512
        LD_GLOBAL_IDX    R2, R1, R3, 0, 16   # 0x2516
        LD_GLOBAL_IDX    R3, R1, R4, 0, 0   # 0x251a
        LD_LOCAL         R4, 112   # 0x251e
        C_FMUL           R5, R6   # 0x2522
        C_FMUL           R4, R6   # 0x2524
        LD_LOCAL         R1, 12   # 0x2526
        C_FMUL           R6, R1   # 0x252a
L252c:  LD_LOCAL         R1, 156   # 0x252c
        C_FMUL           R11, R1   # 0x2530
        ST_LOCAL         R11, 12   # 0x2532
        LD_LOCAL         R1, 160   # 0x2536
        FMUL             R11, R1, R0, R0   # 0x253a
        LD_LOCAL         R1, 152   # 0x253e
        C_FMUL           R10, R1   # 0x2542
        SETP_LT_F_NP     P1, R0, R12, R0   # 0x2544
        MOVI             R9, 2   # 0x2548
        ST_LOCAL         R4, 112   # 0x254c
        ST_LOCAL         R5, 116   # 0x2550
        ST_LOCAL         R6, 124   # 0x2554
        C_MOV            R1, R10   # 0x2558
        ST_LOCAL         R14, 84   # 0x255a
        BRA_PRED         5, L2586   # 0x255e
        LD_LOCAL         R3, 128   # 0x2562
        LD_LOCAL         R4, 132   # 0x2566
        LD_LOCAL         R5, 136   # 0x256a
        MOVI48           R14, 8388608   # 0x256e
        MOVI48           R10, 2147483647   # 0x2574
        LD_LOCAL         R0, 12   # 0x257a
        LD_LOCAL         R7, 20   # 0x257e
        BRA              L3abc   # 0x2582
L2586:  ST_LOCAL         R2, 92   # 0x2586
        ST_LOCAL         R8, 96   # 0x258a
        ST_LOCAL         R1, 44   # 0x258e
        LD_LOCAL         R0, 16   # 0x2592
        FMUL             R0, R0, R6, R0   # 0x2596
        LD_LOCAL         R1, 40   # 0x259a
        FFMA_ACC_F0      R0, R4, R1   # 0x259e
        LD_LOCAL         R7, 20   # 0x25a0
        FFMA_ACC_F0      R0, R5, R7   # 0x25a4
        ST_LOCAL         R0, 68   # 0x25a6
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x25aa
        FNEG_F0          R8, R5, R0, R0   # 0x25ae
        MOV_P            R8, 1, R5, R0, R0   # 0x25b2
        FNEG_F0          R1, R4, R0, R0   # 0x25b6
        MOV_P            R1, 1, R4, R0, R0   # 0x25ba
        FNEG_F0          R0, R6, R0, R0   # 0x25be
        MOV_P            R0, 1, R6, R0, R0   # 0x25c2
        ST_LOCAL         R0, 36   # 0x25c6
        LD_LOCAL         R0, 120   # 0x25ca
        SETP_LT_U_NPI    P1, R0, R0, 3   # 0x25ce
        MOVI48           R10, 2147483647   # 0x25d2
        ST_LOCAL         R1, 60   # 0x25d8
        ST_LOCAL         R8, 64   # 0x25dc
        BRA_PRED         1, L284c   # 0x25e0
        LD_LOCAL         R8, 96   # 0x25e4
        LD_LOCAL         R10, 88   # 0x25e8
        SETP_LT_F_NP     P1, R0, R10, R8   # 0x25ec
        SEL              R4, 1, R8, R10, R0   # 0x25f0
        LD_LOCAL         R2, 92   # 0x25f4
        SETP_LT_F_NP     P1, R0, R10, R2   # 0x25f8
        SEL              R0, 1, R2, R4, R0   # 0x25fc
        SETP_LT_F_NP     P1, R0, R8, R2   # 0x2600
        MOV_P            R4, 1, R0, R0, R0   # 0x2604
        LD_LOCAL         R1, 164   # 0x2608
        SHLI             R0, R1, 13   # 0x260c
        C_XOR            R0, R1   # 0x2610
        SHRI             R5, R0, 17   # 0x2612
        C_XOR            R0, R5   # 0x2616
        SHLI             R5, R0, 5   # 0x2618
        C_XOR            R0, R5   # 0x261c
        ST_LOCAL         R0, 164   # 0x261e
        SHRI             R0, R0, 8   # 0x2622
        CVT_F32_U32      R5, R0, R0, R0   # 0x2626
        MOVI48           R0, 864026624   # 0x262a
        C_FMUL           R5, R0   # 0x2630
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x2632
        BRA_PRED         1, L2852   # 0x2636
        FABS_F0          R0, R4, R0, R0   # 0x263a
        C_FMUL           R0, R13   # 0x263e
        MOVI48           R1, 2147483647   # 0x2640
        AND              R6, R4, R1, R0   # 0x2646
        MOVI48           R1, 8388608   # 0x264a
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x2650
        ST_PRED_LOCAL    2, 224   # 0x2654
        SEL              R7, 1, R0, R6, R0   # 0x2658
        MOVI48           R0, 8388607   # 0x265c
        C_AND            R0, R7   # 0x2662
        MOVI48           R1, 1065353216   # 0x2664
        OR               R8, R0, R1, R0   # 0x266a
        ST_LOCAL         R10, 88   # 0x266e
        RCP_F32          R9, R8, R0, R0   # 0x2672
        FNEG_F0          R0, R8, R0, R0   # 0x2676
        FFMA_F0          R10, R0, R9, R1   # 0x267a
        FFMA_ACC_F0      R9, R9, R10   # 0x267e
        FFMA_F0          R10, R0, R9, R1   # 0x2680
        FFMA_ACC_F0      R9, R9, R10   # 0x2684
        FFMA_F0          R10, R0, R9, R1   # 0x2686
        FFMA_ACC_F0      R9, R10, R9   # 0x268a
        ADDI             R10, R9, -1   # 0x268c
        ST_LOCAL         R11, 72   # 0x2690
        FSUB             R11, R9, R10, R0   # 0x2694
        MOVI48           R12, 1056964608   # 0x2698
        C_FMUL           R11, R12   # 0x269e
        MOVI48           R2, 1056964608   # 0x26a0
        FFMA_F0          R12, R0, R9, R1   # 0x26a6
        FFMA_F0          R8, R8, R11, R12   # 0x26aa
        ANDI             R11, R9, 1   # 0x26ae
        SETP_NE_NPI      P2, R0, R11, 0   # 0x26b2
        SEL              R11, 2, R10, R9, R0   # 0x26b6
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x26ba
        SEL              R11, 1, R11, R9, R0   # 0x26be
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x26c2
        MOV_P            R11, 1, R10, R0, R0   # 0x26c6
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x26ca
        SEL              R8, 1, R11, R9, R0   # 0x26ce
        ADDI             R10, R9, 1   # 0x26d2
        FSUB             R9, R10, R9, R0   # 0x26d6
        C_FMUL           R9, R2   # 0x26da
        SEL              R11, 2, R10, R8, R0   # 0x26dc
        FFMA_F0          R9, R0, R9, R12   # 0x26e0
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x26e4
        SEL              R11, 1, R11, R8, R0   # 0x26e8
        MOVI             R13, 0   # 0x26ec
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x26f0
        MOV_P            R11, 1, R10, R0, R0   # 0x26f4
        MOVI             R9, 0   # 0x26f8
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x26fc
        MOV_P            R8, 1, R11, R0, R0   # 0x2700
        SHRI             R7, R7, 23   # 0x2704
        MOVI             R9, 0   # 0x2708
        MOVI             R11, 24   # 0x270c
        LD_PRED_LOCAL    2, 224   # 0x2710
        SEL              R9, 1, R11, R9, R0   # 0x2714
        SUB              R7, R9, R7, R0   # 0x2718
        SHRI             R9, R8, 23   # 0x271c
        C_ADD            R7, R9   # 0x2720
        MOVI48           R9, 4294967170   # 0x2722
        C_SUB            R9, R7   # 0x2728
        SETP_LT_NP       P1, R0, R11, R9   # 0x272a
        ST_PRED_LOCAL    2, 224   # 0x272e
        MOV_P            R9, 1, R11, R0, R0   # 0x2732
        FFMA_F0          R10, R0, R8, R1   # 0x2736
        MOVI48           R0, 8388607   # 0x273a
        C_AND            R8, R0   # 0x2740
        ADDI             R0, R9, -1   # 0x2742
        MOVI             R12, 1   # 0x2746
        SHL              R11, R12, R0, R0   # 0x274a
        C_SHL            R12, R9   # 0x274e
        MOVI48           R0, 8388608   # 0x2750
        OR               R13, R8, R0, R0   # 0x2756
        SHR              R0, R13, R9, R0   # 0x275a
        ADDI             R9, R12, -1   # 0x275e
        C_AND            R9, R13   # 0x2762
        MOVI48           R13, 1266679808   # 0x2764
        SETP_LT_U_NP     P1, R0, R11, R9   # 0x276a
        ST_PRED_LOCAL    2, 228   # 0x276e
        MOVI             R12, 0   # 0x2772
        SETP_EQ_NP       P1, R0, R9, R11   # 0x2776
        ST_PRED_LOCAL    2, 232   # 0x277a
        LD_LOCAL         R11, 72   # 0x277e
        LD_LOCAL         R2, 20   # 0x2782
        SHLI             R9, R7, 23   # 0x2786
        C_OR             R8, R9   # 0x278a
        ANDI             R9, R0, 1   # 0x278c
        SETP_NE_NPI      P1, R0, R9, 0   # 0x2790
        ST_PRED_LOCAL    2, 236   # 0x2794
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x2798
        ST_PRED_LOCAL    2, 240   # 0x279c
        SETP_EQ_F_NPI    P1, R0, R10, 0   # 0x27a0
        MOVI48           R10, 2147483647   # 0x27a4
        LD_PRED_LOCAL    4, 232   # 0x27aa
        PAND             P1, 1, 2   # 0x27ae
        LD_PRED_LOCAL    4, 236   # 0x27b0
        POR              P1, 2, 1   # 0x27b4
        LD_PRED_LOCAL    4, 228   # 0x27b6
        PAND             P1, 2, 1   # 0x27ba
        C_ADD            R8, R1   # 0x27bc
        LD_PRED_LOCAL    4, 224   # 0x27be
        POR              P1, 2, 1   # 0x27c2
        ADDI_P           R0, 1, R0, 1   # 0x27c4
        MOVI             R1, 0   # 0x27c8
        LD_PRED_LOCAL    2, 224   # 0x27cc
        MOV_P            R0, 1, R1, R0, R0   # 0x27d0
        MOVI48           R1, 4294967169   # 0x27d4
        SETP_LT_NP       P1, R0, R1, R7   # 0x27da
        MOVI             R9, 0   # 0x27de
        LD_LOCAL         R2, 88   # 0x27e2
        MOV_P            R0, 1, R8, R0, R0   # 0x27e6
        LD_LOCAL         R8, 96   # 0x27ea
        MOVI             R1, 127   # 0x27ee
        SETP_LT_NP       P1, R0, R1, R7   # 0x27f2
        MOVI48           R1, 2139095040   # 0x27f6
        MOV_P            R0, 1, R1, R0, R0   # 0x27fc
        SETP_EQ_NP       P1, R0, R6, R1   # 0x2800
        MOV_P            R0, 1, R9, R0, R0   # 0x2804
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x2808
        MOVI48           R7, 2147483648   # 0x280c
        MOV_P            R0, 1, R1, R0, R0   # 0x2812
        SETP_LT_U_NP     P1, R0, R1, R6   # 0x2816
        AND              R6, R4, R7, R0   # 0x281a
        LD_LOCAL         R7, 20   # 0x281e
        LD_LOCAL         R1, 92   # 0x2822
        C_OR             R0, R6   # 0x2826
        LD_LOCAL         R6, 124   # 0x2828
        MOV_P            R0, 1, R10, R0, R0   # 0x282c
        C_FMUL           R1, R0   # 0x2830
        ST_LOCAL         R1, 92   # 0x2832
        C_FMUL           R8, R0   # 0x2836
        ST_LOCAL         R8, 96   # 0x2838
        C_FMUL           R2, R0   # 0x283c
        ST_LOCAL         R2, 88   # 0x283e
        LD_LOCAL         R1, 44   # 0x2842
        LD_LOCAL         R8, 48   # 0x2846
        C_BRA            L2860   # 0x284a
L284c:  LD_LOCAL         R8, 48   # 0x284c
        C_BRA            L2870   # 0x2850
L2852:  LD_LOCAL         R1, 44   # 0x2852
        LD_LOCAL         R8, 48   # 0x2856
        MOVI48           R10, 2147483647   # 0x285a
L2860:  SETP_LE_F_NP     P1, R0, R4, R5   # 0x2860
        LD_LOCAL         R4, 112   # 0x2864
        LD_LOCAL         R5, 116   # 0x2868
        BRA_PRED         1, L3028   # 0x286c
L2870:  LD_LOCAL         R0, 152   # 0x2870
        LD_LOCAL         R2, 88   # 0x2874
        C_FMUL           R0, R2   # 0x2878
        ST_LOCAL         R0, 152   # 0x287a
        LD_LOCAL         R0, 156   # 0x287e
        LD_LOCAL         R1, 96   # 0x2882
        C_FMUL           R0, R1   # 0x2886
        ST_LOCAL         R0, 156   # 0x2888
        LD_LOCAL         R0, 160   # 0x288c
        LD_LOCAL         R1, 92   # 0x2890
        C_FMUL           R0, R1   # 0x2894
        ST_LOCAL         R0, 160   # 0x2896
        SETP_EQ_NPI      P1, R0, R3, 1   # 0x289a
        BRA_PRED         1, L2fce   # 0x289e
        SETP_NE_NPI      P1, R0, R3, 0   # 0x28a2
        ST_LOCAL         R11, 72   # 0x28a6
        BRA_PRED         1, L303e   # 0x28aa
        ST_LOCAL         R2, 88   # 0x28ae
        LD_LOCAL         R0, 96   # 0x28b2
        ST_LOCAL         R0, 96   # 0x28b6
        LD_LOCAL         R0, 92   # 0x28ba
        ST_LOCAL         R0, 92   # 0x28be
        MOVI48           R1, 1065353216   # 0x28c2
        MOVI48           R5, 864026624   # 0x28c8
        MOVI             R8, 24   # 0x28ce
        MOVI48           R6, 3212836864   # 0x28d2
        LD_LOCAL         R7, 164   # 0x28d8
L28dc:  SHLI             R0, R7, 13   # 0x28dc
        C_XOR            R0, R7   # 0x28e0
        SHRI             R2, R0, 17   # 0x28e2
        C_XOR            R0, R2   # 0x28e6
        SHLI             R2, R0, 5   # 0x28e8
        C_XOR            R2, R0   # 0x28ec
        SHLI             R0, R2, 13   # 0x28ee
        C_XOR            R0, R2   # 0x28f2
        SHRI             R3, R0, 17   # 0x28f4
        C_XOR            R0, R3   # 0x28f8
        SHLI             R3, R0, 5   # 0x28fa
        XOR              R7, R3, R0, R0   # 0x28fe
        C_SHRI           R2, 8   # 0x2902
        SHRI             R0, R7, 8   # 0x2904
        CVT_F32_U32      R0, R0, R0, R0   # 0x2908
        CVT_F32_U32      R2, R2, R0, R0   # 0x290c
        C_FMUL           R0, R5   # 0x2910
        C_FMUL           R2, R5   # 0x2912
        C_FADD           R0, R0   # 0x2914
        C_FADD           R2, R2   # 0x2916
        C_FADD           R0, R6   # 0x2918
        C_FADD           R2, R6   # 0x291a
        FMUL             R3, R0, R0, R0   # 0x291c
        FFMA_ACC_F0      R3, R2, R2   # 0x2920
        SETP_LE_F_NP     P1, R0, R1, R3   # 0x2922
        BRA_PRED         1, L28dc   # 0x2926
        ST_LOCAL         R7, 164   # 0x292a
        FSUB             R7, R1, R3, R0   # 0x292e
        FMUL             R3, R7, R13, R0   # 0x2932
        MOVI48           R4, 8388608   # 0x2936
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x293c
        SEL              R3, 1, R3, R7, R0   # 0x2940
        MOVI             R4, 0   # 0x2944
        SEL              R4, 1, R8, R4, R0   # 0x2948
        SHRI             R5, R3, 23   # 0x294c
        SUB              R4, R5, R4, R0   # 0x2950
        MOVI48           R5, 8388607   # 0x2954
        C_AND            R3, R5   # 0x295a
        ADDI             R6, R4, -127   # 0x295c
        ANDI             R4, R6, 1   # 0x2960
        SHLI             R4, R4, 23   # 0x2964
        C_OR             R3, R4   # 0x2968
        C_ADD            R3, R1   # 0x296a
        RSQRT_F32        R4, R3, R0, R0   # 0x296c
        FMUL             R5, R3, R4, R0   # 0x2970
        MOVI48           R9, 1056964608   # 0x2974
        C_FMUL           R4, R9   # 0x297a
        MOVI             R14, 24   # 0x297c
        FNEG_F0          R8, R5, R0, R0   # 0x2980
        FFMA_F0          R8, R8, R4, R9   # 0x2984
        FFMA_ACC_F0      R5, R5, R8   # 0x2988
        FNEG_F0          R9, R5, R0, R0   # 0x298a
        FFMA_ACC_F0      R3, R9, R5   # 0x298e
        FFMA_ACC_F0      R4, R4, R8   # 0x2990
        FFMA_F0          R9, R3, R4, R5   # 0x2992
        LD_LOCAL         R3, 124   # 0x2996
        FABS_F0          R3, R3, R0, R0   # 0x299a
        MOVI48           R4, 1036831949   # 0x299e
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x29a4
        SEL              R4, 1, R12, R1, R0   # 0x29a8
        SEL              R5, 1, R1, R12, R0   # 0x29ac
        LD_LOCAL         R1, 36   # 0x29b0
        FMUL             R3, R5, R1, R0   # 0x29b4
        LD_LOCAL         R11, 60   # 0x29b8
        FMUL             R8, R4, R11, R0   # 0x29bc
        FSUB             R3, R8, R3, R0   # 0x29c0
        ST_LOCAL         R3, 20   # 0x29c4
        LD_LOCAL         R10, 64   # 0x29c8
        C_FMUL           R4, R10   # 0x29cc
        FMUL             R8, R1, R12, R0   # 0x29ce
        FSUB             R4, R8, R4, R0   # 0x29d2
        C_FMUL           R5, R10   # 0x29d6
        FMUL             R8, R11, R12, R0   # 0x29d8
        FSUB             R1, R5, R8, R0   # 0x29dc
        ST_LOCAL         R1, 16   # 0x29e0
        FMUL             R8, R1, R1, R0   # 0x29e4
        FFMA_ACC_F0      R8, R4, R4   # 0x29e8
        FFMA_ACC_F0      R8, R3, R3   # 0x29ea
        MOVI48           R5, 1065353216   # 0x29ec
        FMUL             R10, R8, R13, R0   # 0x29f2
        MOVI48           R1, 8388608   # 0x29f6
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x29fc
        SEL              R10, 1, R10, R8, R0   # 0x2a00
        MOVI             R1, 0   # 0x2a04
        SEL              R11, 1, R14, R1, R0   # 0x2a08
        SHRI             R12, R10, 23   # 0x2a0c
        SUB              R11, R12, R11, R0   # 0x2a10
        MOVI48           R3, 8388607   # 0x2a14
        AND              R12, R10, R3, R0   # 0x2a1a
        ADDI             R10, R11, -127   # 0x2a1e
        ANDI             R11, R10, 1   # 0x2a22
        SHLI             R11, R11, 23   # 0x2a26
        C_OR             R11, R12   # 0x2a2a
        C_ADD            R11, R5   # 0x2a2c
        RSQRT_F32        R12, R11, R0, R0   # 0x2a2e
        MOVI48           R14, 1266679808   # 0x2a32
        FMUL             R13, R11, R12, R0   # 0x2a38
        MOVI48           R1, 1056964608   # 0x2a3c
        C_FMUL           R12, R1   # 0x2a42
        FNEG_F0          R5, R13, R0, R0   # 0x2a44
        FFMA_F0          R5, R5, R12, R1   # 0x2a48
        FFMA_ACC_F0      R13, R13, R5   # 0x2a4c
        FNEG_F0          R1, R13, R0, R0   # 0x2a4e
        FFMA_F0          R1, R1, R13, R11   # 0x2a52
        FFMA_F0          R5, R12, R5, R12   # 0x2a56
        FFMA_F0          R1, R1, R5, R13   # 0x2a5a
        ANDI             R5, R6, 1022   # 0x2a5e
        SHLI             R5, R5, 22   # 0x2a62
        ADD              R6, R9, R5, R0   # 0x2a66
        MOVI48           R9, 2139095040   # 0x2a6a
        SETP_EQ_NP       P1, R0, R7, R9   # 0x2a70
        MOV_P            R6, 1, R7, R0, R0   # 0x2a74
        MOVI48           R11, 2147483647   # 0x2a78
        AND              R12, R7, R11, R0   # 0x2a7e
        ST_LOCAL         R12, 40   # 0x2a82
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x2a86
        MOV_P            R6, 1, R7, R0, R0   # 0x2a8a
        SETP_LT_NPI      P1, R0, R7, 0   # 0x2a8e
        SEL              R5, 1, R11, R6, R0   # 0x2a92
        SETP_NE_NPI      P1, R0, R12, 0   # 0x2a96
        MOV_P            R6, 1, R5, R0, R0   # 0x2a9a
        ANDI             R5, R10, 1022   # 0x2a9e
        SHLI             R5, R5, 22   # 0x2aa2
        ADD              R7, R1, R5, R0   # 0x2aa6
        SETP_EQ_NP       P1, R0, R8, R9   # 0x2aaa
        MOV_P            R7, 1, R8, R0, R0   # 0x2aae
        AND              R1, R8, R11, R0   # 0x2ab2
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x2ab6
        MOV_P            R7, 1, R8, R0, R0   # 0x2aba
        SETP_LT_NPI      P1, R0, R8, 0   # 0x2abe
        SEL              R5, 1, R11, R7, R0   # 0x2ac2
        SETP_NE_NPI      P1, R0, R1, 0   # 0x2ac6
        MOV_P            R7, 1, R5, R0, R0   # 0x2aca
        SETP_LT_U_NP     P1, R0, R9, R1   # 0x2ace
        MOV_P            R7, 1, R11, R0, R0   # 0x2ad2
        AND              R8, R7, R11, R0   # 0x2ad6
        FMUL             R1, R8, R14, R0   # 0x2ada
        MOVI48           R5, 8388608   # 0x2ade
        SETP_LT_U_NP     P1, R0, R8, R5   # 0x2ae4
        ST_PRED_LOCAL    2, 224   # 0x2ae8
        SEL              R11, 1, R1, R8, R0   # 0x2aec
        AND              R1, R11, R3, R0   # 0x2af0
        MOVI48           R9, 1065353216   # 0x2af4
        C_OR             R1, R9   # 0x2afa
        RCP_F32          R5, R1, R0, R0   # 0x2afc
        FNEG_F0          R10, R1, R0, R0   # 0x2b00
        FFMA_F0          R12, R10, R5, R9   # 0x2b04
        FFMA_ACC_F0      R5, R5, R12   # 0x2b08
        FFMA_F0          R12, R10, R5, R9   # 0x2b0a
        FFMA_ACC_F0      R5, R5, R12   # 0x2b0e
        FFMA_F0          R12, R10, R5, R9   # 0x2b10
        FFMA_ACC_F0      R5, R12, R5   # 0x2b14
        ADDI             R12, R5, -1   # 0x2b16
        FSUB             R13, R5, R12, R0   # 0x2b1a
        MOVI48           R3, 1056964608   # 0x2b1e
        C_FMUL           R13, R3   # 0x2b24
        FFMA_F0          R14, R10, R5, R9   # 0x2b26
        FFMA_F0          R1, R1, R13, R14   # 0x2b2a
        ANDI             R13, R5, 1   # 0x2b2e
        SETP_NE_NPI      P2, R0, R13, 0   # 0x2b32
        SEL              R13, 2, R12, R5, R0   # 0x2b36
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x2b3a
        SEL              R9, 1, R13, R5, R0   # 0x2b3e
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x2b42
        MOV_P            R9, 1, R12, R0, R0   # 0x2b46
        SETP_LT_F_NPI    P1, R0, R14, 0   # 0x2b4a
        SEL              R1, 1, R9, R5, R0   # 0x2b4e
        ADDI             R9, R5, 1   # 0x2b52
        FSUB             R5, R9, R5, R0   # 0x2b56
        SEL              R12, 2, R9, R1, R0   # 0x2b5a
        C_FMUL           R5, R3   # 0x2b5e
        FFMA_F0          R5, R10, R5, R14   # 0x2b60
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2b64
        SEL              R12, 1, R12, R1, R0   # 0x2b68
        MOVI             R13, 0   # 0x2b6c
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x2b70
        MOV_P            R12, 1, R9, R0, R0   # 0x2b74
        MOVI             R5, 0   # 0x2b78
        SETP_LT_F_NP     P1, R0, R5, R14   # 0x2b7c
        MOV_P            R1, 1, R12, R0, R0   # 0x2b80
        SHRI             R5, R11, 23   # 0x2b84
        MOVI             R12, 24   # 0x2b88
        MOVI             R9, 0   # 0x2b8c
        LD_PRED_LOCAL    2, 224   # 0x2b90
        SEL              R9, 1, R12, R9, R0   # 0x2b94
        SUB              R5, R9, R5, R0   # 0x2b98
        SHRI             R9, R1, 23   # 0x2b9c
        ADD              R11, R9, R5, R0   # 0x2ba0
        MOVI48           R5, 4294967170   # 0x2ba4
        C_SUB            R5, R11   # 0x2baa
        SETP_LT_NP       P1, R0, R12, R5   # 0x2bac
        ST_PRED_LOCAL    2, 224   # 0x2bb0
        MOV_P            R5, 1, R12, R0, R0   # 0x2bb4
        MOVI             R13, 1   # 0x2bb8
        SHL              R9, R13, R5, R0   # 0x2bbc
        ADDI             R9, R9, -1   # 0x2bc0
        MOVI48           R14, 1065353216   # 0x2bc4
        FFMA_F0          R12, R10, R1, R14   # 0x2bca
        MOVI48           R3, 8388607   # 0x2bce
        C_AND            R1, R3   # 0x2bd4
        MOVI48           R10, 8388608   # 0x2bd6
        C_OR             R10, R1   # 0x2bdc
        C_AND            R9, R10   # 0x2bde
        C_SHR            R10, R5   # 0x2be0
        ADDI             R5, R5, -1   # 0x2be2
        SHL              R5, R13, R5, R0   # 0x2be6
        SETP_LT_U_NP     P1, R0, R5, R9   # 0x2bea
        ST_PRED_LOCAL    2, 228   # 0x2bee
        MOVI48           R13, 1266679808   # 0x2bf2
        SETP_EQ_NP       P1, R0, R9, R5   # 0x2bf8
        ST_PRED_LOCAL    2, 232   # 0x2bfc
        SHLI             R5, R11, 23   # 0x2c00
        C_OR             R1, R5   # 0x2c04
        ANDI             R5, R10, 1   # 0x2c06
        SETP_NE_NPI      P1, R0, R5, 0   # 0x2c0a
        SETP_EQ_F_NPI    P2, R0, R12, 0   # 0x2c0e
        PAND             P1, 2, 1   # 0x2c12
        MOVI             R5, 0   # 0x2c14
        SETP_LT_F_NP     P2, R0, R5, R12   # 0x2c18
        MOVI             R12, 0   # 0x2c1c
        POR              P1, 2, 1   # 0x2c20
        LD_PRED_LOCAL    4, 228   # 0x2c22
        PAND             P1, 2, 1   # 0x2c26
        LD_PRED_LOCAL    4, 224   # 0x2c28
        POR              P1, 2, 1   # 0x2c2c
        ADDI_P           R10, 1, R10, 1   # 0x2c2e
        MOVI             R9, 0   # 0x2c32
        LD_PRED_LOCAL    2, 224   # 0x2c36
        MOV_P            R10, 1, R9, R0, R0   # 0x2c3a
        C_ADD            R1, R14   # 0x2c3e
        MOVI48           R5, 4294967169   # 0x2c40
        SETP_LT_NP       P1, R0, R5, R11   # 0x2c46
        MOV_P            R10, 1, R1, R0, R0   # 0x2c4a
        MOVI             R1, 127   # 0x2c4e
        SETP_LT_NP       P1, R0, R1, R11   # 0x2c52
        MOVI48           R5, 2139095040   # 0x2c56
        MOV_P            R10, 1, R5, R0, R0   # 0x2c5c
        SETP_EQ_NP       P1, R0, R8, R5   # 0x2c60
        MOV_P            R10, 1, R9, R0, R0   # 0x2c64
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x2c68
        MOV_P            R10, 1, R5, R0, R0   # 0x2c6c
        MOVI48           R1, 2147483648   # 0x2c70
        C_AND            R1, R7   # 0x2c76
        C_OR             R1, R10   # 0x2c78
        SETP_LT_U_NP     P1, R0, R5, R8   # 0x2c7a
        MOVI48           R3, 2147483647   # 0x2c7e
        MOV_P            R1, 1, R3, R0, R0   # 0x2c84
        LD_LOCAL         R14, 20   # 0x2c88
        C_FMUL           R14, R1   # 0x2c8c
        C_FMUL           R4, R1   # 0x2c8e
        LD_LOCAL         R3, 16   # 0x2c90
        C_FMUL           R1, R3   # 0x2c94
        LD_LOCAL         R11, 60   # 0x2c96
        FMUL             R5, R11, R1, R0   # 0x2c9a
        LD_LOCAL         R8, 36   # 0x2c9e
        FMUL             R7, R8, R4, R0   # 0x2ca2
        FSUB             R3, R7, R5, R0   # 0x2ca6
        FMUL             R7, R8, R14, R0   # 0x2caa
        C_MOV            R10, R8   # 0x2cae
        LD_LOCAL         R5, 64   # 0x2cb0
        FMUL             R8, R5, R1, R0   # 0x2cb4
        FSUB             R7, R8, R7, R0   # 0x2cb8
        FMUL             R8, R5, R4, R0   # 0x2cbc
        FMUL             R9, R11, R14, R0   # 0x2cc0
        FSUB             R8, R9, R8, R0   # 0x2cc4
        C_FMUL           R14, R2   # 0x2cc8
        C_FMUL           R4, R2   # 0x2cca
        C_FMUL           R1, R2   # 0x2ccc
        FFMA_ACC_F0      R1, R8, R0   # 0x2cce
        FFMA_F0          R2, R7, R0, R4   # 0x2cd0
        FFMA_F0          R0, R3, R0, R14   # 0x2cd4
        MOVI48           R3, 953267991   # 0x2cd8
        LD_LOCAL         R4, 48   # 0x2cde
        FFMA_ACC_F0      R4, R5, R3   # 0x2ce2
        ST_LOCAL         R4, 24   # 0x2ce4
        LD_LOCAL         R4, 56   # 0x2ce8
        FFMA_ACC_F0      R4, R11, R3   # 0x2cec
        ST_LOCAL         R4, 28   # 0x2cee
        LD_LOCAL         R4, 52   # 0x2cf2
        FFMA_F0          R3, R10, R3, R4   # 0x2cf6
        ST_LOCAL         R3, 32   # 0x2cfa
        LD_LOCAL         R3, 40   # 0x2cfe
        MOVI48           R4, 2139095040   # 0x2d02
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x2d08
        MOVI48           R3, 2147483647   # 0x2d0c
        MOV_P            R6, 1, R3, R0, R0   # 0x2d12
        FFMA_F0          R3, R5, R6, R0   # 0x2d16
        ST_LOCAL         R3, 20   # 0x2d1a
        FFMA_F0          R14, R11, R6, R2   # 0x2d1e
        FFMA_F0          R0, R10, R6, R1   # 0x2d22
        ST_LOCAL         R0, 16   # 0x2d26
        FMUL             R0, R0, R0, R0   # 0x2d2a
        FFMA_ACC_F0      R0, R14, R14   # 0x2d2e
        FFMA_ACC_F0      R0, R3, R3   # 0x2d30
        FMUL             R2, R0, R13, R0   # 0x2d32
        MOVI48           R9, 8388608   # 0x2d36
        SETP_LT_U_NP     P1, R0, R0, R9   # 0x2d3c
        SEL              R2, 1, R2, R0, R0   # 0x2d40
        MOVI             R1, 0   # 0x2d44
        MOVI             R3, 24   # 0x2d48
        SEL              R3, 1, R3, R1, R0   # 0x2d4c
        SHRI             R4, R2, 23   # 0x2d50
        SUB              R3, R4, R3, R0   # 0x2d54
        MOVI48           R8, 8388607   # 0x2d58
        C_AND            R2, R8   # 0x2d5e
        ADDI             R3, R3, -127   # 0x2d60
        ANDI             R4, R3, 1   # 0x2d64
        SHLI             R4, R4, 23   # 0x2d68
        C_OR             R2, R4   # 0x2d6c
        MOVI48           R1, 1065353216   # 0x2d6e
        C_ADD            R2, R1   # 0x2d74
        RSQRT_F32        R4, R2, R0, R0   # 0x2d76
        FMUL             R5, R2, R4, R0   # 0x2d7a
        MOVI48           R1, 1056964608   # 0x2d7e
        C_FMUL           R4, R1   # 0x2d84
        FNEG_F0          R6, R5, R0, R0   # 0x2d86
        FFMA_F0          R6, R6, R4, R1   # 0x2d8a
        MOVI48           R10, 1056964608   # 0x2d8e
        FFMA_ACC_F0      R5, R5, R6   # 0x2d94
        FNEG_F0          R7, R5, R0, R0   # 0x2d96
        FFMA_ACC_F0      R2, R7, R5   # 0x2d9a
        FFMA_ACC_F0      R4, R4, R6   # 0x2d9c
        FFMA_F0          R2, R2, R4, R5   # 0x2d9e
        ANDI             R3, R3, 1022   # 0x2da2
        SHLI             R3, R3, 22   # 0x2da6
        C_ADD            R2, R3   # 0x2daa
        MOVI48           R5, 2139095040   # 0x2dac
        SETP_EQ_NP       P1, R0, R0, R5   # 0x2db2
        MOV_P            R2, 1, R0, R0, R0   # 0x2db6
        MOVI48           R1, 2147483647   # 0x2dba
        AND              R3, R0, R1, R0   # 0x2dc0
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x2dc4
        MOV_P            R2, 1, R0, R0, R0   # 0x2dc8
        SETP_LT_NPI      P1, R0, R0, 0   # 0x2dcc
        SEL              R0, 1, R1, R2, R0   # 0x2dd0
        SETP_NE_NPI      P1, R0, R3, 0   # 0x2dd4
        MOV_P            R2, 1, R0, R0, R0   # 0x2dd8
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x2ddc
        MOV_P            R2, 1, R1, R0, R0   # 0x2de0
        AND              R3, R2, R1, R0   # 0x2de4
        FMUL             R0, R3, R13, R0   # 0x2de8
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x2dec
        ST_PRED_LOCAL    2, 224   # 0x2df0
        SEL              R4, 1, R0, R3, R0   # 0x2df4
        AND              R0, R4, R8, R0   # 0x2df8
        MOVI48           R1, 1065353216   # 0x2dfc
        OR               R5, R0, R1, R0   # 0x2e02
        RCP_F32          R6, R5, R0, R0   # 0x2e06
        FNEG_F0          R0, R5, R0, R0   # 0x2e0a
        FFMA_F0          R7, R0, R6, R1   # 0x2e0e
        FFMA_ACC_F0      R6, R6, R7   # 0x2e12
        FFMA_F0          R7, R0, R6, R1   # 0x2e14
        FFMA_ACC_F0      R6, R6, R7   # 0x2e18
        FFMA_F0          R7, R0, R6, R1   # 0x2e1a
        FFMA_ACC_F0      R6, R7, R6   # 0x2e1e
        ADDI             R7, R6, -1   # 0x2e20
        FSUB             R8, R6, R7, R0   # 0x2e24
        C_FMUL           R8, R10   # 0x2e28
        MOVI48           R11, 1056964608   # 0x2e2a
        FFMA_F0          R9, R0, R6, R1   # 0x2e30
        FFMA_F0          R5, R5, R8, R9   # 0x2e34
        ANDI             R8, R6, 1   # 0x2e38
        SETP_NE_NPI      P2, R0, R8, 0   # 0x2e3c
        SEL              R8, 2, R7, R6, R0   # 0x2e40
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x2e44
        SEL              R8, 1, R8, R6, R0   # 0x2e48
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x2e4c
        MOV_P            R8, 1, R7, R0, R0   # 0x2e50
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x2e54
        SEL              R5, 1, R8, R6, R0   # 0x2e58
        ADDI             R7, R6, 1   # 0x2e5c
        FSUB             R6, R7, R6, R0   # 0x2e60
        C_FMUL           R6, R11   # 0x2e64
        SEL              R8, 2, R7, R5, R0   # 0x2e66
        FFMA_F0          R6, R0, R6, R9   # 0x2e6a
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2e6e
        SEL              R8, 1, R8, R5, R0   # 0x2e72
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x2e76
        MOV_P            R8, 1, R7, R0, R0   # 0x2e7a
        SETP_LT_F_NP     P1, R0, R12, R9   # 0x2e7e
        MOV_P            R5, 1, R8, R0, R0   # 0x2e82
        SHRI             R4, R4, 23   # 0x2e86
        MOVI             R7, 24   # 0x2e8a
        MOVI             R6, 0   # 0x2e8e
        LD_PRED_LOCAL    2, 224   # 0x2e92
        SEL              R6, 1, R7, R6, R0   # 0x2e96
        SUB              R4, R6, R4, R0   # 0x2e9a
        SHRI             R6, R5, 23   # 0x2e9e
        C_ADD            R4, R6   # 0x2ea2
        MOVI48           R6, 4294967170   # 0x2ea4
        C_SUB            R6, R4   # 0x2eaa
        SETP_LT_NP       P1, R0, R7, R6   # 0x2eac
        ST_PRED_LOCAL    2, 224   # 0x2eb0
        MOVI             R7, 24   # 0x2eb4
        MOV_P            R6, 1, R7, R0, R0   # 0x2eb8
        FFMA_F0          R7, R0, R5, R1   # 0x2ebc
        MOVI48           R0, 8388607   # 0x2ec0
        C_AND            R5, R0   # 0x2ec6
        ADDI             R0, R6, -1   # 0x2ec8
        MOVI             R9, 1   # 0x2ecc
        SHL              R8, R9, R0, R0   # 0x2ed0
        C_SHL            R9, R6   # 0x2ed4
        MOVI48           R0, 8388608   # 0x2ed6
        OR               R10, R5, R0, R0   # 0x2edc
        SHR              R0, R10, R6, R0   # 0x2ee0
        ADDI             R6, R9, -1   # 0x2ee4
        C_AND            R6, R10   # 0x2ee8
        MOVI48           R10, 2147483647   # 0x2eea
        SETP_LT_U_NP     P1, R0, R8, R6   # 0x2ef0
        ST_PRED_LOCAL    2, 228   # 0x2ef4
        MOVI             R9, 0   # 0x2ef8
        SETP_EQ_NP       P1, R0, R6, R8   # 0x2efc
        ST_PRED_LOCAL    2, 232   # 0x2f00
        SHLI             R6, R4, 23   # 0x2f04
        C_OR             R5, R6   # 0x2f08
        ANDI             R6, R0, 1   # 0x2f0a
        SETP_NE_NPI      P1, R0, R6, 0   # 0x2f0e
        ST_PRED_LOCAL    2, 236   # 0x2f12
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x2f16
        ST_PRED_LOCAL    2, 240   # 0x2f1a
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x2f1e
        LD_LOCAL         R7, 20   # 0x2f22
        LD_PRED_LOCAL    4, 232   # 0x2f26
        PAND             P1, 1, 2   # 0x2f2a
        LD_PRED_LOCAL    4, 236   # 0x2f2c
        POR              P1, 2, 1   # 0x2f30
        LD_PRED_LOCAL    4, 228   # 0x2f32
        PAND             P1, 2, 1   # 0x2f36
        C_ADD            R5, R1   # 0x2f38
        LD_PRED_LOCAL    4, 224   # 0x2f3a
        POR              P1, 2, 1   # 0x2f3e
        ADDI_P           R0, 1, R0, 1   # 0x2f40
        LD_PRED_LOCAL    2, 224   # 0x2f44
        MOV_P            R0, 1, R9, R0, R0   # 0x2f48
        MOVI48           R1, 4294967169   # 0x2f4c
        SETP_LT_NP       P1, R0, R1, R4   # 0x2f52
        MOV_P            R0, 1, R5, R0, R0   # 0x2f56
        MOVI             R1, 127   # 0x2f5a
        SETP_LT_NP       P1, R0, R1, R4   # 0x2f5e
        MOVI48           R1, 2139095040   # 0x2f62
        MOV_P            R0, 1, R1, R0, R0   # 0x2f68
        SETP_EQ_NP       P1, R0, R3, R1   # 0x2f6c
        MOV_P            R0, 1, R9, R0, R0   # 0x2f70
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x2f74
        MOV_P            R0, 1, R1, R0, R0   # 0x2f78
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x2f7c
        MOVI48           R1, 2147483648   # 0x2f80
        C_AND            R2, R1   # 0x2f86
        C_OR             R0, R2   # 0x2f88
        MOV_P            R0, 1, R10, R0, R0   # 0x2f8a
        C_FMUL           R7, R0   # 0x2f8e
        C_FMUL           R14, R0   # 0x2f90
        ST_LOCAL         R14, 40   # 0x2f92
        MOVI48           R14, 8388608   # 0x2f96
        LD_LOCAL         R1, 16   # 0x2f9c
        C_FMUL           R0, R1   # 0x2fa0
        ST_LOCAL         R0, 16   # 0x2fa2
        LD_LOCAL         R3, 128   # 0x2fa6
        LD_LOCAL         R4, 132   # 0x2faa
        LD_LOCAL         R5, 136   # 0x2fae
        LD_LOCAL         R2, 92   # 0x2fb2
        LD_LOCAL         R8, 96   # 0x2fb6
        LD_LOCAL         R0, 88   # 0x2fba
        LD_LOCAL         R1, 44   # 0x2fbe
        LD_LOCAL         R0, 12   # 0x2fc2
        LD_LOCAL         R11, 72   # 0x2fc6
        BRA              L3abc   # 0x2fca
L2fce:  MOVI48           R0, 953267991   # 0x2fce
        LD_LOCAL         R1, 64   # 0x2fd4
        FFMA_F0          R1, R1, R0, R8   # 0x2fd8
        ST_LOCAL         R1, 24   # 0x2fdc
        LD_LOCAL         R1, 56   # 0x2fe0
        LD_LOCAL         R3, 60   # 0x2fe4
        FFMA_ACC_F0      R1, R3, R0   # 0x2fe8
        ST_LOCAL         R1, 28   # 0x2fea
        LD_LOCAL         R1, 44   # 0x2fee
        LD_LOCAL         R3, 52   # 0x2ff2
        LD_LOCAL         R8, 36   # 0x2ff6
        FFMA_F0          R0, R8, R0, R3   # 0x2ffa
        ST_LOCAL         R0, 32   # 0x2ffe
        MOVI48           R0, 3221225472   # 0x3002
        LD_LOCAL         R2, 68   # 0x3008
        C_FMUL           R2, R0   # 0x300c
        FFMA_ACC_F0      R7, R5, R2   # 0x300e
        LD_LOCAL         R0, 40   # 0x3010
        FFMA_ACC_F0      R0, R4, R2   # 0x3014
        ST_LOCAL         R0, 40   # 0x3016
        LD_LOCAL         R0, 16   # 0x301a
        FFMA_ACC_F0      R0, R6, R2   # 0x301e
        ST_LOCAL         R0, 16   # 0x3020
        MOVI             R9, 0   # 0x3024
L3028:  LD_LOCAL         R3, 128   # 0x3028
        LD_LOCAL         R4, 132   # 0x302c
        LD_LOCAL         R5, 136   # 0x3030
        MOVI48           R14, 8388608   # 0x3034
        BRA              L3ab0   # 0x303a
L303e:  LD_LOCAL         R10, 68   # 0x303e
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x3042
        MOVI48           R0, 1055100474   # 0x3046
        MOVI48           R1, 1074790400   # 0x304c
        SEL              R0, 1, R0, R1, R0   # 0x3052
        C_MOV            R9, R7   # 0x3056
        LD_LOCAL         R14, 16   # 0x3058
        LD_LOCAL         R1, 36   # 0x305c
        FMUL             R1, R14, R1, R0   # 0x3060
        LD_LOCAL         R11, 40   # 0x3064
        LD_LOCAL         R7, 60   # 0x3068
        FFMA_ACC_F0      R1, R11, R7   # 0x306c
        LD_LOCAL         R3, 64   # 0x306e
        FFMA_F0          R2, R9, R3, R1   # 0x3072
        MOVI48           R1, 3221225472   # 0x3076
        FMUL             R1, R10, R1, R0   # 0x307c
        FFMA_ACC_F0      R9, R5, R1   # 0x3080
        ST_LOCAL         R9, 80   # 0x3082
        FFMA_F0          R9, R4, R1, R11   # 0x3086
        ST_LOCAL         R9, 100   # 0x308a
        FFMA_F0          R1, R6, R1, R14   # 0x308e
        ST_LOCAL         R1, 104   # 0x3092
        ST_LOCAL         R2, 24   # 0x3096
        FMUL             R1, R2, R2, R0   # 0x309a
        MOVI48           R9, 1065353216   # 0x309e
        FSUB             R1, R9, R1, R0   # 0x30a4
        C_FMUL           R1, R0   # 0x30a8
        FSUB             R1, R9, R1, R0   # 0x30aa
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x30ae
        PXOR             P1, 1, 0   # 0x30b2
        MOVI             R14, 24   # 0x30b4
        ST_LOCAL         R1, 76   # 0x30b8
        BRA_PRED         5, L375e   # 0x30bc
        LD_LOCAL         R0, 88   # 0x30c0
        ST_LOCAL         R0, 88   # 0x30c4
        LD_LOCAL         R0, 96   # 0x30c8
        ST_LOCAL         R0, 96   # 0x30cc
        LD_LOCAL         R0, 92   # 0x30d0
        ST_LOCAL         R0, 92   # 0x30d4
        FMUL             R0, R1, R13, R0   # 0x30d8
        MOVI48           R2, 8388608   # 0x30dc
        C_MOV            R3, R1   # 0x30e2
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x30e4
        SEL              R0, 1, R0, R3, R0   # 0x30e8
        SEL              R1, 1, R14, R12, R0   # 0x30ec
        C_MOV            R10, R4   # 0x30f0
        SHRI             R4, R0, 23   # 0x30f2
        SUB              R1, R4, R1, R0   # 0x30f6
        MOVI48           R11, 8388607   # 0x30fa
        C_AND            R0, R11   # 0x3100
        ADDI             R1, R1, -127   # 0x3102
        ANDI             R4, R1, 1   # 0x3106
        SHLI             R4, R4, 23   # 0x310a
        C_OR             R0, R4   # 0x310e
        MOVI48           R4, 1065353216   # 0x3110
        C_ADD            R0, R4   # 0x3116
        RSQRT_F32        R4, R0, R0, R0   # 0x3118
        C_MOV            R9, R6   # 0x311c
        FMUL             R6, R0, R4, R0   # 0x311e
        MOVI48           R2, 1056964608   # 0x3122
        C_FMUL           R4, R2   # 0x3128
        FNEG_F0          R7, R6, R0, R0   # 0x312a
        FFMA_F0          R7, R7, R4, R2   # 0x312e
        FFMA_ACC_F0      R6, R6, R7   # 0x3132
        FNEG_F0          R8, R6, R0, R0   # 0x3134
        FFMA_ACC_F0      R0, R8, R6   # 0x3138
        FFMA_ACC_F0      R4, R4, R7   # 0x313a
        FFMA_F0          R0, R0, R4, R6   # 0x313c
        ANDI             R1, R1, 1022   # 0x3140
        SHLI             R1, R1, 22   # 0x3144
        C_ADD            R0, R1   # 0x3148
        MOVI48           R1, 2139095040   # 0x314a
        SETP_EQ_NP       P1, R0, R3, R1   # 0x3150
        MOVI48           R8, 2139095040   # 0x3154
        MOV_P            R0, 1, R3, R0, R0   # 0x315a
        MOVI48           R7, 2147483647   # 0x315e
        AND              R1, R3, R7, R0   # 0x3164
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3168
        MOV_P            R0, 1, R3, R0, R0   # 0x316c
        SETP_LT_NPI      P1, R0, R3, 0   # 0x3170
        SEL              R4, 1, R7, R0, R0   # 0x3174
        SETP_NE_NPI      P1, R0, R1, 0   # 0x3178
        MOV_P            R0, 1, R4, R0, R0   # 0x317c
        LD_LOCAL         R2, 68   # 0x3180
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x3184
        MOVI48           R2, 1059760811   # 0x3188
        MOVI48           R4, 1069547520   # 0x318e
        SEL              R2, 1, R2, R4, R0   # 0x3194
        POR              P2, 1, 1   # 0x3198
        ST_PRED_LOCAL    4, 220   # 0x319a
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x319e
        MOV_P            R0, 1, R7, R0, R0   # 0x31a2
        LD_LOCAL         R4, 16   # 0x31a6
        C_FMUL           R4, R2   # 0x31aa
        LD_LOCAL         R6, 40   # 0x31ac
        C_FMUL           R6, R2   # 0x31b0
        LD_LOCAL         R3, 20   # 0x31b2
        C_FMUL           R3, R2   # 0x31b6
        LD_LOCAL         R1, 24   # 0x31b8
        C_FMUL           R2, R1   # 0x31bc
        C_FADD           R2, R0   # 0x31be
        FNEG_F0          R1, R2, R0, R0   # 0x31c0
        MOV_P            R1, 2, R2, R0, R0   # 0x31c4
        FMUL             R0, R5, R1, R0   # 0x31c8
        FSUB             R3, R3, R0, R0   # 0x31cc
        ST_LOCAL         R3, 16   # 0x31d0
        FMUL             R0, R10, R1, R0   # 0x31d4
        FSUB             R6, R6, R0, R0   # 0x31d8
        C_FMUL           R1, R9   # 0x31dc
        FSUB             R2, R4, R1, R0   # 0x31de
        FMUL             R1, R2, R2, R0   # 0x31e2
        FFMA_ACC_F0      R1, R6, R6   # 0x31e6
        FFMA_F0          R7, R3, R3, R1   # 0x31e8
        FMUL             R1, R7, R13, R0   # 0x31ec
        MOVI48           R0, 8388608   # 0x31f0
        SETP_LT_U_NP     P1, R0, R7, R0   # 0x31f6
        SEL              R1, 1, R1, R7, R0   # 0x31fa
        SEL              R4, 1, R14, R12, R0   # 0x31fe
        SHRI             R8, R1, 23   # 0x3202
        SUB              R4, R8, R4, R0   # 0x3206
        C_AND            R1, R11   # 0x320a
        ADDI             R4, R4, -127   # 0x320c
        ANDI             R8, R4, 1   # 0x3210
        SHLI             R8, R8, 23   # 0x3214
        C_OR             R1, R8   # 0x3218
        MOVI48           R0, 1065353216   # 0x321a
        C_ADD            R1, R0   # 0x3220
        RSQRT_F32        R8, R1, R0, R0   # 0x3222
        FMUL             R9, R1, R8, R0   # 0x3226
        MOVI48           R3, 1056964608   # 0x322a
        C_FMUL           R8, R3   # 0x3230
        MOVI48           R0, 2147483647   # 0x3232
        FNEG_F0          R10, R9, R0, R0   # 0x3238
        FFMA_F0          R10, R10, R8, R3   # 0x323c
        MOVI48           R14, 1056964608   # 0x3240
        FFMA_ACC_F0      R9, R9, R10   # 0x3246
        MOVI48           R3, 8388608   # 0x3248
        FNEG_F0          R11, R9, R0, R0   # 0x324e
        FFMA_ACC_F0      R1, R11, R9   # 0x3252
        FFMA_ACC_F0      R8, R8, R10   # 0x3254
        FFMA_F0          R1, R1, R8, R9   # 0x3256
        ANDI             R4, R4, 1022   # 0x325a
        SHLI             R4, R4, 22   # 0x325e
        C_ADD            R4, R1   # 0x3262
        MOVI48           R5, 2139095040   # 0x3264
        SETP_EQ_NP       P1, R0, R7, R5   # 0x326a
        MOV_P            R4, 1, R7, R0, R0   # 0x326e
        AND              R1, R7, R0, R0   # 0x3272
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3276
        MOV_P            R4, 1, R7, R0, R0   # 0x327a
        SETP_LT_NPI      P1, R0, R7, 0   # 0x327e
        SEL              R7, 1, R0, R4, R0   # 0x3282
        SETP_NE_NPI      P1, R0, R1, 0   # 0x3286
        MOV_P            R4, 1, R7, R0, R0   # 0x328a
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x328e
        MOV_P            R4, 1, R0, R0, R0   # 0x3292
        AND              R7, R4, R0, R0   # 0x3296
        MOVI48           R0, 8388607   # 0x329a
        FMUL             R1, R7, R13, R0   # 0x32a0
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x32a4
        ST_PRED_LOCAL    2, 228   # 0x32a8
        SEL              R9, 1, R1, R7, R0   # 0x32ac
        AND              R1, R9, R0, R0   # 0x32b0
        MOVI48           R3, 1065353216   # 0x32b4
        C_OR             R1, R3   # 0x32ba
        RCP_F32          R10, R1, R0, R0   # 0x32bc
        FNEG_F0          R8, R1, R0, R0   # 0x32c0
        FFMA_F0          R11, R8, R10, R3   # 0x32c4
        FFMA_ACC_F0      R10, R10, R11   # 0x32c8
        FFMA_F0          R11, R8, R10, R3   # 0x32ca
        FFMA_ACC_F0      R10, R10, R11   # 0x32ce
        FFMA_F0          R11, R8, R10, R3   # 0x32d0
        FFMA_F0          R11, R11, R10, R10   # 0x32d4
        ADDI             R10, R11, -1   # 0x32d8
        MOVI             R0, 0   # 0x32dc
        FSUB             R12, R11, R10, R0   # 0x32e0
        C_FMUL           R12, R14   # 0x32e4
        MOVI48           R5, 1056964608   # 0x32e6
        FFMA_F0          R13, R8, R11, R3   # 0x32ec
        FFMA_F0          R1, R1, R12, R13   # 0x32f0
        ANDI             R12, R11, 1   # 0x32f4
        SETP_NE_NPI      P1, R0, R12, 0   # 0x32f8
        SEL              R12, 1, R10, R11, R0   # 0x32fc
        MOVI             R3, 24   # 0x3300
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x3304
        SEL              R12, 2, R12, R11, R0   # 0x3308
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x330c
        MOV_P            R12, 2, R10, R0, R0   # 0x3310
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x3314
        SEL              R10, 2, R12, R11, R0   # 0x3318
        ADDI             R1, R11, 1   # 0x331c
        FSUB             R11, R1, R11, R0   # 0x3320
        SEL              R12, 1, R1, R10, R0   # 0x3324
        C_FMUL           R11, R5   # 0x3328
        FFMA_F0          R11, R8, R11, R13   # 0x332a
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x332e
        SEL              R12, 1, R12, R10, R0   # 0x3332
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x3336
        MOV_P            R12, 1, R1, R0, R0   # 0x333a
        SETP_LT_F_NP     P1, R0, R0, R13   # 0x333e
        MOV_P            R10, 1, R12, R0, R0   # 0x3342
        SHRI             R1, R9, 23   # 0x3346
        LD_PRED_LOCAL    2, 228   # 0x334a
        SEL              R9, 1, R3, R0, R0   # 0x334e
        SUB              R1, R9, R1, R0   # 0x3352
        SHRI             R9, R10, 23   # 0x3356
        ADD              R11, R9, R1, R0   # 0x335a
        MOVI48           R1, 4294967170   # 0x335e
        C_SUB            R1, R11   # 0x3364
        SETP_LT_NP       P1, R0, R3, R1   # 0x3366
        ST_PRED_LOCAL    2, 228   # 0x336a
        MOV_P            R1, 1, R3, R0, R0   # 0x336e
        ADDI             R9, R1, -1   # 0x3372
        MOVI             R3, 1   # 0x3376
        SHL              R12, R3, R9, R0   # 0x337a
        SHL              R13, R3, R1, R0   # 0x337e
        MOVI48           R3, 8388607   # 0x3382
        AND              R14, R10, R3, R0   # 0x3388
        MOVI48           R3, 8388608   # 0x338c
        OR               R5, R14, R3, R0   # 0x3392
        SHR              R9, R5, R1, R0   # 0x3396
        ADDI             R1, R13, -1   # 0x339a
        MOVI48           R13, 1056964608   # 0x339e
        C_AND            R1, R5   # 0x33a4
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x33a6
        ST_PRED_LOCAL    2, 232   # 0x33aa
        SETP_EQ_NP       P1, R0, R1, R12   # 0x33ae
        ST_PRED_LOCAL    2, 236   # 0x33b2
        SHLI             R1, R11, 23   # 0x33b6
        C_OR             R1, R14   # 0x33ba
        MOVI48           R3, 1065353216   # 0x33bc
        FFMA_F0          R5, R8, R10, R3   # 0x33c2
        MOVI48           R10, 2147483647   # 0x33c6
        ANDI             R8, R9, 1   # 0x33cc
        SETP_NE_NPI      P1, R0, R8, 0   # 0x33d0
        ST_PRED_LOCAL    2, 240   # 0x33d4
        SETP_LT_F_NP     P1, R0, R0, R5   # 0x33d8
        ST_PRED_LOCAL    2, 244   # 0x33dc
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x33e0
        LD_PRED_LOCAL    4, 236   # 0x33e4
        PAND             P1, 1, 2   # 0x33e8
        LD_PRED_LOCAL    4, 240   # 0x33ea
        POR              P1, 2, 1   # 0x33ee
        LD_PRED_LOCAL    4, 232   # 0x33f0
        PAND             P1, 2, 1   # 0x33f4
        C_ADD            R1, R3   # 0x33f6
        LD_PRED_LOCAL    4, 228   # 0x33f8
        POR              P1, 2, 1   # 0x33fc
        ADDI_P           R9, 1, R9, 1   # 0x33fe
        LD_PRED_LOCAL    2, 228   # 0x3402
        MOV_P            R9, 1, R0, R0, R0   # 0x3406
        MOVI48           R3, 4294967169   # 0x340a
        SETP_LT_NP       P1, R0, R3, R11   # 0x3410
        MOV_P            R9, 1, R1, R0, R0   # 0x3414
        MOVI             R1, 127   # 0x3418
        SETP_LT_NP       P1, R0, R1, R11   # 0x341c
        MOVI48           R3, 2139095040   # 0x3420
        MOV_P            R9, 1, R3, R0, R0   # 0x3426
        SETP_EQ_NP       P1, R0, R7, R3   # 0x342a
        MOV_P            R9, 1, R0, R0, R0   # 0x342e
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x3432
        MOV_P            R9, 1, R3, R0, R0   # 0x3436
        SETP_LT_U_NP     P1, R0, R3, R7   # 0x343a
        MOVI48           R0, 2147483648   # 0x343e
        AND              R1, R4, R0, R0   # 0x3444
        OR               R4, R9, R1, R0   # 0x3448
        MOVI48           R9, 1065353216   # 0x344c
        MOV_P            R4, 1, R10, R0, R0   # 0x3452
        C_FMUL           R6, R4   # 0x3456
        C_FMUL           R2, R4   # 0x3458
        ST_LOCAL         R2, 40   # 0x345a
        LD_LOCAL         R0, 124   # 0x345e
        FMUL             R1, R0, R2, R0   # 0x3462
        ST_LOCAL         R6, 20   # 0x3466
        LD_LOCAL         R0, 112   # 0x346a
        FFMA_ACC_F0      R1, R6, R0   # 0x346e
        LD_LOCAL         R0, 16   # 0x3470
        C_FMUL           R4, R0   # 0x3474
        LD_LOCAL         R0, 116   # 0x3476
        FFMA_ACC_F0      R1, R4, R0   # 0x347a
        LD_LOCAL         R0, 24   # 0x347c
        FNEG_F0          R3, R0, R0, R0   # 0x3480
        LD_PRED_LOCAL    2, 224   # 0x3484
        MOV_P            R1, 1, R3, R0, R0   # 0x3488
        LD_LOCAL         R5, 164   # 0x348c
        SHLI             R3, R5, 13   # 0x3490
        C_XOR            R3, R5   # 0x3494
        SHRI             R5, R3, 17   # 0x3496
        C_XOR            R3, R5   # 0x349a
        SHLI             R5, R3, 5   # 0x349c
        C_XOR            R3, R5   # 0x34a0
        ST_LOCAL         R3, 164   # 0x34a2
        SHRI             R3, R3, 8   # 0x34a6
        CVT_F32_U32      R5, R3, R0, R0   # 0x34aa
        MOVI48           R3, 864026624   # 0x34ae
        C_FMUL           R5, R3   # 0x34b4
        FSUB             R1, R9, R1, R0   # 0x34b6
        FMUL             R3, R1, R1, R0   # 0x34ba
        MOVI48           R6, 1064682127   # 0x34be
        FMUL             R6, R3, R6, R0   # 0x34c4
        C_FMUL           R3, R6   # 0x34c8
        C_FMUL           R3, R1   # 0x34ca
        MOVI48           R1, 1025758986   # 0x34cc
        C_FADD           R3, R1   # 0x34d2
        FMUL             R6, R3, R13, R0   # 0x34d4
        MOVI48           R1, 1048576000   # 0x34d8
        C_FADD           R6, R1   # 0x34de
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x34e0
        PXOR             P1, 1, 0   # 0x34e4
        BRA_PRED         1, L37ba   # 0x34e6
        MOVI48           R0, 953267991   # 0x34ea
        LD_LOCAL         R1, 48   # 0x34f0
        LD_LOCAL         R2, 64   # 0x34f4
        FFMA_ACC_F0      R1, R2, R0   # 0x34f8
        ST_LOCAL         R1, 24   # 0x34fa
        LD_LOCAL         R1, 56   # 0x34fe
        LD_LOCAL         R2, 60   # 0x3502
        FFMA_ACC_F0      R1, R2, R0   # 0x3506
        ST_LOCAL         R1, 28   # 0x3508
        LD_LOCAL         R1, 52   # 0x350c
        LD_LOCAL         R2, 36   # 0x3510
        FFMA_F0          R0, R2, R0, R1   # 0x3514
        ST_LOCAL         R0, 32   # 0x3518
        FABS_F0          R1, R6, R0, R0   # 0x351c
        MOVI48           R8, 1266679808   # 0x3520
        C_FMUL           R1, R8   # 0x3526
        MOVI48           R5, 8388607   # 0x3528
        AND              R0, R6, R10, R0   # 0x352e
        MOVI48           R2, 8388608   # 0x3532
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x3538
        ST_PRED_LOCAL    2, 224   # 0x353c
        MOVI48           R12, 8388608   # 0x3540
        SEL              R4, 1, R1, R0, R0   # 0x3546
        AND              R1, R4, R5, R0   # 0x354a
        MOVI48           R14, 8388607   # 0x354e
        OR               R5, R1, R9, R0   # 0x3554
        RCP_F32          R1, R5, R0, R0   # 0x3558
        FNEG_F0          R2, R5, R0, R0   # 0x355c
        FFMA_F0          R7, R2, R1, R9   # 0x3560
        FFMA_ACC_F0      R1, R1, R7   # 0x3564
        FABS_F0          R7, R3, R0, R0   # 0x3566
        C_FMUL           R7, R8   # 0x356a
        FFMA_F0          R8, R2, R1, R9   # 0x356c
        MOVI48           R11, 1065353216   # 0x3570
        FFMA_F0          R9, R1, R8, R1   # 0x3576
        AND              R1, R3, R10, R0   # 0x357a
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x357e
        ST_PRED_LOCAL    2, 228   # 0x3582
        SEL              R8, 1, R7, R1, R0   # 0x3586
        AND              R7, R8, R14, R0   # 0x358a
        C_OR             R7, R11   # 0x358e
        FMUL             R10, R7, R9, R0   # 0x3590
        FFMA_F0          R11, R2, R10, R7   # 0x3594
        FFMA_F0          R9, R11, R9, R10   # 0x3598
        ADDI             R10, R9, -1   # 0x359c
        FSUB             R11, R9, R10, R0   # 0x35a0
        C_FMUL           R11, R13   # 0x35a4
        FFMA_F0          R12, R2, R9, R7   # 0x35a6
        FFMA_F0          R5, R5, R11, R12   # 0x35aa
        ANDI             R11, R9, 1   # 0x35ae
        SETP_NE_NPI      P1, R0, R11, 0   # 0x35b2
        SEL              R11, 1, R10, R9, R0   # 0x35b6
        MOVI48           R14, 1056964608   # 0x35ba
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x35c0
        SEL              R11, 2, R11, R9, R0   # 0x35c4
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x35c8
        MOV_P            R11, 2, R10, R0, R0   # 0x35cc
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x35d0
        SEL              R5, 2, R11, R9, R0   # 0x35d4
        ADDI             R10, R9, 1   # 0x35d8
        FSUB             R9, R10, R9, R0   # 0x35dc
        C_FMUL           R9, R14   # 0x35e0
        SEL              R11, 1, R10, R5, R0   # 0x35e2
        FFMA_F0          R9, R2, R9, R12   # 0x35e6
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x35ea
        SEL              R11, 1, R11, R5, R0   # 0x35ee
        MOVI             R13, 0   # 0x35f2
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x35f6
        MOV_P            R11, 1, R10, R0, R0   # 0x35fa
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x35fe
        MOV_P            R5, 1, R11, R0, R0   # 0x3602
        SHRI             R4, R4, 23   # 0x3606
        MOVI             R10, 24   # 0x360a
        LD_PRED_LOCAL    2, 224   # 0x360e
        SEL              R9, 1, R10, R13, R0   # 0x3612
        SUB              R4, R9, R4, R0   # 0x3616
        SHRI             R8, R8, 23   # 0x361a
        LD_PRED_LOCAL    2, 228   # 0x361e
        SEL              R9, 1, R10, R13, R0   # 0x3622
        C_SUB            R8, R9   # 0x3626
        C_ADD            R4, R8   # 0x3628
        SHRI             R8, R5, 23   # 0x362a
        C_ADD            R4, R8   # 0x362e
        MOVI             R11, 1   # 0x3630
        SUB              R8, R11, R4, R0   # 0x3634
        SETP_LT_NP       P1, R0, R10, R8   # 0x3638
        ST_PRED_LOCAL    2, 224   # 0x363c
        MOV_P            R8, 1, R10, R0, R0   # 0x3640
        FFMA_ACC_F0      R7, R2, R5   # 0x3644
        MOVI48           R2, 8388607   # 0x3646
        C_AND            R5, R2   # 0x364c
        ADDI             R2, R8, -1   # 0x364e
        SHL              R2, R11, R2, R0   # 0x3652
        SHL              R9, R11, R8, R0   # 0x3656
        ADDI             R9, R9, -1   # 0x365a
        MOVI48           R10, 8388608   # 0x365e
        C_OR             R10, R5   # 0x3664
        C_AND            R9, R10   # 0x3666
        SETP_LT_U_NP     P1, R0, R2, R9   # 0x3668
        ST_PRED_LOCAL    2, 228   # 0x366c
        SETP_EQ_NP       P1, R0, R9, R2   # 0x3670
        ST_PRED_LOCAL    2, 232   # 0x3674
        SHR              R2, R10, R8, R0   # 0x3678
        MOVI48           R10, 2147483647   # 0x367c
        ANDI             R8, R2, 1   # 0x3682
        SETP_NE_NPI      P1, R0, R8, 0   # 0x3686
        ST_PRED_LOCAL    2, 236   # 0x368a
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x368e
        ST_PRED_LOCAL    2, 240   # 0x3692
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x3696
        LD_PRED_LOCAL    4, 232   # 0x369a
        PAND             P1, 1, 2   # 0x369e
        LD_PRED_LOCAL    4, 236   # 0x36a0
        POR              P1, 2, 1   # 0x36a4
        LD_PRED_LOCAL    4, 228   # 0x36a6
        PAND             P1, 2, 1   # 0x36aa
        ADDI             R4, R4, -127   # 0x36ac
        SHLI             R7, R4, 23   # 0x36b0
        C_OR             R5, R7   # 0x36b4
        LD_PRED_LOCAL    4, 224   # 0x36b6
        POR              P1, 2, 1   # 0x36ba
        MOVI48           R7, 1065353216   # 0x36bc
        C_ADD            R5, R7   # 0x36c2
        ADDI_P           R2, 1, R2, 1   # 0x36c4
        LD_PRED_LOCAL    2, 224   # 0x36c8
        MOV_P            R2, 1, R13, R0, R0   # 0x36cc
        MOVI48           R7, 4294967169   # 0x36d0
        SETP_LT_NP       P1, R0, R7, R4   # 0x36d6
        MOV_P            R2, 1, R5, R0, R0   # 0x36da
        MOVI             R5, 127   # 0x36de
        SETP_LT_NP       P1, R0, R5, R4   # 0x36e2
        MOVI48           R5, 2139095040   # 0x36e6
        MOV_P            R2, 1, R5, R0, R0   # 0x36ec
        SETP_EQ_NP       P1, R0, R0, R5   # 0x36f0
        MOV_P            R2, 1, R13, R0, R0   # 0x36f4
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x36f8
        MOV_P            R2, 2, R13, R0, R0   # 0x36fc
        C_XOR            R3, R6   # 0x3700
        MOVI48           R4, 2147483648   # 0x3702
        C_AND            R3, R4   # 0x3708
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x370a
        MOV_P            R2, 2, R5, R0, R0   # 0x370e
        SETP_EQ_NP       P2, R0, R1, R5   # 0x3712
        MOV_P            R2, 2, R5, R0, R0   # 0x3716
        OR               R6, R2, R3, R0   # 0x371a
        SEL              R2, 1, R10, R6, R0   # 0x371e
        MOV_P            R6, 2, R2, R0, R0   # 0x3722
        OR               R2, R1, R0, R0   # 0x3726
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x372a
        ST_PRED_LOCAL    2, 224   # 0x372e
        SETP_LT_U_NP     P2, R0, R5, R0   # 0x3732
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x3736
        MOV_P            R6, 1, R10, R0, R0   # 0x373a
        MOV_P            R6, 2, R10, R0, R0   # 0x373e
        LD_PRED_LOCAL    2, 224   # 0x3742
        MOV_P            R6, 1, R10, R0, R0   # 0x3746
        MOVI             R12, 0   # 0x374a
        LD_LOCAL         R2, 80   # 0x374e
        LD_LOCAL         R7, 100   # 0x3752
        LD_LOCAL         R8, 104   # 0x3756
        BRA              L3a48   # 0x375a
L375e:  MOVI48           R0, 953267991   # 0x375e
        FFMA_F0          R1, R3, R0, R8   # 0x3764
        ST_LOCAL         R1, 24   # 0x3768
        LD_LOCAL         R1, 56   # 0x376c
        FFMA_ACC_F0      R1, R7, R0   # 0x3770
        ST_LOCAL         R1, 28   # 0x3772
        LD_LOCAL         R1, 52   # 0x3776
        LD_LOCAL         R2, 36   # 0x377a
        FFMA_F0          R0, R2, R0, R1   # 0x377e
        ST_LOCAL         R0, 32   # 0x3782
        MOVI             R9, 4   # 0x3786
        LD_LOCAL         R3, 128   # 0x378a
        LD_LOCAL         R4, 132   # 0x378e
        LD_LOCAL         R5, 136   # 0x3792
        MOVI48           R14, 8388608   # 0x3796
        LD_LOCAL         R1, 44   # 0x379c
        LD_LOCAL         R11, 72   # 0x37a0
        MOVI48           R10, 2147483647   # 0x37a4
        LD_LOCAL         R2, 80   # 0x37aa
        LD_LOCAL         R7, 100   # 0x37ae
        LD_LOCAL         R8, 104   # 0x37b2
        BRA              L3a96   # 0x37b6
L37ba:  MOVI48           R1, 3100751639   # 0x37ba
        LD_LOCAL         R5, 48   # 0x37c0
        LD_LOCAL         R7, 64   # 0x37c4
        FFMA_ACC_F0      R5, R7, R1   # 0x37c8
        ST_LOCAL         R5, 24   # 0x37ca
        LD_LOCAL         R5, 56   # 0x37ce
        LD_LOCAL         R7, 60   # 0x37d2
        FFMA_ACC_F0      R5, R7, R1   # 0x37d6
        ST_LOCAL         R5, 28   # 0x37d8
        LD_LOCAL         R5, 52   # 0x37dc
        LD_LOCAL         R7, 36   # 0x37e0
        FFMA_F0          R1, R7, R1, R5   # 0x37e4
        ST_LOCAL         R1, 32   # 0x37e8
        FSUB             R0, R9, R6, R0   # 0x37ec
        ST_LOCAL         R0, 16   # 0x37f0
        FABS_F0          R6, R0, R0, R0   # 0x37f4
        MOVI48           R5, 1266679808   # 0x37f8
        C_FMUL           R6, R5   # 0x37fe
        AND              R1, R0, R10, R0   # 0x3800
        MOVI48           R0, 8388608   # 0x3804
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x380a
        MOVI48           R2, 8388608   # 0x380e
        ST_PRED_LOCAL    2, 224   # 0x3814
        SEL              R8, 1, R6, R1, R0   # 0x3818
        MOVI48           R0, 8388607   # 0x381c
        AND              R6, R8, R0, R0   # 0x3822
        OR               R11, R6, R9, R0   # 0x3826
        RCP_F32          R6, R11, R0, R0   # 0x382a
        FNEG_F0          R7, R11, R0, R0   # 0x382e
        MOVI48           R13, 1065353216   # 0x3832
        FFMA_F0          R9, R7, R6, R13   # 0x3838
        FFMA_F0          R9, R6, R9, R6   # 0x383c
        FSUB             R6, R13, R3, R0   # 0x3840
        MOVI48           R14, 8388607   # 0x3844
        MOVI48           R0, 2147483647   # 0x384a
        FABS_F0          R10, R6, R0, R0   # 0x3850
        C_FMUL           R10, R5   # 0x3854
        FFMA_F0          R3, R7, R9, R13   # 0x3856
        FFMA_F0          R12, R9, R3, R9   # 0x385a
        AND              R3, R6, R0, R0   # 0x385e
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3862
        ST_PRED_LOCAL    2, 228   # 0x3866
        SEL              R10, 1, R10, R3, R0   # 0x386a
        AND              R9, R10, R14, R0   # 0x386e
        C_OR             R9, R13   # 0x3872
        MOVI48           R0, 1056964608   # 0x3874
        FMUL             R13, R9, R12, R0   # 0x387a
        FFMA_F0          R14, R7, R13, R9   # 0x387e
        FFMA_F0          R12, R14, R12, R13   # 0x3882
        ADDI             R13, R12, -1   # 0x3886
        FSUB             R14, R12, R13, R0   # 0x388a
        C_FMUL           R14, R0   # 0x388e
        MOVI48           R2, 1056964608   # 0x3890
        FFMA_F0          R0, R7, R12, R9   # 0x3896
        FFMA_F0          R11, R11, R14, R0   # 0x389a
        ANDI             R14, R12, 1   # 0x389e
        SETP_NE_NPI      P1, R0, R14, 0   # 0x38a2
        SEL              R14, 1, R13, R12, R0   # 0x38a6
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x38aa
        SEL              R5, 2, R14, R12, R0   # 0x38ae
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x38b2
        MOV_P            R5, 2, R13, R0, R0   # 0x38b6
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x38ba
        SEL              R5, 2, R5, R12, R0   # 0x38be
        ADDI             R11, R12, 1   # 0x38c2
        FSUB             R12, R11, R12, R0   # 0x38c6
        C_FMUL           R12, R2   # 0x38ca
        SEL              R13, 1, R11, R5, R0   # 0x38cc
        FFMA_F0          R12, R7, R12, R0   # 0x38d0
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x38d4
        SEL              R13, 1, R13, R5, R0   # 0x38d8
        MOVI             R14, 0   # 0x38dc
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x38e0
        MOV_P            R13, 1, R11, R0, R0   # 0x38e4
        SETP_LT_F_NP     P1, R0, R14, R0   # 0x38e8
        MOV_P            R5, 1, R13, R0, R0   # 0x38ec
        SHRI             R0, R8, 23   # 0x38f0
        MOVI             R11, 24   # 0x38f4
        LD_PRED_LOCAL    2, 224   # 0x38f8
        SEL              R8, 1, R11, R14, R0   # 0x38fc
        SUB              R0, R8, R0, R0   # 0x3900
        SHRI             R8, R10, 23   # 0x3904
        LD_PRED_LOCAL    2, 228   # 0x3908
        SEL              R10, 1, R11, R14, R0   # 0x390c
        C_SUB            R8, R10   # 0x3910
        C_ADD            R0, R8   # 0x3912
        SHRI             R8, R5, 23   # 0x3914
        C_ADD            R0, R8   # 0x3918
        MOVI             R12, 1   # 0x391a
        SUB              R8, R12, R0, R0   # 0x391e
        SETP_LT_NP       P1, R0, R11, R8   # 0x3922
        ST_PRED_LOCAL    2, 224   # 0x3926
        MOV_P            R8, 1, R11, R0, R0   # 0x392a
        FFMA_ACC_F0      R9, R7, R5   # 0x392e
        MOVI48           R7, 8388607   # 0x3930
        C_AND            R5, R7   # 0x3936
        ADDI             R7, R8, -1   # 0x3938
        SHL              R7, R12, R7, R0   # 0x393c
        SHL              R10, R12, R8, R0   # 0x3940
        ADDI             R10, R10, -1   # 0x3944
        MOVI48           R2, 8388608   # 0x3948
        OR               R11, R5, R2, R0   # 0x394e
        C_AND            R10, R11   # 0x3952
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x3954
        ST_PRED_LOCAL    2, 228   # 0x3958
        SETP_EQ_NP       P1, R0, R10, R7   # 0x395c
        ST_PRED_LOCAL    2, 232   # 0x3960
        MOVI48           R10, 2147483647   # 0x3964
        SHR              R7, R11, R8, R0   # 0x396a
        ANDI             R8, R7, 1   # 0x396e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x3972
        ST_PRED_LOCAL    2, 236   # 0x3976
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x397a
        ST_PRED_LOCAL    2, 240   # 0x397e
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x3982
        LD_PRED_LOCAL    4, 232   # 0x3986
        PAND             P1, 1, 2   # 0x398a
        LD_PRED_LOCAL    4, 236   # 0x398c
        POR              P1, 2, 1   # 0x3990
        LD_PRED_LOCAL    4, 228   # 0x3992
        PAND             P1, 2, 1   # 0x3996
        ADDI             R0, R0, -127   # 0x3998
        SHLI             R8, R0, 23   # 0x399c
        C_OR             R5, R8   # 0x39a0
        LD_PRED_LOCAL    4, 224   # 0x39a2
        POR              P1, 2, 1   # 0x39a6
        MOVI48           R2, 1065353216   # 0x39a8
        C_ADD            R5, R2   # 0x39ae
        ADDI_P           R7, 1, R7, 1   # 0x39b0
        LD_PRED_LOCAL    2, 224   # 0x39b4
        MOV_P            R7, 1, R14, R0, R0   # 0x39b8
        MOVI48           R2, 4294967169   # 0x39bc
        SETP_LT_NP       P1, R0, R2, R0   # 0x39c2
        MOV_P            R7, 1, R5, R0, R0   # 0x39c6
        MOVI             R2, 127   # 0x39ca
        SETP_LT_NP       P1, R0, R2, R0   # 0x39ce
        MOVI48           R8, 2139095040   # 0x39d2
        MOV_P            R7, 1, R8, R0, R0   # 0x39d8
        SETP_EQ_NP       P1, R0, R1, R8   # 0x39dc
        MOV_P            R7, 1, R14, R0, R0   # 0x39e0
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x39e4
        MOV_P            R7, 2, R14, R0, R0   # 0x39e8
        LD_LOCAL         R0, 16   # 0x39ec
        C_XOR            R0, R6   # 0x39f0
        MOVI48           R2, 2147483648   # 0x39f2
        C_AND            R0, R2   # 0x39f8
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x39fa
        MOV_P            R7, 2, R8, R0, R0   # 0x39fe
        SETP_EQ_NP       P2, R0, R3, R8   # 0x3a02
        MOV_P            R7, 2, R8, R0, R0   # 0x3a06
        OR               R6, R7, R0, R0   # 0x3a0a
        SEL              R0, 1, R10, R6, R0   # 0x3a0e
        MOV_P            R6, 2, R0, R0, R0   # 0x3a12
        OR               R0, R3, R1, R0   # 0x3a16
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x3a1a
        ST_PRED_LOCAL    2, 224   # 0x3a1e
        SETP_LT_U_NP     P2, R0, R8, R1   # 0x3a22
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x3a26
        MOV_P            R6, 1, R10, R0, R0   # 0x3a2a
        MOV_P            R6, 2, R10, R0, R0   # 0x3a2e
        LD_PRED_LOCAL    2, 224   # 0x3a32
        MOV_P            R6, 1, R10, R0, R0   # 0x3a36
        LD_LOCAL         R8, 40   # 0x3a3a
        LD_LOCAL         R7, 20   # 0x3a3e
        C_MOV            R2, R4   # 0x3a42
        MOVI             R12, 0   # 0x3a44
L3a48:  LD_LOCAL         R0, 160   # 0x3a48
        C_FMUL           R0, R6   # 0x3a4c
        ST_LOCAL         R0, 160   # 0x3a4e
        LD_LOCAL         R0, 156   # 0x3a52
        C_FMUL           R0, R6   # 0x3a56
        ST_LOCAL         R0, 156   # 0x3a58
        LD_LOCAL         R0, 152   # 0x3a5c
        C_FMUL           R0, R6   # 0x3a60
        ST_LOCAL         R0, 152   # 0x3a62
        MOVI             R9, 0   # 0x3a66
        MOVI48           R13, 1266679808   # 0x3a6a
        MOVI48           R14, 8388608   # 0x3a70
        LD_LOCAL         R3, 128   # 0x3a76
        LD_LOCAL         R4, 132   # 0x3a7a
        LD_LOCAL         R5, 136   # 0x3a7e
        LD_LOCAL         R0, 92   # 0x3a82
        LD_LOCAL         R0, 96   # 0x3a86
        LD_LOCAL         R0, 88   # 0x3a8a
        LD_LOCAL         R1, 44   # 0x3a8e
        LD_LOCAL         R11, 72   # 0x3a92
L3a96:  LD_LOCAL         R0, 76   # 0x3a96
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3a9a
        BRA_PRED         1, L3aa6   # 0x3a9e
        MOVI             R9, 0   # 0x3aa2
L3aa6:  ST_LOCAL         R8, 16   # 0x3aa6
        ST_LOCAL         R7, 40   # 0x3aaa
        C_MOV            R7, R2   # 0x3aae
L3ab0:  LD_LOCAL         R0, 12   # 0x3ab0
        LD_LOCAL         R8, 96   # 0x3ab4
        LD_LOCAL         R2, 92   # 0x3ab8
L3abc:  LD_LOCAL         R6, 88   # 0x3abc
        ST_LOCAL         R6, 88   # 0x3ac0
        ST_LOCAL         R8, 96   # 0x3ac4
        ST_LOCAL         R2, 92   # 0x3ac8
        C_FADD           R5, R11   # 0x3acc
        C_FADD           R4, R0   # 0x3ace
        C_FADD           R3, R1   # 0x3ad0
        ORI              R0, R9, 4   # 0x3ad2
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x3ad6
        BRA_PRED         5, L3af0   # 0x3ada
        LD_LOCAL         R0, 120   # 0x3ade
        C_ADDI           R0, 1   # 0x3ae2
        ST_LOCAL         R0, 120   # 0x3ae4
        SETP_NE_NPI      P1, R0, R0, 8   # 0x3ae8
        BRA_PRED         1, L092e   # 0x3aec
L3af0:  MOVI             R0, 2   # 0x3af0
        LD_GLOBAL        R0, R0, 36   # 0x3af4
        MOVI             R1, 12   # 0x3af8
        LD_LOCAL         R2, 180   # 0x3afc
        MAD_ACC          R0, R2, R1   # 0x3b00
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3b02
        C_FADD           R5, R1   # 0x3b06
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x3b08
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3b0c
        C_FADD           R4, R1   # 0x3b10
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x3b12
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3b16
        C_FADD           R3, R1   # 0x3b1a
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x3b1c
        LD_LOCAL         R7, 176   # 0x3b20
        LD_LOCAL         R0, 200   # 0x3b24
        C_ADD            R7, R0   # 0x3b28
        LD_LOCAL         R0, 192   # 0x3b2a
        SETP_LT_NP       P1, R0, R7, R0   # 0x3b2e
        LD_LOCAL         R4, 188   # 0x3b32
        MOVI             R8, 1   # 0x3b36
        BRA_PRED         1, L00f0   # 0x3b3a
L3b3e:  LD_LOCAL         R0, 220   # 0x3b3e
        SETP_LT_NPI      P1, R0, R0, 2   # 0x3b42
        BRA_PRED         1, L764a   # 0x3b46
        LD_LOCAL         R2, 224   # 0x3b4a
        SRAI             R0, R2, 5   # 0x3b4e
        ST_LOCAL         R0, 216   # 0x3b52
        LD_LOCAL         R0, 196   # 0x3b56
        C_SRAI           R0, 5   # 0x3b5a
        ST_LOCAL         R0, 196   # 0x3b5c
        LD_LOCAL         R1, 212   # 0x3b60
        SRAI             R0, R1, 31   # 0x3b64
        SHRI             R0, R0, 30   # 0x3b68
        C_ADD            R0, R1   # 0x3b6c
        CVT_F32_S32      R1, R1, R0, R0   # 0x3b6e
        ST_LOCAL         R1, 168   # 0x3b72
        SRAI             R1, R4, 31   # 0x3b76
        SHRI             R1, R1, 29   # 0x3b7a
        ADD              R3, R4, R1, R0   # 0x3b7e
        CVT_F32_S32      R1, R4, R0, R0   # 0x3b82
        ST_LOCAL         R1, 172   # 0x3b86
        ANDI             R1, R2, 7   # 0x3b8a
        ST_LOCAL         R1, 204   # 0x3b8e
        SHRI             R1, R2, 3   # 0x3b92
        C_ANDI           R1, 3   # 0x3b96
        ST_LOCAL         R1, 208   # 0x3b98
        C_SRAI           R3, 3   # 0x3b9c
        C_SRAI           R0, 2   # 0x3b9e
        ST_LOCAL         R3, 200   # 0x3ba0
        C_MUL_LO         R0, R3   # 0x3ba4
        ST_LOCAL         R0, 184   # 0x3ba6
        MOVI48           R13, 1266679808   # 0x3baa
        MOVI48           R11, 2147483647   # 0x3bb0
        MOVI48           R14, 8388607   # 0x3bb6
        MOVI48           R8, 1065353216   # 0x3bbc
        MOVI48           R10, 864026624   # 0x3bc2
        MOVI             R0, 1   # 0x3bc8
        ST_LOCAL         R0, 212   # 0x3bcc
        LD_LOCAL         R2, 84   # 0x3bd0
L3bd4:  ST_LOCAL         R2, 84   # 0x3bd4
        LD_LOCAL         R0, 216   # 0x3bd8
        LD_LOCAL         R1, 184   # 0x3bdc
        SETP_LE_NP       P1, R0, R1, R0   # 0x3be0
        MOVI             R0, 0   # 0x3be4
        ST_LOCAL         R0, 44   # 0x3be8
        BRA_PRED         1, L7626   # 0x3bec
        MOVI             R0, 6271   # 0x3bf0
        LD_LOCAL         R1, 212   # 0x3bf4
        C_MUL_LO         R0, R1   # 0x3bf8
        C_ADDI           R0, 1   # 0x3bfa
        ST_LOCAL         R0, 192   # 0x3bfc
        LD_LOCAL         R7, 216   # 0x3c00
        MOVI             R0, 0   # 0x3c04
        ST_LOCAL         R0, 44   # 0x3c08
L3c0c:  LD_LOCAL         R5, 200   # 0x3c0c
        SRAI             R0, R5, 31   # 0x3c10
        XOR              R1, R5, R0, R0   # 0x3c14
        SUB              R0, R1, R0, R0   # 0x3c18
        SRAI             R1, R7, 31   # 0x3c1c
        XOR              R2, R7, R1, R0   # 0x3c20
        C_SUB            R2, R1   # 0x3c24
        RCP_U32          R1, R0, R0, R0   # 0x3c26
        MUL_LO           R3, R1, R0, R0   # 0x3c2a
        C_NEG            R3, R3   # 0x3c2e
        MUL_HI_U         R3, R1, R3, R0   # 0x3c30
        C_ADD            R1, R3   # 0x3c34
        MUL_HI_U         R1, R2, R1, R0   # 0x3c36
        MUL_LO           R3, R1, R0, R0   # 0x3c3a
        C_SUB            R2, R3   # 0x3c3e
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x3c40
        ADDI             R3, R1, 1   # 0x3c44
        MOV_P            R1, 1, R3, R0, R0   # 0x3c48
        SUB              R3, R2, R0, R0   # 0x3c4c
        MOV_P            R2, 1, R3, R0, R0   # 0x3c50
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x3c54
        ADDI             R0, R1, 1   # 0x3c58
        MOV_P            R1, 1, R0, R0, R0   # 0x3c5c
        XOR              R0, R7, R5, R0   # 0x3c60
        SETP_LT_NPI      P1, R0, R0, 0   # 0x3c64
        C_NEG            R0, R1   # 0x3c68
        MOV_P            R1, 1, R0, R0, R0   # 0x3c6a
        LD_LOCAL         R2, 168   # 0x3c6e
        FABS_F0          R0, R2, R0, R0   # 0x3c72
        C_FMUL           R0, R13   # 0x3c76
        AND              R3, R2, R11, R0   # 0x3c78
        ST_LOCAL         R3, 12   # 0x3c7c
        MOVI48           R2, 8388608   # 0x3c80
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x3c86
        ST_PRED_LOCAL    2, 224   # 0x3c8a
        SEL              R0, 1, R0, R3, R0   # 0x3c8e
        ST_LOCAL         R0, 32   # 0x3c92
        C_AND            R0, R14   # 0x3c96
        OR               R14, R0, R8, R0   # 0x3c98
        RCP_F32          R0, R14, R0, R0   # 0x3c9c
        FNEG_F0          R6, R14, R0, R0   # 0x3ca0
        MOVI48           R3, 1065353216   # 0x3ca4
        FFMA_F0          R2, R6, R0, R3   # 0x3caa
        FFMA_ACC_F0      R0, R0, R2   # 0x3cae
        FFMA_F0          R2, R6, R0, R3   # 0x3cb0
        FFMA_ACC_F0      R0, R0, R2   # 0x3cb4
        SHLI             R2, R1, 2   # 0x3cb6
        LD_LOCAL         R3, 208   # 0x3cba
        C_OR             R2, R3   # 0x3cbe
        C_MUL_LO         R1, R5   # 0x3cc0
        ST_LOCAL         R7, 176   # 0x3cc2
        SUB              R1, R7, R1, R0   # 0x3cc6
        C_SHLI           R1, 3   # 0x3cca
        LD_LOCAL         R3, 204   # 0x3ccc
        C_OR             R3, R1   # 0x3cd0
        MADLO            R5, R2, R4, R3   # 0x3cd2
        MOVI             R1, 9781   # 0x3cd6
        LD_LOCAL         R4, 192   # 0x3cda
        ST_LOCAL         R5, 180   # 0x3cde
        MADLO            R1, R5, R1, R4   # 0x3ce2
        SHRI             R4, R1, 16   # 0x3ce6
        C_XOR            R1, R4   # 0x3cea
        XORI             R1, R1, 61   # 0x3cec
        MULI             R1, R1, 9   # 0x3cf0
        SHRI             R4, R1, 4   # 0x3cf4
        C_XOR            R1, R4   # 0x3cf8
        MOVI48           R4, 668265261   # 0x3cfa
        C_MUL_LO         R1, R4   # 0x3d00
        SHRI             R4, R1, 15   # 0x3d02
        C_XOR            R1, R4   # 0x3d06
        MOVI             R5, 1   # 0x3d08
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x3d0c
        SEL              R1, 1, R1, R5, R0   # 0x3d10
        SHLI             R4, R1, 13   # 0x3d14
        C_XOR            R1, R4   # 0x3d18
        SHRI             R4, R1, 17   # 0x3d1a
        C_XOR            R1, R4   # 0x3d1e
        SHLI             R4, R1, 5   # 0x3d20
        XOR              R9, R4, R1, R0   # 0x3d24
        SHLI             R1, R9, 13   # 0x3d28
        C_XOR            R1, R9   # 0x3d2c
        SHRI             R4, R1, 17   # 0x3d2e
        C_XOR            R1, R4   # 0x3d32
        SHLI             R4, R1, 5   # 0x3d34
        C_XOR            R4, R1   # 0x3d38
        CVT_F32_S32      R1, R2, R0, R0   # 0x3d3a
        ST_LOCAL         R4, 164   # 0x3d3e
        SHRI             R2, R4, 8   # 0x3d42
        CVT_F32_U32      R7, R2, R0, R0   # 0x3d46
        C_FMUL           R7, R10   # 0x3d4a
        C_FADD           R7, R1   # 0x3d4c
        FABS_F0          R1, R7, R0, R0   # 0x3d4e
        C_FMUL           R1, R13   # 0x3d52
        AND              R5, R7, R11, R0   # 0x3d54
        ST_LOCAL         R5, 20   # 0x3d58
        MOVI48           R4, 8388608   # 0x3d5c
        SETP_LT_U_NP     P1, R0, R5, R4   # 0x3d62
        ST_PRED_LOCAL    2, 236   # 0x3d66
        SEL              R2, 1, R1, R5, R0   # 0x3d6a
        ST_LOCAL         R2, 48   # 0x3d6e
        MOVI48           R1, 8388607   # 0x3d72
        C_AND            R1, R2   # 0x3d78
        OR               R12, R1, R8, R0   # 0x3d7a
        FMUL             R1, R12, R0, R0   # 0x3d7e
        FFMA_F0          R2, R6, R1, R12   # 0x3d82
        FFMA_F0          R5, R2, R0, R1   # 0x3d86
        LD_LOCAL         R1, 172   # 0x3d8a
        FABS_F0          R0, R1, R0, R0   # 0x3d8e
        C_FMUL           R0, R13   # 0x3d92
        C_AND            R1, R11   # 0x3d94
        ST_LOCAL         R1, 16   # 0x3d96
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x3d9a
        ST_PRED_LOCAL    2, 228   # 0x3d9e
        SEL              R1, 1, R0, R1, R0   # 0x3da2
        ST_LOCAL         R1, 36   # 0x3da6
        MOVI48           R0, 8388607   # 0x3daa
        C_AND            R0, R1   # 0x3db0
        OR               R2, R0, R8, R0   # 0x3db2
        RCP_F32          R0, R2, R0, R0   # 0x3db6
        FNEG_F0          R8, R2, R0, R0   # 0x3dba
        MOVI48           R1, 1065353216   # 0x3dbe
        FFMA_F0          R4, R8, R0, R1   # 0x3dc4
        FFMA_ACC_F0      R0, R0, R4   # 0x3dc8
        FFMA_F0          R4, R8, R0, R1   # 0x3dca
        FFMA_ACC_F0      R0, R0, R4   # 0x3dce
        C_SHRI           R9, 8   # 0x3dd0
        CVT_F32_U32      R4, R9, R0, R0   # 0x3dd2
        C_FMUL           R4, R10   # 0x3dd6
        CVT_F32_S32      R1, R3, R0, R0   # 0x3dd8
        C_FADD           R1, R4   # 0x3ddc
        ST_LOCAL         R1, 28   # 0x3dde
        FABS_F0          R3, R1, R0, R0   # 0x3de2
        C_FMUL           R3, R13   # 0x3de6
        C_AND            R1, R11   # 0x3de8
        ST_LOCAL         R1, 24   # 0x3dea
        MOVI48           R4, 8388608   # 0x3dee
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x3df4
        ST_PRED_LOCAL    2, 232   # 0x3df8
        SEL              R3, 1, R3, R1, R0   # 0x3dfc
        ST_LOCAL         R3, 40   # 0x3e00
        MOVI48           R1, 8388607   # 0x3e04
        C_AND            R3, R1   # 0x3e0a
        MOVI48           R1, 1065353216   # 0x3e0c
        OR               R10, R3, R1, R0   # 0x3e12
        FMUL             R3, R10, R0, R0   # 0x3e16
        FFMA_F0          R4, R8, R3, R10   # 0x3e1a
        FFMA_F0          R0, R4, R0, R3   # 0x3e1e
        ADDI             R3, R5, -1   # 0x3e22
        FSUB             R1, R5, R3, R0   # 0x3e26
        MOVI48           R9, 1056964608   # 0x3e2a
        C_FMUL           R1, R9   # 0x3e30
        FFMA_F0          R4, R6, R5, R12   # 0x3e32
        FFMA_F0          R1, R14, R1, R4   # 0x3e36
        ANDI             R14, R5, 1   # 0x3e3a
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3e3e
        ST_PRED_LOCAL    2, 240   # 0x3e42
        SEL              R14, 1, R3, R5, R0   # 0x3e46
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x3e4a
        SEL              R13, 1, R14, R5, R0   # 0x3e4e
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x3e52
        MOV_P            R13, 1, R3, R0, R0   # 0x3e56
        ADDI             R1, R0, -1   # 0x3e5a
        FSUB             R14, R0, R1, R0   # 0x3e5e
        C_FMUL           R14, R9   # 0x3e62
        FFMA_F0          R3, R8, R0, R10   # 0x3e64
        FFMA_F0          R2, R2, R14, R3   # 0x3e68
        ANDI             R14, R0, 1   # 0x3e6c
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3e70
        SEL              R14, 1, R1, R0, R0   # 0x3e74
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3e78
        SEL              R11, 2, R14, R0, R0   # 0x3e7c
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x3e80
        MOV_P            R11, 2, R1, R0, R0   # 0x3e84
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x3e88
        SEL              R2, 2, R13, R5, R0   # 0x3e8c
        ADDI             R1, R5, 1   # 0x3e90
        FSUB             R5, R1, R5, R0   # 0x3e94
        LD_PRED_LOCAL    4, 236   # 0x3e98
        SEL              R13, 2, R1, R2, R0   # 0x3e9c
        C_FMUL           R5, R9   # 0x3ea0
        FFMA_F0          R5, R6, R5, R4   # 0x3ea2
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x3ea6
        SEL              R13, 2, R13, R2, R0   # 0x3eaa
        MOVI             R14, 0   # 0x3eae
        SETP_LT_F_NP     P2, R0, R14, R5   # 0x3eb2
        MOV_P            R13, 2, R1, R0, R0   # 0x3eb6
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x3eba
        SEL              R14, 2, R11, R0, R0   # 0x3ebe
        ADDI             R1, R0, 1   # 0x3ec2
        FSUB             R0, R1, R0, R0   # 0x3ec6
        SEL              R5, 1, R1, R14, R0   # 0x3eca
        C_FMUL           R0, R9   # 0x3ece
        FFMA_F0          R0, R8, R0, R3   # 0x3ed0
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x3ed4
        SEL              R5, 1, R5, R14, R0   # 0x3ed8
        MOVI             R11, 0   # 0x3edc
        SETP_LT_F_NP     P1, R0, R11, R0   # 0x3ee0
        MOV_P            R5, 1, R1, R0, R0   # 0x3ee4
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x3ee8
        MOV_P            R2, 1, R13, R0, R0   # 0x3eec
        MOVI48           R13, 1266679808   # 0x3ef0
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x3ef6
        MOV_P            R14, 1, R5, R0, R0   # 0x3efa
        LD_LOCAL         R0, 32   # 0x3efe
        SHRI             R0, R0, 23   # 0x3f02
        MOVI             R5, 24   # 0x3f06
        LD_PRED_LOCAL    2, 224   # 0x3f0a
        SEL              R1, 1, R5, R11, R0   # 0x3f0e
        SUB              R0, R1, R0, R0   # 0x3f12
        LD_LOCAL         R1, 48   # 0x3f16
        SHRI             R1, R1, 23   # 0x3f1a
        LD_PRED_LOCAL    2, 236   # 0x3f1e
        SEL              R3, 1, R5, R11, R0   # 0x3f22
        MOVI             R9, 0   # 0x3f26
        C_SUB            R1, R3   # 0x3f2a
        C_ADD            R0, R1   # 0x3f2c
        SHRI             R1, R2, 23   # 0x3f2e
        C_ADD            R0, R1   # 0x3f32
        FFMA_F0          R1, R6, R2, R12   # 0x3f34
        MOVI             R6, 1   # 0x3f38
        SUB              R3, R6, R0, R0   # 0x3f3c
        SETP_LT_NP       P1, R0, R5, R3   # 0x3f40
        ST_PRED_LOCAL    2, 224   # 0x3f44
        MOV_P            R3, 1, R5, R0, R0   # 0x3f48
        ADDI             R4, R3, -1   # 0x3f4c
        SHL              R4, R6, R4, R0   # 0x3f50
        SHL              R5, R6, R3, R0   # 0x3f54
        ADDI             R5, R5, -1   # 0x3f58
        MOVI48           R6, 8388607   # 0x3f5c
        C_AND            R2, R6   # 0x3f62
        MOVI48           R6, 8388608   # 0x3f64
        C_OR             R6, R2   # 0x3f6a
        C_AND            R5, R6   # 0x3f6c
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x3f6e
        ST_PRED_LOCAL    2, 236   # 0x3f72
        MOVI48           R11, 2147483647   # 0x3f76
        SETP_EQ_NP       P1, R0, R5, R4   # 0x3f7c
        ST_PRED_LOCAL    2, 240   # 0x3f80
        C_SHR            R6, R3   # 0x3f84
        ANDI             R3, R6, 1   # 0x3f86
        SETP_NE_NPI      P1, R0, R3, 0   # 0x3f8a
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x3f8e
        PAND             P1, 2, 1   # 0x3f92
        SETP_LT_F_NP     P2, R0, R9, R1   # 0x3f94
        POR              P1, 2, 1   # 0x3f98
        LD_PRED_LOCAL    4, 236   # 0x3f9a
        PAND             P1, 2, 1   # 0x3f9e
        ADDI             R12, R0, -127   # 0x3fa0
        SHLI             R0, R12, 23   # 0x3fa4
        C_OR             R0, R2   # 0x3fa8
        LD_PRED_LOCAL    4, 232   # 0x3faa
        POR              P1, 2, 1   # 0x3fae
        ADDI_P           R6, 1, R6, 1   # 0x3fb0
        LD_PRED_LOCAL    2, 224   # 0x3fb4
        MOV_P            R6, 1, R9, R0, R0   # 0x3fb8
        MOVI48           R1, 1065353216   # 0x3fbc
        C_ADD            R0, R1   # 0x3fc2
        MOVI48           R1, 4294967169   # 0x3fc4
        SETP_LT_NP       P1, R0, R1, R12   # 0x3fca
        MOV_P            R6, 1, R0, R0, R0   # 0x3fce
        LD_LOCAL         R0, 36   # 0x3fd2
        SHRI             R0, R0, 23   # 0x3fd6
        MOVI             R4, 24   # 0x3fda
        LD_PRED_LOCAL    2, 228   # 0x3fde
        SEL              R1, 1, R4, R9, R0   # 0x3fe2
        SUB              R0, R1, R0, R0   # 0x3fe6
        LD_LOCAL         R1, 40   # 0x3fea
        SHRI             R1, R1, 23   # 0x3fee
        LD_PRED_LOCAL    2, 232   # 0x3ff2
        SEL              R2, 1, R4, R9, R0   # 0x3ff6
        C_SUB            R1, R2   # 0x3ffa
        C_ADD            R0, R1   # 0x3ffc
        SHRI             R1, R14, 23   # 0x3ffe
        C_ADD            R1, R0   # 0x4002
        FFMA_F0          R2, R8, R14, R10   # 0x4004
        MOVI             R5, 1   # 0x4008
        SUB              R0, R5, R1, R0   # 0x400c
        SETP_LT_NP       P1, R0, R4, R0   # 0x4010
        ST_PRED_LOCAL    2, 224   # 0x4014
        MOV_P            R0, 1, R4, R0, R0   # 0x4018
        ADDI             R3, R0, -1   # 0x401c
        SHL              R3, R5, R3, R0   # 0x4020
        SHL              R4, R5, R0, R0   # 0x4024
        ADDI             R4, R4, -1   # 0x4028
        MOVI48           R5, 8388607   # 0x402c
        C_AND            R5, R14   # 0x4032
        MOVI48           R14, 8388607   # 0x4034
        MOVI48           R8, 8388608   # 0x403a
        C_OR             R8, R5   # 0x4040
        C_AND            R4, R8   # 0x4042
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x4044
        ST_PRED_LOCAL    2, 228   # 0x4048
        SETP_EQ_NP       P1, R0, R4, R3   # 0x404c
        ST_PRED_LOCAL    2, 232   # 0x4050
        SHR              R0, R8, R0, R0   # 0x4054
        ANDI             R3, R0, 1   # 0x4058
        SETP_NE_NPI      P1, R0, R3, 0   # 0x405c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4060
        PAND             P1, 2, 1   # 0x4064
        SETP_LT_F_NP     P2, R0, R9, R2   # 0x4066
        POR              P1, 2, 1   # 0x406a
        LD_PRED_LOCAL    4, 228   # 0x406c
        PAND             P1, 2, 1   # 0x4070
        ADDI             R1, R1, -127   # 0x4072
        SHLI             R2, R1, 23   # 0x4076
        C_OR             R2, R5   # 0x407a
        LD_PRED_LOCAL    4, 224   # 0x407c
        POR              P1, 2, 1   # 0x4080
        ADDI_P           R0, 1, R0, 1   # 0x4082
        LD_PRED_LOCAL    2, 224   # 0x4086
        MOV_P            R0, 1, R9, R0, R0   # 0x408a
        MOVI48           R3, 1065353216   # 0x408e
        C_ADD            R2, R3   # 0x4094
        MOVI48           R3, 4294967169   # 0x4096
        SETP_LT_NP       P1, R0, R3, R1   # 0x409c
        MOV_P            R0, 1, R2, R0, R0   # 0x40a0
        LD_LOCAL         R2, 168   # 0x40a4
        C_XOR            R2, R7   # 0x40a8
        MOVI             R3, 127   # 0x40aa
        SETP_LT_NP       P1, R0, R3, R12   # 0x40ae
        MOVI             R7, 127   # 0x40b2
        MOVI48           R12, 2139095040   # 0x40b6
        MOV_P            R6, 1, R12, R0, R0   # 0x40bc
        LD_LOCAL         R5, 12   # 0x40c0
        SETP_EQ_NP       P1, R0, R5, R12   # 0x40c4
        MOV_P            R6, 1, R9, R0, R0   # 0x40c8
        LD_LOCAL         R4, 20   # 0x40cc
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x40d0
        MOV_P            R6, 2, R9, R0, R0   # 0x40d4
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x40d8
        MOV_P            R6, 2, R12, R0, R0   # 0x40dc
        MOVI48           R3, 2147483648   # 0x40e0
        C_AND            R2, R3   # 0x40e6
        MOVI48           R8, 2147483648   # 0x40e8
        SETP_EQ_NP       P2, R0, R4, R12   # 0x40ee
        C_MOV            R3, R4   # 0x40f2
        MOV_P            R6, 2, R12, R0, R0   # 0x40f4
        OR               R4, R6, R2, R0   # 0x40f8
        SEL              R2, 1, R11, R4, R0   # 0x40fc
        MOV_P            R4, 2, R2, R0, R0   # 0x4100
        LD_LOCAL         R2, 172   # 0x4104
        LD_LOCAL         R6, 28   # 0x4108
        C_XOR            R2, R6   # 0x410c
        SETP_LT_NP       P1, R0, R7, R1   # 0x410e
        MOV_P            R0, 1, R12, R0, R0   # 0x4112
        LD_LOCAL         R6, 16   # 0x4116
        SETP_EQ_NP       P1, R0, R6, R12   # 0x411a
        MOV_P            R0, 1, R9, R0, R0   # 0x411e
        LD_LOCAL         R7, 24   # 0x4122
        SETP_EQ_NPI      P2, R0, R7, 0   # 0x4126
        MOV_P            R0, 2, R9, R0, R0   # 0x412a
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x412e
        MOV_P            R0, 2, R12, R0, R0   # 0x4132
        AND              R1, R2, R8, R0   # 0x4136
        SETP_EQ_NP       P2, R0, R7, R12   # 0x413a
        MOV_P            R0, 2, R12, R0, R0   # 0x413e
        OR               R10, R0, R1, R0   # 0x4142
        SEL              R0, 1, R11, R10, R0   # 0x4146
        MOV_P            R10, 2, R0, R0, R0   # 0x414a
        OR               R0, R3, R5, R0   # 0x414e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x4152
        MOV_P            R4, 1, R11, R0, R0   # 0x4156
        OR               R0, R7, R6, R0   # 0x415a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x415e
        MOV_P            R10, 1, R11, R0, R0   # 0x4162
        SETP_LT_U_NP     P1, R0, R12, R5   # 0x4166
        MOV_P            R4, 1, R11, R0, R0   # 0x416a
        SETP_LT_U_NP     P1, R0, R12, R6   # 0x416e
        MOV_P            R10, 1, R11, R0, R0   # 0x4172
        SETP_LT_U_NP     P1, R0, R12, R3   # 0x4176
        MOV_P            R4, 1, R11, R0, R0   # 0x417a
        SETP_LT_U_NP     P1, R0, R12, R7   # 0x417e
        MOV_P            R10, 1, R11, R0, R0   # 0x4182
        C_FADD           R10, R10   # 0x4186
        MOVI48           R0, 3212836864   # 0x4188
        C_FADD           R10, R0   # 0x418e
        C_FADD           R4, R4   # 0x4190
        MOVI48           R2, 1065353216   # 0x4192
        FSUB             R1, R2, R4, R0   # 0x4198
        MOVI48           R0, 1056964608   # 0x419c
        C_FMUL           R1, R0   # 0x41a2
        ST_LOCAL         R1, 24   # 0x41a4
        C_FMUL           R10, R0   # 0x41a8
        MOVI48           R6, 1056964608   # 0x41aa
        FMUL             R0, R10, R10, R0   # 0x41b0
        FFMA_F0          R1, R1, R1, R0   # 0x41b4
        C_FADD           R1, R2   # 0x41b8
        FMUL             R0, R1, R13, R0   # 0x41ba
        MOVI48           R7, 8388608   # 0x41be
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x41c4
        SEL              R0, 1, R0, R1, R0   # 0x41c8
        MOVI             R2, 24   # 0x41cc
        SEL              R2, 1, R2, R9, R0   # 0x41d0
        SHRI             R3, R0, 23   # 0x41d4
        SUB              R2, R3, R2, R0   # 0x41d8
        C_AND            R0, R14   # 0x41dc
        ADDI             R2, R2, -127   # 0x41de
        ANDI             R3, R2, 1   # 0x41e2
        SHLI             R3, R3, 23   # 0x41e6
        C_OR             R0, R3   # 0x41ea
        MOVI48           R3, 1065353216   # 0x41ec
        C_ADD            R0, R3   # 0x41f2
        RSQRT_F32        R3, R0, R0, R0   # 0x41f4
        FMUL             R4, R0, R3, R0   # 0x41f8
        C_FMUL           R3, R6   # 0x41fc
        FNEG_F0          R5, R4, R0, R0   # 0x41fe
        FFMA_F0          R5, R5, R3, R6   # 0x4202
        MOVI48           R9, 1056964608   # 0x4206
        FFMA_ACC_F0      R4, R4, R5   # 0x420c
        FNEG_F0          R6, R4, R0, R0   # 0x420e
        FFMA_ACC_F0      R0, R6, R4   # 0x4212
        FFMA_ACC_F0      R3, R3, R5   # 0x4214
        FFMA_F0          R0, R0, R3, R4   # 0x4216
        ANDI             R2, R2, 1022   # 0x421a
        SHLI             R2, R2, 22   # 0x421e
        C_ADD            R0, R2   # 0x4222
        SETP_EQ_NP       P1, R0, R1, R12   # 0x4224
        MOV_P            R0, 1, R1, R0, R0   # 0x4228
        AND              R2, R1, R11, R0   # 0x422c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4230
        MOV_P            R0, 1, R1, R0, R0   # 0x4234
        SETP_LT_NPI      P1, R0, R1, 0   # 0x4238
        SEL              R1, 1, R11, R0, R0   # 0x423c
        SETP_NE_NPI      P1, R0, R2, 0   # 0x4240
        MOV_P            R0, 1, R1, R0, R0   # 0x4244
        SETP_LT_U_NP     P1, R0, R12, R2   # 0x4248
        MOV_P            R0, 1, R11, R0, R0   # 0x424c
        AND              R1, R0, R11, R0   # 0x4250
        FMUL             R2, R1, R13, R0   # 0x4254
        SETP_LT_U_NP     P1, R0, R1, R7   # 0x4258
        ST_PRED_LOCAL    2, 224   # 0x425c
        SEL              R3, 1, R2, R1, R0   # 0x4260
        AND              R2, R3, R14, R0   # 0x4264
        MOVI48           R4, 1065353216   # 0x4268
        C_OR             R4, R2   # 0x426e
        RCP_F32          R5, R4, R0, R0   # 0x4270
        FNEG_F0          R2, R4, R0, R0   # 0x4274
        MOVI48           R8, 1065353216   # 0x4278
        FFMA_F0          R6, R2, R5, R8   # 0x427e
        FFMA_ACC_F0      R5, R5, R6   # 0x4282
        FFMA_F0          R6, R2, R5, R8   # 0x4284
        FFMA_ACC_F0      R5, R5, R6   # 0x4288
        FFMA_F0          R6, R2, R5, R8   # 0x428a
        FFMA_ACC_F0      R5, R6, R5   # 0x428e
        ADDI             R6, R5, -1   # 0x4290
        FSUB             R7, R5, R6, R0   # 0x4294
        C_FMUL           R7, R9   # 0x4298
        FFMA_ACC_F0      R8, R2, R5   # 0x429a
        FFMA_F0          R4, R4, R7, R8   # 0x429c
        ANDI             R7, R5, 1   # 0x42a0
        SETP_NE_NPI      P2, R0, R7, 0   # 0x42a4
        SEL              R7, 2, R6, R5, R0   # 0x42a8
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x42ac
        SEL              R7, 1, R7, R5, R0   # 0x42b0
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x42b4
        MOV_P            R7, 1, R6, R0, R0   # 0x42b8
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x42bc
        SEL              R4, 1, R7, R5, R0   # 0x42c0
        ADDI             R6, R5, 1   # 0x42c4
        FSUB             R5, R6, R5, R0   # 0x42c8
        MOVI48           R7, 1056964608   # 0x42cc
        C_FMUL           R5, R7   # 0x42d2
        SEL              R7, 2, R6, R4, R0   # 0x42d4
        FFMA_F0          R5, R2, R5, R8   # 0x42d8
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x42dc
        SEL              R7, 1, R7, R4, R0   # 0x42e0
        MOVI             R9, 0   # 0x42e4
        SETP_LT_F_NP     P1, R0, R9, R5   # 0x42e8
        MOV_P            R7, 1, R6, R0, R0   # 0x42ec
        SETP_LT_F_NP     P1, R0, R9, R8   # 0x42f0
        MOV_P            R4, 1, R7, R0, R0   # 0x42f4
        SHRI             R3, R3, 23   # 0x42f8
        MOVI             R6, 24   # 0x42fc
        LD_PRED_LOCAL    2, 224   # 0x4300
        SEL              R5, 1, R6, R9, R0   # 0x4304
        SUB              R3, R5, R3, R0   # 0x4308
        SHRI             R5, R4, 23   # 0x430c
        C_ADD            R5, R3   # 0x4310
        MOVI48           R3, 4294967170   # 0x4312
        C_SUB            R3, R5   # 0x4318
        SETP_LT_NP       P1, R0, R6, R3   # 0x431a
        ST_PRED_LOCAL    2, 224   # 0x431e
        MOVI             R6, 24   # 0x4322
        MOV_P            R3, 1, R6, R0, R0   # 0x4326
        ADDI             R6, R3, -1   # 0x432a
        MOVI             R7, 1   # 0x432e
        SHL              R6, R7, R6, R0   # 0x4332
        C_SHL            R7, R3   # 0x4336
        AND              R8, R4, R14, R0   # 0x4338
        MOVI48           R9, 8388608   # 0x433c
        C_OR             R9, R8   # 0x4342
        SHR              R3, R9, R3, R0   # 0x4344
        ADDI             R7, R7, -1   # 0x4348
        C_AND            R7, R9   # 0x434c
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x434e
        ST_PRED_LOCAL    2, 228   # 0x4352
        SETP_EQ_NP       P1, R0, R7, R6   # 0x4356
        ST_PRED_LOCAL    2, 232   # 0x435a
        SHLI             R6, R5, 23   # 0x435e
        C_OR             R6, R8   # 0x4362
        MOVI48           R8, 1065353216   # 0x4364
        MOVI48           R7, 1065353216   # 0x436a
        ST_LOCAL         R7, 152   # 0x4370
        FFMA_F0          R2, R2, R4, R7   # 0x4374
        ANDI             R4, R3, 1   # 0x4378
        SETP_NE_NPI      P1, R0, R4, 0   # 0x437c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4380
        PAND             P1, 2, 1   # 0x4384
        MOVI             R4, 0   # 0x4386
        SETP_LT_F_NP     P2, R0, R4, R2   # 0x438a
        POR              P1, 2, 1   # 0x438e
        LD_PRED_LOCAL    4, 228   # 0x4390
        PAND             P1, 2, 1   # 0x4394
        ADD              R2, R6, R8, R0   # 0x4396
        LD_PRED_LOCAL    4, 224   # 0x439a
        POR              P1, 2, 1   # 0x439e
        ADDI_P           R3, 1, R3, 1   # 0x43a0
        LD_PRED_LOCAL    2, 224   # 0x43a4
        MOV_P            R3, 1, R4, R0, R0   # 0x43a8
        MOVI             R6, 0   # 0x43ac
        MOVI48           R4, 4294967169   # 0x43b0
        SETP_LT_NP       P1, R0, R4, R5   # 0x43b6
        MOV_P            R3, 1, R2, R0, R0   # 0x43ba
        MOVI             R2, 127   # 0x43be
        SETP_LT_NP       P1, R0, R2, R5   # 0x43c2
        MOV_P            R3, 1, R12, R0, R0   # 0x43c6
        SETP_EQ_NP       P1, R0, R1, R12   # 0x43ca
        MOV_P            R3, 1, R6, R0, R0   # 0x43ce
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x43d2
        MOV_P            R3, 1, R12, R0, R0   # 0x43d6
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x43da
        MOVI48           R1, 2147483648   # 0x43de
        C_AND            R0, R1   # 0x43e4
        C_OR             R0, R3   # 0x43e6
        MOV_P            R0, 1, R11, R0, R0   # 0x43e8
        MOVI48           R1, 1080452710   # 0x43ec
        ST_LOCAL         R1, 28   # 0x43f2
        C_MOV            R1, R10   # 0x43f6
        LD_LOCAL         R2, 24   # 0x43f8
        C_FMUL           R2, R0   # 0x43fc
        ST_LOCAL         R2, 24   # 0x43fe
        C_FMUL           R1, R0   # 0x4402
        FNEG_F0          R0, R0, R0, R0   # 0x4404
        ST_LOCAL         R0, 20   # 0x4408
        MOVI             R3, 0   # 0x440c
        MOVI             R4, 0   # 0x4410
        MOVI             R5, 0   # 0x4414
        MOVI             R0, 0   # 0x4418
        ST_LOCAL         R0, 32   # 0x441c
        ST_LOCAL         R0, 36   # 0x4420
        MOVI48           R0, 1065353216   # 0x4424
        ST_LOCAL         R0, 156   # 0x442a
        ST_LOCAL         R0, 160   # 0x442e
        MOVI             R0, 0   # 0x4432
        ST_LOCAL         R0, 116   # 0x4436
L443a:  ST_LOCAL         R1, 16   # 0x443a
        ST_LOCAL         R5, 132   # 0x443e
        ST_LOCAL         R4, 128   # 0x4442
        ST_LOCAL         R3, 124   # 0x4446
        LD_LOCAL         R0, 20   # 0x444a
        ST_LOCAL         R0, 20   # 0x444e
        FABS_F0          R2, R0, R0, R0   # 0x4452
        C_FMUL           R2, R13   # 0x4456
        AND              R3, R0, R11, R0   # 0x4458
        ST_LOCAL         R3, 104   # 0x445c
        MOVI48           R0, 8388608   # 0x4460
        SETP_LT_U_NP     P1, R0, R3, R0   # 0x4466
        ST_PRED_LOCAL    2, 228   # 0x446a
        ST_LOCAL         R2, 136   # 0x446e
        SEL              R0, 1, R2, R3, R0   # 0x4472
        ST_LOCAL         R0, 40   # 0x4476
        C_AND            R0, R14   # 0x447a
        C_OR             R0, R8   # 0x447c
        RCP_F32          R2, R0, R0, R0   # 0x447e
        FNEG_F0          R5, R0, R0, R0   # 0x4482
        FFMA_F0          R3, R5, R2, R8   # 0x4486
        FFMA_ACC_F0      R2, R2, R3   # 0x448a
        FFMA_F0          R3, R5, R2, R8   # 0x448c
        FFMA_ACC_F0      R2, R2, R3   # 0x4490
        FFMA_F0          R3, R5, R2, R8   # 0x4492
        FFMA_ACC_F0      R2, R3, R2   # 0x4496
        ADDI             R3, R2, -1   # 0x4498
        FSUB             R4, R2, R3, R0   # 0x449c
        MOVI48           R6, 1056964608   # 0x44a0
        C_FMUL           R4, R6   # 0x44a6
        MOVI48           R9, 1056964608   # 0x44a8
        FFMA_F0          R7, R5, R2, R8   # 0x44ae
        FFMA_F0          R0, R0, R4, R7   # 0x44b2
        ANDI             R4, R2, 1   # 0x44b6
        SETP_NE_NPI      P1, R0, R4, 0   # 0x44ba
        SEL              R4, 1, R3, R2, R0   # 0x44be
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x44c2
        SEL              R4, 2, R4, R2, R0   # 0x44c6
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x44ca
        MOV_P            R4, 2, R3, R0, R0   # 0x44ce
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x44d2
        SEL              R6, 2, R4, R2, R0   # 0x44d6
        ADDI             R0, R2, 1   # 0x44da
        FSUB             R2, R0, R2, R0   # 0x44de
        SEL              R3, 1, R0, R6, R0   # 0x44e2
        C_FMUL           R2, R9   # 0x44e6
        FFMA_F0          R2, R5, R2, R7   # 0x44e8
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x44ec
        SEL              R10, 1, R3, R6, R0   # 0x44f0
        MOVI             R3, 0   # 0x44f4
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x44f8
        MOV_P            R10, 1, R0, R0, R0   # 0x44fc
        FABS_F0          R2, R1, R0, R0   # 0x4500
        C_FMUL           R2, R13   # 0x4504
        C_AND            R1, R11   # 0x4506
        ST_LOCAL         R1, 108   # 0x4508
        MOVI48           R0, 8388608   # 0x450c
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x4512
        ST_PRED_LOCAL    2, 224   # 0x4516
        ST_LOCAL         R2, 144   # 0x451a
        SEL              R0, 1, R2, R1, R0   # 0x451e
        ST_LOCAL         R0, 12   # 0x4522
        C_AND            R0, R14   # 0x4526
        OR               R2, R0, R8, R0   # 0x4528
        RCP_F32          R3, R2, R0, R0   # 0x452c
        FNEG_F0          R4, R2, R0, R0   # 0x4530
        MOVI48           R0, 1065353216   # 0x4534
        FFMA_F0          R8, R4, R3, R0   # 0x453a
        FFMA_ACC_F0      R3, R3, R8   # 0x453e
        FFMA_F0          R8, R4, R3, R0   # 0x4540
        FFMA_ACC_F0      R3, R3, R8   # 0x4544
        FFMA_F0          R8, R4, R3, R0   # 0x4546
        FFMA_ACC_F0      R3, R8, R3   # 0x454a
        ADDI             R9, R3, -1   # 0x454c
        MOVI48           R0, 2147483647   # 0x4550
        FSUB             R11, R3, R9, R0   # 0x4556
        MOVI48           R1, 1056964608   # 0x455a
        C_FMUL           R11, R1   # 0x4560
        MOVI48           R1, 1065353216   # 0x4562
        FFMA_F0          R8, R4, R3, R1   # 0x4568
        ST_LOCAL         R4, 48   # 0x456c
        FFMA_F0          R2, R2, R11, R8   # 0x4570
        ANDI             R11, R3, 1   # 0x4574
        SETP_NE_NPI      P1, R0, R11, 0   # 0x4578
        ST_PRED_LOCAL    2, 236   # 0x457c
        SEL              R11, 1, R9, R3, R0   # 0x4580
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4584
        SEL              R12, 1, R11, R3, R0   # 0x4588
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x458c
        MOV_P            R12, 1, R9, R0, R0   # 0x4590
        LD_LOCAL         R2, 24   # 0x4594
        ST_LOCAL         R2, 24   # 0x4598
        FABS_F0          R1, R2, R0, R0   # 0x459c
        C_FMUL           R1, R13   # 0x45a0
        C_AND            R0, R2   # 0x45a2
        ST_LOCAL         R0, 92   # 0x45a4
        MOVI48           R2, 8388608   # 0x45a8
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x45ae
        ST_PRED_LOCAL    2, 232   # 0x45b2
        ST_LOCAL         R1, 140   # 0x45b6
        SEL              R0, 1, R1, R0, R0   # 0x45ba
        ST_LOCAL         R0, 52   # 0x45be
        AND              R9, R0, R14, R0   # 0x45c2
        MOVI48           R0, 1065353216   # 0x45c6
        OR               R14, R9, R0, R0   # 0x45cc
        RCP_F32          R11, R14, R0, R0   # 0x45d0
        FNEG_F0          R9, R14, R0, R0   # 0x45d4
        FFMA_F0          R13, R9, R11, R0   # 0x45d8
        FFMA_ACC_F0      R11, R11, R13   # 0x45dc
        FFMA_F0          R13, R9, R11, R0   # 0x45de
        FFMA_ACC_F0      R11, R11, R13   # 0x45e2
        FFMA_F0          R13, R9, R11, R0   # 0x45e4
        FFMA_F0          R13, R13, R11, R11   # 0x45e8
        ADDI             R1, R13, -1   # 0x45ec
        FSUB             R0, R13, R1, R0   # 0x45f0
        MOVI48           R2, 1056964608   # 0x45f4
        C_FMUL           R0, R2   # 0x45fa
        MOVI48           R2, 1065353216   # 0x45fc
        FFMA_F0          R11, R9, R13, R2   # 0x4602
        FFMA_F0          R0, R14, R0, R11   # 0x4606
        ANDI             R14, R13, 1   # 0x460a
        SETP_NE_NPI      P1, R0, R14, 0   # 0x460e
        SEL              R14, 1, R1, R13, R0   # 0x4612
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x4616
        SEL              R2, 2, R14, R13, R0   # 0x461a
        MOVI48           R14, 8388607   # 0x461e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x4624
        MOV_P            R2, 2, R1, R0, R0   # 0x4628
        MOVI             R0, 0   # 0x462c
        SETP_LT_F_NP     P2, R0, R0, R7   # 0x4630
        MOV_P            R6, 2, R10, R0, R0   # 0x4634
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x4638
        SEL              R7, 2, R12, R3, R0   # 0x463c
        ADDI             R0, R3, 1   # 0x4640
        FSUB             R1, R0, R3, R0   # 0x4644
        LD_PRED_LOCAL    4, 232   # 0x4648
        SEL              R3, 2, R0, R7, R0   # 0x464c
        MOVI48           R10, 1056964608   # 0x4650
        C_FMUL           R1, R10   # 0x4656
        MOVI48           R12, 1056964608   # 0x4658
        FFMA_F0          R1, R4, R1, R8   # 0x465e
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x4662
        SEL              R3, 2, R3, R7, R0   # 0x4666
        MOVI             R4, 0   # 0x466a
        SETP_LT_F_NP     P2, R0, R4, R1   # 0x466e
        MOV_P            R3, 2, R0, R0, R0   # 0x4672
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x4676
        SEL              R10, 2, R2, R13, R0   # 0x467a
        ADDI             R0, R13, 1   # 0x467e
        FSUB             R1, R0, R13, R0   # 0x4682
        MOVI48           R13, 1266679808   # 0x4686
        C_FMUL           R1, R12   # 0x468c
        SEL              R2, 1, R0, R10, R0   # 0x468e
        FFMA_F0          R1, R9, R1, R11   # 0x4692
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4696
        SEL              R2, 1, R2, R10, R0   # 0x469a
        SETP_LT_F_NP     P1, R0, R4, R1   # 0x469e
        MOV_P            R2, 1, R0, R0, R0   # 0x46a2
        SETP_LT_F_NP     P1, R0, R4, R11   # 0x46a6
        MOV_P            R10, 1, R2, R0, R0   # 0x46aa
        SETP_LT_F_NP     P1, R0, R4, R8   # 0x46ae
        MOV_P            R7, 1, R3, R0, R0   # 0x46b2
        LD_LOCAL         R0, 40   # 0x46b6
        SHRI             R0, R0, 23   # 0x46ba
        MOVI             R12, 0   # 0x46be
        MOVI             R4, 24   # 0x46c2
        LD_PRED_LOCAL    2, 228   # 0x46c6
        SEL              R1, 1, R4, R12, R0   # 0x46ca
        SUB              R0, R1, R0, R0   # 0x46ce
        SHRI             R1, R6, 23   # 0x46d2
        C_ADD            R1, R0   # 0x46d6
        MOVI48           R0, 4294967170   # 0x46d8
        C_SUB            R0, R1   # 0x46de
        C_MOV            R8, R1   # 0x46e0
        SETP_LT_NP       P1, R0, R4, R0   # 0x46e2
        ST_PRED_LOCAL    2, 228   # 0x46e6
        MOV_P            R0, 1, R4, R0, R0   # 0x46ea
        MOVI             R11, 1   # 0x46ee
        SHL              R2, R11, R0, R0   # 0x46f2
        ADDI             R2, R2, -1   # 0x46f6
        MOVI48           R1, 1065353216   # 0x46fa
        FFMA_F0          R3, R5, R6, R1   # 0x4700
        AND              R5, R6, R14, R0   # 0x4704
        MOVI48           R1, 8388608   # 0x4708
        OR               R6, R5, R1, R0   # 0x470e
        C_AND            R2, R6   # 0x4712
        C_SHR            R6, R0   # 0x4714
        ADDI             R0, R0, -1   # 0x4716
        SHL              R0, R11, R0, R0   # 0x471a
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x471e
        ST_PRED_LOCAL    2, 236   # 0x4722
        SETP_EQ_NP       P1, R0, R2, R0   # 0x4726
        ST_PRED_LOCAL    2, 240   # 0x472a
        ST_LOCAL         R8, 40   # 0x472e
        SHLI             R0, R8, 23   # 0x4732
        C_OR             R0, R5   # 0x4736
        ANDI             R2, R6, 1   # 0x4738
        SETP_NE_NPI      P1, R0, R2, 0   # 0x473c
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4740
        PAND             P1, 2, 1   # 0x4744
        MOVI             R1, 0   # 0x4746
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x474a
        POR              P1, 2, 1   # 0x474e
        LD_PRED_LOCAL    4, 236   # 0x4750
        PAND             P1, 2, 1   # 0x4754
        LD_PRED_LOCAL    4, 232   # 0x4756
        POR              P1, 2, 1   # 0x475a
        ADDI_P           R6, 1, R6, 1   # 0x475c
        LD_PRED_LOCAL    2, 228   # 0x4760
        MOV_P            R6, 1, R12, R0, R0   # 0x4764
        MOVI48           R1, 1065353216   # 0x4768
        C_ADD            R0, R1   # 0x476e
        MOVI48           R1, 4294967169   # 0x4770
        SETP_LT_NP       P1, R0, R1, R8   # 0x4776
        MOV_P            R6, 1, R0, R0, R0   # 0x477a
        LD_LOCAL         R0, 52   # 0x477e
        SHRI             R0, R0, 23   # 0x4782
        LD_PRED_LOCAL    2, 232   # 0x4786
        SEL              R2, 1, R4, R12, R0   # 0x478a
        SUB              R0, R2, R0, R0   # 0x478e
        SHRI             R2, R10, 23   # 0x4792
        ADD              R5, R2, R0, R0   # 0x4796
        MOVI48           R0, 4294967170   # 0x479a
        C_SUB            R0, R5   # 0x47a0
        SETP_LT_NP       P1, R0, R4, R0   # 0x47a2
        ST_PRED_LOCAL    2, 228   # 0x47a6
        MOV_P            R0, 1, R4, R0, R0   # 0x47aa
        MOVI             R8, 1   # 0x47ae
        SHL              R2, R8, R0, R0   # 0x47b2
        ADDI             R2, R2, -1   # 0x47b6
        MOVI48           R1, 1065353216   # 0x47ba
        FFMA_F0          R3, R9, R10, R1   # 0x47c0
        AND              R9, R10, R14, R0   # 0x47c4
        MOVI48           R1, 8388608   # 0x47c8
        OR               R10, R9, R1, R0   # 0x47ce
        AND              R11, R10, R2, R0   # 0x47d2
        SHR              R2, R10, R0, R0   # 0x47d6
        ADDI             R0, R0, -1   # 0x47da
        SHL              R0, R8, R0, R0   # 0x47de
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x47e2
        ST_PRED_LOCAL    2, 232   # 0x47e6
        SETP_EQ_NP       P1, R0, R11, R0   # 0x47ea
        ST_PRED_LOCAL    2, 236   # 0x47ee
        SHLI             R0, R5, 23   # 0x47f2
        C_OR             R0, R9   # 0x47f6
        ANDI             R9, R2, 1   # 0x47f8
        SETP_NE_NPI      P1, R0, R9, 0   # 0x47fc
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4800
        PAND             P1, 2, 1   # 0x4804
        MOVI             R1, 0   # 0x4806
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x480a
        POR              P1, 2, 1   # 0x480e
        LD_PRED_LOCAL    4, 232   # 0x4810
        PAND             P1, 2, 1   # 0x4814
        LD_PRED_LOCAL    4, 228   # 0x4816
        POR              P1, 2, 1   # 0x481a
        ADDI_P           R2, 1, R2, 1   # 0x481c
        LD_PRED_LOCAL    2, 228   # 0x4820
        MOV_P            R2, 1, R12, R0, R0   # 0x4824
        MOVI48           R1, 1065353216   # 0x4828
        C_ADD            R0, R1   # 0x482e
        MOVI48           R1, 4294967169   # 0x4830
        SETP_LT_NP       P1, R0, R1, R5   # 0x4836
        MOV_P            R2, 1, R0, R0, R0   # 0x483a
        LD_LOCAL         R0, 12   # 0x483e
        SHRI             R0, R0, 23   # 0x4842
        LD_PRED_LOCAL    2, 224   # 0x4846
        SEL              R3, 1, R4, R12, R0   # 0x484a
        SUB              R0, R3, R0, R0   # 0x484e
        SHRI             R3, R7, 23   # 0x4852
        C_ADD            R3, R0   # 0x4856
        MOVI48           R0, 4294967170   # 0x4858
        SUB              R9, R0, R3, R0   # 0x485e
        SETP_LT_NP       P1, R0, R4, R9   # 0x4862
        ST_PRED_LOCAL    2, 224   # 0x4866
        MOV_P            R9, 1, R4, R0, R0   # 0x486a
        MOVI48           R0, 1065353216   # 0x486e
        LD_LOCAL         R1, 48   # 0x4874
        FFMA_F0          R4, R1, R7, R0   # 0x4878
        C_AND            R7, R14   # 0x487c
        MOVI             R0, 1   # 0x487e
        C_SHL            R0, R9   # 0x4882
        ADDI             R0, R0, -1   # 0x4884
        MOVI48           R1, 8388608   # 0x4888
        OR               R10, R7, R1, R0   # 0x488e
        AND              R11, R10, R0, R0   # 0x4892
        SHR              R0, R10, R9, R0   # 0x4896
        ADDI             R9, R9, -1   # 0x489a
        MOVI             R1, 1   # 0x489e
        ST_LOCAL         R1, 48   # 0x48a2
        SHL              R9, R8, R9, R0   # 0x48a6
        SETP_LT_U_NP     P1, R0, R9, R11   # 0x48aa
        ST_PRED_LOCAL    2, 228   # 0x48ae
        SETP_EQ_NP       P1, R0, R11, R9   # 0x48b2
        ST_PRED_LOCAL    2, 232   # 0x48b6
        MOVI48           R11, 8388608   # 0x48ba
        MOVI48           R10, 2147483647   # 0x48c0
        SHLI             R9, R3, 23   # 0x48c6
        C_OR             R7, R9   # 0x48ca
        ANDI             R9, R0, 1   # 0x48cc
        SETP_NE_NPI      P1, R0, R9, 0   # 0x48d0
        ST_PRED_LOCAL    2, 236   # 0x48d4
        MOVI             R1, 0   # 0x48d8
        SETP_LT_F_NP     P1, R0, R1, R4   # 0x48dc
        ST_PRED_LOCAL    2, 240   # 0x48e0
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x48e4
        LD_PRED_LOCAL    4, 232   # 0x48e8
        PAND             P1, 1, 2   # 0x48ec
        LD_PRED_LOCAL    4, 236   # 0x48ee
        POR              P1, 2, 1   # 0x48f2
        LD_PRED_LOCAL    4, 228   # 0x48f4
        PAND             P1, 2, 1   # 0x48f8
        MOVI48           R1, 1065353216   # 0x48fa
        ADD              R4, R7, R1, R0   # 0x4900
        LD_PRED_LOCAL    4, 224   # 0x4904
        POR              P1, 2, 1   # 0x4908
        ADDI_P           R0, 1, R0, 1   # 0x490a
        LD_PRED_LOCAL    2, 224   # 0x490e
        MOV_P            R0, 1, R12, R0, R0   # 0x4912
        MOVI48           R1, 4294967169   # 0x4916
        SETP_LT_NP       P1, R0, R1, R3   # 0x491c
        MOVI             R7, 0   # 0x4920
        MOV_P            R0, 1, R4, R0, R0   # 0x4924
        MOVI             R1, 127   # 0x4928
        LD_LOCAL         R4, 40   # 0x492c
        SETP_LT_NP       P1, R0, R1, R4   # 0x4930
        ST_PRED_LOCAL    2, 224   # 0x4934
        MOVI48           R8, 1065353216   # 0x4938
        SETP_LT_NP       P2, R0, R1, R5   # 0x493e
        SETP_LT_NP       P1, R0, R1, R3   # 0x4942
        MOVI48           R1, 2139095040   # 0x4946
        MOV_P            R0, 1, R1, R0, R0   # 0x494c
        MOV_P            R2, 2, R1, R0, R0   # 0x4950
        LD_LOCAL         R9, 92   # 0x4954
        SETP_EQ_NP       P1, R0, R9, R1   # 0x4958
        MOV_P            R2, 1, R12, R0, R0   # 0x495c
        LD_LOCAL         R5, 108   # 0x4960
        SETP_EQ_NP       P1, R0, R5, R1   # 0x4964
        MOV_P            R0, 1, R12, R0, R0   # 0x4968
        LD_PRED_LOCAL    2, 224   # 0x496c
        MOV_P            R6, 1, R1, R0, R0   # 0x4970
        LD_LOCAL         R4, 104   # 0x4974
        SETP_EQ_NP       P1, R0, R4, R1   # 0x4978
        MOV_P            R6, 1, R12, R0, R0   # 0x497c
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x4980
        MOV_P            R6, 1, R1, R0, R0   # 0x4984
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x4988
        MOV_P            R0, 1, R1, R0, R0   # 0x498c
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x4990
        C_MOV            R3, R9   # 0x4994
        MOV_P            R2, 1, R1, R0, R0   # 0x4996
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x499a
        ST_PRED_LOCAL    2, 224   # 0x499e
        SETP_LT_U_NP     P2, R0, R1, R5   # 0x49a2
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x49a6
        MOVI48           R1, 2147483648   # 0x49aa
        LD_LOCAL         R3, 20   # 0x49b0
        C_AND            R3, R1   # 0x49b4
        LD_LOCAL         R4, 16   # 0x49b6
        C_AND            R4, R1   # 0x49ba
        LD_LOCAL         R5, 24   # 0x49bc
        C_AND            R5, R1   # 0x49c0
        C_OR             R2, R5   # 0x49c2
        C_OR             R4, R0   # 0x49c4
        C_OR             R3, R6   # 0x49c6
        MOV_P            R3, 1, R10, R0, R0   # 0x49c8
        MOV_P            R4, 2, R10, R0, R0   # 0x49cc
        LD_PRED_LOCAL    2, 224   # 0x49d0
        MOV_P            R2, 1, R10, R0, R0   # 0x49d4
        MOVI48           R1, 4294967295   # 0x49d8
        MOVI48           R0, 4294967295   # 0x49de
        ST_LOCAL         R0, 40   # 0x49e4
        ST_GLOBAL        R1, R15, 96   # 0x49e8
        MOVI48           R0, 1900671690   # 0x49ec
        ST_LOCAL         R0, 12   # 0x49f2
        LD_LOCAL         R0, 28   # 0x49f6
        FNEG_F0          R0, R0, R0, R0   # 0x49fa
        ST_LOCAL         R3, 68   # 0x49fe
        C_FMUL           R0, R3   # 0x4a02
        ST_LOCAL         R0, 72   # 0x4a04
        LD_LOCAL         R0, 32   # 0x4a08
        FNEG_F0          R0, R0, R0, R0   # 0x4a0c
        ST_LOCAL         R2, 60   # 0x4a10
        C_FMUL           R0, R2   # 0x4a14
        ST_LOCAL         R0, 76   # 0x4a16
        LD_LOCAL         R0, 36   # 0x4a1a
        FNEG_F0          R0, R0, R0, R0   # 0x4a1e
        ST_LOCAL         R4, 64   # 0x4a22
        C_FMUL           R0, R4   # 0x4a26
        ST_LOCAL         R0, 80   # 0x4a28
L4a2c:  MOVI             R0, 32   # 0x4a2c
        C_SUB            R0, R12   # 0x4a30
        MOVI48           R1, 321332815   # 0x4a32
        SHL              R0, R1, R0, R0   # 0x4a38
        MOVI48           R4, 642665631   # 0x4a3c
        SHR              R2, R4, R12, R0   # 0x4a42
        C_OR             R0, R2   # 0x4a46
        ADDI             R2, R12, -32   # 0x4a48
        SHR              R2, R1, R2, R0   # 0x4a4c
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4a50
        MOV_P            R2, 1, R0, R0, R0   # 0x4a54
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4a58
        MOV_P            R2, 1, R4, R0, R0   # 0x4a5c
        ANDI             R0, R2, 1   # 0x4a60
        SETP_NE_NPI      P1, R0, R0, 0   # 0x4a64
        BRA_PRED         5, L4c26   # 0x4a68
        MOVI             R0, 2   # 0x4a6c
        LD_GLOBAL        R0, R0, 28   # 0x4a70
        SHLI             R2, R12, 3   # 0x4a74
        ADDI             R2, R2, 2816   # 0x4a78
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x4a7c
        ADDI             R2, R12, 1   # 0x4a80
        ST_LOCAL         R2, 56   # 0x4a84
        MULI             R13, R2, 24   # 0x4a88
        ADDI             R3, R13, 3320   # 0x4a8c
        LD_GLOBAL_IDX    R5, R0, R3, 0, 0   # 0x4a90
        ADDI             R3, R13, 3332   # 0x4a94
        LD_GLOBAL_IDX    R7, R0, R3, 0, 0   # 0x4a98
        ST_LOCAL         R1, 52   # 0x4a9c
        MULI             R14, R1, 24   # 0x4aa0
        ADDI             R3, R14, 3320   # 0x4aa4
        LD_GLOBAL_IDX    R8, R0, R3, 0, 0   # 0x4aa8
        ADDI             R3, R14, 3332   # 0x4aac
        LD_GLOBAL_IDX    R3, R0, R3, 0, 0   # 0x4ab0
        LD_LOCAL         R1, 64   # 0x4ab4
        LD_LOCAL         R2, 80   # 0x4ab8
        FFMA_F0          R3, R3, R1, R2   # 0x4abc
        FFMA_F0          R12, R8, R1, R2   # 0x4ac0
        FFMA_F0          R7, R7, R1, R2   # 0x4ac4
        FFMA_F0          R5, R5, R1, R2   # 0x4ac8
        ADDI             R8, R13, 3324   # 0x4acc
        LD_GLOBAL_IDX    R11, R0, R8, 0, 0   # 0x4ad0
        ADDI             R8, R13, 3336   # 0x4ad4
        LD_GLOBAL_IDX    R4, R0, R8, 0, 0   # 0x4ad8
        ADDI             R8, R14, 3324   # 0x4adc
        LD_GLOBAL_IDX    R10, R0, R8, 0, 0   # 0x4ae0
        ADDI             R8, R14, 3336   # 0x4ae4
        LD_GLOBAL_IDX    R8, R0, R8, 0, 0   # 0x4ae8
        LD_LOCAL         R1, 60   # 0x4aec
        LD_LOCAL         R2, 76   # 0x4af0
        FFMA_F0          R8, R8, R1, R2   # 0x4af4
        FFMA_F0          R10, R10, R1, R2   # 0x4af8
        FFMA_F0          R4, R4, R1, R2   # 0x4afc
        FFMA_F0          R11, R11, R1, R2   # 0x4b00
        ADDI             R1, R14, 3340   # 0x4b04
        ADDI             R14, R14, 3328   # 0x4b08
        LD_GLOBAL_IDX    R6, R0, R14, 0, 0   # 0x4b0c
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x4b10
        ADDI             R14, R13, 3328   # 0x4b14
        LD_GLOBAL_IDX    R14, R0, R14, 0, 0   # 0x4b18
        ADDI             R13, R13, 3340   # 0x4b1c
        LD_GLOBAL_IDX    R0, R0, R13, 0, 0   # 0x4b20
        LD_LOCAL         R13, 68   # 0x4b24
        LD_LOCAL         R9, 72   # 0x4b28
        FFMA_F0          R2, R0, R13, R9   # 0x4b2c
        FFMA_F0          R14, R14, R13, R9   # 0x4b30
        FFMA_F0          R0, R1, R13, R9   # 0x4b34
        FFMA_F0          R13, R6, R13, R9   # 0x4b38
        FMAX             R1, R11, R4, R0   # 0x4b3c
        FMAX             R6, R5, R7, R0   # 0x4b40
        C_FMIN           R6, R1   # 0x4b44
        C_FMIN           R11, R4   # 0x4b46
        C_FMIN           R5, R7   # 0x4b48
        FMAX             R1, R10, R8, R0   # 0x4b4a
        FMAX             R4, R12, R3, R0   # 0x4b4e
        C_FMIN           R4, R1   # 0x4b52
        FMAX             R7, R14, R2, R0   # 0x4b54
        LD_LOCAL         R1, 12   # 0x4b58
        C_FMIN           R7, R1   # 0x4b5c
        C_FMIN           R7, R6   # 0x4b5e
        C_FMAX           R5, R11   # 0x4b60
        C_FMIN           R14, R2   # 0x4b62
        MOVI             R2, 0   # 0x4b64
        C_FMAX           R14, R2   # 0x4b68
        C_FMAX           R14, R5   # 0x4b6a
        C_FMIN           R10, R8   # 0x4b6c
        C_FMIN           R12, R3   # 0x4b6e
        FMAX             R3, R13, R0, R0   # 0x4b70
        C_FMIN           R3, R1   # 0x4b74
        SETP_LE_F_NP     P1, R0, R14, R7   # 0x4b76
        PXOR             P1, 1, 0   # 0x4b7a
        C_FMIN           R3, R4   # 0x4b7c
        C_FMAX           R12, R10   # 0x4b7e
        C_FMIN           R13, R0   # 0x4b80
        C_FMAX           R13, R2   # 0x4b82
        C_FMAX           R13, R12   # 0x4b84
        BRA_PRED         1, L4bb8   # 0x4b86
        SETP_LE_F_NP     P1, R0, R13, R3   # 0x4b8a
        PXOR             P1, 1, 0   # 0x4b8e
        BRA_PRED         1, L4bb8   # 0x4b90
        SETP_LT_F_NP     P1, R0, R13, R14   # 0x4b94
        LD_LOCAL         R1, 52   # 0x4b98
        LD_LOCAL         R0, 56   # 0x4b9c
        SEL              R12, 1, R1, R0, R0   # 0x4ba0
        MOV_P            R1, 1, R0, R0, R0   # 0x4ba4
        LD_LOCAL         R0, 48   # 0x4ba8
        ST_GLOBAL_IDX    R1, R15, R0, 1, 96   # 0x4bac
        C_ADDI           R0, 1   # 0x4bb0
        ST_LOCAL         R0, 48   # 0x4bb2
        C_BRA            L4bec   # 0x4bb6
L4bb8:  SETP_LE_F_NP     P1, R0, R14, R7   # 0x4bb8
        BRA_PRED         1, L4bca   # 0x4bbc
        SETP_LE_F_NP     P1, R0, R13, R3   # 0x4bc0
        PXOR             P1, 1, 0   # 0x4bc4
        BRA_PRED         1, L4bdc   # 0x4bc6
L4bca:  SETP_LE_F_NP     P1, R0, R14, R7   # 0x4bca
        LD_LOCAL         R12, 52   # 0x4bce
        LD_LOCAL         R0, 56   # 0x4bd2
        MOV_P            R12, 1, R0, R0, R0   # 0x4bd6
        C_BRA            L4bec   # 0x4bda
L4bdc:  LD_LOCAL         R0, 48   # 0x4bdc
        ADDI             R0, R0, -1   # 0x4be0
        ST_LOCAL         R0, 48   # 0x4be4
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4be8
L4bec:  MOVI48           R10, 2147483647   # 0x4bec
        MOVI48           R11, 8388608   # 0x4bf2
        MOVI48           R14, 8388607   # 0x4bf8
        MOVI48           R8, 1065353216   # 0x4bfe
        MOVI             R7, 0   # 0x4c04
        LD_LOCAL         R0, 44   # 0x4c08
        C_ADDI           R0, 1   # 0x4c0c
        ST_LOCAL         R0, 44   # 0x4c0e
        SETP_NE_NPI      P1, R0, R12, -1   # 0x4c12
        MOVI48           R13, 1266679808   # 0x4c16
        BRA_PRED         1, L4a2c   # 0x4c1c
        MOVI48           R12, 4294967295   # 0x4c20
L4c26:  SETP_EQ_NPI      P1, R0, R12, -1   # 0x4c26
        BRA_PRED         1, L4e22   # 0x4c2a
        MOVI             R0, 32   # 0x4c2e
        C_SUB            R0, R12   # 0x4c32
        MOVI48           R3, 321332815   # 0x4c34
        SHL              R1, R3, R0, R0   # 0x4c3a
        MOVI48           R5, 642665631   # 0x4c3e
        SHR              R2, R5, R12, R0   # 0x4c44
        C_OR             R1, R2   # 0x4c48
        ADDI             R2, R12, -32   # 0x4c4a
        C_SHR            R3, R2   # 0x4c4e
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4c50
        MOV_P            R3, 1, R1, R0, R0   # 0x4c54
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4c58
        MOV_P            R3, 1, R5, R0, R0   # 0x4c5c
        ANDI             R1, R3, 1   # 0x4c60
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4c64
        BRA_PRED         1, L4e28   # 0x4c68
        MOVI48           R3, 1826150832   # 0x4c6c
        SHL              R0, R3, R0, R0   # 0x4c72
        MOVI48           R4, 3652301664   # 0x4c76
        SHR              R1, R4, R12, R0   # 0x4c7c
        C_OR             R0, R1   # 0x4c80
        SHR              R1, R3, R2, R0   # 0x4c82
        SETP_LT_U_NPI    P1, R0, R12, 32   # 0x4c86
        MOV_P            R1, 1, R0, R0, R0   # 0x4c8a
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x4c8e
        MOV_P            R1, 1, R4, R0, R0   # 0x4c92
        MOVI             R0, 2   # 0x4c96
        LD_GLOBAL        R2, R0, 28   # 0x4c9a
        C_SHLI           R12, 3   # 0x4c9e
        ADDI             R0, R12, 2820   # 0x4ca0
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x4ca4
        ADDI             R3, R12, 2816   # 0x4ca8
        LD_GLOBAL_IDX    R12, R2, R3, 0, 0   # 0x4cac
        C_ANDI           R1, 1   # 0x4cb0
        SETP_NE_NPI      P1, R0, R1, 0   # 0x4cb2
        BRA_PRED         5, L4e04   # 0x4cb6
        ADD              R2, R12, R0, R0   # 0x4cba
L4cbe:  MULI             R0, R12, 40   # 0x4cbe
        MOVI             R1, 2   # 0x4cc2
        LD_GLOBAL        R1, R1, 28   # 0x4cc6
        LD_GLOBAL_IDX    R3, R1, R0, 0, 4   # 0x4cca
        LD_LOCAL         R4, 32   # 0x4cce
        FSUB             R3, R4, R3, R0   # 0x4cd2
        LD_GLOBAL_IDX    R4, R1, R0, 0, 0   # 0x4cd6
        LD_LOCAL         R5, 36   # 0x4cda
        FSUB             R4, R5, R4, R0   # 0x4cde
        LD_LOCAL         R5, 16   # 0x4ce2
        FMUL             R5, R5, R4, R0   # 0x4ce6
        LD_LOCAL         R6, 24   # 0x4cea
        FFMA_ACC_F0      R5, R3, R6   # 0x4cee
        LD_GLOBAL_IDX    R6, R1, R0, 0, 8   # 0x4cf0
        LD_LOCAL         R9, 28   # 0x4cf4
        FSUB             R6, R9, R6, R0   # 0x4cf8
        LD_LOCAL         R9, 20   # 0x4cfc
        FFMA_F0          R9, R6, R9, R5   # 0x4d00
        C_FMUL           R4, R4   # 0x4d04
        FFMA_F0          R3, R3, R3, R4   # 0x4d06
        FFMA_ACC_F0      R3, R6, R6   # 0x4d0a
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4d0c
        FNEG_F0          R1, R0, R0, R0   # 0x4d10
        FFMA_F0          R0, R0, R1, R3   # 0x4d14
        FNEG_F0          R0, R0, R0, R0   # 0x4d18
        FFMA_ACC_F0      R0, R9, R9   # 0x4d1c
        SETP_LT_F_NP     P1, R0, R7, R0   # 0x4d1e
        PXOR             P1, 1, 0   # 0x4d22
        BRA_PRED         1, L4dfa   # 0x4d24
        SETP_LT_U_NP     P1, R0, R0, R11   # 0x4d28
        MOVI             R1, 24   # 0x4d2c
        SEL              R1, 1, R1, R7, R0   # 0x4d30
        FMUL             R3, R0, R13, R0   # 0x4d34
        SEL              R3, 1, R3, R0, R0   # 0x4d38
        AND              R4, R3, R14, R0   # 0x4d3c
        SHRI             R3, R3, 23   # 0x4d40
        SUB              R1, R3, R1, R0   # 0x4d44
        ADDI             R1, R1, -127   # 0x4d48
        ANDI             R3, R1, 1   # 0x4d4c
        SHLI             R3, R3, 23   # 0x4d50
        C_OR             R3, R4   # 0x4d54
        C_ADD            R3, R8   # 0x4d56
        RSQRT_F32        R4, R3, R0, R0   # 0x4d58
        FMUL             R5, R3, R4, R0   # 0x4d5c
        MOVI48           R7, 1056964608   # 0x4d60
        C_FMUL           R4, R7   # 0x4d66
        FNEG_F0          R6, R5, R0, R0   # 0x4d68
        FFMA_F0          R6, R6, R4, R7   # 0x4d6c
        FFMA_ACC_F0      R5, R5, R6   # 0x4d70
        FNEG_F0          R7, R5, R0, R0   # 0x4d72
        FFMA_ACC_F0      R3, R7, R5   # 0x4d76
        MOVI             R7, 0   # 0x4d78
        FFMA_ACC_F0      R4, R4, R6   # 0x4d7c
        FFMA_F0          R3, R3, R4, R5   # 0x4d7e
        ANDI             R1, R1, 1022   # 0x4d82
        SHLI             R1, R1, 22   # 0x4d86
        C_ADD            R1, R3   # 0x4d8a
        MOVI48           R5, 2139095040   # 0x4d8c
        SETP_EQ_NP       P1, R0, R0, R5   # 0x4d92
        MOV_P            R1, 1, R0, R0, R0   # 0x4d96
        AND              R3, R0, R10, R0   # 0x4d9a
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x4d9e
        MOV_P            R1, 1, R0, R0, R0   # 0x4da2
        SETP_LT_NPI      P1, R0, R0, 0   # 0x4da6
        SEL              R0, 1, R10, R1, R0   # 0x4daa
        SETP_NE_NPI      P1, R0, R3, 0   # 0x4dae
        MOV_P            R1, 1, R0, R0, R0   # 0x4db2
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x4db6
        MOV_P            R1, 1, R10, R0, R0   # 0x4dba
        FNEG_F0          R0, R9, R0, R0   # 0x4dbe
        FSUB             R3, R1, R9, R0   # 0x4dc2
        FSUB             R0, R0, R1, R0   # 0x4dc6
        MOVI48           R4, 953267991   # 0x4dca
        SETP_LE_F_NP     P1, R0, R0, R4   # 0x4dd0
        MOV_P            R0, 1, R3, R0, R0   # 0x4dd4
        SETP_LT_F_NP     P1, R0, R4, R0   # 0x4dd8
        LD_LOCAL         R3, 12   # 0x4ddc
        SETP_LT_F_NP     P2, R0, R0, R3   # 0x4de0
        PAND             P1, 1, 2   # 0x4de4
        LD_LOCAL         R1, 40   # 0x4de6
        MOV_P            R1, 1, R12, R0, R0   # 0x4dea
        ST_LOCAL         R1, 40   # 0x4dee
        MOV_P            R3, 1, R0, R0, R0   # 0x4df2
        ST_LOCAL         R3, 12   # 0x4df6
L4dfa:  C_ADDI           R12, 1   # 0x4dfa
        SETP_LT_NP       P1, R0, R12, R2   # 0x4dfc
        BRA_PRED         1, L4cbe   # 0x4e00
L4e04:  LD_LOCAL         R0, 44   # 0x4e04
        C_ADDI           R0, 1   # 0x4e08
        ST_LOCAL         R0, 44   # 0x4e0a
        LD_LOCAL         R0, 48   # 0x4e0e
        ADDI             R0, R0, -1   # 0x4e12
        ST_LOCAL         R0, 48   # 0x4e16
        LD_GLOBAL_IDX    R12, R15, R0, 1, 96   # 0x4e1a
        BRA              L4c26   # 0x4e1e
L4e22:  MOVI48           R12, 4294967295   # 0x4e22
L4e28:  SETP_NE_NPI      P1, R0, R12, -1   # 0x4e28
        BRA_PRED         1, L4a2c   # 0x4e2c
        LD_LOCAL         R0, 16   # 0x4e30
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x4e34
        PXOR             P1, 1, 0   # 0x4e38
        BRA_PRED         1, L5076   # 0x4e3a
        MOVI48           R0, 3212836864   # 0x4e3e
        LD_LOCAL         R1, 36   # 0x4e44
        FSUB             R2, R0, R1, R0   # 0x4e48
        ST_LOCAL         R2, 48   # 0x4e4c
        LD_LOCAL         R12, 108   # 0x4e50
        SETP_LT_U_NP     P1, R0, R12, R11   # 0x4e54
        ST_PRED_LOCAL    2, 224   # 0x4e58
        LD_LOCAL         R0, 144   # 0x4e5c
        SEL              R0, 1, R0, R12, R0   # 0x4e60
        AND              R1, R0, R14, R0   # 0x4e64
        OR               R6, R1, R8, R0   # 0x4e68
        RCP_F32          R1, R6, R0, R0   # 0x4e6c
        FNEG_F0          R4, R6, R0, R0   # 0x4e70
        FFMA_F0          R3, R4, R1, R8   # 0x4e74
        FFMA_ACC_F0      R1, R1, R3   # 0x4e78
        FABS_F0          R3, R2, R0, R0   # 0x4e7a
        C_FMUL           R3, R13   # 0x4e7e
        FFMA_F0          R5, R4, R1, R8   # 0x4e80
        FFMA_F0          R7, R1, R5, R1   # 0x4e84
        AND              R1, R2, R10, R0   # 0x4e88
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x4e8c
        ST_PRED_LOCAL    2, 228   # 0x4e90
        SEL              R5, 1, R3, R1, R0   # 0x4e94
        AND              R3, R5, R14, R0   # 0x4e98
        C_OR             R3, R8   # 0x4e9c
        FMUL             R8, R3, R7, R0   # 0x4e9e
        FFMA_F0          R9, R4, R8, R3   # 0x4ea2
        FFMA_F0          R7, R9, R7, R8   # 0x4ea6
        ADDI             R8, R7, -1   # 0x4eaa
        FSUB             R9, R7, R8, R0   # 0x4eae
        MOVI48           R2, 1056964608   # 0x4eb2
        C_FMUL           R9, R2   # 0x4eb8
        FFMA_F0          R10, R4, R7, R3   # 0x4eba
        FFMA_F0          R6, R6, R9, R10   # 0x4ebe
        ANDI             R9, R7, 1   # 0x4ec2
        SETP_NE_NPI      P1, R0, R9, 0   # 0x4ec6
        SEL              R9, 1, R8, R7, R0   # 0x4eca
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4ece
        SEL              R9, 2, R9, R7, R0   # 0x4ed2
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x4ed6
        MOV_P            R9, 2, R8, R0, R0   # 0x4eda
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x4ede
        SEL              R6, 2, R9, R7, R0   # 0x4ee2
        ADDI             R8, R7, 1   # 0x4ee6
        FSUB             R7, R8, R7, R0   # 0x4eea
        C_FMUL           R7, R2   # 0x4eee
        SEL              R9, 1, R8, R6, R0   # 0x4ef0
        FFMA_F0          R7, R4, R7, R10   # 0x4ef4
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x4ef8
        SEL              R9, 1, R9, R6, R0   # 0x4efc
        MOVI             R11, 0   # 0x4f00
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x4f04
        MOV_P            R9, 1, R8, R0, R0   # 0x4f08
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x4f0c
        MOV_P            R6, 1, R9, R0, R0   # 0x4f10
        SHRI             R7, R0, 23   # 0x4f14
        MOVI             R0, 0   # 0x4f18
        MOVI             R2, 24   # 0x4f1c
        LD_PRED_LOCAL    2, 224   # 0x4f20
        SEL              R8, 1, R2, R0, R0   # 0x4f24
        SUB              R7, R8, R7, R0   # 0x4f28
        SHRI             R5, R5, 23   # 0x4f2c
        LD_PRED_LOCAL    2, 228   # 0x4f30
        SEL              R8, 1, R2, R0, R0   # 0x4f34
        C_SUB            R5, R8   # 0x4f38
        C_ADD            R5, R7   # 0x4f3a
        SHRI             R7, R6, 23   # 0x4f3c
        C_ADD            R5, R7   # 0x4f40
        MOVI             R9, 1   # 0x4f42
        SUB              R7, R9, R5, R0   # 0x4f46
        SETP_LT_NP       P1, R0, R2, R7   # 0x4f4a
        ST_PRED_LOCAL    2, 224   # 0x4f4e
        MOV_P            R7, 1, R2, R0, R0   # 0x4f52
        FFMA_F0          R4, R4, R6, R3   # 0x4f56
        C_AND            R6, R14   # 0x4f5a
        ADDI             R3, R7, -1   # 0x4f5c
        SHL              R3, R9, R3, R0   # 0x4f60
        SHL              R8, R9, R7, R0   # 0x4f64
        ADDI             R8, R8, -1   # 0x4f68
        MOVI48           R2, 8388608   # 0x4f6c
        OR               R9, R6, R2, R0   # 0x4f72
        C_AND            R8, R9   # 0x4f76
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x4f78
        ST_PRED_LOCAL    2, 228   # 0x4f7c
        SETP_EQ_NP       P1, R0, R8, R3   # 0x4f80
        ST_PRED_LOCAL    2, 232   # 0x4f84
        MOVI48           R8, 1065353216   # 0x4f88
        SHR              R3, R9, R7, R0   # 0x4f8e
        MOVI48           R9, 2147483647   # 0x4f92
        ANDI             R7, R3, 1   # 0x4f98
        SETP_NE_NPI      P1, R0, R7, 0   # 0x4f9c
        ST_PRED_LOCAL    2, 236   # 0x4fa0
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x4fa4
        ST_PRED_LOCAL    2, 240   # 0x4fa8
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x4fac
        LD_PRED_LOCAL    4, 232   # 0x4fb0
        PAND             P1, 1, 2   # 0x4fb4
        LD_PRED_LOCAL    4, 236   # 0x4fb6
        POR              P1, 2, 1   # 0x4fba
        LD_PRED_LOCAL    4, 228   # 0x4fbc
        PAND             P1, 2, 1   # 0x4fc0
        ADDI             R4, R5, -127   # 0x4fc2
        SHLI             R5, R4, 23   # 0x4fc6
        C_OR             R5, R6   # 0x4fca
        LD_PRED_LOCAL    4, 224   # 0x4fcc
        POR              P1, 2, 1   # 0x4fd0
        C_ADD            R5, R8   # 0x4fd2
        ADDI_P           R3, 1, R3, 1   # 0x4fd4
        LD_PRED_LOCAL    2, 224   # 0x4fd8
        MOV_P            R3, 1, R0, R0, R0   # 0x4fdc
        MOVI48           R2, 4294967169   # 0x4fe0
        SETP_LT_NP       P1, R0, R2, R4   # 0x4fe6
        MOV_P            R3, 1, R5, R0, R0   # 0x4fea
        LD_LOCAL         R2, 16   # 0x4fee
        LD_LOCAL         R5, 48   # 0x4ff2
        C_XOR            R2, R5   # 0x4ff6
        MOVI48           R5, 2147483648   # 0x4ff8
        C_AND            R2, R5   # 0x4ffe
        MOVI             R5, 127   # 0x5000
        SETP_LT_NP       P1, R0, R5, R4   # 0x5004
        MOVI48           R5, 2139095040   # 0x5008
        MOV_P            R3, 1, R5, R0, R0   # 0x500e
        SETP_EQ_NP       P1, R0, R12, R5   # 0x5012
        MOV_P            R3, 1, R0, R0, R0   # 0x5016
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x501a
        MOV_P            R3, 2, R0, R0, R0   # 0x501e
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5022
        MOV_P            R3, 2, R5, R0, R0   # 0x5026
        SETP_EQ_NP       P2, R0, R1, R5   # 0x502a
        MOV_P            R3, 2, R5, R0, R0   # 0x502e
        C_OR             R2, R3   # 0x5032
        SEL              R3, 1, R9, R2, R0   # 0x5034
        MOV_P            R2, 2, R3, R0, R0   # 0x5038
        OR               R3, R1, R12, R0   # 0x503c
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x5040
        ST_PRED_LOCAL    2, 224   # 0x5044
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x5048
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x504c
        MOV_P            R2, 1, R9, R0, R0   # 0x5050
        MOV_P            R2, 2, R9, R0, R0   # 0x5054
        LD_PRED_LOCAL    2, 224   # 0x5058
        MOV_P            R2, 1, R9, R0, R0   # 0x505c
        MOVI48           R3, 4294967295   # 0x5060
        LD_LOCAL         R1, 12   # 0x5066
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x506a
        BRA_PRED         1, L52a2   # 0x506e
        BRA              L52a8   # 0x5072
L5076:  LD_LOCAL         R12, 108   # 0x5076
        SETP_LT_U_NP     P1, R0, R12, R11   # 0x507a
        ST_PRED_LOCAL    2, 224   # 0x507e
        LD_LOCAL         R0, 144   # 0x5082
        SEL              R0, 1, R0, R12, R0   # 0x5086
        AND              R1, R0, R14, R0   # 0x508a
        OR               R6, R1, R8, R0   # 0x508e
        RCP_F32          R1, R6, R0, R0   # 0x5092
        FNEG_F0          R4, R6, R0, R0   # 0x5096
        FFMA_F0          R2, R4, R1, R8   # 0x509a
        FFMA_ACC_F0      R1, R1, R2   # 0x509e
        LD_LOCAL         R2, 36   # 0x50a0
        FSUB             R2, R8, R2, R0   # 0x50a4
        ST_LOCAL         R2, 48   # 0x50a8
        FABS_F0          R3, R2, R0, R0   # 0x50ac
        C_FMUL           R3, R13   # 0x50b0
        FFMA_F0          R5, R4, R1, R8   # 0x50b2
        FFMA_F0          R7, R1, R5, R1   # 0x50b6
        AND              R1, R2, R10, R0   # 0x50ba
        SETP_LT_U_NP     P1, R0, R1, R11   # 0x50be
        ST_PRED_LOCAL    2, 228   # 0x50c2
        SEL              R5, 1, R3, R1, R0   # 0x50c6
        AND              R3, R5, R14, R0   # 0x50ca
        C_OR             R3, R8   # 0x50ce
        FMUL             R8, R3, R7, R0   # 0x50d0
        FFMA_F0          R9, R4, R8, R3   # 0x50d4
        FFMA_F0          R7, R9, R7, R8   # 0x50d8
        ADDI             R8, R7, -1   # 0x50dc
        FSUB             R9, R7, R8, R0   # 0x50e0
        MOVI48           R2, 1056964608   # 0x50e4
        C_FMUL           R9, R2   # 0x50ea
        FFMA_F0          R10, R4, R7, R3   # 0x50ec
        FFMA_F0          R6, R6, R9, R10   # 0x50f0
        ANDI             R9, R7, 1   # 0x50f4
        SETP_NE_NPI      P1, R0, R9, 0   # 0x50f8
        SEL              R9, 1, R8, R7, R0   # 0x50fc
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5100
        SEL              R9, 2, R9, R7, R0   # 0x5104
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5108
        MOV_P            R9, 2, R8, R0, R0   # 0x510c
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5110
        SEL              R6, 2, R9, R7, R0   # 0x5114
        ADDI             R8, R7, 1   # 0x5118
        FSUB             R7, R8, R7, R0   # 0x511c
        C_FMUL           R7, R2   # 0x5120
        SEL              R9, 1, R8, R6, R0   # 0x5122
        FFMA_F0          R7, R4, R7, R10   # 0x5126
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x512a
        SEL              R9, 1, R9, R6, R0   # 0x512e
        MOVI             R11, 0   # 0x5132
        SETP_LT_F_NP     P1, R0, R11, R7   # 0x5136
        MOV_P            R9, 1, R8, R0, R0   # 0x513a
        SETP_LT_F_NP     P1, R0, R11, R10   # 0x513e
        MOV_P            R6, 1, R9, R0, R0   # 0x5142
        SHRI             R0, R0, 23   # 0x5146
        MOVI             R2, 24   # 0x514a
        LD_PRED_LOCAL    2, 224   # 0x514e
        SEL              R7, 1, R2, R11, R0   # 0x5152
        SUB              R0, R7, R0, R0   # 0x5156
        SHRI             R5, R5, 23   # 0x515a
        LD_PRED_LOCAL    2, 228   # 0x515e
        SEL              R7, 1, R2, R11, R0   # 0x5162
        C_SUB            R5, R7   # 0x5166
        C_ADD            R0, R5   # 0x5168
        SHRI             R5, R6, 23   # 0x516a
        C_ADD            R5, R0   # 0x516e
        MOVI             R0, 1   # 0x5170
        SUB              R7, R0, R5, R0   # 0x5174
        SETP_LT_NP       P1, R0, R2, R7   # 0x5178
        ST_PRED_LOCAL    2, 224   # 0x517c
        MOV_P            R7, 1, R2, R0, R0   # 0x5180
        FFMA_F0          R4, R4, R6, R3   # 0x5184
        C_AND            R6, R14   # 0x5188
        ADDI             R3, R7, -1   # 0x518a
        SHL              R3, R0, R3, R0   # 0x518e
        SHL              R8, R0, R7, R0   # 0x5192
        ADDI             R8, R8, -1   # 0x5196
        MOVI48           R2, 8388608   # 0x519a
        OR               R9, R6, R2, R0   # 0x51a0
        C_AND            R8, R9   # 0x51a4
        SETP_LT_U_NP     P1, R0, R3, R8   # 0x51a6
        ST_PRED_LOCAL    2, 228   # 0x51aa
        SETP_EQ_NP       P1, R0, R8, R3   # 0x51ae
        ST_PRED_LOCAL    2, 232   # 0x51b2
        MOVI48           R8, 1065353216   # 0x51b6
        SHR              R3, R9, R7, R0   # 0x51bc
        MOVI48           R9, 2147483647   # 0x51c0
        ANDI             R7, R3, 1   # 0x51c6
        SETP_NE_NPI      P1, R0, R7, 0   # 0x51ca
        ST_PRED_LOCAL    2, 236   # 0x51ce
        SETP_LT_F_NP     P1, R0, R11, R4   # 0x51d2
        ST_PRED_LOCAL    2, 240   # 0x51d6
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x51da
        LD_PRED_LOCAL    4, 232   # 0x51de
        PAND             P1, 1, 2   # 0x51e2
        LD_PRED_LOCAL    4, 236   # 0x51e4
        POR              P1, 2, 1   # 0x51e8
        LD_PRED_LOCAL    4, 228   # 0x51ea
        PAND             P1, 2, 1   # 0x51ee
        ADDI             R4, R5, -127   # 0x51f0
        SHLI             R5, R4, 23   # 0x51f4
        C_OR             R5, R6   # 0x51f8
        LD_PRED_LOCAL    4, 224   # 0x51fa
        POR              P1, 2, 1   # 0x51fe
        C_ADD            R5, R8   # 0x5200
        ADDI_P           R3, 1, R3, 1   # 0x5202
        LD_PRED_LOCAL    2, 224   # 0x5206
        MOV_P            R3, 1, R11, R0, R0   # 0x520a
        MOVI48           R2, 4294967169   # 0x520e
        SETP_LT_NP       P1, R0, R2, R4   # 0x5214
        MOV_P            R3, 1, R5, R0, R0   # 0x5218
        MOVI             R2, 127   # 0x521c
        SETP_LT_NP       P1, R0, R2, R4   # 0x5220
        MOVI48           R5, 2139095040   # 0x5224
        MOV_P            R3, 1, R5, R0, R0   # 0x522a
        SETP_EQ_NP       P1, R0, R12, R5   # 0x522e
        MOV_P            R3, 1, R11, R0, R0   # 0x5232
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5236
        MOV_P            R3, 2, R11, R0, R0   # 0x523a
        LD_LOCAL         R2, 16   # 0x523e
        LD_LOCAL         R4, 48   # 0x5242
        C_XOR            R2, R4   # 0x5246
        MOVI48           R4, 2147483648   # 0x5248
        C_AND            R2, R4   # 0x524e
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5250
        MOV_P            R3, 2, R5, R0, R0   # 0x5254
        SETP_EQ_NP       P2, R0, R1, R5   # 0x5258
        MOV_P            R3, 2, R5, R0, R0   # 0x525c
        C_OR             R2, R3   # 0x5260
        SEL              R3, 1, R9, R2, R0   # 0x5262
        MOV_P            R2, 2, R3, R0, R0   # 0x5266
        OR               R3, R1, R12, R0   # 0x526a
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x526e
        ST_PRED_LOCAL    2, 224   # 0x5272
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x5276
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x527a
        MOV_P            R2, 1, R9, R0, R0   # 0x527e
        MOV_P            R2, 2, R9, R0, R0   # 0x5282
        LD_PRED_LOCAL    2, 224   # 0x5286
        MOV_P            R2, 1, R9, R0, R0   # 0x528a
        LD_LOCAL         R1, 12   # 0x528e
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x5292
        PXOR             P1, 1, 0   # 0x5296
        MOVI48           R3, 4294967295   # 0x5298
        BRA_PRED         1, L52a8   # 0x529e
L52a2:  ST_LOCAL         R2, 12   # 0x52a2
        C_MOV            R3, R0   # 0x52a6
L52a8:  ST_LOCAL         R3, 48   # 0x52a8
        LD_LOCAL         R0, 24   # 0x52ac
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x52b0
        PXOR             P1, 1, 0   # 0x52b4
        BRA_PRED         1, L5500   # 0x52b6
        MOVI48           R0, 3212836864   # 0x52ba
        LD_LOCAL         R1, 32   # 0x52c0
        FSUB             R5, R0, R1, R0   # 0x52c4
        MOVI48           R0, 8388608   # 0x52c8
        LD_LOCAL         R2, 92   # 0x52ce
        SETP_LT_U_NP     P1, R0, R2, R0   # 0x52d2
        ST_PRED_LOCAL    2, 224   # 0x52d6
        MOVI48           R10, 8388608   # 0x52da
        LD_LOCAL         R0, 140   # 0x52e0
        SEL              R3, 1, R0, R2, R0   # 0x52e4
        AND              R1, R3, R14, R0   # 0x52e8
        OR               R6, R1, R8, R0   # 0x52ec
        RCP_F32          R1, R6, R0, R0   # 0x52f0
        FNEG_F0          R2, R6, R0, R0   # 0x52f4
        FFMA_F0          R4, R2, R1, R8   # 0x52f8
        FFMA_ACC_F0      R1, R1, R4   # 0x52fc
        C_MOV            R0, R5   # 0x52fe
        ST_LOCAL         R0, 52   # 0x5300
        FABS_F0          R4, R0, R0, R0   # 0x5304
        C_FMUL           R4, R13   # 0x5308
        FFMA_F0          R5, R2, R1, R8   # 0x530a
        FFMA_F0          R7, R1, R5, R1   # 0x530e
        AND              R1, R0, R9, R0   # 0x5312
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x5316
        ST_PRED_LOCAL    2, 228   # 0x531a
        SEL              R5, 1, R4, R1, R0   # 0x531e
        AND              R4, R5, R14, R0   # 0x5322
        C_OR             R4, R8   # 0x5326
        FMUL             R8, R4, R7, R0   # 0x5328
        FFMA_F0          R9, R2, R8, R4   # 0x532c
        FFMA_F0          R7, R9, R7, R8   # 0x5330
        ADDI             R8, R7, -1   # 0x5334
        FSUB             R9, R7, R8, R0   # 0x5338
        MOVI48           R0, 1056964608   # 0x533c
        C_FMUL           R9, R0   # 0x5342
        FFMA_F0          R10, R2, R7, R4   # 0x5344
        FFMA_F0          R6, R6, R9, R10   # 0x5348
        ANDI             R9, R7, 1   # 0x534c
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5350
        SEL              R9, 1, R8, R7, R0   # 0x5354
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5358
        SEL              R9, 2, R9, R7, R0   # 0x535c
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5360
        MOV_P            R9, 2, R8, R0, R0   # 0x5364
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5368
        SEL              R6, 2, R9, R7, R0   # 0x536c
        ADDI             R8, R7, 1   # 0x5370
        FSUB             R7, R8, R7, R0   # 0x5374
        C_FMUL           R7, R0   # 0x5378
        SEL              R9, 1, R8, R6, R0   # 0x537a
        FFMA_F0          R7, R2, R7, R10   # 0x537e
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5382
        MOVI48           R11, 2147483647   # 0x5386
        SEL              R9, 1, R9, R6, R0   # 0x538c
        MOVI             R12, 0   # 0x5390
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x5394
        MOV_P            R9, 1, R8, R0, R0   # 0x5398
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x539c
        MOV_P            R6, 1, R9, R0, R0   # 0x53a0
        SHRI             R3, R3, 23   # 0x53a4
        MOVI             R0, 24   # 0x53a8
        LD_PRED_LOCAL    2, 224   # 0x53ac
        SEL              R7, 1, R0, R12, R0   # 0x53b0
        SUB              R3, R7, R3, R0   # 0x53b4
        SHRI             R5, R5, 23   # 0x53b8
        LD_PRED_LOCAL    2, 228   # 0x53bc
        SEL              R7, 1, R0, R12, R0   # 0x53c0
        C_SUB            R5, R7   # 0x53c4
        C_ADD            R3, R5   # 0x53c6
        SHRI             R5, R6, 23   # 0x53c8
        C_ADD            R3, R5   # 0x53cc
        MOVI             R8, 1   # 0x53ce
        SUB              R5, R8, R3, R0   # 0x53d2
        SETP_LT_NP       P1, R0, R0, R5   # 0x53d6
        ST_PRED_LOCAL    2, 224   # 0x53da
        MOV_P            R5, 1, R0, R0, R0   # 0x53de
        FFMA_ACC_F0      R4, R2, R6   # 0x53e2
        C_AND            R6, R14   # 0x53e4
        ADDI             R2, R5, -1   # 0x53e6
        SHL              R2, R8, R2, R0   # 0x53ea
        SHL              R7, R8, R5, R0   # 0x53ee
        ADDI             R7, R7, -1   # 0x53f2
        MOVI48           R0, 8388608   # 0x53f6
        OR               R8, R6, R0, R0   # 0x53fc
        C_AND            R7, R8   # 0x5400
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5402
        ST_PRED_LOCAL    2, 228   # 0x5406
        SETP_EQ_NP       P1, R0, R7, R2   # 0x540a
        ST_PRED_LOCAL    2, 232   # 0x540e
        MOVI             R7, 0   # 0x5412
        SHR              R2, R8, R5, R0   # 0x5416
        MOVI48           R8, 1065353216   # 0x541a
        ANDI             R5, R2, 1   # 0x5420
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5424
        ST_PRED_LOCAL    2, 236   # 0x5428
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x542c
        ST_PRED_LOCAL    2, 240   # 0x5430
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5434
        LD_PRED_LOCAL    4, 232   # 0x5438
        PAND             P1, 1, 2   # 0x543c
        LD_PRED_LOCAL    4, 236   # 0x543e
        POR              P1, 2, 1   # 0x5442
        LD_PRED_LOCAL    4, 228   # 0x5444
        PAND             P1, 2, 1   # 0x5448
        ADDI             R3, R3, -127   # 0x544a
        SHLI             R4, R3, 23   # 0x544e
        C_OR             R4, R6   # 0x5452
        LD_PRED_LOCAL    4, 224   # 0x5454
        POR              P1, 2, 1   # 0x5458
        C_ADD            R4, R8   # 0x545a
        ADDI_P           R2, 1, R2, 1   # 0x545c
        LD_PRED_LOCAL    2, 224   # 0x5460
        MOV_P            R2, 1, R7, R0, R0   # 0x5464
        MOVI48           R0, 4294967169   # 0x5468
        SETP_LT_NP       P1, R0, R0, R3   # 0x546e
        MOV_P            R2, 1, R4, R0, R0   # 0x5472
        MOVI             R0, 127   # 0x5476
        SETP_LT_NP       P1, R0, R0, R3   # 0x547a
        MOVI48           R4, 2139095040   # 0x547e
        MOV_P            R2, 1, R4, R0, R0   # 0x5484
        LD_LOCAL         R5, 92   # 0x5488
        SETP_EQ_NP       P1, R0, R5, R4   # 0x548c
        MOV_P            R2, 1, R7, R0, R0   # 0x5490
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5494
        MOV_P            R2, 2, R7, R0, R0   # 0x5498
        LD_LOCAL         R0, 24   # 0x549c
        LD_LOCAL         R3, 52   # 0x54a0
        C_XOR            R0, R3   # 0x54a4
        MOVI48           R3, 2147483648   # 0x54a6
        C_AND            R0, R3   # 0x54ac
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x54ae
        MOV_P            R2, 2, R4, R0, R0   # 0x54b2
        SETP_EQ_NP       P2, R0, R1, R4   # 0x54b6
        MOV_P            R2, 2, R4, R0, R0   # 0x54ba
        C_OR             R2, R0   # 0x54be
        SEL              R0, 1, R11, R2, R0   # 0x54c0
        MOV_P            R2, 2, R0, R0, R0   # 0x54c4
        OR               R0, R1, R5, R0   # 0x54c8
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x54cc
        ST_PRED_LOCAL    2, 224   # 0x54d0
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x54d4
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x54d8
        MOV_P            R2, 1, R11, R0, R0   # 0x54dc
        MOV_P            R2, 2, R11, R0, R0   # 0x54e0
        LD_PRED_LOCAL    2, 224   # 0x54e4
        MOV_P            R2, 1, R11, R0, R0   # 0x54e8
        MOVI             R0, 2   # 0x54ec
        LD_LOCAL         R1, 12   # 0x54f0
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x54f4
        BRA_PRED         1, L573c   # 0x54f8
        BRA              L5744   # 0x54fc
L5500:  MOVI48           R0, 8388608   # 0x5500
        LD_LOCAL         R1, 92   # 0x5506
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x550a
        ST_PRED_LOCAL    2, 224   # 0x550e
        MOVI48           R10, 8388608   # 0x5512
        LD_LOCAL         R0, 140   # 0x5518
        SEL              R3, 1, R0, R1, R0   # 0x551c
        AND              R0, R3, R14, R0   # 0x5520
        OR               R6, R0, R8, R0   # 0x5524
        RCP_F32          R0, R6, R0, R0   # 0x5528
        FNEG_F0          R2, R6, R0, R0   # 0x552c
        FFMA_F0          R1, R2, R0, R8   # 0x5530
        FFMA_ACC_F0      R0, R0, R1   # 0x5534
        LD_LOCAL         R1, 32   # 0x5536
        FSUB             R1, R8, R1, R0   # 0x553a
        ST_LOCAL         R1, 52   # 0x553e
        FABS_F0          R4, R1, R0, R0   # 0x5542
        C_FMUL           R4, R13   # 0x5546
        FFMA_F0          R5, R2, R0, R8   # 0x5548
        FFMA_F0          R7, R0, R5, R0   # 0x554c
        AND              R0, R1, R9, R0   # 0x5550
        SETP_LT_U_NP     P1, R0, R0, R10   # 0x5554
        ST_PRED_LOCAL    2, 228   # 0x5558
        SEL              R5, 1, R4, R0, R0   # 0x555c
        AND              R4, R5, R14, R0   # 0x5560
        C_OR             R4, R8   # 0x5564
        FMUL             R8, R4, R7, R0   # 0x5566
        FFMA_F0          R9, R2, R8, R4   # 0x556a
        FFMA_F0          R7, R9, R7, R8   # 0x556e
        ADDI             R8, R7, -1   # 0x5572
        FSUB             R9, R7, R8, R0   # 0x5576
        MOVI48           R1, 1056964608   # 0x557a
        C_FMUL           R9, R1   # 0x5580
        FFMA_F0          R10, R2, R7, R4   # 0x5582
        FFMA_F0          R6, R6, R9, R10   # 0x5586
        ANDI             R9, R7, 1   # 0x558a
        SETP_NE_NPI      P1, R0, R9, 0   # 0x558e
        SEL              R9, 1, R8, R7, R0   # 0x5592
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5596
        SEL              R9, 2, R9, R7, R0   # 0x559a
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x559e
        MOV_P            R9, 2, R8, R0, R0   # 0x55a2
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x55a6
        SEL              R6, 2, R9, R7, R0   # 0x55aa
        ADDI             R8, R7, 1   # 0x55ae
        FSUB             R7, R8, R7, R0   # 0x55b2
        C_FMUL           R7, R1   # 0x55b6
        SEL              R9, 1, R8, R6, R0   # 0x55b8
        FFMA_F0          R7, R2, R7, R10   # 0x55bc
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x55c0
        MOVI48           R11, 2147483647   # 0x55c4
        SEL              R9, 1, R9, R6, R0   # 0x55ca
        MOVI             R12, 0   # 0x55ce
        SETP_LT_F_NP     P1, R0, R12, R7   # 0x55d2
        MOV_P            R9, 1, R8, R0, R0   # 0x55d6
        SETP_LT_F_NP     P1, R0, R12, R10   # 0x55da
        MOV_P            R6, 1, R9, R0, R0   # 0x55de
        SHRI             R3, R3, 23   # 0x55e2
        MOVI             R1, 24   # 0x55e6
        LD_PRED_LOCAL    2, 224   # 0x55ea
        SEL              R7, 1, R1, R12, R0   # 0x55ee
        SUB              R3, R7, R3, R0   # 0x55f2
        SHRI             R5, R5, 23   # 0x55f6
        LD_PRED_LOCAL    2, 228   # 0x55fa
        SEL              R7, 1, R1, R12, R0   # 0x55fe
        C_SUB            R5, R7   # 0x5602
        C_ADD            R3, R5   # 0x5604
        SHRI             R5, R6, 23   # 0x5606
        C_ADD            R3, R5   # 0x560a
        MOVI             R8, 1   # 0x560c
        SUB              R5, R8, R3, R0   # 0x5610
        SETP_LT_NP       P1, R0, R1, R5   # 0x5614
        ST_PRED_LOCAL    2, 224   # 0x5618
        MOV_P            R5, 1, R1, R0, R0   # 0x561c
        FFMA_ACC_F0      R4, R2, R6   # 0x5620
        C_AND            R6, R14   # 0x5622
        ADDI             R2, R5, -1   # 0x5624
        SHL              R2, R8, R2, R0   # 0x5628
        SHL              R7, R8, R5, R0   # 0x562c
        ADDI             R7, R7, -1   # 0x5630
        MOVI48           R1, 8388608   # 0x5634
        OR               R8, R6, R1, R0   # 0x563a
        C_AND            R7, R8   # 0x563e
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5640
        ST_PRED_LOCAL    2, 228   # 0x5644
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5648
        ST_PRED_LOCAL    2, 232   # 0x564c
        MOVI             R7, 0   # 0x5650
        SHR              R2, R8, R5, R0   # 0x5654
        MOVI48           R8, 1065353216   # 0x5658
        ANDI             R5, R2, 1   # 0x565e
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5662
        ST_PRED_LOCAL    2, 236   # 0x5666
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x566a
        ST_PRED_LOCAL    2, 240   # 0x566e
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5672
        LD_PRED_LOCAL    4, 232   # 0x5676
        PAND             P1, 1, 2   # 0x567a
        LD_PRED_LOCAL    4, 236   # 0x567c
        POR              P1, 2, 1   # 0x5680
        LD_PRED_LOCAL    4, 228   # 0x5682
        PAND             P1, 2, 1   # 0x5686
        ADDI             R3, R3, -127   # 0x5688
        SHLI             R4, R3, 23   # 0x568c
        C_OR             R4, R6   # 0x5690
        LD_PRED_LOCAL    4, 224   # 0x5692
        POR              P1, 2, 1   # 0x5696
        C_ADD            R4, R8   # 0x5698
        ADDI_P           R2, 1, R2, 1   # 0x569a
        LD_PRED_LOCAL    2, 224   # 0x569e
        MOV_P            R2, 1, R7, R0, R0   # 0x56a2
        MOVI48           R1, 4294967169   # 0x56a6
        SETP_LT_NP       P1, R0, R1, R3   # 0x56ac
        MOV_P            R2, 1, R4, R0, R0   # 0x56b0
        MOVI             R1, 127   # 0x56b4
        SETP_LT_NP       P1, R0, R1, R3   # 0x56b8
        MOVI48           R4, 2139095040   # 0x56bc
        MOV_P            R2, 1, R4, R0, R0   # 0x56c2
        LD_LOCAL         R5, 92   # 0x56c6
        SETP_EQ_NP       P1, R0, R5, R4   # 0x56ca
        MOV_P            R2, 1, R7, R0, R0   # 0x56ce
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x56d2
        MOV_P            R2, 2, R7, R0, R0   # 0x56d6
        LD_LOCAL         R1, 24   # 0x56da
        LD_LOCAL         R3, 52   # 0x56de
        C_XOR            R1, R3   # 0x56e2
        MOVI48           R3, 2147483648   # 0x56e4
        C_AND            R1, R3   # 0x56ea
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x56ec
        MOV_P            R2, 2, R4, R0, R0   # 0x56f0
        SETP_EQ_NP       P2, R0, R0, R4   # 0x56f4
        MOV_P            R2, 2, R4, R0, R0   # 0x56f8
        C_OR             R2, R1   # 0x56fc
        SEL              R1, 1, R11, R2, R0   # 0x56fe
        MOV_P            R2, 2, R1, R0, R0   # 0x5702
        OR               R1, R0, R5, R0   # 0x5706
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x570a
        ST_PRED_LOCAL    2, 224   # 0x570e
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x5712
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x5716
        MOV_P            R2, 1, R11, R0, R0   # 0x571a
        MOV_P            R2, 2, R11, R0, R0   # 0x571e
        LD_PRED_LOCAL    2, 224   # 0x5722
        MOV_P            R2, 1, R11, R0, R0   # 0x5726
        LD_LOCAL         R0, 12   # 0x572a
        SETP_LT_F_NP     P1, R0, R2, R0   # 0x572e
        PXOR             P1, 1, 0   # 0x5732
        MOVI             R0, 3   # 0x5734
        BRA_PRED         1, L5744   # 0x5738
L573c:  ST_LOCAL         R2, 12   # 0x573c
        ST_LOCAL         R0, 48   # 0x5740
L5744:  LD_LOCAL         R0, 20   # 0x5744
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5748
        PXOR             P1, 1, 0   # 0x574c
        BRA_PRED         1, L5998   # 0x574e
        MOVI48           R0, 3212836864   # 0x5752
        LD_LOCAL         R1, 28   # 0x5758
        FSUB             R5, R0, R1, R0   # 0x575c
        MOVI48           R0, 8388608   # 0x5760
        LD_LOCAL         R12, 104   # 0x5766
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x576a
        ST_PRED_LOCAL    2, 224   # 0x576e
        MOVI48           R9, 8388608   # 0x5772
        LD_LOCAL         R0, 136   # 0x5778
        SEL              R3, 1, R0, R12, R0   # 0x577c
        AND              R1, R3, R14, R0   # 0x5780
        OR               R6, R1, R8, R0   # 0x5784
        RCP_F32          R1, R6, R0, R0   # 0x5788
        FNEG_F0          R2, R6, R0, R0   # 0x578c
        FFMA_F0          R4, R2, R1, R8   # 0x5790
        FFMA_ACC_F0      R1, R1, R4   # 0x5794
        C_MOV            R0, R5   # 0x5796
        ST_LOCAL         R0, 52   # 0x5798
        FABS_F0          R4, R0, R0, R0   # 0x579c
        C_FMUL           R4, R13   # 0x57a0
        FFMA_F0          R5, R2, R1, R8   # 0x57a2
        FFMA_F0          R7, R1, R5, R1   # 0x57a6
        AND              R1, R0, R11, R0   # 0x57aa
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x57ae
        ST_PRED_LOCAL    2, 228   # 0x57b2
        SEL              R5, 1, R4, R1, R0   # 0x57b6
        AND              R4, R5, R14, R0   # 0x57ba
        C_OR             R4, R8   # 0x57be
        FMUL             R8, R4, R7, R0   # 0x57c0
        FFMA_F0          R9, R2, R8, R4   # 0x57c4
        FFMA_F0          R7, R9, R7, R8   # 0x57c8
        ADDI             R8, R7, -1   # 0x57cc
        FSUB             R9, R7, R8, R0   # 0x57d0
        MOVI48           R0, 1056964608   # 0x57d4
        C_FMUL           R9, R0   # 0x57da
        FFMA_F0          R10, R2, R7, R4   # 0x57dc
        FFMA_F0          R6, R6, R9, R10   # 0x57e0
        ANDI             R9, R7, 1   # 0x57e4
        SETP_NE_NPI      P1, R0, R9, 0   # 0x57e8
        SEL              R9, 1, R8, R7, R0   # 0x57ec
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x57f0
        SEL              R9, 2, R9, R7, R0   # 0x57f4
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x57f8
        MOV_P            R9, 2, R8, R0, R0   # 0x57fc
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5800
        SEL              R6, 2, R9, R7, R0   # 0x5804
        ADDI             R8, R7, 1   # 0x5808
        FSUB             R7, R8, R7, R0   # 0x580c
        C_FMUL           R7, R0   # 0x5810
        SEL              R9, 1, R8, R6, R0   # 0x5812
        FFMA_F0          R7, R2, R7, R10   # 0x5816
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x581a
        MOVI48           R11, 2147483647   # 0x581e
        SEL              R9, 1, R9, R6, R0   # 0x5824
        MOVI             R0, 0   # 0x5828
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x582c
        MOV_P            R9, 1, R8, R0, R0   # 0x5830
        SETP_LT_F_NP     P1, R0, R0, R10   # 0x5834
        MOV_P            R6, 1, R9, R0, R0   # 0x5838
        SHRI             R3, R3, 23   # 0x583c
        MOVI             R10, 24   # 0x5840
        LD_PRED_LOCAL    2, 224   # 0x5844
        SEL              R7, 1, R10, R0, R0   # 0x5848
        SUB              R3, R7, R3, R0   # 0x584c
        SHRI             R5, R5, 23   # 0x5850
        LD_PRED_LOCAL    2, 228   # 0x5854
        SEL              R7, 1, R10, R0, R0   # 0x5858
        C_SUB            R5, R7   # 0x585c
        C_ADD            R3, R5   # 0x585e
        SHRI             R5, R6, 23   # 0x5860
        C_ADD            R3, R5   # 0x5864
        MOVI             R0, 1   # 0x5866
        SUB              R5, R0, R3, R0   # 0x586a
        SETP_LT_NP       P1, R0, R10, R5   # 0x586e
        ST_PRED_LOCAL    2, 224   # 0x5872
        MOV_P            R5, 1, R10, R0, R0   # 0x5876
        FFMA_ACC_F0      R4, R2, R6   # 0x587a
        C_AND            R6, R14   # 0x587c
        ADDI             R2, R5, -1   # 0x587e
        SHL              R2, R0, R2, R0   # 0x5882
        SHL              R7, R0, R5, R0   # 0x5886
        ADDI             R7, R7, -1   # 0x588a
        MOVI48           R0, 8388608   # 0x588e
        OR               R8, R6, R0, R0   # 0x5894
        C_AND            R7, R8   # 0x5898
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x589a
        ST_PRED_LOCAL    2, 228   # 0x589e
        SETP_EQ_NP       P1, R0, R7, R2   # 0x58a2
        ST_PRED_LOCAL    2, 232   # 0x58a6
        MOVI             R7, 0   # 0x58aa
        SHR              R2, R8, R5, R0   # 0x58ae
        MOVI48           R0, 1065353216   # 0x58b2
        ANDI             R5, R2, 1   # 0x58b8
        SETP_NE_NPI      P1, R0, R5, 0   # 0x58bc
        ST_PRED_LOCAL    2, 236   # 0x58c0
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x58c4
        ST_PRED_LOCAL    2, 240   # 0x58c8
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x58cc
        LD_PRED_LOCAL    4, 232   # 0x58d0
        PAND             P1, 1, 2   # 0x58d4
        LD_PRED_LOCAL    4, 236   # 0x58d6
        POR              P1, 2, 1   # 0x58da
        LD_PRED_LOCAL    4, 228   # 0x58dc
        PAND             P1, 2, 1   # 0x58e0
        ADDI             R3, R3, -127   # 0x58e2
        SHLI             R4, R3, 23   # 0x58e6
        C_OR             R4, R6   # 0x58ea
        LD_PRED_LOCAL    4, 224   # 0x58ec
        POR              P1, 2, 1   # 0x58f0
        C_ADD            R4, R0   # 0x58f2
        ADDI_P           R2, 1, R2, 1   # 0x58f4
        LD_PRED_LOCAL    2, 224   # 0x58f8
        MOV_P            R2, 1, R7, R0, R0   # 0x58fc
        MOVI48           R0, 4294967169   # 0x5900
        SETP_LT_NP       P1, R0, R0, R3   # 0x5906
        MOV_P            R2, 1, R4, R0, R0   # 0x590a
        MOVI             R0, 127   # 0x590e
        SETP_LT_NP       P1, R0, R0, R3   # 0x5912
        MOVI48           R4, 2139095040   # 0x5916
        MOV_P            R2, 1, R4, R0, R0   # 0x591c
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5920
        MOV_P            R2, 1, R7, R0, R0   # 0x5924
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5928
        MOV_P            R2, 2, R7, R0, R0   # 0x592c
        LD_LOCAL         R0, 20   # 0x5930
        LD_LOCAL         R3, 52   # 0x5934
        C_XOR            R0, R3   # 0x5938
        MOVI48           R3, 2147483648   # 0x593a
        C_AND            R0, R3   # 0x5940
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5942
        MOV_P            R2, 2, R4, R0, R0   # 0x5946
        SETP_EQ_NP       P2, R0, R1, R4   # 0x594a
        MOV_P            R2, 2, R4, R0, R0   # 0x594e
        C_OR             R0, R2   # 0x5952
        SEL              R2, 1, R11, R0, R0   # 0x5954
        MOV_P            R0, 2, R2, R0, R0   # 0x5958
        OR               R2, R1, R12, R0   # 0x595c
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5960
        ST_PRED_LOCAL    2, 224   # 0x5964
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5968
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x596c
        MOV_P            R0, 1, R11, R0, R0   # 0x5970
        MOV_P            R0, 2, R11, R0, R0   # 0x5974
        LD_PRED_LOCAL    2, 224   # 0x5978
        MOV_P            R0, 1, R11, R0, R0   # 0x597c
        MOVI             R1, 4   # 0x5980
        LD_LOCAL         R2, 12   # 0x5984
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x5988
        LD_LOCAL         R2, 48   # 0x598c
        BRA_PRED         1, L5bdc   # 0x5990
        BRA              L5be2   # 0x5994
L5998:  MOVI48           R0, 1082130432   # 0x5998
        LD_LOCAL         R1, 28   # 0x599e
        FSUB             R5, R0, R1, R0   # 0x59a2
        MOVI48           R0, 8388608   # 0x59a6
        LD_LOCAL         R12, 104   # 0x59ac
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x59b0
        ST_PRED_LOCAL    2, 224   # 0x59b4
        MOVI48           R9, 8388608   # 0x59b8
        LD_LOCAL         R0, 136   # 0x59be
        SEL              R3, 1, R0, R12, R0   # 0x59c2
        AND              R1, R3, R14, R0   # 0x59c6
        OR               R6, R1, R8, R0   # 0x59ca
        RCP_F32          R1, R6, R0, R0   # 0x59ce
        FNEG_F0          R2, R6, R0, R0   # 0x59d2
        FFMA_F0          R4, R2, R1, R8   # 0x59d6
        FFMA_ACC_F0      R1, R1, R4   # 0x59da
        C_MOV            R0, R5   # 0x59dc
        ST_LOCAL         R0, 52   # 0x59de
        FABS_F0          R4, R0, R0, R0   # 0x59e2
        C_FMUL           R4, R13   # 0x59e6
        FFMA_F0          R5, R2, R1, R8   # 0x59e8
        FFMA_F0          R7, R1, R5, R1   # 0x59ec
        AND              R1, R0, R11, R0   # 0x59f0
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x59f4
        ST_PRED_LOCAL    2, 228   # 0x59f8
        SEL              R5, 1, R4, R1, R0   # 0x59fc
        AND              R4, R5, R14, R0   # 0x5a00
        C_OR             R4, R8   # 0x5a04
        FMUL             R8, R4, R7, R0   # 0x5a06
        FFMA_F0          R9, R2, R8, R4   # 0x5a0a
        FFMA_F0          R7, R9, R7, R8   # 0x5a0e
        ADDI             R8, R7, -1   # 0x5a12
        FSUB             R9, R7, R8, R0   # 0x5a16
        MOVI48           R0, 1056964608   # 0x5a1a
        C_FMUL           R9, R0   # 0x5a20
        FFMA_F0          R10, R2, R7, R4   # 0x5a22
        FFMA_F0          R6, R6, R9, R10   # 0x5a26
        ANDI             R9, R7, 1   # 0x5a2a
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5a2e
        SEL              R9, 1, R8, R7, R0   # 0x5a32
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x5a36
        SEL              R9, 2, R9, R7, R0   # 0x5a3a
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x5a3e
        MOV_P            R9, 2, R8, R0, R0   # 0x5a42
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5a46
        SEL              R6, 2, R9, R7, R0   # 0x5a4a
        ADDI             R8, R7, 1   # 0x5a4e
        FSUB             R7, R8, R7, R0   # 0x5a52
        C_FMUL           R7, R0   # 0x5a56
        SEL              R9, 1, R8, R6, R0   # 0x5a58
        FFMA_F0          R7, R2, R7, R10   # 0x5a5c
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5a60
        MOVI48           R11, 2147483647   # 0x5a64
        SEL              R9, 1, R9, R6, R0   # 0x5a6a
        MOVI             R0, 0   # 0x5a6e
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x5a72
        MOV_P            R9, 1, R8, R0, R0   # 0x5a76
        SETP_LT_F_NP     P1, R0, R0, R10   # 0x5a7a
        MOV_P            R6, 1, R9, R0, R0   # 0x5a7e
        SHRI             R3, R3, 23   # 0x5a82
        MOVI             R10, 24   # 0x5a86
        LD_PRED_LOCAL    2, 224   # 0x5a8a
        SEL              R7, 1, R10, R0, R0   # 0x5a8e
        SUB              R3, R7, R3, R0   # 0x5a92
        SHRI             R5, R5, 23   # 0x5a96
        LD_PRED_LOCAL    2, 228   # 0x5a9a
        SEL              R7, 1, R10, R0, R0   # 0x5a9e
        C_SUB            R5, R7   # 0x5aa2
        C_ADD            R3, R5   # 0x5aa4
        SHRI             R5, R6, 23   # 0x5aa6
        C_ADD            R3, R5   # 0x5aaa
        MOVI             R0, 1   # 0x5aac
        SUB              R5, R0, R3, R0   # 0x5ab0
        SETP_LT_NP       P1, R0, R10, R5   # 0x5ab4
        ST_PRED_LOCAL    2, 224   # 0x5ab8
        MOV_P            R5, 1, R10, R0, R0   # 0x5abc
        FFMA_ACC_F0      R4, R2, R6   # 0x5ac0
        C_AND            R6, R14   # 0x5ac2
        ADDI             R2, R5, -1   # 0x5ac4
        SHL              R2, R0, R2, R0   # 0x5ac8
        SHL              R7, R0, R5, R0   # 0x5acc
        ADDI             R7, R7, -1   # 0x5ad0
        MOVI48           R0, 8388608   # 0x5ad4
        OR               R8, R6, R0, R0   # 0x5ada
        C_AND            R7, R8   # 0x5ade
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x5ae0
        ST_PRED_LOCAL    2, 228   # 0x5ae4
        SETP_EQ_NP       P1, R0, R7, R2   # 0x5ae8
        ST_PRED_LOCAL    2, 232   # 0x5aec
        MOVI             R7, 0   # 0x5af0
        SHR              R2, R8, R5, R0   # 0x5af4
        MOVI48           R0, 1065353216   # 0x5af8
        ANDI             R5, R2, 1   # 0x5afe
        SETP_NE_NPI      P1, R0, R5, 0   # 0x5b02
        ST_PRED_LOCAL    2, 236   # 0x5b06
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5b0a
        ST_PRED_LOCAL    2, 240   # 0x5b0e
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x5b12
        LD_PRED_LOCAL    4, 232   # 0x5b16
        PAND             P1, 1, 2   # 0x5b1a
        LD_PRED_LOCAL    4, 236   # 0x5b1c
        POR              P1, 2, 1   # 0x5b20
        LD_PRED_LOCAL    4, 228   # 0x5b22
        PAND             P1, 2, 1   # 0x5b26
        ADDI             R3, R3, -127   # 0x5b28
        SHLI             R4, R3, 23   # 0x5b2c
        C_OR             R4, R6   # 0x5b30
        LD_PRED_LOCAL    4, 224   # 0x5b32
        POR              P1, 2, 1   # 0x5b36
        C_ADD            R4, R0   # 0x5b38
        ADDI_P           R2, 1, R2, 1   # 0x5b3a
        LD_PRED_LOCAL    2, 224   # 0x5b3e
        MOV_P            R2, 1, R7, R0, R0   # 0x5b42
        MOVI48           R0, 4294967169   # 0x5b46
        SETP_LT_NP       P1, R0, R0, R3   # 0x5b4c
        MOV_P            R2, 1, R4, R0, R0   # 0x5b50
        MOVI             R0, 127   # 0x5b54
        SETP_LT_NP       P1, R0, R0, R3   # 0x5b58
        MOVI48           R4, 2139095040   # 0x5b5c
        MOV_P            R2, 1, R4, R0, R0   # 0x5b62
        SETP_EQ_NP       P1, R0, R12, R4   # 0x5b66
        MOV_P            R2, 1, R7, R0, R0   # 0x5b6a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x5b6e
        MOV_P            R2, 2, R7, R0, R0   # 0x5b72
        LD_LOCAL         R0, 20   # 0x5b76
        LD_LOCAL         R3, 52   # 0x5b7a
        C_XOR            R0, R3   # 0x5b7e
        MOVI48           R3, 2147483648   # 0x5b80
        C_AND            R0, R3   # 0x5b86
        SETP_EQ_NPI      P2, R0, R12, 0   # 0x5b88
        MOV_P            R2, 2, R4, R0, R0   # 0x5b8c
        SETP_EQ_NP       P2, R0, R1, R4   # 0x5b90
        MOV_P            R2, 2, R4, R0, R0   # 0x5b94
        C_OR             R0, R2   # 0x5b98
        SEL              R2, 1, R11, R0, R0   # 0x5b9a
        MOV_P            R0, 2, R2, R0, R0   # 0x5b9e
        OR               R2, R1, R12, R0   # 0x5ba2
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x5ba6
        ST_PRED_LOCAL    2, 224   # 0x5baa
        SETP_LT_U_NP     P2, R0, R4, R12   # 0x5bae
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5bb2
        MOV_P            R0, 1, R11, R0, R0   # 0x5bb6
        MOV_P            R0, 2, R11, R0, R0   # 0x5bba
        LD_PRED_LOCAL    2, 224   # 0x5bbe
        MOV_P            R0, 1, R11, R0, R0   # 0x5bc2
        LD_LOCAL         R1, 12   # 0x5bc6
        SETP_LT_F_NP     P1, R0, R0, R1   # 0x5bca
        PXOR             P1, 1, 0   # 0x5bce
        MOVI             R1, 5   # 0x5bd0
        LD_LOCAL         R2, 48   # 0x5bd4
        BRA_PRED         1, L5be2   # 0x5bd8
L5bdc:  ST_LOCAL         R0, 12   # 0x5bdc
        C_MOV            R2, R1   # 0x5be0
L5be2:  MOVI             R0, 2   # 0x5be2
        SETP_LT_NP       P1, R0, R0, R2   # 0x5be6
        LD_LOCAL         R4, 96   # 0x5bea
        LD_LOCAL         R5, 100   # 0x5bee
        LD_LOCAL         R7, 120   # 0x5bf2
        LD_LOCAL         R0, 88   # 0x5bf6
        ST_LOCAL         R0, 88   # 0x5bfa
        LD_LOCAL         R1, 112   # 0x5bfe
        LD_LOCAL         R9, 24   # 0x5c02
        BRA_PRED         1, L5c30   # 0x5c06
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5c0a
        LD_LOCAL         R0, 16   # 0x5c0e
        BRA_PRED         1, L5c6e   # 0x5c12
        SETP_EQ_NPI      P1, R0, R2, 1   # 0x5c16
        BRA_PRED         1, L5cb0   # 0x5c1a
        C_MOV            R12, R2   # 0x5c1e
        SETP_EQ_NPI      P1, R0, R2, 2   # 0x5c20
        BRA_PRED         5, L5cfa   # 0x5c24
        MOVI48           R4, 1065353216   # 0x5c28
        C_BRA            L5c9a   # 0x5c2e
L5c30:  SETP_EQ_NPI      P1, R0, R2, 3   # 0x5c30
        LD_LOCAL         R0, 16   # 0x5c34
        BRA_PRED         1, L5c92   # 0x5c38
        SETP_EQ_NPI      P1, R0, R2, 4   # 0x5c3c
        BRA_PRED         1, L5cd6   # 0x5c40
        C_MOV            R12, R2   # 0x5c44
        SETP_EQ_NPI      P1, R0, R2, 5   # 0x5c46
        BRA_PRED         5, L5cfa   # 0x5c4a
        MOVI48           R5, 3212836864   # 0x5c4e
        MOVI             R0, 0   # 0x5c54
        ST_LOCAL         R0, 88   # 0x5c58
        MOVI             R1, 0   # 0x5c5c
        ST_LOCAL         R0, 148   # 0x5c60
        MOVI             R7, 0   # 0x5c64
        MOVI             R4, 0   # 0x5c68
        C_BRA            L5cfa   # 0x5c6c
L5c6e:  C_MOV            R12, R2   # 0x5c6e
        MOVI             R4, 0   # 0x5c70
        MOVI48           R7, 1065353216   # 0x5c74
        MOVI48           R1, 1048576000   # 0x5c7a
        MOVI48           R0, 1061158912   # 0x5c80
        ST_LOCAL         R0, 88   # 0x5c86
        MOVI48           R0, 1048576000   # 0x5c8a
        C_BRA            L5ccc   # 0x5c90
L5c92:  C_MOV            R12, R2   # 0x5c92
        MOVI48           R4, 3212836864   # 0x5c94
L5c9a:  MOVI             R7, 0   # 0x5c9a
        MOVI48           R0, 1061158912   # 0x5c9e
        ST_LOCAL         R0, 88   # 0x5ca4
        MOVI48           R1, 1061158912   # 0x5ca8
        C_BRA            L5ccc   # 0x5cae
L5cb0:  C_MOV            R12, R2   # 0x5cb0
        MOVI             R4, 0   # 0x5cb2
        MOVI48           R7, 3212836864   # 0x5cb6
        MOVI48           R1, 1061158912   # 0x5cbc
        MOVI48           R0, 1048576000   # 0x5cc2
        ST_LOCAL         R0, 88   # 0x5cc8
L5ccc:  ST_LOCAL         R0, 148   # 0x5ccc
        MOVI             R5, 0   # 0x5cd0
        C_BRA            L5cfa   # 0x5cd4
L5cd6:  C_MOV            R12, R2   # 0x5cd6
        MOVI48           R5, 1065353216   # 0x5cd8
        MOVI             R7, 0   # 0x5cde
        MOVI48           R0, 1061158912   # 0x5ce2
        ST_LOCAL         R0, 88   # 0x5ce8
        MOVI48           R1, 1061158912   # 0x5cec
        ST_LOCAL         R0, 148   # 0x5cf2
        MOVI             R4, 0   # 0x5cf6
L5cfa:  LD_LOCAL         R0, 28   # 0x5cfa
        LD_LOCAL         R2, 20   # 0x5cfe
        LD_LOCAL         R8, 12   # 0x5d02
        FFMA_F0          R6, R2, R8, R0   # 0x5d06
        LD_LOCAL         R0, 32   # 0x5d0a
        C_MOV            R3, R9   # 0x5d0e
        FFMA_F0          R9, R9, R8, R0   # 0x5d10
        LD_LOCAL         R0, 36   # 0x5d14
        LD_LOCAL         R2, 16   # 0x5d18
        FFMA_F0          R8, R2, R8, R0   # 0x5d1c
        MOVI48           R0, 4294967295   # 0x5d20
        SETP_LT_NP       P1, R0, R0, R12   # 0x5d26
        ST_LOCAL         R8, 52   # 0x5d2a
        ST_LOCAL         R9, 56   # 0x5d2e
        ST_LOCAL         R6, 48   # 0x5d32
        BRA_PRED         5, L5d5e   # 0x5d36
        MOVI             R0, 0   # 0x5d3a
        ST_LOCAL         R0, 60   # 0x5d3e
        MOVI             R2, 0   # 0x5d42
        MOVI             R11, 0   # 0x5d46
        MOVI             R10, 0   # 0x5d4a
        C_MOV            R12, R7   # 0x5d4e
        MOVI             R7, 0   # 0x5d50
        C_MOV            R6, R1   # 0x5d54
        LD_LOCAL         R1, 16   # 0x5d56
        BRA              L6050   # 0x5d5a
L5d5e:  MOVI             R0, 2   # 0x5d5e
        LD_GLOBAL        R0, R0, 28   # 0x5d62
        LD_LOCAL         R1, 40   # 0x5d66
        ST_LOCAL         R1, 40   # 0x5d6a
        MULI             R1, R1, 40   # 0x5d6e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x5d72
        FSUB             R3, R6, R2, R0   # 0x5d76
        ST_LOCAL         R3, 100   # 0x5d7a
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x5d7e
        FSUB             R4, R9, R2, R0   # 0x5d82
        ST_LOCAL         R4, 96   # 0x5d86
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x5d8a
        FSUB             R2, R8, R2, R0   # 0x5d8e
        ST_LOCAL         R2, 12   # 0x5d92
        FMUL             R2, R2, R2, R0   # 0x5d96
        FFMA_ACC_F0      R2, R4, R4   # 0x5d9a
        FFMA_ACC_F0      R2, R3, R3   # 0x5d9c
        FMUL             R3, R2, R13, R0   # 0x5d9e
        MOVI48           R4, 8388608   # 0x5da2
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x5da8
        MOVI48           R14, 8388608   # 0x5dac
        SEL              R3, 1, R3, R2, R0   # 0x5db2
        MOVI             R4, 0   # 0x5db6
        SEL              R5, 1, R10, R4, R0   # 0x5dba
        SHRI             R6, R3, 23   # 0x5dbe
        SUB              R5, R6, R5, R0   # 0x5dc2
        MOVI48           R4, 8388607   # 0x5dc6
        C_AND            R3, R4   # 0x5dcc
        ADDI             R5, R5, -127   # 0x5dce
        ANDI             R6, R5, 1   # 0x5dd2
        SHLI             R6, R6, 23   # 0x5dd6
        C_OR             R3, R6   # 0x5dda
        MOVI48           R4, 1065353216   # 0x5ddc
        C_ADD            R3, R4   # 0x5de2
        RSQRT_F32        R6, R3, R0, R0   # 0x5de4
        FMUL             R7, R3, R6, R0   # 0x5de8
        MOVI48           R9, 1056964608   # 0x5dec
        C_FMUL           R6, R9   # 0x5df2
        FNEG_F0          R8, R7, R0, R0   # 0x5df4
        FFMA_F0          R8, R8, R6, R9   # 0x5df8
        MOVI48           R12, 1056964608   # 0x5dfc
        FFMA_ACC_F0      R7, R7, R8   # 0x5e02
        FNEG_F0          R9, R7, R0, R0   # 0x5e04
        FFMA_ACC_F0      R3, R9, R7   # 0x5e08
        FFMA_ACC_F0      R6, R6, R8   # 0x5e0a
        FFMA_F0          R3, R3, R6, R7   # 0x5e0c
        ANDI             R5, R5, 1022   # 0x5e10
        SHLI             R5, R5, 22   # 0x5e14
        C_ADD            R5, R3   # 0x5e18
        MOVI48           R7, 2139095040   # 0x5e1a
        SETP_EQ_NP       P1, R0, R2, R7   # 0x5e20
        MOV_P            R5, 1, R2, R0, R0   # 0x5e24
        AND              R3, R2, R11, R0   # 0x5e28
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x5e2c
        MOV_P            R5, 1, R2, R0, R0   # 0x5e30
        SETP_LT_NPI      P1, R0, R2, 0   # 0x5e34
        SEL              R2, 1, R11, R5, R0   # 0x5e38
        SETP_NE_NPI      P1, R0, R3, 0   # 0x5e3c
        MOV_P            R5, 1, R2, R0, R0   # 0x5e40
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x5e44
        MOV_P            R5, 1, R11, R0, R0   # 0x5e48
        AND              R2, R5, R11, R0   # 0x5e4c
        FMUL             R3, R2, R13, R0   # 0x5e50
        SETP_LT_U_NP     P1, R0, R2, R14   # 0x5e54
        ST_PRED_LOCAL    2, 224   # 0x5e58
        SEL              R6, 1, R3, R2, R0   # 0x5e5c
        MOVI48           R3, 8388607   # 0x5e60
        C_AND            R3, R6   # 0x5e66
        OR               R7, R3, R4, R0   # 0x5e68
        RCP_F32          R8, R7, R0, R0   # 0x5e6c
        FNEG_F0          R3, R7, R0, R0   # 0x5e70
        FFMA_F0          R9, R3, R8, R4   # 0x5e74
        FFMA_ACC_F0      R8, R8, R9   # 0x5e78
        FFMA_F0          R9, R3, R8, R4   # 0x5e7a
        FFMA_ACC_F0      R8, R8, R9   # 0x5e7e
        FFMA_F0          R9, R3, R8, R4   # 0x5e80
        FFMA_ACC_F0      R8, R9, R8   # 0x5e84
        ADDI             R9, R8, -1   # 0x5e86
        MOVI             R14, 24   # 0x5e8a
        FSUB             R10, R8, R9, R0   # 0x5e8e
        C_FMUL           R10, R12   # 0x5e92
        FFMA_F0          R11, R3, R8, R4   # 0x5e94
        FFMA_F0          R7, R7, R10, R11   # 0x5e98
        ANDI             R10, R8, 1   # 0x5e9c
        SETP_NE_NPI      P2, R0, R10, 0   # 0x5ea0
        SEL              R10, 2, R9, R8, R0   # 0x5ea4
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x5ea8
        SEL              R10, 1, R10, R8, R0   # 0x5eac
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x5eb0
        MOV_P            R10, 1, R9, R0, R0   # 0x5eb4
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x5eb8
        SEL              R7, 1, R10, R8, R0   # 0x5ebc
        ADDI             R9, R8, 1   # 0x5ec0
        FSUB             R8, R9, R8, R0   # 0x5ec4
        MOVI48           R10, 1056964608   # 0x5ec8
        C_FMUL           R8, R10   # 0x5ece
        SEL              R10, 2, R9, R7, R0   # 0x5ed0
        FFMA_F0          R8, R3, R8, R11   # 0x5ed4
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x5ed8
        SEL              R10, 1, R10, R7, R0   # 0x5edc
        MOVI             R12, 0   # 0x5ee0
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x5ee4
        MOV_P            R10, 1, R9, R0, R0   # 0x5ee8
        MOVI             R8, 0   # 0x5eec
        SETP_LT_F_NP     P1, R0, R8, R11   # 0x5ef0
        MOV_P            R7, 1, R10, R0, R0   # 0x5ef4
        SHRI             R6, R6, 23   # 0x5ef8
        MOVI             R8, 0   # 0x5efc
        LD_PRED_LOCAL    2, 224   # 0x5f00
        SEL              R8, 1, R14, R8, R0   # 0x5f04
        SUB              R6, R8, R6, R0   # 0x5f08
        SHRI             R8, R7, 23   # 0x5f0c
        C_ADD            R6, R8   # 0x5f10
        MOVI48           R8, 4294967170   # 0x5f12
        C_SUB            R8, R6   # 0x5f18
        SETP_LT_NP       P1, R0, R14, R8   # 0x5f1a
        ST_PRED_LOCAL    2, 224   # 0x5f1e
        MOV_P            R8, 1, R14, R0, R0   # 0x5f22
        FFMA_F0          R9, R3, R7, R4   # 0x5f26
        MOVI48           R3, 8388607   # 0x5f2a
        C_AND            R7, R3   # 0x5f30
        ADDI             R3, R8, -1   # 0x5f32
        MOVI             R11, 1   # 0x5f36
        SHL              R10, R11, R3, R0   # 0x5f3a
        C_SHL            R11, R8   # 0x5f3e
        MOVI48           R3, 8388608   # 0x5f40
        OR               R12, R7, R3, R0   # 0x5f46
        MOVI48           R14, 8388607   # 0x5f4a
        SHR              R3, R12, R8, R0   # 0x5f50
        ADDI             R8, R11, -1   # 0x5f54
        C_AND            R8, R12   # 0x5f58
        SETP_LT_U_NP     P1, R0, R10, R8   # 0x5f5a
        ST_PRED_LOCAL    2, 228   # 0x5f5e
        MOVI48           R11, 2147483647   # 0x5f62
        SETP_EQ_NP       P1, R0, R8, R10   # 0x5f68
        ST_PRED_LOCAL    2, 232   # 0x5f6c
        SHLI             R8, R6, 23   # 0x5f70
        C_OR             R7, R8   # 0x5f74
        ANDI             R8, R3, 1   # 0x5f76
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5f7a
        ST_PRED_LOCAL    2, 236   # 0x5f7e
        MOVI             R8, 0   # 0x5f82
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x5f86
        ST_PRED_LOCAL    2, 240   # 0x5f8a
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x5f8e
        LD_PRED_LOCAL    4, 232   # 0x5f92
        PAND             P1, 1, 2   # 0x5f96
        LD_PRED_LOCAL    4, 236   # 0x5f98
        POR              P1, 2, 1   # 0x5f9c
        LD_PRED_LOCAL    4, 228   # 0x5f9e
        PAND             P1, 2, 1   # 0x5fa2
        C_ADD            R7, R4   # 0x5fa4
        LD_PRED_LOCAL    4, 224   # 0x5fa6
        POR              P1, 2, 1   # 0x5faa
        ADDI_P           R3, 1, R3, 1   # 0x5fac
        MOVI             R4, 0   # 0x5fb0
        LD_PRED_LOCAL    2, 224   # 0x5fb4
        MOV_P            R3, 1, R4, R0, R0   # 0x5fb8
        MOVI48           R4, 4294967169   # 0x5fbc
        SETP_LT_NP       P1, R0, R4, R6   # 0x5fc2
        MOV_P            R3, 1, R7, R0, R0   # 0x5fc6
        MOVI             R7, 0   # 0x5fca
        MOVI             R4, 127   # 0x5fce
        SETP_LT_NP       P1, R0, R4, R6   # 0x5fd2
        LD_LOCAL         R4, 96   # 0x5fd6
        MOVI48           R8, 2139095040   # 0x5fda
        MOV_P            R3, 1, R8, R0, R0   # 0x5fe0
        SETP_EQ_NP       P1, R0, R2, R8   # 0x5fe4
        MOV_P            R3, 1, R7, R0, R0   # 0x5fe8
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5fec
        MOV_P            R3, 1, R8, R0, R0   # 0x5ff0
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x5ff4
        MOVI48           R2, 2147483648   # 0x5ff8
        C_AND            R2, R5   # 0x5ffe
        LD_LOCAL         R5, 100   # 0x6000
        OR               R12, R3, R2, R0   # 0x6004
        MOV_P            R12, 1, R11, R0, R0   # 0x6008
        LD_LOCAL         R2, 40   # 0x600c
        C_SHLI           R2, 2   # 0x6010
        ADDI             R3, R2, 2560   # 0x6012
        LD_GLOBAL_IDX    R10, R0, R1, 0, 36   # 0x6016
        LD_GLOBAL_IDX    R11, R0, R1, 0, 32   # 0x601a
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x601e
        LD_GLOBAL_IDX    R6, R0, R1, 0, 24   # 0x6022
        ST_LOCAL         R6, 148   # 0x6026
        LD_GLOBAL_IDX    R6, R0, R1, 0, 20   # 0x602a
        LD_GLOBAL_IDX    R1, R0, R1, 0, 16   # 0x602e
        ST_LOCAL         R1, 88   # 0x6032
        LD_LOCAL         R1, 16   # 0x6036
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x603a
        ST_LOCAL         R0, 60   # 0x603e
        LD_LOCAL         R3, 24   # 0x6042
        C_FMUL           R5, R12   # 0x6046
        C_FMUL           R4, R12   # 0x6048
        LD_LOCAL         R0, 12   # 0x604a
        C_FMUL           R12, R0   # 0x604e
L6050:  LD_LOCAL         R0, 156   # 0x6050
        C_FMUL           R11, R0   # 0x6054
        ST_LOCAL         R11, 40   # 0x6056
        LD_LOCAL         R0, 160   # 0x605a
        FMUL             R8, R0, R2, R0   # 0x605e
        LD_LOCAL         R0, 152   # 0x6062
        C_FMUL           R10, R0   # 0x6066
        ST_LOCAL         R10, 12   # 0x6068
        SETP_LT_F_NP     P1, R0, R7, R2   # 0x606c
        MOVI             R10, 2   # 0x6070
        ST_LOCAL         R4, 96   # 0x6074
        ST_LOCAL         R5, 100   # 0x6078
        ST_LOCAL         R12, 120   # 0x607c
        BRA_PRED         5, L6094   # 0x6080
        LD_LOCAL         R3, 124   # 0x6084
        LD_LOCAL         R4, 128   # 0x6088
        LD_LOCAL         R5, 132   # 0x608c
        BRA              L7592   # 0x6090
L6094:  C_MOV            R11, R6   # 0x6094
        FMUL             R0, R1, R12, R0   # 0x6096
        C_MOV            R10, R3   # 0x609a
        FFMA_ACC_F0      R0, R4, R3   # 0x609c
        LD_LOCAL         R1, 20   # 0x609e
        FFMA_F0          R3, R5, R1, R0   # 0x60a2
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x60a6
        FNEG_F0          R9, R5, R0, R0   # 0x60aa
        MOV_P            R9, 1, R5, R0, R0   # 0x60ae
        FNEG_F0          R1, R4, R0, R0   # 0x60b2
        MOV_P            R1, 1, R4, R0, R0   # 0x60b6
        FNEG_F0          R6, R12, R0, R0   # 0x60ba
        MOV_P            R6, 1, R12, R0, R0   # 0x60be
        LD_LOCAL         R2, 116   # 0x60c2
        SETP_LT_U_NPI    P1, R0, R2, 3   # 0x60c6
        MOVI48           R0, 2147483647   # 0x60ca
        LD_LOCAL         R7, 88   # 0x60d0
        ST_LOCAL         R1, 64   # 0x60d4
        ST_LOCAL         R9, 68   # 0x60d8
        BRA_PRED         1, L6326   # 0x60dc
        ST_LOCAL         R3, 80   # 0x60e0
        LD_LOCAL         R1, 148   # 0x60e4
        C_MOV            R9, R11   # 0x60e8
        SETP_LT_F_NP     P1, R0, R1, R9   # 0x60ea
        SEL              R4, 1, R9, R1, R0   # 0x60ee
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x60f2
        SEL              R2, 1, R7, R4, R0   # 0x60f6
        SETP_LT_F_NP     P1, R0, R9, R7   # 0x60fa
        MOV_P            R4, 1, R2, R0, R0   # 0x60fe
        LD_LOCAL         R3, 164   # 0x6102
        SHLI             R2, R3, 13   # 0x6106
        C_XOR            R2, R3   # 0x610a
        SHRI             R3, R2, 17   # 0x610c
        C_XOR            R2, R3   # 0x6110
        SHLI             R3, R2, 5   # 0x6112
        C_XOR            R2, R3   # 0x6116
        ST_LOCAL         R2, 164   # 0x6118
        SHRI             R2, R2, 8   # 0x611c
        CVT_F32_U32      R5, R2, R0, R0   # 0x6120
        MOVI48           R2, 864026624   # 0x6124
        C_FMUL           R5, R2   # 0x612a
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x612c
        BRA_PRED         1, L632c   # 0x6130
        FABS_F0          R3, R4, R0, R0   # 0x6134
        C_FMUL           R3, R13   # 0x6138
        AND              R2, R4, R0, R0   # 0x613a
        MOVI48           R10, 8388608   # 0x613e
        C_MOV            R0, R7   # 0x6144
        SETP_LT_U_NP     P1, R0, R2, R10   # 0x6146
        ST_PRED_LOCAL    2, 224   # 0x614a
        SEL              R7, 1, R3, R2, R0   # 0x614e
        AND              R3, R7, R14, R0   # 0x6152
        ST_LOCAL         R0, 88   # 0x6156
        ST_LOCAL         R6, 76   # 0x615a
        MOVI48           R6, 1065353216   # 0x615e
        ST_LOCAL         R8, 72   # 0x6164
        OR               R8, R3, R6, R0   # 0x6168
        ST_LOCAL         R9, 112   # 0x616c
        RCP_F32          R9, R8, R0, R0   # 0x6170
        FNEG_F0          R3, R8, R0, R0   # 0x6174
        FFMA_F0          R10, R3, R9, R6   # 0x6178
        FFMA_ACC_F0      R9, R9, R10   # 0x617c
        FFMA_F0          R10, R3, R9, R6   # 0x617e
        FFMA_ACC_F0      R9, R9, R10   # 0x6182
        FFMA_F0          R10, R3, R9, R6   # 0x6184
        FFMA_ACC_F0      R9, R10, R9   # 0x6188
        ADDI             R10, R9, -1   # 0x618a
        FSUB             R11, R9, R10, R0   # 0x618e
        MOVI48           R0, 1056964608   # 0x6192
        C_FMUL           R11, R0   # 0x6198
        FFMA_F0          R12, R3, R9, R6   # 0x619a
        FFMA_F0          R8, R8, R11, R12   # 0x619e
        ANDI             R11, R9, 1   # 0x61a2
        SETP_NE_NPI      P2, R0, R11, 0   # 0x61a6
        SEL              R11, 2, R10, R9, R0   # 0x61aa
        SETP_EQ_F_NPI    P1, R0, R8, 0   # 0x61ae
        SEL              R11, 1, R11, R9, R0   # 0x61b2
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x61b6
        MOV_P            R11, 1, R10, R0, R0   # 0x61ba
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x61be
        SEL              R8, 1, R11, R9, R0   # 0x61c2
        ADDI             R10, R9, 1   # 0x61c6
        FSUB             R9, R10, R9, R0   # 0x61ca
        C_FMUL           R9, R0   # 0x61ce
        SEL              R11, 2, R10, R8, R0   # 0x61d0
        FFMA_F0          R9, R3, R9, R12   # 0x61d4
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x61d8
        SEL              R11, 1, R11, R8, R0   # 0x61dc
        MOVI             R13, 0   # 0x61e0
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x61e4
        MOV_P            R11, 1, R10, R0, R0   # 0x61e8
        MOVI             R9, 0   # 0x61ec
        SETP_LT_F_NP     P1, R0, R9, R12   # 0x61f0
        MOV_P            R8, 1, R11, R0, R0   # 0x61f4
        SHRI             R7, R7, 23   # 0x61f8
        MOVI             R10, 0   # 0x61fc
        MOVI             R12, 24   # 0x6200
        LD_PRED_LOCAL    2, 224   # 0x6204
        SEL              R9, 1, R12, R10, R0   # 0x6208
        SUB              R7, R9, R7, R0   # 0x620c
        SHRI             R9, R8, 23   # 0x6210
        C_ADD            R7, R9   # 0x6214
        MOVI48           R9, 4294967170   # 0x6216
        C_SUB            R9, R7   # 0x621c
        SETP_LT_NP       P1, R0, R12, R9   # 0x621e
        ST_PRED_LOCAL    2, 224   # 0x6222
        MOV_P            R9, 1, R12, R0, R0   # 0x6226
        FFMA_F0          R11, R3, R8, R6   # 0x622a
        C_AND            R8, R14   # 0x622e
        ADDI             R3, R9, -1   # 0x6230
        MOVI             R13, 1   # 0x6234
        SHL              R12, R13, R3, R0   # 0x6238
        C_SHL            R13, R9   # 0x623c
        MOVI48           R0, 8388608   # 0x623e
        OR               R14, R8, R0, R0   # 0x6244
        SHR              R3, R14, R9, R0   # 0x6248
        ADDI             R9, R13, -1   # 0x624c
        C_AND            R9, R14   # 0x6250
        MOVI48           R14, 8388607   # 0x6252
        SETP_LT_U_NP     P1, R0, R12, R9   # 0x6258
        ST_PRED_LOCAL    2, 228   # 0x625c
        MOVI48           R13, 1266679808   # 0x6260
        SETP_EQ_NP       P1, R0, R9, R12   # 0x6266
        ST_PRED_LOCAL    2, 232   # 0x626a
        LD_LOCAL         R12, 120   # 0x626e
        SHLI             R9, R7, 23   # 0x6272
        C_OR             R8, R9   # 0x6276
        ANDI             R9, R3, 1   # 0x6278
        SETP_NE_NPI      P1, R0, R9, 0   # 0x627c
        ST_PRED_LOCAL    2, 236   # 0x6280
        MOVI             R9, 0   # 0x6284
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x6288
        ST_PRED_LOCAL    2, 240   # 0x628c
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x6290
        MOVI48           R0, 2147483647   # 0x6294
        LD_PRED_LOCAL    4, 232   # 0x629a
        PAND             P1, 1, 2   # 0x629e
        LD_PRED_LOCAL    4, 236   # 0x62a0
        POR              P1, 2, 1   # 0x62a4
        LD_PRED_LOCAL    4, 228   # 0x62a6
        PAND             P1, 2, 1   # 0x62aa
        C_ADD            R8, R6   # 0x62ac
        LD_PRED_LOCAL    4, 224   # 0x62ae
        POR              P1, 2, 1   # 0x62b2
        ADDI_P           R3, 1, R3, 1   # 0x62b4
        LD_PRED_LOCAL    2, 224   # 0x62b8
        MOV_P            R3, 1, R10, R0, R0   # 0x62bc
        MOVI48           R6, 4294967169   # 0x62c0
        SETP_LT_NP       P1, R0, R6, R7   # 0x62c6
        LD_LOCAL         R11, 112   # 0x62ca
        MOV_P            R3, 1, R8, R0, R0   # 0x62ce
        LD_LOCAL         R8, 72   # 0x62d2
        MOVI             R6, 127   # 0x62d6
        SETP_LT_NP       P1, R0, R6, R7   # 0x62da
        MOVI48           R6, 2139095040   # 0x62de
        MOV_P            R3, 1, R6, R0, R0   # 0x62e4
        SETP_EQ_NP       P1, R0, R2, R6   # 0x62e8
        MOVI             R7, 0   # 0x62ec
        ST_LOCAL         R7, 92   # 0x62f0
        MOV_P            R3, 1, R10, R0, R0   # 0x62f4
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x62f8
        MOV_P            R3, 1, R6, R0, R0   # 0x62fc
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x6300
        LD_LOCAL         R6, 76   # 0x6304
        LD_LOCAL         R7, 88   # 0x6308
        MOVI48           R2, 2147483648   # 0x630c
        C_AND            R2, R4   # 0x6312
        C_OR             R2, R3   # 0x6314
        MOV_P            R2, 1, R0, R0, R0   # 0x6316
        C_FMUL           R7, R2   # 0x631a
        C_FMUL           R11, R2   # 0x631c
        C_FMUL           R1, R2   # 0x631e
        ST_LOCAL         R1, 148   # 0x6320
        C_BRA            L6334   # 0x6324
L6326:  LD_LOCAL         R9, 48   # 0x6326
        C_BRA            L6350   # 0x632a
L632c:  MOVI             R0, 2   # 0x632c
        ST_LOCAL         R0, 92   # 0x6330
L6334:  LD_LOCAL         R9, 48   # 0x6334
        SETP_LE_F_NP     P1, R0, R4, R5   # 0x6338
        LD_LOCAL         R4, 96   # 0x633c
        LD_LOCAL         R5, 100   # 0x6340
        LD_LOCAL         R10, 24   # 0x6344
        LD_LOCAL         R3, 80   # 0x6348
        BRA_PRED         1, L6b18   # 0x634c
L6350:  LD_LOCAL         R2, 152   # 0x6350
        LD_LOCAL         R1, 148   # 0x6354
        C_FMUL           R2, R1   # 0x6358
        ST_LOCAL         R2, 152   # 0x635a
        LD_LOCAL         R2, 156   # 0x635e
        C_FMUL           R2, R11   # 0x6362
        ST_LOCAL         R2, 156   # 0x6364
        LD_LOCAL         R2, 160   # 0x6368
        C_FMUL           R2, R7   # 0x636c
        ST_LOCAL         R2, 160   # 0x636e
        LD_LOCAL         R0, 60   # 0x6372
        SETP_EQ_NPI      P1, R0, R0, 1   # 0x6376
        BRA_PRED         1, L6aaa   # 0x637a
        SETP_NE_NPI      P1, R0, R0, 0   # 0x637e
        ST_LOCAL         R7, 88   # 0x6382
        ST_LOCAL         R8, 72   # 0x6386
        BRA_PRED         1, L6b3c   # 0x638a
        ST_LOCAL         R6, 76   # 0x638e
        ST_LOCAL         R11, 112   # 0x6392
        MOVI48           R4, 864026624   # 0x6396
        MOVI48           R5, 3212836864   # 0x639c
        LD_LOCAL         R6, 164   # 0x63a2
        MOVI48           R7, 1065353216   # 0x63a6
L63ac:  SHLI             R0, R6, 13   # 0x63ac
        C_XOR            R0, R6   # 0x63b0
        SHRI             R1, R0, 17   # 0x63b2
        C_XOR            R0, R1   # 0x63b6
        SHLI             R1, R0, 5   # 0x63b8
        C_XOR            R1, R0   # 0x63bc
        SHLI             R0, R1, 13   # 0x63be
        C_XOR            R0, R1   # 0x63c2
        SHRI             R2, R0, 17   # 0x63c4
        C_XOR            R0, R2   # 0x63c8
        SHLI             R2, R0, 5   # 0x63ca
        XOR              R6, R2, R0, R0   # 0x63ce
        C_SHRI           R1, 8   # 0x63d2
        SHRI             R0, R6, 8   # 0x63d4
        CVT_F32_U32      R0, R0, R0, R0   # 0x63d8
        CVT_F32_U32      R1, R1, R0, R0   # 0x63dc
        C_FMUL           R0, R4   # 0x63e0
        C_FMUL           R1, R4   # 0x63e2
        C_FADD           R0, R0   # 0x63e4
        C_FADD           R1, R1   # 0x63e6
        C_FADD           R0, R5   # 0x63e8
        C_FADD           R1, R5   # 0x63ea
        FMUL             R2, R0, R0, R0   # 0x63ec
        FFMA_ACC_F0      R2, R1, R1   # 0x63f0
        SETP_LE_F_NP     P1, R0, R7, R2   # 0x63f2
        BRA_PRED         1, L63ac   # 0x63f6
        ST_LOCAL         R6, 164   # 0x63fa
        MOVI48           R3, 1065353216   # 0x63fe
        FSUB             R8, R3, R2, R0   # 0x6404
        FMUL             R2, R8, R13, R0   # 0x6408
        MOVI48           R3, 8388608   # 0x640c
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x6412
        SEL              R2, 1, R2, R8, R0   # 0x6416
        MOVI             R10, 0   # 0x641a
        MOVI             R6, 24   # 0x641e
        SEL              R3, 1, R6, R10, R0   # 0x6422
        SHRI             R4, R2, 23   # 0x6426
        SUB              R3, R4, R3, R0   # 0x642a
        C_AND            R2, R14   # 0x642e
        ADDI             R3, R3, -127   # 0x6430
        ST_LOCAL         R3, 24   # 0x6434
        C_ANDI           R3, 1   # 0x6438
        SHLI             R3, R3, 23   # 0x643a
        C_OR             R2, R3   # 0x643e
        MOVI48           R3, 1065353216   # 0x6440
        C_ADD            R2, R3   # 0x6446
        RSQRT_F32        R3, R2, R0, R0   # 0x6448
        FMUL             R4, R2, R3, R0   # 0x644c
        MOVI48           R5, 1056964608   # 0x6450
        C_FMUL           R3, R5   # 0x6456
        FNEG_F0          R7, R4, R0, R0   # 0x6458
        FFMA_F0          R7, R7, R3, R5   # 0x645c
        FFMA_ACC_F0      R4, R4, R7   # 0x6460
        FNEG_F0          R9, R4, R0, R0   # 0x6462
        FFMA_ACC_F0      R2, R9, R4   # 0x6466
        FFMA_ACC_F0      R3, R3, R7   # 0x6468
        FFMA_F0          R2, R2, R3, R4   # 0x646a
        ST_LOCAL         R2, 28   # 0x646e
        FABS_F0          R2, R12, R0, R0   # 0x6472
        MOVI48           R3, 1036831949   # 0x6476
        SETP_LT_F_NP     P1, R0, R3, R2   # 0x647c
        MOVI48           R2, 1065353216   # 0x6480
        MOVI             R7, 0   # 0x6486
        SEL              R3, 1, R7, R2, R0   # 0x648a
        SEL              R4, 1, R2, R7, R0   # 0x648e
        LD_LOCAL         R11, 76   # 0x6492
        FMUL             R2, R4, R11, R0   # 0x6496
        LD_LOCAL         R12, 64   # 0x649a
        FMUL             R9, R3, R12, R0   # 0x649e
        FSUB             R5, R9, R2, R0   # 0x64a2
        ST_LOCAL         R5, 20   # 0x64a6
        LD_LOCAL         R2, 68   # 0x64aa
        C_FMUL           R3, R2   # 0x64ae
        FMUL             R9, R11, R7, R0   # 0x64b0
        FSUB             R3, R9, R3, R0   # 0x64b4
        C_FMUL           R4, R2   # 0x64b8
        FMUL             R9, R12, R7, R0   # 0x64ba
        FSUB             R2, R4, R9, R0   # 0x64be
        ST_LOCAL         R2, 16   # 0x64c2
        FMUL             R9, R2, R2, R0   # 0x64c6
        FFMA_ACC_F0      R9, R3, R3   # 0x64ca
        FFMA_ACC_F0      R9, R5, R5   # 0x64cc
        FMUL             R11, R9, R13, R0   # 0x64ce
        MOVI48           R2, 8388608   # 0x64d2
        SETP_LT_U_NP     P1, R0, R9, R2   # 0x64d8
        SEL              R11, 1, R11, R9, R0   # 0x64dc
        SEL              R12, 1, R6, R10, R0   # 0x64e0
        SHRI             R13, R11, 23   # 0x64e4
        SUB              R12, R13, R12, R0   # 0x64e8
        AND              R13, R11, R14, R0   # 0x64ec
        ADDI             R11, R12, -127   # 0x64f0
        ANDI             R12, R11, 1   # 0x64f4
        SHLI             R12, R12, 23   # 0x64f8
        C_OR             R12, R13   # 0x64fc
        MOVI48           R4, 1065353216   # 0x64fe
        C_ADD            R12, R4   # 0x6504
        RSQRT_F32        R13, R12, R0, R0   # 0x6506
        FMUL             R14, R12, R13, R0   # 0x650a
        MOVI48           R5, 1056964608   # 0x650e
        C_FMUL           R13, R5   # 0x6514
        FNEG_F0          R4, R14, R0, R0   # 0x6516
        FFMA_F0          R4, R4, R13, R5   # 0x651a
        FFMA_ACC_F0      R14, R14, R4   # 0x651e
        FNEG_F0          R6, R14, R0, R0   # 0x6520
        FFMA_F0          R6, R6, R14, R12   # 0x6524
        FFMA_F0          R4, R13, R4, R13   # 0x6528
        FFMA_F0          R4, R6, R4, R14   # 0x652c
        LD_LOCAL         R5, 24   # 0x6530
        ANDI             R5, R5, 1022   # 0x6534
        SHLI             R5, R5, 22   # 0x6538
        LD_LOCAL         R6, 28   # 0x653c
        C_ADD            R5, R6   # 0x6540
        MOVI48           R7, 2139095040   # 0x6542
        SETP_EQ_NP       P1, R0, R8, R7   # 0x6548
        MOV_P            R5, 1, R8, R0, R0   # 0x654c
        MOVI48           R12, 2147483647   # 0x6550
        AND              R13, R8, R12, R0   # 0x6556
        ST_LOCAL         R13, 24   # 0x655a
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x655e
        MOV_P            R5, 1, R8, R0, R0   # 0x6562
        SETP_LT_NPI      P1, R0, R8, 0   # 0x6566
        SEL              R6, 1, R12, R5, R0   # 0x656a
        SETP_NE_NPI      P1, R0, R13, 0   # 0x656e
        MOV_P            R5, 1, R6, R0, R0   # 0x6572
        ANDI             R6, R11, 1022   # 0x6576
        SHLI             R6, R6, 22   # 0x657a
        ADD              R8, R4, R6, R0   # 0x657e
        SETP_EQ_NP       P1, R0, R9, R7   # 0x6582
        MOV_P            R8, 1, R9, R0, R0   # 0x6586
        AND              R4, R9, R12, R0   # 0x658a
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x658e
        MOV_P            R8, 1, R9, R0, R0   # 0x6592
        SETP_LT_NPI      P1, R0, R9, 0   # 0x6596
        SEL              R6, 1, R12, R8, R0   # 0x659a
        SETP_NE_NPI      P1, R0, R4, 0   # 0x659e
        MOV_P            R8, 1, R6, R0, R0   # 0x65a2
        SETP_LT_U_NP     P1, R0, R7, R4   # 0x65a6
        MOV_P            R8, 1, R12, R0, R0   # 0x65aa
        AND              R9, R8, R12, R0   # 0x65ae
        MOVI48           R4, 1266679808   # 0x65b2
        FMUL             R4, R9, R4, R0   # 0x65b8
        SETP_LT_U_NP     P1, R0, R9, R2   # 0x65bc
        ST_PRED_LOCAL    2, 224   # 0x65c0
        SEL              R12, 1, R4, R9, R0   # 0x65c4
        MOVI48           R2, 8388607   # 0x65c8
        AND              R4, R12, R2, R0   # 0x65ce
        MOVI48           R2, 1065353216   # 0x65d2
        C_OR             R4, R2   # 0x65d8
        RCP_F32          R6, R4, R0, R0   # 0x65da
        FNEG_F0          R11, R4, R0, R0   # 0x65de
        FFMA_F0          R13, R11, R6, R2   # 0x65e2
        FFMA_ACC_F0      R6, R6, R13   # 0x65e6
        FFMA_F0          R13, R11, R6, R2   # 0x65e8
        FFMA_ACC_F0      R6, R6, R13   # 0x65ec
        FFMA_F0          R13, R11, R6, R2   # 0x65ee
        FFMA_ACC_F0      R6, R13, R6   # 0x65f2
        ADDI             R13, R6, -1   # 0x65f4
        FSUB             R14, R6, R13, R0   # 0x65f8
        MOVI48           R2, 1056964608   # 0x65fc
        C_FMUL           R14, R2   # 0x6602
        MOVI48           R2, 1065353216   # 0x6604
        FFMA_ACC_F0      R2, R11, R6   # 0x660a
        FFMA_F0          R4, R4, R14, R2   # 0x660c
        ANDI             R14, R6, 1   # 0x6610
        SETP_NE_NPI      P2, R0, R14, 0   # 0x6614
        SEL              R14, 2, R13, R6, R0   # 0x6618
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x661c
        SEL              R7, 1, R14, R6, R0   # 0x6620
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x6624
        MOV_P            R7, 1, R13, R0, R0   # 0x6628
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x662c
        SEL              R4, 1, R7, R6, R0   # 0x6630
        ADDI             R7, R6, 1   # 0x6634
        FSUB             R6, R7, R6, R0   # 0x6638
        SEL              R13, 2, R7, R4, R0   # 0x663c
        MOVI48           R14, 1056964608   # 0x6640
        C_FMUL           R6, R14   # 0x6646
        FFMA_F0          R6, R11, R6, R2   # 0x6648
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x664c
        SEL              R13, 1, R13, R4, R0   # 0x6650
        MOVI             R14, 0   # 0x6654
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x6658
        MOV_P            R13, 1, R7, R0, R0   # 0x665c
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x6660
        MOV_P            R4, 1, R13, R0, R0   # 0x6664
        SHRI             R2, R12, 23   # 0x6668
        MOVI             R7, 24   # 0x666c
        LD_PRED_LOCAL    2, 224   # 0x6670
        SEL              R6, 1, R7, R10, R0   # 0x6674
        SUB              R2, R6, R2, R0   # 0x6678
        SHRI             R6, R4, 23   # 0x667c
        ADD              R12, R6, R2, R0   # 0x6680
        MOVI48           R2, 4294967170   # 0x6684
        C_SUB            R2, R12   # 0x668a
        SETP_LT_NP       P1, R0, R7, R2   # 0x668c
        ST_PRED_LOCAL    2, 224   # 0x6690
        MOV_P            R2, 1, R7, R0, R0   # 0x6694
        MOVI             R13, 1   # 0x6698
        SHL              R6, R13, R2, R0   # 0x669c
        ADDI             R6, R6, -1   # 0x66a0
        MOVI48           R7, 1065353216   # 0x66a4
        FFMA_ACC_F0      R7, R11, R4   # 0x66aa
        MOVI48           R11, 8388607   # 0x66ac
        C_AND            R4, R11   # 0x66b2
        MOVI48           R11, 8388608   # 0x66b4
        C_OR             R11, R4   # 0x66ba
        C_AND            R6, R11   # 0x66bc
        C_SHR            R11, R2   # 0x66be
        ADDI             R2, R2, -1   # 0x66c0
        SHL              R2, R13, R2, R0   # 0x66c4
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x66c8
        ST_PRED_LOCAL    2, 228   # 0x66cc
        MOVI48           R13, 1266679808   # 0x66d0
        SETP_EQ_NP       P1, R0, R6, R2   # 0x66d6
        ST_PRED_LOCAL    2, 232   # 0x66da
        SHLI             R2, R12, 23   # 0x66de
        C_OR             R2, R4   # 0x66e2
        ANDI             R4, R11, 1   # 0x66e4
        SETP_NE_NPI      P1, R0, R4, 0   # 0x66e8
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x66ec
        PAND             P1, 2, 1   # 0x66f0
        SETP_LT_F_NP     P2, R0, R14, R7   # 0x66f2
        POR              P1, 2, 1   # 0x66f6
        LD_PRED_LOCAL    4, 228   # 0x66f8
        PAND             P1, 2, 1   # 0x66fc
        LD_PRED_LOCAL    4, 224   # 0x66fe
        POR              P1, 2, 1   # 0x6702
        ADDI_P           R11, 1, R11, 1   # 0x6704
        LD_PRED_LOCAL    2, 224   # 0x6708
        MOV_P            R11, 1, R10, R0, R0   # 0x670c
        MOVI48           R4, 1065353216   # 0x6710
        C_ADD            R2, R4   # 0x6716
        MOVI48           R4, 4294967169   # 0x6718
        SETP_LT_NP       P1, R0, R4, R12   # 0x671e
        MOV_P            R11, 1, R2, R0, R0   # 0x6722
        MOVI             R2, 127   # 0x6726
        SETP_LT_NP       P1, R0, R2, R12   # 0x672a
        MOVI48           R4, 2139095040   # 0x672e
        MOV_P            R11, 1, R4, R0, R0   # 0x6734
        SETP_EQ_NP       P1, R0, R9, R4   # 0x6738
        MOV_P            R11, 1, R10, R0, R0   # 0x673c
        SETP_EQ_NPI      P1, R0, R9, 0   # 0x6740
        MOV_P            R11, 1, R4, R0, R0   # 0x6744
        MOVI48           R2, 2147483648   # 0x6748
        C_AND            R2, R8   # 0x674e
        C_OR             R2, R11   # 0x6750
        SETP_LT_U_NP     P1, R0, R4, R9   # 0x6752
        MOVI48           R4, 2147483647   # 0x6756
        MOV_P            R2, 1, R4, R0, R0   # 0x675c
        LD_LOCAL         R14, 20   # 0x6760
        C_FMUL           R14, R2   # 0x6764
        C_FMUL           R3, R2   # 0x6766
        LD_LOCAL         R4, 16   # 0x6768
        C_FMUL           R2, R4   # 0x676c
        LD_LOCAL         R11, 64   # 0x676e
        FMUL             R4, R11, R2, R0   # 0x6772
        LD_LOCAL         R7, 76   # 0x6776
        FMUL             R6, R7, R3, R0   # 0x677a
        FSUB             R4, R6, R4, R0   # 0x677e
        FMUL             R6, R7, R14, R0   # 0x6782
        C_MOV            R9, R7   # 0x6786
        LD_LOCAL         R8, 68   # 0x6788
        FMUL             R7, R8, R2, R0   # 0x678c
        FSUB             R6, R7, R6, R0   # 0x6790
        FMUL             R7, R8, R3, R0   # 0x6794
        C_MOV            R12, R8   # 0x6798
        FMUL             R8, R11, R14, R0   # 0x679a
        FSUB             R7, R8, R7, R0   # 0x679e
        C_FMUL           R14, R1   # 0x67a2
        C_FMUL           R3, R1   # 0x67a4
        C_FMUL           R2, R1   # 0x67a6
        FFMA_F0          R1, R7, R0, R2   # 0x67a8
        FFMA_F0          R2, R6, R0, R3   # 0x67ac
        FFMA_F0          R0, R4, R0, R14   # 0x67b0
        MOVI48           R3, 953267991   # 0x67b4
        LD_LOCAL         R4, 48   # 0x67ba
        FFMA_ACC_F0      R4, R12, R3   # 0x67be
        ST_LOCAL         R4, 28   # 0x67c0
        LD_LOCAL         R4, 56   # 0x67c4
        FFMA_ACC_F0      R4, R11, R3   # 0x67c8
        ST_LOCAL         R4, 32   # 0x67ca
        LD_LOCAL         R4, 52   # 0x67ce
        FFMA_F0          R3, R9, R3, R4   # 0x67d2
        ST_LOCAL         R3, 36   # 0x67d6
        LD_LOCAL         R3, 24   # 0x67da
        MOVI48           R4, 2139095040   # 0x67de
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x67e4
        MOVI48           R3, 2147483647   # 0x67e8
        MOV_P            R5, 1, R3, R0, R0   # 0x67ee
        FFMA_ACC_F0      R0, R12, R5   # 0x67f2
        FFMA_F0          R12, R11, R5, R2   # 0x67f4
        FFMA_ACC_F0      R1, R9, R5   # 0x67f8
        ST_LOCAL         R1, 16   # 0x67fa
        FMUL             R1, R1, R1, R0   # 0x67fe
        FFMA_ACC_F0      R1, R12, R12   # 0x6802
        FFMA_F0          R2, R0, R0, R1   # 0x6804
        FMUL             R1, R2, R13, R0   # 0x6808
        MOVI48           R8, 8388608   # 0x680c
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x6812
        SEL              R1, 1, R1, R2, R0   # 0x6816
        MOVI             R3, 24   # 0x681a
        SEL              R3, 1, R3, R10, R0   # 0x681e
        SHRI             R4, R1, 23   # 0x6822
        SUB              R3, R4, R3, R0   # 0x6826
        MOVI48           R4, 8388607   # 0x682a
        C_AND            R1, R4   # 0x6830
        ADDI             R3, R3, -127   # 0x6832
        ANDI             R4, R3, 1   # 0x6836
        SHLI             R4, R4, 23   # 0x683a
        C_OR             R1, R4   # 0x683e
        MOVI48           R4, 1065353216   # 0x6840
        C_ADD            R1, R4   # 0x6846
        RSQRT_F32        R4, R1, R0, R0   # 0x6848
        FMUL             R5, R1, R4, R0   # 0x684c
        MOVI48           R7, 1056964608   # 0x6850
        C_FMUL           R4, R7   # 0x6856
        FNEG_F0          R6, R5, R0, R0   # 0x6858
        FFMA_F0          R6, R6, R4, R7   # 0x685c
        MOVI48           R14, 1056964608   # 0x6860
        FFMA_ACC_F0      R5, R5, R6   # 0x6866
        FNEG_F0          R7, R5, R0, R0   # 0x6868
        FFMA_ACC_F0      R1, R7, R5   # 0x686c
        FFMA_ACC_F0      R4, R4, R6   # 0x686e
        FFMA_F0          R1, R1, R4, R5   # 0x6870
        ANDI             R3, R3, 1022   # 0x6874
        SHLI             R3, R3, 22   # 0x6878
        C_ADD            R1, R3   # 0x687c
        MOVI48           R6, 2139095040   # 0x687e
        SETP_EQ_NP       P1, R0, R2, R6   # 0x6884
        MOV_P            R1, 1, R2, R0, R0   # 0x6888
        MOVI48           R5, 2147483647   # 0x688c
        AND              R3, R2, R5, R0   # 0x6892
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x6896
        MOV_P            R1, 1, R2, R0, R0   # 0x689a
        SETP_LT_NPI      P1, R0, R2, 0   # 0x689e
        SEL              R2, 1, R5, R1, R0   # 0x68a2
        SETP_NE_NPI      P1, R0, R3, 0   # 0x68a6
        MOV_P            R1, 1, R2, R0, R0   # 0x68aa
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x68ae
        MOV_P            R1, 1, R5, R0, R0   # 0x68b2
        AND              R2, R1, R5, R0   # 0x68b6
        FMUL             R3, R2, R13, R0   # 0x68ba
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x68be
        ST_PRED_LOCAL    2, 224   # 0x68c2
        SEL              R4, 1, R3, R2, R0   # 0x68c6
        MOVI48           R3, 8388607   # 0x68ca
        C_AND            R3, R4   # 0x68d0
        MOVI48           R5, 1065353216   # 0x68d2
        C_OR             R5, R3   # 0x68d8
        RCP_F32          R6, R5, R0, R0   # 0x68da
        FNEG_F0          R3, R5, R0, R0   # 0x68de
        MOVI48           R7, 1065353216   # 0x68e2
        FFMA_ACC_F0      R7, R3, R6   # 0x68e8
        FFMA_ACC_F0      R6, R6, R7   # 0x68ea
        MOVI48           R7, 1065353216   # 0x68ec
        FFMA_ACC_F0      R7, R3, R6   # 0x68f2
        FFMA_ACC_F0      R6, R6, R7   # 0x68f4
        MOVI48           R7, 1065353216   # 0x68f6
        FFMA_ACC_F0      R7, R3, R6   # 0x68fc
        FFMA_ACC_F0      R6, R7, R6   # 0x68fe
        ADDI             R7, R6, -1   # 0x6900
        FSUB             R8, R6, R7, R0   # 0x6904
        C_FMUL           R8, R14   # 0x6908
        MOVI48           R9, 1065353216   # 0x690a
        FFMA_ACC_F0      R9, R3, R6   # 0x6910
        FFMA_F0          R5, R5, R8, R9   # 0x6912
        ANDI             R8, R6, 1   # 0x6916
        SETP_NE_NPI      P2, R0, R8, 0   # 0x691a
        SEL              R8, 2, R7, R6, R0   # 0x691e
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x6922
        SEL              R8, 1, R8, R6, R0   # 0x6926
        SETP_LT_F_NPI    P1, R0, R5, 0   # 0x692a
        MOV_P            R8, 1, R7, R0, R0   # 0x692e
        SETP_LT_F_NPI    P1, R0, R9, 0   # 0x6932
        SEL              R5, 1, R8, R6, R0   # 0x6936
        ADDI             R7, R6, 1   # 0x693a
        FSUB             R6, R7, R6, R0   # 0x693e
        C_FMUL           R6, R14   # 0x6942
        SEL              R8, 2, R7, R5, R0   # 0x6944
        FFMA_F0          R6, R3, R6, R9   # 0x6948
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x694c
        SEL              R8, 1, R8, R5, R0   # 0x6950
        MOVI             R11, 0   # 0x6954
        SETP_LT_F_NP     P1, R0, R11, R6   # 0x6958
        MOV_P            R8, 1, R7, R0, R0   # 0x695c
        SETP_LT_F_NP     P1, R0, R11, R9   # 0x6960
        MOV_P            R5, 1, R8, R0, R0   # 0x6964
        SHRI             R4, R4, 23   # 0x6968
        MOVI             R7, 24   # 0x696c
        LD_PRED_LOCAL    2, 224   # 0x6970
        SEL              R6, 1, R7, R10, R0   # 0x6974
        SUB              R4, R6, R4, R0   # 0x6978
        SHRI             R6, R5, 23   # 0x697c
        C_ADD            R4, R6   # 0x6980
        MOVI48           R6, 4294967170   # 0x6982
        C_SUB            R6, R4   # 0x6988
        SETP_LT_NP       P1, R0, R7, R6   # 0x698a
        ST_PRED_LOCAL    2, 224   # 0x698e
        MOVI             R7, 24   # 0x6992
        MOV_P            R6, 1, R7, R0, R0   # 0x6996
        MOVI48           R7, 1065353216   # 0x699a
        FFMA_ACC_F0      R7, R3, R5   # 0x69a0
        MOVI48           R3, 8388607   # 0x69a2
        C_AND            R5, R3   # 0x69a8
        ADDI             R3, R6, -1   # 0x69aa
        MOVI             R9, 1   # 0x69ae
        SHL              R8, R9, R3, R0   # 0x69b2
        C_SHL            R9, R6   # 0x69b6
        MOVI48           R14, 8388607   # 0x69b8
        MOVI48           R3, 8388608   # 0x69be
        OR               R11, R5, R3, R0   # 0x69c4
        SHR              R3, R11, R6, R0   # 0x69c8
        ADDI             R6, R9, -1   # 0x69cc
        C_AND            R6, R11   # 0x69d0
        MOVI48           R11, 2147483647   # 0x69d2
        SETP_LT_U_NP     P1, R0, R8, R6   # 0x69d8
        ST_PRED_LOCAL    2, 228   # 0x69dc
        SETP_EQ_NP       P1, R0, R6, R8   # 0x69e0
        ST_PRED_LOCAL    2, 232   # 0x69e4
        MOVI48           R8, 1065353216   # 0x69e8
        SHLI             R6, R4, 23   # 0x69ee
        C_OR             R5, R6   # 0x69f2
        ANDI             R6, R3, 1   # 0x69f4
        SETP_NE_NPI      P1, R0, R6, 0   # 0x69f8
        ST_PRED_LOCAL    2, 236   # 0x69fc
        MOVI             R6, 0   # 0x6a00
        SETP_LT_F_NP     P1, R0, R6, R7   # 0x6a04
        ST_PRED_LOCAL    2, 240   # 0x6a08
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x6a0c
        LD_PRED_LOCAL    4, 232   # 0x6a10
        PAND             P1, 1, 2   # 0x6a14
        LD_PRED_LOCAL    4, 236   # 0x6a16
        POR              P1, 2, 1   # 0x6a1a
        LD_PRED_LOCAL    4, 228   # 0x6a1c
        PAND             P1, 2, 1   # 0x6a20
        C_ADD            R5, R8   # 0x6a22
        LD_PRED_LOCAL    4, 224   # 0x6a24
        POR              P1, 2, 1   # 0x6a28
        ADDI_P           R3, 1, R3, 1   # 0x6a2a
        LD_PRED_LOCAL    2, 224   # 0x6a2e
        MOV_P            R3, 1, R10, R0, R0   # 0x6a32
        MOVI48           R6, 4294967169   # 0x6a36
        SETP_LT_NP       P1, R0, R6, R4   # 0x6a3c
        MOV_P            R3, 1, R5, R0, R0   # 0x6a40
        MOVI             R5, 127   # 0x6a44
        SETP_LT_NP       P1, R0, R5, R4   # 0x6a48
        MOVI48           R5, 2139095040   # 0x6a4c
        MOV_P            R3, 1, R5, R0, R0   # 0x6a52
        SETP_EQ_NP       P1, R0, R2, R5   # 0x6a56
        MOV_P            R3, 1, R10, R0, R0   # 0x6a5a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x6a5e
        MOV_P            R3, 1, R5, R0, R0   # 0x6a62
        SETP_LT_U_NP     P1, R0, R5, R2   # 0x6a66
        MOVI48           R2, 2147483648   # 0x6a6a
        C_AND            R1, R2   # 0x6a70
        C_OR             R1, R3   # 0x6a72
        MOV_P            R1, 1, R11, R0, R0   # 0x6a74
        C_FMUL           R0, R1   # 0x6a78
        ST_LOCAL         R0, 20   # 0x6a7a
        C_FMUL           R12, R1   # 0x6a7e
        ST_LOCAL         R12, 24   # 0x6a80
        LD_LOCAL         R0, 16   # 0x6a84
        C_FMUL           R1, R0   # 0x6a88
        LD_LOCAL         R3, 124   # 0x6a8a
        LD_LOCAL         R4, 128   # 0x6a8e
        LD_LOCAL         R5, 132   # 0x6a92
        LD_LOCAL         R7, 88   # 0x6a96
        LD_LOCAL         R6, 112   # 0x6a9a
        LD_LOCAL         R0, 40   # 0x6a9e
        LD_LOCAL         R8, 72   # 0x6aa2
        BRA              L75a0   # 0x6aa6
L6aaa:  MOVI48           R1, 953267991   # 0x6aaa
        LD_LOCAL         R2, 68   # 0x6ab0
        FFMA_F0          R2, R2, R1, R9   # 0x6ab4
        ST_LOCAL         R2, 28   # 0x6ab8
        LD_LOCAL         R2, 56   # 0x6abc
        C_MOV            R0, R7   # 0x6ac0
        LD_LOCAL         R7, 64   # 0x6ac2
        FFMA_ACC_F0      R2, R7, R1   # 0x6ac6
        C_MOV            R7, R0   # 0x6ac8
        ST_LOCAL         R2, 32   # 0x6aca
        LD_LOCAL         R2, 52   # 0x6ace
        FFMA_F0          R1, R6, R1, R2   # 0x6ad2
        ST_LOCAL         R1, 36   # 0x6ad6
        MOVI48           R1, 3221225472   # 0x6ada
        C_FMUL           R3, R1   # 0x6ae0
        LD_LOCAL         R1, 20   # 0x6ae2
        FFMA_ACC_F0      R1, R5, R3   # 0x6ae6
        ST_LOCAL         R1, 20   # 0x6ae8
        FFMA_ACC_F0      R10, R4, R3   # 0x6aec
        ST_LOCAL         R10, 24   # 0x6aee
        LD_LOCAL         R1, 16   # 0x6af2
        FFMA_ACC_F0      R1, R12, R3   # 0x6af6
        MOVI             R10, 0   # 0x6af8
        LD_LOCAL         R3, 124   # 0x6afc
        LD_LOCAL         R4, 128   # 0x6b00
        LD_LOCAL         R5, 132   # 0x6b04
        LD_LOCAL         R0, 40   # 0x6b08
        C_MOV            R6, R11   # 0x6b0c
        MOVI48           R11, 2147483647   # 0x6b0e
        BRA              L75a0   # 0x6b14
L6b18:  LD_LOCAL         R3, 124   # 0x6b18
        LD_LOCAL         R4, 128   # 0x6b1c
        LD_LOCAL         R5, 132   # 0x6b20
        LD_LOCAL         R1, 16   # 0x6b24
        LD_LOCAL         R0, 40   # 0x6b28
        C_MOV            R6, R11   # 0x6b2c
        MOVI48           R11, 2147483647   # 0x6b2e
        LD_LOCAL         R10, 92   # 0x6b34
        BRA              L75a0   # 0x6b38
L6b3c:  SETP_LT_F_NPI    P1, R0, R3, 0   # 0x6b3c
        MOVI48           R1, 1055100474   # 0x6b40
        MOVI48           R2, 1074790400   # 0x6b46
        SEL              R0, 1, R1, R2, R0   # 0x6b4c
        ST_LOCAL         R0, 32   # 0x6b50
        LD_LOCAL         R2, 16   # 0x6b54
        FMUL             R1, R2, R6, R0   # 0x6b58
        LD_LOCAL         R0, 64   # 0x6b5c
        FFMA_ACC_F0      R1, R10, R0   # 0x6b60
        LD_LOCAL         R7, 20   # 0x6b62
        LD_LOCAL         R8, 68   # 0x6b66
        FFMA_F0          R0, R7, R8, R1   # 0x6b6a
        MOVI48           R1, 3221225472   # 0x6b6e
        ST_LOCAL         R3, 80   # 0x6b74
        FMUL             R1, R3, R1, R0   # 0x6b78
        FFMA_ACC_F0      R7, R5, R1   # 0x6b7c
        ST_LOCAL         R7, 60   # 0x6b7e
        FFMA_F0          R7, R4, R1, R10   # 0x6b82
        ST_LOCAL         R7, 92   # 0x6b86
        FFMA_F0          R7, R12, R1, R2   # 0x6b8a
        C_MOV            R1, R2   # 0x6b8e
        ST_LOCAL         R0, 28   # 0x6b90
        FMUL             R4, R0, R0, R0   # 0x6b94
        MOVI48           R2, 1065353216   # 0x6b98
        FSUB             R4, R2, R4, R0   # 0x6b9e
        LD_LOCAL         R0, 32   # 0x6ba2
        C_FMUL           R4, R0   # 0x6ba6
        C_MOV            R0, R12   # 0x6ba8
        FSUB             R12, R2, R4, R0   # 0x6baa
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6bae
        PXOR             P1, 1, 0   # 0x6bb2
        BRA_PRED         5, L7250   # 0x6bb4
        ST_LOCAL         R7, 108   # 0x6bb8
        LD_LOCAL         R3, 60   # 0x6bbc
        LD_LOCAL         R3, 64   # 0x6bc0
        ST_LOCAL         R6, 76   # 0x6bc4
        LD_LOCAL         R3, 72   # 0x6bc8
        ST_LOCAL         R11, 112   # 0x6bcc
        C_MOV            R11, R0   # 0x6bd0
        LD_LOCAL         R0, 88   # 0x6bd2
        FMUL             R3, R12, R13, R0   # 0x6bd6
        MOVI48           R0, 8388608   # 0x6bda
        SETP_LT_U_NP     P1, R0, R12, R0   # 0x6be0
        SEL              R3, 1, R3, R12, R0   # 0x6be4
        MOVI             R0, 24   # 0x6be8
        MOVI             R4, 0   # 0x6bec
        SEL              R4, 1, R0, R4, R0   # 0x6bf0
        C_MOV            R10, R5   # 0x6bf4
        SHRI             R5, R3, 23   # 0x6bf6
        SUB              R4, R5, R4, R0   # 0x6bfa
        C_AND            R3, R14   # 0x6bfe
        ADDI             R4, R4, -127   # 0x6c00
        ANDI             R5, R4, 1   # 0x6c04
        SHLI             R5, R5, 23   # 0x6c08
        C_OR             R3, R5   # 0x6c0c
        C_ADD            R3, R2   # 0x6c0e
        RSQRT_F32        R5, R3, R0, R0   # 0x6c10
        FMUL             R6, R3, R5, R0   # 0x6c14
        C_MOV            R9, R1   # 0x6c18
        MOVI48           R0, 1056964608   # 0x6c1a
        C_FMUL           R5, R0   # 0x6c20
        FNEG_F0          R7, R6, R0, R0   # 0x6c22
        FFMA_F0          R7, R7, R5, R0   # 0x6c26
        FFMA_ACC_F0      R6, R6, R7   # 0x6c2a
        FNEG_F0          R8, R6, R0, R0   # 0x6c2c
        FFMA_ACC_F0      R3, R8, R6   # 0x6c30
        FFMA_ACC_F0      R5, R5, R7   # 0x6c32
        FFMA_F0          R3, R3, R5, R6   # 0x6c34
        ANDI             R4, R4, 1022   # 0x6c38
        SHLI             R4, R4, 22   # 0x6c3c
        C_ADD            R3, R4   # 0x6c40
        MOVI48           R1, 2139095040   # 0x6c42
        SETP_EQ_NP       P1, R0, R12, R1   # 0x6c48
        MOV_P            R3, 1, R12, R0, R0   # 0x6c4c
        MOVI48           R2, 2147483647   # 0x6c50
        AND              R4, R12, R2, R0   # 0x6c56
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x6c5a
        MOV_P            R3, 1, R12, R0, R0   # 0x6c5e
        ST_LOCAL         R12, 104   # 0x6c62
        SETP_LT_NPI      P1, R0, R12, 0   # 0x6c66
        SEL              R5, 1, R2, R3, R0   # 0x6c6a
        SETP_NE_NPI      P1, R0, R4, 0   # 0x6c6e
        MOV_P            R3, 1, R5, R0, R0   # 0x6c72
        LD_LOCAL         R0, 80   # 0x6c76
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x6c7a
        MOVI48           R0, 1059760811   # 0x6c7e
        MOVI48           R5, 1069547520   # 0x6c84
        SEL              R0, 1, R0, R5, R0   # 0x6c8a
        POR              P2, 1, 1   # 0x6c8e
        ST_PRED_LOCAL    4, 220   # 0x6c90
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x6c94
        MOV_P            R3, 1, R2, R0, R0   # 0x6c98
        C_FMUL           R9, R0   # 0x6c9c
        LD_LOCAL         R4, 24   # 0x6c9e
        C_FMUL           R4, R0   # 0x6ca2
        LD_LOCAL         R5, 20   # 0x6ca4
        C_FMUL           R5, R0   # 0x6ca8
        LD_LOCAL         R2, 28   # 0x6caa
        C_FMUL           R0, R2   # 0x6cae
        C_FADD           R0, R3   # 0x6cb0
        FNEG_F0          R3, R0, R0, R0   # 0x6cb2
        MOV_P            R3, 2, R0, R0, R0   # 0x6cb6
        FMUL             R0, R10, R3, R0   # 0x6cba
        FSUB             R6, R5, R0, R0   # 0x6cbe
        ST_LOCAL         R6, 16   # 0x6cc2
        LD_LOCAL         R0, 96   # 0x6cc6
        FMUL             R0, R0, R3, R0   # 0x6cca
        FSUB             R5, R4, R0, R0   # 0x6cce
        C_FMUL           R3, R11   # 0x6cd2
        FSUB             R2, R9, R3, R0   # 0x6cd4
        FMUL             R4, R2, R2, R0   # 0x6cd8
        FFMA_ACC_F0      R4, R5, R5   # 0x6cdc
        FFMA_F0          R7, R6, R6, R4   # 0x6cde
        FMUL             R4, R7, R13, R0   # 0x6ce2
        MOVI48           R3, 8388608   # 0x6ce6
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x6cec
        SEL              R4, 1, R4, R7, R0   # 0x6cf0
        MOVI             R0, 24   # 0x6cf4
        MOVI             R6, 0   # 0x6cf8
        SEL              R6, 1, R0, R6, R0   # 0x6cfc
        SHRI             R8, R4, 23   # 0x6d00
        SUB              R6, R8, R6, R0   # 0x6d04
        C_AND            R4, R14   # 0x6d08
        ADDI             R6, R6, -127   # 0x6d0a
        ANDI             R8, R6, 1   # 0x6d0e
        SHLI             R8, R8, 23   # 0x6d12
        C_OR             R4, R8   # 0x6d16
        MOVI48           R0, 1065353216   # 0x6d18
        C_ADD            R4, R0   # 0x6d1e
        RSQRT_F32        R8, R4, R0, R0   # 0x6d20
        FMUL             R9, R4, R8, R0   # 0x6d24
        MOVI48           R0, 1056964608   # 0x6d28
        C_FMUL           R8, R0   # 0x6d2e
        FNEG_F0          R10, R9, R0, R0   # 0x6d30
        FFMA_F0          R10, R10, R8, R0   # 0x6d34
        FFMA_ACC_F0      R9, R9, R10   # 0x6d38
        MOVI48           R0, 2147483647   # 0x6d3a
        FNEG_F0          R11, R9, R0, R0   # 0x6d40
        FFMA_ACC_F0      R4, R11, R9   # 0x6d44
        FFMA_ACC_F0      R8, R8, R10   # 0x6d46
        FFMA_F0          R4, R4, R8, R9   # 0x6d48
        ANDI             R6, R6, 1022   # 0x6d4c
        SHLI             R6, R6, 22   # 0x6d50
        C_ADD            R4, R6   # 0x6d54
        SETP_EQ_NP       P1, R0, R7, R1   # 0x6d56
        MOV_P            R4, 1, R7, R0, R0   # 0x6d5a
        AND              R6, R7, R0, R0   # 0x6d5e
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x6d62
        MOV_P            R4, 1, R7, R0, R0   # 0x6d66
        SETP_LT_NPI      P1, R0, R7, 0   # 0x6d6a
        SEL              R7, 1, R0, R4, R0   # 0x6d6e
        SETP_NE_NPI      P1, R0, R6, 0   # 0x6d72
        MOV_P            R4, 1, R7, R0, R0   # 0x6d76
        SETP_LT_U_NP     P1, R0, R1, R6   # 0x6d7a
        MOV_P            R4, 1, R0, R0, R0   # 0x6d7e
        AND              R7, R4, R0, R0   # 0x6d82
        FMUL             R6, R7, R13, R0   # 0x6d86
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x6d8a
        ST_PRED_LOCAL    2, 228   # 0x6d8e
        SEL              R9, 1, R6, R7, R0   # 0x6d92
        AND              R6, R9, R14, R0   # 0x6d96
        MOVI48           R0, 1065353216   # 0x6d9a
        C_OR             R6, R0   # 0x6da0
        RCP_F32          R10, R6, R0, R0   # 0x6da2
        FNEG_F0          R8, R6, R0, R0   # 0x6da6
        FFMA_F0          R11, R8, R10, R0   # 0x6daa
        FFMA_ACC_F0      R10, R10, R11   # 0x6dae
        FFMA_F0          R11, R8, R10, R0   # 0x6db0
        FFMA_ACC_F0      R10, R10, R11   # 0x6db4
        FFMA_F0          R11, R8, R10, R0   # 0x6db6
        FFMA_F0          R11, R11, R10, R10   # 0x6dba
        ADDI             R10, R11, -1   # 0x6dbe
        FSUB             R12, R11, R10, R0   # 0x6dc2
        MOVI48           R3, 1056964608   # 0x6dc6
        C_FMUL           R12, R3   # 0x6dcc
        FFMA_F0          R13, R8, R11, R0   # 0x6dce
        FFMA_F0          R6, R6, R12, R13   # 0x6dd2
        ANDI             R12, R11, 1   # 0x6dd6
        SETP_NE_NPI      P1, R0, R12, 0   # 0x6dda
        SEL              R12, 1, R10, R11, R0   # 0x6dde
        MOVI             R1, 1   # 0x6de2
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6de6
        SEL              R12, 2, R12, R11, R0   # 0x6dea
        SETP_LT_F_NPI    P2, R0, R6, 0   # 0x6dee
        MOV_P            R12, 2, R10, R0, R0   # 0x6df2
        SETP_LT_F_NPI    P2, R0, R13, 0   # 0x6df6
        SEL              R10, 2, R12, R11, R0   # 0x6dfa
        ADDI             R6, R11, 1   # 0x6dfe
        FSUB             R11, R6, R11, R0   # 0x6e02
        SEL              R12, 1, R6, R10, R0   # 0x6e06
        C_FMUL           R11, R3   # 0x6e0a
        FFMA_F0          R11, R8, R11, R13   # 0x6e0c
        SETP_EQ_F_NPI    P1, R0, R11, 0   # 0x6e10
        SEL              R12, 1, R12, R10, R0   # 0x6e14
        MOVI             R0, 0   # 0x6e18
        SETP_LT_F_NP     P1, R0, R0, R11   # 0x6e1c
        MOV_P            R12, 1, R6, R0, R0   # 0x6e20
        SETP_LT_F_NP     P1, R0, R0, R13   # 0x6e24
        MOV_P            R10, 1, R12, R0, R0   # 0x6e28
        SHRI             R6, R9, 23   # 0x6e2c
        MOVI             R12, 24   # 0x6e30
        LD_PRED_LOCAL    2, 228   # 0x6e34
        SEL              R9, 1, R12, R0, R0   # 0x6e38
        MOVI             R3, 0   # 0x6e3c
        SUB              R6, R9, R6, R0   # 0x6e40
        SHRI             R9, R10, 23   # 0x6e44
        ADD              R11, R9, R6, R0   # 0x6e48
        MOVI48           R0, 4294967170   # 0x6e4c
        SUB              R6, R0, R11, R0   # 0x6e52
        SETP_LT_NP       P1, R0, R12, R6   # 0x6e56
        ST_PRED_LOCAL    2, 228   # 0x6e5a
        MOVI             R0, 24   # 0x6e5e
        MOV_P            R6, 1, R0, R0, R0   # 0x6e62
        ADDI             R9, R6, -1   # 0x6e66
        SHL              R12, R1, R9, R0   # 0x6e6a
        SHL              R13, R1, R6, R0   # 0x6e6e
        MOVI48           R0, 8388607   # 0x6e72
        AND              R14, R10, R0, R0   # 0x6e78
        MOVI48           R0, 8388608   # 0x6e7c
        OR               R1, R14, R0, R0   # 0x6e82
        SHR              R9, R1, R6, R0   # 0x6e86
        ADDI             R6, R13, -1   # 0x6e8a
        C_AND            R1, R6   # 0x6e8e
        SETP_LT_U_NP     P1, R0, R12, R1   # 0x6e90
        ST_PRED_LOCAL    2, 232   # 0x6e94
        SETP_EQ_NP       P1, R0, R1, R12   # 0x6e98
        ST_PRED_LOCAL    2, 236   # 0x6e9c
        SHLI             R1, R11, 23   # 0x6ea0
        C_OR             R1, R14   # 0x6ea4
        MOVI48           R12, 1056964608   # 0x6ea6
        MOVI48           R0, 1065353216   # 0x6eac
        FFMA_F0          R6, R8, R10, R0   # 0x6eb2
        ANDI             R8, R9, 1   # 0x6eb6
        SETP_NE_NPI      P1, R0, R8, 0   # 0x6eba
        ST_PRED_LOCAL    2, 240   # 0x6ebe
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x6ec2
        ST_PRED_LOCAL    2, 244   # 0x6ec6
        MOVI48           R8, 1065353216   # 0x6eca
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x6ed0
        LD_PRED_LOCAL    4, 236   # 0x6ed4
        PAND             P1, 1, 2   # 0x6ed8
        LD_PRED_LOCAL    4, 240   # 0x6eda
        POR              P1, 2, 1   # 0x6ede
        LD_PRED_LOCAL    4, 232   # 0x6ee0
        PAND             P1, 2, 1   # 0x6ee4
        C_ADD            R1, R8   # 0x6ee6
        LD_PRED_LOCAL    4, 228   # 0x6ee8
        POR              P1, 2, 1   # 0x6eec
        ADDI_P           R9, 1, R9, 1   # 0x6eee
        LD_PRED_LOCAL    2, 228   # 0x6ef2
        MOV_P            R9, 1, R3, R0, R0   # 0x6ef6
        MOVI48           R0, 4294967169   # 0x6efa
        SETP_LT_NP       P1, R0, R0, R11   # 0x6f00
        MOV_P            R9, 1, R1, R0, R0   # 0x6f04
        MOVI             R0, 127   # 0x6f08
        SETP_LT_NP       P1, R0, R0, R11   # 0x6f0c
        MOVI48           R10, 2147483647   # 0x6f10
        MOVI48           R0, 2139095040   # 0x6f16
        MOV_P            R9, 1, R0, R0, R0   # 0x6f1c
        SETP_EQ_NP       P1, R0, R7, R0   # 0x6f20
        MOV_P            R9, 1, R3, R0, R0   # 0x6f24
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x6f28
        MOV_P            R9, 1, R0, R0, R0   # 0x6f2c
        SETP_LT_U_NP     P1, R0, R0, R7   # 0x6f30
        MOVI48           R0, 2147483648   # 0x6f34
        AND              R1, R4, R0, R0   # 0x6f3a
        OR               R4, R9, R1, R0   # 0x6f3e
        MOV_P            R4, 1, R10, R0, R0   # 0x6f42
        C_FMUL           R5, R4   # 0x6f46
        C_FMUL           R2, R4   # 0x6f48
        ST_LOCAL         R2, 24   # 0x6f4a
        LD_LOCAL         R0, 120   # 0x6f4e
        FMUL             R1, R0, R2, R0   # 0x6f52
        ST_LOCAL         R5, 20   # 0x6f56
        LD_LOCAL         R0, 96   # 0x6f5a
        FFMA_ACC_F0      R1, R5, R0   # 0x6f5e
        LD_LOCAL         R0, 16   # 0x6f60
        C_FMUL           R4, R0   # 0x6f64
        LD_LOCAL         R0, 100   # 0x6f66
        FFMA_ACC_F0      R1, R4, R0   # 0x6f6a
        LD_LOCAL         R0, 28   # 0x6f6c
        FNEG_F0          R2, R0, R0, R0   # 0x6f70
        LD_PRED_LOCAL    2, 224   # 0x6f74
        MOV_P            R1, 1, R2, R0, R0   # 0x6f78
        LD_LOCAL         R0, 164   # 0x6f7c
        SHLI             R2, R0, 13   # 0x6f80
        C_XOR            R2, R0   # 0x6f84
        SHRI             R5, R2, 17   # 0x6f86
        C_XOR            R2, R5   # 0x6f8a
        SHLI             R5, R2, 5   # 0x6f8c
        XOR              R0, R5, R2, R0   # 0x6f90
        ST_LOCAL         R0, 164   # 0x6f94
        SHRI             R2, R0, 8   # 0x6f98
        CVT_F32_U32      R2, R2, R0, R0   # 0x6f9c
        MOVI48           R0, 864026624   # 0x6fa0
        C_FMUL           R2, R0   # 0x6fa6
        FSUB             R1, R8, R1, R0   # 0x6fa8
        FMUL             R5, R1, R1, R0   # 0x6fac
        MOVI48           R0, 1064682127   # 0x6fb0
        FMUL             R6, R5, R0, R0   # 0x6fb6
        C_FMUL           R5, R6   # 0x6fba
        C_FMUL           R5, R1   # 0x6fbc
        MOVI48           R0, 1025758986   # 0x6fbe
        C_FADD           R5, R0   # 0x6fc4
        FMUL             R7, R5, R12, R0   # 0x6fc6
        MOVI48           R0, 1048576000   # 0x6fca
        C_FADD           R7, R0   # 0x6fd0
        SETP_LT_F_NP     P1, R0, R2, R7   # 0x6fd2
        PXOR             P1, 1, 0   # 0x6fd6
        BRA_PRED         1, L729e   # 0x6fd8
        MOVI48           R0, 953267991   # 0x6fdc
        LD_LOCAL         R1, 48   # 0x6fe2
        LD_LOCAL         R2, 68   # 0x6fe6
        FFMA_ACC_F0      R1, R2, R0   # 0x6fea
        ST_LOCAL         R1, 28   # 0x6fec
        LD_LOCAL         R1, 56   # 0x6ff0
        LD_LOCAL         R2, 64   # 0x6ff4
        FFMA_ACC_F0      R1, R2, R0   # 0x6ff8
        ST_LOCAL         R1, 32   # 0x6ffa
        LD_LOCAL         R1, 52   # 0x6ffe
        LD_LOCAL         R2, 76   # 0x7002
        FFMA_F0          R0, R2, R0, R1   # 0x7006
        ST_LOCAL         R0, 36   # 0x700a
        FABS_F0          R1, R7, R0, R0   # 0x700e
        MOVI48           R9, 1266679808   # 0x7012
        C_FMUL           R1, R9   # 0x7018
        AND              R0, R7, R10, R0   # 0x701a
        MOVI48           R2, 8388608   # 0x701e
        SETP_LT_U_NP     P1, R0, R0, R2   # 0x7024
        ST_PRED_LOCAL    2, 224   # 0x7028
        MOVI48           R13, 8388608   # 0x702c
        SEL              R4, 1, R1, R0, R0   # 0x7032
        MOVI48           R1, 8388607   # 0x7036
        C_AND            R1, R4   # 0x703c
        MOVI48           R14, 8388607   # 0x703e
        C_OR             R1, R8   # 0x7044
        RCP_F32          R2, R1, R0, R0   # 0x7046
        FNEG_F0          R3, R1, R0, R0   # 0x704a
        FFMA_F0          R6, R3, R2, R8   # 0x704e
        FFMA_ACC_F0      R2, R2, R6   # 0x7052
        FABS_F0          R6, R5, R0, R0   # 0x7054
        C_FMUL           R6, R9   # 0x7058
        MOVI48           R11, 1065353216   # 0x705a
        FFMA_F0          R8, R3, R2, R11   # 0x7060
        FFMA_F0          R9, R2, R8, R2   # 0x7064
        AND              R2, R5, R10, R0   # 0x7068
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x706c
        ST_PRED_LOCAL    2, 228   # 0x7070
        SEL              R8, 1, R6, R2, R0   # 0x7074
        AND              R6, R8, R14, R0   # 0x7078
        C_OR             R6, R11   # 0x707c
        FMUL             R10, R6, R9, R0   # 0x707e
        FFMA_F0          R11, R3, R10, R6   # 0x7082
        FFMA_F0          R9, R11, R9, R10   # 0x7086
        ADDI             R10, R9, -1   # 0x708a
        FSUB             R11, R9, R10, R0   # 0x708e
        C_FMUL           R11, R12   # 0x7092
        MOVI48           R14, 1056964608   # 0x7094
        FFMA_F0          R12, R3, R9, R6   # 0x709a
        FFMA_F0          R1, R1, R11, R12   # 0x709e
        ANDI             R11, R9, 1   # 0x70a2
        SETP_NE_NPI      P1, R0, R11, 0   # 0x70a6
        SEL              R11, 1, R10, R9, R0   # 0x70aa
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x70ae
        SEL              R11, 2, R11, R9, R0   # 0x70b2
        SETP_LT_F_NPI    P2, R0, R1, 0   # 0x70b6
        MOV_P            R11, 2, R10, R0, R0   # 0x70ba
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x70be
        SEL              R1, 2, R11, R9, R0   # 0x70c2
        ADDI             R10, R9, 1   # 0x70c6
        FSUB             R9, R10, R9, R0   # 0x70ca
        C_FMUL           R9, R14   # 0x70ce
        SEL              R11, 1, R10, R1, R0   # 0x70d0
        FFMA_F0          R9, R3, R9, R12   # 0x70d4
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x70d8
        SEL              R11, 1, R11, R1, R0   # 0x70dc
        MOVI             R13, 0   # 0x70e0
        SETP_LT_F_NP     P1, R0, R13, R9   # 0x70e4
        MOV_P            R11, 1, R10, R0, R0   # 0x70e8
        SETP_LT_F_NP     P1, R0, R13, R12   # 0x70ec
        MOV_P            R1, 1, R11, R0, R0   # 0x70f0
        SHRI             R4, R4, 23   # 0x70f4
        MOVI             R10, 24   # 0x70f8
        LD_PRED_LOCAL    2, 224   # 0x70fc
        SEL              R9, 1, R10, R13, R0   # 0x7100
        SUB              R4, R9, R4, R0   # 0x7104
        SHRI             R8, R8, 23   # 0x7108
        LD_PRED_LOCAL    2, 228   # 0x710c
        SEL              R9, 1, R10, R13, R0   # 0x7110
        C_SUB            R8, R9   # 0x7114
        C_ADD            R4, R8   # 0x7116
        SHRI             R8, R1, 23   # 0x7118
        C_ADD            R4, R8   # 0x711c
        MOVI             R11, 1   # 0x711e
        SUB              R8, R11, R4, R0   # 0x7122
        SETP_LT_NP       P1, R0, R10, R8   # 0x7126
        ST_PRED_LOCAL    2, 224   # 0x712a
        MOV_P            R8, 1, R10, R0, R0   # 0x712e
        FFMA_ACC_F0      R6, R3, R1   # 0x7132
        MOVI48           R3, 8388607   # 0x7134
        C_AND            R1, R3   # 0x713a
        ADDI             R3, R8, -1   # 0x713c
        SHL              R3, R11, R3, R0   # 0x7140
        SHL              R9, R11, R8, R0   # 0x7144
        ADDI             R9, R9, -1   # 0x7148
        MOVI48           R10, 8388608   # 0x714c
        C_OR             R10, R1   # 0x7152
        C_AND            R9, R10   # 0x7154
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x7156
        ST_PRED_LOCAL    2, 228   # 0x715a
        MOVI48           R11, 2147483647   # 0x715e
        SETP_EQ_NP       P1, R0, R9, R3   # 0x7164
        ST_PRED_LOCAL    2, 232   # 0x7168
        SHR              R3, R10, R8, R0   # 0x716c
        ANDI             R8, R3, 1   # 0x7170
        SETP_NE_NPI      P1, R0, R8, 0   # 0x7174
        ST_PRED_LOCAL    2, 236   # 0x7178
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x717c
        ST_PRED_LOCAL    2, 240   # 0x7180
        MOVI48           R8, 1065353216   # 0x7184
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x718a
        LD_PRED_LOCAL    4, 232   # 0x718e
        PAND             P1, 1, 2   # 0x7192
        LD_PRED_LOCAL    4, 236   # 0x7194
        POR              P1, 2, 1   # 0x7198
        LD_PRED_LOCAL    4, 228   # 0x719a
        PAND             P1, 2, 1   # 0x719e
        ADDI             R4, R4, -127   # 0x71a0
        SHLI             R6, R4, 23   # 0x71a4
        C_OR             R1, R6   # 0x71a8
        LD_PRED_LOCAL    4, 224   # 0x71aa
        POR              P1, 2, 1   # 0x71ae
        C_ADD            R1, R8   # 0x71b0
        ADDI_P           R3, 1, R3, 1   # 0x71b2
        LD_PRED_LOCAL    2, 224   # 0x71b6
        MOV_P            R3, 1, R13, R0, R0   # 0x71ba
        MOVI48           R6, 4294967169   # 0x71be
        SETP_LT_NP       P1, R0, R6, R4   # 0x71c4
        MOV_P            R3, 1, R1, R0, R0   # 0x71c8
        MOVI             R1, 127   # 0x71cc
        SETP_LT_NP       P1, R0, R1, R4   # 0x71d0
        MOVI48           R6, 2139095040   # 0x71d4
        MOV_P            R3, 1, R6, R0, R0   # 0x71da
        SETP_EQ_NP       P1, R0, R0, R6   # 0x71de
        MOV_P            R3, 1, R13, R0, R0   # 0x71e2
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x71e6
        MOV_P            R3, 2, R13, R0, R0   # 0x71ea
        XOR              R1, R5, R7, R0   # 0x71ee
        MOVI48           R4, 2147483648   # 0x71f2
        C_AND            R1, R4   # 0x71f8
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x71fa
        MOV_P            R3, 2, R6, R0, R0   # 0x71fe
        SETP_EQ_NP       P2, R0, R2, R6   # 0x7202
        MOV_P            R3, 2, R6, R0, R0   # 0x7206
        OR               R5, R3, R1, R0   # 0x720a
        SEL              R1, 1, R11, R5, R0   # 0x720e
        MOV_P            R5, 2, R1, R0, R0   # 0x7212
        OR               R1, R2, R0, R0   # 0x7216
        SETP_LT_U_NP     P1, R0, R6, R2   # 0x721a
        ST_PRED_LOCAL    2, 224   # 0x721e
        SETP_LT_U_NP     P2, R0, R6, R0   # 0x7222
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x7226
        MOV_P            R5, 1, R11, R0, R0   # 0x722a
        MOV_P            R5, 2, R11, R0, R0   # 0x722e
        LD_PRED_LOCAL    2, 224   # 0x7232
        MOV_P            R5, 1, R11, R0, R0   # 0x7236
        MOVI48           R14, 8388607   # 0x723a
        LD_LOCAL         R0, 60   # 0x7240
        LD_LOCAL         R2, 92   # 0x7244
        LD_LOCAL         R7, 108   # 0x7248
        BRA              L7534   # 0x724c
L7250:  MOVI48           R2, 953267991   # 0x7250
        FFMA_F0          R1, R8, R2, R9   # 0x7256
        ST_LOCAL         R1, 28   # 0x725a
        LD_LOCAL         R1, 56   # 0x725e
        LD_LOCAL         R0, 64   # 0x7262
        FFMA_ACC_F0      R1, R0, R2   # 0x7266
        ST_LOCAL         R1, 32   # 0x7268
        LD_LOCAL         R1, 52   # 0x726c
        FFMA_F0          R0, R6, R2, R1   # 0x7270
        ST_LOCAL         R0, 36   # 0x7274
        MOVI             R10, 4   # 0x7278
        LD_LOCAL         R3, 124   # 0x727c
        LD_LOCAL         R4, 128   # 0x7280
        LD_LOCAL         R5, 132   # 0x7284
        LD_LOCAL         R2, 92   # 0x7288
        C_MOV            R6, R11   # 0x728c
        LD_LOCAL         R8, 72   # 0x728e
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x7292
        BRA_PRED         5, L7580   # 0x7296
        BRA              L7584   # 0x729a
L729e:  MOVI48           R0, 3100751639   # 0x729e
        LD_LOCAL         R1, 48   # 0x72a4
        LD_LOCAL         R2, 68   # 0x72a8
        FFMA_ACC_F0      R1, R2, R0   # 0x72ac
        ST_LOCAL         R1, 28   # 0x72ae
        LD_LOCAL         R1, 56   # 0x72b2
        LD_LOCAL         R2, 64   # 0x72b6
        FFMA_ACC_F0      R1, R2, R0   # 0x72ba
        ST_LOCAL         R1, 32   # 0x72bc
        LD_LOCAL         R1, 52   # 0x72c0
        LD_LOCAL         R2, 76   # 0x72c4
        FFMA_F0          R0, R2, R0, R1   # 0x72c8
        ST_LOCAL         R0, 36   # 0x72cc
        FSUB             R0, R8, R7, R0   # 0x72d0
        ST_LOCAL         R0, 16   # 0x72d4
        FABS_F0          R2, R0, R0, R0   # 0x72d8
        MOVI48           R12, 1266679808   # 0x72dc
        C_FMUL           R2, R12   # 0x72e2
        AND              R1, R0, R10, R0   # 0x72e4
        MOVI48           R0, 8388608   # 0x72e8
        SETP_LT_U_NP     P1, R0, R1, R0   # 0x72ee
        ST_PRED_LOCAL    2, 224   # 0x72f2
        MOVI48           R13, 8388608   # 0x72f6
        SEL              R8, 1, R2, R1, R0   # 0x72fc
        MOVI48           R0, 8388607   # 0x7300
        AND              R2, R8, R0, R0   # 0x7306
        MOVI48           R3, 8388607   # 0x730a
        MOVI48           R0, 2147483647   # 0x7310
        MOVI48           R6, 1065353216   # 0x7316
        OR               R11, R2, R6, R0   # 0x731c
        RCP_F32          R2, R11, R0, R0   # 0x7320
        FNEG_F0          R7, R11, R0, R0   # 0x7324
        FFMA_F0          R9, R7, R2, R6   # 0x7328
        FFMA_ACC_F0      R2, R2, R9   # 0x732c
        FSUB             R5, R6, R5, R0   # 0x732e
        FABS_F0          R9, R5, R0, R0   # 0x7332
        C_FMUL           R9, R12   # 0x7336
        FFMA_F0          R10, R7, R2, R6   # 0x7338
        FFMA_F0          R12, R2, R10, R2   # 0x733c
        AND              R2, R5, R0, R0   # 0x7340
        SETP_LT_U_NP     P1, R0, R2, R13   # 0x7344
        ST_PRED_LOCAL    2, 228   # 0x7348
        SEL              R10, 1, R9, R2, R0   # 0x734c
        AND              R9, R10, R3, R0   # 0x7350
        MOVI48           R0, 1065353216   # 0x7354
        C_OR             R9, R0   # 0x735a
        FMUL             R13, R9, R12, R0   # 0x735c
        MOVI48           R0, 1056964608   # 0x7360
        FFMA_F0          R14, R7, R13, R9   # 0x7366
        FFMA_F0          R12, R14, R12, R13   # 0x736a
        ADDI             R13, R12, -1   # 0x736e
        FSUB             R14, R12, R13, R0   # 0x7372
        C_FMUL           R14, R0   # 0x7376
        MOVI48           R3, 1056964608   # 0x7378
        FFMA_F0          R0, R7, R12, R9   # 0x737e
        FFMA_F0          R11, R11, R14, R0   # 0x7382
        ANDI             R14, R12, 1   # 0x7386
        SETP_NE_NPI      P1, R0, R14, 0   # 0x738a
        SEL              R14, 1, R13, R12, R0   # 0x738e
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x7392
        SEL              R6, 2, R14, R12, R0   # 0x7396
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x739a
        MOV_P            R6, 2, R13, R0, R0   # 0x739e
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x73a2
        SEL              R6, 2, R6, R12, R0   # 0x73a6
        ADDI             R11, R12, 1   # 0x73aa
        FSUB             R12, R11, R12, R0   # 0x73ae
        C_FMUL           R12, R3   # 0x73b2
        SEL              R13, 1, R11, R6, R0   # 0x73b4
        FFMA_F0          R12, R7, R12, R0   # 0x73b8
        SETP_EQ_F_NPI    P1, R0, R12, 0   # 0x73bc
        SEL              R13, 1, R13, R6, R0   # 0x73c0
        MOVI             R14, 0   # 0x73c4
        SETP_LT_F_NP     P1, R0, R14, R12   # 0x73c8
        MOV_P            R13, 1, R11, R0, R0   # 0x73cc
        SETP_LT_F_NP     P1, R0, R14, R0   # 0x73d0
        MOV_P            R6, 1, R13, R0, R0   # 0x73d4
        SHRI             R0, R8, 23   # 0x73d8
        MOVI             R11, 24   # 0x73dc
        LD_PRED_LOCAL    2, 224   # 0x73e0
        SEL              R8, 1, R11, R14, R0   # 0x73e4
        SUB              R0, R8, R0, R0   # 0x73e8
        SHRI             R8, R10, 23   # 0x73ec
        LD_PRED_LOCAL    2, 228   # 0x73f0
        SEL              R10, 1, R11, R14, R0   # 0x73f4
        C_SUB            R8, R10   # 0x73f8
        C_ADD            R0, R8   # 0x73fa
        SHRI             R8, R6, 23   # 0x73fc
        C_ADD            R0, R8   # 0x7400
        MOVI             R12, 1   # 0x7402
        SUB              R8, R12, R0, R0   # 0x7406
        SETP_LT_NP       P1, R0, R11, R8   # 0x740a
        ST_PRED_LOCAL    2, 224   # 0x740e
        MOV_P            R8, 1, R11, R0, R0   # 0x7412
        FFMA_ACC_F0      R9, R7, R6   # 0x7416
        MOVI48           R3, 8388607   # 0x7418
        C_AND            R6, R3   # 0x741e
        ADDI             R7, R8, -1   # 0x7420
        SHL              R7, R12, R7, R0   # 0x7424
        SHL              R10, R12, R8, R0   # 0x7428
        ADDI             R10, R10, -1   # 0x742c
        MOVI48           R3, 8388608   # 0x7430
        OR               R11, R6, R3, R0   # 0x7436
        C_AND            R10, R11   # 0x743a
        SETP_LT_U_NP     P1, R0, R7, R10   # 0x743c
        ST_PRED_LOCAL    2, 228   # 0x7440
        SETP_EQ_NP       P1, R0, R10, R7   # 0x7444
        ST_PRED_LOCAL    2, 232   # 0x7448
        SHR              R7, R11, R8, R0   # 0x744c
        MOVI48           R10, 2147483647   # 0x7450
        ANDI             R8, R7, 1   # 0x7456
        SETP_NE_NPI      P1, R0, R8, 0   # 0x745a
        ST_PRED_LOCAL    2, 236   # 0x745e
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x7462
        ST_PRED_LOCAL    2, 240   # 0x7466
        SETP_EQ_F_NPI    P1, R0, R9, 0   # 0x746a
        LD_PRED_LOCAL    4, 232   # 0x746e
        PAND             P1, 1, 2   # 0x7472
        LD_PRED_LOCAL    4, 236   # 0x7474
        POR              P1, 2, 1   # 0x7478
        LD_PRED_LOCAL    4, 228   # 0x747a
        PAND             P1, 2, 1   # 0x747e
        ADDI             R0, R0, -127   # 0x7480
        SHLI             R8, R0, 23   # 0x7484
        C_OR             R6, R8   # 0x7488
        LD_PRED_LOCAL    4, 224   # 0x748a
        POR              P1, 2, 1   # 0x748e
        MOVI48           R8, 1065353216   # 0x7490
        C_ADD            R6, R8   # 0x7496
        ADDI_P           R7, 1, R7, 1   # 0x7498
        LD_PRED_LOCAL    2, 224   # 0x749c
        MOV_P            R7, 1, R14, R0, R0   # 0x74a0
        MOVI48           R3, 4294967169   # 0x74a4
        SETP_LT_NP       P1, R0, R3, R0   # 0x74aa
        MOV_P            R7, 1, R6, R0, R0   # 0x74ae
        MOVI             R3, 127   # 0x74b2
        SETP_LT_NP       P1, R0, R3, R0   # 0x74b6
        MOVI48           R3, 2139095040   # 0x74ba
        MOV_P            R7, 1, R3, R0, R0   # 0x74c0
        SETP_EQ_NP       P1, R0, R1, R3   # 0x74c4
        MOV_P            R7, 1, R14, R0, R0   # 0x74c8
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x74cc
        MOV_P            R7, 2, R14, R0, R0   # 0x74d0
        LD_LOCAL         R0, 16   # 0x74d4
        C_XOR            R0, R5   # 0x74d8
        MOVI48           R5, 2147483648   # 0x74da
        C_AND            R0, R5   # 0x74e0
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x74e2
        MOV_P            R7, 2, R3, R0, R0   # 0x74e6
        SETP_EQ_NP       P2, R0, R2, R3   # 0x74ea
        MOV_P            R7, 2, R3, R0, R0   # 0x74ee
        OR               R5, R7, R0, R0   # 0x74f2
        SEL              R0, 1, R10, R5, R0   # 0x74f6
        MOV_P            R5, 2, R0, R0, R0   # 0x74fa
        OR               R0, R2, R1, R0   # 0x74fe
        SETP_LT_U_NP     P1, R0, R3, R2   # 0x7502
        ST_PRED_LOCAL    2, 224   # 0x7506
        SETP_LT_U_NP     P2, R0, R3, R1   # 0x750a
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x750e
        MOV_P            R5, 1, R10, R0, R0   # 0x7512
        MOV_P            R5, 2, R10, R0, R0   # 0x7516
        LD_PRED_LOCAL    2, 224   # 0x751a
        MOV_P            R5, 1, R10, R0, R0   # 0x751e
        LD_LOCAL         R7, 24   # 0x7522
        LD_LOCAL         R2, 20   # 0x7526
        ST_LOCAL         R4, 60   # 0x752a
        MOVI48           R14, 8388607   # 0x752e
L7534:  LD_LOCAL         R0, 160   # 0x7534
        C_FMUL           R0, R5   # 0x7538
        ST_LOCAL         R0, 160   # 0x753a
        LD_LOCAL         R0, 156   # 0x753e
        C_FMUL           R0, R5   # 0x7542
        ST_LOCAL         R0, 156   # 0x7544
        LD_LOCAL         R0, 152   # 0x7548
        C_FMUL           R0, R5   # 0x754c
        ST_LOCAL         R0, 152   # 0x754e
        MOVI             R10, 0   # 0x7552
        MOVI48           R13, 1266679808   # 0x7556
        LD_LOCAL         R3, 124   # 0x755c
        LD_LOCAL         R4, 128   # 0x7560
        LD_LOCAL         R5, 132   # 0x7564
        LD_LOCAL         R0, 88   # 0x7568
        LD_LOCAL         R6, 112   # 0x756c
        LD_LOCAL         R8, 72   # 0x7570
        LD_LOCAL         R12, 104   # 0x7574
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x7578
        BRA_PRED         1, L7584   # 0x757c
L7580:  MOVI             R10, 0   # 0x7580
L7584:  C_MOV            R1, R7   # 0x7584
        ST_LOCAL         R2, 24   # 0x7586
        LD_LOCAL         R0, 60   # 0x758a
        ST_LOCAL         R0, 20   # 0x758e
L7592:  LD_LOCAL         R0, 40   # 0x7592
        MOVI48           R11, 2147483647   # 0x7596
        LD_LOCAL         R7, 88   # 0x759c
L75a0:  ST_LOCAL         R6, 112   # 0x75a0
        ST_LOCAL         R7, 88   # 0x75a4
        C_FADD           R5, R8   # 0x75a8
        C_FADD           R4, R0   # 0x75aa
        LD_LOCAL         R0, 12   # 0x75ac
        C_FADD           R3, R0   # 0x75b0
        ORI              R0, R10, 4   # 0x75b2
        SETP_EQ_NPI      P1, R0, R0, 4   # 0x75b6
        MOVI48           R8, 1065353216   # 0x75ba
        BRA_PRED         5, L75d6   # 0x75c0
        LD_LOCAL         R0, 116   # 0x75c4
        C_ADDI           R0, 1   # 0x75c8
        ST_LOCAL         R0, 116   # 0x75ca
        SETP_NE_NPI      P1, R0, R0, 8   # 0x75ce
        BRA_PRED         1, L443a   # 0x75d2
L75d6:  MOVI             R0, 2   # 0x75d6
        LD_GLOBAL        R0, R0, 36   # 0x75da
        MOVI             R1, 12   # 0x75de
        LD_LOCAL         R2, 180   # 0x75e2
        MAD_ACC          R0, R2, R1   # 0x75e6
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x75e8
        C_FADD           R5, R1   # 0x75ec
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x75ee
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x75f2
        C_FADD           R4, R1   # 0x75f6
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x75f8
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x75fc
        C_FADD           R3, R1   # 0x7600
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x7602
        LD_LOCAL         R0, 196   # 0x7606
        LD_LOCAL         R7, 176   # 0x760a
        C_ADD            R7, R0   # 0x760e
        LD_LOCAL         R0, 184   # 0x7610
        SETP_LT_NP       P1, R0, R7, R0   # 0x7614
        LD_LOCAL         R4, 188   # 0x7618
        MOVI48           R10, 864026624   # 0x761c
        BRA_PRED         1, L3c0c   # 0x7622
L7626:  LD_LOCAL         R2, 84   # 0x7626
        LD_LOCAL         R0, 44   # 0x762a
        C_ADD            R2, R0   # 0x762e
        LD_LOCAL         R1, 212   # 0x7630
        C_ADDI           R1, 1   # 0x7634
        LD_LOCAL         R0, 220   # 0x7636
        ST_LOCAL         R1, 212   # 0x763a
        SETP_NE_NP       P1, R0, R1, R0   # 0x763e
        BRA_PRED         5, L764e   # 0x7642
        BRA              L3bd4   # 0x7646
L764a:  LD_LOCAL         R2, 84   # 0x764a
L764e:  LD_LOCAL         R1, 224   # 0x764e
        C_SHLI           R1, 2   # 0x7652
        MOVI             R0, 2   # 0x7654
        LD_GLOBAL        R0, R0, 44   # 0x7658
        C_ADD            R0, R1   # 0x765c
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x765e
        C_EXIT           0   # 0x7662
